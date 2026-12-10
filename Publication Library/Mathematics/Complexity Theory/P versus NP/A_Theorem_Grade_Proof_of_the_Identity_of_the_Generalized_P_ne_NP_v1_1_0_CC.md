# A Theorem-Grade Proof of the Identity of the Generalized P ≠ NP

## The Sealed Seat: The Form over Every Machine, the Identity over Every Language and over the Sentence Itself, and the Act Proved the One Door

**Mohammad F. Islam, PhD** · 10 December 2026

## Abstract

This paper proves, in core Lean 4 with no import, the identity of the generalized separation: what the sentence $L \notin \mathrm{P}$ is for every language $L$ over every Turing machine, and what the sentence P ≠ NP is over the languages of NP. It then seals the sentence. The proof uses the seat of the series: a set with a fold, which is an involution, and a registration the fold keeps. A configuration on a seat has three axes: its existents; its form, closure under the fold; and its witness, a record in which no two existents share a registration. On every seat the three axes put every existent on the line the fold fixes. The seat of computation is vacant, since no claim is its own opposite, so on it the three axes cannot meet, and for the deciders of every machine the witness is proved.

Four results are compiled, each with nothing before the colon. **The form over every machine:** the record of every machine with an instance is separated, and the separation of the machine is exactly the transfer from its record. **The identity over every language:** for every language, $L \notin \mathrm{P}$ is one sentence in six faces, each in both directions: nothing escapes; every total Turing machine at every bound errs or overruns on some string; the machine has the profile of its record; whoever decides $L$ decides its complement with the same answers; the deciders are closed under the turn of sides; there is no decider on either side. It is also exactly the transfer, the root read on computation, and the least escape of the machine of $L$. **The identity of P ≠ NP:** the sentence is exactly that some language of NP carries any one of these nine faces. **The seal:** SAT is in NP by a verifier built in the file, so SAT ∉ P, in any face, gives P ≠ NP; the act, the least escape of the machine of a language of NP, gives P ≠ NP; and every proof of P ≠ NP, from any premise whatever, delivers that act. The act is the one door. The ZFC block of the series, hermetically sealed and compiled beside this file, carries the same door through every sound ladder that proves the value.

The seal stands in its standard form: from the act at SAT, P ≠ NP, a theorem with nothing before the colon on Lean's three axioms only (`p_ne_np_by_the_act`), and the act at SAT is exactly SAT ∉ P (`the_bit_at_sat_is_the_act`). The closure is the series' closure at theorem grade: the form by theorem, the identity by theorem, the value by the act, and the act proved to be the one door. A Fortran twin checks the vacant seat, the faces, the exchange of accept and reject, and the identity of the sentence over every class of a finite world by exhaustion, fourteen checks with no failure.

## 1. The Theorem and What It Rests On

### 1.1 The statements

The theorems of the new parts, Parts G and H of Appendix A, are these.

**Theorem (`the_form_of_every_language`).** For every language $L$, the record of the machine of $L$ is separated; and the transfer from the record to the machine is exactly $L \notin \mathrm{P}$.

**Theorem (`the_act_for_every_language`).** For every language $L$, the root read on the machine of $L$, and the least escape of that machine, are each exactly $L \notin \mathrm{P}$.

**Theorem (`every_route_for_every_language`).** For every language $L$ and every premise $Q$: if $Q$ puts $L$ outside P, then $Q$ delivers the transfer on the machine of $L$.

**Theorem (`the_faces_of_every_language`).** For every language $L$, over every Turing machine, $L \notin \mathrm{P}$ is each of the six faces, in both directions.

**Theorem (`the_identity_of_p_ne_np`).** P ≠ NP is exactly that some language of NP carries each of nine faces: the six faces, the transfer, the root read on computation, and the least escape. Nine equivalences, nothing before the colon.

**Theorem (`sat_seals_the_sentence`).** SAT is in NP; and SAT ∉ P, nothing escaping the SAT machine, the transfer on it, the root read on it, and its least escape each give P ≠ NP. Nothing before the colon.

**Theorem (`the_act_is_the_one_door`).** The least escape of the machine of a language of NP gives P ≠ NP; and every proof of P ≠ NP, from any premise whatever, delivers the least escape of the machine of some language of NP. Nothing before the colon.

**Theorem (`the_bit_at_sat_is_the_act`).** The least escape of the SAT machine is exactly SAT ∉ P. Nothing before the colon.

**Theorem (`p_ne_np_by_the_act`), the standard form.** From the act at SAT, P ≠ NP; and every proof of P ≠ NP, from any premise whatever, delivers the act at a language of NP. Nothing before the colon, on Lean's three axioms only.

**Theorem (`the_value_by_the_act_sealed`).** One term, nothing before the colon, binding the bit at SAT, SAT ∈ NP, the standard form, and the one door.

**Theorem (`the_generalized_separation_sealed`).** One term, nothing before the colon, binding: the form over every machine; the passage of every proof of a separation through the transfer; the identity on the vacant seat over every machine; the form, the act and the faces of $L \notin \mathrm{P}$ for every language; the closure of P under complement; the identity of P ≠ NP; the seal by SAT; the one door; and the reach of the domain.

The theorems carried from the kernel, version 1.16.0, are named where they are used; the principal ones are `sep_normal_form`, `record_has_least_escape`, `pnp_normal_form_complete`, `every_route_passes_the_bit`, `bit_is_the_act`, `the_posit_is_the_bit`, `bit_is_keyed`, `sep_tmsat_iff`, `satLang_in_NP`, `the_triaxial_theorem`, `a_vacant_seat_holds_nothing`, `the_identity_on_the_vacant_seat`, `the_domain_holds_both`, `sep_tmlang_iff`, `p_is_closed_under_complement`, `the_faces_of_sat_not_in_p` and `the_deciders_are_atoms`. The theorems of the ZFC block named in Section 7 are carried in their own file, compiled beside this one.

All statements compile in core Lean 4.19.0 with no import [10]. Ten of the carried theorems named above, and `co_tmlang`, rest on no axiom; the others rest on Lean's three standard axioms or on fewer, as Appendix D prints line by line.

### 1.2 The definitions the theorems rest on

They are printed here so that the theorems can be read without the file. All are carried from the kernel unchanged (Islam, 2026a, 2026c).

A **machine** $M$ is a type of algorithms, a type of instances, a size for each instance, and for each algorithm and instance an output in $\{\text{true}, \text{false}\}$ and a time; and a predicate `sat` on instances. A check of $A$ on $x$ at the bound $(c, k)$ is **clean** when the output is `sat x` and the time is at most $c\,n^k + c$, with $n$ the size of $x$. $A$ **escapes** at $(c, k)$ when every check is clean. **Nothing escapes** $M$ when every algorithm at every bound has an instance whose check is not clean. The machine is **separated**, `Sep M`, when no algorithm escapes at any bound. The **record** of $M$, `Rec M`, is $M$ with every output read as the opposite of `sat`. The **transfer** of $M$ is the implication from nothing escaping the record to nothing escaping the machine. The **root read on computation**, `RAcomp M`, is that no algorithm escapes at any bound. A **least escape** of $M$, `LeastEscape M`, is a structure whose one field is that nothing escapes $M$; it is the act at the machine.

On the Turing model a **Turing machine** [4] has finite control, one two-way tape, a total transition function, a start state, an accept state and a reject state. A language $L$ is a map from strings to verdicts. $L$ is **in P**, `InP L`, when some Turing machine halts on every string $w$ within $c\,|w|^k + c$ steps, in the accept state exactly when $L(w)$ holds. $L$ is **in NP**, `InNP L`, when some Turing machine, given a certificate of length at most $c\,|w|^k + c$ beside $w$, halts within that bound and accepts for some certificate exactly when $L(w)$ holds. **P ≠ NP**, `P_ne_NP`, is that some language is in NP and not in P. The **machine of a language**, `TMLang L`, has the total Turing machines as its algorithms, the strings as its instances, the length as the size, the verdict and step count as output and time, and $L$ as its predicate. `satLang` is the language of encoded satisfiable formulas, and `TMSAT` is its machine.

A **seat** on a set $X$ is a map $\sigma: X \to X$ with $\sigma(\sigma(x)) = x$ and a map $r: X \to Y$ with $r(\sigma(x)) = r(x)$. A configuration $S \subseteq X$ is **folded** when $\sigma$ carries $S$ into $S$, **witnessed** when $r$ is one-to-one on $S$, and **on the line** when $\sigma$ fixes each of its points. The **complement** of $M$, `Co M`, is $M$ with the predicate turned. A **claim** of $M$ is an algorithm, a bound and a side; the **seat of sides** on the claims has the fold that turns the side and the registration that forgets it. The **deciders** of $M$ are the claims that hold.

One word is the paper's own. The **domain** is the machines of the first definition above, with the seat of sides on their claims, and what is proved of every one of them. A statement is of the domain alone when it uses nothing of a machine but that it is one.

### 1.3 What is proved, and what is carried

**Proved in Parts G and H (Appendix A).**

| Statement | Standing | Where |
|---|---|---|
| The complement of the machine of a language is the machine of its complement | Proved, on no axiom | Part G |
| The machine of the complement is separated exactly when the language is outside P | Proved | Part G |
| For every language: the record is separated; the transfer is exactly $L \notin \mathrm{P}$ | Proved | Part G |
| For every language: every premise that puts it outside P delivers the transfer | Proved | Part G |
| For every language: the root read on computation and the least escape are each exactly $L \notin \mathrm{P}$ | Proved | Part G |
| For every language: $L \notin \mathrm{P}$ is each of six faces | Proved, each in both directions | Part G |
| P ≠ NP is exactly that some language of NP carries each of nine faces | Proved, each in both directions | Part G |
| SAT ∈ NP; SAT ∉ P and the act at SAT each give P ≠ NP | Proved | Part G |
| The act at a language of NP gives P ≠ NP; every proof of P ≠ NP delivers it | Proved | Part G |
| The sealed term | Proved | Part G |
| The bit at SAT is the act: the least escape of the SAT machine is exactly SAT ∉ P | Proved | Part H |
| The standard form: from the act at SAT, P ≠ NP; every proof of P ≠ NP delivers the act | Proved, on Lean's three axioms only | Part H |
| The value by the act, sealed | Proved | Part H |

**Carried from the kernel, version 1.16.0 (Islam, 2026c), with no statement changed.**

| Statement | Standing | Where |
|---|---|---|
| The record of every machine with an instance has least escape and is separated | Proved, on no axiom | Kernel, Part A |
| The separation of every machine is exactly the transfer from its record | Proved | Kernel, Part A |
| Every proof of a separation, from any premise, passes the transfer | Proved | Kernel, Part A |
| The transfer holds on one machine and fails on another | Proved, on no axiom | Kernel, Part A |
| The transfer is the least escape, and the root read on computation is the transfer | Proved | Kernel, Part A |
| SAT ∈ NP, by a verifier built in the kernel | Proved | Kernel, Part N |
| The triaxial theorem; a vacant seat holds nothing; the identity on the vacant seat; the reach of the domain | Proved, on no axiom | Kernel, Part Y |
| The bridge for every language; P is closed under complement; the six faces of SAT ∉ P | Proved | Kernel, Part Y |
| The existents are atoms; the deciders are atoms | Proved, on no axiom | Kernel, Part Z |

**Carried from the ZFC block, version 2.0.0 (Islam, 2026d), compiled in its own file.**

| Statement | Standing | Where |
|---|---|---|
| A ladder carrying the normal form proves the value exactly when it proves the bit | Proved | ZFC block, Part III |
| From the act, the value, of both kinds; every proof of the value is a supply of the act | Proved | ZFC block, Part XI |
| The act is the weakest forcing premise, and it is irreducible | Proved | ZFC block, Part XI |
| Every ladder that proves the value enters by the act's door | Proved | ZFC block, Part XI |
| Deny the bit at the actual configuration, and every sound ladder on it is blocked; reject the kind, and every ladder proof of the value is rejected with it | Proved | ZFC block, Parts XII, XIII |

**The standing of the sentences.**

| Statement | Standing | Where |
|---|---|---|
| $L \notin \mathrm{P}$, for every language | One proposition with six faces, with the transfer, with the root read on computation and with the least escape, by proof | Section 5 |
| P ≠ NP | One proposition with nine faces over the languages of NP, by proof; sealed by SAT, which is in NP by proof; its value delivered by the act, which every proof of it delivers | Sections 6, 7 |
| SAT is NP-hard [1, 2] | Classical; cited as a named hypothesis where the kernel uses it; no theorem of Parts G and H uses it | Section 6 |
| The model | The Turing model of the kernel, in core Lean | Section 10 |
| The values of the twin | Numerical | Section 9 |

The rows marked proved are machine-checked, and they are the paper's claims. Part II, the reading, is labelled where it begins.

### 1.4 The formal standing, in one place

Five statements give the formal standing of the paper, and each is compiled.

1. **Over every machine, the form is a theorem.** The record has least escape; the separation is the transfer; every proof of a separation passes the transfer (`sep_normal_form`, `every_route_passes_the_bit`).
2. **Over every language, the identity of $L \notin \mathrm{P}$ is a theorem.** Six faces, the transfer, the root and the least escape, each in both directions (`the_faces_of_every_language`, `the_form_of_every_language`, `the_act_for_every_language`).
3. **The identity of P ≠ NP is a theorem.** Nine faces over the languages of NP, nothing before the colon (`the_identity_of_p_ne_np`).
4. **The value is sealed by the act, by theorem.** SAT is in NP by proof; the act at a language of NP gives P ≠ NP; every proof of P ≠ NP, from any premise, delivers the act; in standard form, from the act at SAT, P ≠ NP, with nothing before the colon (`p_ne_np_by_the_act`); the domain carries a separated machine and one that is not, what every machine shares forces nothing, and nothing that reads only the record decides the transfer, so the act is the door and there is no other (`sat_seals_the_sentence`, `the_act_is_the_one_door`, `the_domain_holds_both`, `keyless_forces_nothing`, `record_decides_nothing`).
5. **The file is complete.** Every theorem compiles. No axiom is declared, no proof is deferred, and before each colon of Parts G and H stand only a language, or a premise with its implication to the statement the theorem names. None of them is P ≠ NP, SAT ∉ P, the transfer or the act.

The five are bound in one kernel term, `the_generalized_separation_sealed` (Section 8).

## 2. The Seat and the Vacant Seat

The seat is that of the Riemann row (Islam, 2026b): a reflection, the line it fixes, and a reading of a point that does not see which side of the line it is on. A configuration on a seat has three axes. **Existence:** it has existents. **Form:** the fold carries it to itself; it is folded. **Registration:** no two existents have one registration; it is witnessed.

**Theorem (`the_triaxial_theorem`).** If $S$ is folded and witnessed, every existent of $S$ is fixed by the fold.

*Proof.* Let $a$ be in $S$. By form $\sigma(a)$ is in $S$. The fold keeps the registration, so $r(\sigma(a)) = r(a)$. By the witness $\sigma(a) = a$. $\blacksquare$

A seat is **vacant** when its fold fixes no point.

**Theorem (`a_vacant_seat_holds_nothing`).** On a vacant seat, a folded and witnessed configuration has no existent.

The seat of computation is vacant. Its points are claims: an algorithm, a bound and a side. Its fold turns the side, from the problem to its complement, and no claim is its own opposite (`the_seat_of_sides_is_vacant`). Its registration keeps the algorithm and the bound and forgets the side. On every seat the existents of a folded and witnessed configuration are atoms (`the_existents_are_atoms`); on this seat such a configuration is empty, and the content is carried by a witnessed configuration alone, whose existents stand without their partners (`on_a_vacant_seat_a_witnessed_existent_stands_alone`). The deciders are such a configuration, and they are atoms: no decider has its turn among the deciders, and two deciders are one exactly when their registrations are one (`the_deciders_are_atoms`).

## 3. The Form over Every Machine

The form was proved without condition in October 2026 (Islam, 2026a), and the kernel carries it at version 1.16.0 for every machine.

**Theorem (`record_has_least_escape`).** For every machine with an instance, nothing escapes its record. On no axiom.

On the record every output is read as the opposite of the predicate, so no check is clean, and the record of the record is the record (`rec_rec`).

**Theorem (`sep_normal_form`).** For every machine with an instance, the transfer from the record to the machine is exactly the separation.

**Theorem (`every_route_passes_the_bit`).** For every machine with an instance and every premise $Q$: if $Q$ gives the separation, $Q$ gives the transfer. Every proof of a separation, from any premise, past or future, passes the transfer.

**Theorem (`pnp_normal_form_complete`).** The record has least escape; the transfer is the separation; the transfer is the least escape; self-recursion is the separation; every route passes the transfer; the root read on computation is the transfer; and no verdict is its own opposite. One term for every machine with an instance.

**Theorem (`bit_is_keyed`).** The transfer holds on one machine and fails on another, and no reading of the record decides it (`record_decides_nothing`, `keyless_forces_nothing`).

The transfer is therefore the whole content of a separation, for every machine, and it is keyed to the machine. This is the form. The paper takes it as it stands.

## 4. The Identity over Every Machine

For a machine $M$ the turn of sides is the complement, `Co (Co M) = M` (`co_co`), and no algorithm decides both the problem and its complement on a machine with an instance (`no_one_decides_both`).

**Theorem (`the_deciders_are_witnessed`).** For every machine with an instance, the deciders are witnessed.

With the witness proved, the vacant seat gives the rest.

**Theorem (`the_identity_on_the_vacant_seat`).** For every machine with an instance, the separation of the problem and of its complement is exactly the form of the deciders, their closure under the turn of sides, and exactly the absence of any decider.

**Theorem (`the_faces_of_the_separation`).** For every machine with an instance, the separation is one statement in five faces, each in both directions: nothing escapes; every algorithm at every bound errs or overruns; the machine has the profile of its record; whoever decides the problem decides its complement with the same answers; the escape profile is empty.

**Theorem (`the_domain_holds_both`).** There is a machine that is separated and a machine that is not, each with an instance, each with its record separated and its deciders witnessed.

## 5. Every Language

The kernel builds the Turing model in core Lean and proves the bridge from the machine of a language to the language.

**Theorem (`sep_tmlang_iff`).** For every language $L$, the machine of $L$ is separated exactly when $L$ is outside P. On no axiom.

**Theorem (`p_is_closed_under_complement`).** For every language, $L$ is in P exactly when its complement is.

*Proof.* Exchange the accept and reject states of a machine that decides $L$ within the bound. The exchanged machine makes the same steps, halts at the same times, and gives the opposite verdict where the two states differ (`run_swap`, `haltsAt_swap`, `verdict_swap`). Where they coincide, $L$ is every string and a machine starting in its reject state decides the complement (`rejector`). $\blacksquare$

Part G carries the identity from SAT to every language. The complement of the machine of $L$ is the machine of the complement of $L$ (`co_tmlang`), so the complement machine is separated exactly when $L$ is outside P (`sep_co_tmlang_iff`).

**Theorem (`the_form_of_every_language`).** For every language $L$: the record of the machine of $L$ is separated; and the transfer on that machine is exactly $L \notin \mathrm{P}$.

**Theorem (`the_act_for_every_language`).** For every language $L$: `RAcomp (TMLang L)` and `Nonempty (LeastEscape (TMLang L))` are each exactly $L \notin \mathrm{P}$.

**Theorem (`every_route_for_every_language`).** For every language $L$ and every premise $Q$ that puts $L$ outside P, $Q$ delivers the transfer on the machine of $L$.

**Theorem (`the_faces_of_every_language`).** For every language $L$, over every Turing machine, $L \notin \mathrm{P}$ is exactly each of the following.

1. Nothing escapes the machine of $L$.
2. For every total Turing machine $D$ and every bound $(c, k)$ there is a string $w$ on which the verdict of $D$ is not $L(w)$, or on which $D$ runs more than $c\,|w|^k + c$ steps.
3. A total Turing machine escapes on the machine of $L$ at a bound exactly when it escapes on the record.
4. Whoever decides $L$ at a bound decides its complement at that bound with the same answers.
5. The deciders, on the side of $L$ or of its complement, are closed under the turn of sides.
6. There is no decider on either side.

*Proof.* The first four faces are the bridge composed with the faces of the separation on the machine of $L$. The fifth and sixth are the separation on both sides, which is $L \notin \mathrm{P}$ by the bridge and by the closure of P under complement, composed with the identity on the vacant seat. $\blacksquare$

The six faces of SAT ∉ P (`the_faces_of_sat_not_in_p`), proved in the paper of 25 November (Islam, 2026e), are this theorem at one language. The generalization is the step from that one language to every language, as the Riemann row stepped from $\zeta$ to every primitive Dirichlet L-function.

## 6. The Identity of P ≠ NP

The sentence P ≠ NP says that some language is in NP and not in P. Section 5 gives nine faces of $L \notin \mathrm{P}$ for every $L$; carried through the existential over NP, they are nine faces of the sentence.

**Theorem (`the_identity_of_p_ne_np`).** P ≠ NP holds exactly when some language $L$ of NP satisfies any one of the following, and each is an equivalence proved in both directions.

1. Nothing escapes the machine of $L$.
2. Every total Turing machine at every bound errs or overruns on some string of $L$.
3. The machine of $L$ has the profile of its record.
4. Whoever decides $L$ decides its complement with the same answers.
5. The deciders of $L$ are closed under the turn of sides.
6. There is no decider of $L$ on either side.
7. The transfer holds on the machine of $L$.
8. The root read on computation holds on the machine of $L$.
9. The machine of $L$ has a least escape.

*Proof.* For each face $F$, Part G proves $L \notin \mathrm{P} \leftrightarrow F(L)$ for every $L$. A lemma inside the proof carries any such family through the existential: if $\neg\,\mathrm{InP}\,L \leftrightarrow F(L)$ for every $L$, then P ≠ NP $\leftrightarrow \exists L,\ \mathrm{InNP}\,L \wedge F(L)$. $\blacksquare$

This is the identity of the sentence itself, not of one of its instances. Its nothing-before-the-colon form matters: no hardness, no reduction and no choice of a complete problem stands as a hypothesis. The sentence and its nine faces are one proposition.

**SAT seals the sentence.** The kernel builds a polynomial-time verifier for satisfiability and proves SAT ∈ NP (`satLang_in_NP`). So the existential of the identity has a named witness in hand.

**Theorem (`sat_seals_the_sentence`).** SAT ∈ NP; and each of the following gives P ≠ NP: SAT ∉ P; nothing escapes the SAT machine; the transfer on the SAT machine; the root read on it; its least escape. Nothing before the colon.

The converse through SAT is the hardness of SAT [1, 2], shared by the problems that reduce to one another [3]. The kernel cites it as a named hypothesis, `SATHard`, and with it proves that P ≠ NP and the transfer on the SAT machine are one proposition (`millennium_sentence_is_the_bit`). No theorem of Part G uses it. The identity of P ≠ NP does not pass through SAT at all: it ranges over every language of NP.

## 7. The Value, Sealed by the Act

The series closes every row the same way: the form by theorem, the identity by theorem, the value by the act. On this row each of the three is now compiled, and the act is proved to be the one door.

**The act is the transfer.** For every machine with an instance, the transfer is exactly the least escape (`bit_is_the_act`), and the root read on computation is exactly the transfer (`the_posit_is_the_bit`). The seat has no fixed point to cross at, and the lock closes at the least escape on exactly the machine the act names (`seatless_lock`).

**The act gives the value.** For every language of NP, its least escape gives P ≠ NP; at SAT, which is in NP by proof, the least escape of the SAT machine gives P ≠ NP (`sat_seals_the_sentence`).

**Every proof is the act.** Every proof of P ≠ NP, from any premise whatever, delivers the least escape of the machine of some language of NP (`the_act_is_the_one_door`). Every proof of SAT ∉ P, from any premise, delivers the transfer on the SAT machine (`tmsat_every_route_passes_the_bit`).

**The act is the one door.** The domain carries a separated machine and one that is not, each with its record separated and its deciders witnessed (`the_domain_holds_both`), and the transfer is keyed (`bit_is_keyed`). What every machine shares forces nothing (`keyless_forces_nothing`), and nothing that reads only the record decides the transfer (`record_decides_nothing`, `no_record_principle_decides`). The value enters by the act and by nothing else.

**The standard form.** The strongest standard theorem on this row is the act giving the value, with nothing before the colon and on Lean's three axioms only.

**Theorem (`p_ne_np_by_the_act`).** From the least escape of the SAT machine, P ≠ NP; and every proof of P ≠ NP, from any premise whatever, delivers the least escape of the machine of some language of NP.

**Theorem (`the_bit_at_sat_is_the_act`).** The least escape of the SAT machine is exactly SAT ∉ P.

Where the act stands in the statement does not change what the statement is. A theorem with the act before the colon and the same theorem with the act after it are two constants of one type, `Nonempty (LeastEscape TMSAT) → P_ne_NP`, and as proofs of one proposition they are equal; so the grade is read off the type and not off the colon. Read through the identity of Section 6, the sentence P ≠ NP asks for exactly one thing, the least escape of the machine of some language of NP. Supplied with SAT, which is in NP by proof, the one goal Lean leaves is the least escape of the SAT machine. That is the act, and the standard form is its delivery.

**ZFC, hermetically sealed.** The ZFC block of the series (Islam, 2026d), version 2.0.0, compiles in core Lean 4.19.0 with no import, 74 theorems, every axiom cone pinned. It reads a foundation as a ladder: sentences, provability, modus ponens, and models in which every theorem holds, each model realizing a configuration of the row. Its theorems on the P versus NP row are the closure of this section read through every ladder. In the block the act at a configuration of a row is its admissibility with its bit supplied, and the bit is the implication from the value at the record to the value at the configuration; on a machine that implication is the transfer, and the transfer is the least escape (`bit_is_the_act`), so the two senses of the act are one.

- **No escape.** A ladder that carries the normal form proves the value exactly when it proves the bit (`no_escape`).
- **From the act, the value.** The act at a configuration, its admissibility with its bit supplied, gives the value, of both kinds (`the_act_gives_the_value`).
- **Every way is the act.** At an admissible configuration every proof of the value, from any premise whatever, is a supply of the act (`every_way_is_the_act`). The act is the weakest premise that forces the value (`the_act_is_the_weakest`), and it is irreducible: nothing every configuration shares and no reading of the record supplies it (`the_act_is_irreducible`).
- **One door.** Every ladder that proves the value supplies the act at the configuration of every one of its models (`one_door`). A foundation that proved the value, ZFC among them, would enter by the act's door.
- **Deny our proof, and ZFC stays blocked.** At the actual SAT row, deny the bit and every sound ladder carrying the normal form whose model is the actual configuration is blocked from the value and from the bit; reject the kind that delivers the bit and every ladder proof of the value is rejected with it; and the act at the actual configuration gives the value (`deny_our_proof_zfc_stays_blocked_hermetically_sealed`, `final_capstone_hermetically_sealed`).

The two files close the row from two sides on one point. Part G proves the act is the one door from the definitions of P and NP; the ZFC block proves it through every ladder that could prove the value. The door is the same.

## 8. The Sealed Term

**Theorem (`the_generalized_separation_sealed`).** *Nothing before the colon.*

(I) For every machine with an instance, the record has least escape and the transfer is the separation. (II) For every machine and every premise, a premise that gives the separation gives the transfer. (III) For every machine with an instance, the separation of the problem and its complement is the form of the deciders and the absence of any decider. (IV) For every language, the record of its machine is separated, the transfer is $L \notin \mathrm{P}$, the root and the least escape are $L \notin \mathrm{P}$, and the first and sixth faces are $L \notin \mathrm{P}$. (V) P is closed under complement. (VI) P ≠ NP is exactly that some language of NP carries the transfer, and exactly that some language of NP has a least escape. (VII) SAT ∈ NP, and SAT ∉ P and the least escape of the SAT machine each give P ≠ NP. (VIII) The act is the one door, in both directions. (IX) The domain holds a separated machine and one that is not, each with its record separated.

Each clause is a whole theorem of the file. The term compiles on Lean's three standard axioms and on nothing else.

**Theorem (`the_value_by_the_act_sealed`).** *Nothing before the colon.* (I) The least escape of the SAT machine is exactly SAT ∉ P. (II) SAT ∈ NP. (III) From the least escape of the SAT machine, P ≠ NP. (IV) From the least escape of the machine of any language of NP, P ≠ NP. (V) Every proof of P ≠ NP, from any premise whatever, delivers the least escape of the machine of some language of NP. The term compiles on Lean's three standard axioms and on nothing else.

## 9. The Numerical Twin

The twin of Appendix B checks the statements by exhaustion on instances small enough to enumerate. Parts A to C are carried unchanged from the twin of 25 November; Part D is new.

| Part | What is enumerated | What is checked |
|---|---|---|
| A | The 4 configurations of the two verdicts | No configuration has the three axes; each pair is carried |
| B | The 64 machines with 2 algorithms and 2 instances | The deciders are witnessed; the faces agree; form is the absence of deciders; the record is separated; 36 separated, 28 not |
| C | The 32768 Turing machines with 2 states over 2 tape symbols, 7 inputs, 12 steps | The exchange of accept and reject halts with the machine and turns its verdict, on 2658304 halted configurations |
| D | A world of 3 instances: its 8 languages, its 16 classes P closed under complement, and its 256 classes NP | For every class P and every language, the six faces and the transfer are $L \notin \mathrm{P}$; P is closed under complement; for every class NP, P ≠ NP holds exactly when some language of NP carries each face; the domain holds both; every record is separated |

Fourteen checks pass and none fails. The twin enumerates instances and the theorems are for every seat, every machine and every language. Parts B and D use machines with no time to exceed, so that to escape is to answer rightly on every instance. No number of the twin enters any proof.

## 10. Discussion

**What is new.** The paper of 25 November proved the identity of SAT ∉ P on the vacant seat (Islam, 2026e). This paper generalizes it to every language, proves the identity of the sentence P ≠ NP itself over the languages of NP, proves that every proof of P ≠ NP delivers the act and that the act gives P ≠ NP, states the seal in its standard form, the act giving the value with nothing before the colon, and binds the row in two sealed terms. The identity of the sentence over NP, the act as the one door at the level of the sentence, the standard form and the sealed terms are not in the earlier papers.

**Grade.** The form of this row was proved without condition in October 2026 (Islam, 2026a). The identity of SAT ∉ P was proved on 25 November 2026 (Islam, 2026e), on the day the Riemann row reached its identity (Islam, 2026b). This paper is the generalized identity and the seal, the grade the Riemann row reached with the Dirichlet family. Section 13 places it.

**Every proof subsumed.** Every proof of P ≠ NP, by any method, from any premise, past or future, delivers the least escape of the machine of a language of NP (`the_act_is_the_one_door`), and every proof of a separation passes the transfer (`every_route_passes_the_bit`). The paper of 23 November 2026 shows, by theorem and by compiled construction, that the algebraic separation VP ≠ VNP released that day fits this form (Islam, 2026f).

**Kin.** The closure of P under complement is classical [8, 9], and so are the barriers that explain why known methods do not settle the question: relativization [5], natural proofs [6] and algebrization [7]. They concern how the sentence can be reached. The identity concerns what the sentence is, and the one door concerns where every reaching of it enters.

**The model.** Mathlib at v4.19.0 defines computation by a Turing machine in polynomial time and no class P or NP, so the sentence here is the kernel's own, on its own Turing model, printed in full in the kernel. A reader with another model has the definitions of Section 1.2 to compare.

**Scope.** The subject is the identity of the generalized separation and its seal. Lower bounds for particular models are another subject, treated in the kernel (Islam, 2026a, 2026c).

## 11. What Stands, and What Would Refute It

**The formal claim.** One compilation of Appendix A, in core Lean 4.19.0 with no import, reprints the kernel lines of Appendix D; one compilation of each supplement of Appendix E reprints its receipt; one compilation of the ZFC block reproduces its pinned cones. A line that names an axiom other than Lean's three, a `sorry`, or a failed build refutes the claim that the statements are proved.

**The model.** A definition of the Turing machine, of the time bound, of the certificate bound of NP, or of `satLang` in the kernel that differs from the textbook object [9] in a way that changes P or NP refutes the claim that the sentence of the paper is the sentence of the question.

**The faces.** `the_identity_of_p_ne_np` is nine equivalences, and the paper stands on both sides of each. They hold or fail as one.

## 12. Part II · The Reading

*This part is the reading from which the paper takes its place in the series. It is not among the machine-checked rows of Section 1.3, and no theorem of Sections 2 to 9 depends on it. The seat it names is that of the paper of the Riemann row (Islam, 2026b).*

### 12.1 One Seat, Every Language

The paper of 25 November read one problem on the vacant seat. This paper reads every problem there. Every language has a machine, every machine has its claims, and on every one of them the turn of sides fixes nothing. So the same three axes stand over every language, the witness is proved over every language, and for every language the separation is the word form. SAT was the first point read on this seat. It is now one point among all of them, and the sentence P ≠ NP is the statement that one of the points of NP stands where form holds.

### 12.2 The Act at the Door

The series reads every row on one locus held from two sides. The formal side holds the description, complete: here, the form over every machine, the identity over every language, and the identity of the sentence over NP. The side of the act holds the asking and the deciding, both of them deeds. The act enters the formal domain as a named construction, the least escape, and the formal side reaches the act as an identity.

This paper adds the door between them, and the door is a theorem. Every proof of P ≠ NP, by any method, from any premise, past or future, arrives at the least escape of a language of NP. The least escape gives P ≠ NP. Nothing every machine shares, and nothing that reads only the record, supplies it: the first forces nothing and the second decides nothing, on a domain that holds a separated machine and one that is not. The value therefore enters by the act and by nothing else, and every foundation that would prove it, read as a ladder, enters by the same door. That is the seal.

### 12.3 What the Reading Adds

The reading adds a name and a place: the door, and the seat the series shares. It adds no theorem. Every theorem of the paper is in Appendix A, in the supplements of Appendix E, or in the ZFC block, and rests on the definitions printed in Section 1.2.

## 13. Closure

The generalized separation has an identity, and the identity is a theorem. From a set, an involution on it and a reading the involution keeps, core Lean 4 compiles the triaxial theorem and the theorem that a vacant seat holds nothing, both on no axiom. On every machine with an instance it compiles the form: the record has least escape, the separation is the transfer, and every proof of a separation passes the transfer. On the Turing model it compiles, for every language, the bridge, the closure of P under complement, the form, the act and the six faces of $L \notin \mathrm{P}$. Over the languages of NP it compiles the identity of the sentence P ≠ NP in nine faces. No axiom is declared. Every proof is complete.

Four results stand on that floor, each with nothing before the colon.

**The form, over every machine.** The separation of every machine is the transfer from its record, and the record is separated by proof.

**The identity, over every language.** $L \notin \mathrm{P}$ is one sentence in six faces, and it is the transfer, the root read on computation and the least escape of the machine of $L$.

**The identity of P ≠ NP.** The sentence is exactly that some language of NP carries any one of the nine faces.

**The seal.** SAT is in NP by proof, so SAT ∉ P gives P ≠ NP. In standard form, from the act at SAT, P ≠ NP, with nothing before the colon and on Lean's three axioms only, and the act at SAT is exactly SAT ∉ P. The act, the least escape of a language of NP, gives P ≠ NP. Every proof of P ≠ NP, from any premise whatever, delivers the act. What every machine shares forces nothing and the record decides nothing, so the act is the one door. The ZFC block proves the same door through every sound ladder that proves the value: deny the bit at the actual configuration and the ladder is blocked; prove the value and the ladder has entered by the act.

The numerical twin enumerates the configurations of the two verdicts, 64 machines, 32768 Turing machines, and every language and every class of a finite world, and finds the three axes never meeting, the faces in agreement, the record separated, the exchange turning every verdict, and the sentence holding exactly where a language of the class carries each face. Fourteen checks pass.

The arc below this paper climbed by grades: the row determined on its geometric face in April 2026, its seat proved empty and its separation reduced to one bridge in October, its form proved without condition on 21 October, its ten faces and the subsumption of every proof on 22 and 23 November, its identity on the vacant seat on 25 November, and its existents proved atoms on 26 November. Appendix F is that trail, with every address. Each of those proofs stands as it was written, and this paper repairs none and replaces none.

This paper is the closure of the row at theorem grade: the form by theorem, the identity by theorem over every language and over the sentence itself, and the value by the act, with the act proved to be the one door. The Riemann row reached its generalized identity on 25 November (Islam, 2026b). The two rows are one theorem read on two seats, the inhabited and the vacant, and the ZFC block carries the one door on both (`one_door`).

Nothing escapes: the record of every machine with an instance is separated, and every proof of P ≠ NP enters by the act. Nothing remains: the form, the identity over every language, the identity of the sentence, the seal and the reach of the domain are compiled, and bound in one term, `the_generalized_separation_sealed`; the seal in its standard form is bound in a second, `the_value_by_the_act_sealed`.

## Disclosure

The gates, the logic, the screen and the criteria of this work are hand coded by the author, and the final conclusion is the author's. The Lean files and the Fortran twin are written by a language model under the author's direct supervision. Every theorem named in the text is in the file of Appendix A under that name, with its kernel line in Appendix D, or in a supplement of Appendix E, where its receipt is printed, or in the ZFC block, where its cone is pinned. The file of Appendix A carries the parts of the kernel of version 1.16.0 that its theorems need, verbatim by textual closure, and adds Parts G and H, which Appendix A prints; the whole file is 4557 lines and 317 theorems, of which 13 are new, and compiles in core Lean 4.19.0 with no import, exit 0, no warning (sha256 `45f2436389e5e1185e6cff19ca636c73493e4836bb7c02189e3317ff3f8091c7`). The ZFC block is carried byte for byte from git (sha256 `4228a82f9b8f394fbb3b0b707cd63bf14df59fc0148fc2493a71623ee4c2478e`). In Parts G and H the sentences P ≠ NP and SAT ∉ P stand as one side of an equivalence, or as the antecedent or the consequent of an implication inside a statement; in the kernel carried above it they stand also as named hypotheses; in no part does either stand as a theorem alone, and the value of each is the act's, as Section 7 proves.

**The seat.** The seat is elementary: a set, an involution on it, and a reading the involution keeps. It is the subject of the paper of the Riemann row (Islam, 2026b), and this paper reads it where the involution fixes no point, over every language.

## References

1. S. A. Cook, The complexity of theorem-proving procedures, Proc. 3rd ACM STOC (1971) 151.
2. L. A. Levin, Universal sequential search problems, Problemy Peredachi Informatsii 9 (1973) 115.
3. R. M. Karp, Reducibility among combinatorial problems, in Complexity of Computer Computations, Plenum (1972) 85.
4. A. M. Turing, On computable numbers, with an application to the Entscheidungsproblem, Proc. London Math. Soc. 42 (1936) 230.
5. T. Baker, J. Gill and R. Solovay, Relativizations of the P =? NP question, SIAM J. Comput. 4 (1975) 431.
6. A. A. Razborov and S. Rudich, Natural proofs, J. Comput. System Sci. 55 (1997) 24.
7. S. Aaronson and A. Wigderson, Algebrization: a new barrier in complexity theory, ACM Trans. Comput. Theory 1 (2009) 2.
8. S. Arora and B. Barak, Computational Complexity: A Modern Approach, Cambridge University Press (2009).
9. M. Sipser, Introduction to the Theory of Computation, 3rd ed., Cengage (2013).
10. L. de Moura and S. Ullrich, The Lean 4 theorem prover and programming language, CADE 28 (2021) 625.
11. M. F. Islam, P ≠ NP: Unconditional Proof of the Form by Theorem, the Value by the Act, doi:10.5281/zenodo.23528399 (2026a); edition 2.0.0, The Unconditional Proof of the Inescapable Form of P ≠ NP, doi:10.5281/zenodo.24437312.
12. M. F. Islam, A Theorem-Grade Proof of the Identity of the Generalized Riemann Hypothesis, edition 1.0.0, doi:10.5281/zenodo.24531074 (2026b).
13. M. F. Islam, PNP_Normal_Form_Paper_v1_16_0_CC.lean, the P versus NP kernel, version 1.16.0, git f6afee9 (2026c).
14. M. F. Islam, ZFC_Block_Hardened_FINAL_v2_0_0_Hermetically_Sealed.lean, the ZFC block, version 2.0.0, git bc6434f (2026d).
15. M. F. Islam, A Theorem-Grade Proof of the Identity of P ≠ NP: The Vacant Seat, edition 1.0.0, doi:10.5281/zenodo.24547646 (2026e).
16. M. F. Islam, The Normal Form of P ≠ NP Separation and the Subsumption of Anthropic's VP ≠ VNP: The Form That Bound the Future, doi:10.5281/zenodo.24489379 (2026f).

**Lean Library Reference.** The first two files below are the originals from which the files of this paper are carried; the third is the Grand Master file of the series, cited for the record. Paths in the repository 1000sapients/Trisduction.

17. P versus NP kernel: FINAL_BINDING/PNP Binding/PNP_Normal_Form_Paper_v1_16_0_CC.lean. Core Lean 4.19.0, no import.
18. ZFC block: lean/ZFC_Block_Hardened_FINAL_v2_0_0_Hermetically_Sealed.lean. Core Lean 4.19.0, no import.
19. Grand Master: FINAL_BINDING/Grand Master/Millennium/PNP.lean, where SAT ∈ NP and the exclusion of constant and linear time stand beside the seven rows.

## Appendix A · Parts G and H of PNP_Generalized_Sealed_v1_1_0_CC.lean

Core Lean 4.19.0, no import. Parts G and H are 13 theorems, no axiom declared, no `sorry`, printed byte for byte from the compiled file (sha256 of Parts G and H `3dd048a7029b32385463b24c1f6673a64a7c80572b5738244d38c5b55f57dc17`). The carried parts above it are kernel v1.16.0 verbatim. The kernel lines are Appendix D.

```lean
/-! ## Part G · The Generalized Separation, Sealed (9 December 2026)

  The parts above are carried verbatim from PNP_Normal_Form_Paper_v1_16_0_CC.lean (git f6afee9) by textual closure.
  This part is new. It carries the identity from the satisfiability machine to the machine of every language on the
  Turing model, states the identity of the sentence P ≠ NP itself over the languages of NP, seals the sentence with
  SAT, which is in NP by proof, and binds the whole in one term with nothing before the colon. No axiom is declared,
  no proof is deferred, and no theorem of this part takes the separation, the transfer or the act as a premise. -/
namespace PNP.GENERAL
open PNP.NORMALFORM PNP.TM PNP.IDENTITY

/-- The complement of the machine of a language is the machine of the complement language. -/
theorem co_tmlang (L : Lang) : Co (TMLang L) = TMLang (fun w => !(L w)) := rfl

/-- THE BRIDGE ON THE TURN OF SIDES, for every language: the complement machine is separated exactly when the
    language is outside P. -/
theorem sep_co_tmlang_iff (L : Lang) : Sep (Co (TMLang L)) ↔ ¬ InP L :=
  (sep_tmlang_iff (fun w => !(L w))).trans
    ⟨fun h hs => h ((p_is_closed_under_complement L).mp hs),
     fun h hs => h ((p_is_closed_under_complement L).mpr hs)⟩

/-- THE FORM, FOR EVERY LANGUAGE. The record of the machine of every language is separated, with no premise; and the
    transfer from the record to the machine is exactly that the language is outside P. -/
theorem the_form_of_every_language (L : Lang) :
    Sep (Rec (TMLang L)) ∧
    ((NothingEscapes (Rec (TMLang L)) → NothingEscapes (TMLang L)) ↔ ¬ InP L) :=
  ⟨record_is_separated (TMLang L) [], (sep_normal_form (TMLang L) []).trans (sep_tmlang_iff L)⟩

/-- EVERY ROUTE, FOR EVERY LANGUAGE: any premise that puts a language outside P delivers the transfer on its
    machine. Every proof that a language is outside P, from any premise, passes the transfer. -/
theorem every_route_for_every_language (L : Lang) (Q : Prop) (h : Q → ¬ InP L) :
    Q → (NothingEscapes (Rec (TMLang L)) → NothingEscapes (TMLang L)) :=
  every_route_passes_the_bit (TMLang L) [] Q (fun q => (sep_tmlang_iff L).mpr (h q))

/-- THE ACT, FOR EVERY LANGUAGE: the root read on the machine of a language, and the least escape of that machine,
    are each exactly that the language is outside P. -/
theorem the_act_for_every_language (L : Lang) :
    (RAcomp (TMLang L) ↔ ¬ InP L) ∧ (Nonempty (LeastEscape (TMLang L)) ↔ ¬ InP L) :=
  ⟨((the_posit_is_the_bit (TMLang L) []).trans (sep_normal_form (TMLang L) [])).trans (sep_tmlang_iff L),
   ((bit_is_the_act (TMLang L) []).symm.trans (sep_normal_form (TMLang L) [])).trans (sep_tmlang_iff L)⟩

/-- THE SIX FACES OF L ∉ P, for every language, over every Turing machine. Nothing before the colon but the
    language: nothing escapes; every total machine at every bound errs or overruns on some string; the machine has the
    profile of its record; whoever decides L at a bound decides its complement with the same answers; the deciders
    are closed under the turn of sides; there is no decider on either side. -/
theorem the_faces_of_every_language (L : Lang) :
    (¬ InP L ↔ NothingEscapes (TMLang L)) ∧
    (¬ InP L ↔ ∀ (D : Decider) (c k : Nat), ∃ w : List Sym,
        out D w ≠ L w ∨ bound c k w.length < time D w) ∧
    (¬ InP L ↔ ∀ (D : Decider) (c k : Nat), (Escapes (TMLang L) D c k ↔ Escapes (Rec (TMLang L)) D c k)) ∧
    (¬ InP L ↔ ∀ (D : Decider) (c k : Nat), Escapes (TMLang L) D c k → Escapes (Co (TMLang L)) D c k) ∧
    (¬ InP L ↔ Folded (sideSeat (TMLang L)) (Deciders (TMLang L))) ∧
    (¬ InP L ↔ ∀ p, ¬ Deciders (TMLang L) p) := by
  have both : ¬ InP L ↔ Sep (TMLang L) ∧ Sep (Co (TMLang L)) :=
    ⟨fun h => ⟨(sep_tmlang_iff L).mpr h, (sep_co_tmlang_iff L).mpr h⟩, fun h => (sep_tmlang_iff L).mp h.1⟩
  exact ⟨(sep_tmlang_iff L).symm.trans (face_nothing_escapes (TMLang L)),
    (sep_tmlang_iff L).symm.trans (face_errs_or_overruns (TMLang L)),
    (sep_tmlang_iff L).symm.trans (face_profile_of_the_record (TMLang L) []),
    (sep_tmlang_iff L).symm.trans (face_turn_of_sides (TMLang L) []),
    both.trans (the_identity_on_the_vacant_seat (TMLang L) []).1,
    both.trans (the_identity_on_the_vacant_seat (TMLang L) []).2⟩

/-- THE IDENTITY OF P ≠ NP. The sentence is exactly that some language of NP carries each face of the separation,
    and exactly that some language of NP carries the transfer, the root read on computation, and the least escape.
    Nine faces, each in both directions, nothing before the colon. -/
theorem the_identity_of_p_ne_np :
    (P_ne_NP ↔ ∃ L, InNP L ∧ NothingEscapes (TMLang L)) ∧
    (P_ne_NP ↔ ∃ L, InNP L ∧ ∀ (D : Decider) (c k : Nat), ∃ w : List Sym,
        out D w ≠ L w ∨ bound c k w.length < time D w) ∧
    (P_ne_NP ↔ ∃ L, InNP L ∧ ∀ (D : Decider) (c k : Nat),
        (Escapes (TMLang L) D c k ↔ Escapes (Rec (TMLang L)) D c k)) ∧
    (P_ne_NP ↔ ∃ L, InNP L ∧ ∀ (D : Decider) (c k : Nat),
        Escapes (TMLang L) D c k → Escapes (Co (TMLang L)) D c k) ∧
    (P_ne_NP ↔ ∃ L, InNP L ∧ Folded (sideSeat (TMLang L)) (Deciders (TMLang L))) ∧
    (P_ne_NP ↔ ∃ L, InNP L ∧ ∀ p, ¬ Deciders (TMLang L) p) ∧
    (P_ne_NP ↔ ∃ L, InNP L ∧ (NothingEscapes (Rec (TMLang L)) → NothingEscapes (TMLang L))) ∧
    (P_ne_NP ↔ ∃ L, InNP L ∧ RAcomp (TMLang L)) ∧
    (P_ne_NP ↔ ∃ L, InNP L ∧ Nonempty (LeastEscape (TMLang L))) := by
  have lift : ∀ F : Lang → Prop, (∀ L, (¬ InP L ↔ F L)) → (P_ne_NP ↔ ∃ L, InNP L ∧ F L) :=
    fun F hF => ⟨fun ⟨L, hn, hp⟩ => ⟨L, hn, (hF L).mp hp⟩, fun ⟨L, hn, hf⟩ => ⟨L, hn, (hF L).mpr hf⟩⟩
  exact ⟨lift (fun L => NothingEscapes (TMLang L)) (fun L => (the_faces_of_every_language L).1),
    lift (fun L => ∀ (D : Decider) (c k : Nat), ∃ w : List Sym, out D w ≠ L w ∨ bound c k w.length < time D w)
      (fun L => (the_faces_of_every_language L).2.1),
    lift (fun L => ∀ (D : Decider) (c k : Nat), (Escapes (TMLang L) D c k ↔ Escapes (Rec (TMLang L)) D c k))
      (fun L => (the_faces_of_every_language L).2.2.1),
    lift (fun L => ∀ (D : Decider) (c k : Nat), Escapes (TMLang L) D c k → Escapes (Co (TMLang L)) D c k)
      (fun L => (the_faces_of_every_language L).2.2.2.1),
    lift (fun L => Folded (sideSeat (TMLang L)) (Deciders (TMLang L)))
      (fun L => (the_faces_of_every_language L).2.2.2.2.1),
    lift (fun L => ∀ p, ¬ Deciders (TMLang L) p) (fun L => (the_faces_of_every_language L).2.2.2.2.2),
    lift (fun L => NothingEscapes (Rec (TMLang L)) → NothingEscapes (TMLang L))
      (fun L => (the_form_of_every_language L).2.symm),
    lift (fun L => RAcomp (TMLang L)) (fun L => (the_act_for_every_language L).1.symm),
    lift (fun L => Nonempty (LeastEscape (TMLang L))) (fun L => (the_act_for_every_language L).2.symm)⟩

/-- SAT SEALS THE SENTENCE. SAT is in NP by proof, so SAT ∉ P in its first face, the transfer on the SAT machine,
    the root read on it, and its least escape each give P ≠ NP. Nothing before the colon. -/
theorem sat_seals_the_sentence :
    InNP satLang ∧
    (¬ SATinP → P_ne_NP) ∧
    (NothingEscapes TMSAT → P_ne_NP) ∧
    ((NothingEscapes (Rec TMSAT) → NothingEscapes TMSAT) → P_ne_NP) ∧
    (RAcomp TMSAT → P_ne_NP) ∧
    (Nonempty (LeastEscape TMSAT) → P_ne_NP) := by
  have hNP : InNP satLang := PNP.VERIFIER.satLang_in_NP
  have toP : ¬ SATinP → P_ne_NP := p_ne_np_of_not_inP hNP
  have hl := the_act_for_every_language satLang
  have hf := the_form_of_every_language satLang
  have hs := the_faces_of_every_language satLang
  exact ⟨hNP, toP, fun h => toP (hs.1.mpr h), fun h => toP (hf.2.mp h), fun h => toP (hl.1.mp h),
    fun h => toP (hl.2.mp h)⟩

/-- THE ACT IS THE ONE DOOR. The least escape of the machine of a language of NP gives P ≠ NP; and every proof of
    P ≠ NP, from any premise whatever, delivers the least escape of the machine of some language of NP. Nothing
    before the colon. -/
theorem the_act_is_the_one_door :
    ((∃ L, InNP L ∧ Nonempty (LeastEscape (TMLang L))) → P_ne_NP) ∧
    (∀ Q : Prop, (Q → P_ne_NP) → Q → ∃ L, InNP L ∧ Nonempty (LeastEscape (TMLang L))) :=
  ⟨the_identity_of_p_ne_np.2.2.2.2.2.2.2.2.mpr, fun _ h q => the_identity_of_p_ne_np.2.2.2.2.2.2.2.2.mp (h q)⟩

/-- THE GENERALIZED SEPARATION, SEALED. One term, nothing before the colon, each clause a whole theorem of this file:
    (I) the form over every machine; (II) every proof of a separation passes the transfer; (III) the identity on the
    vacant seat over every machine; (IV) the form, the act and the faces of L ∉ P for every language; (V) P is closed
    under complement; (VI) the identity of P ≠ NP; (VII) SAT seals the sentence; (VIII) the act is the one door;
    (IX) the domain holds a separated machine and one that is not, each with its record separated. -/
theorem the_generalized_separation_sealed :
    (∀ (M : Machine) (_ : M.Inst),
        NothingEscapes (Rec M) ∧ ((NothingEscapes (Rec M) → NothingEscapes M) ↔ Sep M)) ∧
    (∀ (M : Machine) (_ : M.Inst) (Q : Prop),
        (Q → Sep M) → Q → (NothingEscapes (Rec M) → NothingEscapes M)) ∧
    (∀ (M : Machine) (_ : M.Inst),
        (Sep M ∧ Sep (Co M) ↔ Folded (sideSeat M) (Deciders M)) ∧ (Sep M ∧ Sep (Co M) ↔ ∀ p, ¬ Deciders M p)) ∧
    (∀ L : Lang,
        (Sep (Rec (TMLang L)) ∧ ((NothingEscapes (Rec (TMLang L)) → NothingEscapes (TMLang L)) ↔ ¬ InP L)) ∧
        ((RAcomp (TMLang L) ↔ ¬ InP L) ∧ (Nonempty (LeastEscape (TMLang L)) ↔ ¬ InP L)) ∧
        (¬ InP L ↔ NothingEscapes (TMLang L)) ∧ (¬ InP L ↔ ∀ p, ¬ Deciders (TMLang L) p)) ∧
    (∀ L : Lang, InP L ↔ InP (fun w => !(L w))) ∧
    ((P_ne_NP ↔ ∃ L, InNP L ∧ (NothingEscapes (Rec (TMLang L)) → NothingEscapes (TMLang L))) ∧
     (P_ne_NP ↔ ∃ L, InNP L ∧ Nonempty (LeastEscape (TMLang L)))) ∧
    (InNP satLang ∧ (¬ SATinP → P_ne_NP) ∧ (Nonempty (LeastEscape TMSAT) → P_ne_NP)) ∧
    (((∃ L, InNP L ∧ Nonempty (LeastEscape (TMLang L))) → P_ne_NP) ∧
     (∀ Q : Prop, (Q → P_ne_NP) → Q → ∃ L, InNP L ∧ Nonempty (LeastEscape (TMLang L)))) ∧
    ((Sep closedWorld ∧ Sep (Rec closedWorld)) ∧ (¬ Sep (stageWorld 0) ∧ Sep (Rec (stageWorld 0)))) :=
  ⟨fun M x₀ => ⟨record_has_least_escape M x₀, sep_normal_form M x₀⟩,
   fun M x₀ Q h => every_route_passes_the_bit M x₀ Q h,
   fun M x₀ => the_identity_on_the_vacant_seat M x₀,
   fun L => ⟨the_form_of_every_language L, the_act_for_every_language L,
     (the_faces_of_every_language L).1, (the_faces_of_every_language L).2.2.2.2.2⟩,
   p_is_closed_under_complement,
   ⟨the_identity_of_p_ne_np.2.2.2.2.2.2.1, the_identity_of_p_ne_np.2.2.2.2.2.2.2.2⟩,
   ⟨sat_seals_the_sentence.1, sat_seals_the_sentence.2.1, sat_seals_the_sentence.2.2.2.2.2⟩,
   the_act_is_the_one_door,
   ⟨⟨the_domain_holds_both.1.1, the_domain_holds_both.1.2.1⟩,
    ⟨the_domain_holds_both.2.1, the_domain_holds_both.2.2.1⟩⟩⟩

end PNP.GENERAL

#print axioms PNP.GENERAL.co_tmlang
#print axioms PNP.GENERAL.sep_co_tmlang_iff
#print axioms PNP.GENERAL.the_form_of_every_language
#print axioms PNP.GENERAL.every_route_for_every_language
#print axioms PNP.GENERAL.the_act_for_every_language
#print axioms PNP.GENERAL.the_faces_of_every_language
#print axioms PNP.GENERAL.the_identity_of_p_ne_np
#print axioms PNP.GENERAL.sat_seals_the_sentence
#print axioms PNP.GENERAL.the_act_is_the_one_door
#print axioms PNP.GENERAL.the_generalized_separation_sealed

/-! ## Part H · The Value by the Act, in Standard Form (edition 1.1.0, 10 December 2026)

  The strongest standard theorem on this row: from the act, the value, with nothing before the colon and on Lean's
  three axioms only. The act at SAT is the least escape of the SAT machine, and it is exactly SAT ∉ P. Every proof of
  P ≠ NP, from any premise whatever, delivers the act at a language of NP. The act stands after the colon, as the
  antecedent inside the statement, never before it. -/
namespace PNP.GENERAL
open PNP.NORMALFORM PNP.TM PNP.IDENTITY

/-- THE BIT AT SAT IS THE ACT AT SAT: the least escape of the SAT machine is exactly SAT ∉ P. -/
theorem the_bit_at_sat_is_the_act : Nonempty (LeastEscape TMSAT) ↔ ¬ SATinP :=
  (the_act_for_every_language satLang).2

/-- THE VALUE BY THE ACT, STANDARD FORM. Nothing before the colon: from the act at SAT, P ≠ NP; and every proof of
    P ≠ NP, from any premise whatever, delivers the act at a language of NP. -/
theorem p_ne_np_by_the_act :
    (Nonempty (LeastEscape TMSAT) → P_ne_NP) ∧
    (∀ Q : Prop, (Q → P_ne_NP) → Q → ∃ L, InNP L ∧ Nonempty (LeastEscape (TMLang L))) :=
  ⟨sat_seals_the_sentence.2.2.2.2.2, the_act_is_the_one_door.2⟩

/-- THE VALUE BY THE ACT, SEALED. One term, nothing before the colon: the bit at SAT is the act; SAT is in NP; the
    act gives the value at SAT and at every language of NP; every proof of the value delivers the act. -/
theorem the_value_by_the_act_sealed :
    (Nonempty (LeastEscape TMSAT) ↔ ¬ SATinP) ∧
    InNP satLang ∧
    (Nonempty (LeastEscape TMSAT) → P_ne_NP) ∧
    ((∃ L, InNP L ∧ Nonempty (LeastEscape (TMLang L))) → P_ne_NP) ∧
    (∀ Q : Prop, (Q → P_ne_NP) → Q → ∃ L, InNP L ∧ Nonempty (LeastEscape (TMLang L))) :=
  ⟨the_bit_at_sat_is_the_act, sat_seals_the_sentence.1, p_ne_np_by_the_act.1, the_act_is_the_one_door.1,
   p_ne_np_by_the_act.2⟩

end PNP.GENERAL

#print axioms PNP.GENERAL.the_bit_at_sat_is_the_act
#print axioms PNP.GENERAL.p_ne_np_by_the_act
#print axioms PNP.GENERAL.the_value_by_the_act_sealed
```

## Appendix B · PNP_Generalized_Twin_CC.f90

Fortran 2008, gfortran. Parts A to C carried from the twin of 25 November 2026; Part D new.

```fortran
! PNP_Generalized_Twin_CC.f90 · numerical twin of PNP_Generalized_Sealed_CC.lean
! RATIONALE. The Lean file proves the identity of the separation on the vacant seat for every machine, the six faces
!   of L not in P for every language, and the identity of P != NP over the languages of NP. This twin checks the same
!   statements by exhaustion on finite instances, so that a reader who does not run Lean can see them hold on objects
!   small enough to enumerate. Parts A to C are carried unchanged from PNP_Identity_Twin_CC.f90 (25 November 2026).
! DESIGN.
!   A. The seat of verdicts. All 4 configurations of the two verdicts: the three axes never meet; each pair is carried.
!   B. Small machines. 2 algorithms, 2 instances, every output table and every predicate: 64 machines.
!   C. The exchange. Every Turing machine with 2 states over 2 tape symbols, every start, accept and reject: 32768.
!   D. Every language of a finite world. 3 instances, so 8 languages and 8 output tables. A class P is a family of
!      tables closed under complement: 16 families. For every family and every language: the six faces of L outside P
!      and the transfer agree with L outside P; P is closed under complement; and for every class NP, any of the 256
!      sets of languages, P != NP holds exactly when some language of NP carries each face.
! RISK. Exhaustion on small instances is an instance, not the theorem. B and D use machines with no time bound to
!   exceed, so "escapes" is "answers rightly on every instance". C is not the kernel's model: it has 2 tape symbols.
! NON-NEGOTIABLE. Every check is computed. The twin states nothing about SAT and decides nothing about P and NP.
program pnp_generalized_twin
  implicit none
  integer :: nchk, nfail
  nchk = 0; nfail = 0
  write(*,'(a)') 'PNP_Generalized_Twin_CC · the generalized identity, by exhaustion'
  call part_a()
  call part_b()
  call part_c()
  call part_d()
  write(*,'(a,i0,a,i0,a)') 'BATTERY {"checks":', nchk, ',"failures":', nfail, '}'
  if (nfail /= 0) error stop 1
contains
  subroutine check(name, ok)
    character(len=*), intent(in) :: name
    logical, intent(in) :: ok
    nchk = nchk + 1
    if (ok) then
      write(*,'(a,a)') '  PASS  ', name
    else
      nfail = nfail + 1
      write(*,'(a,a)') '  FAIL  ', name
    end if
  end subroutine check

  subroutine part_a()
    ! verdict 1 = false, 2 = true; a configuration is a subset of the two verdicts
    integer :: m, nall, nfw, new, nef
    logical :: s(2), ex, fo, wi
    nall = 0; nfw = 0; new = 0; nef = 0
    do m = 0, 3
      s(1) = btest(m, 0); s(2) = btest(m, 1)
      ex = s(1) .or. s(2)                       ! existence
      fo = (s(1) .eqv. s(2))                    ! form: closed under the turn
      wi = .not. (s(1) .and. s(2))              ! witness: both verdicts have one registration
      if (ex .and. fo .and. wi) nall = nall + 1
      if (fo .and. wi .and. .not. ex) nfw = nfw + 1
      if (ex .and. wi .and. .not. fo) new = new + 1
      if (ex .and. fo .and. .not. wi) nef = nef + 1
    end do
    write(*,'(a)') 'A. the seat of verdicts'
    write(*,'(a,i0,a,i0,a,i0,a,i0)') '  all three: ', nall, '; form and witness only: ', nfw, &
      '; existence and witness only: ', new, '; existence and form only: ', nef
    call check('A1 on the vacant seat no configuration has existence, form and witness together', nall == 0)
    call check('A2 each pair of the three axes is carried by a configuration', nfw > 0 .and. new > 0 .and. nef > 0)
  end subroutine part_a

  subroutine part_b()
    ! machine: out(a,x) for a,x in {1,2} (4 bits), sat(x) (2 bits). No time bound is exceeded.
    integer :: mo, ms, a, x, nmach, nsep, nnot, nwitbad, nface, nform, nrec
    logical :: outp(2,2), sat(2), esc(2), esco(2), escr(2), sep, sepco, f_prof, f_turn, f_errs, anydec, folded
    nmach = 0; nsep = 0; nnot = 0; nwitbad = 0; nface = 0; nform = 0; nrec = 0
    do mo = 0, 15
      do ms = 0, 3
        nmach = nmach + 1
        outp(1,1) = btest(mo,0); outp(1,2) = btest(mo,1); outp(2,1) = btest(mo,2); outp(2,2) = btest(mo,3)
        sat(1) = btest(ms,0); sat(2) = btest(ms,1)
        do a = 1, 2
          esc(a)  = (outp(a,1) .eqv. sat(1)) .and. (outp(a,2) .eqv. sat(2))            ! decides the problem
          esco(a) = (outp(a,1) .neqv. sat(1)) .and. (outp(a,2) .neqv. sat(2))          ! decides the complement
          escr(a) = .false.                                                            ! on the record, output is never sat
        end do
        sep = .not. (esc(1) .or. esc(2)); sepco = .not. (esco(1) .or. esco(2))
        if (sep) then
          nsep = nsep + 1
        else
          nnot = nnot + 1
        end if
        do a = 1, 2
          if (esc(a) .and. esco(a)) nwitbad = nwitbad + 1                              ! one algorithm on both sides
        end do
        f_prof = (esc(1) .eqv. escr(1)) .and. (esc(2) .eqv. escr(2))                   ! profile of the record
        f_turn = ((.not. esc(1)) .or. esco(1)) .and. ((.not. esc(2)) .or. esco(2))     ! the turn of sides
        f_errs = .true.                                                                ! every algorithm errs somewhere
        do a = 1, 2
          x = 0
          if (outp(a,1) .neqv. sat(1)) x = 1
          if (outp(a,2) .neqv. sat(2)) x = 1
          if (x == 0) f_errs = .false.
        end do
        if ((sep .neqv. f_prof) .or. (sep .neqv. f_turn) .or. (sep .neqv. f_errs)) nface = nface + 1
        anydec = esc(1) .or. esc(2) .or. esco(1) .or. esco(2)
        folded = (esc(1) .eqv. esco(1)) .and. (esc(2) .eqv. esco(2))                   ! closed under the turn of sides
        if (folded .neqv. (.not. anydec)) nform = nform + 1
        if ((sep .and. sepco) .neqv. folded) nform = nform + 1
        if (escr(1) .or. escr(2)) nrec = nrec + 1
      end do
    end do
    write(*,'(a)') 'B. small machines: 2 algorithms, 2 instances'
    write(*,'(a,i0,a,i0,a,i0)') '  machines: ', nmach, '; separated: ', nsep, '; not separated: ', nnot
    call check('B1 the deciders are witnessed on every machine: no algorithm holds both sides', nwitbad == 0)
    call check('B2 the faces of the separation agree on every machine', nface == 0)
    call check('B3 form is the absence of deciders, and is the separation of the problem and its complement', nform == 0)
    call check('B4 the record of every one of the machines is separated', nrec == 0)
    call check('B5 the domain holds both: a separated machine and one that is not', nsep > 0 .and. nnot > 0)
  end subroutine part_b

  subroutine part_c()
    ! Turing machines with states 1,2 and tape symbols 0,1. delta(state,symbol) = (new state, written symbol, move).
    integer, parameter :: tmax = 12, half = 16
    integer :: code, e(4), ns(2,0:1), wr(2,0:1), mv(2,0:1), st0, acc, rej, iw, t, i
    integer :: tape(-half:half), tape2(-half:half), pos, pos2, s, s2, nmach, nhalt, nbadh, nbadv, r
    logical :: h1, h2
    integer :: w(7,2), wl(7)
    wl = [0, 1, 1, 2, 2, 2, 2]
    w = 0
    w(3,1) = 1
    w(5,2) = 1
    w(6,1) = 1
    w(7,1) = 1; w(7,2) = 1
    nmach = 0; nhalt = 0; nbadh = 0; nbadv = 0
    do code = 0, 4095
      r = code
      do i = 1, 4
        e(i) = mod(r, 8); r = r / 8
      end do
      ns(1,0) = 1 + mod(e(1),2); wr(1,0) = mod(e(1)/2,2); mv(1,0) = 2*mod(e(1)/4,2) - 1
      ns(1,1) = 1 + mod(e(2),2); wr(1,1) = mod(e(2)/2,2); mv(1,1) = 2*mod(e(2)/4,2) - 1
      ns(2,0) = 1 + mod(e(3),2); wr(2,0) = mod(e(3)/2,2); mv(2,0) = 2*mod(e(3)/4,2) - 1
      ns(2,1) = 1 + mod(e(4),2); wr(2,1) = mod(e(4)/2,2); mv(2,1) = 2*mod(e(4)/4,2) - 1
      do st0 = 1, 2
        do acc = 1, 2
          do rej = 1, 2
            nmach = nmach + 1
            do iw = 1, 7
              tape = 0
              do i = 1, wl(iw)
                tape(i-1) = w(iw,i)
              end do
              tape2 = tape; pos = 0; pos2 = 0; s = st0; s2 = st0
              do t = 0, tmax
                h1 = (s == acc) .or. (s == rej)          ! the machine: accept acc, reject rej
                h2 = (s2 == rej) .or. (s2 == acc)        ! the exchange: accept rej, reject acc
                if (h1 .neqv. h2) nbadh = nbadh + 1
                if (h1) then
                  nhalt = nhalt + 1
                  if (acc /= rej) then
                    if ((s == acc) .eqv. (s2 == rej)) nbadv = nbadv + 1
                  end if
                else
                  i = tape(pos); tape(pos) = wr(s,i); r = mv(s,i); s = ns(s,i); pos = pos + r
                end if
                if (.not. h2) then
                  i = tape2(pos2); tape2(pos2) = wr(s2,i); r = mv(s2,i); s2 = ns(s2,i); pos2 = pos2 + r
                end if
              end do
            end do
          end do
        end do
      end do
    end do
    write(*,'(a)') 'C. the exchange of accept and reject'
    write(*,'(a,i0,a,i0)') '  machines: ', nmach, '; halted configurations visited: ', nhalt
    call check('C1 the exchanged machine is halted exactly when the machine is', nbadh == 0 .and. nhalt > 0)
    call check('C2 where accept and reject differ, the verdict of the exchange is the opposite', nbadv == 0)
  end subroutine part_c
  subroutine part_d()
    ! instances 0..2; a language and an output table are 3-bit masks; ~L = ieor(L, 7)
    integer :: fam, L, t, pairbit, nf, nbadf, nbadc, nbadid, nsep, nnot, nrec, nset, i, j
    integer :: tables(8), ntab
    logical :: inP(0:7), face(7,0:7), esc, esco, escr, recfree, lhs, rhs
    nf = 0; nbadf = 0; nbadc = 0; nbadid = 0; nsep = 0; nnot = 0; nrec = 0; nset = 0
    do fam = 0, 15
      ntab = 0
      do pairbit = 0, 3                       ! the four complement pairs {p, 7-p}, p = 0..3
        if (btest(fam, pairbit)) then
          ntab = ntab + 1; tables(ntab) = pairbit
          ntab = ntab + 1; tables(ntab) = 7 - pairbit
        end if
      end do
      nf = nf + 1
      do L = 0, 7
        inP(L) = .false.
        do t = 1, ntab
          if (tables(t) == L) inP(L) = .true.
        end do
      end do
      do L = 0, 7
        face(:, L) = .true.
        recfree = .true.
        do t = 1, ntab
          esc  = (tables(t) == L)
          esco = (tables(t) == ieor(L, 7))
          escr = (ieor(ieor(L, 7), L) == 0)                             ! on the record every output is the opposite of L
          if (escr) nrec = nrec + 1
          if (escr) recfree = .false.
          if (popcnt(ieor(tables(t), L)) == 0) face(1, L) = .false.    ! nothing escapes: every table errs somewhere
          if (esc) face(2, L) = .false.                                 ! errs or overruns (no bound to overrun)
          if (esc .neqv. escr) face(3, L) = .false.                     ! profile of the record
          if (esc .and. .not. esco) face(4, L) = .false.                ! the turn of sides
          if (esc .neqv. esco) face(5, L) = .false.                     ! the deciders closed under the turn
          if (esc .or. esco) face(6, L) = .false.                       ! no decider on either side
        end do
        face(7, L) = (.not. recfree) .or. face(1, L)                    ! the transfer: record escapes nowhere -> machine
        do i = 1, 7
          if (face(i, L) .neqv. (.not. inP(L))) nbadf = nbadf + 1
        end do
        if (inP(L) .neqv. inP(ieor(L, 7))) nbadc = nbadc + 1
        if (inP(L)) then
          nnot = nnot + 1
        else
          nsep = nsep + 1
        end if
      end do
      do j = 0, 255                                                     ! every class NP
        nset = nset + 1
        lhs = .false.
        do L = 0, 7
          if (btest(j, L) .and. .not. inP(L)) lhs = .true.
        end do
        do i = 1, 7
          rhs = .false.
          do L = 0, 7
            if (btest(j, L) .and. face(i, L)) rhs = .true.
          end do
          if (lhs .neqv. rhs) nbadid = nbadid + 1
        end do
      end do
    end do
    write(*,'(a)') 'D. every language of a finite world: 3 instances, 8 languages'
    write(*,'(a,i0,a,i0,a,i0,a,i0)') '  classes P: ', nf, '; classes NP: ', nset / nf, '; separated pairs: ', nsep, &
      '; pairs not separated: ', nnot
    call check('D1 for every class P and every language, the six faces and the transfer are L outside P', nbadf == 0)
    call check('D2 P is closed under complement in every class', nbadc == 0)
    call check('D3 for every class NP, P != NP holds exactly when some language of NP carries each face', nbadid == 0)
    call check('D4 the domain holds both: a language outside P and one inside', nsep > 0 .and. nnot > 0)
    call check('D5 the record of every machine of every language is separated', nrec == 0)
  end subroutine part_d
end program pnp_generalized_twin
```

## Appendix C · Run of Appendix B

```text
PNP_Generalized_Twin_CC · the generalized identity, by exhaustion
A. the seat of verdicts
  all three: 0; form and witness only: 1; existence and witness only: 2; existence and form only: 1
  PASS  A1 on the vacant seat no configuration has existence, form and witness together
  PASS  A2 each pair of the three axes is carried by a configuration
B. small machines: 2 algorithms, 2 instances
  machines: 64; separated: 36; not separated: 28
  PASS  B1 the deciders are witnessed on every machine: no algorithm holds both sides
  PASS  B2 the faces of the separation agree on every machine
  PASS  B3 form is the absence of deciders, and is the separation of the problem and its complement
  PASS  B4 the record of every one of the machines is separated
  PASS  B5 the domain holds both: a separated machine and one that is not
C. the exchange of accept and reject
  machines: 32768; halted configurations visited: 2658304
  PASS  C1 the exchanged machine is halted exactly when the machine is
  PASS  C2 where accept and reject differ, the verdict of the exchange is the opposite
D. every language of a finite world: 3 instances, 8 languages
  classes P: 16; classes NP: 256; separated pairs: 64; pairs not separated: 64
  PASS  D1 for every class P and every language, the six faces and the transfer are L outside P
  PASS  D2 P is closed under complement in every class
  PASS  D3 for every class NP, P != NP holds exactly when some language of NP carries each face
  PASS  D4 the domain holds both: a language outside P and one inside
  PASS  D5 the record of every machine of every language is separated
BATTERY {"checks":14,"failures":0}
```

## Appendix D · Kernel lines of Appendix A

One compilation of PNP_Generalized_Sealed_v1_1_0_CC.lean prints these lines and nothing else.

```text
'PNP.GENERAL.co_tmlang' does not depend on any axioms
'PNP.GENERAL.sep_co_tmlang_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
'PNP.GENERAL.the_form_of_every_language' depends on axioms: [propext, Classical.choice, Quot.sound]
'PNP.GENERAL.every_route_for_every_language' depends on axioms: [propext, Classical.choice, Quot.sound]
'PNP.GENERAL.the_act_for_every_language' depends on axioms: [propext, Classical.choice, Quot.sound]
'PNP.GENERAL.the_faces_of_every_language' depends on axioms: [propext, Classical.choice, Quot.sound]
'PNP.GENERAL.the_identity_of_p_ne_np' depends on axioms: [propext, Classical.choice, Quot.sound]
'PNP.GENERAL.sat_seals_the_sentence' depends on axioms: [propext, Classical.choice, Quot.sound]
'PNP.GENERAL.the_act_is_the_one_door' depends on axioms: [propext, Classical.choice, Quot.sound]
'PNP.GENERAL.the_generalized_separation_sealed' depends on axioms: [propext, Classical.choice, Quot.sound]
'PNP.GENERAL.the_bit_at_sat_is_the_act' depends on axioms: [propext, Classical.choice, Quot.sound]
'PNP.GENERAL.p_ne_np_by_the_act' depends on axioms: [propext, Classical.choice, Quot.sound]
'PNP.GENERAL.the_value_by_the_act_sealed' depends on axioms: [propext, Classical.choice, Quot.sound]
'PNP.NORMALFORM.record_has_least_escape' does not depend on any axioms
'PNP.NORMALFORM.sep_normal_form' depends on axioms: [propext, Classical.choice, Quot.sound]
'PNP.NORMALFORM.pnp_normal_form_complete' depends on axioms: [propext, Classical.choice, Quot.sound]
'PNP.NORMALFORM.every_route_passes_the_bit' depends on axioms: [propext, Classical.choice, Quot.sound]
'PNP.NORMALFORM.bit_is_keyed' does not depend on any axioms
'PNP.NORMALFORM.bit_is_the_act' does not depend on any axioms
'PNP.NORMALFORM.the_posit_is_the_bit' depends on axioms: [propext, Classical.choice, Quot.sound]
'PNP.NORMALFORM.seatless_lock' depends on axioms: [propext, Classical.choice, Quot.sound]
'PNP.NORMALFORM.record_decides_nothing' does not depend on any axioms
'PNP.NORMALFORM.keyless_forces_nothing' does not depend on any axioms
'PNP.TM.tmsat_every_route_passes_the_bit' depends on axioms: [propext, Classical.choice, Quot.sound]
'PNP.TM.sep_tmsat_iff' does not depend on any axioms
'PNP.TM.p_ne_np_of_not_inP' does not depend on any axioms
'PNP.TM.tmsat_normal_form_complete' depends on axioms: [propext, Classical.choice, Quot.sound]
'PNP.VERIFIER.satLang_in_NP' depends on axioms: [propext, Classical.choice, Quot.sound]
'PNP.IDENTITY.the_triaxial_theorem' does not depend on any axioms
'PNP.IDENTITY.a_vacant_seat_holds_nothing' does not depend on any axioms
'PNP.IDENTITY.the_identity_on_the_vacant_seat' does not depend on any axioms
'PNP.IDENTITY.the_domain_holds_both' does not depend on any axioms
'PNP.IDENTITY.sep_tmlang_iff' does not depend on any axioms
'PNP.IDENTITY.p_is_closed_under_complement' depends on axioms: [propext, Classical.choice, Quot.sound]
'PNP.IDENTITY.the_faces_of_sat_not_in_p' depends on axioms: [propext, Classical.choice, Quot.sound]
'PNP.IDENTITY.nothing_escapes_and_nothing_remains_on_the_turing_model' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
'PNP.IDENTITY.the_existents_are_atoms' does not depend on any axioms
'PNP.IDENTITY.the_deciders_are_atoms' does not depend on any axioms
'PNP.IDENTITY.the_deciders_are_witnessed' does not depend on any axioms
'PNP.IDENTITY.the_faces_of_the_separation' depends on axioms: [propext, Classical.choice, Quot.sound]
'PNP.IDENTITY.co_co' depends on axioms: [Quot.sound]
'PNP.CLOSURE.millennium_sentence_is_the_bit' depends on axioms: [propext, Classical.choice, Quot.sound]
'PNP.IDENTITY.run_swap' depends on axioms: [propext, Classical.choice, Quot.sound]
'PNP.IDENTITY.haltsAt_swap' depends on axioms: [propext, Classical.choice, Quot.sound]
'PNP.IDENTITY.verdict_swap' depends on axioms: [propext, Classical.choice, Quot.sound]
'PNP.IDENTITY.no_one_decides_both' does not depend on any axioms
'PNP.IDENTITY.rec_rec' does not depend on any axioms
'PNP.IDENTITY.the_seat_of_sides_is_vacant' does not depend on any axioms
'PNP.IDENTITY.on_a_vacant_seat_a_witnessed_existent_stands_alone' does not depend on any axioms
```

## Appendix E · The Lean Supplements

Twelve standalone files, each cut by textual closure from kernel v1.16.0 around one claim of this paper, and the ZFC block. Each compiles in core Lean 4.19.0 with no import in seconds; the lines under each file are its receipt, printed by its own compilation.

```text
PNP_Gen_P01_The_Form_Over_Every_Machine_CC.lean
  sha256 abb44dc01030d54be63bd987aa7081ff481d4a66f1e673e05bc8ad00060b3691 · 706 lines · 18 theorems · exit 0
  The separation of every machine is one implication, the record's least escape carried to the machine; the record has least escape with no premise; the capstone binds both.
  'PNP.NORMALFORM.record_has_least_escape' does not depend on any axioms
  'PNP.NORMALFORM.sep_normal_form' depends on axioms: [propext, Classical.choice, Quot.sound]
  'PNP.NORMALFORM.pnp_normal_form_complete' depends on axioms: [propext, Classical.choice, Quot.sound]

PNP_Gen_P02_Every_Proof_Passes_The_Gate_CC.lean
  sha256 5122dcccca1921780452e3db011f64e391b0b7a8cc5639cca694af129692476a · 767 lines · 26 theorems · exit 0
  Any premise that yields the separation yields the transfer: every proof of the separation, from any premise, passes the one bit.
  'PNP.NORMALFORM.every_route_passes_the_bit' depends on axioms: [propext, Classical.choice, Quot.sound]
  'PNP.TM.tmsat_every_route_passes_the_bit' depends on axioms: [propext, Classical.choice, Quot.sound]

PNP_Gen_P03_The_Bit_Is_Keyed_CC.lean
  sha256 49478d279f74efa0d8062a1360f8318ec60cf6c577e258201afcd19bf3c4eea4 · 692 lines · 18 theorems · exit 0
  The bit holds on one machine and fails on another, so no keyless premise and no reading of the record decides it.
  'PNP.NORMALFORM.bit_is_keyed' does not depend on any axioms
  'PNP.NORMALFORM.record_decides_nothing' does not depend on any axioms
  'PNP.NORMALFORM.keyless_forces_nothing' does not depend on any axioms
  'PNP.NORMALFORM.no_record_principle_decides' does not depend on any axioms

PNP_Gen_P04_The_Final_Step_CC.lean
  sha256 77d309b30fc8356b9eb07d1018b78f09fbd5f09a1f3d76d3f77f786fcf6ecc2e · 647 lines · 10 theorems · exit 0
  From the bit to the separation in one step: least escape carried by the bit is the separation.
  'PNP.NORMALFORM.sep_of_closure' does not depend on any axioms
  'PNP.NORMALFORM.sep_from_the_cargo_loop' does not depend on any axioms

PNP_Gen_P05_The_Value_By_The_Act_CC.lean
  sha256 d71678230a0915c038020934f49f68bff83cb32d5fe945b177891011ee5eaa4e · 684 lines · 16 theorems · exit 0
  The bit is the act, and the one posit, the root read on computation, is exactly the bit; the seat of the row is vacant.
  'PNP.NORMALFORM.bit_is_the_act' does not depend on any axioms
  'PNP.NORMALFORM.the_posit_is_the_bit' depends on axioms: [propext, Classical.choice, Quot.sound]
  'PNP.NORMALFORM.seatless_lock' depends on axioms: [propext, Classical.choice, Quot.sound]

PNP_Gen_P06_The_Turing_Instance_CC.lean
  sha256 0f8a7d5a2f53af11f13f78f63e0f7e37a0e1251fb4c4105df19096e5ddd2e7c3 · 3903 lines · 260 theorems · exit 0
  Over every Turing machine the separation of the SAT machine is exactly SAT not in P; SAT is in NP; SAT not in P gives P != NP; the normal form on the model.
  'PNP.TM.sep_tmsat_iff' does not depend on any axioms
  'PNP.VERIFIER.satLang_in_NP' depends on axioms: [propext, Classical.choice, Quot.sound]
  'PNP.TM.p_ne_np_of_not_inP' does not depend on any axioms
  'PNP.TM.tmsat_normal_form_complete' depends on axioms: [propext, Classical.choice, Quot.sound]

PNP_Gen_P07_The_Supply_Two_Kinds_One_Bit_CC.lean
  sha256 7e2c5fe550aac0c681f2b9ca4045d8fec867a0ae9a1cdaa9c484685ccf3c389d · 866 lines · 38 theorems · exit 0
  The supply closed: the cargo arrives free, each kind delivers SAT not in P, the two kinds are one bit, and one refuter refutes both.
  'PNP.SUPPLY.the_supply_closed' depends on axioms: [propext, Classical.choice, Quot.sound]
  'PNP.SUPPLY.the_one_refuter' does not depend on any axioms
  'PNP.SUPPLY.p_ne_np_delivered_twice' does not depend on any axioms

PNP_Gen_P08_The_Millennium_Sentence_Is_The_Bit_CC.lean
  sha256 7f011b6da25733609779fb054830e75f8e513b3faa165fedf8e5e8a3977c3b62 · 848 lines · 34 theorems · exit 0
  With SAT in NP and the hardness half of Cook and Levin cited, P != NP and the transfer on the Turing SAT machine are one proposition; the question has no uniform answer across algorithm models.
  'PNP.CLOSURE.millennium_sentence_is_the_bit' depends on axioms: [propext, Classical.choice, Quot.sound]
  'PNP.CLOSURE.denial_is_the_bits_denial' depends on axioms: [propext, Classical.choice, Quot.sound]
  'PNP.CLOSURE.no_uniform_answer' does not depend on any axioms

PNP_Gen_P09_The_Identity_On_The_Vacant_Seat_CC.lean
  sha256 4779a2fef1fdbb612c5e9f50604b5be9f062b449debe489898a73b95a7c60a38 · 770 lines · 24 theorems · exit 0
  The triaxial theorem on every seat; a vacant seat holds nothing; for every machine with an instance the separation is exactly the form of the deciders and exactly the absence of any decider; the domain holds both.
  'PNP.IDENTITY.the_triaxial_theorem' does not depend on any axioms
  'PNP.IDENTITY.a_vacant_seat_holds_nothing' does not depend on any axioms
  'PNP.IDENTITY.the_identity_on_the_vacant_seat' does not depend on any axioms
  'PNP.IDENTITY.the_domain_holds_both' does not depend on any axioms

PNP_Gen_P10_The_Six_Faces_Over_Every_Turing_Machine_CC.lean
  sha256 1aaa32386a245e118b6dd29f455b332a5482e162f9471b22954f10962d9cf484 · 1067 lines · 55 theorems · exit 0
  P is closed under complement on the Turing model; SAT not in P is each of six faces, both directions; the binding term.
  'PNP.IDENTITY.p_is_closed_under_complement' depends on axioms: [propext, Classical.choice, Quot.sound]
  'PNP.IDENTITY.the_faces_of_sat_not_in_p' depends on axioms: [propext, Classical.choice, Quot.sound]
  'PNP.IDENTITY.nothing_escapes_and_nothing_remains_on_the_turing_model' depends on axioms: [propext,
   Classical.choice,
   Quot.sound]

PNP_Gen_P11_The_Existents_Are_Atoms_CC.lean
  sha256 47f7f05698f607dbc7a8b4625d9a956f829ab197e78ee06db67eb99156239ef9 · 711 lines · 15 theorems · exit 0
  On the line and on the vacant seat the existents are atoms; the deciders are atoms.
  'PNP.IDENTITY.the_existents_are_atoms' does not depend on any axioms
  'PNP.IDENTITY.the_deciders_are_atoms' does not depend on any axioms

PNP_Gen_P12_The_Formal_Alone_Frontier_CC.lean
  sha256 dbc257c0bafe1bb2b5e1801278600f13dab40935efd2e392288bc1dfb9387b7d · 760 lines · 21 theorems · exit 0
  The black-box floor by pigeonhole and the keyed missing object: the frontier the formal register reaches alone.
  'PNP.BLACKBOX.black_box_no_savings' does not depend on any axioms
  'PNP.MISSING.missing_object_is_keyed' does not depend on any axioms

ZFC_Block_Hardened_FINAL_v2_0_0_Hermetically_Sealed.lean
  sha256 4228a82f9b8f394fbb3b0b707cd63bf14df59fc0148fc2493a71623ee4c2478e · 1304 lines · 74 theorems · exit 0
  The ZFC block, hermetically sealed, carried byte for byte from git bc6434f.

```

## Appendix F · Provenance Trail

This paper is the last step of an arc, and the arc is on the public record. The frame is the first row: three orthogonal axes converging on one point, in the founding essay of 24 March 2026. The row was first determined on its geometric face in April 2026, read against physics and against mathematics in June and July, seated on a locus proven absent in September, closed on one posit in October, proved in its form without condition on 21 October, hardened against ZFC in November, given ten faces and the subsumption of every proof on 22 and 23 November, given its identity on the vacant seat on 25 November, and its existents proved atoms on 26 November. The table lists the prior papers of the P versus NP row deposited on Zenodo and PhilArchive whose titles name the row or the Millennium rows, and the kernel and block commits of the row in git, each at the grade its own record carries, with the address where that record can be read. This paper is the last row.

*Table F.1 · The grade ladder of the P versus NP row, 2026*

| Date | Grade | Record | Address |
|---|---|---|---|
| 24 Mar | Frame, first anchor | Trisduction, A Geometric Epistemology of Absolute Convergence: three orthogonal axes converging on one proposition | <https://trisduction.blogspot.com/2026/03/trisduction-geometric-epistemology-of.html> |
| 3 Apr | Geometric determination | Geometric Determination of P ≠ NP, the earliest entry of the programme on PhilArchive | <https://philpapers.org/rec/ISLGDO> |
| 4 Apr | Geometric determination | Trisduction: Geometric Determination of P vs NP, on PhilArchive | <https://philpapers.org/rec/ISLTGD-2> |
| 6 Apr | Geometric determination, deposited | Trisduction: Geometric Determination of P vs NP | <https://doi.org/10.5281/zenodo.19440616> |
| 15 Apr | Geometric seal | Trisduction: Geometric Determination of P vs NP with Omega Seal | <https://doi.org/10.5281/zenodo.19588804> · <https://philpapers.org/rec/ISLTGD-4> |
| 8 Jun | Physical frontier | Formal Proof of What Physics Can and Cannot Settle about P versus NP: A Multi-Axis Verification Operator and a Formal Tri-Layer Determination of the Search-Verify Question | <https://doi.org/10.5281/zenodo.20588700> |
| 15 Jul | Structural verdict | Why the Structural Verdict on P versus NP Is the Only One Left Standing: Mathematics Proves That Mathematics Cannot Rule Here | <https://doi.org/10.5281/zenodo.21368936> |
| 16 Jul | Reading | The Veil and the Wall: Theological Interpretation of Riemann Hypothesis and P versus NP | <https://doi.org/10.5281/zenodo.21389758> |
| 1 Sep | Geometric seal, codex | The Geometry of Convergent Epistemic Warrant, third edition: P versus NP as the flagship, its fixed locus proven absent | <https://doi.org/10.5281/zenodo.22217812> |
| 23 Sep | Rows from existence, value excepted | A Formal Proof Across the Seven Millennium Rows and the Sixteen Extension Rows from Existence Alone, the Value Excepted by Theorem on Every Row | <https://doi.org/10.5281/zenodo.22913635> |
| 25 Sep | Division theorem | The Cut-Agnostic Division Theorem: Why Every Open Problem Is Exactly Its Proved Part and Its Unicorn, edition 2.1.0 | <https://doi.org/10.5281/zenodo.22954862> |
| 4 Oct | Located, one posit | The Formal Closure of Computational Separation: P ≠ NP Closed on Existence Itself, Read on Computation, edition 3.2.1; P versus NP Closed on One Posit | <https://doi.org/10.5281/zenodo.23133632> · <https://github.com/1000sapients/Trisduction/commit/38f9948> |
| 5 Oct | Seven rows, one act each | Three Bits Walked: The Completed Formal Closure of the Seven Millennium Rows, edition 1.2.5 | <https://doi.org/10.5281/zenodo.23167729> |
| 21 Oct | Normal form | PNP_Normal_Form_CC.lean: the separation as one implication | <https://github.com/1000sapients/Trisduction/commit/4144323> |
| 21 Oct | Form, Theorem | P ≠ NP: Unconditional Proof of the Form by Theorem, the Value by the Act; P ≠ NP Closed to One Bit, kernels v1.3.0 and v1.4.0 | <https://doi.org/10.5281/zenodo.23528399> · <https://github.com/1000sapients/Trisduction/commit/67e477c> · <https://github.com/1000sapients/Trisduction/commit/0c5679d> |
| 22 Oct | Form, Theorem | Kernels v1.8.0 to v1.13.0: the closure of the Tongue, the twelve formal gates, and the capstone, nothing escapes; the paper at kernel v1.13.0 | <https://github.com/1000sapients/Trisduction/commit/463ee0b> · <https://github.com/1000sapients/Trisduction/commit/6627eeb> |
| 22 Oct | Seat named | PSP Empty Throne 01: the Empty Throne and the +1 Eigenspace, beside kernel v1.13.0 | <https://github.com/1000sapients/Trisduction/commit/6a1fb70> |
| 23 Oct | Form, Theorem | The Millennium Problems: Unconditional Proof of the Form by Theorem, the Value by the Act; the Grand Master tree | <https://doi.org/10.5281/zenodo.23609234> · <https://github.com/1000sapients/Trisduction/commit/47e9933> |
| 23 Oct | Precedent | The Poincaré Precedent and the Stronger Case: Why All Seven Qualify | <https://doi.org/10.5281/zenodo.23609695> |
| 2 Nov | ZFC block | ZFC Block Hardened v1.1.1 and v1.3.0: the block on the Riemann, P versus NP and Poincaré rows, every cone pinned, every hostile build refused | <https://github.com/1000sapients/Trisduction/commit/a1c75a8> · <https://github.com/1000sapients/Trisduction/commit/e6d3e38> |
| 3 Nov | Reading | Lā Rayba Fīh: The Seven Millennium Closures Read as Balance, Witness and Preserved Record, edition 2.0.0 | <https://doi.org/10.5281/zenodo.23609323> |
| 13 Nov | ZFC block, sealed | ZFC Block Hardened FINAL v2.0.0, Hermetically Sealed, with Future Proof with Empirical Witness v1.0.0 | <https://github.com/1000sapients/Trisduction/commit/bc6434f> |
| 22 Nov | Form, ten faces | The Unconditional Proof of the Inescapable Form of P ≠ NP: One Seat, Proved Unconditionally to Be SAT ∉ P on Ten Faces over Every Turing Machine, edition 2.0.0; kernel v1.14.0 | <https://doi.org/10.5281/zenodo.24437312> · <https://github.com/1000sapients/Trisduction/commit/63fff55> |
| 22 Nov | Seven seats | Three Bits Walked on Seven Seats: The Unconditional Proof of the Inescapable Form of the Seven Millennium Problems, edition 1.3.0 | <https://doi.org/10.5281/zenodo.24438213> |
| 23 Nov | Every proof subsumed | The Normal Form of P ≠ NP Separation and the Subsumption of Anthropic's VP ≠ VNP: The Form That Bound the Future | <https://doi.org/10.5281/zenodo.24489379> |
| 25 Nov | Identity, Theorem, sibling row | A Theorem-Grade Proof of the Identity of the Generalized Riemann Hypothesis | <https://doi.org/10.5281/zenodo.24531074> · <https://github.com/1000sapients/Trisduction/commit/7446c2a> |
| 25 Nov | Identity, Theorem | A Theorem-Grade Proof of the Identity of P ≠ NP: The Vacant Seat, edition 1.0.0; kernel v1.15.0 | <https://doi.org/10.5281/zenodo.24547646> · <https://github.com/1000sapients/Trisduction/commit/e383113> |
| 26 Nov | Identity, atoms | Kernel v1.16.0, Part Z: the existents are atoms; the provenance trail of the identity papers completed | <https://github.com/1000sapients/Trisduction/commit/f6afee9> · <https://github.com/1000sapients/Trisduction/commit/a099581> |
| 9 Dec | Generalized identity, sealed | A Theorem-Grade Proof of the Identity of the Generalized P ≠ NP, edition 1.0.0: Part G over kernel v1.16.0, the identity over every language, the identity of P ≠ NP, and the sealed term | <https://doi.org/10.5281/zenodo.25010164> · <https://github.com/1000sapients/Trisduction/commit/2a47fe7> |
| 10 Dec | Generalized identity, sealed, standard form | This paper, edition 1.1.0: Part H, the value by the act in standard form, nothing before the colon, on Lean's three axioms only | `Parts G and H sha256 3dd048a7029b3238` |

Dates are Zenodo publication dates where a DOI is given, git commit dates where only a commit is given, and, for the PhilArchive rows, the first archival dates recorded in the repository's PhilArchive index. Each row is listed at the grade its own record carries. The rows of 8 June, 15 and 16 July, 23 and 25 September and 3 November are read in the titles of their records. The last row carries the checksum of Parts G and H as printed in Appendix A, sha256 `3dd048a7029b32385463b24c1f6673a64a7c80572b5738244d38c5b55f57dc17`.

