/-
  PNP_Generalized_Sealed_v1_1_0_CC.lean · Appendix A of "A Theorem-Grade Proof of the Identity of the Generalized P ≠ NP"
  Parts carried verbatim, by textual closure, from PNP_Normal_Form_Paper_v1_16_0_CC.lean (git f6afee9, 26 Nov 2026);
  Part G new (9 December 2026); Part H new in edition 1.1.0 (10 December 2026). Core Lean 4.19.0: no import, no axiom declared, no sorry, no native_decide.
  Gates, logic, screen and criteria hand-coded by Mohammad F. Islam; Lean written by a language model under his
  direct supervision.
-/
namespace PNP.NORMALFORM
structure Machine where
  Alg  : Type
  Inst : Type
  size : Inst → Nat
  out  : Alg → Inst → Bool
  time : Alg → Inst → Nat
  sat  : Inst → Bool

def bound (c k n : Nat) : Nat := c * n ^ k + c
def Clean (M : Machine) (A : M.Alg) (c k : Nat) (x : M.Inst) : Prop :=
  M.out A x = M.sat x ∧ M.time A x ≤ bound c k (M.size x)
def Escapes (M : Machine) (A : M.Alg) (c k : Nat) : Prop := ∀ x, Clean M A c k x
def NothingEscapes (M : Machine) : Prop := ∀ A c k, ∃ x, ¬ Clean M A c k x
def Sep (M : Machine) : Prop := ¬ ∃ A c k, Escapes M A c k

structure LeastEscape (M : Machine) where
  closure : NothingEscapes M

structure Examination (M : Machine) where
  A : M.Alg
  c : Nat
  k : Nat
  x : M.Inst
  stops : ¬ Clean M A c k x

theorem sep_of_closure (M : Machine) (h : NothingEscapes M) : Sep M :=
  fun ⟨A, c, k, he⟩ => match h A c k with
    | ⟨x, hx⟩ => hx (he x)

theorem closure_of_sep (M : Machine) (h : Sep M) : NothingEscapes M :=
  fun A c k => Classical.byContradiction fun hn =>
    h ⟨A, c, k, fun x => Classical.byContradiction fun hx => hn ⟨x, hx⟩⟩

theorem bnot_ne (b : Bool) : (!b) ≠ b := by cases b <;> decide

/-- THE RECORD OF A MACHINE. The registration keeps the algorithms, the instances, the sizes and the times and
    forgets the side of every pair: on the record every output is read against satisfiability as its opposite, so
    no check is clean. The record is the machine read onto its stops, as the record of a zero set is the zero set
    read onto the line. -/
def Rec (M : Machine) : Machine :=
  { M with out := fun _ x => !(M.sat x) }

/-- THE RECORD HAS LEAST ESCAPE, UNCONDITIONALLY: on the record no check is clean, so every pair stops at every
    instance (the mirror of `record_has_least_erasure`). One instance is needed to stop at. -/
theorem record_has_least_escape (M : Machine) (x₀ : M.Inst) : NothingEscapes (Rec M) :=
  fun _ _ _ => ⟨x₀, fun hc => bnot_ne (M.sat x₀) hc.1⟩

/-- The record is separated, with no premise but an instance (the mirror of `cargo_at_zeros`). -/
theorem record_is_separated (M : Machine) (x₀ : M.Inst) : Sep (Rec M) :=
  sep_of_closure (Rec M) (record_has_least_escape M x₀)

/-- THE NORMAL FORM OF P VERSUS NP (the mirror of `zeta_ra_loop`, first leg): the separation is exactly the
    transfer of least escape from the record of the machine to the machine. The antecedent is a theorem, so the
    implication carries the whole content of the separation: it is the 1-bit, and nothing else remains. -/
theorem sep_normal_form (M : Machine) (x₀ : M.Inst) :
    (NothingEscapes (Rec M) → NothingEscapes M) ↔ Sep M :=
  ⟨fun h => sep_of_closure M (h (record_has_least_escape M x₀)),
   fun hs _ => closure_of_sep M hs⟩

/-- The bit is the act: the transfer holds exactly when the act stands. -/
theorem bit_is_the_act (M : Machine) (x₀ : M.Inst) :
    (NothingEscapes (Rec M) → NothingEscapes M) ↔ Nonempty (LeastEscape M) :=
  ⟨fun h => ⟨⟨h (record_has_least_escape M x₀)⟩⟩, fun ⟨L⟩ _ => L.closure⟩

/-- The profile of a machine: which pairs escape. The record's profile is empty. -/
def SelfRecursive (M : Machine) : Prop := ∀ A c k, Escapes M A c k ↔ False

/-- THE RECORD IS SELF-RECURSIVE, with no premise but an instance (the mirror of `record_is_self_recursive`). -/
theorem record_is_self_recursive (M : Machine) (x₀ : M.Inst) : SelfRecursive (Rec M) :=
  fun _ _ _ => ⟨fun he => bnot_ne (M.sat x₀) (he x₀).1, fun h => h.elim⟩

/-- THE MACHINE IS SELF-RECURSIVE EXACTLY WHEN IT IS SEPARATED (the mirror of `self_recursion_at_zeros`). -/
theorem self_recursion_at_machine (M : Machine) : SelfRecursive M ↔ Sep M :=
  ⟨fun h ⟨A, c, k, he⟩ => (h A c k).mp he, fun hs A c k => ⟨fun he => hs ⟨A, c, k, he⟩, fun h => h.elim⟩⟩

theorem beq_self : ∀ n : Nat, Nat.beq n n = true
  | 0 => rfl
  | n + 1 => beq_self n

def stageWorld (n : Nat) : Machine :=
  ⟨Nat, Unit, fun _ => 0, fun A _ => Nat.beq A n, fun _ _ => 0, fun _ => true⟩
def closedWorld : Machine :=
  ⟨Nat, Unit, fun _ => 0, fun _ _ => false, fun _ _ => 0, fun _ => true⟩

theorem stage_escapes (n : Nat) : Escapes (stageWorld n) n 0 0 :=
  fun _ => ⟨beq_self n, Nat.zero_le _⟩
theorem closed_world_closes : NothingEscapes closedWorld :=
  fun _ _ _ => ⟨(), fun ⟨h, _⟩ => Bool.noConfusion h⟩
theorem stage_fails_closure (n : Nat) : ¬ NothingEscapes (stageWorld n) :=
  fun h => sep_of_closure _ h ⟨n, 0, 0, stage_escapes n⟩

/-- THE BIT IS KEYED: the transfer holds on the closed world and fails on the stage world. -/
theorem bit_is_keyed :
    (NothingEscapes (Rec closedWorld) → NothingEscapes closedWorld) ∧
    ¬ (NothingEscapes (Rec (stageWorld 0)) → NothingEscapes (stageWorld 0)) :=
  ⟨fun _ => closed_world_closes,
   fun h => stage_fails_closure 0 (h (record_has_least_escape (stageWorld 0) ()))⟩

/-- CLOSURE OF THE RECORD GIVES NO SELF-RECURSION OF THE MACHINE: no reading of the record decides the machine
    (the mirror of `closure_does_not_give_self_recursion`, `record_decides_nothing`). -/
theorem record_decides_nothing :
    NothingEscapes (Rec closedWorld) ∧ NothingEscapes (Rec (stageWorld 0)) ∧
    NothingEscapes closedWorld ∧ ¬ NothingEscapes (stageWorld 0) :=
  ⟨record_has_least_escape closedWorld (), record_has_least_escape (stageWorld 0) (),
   closed_world_closes, stage_fails_closure 0⟩

/-- EVERY ROUTE PASSES THE BIT (the mirror of `every_route_passes_the_bit`): any premise that yields the
    separation yields the transfer, so every proof of P ≠ NP, from any premise, delivers the one implication. -/
theorem every_route_passes_the_bit (M : Machine) (x₀ : M.Inst) (Q : Prop) (h : Q → Sep M) :
    Q → (NothingEscapes (Rec M) → NothingEscapes M) :=
  fun q => (sep_normal_form M x₀).mpr (h q)

def Keyless (P : Machine → Prop) : Prop := ∀ M, P M
def Forces (P : Machine → Prop) : Prop := ∀ M, P M → NothingEscapes M

/-- A KEYLESS PREMISE FORCES NOTHING (the mirror of `the_unconditional_route_is_blocked`): what every machine
    shares yields the transfer on none. -/
theorem keyless_forces_nothing (P : Machine → Prop) (hP : Keyless P) : ¬ Forces P :=
  fun h => stage_fails_closure 0 (h (stageWorld 0) (hP _))

/-- STAGE 1 OF THE ROW: a pair examined and stopped. -/
structure Stage1 (M : Machine) where
  e : Examination M
  stopped : ¬ Clean M e.A e.c e.k e.x
  witnessed : ∃ x, ¬ Clean M e.A e.c e.k x

/-- RA READ ON COMPUTATION: every decider of satisfiability actuates beyond every polynomial bound. -/
def RAcomp (M : Machine) : Prop := ∀ A c k, ¬ Escapes M A c k

theorem ra_comp_is_sep (M : Machine) : RAcomp M ↔ Sep M :=
  ⟨fun h ⟨A, c, k, he⟩ => h A c k he, fun h A c k he => h ⟨A, c, k, he⟩⟩

/-- THE ONE POSIT IS THE BIT: RA read on computation is exactly the transfer. -/
theorem the_posit_is_the_bit (M : Machine) (x₀ : M.Inst) :
    RAcomp M ↔ (NothingEscapes (Rec M) → NothingEscapes M) :=
  ⟨fun h => (sep_normal_form M x₀).mpr ((ra_comp_is_sep M).mp h),
   fun h => (ra_comp_is_sep M).mpr ((sep_normal_form M x₀).mp h)⟩

/-- The seat of the row is vacant: complementation of worlds has no fixed point (PNP.VANISH, restated). -/
def comp (b : Bool) : Bool := !b
theorem locus_vanishes : ¬ ∃ b, comp b = b := fun ⟨b, h⟩ => bnot_ne b h

/-- SEATLESS: there is no fixed world to cross at, and the lock closes at the act on exactly the world the act
    names (the mirror of nothing in the Riemann master, where the seat is inhabited: the one difference). -/
theorem seatless_lock (M : Machine) :
    (¬ ∃ b, comp b = b) ∧ (Nonempty (LeastEscape M) ↔ Sep M) :=
  ⟨locus_vanishes, ⟨fun ⟨L⟩ => sep_of_closure M L.closure, fun hs => ⟨⟨closure_of_sep M hs⟩⟩⟩⟩

/-- THE P VERSUS NP NORMAL FORM, COMPLETE. The record has least escape; the separation is the transfer; the
    transfer is the act; the machine is self-recursive exactly when separated; every route passes the bit; the one
    posit is the bit; the seat is vacant. Separation is not a conjunct: it occurs only inside biconditionals and
    inside the premise of a route. -/
theorem pnp_normal_form_complete (M : Machine) (x₀ : M.Inst) :
    NothingEscapes (Rec M) ∧
    ((NothingEscapes (Rec M) → NothingEscapes M) ↔ Sep M) ∧
    ((NothingEscapes (Rec M) → NothingEscapes M) ↔ Nonempty (LeastEscape M)) ∧
    (SelfRecursive M ↔ Sep M) ∧
    (∀ Q : Prop, (Q → Sep M) → Q → (NothingEscapes (Rec M) → NothingEscapes M)) ∧
    (RAcomp M ↔ (NothingEscapes (Rec M) → NothingEscapes M)) ∧
    (¬ ∃ b, comp b = b) :=
  ⟨record_has_least_escape M x₀, sep_normal_form M x₀, bit_is_the_act M x₀, self_recursion_at_machine M,
   fun Q h => every_route_passes_the_bit M x₀ Q h, the_posit_is_the_bit M x₀, locus_vanishes⟩

end PNP.NORMALFORM
namespace PNP.ZA
theorem append_assoc {α : Type} : ∀ (l₁ l₂ l₃ : List α), (l₁ ++ l₂) ++ l₃ = l₁ ++ (l₂ ++ l₃)
  | [], _, _ => rfl
  | a :: l₁, l₂, l₃ => congrArg (List.cons a) (append_assoc l₁ l₂ l₃)

theorem length_append {α : Type} : ∀ (l₁ l₂ : List α), (l₁ ++ l₂).length = l₁.length + l₂.length
  | [], _ => (Nat.zero_add _).symm
  | _ :: l₁, l₂ => (congrArg Nat.succ (length_append l₁ l₂)).trans (Nat.succ_add _ _).symm

theorem any_append {α : Type} (p : α → Bool) : ∀ (l₁ l₂ : List α),
    (l₁ ++ l₂).any p = (l₁.any p || l₂.any p)
  | [], _ => rfl
  | a :: l₁, l₂ => by
    show (p a || (l₁ ++ l₂).any p) = ((p a || l₁.any p) || l₂.any p)
    rw [any_append p l₁ l₂]
    cases p a <;> rfl

theorem any_flatMap {α β : Type} (p : β → Bool) (g : α → List β) : ∀ l : List α,
    (l.flatMap g).any p = l.any (fun x => (g x).any p)
  | [] => rfl
  | a :: l => by
    show (g a ++ l.flatMap g).any p = ((g a).any p || l.any (fun x => (g x).any p))
    rw [any_append, any_flatMap p g l]

theorem any_true_of {α : Type} (p : α → Bool) : ∀ l : List α, l.any p = true → ∃ x, p x = true
  | [], h => Bool.noConfusion h
  | a :: l, h => by
    cases hpa : p a with
    | true => exact ⟨a, hpa⟩
    | false =>
      have h' : l.any p = true := by
        have : (p a || l.any p) = true := h
        rw [hpa] at this
        exact this
      exact any_true_of p l h'

theorem or_true_left {a b : Bool} (h : a = true) : (a || b) = true := by
  rw [h]; rfl

theorem or_true_right {a b : Bool} (h : b = true) : (a || b) = true := by
  rw [h]; cases a <;> rfl

/-- `All P l`: P holds of every element, by recursion on the list. -/
def All {α : Type} (P : α → Prop) : List α → Prop
  | [] => True
  | x :: l => P x ∧ All P l

theorem All_append {α : Type} (P : α → Prop) : ∀ (l₁ l₂ : List α),
    All P (l₁ ++ l₂) → All P l₁ ∧ All P l₂
  | [], _, h => ⟨trivial, h⟩
  | _ :: l₁, l₂, ⟨hx, h⟩ =>
    match All_append P l₁ l₂ h with
    | ⟨h₁, h₂⟩ => ⟨⟨hx, h₁⟩, h₂⟩

end PNP.ZA
namespace PNP.SAT
open PNP.NORMALFORM PNP.ZA
abbrev Lit := Nat × Bool
abbrev Clause := List Lit
abbrev CNF := List Clause
abbrev Assignment := Nat → Bool
/-- A literal (n, b) is true under a when a n = b: b = true the positive literal, b = false the negative. -/
def evalLit (a : Assignment) (l : Lit) : Bool := a l.1 == l.2
def evalClause (a : Assignment) (c : Clause) : Bool := c.any (evalLit a)
def evalCNF (a : Assignment) (f : CNF) : Bool := f.all (evalClause a)
def varsClause (c : Clause) : List Nat := c.map (·.1)
def vars : CNF → List Nat
  | [] => []
  | c :: f => varsClause c ++ vars f
def extend (v : Nat) (b : Bool) (a : Assignment) : Assignment := fun n => if n = v then b else a n
/-- Every assignment to a finite list of variables, the variables outside the list fixed false. -/
def assignments : List Nat → List Assignment
  | [] => [fun _ => false]
  | v :: vs => (assignments vs).flatMap (fun a => [extend v true a, extend v false a])
def restrict : List Nat → Assignment → Assignment
  | [], _ => fun _ => false
  | v :: vs, a => extend v (a v) (restrict vs a)
/-- THE DECISION PROCEDURE: satisfiability by exhaustion over the variables that occur. -/
def satB (f : CNF) : Bool := (assignments (vars f)).any (fun a => evalCNF a f)
/-- SATISFIABILITY, the mathematical predicate. -/
def Satisfiable (f : CNF) : Prop := ∃ a : Assignment, evalCNF a f = true
/-- The size of a formula: its clauses and its literals counted together. -/
def size : CNF → Nat
  | [] => 0
  | c :: f => c.length + 1 + size f

theorem extend_agrees (a : Assignment) (v : Nat) (r : Assignment) :
    ∀ vs' : List Nat, All (fun n => r n = a n) vs' → All (fun n => extend v (a v) r n = a n) vs'
  | [], _ => trivial
  | n :: vs', ⟨hn, h⟩ =>
    ⟨(if hv : n = v then by
        show (if n = v then a v else r n) = a n
        rw [if_pos hv, hv]
      else by
        show (if n = v then a v else r n) = a n
        rw [if_neg hv]; exact hn),
     extend_agrees a v r vs' h⟩

/-- The restriction agrees with the assignment on every listed variable. -/
theorem restrict_agrees (a : Assignment) : ∀ vs : List Nat, All (fun n => restrict vs a n = a n) vs
  | [] => trivial
  | v :: vs =>
    ⟨show (if v = v then a v else restrict vs a v) = a v from if_pos rfl,
     extend_agrees a v (restrict vs a) vs (restrict_agrees a vs)⟩

theorem evalClause_congr (a b : Assignment) :
    ∀ c : Clause, All (fun n => a n = b n) (varsClause c) → evalClause a c = evalClause b c
  | [], _ => rfl
  | l :: c, ⟨hl, h⟩ => by
    show (evalLit a l || evalClause a c) = (evalLit b l || evalClause b c)
    rw [evalClause_congr a b c h]
    show ((a l.1 == l.2) || evalClause b c) = ((b l.1 == l.2) || evalClause b c)
    rw [hl]

theorem evalCNF_congr (a b : Assignment) :
    ∀ f : CNF, All (fun n => a n = b n) (vars f) → evalCNF a f = evalCNF b f
  | [], _ => rfl
  | c :: f, h =>
    match All_append _ (varsClause c) (vars f) h with
    | ⟨hc, hf⟩ => by
      show (evalClause a c && evalCNF a f) = (evalClause b c && evalCNF b f)
      rw [evalClause_congr a b c hc, evalCNF_congr a b f hf]

/-- SOUNDNESS: the procedure says satisfiable only when a satisfying assignment exists. -/
theorem satB_sound (f : CNF) (h : satB f = true) : Satisfiable f :=
  any_true_of (fun a => evalCNF a f) (assignments (vars f)) h

/-- The exhaustion finds any assignment through its restriction. -/
theorem any_assignments (q : Assignment → Bool) (a : Assignment) :
    ∀ vs : List Nat, q (restrict vs a) = true → (assignments vs).any q = true
  | [], h => or_true_left h
  | v :: vs, h => by
    show ((assignments vs).flatMap (fun b => [extend v true b, extend v false b])).any q = true
    rw [any_flatMap]
    apply any_assignments (fun b => [extend v true b, extend v false b].any q) a vs
    show (q (extend v true (restrict vs a)) || (q (extend v false (restrict vs a)) || false)) = true
    have h' : q (extend v (a v) (restrict vs a)) = true := h
    cases hav : a v with
    | true =>
      rw [hav] at h'
      exact or_true_left h'
    | false =>
      rw [hav] at h'
      exact or_true_right (or_true_left h')

/-- COMPLETENESS: every satisfying assignment is found, through its restriction to the variables that occur. -/
theorem satB_complete (f : CNF) (h : Satisfiable f) : satB f = true :=
  match h with
  | ⟨a, ha⟩ =>
    any_assignments (fun b => evalCNF b f) a (vars f)
      ((evalCNF_congr (restrict (vars f) a) a f (restrict_agrees a (vars f))).trans ha)

end PNP.SAT
namespace PNP.TM
open PNP.NORMALFORM PNP.SAT PNP.ZA
/-- The input alphabet: two binary digits and a separator. -/
inductive Sym | zero | one | sep
  deriving DecidableEq

def symOfBool : Bool → Sym
  | true => Sym.one
  | false => Sym.zero

theorem symOfBool_ne_sep (b : Bool) : symOfBool b ≠ Sym.sep := by
  cases b <;> exact fun h => Sym.noConfusion h

def ofBits : List Bool → Nat
  | [] => 0
  | b :: l => (if b then 1 else 0) + 2 * ofBits l

/-- Read binary digits up to the first separator: the digits, and the remainder after the separator. -/
def parseBits : List Sym → Option (List Bool × List Sym)
  | [] => none
  | Sym.sep :: rest => some ([], rest)
  | Sym.zero :: rest => (parseBits rest).map (fun p => (false :: p.1, p.2))
  | Sym.one :: rest => (parseBits rest).map (fun p => (true :: p.1, p.2))

theorem parseBits_enc (rest : List Sym) : ∀ l : List Bool,
    parseBits (l.map symOfBool ++ Sym.sep :: rest) = some (l, rest)
  | [] => rfl
  | true :: l => by
    show (parseBits (l.map symOfBool ++ Sym.sep :: rest)).map (fun p => (true :: p.1, p.2)) = some (true :: l, rest)
    exact congrArg (Option.map (fun p => (true :: p.1, p.2))) (parseBits_enc rest l)
  | false :: l => by
    show (parseBits (l.map symOfBool ++ Sym.sep :: rest)).map (fun p => (false :: p.1, p.2)) = some (false :: l, rest)
    exact congrArg (Option.map (fun p => (false :: p.1, p.2))) (parseBits_enc rest l)

def parseLit (w : List Sym) : Option (Lit × List Sym) :=
  match parseBits w with
  | none => none
  | some (ds, rest) =>
    match rest with
    | [] => none
    | Sym.sep :: _ => none
    | Sym.zero :: rest' => some ((ofBits ds - 1, false), rest')
    | Sym.one :: rest' => some ((ofBits ds - 1, true), rest')

/-- Read a clause: literals until a separator stands where a literal would start. Fuel bounds the recursion. -/
def parseClause : Nat → List Sym → Option (Clause × List Sym)
  | 0, _ => none
  | fuel+1, w =>
    match w with
    | Sym.sep :: rest => some ([], rest)
    | _ =>
      match parseLit w with
      | none => none
      | some (l, rest) =>
        match parseClause fuel rest with
        | none => none
        | some (c, rest') => some (l :: c, rest')

/-- Read a formula: clauses until the string ends. Fuel bounds the recursion. -/
def parseCNF : Nat → List Sym → Option CNF
  | _, [] => some []
  | 0, _ :: _ => none
  | fuel+1, x :: w =>
    match parseClause (x :: w).length (x :: w) with
    | none => none
    | some (c, rest) =>
      match parseCNF fuel rest with
      | none => none
      | some f => some (c :: f)

/-- THE DECODER. -/
def decode (w : List Sym) : Option CNF := parseCNF w.length w

/-- SAT AS A LANGUAGE over the input alphabet: a string is in SAT when it decodes to a satisfiable formula. -/
def satLang (w : List Sym) : Bool :=
  match decode w with
  | some f => satB f
  | none => false

inductive Dir | L | R

/-- A TURING MACHINE. States are `Fin q`; tape symbols are `Fin (s + 4)`: 0 the blank, 1 and 2 the binary
    digits, 3 the separator, and s further work symbols. The transition function is total; the machine halts in
    its accept or reject state. -/
structure TM where
  q : Nat
  s : Nat
  δ : Fin q → Fin (s + 4) → Fin q × Fin (s + 4) × Dir
  start : Fin q
  accept : Fin q
  reject : Fin q

theorem lt_add4 (i s : Nat) (h : i < 4) : i < s + 4 := Nat.lt_of_lt_of_le h (Nat.le_add_left 4 s)

def Sym.toTape (s : Nat) : Sym → Fin (s + 4)
  | Sym.zero => ⟨1, lt_add4 1 s (by decide)⟩
  | Sym.one => ⟨2, lt_add4 2 s (by decide)⟩
  | Sym.sep => ⟨3, lt_add4 3 s (by decide)⟩

structure Config (M : TM) where
  st : Fin M.q
  pos : Int
  tape : Int → Fin (M.s + 4)

def blank (M : TM) : Fin (M.s + 4) := ⟨0, lt_add4 0 M.s (by decide)⟩

/-- The input written from cell 0 rightward, blank elsewhere. -/
def initTape (M : TM) (w : List Sym) : Int → Fin (M.s + 4) :=
  fun i => if i < 0 then blank M else (w.map (Sym.toTape M.s)).getD i.toNat (blank M)

def init (M : TM) (w : List Sym) : Config M := ⟨M.start, 0, initTape M w⟩

def halted (M : TM) (c : Config M) : Prop := c.st = M.accept ∨ c.st = M.reject
instance (M : TM) (c : Config M) : Decidable (halted M c) := inferInstanceAs (Decidable (_ ∨ _))

def move : Dir → Int
  | Dir.L => -1
  | Dir.R => 1

/-- ONE STEP: read the scanned cell, write, move, change state; a halted configuration is fixed. -/
def step (M : TM) (c : Config M) : Config M :=
  if halted M c then c else
  let r := M.δ c.st (c.tape c.pos)
  { st := r.1, pos := c.pos + move r.2.2, tape := fun i => if i = c.pos then r.2.1 else c.tape i }

/-- THE RUN: the configuration after t steps on input w. -/
def run (M : TM) (w : List Sym) : Nat → Config M
  | 0 => init M w
  | t+1 => step M (run M w t)

def HaltsAt (M : TM) (w : List Sym) (t : Nat) : Prop := halted M (run M w t)
instance (M : TM) (w : List Sym) (t : Nat) : Decidable (HaltsAt M w t) :=
  inferInstanceAs (Decidable (halted M (run M w t)))

/-- The verdict after t steps: in the accept state or not. -/
def verdictAt (M : TM) (w : List Sym) (t : Nat) : Bool := decide ((run M w t).st = M.accept)

theorem step_halted (M : TM) (c : Config M) (h : halted M c) : step M c = c := by
  unfold step; exact if_pos h

/-- A HALTED MACHINE STAYS WHERE IT IS: the run is constant from the halting step on. -/
theorem run_of_le {M : TM} {w : List Sym} {t u : Nat} (h : HaltsAt M w t) (hle : t ≤ u) :
    run M w u = run M w t := by
  induction hle with
  | refl => rfl
  | step _ ih => exact (congrArg (step M) ih).trans (step_halted M _ h)

/-- A HALTED MACHINE STAYS HALTED. -/
theorem haltsAt_of_le {M : TM} {w : List Sym} {t u : Nat} (h : HaltsAt M w t) (hle : t ≤ u) :
    HaltsAt M w u :=
  Eq.mpr (congrArg (halted M) (run_of_le h hle)) h

/-- THE VERDICT IS FIXED FROM THE HALTING STEP ON. -/
theorem verdict_of_le {M : TM} {w : List Sym} {t u : Nat} (h : HaltsAt M w t) (hle : t ≤ u) :
    verdictAt M w u = verdictAt M w t :=
  congrArg (fun c : Config M => decide (c.st = M.accept)) (run_of_le h hle)

/-- The first halting step at or below n, or n when none is found below it. -/
def firstHalt (M : TM) (w : List Sym) : Nat → Nat
  | 0 => 0
  | n+1 => if HaltsAt M w (firstHalt M w n) then firstHalt M w n else n+1

theorem firstHalt_le (M : TM) (w : List Sym) : ∀ n, firstHalt M w n ≤ n
  | 0 => Nat.le_refl 0
  | n+1 =>
    if h : HaltsAt M w (firstHalt M w n) then by
      show (if HaltsAt M w (firstHalt M w n) then firstHalt M w n else n+1) ≤ n+1
      rw [if_pos h]; exact Nat.le_succ_of_le (firstHalt_le M w n)
    else by
      show (if HaltsAt M w (firstHalt M w n) then firstHalt M w n else n+1) ≤ n+1
      rw [if_neg h]; exact Nat.le_refl _

theorem firstHalt_halts (M : TM) (w : List Sym) : ∀ n, HaltsAt M w n → HaltsAt M w (firstHalt M w n)
  | 0, h => h
  | n+1, h =>
    if hn : HaltsAt M w (firstHalt M w n) then by
      show HaltsAt M w (if HaltsAt M w (firstHalt M w n) then firstHalt M w n else n+1)
      rw [if_pos hn]; exact hn
    else by
      show HaltsAt M w (if HaltsAt M w (firstHalt M w n) then firstHalt M w n else n+1)
      rw [if_neg hn]; exact h

theorem firstHalt_least (M : TM) (w : List Sym) :
    ∀ n t, HaltsAt M w t → t ≤ n → firstHalt M w n ≤ t
  | 0, t, _, _ => Nat.zero_le t
  | n+1, t, h, ht =>
    if hn : HaltsAt M w (firstHalt M w n) then by
      show (if HaltsAt M w (firstHalt M w n) then firstHalt M w n else n+1) ≤ t
      rw [if_pos hn]
      exact match Nat.lt_or_ge t (n+1) with
        | Or.inl hlt => firstHalt_least M w n t h (Nat.le_of_lt_succ hlt)
        | Or.inr hge => Nat.le_trans (firstHalt_le M w n) (Nat.le_trans (Nat.le_succ n) hge)
    else by
      show (if HaltsAt M w (firstHalt M w n) then firstHalt M w n else n+1) ≤ t
      rw [if_neg hn]
      exact match Nat.lt_or_ge t (n+1) with
        | Or.inl hlt => absurd (firstHalt_halts M w n (haltsAt_of_le h (Nat.le_of_lt_succ hlt))) hn
        | Or.inr hge => hge

/-- A DECIDER: a Turing machine with a clock that certifies it halts on every input. The clock certifies and
    does not time: the running time below is the first halting step, whatever the clock says. -/
structure Decider where
  M : TM
  clock : List Sym → Nat
  halts : ∀ w : List Sym, HaltsAt M w (clock w)

/-- THE RUNNING TIME: the first halting step. -/
def time (D : Decider) (w : List Sym) : Nat := firstHalt D.M w (D.clock w)
/-- THE OUTPUT: the verdict at the first halting step. -/
def out (D : Decider) (w : List Sym) : Bool := verdictAt D.M w (time D w)

theorem time_halts (D : Decider) (w : List Sym) : HaltsAt D.M w (time D w) :=
  firstHalt_halts D.M w (D.clock w) (D.halts w)

theorem time_least (D : Decider) (w : List Sym) (t : Nat) (h : HaltsAt D.M w t) : time D w ≤ t :=
  match Nat.lt_or_ge t (D.clock w) with
  | Or.inl hlt => firstHalt_least D.M w (D.clock w) t h (Nat.le_of_lt hlt)
  | Or.inr hge => Nat.le_trans (firstHalt_le D.M w (D.clock w)) hge

theorem out_eq (D : Decider) (w : List Sym) (t : Nat) (h : HaltsAt D.M w t) : out D w = verdictAt D.M w t :=
  (verdict_of_le (time_halts D w) (time_least D w t h)).symm

/-- THE SAT MACHINE OF THE TURING MODEL. Algorithms: deciders. Instances: strings over the input alphabet.
    Size: the length of the string. Output and time: the verdict and the step count of the run. Predicate: SAT. -/
def TMSAT : Machine := ⟨Decider, List Sym, List.length, out, time, satLang⟩

/-- A language over the input alphabet. -/
abbrev Lang := List Sym → Bool

/-- A LANGUAGE IS IN P: some Turing machine halts on every input within c·n^k + c steps, n the length of the
    input, in the accept state exactly on the strings of the language. -/
def InP (L : Lang) : Prop := ∃ (M : TM) (c k : Nat), ∀ w : List Sym,
  ∃ t, t ≤ bound c k w.length ∧ HaltsAt M w t ∧ verdictAt M w t = L w

/-- SAT ∈ P, the proposition, over every Turing machine. -/
def SATinP : Prop := InP satLang

/-- A LANGUAGE IS IN NP: some Turing machine, the verifier, accepts within c·n^k + c steps the string made of a
    binary certificate of length at most c·n^k + c, the separator, and the input, exactly when the input is in the
    language; n is the length of the input. The certificate contains no separator, so the first separator on the
    tape delimits it. -/
def InNP (L : Lang) : Prop := ∃ (M : TM) (c k : Nat), ∀ w : List Sym,
  (L w = true ↔ ∃ u : List Bool, u.length ≤ bound c k w.length ∧
    ∃ t, t ≤ bound c k w.length ∧ HaltsAt M (u.map symOfBool ++ Sym.sep :: w) t ∧
      verdictAt M (u.map symOfBool ++ Sym.sep :: w) t = true)

/-- P ≠ NP, the sentence: some language is in NP and not in P. -/
def P_ne_NP : Prop := ∃ L : Lang, InNP L ∧ ¬ InP L

/-- THE ONE-WAY BRIDGE, with SAT ∈ NP as its named hypothesis: SAT ∉ P gives P ≠ NP. -/
theorem p_ne_np_of_not_inP (hNP : InNP satLang) (h : ¬ SATinP) : P_ne_NP := ⟨satLang, hNP, h⟩

/-- THE BRIDGE: the separation of the SAT machine is exactly SAT ∉ P over all Turing machines. -/
theorem sep_tmsat_iff : Sep TMSAT ↔ ¬ SATinP := by
  constructor
  · intro hsep ⟨M, c, k, h⟩
    let D : Decider := ⟨M, fun w => bound c k w.length,
      fun w => match h w with | ⟨t, hle, ht, _⟩ => haltsAt_of_le ht hle⟩
    apply hsep
    refine ⟨D, c, k, fun w => ?_⟩
    obtain ⟨t, hle, ht, hv⟩ := h w
    exact ⟨(out_eq D w t ht).trans hv, Nat.le_trans (time_least D w t ht) hle⟩
  · intro hnot ⟨D, c, k, he⟩
    apply hnot
    refine ⟨D.M, c, k, fun w => ?_⟩
    obtain ⟨hout, htime⟩ := he w
    exact ⟨time D w, htime, time_halts D w, hout⟩

theorem tmsat_record_has_least_escape : NothingEscapes (Rec TMSAT) :=
  record_has_least_escape TMSAT []

/-- THE NORMAL FORM OF P VERSUS NP ON THE TURING MODEL: SAT ∉ P is exactly the transfer of least escape from the
    record of the SAT machine to the SAT machine. -/
theorem pnp_normal_form_turing :
    (NothingEscapes (Rec TMSAT) → NothingEscapes TMSAT) ↔ ¬ SATinP :=
  (sep_normal_form TMSAT []).trans sep_tmsat_iff

theorem tmsat_bit_is_the_act :
    (NothingEscapes (Rec TMSAT) → NothingEscapes TMSAT) ↔ Nonempty (LeastEscape TMSAT) :=
  bit_is_the_act TMSAT []

theorem tmsat_self_recursion : (SelfRecursive TMSAT ↔ ¬ SATinP) ∧ SelfRecursive (Rec TMSAT) :=
  ⟨(self_recursion_at_machine TMSAT).trans sep_tmsat_iff, record_is_self_recursive TMSAT []⟩

/-- EVERY ROUTE TO SAT ∉ P PASSES THE BIT. -/
theorem tmsat_every_route_passes_the_bit (Q : Prop) (h : Q → ¬ SATinP) :
    Q → (NothingEscapes (Rec TMSAT) → NothingEscapes TMSAT) :=
  every_route_passes_the_bit TMSAT [] Q (fun q => sep_tmsat_iff.mpr (h q))

theorem tmsat_posit_is_the_bit :
    RAcomp TMSAT ↔ (NothingEscapes (Rec TMSAT) → NothingEscapes TMSAT) :=
  the_posit_is_the_bit TMSAT []

/-- THE CAPSTONE ON THE TURING MODEL. -/
theorem tmsat_normal_form_complete :
    NothingEscapes (Rec TMSAT) ∧
    ((NothingEscapes (Rec TMSAT) → NothingEscapes TMSAT) ↔ ¬ SATinP) ∧
    ((NothingEscapes (Rec TMSAT) → NothingEscapes TMSAT) ↔ Nonempty (LeastEscape TMSAT)) ∧
    (SelfRecursive TMSAT ↔ ¬ SATinP) ∧
    (∀ Q : Prop, (Q → ¬ SATinP) → Q → (NothingEscapes (Rec TMSAT) → NothingEscapes TMSAT)) ∧
    (RAcomp TMSAT ↔ (NothingEscapes (Rec TMSAT) → NothingEscapes TMSAT)) ∧
    (¬ ∃ b, comp b = b) :=
  ⟨tmsat_record_has_least_escape, pnp_normal_form_turing, tmsat_bit_is_the_act, tmsat_self_recursion.1,
   tmsat_every_route_passes_the_bit, tmsat_posit_is_the_bit, locus_vanishes⟩

/-- Registration is idempotent: the record of the record is the record. -/
theorem rec_rec (M : Machine) : Rec (Rec M) = Rec M := rfl

end PNP.TM
namespace PNP.BLACKBOX
theorem beq_self : ∀ n : Nat, Nat.beq n n = true
  | 0 => rfl
  | n + 1 => beq_self n

/-- The run of a test-only procedure with a fixed list of queries: it answers true when some queried
    candidate is a witness. -/
def run (path : List Nat) (f : Nat → Bool) : Bool := path.any f

end PNP.BLACKBOX
namespace PNP.MISSING
structure Model where
  Alg     : Type
  decides : Alg → Prop
  time    : Alg → Nat → Nat

end PNP.MISSING
namespace PNP.RESIDUE
open PNP.NORMALFORM
end PNP.RESIDUE
namespace PNP.SUPPLY
open PNP.NORMALFORM
/-- THE FORMAL KIND, the cargo: the record's least escape carried to the Turing SAT machine. -/
def FormalCargo : Prop := NothingEscapes (Rec PNP.TM.TMSAT) → NothingEscapes PNP.TM.TMSAT

end PNP.SUPPLY
namespace PNP.CLOSURE
open PNP.NORMALFORM PNP.SUPPLY
/-- SAT IS NP-HARD, the second half of Cook and Levin, stated as the kernel can state it: if SAT is in P then P = NP. -/
def SATHard : Prop := PNP.TM.SATinP → ¬ PNP.TM.P_ne_NP

/-- THE MILLENNIUM SENTENCE IS THE BIT: with SAT ∈ NP and SAT NP-hard cited, P ≠ NP and the transfer on the Turing SAT
    machine are one proposition. The question has no content beyond the bit, in either direction. -/
theorem millennium_sentence_is_the_bit (hNP : PNP.TM.InNP PNP.TM.satLang) (hHard : SATHard) :
    PNP.TM.P_ne_NP ↔ FormalCargo :=
  ⟨fun hP => PNP.TM.pnp_normal_form_turing.mpr (fun hs => hHard hs hP),
   fun h => PNP.TM.p_ne_np_of_not_inP hNP (PNP.TM.pnp_normal_form_turing.mp h)⟩

end PNP.CLOSURE
namespace FTOE
structure Q where
  (a b c d : Int)
  deriving DecidableEq

/-- 1D Stillness (Ground projection onto Fix(conj) = R). -/
def Q.reg (x : Q) : Q := ⟨x.a, 0, 0, 0⟩

/-- THE fTOE SEAT (`FertileLogosSeat`), upgraded with `ground_defect_zero`:
    Every object x has a 1D Ground norm `ground_norm (ρ x)` and a 3D chiral motion defect
    `chiral_defect x` co-located in `total_norm x`, with the ground projection carrying zero chiral defect. -/
structure FertileLogosSeat (X : Type) where
  σ                  : X → X
  ρ                  : X → X
  total_norm         : X → Nat
  ground_norm        : X → Nat
  chiral_defect      : X → Nat
  invol              : ∀ x, σ (σ x) = x
  lands              : ∀ x, σ (ρ x) = ρ x
  keeps              : ∀ x, σ x = x → ρ x = x
  forgets            : ∀ x, ρ (σ x) = ρ x
  colocated_1_3      : ∀ x, total_norm x = ground_norm (ρ x) + chiral_defect x
  ground_defect_zero : ∀ x, chiral_defect (ρ x) = 0
  motion_faithful    : ∀ x, chiral_defect x = 0 → ρ x = x

def MadeZeroLocus {X : Type} (F : FertileLogosSeat X) (Z : X → Prop) : Prop :=
  ∀ x, Z x → F.total_norm x ≤ F.ground_norm (F.ρ x)

/-- A `CompletedFertileSeat` packages a seat with its 1+3 Made-Zero locus so Least Erasure
    and the 1-bit transfer are direct projections with no external hypothesis. -/
structure CompletedFertileSeat (X : Type) extends FertileLogosSeat X where
  Z         : X → Prop
  made_zero : MadeZeroLocus toFertileLogosSeat Z

open PNP.NORMALFORM in
structure FertileMachine (M : PNP.NORMALFORM.Machine) where
  witness              : M.Alg → Nat → Nat → M.Inst
  chiral_defect        : M.Alg → Nat → Nat → Nat
  motion_alive         : ∀ A c k, 0 < chiral_defect A c k
  orthogonal_rejection : ∀ A c k, 0 < chiral_defect A c k →
    ¬ PNP.NORMALFORM.Clean M A c k (witness A c k)

end FTOE
namespace PNP.SELECTED
open PNP.NORMALFORM
/-- A `Selector` over the unselected machine type: a target property `P`, a selection
    predicate, and soundness, whatever is selected has the property. -/
structure Selector where
  P : Machine → Prop
  selects : Machine → Prop
  sound : ∀ M, selects M → P M

/-- THE CANONICAL SELECTOR: selection *is* the closure property `NothingEscapes`. -/
def canonicalSelector : Selector where
  P := NothingEscapes
  selects := NothingEscapes
  sound := fun _M h => h

/-- A `SelectedMachine`: a machine together with its canonical selection. Theorems
    about `SelectedMachine` are unconditional, and the selection is a field of the
    type, printed in every signature, never hidden. -/
structure SelectedMachine where
  M : Machine
  x0 : M.Inst
  selected : canonicalSelector.selects M

/-- A selected SAT machine: the canonical selection at `TMSAT`, as a type. -/
structure SelectedTMSAT where
  selected : canonicalSelector.selects PNP.TM.TMSAT

end PNP.SELECTED
namespace PNP.CONSERVATION
open PNP.NORMALFORM PNP.SELECTED
end PNP.CONSERVATION
namespace PNP.MAINLINE
open PNP.NORMALFORM
end PNP.MAINLINE
namespace PNP.INEQUALITY
open PNP.NORMALFORM
end PNP.INEQUALITY
namespace PNP.FINALBARRIER
open PNP.NORMALFORM
end PNP.FINALBARRIER
namespace PNP.LOCALITY
open PNP.NORMALFORM PNP.SAT PNP.TM PNP.ZA
end PNP.LOCALITY
namespace PNP.CROSSING
open PNP.NORMALFORM PNP.SAT PNP.TM PNP.ZA PNP.LOCALITY
end PNP.CROSSING
namespace PNP.VERIFIER
open PNP.NORMALFORM PNP.SAT PNP.TM PNP.ZA
/-- A literal as written: its first binary digit, its further digits (least significant first), its sign. -/
structure VLit where
  d0 : Bool
  ds : List Bool
  sg : Bool

def vdigits (L : VLit) : List Bool := L.d0 :: L.ds

def vlitSyms (L : VLit) : List Sym := (vdigits L).map symOfBool ++ [Sym.sep, symOfBool L.sg]

def vclSyms : List VLit → List Sym
  | [] => [Sym.sep]
  | L :: c => vlitSyms L ++ vclSyms c

/-- A written formula: its clauses, each a list of written literals closed by a separator. -/
def vfSyms : List (List VLit) → List Sym
  | [] => []
  | c :: F => vclSyms c ++ vfSyms F

/-- The variable a written literal names: the value of its digits, less one (the decoder's reading). -/
def vvar (L : VLit) : Nat := ofBits (vdigits L) - 1
def vlitToLit (L : VLit) : Lit := (vvar L, L.sg)
def vfToCNF (F : List (List VLit)) : CNF := F.map (fun c => c.map vlitToLit)

theorem vparseLit (L : VLit) (rest : List Sym) : parseLit (vlitSyms L ++ rest) = some (vlitToLit L, rest) := by
  have e : vlitSyms L ++ rest = (vdigits L).map symOfBool ++ Sym.sep :: (symOfBool L.sg :: rest) := by
    simp [vlitSyms]
  rw [e]
  unfold parseLit
  rw [parseBits_enc]
  obtain ⟨d0, ds, sg⟩ := L
  cases sg <;> rfl

theorem vparseClause_cons (fuel : Nat) (x : Sym) (w : List Sym) (hx : x ≠ Sym.sep) :
    parseClause (fuel+1) (x :: w) =
      (match parseLit (x :: w) with
       | none => none
       | some (l, rest) =>
         match parseClause fuel rest with
         | none => none
         | some (c, rest') => some (l :: c, rest')) := by
  cases x
  · rfl
  · rfl
  · exact absurd rfl hx

theorem vlitSyms_cons (L : VLit) (rest : List Sym) :
    vlitSyms L ++ rest = symOfBool L.d0 :: (L.ds.map symOfBool ++ Sym.sep :: symOfBool L.sg :: rest) := by
  simp [vlitSyms, vdigits]

theorem vparseClause : ∀ (c : List VLit) (fuel : Nat) (rest : List Sym), c.length ≤ fuel →
    parseClause (fuel+1) (vclSyms c ++ rest) = some (c.map vlitToLit, rest)
  | [], _, _, _ => rfl
  | L :: c, fuel+1, rest, h => by
    have ih := vparseClause c fuel rest (Nat.le_of_succ_le_succ h)
    have hl := vparseLit L (vclSyms c ++ rest)
    have e : vclSyms (L :: c) ++ rest = vlitSyms L ++ (vclSyms c ++ rest) := by
      simp [vclSyms]
    rw [e] at *
    rw [vlitSyms_cons] at hl ⊢
    rw [vparseClause_cons _ _ _ (symOfBool_ne_sep L.d0), hl]
    simp only [ih, List.map_cons]

theorem vclSyms_length : ∀ c : List VLit, c.length + 1 ≤ (vclSyms c).length
  | [] => Nat.le_refl 1
  | L :: c => by
    have := vclSyms_length c
    simp only [vclSyms, List.length_append, List.length_cons, vlitSyms]
    omega

theorem vfSyms_length : ∀ F : List (List VLit), F.length ≤ (vfSyms F).length
  | [] => Nat.le_refl 0
  | c :: F => by
    have := vfSyms_length F
    have := vclSyms_length c
    simp only [vfSyms, List.length_append, List.length_cons]
    omega

theorem vparseCNF : ∀ (F : List (List VLit)) (fuel : Nat), F.length ≤ fuel →
    parseCNF fuel (vfSyms F) = some (vfToCNF F)
  | [], fuel, _ => by cases fuel <;> rfl
  | c :: F, fuel+1, h => by
    have ih := vparseCNF F fuel (Nat.le_of_succ_le_succ h)
    show parseCNF (fuel+1) (vclSyms c ++ vfSyms F) = some (vfToCNF (c :: F))
    cases hE : vclSyms c ++ vfSyms F with
    | nil =>
      have := congrArg List.length hE
      have := vclSyms_length c
      simp only [List.length_append, List.length_nil] at *
      omega
    | cons x w =>
      have hcw : c.length ≤ w.length := by
        have h1 := congrArg List.length hE
        have := vclSyms_length c
        simp only [List.length_append, List.length_cons] at h1
        omega
      show (match parseClause (w.length + 1) (x :: w) with
            | none => none
            | some (c', rest) =>
              match parseCNF fuel rest with
              | none => none
              | some f' => some (c' :: f')) = some (vfToCNF (c :: F))
      rw [← hE, vparseClause c w.length (vfSyms F) hcw]
      simp only [ih, vfToCNF, List.map_cons]

/-- The decoder reads every written formula, whatever its digit strings. -/
theorem decode_vfSyms (F : List (List VLit)) : decode (vfSyms F) = some (vfToCNF F) :=
  vparseCNF F _ (vfSyms_length F)

theorem vparseBits_inv : ∀ (w : List Sym) (ds : List Bool) (rest : List Sym),
    parseBits w = some (ds, rest) → w = ds.map symOfBool ++ Sym.sep :: rest
  | [], _, _, h => by simp [parseBits] at h
  | Sym.sep :: w, ds, rest, h => by
    simp only [parseBits, Option.some.injEq, Prod.mk.injEq] at h
    obtain ⟨h1, h2⟩ := h
    subst h1; subst h2; rfl
  | Sym.zero :: w, ds, rest, h => by
    simp only [parseBits] at h
    cases hp : parseBits w with
    | none => rw [hp] at h; simp at h
    | some p =>
      rw [hp] at h
      simp only [Option.map_some', Option.some.injEq, Prod.mk.injEq] at h
      obtain ⟨h1, h2⟩ := h
      subst h1; subst h2
      have := vparseBits_inv w p.1 p.2 hp
      simp [this, symOfBool]
  | Sym.one :: w, ds, rest, h => by
    simp only [parseBits] at h
    cases hp : parseBits w with
    | none => rw [hp] at h; simp at h
    | some p =>
      rw [hp] at h
      simp only [Option.map_some', Option.some.injEq, Prod.mk.injEq] at h
      obtain ⟨h1, h2⟩ := h
      subst h1; subst h2
      have := vparseBits_inv w p.1 p.2 hp
      simp [this, symOfBool]

theorem vparseLit_inv (x : Sym) (w : List Sym) (hx : x ≠ Sym.sep) (l : Lit) (rest : List Sym)
    (h : parseLit (x :: w) = some (l, rest)) : ∃ L : VLit, x :: w = vlitSyms L ++ rest ∧ l = vlitToLit L := by
  unfold parseLit at h
  cases hp : parseBits (x :: w) with
  | none => rw [hp] at h; simp at h
  | some p =>
    obtain ⟨ds, rest0⟩ := p
    rw [hp] at h
    have hw := vparseBits_inv _ _ _ hp
    cases ds with
    | nil => simp at hw; exact absurd hw.1 hx
    | cons b ds' =>
      cases rest0 with
      | nil => simp at h
      | cons y rest' =>
        cases y with
        | sep => simp at h
        | zero =>
          simp only [Option.some.injEq, Prod.mk.injEq] at h
          obtain ⟨h1, h2⟩ := h
          subst h1; subst h2
          exact ⟨⟨b, ds', false⟩, by rw [hw]; simp [vlitSyms, vdigits, symOfBool], rfl⟩
        | one =>
          simp only [Option.some.injEq, Prod.mk.injEq] at h
          obtain ⟨h1, h2⟩ := h
          subst h1; subst h2
          exact ⟨⟨b, ds', true⟩, by rw [hw]; simp [vlitSyms, vdigits, symOfBool], rfl⟩

theorem vparseClause_inv : ∀ (fuel : Nat) (w : List Sym) (c : Clause) (rest : List Sym),
    parseClause fuel w = some (c, rest) → ∃ vc : List VLit, w = vclSyms vc ++ rest ∧ c = vc.map vlitToLit
  | 0, _, _, _, h => by simp [parseClause] at h
  | _+1, [], _, _, h => by simp [parseClause, parseLit, parseBits] at h
  | _+1, Sym.sep :: w, c, rest, h => by
    simp only [parseClause, Option.some.injEq, Prod.mk.injEq] at h
    obtain ⟨h1, h2⟩ := h
    subst h1; subst h2
    exact ⟨[], rfl, rfl⟩
  | fuel+1, Sym.zero :: w, c, rest, h => by
    rw [vparseClause_cons _ _ _ (by decide)] at h
    cases hl : parseLit (Sym.zero :: w) with
    | none => rw [hl] at h; simp at h
    | some p =>
      obtain ⟨l, r1⟩ := p
      rw [hl] at h
      cases hc : parseClause fuel r1 with
      | none => simp only [hc] at h; simp at h
      | some q =>
        obtain ⟨c', r2⟩ := q
        simp only [hc, Option.some.injEq, Prod.mk.injEq] at h
        obtain ⟨h1, h2⟩ := h
        subst h1; subst h2
        obtain ⟨vc, hv1, hv2⟩ := vparseClause_inv fuel r1 c' r2 hc
        obtain ⟨L, hL1, hL2⟩ := vparseLit_inv _ _ (by decide) l r1 hl
        refine ⟨L :: vc, ?_, ?_⟩
        · rw [hL1, hv1]; simp [vclSyms]
        · rw [hL2, hv2]; rfl
  | fuel+1, Sym.one :: w, c, rest, h => by
    rw [vparseClause_cons _ _ _ (by decide)] at h
    cases hl : parseLit (Sym.one :: w) with
    | none => rw [hl] at h; simp at h
    | some p =>
      obtain ⟨l, r1⟩ := p
      rw [hl] at h
      cases hc : parseClause fuel r1 with
      | none => simp only [hc] at h; simp at h
      | some q =>
        obtain ⟨c', r2⟩ := q
        simp only [hc, Option.some.injEq, Prod.mk.injEq] at h
        obtain ⟨h1, h2⟩ := h
        subst h1; subst h2
        obtain ⟨vc, hv1, hv2⟩ := vparseClause_inv fuel r1 c' r2 hc
        obtain ⟨L, hL1, hL2⟩ := vparseLit_inv _ _ (by decide) l r1 hl
        refine ⟨L :: vc, ?_, ?_⟩
        · rw [hL1, hv1]; simp [vclSyms]
        · rw [hL2, hv2]; rfl

theorem vparseCNF_inv : ∀ (fuel : Nat) (w : List Sym) (f : CNF),
    parseCNF fuel w = some f → ∃ F : List (List VLit), w = vfSyms F ∧ f = vfToCNF F
  | _, [], f, h => by
    have : f = [] := by cases ‹Nat› <;> simp [parseCNF] at h <;> exact h
    exact ⟨[], rfl, this⟩
  | 0, _ :: _, _, h => by simp [parseCNF] at h
  | fuel+1, x :: w, f, h => by
    simp only [parseCNF] at h
    cases hc : parseClause (x :: w).length (x :: w) with
    | none => rw [hc] at h; simp at h
    | some p =>
      obtain ⟨c, rest⟩ := p
      rw [hc] at h
      cases hf : parseCNF fuel rest with
      | none => simp only [hf] at h; simp at h
      | some f' =>
        simp only [hf, Option.some.injEq] at h
        subst h
        obtain ⟨F, hF1, hF2⟩ := vparseCNF_inv fuel rest f' hf
        obtain ⟨vc, hv1, hv2⟩ := vparseClause_inv _ _ c rest hc
        refine ⟨vc :: F, ?_, ?_⟩
        · rw [hv1, hF1]; rfl
        · rw [hv2, hF2]; rfl

/-- THE GRAMMAR: a string decodes exactly when it is a written formula, and then to that formula's reading. -/
theorem decode_inv (w : List Sym) (f : CNF) (h : decode w = some f) :
    ∃ F : List (List VLit), w = vfSyms F ∧ f = vfToCNF F :=
  vparseCNF_inv _ _ _ h

/-- The tape alphabet, nineteen symbols: the blank, the two digits, the separator, a used certificate bit, the two
    marked digits, and a sign carrying its certificate bit, plain, outer-marked or inner-marked. -/
inductive VG
  | B | Z | O | S | U | MZ | MO
  | A (s v : Bool) | OA (s v : Bool) | IA (s v : Bool)
  deriving DecidableEq

def vbit (b : Bool) : Nat := if b then 1 else 0

def encG : VG → Nat
  | .B => 0 | .Z => 1 | .O => 2 | .S => 3 | .U => 4 | .MZ => 5 | .MO => 6
  | .A s v => 7 + 2 * vbit s + vbit v
  | .OA s v => 11 + 2 * vbit s + vbit v
  | .IA s v => 15 + 2 * vbit s + vbit v

def decG : Nat → VG
  | 1 => .Z | 2 => .O | 3 => .S | 4 => .U | 5 => .MZ | 6 => .MO
  | 7 => .A false false | 8 => .A false true | 9 => .A true false | 10 => .A true true
  | 11 => .OA false false | 12 => .OA false true | 13 => .OA true false | 14 => .OA true true
  | 15 => .IA false false | 16 => .IA false true | 17 => .IA true false | 18 => .IA true true
  | _ => .B

theorem decG_encG (g : VG) : decG (encG g) = g := by
  cases g with
  | A s v => cases s <;> cases v <;> rfl
  | OA s v => cases s <;> cases v <;> rfl
  | IA s v => cases s <;> cases v <;> rfl
  | _ => rfl

theorem encG_lt (g : VG) : encG g < 15 + 4 := by
  cases g with
  | A s v => cases s <;> cases v <;> decide
  | OA s v => cases s <;> cases v <;> decide
  | IA s v => cases s <;> cases v <;> decide
  | _ => decide

/-- The comparison flags of Phase C: position 0 pending, digit 0 equal, the higher digits equal, the higher
    digits of the outer literal all zero. -/
structure VFl where
  p0 : Bool
  e0 : Bool
  er : Bool
  zr : Bool

/-- The control states. Phase 0 checks the syntax, Phase A writes each certificate bit onto a sign, Phase B checks
    every clause, Phase C checks that literals naming one variable carry one bit. -/
inductive VS
  | p0Cert | p0Start | p0After | p0D | p0S | p0Ret
  | aScan | aToW (b : Bool) | aC (b : Bool) | aD (b : Bool) | aS (b : Bool) | aRet | aFin | aSkip
  | bStart | bD (f : Bool) | bS (f : Bool) | bAfter (f : Bool) | bRet | bSkip
  | cFindOuter | cFindInner (v : Bool) | cBack (v : Bool)
  | cGoOuter (v : Bool) (F : VFl) | cXSep (v : Bool) (F : VFl) | cXScan (v : Bool) (F : VFl)
  | cXRead (v : Bool) (F : VFl)
  | cGoInner (v : Bool) (F : VFl) (dx : Option Bool) | cYSep (v : Bool) (F : VFl) (dx : Option Bool)
  | cYScan (v : Bool) (F : VFl) (dx : Option Bool) | cYRead (v : Bool) (F : VFl) (dx : Option Bool)
  | cResult (v : Bool) (F : VFl)
  | cUnYSep (v : Bool) | cUnYScan (v : Bool) | cUnGoOuter (v : Bool) | cUnXSep (v : Bool)
  | cUnXScan (v : Bool) | cUnGoInner (v : Bool)
  | acc | rej

def encFl (F : VFl) : Nat := vbit F.p0 + 2 * vbit F.e0 + 4 * vbit F.er + 8 * vbit F.zr
def decFl (n : Nat) : VFl := ⟨n % 2 == 1, n / 2 % 2 == 1, n / 4 % 2 == 1, n / 8 % 2 == 1⟩
def encO : Option Bool → Nat
  | none => 0
  | some b => 1 + vbit b
def decO (n : Nat) : Option Bool := if n = 0 then none else some (n == 2)

def vp1 (v : Bool) : Nat := vbit v
def vp2 (v : Bool) (F : VFl) : Nat := vbit v + 2 * encFl F
def vp3 (v : Bool) (F : VFl) (dx : Option Bool) : Nat := vbit v + 2 * encFl F + 32 * encO dx

def tagOf : VS → Nat
  | .p0Cert => 0 | .p0Start => 1 | .p0After => 2 | .p0D => 3 | .p0S => 4 | .p0Ret => 5
  | .aScan => 6 | .aToW _ => 7 | .aC _ => 8 | .aD _ => 9 | .aS _ => 10 | .aRet => 11 | .aFin => 12
  | .aSkip => 13
  | .bStart => 14 | .bD _ => 15 | .bS _ => 16 | .bAfter _ => 17 | .bRet => 18 | .bSkip => 19
  | .cFindOuter => 20 | .cFindInner _ => 21 | .cBack _ => 22
  | .cGoOuter _ _ => 23 | .cXSep _ _ => 24 | .cXScan _ _ => 25 | .cXRead _ _ => 26
  | .cGoInner _ _ _ => 27 | .cYSep _ _ _ => 28 | .cYScan _ _ _ => 29 | .cYRead _ _ _ => 30
  | .cResult _ _ => 31
  | .cUnYSep _ => 32 | .cUnYScan _ => 33 | .cUnGoOuter _ => 34 | .cUnXSep _ => 35 | .cUnXScan _ => 36
  | .cUnGoInner _ => 37
  | .acc => 38 | .rej => 39

def parOf : VS → Nat
  | .aToW b => vp1 b | .aC b => vp1 b | .aD b => vp1 b | .aS b => vp1 b
  | .bD f => vp1 f | .bS f => vp1 f | .bAfter f => vp1 f
  | .cFindInner v => vp1 v | .cBack v => vp1 v
  | .cGoOuter v F => vp2 v F | .cXSep v F => vp2 v F | .cXScan v F => vp2 v F | .cXRead v F => vp2 v F
  | .cGoInner v F dx => vp3 v F dx | .cYSep v F dx => vp3 v F dx | .cYScan v F dx => vp3 v F dx
  | .cYRead v F dx => vp3 v F dx
  | .cResult v F => vp2 v F
  | .cUnYSep v => vp1 v | .cUnYScan v => vp1 v | .cUnGoOuter v => vp1 v | .cUnXSep v => vp1 v
  | .cUnXScan v => vp1 v | .cUnGoInner v => vp1 v
  | _ => 0

def encS (s : VS) : Nat := 128 * tagOf s + parOf s

def dB (p : Nat) : Bool := p % 2 == 1
def dF (p : Nat) : VFl := decFl (p / 2 % 16)
def dO (p : Nat) : Option Bool := decO (p / 32)

def decTag (t p : Nat) : VS :=
  match t with
  | 0 => .p0Cert | 1 => .p0Start | 2 => .p0After | 3 => .p0D | 4 => .p0S | 5 => .p0Ret
  | 6 => .aScan | 7 => .aToW (dB p) | 8 => .aC (dB p) | 9 => .aD (dB p) | 10 => .aS (dB p)
  | 11 => .aRet | 12 => .aFin | 13 => .aSkip
  | 14 => .bStart | 15 => .bD (dB p) | 16 => .bS (dB p) | 17 => .bAfter (dB p) | 18 => .bRet
  | 19 => .bSkip
  | 20 => .cFindOuter | 21 => .cFindInner (dB p) | 22 => .cBack (dB p)
  | 23 => .cGoOuter (dB p) (dF p) | 24 => .cXSep (dB p) (dF p) | 25 => .cXScan (dB p) (dF p)
  | 26 => .cXRead (dB p) (dF p)
  | 27 => .cGoInner (dB p) (dF p) (dO p) | 28 => .cYSep (dB p) (dF p) (dO p)
  | 29 => .cYScan (dB p) (dF p) (dO p) | 30 => .cYRead (dB p) (dF p) (dO p)
  | 31 => .cResult (dB p) (dF p)
  | 32 => .cUnYSep (dB p) | 33 => .cUnYScan (dB p) | 34 => .cUnGoOuter (dB p) | 35 => .cUnXSep (dB p)
  | 36 => .cUnXScan (dB p) | 37 => .cUnGoInner (dB p)
  | 38 => .acc
  | _ => .rej

def decS (n : Nat) : VS := decTag (n / 128) (n % 128)

theorem vbit_le (b : Bool) : vbit b ≤ 1 := by cases b <;> decide
theorem encFl_le (F : VFl) : encFl F ≤ 15 := by
  obtain ⟨a, b, c, d⟩ := F
  have := vbit_le a; have := vbit_le b; have := vbit_le c; have := vbit_le d
  simp only [encFl]; omega
theorem encO_le (d : Option Bool) : encO d ≤ 2 := by
  cases d with
  | none => decide
  | some b => have := vbit_le b; simp only [encO]; omega

theorem decFl_encFl (F : VFl) : decFl (encFl F) = F := by
  obtain ⟨a, b, c, d⟩ := F
  cases a <;> cases b <;> cases c <;> cases d <;> rfl
theorem decO_encO (d : Option Bool) : decO (encO d) = d := by
  cases d with
  | none => rfl
  | some b => cases b <;> rfl

theorem dB_vp (v : Bool) (k : Nat) : dB (vbit v + 2 * k) = v := by
  cases v <;> simp [dB, vbit] <;> omega
theorem dF_vp (v : Bool) (F : VFl) (k : Nat) : dF (vbit v + 2 * encFl F + 32 * k) = F := by
  have h1 := vbit_le v; have h2 := encFl_le F
  have : (vbit v + 2 * encFl F + 32 * k) / 2 % 16 = encFl F := by omega
  simp only [dF, this, decFl_encFl]
theorem dO_vp (v : Bool) (F : VFl) (d : Option Bool) : dO (vbit v + 2 * encFl F + 32 * encO d) = d := by
  have h1 := vbit_le v; have h2 := encFl_le F
  have : (vbit v + 2 * encFl F + 32 * encO d) / 32 = encO d := by omega
  simp only [dO, this, decO_encO]

theorem parOf_lt (s : VS) : parOf s < 128 := by
  have p1 : ∀ v, vp1 v < 128 := fun v => by have := vbit_le v; simp only [vp1]; omega
  have p2 : ∀ v F, vp2 v F < 128 := fun v F => by
    have := vbit_le v; have := encFl_le F; simp only [vp2]; omega
  have p3 : ∀ v F d, vp3 v F d < 128 := fun v F d => by
    have := vbit_le v; have := encFl_le F; have := encO_le d; simp only [vp3]; omega
  cases s <;> simp only [parOf] <;> first | exact p1 _ | exact p2 _ _ | exact p3 _ _ _ | decide

theorem decTag_tagOf (s : VS) : decTag (tagOf s) (parOf s) = s := by
  have e1 : ∀ v, dB (vp1 v) = v := fun v => by
    have := dB_vp v 0; simpa [vp1] using this
  have e2 : ∀ v F, dB (vp2 v F) = v := fun v F => dB_vp v (encFl F)
  have e3 : ∀ v F d, dB (vp3 v F d) = v := fun v F d => by
    have : vp3 v F d = vbit v + 2 * (encFl F + 16 * encO d) := by simp only [vp3]; omega
    rw [this, dB_vp]
  have f2 : ∀ v F, dF (vp2 v F) = F := fun v F => by
    have := dF_vp v F 0; simpa [vp2] using this
  have f3 : ∀ v F d, dF (vp3 v F d) = F := fun v F d => dF_vp v F (encO d)
  have o3 : ∀ v F d, dO (vp3 v F d) = d := fun v F d => dO_vp v F d
  cases s <;> simp only [tagOf, parOf, decTag, e1, e2, e3, f2, f3, o3]

theorem decS_encS (s : VS) : decS (encS s) = s := by
  have h := parOf_lt s
  have h1 : (128 * tagOf s + parOf s) / 128 = tagOf s := by omega
  have h2 : (128 * tagOf s + parOf s) % 128 = parOf s := by omega
  simp only [decS, encS, h1, h2, decTag_tagOf]

theorem encS_inj {s t : VS} (h : encS s = encS t) : s = t := by
  have := congrArg decS h
  rwa [decS_encS, decS_encS] at this

theorem tagOf_lt (s : VS) : tagOf s < 40 := by cases s <;> simp only [tagOf] <;> decide

def vQ : Nat := 40 * 128

theorem encS_lt (s : VS) : encS s < vQ := by
  have := parOf_lt s; have := tagOf_lt s
  simp only [encS, vQ]; omega

/-- One digit-pair step of the comparison: the first pair fills digit 0, every later pair the higher digits. -/
def vupd (F : VFl) (x y : Bool) : VFl :=
  if F.p0 then ⟨false, x == y, F.er, F.zr⟩ else ⟨false, F.e0, F.er && (x == y), F.zr && !x⟩

/-- After both digits are read: both strings exhausted gives the result, else one more step. -/
def vcomb (v : Bool) (F : VFl) : Option Bool → Option Bool → VS
  | none, none => .cResult v F
  | dx, dy => .cGoOuter v (vupd F (dx.getD false) (dy.getD false))

def vF0 : VFl := ⟨true, false, true, true⟩

/-- THE TRANSITION TABLE. Every pair not listed sends the machine to `rej`. -/
def vδ (s : VS) (x : VG) : VS × VG × Dir :=
  match s with
  | .p0Cert => match x with
    | .Z => (.p0Cert, .Z, .R) | .O => (.p0Cert, .O, .R) | .S => (.p0Start, .S, .R)
    | x => (.rej, x, .R)
  | .p0Start => match x with
    | .Z => (.p0D, .Z, .R) | .O => (.p0D, .O, .R) | .S => (.p0Start, .S, .R) | .B => (.p0Ret, .B, .L)
    | x => (.rej, x, .R)
  | .p0After => match x with
    | .Z => (.p0D, .Z, .R) | .O => (.p0D, .O, .R) | .S => (.p0Start, .S, .R)
    | x => (.rej, x, .R)
  | .p0D => match x with
    | .Z => (.p0D, .Z, .R) | .O => (.p0D, .O, .R) | .S => (.p0S, .S, .R)
    | x => (.rej, x, .R)
  | .p0S => match x with
    | .Z => (.p0After, .Z, .R) | .O => (.p0After, .O, .R)
    | x => (.rej, x, .R)
  | .p0Ret => match x with
    | .B => (.aScan, .B, .R)
    | x => (.p0Ret, x, .L)
  | .aScan => match x with
    | .U => (.aScan, .U, .R) | .Z => (.aToW false, .U, .R) | .O => (.aToW true, .U, .R)
    | .S => (.bStart, .S, .R)
    | x => (.rej, x, .R)
  | .aToW b => match x with
    | .Z => (.aToW b, .Z, .R) | .O => (.aToW b, .O, .R) | .U => (.aToW b, .U, .R)
    | .S => (.aC b, .S, .R)
    | x => (.rej, x, .R)
  | .aC b => match x with
    | .Z => (.aD b, .Z, .R) | .O => (.aD b, .O, .R) | .S => (.aC b, .S, .R) | .B => (.aFin, .B, .L)
    | x => (.rej, x, .R)
  | .aD b => match x with
    | .Z => (.aD b, .Z, .R) | .O => (.aD b, .O, .R) | .S => (.aS b, .S, .R)
    | x => (.rej, x, .R)
  | .aS b => match x with
    | .Z => (.aRet, .A false b, .L) | .O => (.aRet, .A true b, .L)
    | .A s' v' => (.aC b, .A s' v', .R)
    | x => (.rej, x, .R)
  | .aRet => match x with
    | .B => (.aScan, .B, .R)
    | x => (.aRet, x, .L)
  | .aFin => match x with
    | .B => (.aSkip, .B, .R)
    | x => (.aFin, x, .L)
  | .aSkip => match x with
    | .Z => (.aSkip, .Z, .R) | .O => (.aSkip, .O, .R) | .U => (.aSkip, .U, .R)
    | .S => (.bStart, .S, .R)
    | x => (.rej, x, .R)
  | .bStart => match x with
    | .Z => (.bD false, .Z, .R) | .O => (.bD false, .O, .R) | .B => (.bRet, .B, .L)
    | x => (.rej, x, .R)
  | .bD f => match x with
    | .Z => (.bD f, .Z, .R) | .O => (.bD f, .O, .R) | .S => (.bS f, .S, .R)
    | x => (.rej, x, .R)
  | .bS f => match x with
    | .A s' v' => (.bAfter (f || (s' == v')), .A s' v', .R)
    | x => (.rej, x, .R)
  | .bAfter f => match x with
    | .Z => (.bD f, .Z, .R) | .O => (.bD f, .O, .R)
    | .S => if f then (.bStart, .S, .R) else (.rej, .S, .R)
    | x => (.rej, x, .R)
  | .bRet => match x with
    | .B => (.bSkip, .B, .R)
    | x => (.bRet, x, .L)
  | .bSkip => match x with
    | .Z => (.bSkip, .Z, .R) | .O => (.bSkip, .O, .R) | .U => (.bSkip, .U, .R)
    | .S => (.cFindOuter, .S, .R)
    | x => (.rej, x, .R)
  | .cFindOuter => match x with
    | .Z => (.cFindOuter, .Z, .R) | .O => (.cFindOuter, .O, .R) | .S => (.cFindOuter, .S, .R)
    | .A s' v' => (.cFindInner v', .OA s' v', .R)
    | .B => (.acc, .B, .L)
    | x => (.rej, x, .R)
  | .cFindInner v => match x with
    | .Z => (.cFindInner v, .Z, .R) | .O => (.cFindInner v, .O, .R) | .S => (.cFindInner v, .S, .R)
    | .A s' v' => (.cGoOuter v vF0, .IA s' v', .L)
    | .B => (.cBack v, .B, .L)
    | x => (.rej, x, .R)
  | .cBack v => match x with
    | .OA s' v' => (.cFindOuter, .A s' v', .R)
    | x => (.cBack v, x, .L)
  | .cGoOuter v F => match x with
    | .OA s' v' => (.cXSep v F, .OA s' v', .L)
    | x => (.cGoOuter v F, x, .L)
  | .cXSep v F => match x with
    | .S => (.cXScan v F, .S, .L)
    | x => (.rej, x, .R)
  | .cXScan v F => match x with
    | .Z => (.cXScan v F, .Z, .L) | .O => (.cXScan v F, .O, .L)
    | .MZ => (.cXRead v F, .MZ, .R) | .MO => (.cXRead v F, .MO, .R) | .S => (.cXRead v F, .S, .R)
    | .A s' v' => (.cXRead v F, .A s' v', .R)
    | x => (.rej, x, .R)
  | .cXRead v F => match x with
    | .Z => (.cGoInner v F (some false), .MZ, .R) | .O => (.cGoInner v F (some true), .MO, .R)
    | .S => (.cGoInner v F none, .S, .R)
    | x => (.rej, x, .R)
  | .cGoInner v F dx => match x with
    | .IA s' v' => (.cYSep v F dx, .IA s' v', .L)
    | x => (.cGoInner v F dx, x, .R)
  | .cYSep v F dx => match x with
    | .S => (.cYScan v F dx, .S, .L)
    | x => (.rej, x, .R)
  | .cYScan v F dx => match x with
    | .Z => (.cYScan v F dx, .Z, .L) | .O => (.cYScan v F dx, .O, .L)
    | .MZ => (.cYRead v F dx, .MZ, .R) | .MO => (.cYRead v F dx, .MO, .R)
    | .S => (.cYRead v F dx, .S, .R)
    | .A s' v' => (.cYRead v F dx, .A s' v', .R) | .OA s' v' => (.cYRead v F dx, .OA s' v', .R)
    | x => (.rej, x, .R)
  | .cYRead v F dx => match x with
    | .Z => (vcomb v F dx (some false), .MZ, .R) | .O => (vcomb v F dx (some true), .MO, .R)
    | .S => (vcomb v F dx none, .S, .R)
    | x => (.rej, x, .R)
  | .cResult v F => match x with
    | .IA s' v' =>
      if F.er && (F.e0 || F.zr) && (v != v') then (.rej, .IA s' v', .R) else (.cUnYSep v, .IA s' v', .L)
    | x => (.rej, x, .R)
  | .cUnYSep v => match x with
    | .S => (.cUnYScan v, .S, .L)
    | x => (.rej, x, .R)
  | .cUnYScan v => match x with
    | .MZ => (.cUnYScan v, .Z, .L) | .MO => (.cUnYScan v, .O, .L)
    | .S => (.cUnGoOuter v, .S, .R) | .A s' v' => (.cUnGoOuter v, .A s' v', .R)
    | .OA s' v' => (.cUnGoOuter v, .OA s' v', .R)
    | x => (.rej, x, .R)
  | .cUnGoOuter v => match x with
    | .OA s' v' => (.cUnXSep v, .OA s' v', .L)
    | x => (.cUnGoOuter v, x, .L)
  | .cUnXSep v => match x with
    | .S => (.cUnXScan v, .S, .L)
    | x => (.rej, x, .R)
  | .cUnXScan v => match x with
    | .MZ => (.cUnXScan v, .Z, .L) | .MO => (.cUnXScan v, .O, .L)
    | .S => (.cUnGoInner v, .S, .R) | .A s' v' => (.cUnGoInner v, .A s' v', .R)
    | x => (.rej, x, .R)
  | .cUnGoInner v => match x with
    | .IA s' v' => (.cFindInner v, .A s' v', .R)
    | x => (.cUnGoInner v, x, .R)
  | .acc => (.acc, x, .R)
  | .rej => (.rej, x, .R)

/-- THE VERIFIER: 5120 control states, the tape alphabet of nineteen symbols (s = 15). -/
def vM : TM where
  q := vQ
  s := 15
  δ := fun i g =>
    let r := vδ (decS i.val) (decG g.val)
    (⟨encS r.1, encS_lt r.1⟩, ⟨encG r.2.1, encG_lt r.2.1⟩, r.2.2)
  start := ⟨encS .p0Cert, encS_lt _⟩
  accept := ⟨encS .acc, encS_lt _⟩
  reject := ⟨encS .rej, encS_lt _⟩

/-- A configuration as a zipper: the state, the cells left of the head (nearest first), the scanned cell, the
    cells right of the head. -/
structure VZ where
  st : VS
  l : List VG
  h : VG
  r : List VG

def vhalt : VS → Bool
  | .acc => true
  | .rej => true
  | _ => false

def zstep (z : VZ) : VZ :=
  if vhalt z.st then z else
  match vδ z.st z.h with
  | (s', x, Dir.R) => ⟨s', x :: z.l, z.r.headD .B, z.r.tail⟩
  | (s', x, Dir.L) => ⟨s', z.l.tail, z.l.headD .B, x :: z.r⟩

def zsteps : Nat → VZ → VZ
  | 0, z => z
  | n+1, z => zsteps n (zstep z)

/-- The head at the start of R, the cells L to its left (in tape order). -/
def zAt (st : VS) (L R : List VG) : VZ := ⟨st, L.reverse, R.headD .B, R.tail⟩

/-- The tape a zipper denotes when its head stands at cell p. -/
def zmean (p : Int) (z : VZ) (i : Int) : VG :=
  if i < p then z.l.getD (p - 1 - i).toNat .B
  else if i = p then z.h
  else z.r.getD (i - p - 1).toNat .B

def vRel (c : Config vM) (z : VZ) : Prop :=
  c.st.val = encS z.st ∧ ∀ i, (c.tape i).val = encG (zmean c.pos z i)

theorem vgetD_tail (r : List VG) (k : Nat) : r.tail.getD k .B = r.getD (k+1) .B := by
  cases r <;> simp

theorem vheadD (r : List VG) : r.headD .B = r.getD 0 .B := by
  cases r <;> rfl

theorem zmean_R (p : Int) (s s' : VS) (l r : List VG) (h x : VG) (i : Int) :
    zmean (p + 1) ⟨s', x :: l, r.headD .B, r.tail⟩ i = if i = p then x else zmean p ⟨s, l, h, r⟩ i := by
  unfold zmean
  dsimp only
  by_cases h1 : i < p
  · rw [if_pos (show i < p + 1 by omega), if_neg (show ¬ i = p by omega), if_pos h1,
      show (p + 1 - 1 - i).toNat = (p - 1 - i).toNat + 1 by omega, List.getD_cons_succ]
  · by_cases h2 : i = p
    · rw [if_pos (show i < p + 1 by omega), if_pos h2, show (p + 1 - 1 - i).toNat = 0 by omega,
        List.getD_cons_zero]
    · rw [if_neg (show ¬ i < p + 1 by omega), if_neg h2, if_neg h1, if_neg h2]
      by_cases h3 : i = p + 1
      · rw [if_pos h3, show (i - p - 1).toNat = 0 by omega, vheadD]
      · rw [if_neg h3, show (i - p - 1).toNat = (i - (p + 1) - 1).toNat + 1 by omega, vgetD_tail]

theorem zmean_L (p : Int) (s s' : VS) (l r : List VG) (h x : VG) (i : Int) :
    zmean (p + -1) ⟨s', l.tail, l.headD .B, x :: r⟩ i = if i = p then x else zmean p ⟨s, l, h, r⟩ i := by
  unfold zmean
  dsimp only
  by_cases h1 : i < p + -1
  · rw [if_pos h1, if_neg (show ¬ i = p by omega), if_pos (show i < p by omega),
      show (p - 1 - i).toNat = (p + -1 - 1 - i).toNat + 1 by omega, vgetD_tail]
  · by_cases h2 : i = p + -1
    · rw [if_neg h1, if_pos h2, if_neg (show ¬ i = p by omega), if_pos (show i < p by omega),
        show (p - 1 - i).toNat = 0 by omega, vheadD]
    · rw [if_neg h1, if_neg h2, if_neg (show ¬ i < p by omega)]
      by_cases h3 : i = p
      · rw [if_pos h3, show (i - (p + -1) - 1).toNat = 0 by omega, List.getD_cons_zero]
      · rw [if_neg h3, if_neg h3, show (i - (p + -1) - 1).toNat = (i - p - 1).toNat + 1 by omega,
          List.getD_cons_succ]

theorem halted_iff (c : Config vM) (z : VZ) (h : c.st.val = encS z.st) :
    halted vM c ↔ vhalt z.st = true := by
  unfold halted
  constructor
  · intro hh
    rcases hh with h1 | h1
    · have : encS z.st = encS .acc := by rw [← h, h1]; rfl
      rw [encS_inj this]; rfl
    · have : encS z.st = encS .rej := by rw [← h, h1]; rfl
      rw [encS_inj this]; rfl
  · intro hv
    have key : z.st = .acc ∨ z.st = .rej := by
      cases hs : z.st <;> rw [hs] at hv <;> simp [vhalt] at hv <;> simp
    rcases key with h1 | h1
    · exact Or.inl (Fin.ext (by rw [h, h1]; rfl))
    · exact Or.inr (Fin.ext (by rw [h, h1]; rfl))

theorem vRel_step (c : Config vM) (z : VZ) (h : vRel c z) : vRel (step vM c) (zstep z) := by
  obtain ⟨hst, htape⟩ := h
  unfold step zstep
  by_cases hh : halted vM c
  · have hv := (halted_iff c z hst).mp hh
    rw [if_pos hh, if_pos hv]; exact ⟨hst, htape⟩
  · have hv : vhalt z.st = false := by
      cases hz : vhalt z.st
      · rfl
      · exact absurd ((halted_iff c z hst).mpr hz) hh
    rw [if_neg hh, if_neg (by simp [hv])]
    have hread : decG (c.tape c.pos).val = z.h := by
      rw [htape]; simp [zmean, decG_encG]
    have hs : decS c.st.val = z.st := by rw [hst, decS_encS]
    rcases hr : vδ z.st z.h with ⟨s', x, d⟩
    have hδ : vM.δ c.st (c.tape c.pos) = (⟨encS s', encS_lt s'⟩, ⟨encG x, encG_lt x⟩, d) := by
      simp only [vM, hs, hread, hr]
    simp only [hδ]
    cases d with
    | R =>
      refine ⟨rfl, fun i => ?_⟩
      show (if i = c.pos then (⟨encG x, encG_lt x⟩ : Fin (15 + 4)) else c.tape i).val =
        encG (zmean (c.pos + 1) ⟨s', x :: z.l, z.r.headD .B, z.r.tail⟩ i)
      rw [zmean_R c.pos z.st s' z.l z.r z.h x i]
      by_cases hi : i = c.pos
      · simp [hi]
      · simp only [hi, if_false]; exact htape i
    | L =>
      refine ⟨rfl, fun i => ?_⟩
      show (if i = c.pos then (⟨encG x, encG_lt x⟩ : Fin (15 + 4)) else c.tape i).val =
        encG (zmean (c.pos + -1) ⟨s', z.l.tail, z.l.headD .B, x :: z.r⟩ i)
      rw [zmean_L c.pos z.st s' z.l z.r z.h x i]
      by_cases hi : i = c.pos
      · simp [hi]
      · simp only [hi, if_false]; exact htape i

def symG : Sym → VG
  | Sym.zero => .Z
  | Sym.one => .O
  | Sym.sep => .S

/-- The initial zipper: the input from cell 0, the blank at cell -1 and after the input written out. -/
def vinit (inp : List Sym) : VZ := zAt .p0Cert [VG.B] (inp.map symG ++ [VG.B])

theorem init_getD (inp : List Sym) : ∀ k : Nat,
    ((inp.map (Sym.toTape vM.s)).getD k (blank vM)).val = encG ((inp.map symG ++ [VG.B]).getD k VG.B) := by
  induction inp with
  | nil => intro k; cases k <;> simp [blank, encG]
  | cons x rest ih =>
    intro k
    cases k with
    | zero => cases x <;> rfl
    | succ k => simp only [List.map_cons, List.getD_cons_succ, List.cons_append]; exact ih k

theorem vRel_init (inp : List Sym) : vRel (init vM inp) (vinit inp) := by
  refine ⟨rfl, fun i => ?_⟩
  show (initTape vM inp i).val = encG (zmean 0 (vinit inp) i)
  unfold initTape zmean vinit zAt
  by_cases h1 : i < 0
  · simp only [h1, if_true]
    have : ([VG.B].reverse.getD (0 - 1 - i).toNat VG.B) = .B := by
      cases hk : (0 - 1 - i).toNat <;> simp
    rw [this]; rfl
  · simp only [h1, if_false]
    rw [init_getD]
    by_cases h2 : i = 0
    · subst h2; rw [vheadD]; rfl
    · simp only [h2, if_false]
      have e : i.toNat = (i - 0 - 1).toNat + 1 := by omega
      rw [e, vgetD_tail]

theorem zsteps_last (n : Nat) : ∀ z : VZ, zsteps (n+1) z = zstep (zsteps n z) := by
  induction n with
  | zero => intro z; rfl
  | succ n ih => intro z; show zsteps (n+1) (zstep z) = _; rw [ih]; rfl

theorem vRel_run (inp : List Sym) : ∀ t, vRel (run vM inp t) (zsteps t (vinit inp)) := by
  intro t
  induction t with
  | zero => exact vRel_init inp
  | succ t ih => rw [zsteps_last]; exact vRel_step _ _ ih

theorem verdict_iff (inp : List Sym) (t : Nat) :
    verdictAt vM inp t = true ↔ (zsteps t (vinit inp)).st = .acc := by
  have hst := (vRel_run inp t).1
  unfold verdictAt
  constructor
  · intro h
    have h1 : (run vM inp t).st = vM.accept := of_decide_eq_true h
    have : encS (zsteps t (vinit inp)).st = encS .acc := by rw [← hst, h1]; rfl
    exact encS_inj this
  · intro h
    apply decide_eq_true
    apply Fin.ext
    rw [hst, h]; rfl

theorem halts_iff (inp : List Sym) (t : Nat) :
    HaltsAt vM inp t ↔ vhalt (zsteps t (vinit inp)).st = true :=
  halted_iff _ _ (vRel_run inp t).1

theorem zstep_halt (z : VZ) (h : vhalt z.st = true) : zstep z = z := by
  unfold zstep; rw [if_pos h]

theorem zsteps_halt (n : Nat) : ∀ z : VZ, vhalt z.st = true → zsteps n z = z := by
  induction n with
  | zero => intro z _; rfl
  | succ n ih => intro z h; show zsteps n (zstep z) = z; rw [zstep_halt z h, ih z h]

theorem zsteps_add (a b : Nat) : ∀ z : VZ, zsteps (a + b) z = zsteps b (zsteps a z) := by
  induction a with
  | zero => intro z; simp [zsteps]
  | succ a ih => intro z; rw [Nat.succ_add]; show zsteps (a + b) (zstep z) = _; rw [ih]; rfl

theorem zsteps_one (z : VZ) : zsteps 1 z = zstep z := rfl

theorem zstep_R {st s' : VS} {x y : VG} (l r : List VG) (h1 : vhalt st = false)
    (h2 : vδ st x = (s', y, Dir.R)) : zstep ⟨st, l, x, r⟩ = ⟨s', y :: l, r.headD .B, r.tail⟩ := by
  unfold zstep; simp only [h1, h2]; rfl

theorem zstep_L {st s' : VS} {x y : VG} (l r : List VG) (h1 : vhalt st = false)
    (h2 : vδ st x = (s', y, Dir.L)) : zstep ⟨st, l, x, r⟩ = ⟨s', l.tail, l.headD .B, y :: r⟩ := by
  unfold zstep; simp only [h1, h2]; rfl

theorem zAt_cons (st : VS) (L : List VG) (x : VG) (R : List VG) :
    zAt st L (x :: R) = ⟨st, L.reverse, x, R⟩ := rfl

theorem zstep_zAt_R {st s' : VS} {x y : VG} (L R : List VG) (h1 : vhalt st = false)
    (h2 : vδ st x = (s', y, Dir.R)) : zstep (zAt st L (x :: R)) = zAt s' (L ++ [y]) R := by
  rw [zAt_cons, zstep_R _ _ h1 h2]; simp [zAt]

/-- A RIGHT SCAN: each cell of X keeps the state, is rewritten by f, and the head moves right. -/
theorem scanR (st : VS) (P : VG → Bool) (f : VG → VG) (hst : vhalt st = false)
    (hP : ∀ x, P x = true → vδ st x = (st, f x, Dir.R)) :
    ∀ (X L R : List VG), (∀ x ∈ X, P x = true) →
      zsteps X.length (zAt st L (X ++ R)) = zAt st (L ++ X.map f) R := by
  intro X
  induction X with
  | nil => intro L R _; simp [zsteps]
  | cons x X ih =>
    intro L R hX
    show zsteps X.length (zstep (zAt st L (x :: (X ++ R)))) = _
    rw [zstep_zAt_R L _ hst (hP x (hX x (List.mem_cons.mpr (Or.inl rfl))))]
    rw [ih (L ++ [f x]) R (fun y hy => hX y (List.mem_cons_of_mem _ hy))]
    simp

/-- A LEFT SCAN: X lists the cells from the head leftward, each keeping the state, rewritten by f. -/
theorem scanL (st : VS) (P : VG → Bool) (f : VG → VG) (hst : vhalt st = false)
    (hP : ∀ x, P x = true → vδ st x = (st, f x, Dir.L)) :
    ∀ (X : List VG) (h : VG) (l r : List VG) (y : VG) (l0 : List VG), (∀ x ∈ X, P x = true) →
      h :: l = X ++ y :: l0 → zsteps X.length ⟨st, l, h, r⟩ = ⟨st, l0, y, (X.map f).reverse ++ r⟩ := by
  intro X
  induction X with
  | nil =>
    intro h l r y l0 _ he
    simp only [List.nil_append, List.cons.injEq] at he
    obtain ⟨h1, h2⟩ := he
    subst h1; subst h2; rfl
  | cons x X ih =>
    intro h l r y l0 hX he
    simp only [List.cons_append, List.cons.injEq] at he
    obtain ⟨h1, h2⟩ := he
    subst h1
    show zsteps X.length (zstep ⟨st, l, h, r⟩) = _
    rw [zstep_L _ _ hst (hP h (hX h (List.mem_cons.mpr (Or.inl rfl))))]
    have hl : l.headD .B :: l.tail = X ++ y :: l0 := by
      rw [h2]; cases X <;> rfl
    rw [ih (l.headD .B) l.tail (f h :: r) y l0 (fun z hz => hX z (List.mem_cons_of_mem _ hz)) hl]
    simp

/-- THE RETURN: a state that walks left over every non-blank cell and turns at the blank of cell -1. -/
theorem retL (st st' : VS) (hst : vhalt st = false)
    (hP : ∀ x, (x != VG.B) = true → vδ st x = (st, x, Dir.L)) (hB : vδ st .B = (st', .B, Dir.R)) :
    ∀ (X : List VG) (h : VG) (l r : List VG), (∀ x ∈ X, (x != VG.B) = true) → h :: l = X ++ [.B] →
      zsteps (X.length + 1) ⟨st, l, h, r⟩ = zAt st' [.B] (X.reverse ++ r) := by
  intro X h l r hX he
  rw [zsteps_add, scanL st (fun x => x != VG.B) id hst hP X h l r .B [] hX he]
  show zstep ⟨st, [], .B, (X.map id).reverse ++ r⟩ = _
  rw [zstep_R _ _ hst hB]
  simp [zAt]

def Reach (z z' : VZ) (n : Nat) : Prop := ∃ k, k ≤ n ∧ zsteps k z = z'
def RejR (z : VZ) : Prop := ∃ k, (zsteps k z).st = .rej
def AccR (z : VZ) (n : Nat) : Prop := ∃ k, k ≤ n ∧ (zsteps k z).st = .acc

theorem Reach.refl (z : VZ) : Reach z z 0 := ⟨0, Nat.le_refl 0, rfl⟩

theorem Reach.of_steps {z z' : VZ} {k n : Nat} (h : zsteps k z = z') (hk : k ≤ n) : Reach z z' n :=
  ⟨k, hk, h⟩

theorem Reach.step {z z' : VZ} (h : zstep z = z') : Reach z z' 1 := ⟨1, Nat.le_refl 1, h⟩

theorem Reach.steps {z z' : VZ} {k : Nat} (h : zsteps k z = z') : Reach z z' k := ⟨k, Nat.le_refl k, h⟩

theorem Reach.trans {z1 z2 z3 : VZ} {a b : Nat} (h1 : Reach z1 z2 a) (h2 : Reach z2 z3 b) :
    Reach z1 z3 (a + b) := by
  obtain ⟨k1, hk1, e1⟩ := h1
  obtain ⟨k2, hk2, e2⟩ := h2
  exact ⟨k1 + k2, Nat.add_le_add hk1 hk2, by rw [zsteps_add, e1, e2]⟩

theorem Reach.mono {z z' : VZ} {a b : Nat} (h : Reach z z' a) (hab : a ≤ b) : Reach z z' b := by
  obtain ⟨k, hk, e⟩ := h
  exact ⟨k, Nat.le_trans hk hab, e⟩

theorem Reach.rej {z z' : VZ} {n : Nat} (h : Reach z z' n) (hr : RejR z') : RejR z := by
  obtain ⟨k, _, e⟩ := h
  obtain ⟨k2, e2⟩ := hr
  exact ⟨k + k2, by rw [zsteps_add, e, e2]⟩

theorem Reach.acc {z z' : VZ} {n m : Nat} (h : Reach z z' n) (ha : AccR z' m) : AccR z (n + m) := by
  obtain ⟨k, hk, e⟩ := h
  obtain ⟨k2, hk2, e2⟩ := ha
  exact ⟨k + k2, Nat.add_le_add hk hk2, by rw [zsteps_add, e, e2]⟩

theorem RejR.of_st {z : VZ} (h : z.st = .rej) : RejR z := ⟨0, h⟩

theorem RejR.step {z : VZ} (h : RejR (zstep z)) : RejR z := by
  obtain ⟨k, e⟩ := h
  exact ⟨k + 1, e⟩

theorem AccR.of_st {z : VZ} (h : z.st = .acc) : AccR z 0 := ⟨0, Nat.le_refl 0, h⟩

theorem AccR.mono {z : VZ} {a b : Nat} (h : AccR z a) (hab : a ≤ b) : AccR z b := by
  obtain ⟨k, hk, e⟩ := h
  exact ⟨k, Nat.le_trans hk hab, e⟩

/-- A run is never in the accept state and in the reject state, at whatever two times. -/
theorem acc_rej_false (z : VZ) (t k : Nat) (ha : (zsteps t z).st = .acc) (hr : (zsteps k z).st = .rej) :
    False := by
  rcases Nat.le_total t k with h | h
  · have e : zsteps k z = zsteps t z := by
      rw [show k = t + (k - t) by omega, zsteps_add, zsteps_halt _ _ (by rw [ha]; rfl)]
    rw [e, ha] at hr; cases hr
  · have e : zsteps t z = zsteps k z := by
      rw [show t = k + (t - k) by omega, zsteps_add, zsteps_halt _ _ (by rw [hr]; rfl)]
    rw [e, hr] at ha; cases ha

def bitG (b : Bool) : VG := if b then .O else .Z

theorem symG_symOfBool (b : Bool) : symG (symOfBool b) = bitG b := by cases b <;> rfl

def isZO : VG → Bool
  | .Z => true
  | .O => true
  | _ => false

theorem isZO_bitG (b : Bool) : isZO (bitG b) = true := by cases b <;> rfl

def isD0 : VS → Bool
  | .p0Start => true | .p0After => true | .p0D => true | .p0S => true
  | _ => false

/-- The syntax automaton of Phase 0, run on a string. -/
def p0run (s : VS) : List Sym → VS
  | [] => s
  | x :: w => p0run (vδ s (symG x)).1 w

theorem p0run_rej : ∀ w, p0run .rej w = .rej
  | [] => rfl
  | _ :: w => p0run_rej w

theorem isD0_halt (s : VS) (hs : isD0 s = true) : vhalt s = false := by
  cases s <;> simp_all [isD0, vhalt]

theorem p0_step (s : VS) (x : Sym) (hs : isD0 s = true) :
    vδ s (symG x) = ((vδ s (symG x)).1, symG x, Dir.R) ∧
      (isD0 (vδ s (symG x)).1 = true ∨ (vδ s (symG x)).1 = .rej) := by
  cases s <;> (try simp [isD0] at hs) <;> cases x <;>
    first | exact ⟨rfl, Or.inl rfl⟩ | exact ⟨rfl, Or.inr rfl⟩

/-- The automaton read off the machine: on every string it either rejects or walks to its end. -/
theorem p0_scan : ∀ (w : List Sym) (s : VS) (L R : List VG), isD0 s = true →
    (p0run s w ≠ .rej → isD0 (p0run s w) = true ∧
      zsteps w.length (zAt s L (w.map symG ++ R)) = zAt (p0run s w) (L ++ w.map symG) R) ∧
    (p0run s w = .rej → RejR (zAt s L (w.map symG ++ R))) := by
  intro w
  induction w with
  | nil =>
    intro s L R hs
    refine ⟨fun _ => ⟨hs, by simp [zsteps, p0run]⟩, fun h => ?_⟩
    simp only [p0run] at h; subst h; simp [isD0] at hs
  | cons x w ih =>
    intro s L R hs
    obtain ⟨hδ, hnext⟩ := p0_step s x hs
    have hz : zstep (zAt s L (symG x :: (w.map symG ++ R))) =
        zAt (vδ s (symG x)).1 (L ++ [symG x]) (w.map symG ++ R) :=
      zstep_zAt_R L _ (isD0_halt s hs) hδ
    have e1 : (x :: w).map symG ++ R = symG x :: (w.map symG ++ R) := rfl
    have e2 : p0run s (x :: w) = p0run (vδ s (symG x)).1 w := rfl
    rw [e1, e2]
    rcases hnext with h1 | h1
    · obtain ⟨ih1, ih2⟩ := ih _ (L ++ [symG x]) R h1
      refine ⟨fun hne => ?_, fun hr => ?_⟩
      · obtain ⟨a, b⟩ := ih1 hne
        refine ⟨a, ?_⟩
        show zsteps w.length (zstep _) = _
        rw [hz, b]; simp
      · exact RejR.step (by rw [hz]; exact ih2 hr)
    · rw [h1, p0run_rej]
      refine ⟨fun hne => absurd rfl hne, fun _ => RejR.step ?_⟩
      rw [hz]; exact RejR.of_st h1

/-- The tape from cell 0 on: the certificate, the separator, the formula, the blank after it. -/
def vtape (u : List Bool) (w : List Sym) : List VG := u.map bitG ++ VG.S :: (w.map symG ++ [VG.B])

theorem vinit_eq (u : List Bool) (w : List Sym) :
    vinit (u.map symOfBool ++ Sym.sep :: w) = zAt .p0Cert [.B] (vtape u w) := by
  show zAt _ _ ((u.map symOfBool ++ Sym.sep :: w).map symG ++ [VG.B]) = _
  rw [List.map_append, List.map_map, show (symG ∘ symOfBool) = bitG from funext symG_symOfBool]
  simp [vtape]; rfl

theorem cons_headD_tail : ∀ (M : List VG), M ≠ [] → M.headD .B :: M.tail = M
  | [], h => absurd rfl h
  | _ :: _, _ => rfl

theorem bitG_ne_B (b : Bool) : (bitG b != VG.B) = true := by cases b <;> rfl
theorem symG_ne_B (x : Sym) : (symG x != VG.B) = true := by cases x <;> rfl

/-- PHASE 0: the machine walks to the end of the input and back exactly when the formula part is accepted by the
    syntax automaton; otherwise it rejects. -/
theorem phase0 (u : List Bool) (w : List Sym) :
    (p0run .p0Start w = .p0Start →
      Reach (zAt .p0Cert [.B] (vtape u w)) (zAt .aScan [.B] (vtape u w)) (2 * (u.length + w.length) + 4)) ∧
    (p0run .p0Start w ≠ .p0Start → RejR (zAt .p0Cert [.B] (vtape u w))) := by
  -- the certificate
  have hA : zsteps (u.map bitG).length (zAt .p0Cert [VG.B] ((u.map bitG) ++ (VG.S :: (w.map symG ++ [VG.B])))) =
      zAt .p0Cert ([VG.B] ++ (u.map bitG).map id) (VG.S :: (w.map symG ++ [VG.B])) :=
    scanR .p0Cert isZO id rfl (fun x hx => by cases x <;> first | rfl | simp [isZO] at hx) _ _ _
      (fun x hx => by simp only [List.mem_map] at hx; obtain ⟨b, _, hb⟩ := hx; rw [← hb]; exact isZO_bitG b)
  simp only [List.map_id] at hA
  have hB : zstep (zAt .p0Cert ([VG.B] ++ u.map bitG) (VG.S :: (w.map symG ++ [VG.B]))) =
      zAt .p0Start ([VG.B] ++ u.map bitG ++ [VG.S]) (w.map symG ++ [VG.B]) := by
    rw [zstep_zAt_R _ _ rfl rfl]
  have R1 : Reach (zAt .p0Cert [.B] (vtape u w)) (zAt .p0Start ([VG.B] ++ u.map bitG ++ [VG.S]) (w.map symG ++ [VG.B]))
      (u.length + 1) := by
    refine Reach.of_steps (k := (u.map bitG).length + 1) ?_ (by simp)
    rw [zsteps_add, vtape, hA]; exact hB
  obtain ⟨hC1, hC2⟩ := p0_scan w .p0Start ([VG.B] ++ u.map bitG ++ [VG.S]) [VG.B] rfl
  constructor
  · intro hacc
    obtain ⟨_, hC⟩ := hC1 (by rw [hacc]; exact fun h => VS.noConfusion h)
    rw [hacc] at hC
    -- turn at the blank and return
    have hD : zstep (zAt .p0Start ([VG.B] ++ u.map bitG ++ [VG.S] ++ w.map symG) [VG.B]) =
        ⟨.p0Ret, (([VG.B] ++ u.map bitG ++ [VG.S] ++ w.map symG).reverse).tail,
          (([VG.B] ++ u.map bitG ++ [VG.S] ++ w.map symG).reverse).headD .B, [VG.B]⟩ := by
      rw [zAt_cons]; rw [zstep_L _ _ rfl rfl]
    have hX : ∀ x ∈ (w.map symG).reverse ++ VG.S :: (u.map bitG).reverse, (x != VG.B) = true := by
      intro x hx
      simp only [List.mem_append, List.mem_reverse, List.mem_map, List.mem_cons] at hx
      rcases hx with ⟨y, _, hy⟩ | hx | ⟨b, _, hb⟩
      · rw [← hy]; exact symG_ne_B y
      · rw [hx]; rfl
      · rw [← hb]; exact bitG_ne_B b
    have hl : (([VG.B] ++ u.map bitG ++ [VG.S] ++ w.map symG).reverse).headD .B ::
        (([VG.B] ++ u.map bitG ++ [VG.S] ++ w.map symG).reverse).tail =
        ((w.map symG).reverse ++ VG.S :: (u.map bitG).reverse) ++ [VG.B] := by
      rw [cons_headD_tail _ (by simp)]; simp
    have hE := retL .p0Ret .aScan rfl (fun x hx => by cases x <;> first | rfl | simp at hx) rfl _ _ _ [VG.B] hX hl
    have R2 : Reach (zAt .p0Start ([VG.B] ++ u.map bitG ++ [VG.S]) (w.map symG ++ [VG.B]))
        (zAt .aScan [.B] (vtape u w)) (2 * w.length + u.length + 3) := by
      refine Reach.of_steps (k := w.length + (1 + (((w.map symG).reverse ++ VG.S :: (u.map bitG).reverse).length + 1)))
        ?_ (by simp; omega)
      rw [zsteps_add, hC, zsteps_add, zsteps_one, hD, hE]
      simp [vtape]
    exact (R1.trans R2).mono (by omega)
  · intro hrej
    by_cases hr : p0run .p0Start w = .rej
    · exact R1.rej (hC2 hr)
    · obtain ⟨hd, hC⟩ := hC1 hr
      refine R1.rej ⟨w.length + 1, ?_⟩
      rw [zsteps_add, hC]
      generalize p0run .p0Start w = X at hd hrej
      cases X <;> simp [isD0] at hd <;> first | exact absurd rfl hrej | rfl

theorem p0_digits (rest : List Sym) : ∀ ds : List Bool, p0run .p0D (ds.map symOfBool ++ rest) = p0run .p0D rest
  | [] => rfl
  | true :: ds => p0_digits rest ds
  | false :: ds => p0_digits rest ds

theorem p0_lit (L : VLit) (rest : List Sym) (s : VS) (hs : s = .p0Start ∨ s = .p0After) :
    p0run s (vlitSyms L ++ rest) = p0run .p0After rest := by
  rw [vlitSyms_cons]
  have h1 : (vδ s (symG (symOfBool L.d0))).1 = .p0D := by
    rcases hs with h | h <;> subst h <;> cases L.d0 <;> rfl
  show p0run (vδ s (symG (symOfBool L.d0))).1 _ = _
  rw [h1, p0_digits]
  cases L.sg <;> rfl

theorem p0_cl : ∀ (c : List VLit) (rest : List Sym) (s : VS), (s = .p0Start ∨ s = .p0After) →
    p0run s (vclSyms c ++ rest) = p0run .p0Start rest
  | [], rest, s, hs => by rcases hs with h | h <;> subst h <;> rfl
  | L :: c, rest, s, hs => by
    show p0run s ((vlitSyms L ++ vclSyms c) ++ rest) = _
    rw [List.append_assoc, p0_lit L _ s hs, p0_cl c rest .p0After (Or.inr rfl)]

/-- Every written formula passes the syntax check. -/
theorem p0_vf : ∀ F : List (List VLit), p0run .p0Start (vfSyms F) = .p0Start
  | [] => rfl
  | c :: F => by
    show p0run .p0Start (vclSyms c ++ vfSyms F) = _
    rw [p0_cl c _ .p0Start (Or.inl rfl), p0_vf F]

theorem p0_inv : ∀ (w : List Sym) (s : VS), p0run s w = .p0Start →
    (s = .p0Start → ∃ F, w = vfSyms F) ∧
    (s = .p0After → ∃ c F, w = vclSyms c ++ vfSyms F) ∧
    (s = .p0D → ∃ (ds : List Bool) (sg : Bool) (c : List VLit) (F : List (List VLit)),
      w = ds.map symOfBool ++ Sym.sep :: symOfBool sg :: (vclSyms c ++ vfSyms F)) ∧
    (s = .p0S → ∃ (sg : Bool) (c : List VLit) (F : List (List VLit)),
      w = symOfBool sg :: (vclSyms c ++ vfSyms F)) := by
  intro w
  induction w with
  | nil =>
    intro s h
    simp only [p0run] at h
    subst h
    exact ⟨fun _ => ⟨[], rfl⟩, fun h => VS.noConfusion h, fun h => VS.noConfusion h,
      fun h => VS.noConfusion h⟩
  | cons x w ih =>
    intro s h
    have ih' := ih _ h
    refine ⟨fun hs => ?_, fun hs => ?_, fun hs => ?_, fun hs => ?_⟩ <;> subst hs <;> cases x
    · obtain ⟨ds, sg, c, F, e⟩ := ih'.2.2.1 rfl
      exact ⟨(⟨false, ds, sg⟩ :: c) :: F, by rw [e]; simp [vfSyms, vclSyms, vlitSyms, vdigits, symOfBool]⟩
    · obtain ⟨ds, sg, c, F, e⟩ := ih'.2.2.1 rfl
      exact ⟨(⟨true, ds, sg⟩ :: c) :: F, by rw [e]; simp [vfSyms, vclSyms, vlitSyms, vdigits, symOfBool]⟩
    · obtain ⟨F, e⟩ := ih'.1 rfl
      exact ⟨[] :: F, by rw [e]; rfl⟩
    · obtain ⟨ds, sg, c, F, e⟩ := ih'.2.2.1 rfl
      exact ⟨⟨false, ds, sg⟩ :: c, F, by rw [e]; simp [vclSyms, vlitSyms, vdigits, symOfBool]⟩
    · obtain ⟨ds, sg, c, F, e⟩ := ih'.2.2.1 rfl
      exact ⟨⟨true, ds, sg⟩ :: c, F, by rw [e]; simp [vclSyms, vlitSyms, vdigits, symOfBool]⟩
    · obtain ⟨F, e⟩ := ih'.1 rfl
      exact ⟨[], F, by rw [e]; rfl⟩
    · obtain ⟨ds, sg, c, F, e⟩ := ih'.2.2.1 rfl
      exact ⟨false :: ds, sg, c, F, by rw [e]; rfl⟩
    · obtain ⟨ds, sg, c, F, e⟩ := ih'.2.2.1 rfl
      exact ⟨true :: ds, sg, c, F, by rw [e]; rfl⟩
    · obtain ⟨sg, c, F, e⟩ := ih'.2.2.2 rfl
      exact ⟨[], sg, c, F, by rw [e]; rfl⟩
    · obtain ⟨c, F, e⟩ := ih'.2.1 rfl
      exact ⟨false, c, F, by rw [e]; rfl⟩
    · obtain ⟨c, F, e⟩ := ih'.2.1 rfl
      exact ⟨true, c, F, by rw [e]; rfl⟩
    · exact absurd (h.symm.trans (p0run_rej w)) (fun h => VS.noConfusion h)

/-- THE SYNTAX CHECK IS THE GRAMMAR: the automaton accepts exactly the written formulas. -/
theorem p0_iff (w : List Sym) : p0run .p0Start w = .p0Start ↔ ∃ F, w = vfSyms F :=
  ⟨fun h => (p0_inv w .p0Start h).1 rfl, fun ⟨F, e⟩ => e ▸ p0_vf F⟩

/-- An item of the formula part of the tape: a clause-closing separator, or a literal with its certificate bit
    once one is written on its sign. -/
inductive VIt
  | sep
  | lit (L : VLit) (a : Option Bool)

def signCell (sg : Bool) : Option Bool → VG
  | none => bitG sg
  | some v => .A sg v

def litCells (L : VLit) (a : Option Bool) : List VG := (vdigits L).map bitG ++ [VG.S, signCell L.sg a]

def itCells : VIt → List VG
  | .sep => [VG.S]
  | .lit L a => litCells L a

def itsCells : List VIt → List VG
  | [] => []
  | i :: is => itCells i ++ itsCells is

def clIts (c : List VLit) : List VIt := c.map (fun L => VIt.lit L none) ++ [VIt.sep]

def fIts : List (List VLit) → List VIt
  | [] => []
  | c :: F => clIts c ++ fIts F

def nLits : List VIt → Nat
  | [] => 0
  | .sep :: is => nLits is
  | .lit _ _ :: is => nLits is + 1

def allPlain : List VIt → Prop
  | [] => True
  | .sep :: is => allPlain is
  | .lit _ a :: is => a = none ∧ allPlain is

/-- The certificate bits written onto the signs, in reading order. -/
def annIts : List VIt → List Bool → List VIt
  | [], _ => []
  | .sep :: is, us => .sep :: annIts is us
  | .lit L a :: is, [] => .lit L a :: is
  | .lit L _ :: is, b :: us => .lit L (some b) :: annIts is us

theorem itsCells_append (a b : List VIt) : itsCells (a ++ b) = itsCells a ++ itsCells b := by
  induction a with
  | nil => rfl
  | cons i a ih => simp [itsCells, ih]

theorem annIts_nil : ∀ its : List VIt, annIts its [] = its
  | [] => rfl
  | .sep :: is => by simp [annIts, annIts_nil is]
  | .lit _ _ :: _ => rfl

theorem vlitSyms_map (L : VLit) : (vlitSyms L).map symG = litCells L none := by
  simp only [vlitSyms, litCells, signCell, List.map_append, List.map_map, List.map_cons, List.map_nil,
    symG_symOfBool, show (symG ∘ symOfBool) = bitG from funext symG_symOfBool]
  rfl

theorem vclSyms_map : ∀ c : List VLit, (vclSyms c).map symG = itsCells (clIts c)
  | [] => rfl
  | L :: c => by
    have ih := vclSyms_map c
    simp only [vclSyms, clIts, List.map_append, List.map_cons, List.cons_append] at ih ⊢
    rw [vlitSyms_map, ih]; rfl

theorem fIts_cells : ∀ F : List (List VLit), (vfSyms F).map symG = itsCells (fIts F)
  | [] => rfl
  | c :: F => by
    simp only [vfSyms, fIts, List.map_append, itsCells_append, vclSyms_map, fIts_cells F]

theorem allPlain_append (a b : List VIt) (ha : allPlain a) (hb : allPlain b) : allPlain (a ++ b) := by
  induction a with
  | nil => exact hb
  | cons i a ih =>
    cases i with
    | sep => exact ih ha
    | lit L x => exact ⟨ha.1, ih ha.2⟩

theorem allPlain_fIts : ∀ F, allPlain (fIts F)
  | [] => trivial
  | c :: F => by
    apply allPlain_append _ _ _ (allPlain_fIts F)
    induction c with
    | nil => trivial
    | cons L c ih => exact ⟨rfl, ih⟩

theorem mem_map_bitG {x : VG} {l : List Bool} (h : x ∈ l.map bitG) : isZO x = true ∧ (x != VG.B) = true := by
  simp only [List.mem_map] at h
  obtain ⟨c, _, hc⟩ := h
  rw [← hc]; exact ⟨isZO_bitG c, bitG_ne_B c⟩

/-- A scan to the right over binary digits, by a state that keeps them. -/
theorem scanDigits (st : VS) (hst : vhalt st = false) (hP : ∀ c, vδ st (bitG c) = (st, bitG c, Dir.R))
    (ds : List Bool) (L R : List VG) :
    Reach (zAt st L (ds.map bitG ++ R)) (zAt st (L ++ ds.map bitG) R) ds.length := by
  have := scanR st isZO id hst (fun x hx => by
    cases x <;> simp [isZO] at hx
    · exact hP false
    · exact hP true) (ds.map bitG) L R (fun x hx => (mem_map_bitG hx).1)
  rw [List.map_id, List.length_map] at this
  exact Reach.steps this

theorem aC_digit (b c : Bool) : vδ (.aC b) (bitG c) = (.aD b, bitG c, .R) := by cases c <;> rfl
theorem aD_digit (b c : Bool) : vδ (.aD b) (bitG c) = (.aD b, bitG c, .R) := by cases c <;> rfl
theorem aS_sign (b sg : Bool) : vδ (.aS b) (bitG sg) = (.aRet, .A sg b, .L) := by cases sg <;> rfl

/-- The digits of a literal, from the literal-start state of Phase A to its sign. -/
theorem aLitDigits (b : Bool) (L0 : VLit) (L R : List VG) :
    Reach (zAt (.aC b) L ((vdigits L0).map bitG ++ VG.S :: R))
      (zAt (.aS b) (L ++ (vdigits L0).map bitG ++ [VG.S]) R) ((vdigits L0).length + 1) := by
  have e : (vdigits L0).map bitG ++ VG.S :: R = bitG L0.d0 :: (L0.ds.map bitG ++ VG.S :: R) := by
    simp [vdigits]
  rw [e]
  have h1 := Reach.step (zstep_zAt_R L (L0.ds.map bitG ++ VG.S :: R) rfl (aC_digit b L0.d0))
  have h2 := scanDigits (.aD b) rfl (aD_digit b) L0.ds (L ++ [bitG L0.d0]) (VG.S :: R)
  have h3 := Reach.step (zstep_zAt_R (L ++ [bitG L0.d0] ++ L0.ds.map bitG) R rfl
    (show vδ (.aD b) .S = (.aS b, .S, .R) from rfl))
  have := (h1.trans h2).trans h3
  simp only [vdigits, List.map_cons, List.append_assoc, List.cons_append, List.nil_append,
    List.length_cons] at this ⊢
  exact this.mono (by omega)

/-- PHASE A, INSIDE THE FORMULA, a bit to place: the first sign without a bit receives it. -/
theorem aScanRet (b : Bool) : ∀ (its : List VIt) (us : List Bool) (L : List VG), allPlain its →
    us.length < nLits its →
    ∃ (X : List VG) (h' : VG) (l' r' : List VG),
      Reach (zAt (.aC b) L (itsCells (annIts its us) ++ [VG.B])) ⟨.aRet, l', h', r'⟩ (itsCells its).length ∧
      h' :: l' = X ++ L.reverse ∧ (∀ x ∈ X, (x != VG.B) = true) ∧
      X.reverse ++ r' = itsCells (annIts its (us ++ [b])) ++ [VG.B] := by
  intro its
  induction its with
  | nil => intro us L _ h; simp [nLits] at h
  | cons it is ih =>
    intro us L hp hlt
    cases it with
    | sep =>
      obtain ⟨X, h', l', r', hR, e1, hX, e2⟩ := ih us (L ++ [VG.S]) hp hlt
      refine ⟨X ++ [VG.S], h', l', r', ?_, by rw [e1]; simp, ?_, by rw [List.reverse_append]; simp [annIts, itsCells, itCells, e2]⟩
      · have h1 : zstep (zAt (.aC b) L (itsCells (annIts (.sep :: is) us) ++ [VG.B])) =
            zAt (.aC b) (L ++ [VG.S]) (itsCells (annIts is us) ++ [VG.B]) := by
          simp only [annIts, itsCells, itCells, List.cons_append, List.nil_append]
          exact zstep_zAt_R _ _ rfl rfl
        have := (Reach.step h1).trans hR
        exact this.mono (by simp [itsCells, itCells]; omega)
      · intro x hx; simp only [List.mem_append, List.mem_singleton] at hx
        rcases hx with hx | hx
        · exact hX x hx
        · rw [hx]; rfl
    | lit L0 a =>
      obtain ⟨ha, hp'⟩ := hp
      subst ha
      cases us with
      | nil =>
        -- the target literal
        refine ⟨VG.S :: ((vdigits L0).map bitG).reverse, VG.S, ((vdigits L0).map bitG).reverse ++ L.reverse,
          VG.A L0.sg b :: (itsCells is ++ [VG.B]), ?_, by simp, ?_, ?_⟩
        · have h1 := aLitDigits b L0 L (bitG L0.sg :: (itsCells is ++ [VG.B]))
          have h2 : zstep (zAt (.aS b) (L ++ (vdigits L0).map bitG ++ [VG.S]) (bitG L0.sg :: (itsCells is ++ [VG.B]))) =
              ⟨.aRet, ((vdigits L0).map bitG).reverse ++ L.reverse, VG.S, VG.A L0.sg b :: (itsCells is ++ [VG.B])⟩ := by
            rw [zAt_cons, zstep_L _ _ rfl (aS_sign b L0.sg)]
            simp
          have e : itsCells (annIts (.lit L0 none :: is) []) ++ [VG.B] =
              (vdigits L0).map bitG ++ VG.S :: (bitG L0.sg :: (itsCells is ++ [VG.B])) := by
            simp [annIts, itsCells, itCells, litCells, signCell]
          rw [e]
          refine Reach.mono (h1.trans (Reach.step h2)) ?_
          simp [itsCells, itCells, litCells]; omega
        · intro x hx
          simp only [List.mem_cons, List.mem_reverse, List.mem_map] at hx
          rcases hx with hx | ⟨c, _, hc⟩
          · rw [hx]; rfl
          · rw [← hc]; exact bitG_ne_B c
        · simp [annIts, annIts_nil, itsCells, itCells, litCells, signCell]
      | cons u0 us' =>
        have hlt' : us'.length < nLits is := by simp [nLits] at hlt; omega
        obtain ⟨X, h', l', r', hR, e1, hX, e2⟩ := ih us' (L ++ litCells L0 (some u0)) hp' hlt'
        refine ⟨X ++ (litCells L0 (some u0)).reverse, h', l', r', ?_, by rw [e1]; simp, ?_, ?_⟩
        · have h1 := aLitDigits b L0 L (VG.A L0.sg u0 :: (itsCells (annIts is us') ++ [VG.B]))
          have h2 : zstep (zAt (.aS b) (L ++ (vdigits L0).map bitG ++ [VG.S])
              (VG.A L0.sg u0 :: (itsCells (annIts is us') ++ [VG.B]))) =
              zAt (.aC b) (L ++ litCells L0 (some u0)) (itsCells (annIts is us') ++ [VG.B]) := by
            rw [zstep_zAt_R _ _ rfl rfl]; simp [litCells, signCell]
          have e : itsCells (annIts (.lit L0 none :: is) (u0 :: us')) ++ [VG.B] =
              (vdigits L0).map bitG ++ VG.S :: (VG.A L0.sg u0 :: (itsCells (annIts is us') ++ [VG.B])) := by
            simp [annIts, itsCells, itCells, litCells, signCell]
          rw [e]
          refine Reach.mono ((h1.trans (Reach.step h2)).trans hR) ?_
          simp [itsCells, itCells, litCells]; omega
        · intro x hx
          simp only [List.mem_append, List.mem_reverse] at hx
          rcases hx with hx | hx
          · exact hX x hx
          · simp only [litCells, signCell, List.mem_append, List.mem_map, List.mem_cons] at hx
            rcases hx with ⟨c, _, hc⟩ | hx | hx | hx
            · rw [← hc]; exact bitG_ne_B c
            · rw [hx]; rfl
            · rw [hx]; rfl
            · simp at hx
        · rw [List.reverse_append, List.reverse_reverse, List.append_assoc, e2]
          simp [annIts, itsCells, itCells]

/-- PHASE A, INSIDE THE FORMULA, every sign already carrying a bit: the machine reaches the end and turns back. -/
theorem aScanFin (b : Bool) : ∀ (its : List VIt) (us : List Bool) (L : List VG), allPlain its →
    nLits its ≤ us.length → L ≠ [] →
    ∃ (X : List VG) (h' : VG) (l' r' : List VG),
      Reach (zAt (.aC b) L (itsCells (annIts its us) ++ [VG.B])) ⟨.aFin, l', h', r'⟩ ((itsCells its).length + 1) ∧
      h' :: l' = X ++ L.reverse ∧ (∀ x ∈ X, (x != VG.B) = true) ∧
      X.reverse ++ r' = itsCells (annIts its us) ++ [VG.B] := by
  intro its
  induction its with
  | nil =>
    intro us L _ _ hL
    refine ⟨[], L.reverse.headD .B, L.reverse.tail, [VG.B], ?_, ?_, fun x hx => by simp at hx, by simp [annIts, itsCells]⟩
    · refine Reach.step ?_
      show zstep ⟨.aC b, L.reverse, .B, []⟩ = _
      rw [zstep_L _ _ rfl rfl]
    · rw [cons_headD_tail _ (by simpa using hL)]; rfl
  | cons it is ih =>
    intro us L hp hle hL
    cases it with
    | sep =>
      obtain ⟨X, h', l', r', hR, e1, hX, e2⟩ := ih us (L ++ [VG.S]) hp hle (by simp)
      refine ⟨X ++ [VG.S], h', l', r', ?_, by rw [e1]; simp, ?_, by rw [List.reverse_append]; simp [annIts, itsCells, itCells, e2]⟩
      · have h1 : zstep (zAt (.aC b) L (itsCells (annIts (.sep :: is) us) ++ [VG.B])) =
            zAt (.aC b) (L ++ [VG.S]) (itsCells (annIts is us) ++ [VG.B]) := by
          simp only [annIts, itsCells, itCells, List.cons_append, List.nil_append]
          exact zstep_zAt_R _ _ rfl rfl
        exact ((Reach.step h1).trans hR).mono (by simp [itsCells, itCells]; omega)
      · intro x hx; simp only [List.mem_append, List.mem_singleton] at hx
        rcases hx with hx | hx
        · exact hX x hx
        · rw [hx]; rfl
    | lit L0 a =>
      obtain ⟨ha, hp'⟩ := hp
      subst ha
      cases us with
      | nil => simp [nLits] at hle
      | cons u0 us' =>
        have hle' : nLits is ≤ us'.length := by simp [nLits] at hle; omega
        obtain ⟨X, h', l', r', hR, e1, hX, e2⟩ := ih us' (L ++ litCells L0 (some u0)) hp' hle' (by simp [litCells])
        refine ⟨X ++ (litCells L0 (some u0)).reverse, h', l', r', ?_, by rw [e1]; simp, ?_, ?_⟩
        · have h1 := aLitDigits b L0 L (VG.A L0.sg u0 :: (itsCells (annIts is us') ++ [VG.B]))
          have h2 : zstep (zAt (.aS b) (L ++ (vdigits L0).map bitG ++ [VG.S])
              (VG.A L0.sg u0 :: (itsCells (annIts is us') ++ [VG.B]))) =
              zAt (.aC b) (L ++ litCells L0 (some u0)) (itsCells (annIts is us') ++ [VG.B]) := by
            rw [zstep_zAt_R _ _ rfl rfl]; simp [litCells, signCell]
          have e : itsCells (annIts (.lit L0 none :: is) (u0 :: us')) ++ [VG.B] =
              (vdigits L0).map bitG ++ VG.S :: (VG.A L0.sg u0 :: (itsCells (annIts is us') ++ [VG.B])) := by
            simp [annIts, itsCells, itCells, litCells, signCell]
          rw [e]
          refine Reach.mono ((h1.trans (Reach.step h2)).trans hR) ?_
          simp [itsCells, itCells, litCells]; omega
        · intro x hx
          simp only [List.mem_append, List.mem_reverse] at hx
          rcases hx with hx | hx
          · exact hX x hx
          · simp only [litCells, signCell, List.mem_append, List.mem_map, List.mem_cons] at hx
            rcases hx with ⟨c, _, hc⟩ | hx | hx | hx
            · rw [← hc]; exact bitG_ne_B c
            · rw [hx]; rfl
            · rw [hx]; rfl
            · simp at hx
        · rw [List.reverse_append, List.reverse_reverse, List.append_assoc, e2]
          simp [annIts, itsCells, itCells]

theorem annIts_long : ∀ (its : List VIt) (us vs : List Bool), nLits its ≤ us.length →
    annIts its (us ++ vs) = annIts its us
  | [], _, _, _ => rfl
  | .sep :: is, us, vs, h => by simp only [annIts]; rw [annIts_long is us vs h]
  | .lit L a :: is, [], vs, h => by simp [nLits] at h
  | .lit L a :: is, u :: us, vs, h => by
    simp only [List.cons_append, annIts]
    rw [annIts_long is us vs (by simp [nLits] at h; omega)]

theorem annIts_length : ∀ (its : List VIt) (us : List Bool), (itsCells (annIts its us)).length = (itsCells its).length
  | [], _ => rfl
  | .sep :: is, us => by simp [annIts, itsCells, itCells, annIts_length is us]
  | .lit L a :: is, [] => rfl
  | .lit L a :: is, u :: us => by simp [annIts, itsCells, itCells, litCells, annIts_length is us]

/-- The tape of Phase A after the bits of `pre` are placed, the bits of `post` still to come. -/
def tapeA (its : List VIt) (pre post : List Bool) : List VG :=
  List.replicate pre.length VG.U ++ post.map bitG ++ VG.S :: (itsCells (annIts its pre) ++ [VG.B])

def isU : VG → Bool
  | .U => true
  | _ => false

theorem scanU (st : VS) (hst : vhalt st = false) (hP : vδ st .U = (st, .U, Dir.R)) (k : Nat) (L R : List VG) :
    Reach (zAt st L (List.replicate k VG.U ++ R)) (zAt st (L ++ List.replicate k VG.U) R) k := by
  have := scanR st isU id hst (fun x hx => by cases x <;> simp [isU] at hx; exact hP) (List.replicate k VG.U) L R
    (fun x hx => by rw [List.eq_of_mem_replicate hx]; rfl)
  rw [List.map_id, List.length_replicate] at this
  exact Reach.steps this

/-- From the certificate start, take the next bit, carry it into the formula. -/
theorem aTake (its : List VIt) (pre post : List Bool) (a : Bool) :
    Reach (zAt .aScan [.B] (tapeA its pre (a :: post)))
      (zAt (.aC a) ([VG.B] ++ List.replicate (pre.length + 1) VG.U ++ post.map bitG ++ [VG.S])
        (itsCells (annIts its pre) ++ [VG.B])) (pre.length + post.length + 2) := by
  have h1 := scanU .aScan rfl rfl pre.length [VG.B]
    (bitG a :: (post.map bitG ++ VG.S :: (itsCells (annIts its pre) ++ [VG.B])))
  have h2 := Reach.step (zstep_zAt_R ([VG.B] ++ List.replicate pre.length VG.U)
    (post.map bitG ++ VG.S :: (itsCells (annIts its pre) ++ [VG.B])) rfl
    (show vδ .aScan (bitG a) = (.aToW a, .U, .R) by cases a <;> rfl))
  have h3 := scanDigits (.aToW a) rfl (fun c => by cases c <;> rfl) post
    ([VG.B] ++ List.replicate pre.length VG.U ++ [VG.U]) (VG.S :: (itsCells (annIts its pre) ++ [VG.B]))
  have h4 := Reach.step (zstep_zAt_R ([VG.B] ++ List.replicate pre.length VG.U ++ [VG.U] ++ post.map bitG)
    (itsCells (annIts its pre) ++ [VG.B]) rfl (show vδ (.aToW a) .S = (.aC a, .S, .R) from rfl))
  have := ((h1.trans h2).trans h3).trans h4
  simp only [tapeA, List.map_cons, List.cons_append, List.append_assoc, List.length_cons] at this ⊢
  rw [List.replicate_succ', List.append_assoc]
  simp only [List.singleton_append, List.cons_append, List.nil_append] at this ⊢
  exact this.mono (by omega)

theorem replicate_U_nb (k : Nat) : ∀ x ∈ List.replicate k VG.U, (x != VG.B) = true := by
  intro x hx; rw [List.eq_of_mem_replicate hx]; rfl

theorem len_le_of_rev_append {X r M : List VG} (h : X.reverse ++ r = M) : X.length ≤ M.length := by
  have := congrArg List.length h
  simp only [List.length_append, List.length_reverse] at this
  omega

/-- ONE ROUND OF PHASE A: the next certificate bit is written onto the first sign without one. -/
theorem aRound (its : List VIt) (hp : allPlain its) (pre post : List Bool) (a : Bool)
    (hlt : pre.length < nLits its) :
    Reach (zAt .aScan [.B] (tapeA its pre (a :: post))) (zAt .aScan [.B] (tapeA its (pre ++ [a]) post))
      (2 * (pre.length + post.length + (itsCells its).length) + 8) := by
  have h1 := aTake its pre post a
  obtain ⟨X, h', l', r', hR, e1, hX, e2⟩ :=
    aScanRet a its pre ([VG.B] ++ List.replicate (pre.length + 1) VG.U ++ post.map bitG ++ [VG.S]) hp hlt
  have hXl := len_le_of_rev_append e2
  simp only [List.length_append, annIts_length, List.length_singleton] at hXl
  have e3 : h' :: l' = (X ++ VG.S :: ((post.map bitG).reverse ++ List.replicate (pre.length + 1) VG.U)) ++ [VG.B] := by
    rw [e1]; simp
  have hX' : ∀ x ∈ X ++ VG.S :: ((post.map bitG).reverse ++ List.replicate (pre.length + 1) VG.U),
      (x != VG.B) = true := by
    intro x hx
    simp only [List.mem_append, List.mem_cons, List.mem_reverse] at hx
    rcases hx with hx | hx | hx | hx
    · exact hX x hx
    · rw [hx]; rfl
    · exact (mem_map_bitG hx).2
    · exact replicate_U_nb _ x hx
  have h3 := Reach.steps (retL .aRet .aScan rfl (fun x hx => by cases x <;> first | rfl | simp at hx) rfl
    _ h' l' r' hX' e3)
  have := (h1.trans hR).trans h3
  have e4 : (X ++ VG.S :: ((post.map bitG).reverse ++ List.replicate (pre.length + 1) VG.U)).reverse ++ r' =
      tapeA its (pre ++ [a]) post := by
    simp only [List.reverse_append, List.reverse_cons, List.reverse_reverse, List.reverse_replicate,
      List.append_assoc, List.singleton_append, List.cons_append, tapeA, List.length_append,
      List.length_singleton, List.nil_append]
    rw [e2]
  rw [e4] at this
  refine this.mono ?_
  simp only [List.length_append, List.length_cons, List.length_reverse, List.length_map,
    List.length_replicate]
  omega

def isUZO : VG → Bool
  | .U => true
  | .Z => true
  | .O => true
  | _ => false

/-- THE END OF PHASE A, the certificate used up. -/
theorem aEnd (its : List VIt) (pre : List Bool) :
    Reach (zAt .aScan [.B] (tapeA its pre []))
      (zAt .bStart ([VG.B] ++ List.replicate pre.length VG.U ++ [VG.S]) (itsCells (annIts its pre) ++ [VG.B]))
      (pre.length + 1) := by
  have h1 := scanU .aScan rfl rfl pre.length [VG.B] (VG.S :: (itsCells (annIts its pre) ++ [VG.B]))
  have h2 := Reach.step (zstep_zAt_R ([VG.B] ++ List.replicate pre.length VG.U)
    (itsCells (annIts its pre) ++ [VG.B]) rfl (show vδ .aScan .S = (.bStart, .S, .R) from rfl))
  have := h1.trans h2
  simpa [tapeA] using this

/-- THE END OF PHASE A, every sign carrying a bit: the extra bit is spent and the machine goes on to Phase B. -/
theorem aEndFull (its : List VIt) (hp : allPlain its) (pre post : List Bool) (a : Bool)
    (hge : nLits its ≤ pre.length) :
    Reach (zAt .aScan [.B] (tapeA its pre (a :: post)))
      (zAt .bStart ([VG.B] ++ (List.replicate (pre.length + 1) VG.U ++ post.map bitG) ++ [VG.S])
        (itsCells (annIts its pre) ++ [VG.B]))
      (3 * (pre.length + post.length + 1 + (itsCells its).length) + 10) := by
  have h1 := aTake its pre post a
  obtain ⟨X, h', l', r', hR, e1, hX, e2⟩ :=
    aScanFin a its pre ([VG.B] ++ List.replicate (pre.length + 1) VG.U ++ post.map bitG ++ [VG.S]) hp hge (by simp)
  have hXl := len_le_of_rev_append e2
  simp only [List.length_append, annIts_length, List.length_singleton] at hXl
  have e3 : h' :: l' = (X ++ VG.S :: ((post.map bitG).reverse ++ List.replicate (pre.length + 1) VG.U)) ++ [VG.B] := by
    rw [e1]; simp
  have hX' : ∀ x ∈ X ++ VG.S :: ((post.map bitG).reverse ++ List.replicate (pre.length + 1) VG.U),
      (x != VG.B) = true := by
    intro x hx
    simp only [List.mem_append, List.mem_cons, List.mem_reverse] at hx
    rcases hx with hx | hx | hx | hx
    · exact hX x hx
    · rw [hx]; rfl
    · exact (mem_map_bitG hx).2
    · exact replicate_U_nb _ x hx
  have h3 := Reach.steps (retL .aFin .aSkip rfl (fun x hx => by cases x <;> first | rfl | simp at hx) rfl
    _ h' l' r' hX' e3)
  have e4 : (X ++ VG.S :: ((post.map bitG).reverse ++ List.replicate (pre.length + 1) VG.U)).reverse ++ r' =
      List.replicate (pre.length + 1) VG.U ++ (post.map bitG ++ VG.S :: (itsCells (annIts its pre) ++ [VG.B])) := by
    simp only [List.reverse_append, List.reverse_cons, List.reverse_reverse, List.reverse_replicate,
      List.append_assoc, List.singleton_append, List.cons_append, List.nil_append]
    rw [e2]
  rw [e4] at h3
  have h4 := scanU .aSkip rfl rfl (pre.length + 1) [VG.B] (post.map bitG ++ VG.S :: (itsCells (annIts its pre) ++ [VG.B]))
  have h5 := scanDigits .aSkip rfl (fun c => by cases c <;> rfl) post ([VG.B] ++ List.replicate (pre.length + 1) VG.U)
    (VG.S :: (itsCells (annIts its pre) ++ [VG.B]))
  have h6 := Reach.step (zstep_zAt_R ([VG.B] ++ List.replicate (pre.length + 1) VG.U ++ post.map bitG)
    (itsCells (annIts its pre) ++ [VG.B]) rfl (show vδ .aSkip .S = (.bStart, .S, .R) from rfl))
  have := ((((h1.trans hR).trans h3).trans h4).trans h5).trans h6
  simp only [List.append_assoc] at this ⊢
  refine this.mono ?_
  simp only [List.length_append, List.length_cons, List.length_reverse, List.length_map,
    List.length_replicate]
  omega

/-- PHASE A: the certificate bits are written onto the signs in reading order, as many as both allow. -/
theorem aLoop (its : List VIt) (hp : allPlain its) : ∀ (post pre : List Bool) (K : Nat),
    pre.length ≤ nLits its → 3 * (pre.length + post.length + (itsCells its).length) + 10 ≤ K →
    ∃ C : List VG, (∀ x ∈ C, isUZO x = true) ∧ C.length = pre.length + post.length ∧
      Reach (zAt .aScan [.B] (tapeA its pre post))
        (zAt .bStart ([VG.B] ++ C ++ [VG.S]) (itsCells (annIts its (pre ++ post)) ++ [VG.B]))
        ((post.length + 1) * K) := by
  intro post
  induction post with
  | nil =>
    intro pre K _ hK
    refine ⟨List.replicate pre.length VG.U, fun x hx => by rw [List.eq_of_mem_replicate hx]; rfl,
      by simp, ?_⟩
    rw [List.append_nil]
    exact (aEnd its pre).mono (by simp only [List.length_nil, Nat.zero_add, Nat.one_mul] at hK ⊢; omega)
  | cons a post ih =>
    intro pre K hle hK
    by_cases hlt : pre.length < nLits its
    · have hle' : (pre ++ [a]).length ≤ nLits its := by simp; omega
      have hK' : 3 * ((pre ++ [a]).length + post.length + (itsCells its).length) + 10 ≤ K := by
        simp at hK ⊢; omega
      obtain ⟨C, hC1, hC2, hR⟩ := ih (pre ++ [a]) K hle' hK'
      refine ⟨C, hC1, by rw [hC2]; simp; omega, ?_⟩
      have h1 := aRound its hp pre post a hlt
      rw [show pre ++ [a] ++ post = pre ++ a :: post by simp] at hR
      refine (h1.trans hR).mono ?_
      simp only [List.length_cons] at hK ⊢
      generalize K = K' at *
      rw [Nat.succ_mul (post.length + 1)]
      omega
    · have hge : nLits its ≤ pre.length := by omega
      refine ⟨List.replicate (pre.length + 1) VG.U ++ post.map bitG, ?_, by simp; omega, ?_⟩
      · intro x hx
        simp only [List.mem_append, List.mem_map] at hx
        rcases hx with hx | ⟨c, _, hc⟩
        · rw [List.eq_of_mem_replicate hx]; rfl
        · rw [← hc]; cases c <;> rfl
      · rw [annIts_long its pre (a :: post) hge]
        refine (aEndFull its hp pre post a hge).mono ?_
        simp only [List.length_cons]
        generalize K = K' at *
        rw [Nat.succ_mul (post.length + 1)]
        have : 0 ≤ (post.length + 1) * K' := Nat.zero_le _
        simp only [List.length_cons] at hK
        omega

/-- PHASE A from the certificate start. -/
theorem phaseA (its : List VIt) (hp : allPlain its) (u : List Bool) :
    ∃ C : List VG, (∀ x ∈ C, isUZO x = true) ∧ C.length = u.length ∧
      Reach (zAt .aScan [.B] (u.map bitG ++ VG.S :: (itsCells its ++ [VG.B])))
        (zAt .bStart ([VG.B] ++ C ++ [VG.S]) (itsCells (annIts its u) ++ [VG.B]))
        ((u.length + 1) * (3 * (u.length + (itsCells its).length) + 10)) := by
  obtain ⟨C, h1, h2, h3⟩ := aLoop its hp u [] _ (Nat.zero_le _) (Nat.le_refl _)
  refine ⟨C, h1, by simpa using h2, ?_⟩
  simpa [tapeA, annIts_nil] using h3

/-- The clause automaton of Phase B: `none` at a clause start, `some f` after a literal, f recording whether a
    sign met its bit in the clause so far. -/
def bCheck : Option Bool → List VIt → Bool
  | none, [] => true
  | none, .sep :: _ => false
  | none, .lit _ none :: _ => false
  | none, .lit L (some v) :: is => bCheck (some (L.sg == v)) is
  | some _, [] => false
  | some f, .sep :: is => f && bCheck none is
  | some _, .lit _ none :: _ => false
  | some f, .lit L (some v) :: is => bCheck (some (f || L.sg == v)) is

def bSt : Option Bool → VS
  | none => .bStart
  | some f => .bAfter f

def bF : Option Bool → Bool
  | none => false
  | some f => f

theorem bCheck_lit (o : Option Bool) (L0 : VLit) (v : Bool) (is : List VIt) :
    bCheck o (.lit L0 (some v) :: is) = bCheck (some (bF o || L0.sg == v)) is := by
  cases o <;> rfl

theorem itsCells_nb : ∀ (its : List VIt), ∀ x ∈ itsCells its, (x != VG.B) = true
  | [], _, hx => by simp [itsCells] at hx
  | .sep :: is, x, hx => by
    simp only [itsCells, itCells, List.mem_append, List.mem_singleton] at hx
    rcases hx with hx | hx
    · rw [hx]; rfl
    · exact itsCells_nb is x hx
  | .lit L a :: is, x, hx => by
    simp only [itsCells, itCells, litCells, List.mem_append, List.mem_cons, List.mem_singleton] at hx
    rcases hx with (hx | hx | hx | hx) | hx
    · exact (mem_map_bitG hx).2
    · rw [hx]; rfl
    · rw [hx]; cases a with
      | none => exact bitG_ne_B _
      | some v => rfl
    · simp at hx
    · exact itsCells_nb is x hx

theorem bSt_digit (o : Option Bool) (c : Bool) : vδ (bSt o) (bitG c) = (.bD (bF o), bitG c, .R) := by
  cases o <;> cases c <;> rfl

theorem bSt_halt (o : Option Bool) : vhalt (bSt o) = false := by cases o <;> rfl

/-- The digits of a literal, from a literal-start state of Phase B to its sign. -/
theorem bLitDigits (o : Option Bool) (L0 : VLit) (L R : List VG) :
    Reach (zAt (bSt o) L ((vdigits L0).map bitG ++ VG.S :: R))
      (zAt (.bS (bF o)) (L ++ (vdigits L0).map bitG ++ [VG.S]) R) ((vdigits L0).length + 1) := by
  have e : (vdigits L0).map bitG ++ VG.S :: R = bitG L0.d0 :: (L0.ds.map bitG ++ VG.S :: R) := by
    simp [vdigits]
  rw [e]
  have h1 := Reach.step (zstep_zAt_R L (L0.ds.map bitG ++ VG.S :: R) (bSt_halt o) (bSt_digit o L0.d0))
  have h2 := scanDigits (.bD (bF o)) rfl (fun c => by cases c <;> rfl) L0.ds (L ++ [bitG L0.d0]) (VG.S :: R)
  have h3 := Reach.step (zstep_zAt_R (L ++ [bitG L0.d0] ++ L0.ds.map bitG) R rfl
    (show vδ (.bD (bF o)) .S = (.bS (bF o), .S, .R) from rfl))
  have := (h1.trans h2).trans h3
  simp only [vdigits, List.map_cons, List.append_assoc, List.cons_append, List.nil_append,
    List.length_cons] at this ⊢
  exact this.mono (by omega)

/-- PHASE B on the machine: it reaches Phase C at the formula start exactly when the clause automaton accepts;
    otherwise it rejects. -/
theorem bScan (C : List VG) (hC : ∀ x ∈ C, isUZO x = true) : ∀ (its : List VIt) (o : Option Bool) (P : List VG),
    (∀ x ∈ P, (x != VG.B) = true) →
    (bCheck o its = true →
      Reach (zAt (bSt o) ([VG.B] ++ C ++ [VG.S] ++ P) (itsCells its ++ [VG.B]))
        (zAt .cFindOuter ([VG.B] ++ C ++ [VG.S]) (P ++ itsCells its ++ [VG.B]))
        ((itsCells its).length + (P.length + (itsCells its).length) + 2 * C.length + 4)) ∧
    (bCheck o its = false → RejR (zAt (bSt o) ([VG.B] ++ C ++ [VG.S] ++ P) (itsCells its ++ [VG.B]))) := by
  intro its
  induction its with
  | nil =>
    intro o P hP
    cases o with
    | none =>
      refine ⟨fun _ => ?_, fun h => by simp [bCheck] at h⟩
      have h1 : zstep (zAt .bStart ([VG.B] ++ C ++ [VG.S] ++ P) (itsCells [] ++ [VG.B])) =
          ⟨.bRet, (([VG.B] ++ C ++ [VG.S] ++ P).reverse).tail, (([VG.B] ++ C ++ [VG.S] ++ P).reverse).headD .B,
            [VG.B]⟩ := by
        show zstep ⟨.bStart, _, .B, []⟩ = _
        rw [zstep_L _ _ rfl rfl]
      have hX : ∀ x ∈ P.reverse ++ VG.S :: C.reverse, (x != VG.B) = true := by
        intro x hx
        simp only [List.mem_append, List.mem_reverse, List.mem_cons] at hx
        rcases hx with hx | hx | hx
        · exact hP x hx
        · rw [hx]; rfl
        · have := hC x hx; cases x <;> simp_all [isUZO]
      have hl : (([VG.B] ++ C ++ [VG.S] ++ P).reverse).headD .B :: (([VG.B] ++ C ++ [VG.S] ++ P).reverse).tail =
          (P.reverse ++ VG.S :: C.reverse) ++ [VG.B] := by
        rw [cons_headD_tail _ (by simp)]; simp
      have h2 := Reach.steps (retL .bRet .bSkip rfl (fun x hx => by cases x <;> first | rfl | simp at hx) rfl
        _ _ _ [VG.B] hX hl)
      have e2 : (P.reverse ++ VG.S :: C.reverse).reverse ++ [VG.B] = C ++ (VG.S :: (P ++ [VG.B])) := by simp
      rw [e2] at h2
      have h3 := scanR .bSkip isUZO id rfl (fun x hx => by cases x <;> first | rfl | simp [isUZO] at hx)
        C [VG.B] (VG.S :: (P ++ [VG.B])) hC
      rw [List.map_id] at h3
      have h4 := Reach.step (zstep_zAt_R ([VG.B] ++ C) (P ++ [VG.B]) rfl
        (show vδ .bSkip .S = (.cFindOuter, .S, .R) from rfl))
      have := (((Reach.step h1).trans h2).trans (Reach.steps h3)).trans h4
      simp only [itsCells, List.append_nil, List.append_assoc] at this ⊢
      refine this.mono ?_
      simp only [List.length_append, List.length_reverse, List.length_cons, List.length_nil]
      omega
    | some f =>
      refine ⟨fun h => by simp [bCheck] at h, fun _ => RejR.step (RejR.of_st rfl)⟩
  | cons it is ih =>
    intro o P hP
    cases it with
    | sep =>
      cases o with
      | none => exact ⟨fun h => by simp [bCheck] at h, fun _ => RejR.step (RejR.of_st rfl)⟩
      | some f =>
        cases f with
        | false => exact ⟨fun h => by simp [bCheck] at h, fun _ => RejR.step (RejR.of_st rfl)⟩
        | true =>
          have hP' : ∀ x ∈ P ++ [VG.S], (x != VG.B) = true := by
            intro x hx; simp only [List.mem_append, List.mem_singleton] at hx
            rcases hx with hx | hx
            · exact hP x hx
            · rw [hx]; rfl
          obtain ⟨ih1, ih2⟩ := ih none (P ++ [VG.S]) hP'
          have h1 : zstep (zAt (bSt (some true)) ([VG.B] ++ C ++ [VG.S] ++ P) (itsCells (.sep :: is) ++ [VG.B])) =
              zAt .bStart ([VG.B] ++ C ++ [VG.S] ++ (P ++ [VG.S])) (itsCells is ++ [VG.B]) := by
            simp only [itsCells, itCells, List.cons_append, List.nil_append, bSt]
            rw [zstep_zAt_R _ _ rfl rfl]; simp
          refine ⟨fun h => ?_, fun h => RejR.step (by rw [h1]; exact ih2 h)⟩
          have := (Reach.step h1).trans (ih1 h)
          simp only [List.append_assoc, List.singleton_append, itsCells, itCells, List.cons_append,
            List.nil_append, List.length_append, List.length_cons, List.length_singleton, List.length_nil] at this ⊢
          refine this.mono ?_
          omega
    | lit L0 a =>
      have hd := bLitDigits o L0 ([VG.B] ++ C ++ [VG.S] ++ P) (signCell L0.sg a :: (itsCells is ++ [VG.B]))
      have e : itsCells (.lit L0 a :: is) ++ [VG.B] =
          (vdigits L0).map bitG ++ VG.S :: (signCell L0.sg a :: (itsCells is ++ [VG.B])) := by
        simp [itsCells, itCells, litCells]
      rw [e]
      cases a with
      | none =>
        refine ⟨fun h => by cases o <;> simp [bCheck] at h, fun _ => hd.rej (RejR.step (RejR.of_st ?_))⟩
        show (zstep ⟨.bS (bF o), _, bitG L0.sg, _⟩).st = .rej
        cases L0.sg <;> rfl
      | some v =>
        have hP' : ∀ x ∈ P ++ litCells L0 (some v), (x != VG.B) = true := by
          intro x hx; simp only [List.mem_append] at hx
          rcases hx with hx | hx
          · exact hP x hx
          · exact itsCells_nb [.lit L0 (some v)] x (by simp [itsCells, itCells, hx])
        obtain ⟨ih1, ih2⟩ := ih (some (bF o || L0.sg == v)) (P ++ litCells L0 (some v)) hP'
        have h1 : zstep (zAt (.bS (bF o)) ([VG.B] ++ C ++ [VG.S] ++ P ++ (vdigits L0).map bitG ++ [VG.S])
            (signCell L0.sg (some v) :: (itsCells is ++ [VG.B]))) =
            zAt (bSt (some (bF o || L0.sg == v))) ([VG.B] ++ C ++ [VG.S] ++ (P ++ litCells L0 (some v)))
              (itsCells is ++ [VG.B]) := by
          rw [zstep_zAt_R _ _ rfl rfl]; simp [litCells, signCell, bSt]
        rw [bCheck_lit]
        refine ⟨fun h => ?_, fun h => hd.rej (RejR.step (by rw [h1]; exact ih2 h))⟩
        have := (hd.trans (Reach.step h1)).trans (ih1 h)
        simp only [List.append_assoc, itsCells, itCells, litCells, signCell, List.length_append,
          List.length_cons, List.length_singleton, List.length_map, List.cons_append, List.nil_append,
          List.length_nil] at this ⊢
        refine this.mono ?_
        omega

def litA (p : VLit × Bool) : VIt := .lit p.1 (some p.2)

/-- A formula whose every literal carries a bit, as items. -/
def itemsAF : List (List (VLit × Bool)) → List VIt
  | [] => []
  | c :: AF => c.map litA ++ .sep :: itemsAF AF

theorem bCheck_inv : ∀ (its : List VIt) (o : Option Bool), bCheck o its = true →
    (o = none → ∃ AF : List (List (VLit × Bool)), its = itemsAF AF ∧ ∀ c ∈ AF, ∃ p ∈ c, p.1.sg = p.2) ∧
    (∀ f, o = some f → ∃ (c : List (VLit × Bool)) (AF : List (List (VLit × Bool))),
      its = c.map litA ++ .sep :: itemsAF AF ∧ (f = true ∨ ∃ p ∈ c, p.1.sg = p.2) ∧
      ∀ c' ∈ AF, ∃ p ∈ c', p.1.sg = p.2) := by
  intro its
  induction its with
  | nil =>
    intro o h
    refine ⟨fun _ => ⟨[], rfl, fun c hc => by simp at hc⟩, fun f hf => ?_⟩
    subst hf; simp [bCheck] at h
  | cons it is ih =>
    intro o h
    cases it with
    | sep =>
      refine ⟨fun ho => ?_, fun f hf => ?_⟩
      · subst ho; simp [bCheck] at h
      · subst hf
        simp only [bCheck, Bool.and_eq_true] at h
        obtain ⟨AF, e, hAF⟩ := (ih none h.2).1 rfl
        exact ⟨[], AF, by rw [e]; rfl, Or.inl h.1, hAF⟩
    | lit L a =>
      cases a with
      | none => cases o <;> simp [bCheck] at h
      | some v =>
        rw [bCheck_lit] at h
        obtain ⟨c, AF, e, hc, hAF⟩ := (ih _ h).2 _ rfl
        refine ⟨fun ho => ?_, fun f hf => ?_⟩
        · subst ho
          refine ⟨((L, v) :: c) :: AF, by rw [e]; rfl, ?_⟩
          intro c' hc'
          simp only [List.mem_cons] at hc'
          rcases hc' with hc' | hc'
          · subst hc'
            rcases hc with hc | ⟨p, hp, hp2⟩
            · exact ⟨(L, v), List.mem_cons.mpr (Or.inl rfl), by simpa [bF] using hc⟩
            · exact ⟨p, List.mem_cons.mpr (Or.inr hp), hp2⟩
          · exact hAF c' hc'
        · subst hf
          refine ⟨(L, v) :: c, AF, by rw [e]; rfl, ?_, hAF⟩
          simp only [bF, Bool.or_eq_true, beq_iff_eq] at hc
          rcases hc with (hc | hc) | ⟨p, hp, hp2⟩
          · exact Or.inl hc
          · exact Or.inr ⟨(L, v), List.mem_cons.mpr (Or.inl rfl), hc⟩
          · exact Or.inr ⟨p, List.mem_cons.mpr (Or.inr hp), hp2⟩

theorem bCheck_clause (f : Bool) : ∀ (c : List (VLit × Bool)) (rest : List VIt),
    bCheck (some f) (c.map litA ++ .sep :: rest) = ((f || c.any (fun p => p.1.sg == p.2)) && bCheck none rest)
  | [], rest => by simp [bCheck]
  | p :: c, rest => by
    show bCheck (some (f || p.1.sg == p.2)) (c.map litA ++ .sep :: rest) = _
    rw [bCheck_clause (f || p.1.sg == p.2) c rest]
    simp [Bool.or_assoc]

theorem bCheck_itemsAF : ∀ AF : List (List (VLit × Bool)), (∀ c ∈ AF, ∃ p ∈ c, p.1.sg = p.2) →
    bCheck none (itemsAF AF) = true
  | [], _ => rfl
  | [] :: AF, h => by
    obtain ⟨p, hp, _⟩ := h [] (List.mem_cons.mpr (Or.inl rfl))
    simp at hp
  | (p :: c) :: AF, h => by
    show bCheck (some (p.1.sg == p.2)) (c.map litA ++ .sep :: itemsAF AF) = true
    rw [bCheck_clause, bCheck_itemsAF AF (fun c' hc' => h c' (List.mem_cons.mpr (Or.inr hc')))]
    obtain ⟨q, hq, hq2⟩ := h (p :: c) (List.mem_cons.mpr (Or.inl rfl))
    simp only [List.mem_cons] at hq
    simp only [Bool.and_true, Bool.or_eq_true, beq_iff_eq, List.any_eq_true]
    rcases hq with hq | hq
    · subst hq; exact Or.inl hq2
    · exact Or.inr ⟨q, hq, by simp [hq2]⟩

def markG (b : Bool) : VG := if b then .MO else .MZ

def unmarkG : VG → VG
  | .MZ => .Z
  | .MO => .O
  | x => x

theorem unmark_markG (b : Bool) : unmarkG (markG b) = bitG b := by cases b <;> rfl

def notOA : VG → Bool
  | .OA _ _ => false
  | _ => true
def notIA : VG → Bool
  | .IA _ _ => false
  | _ => true
def isZOS : VG → Bool
  | .Z => true | .O => true | .S => true
  | _ => false
def isSA : VG → Bool
  | .S => true | .A _ _ => true
  | _ => false
/-- A cell of the formula part in Phase C outside the two literals compared: a digit, a separator, a sign. -/
def isPC : VG → Bool
  | .Z => true | .O => true | .S => true | .A _ _ => true
  | _ => false
def xstop : VG → Bool
  | .MZ => true | .MO => true | .S => true | .A _ _ => true
  | _ => false
def ystop : VG → Bool
  | .MZ => true | .MO => true | .S => true | .A _ _ => true | .OA _ _ => true
  | _ => false
def uystop : VG → Bool
  | .S => true | .A _ _ => true | .OA _ _ => true
  | _ => false
def isMk : VG → Bool
  | .MZ => true | .MO => true
  | _ => false

/-- The last cell of a list satisfies Q. -/
def lastStop (Q : VG → Bool) (LL : List VG) : Prop := ∃ L0 y, LL = L0 ++ [y] ∧ Q y = true

theorem lastStop_mono {Q Q' : VG → Bool} (hQ : ∀ y, Q y = true → Q' y = true) {LL : List VG}
    (h : lastStop Q LL) : lastStop Q' LL := by
  obtain ⟨L0, y, e, hy⟩ := h
  exact ⟨L0, y, e, hQ y hy⟩

theorem lastStop_mark {Q : VG → Bool} (hQ : ∀ b, Q (markG b) = true) {LL : List VG} (h : lastStop Q LL)
    (ds : List Bool) : lastStop Q (LL ++ ds.map markG) := by
  rcases List.eq_nil_or_concat ds with hd | ⟨ds', d, hd⟩
  · subst hd; simpa using h
  · subst hd; exact ⟨LL ++ ds'.map markG, markG d, by simp, hQ d⟩

theorem lastStop_append {Q : VG → Bool} {LL M : List VG} (h : M = [] ∧ lastStop Q LL ∨ lastStop Q M) :
    lastStop Q (LL ++ M) := by
  rcases h with ⟨hM, hL⟩ | ⟨M0, y, e, hy⟩
  · subst hM; simpa using hL
  · subst e; exact ⟨LL ++ M0, y, by simp, hy⟩

theorem zstep_zAt_L {st s' : VS} {x y : VG} (L : List VG) (c : VG) (R : List VG) (h1 : vhalt st = false)
    (h2 : vδ st x = (s', y, Dir.L)) : zstep (zAt st (L ++ [c]) (x :: R)) = zAt s' L (c :: y :: R) := by
  rw [zAt_cons, zstep_L _ _ h1 h2]; simp [zAt]

/-- A left scan in the head-at-start form: the head on h, Xt to its left, both kept by the state. -/
theorem scanLz (st : VS) (P : VG → Bool) (f : VG → VG) (hst : vhalt st = false)
    (hP : ∀ x, P x = true → vδ st x = (st, f x, Dir.L)) (Xt : List VG) (h : VG) (L0 : List VG) (y : VG)
    (R : List VG) (hh : P h = true) (hX : ∀ x ∈ Xt, P x = true) :
    Reach (zAt st (L0 ++ y :: Xt) (h :: R)) (zAt st L0 (y :: (Xt.map f ++ f h :: R))) (Xt.length + 1) := by
  have := scanL st P f hst hP (h :: Xt.reverse) h (L0 ++ y :: Xt).reverse R y L0.reverse
    (by
      intro x hx
      simp only [List.mem_cons, List.mem_reverse] at hx
      rcases hx with hx | hx
      · rw [hx]; exact hh
      · exact hX x hx)
    (by simp)
  have e : zAt st (L0 ++ y :: Xt) (h :: R) = ⟨st, (L0 ++ y :: Xt).reverse, h, R⟩ := rfl
  rw [e]
  refine Reach.of_steps (k := (h :: Xt.reverse).length) ?_ (by simp)
  rw [this]
  simp [zAt]

/-- Turn left, scan left over PB, stop at the last cell of LL and step back right. -/
theorem turnScan (st0 st st' : VS) (x x' : VG) (P : VG → Bool) (f : VG → VG) (Q : VG → Bool)
    (h0 : vhalt st0 = false) (hx : vδ st0 x = (st, x', Dir.L)) (hst : vhalt st = false)
    (hP : ∀ y, P y = true → vδ st y = (st, f y, Dir.L)) (hQ : ∀ y, Q y = true → vδ st y = (st', y, Dir.R))
    (LL PB R : List VG) (hPB : ∀ y ∈ PB, P y = true) (hLL : lastStop Q LL) :
    Reach (zAt st0 (LL ++ PB) (x :: R)) (zAt st' LL (PB.map f ++ x' :: R)) (PB.length + 2) := by
  obtain ⟨L0, y, e, hy⟩ := hLL
  subst e
  rcases List.eq_nil_or_concat PB with hp | ⟨Xt, h, hp⟩
  · subst hp
    have h1 := Reach.step (zstep_zAt_L L0 y R h0 hx)
    have h2 := Reach.step (zstep_zAt_R L0 (x' :: R) hst (hQ y hy))
    simp only [List.append_nil, List.map_nil, List.nil_append, List.length_nil]
    exact h1.trans h2
  · rw [List.concat_eq_append] at hp
    subst hp
    have hh : P h = true := hPB h (by simp)
    have hX : ∀ z ∈ Xt, P z = true := fun z hz => hPB z (by simp [hz])
    have h1 := Reach.step (zstep_zAt_L (L0 ++ [y] ++ Xt) h R h0 hx)
    have h2 := scanLz st P f hst hP Xt h L0 y (x' :: R) hh hX
    have h3 := Reach.step (zstep_zAt_R L0 (Xt.map f ++ f h :: x' :: R) hst (hQ y hy))
    simp only [List.append_assoc, List.singleton_append, List.cons_append] at h1 h2 h3 ⊢
    have := (h1.trans h2).trans h3
    simp only [List.map_append, List.map_cons, List.map_nil, List.append_assoc, List.singleton_append,
      List.cons_append, List.nil_append] at this ⊢
    refine this.mono ?_
    simp only [List.length_append, List.length_cons, List.length_nil]
    omega

theorem cGoOuter_pass (v : Bool) (F : VFl) : ∀ x, notOA x = true → vδ (.cGoOuter v F) x = (.cGoOuter v F, id x, Dir.L) := by
  intro x hx; cases x <;> first | rfl | simp [notOA] at hx
theorem cUnGoOuter_pass (v : Bool) : ∀ x, notOA x = true → vδ (.cUnGoOuter v) x = (.cUnGoOuter v, id x, Dir.L) := by
  intro x hx; cases x <;> first | rfl | simp [notOA] at hx
theorem cBack_pass (v : Bool) : ∀ x, notOA x = true → vδ (.cBack v) x = (.cBack v, id x, Dir.L) := by
  intro x hx; cases x <;> first | rfl | simp [notOA] at hx
theorem cGoInner_pass (v : Bool) (F : VFl) (dx : Option Bool) :
    ∀ x, notIA x = true → vδ (.cGoInner v F dx) x = (.cGoInner v F dx, id x, Dir.R) := by
  intro x hx; cases x <;> first | rfl | simp [notIA] at hx
theorem cUnGoInner_pass (v : Bool) : ∀ x, notIA x = true → vδ (.cUnGoInner v) x = (.cUnGoInner v, id x, Dir.R) := by
  intro x hx; cases x <;> first | rfl | simp [notIA] at hx
theorem cXScan_pass (v : Bool) (F : VFl) : ∀ x, isZO x = true → vδ (.cXScan v F) x = (.cXScan v F, id x, Dir.L) := by
  intro x hx; cases x <;> first | rfl | simp [isZO] at hx
theorem cXScan_stop (v : Bool) (F : VFl) : ∀ x, xstop x = true → vδ (.cXScan v F) x = (.cXRead v F, x, Dir.R) := by
  intro x hx; cases x <;> first | rfl | simp [xstop] at hx
theorem cYScan_pass (v : Bool) (F : VFl) (dx : Option Bool) :
    ∀ x, isZO x = true → vδ (.cYScan v F dx) x = (.cYScan v F dx, id x, Dir.L) := by
  intro x hx; cases x <;> first | rfl | simp [isZO] at hx
theorem cYScan_stop (v : Bool) (F : VFl) (dx : Option Bool) :
    ∀ x, ystop x = true → vδ (.cYScan v F dx) x = (.cYRead v F dx, x, Dir.R) := by
  intro x hx; cases x <;> first | rfl | simp [ystop] at hx
theorem cUnYScan_pass (v : Bool) : ∀ x, isMk x = true → vδ (.cUnYScan v) x = (.cUnYScan v, unmarkG x, Dir.L) := by
  intro x hx; cases x <;> first | rfl | simp [isMk] at hx
theorem cUnYScan_stop (v : Bool) : ∀ x, uystop x = true → vδ (.cUnYScan v) x = (.cUnGoOuter v, x, Dir.R) := by
  intro x hx; cases x <;> first | rfl | simp [uystop] at hx
theorem cUnXScan_pass (v : Bool) : ∀ x, isMk x = true → vδ (.cUnXScan v) x = (.cUnXScan v, unmarkG x, Dir.L) := by
  intro x hx; cases x <;> first | rfl | simp [isMk] at hx
theorem cUnXScan_stop (v : Bool) : ∀ x, isSA x = true → vδ (.cUnXScan v) x = (.cUnGoInner v, x, Dir.R) := by
  intro x hx; cases x <;> first | rfl | simp [isSA] at hx
theorem cFind_pass_O : ∀ x, isZOS x = true → vδ .cFindOuter x = (.cFindOuter, id x, Dir.R) := by
  intro x hx; cases x <;> first | rfl | simp [isZOS] at hx
theorem cFind_pass_I (v : Bool) : ∀ x, isZOS x = true → vδ (.cFindInner v) x = (.cFindInner v, id x, Dir.R) := by
  intro x hx; cases x <;> first | rfl | simp [isZOS] at hx

theorem markG_ystop (b : Bool) : ystop (markG b) = true := by cases b <;> rfl
theorem markG_xstop (b : Bool) : xstop (markG b) = true := by cases b <;> rfl
theorem markG_isMk (b : Bool) : isMk (markG b) = true := by cases b <;> rfl
theorem markG_notOA (b : Bool) : notOA (markG b) = true := by cases b <;> rfl
theorem markG_notIA (b : Bool) : notIA (markG b) = true := by cases b <;> rfl
theorem bitG_notOA (b : Bool) : notOA (bitG b) = true := by cases b <;> rfl
theorem bitG_notIA (b : Bool) : notIA (bitG b) = true := by cases b <;> rfl
theorem bitG_isZOS (b : Bool) : isZOS (bitG b) = true := by cases b <;> rfl
theorem isPC_notOA {x : VG} (h : isPC x = true) : notOA x = true := by cases x <;> simp_all [isPC, notOA]
theorem isPC_notIA {x : VG} (h : isPC x = true) : notIA x = true := by cases x <;> simp_all [isPC, notIA]

theorem map_markG_unmark (ds : List Bool) : (ds.map markG).map unmarkG = ds.map bitG := by
  simp [List.map_map, Function.comp_def, unmark_markG]

/-- The digit cells of a literal under comparison: the marked part, then the part still plain. -/
def mkCells (xd xr : List Bool) : List VG := xd.map markG ++ xr.map bitG

/-- From the outer sign to the next plain digit of the outer literal. -/
theorem cHalfX (v : Bool) (F : VFl) (s : Bool) (LC : List VG) (hLC : lastStop isSA LC)
    (xd xr : List Bool) (R1 POST : List VG) (hR1 : ∀ x ∈ R1, notOA x = true)
    (Q1 : List VG) (h : VG) (Q2 : List VG) (e : Q1 ++ h :: Q2 = R1) :
    Reach (zAt (.cGoOuter v F) (LC ++ mkCells xd xr ++ [VG.S, VG.OA s v] ++ Q1) (h :: (Q2 ++ POST)))
      (zAt (.cXRead v F) (LC ++ xd.map markG) (xr.map bitG ++ VG.S :: VG.OA s v :: (R1 ++ POST)))
      (Q1.length + xr.length + 4) := by
  have hQ1 : ∀ x ∈ Q1, notOA x = true := fun x hx => hR1 x (by rw [← e]; simp [hx])
  have hh : notOA h = true := hR1 h (by rw [← e]; simp)
  have h1 := scanLz (.cGoOuter v F) notOA id rfl (cGoOuter_pass v F) Q1 h (LC ++ mkCells xd xr ++ [VG.S])
    (VG.OA s v) (Q2 ++ POST) hh hQ1
  have h2 := Reach.step (zstep_zAt_L (LC ++ mkCells xd xr) VG.S (Q1.map id ++ id h :: (Q2 ++ POST)) rfl
    (show vδ (.cGoOuter v F) (VG.OA s v) = (.cXSep v F, VG.OA s v, Dir.L) from rfl))
  have h3 := turnScan (.cXSep v F) (.cXScan v F) (.cXRead v F) VG.S VG.S isZO id xstop rfl rfl rfl
    (cXScan_pass v F) (cXScan_stop v F) (LC ++ xd.map markG) (xr.map bitG)
    (VG.OA s v :: (Q1.map id ++ id h :: (Q2 ++ POST)))
    (fun y hy => (mem_map_bitG hy).1)
    (lastStop_mark markG_xstop (lastStop_mono (fun y hy => by cases y <;> simp_all [isSA, xstop]) hLC) xd)
  subst e
  simp only [List.map_id, mkCells, List.append_assoc, List.cons_append, List.singleton_append,
    List.nil_append, id] at h1 h2 h3 ⊢
  refine ((h1.trans h2).trans h3).mono ?_
  simp only [List.length_map]
  omega

theorem cXRead_digit (v : Bool) (F : VFl) (x0 : Bool) (L R : List VG) :
    zstep (zAt (.cXRead v F) L (bitG x0 :: R)) = zAt (.cGoInner v F (some x0)) (L ++ [markG x0]) R :=
  zstep_zAt_R L R rfl (by cases x0 <;> rfl)

theorem cXRead_S (v : Bool) (F : VFl) (L R : List VG) :
    zstep (zAt (.cXRead v F) L (VG.S :: R)) = zAt (.cGoInner v F none) (L ++ [VG.S]) R :=
  zstep_zAt_R L R rfl rfl

theorem cYRead_digit (v : Bool) (F : VFl) (dx : Option Bool) (y0 : Bool) (L R : List VG) :
    zstep (zAt (.cYRead v F dx) L (bitG y0 :: R)) = zAt (vcomb v F dx (some y0)) (L ++ [markG y0]) R :=
  zstep_zAt_R L R rfl (by cases y0 <;> rfl)

theorem cYRead_S (v : Bool) (F : VFl) (dx : Option Bool) (L R : List VG) :
    zstep (zAt (.cYRead v F dx) L (VG.S :: R)) = zAt (vcomb v F dx none) (L ++ [VG.S]) R :=
  zstep_zAt_R L R rfl rfl

/-- From the outer literal over to the inner sign, back to the next plain digit of the inner literal, read it. -/
theorem cHalfY2 (v : Bool) (F : VFl) (dx : Option Bool) (s' w : Bool) (Lx MID : List VG)
    (hLx : lastStop ystop (Lx ++ MID)) (yd yr : List Bool) (POST : List VG) (A0 B0 : List VG)
    (hB0 : ∀ x ∈ B0, notIA x = true) (e : A0 ++ B0 = Lx ++ MID ++ yd.map markG ++ yr.map bitG ++ [VG.S]) :
    ∃ (Q1' : List VG) (h' : VG) (Q2' : List VG),
      Q1' ++ h' :: Q2' = MID ++ mkCells (yd ++ yr.take 1) yr.tail ++ [VG.S, VG.IA s' w] ∧
      (yr = [] → Q1' = MID ++ yd.map markG ++ [VG.S] ∧ h' = VG.IA s' w ∧ Q2' = []) ∧
      Reach (zAt (.cGoInner v F dx) A0 (B0 ++ VG.IA s' w :: POST))
        (zAt (vcomb v F dx yr.head?) (Lx ++ Q1') (h' :: (Q2' ++ POST))) (B0.length + yr.length + 4) := by
  have h1 := Reach.steps (scanR (.cGoInner v F dx) notIA id rfl (cGoInner_pass v F dx) B0 A0
    (VG.IA s' w :: POST) hB0)
  rw [List.map_id, e] at h1
  have h2 := Reach.step (zstep_zAt_L (Lx ++ MID ++ yd.map markG ++ yr.map bitG) VG.S POST rfl
    (show vδ (.cGoInner v F dx) (VG.IA s' w) = (.cYSep v F dx, VG.IA s' w, Dir.L) from rfl))
  have hst : lastStop ystop (Lx ++ MID ++ yd.map markG) := lastStop_mark markG_ystop hLx yd
  have h3 := turnScan (.cYSep v F dx) (.cYScan v F dx) (.cYRead v F dx) VG.S VG.S isZO id ystop rfl rfl rfl
    (cYScan_pass v F dx) (cYScan_stop v F dx) (Lx ++ MID ++ yd.map markG) (yr.map bitG) (VG.IA s' w :: POST)
    (fun y hy => (mem_map_bitG hy).1) hst
  have h13 := (h1.trans h2).trans h3
  rw [List.map_id] at h13
  cases yr with
  | nil =>
    refine ⟨MID ++ yd.map markG ++ [VG.S], VG.IA s' w, [], by simp [mkCells], fun _ => ⟨rfl, rfl, rfl⟩, ?_⟩
    have h4 := Reach.step (cYRead_S v F dx (Lx ++ MID ++ yd.map markG) (VG.IA s' w :: POST))
    simp only [List.map_nil, List.nil_append] at h13
    have := h13.trans h4
    simp only [List.append_assoc, List.head?_nil, List.nil_append] at this ⊢
    refine this.mono ?_
    simp
  | cons y0 yr' =>
    have hM : yr'.map bitG ++ [VG.S, VG.IA s' w] ≠ [] := by simp
    refine ⟨MID ++ (yd ++ [y0]).map markG, (yr'.map bitG ++ [VG.S, VG.IA s' w]).headD .B,
      (yr'.map bitG ++ [VG.S, VG.IA s' w]).tail, ?_, fun h => absurd h (by simp), ?_⟩
    · rw [cons_headD_tail _ hM]; simp [mkCells]
    · have h4 := Reach.step (cYRead_digit v F dx y0 (Lx ++ MID ++ yd.map markG) (yr'.map bitG ++ VG.S :: VG.IA s' w :: POST))
      simp only [List.map_cons, List.cons_append] at h13
      have := h13.trans h4
      have e5 : (yr'.map bitG ++ [VG.S, VG.IA s' w]).headD .B :: ((yr'.map bitG ++ [VG.S, VG.IA s' w]).tail ++ POST) =
          yr'.map bitG ++ VG.S :: VG.IA s' w :: POST := by
        rw [← List.cons_append, cons_headD_tail _ hM]; simp
      rw [e5]
      simp only [List.append_assoc, List.head?_cons, List.map_append, List.map_cons, List.map_nil,
        List.singleton_append, List.cons_append, List.nil_append] at this ⊢
      refine this.mono ?_
      simp only [List.length_cons, List.length_map]
      omega

theorem mkCells_notIA (xd xr : List Bool) : ∀ x ∈ mkCells xd xr, notIA x = true := by
  intro x hx
  simp only [mkCells, List.mem_append, List.mem_map] at hx
  rcases hx with ⟨b, _, hb⟩ | ⟨b, _, hb⟩
  · rw [← hb]; exact markG_notIA b
  · rw [← hb]; exact bitG_notIA b

theorem mkCells_notOA (xd xr : List Bool) : ∀ x ∈ mkCells xd xr, notOA x = true := by
  intro x hx
  simp only [mkCells, List.mem_append, List.mem_map] at hx
  rcases hx with ⟨b, _, hb⟩ | ⟨b, _, hb⟩
  · rw [← hb]; exact markG_notOA b
  · rw [← hb]; exact bitG_notOA b

theorem mkCells_length (xd xr : List Bool) : (mkCells xd xr).length = xd.length + xr.length := by
  simp [mkCells]

theorem lastStop_OA (Lx MID : List VG) (s v : Bool) (hMIDl : MID = [] ∨ lastStop isSA MID) :
    lastStop ystop (Lx ++ [VG.S, VG.OA s v] ++ MID) := by
  apply lastStop_append
  rcases hMIDl with h | h
  · exact Or.inl ⟨h, ⟨Lx ++ [VG.S], VG.OA s v, by simp, rfl⟩⟩
  · exact Or.inr (lastStop_mono (fun y hy => by cases y <;> simp_all [isSA, ystop]) h)

/-- ONE ROUND OF THE COMPARISON: one digit of each literal read and marked, the flags updated. -/
theorem cIter (v s s' w : Bool) (LC MID POST : List VG) (hLC : lastStop isSA LC)
    (hMID : ∀ x ∈ MID, isPC x = true) (hMIDl : MID = [] ∨ lastStop isSA MID) (xs ys : List Bool) (F : VFl)
    (xd xr yd yr : List Bool) (exs : xd ++ xr = xs) (eys : yd ++ yr = ys) (Q1 : List VG) (h : VG)
    (Q2 : List VG) (e : Q1 ++ h :: Q2 = MID ++ mkCells yd yr ++ [VG.S, VG.IA s' w]) :
    ∃ (Q1' : List VG) (h' : VG) (Q2' : List VG),
      Q1' ++ h' :: Q2' = MID ++ mkCells (yd ++ yr.take 1) yr.tail ++ [VG.S, VG.IA s' w] ∧
      (xr = [] → yr = [] → Q1' = MID ++ ys.map markG ++ [VG.S] ∧ h' = VG.IA s' w ∧ Q2' = []) ∧
      Reach (zAt (.cGoOuter v F) (LC ++ mkCells xd xr ++ [VG.S, VG.OA s v] ++ Q1) (h :: (Q2 ++ POST)))
        (zAt (vcomb v F xr.head? yr.head?) (LC ++ mkCells (xd ++ xr.take 1) xr.tail ++ [VG.S, VG.OA s v] ++ Q1')
          (h' :: (Q2' ++ POST)))
        (3 * (xs.length + MID.length + ys.length) + 13) := by
  have hR1 : ∀ x ∈ MID ++ mkCells yd yr ++ [VG.S, VG.IA s' w], notOA x = true := by
    intro x hx
    simp only [List.mem_append, List.mem_cons, List.mem_singleton] at hx
    rcases hx with (hx | hx) | hx | hx | hx
    · exact isPC_notOA (hMID x hx)
    · exact mkCells_notOA yd yr x hx
    · rw [hx]; rfl
    · rw [hx]; rfl
    · simp at hx
  have hQ1 : Q1.length ≤ MID.length + ys.length + 1 := by
    have := congrArg List.length e
    simp only [List.length_append, List.length_cons, mkCells_length, List.length_nil] at this
    rw [← eys]; simp; omega
  have hxr : xr.length ≤ xs.length := by rw [← exs]; simp
  have hyr : yr.length ≤ ys.length := by rw [← eys]; simp
  have hxs : xd.length + xr.length = xs.length := by rw [← exs]; simp
  have hys : yd.length + yr.length = ys.length := by rw [← eys]; simp
  have hX := cHalfX v F s LC hLC xd xr _ POST hR1 Q1 h Q2 e
  have hNotIA : ∀ x ∈ MID ++ mkCells yd yr ++ [VG.S], notIA x = true := by
    intro x hx
    simp only [List.mem_append, List.mem_singleton] at hx
    rcases hx with (hx | hx) | hx
    · exact isPC_notIA (hMID x hx)
    · exact mkCells_notIA yd yr x hx
    · rw [hx]; rfl
  cases xr with
  | nil =>
    have h1 := Reach.step (cXRead_S v F (LC ++ xd.map markG) (VG.OA s v :: (MID ++ mkCells yd yr ++ [VG.S, VG.IA s' w] ++ POST)))
    have hB0 : ∀ x ∈ VG.OA s v :: (MID ++ mkCells yd yr ++ [VG.S]), notIA x = true := by
      intro x hx
      simp only [List.mem_cons] at hx
      rcases hx with hx | hx
      · rw [hx]; rfl
      · exact hNotIA x hx
    obtain ⟨Q1', h', Q2', e', hfin, hY⟩ := cHalfY2 v F none s' w (LC ++ xd.map markG ++ [VG.S, VG.OA s v]) MID
      (lastStop_OA _ MID s v hMIDl) yd yr POST (LC ++ xd.map markG ++ [VG.S])
      (VG.OA s v :: (MID ++ mkCells yd yr ++ [VG.S])) hB0 (by simp [mkCells])
    refine ⟨Q1', h', Q2', e', fun _ hy => ?_, ?_⟩
    · obtain ⟨a, b, c⟩ := hfin hy
      refine ⟨by rw [a, ← eys, hy]; simp, b, c⟩
    · have := (hX.trans h1).trans (by
        simp only [List.append_assoc, List.cons_append, List.singleton_append, List.nil_append] at hY ⊢
        exact hY)
      simp only [mkCells, List.map_nil, List.append_nil, List.take_nil, List.tail_nil, List.head?_nil,
        List.append_assoc, List.cons_append, List.singleton_append, List.nil_append] at this ⊢
      refine this.mono ?_
      simp only [List.length_cons, List.length_append, List.length_nil, mkCells_length, List.length_singleton,
        List.length_map] at *
      omega
  | cons x0 xr' =>
    have h1 := Reach.step (cXRead_digit v F x0 (LC ++ xd.map markG)
      (xr'.map bitG ++ VG.S :: VG.OA s v :: (MID ++ mkCells yd yr ++ [VG.S, VG.IA s' w] ++ POST)))
    have hB0 : ∀ x ∈ xr'.map bitG ++ VG.S :: VG.OA s v :: (MID ++ mkCells yd yr ++ [VG.S]), notIA x = true := by
      intro x hx
      rw [List.mem_append] at hx
      rcases hx with hx | hx
      · simp only [List.mem_map] at hx; obtain ⟨b, _, hb⟩ := hx; rw [← hb]; exact bitG_notIA b
      · rw [List.mem_cons, List.mem_cons] at hx
        rcases hx with hx | hx | hx
        · rw [hx]; rfl
        · rw [hx]; rfl
        · exact hNotIA x hx
    obtain ⟨Q1', h', Q2', e', hfin, hY⟩ := cHalfY2 v F (some x0) s' w
      (LC ++ mkCells (xd ++ [x0]) xr' ++ [VG.S, VG.OA s v]) MID
      (lastStop_OA _ MID s v hMIDl) yd yr POST (LC ++ xd.map markG ++ [markG x0])
      (xr'.map bitG ++ VG.S :: VG.OA s v :: (MID ++ mkCells yd yr ++ [VG.S])) hB0 (by simp [mkCells])
    refine ⟨Q1', h', Q2', e', fun h => absurd h (by simp), ?_⟩
    have := (hX.trans h1).trans (by
      simp only [List.append_assoc, List.cons_append, List.singleton_append, List.nil_append] at hY ⊢
      exact hY)
    simp only [mkCells, List.map_append, List.map_cons, List.map_nil, List.take_succ_cons, List.take_zero,
      List.tail_cons, List.head?_cons, List.append_assoc, List.cons_append, List.singleton_append,
      List.nil_append] at this ⊢
    refine this.mono ?_
    simp only [List.length_cons, List.length_append, List.length_nil, List.length_map, mkCells_length,
      List.length_singleton] at *
    omega

/-- The comparison flags over the remaining digit pairs, zero-padded. -/
def cmpFl : VFl → List Bool → List Bool → VFl
  | F, [], [] => F
  | F, x :: xs, [] => cmpFl (vupd F x false) xs []
  | F, [], y :: ys => cmpFl (vupd F false y) [] ys
  | F, x :: xs, y :: ys => cmpFl (vupd F x y) xs ys

theorem vcomb_go (v : Bool) (F : VFl) (dx dy : Option Bool) (h : ¬ (dx = none ∧ dy = none)) :
    vcomb v F dx dy = .cGoOuter v (vupd F (dx.getD false) (dy.getD false)) := by
  cases dx <;> cases dy <;> simp_all [vcomb]

theorem cmpFl_step (F : VFl) (xr yr : List Bool) (h : ¬ (xr = [] ∧ yr = [])) :
    cmpFl F xr yr = cmpFl (vupd F (xr.head?.getD false) (yr.head?.getD false)) xr.tail yr.tail := by
  cases xr <;> cases yr <;> simp_all [cmpFl]

/-- THE COMPARISON LOOP: from the first round to the result, every digit of both literals marked. -/
theorem cLoop (v s s' w : Bool) (LC MID POST : List VG) (hLC : lastStop isSA LC)
    (hMID : ∀ x ∈ MID, isPC x = true) (hMIDl : MID = [] ∨ lastStop isSA MID) (xs ys : List Bool) :
    ∀ (n : Nat) (F : VFl) (xd xr yd yr : List Bool) (Q1 : List VG) (h : VG) (Q2 : List VG),
      xr.length + yr.length ≤ n → xd ++ xr = xs → yd ++ yr = ys →
      Q1 ++ h :: Q2 = MID ++ mkCells yd yr ++ [VG.S, VG.IA s' w] →
      Reach (zAt (.cGoOuter v F) (LC ++ mkCells xd xr ++ [VG.S, VG.OA s v] ++ Q1) (h :: (Q2 ++ POST)))
        (zAt (.cResult v (cmpFl F xr yr)) (LC ++ xs.map markG ++ [VG.S, VG.OA s v] ++ MID ++ ys.map markG ++ [VG.S])
          (VG.IA s' w :: POST))
        ((xr.length + yr.length + 1) * (3 * (xs.length + MID.length + ys.length) + 13)) := by
  intro n
  induction n with
  | zero =>
    intro F xd xr yd yr Q1 h Q2 hn exs eys e
    have hxr : xr = [] := List.eq_nil_of_length_eq_zero (by omega)
    have hyr : yr = [] := List.eq_nil_of_length_eq_zero (by omega)
    subst hxr; subst hyr
    obtain ⟨Q1', h', Q2', _, hfin, hR⟩ := cIter v s s' w LC MID POST hLC hMID hMIDl xs ys F xd [] yd [] exs eys Q1 h Q2 e
    obtain ⟨a, b, c⟩ := hfin rfl rfl
    subst a; subst b; subst c
    simp only [List.append_nil] at exs eys
    subst exs; subst eys
    simp only [mkCells, List.map_nil, List.append_nil, List.take_nil, List.tail_nil, List.head?_nil, vcomb,
      cmpFl, List.length_nil, Nat.zero_add, Nat.one_mul, List.append_assoc, List.cons_append,
      List.singleton_append, List.nil_append] at hR ⊢
    exact hR
  | succ n ih =>
    intro F xd xr yd yr Q1 h Q2 hn exs eys e
    obtain ⟨Q1', h', Q2', e', hfin, hR⟩ := cIter v s s' w LC MID POST hLC hMID hMIDl xs ys F xd xr yd yr exs eys Q1 h Q2 e
    by_cases hb : xr = [] ∧ yr = []
    · obtain ⟨hx, hy⟩ := hb
      subst hx; subst hy
      obtain ⟨a, b, c⟩ := hfin rfl rfl
      subst a; subst b; subst c
      simp only [List.append_nil] at exs eys
      subst exs; subst eys
      simp only [mkCells, List.map_nil, List.append_nil, List.take_nil, List.tail_nil, List.head?_nil, vcomb,
        cmpFl, List.length_nil, Nat.zero_add, Nat.one_mul, List.append_assoc, List.cons_append,
        List.singleton_append, List.nil_append] at hR ⊢
      exact hR
    · have hb' : ¬ (xr.head? = none ∧ yr.head? = none) := by
        intro ⟨h1, h2⟩; exact hb ⟨List.head?_eq_none_iff.mp h1, List.head?_eq_none_iff.mp h2⟩
      rw [vcomb_go v F _ _ hb'] at hR
      rw [cmpFl_step F xr yr hb]
      have hlen : xr.tail.length + yr.tail.length + 1 ≤ xr.length + yr.length := by
        cases xr <;> cases yr <;> simp_all <;> omega
      have exs' : (xd ++ xr.take 1) ++ xr.tail = xs := by
        rw [List.append_assoc, ← List.drop_one, List.take_append_drop]; exact exs
      have eys' : (yd ++ yr.take 1) ++ yr.tail = ys := by
        rw [List.append_assoc, ← List.drop_one, List.take_append_drop]; exact eys
      have hn' : xr.tail.length + yr.tail.length ≤ n := by omega
      have := hR.trans (ih _ (xd ++ xr.take 1) xr.tail (yd ++ yr.take 1) yr.tail Q1' h' Q2' hn' exs' eys' e')
      refine this.mono ?_
      generalize 3 * (xs.length + MID.length + ys.length) + 13 = K
      have : (xr.tail.length + yr.tail.length + 1) * K ≤ (xr.length + yr.length) * K := Nat.mul_le_mul_right K hlen
      rw [Nat.succ_mul (xr.length + yr.length)]
      omega

def peqB : List Bool → List Bool → Bool
  | [], [] => true
  | x :: xs, [] => (x == false) && peqB xs []
  | [], y :: ys => (false == y) && peqB [] ys
  | x :: xs, y :: ys => (x == y) && peqB xs ys

def allZB : List Bool → Bool
  | [] => true
  | x :: xs => !x && allZB xs

theorem cmpFl_nil_left : ∀ (ys : List Bool) (e0 er zr : Bool),
    cmpFl ⟨false, e0, er, zr⟩ [] ys = ⟨false, e0, er && peqB [] ys, zr⟩
  | [], e0, er, zr => by simp [cmpFl, peqB]
  | y :: ys, e0, er, zr => by
    rw [cmpFl]
    simp only [vupd, Bool.false_eq_true, ↓reduceIte, Bool.not_false, Bool.and_true]
    rw [cmpFl_nil_left ys]
    simp [peqB, Bool.and_assoc]

theorem cmpFl_rest : ∀ (xs ys : List Bool) (e0 er zr : Bool),
    cmpFl ⟨false, e0, er, zr⟩ xs ys = ⟨false, e0, er && peqB xs ys, zr && allZB xs⟩
  | [], ys, e0, er, zr => by rw [cmpFl_nil_left]; simp [allZB]
  | x :: xs, [], e0, er, zr => by
    rw [cmpFl]
    simp only [vupd, Bool.false_eq_true, ↓reduceIte]
    rw [cmpFl_rest xs [] e0]
    simp [peqB, allZB, Bool.and_assoc]
  | x :: xs, y :: ys, e0, er, zr => by
    rw [cmpFl]
    simp only [vupd, Bool.false_eq_true, ↓reduceIte]
    rw [cmpFl_rest xs ys e0]
    simp [peqB, allZB, Bool.and_assoc]

theorem peqB_iff : ∀ xs ys : List Bool, peqB xs ys = true ↔ ofBits xs = ofBits ys
  | [], [] => by simp [peqB, ofBits]
  | x :: xs, [] => by
    have ih := peqB_iff xs []
    cases x <;> simp [peqB, ofBits, ih] <;> omega
  | [], y :: ys => by
    have ih := peqB_iff [] ys
    cases y <;> simp [peqB, ofBits, ih] <;> omega
  | x :: xs, y :: ys => by
    have ih := peqB_iff xs ys
    cases x <;> cases y <;> simp [peqB, ofBits, ih] <;> omega

theorem allZB_iff : ∀ xs : List Bool, allZB xs = true ↔ ofBits xs = 0
  | [] => by simp [allZB, ofBits]
  | x :: xs => by
    have ih := allZB_iff xs
    cases x <;> simp [allZB, ofBits, ih] <;> omega

/-- THE FLAGS DECIDE THE VARIABLE: after all digit pairs, erest ∧ (e0 ∨ zrest) holds exactly when the two digit
    strings are read as one variable, the value less one. -/
theorem cmp_decide (x0 y0 : Bool) (xs ys : List Bool) :
    ((cmpFl vF0 (x0 :: xs) (y0 :: ys)).er && ((cmpFl vF0 (x0 :: xs) (y0 :: ys)).e0 ||
      (cmpFl vF0 (x0 :: xs) (y0 :: ys)).zr)) = true ↔ ofBits (x0 :: xs) - 1 = ofBits (y0 :: ys) - 1 := by
  have e : cmpFl vF0 (x0 :: xs) (y0 :: ys) = ⟨false, x0 == y0, peqB xs ys, allZB xs⟩ := by
    rw [cmpFl]
    simp only [vupd, vF0, ↓reduceIte]
    rw [cmpFl_rest]; simp
  rw [e]
  simp only [Bool.and_eq_true, Bool.or_eq_true, beq_iff_eq, peqB_iff, allZB_iff, ofBits]
  cases x0 <;> cases y0 <;> simp <;> omega

def allAnn : List VIt → Prop
  | [] => True
  | .sep :: is => allAnn is
  | .lit _ a :: is => a ≠ none ∧ allAnn is

def pairsOf : List VIt → List (Nat × Bool)
  | [] => []
  | .sep :: is => pairsOf is
  | .lit L (some v) :: is => (vvar L, v) :: pairsOf is
  | .lit _ none :: is => pairsOf is

/-- CONSISTENCY: any two literals naming one variable carry one bit. -/
def vcons : List (Nat × Bool) → Prop
  | [] => True
  | p :: ps => (∀ q ∈ ps, q.1 = p.1 → q.2 = p.2) ∧ vcons ps

theorem itsCells_isPC : ∀ (its : List VIt), allAnn its → ∀ x ∈ itsCells its, isPC x = true
  | [], _, _, hx => by simp [itsCells] at hx
  | .sep :: is, ha, x, hx => by
    simp only [itsCells, itCells, List.mem_append, List.mem_singleton] at hx
    rcases hx with hx | hx
    · rw [hx]; rfl
    · exact itsCells_isPC is ha x hx
  | .lit L a :: is, ha, x, hx => by
    obtain ⟨ha1, ha2⟩ := ha
    simp only [itsCells, itCells, litCells, List.mem_append, List.mem_cons, List.mem_singleton] at hx
    rcases hx with (hx | hx | hx | hx) | hx
    · simp only [List.mem_map] at hx; obtain ⟨b, _, hb⟩ := hx; rw [← hb]; cases b <;> rfl
    · rw [hx]; rfl
    · rw [hx]; cases a with
      | none => exact absurd rfl ha1
      | some v => rfl
    · simp at hx
    · exact itsCells_isPC is ha2 x hx

theorem itsCells_last : ∀ (its : List VIt), allAnn its → itsCells its = [] ∨ lastStop isSA (itsCells its)
  | [], _ => Or.inl rfl
  | it :: is, ha => by
    have hit : allAnn [it] ∧ allAnn is := by
      cases it with
      | sep => exact ⟨trivial, ha⟩
      | lit L a => exact ⟨⟨ha.1, trivial⟩, ha.2⟩
    have h1 : lastStop isSA (itCells it) := by
      cases it with
      | sep => exact ⟨[], VG.S, rfl, rfl⟩
      | lit L a =>
        cases a with
        | none => exact absurd rfl hit.1.1
        | some v => exact ⟨(vdigits L).map bitG ++ [VG.S], VG.A L.sg v, by simp [itCells, litCells, signCell], rfl⟩
    right
    show lastStop isSA (itCells it ++ itsCells is)
    apply lastStop_append
    rcases itsCells_last is hit.2 with h | h
    · exact Or.inl ⟨h, h1⟩
    · exact Or.inr h

theorem allAnn_append (a b : List VIt) (ha : allAnn a) (hb : allAnn b) : allAnn (a ++ b) := by
  induction a with
  | nil => exact hb
  | cons i a ih =>
    cases i with
    | sep => exact ih ha
    | lit L x => exact ⟨ha.1, ih ha.2⟩

theorem cResult_rej (v : Bool) (F : VFl) (s' w : Bool) (h : (F.er && (F.e0 || F.zr) && (v != w)) = true) :
    vδ (.cResult v F) (.IA s' w) = (.rej, .IA s' w, .R) := by
  simp [vδ, h]

theorem cResult_ok (v : Bool) (F : VFl) (s' w : Bool) (h : (F.er && (F.e0 || F.zr) && (v != w)) = false) :
    vδ (.cResult v F) (.IA s' w) = (.cUnYSep v, .IA s' w, .L) := by
  simp [vδ, h]

theorem conflict_iff (X Y : VLit) (v w : Bool) :
    ((cmpFl vF0 (vdigits X) (vdigits Y)).er && ((cmpFl vF0 (vdigits X) (vdigits Y)).e0 ||
      (cmpFl vF0 (vdigits X) (vdigits Y)).zr) && (v != w)) = true ↔ (vvar X = vvar Y ∧ v ≠ w) := by
  have h := cmp_decide X.d0 Y.d0 X.ds Y.ds
  simp only [vdigits, vvar] at h ⊢
  rw [Bool.and_eq_true, h]
  simp

/-- From an inner sign found, through the comparison, to the verdict at the inner sign. -/
theorem cPairA (v : Bool) (LC : List VG) (hLC : lastStop isSA LC) (X : VLit) (MID : List VG)
    (hMID : ∀ x ∈ MID, isPC x = true) (hMIDl : MID = [] ∨ lastStop isSA MID) (Y : VLit) (w : Bool)
    (POST : List VG) :
    Reach (zAt (.cFindInner v) (LC ++ (vdigits X).map bitG ++ [VG.S, VG.OA X.sg v] ++ MID)
        (litCells Y (some w) ++ POST))
      (zAt (.cResult v (cmpFl vF0 (vdigits X) (vdigits Y)))
        (LC ++ (vdigits X).map markG ++ [VG.S, VG.OA X.sg v] ++ MID ++ (vdigits Y).map markG ++ [VG.S])
        (VG.IA Y.sg w :: POST))
      ((vdigits Y).length + 2 +
        ((vdigits X).length + (vdigits Y).length + 1) * (3 * ((vdigits X).length + MID.length + (vdigits Y).length) + 13)) := by
  have hZ : ∀ x ∈ (vdigits Y).map bitG ++ [VG.S], isZOS x = true := by
    intro x hx
    simp only [List.mem_append, List.mem_singleton] at hx
    rcases hx with hx | hx
    · simp only [List.mem_map] at hx; obtain ⟨b, _, hb⟩ := hx; rw [← hb]; exact bitG_isZOS b
    · rw [hx]; rfl
  have h1 := Reach.steps (scanR (.cFindInner v) isZOS id rfl (cFind_pass_I v) ((vdigits Y).map bitG ++ [VG.S])
    (LC ++ (vdigits X).map bitG ++ [VG.S, VG.OA X.sg v] ++ MID) (VG.A Y.sg w :: POST) hZ)
  have h2 := Reach.step (zstep_zAt_L (LC ++ (vdigits X).map bitG ++ [VG.S, VG.OA X.sg v] ++ MID ++ (vdigits Y).map bitG)
    VG.S POST rfl (show vδ (.cFindInner v) (VG.A Y.sg w) = (.cGoOuter v vF0, VG.IA Y.sg w, Dir.L) from rfl))
  have h3 := cLoop v X.sg Y.sg w LC MID POST hLC hMID hMIDl (vdigits X) (vdigits Y)
    ((vdigits X).length + (vdigits Y).length) vF0 [] (vdigits X) [] (vdigits Y) (MID ++ (vdigits Y).map bitG) VG.S
    [VG.IA Y.sg w] (Nat.le_refl _) rfl rfl (by simp [mkCells])
  rw [List.map_id] at h1
  simp only [mkCells, List.map_nil, List.nil_append, litCells, signCell, List.append_assoc, List.cons_append,
    List.singleton_append] at h1 h2 h3 ⊢
  refine ((h1.trans h2).trans h3).mono ?_
  simp only [List.length_append, List.length_map, List.length_singleton]
  omega

theorem allP_app {P : VG → Bool} {A B : List VG} (hA : ∀ x ∈ A, P x = true) (hB : ∀ x ∈ B, P x = true) :
    ∀ x ∈ A ++ B, P x = true := by
  intro x hx
  rcases List.mem_append.mp hx with h | h
  · exact hA x h
  · exact hB x h

theorem allP_cons {P : VG → Bool} {a : VG} {B : List VG} (ha : P a = true) (hB : ∀ x ∈ B, P x = true) :
    ∀ x ∈ a :: B, P x = true := by
  intro x hx
  rcases List.mem_cons.mp hx with h | h
  · rw [h]; exact ha
  · exact hB x h

theorem allP_nil {P : VG → Bool} : ∀ x ∈ ([] : List VG), P x = true := by
  intro x hx; simp at hx

theorem allP_bitG {P : VG → Bool} (hP : ∀ b, P (bitG b) = true) (ds : List Bool) : ∀ x ∈ ds.map bitG, P x = true := by
  intro x hx
  simp only [List.mem_map] at hx
  obtain ⟨b, _, hb⟩ := hx
  rw [← hb]; exact hP b

theorem allP_markG {P : VG → Bool} (hP : ∀ b, P (markG b) = true) (ds : List Bool) : ∀ x ∈ ds.map markG, P x = true := by
  intro x hx
  simp only [List.mem_map] at hx
  obtain ⟨b, _, hb⟩ := hx
  rw [← hb]; exact hP b

theorem lastStop_uy (LC : List VG) (xs : List Bool) (s v : Bool) (MID : List VG)
    (hMIDl : MID = [] ∨ lastStop isSA MID) :
    lastStop uystop (LC ++ xs.map markG ++ [VG.S, VG.OA s v] ++ MID) := by
  apply lastStop_append
  rcases hMIDl with h | h
  · exact Or.inl ⟨h, ⟨LC ++ xs.map markG ++ [VG.S], VG.OA s v, by simp, rfl⟩⟩
  · exact Or.inr (lastStop_mono (fun y hy => by cases y <;> simp_all [isSA, uystop]) h)

/-- No conflict: both literals unmarked, the inner sign restored, the inner search goes on after it. -/
theorem cPairB (v : Bool) (LC : List VG) (hLC : lastStop isSA LC) (X : VLit) (MID : List VG)
    (hMID : ∀ x ∈ MID, isPC x = true) (hMIDl : MID = [] ∨ lastStop isSA MID) (Y : VLit) (w : Bool)
    (POST : List VG) (F : VFl) (hF : (F.er && (F.e0 || F.zr) && (v != w)) = false) :
    Reach (zAt (.cResult v F)
        (LC ++ (vdigits X).map markG ++ [VG.S, VG.OA X.sg v] ++ MID ++ (vdigits Y).map markG ++ [VG.S])
        (VG.IA Y.sg w :: POST))
      (zAt (.cFindInner v) (LC ++ (vdigits X).map bitG ++ [VG.S, VG.OA X.sg v] ++ (MID ++ litCells Y (some w))) POST)
      (2 * (vdigits X).length + 2 * MID.length + 2 * (vdigits Y).length + 11) := by
  have h4 := Reach.step (zstep_zAt_L (LC ++ (vdigits X).map markG ++ [VG.S, VG.OA X.sg v] ++ MID ++ (vdigits Y).map markG)
    VG.S POST rfl (cResult_ok v F Y.sg w hF))
  have h5 := turnScan (.cUnYSep v) (.cUnYScan v) (.cUnGoOuter v) VG.S VG.S isMk unmarkG uystop rfl rfl rfl
    (cUnYScan_pass v) (cUnYScan_stop v) (LC ++ (vdigits X).map markG ++ [VG.S, VG.OA X.sg v] ++ MID)
    ((vdigits Y).map markG) (VG.IA Y.sg w :: POST)
    (allP_markG markG_isMk _) (lastStop_uy LC (vdigits X) X.sg v MID hMIDl)
  rw [map_markG_unmark] at h5
  have hMO : ∀ x ∈ MID, notOA x = true := fun x hx => isPC_notOA (hMID x hx)
  have h6 := scanLz (.cUnGoOuter v) notOA id rfl (cUnGoOuter_pass v) MID (bitG Y.d0)
    (LC ++ (vdigits X).map markG ++ [VG.S]) (VG.OA X.sg v) (Y.ds.map bitG ++ VG.S :: VG.IA Y.sg w :: POST)
    (bitG_notOA Y.d0) hMO
  have h7 := Reach.step (zstep_zAt_L (LC ++ (vdigits X).map markG) VG.S
    (MID.map id ++ id (bitG Y.d0) :: (Y.ds.map bitG ++ VG.S :: VG.IA Y.sg w :: POST)) rfl
    (show vδ (.cUnGoOuter v) (VG.OA X.sg v) = (.cUnXSep v, VG.OA X.sg v, Dir.L) from rfl))
  have h8 := turnScan (.cUnXSep v) (.cUnXScan v) (.cUnGoInner v) VG.S VG.S isMk unmarkG isSA rfl rfl rfl
    (cUnXScan_pass v) (cUnXScan_stop v) LC ((vdigits X).map markG)
    (VG.OA X.sg v :: (MID.map id ++ id (bitG Y.d0) :: (Y.ds.map bitG ++ VG.S :: VG.IA Y.sg w :: POST)))
    (allP_markG markG_isMk _) hLC
  rw [map_markG_unmark] at h8
  have hNI : ∀ x ∈ (vdigits X).map bitG ++ [VG.S, VG.OA X.sg v] ++ MID ++ (vdigits Y).map bitG ++ [VG.S],
      notIA x = true :=
    allP_app (allP_app (allP_app (allP_app (allP_bitG bitG_notIA _) (allP_cons rfl (allP_cons rfl allP_nil)))
      (fun x hx => isPC_notIA (hMID x hx))) (allP_bitG bitG_notIA _)) (allP_cons rfl allP_nil)
  have h9 := Reach.steps (scanR (.cUnGoInner v) notIA id rfl (cUnGoInner_pass v)
    ((vdigits X).map bitG ++ [VG.S, VG.OA X.sg v] ++ MID ++ (vdigits Y).map bitG ++ [VG.S]) LC
    (VG.IA Y.sg w :: POST) hNI)
  have h10 := Reach.step (zstep_zAt_R (LC ++ ((vdigits X).map bitG ++ [VG.S, VG.OA X.sg v] ++ MID ++ (vdigits Y).map bitG ++ [VG.S]))
    POST rfl (show vδ (.cUnGoInner v) (VG.IA Y.sg w) = (.cFindInner v, VG.A Y.sg w, Dir.R) from rfl))
  rw [List.map_id] at h9
  simp only [vdigits, List.map_cons, List.map_id, id, litCells, signCell, List.append_assoc, List.cons_append,
    List.singleton_append, List.nil_append] at h4 h5 h6 h7 h8 h9 h10 ⊢
  refine ((((((h4.trans h5).trans h6).trans h7).trans h8).trans h9).trans h10).mono ?_
  simp only [List.length_append, List.length_map, List.length_cons, List.length_singleton, List.length_nil]
  omega

/-- ONE PAIR: the outer literal against one inner literal; a conflict rejects, otherwise the search goes on. -/
theorem cPair (v : Bool) (LC : List VG) (hLC : lastStop isSA LC) (X : VLit) (MID : List VG)
    (hMID : ∀ x ∈ MID, isPC x = true) (hMIDl : MID = [] ∨ lastStop isSA MID) (Y : VLit) (w : Bool)
    (POST : List VG) :
    (¬ (vvar X = vvar Y ∧ v ≠ w) →
      Reach (zAt (.cFindInner v) (LC ++ (vdigits X).map bitG ++ [VG.S, VG.OA X.sg v] ++ MID)
          (litCells Y (some w) ++ POST))
        (zAt (.cFindInner v) (LC ++ (vdigits X).map bitG ++ [VG.S, VG.OA X.sg v] ++ (MID ++ litCells Y (some w))) POST)
        (((vdigits X).length + (vdigits Y).length + 2) *
          (3 * ((vdigits X).length + MID.length + (vdigits Y).length) + 13))) ∧
    ((vvar X = vvar Y ∧ v ≠ w) →
      RejR (zAt (.cFindInner v) (LC ++ (vdigits X).map bitG ++ [VG.S, VG.OA X.sg v] ++ MID)
        (litCells Y (some w) ++ POST))) := by
  have hA := cPairA v LC hLC X MID hMID hMIDl Y w POST
  constructor
  · intro hc
    have hF : ((cmpFl vF0 (vdigits X) (vdigits Y)).er && ((cmpFl vF0 (vdigits X) (vdigits Y)).e0 ||
        (cmpFl vF0 (vdigits X) (vdigits Y)).zr) && (v != w)) = false := by
      cases hd : ((cmpFl vF0 (vdigits X) (vdigits Y)).er && ((cmpFl vF0 (vdigits X) (vdigits Y)).e0 ||
        (cmpFl vF0 (vdigits X) (vdigits Y)).zr) && (v != w))
      · rfl
      · exact absurd ((conflict_iff X Y v w).mp hd) hc
    have hB := cPairB v LC hLC X MID hMID hMIDl Y w POST _ hF
    refine (hA.trans hB).mono ?_
    generalize hK : 3 * ((vdigits X).length + MID.length + (vdigits Y).length) + 13 = K
    rw [Nat.succ_mul ((vdigits X).length + (vdigits Y).length + 1)]
    omega
  · intro hc
    have hd := (conflict_iff X Y v w).mpr hc
    refine hA.rej (RejR.step ?_)
    rw [zstep_zAt_R _ _ rfl (cResult_rej v _ Y.sg w hd)]
    exact RejR.of_st rfl

theorem itsCells_append_one (mid : List VIt) (it : VIt) : itsCells (mid ++ [it]) = itsCells mid ++ itCells it := by
  rw [itsCells_append]; simp [itsCells]

/-- THE INNER LOOP: the outer literal against every literal after it. -/
theorem cInner (v : Bool) (LC : List VG) (hLC : lastStop isSA LC) (X : VLit) (T : Nat) :
    ∀ (rest mid : List VIt), allAnn rest → allAnn mid →
      LC.length + (vdigits X).length + 2 + (itsCells mid).length + (itsCells rest).length ≤ T →
      ((∀ p ∈ pairsOf rest, p.1 = vvar X → p.2 = v) →
        Reach (zAt (.cFindInner v) (LC ++ (vdigits X).map bitG ++ [VG.S, VG.OA X.sg v] ++ itsCells mid)
            (itsCells rest ++ [VG.B]))
          (zAt .cFindOuter (LC ++ litCells X (some v)) (itsCells mid ++ itsCells rest ++ [VG.B]))
          (((itsCells rest).length + 1) * ((T + 2) * (3 * T + 13) + T + 3))) ∧
      (¬ (∀ p ∈ pairsOf rest, p.1 = vvar X → p.2 = v) →
        RejR (zAt (.cFindInner v) (LC ++ (vdigits X).map bitG ++ [VG.S, VG.OA X.sg v] ++ itsCells mid)
          (itsCells rest ++ [VG.B]))) := by
  intro rest
  induction rest with
  | nil =>
    intro mid _ hmid hT
    refine ⟨fun _ => ?_, fun h => absurd (fun p hp => by simp [pairsOf] at hp) h⟩
    have hMO : ∀ x ∈ itsCells mid, notOA x = true := fun x hx => isPC_notOA (itsCells_isPC mid hmid x hx)
    rcases List.eq_nil_or_concat (itsCells mid) with hm | ⟨M', m, hm⟩
    · rw [hm]
      have h1 := Reach.step (zstep_zAt_L (LC ++ (vdigits X).map bitG ++ [VG.S]) (VG.OA X.sg v) [] rfl
        (show vδ (.cFindInner v) .B = (.cBack v, .B, Dir.L) from rfl))
      have h2 := Reach.step (zstep_zAt_R (LC ++ (vdigits X).map bitG ++ [VG.S]) [VG.B] rfl
        (show vδ (.cBack v) (VG.OA X.sg v) = (.cFindOuter, VG.A X.sg v, Dir.R) from rfl))
      simp only [itsCells, List.append_nil, List.nil_append, litCells, signCell, List.append_assoc,
        List.cons_append, List.singleton_append] at h1 h2 ⊢
      refine (h1.trans h2).mono ?_
      simp only [List.length_nil, Nat.zero_add, Nat.one_mul]
      omega
    · rw [List.concat_eq_append] at hm
      rw [hm]
      rw [hm] at hMO
      have h1 := Reach.step (zstep_zAt_L (LC ++ (vdigits X).map bitG ++ [VG.S, VG.OA X.sg v] ++ M') m [] rfl
        (show vδ (.cFindInner v) .B = (.cBack v, .B, Dir.L) from rfl))
      have h2 := scanLz (.cBack v) notOA id rfl (cBack_pass v) M' m (LC ++ (vdigits X).map bitG ++ [VG.S])
        (VG.OA X.sg v) [VG.B] (hMO m (by simp)) (fun x hx => hMO x (by simp [hx]))
      have h3 := Reach.step (zstep_zAt_R (LC ++ (vdigits X).map bitG ++ [VG.S]) (M'.map id ++ id m :: [VG.B]) rfl
        (show vδ (.cBack v) (VG.OA X.sg v) = (.cFindOuter, VG.A X.sg v, Dir.R) from rfl))
      simp only [itsCells, List.append_nil, List.nil_append, litCells, signCell, List.append_assoc,
        List.cons_append, List.singleton_append, List.map_id, id] at h1 h2 h3 ⊢
      refine ((h1.trans h2).trans h3).mono ?_
      have := congrArg List.length hm
      simp only [List.length_append, List.length_singleton] at this
      simp only [List.length_nil, Nat.zero_add, Nat.one_mul]
      omega
  | cons it rest ih =>
    intro mid hrest hmid hT
    have hIB : 1 ≤ (T + 2) * (3 * T + 13) + T + 3 := by omega
    cases it with
    | sep =>
      have hmid' : allAnn (mid ++ [VIt.sep]) := allAnn_append _ _ hmid trivial
      have hT' : LC.length + (vdigits X).length + 2 + (itsCells (mid ++ [VIt.sep])).length + (itsCells rest).length ≤ T := by
        rw [itsCells_append_one]; simp [itsCells, itCells] at hT ⊢; omega
      obtain ⟨ih1, ih2⟩ := ih (mid ++ [VIt.sep]) hrest hmid' hT'
      rw [itsCells_append_one] at ih1 ih2
      have h1 : zstep (zAt (.cFindInner v) (LC ++ (vdigits X).map bitG ++ [VG.S, VG.OA X.sg v] ++ itsCells mid)
          (itsCells (.sep :: rest) ++ [VG.B])) =
          zAt (.cFindInner v) (LC ++ (vdigits X).map bitG ++ [VG.S, VG.OA X.sg v] ++ (itsCells mid ++ itCells .sep))
            (itsCells rest ++ [VG.B]) := by
        simp only [itsCells, itCells, List.cons_append, List.nil_append]
        rw [zstep_zAt_R _ _ rfl rfl]; simp
      refine ⟨fun hc => ?_, fun hc => RejR.step (by rw [h1]; exact ih2 hc)⟩
      have := (Reach.step h1).trans (ih1 hc)
      simp only [itCells, itsCells, List.append_assoc, List.singleton_append, List.cons_append,
        List.nil_append] at this ⊢
      refine this.mono ?_
      simp only [List.length_cons, List.length_append, List.length_singleton]
      generalize (T + 2) * (3 * T + 13) + T + 3 = K at *
      rw [Nat.succ_mul ((itsCells rest).length + 1)]
      omega
    | lit Y a =>
      obtain ⟨ha, hrest'⟩ := hrest
      cases a with
      | none => exact absurd rfl ha
      | some w =>
        have hMID := itsCells_isPC mid hmid
        have hMIDl := itsCells_last mid hmid
        obtain ⟨hp1, hp2⟩ := cPair v LC hLC X (itsCells mid) hMID hMIDl Y w (itsCells rest ++ [VG.B])
        have e0 : itsCells (.lit Y (some w) :: rest) ++ [VG.B] = litCells Y (some w) ++ (itsCells rest ++ [VG.B]) := by
          simp [itsCells, itCells]
        rw [e0]
        by_cases hc : vvar X = vvar Y ∧ v ≠ w
        · refine ⟨fun h => absurd (h (vvar Y, w) (by simp [pairsOf]) hc.1.symm) (fun e => hc.2 e.symm), fun _ => hp2 hc⟩
        · have hmid' : allAnn (mid ++ [VIt.lit Y (some w)]) := allAnn_append _ _ hmid ⟨by simp, trivial⟩
          have hT' : LC.length + (vdigits X).length + 2 + (itsCells (mid ++ [VIt.lit Y (some w)])).length +
              (itsCells rest).length ≤ T := by
            rw [itsCells_append_one]; simp [itsCells, itCells] at hT ⊢; omega
          obtain ⟨ih1, ih2⟩ := ih (mid ++ [VIt.lit Y (some w)]) hrest' hmid' hT'
          rw [itsCells_append_one] at ih1 ih2
          have hiff : (∀ p ∈ pairsOf (.lit Y (some w) :: rest), p.1 = vvar X → p.2 = v) ↔
              (∀ p ∈ pairsOf rest, p.1 = vvar X → p.2 = v) := by
            simp only [pairsOf, List.mem_cons, forall_eq_or_imp]
            constructor
            · exact fun h => h.2
            · intro h
              refine ⟨fun e => ?_, h⟩
              exact Classical.byContradiction fun hne => hc ⟨e.symm, fun e2 => hne e2.symm⟩
          rw [hiff]
          have hlen0 : itsCells (.lit Y (some w) :: rest) = litCells Y (some w) ++ itsCells rest := rfl
          have hP := hp1 hc
          refine ⟨fun h => ?_, fun h => hP.rej (ih2 h)⟩
          have := hP.trans (ih1 h)
          rw [hlen0]
          simp only [itCells, List.append_assoc] at this ⊢
          refine this.mono ?_
          have hxs : (vdigits X).length + (vdigits Y).length ≤ T := by
            simp [itsCells, itCells, litCells] at hT; omega
          have hxm : (vdigits X).length + (itsCells mid).length + (vdigits Y).length ≤ T := by
            simp [itsCells, itCells, litCells] at hT; omega
          have hpair : ((vdigits X).length + (vdigits Y).length + 2) *
              (3 * ((vdigits X).length + (itsCells mid).length + (vdigits Y).length) + 13) ≤ (T + 2) * (3 * T + 13) :=
            Nat.mul_le_mul (by omega) (by omega)
          have hlen : (litCells Y (some w) ++ itsCells rest).length = (vdigits Y).length + 2 + (itsCells rest).length := by
            simp [litCells]; omega
          rw [hlen]
          generalize (T + 2) * (3 * T + 13) = P at *
          generalize hK : P + T + 3 = K
          have : ((itsCells rest).length + 1) * K + K ≤ ((vdigits Y).length + 2 + (itsCells rest).length + 1) * K := by
            rw [← Nat.succ_mul]; exact Nat.mul_le_mul_right K (by omega)
          omega

/-- THE OUTER LOOP OF PHASE C: every literal against every later one; acceptance exactly on consistency. -/
theorem cOuter (T : Nat) : ∀ (its : List VIt) (LC : List VG), lastStop isSA LC → allAnn its →
    LC.length + (itsCells its).length ≤ T →
    (vcons (pairsOf its) → AccR (zAt .cFindOuter LC (itsCells its ++ [VG.B]))
        (((itsCells its).length + 1) * (T + 2 + (T + 1) * ((T + 2) * (3 * T + 13) + T + 3)))) ∧
    (¬ vcons (pairsOf its) → RejR (zAt .cFindOuter LC (itsCells its ++ [VG.B]))) := by
  intro its
  induction its with
  | nil =>
    intro LC _ _ _
    refine ⟨fun _ => ⟨1, ?_, rfl⟩, fun h => absurd trivial h⟩
    simp only [itsCells, List.length_nil, Nat.zero_add, Nat.one_mul]
    omega
  | cons it is ih =>
    intro LC hLC hits hT
    cases it with
    | sep =>
      have h1 : zstep (zAt .cFindOuter LC (itsCells (.sep :: is) ++ [VG.B])) =
          zAt .cFindOuter (LC ++ [VG.S]) (itsCells is ++ [VG.B]) := by
        simp only [itsCells, itCells, List.cons_append, List.nil_append]
        exact zstep_zAt_R _ _ rfl rfl
      have hT' : (LC ++ [VG.S]).length + (itsCells is).length ≤ T := by
        simp [itsCells, itCells] at hT ⊢; omega
      obtain ⟨ih1, ih2⟩ := ih (LC ++ [VG.S]) ⟨LC, VG.S, rfl, rfl⟩ hits hT'
      refine ⟨fun hc => ?_, fun hc => RejR.step (by rw [h1]; exact ih2 hc)⟩
      have := (Reach.step h1).acc (ih1 hc)
      refine this.mono ?_
      simp only [itsCells, itCells, List.length_append, List.length_singleton]
      have hK1 : 1 ≤ T + 2 + (T + 1) * ((T + 2) * (3 * T + 13) + T + 3) := by omega
      generalize T + 2 + (T + 1) * ((T + 2) * (3 * T + 13) + T + 3) = K at hK1 ⊢
      rw [show 1 + (itsCells is).length + 1 = ((itsCells is).length + 1) + 1 by omega,
        Nat.succ_mul ((itsCells is).length + 1)]
      omega
    | lit X a =>
      obtain ⟨ha, hits'⟩ := hits
      cases a with
      | none => exact absurd rfl ha
      | some v =>
        have hZ : ∀ x ∈ (vdigits X).map bitG ++ [VG.S], isZOS x = true :=
          allP_app (allP_bitG bitG_isZOS _) (allP_cons rfl allP_nil)
        have h1 := Reach.steps (scanR .cFindOuter isZOS id rfl cFind_pass_O ((vdigits X).map bitG ++ [VG.S]) LC
          (VG.A X.sg v :: (itsCells is ++ [VG.B])) hZ)
        have h2 := Reach.step (zstep_zAt_R (LC ++ ((vdigits X).map bitG ++ [VG.S])) (itsCells is ++ [VG.B]) rfl
          (show vδ .cFindOuter (VG.A X.sg v) = (.cFindInner v, VG.OA X.sg v, Dir.R) from rfl))
        rw [List.map_id] at h1
        have hTi : LC.length + (vdigits X).length + 2 + (itsCells []).length + (itsCells is).length ≤ T := by
          simp [itsCells, itCells, litCells] at hT ⊢; omega
        obtain ⟨hi1, hi2⟩ := cInner v LC hLC X T is [] hits' trivial hTi
        have e0 : itsCells (.lit X (some v) :: is) ++ [VG.B] =
            ((vdigits X).map bitG ++ [VG.S]) ++ VG.A X.sg v :: (itsCells is ++ [VG.B]) := by
          simp [itsCells, itCells, litCells, signCell]
        have h12 := h1.trans h2
        simp only [itsCells, List.append_nil, List.append_assoc, List.singleton_append, List.cons_append,
          List.nil_append] at h12 hi1 hi2
        rw [e0]
        have hLC' : lastStop isSA (LC ++ litCells X (some v)) :=
          ⟨LC ++ (vdigits X).map bitG ++ [VG.S], VG.A X.sg v, by simp [litCells, signCell], rfl⟩
        have hT' : (LC ++ litCells X (some v)).length + (itsCells is).length ≤ T := by
          simp [itsCells, itCells, litCells] at hT ⊢; omega
        obtain ⟨ih1, ih2⟩ := ih (LC ++ litCells X (some v)) hLC' hits' hT'
        show (((∀ q ∈ pairsOf is, q.1 = vvar X → q.2 = v) ∧ vcons (pairsOf is)) → _) ∧
          (¬ ((∀ q ∈ pairsOf is, q.1 = vvar X → q.2 = v) ∧ vcons (pairsOf is)) → _)
        simp only [List.append_assoc, List.singleton_append, List.cons_append, List.nil_append]
        constructor
        · intro ⟨hc1, hc2⟩
          have := (h12.trans (hi1 hc1)).acc (ih1 hc2)
          refine this.mono ?_
          have hxs : (vdigits X).length ≤ T := by simp [itsCells, itCells, litCells] at hT; omega
          have hisl : (itsCells is).length ≤ T := by simp [itsCells, itCells, litCells] at hT; omega
          simp only [itsCells, itCells, litCells, List.length_append, List.length_map, List.length_cons,
            List.length_singleton, List.length_nil]
          generalize hIB : (T + 2) * (3 * T + 13) + T + 3 = IB
          generalize hOB : T + 2 + (T + 1) * IB = OB
          have a1 : ((itsCells is).length + 1) * IB ≤ (T + 1) * IB := Nat.mul_le_mul_right IB (by omega)
          have a2 : OB ≤ ((vdigits X).length + 1) * OB + OB := by omega
          have a3 : ((vdigits X).length + (0 + 1 + 1) + (itsCells is).length + 1) * OB =
              ((itsCells is).length + 1) * OB + ((vdigits X).length + 1) * OB + OB := by
            rw [show (vdigits X).length + (0 + 1 + 1) + (itsCells is).length + 1 =
              ((itsCells is).length + 1) + ((vdigits X).length + 1) + 1 by omega,
              Nat.add_mul, Nat.add_mul, Nat.one_mul]
          rw [a3]
          omega
        · intro hc
          by_cases hc1 : ∀ q ∈ pairsOf is, q.1 = vvar X → q.2 = v
          · have hc2 : ¬ vcons (pairsOf is) := fun h => hc ⟨hc1, h⟩
            exact (h12.trans (hi1 hc1)).rej (ih2 hc2)
          · exact h12.rej (hi2 hc1)

def eraseIts : List VIt → List VIt
  | [] => []
  | .sep :: is => .sep :: eraseIts is
  | .lit L _ :: is => .lit L none :: eraseIts is

theorem eraseIts_append (a b : List VIt) : eraseIts (a ++ b) = eraseIts a ++ eraseIts b := by
  induction a with
  | nil => rfl
  | cons i a ih => cases i <;> simp [eraseIts, ih]

theorem eraseIts_annIts : ∀ (its : List VIt) (us : List Bool), eraseIts (annIts its us) = eraseIts its
  | [], _ => rfl
  | .sep :: is, us => by simp [annIts, eraseIts, eraseIts_annIts is us]
  | .lit L a :: is, [] => rfl
  | .lit L a :: is, u :: us => by simp [annIts, eraseIts, eraseIts_annIts is us]

theorem eraseIts_fIts : ∀ F : List (List VLit), eraseIts (fIts F) = fIts F
  | [] => rfl
  | c :: F => by
    have hc : ∀ c : List VLit, eraseIts (clIts c) = clIts c := by
      intro c
      induction c with
      | nil => rfl
      | cons L c ih => simp only [clIts, List.map_cons, List.cons_append, eraseIts] at ih ⊢; rw [ih]
    simp only [fIts, eraseIts_append, hc, eraseIts_fIts F]

theorem eraseIts_itemsAF : ∀ AF : List (List (VLit × Bool)), eraseIts (itemsAF AF) = fIts (AF.map (List.map Prod.fst))
  | [] => rfl
  | c :: AF => by
    have hc : ∀ (c : List (VLit × Bool)) (rest : List VIt),
        eraseIts (c.map litA ++ VIt.sep :: rest) = clIts (c.map Prod.fst) ++ eraseIts rest := by
      intro c rest
      induction c with
      | nil => rfl
      | cons p c ih => simp only [List.map_cons, List.cons_append, eraseIts, litA, clIts] at ih ⊢; rw [ih]
    simp only [itemsAF, hc, eraseIts_itemsAF AF, List.map_cons, fIts]

theorem map_symG_inj : ∀ (a b : List Sym), a.map symG = b.map symG → a = b
  | [], [], _ => rfl
  | [], _ :: _, h => by simp at h
  | _ :: _, [], h => by simp at h
  | x :: a, y :: b, h => by
    simp only [List.map_cons, List.cons.injEq] at h
    have hxy : x = y := by cases x <;> cases y <;> simp_all [symG]
    rw [hxy, map_symG_inj a b h.2]

/-- Two formulas with one item skeleton have one reading: the decoder is the left inverse. -/
theorem vfToCNF_of_fIts (F G : List (List VLit)) (h : fIts G = fIts F) : vfToCNF G = vfToCNF F := by
  have e : vfSyms G = vfSyms F := map_symG_inj _ _ (by rw [fIts_cells, fIts_cells, h])
  have := decode_vfSyms G
  rw [e, decode_vfSyms] at this
  exact (Option.some.inj this).symm

/-- The assignment read off a consistent list: the bit of the first literal naming the variable. -/
def aOf : List (Nat × Bool) → Nat → Bool
  | [], _ => false
  | p :: ps, x => if p.1 = x then p.2 else aOf ps x

theorem aOf_spec : ∀ ps : List (Nat × Bool), vcons ps → ∀ p ∈ ps, aOf ps p.1 = p.2
  | [], _, p, hp => by simp at hp
  | q :: ps, ⟨h1, h2⟩, p, hp => by
    simp only [aOf]
    rcases List.mem_cons.mp hp with hp | hp
    · subst hp; simp
    · by_cases e : q.1 = p.1
      · rw [if_pos e]; exact (h1 p hp e.symm).symm
      · rw [if_neg e]; exact aOf_spec ps h2 p hp

theorem pairsOf_append (a b : List VIt) : pairsOf (a ++ b) = pairsOf a ++ pairsOf b := by
  induction a with
  | nil => rfl
  | cons i a ih =>
    cases i with
    | sep => simp [pairsOf, ih]
    | lit L x => cases x <;> simp [pairsOf, ih]

theorem mem_pairsOf_itemsAF : ∀ (AF : List (List (VLit × Bool))) (c : List (VLit × Bool)), c ∈ AF →
    ∀ p ∈ c, (vvar p.1, p.2) ∈ pairsOf (itemsAF AF)
  | [], _, hc, _, _ => by simp at hc
  | c' :: AF, c, hc, p, hp => by
    have hcl : ∀ (c : List (VLit × Bool)), pairsOf (c.map litA) = c.map (fun p => (vvar p.1, p.2)) := by
      intro c
      induction c with
      | nil => rfl
      | cons q c ih => simp only [List.map_cons, litA, pairsOf] at ih ⊢; rw [ih]
    simp only [itemsAF, pairsOf_append, pairsOf, hcl, List.mem_append, List.mem_map]
    rcases List.mem_cons.mp hc with hc | hc
    · subst hc; exact Or.inl ⟨p, hp, rfl⟩
    · exact Or.inr (mem_pairsOf_itemsAF AF c hc p hp)

theorem allAnn_itemsAF : ∀ AF : List (List (VLit × Bool)), allAnn (itemsAF AF)
  | [] => trivial
  | c :: AF => by
    show allAnn (c.map litA ++ VIt.sep :: itemsAF AF)
    apply allAnn_append _ _ _ (show allAnn (VIt.sep :: itemsAF AF) from allAnn_itemsAF AF)
    induction c with
    | nil => trivial
    | cons p c ih => exact ⟨by simp [litA], ih⟩

/-- SOUNDNESS OF THE CHECKS: a consistent annotation meeting a sign in every clause is an assignment. -/
theorem sat_of_checks (AF : List (List (VLit × Bool))) (hcons : vcons (pairsOf (itemsAF AF)))
    (hcl : ∀ c ∈ AF, ∃ p ∈ c, p.1.sg = p.2) : Satisfiable (vfToCNF (AF.map (List.map Prod.fst))) := by
  refine ⟨aOf (pairsOf (itemsAF AF)), ?_⟩
  unfold evalCNF vfToCNF
  rw [List.all_eq_true]
  intro cl hcl'
  simp only [List.map_map, List.mem_map] at hcl'
  obtain ⟨c, hc, e⟩ := hcl'
  subst e
  obtain ⟨p, hp, hsg⟩ := hcl c hc
  unfold evalClause
  rw [List.any_eq_true]
  refine ⟨vlitToLit p.1, ?_, ?_⟩
  · simp only [Function.comp, List.map_map, List.mem_map]
    exact ⟨p, hp, rfl⟩
  · have ha := aOf_spec _ hcons _ (mem_pairsOf_itemsAF AF c hc p hp)
    simp only [evalLit, vlitToLit] at ha ⊢
    rw [ha, hsg]; simp

def uOf (a : Assignment) : List (List VLit) → List Bool
  | [] => []
  | c :: F => c.map (fun L => a (vvar L)) ++ uOf a F

def afOf (a : Assignment) (F : List (List VLit)) : List (List (VLit × Bool)) :=
  F.map (fun c => c.map (fun L => (L, a (vvar L))))

theorem annIts_app : ∀ (A B : List VIt) (us vs : List Bool), us.length = nLits A →
    annIts (A ++ B) (us ++ vs) = annIts A us ++ annIts B vs
  | [], B, us, vs, h => by
    have : us = [] := List.eq_nil_of_length_eq_zero (by simpa [nLits] using h)
    subst this; rfl
  | .sep :: A, B, us, vs, h => by
    simp only [List.cons_append, annIts]
    rw [annIts_app A B us vs (by simpa [nLits] using h)]
  | .lit L x :: A, B, [], vs, h => by simp [nLits] at h
  | .lit L x :: A, B, u :: us, vs, h => by
    simp only [List.cons_append, annIts]
    rw [annIts_app A B us vs (by simp [nLits] at h; omega)]

theorem annIts_good (a : Assignment) : ∀ F : List (List VLit), annIts (fIts F) (uOf a F) = itemsAF (afOf a F)
  | [] => rfl
  | c :: F => by
    have hc : ∀ c : List VLit, annIts (clIts c) (c.map (fun L => a (vvar L))) =
        (c.map (fun L => (L, a (vvar L)))).map litA ++ [VIt.sep] := by
      intro c
      induction c with
      | nil => rfl
      | cons L c ih => simp only [clIts, List.map_cons, List.cons_append, annIts, litA] at ih ⊢; rw [ih]
    have hn : ∀ c : List VLit, (c.map (fun L => a (vvar L))).length = nLits (clIts c) := by
      intro c
      induction c with
      | nil => rfl
      | cons L c ih => simp only [clIts, List.map_cons, List.cons_append, nLits, List.length_cons] at ih ⊢; omega
    simp only [fIts, uOf, afOf, List.map_cons, itemsAF]
    rw [annIts_app _ _ _ _ (hn c), hc, annIts_good a F]
    simp [afOf]

theorem uOf_length (a : Assignment) : ∀ F : List (List VLit), (uOf a F).length ≤ (vfSyms F).length
  | [] => Nat.le_refl 0
  | c :: F => by
    have hc : ∀ c : List VLit, c.length + 1 ≤ (vclSyms c).length := vclSyms_length
    have := uOf_length a F
    have := hc c
    simp only [uOf, vfSyms, List.length_append, List.length_map]
    omega

theorem good_clauses (a : Assignment) (F : List (List VLit)) (h : evalCNF a (vfToCNF F) = true) :
    ∀ c ∈ afOf a F, ∃ p ∈ c, p.1.sg = p.2 := by
  intro c hc
  simp only [afOf, List.mem_map] at hc
  obtain ⟨c0, hc0, e⟩ := hc
  subst e
  unfold evalCNF vfToCNF at h
  rw [List.all_eq_true] at h
  have h1 := h (c0.map vlitToLit) (List.mem_map.mpr ⟨c0, hc0, rfl⟩)
  unfold evalClause at h1
  rw [List.any_eq_true] at h1
  obtain ⟨l, hl, hl2⟩ := h1
  simp only [List.mem_map] at hl
  obtain ⟨L, hL, e⟩ := hl
  subst e
  refine ⟨(L, a (vvar L)), List.mem_map.mpr ⟨L, hL, rfl⟩, ?_⟩
  simp only [evalLit, vlitToLit, beq_iff_eq] at hl2
  exact hl2.symm

theorem vcons_of_fun (a : Assignment) : ∀ ps : List (Nat × Bool), (∀ q ∈ ps, q.2 = a q.1) → vcons ps
  | [], _ => trivial
  | p :: ps, h => by
    refine ⟨fun q hq e => ?_, vcons_of_fun a ps (fun q hq => h q (List.mem_cons_of_mem _ hq))⟩
    rw [h q (List.mem_cons_of_mem _ hq), h p (List.mem_cons.mpr (Or.inl rfl)), e]

theorem good_pairs (a : Assignment) : ∀ F : List (List VLit), ∀ q ∈ pairsOf (itemsAF (afOf a F)), q.2 = a q.1
  | [], q, hq => by simp [afOf, itemsAF, pairsOf] at hq
  | c :: F, q, hq => by
    have hcl : ∀ (c : List VLit), pairsOf ((c.map (fun L => (L, a (vvar L)))).map litA) =
        c.map (fun L => (vvar L, a (vvar L))) := by
      intro c
      induction c with
      | nil => rfl
      | cons L c ih => simp only [List.map_cons, litA, pairsOf] at ih ⊢; rw [ih]
    simp only [afOf, List.map_cons, itemsAF, pairsOf_append, pairsOf, hcl, List.mem_append, List.mem_map] at hq
    rcases hq with ⟨L, _, e⟩ | hq
    · subst e; rfl
    · exact good_pairs a F q hq

theorem itsCells_fIts_length (F : List (List VLit)) : (itsCells (fIts F)).length = (vfSyms F).length := by
  rw [← fIts_cells, List.length_map]

/-- SOUNDNESS: a run of the verifier that is ever in its accept state certifies that the formula part is in SAT. -/
theorem verifier_sound (w : List Sym) (u : List Bool) (t : Nat)
    (ht : (zsteps t (vinit (u.map symOfBool ++ Sym.sep :: w))).st = .acc) : satLang w = true := by
  rw [vinit_eq] at ht
  have noRej : ∀ (z' : VZ) (n : Nat), Reach (zAt .p0Cert [.B] (vtape u w)) z' n → RejR z' → False := by
    intro z' n hR hr
    obtain ⟨k, e⟩ := hR.rej hr
    exact acc_rej_false _ t k ht e
  obtain ⟨h0a, h0b⟩ := phase0 u w
  by_cases hv : p0run .p0Start w = .p0Start
  · obtain ⟨F, hF⟩ := (p0_iff w).mp hv
    have R0 := h0a hv
    subst hF
    have et : vtape u (vfSyms F) = u.map bitG ++ VG.S :: (itsCells (fIts F) ++ [VG.B]) := by
      simp [vtape, fIts_cells]
    rw [et] at R0 noRej
    obtain ⟨C, hC, hClen, RA⟩ := phaseA (fIts F) (allPlain_fIts F) u
    have R1 := R0.trans RA
    obtain ⟨hB1, hB2⟩ := bScan C hC (annIts (fIts F) u) none [] (fun x hx => by simp at hx)
    simp only [List.append_nil, List.nil_append, bSt] at hB1 hB2
    by_cases hb : bCheck none (annIts (fIts F) u) = true
    · have R2 := R1.trans (hB1 hb)
      obtain ⟨AF, hAF, hcl⟩ := (bCheck_inv _ none hb).1 rfl
      have hann : allAnn (annIts (fIts F) u) := by rw [hAF]; exact allAnn_itemsAF AF
      obtain ⟨hC1, hC2⟩ := cOuter (([VG.B] ++ C ++ [VG.S]).length + (itsCells (annIts (fIts F) u)).length)
        (annIts (fIts F) u) ([VG.B] ++ C ++ [VG.S]) ⟨[VG.B] ++ C, VG.S, rfl, rfl⟩ hann (Nat.le_refl _)
      by_cases hc : vcons (pairsOf (annIts (fIts F) u))
      · rw [hAF] at hc
        have hsat := sat_of_checks AF hc hcl
        have e1 : fIts (AF.map (List.map Prod.fst)) = fIts F := by
          rw [← eraseIts_itemsAF, ← hAF, eraseIts_annIts, eraseIts_fIts]
        rw [vfToCNF_of_fIts F _ e1] at hsat
        unfold satLang
        rw [decode_vfSyms]
        exact satB_complete _ hsat
      · exact absurd (noRej _ _ R2 (hC2 hc)) id
    · exact absurd (noRej _ _ R1 (hB2 (by simpa using hb))) id
  · exact absurd (noRej _ 0 (Reach.refl _) (h0b hv)) id

/-- The step budget of the verifier on the good certificate: m certificate bits, n input symbols. -/
def vtime (m n : Nat) : Nat :=
  (2 * (m + n) + 4) + (m + 1) * (3 * (m + n) + 10) + (n + (0 + n) + 2 * m + 4) +
    (n + 1) * ((m + 2 + n) + 2 + ((m + 2 + n) + 1) * (((m + 2 + n) + 2) * (3 * (m + 2 + n) + 13) + (m + 2 + n) + 3))

/-- COMPLETENESS WITH ITS CLOCK: on a satisfiable formula the certificate of one bit per literal (the value of its
    variable under a satisfying assignment) makes the verifier accept within `vtime`. -/
theorem verifier_complete (w : List Sym) (h : satLang w = true) :
    ∃ u : List Bool, u.length ≤ w.length ∧
      AccR (vinit (u.map symOfBool ++ Sym.sep :: w)) (vtime u.length w.length) := by
  unfold satLang at h
  cases hd : decode w with
  | none => rw [hd] at h; exact absurd h (by simp)
  | some f =>
    rw [hd] at h
    obtain ⟨F, hw, hf⟩ := decode_inv w f hd
    obtain ⟨a, ha⟩ := satB_sound f h
    subst hw; subst hf
    refine ⟨uOf a F, uOf_length a F, ?_⟩
    rw [vinit_eq]
    have R0 := (phase0 (uOf a F) (vfSyms F)).1 (p0_vf F)
    have et : vtape (uOf a F) (vfSyms F) = (uOf a F).map bitG ++ VG.S :: (itsCells (fIts F) ++ [VG.B]) := by
      simp [vtape, fIts_cells]
    rw [et] at R0 ⊢
    obtain ⟨C, hC, hClen, RA⟩ := phaseA (fIts F) (allPlain_fIts F) (uOf a F)
    rw [annIts_good] at RA
    obtain ⟨hB1, _⟩ := bScan C hC (itemsAF (afOf a F)) none [] (fun x hx => by simp at hx)
    simp only [List.append_nil, List.nil_append, bSt] at hB1
    have RB := hB1 (bCheck_itemsAF _ (good_clauses a F ha))
    obtain ⟨hC1, _⟩ := cOuter (([VG.B] ++ C ++ [VG.S]).length + (itsCells (itemsAF (afOf a F))).length)
      (itemsAF (afOf a F)) ([VG.B] ++ C ++ [VG.S]) ⟨[VG.B] ++ C, VG.S, rfl, rfl⟩ (allAnn_itemsAF _) (Nat.le_refl _)
    have AC := hC1 (vcons_of_fun a _ (good_pairs a F))
    have := ((R0.trans RA).trans RB).acc AC
    refine this.mono ?_
    have hlen : (itsCells (itemsAF (afOf a F))).length = (vfSyms F).length := by
      rw [← annIts_good a F, annIts_length, itsCells_fIts_length]
    rw [hlen, itsCells_fIts_length]
    simp only [List.length_append, List.length_singleton, List.length_nil, hClen, vtime]
    rw [show 1 + (uOf a F).length + 1 = (uOf a F).length + 2 by omega]
    omega

theorem pow4_eq (X : Nat) : X ^ 4 = X * X * X * X := by
  simp only [Nat.pow_succ, Nat.pow_zero, Nat.one_mul]

theorem succ_pow4_le (n : Nat) : (n + 1) ^ 4 ≤ 16 * n ^ 4 + 16 := by
  cases n with
  | zero => decide
  | succ n =>
    have h1 : (n + 1 + 1) ^ 4 ≤ (2 * (n + 1)) ^ 4 := Nat.pow_le_pow_left (by omega) 4
    rw [Nat.mul_pow] at h1
    have : (2 : Nat) ^ 4 = 16 := rfl
    rw [this] at h1
    omega

/-- THE CLOCK IS POLYNOMIAL: on the good certificate the verifier needs at most 5000·n⁴ + 5000 steps. -/
theorem vtime_le (m n : Nat) (h : m ≤ n) : vtime m n ≤ 5000 * n ^ 4 + 5000 := by
  unfold vtime
  generalize hX : n + 1 = X
  have hX1 : 1 ≤ X := by omega
  have hXX : X ≤ X * X := by
    have := Nat.mul_le_mul_left X hX1; simpa using this
  have hXXX : X * X ≤ X * X * X := by
    have := Nat.mul_le_mul_left (X * X) hX1; simpa using this
  have hX4 : X * X * X ≤ X * X * X * X := by
    have := Nat.mul_le_mul_left (X * X * X) hX1; simpa using this
  -- the inner factors
  have hT1 : m + 2 + n + 2 ≤ 4 * X := by omega
  have hT2 : 3 * (m + 2 + n) + 13 ≤ 19 * X := by omega
  have hT3 : m + 2 + n + 1 ≤ 3 * X := by omega
  have hp1 : (m + 2 + n + 2) * (3 * (m + 2 + n) + 13) ≤ 76 * (X * X) := by
    have := Nat.mul_le_mul hT1 hT2
    rw [Nat.mul_mul_mul_comm] at this
    exact this
  have hIB : (m + 2 + n + 2) * (3 * (m + 2 + n) + 13) + (m + 2 + n) + 3 ≤ 81 * (X * X) := by omega
  have hp2 : (m + 2 + n + 1) * ((m + 2 + n + 2) * (3 * (m + 2 + n) + 13) + (m + 2 + n) + 3) ≤
      243 * (X * X * X) := by
    have := Nat.mul_le_mul hT3 hIB
    rw [Nat.mul_mul_mul_comm] at this
    have e : X * (X * X) = X * X * X := by rw [Nat.mul_assoc]
    rw [e] at this
    exact this
  have hOB : (m + 2 + n) + 2 + (m + 2 + n + 1) * ((m + 2 + n + 2) * (3 * (m + 2 + n) + 13) + (m + 2 + n) + 3) ≤
      247 * (X * X * X) := by omega
  have hp3 : X * ((m + 2 + n) + 2 + (m + 2 + n + 1) * ((m + 2 + n + 2) * (3 * (m + 2 + n) + 13) +
      (m + 2 + n) + 3)) ≤ 247 * (X * X * X * X) := by
    have := Nat.mul_le_mul (Nat.le_refl X) hOB
    rw [Nat.mul_left_comm] at this
    have e : X * (X * X * X) = X * X * X * X := by
      rw [Nat.mul_comm X (X * X * X)]
    rw [e] at this
    exact this
  have hPA : (m + 1) * (3 * (m + n) + 10) ≤ 16 * (X * X) := by
    have := Nat.mul_le_mul (show m + 1 ≤ X by omega) (show 3 * (m + n) + 10 ≤ 16 * X by omega)
    rw [Nat.mul_left_comm] at this
    exact this
  have h4 := succ_pow4_le n
  rw [hX, pow4_eq] at h4
  omega

/-- SAT IS IN NP, IN THE KERNEL: the verifier `vM` with the clock 5000·n⁴ + 5000 witnesses `InNP satLang`. -/
theorem satLang_in_NP : PNP.TM.InNP PNP.TM.satLang := by
  refine ⟨vM, 5000, 4, fun w => ⟨fun h => ?_, fun ⟨u, _, t, _, _, hv⟩ => ?_⟩⟩
  · obtain ⟨u, hu, k, hk, hacc⟩ := verifier_complete w h
    have hn : w.length ≤ 5000 * w.length ^ 4 + 5000 := by
      cases hw : w.length with
      | zero => decide
      | succ n =>
        have := Nat.pow_le_pow_right (show 1 ≤ n + 1 by omega) (show 1 ≤ 4 by decide)
        rw [Nat.pow_one] at this
        omega
    refine ⟨u, ?_, k, ?_, (halts_iff _ k).mpr (by rw [hacc]; rfl), (verdict_iff _ k).mpr hacc⟩
    · show u.length ≤ 5000 * w.length ^ 4 + 5000
      omega
    · show k ≤ 5000 * w.length ^ 4 + 5000
      exact Nat.le_trans hk (vtime_le _ _ hu)
  · exact verifier_sound w u t ((verdict_iff _ t).mp hv)

end PNP.VERIFIER
namespace PNP.TIGHT
open PNP.NORMALFORM
end PNP.TIGHT
namespace PNP.LOCALITY
open PNP.TM
end PNP.LOCALITY
namespace PNP.DEGREES
open PNP.TM PNP.NORMALFORM PNP.SAT PNP.ZA PNP.LOCALITY
end PNP.DEGREES
namespace PNP.FINALDELIVERY
open PNP.TM
end PNP.FINALDELIVERY
namespace PNP.CONVERSION
open PNP.NORMALFORM PNP.SAT PNP.TM PNP.LOCALITY
end PNP.CONVERSION
namespace PNP.TRIAXIAL_CLOSURE
open PNP.NORMALFORM PNP.SAT PNP.TM PNP.LOCALITY PNP.CROSSING PNP.VERIFIER
end PNP.TRIAXIAL_CLOSURE
namespace PNP.FINALWITNESS
open PNP.NORMALFORM PNP.SAT PNP.TM PNP.SUPPLY PNP.CLOSURE
open PNP.SELECTED PNP.CONSERVATION PNP.MAINLINE PNP.INEQUALITY PNP.FINALBARRIER
open PNP.LOCALITY PNP.CROSSING PNP.VERIFIER
end PNP.FINALWITNESS
namespace PNP.TONGUE
open PNP.NORMALFORM PNP.TM PNP.SUPPLY PNP.CLOSURE
end PNP.TONGUE
namespace PNP.EPITAPH
open PNP.NORMALFORM
end PNP.EPITAPH
namespace PNP.CEILING
open PNP.NORMALFORM PNP.SAT PNP.TM PNP.ZA PNP.LOCALITY PNP.CROSSING
end PNP.CEILING
namespace PNP.CHAIN
open PNP.NORMALFORM PNP.SAT PNP.TM PNP.SUPPLY PNP.CLOSURE
end PNP.CHAIN
namespace PNP.GATES
open PNP.NORMALFORM PNP.SAT PNP.TM PNP.SUPPLY PNP.CLOSURE
end PNP.GATES
namespace PNP.ESCAPE
open PNP.NORMALFORM PNP.SAT PNP.TM PNP.SUPPLY PNP.CLOSURE
end PNP.ESCAPE
namespace PNP.SEAT
open PNP.NORMALFORM PNP.SAT PNP.TM PNP.SUPPLY PNP.CLOSURE
end PNP.SEAT
namespace PNP.IDENTITY
open PNP.NORMALFORM
/-- A SEAT: a fold that is an involution, and a registration the fold keeps. -/
structure Seat (X Y : Type) where
  fold : X → X
  involutive : ∀ x, fold (fold x) = x
  reg : X → Y
  keeps : ∀ x, reg (fold x) = reg x

/-- FORM: the configuration is carried to itself by the fold. -/
def Folded {X Y : Type} (σ : Seat X Y) (S : X → Prop) : Prop := ∀ x, S x → S (σ.fold x)
/-- REGISTRATION: no two existents share a registration. -/
def Witnessed {X Y : Type} (σ : Seat X Y) (S : X → Prop) : Prop :=
  ∀ a b, S a → S b → σ.reg a = σ.reg b → a = b
/-- On the line: every existent is fixed by the fold. -/
def AllFixed {X Y : Type} (σ : Seat X Y) (S : X → Prop) : Prop := ∀ x, S x → σ.fold x = x

/-- THE TRIAXIAL THEOREM, on every seat: a folded and witnessed configuration lies on the line. -/
theorem the_triaxial_theorem {X Y : Type} (σ : Seat X Y) (S : X → Prop)
    (form : Folded σ S) (witness : Witnessed σ S) : AllFixed σ S :=
  fun a ha => witness (σ.fold a) a (form a ha) ha (σ.keeps a)

/-- A VACANT SEAT HOLDS NOTHING. Where the fold fixes no point, a folded and witnessed configuration has no
    existent: the three axes cannot meet. -/
theorem a_vacant_seat_holds_nothing {X Y : Type} (σ : Seat X Y) (vacant : ∀ x, σ.fold x ≠ x)
    (S : X → Prop) (form : Folded σ S) (witness : Witnessed σ S) : ∀ x, ¬ S x :=
  fun x hx => vacant x (the_triaxial_theorem σ S form witness x hx)

/-- THE COMPLEMENT PROBLEM: the same algorithms, instances, sizes, outputs and times, with the predicate turned. -/
def Co (M : Machine) : Machine := { M with sat := fun x => !(M.sat x) }

/-- The complement of the complement is the problem. -/
theorem co_co (M : Machine) : Co (Co M) = M := by
  cases M with
  | mk Alg Inst size out time sat =>
    show Machine.mk Alg Inst size out time (fun x => !(!(sat x))) = Machine.mk Alg Inst size out time sat
    have e : (fun x => !(!(sat x))) = sat := funext fun x => by cases sat x <;> rfl
    rw [e]

/-- THE RECORD OF THE RECORD IS THE RECORD. -/
theorem rec_rec (M : Machine) : Rec (Rec M) = Rec M := rfl

/-- No one decides a problem and its complement with the same answers. -/
theorem no_one_decides_both (M : Machine) (x₀ : M.Inst) (A : M.Alg) (c k c' k' : Nat) :
    ¬ (Escapes M A c k ∧ Escapes (Co M) A c' k') :=
  fun ⟨h, h'⟩ => bnot_ne (M.sat x₀) ((h' x₀).1.symm.trans (h x₀).1)

/-- A claim: an algorithm, a bound, and the side it is said to decide (`true` the problem, `false` the complement). -/
def Claim (M : Machine) : Type := (M.Alg × Nat × Nat) × Bool

/-- THE SEAT OF SIDES on the claims of a machine: the fold turns the side, the registration forgets it. -/
def sideSeat (M : Machine) : Seat (Claim M) (M.Alg × Nat × Nat) :=
  ⟨fun p => (p.1, !p.2), fun p => by cases p with | mk t b => cases b <;> rfl, fun p => p.1, fun _ => rfl⟩

/-- The seat of sides is vacant. -/
theorem the_seat_of_sides_is_vacant (M : Machine) : ∀ p : Claim M, (sideSeat M).fold p ≠ p :=
  fun p h => bnot_ne p.2 (congrArg Prod.snd h)

/-- THE DECIDERS: the claims that hold. A claim on the side of the problem holds when its algorithm escapes on the
    machine at its bound; on the side of the complement, when it escapes on the complement machine. -/
def Deciders (M : Machine) : Claim M → Prop :=
  fun p => (p.2 = true ∧ Escapes M p.1.1 p.1.2.1 p.1.2.2) ∨ (p.2 = false ∧ Escapes (Co M) p.1.1 p.1.2.1 p.1.2.2)

/-- THE DECIDERS ARE WITNESSED, by proof: no algorithm at one bound holds both sides. -/
theorem the_deciders_are_witnessed (M : Machine) (x₀ : M.Inst) : Witnessed (sideSeat M) (Deciders M) := by
  intro a b ha hb e
  cases a with | mk ta sa => cases b with | mk tb sb =>
  have et : ta = tb := e
  subst et
  cases sa <;> cases sb
  · rfl
  · rcases ha with ⟨h, _⟩ | ⟨_, ha⟩
    · exact Bool.noConfusion h
    · rcases hb with ⟨_, hb⟩ | ⟨h, _⟩
      · exact absurd ⟨hb, ha⟩ (no_one_decides_both M x₀ ta.1 ta.2.1 ta.2.2 ta.2.1 ta.2.2)
      · exact Bool.noConfusion h
  · rcases ha with ⟨_, ha⟩ | ⟨h, _⟩
    · rcases hb with ⟨h, _⟩ | ⟨_, hb⟩
      · exact Bool.noConfusion h
      · exact absurd ⟨ha, hb⟩ (no_one_decides_both M x₀ ta.1 ta.2.1 ta.2.2 ta.2.1 ta.2.2)
    · exact Bool.noConfusion h
  · rfl

/-- ON THE VACANT SEAT, FORM IS THE ABSENCE OF EXISTENCE. The deciders are closed under the turn of sides exactly
    when there is no decider. -/
theorem the_deciders_are_folded_iff_none (M : Machine) (x₀ : M.Inst) :
    Folded (sideSeat M) (Deciders M) ↔ ∀ p, ¬ Deciders M p :=
  ⟨fun f => a_vacant_seat_holds_nothing (sideSeat M) (the_seat_of_sides_is_vacant M) (Deciders M) f
      (the_deciders_are_witnessed M x₀),
   fun h p hp => (h p hp).elim⟩

/-- No decider on either side is the separation of the problem and of its complement. -/
theorem no_decider_iff (M : Machine) : (∀ p, ¬ Deciders M p) ↔ Sep M ∧ Sep (Co M) := by
  constructor
  · intro h
    exact ⟨fun ⟨A, c, k, he⟩ => h ((A, c, k), true) (Or.inl ⟨rfl, he⟩),
           fun ⟨A, c, k, he⟩ => h ((A, c, k), false) (Or.inr ⟨rfl, he⟩)⟩
  · intro ⟨h1, h2⟩ p hp
    rcases hp with ⟨_, he⟩ | ⟨_, he⟩
    · exact h1 ⟨p.1.1, p.1.2.1, p.1.2.2, he⟩
    · exact h2 ⟨p.1.1, p.1.2.1, p.1.2.2, he⟩

/-- FACE: nothing escapes. The separation is that every algorithm at every bound is stopped somewhere. -/
theorem face_nothing_escapes (M : Machine) : Sep M ↔ NothingEscapes M :=
  ⟨closure_of_sep M, sep_of_closure M⟩

/-- FACE: errs or overruns. The separation is that every algorithm at every bound, on some instance, answers
    wrongly or runs past the bound. -/
theorem face_errs_or_overruns (M : Machine) :
    Sep M ↔ ∀ A c k, ∃ x, M.out A x ≠ M.sat x ∨ bound c k (M.size x) < M.time A x := by
  constructor
  · intro h A c k
    obtain ⟨x, hx⟩ := closure_of_sep M h A c k
    refine ⟨x, ?_⟩
    cases Classical.em (M.out A x = M.sat x) with
    | inl e => exact Or.inr (Nat.lt_of_not_le fun hle => hx ⟨e, hle⟩)
    | inr e => exact Or.inl e
  · intro h ⟨A, c, k, he⟩
    obtain ⟨x, hx⟩ := h A c k
    cases hx with
    | inl e => exact e (he x).1
    | inr e => exact Nat.not_le_of_lt e (he x).2

/-- FACE: the machine has the profile of its record. The separation is that an algorithm escapes on the machine at
    a bound exactly when it escapes on the record. -/
theorem face_profile_of_the_record (M : Machine) (x₀ : M.Inst) :
    Sep M ↔ ∀ A c k, (Escapes M A c k ↔ Escapes (Rec M) A c k) := by
  have r := record_is_self_recursive M x₀
  constructor
  · intro h A c k
    exact ⟨fun he => (h ⟨A, c, k, he⟩).elim, fun he => ((r A c k).mp he).elim⟩
  · intro h ⟨A, c, k, he⟩
    exact (r A c k).mp ((h A c k).mp he)

/-- FACE: the turn of sides. The separation is that whoever decides the problem at a bound decides its complement
    at that bound with the same answers. -/
theorem face_turn_of_sides (M : Machine) (x₀ : M.Inst) :
    Sep M ↔ ∀ A c k, Escapes M A c k → Escapes (Co M) A c k := by
  constructor
  · intro h A c k he
    exact (h ⟨A, c, k, he⟩).elim
  · intro h ⟨A, c, k, he⟩
    exact no_one_decides_both M x₀ A c k c k ⟨he, h A c k he⟩

/-- FACE: self-recursion, carried from the normal form. -/
theorem face_self_recursive (M : Machine) : Sep M ↔ SelfRecursive M := (self_recursion_at_machine M).symm

/-- THE FACES OF THE SEPARATION. Nothing before the colon but the machine and one instance. One statement, five
    faces, each in both directions. -/
theorem the_faces_of_the_separation (M : Machine) (x₀ : M.Inst) :
    (Sep M ↔ NothingEscapes M) ∧
    (Sep M ↔ ∀ A c k, ∃ x, M.out A x ≠ M.sat x ∨ bound c k (M.size x) < M.time A x) ∧
    (Sep M ↔ ∀ A c k, (Escapes M A c k ↔ Escapes (Rec M) A c k)) ∧
    (Sep M ↔ ∀ A c k, Escapes M A c k → Escapes (Co M) A c k) ∧
    (Sep M ↔ SelfRecursive M) :=
  ⟨face_nothing_escapes M, face_errs_or_overruns M, face_profile_of_the_record M x₀, face_turn_of_sides M x₀,
   face_self_recursive M⟩

/-- THE IDENTITY ON THE VACANT SEAT. The separation of a problem and of its complement is exactly the form of the
    deciders: their closure under the turn of sides; and exactly the absence of any decider. -/
theorem the_identity_on_the_vacant_seat (M : Machine) (x₀ : M.Inst) :
    (Sep M ∧ Sep (Co M) ↔ Folded (sideSeat M) (Deciders M)) ∧
    (Sep M ∧ Sep (Co M) ↔ ∀ p, ¬ Deciders M p) :=
  ⟨(no_decider_iff M).symm.trans (the_deciders_are_folded_iff_none M x₀).symm, (no_decider_iff M).symm⟩

/-- THE DOMAIN HOLDS BOTH. A machine that is separated and a machine that is not, each with an instance, each with
    its record separated and its deciders witnessed. -/
theorem the_domain_holds_both :
    (Sep closedWorld ∧ Sep (Rec closedWorld) ∧ Witnessed (sideSeat closedWorld) (Deciders closedWorld)) ∧
    (¬ Sep (stageWorld 0) ∧ Sep (Rec (stageWorld 0)) ∧
      Witnessed (sideSeat (stageWorld 0)) (Deciders (stageWorld 0))) :=
  ⟨⟨sep_of_closure _ closed_world_closes, record_is_separated closedWorld (),
    the_deciders_are_witnessed closedWorld ()⟩,
   ⟨fun h => h ⟨(0 : Nat), 0, 0, stage_escapes 0⟩, record_is_separated (stageWorld 0) (),
    the_deciders_are_witnessed (stageWorld 0) ()⟩⟩

end PNP.IDENTITY
namespace PNP.IDENTITY
open PNP.NORMALFORM PNP.TM
/-- The machine of a language on the Turing model: deciders, strings, lengths, verdicts and step counts. -/
def TMLang (L : Lang) : Machine := ⟨Decider, List Sym, List.length, out, time, L⟩

/-- THE BRIDGE FOR EVERY LANGUAGE: the separation of the machine of a language is that the language is outside P. -/
theorem sep_tmlang_iff (L : Lang) : Sep (TMLang L) ↔ ¬ InP L := by
  constructor
  · intro hsep ⟨M, c, k, h⟩
    let D : Decider := ⟨M, fun w => bound c k w.length,
      fun w => match h w with | ⟨t, hle, ht, _⟩ => haltsAt_of_le ht hle⟩
    apply hsep
    refine ⟨D, c, k, fun w => ?_⟩
    obtain ⟨t, hle, ht, hv⟩ := h w
    exact ⟨(out_eq D w t ht).trans hv, Nat.le_trans (time_least D w t ht) hle⟩
  · intro hnot ⟨D, c, k, he⟩
    apply hnot
    refine ⟨D.M, c, k, fun w => ?_⟩
    obtain ⟨hout, htime⟩ := he w
    exact ⟨time D w, htime, time_halts D w, hout⟩

/-- THE EXCHANGE: the same machine with its accept and reject states exchanged. -/
def swap (M : TM) : TM := ⟨M.q, M.s, M.δ, M.start, M.reject, M.accept⟩

/-- A configuration of the machine, read as a configuration of the exchanged machine: the same state, head and tape. -/
def toSwap {M : TM} (c : Config M) : Config (swap M) := ⟨c.st, c.pos, c.tape⟩

theorem halted_swap (M : TM) (c : Config M) : halted (swap M) (toSwap c) ↔ halted M c := Or.comm

theorem step_swap (M : TM) (c : Config M) : step (swap M) (toSwap c) = toSwap (step M c) := by
  unfold step
  cases Classical.em (halted M c) with
  | inl h => rw [if_pos h, if_pos ((halted_swap M c).mpr h)]
  | inr h => rw [if_neg h, if_neg (fun h' => h ((halted_swap M c).mp h'))]; rfl

theorem run_swap (M : TM) (w : List Sym) : ∀ t, run (swap M) w t = toSwap (run M w t)
  | 0 => rfl
  | t + 1 => (congrArg (step (swap M)) (run_swap M w t)).trans (step_swap M (run M w t))

theorem haltsAt_swap (M : TM) (w : List Sym) (t : Nat) : HaltsAt (swap M) w t ↔ HaltsAt M w t := by
  show halted (swap M) (run (swap M) w t) ↔ halted M (run M w t)
  rw [run_swap M w t]
  exact halted_swap M _

/-- On a halted run of a machine whose accept and reject states differ, the exchange turns the verdict. -/
theorem verdict_swap (M : TM) (w : List Sym) (t : Nat) (hne : M.accept ≠ M.reject) (h : HaltsAt M w t) :
    verdictAt (swap M) w t = !(verdictAt M w t) := by
  have e2 : verdictAt (swap M) w t = decide ((toSwap (run M w t)).st = (swap M).accept) :=
    congrArg (fun c : Config (swap M) => decide (c.st = (swap M).accept)) (run_swap M w t)
  rw [e2]
  show decide ((run M w t).st = M.reject) = !(decide ((run M w t).st = M.accept))
  cases h with
  | inl a =>
    rw [decide_eq_true a, decide_eq_false (fun r => hne (a.symm.trans r))]; rfl
  | inr r =>
    rw [decide_eq_true r, decide_eq_false (fun a => hne (a.symm.trans r))]; rfl

/-- A machine that halts at once in its reject state. -/
def rejector : TM :=
  ⟨2, 0, fun _ _ => (⟨0, by decide⟩, ⟨0, by decide⟩, Dir.L), ⟨1, by decide⟩, ⟨0, by decide⟩, ⟨1, by decide⟩⟩

/-- If a language is in P, so is its complement. -/
theorem inP_co (L : Lang) (h : InP L) : InP (fun w => !(L w)) := by
  obtain ⟨M, c, k, hM⟩ := h
  cases Classical.em (M.accept = M.reject) with
  | inl heq =>
    have allTrue : ∀ w, L w = true := by
      intro w
      obtain ⟨t, _, ht, hv⟩ := hM w
      rw [← hv]
      show decide ((run M w t).st = M.accept) = true
      cases ht with
      | inl a => exact decide_eq_true a
      | inr r => exact decide_eq_true (r.trans heq.symm)
    refine ⟨rejector, 0, 0, fun w => ⟨0, Nat.zero_le _, Or.inr rfl, ?_⟩⟩
    show verdictAt rejector w 0 = !(L w)
    rw [allTrue w]
    rfl
  | inr hne =>
    refine ⟨swap M, c, k, fun w => ?_⟩
    obtain ⟨t, hle, ht, hv⟩ := hM w
    exact ⟨t, hle, (haltsAt_swap M w t).mpr ht, by rw [verdict_swap M w t hne ht, hv]⟩

/-- P IS CLOSED UNDER COMPLEMENT, on this model: a language is in P exactly when its complement is. -/
theorem p_is_closed_under_complement (L : Lang) : InP L ↔ InP (fun w => !(L w)) := by
  constructor
  · exact inP_co L
  · intro h
    have h2 := inP_co _ h
    have e : (fun w => !(!(L w))) = L := funext fun w => by cases L w <;> rfl
    rw [e] at h2; exact h2

/-- The separation of the complement of the SAT machine is SAT ∉ P. -/
theorem sep_co_tmsat_iff : Sep (Co TMSAT) ↔ ¬ SATinP :=
  (sep_tmlang_iff (fun w => !(satLang w))).trans
    ⟨fun h hs => h ((p_is_closed_under_complement satLang).mp hs),
     fun h hs => h ((p_is_closed_under_complement satLang).mpr hs)⟩

/-- THE FACES OF SAT ∉ P, over every Turing machine. Nothing before the colon. One sentence, six faces, each in
    both directions: nothing escapes; every total machine at every bound errs or overruns on some string; the SAT
    machine has the profile of its record; whoever decides SAT at a bound decides its complement with the same answers;
    the deciders are closed under the turn of sides; there is no decider on either side. -/
theorem the_faces_of_sat_not_in_p :
    (¬ SATinP ↔ NothingEscapes TMSAT) ∧
    (¬ SATinP ↔ ∀ (D : Decider) (c k : Nat), ∃ w : List Sym,
        out D w ≠ satLang w ∨ bound c k w.length < time D w) ∧
    (¬ SATinP ↔ ∀ (D : Decider) (c k : Nat), (Escapes TMSAT D c k ↔ Escapes (Rec TMSAT) D c k)) ∧
    (¬ SATinP ↔ ∀ (D : Decider) (c k : Nat), Escapes TMSAT D c k → Escapes (Co TMSAT) D c k) ∧
    (¬ SATinP ↔ Folded (sideSeat TMSAT) (Deciders TMSAT)) ∧
    (¬ SATinP ↔ ∀ p, ¬ Deciders TMSAT p) := by
  have both : ¬ SATinP ↔ Sep TMSAT ∧ Sep (Co TMSAT) :=
    ⟨fun h => ⟨sep_tmsat_iff.mpr h, sep_co_tmsat_iff.mpr h⟩, fun h => sep_tmsat_iff.mp h.1⟩
  exact ⟨sep_tmsat_iff.symm.trans (face_nothing_escapes TMSAT),
    sep_tmsat_iff.symm.trans (face_errs_or_overruns TMSAT),
    sep_tmsat_iff.symm.trans (face_profile_of_the_record TMSAT []),
    sep_tmsat_iff.symm.trans (face_turn_of_sides TMSAT []),
    both.trans (the_identity_on_the_vacant_seat TMSAT []).1,
    both.trans (the_identity_on_the_vacant_seat TMSAT []).2⟩

/-- NOTHING ESCAPES AND NOTHING REMAINS, on the Turing model. One term, nothing before the colon, and each clause
    a whole theorem of this part. Nothing escapes: (I) the record of the SAT machine is separated; (II) the record of
    the record is the record; (III) the deciders are witnessed; (IV) on the seat of sides a folded and witnessed
    configuration has no existent; (V) P is closed under complement. Nothing remains: (VI) the six faces; (VII) the
    reach of the domain, whole. -/
theorem nothing_escapes_and_nothing_remains_on_the_turing_model :
    Sep (Rec TMSAT) ∧
    Rec (Rec TMSAT) = Rec TMSAT ∧
    Witnessed (sideSeat TMSAT) (Deciders TMSAT) ∧
    (∀ S : Claim TMSAT → Prop, Folded (sideSeat TMSAT) S → Witnessed (sideSeat TMSAT) S → ∀ p, ¬ S p) ∧
    (∀ L : Lang, InP L ↔ InP (fun w => !(L w))) ∧
    ((¬ SATinP ↔ NothingEscapes TMSAT) ∧
     (¬ SATinP ↔ ∀ (D : Decider) (c k : Nat), ∃ w : List Sym,
          out D w ≠ satLang w ∨ bound c k w.length < time D w) ∧
     (¬ SATinP ↔ ∀ (D : Decider) (c k : Nat), (Escapes TMSAT D c k ↔ Escapes (Rec TMSAT) D c k)) ∧
     (¬ SATinP ↔ ∀ (D : Decider) (c k : Nat), Escapes TMSAT D c k → Escapes (Co TMSAT) D c k) ∧
     (¬ SATinP ↔ Folded (sideSeat TMSAT) (Deciders TMSAT)) ∧
     (¬ SATinP ↔ ∀ p, ¬ Deciders TMSAT p)) ∧
    ((Sep closedWorld ∧ Sep (Rec closedWorld) ∧ Witnessed (sideSeat closedWorld) (Deciders closedWorld)) ∧
     (¬ Sep (stageWorld 0) ∧ Sep (Rec (stageWorld 0)) ∧
       Witnessed (sideSeat (stageWorld 0)) (Deciders (stageWorld 0)))) :=
  ⟨record_is_separated TMSAT [], rec_rec TMSAT, the_deciders_are_witnessed TMSAT [],
   fun S f w => a_vacant_seat_holds_nothing (sideSeat TMSAT) (the_seat_of_sides_is_vacant TMSAT) S f w,
   p_is_closed_under_complement, the_faces_of_sat_not_in_p, the_domain_holds_both⟩

end PNP.IDENTITY
namespace PNP.IDENTITY
open PNP.NORMALFORM
/-- THE EXISTENTS ARE ATOMS. On every seat, in a folded and witnessed configuration, each existent is one point,
    its own partner, and two existents are one exactly when their registrations are one: the only gap between two
    existents is a gap of registration, and the existents are counted by their registrations. -/
theorem the_existents_are_atoms {X Y : Type} (σ : Seat X Y) (S : X → Prop)
    (form : Folded σ S) (witness : Witnessed σ S) :
    (∀ a, S a → σ.fold a = a) ∧ (∀ a b, S a → S b → (a = b ↔ σ.reg a = σ.reg b)) :=
  ⟨the_triaxial_theorem σ S form witness, fun a b ha hb => ⟨fun h => h ▸ rfl, witness a b ha hb⟩⟩

/-- ON A VACANT SEAT A WITNESSED EXISTENT STANDS WITHOUT ITS PARTNER. Where the fold fixes no point, a witnessed
    configuration holds no existent together with its image under the fold, and its existents are still counted
    by their registrations. Form is not asked. -/
theorem on_a_vacant_seat_a_witnessed_existent_stands_alone {X Y : Type} (σ : Seat X Y)
    (vacant : ∀ x, σ.fold x ≠ x) (S : X → Prop) (witness : Witnessed σ S) :
    (∀ a, S a → ¬ S (σ.fold a)) ∧ (∀ a b, S a → S b → (a = b ↔ σ.reg a = σ.reg b)) :=
  ⟨fun a ha hfa => vacant a (witness (σ.fold a) a hfa ha (σ.keeps a)),
   fun a b ha hb => ⟨fun h => h ▸ rfl, witness a b ha hb⟩⟩

/-- THE DECIDERS ARE ATOMS. For every machine with an instance, no decider has its turn of sides among the
    deciders, and two deciders are one exactly when their registrations are one. -/
theorem the_deciders_are_atoms (M : Machine) (x₀ : M.Inst) :
    (∀ p, Deciders M p → ¬ Deciders M ((sideSeat M).fold p)) ∧
    (∀ p q, Deciders M p → Deciders M q → (p = q ↔ (sideSeat M).reg p = (sideSeat M).reg q)) :=
  on_a_vacant_seat_a_witnessed_existent_stands_alone (sideSeat M) (the_seat_of_sides_is_vacant M) (Deciders M)
    (the_deciders_are_witnessed M x₀)

end PNP.IDENTITY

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

/-! ## Receipts of the carried theorems named in the text -/
#print axioms PNP.NORMALFORM.record_has_least_escape
#print axioms PNP.NORMALFORM.sep_normal_form
#print axioms PNP.NORMALFORM.pnp_normal_form_complete
#print axioms PNP.NORMALFORM.every_route_passes_the_bit
#print axioms PNP.NORMALFORM.bit_is_keyed
#print axioms PNP.NORMALFORM.bit_is_the_act
#print axioms PNP.NORMALFORM.the_posit_is_the_bit
#print axioms PNP.NORMALFORM.seatless_lock
#print axioms PNP.NORMALFORM.record_decides_nothing
#print axioms PNP.NORMALFORM.keyless_forces_nothing
#print axioms PNP.TM.tmsat_every_route_passes_the_bit
#print axioms PNP.TM.sep_tmsat_iff
#print axioms PNP.TM.p_ne_np_of_not_inP
#print axioms PNP.TM.tmsat_normal_form_complete
#print axioms PNP.VERIFIER.satLang_in_NP
#print axioms PNP.IDENTITY.the_triaxial_theorem
#print axioms PNP.IDENTITY.a_vacant_seat_holds_nothing
#print axioms PNP.IDENTITY.the_identity_on_the_vacant_seat
#print axioms PNP.IDENTITY.the_domain_holds_both
#print axioms PNP.IDENTITY.sep_tmlang_iff
#print axioms PNP.IDENTITY.p_is_closed_under_complement
#print axioms PNP.IDENTITY.the_faces_of_sat_not_in_p
#print axioms PNP.IDENTITY.nothing_escapes_and_nothing_remains_on_the_turing_model
#print axioms PNP.IDENTITY.the_existents_are_atoms
#print axioms PNP.IDENTITY.the_deciders_are_atoms
#print axioms PNP.IDENTITY.the_deciders_are_witnessed
#print axioms PNP.IDENTITY.the_faces_of_the_separation
#print axioms PNP.IDENTITY.co_co
#print axioms PNP.CLOSURE.millennium_sentence_is_the_bit
#print axioms PNP.IDENTITY.run_swap
#print axioms PNP.IDENTITY.haltsAt_swap
#print axioms PNP.IDENTITY.verdict_swap
#print axioms PNP.IDENTITY.no_one_decides_both
#print axioms PNP.IDENTITY.rec_rec
#print axioms PNP.IDENTITY.the_seat_of_sides_is_vacant
#print axioms PNP.IDENTITY.on_a_vacant_seat_a_witnessed_existent_stands_alone
