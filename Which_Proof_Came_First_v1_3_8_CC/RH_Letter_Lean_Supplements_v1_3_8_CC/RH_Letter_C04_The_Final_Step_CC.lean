/-
RH_Letter_C04_The_Final_Step_CC.lean
Standalone supplement to the RH master (RH_Both_Sides_Formal_Master_v3_0_24_CC.lean, git b272c46).
Claim of the letter (§2 item 6, Box 1, §4 "The final step, first"):

  The archive's final step, rh_of_right : hz → RiemannHypothesis (RhOfRight.lean line 5), is one
  direction of the record's October biconditional RightHalfStripZeroFree ↔ RiemannHypothesis
  (b272c46 line 12459): the same final step, from the bit to the hypothesis.

Design and rules (read before editing):
  · Standalone: imports Mathlib only, never the master. The shared definitions (Point, onLine,
    foldPt, Value, ZetaZeros, RightHalfStripZeroFree, h_read_proved) are copied verbatim from the
    master (b272c46, lines 11054 to 11080, 11145 and 12450); the reflection `zeta_zeros_symm` and
    `band_iff_hypothesis` are the ones compiled in RH_Letter_C01.
  · Non-negotiable: no `axiom`, no `sorry`, no `native_decide`. The #print axioms lines are the
    receipt. Target: Lean 4.19.0, Mathlib v4.19.0.
-/
import Mathlib.NumberTheory.LSeries.RiemannZeta
import Mathlib.NumberTheory.LSeries.Dirichlet

namespace RHLetterC04
open Complex

/-- Points of the complex plane. (master L11054) -/
abbrev Point := ℂ

/-- The critical locus: Re s = 1/2. (master L11057) -/
def onLine (s : Point) : Prop := s.re = 1 / 2

/-- Point reflection from the functional equation: s ↦ 1 - s. (master L11063) -/
def foldPt (s : Point) : Point := 1 - s

abbrev Config := Point → Prop

/-- Critical-line inclusion. (master L11074) -/
def Value (S : Config) : Prop := ∀ s, S s → onLine s

/-- The nontrivial zero set of ζ, from Mathlib's riemannZeta. (master L11080) -/
def ZetaZeros (s : Point) : Prop :=
  riemannZeta s = 0 ∧ (¬∃ n : ℕ, s = -2 * (n + 1)) ∧ s ≠ 1

/-- THE BAND STATEMENT: no nontrivial zero to the right of the critical line. (master L12450) -/
def RightHalfStripZeroFree : Prop :=
  ∀ s : Point, ZetaZeros s → 1 / 2 < s.re → False

/-- Mathlib's RiemannHypothesis is critical-line inclusion of ZetaZeros. (master L11145, verbatim) -/
theorem h_read_proved : RiemannHypothesis ↔ Value ZetaZeros := by
  constructor
  · intro h s ⟨h0, h1, h2⟩
    exact h s h0 h1 h2
  · intro h s h0 h1 h2
    exact h s ⟨h0, h1, h2⟩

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


/-- The archive's hypothesis of rh_of_right, as typed in RhOfRight.lean line 5. -/
def ArchiveHz : Prop := ∀ s : ℂ, 1 / 2 < s.re → s ≠ 1 → riemannZeta s ≠ 0

/-- hz and the band statement state the same thing in two notations. -/
theorem hz_iff_band : ArchiveHz ↔ RightHalfStripZeroFree := by
  constructor
  · intro H s hs h
    exact H s h hs.2.2 hs.1
  · intro B s h hne hz
    refine B s ⟨hz, ?_, hne⟩ h
    rintro ⟨n, rfl⟩
    have hn : (0 : ℝ) ≤ n := n.cast_nonneg
    norm_num at h
    linarith

/-- THE FINAL STEP, proved from the October biconditional: rh_of_right's statement, premise-free. -/
theorem rh_of_right_statement : ArchiveHz → RiemannHypothesis :=
  fun hz => band_iff_hypothesis.mp (hz_iff_band.mp hz)

/-- rh_of_right is one direction of the October biconditional: under hz ↔ band, the archive's
    step and the biconditional's band → hypothesis direction are the same implication. -/
theorem final_step_is_one_direction_of_the_biconditional :
    (ArchiveHz → RiemannHypothesis) ↔ (RightHalfStripZeroFree → RiemannHypothesis) :=
  ⟨fun f b => f (hz_iff_band.mpr b), fun g h => g (hz_iff_band.mp h)⟩

end RHLetterC04

#print axioms RHLetterC04.band_iff_hypothesis
#print axioms RHLetterC04.hz_iff_band
#print axioms RHLetterC04.rh_of_right_statement
#print axioms RHLetterC04.final_step_is_one_direction_of_the_biconditional
