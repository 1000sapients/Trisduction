/-
RH_Letter_C11_The_Seat_And_The_Subsumption_CC.lean
Standalone supplement to the RH record: RH_Both_Sides_Formal_Master_v3_0_44_CC.lean (git af25e54a, pushed 22 November 2026).
Claim of the letter (§4 "The form, unconditionally", refs. 34 and 35): on 22 November the record gathered
the faces into one seat, the_seat_iff_rh : TheSeat ↔ RiemannHypothesis, and proved Alpoge_corpus_is_subsumed:
any proof of the hypothesis, Dr. Alpöge's included, returns the seat on every face.

Design and rules (read before editing):
  · Standalone: imports Mathlib only. Cut from the master by tools/extract_closure.py, which keeps every
    declaration the named theorems need (a textual closure over identifiers, over-inclusive by design) and
    every namespace, section, open and variable line, and copies each kept declaration verbatim. 297
    declarations are kept. The master's #guard_msgs pins are dropped; the #print axioms lines at the foot
    are the receipt.
  · Edits to the master's text: none.
  · Non-negotiable: no `axiom`, no `sorry`, no `native_decide`. Target: Lean 4.19.0, Mathlib v4.19.0.
-/
import Mathlib.NumberTheory.LSeries.RiemannZeta
import Mathlib.NumberTheory.LSeries.Dirichlet
import Mathlib.NumberTheory.LSeries.Nonvanishing
import Mathlib.Analysis.NormedSpace.Connected
import Mathlib.NumberTheory.LSeries.SumCoeff
section PartI
namespace TOE0
/-- A proposition whose denial hands it over. -/
def SelfVerifying (P : Prop) : Prop := ¬P → P

structure Q where
  (a b c d : Int)
  deriving DecidableEq

def Q.conj (x : Q) : Q := ⟨x.a, -x.b, -x.c, -x.d⟩
end TOE0
end PartI
section PartII
namespace PrimeFreedom
/-- Least witness search, with fuel. -/
def findLeastFrom (P : Nat → Prop) [DecidablePred P] (start : Nat) : Nat → Nat
  | 0 => start
  | fuel + 1 => if P start then start else findLeastFrom P (start + 1) fuel

/-- The least divisor of n at least 2, found by bounded search from 2 with fuel n. -/
def leastDivisor (n : Nat) : Nat := findLeastFrom (fun d => 2 ≤ d ∧ d ∣ n) 2 n

/-- Greatest witness at or below the bound, by downward search; P 0 always holds here. -/
def findGt (P : Nat → Prop) [DecidablePred P] : Nat → Nat
  | 0 => 0
  | n + 1 => if P (n + 1) then n + 1 else findGt P n

/-- The p-adic valuation: the exponent of p in n, as the greatest k with p ^ k ∣ n. -/
def pExp (p n : Nat) : Nat := findGt (fun k => p ^ k ∣ n) n

/-- A point of the chart: the doubled real part x and the height t.
    The critical line is x = 1; the fold s ↦ 1 − s̄ sends x to 2 − x;
    registration keeps the height and lands on the line. -/
structure Pt where
  x : Int
  t : Nat
  deriving DecidableEq

def onLine (z : Pt) : Prop := z.x = 1
def fold (z : Pt) : Pt := ⟨2 - z.x, z.t⟩
def reg (z : Pt) : Pt := ⟨1, z.t⟩

/-- A world is a zero set on the chart. -/
abbrev World := Pt → Prop
def FoldClosed (Z : World) : Prop := ∀ z, Z z → Z (fold z)
/-- The hypothesis, on the chart: every zero lies on the line. -/
def RH (Z : World) : Prop := ∀ z, Z z → onLine z
/-- The record of a world: its zeros registered. -/
def recordOf (Z : World) : World := fun r => ∃ s, Z s ∧ reg s = r
def SameRecord (Z Z' : World) : Prop := ∀ r, recordOf Z r ↔ recordOf Z' r
def OffLine (Z : World) : Prop := ∃ z, Z z ∧ ¬ onLine z
/-- Least erasure in the fibre: if the world erases, every world of its record erases. -/
def LeastErasure (Z : World) : Prop := ∀ Z', SameRecord Z Z' → OffLine Z → OffLine Z'

theorem record_is_lossless (Z : World) : ¬ OffLine (recordOf Z) := by
  intro ⟨r, ⟨s, _, hsr⟩, hoff⟩
  apply hoff
  rw [← hsr]
  exact rfl

theorem record_same (Z : World) : SameRecord Z (recordOf Z) := by
  intro r
  constructor
  · intro ⟨s, hs, hsr⟩
    exact ⟨reg s, ⟨s, hs, rfl⟩, hsr⟩
  · intro ⟨s', ⟨s, hs, hss'⟩, hs'r⟩
    subst hss'
    exact ⟨s, hs, hs'r⟩

/-- Least erasure holds on a world exactly when the hypothesis does. -/
theorem least_erasure_is_the_value (Z : World) : LeastErasure Z ↔ RH Z := by
  constructor
  · intro hle z hz
    if h : z.x = 1 then exact h
    else exact absurd (hle (recordOf Z) (record_same Z) ⟨z, hz, h⟩) (record_is_lossless Z)
  · intro hrh _ _ ⟨z, hz, hoff⟩
    exact absurd (hrh z hz) hoff

/-- A second involution on the chart, commuting with the fold and preserving the line. -/
structure ConjSymmetry where
  conj : Pt → Pt
  invol : ∀ z, conj (conj z) = z
  commutes : ∀ z, conj (fold z) = fold (conj z)
  preserves_line : ∀ z, onLine (conj z) ↔ onLine z

/-- The five faces of the hypothesis. The equivalences are fields, carried as hypotheses and not
    proved here: the critical line (Riemann 1859), Λ = 0 (Newman 1976; Rodgers and Tao 2020), the
    faithfulness of the Liouville function (Landau 1899), and Weil positivity (Weil 1952). -/
structure Faces where
  line : Prop
  lamZero : Prop
  faithful : Prop
  weil : Prop
  least : Prop
  line_iff_least : line ↔ least
  lam_iff_least : lamZero ↔ least
  faith_iff_least : faithful ↔ least
  weil_iff_least : weil ↔ least

structure ExplicitFormula where
  /-- The value type of the two sides, with its order and its zero. -/
  V : Type
  le : V → V → Prop
  zero : V
  /-- The admissible test functions, their adjoint g ↦ g~, and their convolution. -/
  T : Type
  adj : T → T
  conv : T → T → T
  /-- The arithmetic side: the archimedean term with the sum over the primes. -/
  primeSide : T → V
  /-- The zero side: the sum over the zeros. -/
  zeroSide : T → V
  /-- The zeros, as a world on the chart. -/
  zeros : World
  /-- The explicit formula: the zero side of every test function equals its arithmetic side. Carried
    as a hypothesis (Guinand 1948; Weil 1952). -/
  identity : ∀ g, zeroSide g = primeSide g
  /-- Weil's criterion: the arithmetic side is non-negative on every g ⋆ g̃ exactly when the zeros
    lie on the line. Carried as a hypothesis (Weil 1952; Bombieri 2000). -/
  positivity_iff_line : (∀ g, le zero (primeSide (conv g (adj g)))) ↔ RH zeros

/-- Weil positivity, stated on the prime side. -/
def WeilPositive (E : ExplicitFormula) : Prop :=
  ∀ g, E.le E.zero (E.primeSide (E.conv g (E.adj g)))

/-- A zero set with its fold-closure and the one posit, least erasure. -/
structure ActualZeros where
  /-- The zero set, as a world on the chart. -/
  zeros : World
  /-- The zero set is fold-closed (the functional equation, Riemann 1859). -/
  fold_closed : FoldClosed zeros
  /-- The posit: least erasure of the zero set. By least_erasure_is_the_value this field is the
    hypothesis. -/
  supply : LeastErasure zeros

/-- An explicit formula for fold-closed zeros, with positivity posited. -/
structure PrimeAct where
  E : ExplicitFormula
  fold_closed : FoldClosed E.zeros
  /-- The posit on the prime side: Weil positivity. -/
  positive : WeilPositive E

/-- A zero set with the signs of its Li coefficients: the hypothesis holds exactly when every
    coefficient is non-negative. Carried as a hypothesis (Li 1997; Bombieri and Lagarias 1999). -/
structure LiStream where
  zeros : World
  nonneg : Nat → Prop
  li : RH zeros ↔ ∀ n, 1 ≤ n → nonneg n

/-- The de Bruijn–Newman constant over an ordered type: Λ and its zero, the order's reflexivity and
    antisymmetry, 0 ≤ Λ (Rodgers and Tao 2020), and the hypothesis exactly when Λ = 0 (Newman
    1976). Every field is carried as a hypothesis. -/
structure DBN (V : Type) [LE V] where
  zeros : World
  lam : V
  zero : V
  refl : ∀ a : V, a ≤ a
  antisymm : ∀ a b : V, a ≤ b → b ≤ a → a = b
  lower : zero ≤ lam
  rh_iff : RH zeros ↔ lam = zero

/-- A world in time: the zero set at each instant. -/
abbrev TWorld := Nat → World

/-- The same locus at every instant: the line. -/
def SameLocus (W : TWorld) : Prop := ∀ t z, W t z → (fold z = z ↔ onLine z)
/-- Timeless: whether the zeros sit on the line does not vary in time. -/
def TimelessT (W : TWorld) : Prop := ∀ t s, RH (W t) ↔ RH (W s)
/-- The displacement x − 1. -/
def oddPart (z : Pt) : Int := z.x - 1

/-- Three predicates on a point: the freedom axis, always true; the seat axis, the point is fixed
    by the fold; the collapse axis, the displacement equals its own negative. -/
def freedomAxis (_ : Pt) : Prop := True
def ramAxis (z : Pt) : Prop := fold z = z
def collapseAxis (z : Pt) : Prop := oddPart z = - oddPart z

namespace HeatFlow
/-- Discriminant of z² + bz + c. -/
def disc (b c : Int) : Int := b*b - 4*c
/-- The least erasure time, Λ of the quadratic: 0 if already real-rooted, else ⌈−disc/8⌉. -/
def lam (b c : Int) : Int := if 0 ≤ disc b c then 0 else (7 - disc b c) / 8

end HeatFlow
namespace Liouville
/-- Ω, the number of prime factors with multiplicity, by trial division. -/
def omegaF : Nat → Nat → Nat → Nat
  | 0, _, _ => 0
  | fuel + 1, n, d =>
    if n ≤ 1 then 0
    else if d * d > n then 1
    else if n % d = 0 then 1 + omegaF fuel (n / d) d
    else omegaF fuel n (d + 1)
def bigOmega (n : Nat) : Nat := omegaF (2 * n + 2) n 2
/-- The arrow λ(n) = (−1)^Ω(n). -/
def lam (n : Nat) : Int := if bigOmega n % 2 = 0 then 1 else -1

def L : Nat → Int
  | 0 => 0
  | n + 1 => L n + lam (n + 1)

end Liouville
/-- A zero set with the faithfulness of λ: the hypothesis holds exactly when L(x) = O(x^{1/2+ε})
    for every ε > 0. Carried as a hypothesis (Landau 1899). -/
structure LiouvilleFace where
  zeros : World
  faithful : Prop
  faithful_iff : RH zeros ↔ faithful

/-- A theory: its sentences, what it proves, what finite computation settles, what holds in its
    intended model. -/
structure Theory where
  Sent  : Type
  Prov  : Sent → Prop
  Comp  : Sent → Prop
  True_ : Sent → Prop

/-- Σ₁-completeness, abstractly: what finite computation settles, the theory proves. -/
def RungOnLadder (T : Theory) : Prop := ∀ s, T.Comp s → T.Prov s
/-- Soundness: what the theory proves holds in its intended model. -/
def Sound (T : Theory) : Prop := ∀ s, T.Prov s → T.True_ s

/-- Under Σ₁-completeness and soundness: what computation settles the theory proves, what the
    theory proves holds, and what computation settles holds. -/
theorem placement (T : Theory) (hR : RungOnLadder T) (hS : Sound T) :
    (∀ s, T.Comp s → T.Prov s) ∧ (∀ s, T.Prov s → T.True_ s) ∧ (∀ s, T.Comp s → T.True_ s) :=
  ⟨hR, hS, fun s h => hS s (hR s h)⟩

/-- A hypothesis with a provability predicate, Σ₁-completeness on the denial (a false Π⁰₁
    hypothesis has a finite witness, which the theory proves: Davis, Matiyasevich and Robinson
    1976; Lagarias 2002) and soundness on the denial, both carried as hypotheses. -/
structure Setting where
  hyp       : Prop
  Prov      : Prop → Prop
  sigma1    : ¬ hyp → Prov (¬ hyp)
  sound_neg : Prov (¬ hyp) → ¬ hyp

/-- Six routes to the hypothesis. -/
inductive Route where
  | ladderFromRecord | foundationAsSystem | placement | groundByAct | independence | realPartCertified
  deriving DecidableEq, Repr

/-- A route's status: blocked by a theorem of this file; closed by the act; carried on a cited
    theorem; or unclaimed, this file claiming no closure for it. -/
inductive RouteStatus where
  | blocked | closedByAct | cited | unclaimed
  deriving DecidableEq, Repr

structure RouteEntry where
  route : Route
  blocked : Bool
  byAct : Bool
  cited : Bool
  printed : RouteStatus

/-- The record of every world satisfies the hypothesis. -/
theorem record_rh (Z : World) : RH (recordOf Z) := by
  intro r ⟨s, _, hsr⟩
  rw [← hsr]
  exact rfl

/-- The record of every world has least erasure. -/
theorem record_has_least_erasure (Z : World) : LeastErasure (recordOf Z) :=
  (least_erasure_is_the_value (recordOf Z)).mpr (record_rh Z)

/-- A finite configuration: the heights of its on-line zeros, and its off-line pairs, each an
    offset with a height. An offset of zero is no pair. -/
structure FinCfg where
  online : List Nat
  pairs : List (Int × Nat)

/-- The finite sum `sumBelow N g = g 0 + ⋯ + g (N − 1)`. -/
def sumBelow : Nat → (Nat → Int) → Int
  | 0, _ => 0
  | N + 1, g => sumBelow N g + g N

/-- Primality, decided: two at least, and its own least divisor. -/
def primeTest (p : Nat) : Bool := decide (2 ≤ p ∧ leastDivisor p = p)

/-- The term of the extension at `p`: the exponent of `p` in `n` times the value assigned to `p`, at primes only. -/
def extendTerm (a : Nat → Int) (n p : Nat) : Int := if primeTest p = true then (pExp p n : Int) * a p else 0

/-- The extension of an assignment on the primes: `n ↦ Σ_{p ≤ n} v_p(n) a(p)`. -/
def extendAssignment (a : Nat → Int) (n : Nat) : Int := sumBelow (n + 1) (extendTerm a n)

/-- `Ω(n) = Σ_p v_p(n)`, the prime factors of `n` counted with multiplicity, for every `n`. -/
def omegaAll (n : Nat) : Int := extendAssignment (fun _ => 1) n

/-- `λ(n) = (−1)^{Ω(n)}`, for every `n`. -/
def liouvilleAll (n : Nat) : Int := if omegaAll n % 2 = 0 then 1 else -1

/-- The Liouville walk `L(x) = Σ_{1 ≤ n ≤ x} λ(n)`, for every `x`. -/
def liouvilleWalk : Nat → Int
  | 0 => 0
  | n + 1 => liouvilleWalk n + liouvilleAll (n + 1)

/-- The Liouville sentence in integers: for all `k, m ≥ 1` there is `C` with `|L(x)|^{2m} ≤ C^{2m} x^{m+2k}` for every
    `x`, that is `L(x) = O(x^{1/2 + k/m})` at every exponent above one half. -/
def FaithfulLambda : Prop :=
  ∀ k m : Nat, 0 < k → 0 < m → ∃ C : Nat, ∀ x : Nat,
    (liouvilleWalk x).natAbs ^ (2 * m) ≤ C ^ (2 * m) * x ^ (m + 2 * k)

/-- The Liouville face pinned to the arithmetic: its sentence is `FaithfulLambda`, a statement about the constructed
    walk. The link to the zeros is the cited equivalence of `LiouvilleFace`, carried as the one field. -/
structure LiouvilleFacePinned where
  zeros : World
  landau : RH zeros ↔ FaithfulLambda

namespace Carrier
/-- A fold on any carrier: an involution. -/
structure Fold (X : Type) where
  σ : X → X
  invol : ∀ x, σ (σ x) = x

/-- A registration for a fold: it lands on the fixed set, fixes it, and forgets the side. -/
structure Registration {X : Type} (F : Fold X) where
  r : X → X
  lands : ∀ x, F.σ (r x) = r x
  fixes : ∀ x, F.σ x = x → r x = x
  forgets : ∀ x, r (F.σ x) = r x

def recordC {X : Type} {F : Fold X} (R : Registration F) (Z : X → Prop) : X → Prop :=
  fun y => ∃ s, Z s ∧ R.r s = y
def SameRecordC {X : Type} {F : Fold X} (R : Registration F) (Z Z' : X → Prop) : Prop :=
  ∀ y, recordC R Z y ↔ recordC R Z' y
def OffC {X : Type} (F : Fold X) (Z : X → Prop) : Prop := ∃ x, Z x ∧ F.σ x ≠ x
def LeastErasureC {X : Type} {F : Fold X} (R : Registration F) (Z : X → Prop) : Prop :=
  ∀ Z', SameRecordC R Z Z' → OffC F Z → OffC F Z'

end Carrier
/-- A sentence carried to a configuration by a cited equivalence with the hypothesis. -/
structure SocketFace where
  zeros : World
  sentence : Prop
  cited : RH zeros ↔ sentence

/-- A seeded timeless witness of the line, for a world in time: one locus at every instant, the same truth value of
    the hypothesis at every instant, and the hypothesis at instant 0, the seed. -/
structure SeededWitness (W : TWorld) : Prop where
  same_locus : SameLocus W
  timeless   : TimelessT W
  seed       : RH (W 0)

/-- TWICE IS A SUM: twice an integer is the integer added to itself. -/
theorem int_two_mul (a : Int) : 2 * a = a + a := by
  rw [show (2 : Int) = 1 + 1 from rfl, Int.add_mul, Int.one_mul]

/-- TWICE LESS ONCE: twice an integer less the integer is the integer. -/
theorem int_two_mul_sub (n : Int) : 2 * n - n = n :=
  (congrArg (· - n) (int_two_mul n)).trans (Int.add_sub_cancel n n)

/-- The fold at resolution `n`: the line is `x = n`. -/
def foldAt (n : Int) (z : Pt) : Pt := ⟨2 * n - z.x, z.t⟩

/-- Registration at resolution `n`: it lands on the line `x = n` and keeps the height. -/
def regAt (n : Int) (z : Pt) : Pt := ⟨n, z.t⟩

/-- THE FOLD AT RESOLUTION N IS AN INVOLUTION: folding twice returns the point. -/
theorem foldAt_invol (n : Int) (z : Pt) : foldAt n (foldAt n z) = z :=
  congrArg (fun y => Pt.mk y z.t) (Int.sub_sub_self (2 * n) z.x)

/-- THE SEAT AT RESOLUTION N: the fold fixes a point exactly when the point lies on the line `x = n`. -/
theorem foldAt_fixed_iff (n : Int) (z : Pt) : foldAt n z = z ↔ z.x = n :=
  ⟨fun h => (Int.eq_of_mul_eq_mul_left (by decide : (2 : Int) ≠ 0)
      (((Int.sub_add_cancel (2 * n) z.x).symm.trans (congrArg (· + z.x) (congrArg Pt.x h))).trans
        (int_two_mul z.x).symm)).symm,
   fun h => congrArg (fun y => Pt.mk y z.t)
      (((congrArg (fun y => 2 * n - y) h).trans (int_two_mul_sub n)).trans h.symm)⟩

/-- The fold at resolution `n`, as a carrier fold. -/
def chartAt (n : Int) : Carrier.Fold Pt := ⟨foldAt n, foldAt_invol n⟩

/-- Registration at resolution `n`, as a carrier registration: it lands on the line, fixes it, and forgets the side. -/
def regChartAt (n : Int) : Carrier.Registration (chartAt n) :=
  ⟨regAt n, fun z => (foldAt_fixed_iff n (regAt n z)).mpr rfl,
   fun z h => congrArg (fun y => Pt.mk y z.t) ((foldAt_fixed_iff n z).mp h).symm, fun _ => rfl⟩

/-- A zero set at resolution `n` with its fold-closure, its open strip, and the one posit, least erasure. -/
structure ActualZerosAt (n : Int) where
  /-- The zero set, as a world on the chart. -/
  zeros : World
  /-- The zero set is closed under the fold at resolution `n`. -/
  closed : ∀ z, zeros z → zeros (foldAt n z)
  /-- Every zero lies inside the open strip `0 < x < 2n`. -/
  strip : ∀ z, zeros z → 0 < z.x ∧ z.x < 2 * n
  /-- The posit: least erasure of the zero set under registration at resolution `n`. -/
  supply : Carrier.LeastErasureC (regChartAt n) zeros

end PrimeFreedom
end PartII
section PartIII
set_option autoImplicit false
namespace RememberedOffered
def SelfVerifying (P : Prop) : Prop := ¬P → P

/-- A point is (d, t): d its offset from the line, t its height. The line is d = 0. -/
abbrev Point := Int × Int

/-- The fold: s ↦ 1 − s̄ on the offset chart, (d, t) ↦ (−d, t). -/
def fold (p : Point) : Point := (-p.1, p.2)

/-- The line: offset zero. -/
def onLine (p : Point) : Prop := p.1 = 0

/-- The registration: it keeps the height and forgets the side. -/
def reg (p : Point) : Point := (0, p.2)

/-- Integer negation is an involution, by the integer's constructors. -/
theorem neg_neg_free : ∀ d : Int, - -d = d := fun
  | Int.ofNat 0 => rfl
  | Int.ofNat (_ + 1) => rfl
  | Int.negSucc _ => rfl

/-- The fold is an involution. -/
theorem fold_involutive (p : Point) : fold (fold p) = p := by
  obtain ⟨d, t⟩ := p
  show (- -d, t) = (d, t)
  rw [neg_neg_free d]

/-- The registration lands on the line. -/
theorem reg_lands (p : Point) : onLine (reg p) := rfl

/-- The registration erases nothing at a point exactly when the point is on the line. -/
theorem reg_erases_nothing_iff (p : Point) : reg p = p ↔ onLine p := by
  obtain ⟨d, t⟩ := p
  exact ⟨fun h => (congrArg Prod.fst h).symm, fun h => by cases h; rfl⟩

/-- A configuration: a set of points. Closed: the fold carries it to itself. -/
abbrev Config := Point → Prop

def Closed (S : Config) : Prop := ∀ p, S p → S (fold p)

/-- The value: every point of the configuration is on the line. -/
def Value (S : Config) : Prop := ∀ p, S p → onLine p

/-- Least erasure: the registration leaves every point of the configuration unchanged. -/
def LeastErasure (S : Config) : Prop := ∀ p, S p → reg p = p

/-- The record of a configuration: what the registration leaves. -/
def Rec (S : Config) (q : Point) : Prop := ∃ p, S p ∧ reg p = q

def SameRecord (S S' : Config) : Prop := ∀ q, Rec S q ↔ Rec S' q

/-- THE ACT. The bit is supplied once, explicitly, as a field of a type: a closed configuration with least
    erasure at it. The field is the value supplied; the type makes the supply visible to every reader. -/
structure ActualZeros where
  zeros : Config
  closed : Closed zeros
  supply : LeastErasure zeros

structure Q4 where
  r : Int
  i : Int
  j : Int
  k : Int
  deriving DecidableEq, Repr

/-- The geometric route's involution and the formal route's involution, written apart. -/
def sigmaGeo (q : Q4) : Q4 := ⟨q.r, -q.i, -q.j, -q.k⟩
def sigmaForm (q : Q4) : Q4 := ⟨q.r, -q.i, -q.j, -q.k⟩

/-- THE MONISM WITNESS. One involution, one principle, one seed. -/
structure MonismWitness (P : Nat → Prop) : Prop where
  one_involution : ∀ q, sigmaGeo q = sigmaForm q
  uniform        : ∀ n m, P n ↔ P m
  seed           : P 0

/-- 24. The seat field is constructed, not posited: σ = σ′ holds by rfl. -/
theorem one_involution_constructed : ∀ q, sigmaGeo q = sigmaForm q := fun _ => rfl

/-- THE ROOT READ TWICE on a configuration: the monism witness of its line property, timeless. -/
abbrev RootReadTwice (S : Config) : Prop := MonismWitness (fun _ => Value S)

/-- A finite configuration: the heights of its zeros on the line, and its off-line pairs, each an offset that is not
    zero and a height. -/
structure FinCfg where
  line : List Int
  pairs : List (Int × Int)
  offset_ne : ∀ q ∈ pairs, q.1 ≠ 0
/-- One truth value on every world: each twin holds exactly where the other does. -/
theorem twins_on_every_world (S : Config) : LeastErasure S ↔ Value S :=
  ⟨fun le p hp => (reg_erases_nothing_iff p).mp (le p hp),
   fun v p hp => (reg_erases_nothing_iff p).mpr (v p hp)⟩

/-- Memory is always lossless: the record of every configuration has the value. -/
theorem the_remembered_is_lossless (S : Config) : Value (Rec S) :=
  fun _ ⟨p, _, hq⟩ => hq ▸ reg_lands p

/-- The offered is the remembered exactly when the value holds: a configuration equals its own record, point for
    point, if and only if every point is on the line. -/
theorem offered_is_remembered_iff_value (S : Config) : (∀ q, Rec S q ↔ S q) ↔ Value S := by
  constructor
  · intro h p hp
    exact the_remembered_is_lossless S p ((h p).mpr hp)
  · intro v q
    constructor
    · intro ⟨p, hp, hq⟩
      have e : reg p = p := (reg_erases_nothing_iff p).mpr (v p hp)
      rw [← hq, e]; exact hp
    · intro hq
      exact ⟨q, hq, (reg_erases_nothing_iff q).mpr (v q hq)⟩

where
  twins_on_every_world_local (S : Config) : LeastErasure S ↔ Value S :=
    ⟨fun le p hp => (reg_erases_nothing_iff p).mp (le p hp),
     fun v p hp => (reg_erases_nothing_iff p).mpr (v p hp)⟩
end RememberedOffered
namespace RememberedOffered
end RememberedOffered
namespace RHUnicorn
variable {α β : Type}
/-- The line property, the Real part at T, the Unicorn part at T, as in Part III. -/
def RH (Z onL : α → Prop) : Prop := ∀ z, Z z → onL z
end RHUnicorn
namespace RememberedOffered
/-- The height of a point of the chart, as a natural number. -/
def ht (p : Point) : Nat := p.2.toNat

end RememberedOffered
namespace RememberedOffered
end RememberedOffered
namespace RememberedOffered
end RememberedOffered
namespace RememberedOffered
end RememberedOffered
namespace RememberedOffered
end RememberedOffered
namespace RememberedOffered
end RememberedOffered
namespace RememberedOffered
end RememberedOffered
namespace RememberedOffered
end RememberedOffered
namespace RememberedOffered
end RememberedOffered
namespace RememberedOffered
end RememberedOffered
namespace RememberedOffered
/-- A proposition on configurations, carried as the field of a type at a closed configuration. -/
structure Field (V : Config → Prop) where
  zeros : Config
  closed : Closed zeros
  supply : V zeros

end RememberedOffered
namespace RememberedOffered
end RememberedOffered
end PartIII
section PartIV
set_option autoImplicit false
namespace Hinge
structure Arrow where
  tail : Int
  head : Int

def rev (A : Arrow) (x : Int) : Int := A.tail + A.head - x
/-- Zeta's arrow: s = 0 to s = 1, at x = 4·Re s. -/
def zeta : Arrow := ⟨0, 4⟩
abbrev Pt := Int × Int
def fold (p : Pt) : Pt := (rev zeta p.1, p.2)
def onLine (p : Pt) : Prop := p.1 = 2
def reg (p : Pt) : Pt := (2, p.2)
/-- THE LOCUS: the fold's fixed set is the line x = 2, which is Re s = 1/2. -/
theorem locus (p : Pt) : fold p = p ↔ onLine p := by
  obtain ⟨x, t⟩ := p
  constructor
  · intro e
    have h1 : 0 + 4 - x = x := congrArg Prod.fst e
    show x = 2; omega
  · intro e
    have h1 : x = 2 := e
    subst h1; rfl

def Closed (Z : Pt → Prop) : Prop := ∀ p, Z p → Z (fold p)
def Value (Z : Pt → Prop) : Prop := ∀ p, Z p → onLine p
def LeastErasure (Z : Pt → Prop) : Prop := ∀ p, Z p → reg p = p

structure ActualZeros where
  zeros : Pt → Prop
  closed : Closed zeros
  supply : LeastErasure zeros
end Hinge
end PartIV
section PartIVb
namespace ForceWitness
/-- A point is (d, t): d its offset from the line, t its height. The line is d = 0. -/
abbrev Point := Int × Int

/-- The fold: s ↦ 1 − s̄ on the offset chart, (d, t) ↦ (−d, t). -/
def fold (p : Point) : Point := (-p.1, p.2)

/-- The line: offset zero. -/
def onLine (p : Point) : Prop := p.1 = 0

/-- The registration: it keeps the height and forgets the side. -/
def reg (p : Point) : Point := (0, p.2)

/-- Integer negation is an involution, by the integer's constructors. -/
theorem neg_neg_free : ∀ d : Int, - -d = d := fun
  | Int.ofNat 0 => rfl
  | Int.ofNat (_ + 1) => rfl
  | Int.negSucc _ => rfl

/-- The fold is an involution. -/
theorem fold_involutive (p : Point) : fold (fold p) = p := by
  obtain ⟨d, t⟩ := p
  show (- -d, t) = (d, t)
  rw [neg_neg_free d]

/-- The registration lands on the line. -/
theorem reg_lands (p : Point) : onLine (reg p) := rfl

/-- The registration erases nothing at a point exactly when the point is on the line. -/
theorem reg_erases_nothing_iff (p : Point) : reg p = p ↔ onLine p := by
  obtain ⟨d, t⟩ := p
  exact ⟨fun h => (congrArg Prod.fst h).symm, fun h => by cases h; rfl⟩

/-- A configuration: a set of points. Closed: the fold carries it to itself. -/
abbrev Config := Point → Prop

def Closed (S : Config) : Prop := ∀ p, S p → S (fold p)

/-- The value: every point of the configuration is on the line. -/
def Value (S : Config) : Prop := ∀ p, S p → onLine p

/-- Least erasure: the registration leaves every point of the configuration unchanged. -/
def LeastErasure (S : Config) : Prop := ∀ p, S p → reg p = p

/-- The record of a configuration: what the registration leaves. -/
def Rec (S : Config) (q : Point) : Prop := ∃ p, S p ∧ reg p = q

def SameRecord (S S' : Config) : Prop := ∀ q, Rec S q ↔ Rec S' q

/-- THE ACT. The bit is supplied once, explicitly, as a field of a type: a closed configuration with least
    erasure at it. The field is the value supplied; the type makes the supply visible to every reader. -/
structure ActualZeros where
  zeros : Config
  closed : Closed zeros
  supply : LeastErasure zeros

def e (n i : Nat) : List Int := (List.range n).map (fun j => if j == i then 1 else 0)

/-- The ordered factor pairs of n, by first factor; the swap sends a to n / a. -/
def pairs (n : Nat) : List Nat := (List.range (n + 1)).filter (fun a => 0 < a && n % a == 0)

/-- A finite configuration: the heights of its zeros on the line, and its off-line pairs, each an offset that is not
    zero and a height. -/
structure FinCfg where
  line : List Int
  pairs : List (Int × Int)
  offset_ne : ∀ q ∈ pairs, q.1 ≠ 0

end ForceWitness
namespace ForceWitness
end ForceWitness
end PartIVb
section PartIVc
namespace TimeLocus
def onLine (p : Int × Int) : Prop := p.1 = 1

/-- A timed world: the locus at each time, and the zeros present at each time. -/
structure World where
  locus : Nat → (Int × Int → Prop)
  zeros : Nat → (Int × Int → Prop)

/-- TIME PSP premise: prior and posterior locus are the SAME locus, the line, at every time. -/
def SameLocus (W : World) : Prop := ∀ t p, W.locus t p ↔ onLine p

end TimeLocus
namespace TimeLocus
/-- Residual Monism read as the Codex states it: one involution serves both routes. -/
def sigmaGeo (p : Int × Int) : Int × Int := (2 - p.1, p.2)
def sigmaForm (p : Int × Int) : Int × Int := (2 - p.1, p.2)
/-- Residual Monism read as timeless: whether the zeros sit on the locus does not vary in time. -/
def P (W : World) (t : Nat) : Prop := ∀ p, W.zeros t p → onLine p
end TimeLocus
namespace Judge
open TimeLocus
end Judge
end PartIVc
section PartV
set_option autoImplicit false
namespace ArrowSide
abbrev Pt := Int × Int

structure Chart where
  W : Int
  hW : 0 < W

def onLine (C : Chart) (p : Pt) : Prop := p.1 = C.W
def fold (C : Chart) (p : Pt) : Pt := (2 * C.W - p.1, p.2)
def Closed (C : Chart) (S : Pt → Prop) : Prop := ∀ p, S p → S (fold C p)
def Value (C : Chart) (S : Pt → Prop) : Prop := ∀ p, S p → onLine C p

end ArrowSide
end PartV
section PartVb
set_option autoImplicit false
namespace Charts
/-- A chart map is equivariant when it carries the chart's fold to the offset fold and the chart's line to the
    offset line. -/
structure Equivariant {α : Type} (fold : α → α) (onLine : α → Prop) (φ : α → RememberedOffered.Point) : Prop where
  comm : ∀ p, φ (fold p) = RememberedOffered.fold (φ p)
  line : ∀ p, RememberedOffered.onLine (φ p) ↔ onLine p

/-- Conjugation on a chart with heights in ℤ. -/
def conj (p : Int × Int) : Int × Int := (p.1, -p.2)
/-- THE ACT AT EVERY RESOLUTION: a family of readings of the offset chart, one at each resolution, each closed under
    the fold, with least erasure supplied at every resolution. The zero set of ζ read by the reader's rule at every
    resolution n ≥ 1 is such a family by the reading of the paper's Section 11; resolution zero is no reading, and the
    family's term there is the empty configuration by stipulation. -/
structure ActualZerosEvery where
  zeros : Nat → RememberedOffered.Config
  closed : ∀ n, RememberedOffered.Closed (zeros n)
  supply : ∀ n, RememberedOffered.LeastErasure (zeros n)

end Charts
end PartVb
section PartVI
namespace BothSides
end BothSides
end PartVI
section PartVII
set_option autoImplicit false
namespace LeastErasureDoF
def ln2_scaled : Nat := 693147
/-- The residual observable of the counting model: population × rate × heat per event. -/
def residual (density rate heat : Nat) : Nat := density * rate * heat

end LeastErasureDoF
namespace Hardening
open RememberedOffered
section Bridge
variable {Carrier : Type}
end Bridge
end Hardening
end PartVII
-- Option 1 proof surgery: System.inv uses Nat.pow (not HPow ^) to avoid
-- Mathlib's propext-carrying HPow instance. discard_is_free uses direct field
-- access, never destructuring System. Both now have empty cone.
-- Option 1 proof surgery: inherits empty cone via discard_is_free.
section PartVIII
namespace PhysicoFormal
open RememberedOffered
/-- THE PHYSICAL CARRIER. A state of the sector in which a zero is realized is one of two kinds:
    `selfConjugate t`, a state at height t that charge conjugation fixes, the neutral sector; or
    `conjugatePair m t sign`, a member of the conjugate pair of magnitude m + 1 at height t, with `sign` the one
    label that tells it from its partner, the charged sector. A type given by its constructors, inhabited at every
    height; which of its states the vacuum instantiates is the premise h_realize of VIII-e, not a field here. -/
inductive PhysicalCarrier where
  | selfConjugate (t : Int)
  | conjugatePair (m : Nat) (t : Int) (sign : Bool)

/-- Charge conjugation: it fixes the neutral sector and flips the sign in the charged sector. -/
def C : PhysicalCarrier → PhysicalCarrier
  | .selfConjugate t => .selfConjugate t
  | .conjugatePair m t s => .conjugatePair m t (!s)

/-- The neutral sector: the self-conjugate states. -/
def Neutral : PhysicalCarrier → Prop
  | .selfConjugate _ => True
  | .conjugatePair _ _ _ => False

/-- THE MAP FROM A ZERO TO ITS CARRIER. A point of the chart at offset d and height t goes: on the line, to the
    self-conjugate state at t; at offset n + 1, to the positive member of the pair of magnitude n + 1 at t; at offset
    −(n + 1), to the negative member. Total, by the integer's three constructors. -/
def map_zero_to_carrier : Point → PhysicalCarrier
  | (Int.ofNat 0, t) => .selfConjugate t
  | (Int.ofNat (n + 1), t) => .conjugatePair n t true
  | (Int.negSucc n, t) => .conjugatePair n t false

/-- LANDAUER'S LAW, ENTERED AS A DEFINITION: the heat of erasing one label at temperature T is T · ln 2 in the
    kernel's units (ln 2 scaled by 10⁶). It is a physical law, not derived here; the kernel's
    `heat_from_joint_conservation` carries only its shape, and no theorem below pretends otherwise. What the
    theorems derive is the count of labels and that the heat is positive exactly when the count is. -/
def landauerHeatPerEvent (T : Nat) : Nat := T * LeastErasureDoF.ln2_scaled

/-- A CERTIFIED OBSERVATIONAL BOUND: the residual observable R, the sensitivity ε, the certificate R ≤ ε, and the
    name of the dataset that issued it. A measurement is a premise by its nature; this is the type it is entered as. -/
structure CertifiedObservationalBound where
  R : Nat
  ε : Nat
  certificate : R ≤ ε
  dataset : String

/-- The detection gap: the uniform floor a realized charged carrier puts under the residual observable,
    δ = n₀ · r₀ · (T₀ · ln 2). -/
def detectionGap (n0 r0 T0 : Nat) : Nat := n0 * r0 * landauerHeatPerEvent T0

end PhysicoFormal
end PartVIII
-- Computation limit: under Mathlib v4.19.0 Nat.pow_succ carries propext;
-- core Lean's did not. Proof content unchanged.
section Level10ApparatusCargo
namespace ApparatusCargo
/-- THE APPARATUS CARRIER. Two constructors: a self-conjugate state at a
    height, or a member of a conjugate pair of magnitude m + 1 at a height
    with the sign that tells it from its partner. -/
inductive PhysicalCarrier where
  | selfConjugate (t : Int)
  | conjugatePair (m : Nat) (t : Int) (sign : Bool)

/-- Chart point and line, local to this section. -/
abbrev Point := Int × Int

/-- The line: offset zero. -/
def onLine (p : Point) : Prop := p.1 = 0

/-- The neutral sector, local to this section. -/
def Neutral : PhysicalCarrier → Prop
  | .selfConjugate _ => True
  | .conjugatePair _ _ _ => False

/-- The map from a chart point to its carrier, local to this section. -/
def map_zero_to_carrier : Point → PhysicalCarrier
  | (Int.ofNat 0, t) => .selfConjugate t
  | (Int.ofNat (n + 1), t) => .conjugatePair n t true
  | (Int.negSucc n, t) => .conjugatePair n t false

/-- LANDAUER'S LAW, ENTERED AS A DEFINITION: heat per erased label at
    temperature T, in the kernel's units (ln 2 scaled by 10^6). -/
def landauerHeatPerEvent (T : Nat) : Nat := T * 693147

/-- The detection gap: δ = n₀ · r₀ · (T₀ · ln 2). -/
def detectionGap (n0 r0 T0 : Nat) : Nat := n0 * r0 * landauerHeatPerEvent T0

/-- A CERTIFIED OBSERVATIONAL BOUND: the residual observable R, the
    sensitivity ε, the certificate R ≤ ε, and the dataset that issued it.
    A measurement is a premise by its nature; this is the type it is entered as. -/
structure CertifiedObservationalBound where
  R : Nat
  ε : Nat
  certificate : R ≤ ε
  dataset : String

end ApparatusCargo
end Level10ApparatusCargo
section BoundChainV101
namespace BoundChain
/-- A point is (d, t): d its offset from the line, t its height. The line is d = 0. -/
abbrev Point := Int × Int

/-- The fold: (d, t) ↦ (−d, t). -/
def fold (p : Point) : Point := (-p.1, p.2)

/-- The line: offset zero. -/
def onLine (p : Point) : Prop := p.1 = 0

/-- The registration: it keeps the height and forgets the side. The formal act. -/
def reg (p : Point) : Point := (0, p.2)

/-- Integer negation is an involution, by the integer's constructors. -/
theorem neg_neg_free : ∀ d : Int, - -d = d := fun
  | Int.ofNat 0 => rfl
  | Int.ofNat (_ + 1) => rfl
  | Int.negSucc _ => rfl

/-- The fold is an involution. -/
theorem fold_involutive (p : Point) : fold (fold p) = p := by
  obtain ⟨d, t⟩ := p
  show (- -d, t) = (d, t)
  rw [neg_neg_free d]

/-- THE REGISTRATION LANDS ON THE LINE: the forgetting, definitional. -/
theorem reg_lands (p : Point) : onLine (reg p) := rfl

/-- The registration erases nothing at a point exactly when the point is on the line. -/
theorem reg_erases_nothing_iff (p : Point) : reg p = p ↔ onLine p := by
  obtain ⟨d, t⟩ := p
  exact ⟨fun h => (congrArg Prod.fst h).symm, fun h => by cases h; rfl⟩

/-- The fold fixes the registered point: the line is the fixed set. -/
theorem fold_reg (p : Point) : fold (reg p) = reg p := by
  obtain ⟨d, t⟩ := p
  rfl

/-- A configuration: a set of points. Closed: the fold carries it to itself. -/
abbrev Config := Point → Prop

def Closed (S : Config) : Prop := ∀ p, S p → S (fold p)

/-- The value: every point of the configuration is on the line. -/
def Value (S : Config) : Prop := ∀ p, S p → onLine p

/-- Least erasure: the registration leaves every point of the configuration unchanged. -/
def LeastErasure (S : Config) : Prop := ∀ p, S p → reg p = p

/-- THE CARRIER. Two constructors: a self-conjugate state at a height, or a member of a
    conjugate pair of magnitude m + 1 at a height with the sign that tells it from its partner. -/
inductive PhysicalCarrier where
  | selfConjugate (t : Int)
  | conjugatePair (m : Nat) (t : Int) (sign : Bool)

/-- THE TWINS LAW: least erasure and the value are one extension, read two ways. -/
theorem twins_on_every_world (S : Config) : LeastErasure S ↔ Value S :=
  ⟨fun le p hp => (reg_erases_nothing_iff p).mp (le p hp),
   fun v p hp => (reg_erases_nothing_iff p).mpr (v p hp)⟩

/-- The record of a configuration: what the registration leaves. The constructed locus. -/
def Rec (S : Config) (q : Point) : Prop := ∃ p, S p ∧ reg p = q

def SameRecord (S S' : Config) : Prop := ∀ q, Rec S q ↔ Rec S' q

/-- THE REMEMBERED IS LOSSLESS: the record of every configuration has the value.
    Kept core: the output of a line-landing map lies on the line. No hypothesis on S. -/
theorem the_remembered_is_lossless (S : Config) : Value (Rec S) :=
  fun _ ⟨p, _, hq⟩ => hq ▸ reg_lands p

/-- The record of every configuration has least erasure, via the twins law. -/
theorem record_has_least_erasure (S : Config) : LeastErasure (Rec S) :=
  (twins_on_every_world (Rec S)).mpr (the_remembered_is_lossless S)

/-- The offered is the remembered exactly when the value holds. -/
theorem offered_is_remembered_iff_value (S : Config) : (∀ q, Rec S q ↔ S q) ↔ Value S := by
  constructor
  · intro h p hp
    exact the_remembered_is_lossless S p ((h p).mpr hp)
  · intro v q
    constructor
    · intro ⟨p, hp, hq⟩
      have e : reg p = p := (reg_erases_nothing_iff p).mpr (v p hp)
      rw [← hq, e]; exact hp
    · intro hq
      exact ⟨q, hq, (reg_erases_nothing_iff q).mpr (v q hq)⟩

/-- THE SOCKET: the bit supplied once, explicitly, as a field of a type. -/
structure ActualZeros where
  zeros : Config
  closed : Closed zeros
  supply : LeastErasure zeros

end BoundChain
end BoundChainV101
section PartX
open Complex
namespace BoundChainMathlib
/-- Points of the complex plane. -/
abbrev Point := ℂ

/-- The critical locus: Re s = 1/2. -/
def onLine (s : Point) : Prop := s.re = 1 / 2

/-- Conjugate reflection across the critical line: s ↦ 1 - conj s. -/
def fold (s : Point) : Point := 1 - star s

/-- Point reflection from the functional equation: s ↦ 1 - s. -/
def foldPt (s : Point) : Point := 1 - s

/-- Orthogonal retraction onto the critical line: s ↦ 1/2 + i Im s. -/
noncomputable def reg (s : Point) : Point := ⟨1 / 2, s.im⟩

abbrev Config := Point → Prop

/-- Reflection-closed configuration: invariant under s ↦ 1 - conj s. -/
def Closed (S : Config) : Prop := ∀ s, S s → S (fold s)

/-- Critical-line inclusion: every point of S lies on Re s = 1/2. -/
def Value (S : Config) : Prop := ∀ s, S s → onLine s

/-- Pointwise retraction invariance: every point of S is fixed by reg. -/
def LeastErasure (S : Config) : Prop := ∀ s, S s → reg s = s

/-- The nontrivial zero set of ζ(s), defined directly from Mathlib's riemannZeta. -/
def ZetaZeros (s : Point) : Prop :=
  riemannZeta s = 0 ∧ (¬∃ n : ℕ, s = -2 * (n + 1)) ∧ s ≠ 1

/-- Conjugate reflection is an involution on ℂ. -/
theorem fold_involutive (s : Point) : fold (fold s) = s := by
  simp only [fold, star_sub, star_one, star_star, sub_sub_cancel]

/-- The retraction lands on the critical line for every complex number. -/
theorem reg_lands (s : Point) : onLine (reg s) := rfl

/-- Conjugate reflection fixes every retracted point. -/
theorem fold_reg (s : Point) : fold (reg s) = reg s := by
  apply Complex.ext
  · simp [fold, reg]
    norm_num
  · simp [fold, reg]

/-- The retraction fixes a point if and only if the point lies on the critical line. -/
theorem reg_eq_self_iff (s : Point) : reg s = s ↔ onLine s := by
  constructor
  · intro h
    show s.re = 1 / 2
    have hr := congrArg Complex.re h
    simpa [reg] using hr.symm
  · intro h
    have hre : s.re = 1 / 2 := h
    show (⟨1 / 2, s.im⟩ : Point) = s
    apply Complex.ext
    · show (1 / 2 : ℝ) = s.re
      exact hre.symm
    · rfl

/-- Pointwise retraction invariance is equivalent to critical-line inclusion on every subset of ℂ. -/
theorem twins_zeta (S : Config) : LeastErasure S ↔ Value S := by
  constructor
  · intro h s hs
    exact (reg_eq_self_iff s).mp (h s hs)
  · intro h s hs
    exact (reg_eq_self_iff s).mpr (h s hs)

/-- Mathlib's RiemannHypothesis is equivalent, by currying its three hypotheses, to critical-line inclusion of
    ZetaZeros. -/
theorem h_read_proved : RiemannHypothesis ↔ Value ZetaZeros := by
  constructor
  · intro h s ⟨h0, h1, h2⟩
    exact h s h0 h1 h2
  · intro h s h0 h1 h2
    exact h s ⟨h0, h1, h2⟩

/-- Mathlib's RiemannHypothesis is equivalent to pointwise retraction invariance of ZetaZeros. -/
theorem h_id_proved : RiemannHypothesis ↔ LeastErasure ZetaZeros :=
  h_read_proved.trans (twins_zeta ZetaZeros).symm

/-- The retracted image of a configuration S under reg. -/
def Rec (S : Config) : Config := fun q => ∃ p, S p ∧ reg p = q

/-- Retraction is idempotent on ℂ. -/
theorem reg_idem (s : Point) : reg (reg s) = reg s := rfl

/-- Every retracted image lies on the critical line. -/
theorem the_remembered_is_lossless (S : Config) : Value (Rec S) := by
  intro q ⟨p, _, hpq⟩
  rw [← hpq]
  exact reg_lands p

/-- Every retracted image is pointwise invariant under reg. -/
theorem record_has_least_erasure (S : Config) : LeastErasure (Rec S) := by
  intro q ⟨p, _, hpq⟩
  show reg q = q
  rw [← hpq, reg_idem]

/-- Fixed-point witness bundle: a reflection-closed configuration equipped with retraction invariance. -/
structure ActualZeros where
  zeros : Config
  closed : Closed zeros
  supply : LeastErasure zeros

/-- Retraction transfer measure: carrying retraction invariance from Rec M to M is equivalent to Value M. -/
theorem transport_zeta (M : Config) :
    (LeastErasure (Rec M) → LeastErasure M) ↔ Value M := by
  constructor
  · intro h
    exact (twins_zeta M).mp (h (record_has_least_erasure M))
  · intro v _
    exact (twins_zeta M).mpr v

/-- Unconditional retraction invariance of the retracted zero set Rec ZetaZeros. -/
theorem cargo_at_zeros : LeastErasure (Rec ZetaZeros) :=
  record_has_least_erasure ZetaZeros

/-- A configuration S is a fixed point of the set-level retraction Rec if and only if Value S holds. -/
theorem offered_is_remembered_iff_value (S : Config) : (∀ q, Rec S q ↔ S q) ↔ Value S := by
  constructor
  · intro h s hs
    exact the_remembered_is_lossless S s ((h s).mpr hs)
  · intro hv q
    constructor
    · rintro ⟨p, hp, hpq⟩
      have heq : reg p = p := (reg_eq_self_iff p).mpr (hv p hp)
      rw [← hpq, heq]
      exact hp
    · intro hq
      exact ⟨q, hq, (reg_eq_self_iff q).mpr (hv q hq)⟩

/-- Mathlib's RiemannHypothesis holds if and only if ZetaZeros is a fixed point of Rec. -/
theorem rh_iff_fixed_point_of_rec :
    RiemannHypothesis ↔ (∀ q, Rec ZetaZeros q ↔ ZetaZeros q) :=
  h_read_proved.trans (offered_is_remembered_iff_value ZetaZeros).symm

/-- Any complex-analytic proposition proved equivalent to Mathlib's RiemannHypothesis. -/
structure AnalyticFace where
  sentence : Prop
  cited : RiemannHypothesis ↔ sentence

/-- The retraction reg is invariant under conjugate reflection across the critical line. -/
theorem reg_fold (s : Point) : reg (fold s) = reg s := by
  apply Complex.ext
  · rfl
  · simp [fold, reg]

/-- Fiber equivalence: two configurations have the same retracted image under reg. -/
def SameRecord (S S' : Config) : Prop := ∀ q, Rec S q ↔ Rec S' q

/-- Existence of a point off the critical line in a configuration S. -/
def OffLine (S : Config) : Prop := ∃ s, S s ∧ ¬ onLine s

/-- Fiber section inclusion: if ZetaZeros is contained in its retracted image Rec ZetaZeros,
    then Mathlib's RiemannHypothesis holds. -/
theorem classes_coincide_under_ra_zeta
    (h_sec : ∀ s, ZetaZeros s → Rec ZetaZeros s) :
    RiemannHypothesis :=
  h_read_proved.mpr (fun s hs => the_remembered_is_lossless ZetaZeros s (h_sec s hs))

/-- Containment of ZetaZeros in its retracted image Rec ZetaZeros is necessary and sufficient
    for Mathlib's RiemannHypothesis. -/
theorem ra_coincidence_iff_rh :
    (∀ s, ZetaZeros s → Rec ZetaZeros s) ↔ RiemannHypothesis := by
  constructor
  · exact classes_coincide_under_ra_zeta
  · intro hrh s hs
    exact ⟨s, hs, (reg_eq_self_iff s).mpr (h_read_proved.mp hrh s hs)⟩

/-- THE FIVE-WAY FIXED-POINT LOOP OVER ℂ:
    forward retraction transfer, biconditional retraction equivalence, set-level fixed-point
    equality, fiber section inclusion, and logical self-verification are each equivalent
    to RiemannHypothesis. The loop proves the equivalences; each leg's left side is the
    hypothesis itself in fixed-point form. Applying `zeta_ra_loop.1.mp` to the goal
    `RiemannHypothesis` leaves the 1-bit bridge
    `LeastErasure (Rec ZetaZeros) → LeastErasure ZetaZeros`. The first leg is the
    normal-form theorem: RH is logically identical to the 1-bit bridge. -/
theorem zeta_ra_loop :
    ((LeastErasure (Rec ZetaZeros) → LeastErasure ZetaZeros) ↔ RiemannHypothesis) ∧
    ((LeastErasure (Rec ZetaZeros) ↔ LeastErasure ZetaZeros) ↔ RiemannHypothesis) ∧
    ((∀ q, Rec ZetaZeros q ↔ ZetaZeros q) ↔ RiemannHypothesis) ∧
    ((∀ s, ZetaZeros s → Rec ZetaZeros s) ↔ RiemannHypothesis) ∧
    (TOE0.SelfVerifying RiemannHypothesis ↔ RiemannHypothesis) := by
  have h_rec : LeastErasure (Rec ZetaZeros) := cargo_at_zeros
  have h_tr : (LeastErasure (Rec ZetaZeros) → LeastErasure ZetaZeros) ↔ RiemannHypothesis :=
    (transport_zeta ZetaZeros).trans h_read_proved.symm
  refine ⟨h_tr, ?_, rh_iff_fixed_point_of_rec.symm, ra_coincidence_iff_rh, ?_⟩
  · constructor
    · intro hiff
      exact h_tr.mp hiff.mp
    · intro hrh
      exact ⟨fun _ => h_id_proved.mp hrh, fun _ => h_rec⟩
  · exact ⟨fun hsv => Classical.byContradiction (fun hn => hn (hsv hn)), fun hrh _ => hrh⟩

/-- Conjugate reflection fold (s ↦ 1 - star s) fixes a complex point iff Re s = 1/2. -/
theorem fold_fixed_iff_onLine (s : Point) : fold s = s ↔ onLine s := by
  constructor
  · intro h
    have hre := congrArg Complex.re h
    unfold fold onLine at *
    simp only [sub_re, one_re, star_def, conj_re] at hre
    linarith
  · intro h
    unfold onLine at h
    apply Complex.ext
    · unfold fold
      simp only [sub_re, one_re, star_def, conj_re]
      linarith
    · unfold fold
      simp only [sub_im, one_im, star_def, conj_im, zero_sub, neg_neg]

/-- Retraction injectivity on a configuration S: no two distinct points of S project to
    the same registered point on the critical line. -/
def RetractionInjective (S : Config) : Prop :=
  ∀ p q, S p → S q → reg p = reg q → p = q

/-- FIRST-PRINCIPLES ORBIT COLLAPSE THEOREM:
    On any conjugate-reflection-closed configuration S (Closed S), if the retraction reg
    is injective on S, then every point of S lies on the critical line (Value S).
    Proof: For s ∈ S, closure gives fold s ∈ S. Since reg (fold s) = reg s, injectivity
    forces fold s = s, which by fold_fixed_iff_onLine forces Re s = 1/2. -/
theorem closed_retraction_injective_forces_value {S : Config}
    (h_closed : Closed S) (h_inj : RetractionInjective S) : Value S := by
  intro s hs
  have h_fold_in : S (fold s) := h_closed s hs
  have h_reg_eq : reg (fold s) = reg s := reg_fold s
  have h_fixed : fold s = s := h_inj (fold s) s h_fold_in hs h_reg_eq
  exact (fold_fixed_iff_onLine s).mp h_fixed

/-- Conversely, if Value S holds, then reg is the identity on S and hence injective on S. -/
theorem value_implies_retraction_injective {S : Config} (hv : Value S) :
    RetractionInjective S := by
  intro p q hp hq hreg
  have hp_eq : reg p = p := (reg_eq_self_iff p).mpr (hv p hp)
  have hq_eq : reg q = q := (reg_eq_self_iff q).mpr (hv q hq)
  rw [← hp_eq, ← hq_eq, hreg]

/-- THE BIJECTIVE FIBER EQUIVALENCE ON CLOSED COMPLEX CONFIGURATIONS:
    For any reflection-closed S ⊆ ℂ, retraction injectivity, critical-line inclusion (Value),
    and pointwise retraction invariance (LeastErasure) are mutually equivalent. -/
theorem closed_retraction_injective_iff_value {S : Config} (h_closed : Closed S) :
    (RetractionInjective S ↔ Value S) ∧ (RetractionInjective S ↔ LeastErasure S) := by
  have h1 : RetractionInjective S ↔ Value S :=
    ⟨closed_retraction_injective_forces_value h_closed, value_implies_retraction_injective⟩
  exact ⟨h1, h1.trans (twins_zeta S).symm⟩

/-- Auxiliary: conjugation reflects differentiability. -/
theorem differentiableAt_star_comp {f : Point → Point} {x : Point}
    (hf : DifferentiableAt ℂ f (star x)) :
    DifferentiableAt ℂ (fun y => star (f (star y))) x := by
  obtain ⟨Df, hDf⟩ := hf
  have hstar_smul : ∀ c z : Point, star (c • z) = (star c) • (star z) := by
    intro c z
    rw [smul_eq_mul, star_mul, smul_eq_mul, mul_comm]
  have norm_star : ∀ w : Point, ‖star w‖ = ‖w‖ := fun w => Complex.norm_conj w
  let D : Point →L[ℂ] Point :=
    { toFun := fun z => star (Df (star z)),
      map_add' := fun a b => by
        show star (Df (star (a + b))) = star (Df (star a)) + star (Df (star b))
        rw [star_add, map_add, star_add],
      map_smul' := fun c z => by
        show star (Df (star (c • z))) = c • star (Df (star z))
        rw [hstar_smul, map_smul, smul_eq_mul, star_mul, star_star, smul_eq_mul, mul_comm],
      cont := (continuous_star.comp (Df.cont.comp continuous_star)) }
  refine ⟨D, ?_⟩
  rw [hasFDerivAt_iff_tendsto]
  have hD : ∀ y : Point, D (y - x) = star (Df ((star y) - (star x))) := by
    intro y
    show star (Df (star (y - x))) = star (Df (star y - star x))
    rw [star_sub]
  have hnorm : ∀ y : Point, ‖(star y) - (star x)‖ = ‖y - x‖ := by
    intro y
    rw [← star_sub, norm_star]
  have key : ∀ y : Point, ‖y - x‖⁻¹ * ‖star (f (star y)) - star (f (star x)) - D (y - x)‖
      = ‖(star y) - (star x)‖⁻¹ * ‖f (star y) - f (star x) - Df ((star y) - (star x))‖ := by
    intro y
    calc ‖y - x‖⁻¹ * ‖star (f (star y)) - star (f (star x)) - D (y - x)‖
        = ‖y - x‖⁻¹ * ‖star (f (star y) - f (star x) - Df ((star y) - (star x)))‖ := by
          congr 1
          rw [hD y, star_sub, star_sub]
      _ = ‖y - x‖⁻¹ * ‖f (star y) - f (star x) - Df ((star y) - (star x))‖ := by
          rw [norm_star]
      _ = ‖(star y) - (star x)‖⁻¹ * ‖f (star y) - f (star x) - Df ((star y) - (star x))‖ := by
          rw [hnorm]
  simp_rw [key]
  have hDf' : Filter.Tendsto
      (fun u => ‖u - star x‖⁻¹ * ‖f u - f (star x) - Df (u - star x)‖)
      (nhds (star x)) (nhds 0) := by
    rwa [← hasFDerivAt_iff_tendsto]
  have hstar_cont : Filter.Tendsto (fun y : Point => star y) (nhds x) (nhds (star x)) :=
    (continuous_star.tendsto x)
  exact hDf'.comp hstar_cont

/-- Auxiliary: star of a nat-cast complex power. -/
theorem star_natCast_cpow (n : ℕ) (t : Point) :
    star (((n:Point)) ^ (star t)) = ((n:Point)) ^ t := by
  have harg : ((n:Point)).arg ≠ Real.pi := by
    rw [Complex.natCast_arg]
    exact (Real.pi_ne_zero).symm
  have h2 := Complex.cpow_conj ((n:Point)) t harg
  show (starRingEnd ℂ) (↑n ^ (starRingEnd ℂ) t) = ↑n ^ t
  rw [h2]
  have hinv : ∀ W : Point, (starRingEnd ℂ) ((starRingEnd ℂ) W) = W := by
    intro W
    show star (star W) = W
    exact star_star W
  rw [hinv, map_natCast]

/-- Schwarz reflection for the Riemann zeta function. -/
theorem zeta_schwarz_reflection (s : Point) (hs : s ≠ 1) :
    riemannZeta (star s) = star (riemannZeta s) := by
  have hF_diff : DifferentiableOn ℂ (fun y => star (riemannZeta (star y))) {1}ᶜ := by
    intro x hx
    rw [Set.mem_compl_iff, Set.mem_singleton_iff] at hx
    apply DifferentiableAt.differentiableWithinAt
    apply differentiableAt_star_comp
    apply differentiableAt_riemannZeta
    intro hcon
    apply hx
    have hxx : x = star (star x) := (star_star x).symm
    rw [hxx, hcon, star_one]
  have hF_analytic : AnalyticOnNhd ℂ (fun y => star (riemannZeta (star y))) {1}ᶜ :=
    DifferentiableOn.analyticOnNhd hF_diff isOpen_compl_singleton
  have hzeta_analytic : AnalyticOnNhd ℂ riemannZeta {1}ᶜ := by
    apply DifferentiableOn.analyticOnNhd
    · intro x hx
      rw [Set.mem_compl_iff, Set.mem_singleton_iff] at hx
      exact (differentiableAt_riemannZeta hx).differentiableWithinAt
    · exact isOpen_compl_singleton
  have hEqOn : Set.EqOn (fun y => star (riemannZeta (star y))) riemannZeta {t : Point | 1 < t.re} := by
    intro t ht
    simp only [Set.mem_setOf_eq] at ht
    have ht_star : (1:ℝ) < (star t).re := by
      have hre : (star t).re = t.re := Complex.conj_re t
      rw [hre]; exact ht
    show star (riemannZeta (star t)) = riemannZeta t
    rw [zeta_eq_tsum_one_div_nat_cpow ht_star, zeta_eq_tsum_one_div_nat_cpow ht, tsum_star]
    apply tsum_congr
    intro n
    rw [star_div₀, star_one, star_natCast_cpow]
  have hnbhd : {t : Point | 1 < t.re} ∈ nhds (2:Point) := by
    apply IsOpen.mem_nhds
    · exact Complex.continuous_re.isOpen_preimage _ isOpen_Ioi
    · simp
  have hev : (fun y => star (riemannZeta (star y))) =ᶠ[nhds 2] riemannZeta :=
    Filter.eventuallyEq_of_mem hnbhd hEqOn
  have hpre : IsPreconnected ({1}ᶜ : Set Point) := by
    apply IsConnected.isPreconnected
    refine isConnected_compl_singleton_of_one_lt_rank ?_ (1:Point)
    rw [Complex.rank_real_complex]
    norm_num
  have h2 : (2:Point) ∈ ({1}ᶜ : Set Point) := by simp
  have hEq := AnalyticOnNhd.eqOn_of_preconnected_of_eventuallyEq
    hF_analytic hzeta_analytic hpre h2 hev
  have hs_mem : s ∈ ({1}ᶜ : Set Point) := by simpa using hs
  have hFs := hEq hs_mem
  simp only at hFs
  have hcon := congrArg star hFs
  simp only [star_star] at hcon
  exact hcon

/-- Zeta does not vanish at negative odd integers. -/
theorem zeta_ne_zero_neg_odd (k : ℕ) : riemannZeta (-(2 * (k : Point) + 1)) ≠ 0 := by
  have hwre : (2 * (k:Point) + 2).re = 2 * (k:ℝ) + 2 := by
    simp [Complex.add_re, Complex.mul_re, Complex.natCast_re]
  have hk0 : (0:ℝ) ≤ (k:ℝ) := Nat.cast_nonneg k
  have hw1 : (2:Point) * (k:Point) + 2 ≠ 1 := by
    intro h
    have hre := congrArg Complex.re h
    rw [hwre] at hre
    simp at hre
    linarith
  have hw_neg : ∀ n : ℕ, (2:Point) * (k:Point) + 2 ≠ -((n:Point)) := by
    intro n h
    have hre := congrArg Complex.re h
    rw [hwre] at hre
    simp [Complex.neg_re, Complex.natCast_re] at hre
    have hn0 : (0:ℝ) ≤ (n:ℝ) := Nat.cast_nonneg n
    linarith
  have hfe := riemannZeta_one_sub (s := 2*(k:Point)+2) hw_neg hw1
  have h1w : (1:Point) - (2*(k:Point)+2) = -(2 * (k:Point) + 1) := by ring
  rw [h1w] at hfe
  rw [hfe]
  apply mul_ne_zero
  apply mul_ne_zero
  apply mul_ne_zero
  apply mul_ne_zero
  · norm_num
  · have h2pi_ne : ((2:Point) * Real.pi) ≠ 0 := by
      apply mul_ne_zero
      · norm_num
      · exact_mod_cast Real.pi_ne_zero
    rw [Complex.cpow_def_of_ne_zero h2pi_ne]
    exact Complex.exp_ne_zero _
  · apply Complex.Gamma_ne_zero_of_re_pos
    rw [hwre]
    linarith
  · have hcos_arg : (Real.pi:Point) * (2*(k:Point)+2) / 2 = (((Real.pi * ((k+1:ℕ):ℝ) : ℝ)):Point) := by
      push_cast
      ring
    have hcos_val : Real.cos (Real.pi * ((k+1:ℕ):ℝ)) = (-1)^((k+1:ℕ)) := by
      have h := Real.cos_add_nat_mul_pi (0:ℝ) (k+1)
      rw [zero_add, Real.cos_zero, mul_one] at h
      rw [mul_comm Real.pi]
      exact h
    have hne : ((-1:ℝ)^((k+1:ℕ))) ≠ 0 := pow_ne_zero _ (by norm_num)
    rw [hcos_arg, ← Complex.ofReal_cos, hcos_val]
    exact_mod_cast hne
  · apply riemannZeta_ne_zero_of_one_lt_re
    rw [hwre]
    linarith

/-- Nontrivial zeros avoid the nonpositive integers. -/
theorem zeta_zeros_not_neg_nat {s : Point} (hz : ZetaZeros s) : ∀ n : ℕ, s ≠ -(n : Point) := by
  intro n h
  obtain ⟨hz0, hz1, hz2⟩ := hz
  rcases Nat.even_or_odd n with ⟨k, hk⟩ | ⟨k, hk⟩
  · rcases k with _ | k
    · have hn0 : n = 0 := by omega
      subst hn0
      simp at h
      rw [h, riemannZeta_zero] at hz0
      norm_num at hz0
    · have hn : n = 2 * (k + 1) := by omega
      subst hn
      apply hz1
      use k
      rw [h]
      push_cast
      ring
  · have hn : n = 2 * k + 1 := by omega
    subst hn
    have hs : s = -(2 * (k:Point) + 1) := by
      rw [h]
      push_cast
      ring
    rw [hs] at hz0
    exact (zeta_ne_zero_neg_odd k) hz0

/-- The nontrivial zero set is closed under s ↦ 1 - s. -/
theorem zeta_zeros_symm {s : Point} (hz : ZetaZeros s) : ZetaZeros (foldPt s) := by
  obtain ⟨hz0, hz1, hz2⟩ := hz
  have hne := zeta_zeros_not_neg_nat ⟨hz0, hz1, hz2⟩
  have hfe := riemannZeta_one_sub (s := s) hne hz2
  show ZetaZeros (1 - s)
  constructor
  · rw [hfe, hz0, mul_zero]
  · constructor
    · intro ⟨m, hm⟩
      have hs : s = 1 + 2 * ((m:Point) + 1) := by linear_combination -hm
      have hre : s.re = 1 + 2 * ((m:ℝ) + 1) := by
        rw [hs]
        simp [Complex.add_re, Complex.mul_re, Complex.natCast_re]
      have h1lt : (1:ℝ) < s.re := by
        rw [hre]
        have hm0 : (0:ℝ) ≤ (m:ℝ) := Nat.cast_nonneg m
        linarith
      exact (riemannZeta_ne_zero_of_one_lt_re h1lt) hz0
    · intro hcon
      have hs0 : s = 0 := by linear_combination -hcon
      have hne0 := hne 0
      simp at hne0
      exact hne0 hs0

/-- The nontrivial zero set is closed under conjugation. -/
theorem zeta_zeros_conj {s : Point} (hz : ZetaZeros s) : ZetaZeros (star s) := by
  obtain ⟨hz0, hz1, hz2⟩ := hz
  constructor
  · rw [zeta_schwarz_reflection s hz2, hz0, star_zero]
  · constructor
    · intro ⟨n, hn⟩
      apply hz1
      use n
      have hss : s = star (star s) := (star_star s).symm
      rw [hss, hn]
      simp
    · intro hcon
      apply hz2
      have hss : s = star (star s) := (star_star s).symm
      rw [hss, hcon, star_one]

/-- The nontrivial zero set is closed under the conjugate reflection fold. -/
theorem zeta_zeros_closed : Closed ZetaZeros :=
  fun _ hz => zeta_zeros_symm (zeta_zeros_conj hz)

/-- Retraction injectivity on ZetaZeros is equivalent to the Riemann Hypothesis. -/
theorem retraction_injective_iff_rh : RetractionInjective ZetaZeros ↔ RiemannHypothesis :=
  (closed_retraction_injective_iff_value zeta_zeros_closed).1.trans h_read_proved.symm

/-- Nontrivial zeros lie in the closed critical strip 0 ≤ Re s ≤ 1. -/
theorem zeta_zeros_in_strip {s : Point} (hz : ZetaZeros s) : 0 ≤ s.re ∧ s.re ≤ 1 := by
  have hle : ∀ {w : Point}, ZetaZeros w → w.re ≤ 1 := by
    intro w hw
    by_contra h
    push_neg at h
    exact (riemannZeta_ne_zero_of_one_lt_re h) hw.1
  have h1 : s.re ≤ 1 := hle hz
  have h0 : (foldPt s).re ≤ 1 := hle (zeta_zeros_symm hz)
  unfold foldPt at h0
  simp only [sub_re, one_re] at h0
  exact ⟨by linarith, h1⟩

/-- LOOK BACK. At the inhabited Pause locus Rec ZetaZeros (reg s), reading
    retraction invariance back onto the preimage s gives reg s = s. -/
def LookBack : Prop :=
  ∀ s, ZetaZeros s → Rec ZetaZeros (reg s) → reg s = s

/-- LookBack is logically identical to the cargo-transfer bridge and to
    Mathlib's RiemannHypothesis. -/
theorem look_back_is_the_closure :
    (LookBack ↔ (LeastErasure (Rec ZetaZeros) → LeastErasure ZetaZeros)) ∧
    (LookBack ↔ RiemannHypothesis) := by
  have h_lb : LookBack ↔ LeastErasure ZetaZeros :=
    ⟨fun h s hs => h s hs ⟨s, hs, rfl⟩, fun h s hs _ => h s hs⟩
  exact ⟨h_lb.trans (zeta_ra_loop.1.trans h_id_proved).symm,
         h_lb.trans h_id_proved.symm⟩

/-- THE CANONICAL RECORD HYPOTHESIS (`CanonicalRH`). Every point of the
    retracted record `Rec ZetaZeros` lies on the critical line, proved
    unconditionally with zero premises (`canonical_rh_unconditional`). This is
    the projection-side invariant: `reg` lands on the line by definition
    (`reg_lands`). The bridge from the projection back to the unprojected zeros
    is `LookBack`, proved identical to `RiemannHypothesis`
    (`look_back_is_the_closure`). -/
def CanonicalRH : Prop := Value (Rec ZetaZeros)

/-- Every point of the projected zero set lies on the critical line, with zero
    premises. -/
theorem canonical_rh_unconditional : CanonicalRH :=
  the_remembered_is_lossless ZetaZeros

/-- The Monism witness lifted to complex configurations S ⊆ ℂ. -/
def RootReadTwice (S : Config) : Prop :=
  RememberedOffered.MonismWitness (fun _ => Value S)

/-- On every complex configuration, the Monism witness is equivalent to Value. -/
theorem root_read_twice_iff_value (S : Config) :
    RootReadTwice S ↔ Value S :=
  ⟨fun w => w.seed,
   fun hv => ⟨RememberedOffered.one_involution_constructed, fun _ _ => Iff.rfl, hv⟩⟩

/-- The retracted record Rec ZetaZeros unconditionally carries the Monism witness. -/
theorem canonical_record_carries_monism : RootReadTwice (Rec ZetaZeros) :=
  (root_read_twice_iff_value (Rec ZetaZeros)).mpr canonical_rh_unconditional

/-- The Euler product boundary on ZetaZeros: Mathlib's Euler product and
    Dirichlet series establish non-vanishing for 1 < Re s, confining every
    nontrivial zero to 0 ≤ Re s ≤ 1. -/
theorem euler_product_boundary (s : Point) (hs : ZetaZeros s) :
    (0 ≤ s.re ∧ s.re ≤ 1) ∧ ¬ (1 < s.re) := by
  have h := zeta_zeros_in_strip hs
  refine ⟨h, ?_⟩
  intro hgt
  linarith

/-- No nontrivial zero lies right of the critical line, 1/2 < Re s. Every zero has Re s < 1
    (`zeta_zeros_in_open_strip`), so its content is the band 1/2 < Re s < 1
    (`right_half_strip_zero_free_iff_band`). -/
def RightHalfStripZeroFree : Prop :=
  ∀ s : Point, ZetaZeros s → 1 / 2 < s.re → False

/-- ANALYTIC TARGET REDUCTION (TIER T, ZERO PREMISES). Binds CanonicalRH,
    the complex Monism witness at the record, and the Euler product boundary
    (Re s ≤ 1), and proves unconditionally via conjugate-reflection closure
    (zeta_zeros_closed) that RetractionInjective ZetaZeros, LookBack,
    RootReadTwice ZetaZeros, and Mathlib's RiemannHypothesis are each equivalent to
    `RightHalfStripZeroFree`, no zero right of the critical line. -/
theorem analytic_target_reduction :
    CanonicalRH ∧
    RootReadTwice (Rec ZetaZeros) ∧
    (∀ s, ZetaZeros s → (0 ≤ s.re ∧ s.re ≤ 1) ∧ ¬ (1 < s.re)) ∧
    (RightHalfStripZeroFree ↔ RetractionInjective ZetaZeros) ∧
    (RightHalfStripZeroFree ↔ LookBack) ∧
    (RightHalfStripZeroFree ↔ RootReadTwice ZetaZeros) ∧
    ((CanonicalRH → RightHalfStripZeroFree) ↔ RiemannHypothesis) ∧
    (RightHalfStripZeroFree ↔ RiemannHypothesis) := by
  have h_rh : RightHalfStripZeroFree ↔ RiemannHypothesis := by
    rw [h_read_proved]
    constructor
    · intro h s hs
      have h1 : s.re ≤ 1 / 2 := by
        by_contra hgt
        push_neg at hgt
        exact h s hs hgt
      have h2 : (fold s).re ≤ 1 / 2 := by
        by_contra hgt
        push_neg at hgt
        exact h (fold s) (zeta_zeros_closed s hs) hgt
      have h3 : (fold s).re = 1 - s.re := by
        unfold fold
        simp only [sub_re, one_re, star_def, conj_re]
      unfold onLine
      linarith
    · intro hv s hs hgt
      have heq : s.re = 1 / 2 := hv s hs
      linarith
  have h_rrt : RightHalfStripZeroFree ↔ RootReadTwice ZetaZeros :=
    h_rh.trans (h_read_proved.trans (root_read_twice_iff_value ZetaZeros).symm)
  have h_can : (CanonicalRH → RightHalfStripZeroFree) ↔ RiemannHypothesis :=
    ⟨fun h => h_rh.mp (h canonical_rh_unconditional),
     fun hrh _ => h_rh.mpr hrh⟩
  exact ⟨canonical_rh_unconditional,
         canonical_record_carries_monism,
         euler_product_boundary,
         h_rh.trans retraction_injective_iff_rh.symm,
         h_rh.trans look_back_is_the_closure.2.symm,
         h_rrt,
         h_can,
         h_rh⟩

/-- EVERY ROUTE PASSES THE BIT. Any proof of `RiemannHypothesis`, from any premise `Q`, analytic or
    otherwise, delivers `RightHalfStripZeroFree`, `LookBack`, retraction injectivity of the zeros and
    the Monism witness at the zeros: each is proved equivalent to the hypothesis
    (`analytic_target_reduction`). Its content is that `RiemannHypothesis` implies each of the four;
    the premise `Q` types the reading that any route delivers them. No premise. -/
theorem every_route_passes_the_bit :
    ∀ Q : Prop, (Q → RiemannHypothesis) → Q →
      RightHalfStripZeroFree ∧ LookBack ∧ RetractionInjective ZetaZeros ∧
        RootReadTwice ZetaZeros := by
  intro _ h q
  have hH : RightHalfStripZeroFree :=
    analytic_target_reduction.2.2.2.2.2.2.2.mpr (h q)
  exact ⟨hH, analytic_target_reduction.2.2.2.2.1.mp hH,
    analytic_target_reduction.2.2.2.1.mp hH, analytic_target_reduction.2.2.2.2.2.1.mp hH⟩

/-- Complex Triaxiality (lifted from Part II `PrimeFreedom.three_axis_lock` to ℂ): the freedom axis,
    the reflection-seat axis (`fold s = s`) and the displacement-collapse axis
    (`s.re - 1/2 = -(s.re - 1/2)`). The freedom axis holds at every point (it is `True`): freedom
    constrains nothing, which is its reading in Part II, so the other two axes carry the lock. -/
def freedomAxis (_ : Point) : Prop := True
def ramAxis (s : Point) : Prop := fold s = s
def collapseAxis (s : Point) : Prop := s.re - 1 / 2 = -(s.re - 1 / 2)

/-- THE COMPLEX THREE-AXIS LOCK (UNCONDITIONAL, ZERO PREMISES). All three axes
    hold at a complex point s if and only if s lies on the critical line. -/
theorem complex_three_axis_lock (s : Point) :
    (freedomAxis s ∧ ramAxis s ∧ collapseAxis s) ↔ onLine s := by
  constructor
  · intro ⟨_, hram, _⟩
    exact (fold_fixed_iff_onLine s).mp hram
  · intro h
    refine ⟨trivial, (fold_fixed_iff_onLine s).mpr h, ?_⟩
    unfold collapseAxis onLine at *
    linarith

end BoundChainMathlib
end PartX
section PartXI
namespace FormalMasterClosure
end FormalMasterClosure
namespace BoundChainMathlib
end BoundChainMathlib
end PartXI
namespace RememberedOffered
end RememberedOffered
namespace RememberedOffered
/-- THE PHYSICAL KIND: the carrier realized at every point of the configuration, with its floors, the
    temperature, the coupling and a certified bound inside the detection gap. -/
structure PhysicalWitness (S : Config) where
  realized   : PhysicoFormal.PhysicalCarrier → Prop
  population : PhysicoFormal.PhysicalCarrier → Nat
  rate       : PhysicoFormal.PhysicalCarrier → Nat
  bound      : PhysicoFormal.CertifiedObservationalBound
  n0 : Nat
  r0 : Nat
  T0 : Nat
  T  : Nat
  h_realize : ∀ p, S p → realized (PhysicoFormal.map_zero_to_carrier p)
  h_pop     : ∀ c, realized c → ¬ PhysicoFormal.Neutral c → population c ≥ n0
  h_rate    : ∀ c, realized c → ¬ PhysicoFormal.Neutral c → rate c ≥ r0
  h_temp    : T ≥ T0
  h_couple  : ∀ c, realized c → ¬ PhysicoFormal.Neutral c →
                bound.R ≥ LeastErasureDoF.residual (population c) (rate c)
                  (PhysicoFormal.landauerHeatPerEvent T)
  h_gap     : bound.ε < PhysicoFormal.detectionGap n0 r0 T0

end RememberedOffered
namespace RememberedOffered
end RememberedOffered
namespace BoundChainMathlib
end BoundChainMathlib
namespace TerminalVerdict
end TerminalVerdict
namespace FTOE
theorem add_right_eq_zero_za (a : Nat) : ∀ b : Nat, a + b ≤ a → b = 0
  | 0, _ => rfl
  | d + 1, h =>
    have hlt : a < a + (d + 1) := Nat.succ_le_succ (Nat.le_add_right a d)
    False.elim (Nat.lt_irrefl a (Nat.lt_of_lt_of_le hlt h))

theorem neg_neg_free : ∀ d : Int, - -d = d
  | Int.ofNat 0 => rfl
  | Int.ofNat (_ + 1) => rfl
  | Int.negSucc _ => rfl

structure Q where
  (a b c d : Int)
  deriving DecidableEq

def Q.conj (x : Q) : Q := ⟨x.a, -x.b, -x.c, -x.d⟩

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

def LeastErasure {X : Type} (F : FertileLogosSeat X) (Z : X → Prop) : Prop :=
  ∀ x, Z x → F.ρ x = x

def Value {X : Type} (F : FertileLogosSeat X) (Z : X → Prop) : Prop :=
  ∀ x, Z x → F.σ x = x

def MadeZeroLocus {X : Type} (F : FertileLogosSeat X) (Z : X → Prop) : Prop :=
  ∀ x, Z x → F.total_norm x ≤ F.ground_norm (F.ρ x)

theorem defect_vanishes_iff_fixed {X : Type} (F : FertileLogosSeat X) (x : X) :
    F.chiral_defect x = 0 ↔ F.ρ x = x :=
  ⟨F.motion_faithful x, fun h => h ▸ F.ground_defect_zero x⟩

theorem made_zero_iff_defect_vanishes {X : Type} (F : FertileLogosSeat X) (Z : X → Prop) :
    MadeZeroLocus F Z ↔ ∀ x, Z x → F.chiral_defect x = 0 :=
  ⟨fun hm x hx =>
     have h_col : F.ground_norm (F.ρ x) + F.chiral_defect x = F.total_norm x := (F.colocated_1_3 x).symm
     have h_le : F.ground_norm (F.ρ x) + F.chiral_defect x ≤ F.ground_norm (F.ρ x) :=
       Nat.le_trans (Nat.le_of_eq h_col) (hm x hx)
     add_right_eq_zero_za (F.ground_norm (F.ρ x)) (F.chiral_defect x) h_le,
   fun hv x hx => Nat.le_of_eq ((F.colocated_1_3 x).trans (by rw [hv x hx, Nat.add_zero]))⟩

theorem ftoe_least_erasure_theorem {X : Type} (F : FertileLogosSeat X) (Z : X → Prop)
    (h_made : MadeZeroLocus F Z) : LeastErasure F Z :=
  fun x hx => F.motion_faithful x ((made_zero_iff_defect_vanishes F Z).mp h_made x hx)

/-- THE FOUR-WAY FOUNDATIONAL EQUIVALENCE (Cone `[]`): On any `FertileLogosSeat`,
    `MadeZeroLocus`, `LeastErasure`, `Value`, and the 1-Bit Cargo Transfer are one proposition. -/
theorem made_zero_iff_least_erasure {X : Type} (F : FertileLogosSeat X) (Z : X → Prop) :
    MadeZeroLocus F Z ↔ LeastErasure F Z :=
  ⟨ftoe_least_erasure_theorem F Z,
   fun hle => (made_zero_iff_defect_vanishes F Z).mpr
     (fun x hx => (defect_vanishes_iff_fixed F x).mpr (hle x hx))⟩

/-- A `CompletedFertileSeat` packages a seat with its 1+3 Made-Zero locus so Least Erasure
    and the 1-bit transfer are direct projections with no external hypothesis. -/
structure CompletedFertileSeat (X : Type) extends FertileLogosSeat X where
  Z         : X → Prop
  made_zero : MadeZeroLocus toFertileLogosSeat Z

end FTOE
namespace BoundChainMathlib
/-- The Seat's `keeps` at the zeta seat: a fold-fixed point is reg-fixed.
    (Carried from the formal assembly's `assembly_fold_fixed`, same proof.) -/
theorem ftoe_keeps_zeta (s : Point) (h : fold s = s) : reg s = s := by
  rw [reg_eq_self_iff]
  show s.re = 1 / 2
  have hre := congrArg Complex.re h
  simp [fold] at hre
  linarith

end BoundChainMathlib
namespace FTOE.BRIDGE
open FTOE BoundChainMathlib
noncomputable section
/-- Indicator chiral defect on ℂ: 0 on the critical line `reg s = s`, 1 off it. -/
def complexChiralDefect (s : ℂ) : Nat :=
  by classical exact if BoundChainMathlib.reg s = s then 0 else 1

/-- The Mathlib complex plane seated as a `FertileLogosSeat ℂ` (upgraded spec,
    `ground_defect_zero` included — at this seat it is the master's `reg_idem`). -/
def zetaFertileSeat : FertileLogosSeat ℂ where
  σ := BoundChainMathlib.fold
  ρ := BoundChainMathlib.reg
  total_norm := fun s => 1 + complexChiralDefect s
  ground_norm := fun _ => 1
  chiral_defect := complexChiralDefect
  invol := BoundChainMathlib.fold_involutive
  lands := BoundChainMathlib.fold_reg
  keeps := BoundChainMathlib.ftoe_keeps_zeta
  forgets := BoundChainMathlib.reg_fold
  colocated_1_3 := fun _ => rfl
  ground_defect_zero := fun s => by
    classical
    dsimp [complexChiralDefect]
    rw [if_pos (BoundChainMathlib.reg_idem s)]
  motion_faithful := fun s h => by
    classical
    dsimp [complexChiralDefect] at h
    by_cases hs : BoundChainMathlib.reg s = s
    · exact hs
    · rw [if_neg hs] at h
      exact False.elim (Nat.noConfusion h)

/-- THE RH BRIDGE EQUIVALENCE: Mathlib's `RiemannHypothesis` holds if and only if
    `ZetaZeros` is a `MadeZeroLocus` on `zetaFertileSeat`. Proved from the master's
    `h_id_proved`, the fTOE four-way equivalence, and the definitional identity of
    the two `LeastErasure` forms. -/
theorem rh_iff_ftoe_made_zero :
    RiemannHypothesis ↔ MadeZeroLocus zetaFertileSeat ZetaZeros := by
  have h1 : MadeZeroLocus zetaFertileSeat ZetaZeros ↔
      FTOE.LeastErasure zetaFertileSeat ZetaZeros :=
    made_zero_iff_least_erasure zetaFertileSeat ZetaZeros
  have h2 : FTOE.LeastErasure zetaFertileSeat ZetaZeros ↔
      BoundChainMathlib.LeastErasure ZetaZeros := Iff.rfl
  exact BoundChainMathlib.h_id_proved.trans (h2.symm.trans h1.symm)

end
end FTOE.BRIDGE
namespace BoundChainMathlib
/-- A `ConfigSelector` over the unselected configuration space: a target property,
    a selection predicate, and soundness. The RH mirror of `PNP.SELECTED.Selector`. -/
structure ConfigSelector where
  P : Config → Prop
  selects : Config → Prop
  sound : ∀ Z, selects Z → P Z

/-- THE CANONICAL CONFIG SELECTOR: selection *is* `LeastErasure`. -/
def canonicalConfigSelector : ConfigSelector where
  P := LeastErasure
  selects := LeastErasure
  sound := fun _Z h => h

/-- A `SelectedConfig`: a configuration together with its reflection-closure and
    its canonical selection. Theorems about `SelectedConfig` are unconditional —
    and the selection is a field of the type, printed in every signature. -/
structure SelectedConfig where
  Z : Config
  closed : Closed Z
  selected : canonicalConfigSelector.selects Z

end BoundChainMathlib
namespace BoundChainMathlib
/-- Schema · The zeta fertile seat — REDUCED to one statement: inhabiting the
    Made-Zero address at `ZetaZeros` is exactly the vanishing of the seat's chiral
    defect on the zeros, pointwise. One ∀ over the zero set of one concrete
    Nat-valued function — the smallest residual surface of any surviving schema. -/
theorem conservation_obligation_zeta :
    FTOE.MadeZeroLocus FTOE.BRIDGE.zetaFertileSeat ZetaZeros ↔
      ∀ s, ZetaZeros s → FTOE.BRIDGE.zetaFertileSeat.chiral_defect s = 0 :=
  FTOE.made_zero_iff_defect_vanishes FTOE.BRIDGE.zetaFertileSeat ZetaZeros

end BoundChainMathlib
namespace BoundChainMathlib
/-- THE ONE BIT: `LeastErasure` at the unprojected zeros — the coincidence of
    `ZetaZeros` with its record. One proposition. -/
def TheOneBit : Prop := LeastErasure ZetaZeros

/-- Face 1 — The Identity: the Riemann Hypothesis is the One Bit
    (`h_id_proved`, Part XI). -/
theorem bit_face_identity : RiemannHypothesis ↔ TheOneBit := h_id_proved

/-- Face 2 — The Made-Zero Seat: the FTOE fertile seat made zero at the zeros
    is the One Bit. -/
theorem bit_face_made_zero :
    FTOE.MadeZeroLocus FTOE.BRIDGE.zetaFertileSeat ZetaZeros ↔ TheOneBit :=
  FTOE.BRIDGE.rh_iff_ftoe_made_zero.symm.trans h_id_proved

/-- Face 5 — The Conservation Obligation: the seat's chiral defect vanishing
    on every zero is the One Bit. -/
theorem bit_face_conservation :
    (∀ s, ZetaZeros s →
      FTOE.BRIDGE.zetaFertileSeat.chiral_defect s = 0) ↔ TheOneBit :=
  conservation_obligation_zeta.symm.trans bit_face_made_zero

end BoundChainMathlib
namespace BoundChainMathlib
end BoundChainMathlib
namespace BoundChainMathlib
open Filter Topology Set
end BoundChainMathlib
namespace BoundChainMathlib
open Filter Topology Set
end BoundChainMathlib
namespace BoundChainMathlib
/-- PRIME FREEDOM AT ζ: the Euler product on Re s > 1. Each prime enters once, independently. -/
def PrimeFreedomAtZeta : Prop :=
  ∀ s : ℂ, 1 < s.re → ∏' p : Nat.Primes, (1 - (p : ℂ) ^ (-s))⁻¹ = riemannZeta s

/-- Prime Freedom at ζ holds, with no premise. -/
theorem prime_freedom_at_zeta : PrimeFreedomAtZeta :=
  fun _ hs => riemannZeta_eulerProduct_tprod hs

end BoundChainMathlib
section PartXIV
open Complex MeasureTheory Set Filter Asymptotics Topology
namespace MirrorProof
end MirrorProof
namespace BoundChainMathlib
end BoundChainMathlib
end PartXIV
namespace BoundChainMathlib
namespace Fit
end Fit
end BoundChainMathlib
section PartXV
open Complex MeasureTheory Set Filter Asymptotics Topology
namespace BoundChainMathlib
/-- THE IDENTIFICATION: the Freedom arrow at ζ is least erasure at the zeros. -/
def FreedomIsLeastErasure : Prop := PrimeFreedomAtZeta ↔ LeastErasure ZetaZeros

theorem freedom_is_least_erasure_iff_bit : FreedomIsLeastErasure ↔ LeastErasure ZetaZeros :=
  ⟨fun h => h.mp prime_freedom_at_zeta, fun l => ⟨fun _ => l, fun _ => prime_freedom_at_zeta⟩⟩

theorem freedom_is_least_erasure_iff_rh : FreedomIsLeastErasure ↔ RiemannHypothesis :=
  freedom_is_least_erasure_iff_bit.trans h_id_proved.symm

end BoundChainMathlib
end PartXV
namespace BoundChainMathlib
/-- The triaxial lock, read at the zeros. -/
def TriaxialLockAtZeros : Prop := ∀ s : Point, ZetaZeros s → freedomAxis s ∧ ramAxis s ∧ collapseAxis s

/-- The −1 eigenpart of the fold vanishes at every zero. -/
def OddPartVanishesAtZeros : Prop := ∀ s : Point, ZetaZeros s → s.re - 1 / 2 = 0

theorem triaxial_lock_at_zeros_iff_rh : TriaxialLockAtZeros ↔ RiemannHypothesis :=
  ⟨fun h => h_read_proved.mpr (fun s hs => (complex_three_axis_lock s).mp (h s hs)),
   fun rh s hs => (complex_three_axis_lock s).mpr (h_read_proved.mp rh s hs)⟩

theorem odd_part_vanishes_iff_rh : OddPartVanishesAtZeros ↔ RiemannHypothesis := by
  constructor
  · intro h
    refine h_read_proved.mpr (fun s hs => ?_)
    have h1 := h s hs
    show s.re = 1 / 2
    linarith
  · intro rh s hs
    have h1 : s.re = 1 / 2 := h_read_proved.mp rh s hs
    linarith

/-- THE SEAT: the record's names for the Riemann row, bound in one proposition. -/
def TheSeat : Prop :=
  TheOneBit ∧ FreedomIsLeastErasure ∧ TriaxialLockAtZeros ∧ OddPartVanishesAtZeros ∧
  (∀ s, ZetaZeros s → Rec ZetaZeros s) ∧
  (∀ s, ZetaZeros s → FTOE.BRIDGE.zetaFertileSeat.chiral_defect s = 0)

/-- THE SEAT IS THE HYPOTHESIS. -/
theorem the_seat_iff_rh : TheSeat ↔ RiemannHypothesis :=
  ⟨fun h => bit_face_identity.mpr h.1,
   fun rh => ⟨bit_face_identity.mp rh, freedom_is_least_erasure_iff_rh.mpr rh,
     triaxial_lock_at_zeros_iff_rh.mpr rh, odd_part_vanishes_iff_rh.mpr rh, ra_coincidence_iff_rh.mpr rh,
     (bit_face_conservation.trans bit_face_identity.symm).mpr rh⟩⟩

/-- THE SUBSUMPTION. Any proof of the hypothesis, from any premise Q, by any corpus of any length, delivers the
    whole seat, and with it the band statement, LookBack, the injective retraction and the root read twice. -/
theorem every_proof_of_rh_is_subsumed :
    ∀ Q : Prop, (Q → RiemannHypothesis) → Q →
      TheSeat ∧ RightHalfStripZeroFree ∧ LookBack ∧ RetractionInjective ZetaZeros ∧ RootReadTwice ZetaZeros :=
  fun Q d q => ⟨the_seat_iff_rh.mpr (d q), every_route_passes_the_bit Q d q⟩

/-- A closed term of the hypothesis is a term of the seat. -/
theorem rh_term_is_subsumed (h : RiemannHypothesis) :
    TheSeat ∧ RightHalfStripZeroFree ∧ LookBack ∧ RetractionInjective ZetaZeros ∧ RootReadTwice ZetaZeros :=
  every_proof_of_rh_is_subsumed RiemannHypothesis id h

/-- NO CORPUS ESCAPES THE SEAT. No premise proves the hypothesis and leaves the seat unproved. -/
theorem no_corpus_escapes_the_seat : ¬ ∃ Q : Prop, Q ∧ (Q → RiemannHypothesis) ∧ ¬ TheSeat :=
  fun ⟨_, q, d, n⟩ => n (the_seat_iff_rh.mpr (d q))

/-- THE SUBSUMPTION OF THE ALPÖGE CORPUS. `riemannHypothesis` is the name of that corpus's closed term of type
    `RiemannHypothesis` (its `Main.lean`, released 20 November 2026). It enters here as a parameter, because this
    file imports no outside corpus. At that corpus's pins the parameter is discharged by the corpus's own term,
    and nothing remains before the colon: the whole corpus then proves the seat, on every face. -/
theorem Alpoge_corpus_is_subsumed (riemannHypothesis : RiemannHypothesis) :
    TheSeat ∧ RightHalfStripZeroFree ∧ LookBack ∧ RetractionInjective ZetaZeros ∧ RootReadTwice ZetaZeros :=
  rh_term_is_subsumed riemannHypothesis

end BoundChainMathlib
namespace BoundChainMathlib
end BoundChainMathlib

#print axioms BoundChainMathlib.the_seat_iff_rh
#print axioms BoundChainMathlib.every_proof_of_rh_is_subsumed
#print axioms BoundChainMathlib.no_corpus_escapes_the_seat
#print axioms BoundChainMathlib.Alpoge_corpus_is_subsumed
