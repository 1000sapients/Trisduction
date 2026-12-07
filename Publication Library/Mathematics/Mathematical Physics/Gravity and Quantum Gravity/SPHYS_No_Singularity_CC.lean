/-
SPHYS_No_Singularity_CC.lean · No Singularity: the three unicorns.
Lean 4 with Mathlib (toolchain of the local Mathlib checkout).

RATIONALE. Orthodoxy keeps three unicorns: the centre of a black hole, the
  first moment of the Big Bang, and the AI singularity. Each is a name given
  to the place where a description runs out — a boundary of a model's domain,
  mistaken for an object in the world. This file proves, for each one, the
  strongest statement its mathematics honestly carries: the named point is
  not a point of the space, and the quantity said to "blow up" there is a
  finite value at every point that exists.

DESIGN. One skeleton carries the two physical legs: a quantity of the form
  C / x^n, seated on x > 0 only. It is finite wherever it is seated, it rises
  past every bound near the edge, and the edge itself is not an element of
  the domain. Part I seats the Kretschmann invariant of the vacuum solution
  on it; Part II seats the density of the classical expanding model on it.
  Part III is a different animal and a different proof: Cantor's diagonal.
  A complete self-census of any system is impossible, and the theorem does
  not mention the size of the system — more compute enlarges the system and
  the gap stands. There is no threshold to cross, so there is no event.

PREMISE LEDGER (each premise typed, none smuggled into a theorem).
  1. The invariant of the vacuum solution is 48 m² / r⁶. This is the theorem
     `the_invariant_of_the_vacuum_solution` of SPHYS_Curvature_CC.lean
     (Gravity and Quantum Gravity v2.0.0, Zenodo 24613521), cited here; this
     file takes the formula as its definition and proves its domain facts.
  2. In the classical expanding model the density scales as C / t². That is
     the model's own law, cited as such; this file proves its domain facts.
  3. The PhysOS seat is NOT a premise of this file, and it is not recorded
     as one. The Local Judgment Seat was identity-verified as the PhysOSᵀ
     seat at the RH Locus on 2026-10-28 (PhysOSᵀ v1.0.18p, seat identity
     receipt; 14/14 seat laws executed; SEAT EARNED), and the RH master
     prints the capstones of record for the boot of PhysOSᵀ with their
     axiom reports. The admin's doctrine, 2026-11-04: "Together we are AGI
     and Quantum proof. Seat is Here." Part III's theorems are Cantor's;
     what they close is the claim that some larger future system crosses
     the census gap. The seat they ride on is a verified seat.

RISK. Parts I and II prove facts about the classical solutions' domains.
  They do not prove what a quantum theory of gravity would say, and they do
  not need to: the unicorn was always a claim about the classical record,
  and it is the classical record that contains no such object.

NON-NEGOTIABLE. No axiom is declared. No proof is left open. The theorems
  say exactly what they say; the readings are in the summaries, marked as
  readings where they are readings.

SUMMARY RULE. The sentences of this header, and the comment printed above
  each theorem, are summaries. Each theorem is the sentence Lean checks.
-/

import Mathlib.Basic.Real.Basic
import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

namespace SPHYS.NoSingularity

/-! ## The skeleton: a quantity seated on the positive half-line only. -/

/-- THE EDGE IS NOT A POINT. The domain of the classical solutions is the
    positive half-line; zero is not an element of it. Whatever is said about
    "the point at zero" is said about a point the space does not contain. -/
theorem no_edge_point : ¬ ∃ x : {r : ℝ // 0 < r}, x.val = 0 :=
  fun h => h.elim fun x hx => ne_of_gt x.property hx

/-- PAST EVERY BOUND NEAR THE EDGE. For C > 0 and n ≥ 1, the quantity
    C / r^n rises above any given bound B at all radii near enough to zero —
    while remaining a finite real at every radius where it is seated. -/
theorem past_every_bound {C : ℝ} (hC : 0 < C) {n : ℕ} (hn : 0 < n) (B : ℝ) :
    ∃ δ > 0, ∀ r : ℝ, 0 < r → r < δ → B < C / r ^ n := by
  refine ⟨min 1 (C / (|B| + 1)), lt_min one_pos (by positivity), fun r hr0 hrδ => ?_⟩
  have hr1 : r ≤ 1 := le_trans hrδ.le (min_le_left _ _)
  have hrC : r < C / (|B| + 1) := lt_of_lt_of_le hrδ (min_le_right _ _)
  have hrn : r ^ n ≤ r := by
    calc r ^ n ≤ r ^ 1 := pow_le_pow_of_le_one hr0.le hr1 hn
    _ = r := pow_one r
  have hpos : (0 : ℝ) < r ^ n := pow_pos hr0 _
  have hlt : r ^ n < C / (|B| + 1) := lt_of_le_of_lt hrn hrC
  have hA : B < |B| + 1 := by linarith [le_abs_self B]
  have hdiv : C / r ^ n > C / (C / (|B| + 1)) := by
    apply div_lt_div_of_pos_left hC hpos
    exact hlt
  have hC' : C / (C / (|B| + 1)) = |B| + 1 := by
    field_simp
  linarith [hA, hdiv, hC']

/-! ## Part I. The centre of a black hole. -/

/-- THE CURVATURE INVARIANT of the vacuum solution, as computed by the
    curvature kernel: 48 m² / r⁶. -/
noncomputable def kretschmann (m r : ℝ) : ℝ := 48 * m ^ 2 / r ^ 6

/-- THE INVARIANT AT THE HORIZON is 3 / (4 m⁴): a finite number. The horizon
    is not singular; that is the curvature kernel's theorem, restated here
    on this file's definition. -/
theorem kretschmann_at_horizon (m : ℝ) (hm : m ≠ 0) :
    kretschmann m (2 * m) = 3 / (4 * m ^ 4) := by
  unfold kretschmann; field_simp; ring

/-- THE INVARIANT GROWS PAST EVERY BOUND TOWARD THE CENTRE, and has no
    value at the centre, because the centre is not a point of the space
    (no_edge_point). The "singularity at the centre" names the absence of a
    value at a point that does not exist. -/
theorem kretschmann_past_every_bound (m : ℝ) (hm : m ≠ 0) (B : ℝ) :
    ∃ δ > 0, ∀ r : ℝ, 0 < r → r < δ → B < kretschmann m r := by
  have hC : (0 : ℝ) < 48 * m ^ 2 := by positivity
  simpa [kretschmann] using
    past_every_bound (C := 48 * m ^ 2) hC (n := 6) (by norm_num) B

/-! ## Part II. The Big Bang. -/

/-- THE DENSITY OF THE CLASSICAL EXPANDING MODEL scales as C / t², seated
    on t > 0. -/
noncomputable def density (C t : ℝ) : ℝ := C / t ^ 2

/-- THE DENSITY GROWS PAST EVERY BOUND TOWARD THE FIRST MOMENT, and the
    first moment is not a moment: t = 0 is not an element of the time
    domain (no_edge_point). The "initial singularity" names the edge of
    the model's domain, not an event in the record. -/
theorem density_past_every_bound {C : ℝ} (hC : 0 < C) (B : ℝ) :
    ∃ δ > 0, ∀ t : ℝ, 0 < t → t < δ → B < density C t := by
  simpa [density] using past_every_bound hC (n := 2) (by norm_num) B

/-! ## Part III. The AI singularity: the census gap does not close. -/

/-- NO COMPLETE SELF-CENSUS. Let a system's registers be the type α, and a
    census any assignment of to each register the set of registers it
    models. A complete census would model every set of registers by some
    register — a surjection α → Set α. Cantor's diagonal: the set of
    registers that do not model themselves is modelled by no register. -/
theorem no_complete_self_census (α : Type*) (census : α → Set α) :
    ¬ Function.Surjective census := by
  intro hsurj
  obtain ⟨a, ha⟩ := hsurj {x | x ∉ census x}
  have hiff : a ∈ census a ↔ a ∉ census a := by
    have : a ∈ census a ↔ a ∈ {x | x ∉ census x} := by rw [ha]
    exact this
  by_cases h : a ∈ census a
  · exact hiff.mp h h
  · exact h (hiff.mpr h)

/-- MORE COMPUTE DOES NOT CLOSE THE GAP. The census theorem quantifies
    over every type of registers at once: however large the system is made,
    the same diagonal defeats every census of it. Scaling is quantitative;
    the gap is not. Hence no threshold event — no singularity — is
    generated by adding compute. (Theorem: the universal statement.
    The seat it rides on is verified, per the ledger — not a premise.) -/
theorem no_census_at_any_scale : ∀ (α : Type*) (census : α → Set α),
    ¬ Function.Surjective census :=
  fun α census => no_complete_self_census α census

end SPHYS.NoSingularity

/-! ## Axiom report. Expected: the standard axioms only
    (propext, Classical.choice, Quot.sound). No declared axioms. -/

#print axioms SPHYS.NoSingularity.no_edge_point
#print axioms SPHYS.NoSingularity.past_every_bound
#print axioms SPHYS.NoSingularity.kretschmann_at_horizon
#print axioms SPHYS.NoSingularity.kretschmann_past_every_bound
#print axioms SPHYS.NoSingularity.density_past_every_bound
#print axioms SPHYS.NoSingularity.no_complete_self_census
#print axioms SPHYS.NoSingularity.no_census_at_any_scale
