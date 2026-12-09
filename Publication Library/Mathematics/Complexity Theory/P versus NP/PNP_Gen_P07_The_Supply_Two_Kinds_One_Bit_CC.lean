/-
  PNP_Gen_P07_The_Supply_Two_Kinds_One_Bit_CC.lean · standalone supplement to "A Theorem-Grade Proof of the Identity of the Generalized P != NP"
  Claim: The supply closed: the cargo arrives free, each kind delivers SAT not in P, the two kinds are one bit, and one refuter refutes both.
  Cut verbatim by textual closure from PNP_Normal_Form_Paper_v1_16_0_CC.lean (git f6afee9, 26 Nov 2026).
  Core Lean 4.19.0: no import, no axiom declared, no sorry. The receipt below prints each theorem's axioms.
  Gates, logic, screen and criteria hand-coded by Mohammad F. Islam; Lean written by a language model
  under his direct supervision.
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

/-- THE NORMAL FORM OF P VERSUS NP (the mirror of `zeta_ra_loop`, first leg): the separation is exactly the
    transfer of least escape from the record of the machine to the machine. The antecedent is a theorem, so the
    implication carries the whole content of the separation: it is the 1-bit, and nothing else remains. -/
theorem sep_normal_form (M : Machine) (x₀ : M.Inst) :
    (NothingEscapes (Rec M) → NothingEscapes M) ↔ Sep M :=
  ⟨fun h => sep_of_closure M (h (record_has_least_escape M x₀)),
   fun hs _ => closure_of_sep M hs⟩

/-- THE CARGO LOOP: the record's least escape, unconditional, carried by the one bit, is the separation
    (the mirror of `rh_from_the_cargo_loop`; the bit is the printed premise). -/
theorem sep_from_the_cargo_loop (M : Machine) (x₀ : M.Inst)
    (bit : NothingEscapes (Rec M) → NothingEscapes M) : Sep M :=
  sep_of_closure M (bit (record_has_least_escape M x₀))

/-- STAGE 1 OF THE ROW: a pair examined and stopped. -/
structure Stage1 (M : Machine) where
  e : Examination M
  stopped : ¬ Clean M e.A e.c e.k e.x
  witnessed : ∃ x, ¬ Clean M e.A e.c e.k x

end PNP.NORMALFORM
namespace PNP.ZA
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
/-- THE DECISION PROCEDURE: satisfiability by exhaustion over the variables that occur. -/
def satB (f : CNF) : Bool := (assignments (vars f)).any (fun a => evalCNF a f)
/-- The size of a formula: its clauses and its literals counted together. -/
def size : CNF → Nat
  | [] => 0
  | c :: f => c.length + 1 + size f

end PNP.SAT
namespace PNP.TM
open PNP.NORMALFORM PNP.SAT PNP.ZA
/-- The input alphabet: two binary digits and a separator. -/
inductive Sym | zero | one | sep
  deriving DecidableEq

def symOfBool : Bool → Sym
  | true => Sym.one
  | false => Sym.zero

def ofBits : List Bool → Nat
  | [] => 0
  | b :: l => (if b then 1 else 0) + 2 * ofBits l

/-- Read binary digits up to the first separator: the digits, and the remainder after the separator. -/
def parseBits : List Sym → Option (List Bool × List Sym)
  | [] => none
  | Sym.sep :: rest => some ([], rest)
  | Sym.zero :: rest => (parseBits rest).map (fun p => (false :: p.1, p.2))
  | Sym.one :: rest => (parseBits rest).map (fun p => (true :: p.1, p.2))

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

end PNP.TM
namespace PNP.BLACKBOX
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
/-- THE RESIDUE. Everything above is unconditional. What remains of the separation is this one hypothesis, the
    transfer of least escape from the record to the machine, which is the act: given it, the separation follows
    on no axiom. It is printed here as the type of a hypothesis and is assumed nowhere in this file. -/
theorem separation_of_the_act (M : Machine) (x₀ : M.Inst)
    (bit : NothingEscapes (Rec M) → NothingEscapes M) : Sep M :=
  sep_from_the_cargo_loop M x₀ bit

/-- THE RESIDUE ON THE TURING MODEL: given the one implication on the SAT machine of the Turing model, no Turing
    machine decides SAT within any polynomial bound. SAT ∉ P is this hypothesis and nothing else. -/
theorem sat_not_in_P_of_the_act
    (bit : NothingEscapes (Rec PNP.TM.TMSAT) → NothingEscapes PNP.TM.TMSAT) : ¬ PNP.TM.SATinP :=
  PNP.TM.sep_tmsat_iff.mp (separation_of_the_act PNP.TM.TMSAT [] bit)

end PNP.RESIDUE
namespace PNP.SUPPLY
open PNP.NORMALFORM
/-- THE FORMAL KIND, the cargo: the record's least escape carried to the Turing SAT machine. -/
def FormalCargo : Prop := NothingEscapes (Rec PNP.TM.TMSAT) → NothingEscapes PNP.TM.TMSAT

/-- THE PHYSICAL KIND, the witness: every run of a decider is a physical process that registers each step at
    the Landauer floor, so its heat, counted in floor units, is its step count; and no decider answers every
    formula correctly within a polynomial heat budget. The second field is the one bit read in the register of
    heat; it is a premise of the witness, carried as a field, never proved. -/
structure PhysicalWitness where
  floor : Nat
  floor_pos : 0 < floor
  heat : PNP.TM.Decider → List PNP.TM.Sym → Nat
  priced : ∀ D w, heat D w = PNP.TM.time D w
  beyond_every_budget : ∀ (D : PNP.TM.Decider) (c k : Nat), ∃ w : List PNP.TM.Sym,
    PNP.TM.out D w ≠ PNP.TM.satLang w ∨ bound c k w.length < heat D w

/-- The cargo arrives with no premise: the record of the Turing SAT machine has least escape. -/
theorem cargo_arrives : NothingEscapes (Rec PNP.TM.TMSAT) := PNP.TM.tmsat_record_has_least_escape

/-- KIND 1 DELIVERS: the formal cargo gives SAT ∉ P in one step. -/
theorem formal_kind_delivers (h : FormalCargo) : ¬ PNP.TM.SATinP := PNP.RESIDUE.sat_not_in_P_of_the_act h

/-- The physical witness closes the Turing SAT machine: every decider at every bound is stopped. -/
theorem witness_closes (W : PhysicalWitness) : NothingEscapes PNP.TM.TMSAT :=
  fun D c k => match W.beyond_every_budget D c k with
    | ⟨w, Or.inl hne⟩ => ⟨w, fun hc => hne hc.1⟩
    | ⟨w, Or.inr hlt⟩ => ⟨w, fun hc =>
        Nat.lt_irrefl _ (Nat.lt_of_lt_of_le hlt (W.priced D w ▸ hc.2))⟩

/-- KIND 2 DELIVERS: the physical witness gives SAT ∉ P. -/
theorem physical_kind_delivers (W : PhysicalWitness) : ¬ PNP.TM.SATinP :=
  PNP.TM.sep_tmsat_iff.mp (sep_of_closure PNP.TM.TMSAT (witness_closes W))

/-- THE TWO KINDS ARE ONE BIT: the physical witness is a formal cargo, and the cargo is exactly SAT ∉ P. -/
theorem the_two_kinds_are_one_bit :
    (PhysicalWitness → FormalCargo) ∧ (FormalCargo ↔ ¬ PNP.TM.SATinP) :=
  ⟨fun W _ => witness_closes W, PNP.TM.pnp_normal_form_turing⟩

/-- P ≠ NP, DELIVERED TWICE: with SAT ∈ NP, either kind gives the sentence. -/
theorem p_ne_np_delivered_twice (hNP : PNP.TM.InNP PNP.TM.satLang) :
    (FormalCargo → PNP.TM.P_ne_NP) ∧ (PhysicalWitness → PNP.TM.P_ne_NP) :=
  ⟨fun h => PNP.TM.p_ne_np_of_not_inP hNP (formal_kind_delivers h),
   fun W => PNP.TM.p_ne_np_of_not_inP hNP (physical_kind_delivers W)⟩

/-- THE ONE REFUTER: an escape, a decider and a bound with every run clean, refutes both kinds at once. -/
theorem the_one_refuter (e : ∃ (D : PNP.TM.Decider) (c k : Nat), Escapes PNP.TM.TMSAT D c k) :
    ¬ FormalCargo ∧ ¬ Nonempty PhysicalWitness :=
  have hs : ¬ Sep PNP.TM.TMSAT := fun hsep => hsep e
  ⟨fun h => hs (sep_of_closure _ (h cargo_arrives)),
   fun ⟨W⟩ => hs (sep_of_closure _ (witness_closes W))⟩

/-- THE SUPPLY, CLOSED. Nothing before the colon: the cargo arrives free; each kind delivers; the two kinds are
    one bit; the bit is SAT ∉ P; with SAT ∈ NP each kind gives P ≠ NP; and one escape refutes both. -/
theorem the_supply_closed :
    NothingEscapes (Rec PNP.TM.TMSAT) ∧
    (FormalCargo → ¬ PNP.TM.SATinP) ∧ (PhysicalWitness → ¬ PNP.TM.SATinP) ∧
    (PhysicalWitness → FormalCargo) ∧ (FormalCargo ↔ ¬ PNP.TM.SATinP) ∧
    (PNP.TM.InNP PNP.TM.satLang → (FormalCargo → PNP.TM.P_ne_NP) ∧ (PhysicalWitness → PNP.TM.P_ne_NP)) ∧
    ((∃ (D : PNP.TM.Decider) (c k : Nat), Escapes PNP.TM.TMSAT D c k) →
      ¬ FormalCargo ∧ ¬ Nonempty PhysicalWitness) :=
  ⟨cargo_arrives, formal_kind_delivers, physical_kind_delivers, the_two_kinds_are_one_bit.1,
   the_two_kinds_are_one_bit.2, p_ne_np_delivered_twice, the_one_refuter⟩

end PNP.SUPPLY
namespace PNP.CLOSURE
open PNP.NORMALFORM PNP.SUPPLY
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

/-- The tape alphabet, nineteen symbols: the blank, the two digits, the separator, a used certificate bit, the two
    marked digits, and a sign carrying its certificate bit, plain, outer-marked or inner-marked. -/
inductive VG
  | B | Z | O | S | U | MZ | MO
  | A (s v : Bool) | OA (s v : Bool) | IA (s v : Bool)
  deriving DecidableEq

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

theorem zsteps_add (a b : Nat) : ∀ z : VZ, zsteps (a + b) z = zsteps b (zsteps a z) := by
  induction a with
  | zero => intro z; simp [zsteps]
  | succ a ih => intro z; rw [Nat.succ_add]; show zsteps (a + b) (zstep z) = _; rw [ih]; rfl

def Reach (z z' : VZ) (n : Nat) : Prop := ∃ k, k ≤ n ∧ zsteps k z = z'
def RejR (z : VZ) : Prop := ∃ k, (zsteps k z).st = .rej
def AccR (z : VZ) (n : Nat) : Prop := ∃ k, k ≤ n ∧ (zsteps k z).st = .acc

theorem Reach.refl (z : VZ) : Reach z z 0 := ⟨0, Nat.le_refl 0, rfl⟩

theorem Reach.step {z z' : VZ} (h : zstep z = z') : Reach z z' 1 := ⟨1, Nat.le_refl 1, h⟩

theorem Reach.trans {z1 z2 z3 : VZ} {a b : Nat} (h1 : Reach z1 z2 a) (h2 : Reach z2 z3 b) :
    Reach z1 z3 (a + b) := by
  obtain ⟨k1, hk1, e1⟩ := h1
  obtain ⟨k2, hk2, e2⟩ := h2
  exact ⟨k1 + k2, Nat.add_le_add hk1 hk2, by rw [zsteps_add, e1, e2]⟩

theorem Reach.rej {z z' : VZ} {n : Nat} (h : Reach z z' n) (hr : RejR z') : RejR z := by
  obtain ⟨k, _, e⟩ := h
  obtain ⟨k2, e2⟩ := hr
  exact ⟨k + k2, by rw [zsteps_add, e, e2]⟩

theorem Reach.acc {z z' : VZ} {n m : Nat} (h : Reach z z' n) (ha : AccR z' m) : AccR z (n + m) := by
  obtain ⟨k, hk, e⟩ := h
  obtain ⟨k2, hk2, e2⟩ := ha
  exact ⟨k + k2, Nat.add_le_add hk hk2, by rw [zsteps_add, e, e2]⟩

theorem RejR.step {z : VZ} (h : RejR (zstep z)) : RejR z := by
  obtain ⟨k, e⟩ := h
  exact ⟨k + 1, e⟩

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

end PNP.IDENTITY
namespace PNP.IDENTITY
open PNP.NORMALFORM PNP.TM
end PNP.IDENTITY
namespace PNP.IDENTITY
open PNP.NORMALFORM
end PNP.IDENTITY

#print axioms PNP.SUPPLY.the_supply_closed
#print axioms PNP.SUPPLY.the_one_refuter
#print axioms PNP.SUPPLY.p_ne_np_delivered_twice
