# extract_closure.py: cut a standalone file from a large Lean master, keeping only the declarations a set of
# target theorems needs (textual closure over identifier tokens), plus every structural line (namespace,
# section, end, open, variable, universe, set_option, import, attribute). All #guard_msgs / #print / #check
# commands are dropped; the caller appends its own receipt.
# Rationale: the letter's claims must each stand in a file a reader can compile without the 13k to 18k line
# master. Non-negotiables: code is copied verbatim, never edited; over-inclusion is allowed, omission is not
# (the compile is the check). Usage: extract_closure.py MASTER OUT target1 [target2 ...]
import re, sys
src = open(sys.argv[1], encoding='utf-8').read().split('\n')
out, targets = sys.argv[2], sys.argv[3:]
STRUCT = re.compile(r'^(namespace|section|end\b|open\b|variable|universe|set_option|import|noncomputable section|attribute)')
DECL = re.compile(r'^(@\[[^\]]*\]\s*)?(private |protected |noncomputable |partial |unsafe )*(theorem|lemma|def|abbrev|structure|class|inductive|instance|opaque|example|macro|syntax|notation|infix|infixl|infixr|prefix|postfix|macro_rules|elab|scoped)\b')
CMD = re.compile(r'^#')
# 1. split into chunks
chunks = []   # (kind, lines, names)
i, n = 0, len(src)
pending = []  # doc/comment lines waiting for their owner
def flush_pending_as(kind):
    global pending
    if pending:
        chunks.append([kind, pending, set()])
        pending = []
while i < n:
    line = src[i]
    if line.startswith('/--') or line.startswith('/-'):
        # comment block until -/
        j = i
        while '-/' not in src[j] or (j == i and src[j].count('-/') == 0):
            j += 1
        block = src[i:j+1]
        if line.startswith('/--'):
            pending += block
        else:
            flush_pending_as('comment')
            chunks.append(['comment', block, set()])
        i = j + 1
        continue
    if re.match(r'^(set_option|omit|include|open)\b', line) and line.rstrip().endswith(' in'):
        pending.append(line); i += 1; continue
    if STRUCT.match(line):
        flush_pending_as('comment')
        chunks.append(['struct', [line], set()])
        i += 1; continue
    if CMD.match(line):
        # a command: drop it with any pending doc (guard_msgs info) and its continuation lines
        pending = []
        j = i + 1
        while j < n and src[j].startswith((' ', '\t')) :
            j += 1
        if line.startswith('#guard_msgs') and j < n and src[j].startswith('#'):
            j += 1
        chunks.append(['cmd', src[i:j], set()]); i = j; continue
    if DECL.match(line):
        j = i + 1
        while j < n and (src[j] == '' or src[j].startswith((' ', '\t', '|', ')', '}', ']'))):
            j += 1
        # trim trailing blank lines into the chunk
        body = pending + src[i:j]; pending = []
        m = re.match(r'^(?:@\[[^\]]*\]\s*)?(?:(?:private|protected|noncomputable|partial|unsafe)\s+)*(?:theorem|lemma|def|abbrev|structure|class|inductive|instance|opaque)\s+([^\s:({\[]+)', line)
        names = {m.group(1).split('.')[-1]} if m else set()
        # constructors / fields of structures and inductives
        if re.match(r'^(?:\S+\s+)*(structure|inductive|class)\b', line):
            for l in src[i+1:j]:
                f = re.match(r'^\s+\|?\s*([A-Za-z_][A-Za-z0-9_\'.]*)\s*[:(]', l)
                if f: names.add(f.group(1))
        chunks.append(['decl', body, names]); i = j; continue
    if line.strip() == '':
        if pending: pending.append(line)
        else: chunks.append(['blank', [line], set()])
        i += 1; continue
    # anything else at column 0 (rare): keep as decl-less code
    flush_pending_as('comment')
    chunks.append(['other', [line], set()]); i += 1
# 2. closure
TOK = re.compile(r"[A-Za-z_Ͱ-Ͽἀ-῿][A-Za-z0-9_'Ͱ-Ͽ₀-ₜἀ-῿]*")
by_name = {}
for k, c in enumerate(chunks):
    for nm in c[2]: by_name.setdefault(nm, []).append(k)
need, stack = set(), []
for t in targets:
    if t not in by_name: sys.exit(f'target not found: {t}')
    stack += by_name[t]
while stack:
    k = stack.pop()
    if k in need: continue
    need.add(k)
    text = '\n'.join(l for l in chunks[k][1] if not l.lstrip().startswith('--'))
    # strip doc comments from the token scan
    text = re.sub(r'/-.*?-/', ' ', text, flags=re.S)
    for tok in set(TOK.findall(text)):
        for part in tok.split('.'):
            for kk in by_name.get(part, []):
                if kk not in need: stack.append(kk)
# 3. emit
lines = []
for k, c in enumerate(chunks):
    if c[0] == 'struct' or k in need:
        lines += c[1]
    elif c[0] == 'other':
        lines += c[1]
text = '\n'.join(lines)
text = re.sub(r'\n{3,}', '\n\n', text)
open(out, 'w', encoding='utf-8').write(text + '\n')
print('decls kept', sum(1 for k in need if chunks[k][0] == 'decl'), 'of', sum(1 for c in chunks if c[0] == 'decl'), 'lines', text.count('\n'))
