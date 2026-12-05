/-
RH_Letter_C07_The_Bit_Is_Distinct_From_The_Hypothesis_CC.lean
Standalone supplement to the RH master (RH_Both_Sides_Formal_Master_v3_0_24_CC.lean, git b272c46).
Claim of the letter (§1):

  The bit, the band statement RightHalfStripZeroFree, is a statement distinct from the hypothesis
  and proved equivalent to it through the reflection across the critical line; the posit, the
  bridge, is the hypothesis as a fixed-point statement.

  Stated for an arbitrary configuration M: the bridge form is equivalent to critical-line
  inclusion for EVERY M (it is notation for the hypothesis), while the band form is not (the
  configuration {1/4} satisfies the band and lies off the line); the band form becomes the
  hypothesis exactly for configurations closed under the reflection, and the zero set is one.

Design and rules (read before editing):
  · Standalone: imports Mathlib only, never the master. The record block (Point, onLine, fold,
    foldPt, reg, Config, Closed, Value, LeastErasure, ZetaZeros, Rec, twins_zeta, h_read_proved,
    h_id_proved, record_has_least_erasure, transport_zeta, cargo_at_zeros and their lemmas) is
    copied verbatim from the master, b272c46, lines 11054 to 11213. The band statement is master
    line 12450; the reflection `zeta_zeros_symm` and `band_iff_hypothesis` are those of RH_Letter_C01.
  · Non-negotiable: no `axiom`, no `sorry`, no `native_decide`. The #print axioms lines are the
    receipt. Target: Lean 4.19.0, Mathlib v4.19.0.
-/
import Mathlib.NumberTheory.LSeries.RiemannZeta
import Mathlib.NumberTheory.LSeries.Dirichlet

namespace RHLetterC07
open Complex

/-! ### The record block, verbatim from b272c46 lines 11054 to 11213 -/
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

/-- The nontrivial zero set of the completed zeta function Λ(s). -/
def CompletedZetaZeros (s : Point) : Prop :=
  completedRiemannZeta s = 0 ∧ s ≠ 0 ∧ s ≠ 1

/-- Conjugate reflection is an involution on ℂ. -/
theorem fold_involutive (s : Point) : fold (fold s) = s := by
  simp only [fold, star_sub, star_one, star_star, sub_sub_cancel]

/-- Point reflection fixes the real part if and only if the point lies on the critical line. -/
theorem foldPt_re_fixed_iff (s : Point) : (foldPt s).re = s.re ↔ onLine s := by
  unfold foldPt onLine
  simp only [sub_re, one_re]
  constructor <;> intro h <;> linarith

/-- Symmetry of the completed zero set under s ↦ 1 - s from Mathlib's functional equation. -/
theorem completed_zeta_zeros_symm (s : Point) (h : CompletedZetaZeros s) :
    CompletedZetaZeros (foldPt s) := by
  rcases h with ⟨hz, h0, h1⟩
  refine ⟨?_, sub_ne_zero.mpr h1.symm, ?_⟩
  · show completedRiemannZeta (1 - s) = 0
    rw [completedRiemannZeta_one_sub]
    exact hz
  · show (1 : Point) - s ≠ 1
    intro hcon
    apply h0
    have h2 := congrArg (fun x : Point => (1 : Point) - x) hcon
    simpa using h2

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

/-- Mathlib's RiemannHypothesis is definitionally equivalent to critical-line inclusion of ZetaZeros. -/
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

/-- Every retracted image is closed under conjugate reflection. -/
theorem record_closed (S : Config) : Closed (Rec S) := by
  intro q ⟨p, hp, hpq⟩
  exact ⟨p, hp, by rw [← hpq, fold_reg p]⟩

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

/-- Canonical fixed-point witness bundle at the retracted image Rec S. -/
noncomputable def formal_act (S : Config) : ActualZeros :=
  ⟨Rec S, record_closed S, record_has_least_erasure S⟩

/-- Every fixed-point witness bundle satisfies critical-line inclusion. -/
theorem value_from_the_act (Z : ActualZeros) : Value Z.zeros :=
  fun s hs => (reg_eq_self_iff s).mp (Z.supply s hs)

/-- At the retracted image Rec S, existence of a fixed-point witness bundle coincides with Value (Rec S). -/
theorem identification_is_the_proof (S : Config) :
    (∃ Z : ActualZeros, Z.zeros = Rec S) ↔ Value (Rec S) := by
  constructor
  · intro ⟨Z, hZ⟩
    exact hZ ▸ value_from_the_act Z
  · intro _
    exact ⟨formal_act S, rfl⟩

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

/-! ### The band statement and the reflection (master L12450; RH_Letter_C01) -/
/-- THE BAND STATEMENT: no nontrivial zero to the right of the critical line. (master L12450) -/
def RightHalfStripZeroFree : Prop :=
  ∀ s : Point, ZetaZeros s → 1 / 2 < s.re → False

/-- THE REFLECTION. The nontrivial zero set is closed under s ↦ 1 - s, by the functional equation
    Λ(1 - s) = Λ(s) of the completed zeta function. -/
theorem zeta_zeros_symm {s : Point} (hz : ZetaZeros s) : ZetaZeros (foldPt s) := by
  obtain ⟨hz0, hz1, hz2⟩ := hz
  have hs0 : s ≠ 0 := by
    rintro rfl
    rw [riemannZeta_zero] at hz0
    norm_num at hz0
  have hG : Gammaℝ s ≠ 0 := by
    intro hg
    obtain ⟨n, hn⟩ := Complex.Gammaℝ_eq_zero_iff.mp hg
    rcases n with _ | n
    · exact hs0 (by simpa using hn)
    · exact hz1 ⟨n, by rw [hn]; push_cast; ring⟩
  have hc : completedRiemannZeta s = 0 := by
    rw [riemannZeta_def_of_ne_zero hs0, div_eq_zero_iff] at hz0
    exact hz0.resolve_right hG
  have h1s : (1 : ℂ) - s ≠ 0 := sub_ne_zero.mpr (Ne.symm hz2)
  refine ⟨?_, ?_, ?_⟩
  · show riemannZeta (1 - s) = 0
    rw [riemannZeta_def_of_ne_zero h1s, completedRiemannZeta_one_sub, hc, zero_div]
  · rintro ⟨m, hm⟩
    have hm' : (1 : ℂ) - s = -2 * ((m : ℂ) + 1) := hm
    have hs : s = 2 * ((m : ℂ) + 1) + 1 := by linear_combination -hm'
    have hre : 1 < s.re := by
      rw [hs]
      simp
      have : (0 : ℝ) ≤ (m : ℝ) := Nat.cast_nonneg m
      linarith
    exact riemannZeta_ne_zero_of_one_lt_re hre hz0
  · intro hcon
    have hcon' : (1 : ℂ) - s = 1 := hcon
    exact hs0 (by linear_combination -hcon')

/-- THE FORM: the band statement is the hypothesis. No premise. -/
theorem band_iff_hypothesis : RightHalfStripZeroFree ↔ RiemannHypothesis := by
  rw [h_read_proved]
  constructor
  · intro h s hs
    have h1 : s.re ≤ 1 / 2 := by
      by_contra hgt
      push_neg at hgt
      exact h s hs hgt
    have h2 : (foldPt s).re ≤ 1 / 2 := by
      by_contra hgt
      push_neg at hgt
      exact h (foldPt s) (zeta_zeros_symm hs) hgt
    have h3 : (foldPt s).re = 1 - s.re := by simp [foldPt]
    unfold onLine
    linarith
  · intro hv s hs hgt
    have h := hv s hs
    unfold onLine at h
    linarith


/-- THE POSIT IS THE HYPOTHESIS IN FIXED-POINT FORM (zeta_ra_loop, first leg; master L11413 to L11420):
    the bridge `LeastErasure (Rec ZetaZeros) → LeastErasure ZetaZeros` is equivalent to RiemannHypothesis. -/
theorem zeta_ra_loop_first_leg :
    (LeastErasure (Rec ZetaZeros) → LeastErasure ZetaZeros) ↔ RiemannHypothesis :=
  (transport_zeta ZetaZeros).trans h_read_proved.symm

/-- THE VALUE FROM THE POSIT (master L11435): the hypothesis from the declared bridge, in one term. -/
theorem rh_from_the_cargo_loop
    (h_bridge : LeastErasure (Rec ZetaZeros) → LeastErasure ZetaZeros) : RiemannHypothesis :=
  zeta_ra_loop_first_leg.mp h_bridge

/-- The band statement for an arbitrary configuration. At ZetaZeros it is RightHalfStripZeroFree. -/
def BandFree (M : Config) : Prop := ∀ s : Point, M s → 1 / 2 < s.re → False

/-- Closed under the point reflection s ↦ 1 - s. -/
def ClosedPt (M : Config) : Prop := ∀ s, M s → M (foldPt s)

theorem band_at_zeros_is_the_bit : BandFree ZetaZeros ↔ RightHalfStripZeroFree := Iff.rfl

/-- The bridge form is uniform: for every configuration it is critical-line inclusion. -/
theorem bridge_face_is_uniform :
    ∀ M : Config, (LeastErasure (Rec M) → LeastErasure M) ↔ Value M :=
  transport_zeta

/-- The band form is not uniform: {1/4} is band-free and off the line. -/
theorem band_face_is_not_uniform : ¬ ∀ M : Config, (BandFree M ↔ Value M) := by
  intro h
  have hb : BandFree (fun s => s = (1 / 4 : ℂ)) := by
    intro s hs hre
    subst hs
    norm_num at hre
  have hv := (h (fun s => s = (1 / 4 : ℂ))).mp hb (1 / 4 : ℂ) rfl
  unfold onLine at hv
  norm_num at hv

/-- The band form needs the reflection: on reflection-closed configurations it is the line. -/
theorem band_face_needs_the_reflection (M : Config) (hM : ClosedPt M) : BandFree M ↔ Value M := by
  constructor
  · intro h s hs
    have h1 : s.re ≤ 1 / 2 := by
      by_contra hgt
      push_neg at hgt
      exact h s hs hgt
    have h2 : (foldPt s).re ≤ 1 / 2 := by
      by_contra hgt
      push_neg at hgt
      exact h (foldPt s) (hM s hs) hgt
    have h3 : (foldPt s).re = 1 - s.re := by simp [foldPt]
    unfold onLine
    linarith
  · intro hv s hs hgt
    have h := hv s hs
    unfold onLine at h
    linarith

/-- The zero set is reflection-closed by the functional equation. -/
theorem zeta_zeros_closed_pt : ClosedPt ZetaZeros := fun _ hz => zeta_zeros_symm hz

/-- At the zeros, the bit is the hypothesis through the reflection. -/
theorem band_iff_rh_through_the_reflection : RightHalfStripZeroFree ↔ RiemannHypothesis :=
  (band_face_needs_the_reflection ZetaZeros zeta_zeros_closed_pt).trans h_read_proved.symm

end RHLetterC07

#print axioms RHLetterC07.band_iff_hypothesis
#print axioms RHLetterC07.bridge_face_is_uniform
#print axioms RHLetterC07.band_face_is_not_uniform
#print axioms RHLetterC07.band_face_needs_the_reflection
#print axioms RHLetterC07.zeta_zeros_closed_pt
#print axioms RHLetterC07.band_iff_rh_through_the_reflection
