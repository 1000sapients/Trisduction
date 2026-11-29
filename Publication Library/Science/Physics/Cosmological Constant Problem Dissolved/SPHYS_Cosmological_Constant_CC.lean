/-
  SPHYS_Cosmological_Constant_CC.lean · v1.0.0 · the kernel of the paper "Cosmological Constant Problem Dissolved as
  a New Mathematical Theorem". Lean 4 with Mathlib. Claude-coded (_CC), written under the direct supervision of the
  author.

  RATIONALE. Quantum field theory is said to predict a vacuum energy some 10^120 times the measured cosmological
    constant. The kernel locates three errors in that prediction and proves each one. Error one: the zero-point sum
    under a cut-off is not a level of the vacuum at all, since a level is the one stress every boost leaves unchanged
    and the cut-off sum is radiation in the frame of the cut-off. Error two: the frame-free form of the sum enters the
    field equation only through its total with the vacuum term, and it takes every value as the scale runs, so it
    names no number. Error three: a level is a well's depth, and no registration reads a depth; what a record
    registers, and what every measurement of vacuum energy reads, is a drop, a difference carried by matter.
  DESIGN.
    Parts I to III   carried from the kernel of "No Time Machine as a New Mathematical Theorem" (repository commit
                     b384749), which carries the kernel of "The Arrow Has Two Branches" (commit bf03609) in its form
                     patched for Lean 4.33.1: the energy of one domain, the step of the record, the heat released,
                     the_drop_at_switching, a_switch_costs_at_least_two, heat_monotone. Every statement, definition and
                     proof unchanged.
    Part IV          (LEVEL) the record on a raised level: releasedBy, heatBy, raised, the_level_registers_nothing,
                     no_history_reads_the_level, the_drop_is_the_same_on_every_level,
                     a_transition_registers_on_every_level, no_registration_reads_the_depth.
    Part V           (STRESS) a stress in the plane of a boost: boostS, level, the_level_is_frame_free,
                     a_frame_free_stress_is_the_level, the_level_has_no_null_energy, a_level_adds_no_null_energy,
                     frame_free_iff_no_null_energy; the stress of a scalar field, scalarStress,
                     a_constant_in_the_potential_is_a_level, a_field_resting_in_a_well_is_a_level,
                     a_moving_field_is_no_level.
    Part VI          (CUTOFF) the zero-point sum under a cut-off: zeroPoint, the_cut_off_vacuum_weighs_like_matter,
                     the_cut_off_vacuum_is_no_cosmological_constant, the_cut_off_vacuum_is_radiation,
                     a_moving_observer_finds_more, the_cut_off_vacuum_is_radiation_in_three_dimensions; with mass in
                     three dimensions, zeroPoint3, the_cut_off_vacuum_weighs_like_matter_in_three_dimensions,
                     the_cut_off_vacuum_is_no_cosmological_constant_in_three_dimensions; the limits,
                     the_cut_off_pressure_is_never_negative, a_limit_of_cut_off_vacua_is_no_level,
                     a_limit_of_massless_cut_off_vacua_is_radiation.
    Part VII         (SUM) the field equation with a vacuum term and a level: fieldEq, only_the_sum_is_measured,
                     a_level_is_a_vacuum_term, every_value_of_the_level_is_a_choice_of_scheme, solutions,
                     no_observation_reads_the_level, a_conserved_level_is_constant, scaleLevel (a field of n states,
                     weighted with the sign of its statistics), the_split_takes_every_value, speciesLevel,
                     the_total_split_takes_every_value, a_massless_field_adds_no_level,
                     the_measured_equation_does_not_run.
    Part VIII        (DIFF) what is measured: the_casimir_stress_is_no_level, the_casimir_stress_along_the_plates,
                     the_casimir_tensor_is_not_the_metric, a_bound_shift_is_no_level, a_bound_shift_weighs_as_mass.
    Part IX          (CCP) the capstone the_cosmological_constant_problem_dissolved.
  CHECKED. This file compiles on Lean 4.33.1 with Mathlib with no error and no warning, and every #print axioms line,
    the capstone included, depends on exactly [propext, Classical.choice, Quot.sound]. As first authored, with the step
    of the PATCH note below at (-2), it compiled on Lean 4.19.0 with no error and four style notes of the linter
    unnecessarySeqFocus, one at each lemma of Parts I and II whose closing step is re-pointed for Lean 4.33.1.
  PATCH (2026-11-29, for Lean 4.33.1; the check the RISKS note below calls for). One tactic step re-pointed, in
    CUTOFF.the_cut_off_vacuum_is_radiation_in_three_dimensions: the closing step linear_combination (-2) * hsq
    becomes linear_combination (-1) * hsq, because this toolchain's field_simp clears the denominators once, not
    twice. No statement, definition or other proof changed. With this step the whole file compiles on Lean 4.33.1
    with Mathlib with no error and no warning, and every #print axioms line, the capstone included, depends on
    exactly [propext, Classical.choice, Quot.sound]. The as-authored text is preserved in the original bundle.
  STANDING. Read, not proved, each at its grade in the record: that the stress of the vacuum at a point is a symmetric
    tensor, read in the plane of a boost; that a mode of a free field carries half its frequency as zero-point energy
    and k^2 / (2 ω) as pressure; that the frame-free regularization of the sum, at one loop for free fields, has the
    form of scaleLevel, a field of n states weighted with the sign of its statistics; that the stress of a scalar
    field has the canonical form of scalarStress; that the law of gravity is Einstein's with a free vacuum term,
    proved in "Gravity and Quantum Gravity as a Machine-Checked Mathematical Theorem"; that a record registers what
    it releases as heat; that a transition of the vacuum between two wells is a switch of the carried kind; that a
    bound shift moves with the body that carries it; the Casimir stress tensor.
  NON-NEGOTIABLE. No axiom declared, no sorry, no native_decide. Every statement and definition of the carried block
    is the record's own. Every capstone is pinned by #print axioms. Definitions close by simp only, never by unfold,
    in the new parts where a definition is opened inside a proof of a statement about it.
  RISKS. The stress is read in one plane of a boost; the three-dimensional statement is the pressure along an axis
    over a set of wave vectors closed under the turn of the axes. A closing step that runs field_simp and then
    linear_combination depends on how field_simp clears denominators, which changes between toolchains: the one step
    the PATCH note re-points closes at (-1) on Lean 4.33.1 and at (-2) on Lean 4.19.0. The file is pinned to 4.33.1;
    run it on that toolchain before any edit is pinned.
-/
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.Analysis.Complex.Basic
import Mathlib.Tactic.Positivity
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.Analysis.InnerProductSpace.Calculus
import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.LinearAlgebra.CrossProduct
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Convert


namespace SPHYS.Arrow
open Real Matrix

/-! ## Part I. The energy of the domain, field along the axis -/

/-- Energy of one domain in units of twice the anisotropy energy: `θ` is the angle of the moment from the axis,
`h` the field along the axis in units of the anisotropy field. -/
noncomputable def energy (h θ : ℝ) : ℝ := sin θ ^ 2 / 2 - h * cos θ
/-- Its slope in the angle. -/
noncomputable def slope (h θ : ℝ) : ℝ := sin θ * cos θ + h * sin θ
/-- Its stiffness: the slope of the slope. -/
noncomputable def stiffness (h θ : ℝ) : ℝ := cos θ ^ 2 - sin θ ^ 2 + h * cos θ

theorem energy_hasDerivAt (h θ : ℝ) : HasDerivAt (energy h) (slope h θ) θ := by
  have h1 := ((hasDerivAt_sin θ).pow 2).div_const 2
  have h2 := (hasDerivAt_cos θ).const_mul h
  have := h1.sub h2
  convert this using 1 <;> first
    | rfl
    | (simp only [slope]; ring)

theorem slope_hasDerivAt (h θ : ℝ) : HasDerivAt (slope h) (stiffness h θ) θ := by
  have h1 := (hasDerivAt_sin θ).mul (hasDerivAt_cos θ)
  have h2 := (hasDerivAt_sin θ).const_mul h
  have := h1.add h2
  convert this using 1 <;> first
    | rfl
    | (simp only [stiffness]; ring)

/-- The two states along the axis are stationary at every field. -/
theorem the_axis_is_stationary (h : ℝ) : slope h 0 = 0 ∧ slope h π = 0 := by simp [slope]

theorem stiffness_on_the_axis (h : ℝ) : stiffness h 0 = 1 + h ∧ stiffness h π = 1 - h := by
  refine ⟨by simp [stiffness], ?_⟩
  simp [stiffness]; ring

/-- The energy above the aligned state, factored. -/
theorem energy_above_aligned (h θ : ℝ) :
    energy h θ - energy h 0 = (1 - cos θ) * ((1 + cos θ) / 2 + h) := by
  have := sin_sq_add_cos_sq θ
  simp only [energy, sin_zero, cos_zero]; nlinarith

theorem energy_above_reversed (h θ : ℝ) :
    energy h θ - energy h π = (1 + cos θ) * ((1 - cos θ) / 2 - h) := by
  have := sin_sq_add_cos_sq θ
  simp only [energy, sin_pi, cos_pi]; nlinarith

/-- With the field above minus one, the aligned state is a minimum over every angle near it:
every angle whose cosine exceeds `-1 - 2h`. With the field at zero or above, that is every angle. -/
theorem aligned_is_a_minimum {h θ : ℝ} (hc : -1 - 2 * h ≤ cos θ) : energy h 0 ≤ energy h θ := by
  have h1 := energy_above_aligned h θ
  have h2 : 0 ≤ 1 - cos θ := by linarith [cos_le_one θ]
  have h3 : 0 ≤ (1 + cos θ) / 2 + h := by linarith
  nlinarith [mul_nonneg h2 h3]

/-- With the field below minus one, the aligned state is the maximum over every angle: its well is gone. -/
theorem aligned_is_a_maximum {h : ℝ} (hh : h ≤ -1) (θ : ℝ) : energy h θ ≤ energy h 0 := by
  have h1 := energy_above_aligned h θ
  have h2 : 0 ≤ 1 - cos θ := by linarith [cos_le_one θ]
  have h3 : (1 + cos θ) / 2 + h ≤ 0 := by linarith [cos_le_one θ]
  nlinarith [mul_nonneg h2 (neg_nonneg.mpr h3)]

theorem reversed_is_a_minimum {h θ : ℝ} (hc : cos θ ≤ 1 - 2 * h) : energy h π ≤ energy h θ := by
  have h1 := energy_above_reversed h θ
  have h2 : 0 ≤ 1 + cos θ := by linarith [neg_one_le_cos θ]
  have h3 : 0 ≤ (1 - cos θ) / 2 - h := by linarith
  nlinarith [mul_nonneg h2 h3]

theorem reversed_is_a_maximum {h : ℝ} (hh : 1 ≤ h) (θ : ℝ) : energy h θ ≤ energy h π := by
  have h1 := energy_above_reversed h θ
  have h2 : 0 ≤ 1 + cos θ := by linarith [neg_one_le_cos θ]
  have h3 : (1 - cos θ) / 2 - h ≤ 0 := by linarith [neg_one_le_cos θ]
  nlinarith [mul_nonneg h2 (neg_nonneg.mpr h3)]

/-- A well: a stationary state with positive stiffness. -/
def Well (h θ : ℝ) : Prop := slope h θ = 0 ∧ 0 < stiffness h θ

/-- Both states along the axis are wells exactly when the field lies strictly between minus one and one. -/
theorem both_wells_exactly_inside (h : ℝ) : (Well h 0 ∧ Well h π) ↔ -1 < h ∧ h < 1 := by
  obtain ⟨s0, sp⟩ := the_axis_is_stationary h
  obtain ⟨k0, kp⟩ := stiffness_on_the_axis h
  unfold Well; rw [s0, sp, k0, kp]
  constructor
  · rintro ⟨⟨-, a⟩, -, b⟩; constructor <;> linarith
  · rintro ⟨a, b⟩; exact ⟨⟨rfl, by linarith⟩, rfl, by linarith⟩

/-- Inside, one field carries two wells with opposite moments: the field does not fix the state. -/
theorem the_field_does_not_fix_the_state {h : ℝ} (h1 : -1 < h) (h2 : h < 1) :
    Well h 0 ∧ Well h π ∧ cos 0 ≠ cos π := by
  obtain ⟨a, b⟩ := (both_wells_exactly_inside h).mpr ⟨h1, h2⟩
  exact ⟨a, b, by simp; norm_num⟩

/-- The energy that the reversed state stands above the aligned one is twice the field. At the field one,
where the reversed well ends, it is two. -/
theorem the_drop_at_switching (h : ℝ) : energy h π - energy h 0 = 2 * h := by
  simp [energy]; ring

/-! ## Part II. The field at an angle -/

/-- Energy with a field of components `hx` along the axis and `hy` across it. -/
noncomputable def energy2 (hx hy θ : ℝ) : ℝ := sin θ ^ 2 / 2 - hx * cos θ - hy * sin θ
noncomputable def slope2 (hx hy θ : ℝ) : ℝ := sin θ * cos θ + hx * sin θ - hy * cos θ
noncomputable def stiffness2 (hx hy θ : ℝ) : ℝ := cos θ ^ 2 - sin θ ^ 2 + hx * cos θ + hy * sin θ

theorem energy2_hasDerivAt (hx hy θ : ℝ) : HasDerivAt (energy2 hx hy) (slope2 hx hy θ) θ := by
  have h1 := ((hasDerivAt_sin θ).pow 2).div_const 2
  have h2 := (hasDerivAt_cos θ).const_mul hx
  have h3 := (hasDerivAt_sin θ).const_mul hy
  have := (h1.sub h2).sub h3
  convert this using 1 <;> first
    | rfl
    | (simp only [slope2]; ring)

theorem slope2_hasDerivAt (hx hy θ : ℝ) : HasDerivAt (slope2 hx hy) (stiffness2 hx hy θ) θ := by
  have h1 := (hasDerivAt_sin θ).mul (hasDerivAt_cos θ)
  have h2 := (hasDerivAt_sin θ).const_mul hx
  have h3 := (hasDerivAt_cos θ).const_mul hy
  have := (h1.add h2).sub h3
  convert this using 1 <;> first
    | rfl
    | (simp only [stiffness2]; ring)

/-- The switching curve. At the field `(-cos³ θ, sin³ θ)` the state at angle `θ` is stationary and has lost its
stiffness: a well ends there. -/
theorem the_switching_curve (θ : ℝ) :
    slope2 (-cos θ ^ 3) (sin θ ^ 3) θ = 0 ∧ stiffness2 (-cos θ ^ 3) (sin θ ^ 3) θ = 0 := by
  have h := sin_sq_add_cos_sq θ
  constructor
  · unfold slope2
    have : sin θ * cos θ + -cos θ ^ 3 * sin θ - sin θ ^ 3 * cos θ
        = sin θ * cos θ * (1 - (sin θ ^ 2 + cos θ ^ 2)) := by ring
    rw [this, h]; ring
  · unfold stiffness2
    have : cos θ ^ 2 - sin θ ^ 2 + -cos θ ^ 3 * cos θ + sin θ ^ 3 * sin θ
        = (cos θ ^ 2 - sin θ ^ 2) * (1 - (sin θ ^ 2 + cos θ ^ 2)) := by ring
    rw [this, h]; ring

/-- Conversely, a field at which the state at `θ` is stationary without stiffness is that field. -/
theorem only_the_switching_curve {hx hy θ : ℝ} (h1 : slope2 hx hy θ = 0) (h2 : stiffness2 hx hy θ = 0) :
    hx = -cos θ ^ 3 ∧ hy = sin θ ^ 3 := by
  have h := sin_sq_add_cos_sq θ
  unfold slope2 at h1; unfold stiffness2 at h2
  constructor
  · -- hx = hx (s² + c²) = s (hx s) + c (hx c)
    have e1 : hx = sin θ * (hx * sin θ - hy * cos θ) + cos θ * (hx * cos θ + hy * sin θ) := by
      have : sin θ * (hx * sin θ - hy * cos θ) + cos θ * (hx * cos θ + hy * sin θ)
          = hx * (sin θ ^ 2 + cos θ ^ 2) := by ring
      rw [this, h, mul_one]
    have a : hx * sin θ - hy * cos θ = -(sin θ * cos θ) := by linarith
    have b : hx * cos θ + hy * sin θ = -(cos θ ^ 2 - sin θ ^ 2) := by linarith
    rw [e1, a, b]; ring
  · have e1 : hy = sin θ * (hx * cos θ + hy * sin θ) - cos θ * (hx * sin θ - hy * cos θ) := by
      have : sin θ * (hx * cos θ + hy * sin θ) - cos θ * (hx * sin θ - hy * cos θ)
          = hy * (sin θ ^ 2 + cos θ ^ 2) := by ring
      rw [this, h, mul_one]
    have a : hx * sin θ - hy * cos θ = -(sin θ * cos θ) := by linarith
    have b : hx * cos θ + hy * sin θ = -(cos θ ^ 2 - sin θ ^ 2) := by linarith
    rw [e1, a, b]; ring

/-- The curve is an astroid: the squares of the components, as cubes of `cos² θ` and `sin² θ`, have
cube roots that sum to one. -/
theorem the_switching_curve_is_an_astroid (θ : ℝ) :
    (-cos θ ^ 3) ^ 2 = (cos θ ^ 2) ^ 3 ∧ (sin θ ^ 3) ^ 2 = (sin θ ^ 2) ^ 3 ∧ cos θ ^ 2 + sin θ ^ 2 = 1 := by
  refine ⟨by ring, by ring, ?_⟩
  linarith [sin_sq_add_cos_sq θ]

/-- With the field across the axis, the energy is a square in the sine of the angle. -/
theorem across_the_axis (hy θ : ℝ) : energy2 0 hy θ = (sin θ - hy) ^ 2 / 2 - hy ^ 2 / 2 := by
  unfold energy2; ring

/-- Across the axis the two wells have one energy: the angle and its mirror in the axis across. -/
theorem across_the_axis_the_two_wells_have_one_energy (hy θ : ℝ) :
    energy2 0 hy (π - θ) = energy2 0 hy θ := by
  simp [energy2, sin_pi_sub]

/-- Across the axis, an angle whose sine is the field is a minimum over every angle. -/
theorem across_the_axis_minimum {hy θ : ℝ} (h : sin θ = hy) (φ : ℝ) : energy2 0 hy θ ≤ energy2 0 hy φ := by
  rw [across_the_axis, across_the_axis, h]
  nlinarith [sq_nonneg (sin φ - hy)]

/-- At the field one across the axis the two wells meet: the moment has no part along the axis, and the angle
and its mirror carry one moment. No energy is released there. -/
theorem at_the_cusp_the_wells_meet {θ : ℝ} (h : sin θ = 1) : cos θ = 0 ∧ cos (π - θ) = cos θ := by
  have h2 := sin_sq_add_cos_sq θ
  have c : cos θ = 0 := by
    have : cos θ ^ 2 = 0 := by rw [h] at h2; linarith
    exact pow_eq_zero_iff (two_ne_zero) |>.mp this
  exact ⟨c, by rw [cos_pi_sub, c, neg_zero]⟩

/-! ## Part III. The record of the domain -/

/-- One step of the record: the state `true` is the aligned well, `false` the reversed one. A well that the
field has ended is left; a well that stands is kept. -/
noncomputable def step (h : ℝ) (s : Bool) : Bool := if 1 ≤ h then true else if h ≤ -1 then false else s

theorem a_weak_field_keeps {h : ℝ} (h1 : -1 < h) (h2 : h < 1) (s : Bool) : step h s = s := by
  unfold step; rw [if_neg (not_le.mpr h2), if_neg (not_le.mpr h1)]

/-- A strong field sends both states to one: the bit is erased. -/
theorem a_strong_field_erases {h : ℝ} (hh : 1 ≤ h) : step h true = step h false := by
  unfold step; rw [if_pos hh, if_pos hh]

/-- No map undoes the reset. -/
theorem no_map_undoes_the_reset {h : ℝ} (hh : 1 ≤ h) : ¬ ∃ g : Bool → Bool, ∀ s, g (step h s) = s := by
  rintro ⟨g, hg⟩
  have a := hg true; have b := hg false
  rw [a_strong_field_erases hh] at a
  exact absurd (a.symm.trans b) (by decide)

/-- The energy released at a step: the energy of the state left minus that of the state reached, at the field
of the step. The energies are values of `energy`. -/
noncomputable def angle (s : Bool) : ℝ := if s then 0 else π
noncomputable def released (h : ℝ) (s : Bool) : ℝ := energy h (angle s) - energy h (angle (step h s))

theorem released_nonneg (h : ℝ) (s : Bool) : 0 ≤ released h s := by
  unfold released step
  by_cases h1 : 1 ≤ h
  · rw [if_pos h1]; cases s
    · have := the_drop_at_switching h; simp only [angle, Bool.false_eq_true, if_false, if_true]; linarith
    · simp [angle]
  · rw [if_neg h1]
    by_cases h2 : h ≤ -1
    · rw [if_pos h2]; cases s
      · simp [angle]
      · have := the_drop_at_switching h; simp only [angle, Bool.false_eq_true, if_false, if_true]; linarith
    · rw [if_neg h2]; simp

/-- A step that changes the state releases at least two units. -/
theorem a_switch_costs_at_least_two {h : ℝ} {s : Bool} (hs : step h s ≠ s) : 2 ≤ released h s := by
  unfold released
  unfold step at hs ⊢
  by_cases h1 : 1 ≤ h
  · rw [if_pos h1] at hs ⊢; cases s
    · have := the_drop_at_switching h; simp only [angle, Bool.false_eq_true, if_false, if_true]; linarith
    · exact absurd rfl hs
  · rw [if_neg h1] at hs ⊢
    by_cases h2 : h ≤ -1
    · rw [if_pos h2] at hs ⊢; cases s
      · exact absurd rfl hs
      · have := the_drop_at_switching h; simp only [angle, Bool.false_eq_true, if_false, if_true]; linarith
    · rw [if_neg h2] at hs; exact absurd rfl hs

/-- The record after a history of fields, and the energy released along it. -/
noncomputable def run (h : ℕ → ℝ) (s0 : Bool) : ℕ → Bool
  | 0 => s0
  | n + 1 => step (h n) (run h s0 n)
noncomputable def heat (h : ℕ → ℝ) (s0 : Bool) : ℕ → ℝ
  | 0 => 0
  | n + 1 => heat h s0 n + released (h n) (run h s0 n)

theorem heat_monotone (h : ℕ → ℝ) (s0 : Bool) (n : ℕ) : heat h s0 n ≤ heat h s0 (n + 1) := by
  show heat h s0 n ≤ heat h s0 n + released (h n) (run h s0 n)
  linarith [released_nonneg (h n) (run h s0 n)]

/-- A cycle: two steps that change the state, one after the other. It releases at least four units. -/
theorem a_cycle_costs_at_least_four (h : ℕ → ℝ) (s0 : Bool) (n : ℕ)
    (c1 : run h s0 (n + 1) ≠ run h s0 n) (c2 : run h s0 (n + 2) ≠ run h s0 (n + 1)) :
    heat h s0 n + 4 ≤ heat h s0 (n + 2) := by
  have a := a_switch_costs_at_least_two (h := h n) (s := run h s0 n) c1
  have b := a_switch_costs_at_least_two (h := h (n + 1)) (s := run h s0 (n + 1)) c2
  show heat h s0 n + 4 ≤ heat h s0 n + released (h n) (run h s0 n) + released (h (n + 1)) (run h s0 (n + 1))
  linarith

end SPHYS.Arrow

/-! ## Part IV. The level of a record and its drop -/

namespace LEVEL
open SPHYS.Arrow

/-- The heat a step releases, read off an energy assignment `E` of the domain: the energy of the state left minus
    that of the state reached, at the field of the step. With `E = energy` it is `released`. -/
noncomputable def releasedBy (E : ℝ → ℝ → ℝ) (h : ℝ) (s : Bool) : ℝ :=
  E h (angle s) - E h (angle (step h s))

/-- The heat a history releases after `n` steps, read off the energy assignment `E`. -/
noncomputable def heatBy (E : ℝ → ℝ → ℝ) (h : ℕ → ℝ) (s0 : Bool) : ℕ → ℝ
  | 0 => 0
  | n + 1 => heatBy E h s0 n + releasedBy E (h n) (run h s0 n)

/-- The record's own energy gives the record's own heat. -/
theorem heatBy_energy (h : ℕ → ℝ) (s0 : Bool) : ∀ n, heatBy energy h s0 n = heat h s0 n
  | 0 => rfl
  | n + 1 => by
      show heatBy energy h s0 n + releasedBy energy (h n) (run h s0 n) = heat h s0 n + released (h n) (run h s0 n)
      rw [heatBy_energy h s0 n]
      rfl

/-- The domain standing on a level raised by `c`: the energy of every state plus one and the same constant. -/
noncomputable def raised (c h θ : ℝ) : ℝ := energy h θ + c

/-- THE LEVEL REGISTERS NOTHING, at one step: raising the energy of every state by the same constant leaves the heat
    of every step unchanged. -/
theorem the_level_registers_nothing (c h : ℝ) (s : Bool) : releasedBy (raised c) h s = released h s := by
  simp only [releasedBy, raised, released]
  ring

/-- NO HISTORY READS THE LEVEL: along every history the heat released after every step is the same on every
    level. -/
theorem no_history_reads_the_level (c : ℝ) (h : ℕ → ℝ) (s0 : Bool) :
    ∀ n, heatBy (raised c) h s0 n = heat h s0 n
  | 0 => rfl
  | n + 1 => by
      show heatBy (raised c) h s0 n + releasedBy (raised c) (h n) (run h s0 n) =
        heat h s0 n + released (h n) (run h s0 n)
      rw [no_history_reads_the_level c h s0 n, the_level_registers_nothing]

/-- THE DROP IS THE SAME ON EVERY LEVEL: the reversed well stands above the aligned one by twice the field, whatever
    constant the level carries. -/
theorem the_drop_is_the_same_on_every_level (c h : ℝ) : raised c h Real.pi - raised c h 0 = 2 * h := by
  have := the_drop_at_switching h
  simp only [raised]
  linarith

/-- A TRANSITION BETWEEN WELLS REGISTERS ITS DROP on every level: a step that changes the state releases at least two
    units, whatever constant the level carries. -/
theorem a_transition_registers_on_every_level (c : ℝ) {h : ℝ} {s : Bool} (hs : step h s ≠ s) :
    2 ≤ releasedBy (raised c) h s := by
  rw [the_level_registers_nothing]
  exact a_switch_costs_at_least_two hs

/-- NO REGISTRATION READS THE DEPTH OF A WELL: no map from the heats a record releases to a number returns the depth of
    its aligned well on every level. Two levels release the same heat at every step and have different depths. -/
theorem no_registration_reads_the_depth (h0 : ℝ) :
    ¬ ∃ D : (ℝ → Bool → ℝ) → ℝ, ∀ c : ℝ, D (releasedBy (raised c)) = raised c h0 0 := by
  rintro ⟨D, hD⟩
  have e : releasedBy (raised 1) = releasedBy (raised 0) := by
    funext h s
    rw [the_level_registers_nothing, the_level_registers_nothing]
  have h1 := hD 1
  have h0' := hD 0
  rw [e] at h1
  rw [h1] at h0'
  simp only [raised] at h0'
  linarith

end LEVEL

/-! ## Part V. A stress in the plane of a boost -/

namespace STRESS

/-- A stress in one dimension of space, in the frame of an observer: its energy density `ρ` (the time-time
    component), its flux `s` (the time-space component) and its pressure `p` (the space-space component). -/
structure Stress where
  ρ : ℝ
  s : ℝ
  p : ℝ

/-- The same stress seen from a frame moving at velocity `u`, light speed one: the time-time, time-space and
    space-space components after the boost, each over `1 - u ^ 2`. -/
noncomputable def boostS (u : ℝ) (T : Stress) : Stress :=
  ⟨(T.ρ - 2 * u * T.s + u ^ 2 * T.p) / (1 - u ^ 2),
   (-u * T.ρ + (1 + u ^ 2) * T.s - u * T.p) / (1 - u ^ 2),
   (u ^ 2 * T.ρ - 2 * u * T.s + T.p) / (1 - u ^ 2)⟩

/-- The level: a stress proportional to the metric, energy density `v`, no flux, pressure `-v`. -/
def level (v : ℝ) : Stress := ⟨v, 0, -v⟩

/-- THE LEVEL IS FRAME-FREE: every boost below light speed leaves it unchanged. -/
theorem the_level_is_frame_free (v u : ℝ) (hu : u ^ 2 < 1) : boostS u (level v) = level v := by
  have hd : 1 - u ^ 2 ≠ 0 := (sub_pos.mpr hu).ne'
  simp only [boostS, level, Stress.mk.injEq]
  refine ⟨?_, ?_, ?_⟩
  · rw [div_eq_iff hd]; ring
  · rw [div_eq_iff hd]; ring
  · rw [div_eq_iff hd]; ring

/-- A FRAME-FREE STRESS IS THE LEVEL: a stress left unchanged by one boost of nonzero velocity below light speed
    carries no flux, and its pressure is minus its energy density. -/
theorem a_frame_free_stress_is_the_level (u : ℝ) (hu0 : u ≠ 0) (hu : u ^ 2 < 1) (T : Stress)
    (hT : boostS u T = T) : T.s = 0 ∧ T.p = -T.ρ := by
  have hd : 1 - u ^ 2 ≠ 0 := (sub_pos.mpr hu).ne'
  have e1 := congrArg Stress.ρ hT
  have e2 := congrArg Stress.s hT
  simp only [boostS] at e1 e2
  rw [div_eq_iff hd] at e1 e2
  have a1 : u * (u * (T.p + T.ρ) - 2 * T.s) = 0 := by linear_combination e1
  have a2 : u * (2 * u * T.s - (T.ρ + T.p)) = 0 := by linear_combination e2
  have b1 := (mul_eq_zero.mp a1).resolve_left hu0
  have b2 := (mul_eq_zero.mp a2).resolve_left hu0
  have c1 : T.s * (u ^ 2 - 1) = 0 := by linear_combination (b1 + u * b2) / 2
  have hu1 : u ^ 2 - 1 ≠ 0 := by intro h; linarith
  have hs : T.s = 0 := (mul_eq_zero.mp c1).resolve_right hu1
  refine ⟨hs, ?_⟩
  rw [hs] at b2
  linarith

/-- The null energy of a stress along the two light rays of the plane. -/
def nullPlus (T : Stress) : ℝ := T.ρ + 2 * T.s + T.p
def nullMinus (T : Stress) : ℝ := T.ρ - 2 * T.s + T.p

/-- THE LEVEL HAS NO NULL ENERGY on either ray, whatever its size. -/
theorem the_level_has_no_null_energy (v : ℝ) : nullPlus (level v) = 0 ∧ nullMinus (level v) = 0 := by
  simp only [nullPlus, nullMinus, level]
  constructor <;> ring

/-- A LEVEL ADDS NO NULL ENERGY: adding a level of any size to any stress leaves its null energy on both rays as it
    was, so the focusing of every bundle of light is unchanged by it. -/
theorem a_level_adds_no_null_energy (T : Stress) (v : ℝ) :
    nullPlus ⟨T.ρ + v, T.s, T.p - v⟩ = nullPlus T ∧ nullMinus ⟨T.ρ + v, T.s, T.p - v⟩ = nullMinus T := by
  simp only [nullPlus, nullMinus]
  constructor <;> ring

/-- The stress of a scalar field in the plane of a boost, at a point where its rate of change in time is `a`, its
    gradient is `b` and its potential is `V`: energy density `a ^ 2 / 2 + b ^ 2 / 2 + V`, flux `-(a b)`, pressure
    `a ^ 2 / 2 + b ^ 2 / 2 - V`. -/
noncomputable def scalarStress (a b V : ℝ) : Stress := ⟨a ^ 2 / 2 + b ^ 2 / 2 + V, -(a * b), a ^ 2 / 2 + b ^ 2 / 2 - V⟩

/-- A CONSTANT IN THE POTENTIAL IS A LEVEL: adding `c` to the potential adds the level `c` to the stress, energy
    density `c` and pressure `-c`, whatever the field is doing. -/
theorem a_constant_in_the_potential_is_a_level (a b V c : ℝ) :
    scalarStress a b (V + c) = ⟨(scalarStress a b V).ρ + (level c).ρ, (scalarStress a b V).s + (level c).s,
      (scalarStress a b V).p + (level c).p⟩ := by
  simp only [scalarStress, level]
  congr 1 <;> ring

/-- A FIELD RESTING IN A WELL IS A LEVEL: where the field changes neither in time nor in space, its stress is the
    level of the depth of the well it rests in. -/
theorem a_field_resting_in_a_well_is_a_level (V : ℝ) : scalarStress 0 0 V = level V := by
  simp only [scalarStress, level]
  congr 1 <;> ring

/-- A MOVING FIELD IS NO LEVEL: a field that changes in time or in space has energy density plus pressure
    `a ^ 2 + b ^ 2`, strictly positive. -/
theorem a_moving_field_is_no_level (a b V : ℝ) (h : a ≠ 0 ∨ b ≠ 0) :
    0 < (scalarStress a b V).ρ + (scalarStress a b V).p := by
  have key : 0 < a ^ 2 + b ^ 2 := by
    rcases h with h | h
    · have := lt_of_le_of_ne (sq_nonneg a) (Ne.symm (pow_ne_zero 2 h))
      nlinarith [sq_nonneg b]
    · have := lt_of_le_of_ne (sq_nonneg b) (Ne.symm (pow_ne_zero 2 h))
      nlinarith [sq_nonneg a]
  simp only [scalarStress]
  linarith

/-- THE LEVEL IS EXACTLY THE STRESS WITH NO NULL ENERGY: a stress is unchanged by every boost below light speed if and
    only if its null energy vanishes on both rays. -/
theorem frame_free_iff_no_null_energy (T : Stress) :
    (∀ u, u ^ 2 < 1 → boostS u T = T) ↔ (nullPlus T = 0 ∧ nullMinus T = 0) := by
  constructor
  · intro h
    obtain ⟨hs, hp⟩ := a_frame_free_stress_is_the_level (1 / 2) (by norm_num) (by norm_num) T (h _ (by norm_num))
    simp only [nullPlus, nullMinus]
    constructor <;> linarith
  · rintro ⟨h1, h2⟩ u hu
    simp only [nullPlus, nullMinus] at h1 h2
    have hs : T.s = 0 := by linarith
    have hp : T.p = -T.ρ := by linarith
    have hT : T = level T.ρ := by
      cases T
      simp only [level, Stress.mk.injEq] at hs hp ⊢
      exact ⟨trivial, hs, hp⟩
    rw [hT]
    exact the_level_is_frame_free _ u hu

end STRESS

/-! ## Part VI. The vacuum summed under a cut-off -/

namespace CUTOFF
open STRESS Finset

/-- The frequency of a mode of wavenumber `k` and mass `m`, light speed one. -/
noncomputable def freq (m k : ℝ) : ℝ := Real.sqrt (k ^ 2 + m ^ 2)

/-- The zero-point stress of a field whose modes, in the frame where the cut-off is imposed, are the wavenumbers of a
    finite set `K`: each mode carries half its frequency as energy, half its wavenumber as momentum, and
    `k ^ 2 / (2 ω)` as pressure. -/
noncomputable def zeroPoint (m : ℝ) (K : Finset ℝ) : Stress :=
  ⟨∑ k ∈ K, freq m k / 2, ∑ k ∈ K, k / 2, ∑ k ∈ K, k ^ 2 / (2 * freq m k)⟩

/-- THE CUT-OFF VACUUM WEIGHS LIKE MATTER: for every finite set of modes, of any mass, its energy density plus its
    pressure is strictly positive. A level has energy density plus pressure zero. -/
theorem the_cut_off_vacuum_weighs_like_matter (m : ℝ) (K : Finset ℝ) (hne : K.Nonempty)
    (hK : ∀ k ∈ K, 0 < k ^ 2 + m ^ 2) : 0 < (zeroPoint m K).ρ + (zeroPoint m K).p := by
  simp only [zeroPoint]
  rw [← Finset.sum_add_distrib]
  apply Finset.sum_pos _ hne
  intro k hk
  have hw : 0 < freq m k := Real.sqrt_pos.mpr (hK k hk)
  have h2 : 0 ≤ k ^ 2 / (2 * freq m k) := by positivity
  linarith [half_pos hw]

/-- THE CUT-OFF VACUUM IS NO COSMOLOGICAL CONSTANT: no boost of nonzero velocity below light speed leaves the zero-point
    stress of a cut-off unchanged. The cut-off picks a frame. -/
theorem the_cut_off_vacuum_is_no_cosmological_constant (m : ℝ) (K : Finset ℝ) (hne : K.Nonempty)
    (hK : ∀ k ∈ K, 0 < k ^ 2 + m ^ 2) :
    ¬ ∃ u : ℝ, u ≠ 0 ∧ u ^ 2 < 1 ∧ boostS u (zeroPoint m K) = zeroPoint m K := by
  rintro ⟨u, hu0, hu, hT⟩
  have := (a_frame_free_stress_is_the_level u hu0 hu _ hT).2
  have hpos := the_cut_off_vacuum_weighs_like_matter m K hne hK
  linarith

/-- THE CUT-OFF VACUUM IS RADIATION: for a massless field in one dimension of space, the pressure of the zero-point
    sum equals its energy density, the equation of state of light, not of a level. -/
theorem the_cut_off_vacuum_is_radiation (K : Finset ℝ) (hK : ∀ k ∈ K, k ≠ 0) :
    (zeroPoint 0 K).p = (zeroPoint 0 K).ρ := by
  simp only [zeroPoint]
  apply Finset.sum_congr rfl
  intro k hk
  have hk0 := hK k hk
  have hpos : 0 < k ^ 2 + (0 : ℝ) ^ 2 := by positivity
  have hw : 0 < freq 0 k := Real.sqrt_pos.mpr hpos
  have hsq : freq 0 k ^ 2 = k ^ 2 := by
    rw [freq, Real.sq_sqrt hpos.le]
    ring
  rw [div_eq_div_iff (by positivity) (by norm_num)]
  linear_combination (-2) * hsq

/-- A MOVING OBSERVER FINDS MORE CUT-OFF VACUUM: a stress of radiation, energy density equal to pressure, is seen from
    every frame in motion with a larger energy density. -/
theorem a_moving_observer_finds_more (ρ u : ℝ) (hρ : 0 < ρ) (hu0 : u ≠ 0) (hu : u ^ 2 < 1) :
    ρ < (boostS u ⟨ρ, 0, ρ⟩).ρ := by
  have hd : 0 < 1 - u ^ 2 := sub_pos.mpr hu
  have hd' : 1 - u ^ 2 ≠ 0 := hd.ne'
  have hu2 : 0 < u ^ 2 := lt_of_le_of_ne (sq_nonneg u) (Ne.symm (pow_ne_zero 2 hu0))
  have key : (boostS u ⟨ρ, 0, ρ⟩).ρ - ρ = 2 * u ^ 2 * ρ / (1 - u ^ 2) := by
    simp only [boostS]
    field_simp
    ring
  have : 0 < 2 * u ^ 2 * ρ / (1 - u ^ 2) := by positivity
  linarith

/-- The frequency of a massless mode of wave vector `k` in three dimensions of space. -/
noncomputable def freq3 (k : ℝ × ℝ × ℝ) : ℝ := Real.sqrt (k.1 ^ 2 + k.2.1 ^ 2 + k.2.2 ^ 2)

/-- The cyclic turn of the three axes. -/
def turn (k : ℝ × ℝ × ℝ) : ℝ × ℝ × ℝ := (k.2.1, k.2.2, k.1)

/-- The pressure of a mode along each of the three axes. -/
noncomputable def px (k : ℝ × ℝ × ℝ) : ℝ := k.1 ^ 2 / (2 * freq3 k)
noncomputable def py (k : ℝ × ℝ × ℝ) : ℝ := k.2.1 ^ 2 / (2 * freq3 k)
noncomputable def pz (k : ℝ × ℝ × ℝ) : ℝ := k.2.2 ^ 2 / (2 * freq3 k)

theorem freq3_turn (k : ℝ × ℝ × ℝ) : freq3 (turn k) = freq3 k := by
  simp only [freq3, turn]
  congr 1
  ring

theorem px_turn (k : ℝ × ℝ × ℝ) : px (turn k) = py k := by
  simp only [px, py]
  rw [freq3_turn]
  rfl

theorem py_turn (k : ℝ × ℝ × ℝ) : py (turn k) = pz k := by
  simp only [py, pz]
  rw [freq3_turn]
  rfl

/-- A sum over a set of wave vectors that the turn of the axes carries into itself is unchanged by the turn. -/
theorem sum_turn (K : Finset (ℝ × ℝ × ℝ)) (hK : ∀ k ∈ K, turn k ∈ K) (f : ℝ × ℝ × ℝ → ℝ) :
    ∑ k ∈ K, f (turn k) = ∑ k ∈ K, f k :=
  Finset.sum_nbij' turn (fun k => turn (turn k)) hK (fun _ hk => hK _ (hK _ hk)) (fun _ _ => rfl)
    (fun _ _ => rfl) (fun _ _ => rfl)

/-- THE CUT-OFF VACUUM IS RADIATION IN THREE DIMENSIONS: over every finite set of nonzero wave vectors carried into
    itself by the turn of the axes, a cubic cut-off among them, the massless zero-point pressure along an axis is
    one third of the energy density, the equation of state of light. -/
theorem the_cut_off_vacuum_is_radiation_in_three_dimensions (K : Finset (ℝ × ℝ × ℝ))
    (hK : ∀ k ∈ K, turn k ∈ K) (h0 : ∀ k ∈ K, 0 < freq3 k) :
    3 * ∑ k ∈ K, px k = ∑ k ∈ K, freq3 k / 2 := by
  have exy : ∑ k ∈ K, py k = ∑ k ∈ K, px k := by
    rw [← sum_turn K hK px]
    exact Finset.sum_congr rfl (fun k _ => (px_turn k).symm)
  have eyz : ∑ k ∈ K, pz k = ∑ k ∈ K, py k := by
    rw [← sum_turn K hK py]
    exact Finset.sum_congr rfl (fun k _ => (py_turn k).symm)
  have each : ∀ k ∈ K, px k + py k + pz k = freq3 k / 2 := by
    intro k hk
    have hw := h0 k hk
    have hsq : freq3 k ^ 2 = k.1 ^ 2 + k.2.1 ^ 2 + k.2.2 ^ 2 := by
      simp only [freq3]
      rw [Real.sq_sqrt (by positivity)]
    simp only [px, py, pz]
    field_simp
    linear_combination (-1) * hsq
  have hsum : ∑ k ∈ K, (px k + py k + pz k) = ∑ k ∈ K, freq3 k / 2 := Finset.sum_congr rfl each
  rw [Finset.sum_add_distrib, Finset.sum_add_distrib, exy, eyz, exy] at hsum
  linarith

/-- The frequency of a mode of wave vector `k` and mass `m` in three dimensions of space. -/
noncomputable def freq3m (m : ℝ) (k : ℝ × ℝ × ℝ) : ℝ := Real.sqrt (k.1 ^ 2 + k.2.1 ^ 2 + k.2.2 ^ 2 + m ^ 2)

/-- The zero-point stress of a field of mass `m` over a finite set `K` of wave vectors in three dimensions, read in the
    plane of a boost along the first axis: energy density, flux along the axis, pressure along the axis. -/
noncomputable def zeroPoint3 (m : ℝ) (K : Finset (ℝ × ℝ × ℝ)) : Stress :=
  ⟨∑ k ∈ K, freq3m m k / 2, ∑ k ∈ K, k.1 / 2, ∑ k ∈ K, k.1 ^ 2 / (2 * freq3m m k)⟩

/-- THE CUT-OFF VACUUM WEIGHS LIKE MATTER IN THREE DIMENSIONS: for every finite set of wave vectors and every mass, the
    energy density plus the pressure along an axis of the zero-point sum is strictly positive. -/
theorem the_cut_off_vacuum_weighs_like_matter_in_three_dimensions (m : ℝ) (K : Finset (ℝ × ℝ × ℝ))
    (hne : K.Nonempty) (hK : ∀ k ∈ K, 0 < k.1 ^ 2 + k.2.1 ^ 2 + k.2.2 ^ 2 + m ^ 2) :
    0 < (zeroPoint3 m K).ρ + (zeroPoint3 m K).p := by
  simp only [zeroPoint3]
  rw [← Finset.sum_add_distrib]
  apply Finset.sum_pos _ hne
  intro k hk
  have hw : 0 < freq3m m k := Real.sqrt_pos.mpr (hK k hk)
  have h2 : 0 ≤ k.1 ^ 2 / (2 * freq3m m k) := by positivity
  linarith [half_pos hw]

/-- THE CUT-OFF VACUUM IS NO COSMOLOGICAL CONSTANT IN THREE DIMENSIONS: for every finite set of wave vectors and every
    mass, no boost of nonzero velocity along an axis leaves the zero-point stress unchanged. -/
theorem the_cut_off_vacuum_is_no_cosmological_constant_in_three_dimensions (m : ℝ) (K : Finset (ℝ × ℝ × ℝ))
    (hne : K.Nonempty) (hK : ∀ k ∈ K, 0 < k.1 ^ 2 + k.2.1 ^ 2 + k.2.2 ^ 2 + m ^ 2) :
    ¬ ∃ u : ℝ, u ≠ 0 ∧ u ^ 2 < 1 ∧ boostS u (zeroPoint3 m K) = zeroPoint3 m K := by
  rintro ⟨u, hu0, hu, hT⟩
  have := (a_frame_free_stress_is_the_level u hu0 hu _ hT).2
  have hpos := the_cut_off_vacuum_weighs_like_matter_in_three_dimensions m K hne hK
  linarith

/-- THE CUT-OFF PRESSURE IS NEVER NEGATIVE, and neither is the cut-off density: every mode contributes
    `k_x ^ 2 / (2 ω)` and `ω / 2`, both at least zero, for every set of modes and every mass. -/
theorem the_cut_off_pressure_is_never_negative (m : ℝ) (K : Finset (ℝ × ℝ × ℝ)) :
    0 ≤ (zeroPoint3 m K).p ∧ 0 ≤ (zeroPoint3 m K).ρ := by
  simp only [zeroPoint3]
  constructor
  · exact Finset.sum_nonneg (fun k _ => by
      have : 0 ≤ freq3m m k := Real.sqrt_nonneg _
      positivity)
  · exact Finset.sum_nonneg (fun k _ => by
      have : 0 ≤ freq3m m k := Real.sqrt_nonneg _
      positivity)

/-- A LIMIT OF CUT-OFF VACUA IS NO LEVEL: for every sequence of densities and pressures that are never negative, as
    those of every cut-off sum are, of any sets of modes, masses and volumes, if they converge and the limit has the
    equation of state of a level, pressure minus density, then the limit density is zero. The continuum and infinite
    volume limits of the cut-off estimate are no cosmological constant of either sign. -/
theorem a_limit_of_cut_off_vacua_is_no_level (ρ p : ℕ → ℝ) (ρL pL : ℝ) (hρ : ∀ n, 0 ≤ ρ n)
    (hp : ∀ n, 0 ≤ p n)
    (hρl : Filter.Tendsto ρ Filter.atTop (nhds ρL)) (hpl : Filter.Tendsto p Filter.atTop (nhds pL))
    (hlevel : pL = -ρL) : ρL = 0 := by
  have h1 : 0 ≤ ρL := ge_of_tendsto' hρl hρ
  have h2 : 0 ≤ pL := ge_of_tendsto' hpl hp
  linarith

/-- A LIMIT OF MASSLESS CUT-OFF VACUA IS RADIATION: if three times the pressure equals the density for every member of
    a sequence, as for every massless cut-off closed under the turn of the axes, and both converge, then three times the
    limit pressure is the limit density. -/
theorem a_limit_of_massless_cut_off_vacua_is_radiation (ρ p : ℕ → ℝ) (ρL pL : ℝ) (h : ∀ n, 3 * p n = ρ n)
    (hρl : Filter.Tendsto ρ Filter.atTop (nhds ρL)) (hpl : Filter.Tendsto p Filter.atTop (nhds pL)) :
    3 * pL = ρL := by
  have h3 : Filter.Tendsto (fun n => 3 * p n) Filter.atTop (nhds (3 * pL)) := hpl.const_mul 3
  have he : (fun n => 3 * p n) = ρ := funext h
  rw [he] at h3
  exact tendsto_nhds_unique h3 hρl

end CUTOFF

/-! ## Part VII. Only the sum is measured -/

namespace SUM

/-- The field equation with a vacuum term `c`, Einstein's `Λ`, a coupling `κ` and a level of energy density `v` in
    the source, on any set of components `ι`: the curvature part `G i` plus `c` times the metric equals `κ` times the
    source, the matter `T i` plus the level, `-v` times the metric. What gravity measures is `c + κ v`. -/
def fieldEq {ι : Type*} (c κ v : ℝ) (G g T : ι → ℝ) : Prop := ∀ i, G i + c * g i = κ * (T i - v * g i)

/-- ONLY THE SUM IS MEASURED: two choices of the vacuum term and of the level with the same sum `c + κ v` give the same
    equation, on every geometry and for every matter. -/
theorem only_the_sum_is_measured {ι : Type*} (c c' κ v v' : ℝ) (h : c + κ * v = c' + κ * v')
    (G g T : ι → ℝ) :
    fieldEq c κ v G g T ↔ fieldEq c' κ v' G g T := by
  constructor
  · intro hE i
    have := hE i
    linear_combination this - g i * h
  · intro hE i
    have := hE i
    linear_combination this + g i * h

/-- A LEVEL IS A VACUUM TERM: the equation with a level `v` in the source is the equation with no level and the
    vacuum term `c + κ v`. -/
theorem a_level_is_a_vacuum_term {ι : Type*} (c κ v : ℝ) (G g T : ι → ℝ) :
    fieldEq c κ v G g T ↔ fieldEq (c + κ * v) κ 0 G g T :=
  only_the_sum_is_measured c (c + κ * v) κ v 0 (by ring) G g T

/-- EVERY VALUE OF THE LEVEL IS A CHOICE OF SCHEME: a finite renormalization moves any amount between the vacuum term
    and the level. For every level `v` and every value `r`, the equation with the level `v` is the equation with the
    level `r` and the vacuum term `c + κ (v - r)`, on every geometry and for every matter. The statement uses the
    field equation alone, so it holds at every order of the loops and in every theory. -/
theorem every_value_of_the_level_is_a_choice_of_scheme {ι : Type*} (c κ v r : ℝ) (G g T : ι → ℝ) :
    fieldEq c κ v G g T ↔ fieldEq (c + κ * (v - r)) κ r G g T :=
  only_the_sum_is_measured c _ κ v r (by ring) G g T

/-- The solutions of the field equation: every curvature part, metric and matter that meet it. -/
def solutions {ι : Type*} (c κ v : ℝ) : Set ((ι → ℝ) × (ι → ℝ) × (ι → ℝ)) :=
  {x | fieldEq c κ v x.1 x.2.1 x.2.2}

/-- NO OBSERVATION READS THE LEVEL: no map from the solutions of the field equation to a number returns the level for
    every choice of vacuum term and level. Everything gravity can show is a solution, so gravity never shows the level
    apart from the sum. -/
theorem no_observation_reads_the_level {ι : Type*} (κ : ℝ) :
    ¬ ∃ F : Set ((ι → ℝ) × (ι → ℝ) × (ι → ℝ)) → ℝ, ∀ c v : ℝ, F (solutions c κ v) = v := by
  rintro ⟨F, hF⟩
  have e : solutions (ι := ι) 0 κ 0 = solutions (0 - κ) κ 1 := by
    ext x
    exact only_the_sum_is_measured 0 (0 - κ) κ 0 1 (by ring) x.1 x.2.1 x.2.2
  have h0 := hF 0 0
  have h1 := hF (0 - κ) 1
  rw [e] at h0
  rw [h0] at h1
  norm_num at h1

/-- A CONSERVED LEVEL IS CONSTANT: the divergence of a level along a line of steps is the difference of its values,
    and a level whose divergence vanishes takes one value along the whole line. -/
theorem a_conserved_level_is_constant (v : ℕ → ℝ) (h : ∀ n, v (n + 1) - v n = 0) : ∀ n, v n = v 0
  | 0 => rfl
  | n + 1 => by
      have := h n
      rw [← a_conserved_level_is_constant v h n]
      linarith

/-- The zero-point energy of one field of mass `m` at the renormalization scale `μ`, in the form that keeps every frame
    equal: `n · m ^ 4 / (64 π ^ 2) · log (m ^ 2 / μ ^ 2)`, with `n` the number of states of the field counted
    with the sign of its statistics, plus for a boson and minus for a fermion: one for a real scalar, three for a
    massive vector, minus four for a Dirac fermion, minus twelve for a quark of three colours. -/
noncomputable def scaleLevel (n m μ : ℝ) : ℝ := n * m ^ 4 / (64 * Real.pi ^ 2) * Real.log (m ^ 2 / μ ^ 2)

/-- THE SPLIT TAKES EVERY VALUE: as the scale runs, the frame-free zero-point energy of one massive field, of any
    nonzero weight, takes every real value, of either sign. It names no number. -/
theorem the_split_takes_every_value (n m : ℝ) (hn : n ≠ 0) (hm : 0 < m) (r : ℝ) :
    ∃ μ : ℝ, 0 < μ ∧ scaleLevel n m μ = r := by
  have hA : n * m ^ 4 / (64 * Real.pi ^ 2) ≠ 0 := by
    have h4 : 0 < m ^ 4 / (64 * Real.pi ^ 2) := by positivity
    rw [mul_div_assoc]
    exact mul_ne_zero hn h4.ne'
  set A := n * m ^ 4 / (64 * Real.pi ^ 2) with hAdef
  refine ⟨m / Real.exp (r / A / 2), div_pos hm (Real.exp_pos _), ?_⟩
  have hE : Real.exp (r / A / 2) ^ 2 = Real.exp (r / A) := by
    rw [sq, ← Real.exp_add]
    congr 1
    ring
  have he : Real.exp (r / A / 2) ≠ 0 := (Real.exp_pos _).ne'
  have hm0 : m ≠ 0 := hm.ne'
  have h2 : m ^ 2 / (m / Real.exp (r / A / 2)) ^ 2 = Real.exp (r / A) := by
    rw [div_pow, ← hE]
    field_simp
  show A * Real.log (m ^ 2 / (m / Real.exp (r / A / 2)) ^ 2) = r
  rw [h2, Real.log_exp]
  field_simp

/-- The frame-free zero-point energy of a family `S` of fields at the scale `μ`, field `i` of mass `m i` and weight
    `n i`: the sum the accepted estimate adds over the fields of the standard model. -/
noncomputable def speciesLevel {ι : Type*} (S : Finset ι) (n m : ι → ℝ) (μ : ℝ) : ℝ :=
  ∑ i ∈ S, scaleLevel (n i) (m i) μ

/-- THE TOTAL SPLIT TAKES EVERY VALUE: for every family of massive fields whose weighted fourth powers of mass do not
    sum to zero, the frame-free zero-point energy of the whole family takes every real value as the scale runs. -/
theorem the_total_split_takes_every_value {ι : Type*} (S : Finset ι) (n m : ι → ℝ) (hm : ∀ i ∈ S, 0 < m i)
    (hD : ∑ i ∈ S, n i * m i ^ 4 ≠ 0) (r : ℝ) : ∃ μ : ℝ, 0 < μ ∧ speciesLevel S n m μ = r := by
  have hc : (0 : ℝ) < 64 * Real.pi ^ 2 := by positivity
  set D := ∑ i ∈ S, n i * m i ^ 4 / (64 * Real.pi ^ 2) with hDdef
  set B := ∑ i ∈ S, n i * m i ^ 4 / (64 * Real.pi ^ 2) * Real.log (m i ^ 2) with hBdef
  have hD' : D ≠ 0 := by
    rw [hDdef, ← Finset.sum_div]
    exact div_ne_zero hD hc.ne'
  have key : ∀ μ : ℝ, 0 < μ → speciesLevel S n m μ = B - D * Real.log (μ ^ 2) := by
    intro μ hμ
    simp only [speciesLevel]
    rw [hBdef, hDdef, Finset.sum_mul, ← Finset.sum_sub_distrib]
    apply Finset.sum_congr rfl
    intro i hi
    simp only [scaleLevel]
    rw [Real.log_div (pow_ne_zero 2 (hm i hi).ne') (pow_ne_zero 2 hμ.ne')]
    ring
  refine ⟨Real.exp ((B - r) / (2 * D)), Real.exp_pos _, ?_⟩
  rw [key _ (Real.exp_pos _), Real.log_pow, Real.log_exp]
  push_cast
  field_simp
  ring

/-- A MASSLESS FIELD ADDS NO LEVEL: in the frame-free form the zero-point energy of a field of mass zero is zero at
    every scale and for every weight. -/
theorem a_massless_field_adds_no_level (n μ : ℝ) : scaleLevel n 0 μ = 0 := by
  simp [scaleLevel]

/-- THE MEASURED EQUATION DOES NOT RUN: with the vacuum term fixed by the measured sum `C`, the field equation at one
    scale is the field equation at every other, while the level alone moves with the scale. -/
theorem the_measured_equation_does_not_run {ι : Type*} (C κ n m μ μ' : ℝ) (G g T : ι → ℝ) :
    fieldEq (C - κ * scaleLevel n m μ) κ (scaleLevel n m μ) G g T ↔
      fieldEq (C - κ * scaleLevel n m μ') κ (scaleLevel n m μ') G g T :=
  only_the_sum_is_measured _ _ κ _ _ (by ring) G g T

end SUM

/-! ## Part VIII. What is measured is a difference -/

namespace DIFF
open STRESS

/-- The factor of a boost of velocity `u`. -/
noncomputable def gam (u : ℝ) : ℝ := 1 / Real.sqrt (1 - u ^ 2)

theorem gam_sq (u : ℝ) (hu : u ^ 2 < 1) : gam u ^ 2 * (1 - u ^ 2) = 1 := by
  have h : 0 < 1 - u ^ 2 := by linarith
  simp only [gam]
  rw [div_pow, one_pow, Real.sq_sqrt h.le]
  field_simp

/-- The Casimir stress between ideal plates, `c · diag(-1, 1, 1, -3)` with `c > 0`, in the plane of a boost along the
    normal to the plates: energy density `-c`, no flux, pressure along the normal `-3c`. -/
def casimirNormal (c : ℝ) : Stress := ⟨-c, 0, -3 * c⟩

/-- The same stress in the plane of a boost along the plates: energy density `-c`, pressure along the plates `c`. -/
def casimirAlong (c : ℝ) : Stress := ⟨-c, 0, c⟩

/-- THE CASIMIR STRESS IS NO LEVEL: for plates with a force between them, every boost along their normal changes the
    stress. It is carried by the plates and has their frame. -/
theorem the_casimir_stress_is_no_level (c : ℝ) (hc : c ≠ 0) (u : ℝ) (hu0 : u ≠ 0) (hu : u ^ 2 < 1) :
    boostS u (casimirNormal c) ≠ casimirNormal c := by
  intro h
  have := (a_frame_free_stress_is_the_level u hu0 hu _ h).2
  simp only [casimirNormal] at this
  exact hc (by linarith)

/-- ALONG THE PLATES THE CASIMIR STRESS IS UNCHANGED: a boost along the plates leaves the plates, and their stress,
    as they were. -/
theorem the_casimir_stress_along_the_plates (c u : ℝ) (hu : u ^ 2 < 1) :
    boostS u (casimirAlong c) = casimirAlong c := by
  have e : casimirAlong c = level (-c) := by simp [casimirAlong, level]
  rw [e]
  exact the_level_is_frame_free (-c) u hu

/-- THE CASIMIR TENSOR IS NOT THE METRIC: for plates with a force between them no constant times the metric
    `diag(-1, 1, 1, 1)` equals `c · diag(-1, 1, 1, -3)`. -/
theorem the_casimir_tensor_is_not_the_metric (c : ℝ) (hc : c ≠ 0) :
    ¬ ∃ l : ℝ, -c = -l ∧ c = l ∧ c = l ∧ -3 * c = l := by
  rintro ⟨l, _, h2, _, h4⟩
  exact hc (by linarith)

/-- An energy bound in a body at rest in one frame: energy density `E`, no flux, no pressure. The shift of an atom's
    level is carried by the atom in this way. -/
def boundShift (E : ℝ) : Stress := ⟨E, 0, 0⟩

/-- A BOUND SHIFT IS NO LEVEL: every boost of nonzero velocity changes it. It has the frame of the body that carries
    it. -/
theorem a_bound_shift_is_no_level (E : ℝ) (hE : E ≠ 0) (u : ℝ) (hu0 : u ≠ 0) (hu : u ^ 2 < 1) :
    boostS u (boundShift E) ≠ boundShift E := by
  intro h
  have := (a_frame_free_stress_is_the_level u hu0 hu _ h).2
  simp only [boundShift] at this
  exact hE (by linarith)

/-- A BOUND SHIFT WEIGHS AS MASS: its energy and momentum, `(E, 0)` at rest, are `(γ E, -γ u E)` in a frame of
    velocity `u`, and energy squared less momentum squared is `E ^ 2` in every frame: the shift is rest mass. -/
theorem a_bound_shift_weighs_as_mass (E u : ℝ) (hu : u ^ 2 < 1) :
    (gam u * E) ^ 2 - (gam u * u * E) ^ 2 = E ^ 2 := by
  have hg := gam_sq u hu
  linear_combination E ^ 2 * hg

end DIFF

/-! ## Part IX. The capstone -/

namespace CCP
open STRESS CUTOFF SUM DIFF LEVEL SPHYS.Arrow

/-- THE COSMOLOGICAL CONSTANT PROBLEM DISSOLVED. The level of the vacuum is the stress unchanged by every boost, and
    that stress is the metric times a constant, with no null energy. Error one: the zero-point sum under a cut-off
    has energy density plus pressure strictly positive for every set of modes and every mass, in one dimension of
    space and in three, so it is no level; it is radiation, pressure equal to energy density in one dimension of space
    and one third of it in three, and no limit of cut-off sums is a level unless its density is zero. Error two: in
    the field equation a level and the vacuum term enter only through their sum, no observation of gravity reads the
    level, and the frame-free zero-point energy of one field, or of a whole family of fields, takes every value as
    the scale runs, so it names no number. Error three: raising the level of a record leaves every heat it releases
    unchanged, no registration reads the depth of a well, and a field resting in a well is the level of its depth.
    What is measured is a difference: the Casimir stress
    and a bound shift are no level, and a bound shift weighs as mass. -/
theorem the_cosmological_constant_problem_dissolved :
    (∀ v u : ℝ, u ^ 2 < 1 → boostS u (level v) = level v) ∧
    (∀ (u : ℝ) (T : Stress), u ≠ 0 → u ^ 2 < 1 → boostS u T = T → T.s = 0 ∧ T.p = -T.ρ) ∧
    (∀ v : ℝ, nullPlus (level v) = 0 ∧ nullMinus (level v) = 0) ∧
    (∀ (ρ p : ℕ → ℝ) (ρL pL : ℝ), (∀ n, 0 ≤ ρ n) → (∀ n, 0 ≤ p n) →
      Filter.Tendsto ρ Filter.atTop (nhds ρL) →
      Filter.Tendsto p Filter.atTop (nhds pL) → pL = -ρL → ρL = 0) ∧
    (∀ (m : ℝ) (K : Finset ℝ), K.Nonempty → (∀ k ∈ K, 0 < k ^ 2 + m ^ 2) →
      ¬ ∃ u : ℝ, u ≠ 0 ∧ u ^ 2 < 1 ∧ boostS u (zeroPoint m K) = zeroPoint m K) ∧
    (∀ K : Finset ℝ, (∀ k ∈ K, k ≠ 0) → (zeroPoint 0 K).p = (zeroPoint 0 K).ρ) ∧
    (∀ K : Finset (ℝ × ℝ × ℝ), (∀ k ∈ K, turn k ∈ K) → (∀ k ∈ K, 0 < freq3 k) →
      3 * ∑ k ∈ K, px k = ∑ k ∈ K, freq3 k / 2) ∧
    (∀ {ι : Type} (c c' κ v v' : ℝ), c + κ * v = c' + κ * v' → ∀ G g T : ι → ℝ,
      (fieldEq c κ v G g T ↔ fieldEq c' κ v' G g T)) ∧
    (∀ (m : ℝ) (K : Finset (ℝ × ℝ × ℝ)), K.Nonempty →
      (∀ k ∈ K, 0 < k.1 ^ 2 + k.2.1 ^ 2 + k.2.2 ^ 2 + m ^ 2) →
      ¬ ∃ u : ℝ, u ≠ 0 ∧ u ^ 2 < 1 ∧ boostS u (zeroPoint3 m K) = zeroPoint3 m K) ∧
    (∀ {ι : Type} (κ : ℝ),
      ¬ ∃ F : Set ((ι → ℝ) × (ι → ℝ) × (ι → ℝ)) → ℝ,
        ∀ c v : ℝ, F (solutions c κ v) = v) ∧
    (∀ n m : ℝ, n ≠ 0 → 0 < m → ∀ r : ℝ, ∃ μ : ℝ, 0 < μ ∧ scaleLevel n m μ = r) ∧
    (∀ {ι : Type} (S : Finset ι) (n m : ι → ℝ), (∀ i ∈ S, 0 < m i) → ∑ i ∈ S, n i * m i ^ 4 ≠ 0 →
      ∀ r : ℝ, ∃ μ : ℝ, 0 < μ ∧ speciesLevel S n m μ = r) ∧
    (∀ (c h : ℝ) (s : Bool), releasedBy (raised c) h s = released h s) ∧
    (∀ V : ℝ, scalarStress 0 0 V = level V) ∧
    (∀ h0 : ℝ, ¬ ∃ D : (ℝ → Bool → ℝ) → ℝ,
      ∀ c : ℝ, D (releasedBy (raised c)) = raised c h0 0) ∧
    (∀ c u : ℝ, c ≠ 0 → u ≠ 0 → u ^ 2 < 1 → boostS u (casimirNormal c) ≠ casimirNormal c) ∧
    (∀ E u : ℝ, u ^ 2 < 1 → (gam u * E) ^ 2 - (gam u * u * E) ^ 2 = E ^ 2) :=
  ⟨fun v u hu => the_level_is_frame_free v u hu,
   fun u T hu0 hu hT => a_frame_free_stress_is_the_level u hu0 hu T hT,
   the_level_has_no_null_energy,
   fun ρ p ρL pL hρ hp hρl hpl hlev => a_limit_of_cut_off_vacua_is_no_level ρ p ρL pL hρ hp hρl hpl hlev,
   fun m K hne hK => the_cut_off_vacuum_is_no_cosmological_constant m K hne hK,
   the_cut_off_vacuum_is_radiation,
   the_cut_off_vacuum_is_radiation_in_three_dimensions,
   fun c c' κ v v' h G g T => only_the_sum_is_measured c c' κ v v' h G g T,
   fun m K hne hK => the_cut_off_vacuum_is_no_cosmological_constant_in_three_dimensions m K hne hK,
   fun κ => no_observation_reads_the_level κ,
   the_split_takes_every_value,
   fun S n m hm hD r => the_total_split_takes_every_value S n m hm hD r,
   the_level_registers_nothing,
   a_field_resting_in_a_well_is_a_level,
   no_registration_reads_the_depth,
   fun c u hc hu0 hu => the_casimir_stress_is_no_level c hc u hu0 hu,
   a_bound_shift_weighs_as_mass⟩

end CCP

#print axioms SPHYS.Arrow.a_switch_costs_at_least_two
#print axioms LEVEL.the_level_registers_nothing
#print axioms LEVEL.no_registration_reads_the_depth
#print axioms STRESS.a_frame_free_stress_is_the_level
#print axioms STRESS.frame_free_iff_no_null_energy
#print axioms STRESS.a_constant_in_the_potential_is_a_level
#print axioms CUTOFF.the_cut_off_vacuum_is_no_cosmological_constant
#print axioms CUTOFF.the_cut_off_vacuum_is_radiation_in_three_dimensions
#print axioms CUTOFF.a_limit_of_cut_off_vacua_is_no_level
#print axioms SUM.only_the_sum_is_measured
#print axioms SUM.no_observation_reads_the_level
#print axioms SUM.the_split_takes_every_value
#print axioms SUM.the_total_split_takes_every_value
#print axioms CUTOFF.the_cut_off_vacuum_is_no_cosmological_constant_in_three_dimensions
#print axioms DIFF.the_casimir_stress_is_no_level
#print axioms DIFF.a_bound_shift_weighs_as_mass
#print axioms CCP.the_cosmological_constant_problem_dissolved
