/-
  SPHYS_No_Time_Machine_CC.lean · v1.0.0 · the kernel of the paper "No Time Machine as a New Mathematical Theorem".
  Lean 4 with Mathlib. Claude-coded (_CC), written under the direct supervision of the author.

  RATIONALE. Two questions, one kernel. Can a history close on itself, and can spacetime be cut short? The first is
    answered on the record's own arrow: every event pays heat, so the only closed history is one where nothing
    happens, no history unwrites a registration, and the twins settle by the count each clock carries along its own
    path. The second is answered on the field of quanta: its null energy averaged along a null line is its null
    momentum, a sum of momenta times counts, never negative; so a converging bundle of light obeying the
    Raychaudhuri equation never reopens and no ray arrives early. Wormholes and warp drives need the negative
    average no field of quanta has.
  DESIGN.
    Parts I to III   carried from SPHYS_Two_Branches_CC.lean (The Arrow Has Two Branches): the energy of one
                     domain, the step of the record, the heat released, a_switch_costs_at_least_two,
                     heat_monotone, a_cycle_costs_at_least_four. Every statement and definition unchanged.
                     Parts I to V are the Chronology Protection Seed v0.3 in its 4.33.1-patched form (repository
                     commit 6116fd3), carried with every statement, definition and proof unchanged.
    Part IV          (CHRONO) every_change_is_a_registration, the_heat_counts_the_registrations,
                     every_event_registers, the_only_closed_history_is_one_where_nothing_happens,
                     the_record_may_return_the_heat_may_not, no_closed_timelike_curve, no_history_revisits_its_past,
                     closed_loops_exist, no_history_unwrites_a_registration.
    Part V           (CHRONO) the twins: registeredTime, the_twin_at_rest_registers_the_whole_time,
                     the_inertial_twin_registers_most, the_travelling_twin_registers_less, no_twin_paradox;
                     the part capstone chronology_protection.
    Parts VI to X    (SHORTCUT) averaged_null_energy_is_the_momentum, the_null_momentum_is_a_count,
                     a_zero_mode_adds_nothing,
                     averaged_null_energy_condition, the_density_can_be_negative, raychaudhuri_focuses,
                     no_traversable_passage_for_the_field_of_quanta, no_shortcut_for_the_field_of_quanta,
                     a_reopening_needs_negative_average, a_shortcut_needs_negative_average,
                     casimir_null_energy_along_the_plates, casimir_null_energy_across_the_plates;
                     the part capstone no_shortcut_through_spacetime.
    Part XI          (WORLD) a world of any number of records: every_world_event_registers,
                     no_closed_history_of_the_world.
    Part XII         (FRAME) the count in every frame: interval_is_frame_free, the_count_is_frame_free,
                     the_path_count_is_frame_free; the straight path: the_straight_path_registers_most,
                     the_turning_path_registers_less; the_twins_in_every_frame.
    Part XIII        (TRANSVERSE) the weak-field delay across the rays: the_delay_is_nonneg_on_every_ray,
                     an_early_ray_needs_negative_energy, no_ray_arrives_early_through_the_field_of_quanta.
    Part XIV         (AVG) carried from the Averaged Condition Seed v0.1 (repository commit 961d9ad): ledger,
                     LoanRule, invariant, debt_bounded, settled_total_nonneg, dip_repaid_with_interest,
                     no_sustained_negative, casimirFlux, casimir_flux_obeys, averaged_condition. Statements,
                     definitions and proofs unchanged; docstrings re-punctuated.
    Part XV          (LOAN) the loan rule at work: ledger_eq_sum, settled_bound,
                     a_closed_history_registers_nothing, thermal_flips_close,
                     no_traversable_passage_under_the_loan_rule, no_ray_arrives_early_under_the_loan_rule;
                     loan_rule_shift, ledger_add, a_closed_history_repays_exactly, the_zero_temperature_limit,
                     at_positive_interest_nothing_happens; the matched rule, blind to the direction of time:
                     Matched, matched_total_nonneg, the_loan_rule_is_matched, matched_reverse, reverse_total,
                     the_reversed_dip, a_shared_payer_breaks_the_bound, no_traversable_passage_under_matched_loans,
                     no_ray_arrives_early_under_matched_loans.
    Part XVI         (NTM) the capstone no_time_machine, the conjunction of the part capstones and of the
                     theorems of Parts XI to XV.
  PATCH (29 Nov 2026, at the author's direction). The closing steps of the four carried derivative lemmas
    (energy_hasDerivAt, slope_hasDerivAt, energy2_hasDerivAt, slope2_hasDerivAt) are re-pointed for Lean 4.33.1:
    where the record read `convert this using 1` then `unfold ...; ring`, they now close every congruence goal by
    `first | rfl | (simp only [...]; ring)`. Lean 4.33's `convert` also leaves an instance-equality goal (closed by
    `rfl`) ahead of the derivative goal, and its `unfold` no longer reaches the definition there. No statement or
    definition changed. In the same move, the new parts close definitions by `simp only [...]`, never by `unfold`.
  CHECKED. This file compiles on Lean 4.19.0 with Mathlib (the toolchain the repository pins) with no error. It prints
    the #print axioms lines and four style notes of the linter unnecessarySeqFocus, one at each patched lemma: on
    4.19.0 `convert` leaves one goal there, so `<;>` reads as unneeded; on 4.33.1 it leaves two and is needed. The
    patch is kept verbatim. Parts I to V carry the patch the author's 4.33.1 check passed.
  STANDING. Read, not proved, each at its grade in the record: that a physical history is read on a record whose
    changes are switches of the carried kind; that a moving clock registers at the rate of the flat metric; that
    the field's density has the form of Part VI (normal-ordered free field on a null line); the Raychaudhuri
    equation in step form with Einstein's coupling in units; topological censorship (Friedman, Schleich and Witt
    1993); the weak-field delay as the transverse Poisson law along one transverse axis; the Casimir stress tensor;
    that at a positive temperature the record's heat is kept on a ledger whose loans obey the loan rule; that the null
    energy of a field along a ray obeys the loan rule, the discrete shape of the quantum inequalities.
  NON-NEGOTIABLE. No axiom declared, no sorry, no native_decide. Every statement and definition of the carried block
    is the record's own. No hypothesis is pointwise in the energy. Every capstone is pinned by #print axioms.
  RISKS. The carried model of Parts I to V is one domain at zero temperature; Part XI lifts it to any number
    of domains and Part XV to a positive temperature, the bath's loans kept under the loan rule of Part XIV.
    The field part is a full period of a null circle, the complete line its long-period reading. Each reading
    is stated in the paper where its theorem is used.
    Parts VI to XIII, XV and XVI have not yet been compiled on Lean 4.33.1 (Part XIV passed the author's check);
    the cache of that toolchain was out of reach of the build machine. Run that check before the kernel is pinned
    to 4.33.1.
-/
import Mathlib.Algebra.GeomSum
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

/-! ## Part IV. Chronology on the record -/

namespace CHRONO
open SPHYS.Arrow

/-- THE GENERIC LAW: a count that never falls and rises by at least c > 0 at every change of the state forbids a
    closed history in which anything changes. -/
theorem no_closed_history_with_a_change {S : Type*} (x : ℕ → S) (q : ℕ → ℝ) (c : ℝ) (hc : 0 < c)
    (mono : ∀ n, q n ≤ q (n + 1)) (pays : ∀ n, x (n + 1) ≠ x n → q n + c ≤ q (n + 1))
    {m n k : ℕ} (hk1 : m ≤ k) (hk2 : k < n) (hch : x (k + 1) ≠ x k) : (x n, q n) ≠ (x m, q m) := by
  have M : Monotone q := monotone_nat_of_le_succ mono
  have a := M hk1
  have b := pays k hch
  have d := M (Nat.succ_le_of_lt hk2)
  intro e
  have : q n = q m := congrArg Prod.snd e
  linarith

/-- HEAT NEVER FALLS along a history of the record. -/
theorem heat_never_falls (h : ℕ → ℝ) (s0 : Bool) : Monotone (heat h s0) :=
  monotone_nat_of_le_succ (heat_monotone h s0)

/-- EVERY CHANGE IS A REGISTRATION: a step that changes the record releases at least two units of heat. -/
theorem every_change_is_a_registration (h : ℕ → ℝ) (s0 : Bool) (n : ℕ)
    (hc : run h s0 (n + 1) ≠ run h s0 n) : heat h s0 n + 2 ≤ heat h s0 (n + 1) := by
  have a := a_switch_costs_at_least_two (h := h n) (s := run h s0 n) hc
  show heat h s0 n + 2 ≤ heat h s0 n + released (h n) (run h s0 n)
  linarith

/-- The count of registrations along a history: the number of steps that changed the record. -/
noncomputable def registrations (h : ℕ → ℝ) (s0 : Bool) : ℕ → ℕ
  | 0 => 0
  | n + 1 => registrations h s0 n + (if run h s0 (n + 1) = run h s0 n then 0 else 1)

/-- THE HEAT COUNTS THE REGISTRATIONS: the heat released is at least two units per registration. -/
theorem the_heat_counts_the_registrations (h : ℕ → ℝ) (s0 : Bool) :
    ∀ n, 2 * (registrations h s0 n : ℝ) ≤ heat h s0 n := by
  intro n
  induction n with
  | zero => simp [registrations, heat]
  | succ k ih =>
    by_cases e : run h s0 (k + 1) = run h s0 k
    · have := heat_monotone h s0 k
      simp only [registrations, e, if_true, Nat.add_zero]; linarith
    · have := every_change_is_a_registration h s0 k e
      simp only [registrations, e, if_false]; push_cast; linarith

/-- THE UNIVERSE NEVER RETURNS ONCE ANYTHING HAPPENS: the record together with its heat never comes back to an
    earlier state across a step that changed the record. -/
theorem the_universe_never_returns_once_anything_happens (h : ℕ → ℝ) (s0 : Bool) {m n k : ℕ}
    (hk1 : m ≤ k) (hk2 : k < n) (hch : run h s0 (k + 1) ≠ run h s0 k) :
    (run h s0 n, heat h s0 n) ≠ (run h s0 m, heat h s0 m) :=
  no_closed_history_with_a_change (run h s0) (heat h s0) 2 (by norm_num) (heat_monotone h s0)
    (every_change_is_a_registration h s0) hk1 hk2 hch

/-- THE ONLY CLOSED HISTORY IS ONE WHERE NOTHING HAPPENS. -/
theorem the_only_closed_history_is_one_where_nothing_happens (h : ℕ → ℝ) (s0 : Bool) {m n : ℕ}
    (hclosed : (run h s0 n, heat h s0 n) = (run h s0 m, heat h s0 m)) :
    ∀ k, m ≤ k → k < n → run h s0 (k + 1) = run h s0 k := by
  intro k hk1 hk2
  by_contra hne
  exact the_universe_never_returns_once_anything_happens h s0 hk1 hk2 hne hclosed

theorem bool_two_changes (a b c : Bool) (h1 : b ≠ a) (h2 : c ≠ b) : c = a := by
  cases a <;> cases b <;> cases c <;> simp_all

/-- THE RECORD MAY RETURN, THE HEAT MAY NOT: two changes bring the bit back and release at least four units. -/
theorem the_record_may_return_the_heat_may_not (h : ℕ → ℝ) (s0 : Bool) (n : ℕ)
    (c1 : run h s0 (n + 1) ≠ run h s0 n) (c2 : run h s0 (n + 2) ≠ run h s0 (n + 1)) :
    run h s0 (n + 2) = run h s0 n ∧ heat h s0 n + 4 ≤ heat h s0 (n + 2) :=
  ⟨bool_two_changes _ _ _ c1 c2, a_cycle_costs_at_least_four h s0 n c1 c2⟩

/-- A history of n steps from a to c under a step relation. -/
inductive Path {S : Type*} (step : S → S → Prop) : S → S → ℕ → Prop
  | here (a : S) : Path step a a 0
  | next {a b c : S} {n : ℕ} : step a b → Path step b c n → Path step a c (n + 1)

/-- An event of the universe: one field step that changes the record, its heat released into the bath. -/
def eventStep (u v : Bool × ℝ) : Prop :=
  ∃ f : ℝ, step f u.1 ≠ u.1 ∧ v = (step f u.1, u.2 + released f u.1)

/-- EVERY EVENT REGISTERS: each event raises the heat count by at least two units. A theorem of the carried record,
    not an assumption. -/
theorem every_event_registers : ∀ u v, eventStep u v → u.2 + 2 ≤ v.2 := by
  rintro u v ⟨f, hf, rfl⟩
  have := a_switch_costs_at_least_two hf
  show u.2 + 2 ≤ u.2 + released f u.1
  linarith

theorem the_count_grows : ∀ {a c : Bool × ℝ} {n : ℕ}, Path eventStep a c n → a.2 + 2 * n ≤ c.2 := by
  intro a c n p
  induction p with
  | here _ => simp
  | next hab _ ih => have := every_event_registers _ _ hab; push_cast; linarith

/-- NO CLOSED TIMELIKE CURVE: no history of one event or more returns the universe to where it began. -/
theorem no_closed_timelike_curve (a : Bool × ℝ) (n : ℕ) (hn : 0 < n) : ¬ Path eventStep a a n := by
  intro p
  have := the_count_grows p
  have : (0 : ℝ) < n := by exact_mod_cast hn
  linarith

/-- NO HISTORY REVISITS ITS PAST. -/
theorem no_history_revisits_its_past {a b c : Bool × ℝ} {n m : ℕ} (p : Path eventStep a b n)
    (q : Path eventStep b c m) (hm : 0 < m) : c ≠ a := by
  intro e
  have h1 := the_count_grows p
  have h2 := the_count_grows q
  have : (0 : ℝ) < m := by exact_mod_cast hm
  have hn : (0 : ℝ) ≤ n := by exact_mod_cast Nat.zero_le n
  rw [e] at h2; linarith

/-- CLOSED LOOPS EXIST AS GEOMETRY: a loop under a step relation that pays nothing. The geometry stays; what it
    lacks is an event. -/
theorem closed_loops_exist : Path (fun (_ _ : Unit) => True) () () 1 :=
  Path.next trivial (Path.here ())

/-- Append-only records: a registration appends one event. -/
def Append {E : Type*} (r r' : List E) : Prop := ∃ e, r' = r ++ [e]

theorem the_past_is_kept {E : Type*} : ∀ {r r' : List E} {n : ℕ}, Path Append r r' n → ∀ e, e ∈ r → e ∈ r' := by
  intro r r' n p
  induction p with
  | here _ => exact fun _ h => h
  | next hab _ ih =>
    intro e he; obtain ⟨x, hx⟩ := hab
    exact ih e (by rw [hx]; exact List.mem_append_left _ he)

/-- NO HISTORY UNWRITES A REGISTRATION: the grandfather case. -/
theorem no_history_unwrites_a_registration {E : Type*} {r r' : List E} {n : ℕ} (e : E) (he : e ∈ r)
    (p : Path Append r r' n) : e ∈ r' :=
  the_past_is_kept p e he

/-! ## Part V. The twins

Each twin's time is the count its own clock registers along its own path. A clock moving at speed v against the
rest clock registers at the rate sqrt (1 - v ^ 2) of the rest clock (light speed one), the rate of the flat metric.
The comparison of the two twins is one comparison of two numbers, each carried by its own path; no frame enters it,
so no question of whose clock runs slow can be asked. -/

/-- The time a clock registers along a path of speed v over T units of the rest clock. -/
noncomputable def registeredTime (v : ℝ → ℝ) (T : ℝ) : ℝ := ∫ t in (0 : ℝ)..T, Real.sqrt (1 - v t ^ 2)

/-- THE TWIN AT REST REGISTERS THE WHOLE TIME. -/
theorem the_twin_at_rest_registers_the_whole_time (T : ℝ) : registeredTime (fun _ => 0) T = T := by
  simp [registeredTime]

theorem rate_le_one (x : ℝ) : Real.sqrt (1 - x ^ 2) ≤ 1 := by
  rw [Real.sqrt_le_one]; nlinarith [sq_nonneg x]

theorem rate_continuousOn (v : ℝ → ℝ) (T : ℝ) (hv : ContinuousOn v (Set.Icc 0 T)) :
    ContinuousOn (fun t => Real.sqrt (1 - v t ^ 2)) (Set.Icc 0 T) :=
  (continuousOn_const.sub (hv.pow 2)).sqrt

/-- THE INERTIAL TWIN REGISTERS MOST: along any path, a clock registers at most the time of the twin at rest. -/
theorem the_inertial_twin_registers_most (v : ℝ → ℝ) (T : ℝ) (hT : 0 ≤ T) (hv : ContinuousOn v (Set.Icc 0 T)) :
    registeredTime v T ≤ T := by
  have hi : IntervalIntegrable (fun t => Real.sqrt (1 - v t ^ 2)) MeasureTheory.volume 0 T := by
    apply ContinuousOn.intervalIntegrable; rw [Set.uIcc_of_le hT]; exact rate_continuousOn v T hv
  have := intervalIntegral.integral_mono_on hT hi intervalIntegrable_const (fun t _ => rate_le_one (v t))
  simpa [registeredTime] using this

/-- THE TRAVELLING TWIN REGISTERS LESS: if the path moves at any instant, its clock registers strictly less than
    the twin at rest. -/
theorem the_travelling_twin_registers_less (v : ℝ → ℝ) (T : ℝ) (hT : 0 < T) (hv : ContinuousOn v (Set.Icc 0 T))
    (c : ℝ) (hc : c ∈ Set.Icc 0 T) (hmove : v c ≠ 0) : registeredTime v T < T := by
  have hlt : Real.sqrt (1 - v c ^ 2) < 1 := by
    rw [Real.sqrt_lt' one_pos]
    have : 0 < v c ^ 2 := lt_of_le_of_ne (sq_nonneg _) (Ne.symm (pow_ne_zero 2 hmove))
    linarith
  have := intervalIntegral.integral_lt_integral_of_continuousOn_of_le_of_exists_lt hT
    (rate_continuousOn v T hv) continuousOn_const (fun t _ => rate_le_one (v t)) ⟨c, hc, hlt⟩
  simpa [registeredTime] using this

/-- NO TWIN PARADOX: the twin at rest is never the younger, and a twin who moved at any instant is strictly the
    younger. The verdict is one comparison of two registered counts; no frame enters it. -/
theorem no_twin_paradox (v : ℝ → ℝ) (T : ℝ) (hT : 0 < T) (hv : ContinuousOn v (Set.Icc 0 T)) :
    registeredTime v T ≤ registeredTime (fun _ => 0) T ∧
    ((∃ c ∈ Set.Icc 0 T, v c ≠ 0) → registeredTime v T < registeredTime (fun _ => 0) T) := by
  rw [the_twin_at_rest_registers_the_whole_time]
  exact ⟨the_inertial_twin_registers_most v T hT.le hv,
    fun ⟨c, hc, hm⟩ => the_travelling_twin_registers_less v T hT hv c hc hm⟩

/-- CHRONOLOGY PROTECTION. On the record's own arrow: every event registers and pays heat; no closed history of
    the universe contains an event; the bit may return but its heat may not; closed loops exist as geometry and
    carry no event; no history unwrites a registration. -/
theorem chronology_protection :
    (∀ u v, eventStep u v → u.2 + 2 ≤ v.2) ∧
    (∀ (a : Bool × ℝ) (n : ℕ), 0 < n → ¬ Path eventStep a a n) ∧
    (∀ (h : ℕ → ℝ) (s0 : Bool) {m n : ℕ}, (run h s0 n, heat h s0 n) = (run h s0 m, heat h s0 m) →
      ∀ k, m ≤ k → k < n → run h s0 (k + 1) = run h s0 k) ∧
    (∀ (h : ℕ → ℝ) (s0 : Bool) (n : ℕ), 2 * (registrations h s0 n : ℝ) ≤ heat h s0 n) ∧
    Path (fun (_ _ : Unit) => True) () () 1 ∧
    (∀ {E : Type} {r r' : List E} {n : ℕ} (e : E), e ∈ r → Path Append r r' n → e ∈ r') ∧
    (∀ (v : ℝ → ℝ) (T : ℝ), 0 < T → ContinuousOn v (Set.Icc 0 T) →
      registeredTime v T ≤ registeredTime (fun _ => 0) T ∧
      ((∃ c ∈ Set.Icc 0 T, v c ≠ 0) → registeredTime v T < registeredTime (fun _ => 0) T)) :=
  ⟨every_event_registers, no_closed_timelike_curve,
   fun h s0 _ _ hc => the_only_closed_history_is_one_where_nothing_happens h s0 hc,
   fun h s0 n => the_heat_counts_the_registrations h s0 n,
   closed_loops_exist,
   fun e he p => no_history_unwrites_a_registration e he p,
   no_twin_paradox⟩

end CHRONO

namespace SHORTCUT
open Finset

/-! ## Part VI. The averaged null energy of the field of quanta -/

/-- A WAVE AVERAGES TO ZERO: over a full period, the powers of a root of unity other than one sum to zero. -/
theorem a_wave_averages_to_zero (ζ : ℂ) (N m : ℕ) (hN : ζ ^ N = 1) (hm : ζ ^ m ≠ 1) :
    ∑ x ∈ range N, (ζ ^ m) ^ x = 0 := by
  rw [geom_sum_eq hm, ← pow_mul, mul_comm, pow_mul, hN, one_pow, sub_self, zero_div]

/-- The null momentum of the field: each mode's momentum times its count. -/
def momentum {M : ℕ} (p n : Fin M → ℕ) : ℝ := ∑ k, (p k : ℝ) * (n k : ℝ)

/-- THE NULL MOMENTUM IS A COUNT: momenta and counts are whole numbers, so it is never negative. -/
theorem the_null_momentum_is_a_count {M : ℕ} (p n : Fin M → ℕ) : 0 ≤ momentum p n :=
  Finset.sum_nonneg (fun _ _ => by positivity)

/-- A ZERO MODE ADDS NOTHING: a mode of null momentum zero, the zero mode of the circle, leaves the null momentum,
    and so the null energy summed over a period, unchanged whatever its count. -/
theorem a_zero_mode_adds_nothing {M : ℕ} (p n : Fin M → ℕ) (k : Fin M) (hk : p k = 0) (c : ℕ) :
    momentum p (Function.update n k c) = momentum p n := by
  unfold momentum
  apply Finset.sum_congr rfl
  intro i _
  by_cases h : i = k
  · subst h; simp [hk]
  · simp [Function.update_apply, h]

/-- The null energy density at the point x: the momentum of the field plus waves with wavenumbers m j. -/
noncomputable def density {M J : ℕ} (ζ : ℂ) (p n : Fin M → ℕ) (w : Fin J → ℂ) (m : Fin J → ℕ) (x : ℕ) : ℝ :=
  momentum p n + (∑ j, w j * (ζ ^ m j) ^ x).re

/-- THE AVERAGED NULL ENERGY IS THE MOMENTUM: over a full period the waves vanish and the density sums to N times
    the null momentum. -/
theorem averaged_null_energy_is_the_momentum {M J : ℕ} (ζ : ℂ) (N : ℕ) (hN : ζ ^ N = 1) (p n : Fin M → ℕ)
    (w : Fin J → ℂ) (m : Fin J → ℕ) (hm : ∀ j, ζ ^ m j ≠ 1) :
    ∑ x ∈ range N, density ζ p n w m x = N * momentum p n := by
  simp only [density]
  rw [Finset.sum_add_distrib, Finset.sum_const, Finset.card_range, nsmul_eq_mul]
  have hw : ∑ x ∈ range N, (∑ j, w j * (ζ ^ m j) ^ x).re = 0 := by
    rw [← Complex.re_sum, Finset.sum_comm]
    have : ∀ j, ∑ x ∈ range N, w j * (ζ ^ m j) ^ x = 0 := fun j => by
      rw [← Finset.mul_sum, a_wave_averages_to_zero ζ N (m j) hN (hm j), mul_zero]
    simp [this]
  rw [hw, add_zero]

/-- THE AVERAGED NULL ENERGY CONDITION for the field of quanta: over a full period the density never sums
    below zero. -/
theorem averaged_null_energy_condition {M J : ℕ} (ζ : ℂ) (N : ℕ) (hN : ζ ^ N = 1) (p n : Fin M → ℕ)
    (w : Fin J → ℂ) (m : Fin J → ℕ) (hm : ∀ j, ζ ^ m j ≠ 1) :
    0 ≤ ∑ x ∈ range N, density ζ p n w m x := by
  rw [averaged_null_energy_is_the_momentum ζ N hN p n w m hm]
  exact mul_nonneg (Nat.cast_nonneg N) (the_null_momentum_is_a_count p n)

/-- THE DENSITY CAN BE NEGATIVE AT A POINT: one quantum of momentum one, one wave of weight three, period two.
    The density at the second point is minus two; its sum over the period is two, its average one. -/
theorem the_density_can_be_negative :
    density (-1 : ℂ) (fun _ : Fin 1 => 1) (fun _ => 1) (fun _ : Fin 1 => (3 : ℂ)) (fun _ => 1) 1 = -2 ∧
    0 ≤ ∑ x ∈ range 2, density (-1 : ℂ) (fun _ : Fin 1 => 1) (fun _ => 1) (fun _ : Fin 1 => (3 : ℂ)) (fun _ => 1) x ∧
    ∑ x ∈ range 2, density (-1 : ℂ) (fun _ : Fin 1 => 1) (fun _ => 1) (fun _ : Fin 1 => (3 : ℂ)) (fun _ => 1) x = 2 := by
  refine ⟨?_, averaged_null_energy_condition (-1) 2 (by norm_num) _ _ _ _ (fun _ => by norm_num), ?_⟩
  · simp [density, momentum]; norm_num
  · rw [averaged_null_energy_is_the_momentum (-1) 2 (by norm_num) _ _ _ _ (fun _ => by norm_num)]
    simp [momentum]

/-! ## Part VII. Focusing -/

/-- THE RAYCHAUDHURI EQUATION FOCUSES: in steps, the expansion loses its square, the shear's square and the null
    energy, so it drops by at least the null energy. -/
theorem raychaudhuri_focuses (θ σ ρ : ℕ → ℝ) (hR : ∀ i, θ (i + 1) = θ i - θ i ^ 2 / 2 - σ i ^ 2 - ρ i) :
    ∀ i, θ (i + 1) ≤ θ i - ρ i := by
  intro i; rw [hR i]; nlinarith [sq_nonneg (θ i), sq_nonneg (σ i)]

/-- THE EXPANSION IS BOUNDED BY THE AVERAGED ENERGY. -/
theorem expansion_bound (θ ρ : ℕ → ℝ) (h : ∀ i, θ (i + 1) ≤ θ i - ρ i) :
    ∀ n, θ n ≤ θ 0 - ∑ i ∈ range n, ρ i := by
  intro n
  induction n with
  | zero => simp
  | succ k ih => rw [Finset.sum_range_succ]; have := h k; linarith

/-- NO TRAVERSABLE PASSAGE: a bundle that converges at the entrance, through a passage whose averaged null energy
    is nonnegative, still converges at the exit. -/
theorem no_traversable_passage (θ ρ : ℕ → ℝ) (h : ∀ i, θ (i + 1) ≤ θ i - ρ i) (h0 : θ 0 < 0) (N : ℕ)
    (hN : 0 ≤ ∑ i ∈ range N, ρ i) : θ N < 0 := by
  have := expansion_bound θ ρ h N; linarith

/-- A REOPENING NEEDS NEGATIVE ENERGY ON AVERAGE. -/
theorem a_reopening_needs_negative_average (θ ρ : ℕ → ℝ) (h : ∀ i, θ (i + 1) ≤ θ i - ρ i) (h0 : θ 0 < 0)
    (N : ℕ) (hN : 0 ≤ θ N) : ∑ i ∈ range N, ρ i < 0 := by
  have := expansion_bound θ ρ h N; linarith

/-! ## Part VIII. The field of quanta in the passage -/

/-- NO TRAVERSABLE PASSAGE FOR THE FIELD OF QUANTA: a bundle obeying the Raychaudhuri equation through a full period
    of the field's null energy, converging at the entrance, converges at the exit. -/
theorem no_traversable_passage_for_the_field_of_quanta {M J : ℕ} (ζ : ℂ) (N : ℕ) (hN : ζ ^ N = 1)
    (p n : Fin M → ℕ) (w : Fin J → ℂ) (m : Fin J → ℕ) (hm : ∀ j, ζ ^ m j ≠ 1) (θ σ : ℕ → ℝ)
    (hR : ∀ i, θ (i + 1) = θ i - θ i ^ 2 / 2 - σ i ^ 2 - density ζ p n w m i) (h0 : θ 0 < 0) : θ N < 0 :=
  no_traversable_passage θ (density ζ p n w m) (raychaudhuri_focuses θ σ _ hR) h0 N
    (averaged_null_energy_condition ζ N hN p n w m hm)

/-! ## Part IX. The delay -/

/-- The ray's own term of the delay: κ times the null energy summed along the ray. It is the source term of the
    weak-field law at that ray; the whole delay of a ray also depends on the energy along its neighbours, and
    Part XIII carries the law across the rays. -/
def delay (κ : ℝ) (ρ : ℕ → ℝ) (N : ℕ) : ℝ := κ * ∑ i ∈ range N, ρ i

/-- THE OWN TERM IS NEVER NEGATIVE when the null energy summed along the ray is not. -/
theorem no_shortcut (κ : ℝ) (hκ : 0 < κ) (ρ : ℕ → ℝ) (N : ℕ) (hN : 0 ≤ ∑ i ∈ range N, ρ i) : 0 ≤ delay κ ρ N :=
  mul_nonneg hκ.le hN

/-- A NEGATIVE OWN TERM NEEDS NEGATIVE ENERGY ON AVERAGE along the ray. -/
theorem a_shortcut_needs_negative_average (κ : ℝ) (hκ : 0 < κ) (ρ : ℕ → ℝ) (N : ℕ) (h : delay κ ρ N < 0) :
    ∑ i ∈ range N, ρ i < 0 := by
  by_contra hc; exact absurd (no_shortcut κ hκ ρ N (not_lt.mp hc)) (not_le.mpr h)

/-- THE OWN TERM THROUGH THE FIELD OF QUANTA is never negative over a full period. -/
theorem no_shortcut_for_the_field_of_quanta {M J : ℕ} (κ : ℝ) (hκ : 0 < κ) (ζ : ℂ) (N : ℕ) (hN : ζ ^ N = 1)
    (p n : Fin M → ℕ) (w : Fin J → ℂ) (m : Fin J → ℕ) (hm : ∀ j, ζ ^ m j ≠ 1) :
    0 ≤ delay κ (density ζ p n w m) N :=
  no_shortcut κ hκ _ N (averaged_null_energy_condition ζ N hN p n w m hm)

/-! ## Part X. The Casimir plates -/

/-- The null energy of the Casimir stress tensor c · diag(-1, 1, 1, -3), plates normal to the last axis, along the
    null direction (1, a, b, d). -/
def casimirNull (c a b d : ℝ) : ℝ := c * (-1) + c * a ^ 2 + c * b ^ 2 + c * (-3) * d ^ 2

/-- CASIMIR, ALONG THE PLATES: on every null ray parallel to the plates the null energy is exactly zero. -/
theorem casimir_null_energy_along_the_plates (c a b : ℝ) (h : a ^ 2 + b ^ 2 = 1) : casimirNull c a b 0 = 0 := by
  simp only [casimirNull]; linear_combination c * h

/-- CASIMIR, ACROSS THE PLATES: on the ray normal to the plates the null energy between them is negative; that ray
    crosses the plates' own matter, which the averaged condition counts. -/
theorem casimir_null_energy_across_the_plates (c : ℝ) (hc : 0 < c) : casimirNull c 0 0 1 < 0 := by
  simp only [casimirNull]; nlinarith

/-- NO SHORTCUT THROUGH SPACETIME. For the field of quanta: its null energy averaged over a full period is its null
    momentum and never negative, though negative at a point; a bundle obeying the Raychaudhuri equation that
    converges at the entrance converges at the exit; no ray arrives early; any opening or shortcut needs negative
    energy on average; along the Casimir plates the null energy is exactly zero. -/
theorem no_shortcut_through_spacetime :
    (∀ {M J : ℕ} (ζ : ℂ) (N : ℕ), ζ ^ N = 1 → ∀ (p n : Fin M → ℕ) (w : Fin J → ℂ) (m : Fin J → ℕ),
      (∀ j, ζ ^ m j ≠ 1) → ∑ x ∈ range N, density ζ p n w m x = N * momentum p n) ∧
    (∀ {M J : ℕ} (ζ : ℂ) (N : ℕ), ζ ^ N = 1 → ∀ (p n : Fin M → ℕ) (w : Fin J → ℂ) (m : Fin J → ℕ),
      (∀ j, ζ ^ m j ≠ 1) → ∀ θ σ : ℕ → ℝ,
      (∀ i, θ (i + 1) = θ i - θ i ^ 2 / 2 - σ i ^ 2 - density ζ p n w m i) → θ 0 < 0 → θ N < 0) ∧
    (∀ {M J : ℕ} (κ : ℝ), 0 < κ → ∀ (ζ : ℂ) (N : ℕ), ζ ^ N = 1 → ∀ (p n : Fin M → ℕ) (w : Fin J → ℂ)
      (m : Fin J → ℕ), (∀ j, ζ ^ m j ≠ 1) → 0 ≤ delay κ (density ζ p n w m) N) ∧
    (∀ (θ ρ : ℕ → ℝ), (∀ i, θ (i + 1) ≤ θ i - ρ i) → θ 0 < 0 → ∀ N, 0 ≤ θ N → ∑ i ∈ range N, ρ i < 0) ∧
    (∀ (κ : ℝ), 0 < κ → ∀ (ρ : ℕ → ℝ) (N : ℕ), delay κ ρ N < 0 → ∑ i ∈ range N, ρ i < 0) ∧
    (∀ c a b : ℝ, a ^ 2 + b ^ 2 = 1 → casimirNull c a b 0 = 0) :=
  ⟨fun ζ N hN p n w m hm => averaged_null_energy_is_the_momentum ζ N hN p n w m hm,
   fun ζ N hN p n w m hm θ σ hR h0 => no_traversable_passage_for_the_field_of_quanta ζ N hN p n w m hm θ σ hR h0,
   fun κ hκ ζ N hN p n w m hm => no_shortcut_for_the_field_of_quanta κ hκ ζ N hN p n w m hm,
   fun θ ρ h h0 N hN => a_reopening_needs_negative_average θ ρ h h0 N hN,
   a_shortcut_needs_negative_average,
   casimir_null_energy_along_the_plates⟩

end SHORTCUT

/-! ## Part XI. A world of many records -/

namespace WORLD
open SPHYS.Arrow Finset

/-- A world of K records, each a two-well domain, under one pattern of fields f. -/
noncomputable def worldStep {K : ℕ} (f : Fin K → ℝ) (s : Fin K → Bool) : Fin K → Bool := fun k => step (f k) (s k)

/-- The heat the world releases into its bath at that step: the sum over its records. -/
noncomputable def worldReleased {K : ℕ} (f : Fin K → ℝ) (s : Fin K → Bool) : ℝ := ∑ k, released (f k) (s k)

/-- An event of the world: one pattern of fields that changes at least one record, its heat released. -/
def worldEvent {K : ℕ} (u v : (Fin K → Bool) × ℝ) : Prop :=
  ∃ f : Fin K → ℝ, worldStep f u.1 ≠ u.1 ∧ v = (worldStep f u.1, u.2 + worldReleased f u.1)

theorem world_released_nonneg {K : ℕ} (f : Fin K → ℝ) (s : Fin K → Bool) : 0 ≤ worldReleased f s :=
  sum_nonneg (fun k _ => released_nonneg (f k) (s k))

/-- EVERY EVENT OF THE WORLD REGISTERS: whichever records change, the world's heat rises by at least two units. -/
theorem every_world_event_registers {K : ℕ} :
    ∀ u v : (Fin K → Bool) × ℝ, worldEvent u v → u.2 + 2 ≤ v.2 := by
  rintro u v ⟨f, hf, rfl⟩
  obtain ⟨k, hk⟩ : ∃ k, worldStep f u.1 k ≠ u.1 k := by
    by_contra h
    push_neg at h
    exact hf (funext h)
  have hk' : step (f k) (u.1 k) ≠ u.1 k := hk
  have h2 := a_switch_costs_at_least_two hk'
  have hle : released (f k) (u.1 k) ≤ worldReleased f u.1 :=
    single_le_sum (f := fun j => released (f j) (u.1 j)) (fun j _ => released_nonneg (f j) (u.1 j)) (mem_univ k)
  show u.2 + 2 ≤ u.2 + worldReleased f u.1
  linarith

theorem the_world_count_grows {K : ℕ} :
    ∀ {a c : (Fin K → Bool) × ℝ} {n : ℕ}, CHRONO.Path worldEvent a c n → a.2 + 2 * n ≤ c.2 := by
  intro a c n p
  induction p with
  | here _ => simp
  | next hab _ ih => have := every_world_event_registers _ _ hab; push_cast; linarith

/-- NO CLOSED HISTORY OF THE WORLD: for any number of records, no history of one event or more returns the world,
    every record and the bath, to where it began. -/
theorem no_closed_history_of_the_world {K : ℕ} (a : (Fin K → Bool) × ℝ) (n : ℕ) (hn : 0 < n) :
    ¬ CHRONO.Path worldEvent a a n := by
  intro p
  have := the_world_count_grows p
  have : (0 : ℝ) < n := by exact_mod_cast hn
  linarith

end WORLD

/-! ## Part XII. The count in every frame, and the straight path -/

namespace FRAME

/-- An event in one dimension of space: its time and its place, light speed one. -/
abbrev Ev := ℝ × ℝ

/-- The factor of a boost of velocity u. -/
noncomputable def gam (u : ℝ) : ℝ := 1 / Real.sqrt (1 - u ^ 2)

/-- The Lorentz boost of velocity u. -/
noncomputable def boost (u : ℝ) (p : Ev) : Ev := (gam u * (p.1 - u * p.2), gam u * (p.2 - u * p.1))

/-- The square of the interval between two events. -/
def interval2 (p q : Ev) : ℝ := (q.1 - p.1) ^ 2 - (q.2 - p.2) ^ 2

/-- The count a clock registers along the straight segment from p to q. -/
noncomputable def segCount (p q : Ev) : ℝ := Real.sqrt (interval2 p q)

/-- The count a clock registers along a path through a list of events. -/
noncomputable def pathCount : List Ev → ℝ
  | [] => 0
  | [_] => 0
  | p :: q :: rest => segCount p q + pathCount (q :: rest)

theorem gam_sq (u : ℝ) (hu : u ^ 2 < 1) : gam u ^ 2 * (1 - u ^ 2) = 1 := by
  have h : 0 < 1 - u ^ 2 := by linarith
  unfold gam
  rw [div_pow, one_pow, Real.sq_sqrt h.le]
  field_simp

/-- THE INTERVAL IS FRAME-FREE: every boost below light speed leaves the interval between two events unchanged. -/
theorem interval_is_frame_free (u : ℝ) (hu : u ^ 2 < 1) (p q : Ev) :
    interval2 (boost u p) (boost u q) = interval2 p q := by
  have hg := gam_sq u hu
  simp only [interval2, boost]
  linear_combination ((q.1 - p.1) ^ 2 - (q.2 - p.2) ^ 2) * hg

/-- THE COUNT IS FRAME-FREE along a segment. -/
theorem the_count_is_frame_free (u : ℝ) (hu : u ^ 2 < 1) (p q : Ev) :
    segCount (boost u p) (boost u q) = segCount p q := by
  unfold segCount
  rw [interval_is_frame_free u hu p q]

/-- AND ALONG EVERY PATH: the count a clock registers along a path takes one value in every frame. -/
theorem the_path_count_is_frame_free (u : ℝ) (hu : u ^ 2 < 1) :
    ∀ l : List Ev, pathCount (l.map (boost u)) = pathCount l
  | [] => rfl
  | [_] => rfl
  | p :: q :: rest => by
    have ih := the_path_count_is_frame_free u hu (q :: rest)
    simp only [List.map_cons] at ih ⊢
    simp only [pathCount]
    rw [the_count_is_frame_free u hu p q, ih]

/-- THE STRAIGHT PATH REGISTERS MOST: between two events, a clock that goes by way of a third event, along two
    segments each within the light cone, registers no more than the clock that goes straight. -/
theorem the_straight_path_registers_most (p q r : Ev) (h1 : |q.2 - p.2| ≤ q.1 - p.1)
    (h2 : |r.2 - q.2| ≤ r.1 - q.1) : segCount p q + segCount q r ≤ segCount p r := by
  obtain ⟨a1l, a1r⟩ := abs_le.mp h1
  obtain ⟨b1l, b1r⟩ := abs_le.mp h2
  set a0 := q.1 - p.1; set a1 := q.2 - p.2; set b0 := r.1 - q.1; set b1 := r.2 - q.2
  have hA : 0 ≤ a0 ^ 2 - a1 ^ 2 := by nlinarith
  have hB : 0 ≤ b0 ^ 2 - b1 ^ 2 := by nlinarith
  have hcross : 0 ≤ a0 * b0 - a1 * b1 := by
    nlinarith [mul_nonneg (by linarith : (0:ℝ) ≤ a0 - a1) (by linarith : (0:ℝ) ≤ b0 + b1),
      mul_nonneg (by linarith : (0:ℝ) ≤ a0 + a1) (by linarith : (0:ℝ) ≤ b0 - b1)]
  have hprod : Real.sqrt (a0 ^ 2 - a1 ^ 2) * Real.sqrt (b0 ^ 2 - b1 ^ 2) ≤ a0 * b0 - a1 * b1 := by
    rw [← Real.sqrt_mul hA]
    calc Real.sqrt ((a0 ^ 2 - a1 ^ 2) * (b0 ^ 2 - b1 ^ 2))
        ≤ Real.sqrt ((a0 * b0 - a1 * b1) ^ 2) := Real.sqrt_le_sqrt (by nlinarith [sq_nonneg (a0 * b1 - a1 * b0)])
      _ = a0 * b0 - a1 * b1 := Real.sqrt_sq hcross
  have hpr : r.1 - p.1 = a0 + b0 := by simp only [a0, b0]; ring
  have hpr2 : r.2 - p.2 = a1 + b1 := by simp only [a1, b1]; ring
  have hsq : (Real.sqrt (a0 ^ 2 - a1 ^ 2) + Real.sqrt (b0 ^ 2 - b1 ^ 2)) ^ 2 ≤ (a0 + b0) ^ 2 - (a1 + b1) ^ 2 := by
    have e1 := Real.sq_sqrt hA
    have e2 := Real.sq_sqrt hB
    nlinarith
  unfold segCount interval2
  rw [hpr, hpr2]
  rw [← Real.sqrt_sq (add_nonneg (Real.sqrt_nonneg (a0 ^ 2 - a1 ^ 2)) (Real.sqrt_nonneg (b0 ^ 2 - b1 ^ 2)))]
  exact Real.sqrt_le_sqrt hsq

/-- THE PATH THAT TURNS REGISTERS STRICTLY LESS: if the two segments are not along one line, the clock that went by
    way of the third event registers strictly less than the clock that went straight. -/
theorem the_turning_path_registers_less (p q r : Ev) (h1 : |q.2 - p.2| ≤ q.1 - p.1)
    (h2 : |r.2 - q.2| ≤ r.1 - q.1)
    (hturn : (q.1 - p.1) * (r.2 - q.2) - (q.2 - p.2) * (r.1 - q.1) ≠ 0) :
    segCount p q + segCount q r < segCount p r := by
  obtain ⟨a1l, a1r⟩ := abs_le.mp h1
  obtain ⟨b1l, b1r⟩ := abs_le.mp h2
  set a0 := q.1 - p.1; set a1 := q.2 - p.2; set b0 := r.1 - q.1; set b1 := r.2 - q.2
  have hA : 0 ≤ a0 ^ 2 - a1 ^ 2 := by nlinarith
  have hB : 0 ≤ b0 ^ 2 - b1 ^ 2 := by nlinarith
  have hcross : 0 ≤ a0 * b0 - a1 * b1 := by
    nlinarith [mul_nonneg (by linarith : (0:ℝ) ≤ a0 - a1) (by linarith : (0:ℝ) ≤ b0 + b1),
      mul_nonneg (by linarith : (0:ℝ) ≤ a0 + a1) (by linarith : (0:ℝ) ≤ b0 - b1)]
  have hpos : 0 < (a0 * b1 - a1 * b0) ^ 2 := by positivity
  have hprod : Real.sqrt (a0 ^ 2 - a1 ^ 2) * Real.sqrt (b0 ^ 2 - b1 ^ 2) < a0 * b0 - a1 * b1 := by
    rw [← Real.sqrt_mul hA]
    calc Real.sqrt ((a0 ^ 2 - a1 ^ 2) * (b0 ^ 2 - b1 ^ 2))
        < Real.sqrt ((a0 * b0 - a1 * b1) ^ 2) := Real.sqrt_lt_sqrt (mul_nonneg hA hB) (by nlinarith)
      _ = a0 * b0 - a1 * b1 := Real.sqrt_sq hcross
  have hpr : r.1 - p.1 = a0 + b0 := by simp only [a0, b0]; ring
  have hpr2 : r.2 - p.2 = a1 + b1 := by simp only [a1, b1]; ring
  have hsq : (Real.sqrt (a0 ^ 2 - a1 ^ 2) + Real.sqrt (b0 ^ 2 - b1 ^ 2)) ^ 2 < (a0 + b0) ^ 2 - (a1 + b1) ^ 2 := by
    have e1 := Real.sq_sqrt hA
    have e2 := Real.sq_sqrt hB
    nlinarith
  unfold segCount interval2
  rw [hpr, hpr2]
  rw [← Real.sqrt_sq (add_nonneg (Real.sqrt_nonneg (a0 ^ 2 - a1 ^ 2)) (Real.sqrt_nonneg (b0 ^ 2 - b1 ^ 2)))]
  exact Real.sqrt_lt_sqrt (sq_nonneg _) hsq

/-- The twin who stays: from the parting at (0, 0) to the meeting at (10, 0). -/
def home : List Ev := [(0, 0), (10, 0)]
/-- The twin who travels: out at 0.6 to (5, 3) and back to the meeting. -/
def trip : List Ev := [(0, 0), (5, 3), (10, 0)]

/-- THE TWINS IN EVERY FRAME: in every frame below light speed the twin who stayed registers 10 and the traveller 8.
    No frame is preferred, and no frame changes either count. -/
theorem the_twins_in_every_frame (u : ℝ) (hu : u ^ 2 < 1) :
    pathCount (home.map (boost u)) = 10 ∧ pathCount (trip.map (boost u)) = 8 := by
  rw [the_path_count_is_frame_free u hu, the_path_count_is_frame_free u hu]
  have h100 : Real.sqrt 100 = 10 := by
    rw [show (100 : ℝ) = 10 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
  have h16 : Real.sqrt 16 = 4 := by
    rw [show (16 : ℝ) = 4 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
  constructor
  · simp only [home, pathCount, segCount, interval2]; norm_num [h100]
  · simp only [trip, pathCount, segCount, interval2]; norm_num [h16]

end FRAME

/-! ## Part XIII. The delay across the rays -/

namespace TRANSVERSE
open Finset

/-- THE DELAY IS NONNEGATIVE ON EVERY RAY. Rays at transverse sites 0, ..., n+1 of one transverse axis; d i the delay of
    the ray at site i against the straight chord through the two reference rays outside the region, d 0 = d (n+1) = 0;
    ρ i the null energy summed along the ray at site i. The weak-field law is the transverse Poisson equation
    d (i-1) - 2 d i + d (i+1) = - κ ρ i at the interior sites. If every ray carries nonnegative summed null energy,
    every ray is delayed and none arrives early. -/
theorem the_delay_is_nonneg_on_every_ray (n : ℕ) (κ : ℝ) (hκ : 0 ≤ κ) (d ρ : ℕ → ℝ)
    (h0 : d 0 = 0) (hn : d (n + 1) = 0)
    (hlaw : ∀ i, 1 ≤ i → i ≤ n → d (i - 1) - 2 * d i + d (i + 1) = -(κ * ρ i))
    (hρ : ∀ i, 1 ≤ i → i ≤ n → 0 ≤ ρ i) : ∀ i, i ≤ n + 1 → 0 ≤ d i := by
  classical
  by_contra hneg
  push_neg at hneg
  obtain ⟨i1, hi1, hdi1⟩ := hneg
  obtain ⟨j, hj, hjmin⟩ := exists_min_image (range (n + 2)) d ⟨0, by simp⟩
  have hdj : d j < 0 := lt_of_le_of_lt (hjmin i1 (mem_range.mpr (by omega))) hdi1
  have hex : ∃ k, d k = d j := ⟨j, rfl⟩
  have hk : d (Nat.find hex) = d j := Nat.find_spec hex
  have hkle : Nat.find hex ≤ j := Nat.find_min' hex rfl
  have hjr : j ≤ n + 1 := by have := mem_range.mp hj; omega
  have hk0 : Nat.find hex ≠ 0 := by
    intro h; rw [h, h0] at hk; linarith
  have hkn : Nat.find hex ≠ n + 1 := by
    intro h; rw [h, hn] at hk; linarith
  have hk1 : 1 ≤ Nat.find hex := Nat.pos_of_ne_zero hk0
  have hkn' : Nat.find hex ≤ n := by omega
  have hleft : d (Nat.find hex) < d (Nat.find hex - 1) := by
    have hlt : Nat.find hex - 1 < Nat.find hex := by omega
    have hnot : ¬ d (Nat.find hex - 1) = d j := Nat.find_min hex hlt
    have hge : d j ≤ d (Nat.find hex - 1) := hjmin _ (mem_range.mpr (by omega))
    rw [hk]
    exact lt_of_le_of_ne hge (Ne.symm hnot)
  have hright : d (Nat.find hex) ≤ d (Nat.find hex + 1) := by
    rw [hk]; exact hjmin _ (mem_range.mpr (by omega))
  have hl := hlaw (Nat.find hex) hk1 hkn'
  have hkr := mul_nonneg hκ (hρ (Nat.find hex) hk1 hkn')
  linarith

/-- AN EARLY RAY NEEDS NEGATIVE ENERGY ON SOME RAY. -/
theorem an_early_ray_needs_negative_energy (n : ℕ) (κ : ℝ) (hκ : 0 ≤ κ) (d ρ : ℕ → ℝ)
    (h0 : d 0 = 0) (hn : d (n + 1) = 0)
    (hlaw : ∀ i, 1 ≤ i → i ≤ n → d (i - 1) - 2 * d i + d (i + 1) = -(κ * ρ i))
    (hearly : ∃ i, i ≤ n + 1 ∧ d i < 0) : ∃ i, 1 ≤ i ∧ i ≤ n ∧ ρ i < 0 := by
  by_contra h
  push_neg at h
  obtain ⟨i, hi, hdi⟩ := hearly
  have := the_delay_is_nonneg_on_every_ray n κ hκ d ρ h0 hn hlaw h i hi
  linarith

/-- NO RAY ARRIVES EARLY THROUGH THE FIELD OF QUANTA: each ray carries the field in some state over a full period of its
    null circle, so its summed null energy is N times a null momentum, and every ray is delayed. -/
theorem no_ray_arrives_early_through_the_field_of_quanta {M J : ℕ} (n N : ℕ) (κ : ℝ) (hκ : 0 ≤ κ) (ζ : ℂ)
    (hN : ζ ^ N = 1) (p cnt : ℕ → Fin M → ℕ) (w : ℕ → Fin J → ℂ) (m : ℕ → Fin J → ℕ)
    (hm : ∀ i j, ζ ^ m i j ≠ 1) (d : ℕ → ℝ) (h0 : d 0 = 0) (hn : d (n + 1) = 0)
    (hlaw : ∀ i, 1 ≤ i → i ≤ n →
      d (i - 1) - 2 * d i + d (i + 1) = -(κ * ∑ x ∈ range N, SHORTCUT.density ζ (p i) (cnt i) (w i) (m i) x)) :
    ∀ i, i ≤ n + 1 → 0 ≤ d i :=
  the_delay_is_nonneg_on_every_ray n κ hκ d (fun i => ∑ x ∈ range N, SHORTCUT.density ζ (p i) (cnt i) (w i) (m i) x)
    h0 hn hlaw (fun i _ _ => SHORTCUT.averaged_null_energy_condition ζ N hN (p i) (cnt i) (w i) (m i) (hm i))

end TRANSVERSE

/-! ## Part XIV. The averaged condition, carried from the Averaged Condition Seed v0.1 -/

namespace AVG

variable (M r : ℝ) (e : ℕ → ℝ)

/-- The record's own ledger is nonnegative: heat is an accumulated sum of released energies,
each nonnegative. The energy ledger below is kept in exactly this accumulated shape. -/
theorem registration_ledger_nonneg (h : ℕ → ℝ) (s0 : Bool) (n : ℕ) :
    0 ≤ SPHYS.Arrow.heat h s0 n := by
  induction n with
  | zero => exact le_refl 0
  | succ n ih =>
    show 0 ≤ SPHYS.Arrow.heat h s0 n + SPHYS.Arrow.released (h n) (SPHYS.Arrow.run h s0 n)
    linarith [ih, SPHYS.Arrow.released_nonneg (h n) (SPHYS.Arrow.run h s0 n)]

/-- The signed energy ledger of a history `e`: the accumulated total after each step. Step `k`
contributes `e k`, which may be negative: a Casimir-type dip is a negative step. The ledger is
an accumulated sum along the history, never a pointwise density: this is the averaged object. -/
def ledger (e : ℕ → ℝ) : ℕ → ℝ
  | 0 => 0
  | n + 1 => ledger e n + e n

/-- The local loan rule, the discrete shape of the quantum inequalities. Two local clauses:
no step borrows more than `M` (`-M ≤ e k` at every step), and a negative step is repaid at the
very next step with interest (`e (k+1) ≥ -(1 + r) * e k`, the repayment exceeding the dip by the
factor `1 + r`). Each clause speaks of one step, or of two neighbours. Nothing global is assumed. -/
def LoanRule (M r : ℝ) (e : ℕ → ℝ) : Prop :=
  (∀ k, -M ≤ e k) ∧ (∀ k, e k < 0 → -(1 + r) * e k ≤ e (k + 1))

/-- The invariant. After every step, the ledger stands at or above the worse of zero and the
step just taken: a negative ledger is always exactly one fresh dip deep, never deeper. -/
theorem invariant (hr : 0 ≤ r) (hrule : LoanRule M r e) :
    ∀ n, min 0 (e n) ≤ ledger e (n + 1) := by
  intro n
  induction n with
  | zero =>
    show min 0 (e 0) ≤ 0 + e 0
    rw [zero_add]
    exact min_le_right 0 (e 0)
  | succ n ih =>
    show min 0 (e (n + 1)) ≤ ledger e (n + 1) + e (n + 1)
    by_cases hpos : 0 ≤ e (n + 1)
    · rw [min_eq_left hpos]
      by_cases hn : 0 ≤ e n
      · rw [min_eq_left hn] at ih
        linarith
      · have hn' : e n < 0 := lt_of_not_ge hn
        have hrep := hrule.2 n hn'
        rw [min_eq_right hn'.le] at ih
        have hkey : e n + (-(1 + r) * e n) = -r * e n := by ring
        have hnn : 0 ≤ -r * e n := by
          rw [neg_mul]
          exact neg_nonneg.mpr (mul_nonpos_of_nonneg_of_nonpos hr hn'.le)
        linarith
    · have hneg : e (n + 1) < 0 := lt_of_not_ge hpos
      rw [min_eq_right hneg.le]
      suffices h : 0 ≤ ledger e (n + 1) by linarith
      by_cases hn : 0 ≤ e n
      · rw [min_eq_left hn] at ih
        exact ih
      · have hn' : e n < 0 := lt_of_not_ge hn
        have hrep := hrule.2 n hn'
        have hpos' : 0 < -(1 + r) * e n := by
          have h1 : (0 : ℝ) < 1 + r := by linarith
          have h2 : (0 : ℝ) < -e n := by linarith
          have h3 : -(1 + r) * e n = (1 + r) * (-e n) := by ring
          rw [h3]
          exact mul_pos h1 h2
        linarith

/-- The debt is bounded: at no point does the ledger fall below a single step's bound. -/
theorem debt_bounded (hM : 0 ≤ M) (hr : 0 ≤ r) (hrule : LoanRule M r e) (n : ℕ) :
    -M ≤ ledger e n := by
  cases n with
  | zero =>
    show -M ≤ (0 : ℝ)
    linarith
  | succ n =>
    have hinv := invariant M r e hr hrule n
    have hmin : -M ≤ min 0 (e n) := le_min (by linarith) (hrule.1 n)
    linarith

/-- The averaged bar for a complete history: a history that ends on a settled (nonnegative)
step has nonnegative total. Local negative energy is untouched by this statement; the
accumulated total is what is barred from going negative. -/
theorem settled_total_nonneg (hr : 0 ≤ r) (hrule : LoanRule M r e) (n : ℕ) (hn : 0 ≤ e n) :
    0 ≤ ledger e (n + 1) := by
  have hinv := invariant M r e hr hrule n
  rw [min_eq_left hn] at hinv
  exact hinv

/-- A dip is repaid with interest: two steps after a negative step, the ledger stands at or
above the interest earned on the dip, `-r * e n ≥ 0`. -/
theorem dip_repaid_with_interest (hr : 0 ≤ r) (hrule : LoanRule M r e) (n : ℕ)
    (hn : e n < 0) : -r * e n ≤ ledger e (n + 2) := by
  have hinv := invariant M r e hr hrule n
  rw [min_eq_right hn.le] at hinv
  have hrep := hrule.2 n hn
  have hkey : e n + (-(1 + r) * e n) = -r * e n := by ring
  show -r * e n ≤ ledger e (n + 1) + e (n + 1)
  linarith

/-- No sustained negative total: the ledger is never negative two steps running. An enduring
exotic configuration, a warp bubble held open or a wormhole throat kept patent, needs exactly
what this forbids: a negative accumulated total that persists. -/
theorem no_sustained_negative (hr : 0 ≤ r) (hrule : LoanRule M r e) (n : ℕ) :
    ¬ (ledger e (n + 1) < 0 ∧ ledger e (n + 2) < 0) := by
  rintro ⟨h1, h2⟩
  have hinv := invariant M r e hr hrule n
  have hn : e n < 0 := by
    by_contra hcon
    rw [min_eq_left (not_lt.mp hcon)] at hinv
    linarith
  have hrep := dip_repaid_with_interest M r e hr hrule n hn
  have hnn : 0 ≤ -r * e n := by
    rw [neg_mul]
    exact neg_nonneg.mpr (mul_nonpos_of_nonneg_of_nonpos hr hn.le)
  linarith

/-- A Casimir-shaped history: a genuine negative step at 0, repaid with interest at 1, rest
after. It is the standing witness that the loan rule admits local negative energy. -/
def casimirFlux : ℕ → ℝ
  | 0 => -1
  | 1 => 3
  | _ + 2 => 0

/-- The Casimir-shaped history obeys the loan rule (bound `M = 1`, interest rate `r = 2`). -/
theorem casimir_flux_obeys : LoanRule 1 2 casimirFlux := by
  constructor
  · intro k
    rcases k with _ | _ | k
    · show (-1 : ℝ) ≤ -1
      exact le_refl _
    · show (-1 : ℝ) ≤ 3
      norm_num
    · show (-1 : ℝ) ≤ 0
      norm_num
  · intro k hk
    rcases k with _ | _ | k
    · show (-(1 + 2 : ℝ)) * (-1) ≤ 3
      norm_num
    · have h1 : casimirFlux 1 = 3 := rfl
      rw [h1] at hk
      norm_num at hk
    · have h2 : casimirFlux (k + 2) = 0 := rfl
      rw [h2] at hk
      exact (lt_irrefl 0 hk).elim

/-- The witness really dips: its first step is negative. Local negative energy exists in the
model, exactly as between Casimir plates. -/
theorem casimir_dips : casimirFlux 0 < 0 := by
  show (-1 : ℝ) < 0
  norm_num

/-- And its accumulated total is nonnegative: the dip was a loan, and the ledger collected
with interest (total after two steps is exactly the interest, `2`). -/
theorem casimir_total_nonneg : 0 ≤ ledger casimirFlux 2 := by
  show (0 : ℝ) ≤ (0 + -1) + 3
  norm_num

/-- Capstone. From the local loan rule alone, the averaged bar: bounded debt, nonnegative
total for every settled history, every dip repaid with interest, and no negative total ever
sustained, while a Casimir-shaped history with a genuine negative step obeys the rule.
Pointwise negative energy is admitted; the averaged total is what cannot go negative and stay. -/
theorem averaged_condition (hM : 0 ≤ M) (hr : 0 ≤ r) (hrule : LoanRule M r e) :
    (∀ n, -M ≤ ledger e n) ∧
    (∀ n, 0 ≤ e n → 0 ≤ ledger e (n + 1)) ∧
    (∀ n, e n < 0 → -r * e n ≤ ledger e (n + 2)) ∧
    (∀ n, ¬ (ledger e (n + 1) < 0 ∧ ledger e (n + 2) < 0)) ∧
    LoanRule 1 2 casimirFlux ∧ casimirFlux 0 < 0 ∧ 0 ≤ ledger casimirFlux 2 :=
  ⟨debt_bounded M r e hM hr hrule,
   settled_total_nonneg M r e hr hrule,
   dip_repaid_with_interest M r e hr hrule,
   no_sustained_negative M r e hr hrule,
   casimir_flux_obeys, casimir_dips, casimir_total_nonneg⟩

end AVG

/-! ## Part XV. The loan rule at work: the record at a positive temperature, every field obeying the rule, and the rule in either direction of time -/

namespace LOAN
open AVG Finset

/-- The ledger is the running sum of the steps. -/
theorem ledger_eq_sum (e : ℕ → ℝ) : ∀ n, ledger e n = ∑ i ∈ range n, e i
  | 0 => by simp [ledger]
  | n + 1 => by
    rw [Finset.sum_range_succ, ← ledger_eq_sum e n]
    simp only [ledger]

/-- THE SETTLED BOUND. Under the loan rule, with interest or without, a history that ends on a settled step stands at or
    above zero, and at or above every step of it that repays no loan. -/
theorem settled_bound (M r : ℝ) (e : ℕ → ℝ) (hr : 0 ≤ r) (hrule : LoanRule M r e) :
    ∀ n, 0 ≤ e n → 0 ≤ ledger e (n + 1) ∧
      ∀ k, k ≤ n → (k = 0 ∨ 0 ≤ e (k - 1)) → e k ≤ ledger e (n + 1) := by
  intro n
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    intro hn
    rcases Nat.eq_zero_or_pos n with h0 | hpos
    · subst h0
      have hl : ledger e (0 + 1) = e 0 := by simp [ledger]
      refine ⟨by rw [hl]; exact hn, fun k hk _ => ?_⟩
      have hk0 : k = 0 := by omega
      subst hk0
      rw [hl]
    · obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
      have hl : ledger e (m + 1 + 1) = ledger e (m + 1) + e (m + 1) := by simp only [ledger]
      by_cases hprev : 0 ≤ e m
      · obtain ⟨ih1, ih2⟩ := ih m (by omega) hprev
        refine ⟨by rw [hl]; linarith, fun k hk hkc => ?_⟩
        rw [hl]
        rcases Nat.lt_or_ge k (m + 1) with hk' | hk'
        · have := ih2 k (by omega) hkc
          linarith
        · have hkm : k = m + 1 := by omega
          subst hkm
          linarith
      · have hneg : e m < 0 := lt_of_not_ge hprev
        have hrep := hrule.2 m hneg
        have hint : 0 ≤ -r * e m := by nlinarith
        have hpair : 0 ≤ e m + e (m + 1) := by nlinarith
        rcases Nat.eq_zero_or_pos m with hm0 | hmpos
        · subst hm0
          have hl0 : ledger e (0 + 1 + 1) = e 0 + e 1 := by simp [ledger]
          refine ⟨by rw [hl0]; linarith, fun k hk hkc => ?_⟩
          rw [hl0]
          interval_cases k
          · linarith
          · rcases hkc with h | h
            · exact absurd h (by norm_num)
            · exact absurd h (by simpa using hprev)
        · obtain ⟨j, rfl⟩ : ∃ j, m = j + 1 := ⟨m - 1, by omega⟩
          have hj : 0 ≤ e j := by
            by_contra hjn
            have hjneg : e j < 0 := lt_of_not_ge hjn
            have := hrule.2 j hjneg
            nlinarith
          obtain ⟨ih1, ih2⟩ := ih j (by omega) hj
          have hl2 : ledger e (j + 1 + 1 + 1) = ledger e (j + 1) + e (j + 1) + e (j + 1 + 1) := by
            simp only [ledger]
          refine ⟨by rw [hl2]; linarith, fun k hk hkc => ?_⟩
          rw [hl2]
          rcases Nat.lt_or_ge k (j + 1) with hk' | hk'
          · have := ih2 k (by omega) hkc
            linarith
          · rcases Nat.lt_or_ge k (j + 2) with hk2 | hk2
            · have hkj : k = j + 1 := by omega
              subst hkj
              linarith
            · have hkj : k = j + 2 := by omega
              subst hkj
              rcases hkc with h | h
              · omega
              · exact absurd h (by simpa using hprev)

/-- A CLOSED HISTORY REGISTERS NOTHING, at any temperature. The heat of the record is kept on a ledger whose loans, heat
    the bath lends, obey the loan rule, repaid at the next step with interest or without. If the history ends settled
    and its total is back at zero, then every step of it that repays no loan released less than the price c of a
    registration: every switch in a closed history is the repayment of a loan taken the step before. -/
theorem a_closed_history_registers_nothing (M r : ℝ) (e : ℕ → ℝ) (hr : 0 ≤ r) (hrule : LoanRule M r e)
    (c : ℝ) (hc : 0 < c) (n : ℕ) (hn : 0 ≤ e n) (hclosed : ledger e (n + 1) = 0) :
    ∀ k, k ≤ n → (k = 0 ∨ 0 ≤ e (k - 1)) → e k < c := by
  intro k hk hkc
  have := (settled_bound M r e hr hrule n hn).2 k hk hkc
  linarith

/-- Thermal flips: the bath lends two units, a flip repays them, and again. -/
def flips : ℕ → ℝ
  | 0 => -2
  | 1 => 2
  | 2 => -2
  | 3 => 2
  | _ + 4 => 0

/-- THERMAL FLIPS CLOSE AND REGISTER NOTHING. Loans repaid without interest obey the rule; the history ends settled
    with its total back at zero; and each of its two positive steps repays the loan of the step before. What a positive
    temperature can close is a history of loans repaid, never a registration. -/
theorem thermal_flips_close :
    LoanRule 2 0 flips ∧ 0 ≤ flips 3 ∧ ledger flips 4 = 0 ∧ flips 1 = 2 ∧ flips 3 = 2 ∧ flips 0 < 0 ∧ flips 2 < 0 := by
  refine ⟨⟨fun k => ?_, fun k hk => ?_⟩, by norm_num [flips], by norm_num [ledger, flips], rfl, rfl,
    by norm_num [flips], by norm_num [flips]⟩
  · rcases k with _ | _ | _ | _ | k <;> norm_num [flips]
  · rcases k with _ | _ | _ | _ | k
    · norm_num [flips]
    · norm_num [flips] at hk
    · norm_num [flips]
    · norm_num [flips] at hk
    · norm_num [flips] at hk

/-- NO PASSAGE UNDER THE LOAN RULE: for any field whose null energy along the ray obeys the loan rule, a bundle obeying
    the step-form focusing law that converges at the entrance converges past a settled exit. -/
theorem no_traversable_passage_under_the_loan_rule (M r : ℝ) (hr : 0 ≤ r) (ρ : ℕ → ℝ) (hrule : LoanRule M r ρ)
    (θ σ : ℕ → ℝ) (hR : ∀ i, θ (i + 1) = θ i - θ i ^ 2 / 2 - σ i ^ 2 - ρ i) (h0 : θ 0 < 0) (n : ℕ)
    (hn : 0 ≤ ρ n) : θ (n + 1) < 0 :=
  SHORTCUT.no_traversable_passage θ ρ (SHORTCUT.raychaudhuri_focuses θ σ ρ hR) h0 (n + 1)
    (by rw [← ledger_eq_sum]; exact settled_total_nonneg M r ρ hr hrule n hn)

/-- NO EARLY RAY UNDER THE LOAN RULE: rays whose null energy obeys the loan rule and that leave the region settled are
    all delayed under the weak-field law across the rays. -/
theorem no_ray_arrives_early_under_the_loan_rule (n N : ℕ) (κ : ℝ) (hκ : 0 ≤ κ) (M r : ℝ) (hr : 0 ≤ r)
    (E : ℕ → ℕ → ℝ) (hrule : ∀ i, LoanRule M r (E i)) (hexit : ∀ i, 0 ≤ E i N) (d : ℕ → ℝ)
    (h0 : d 0 = 0) (hn : d (n + 1) = 0)
    (hlaw : ∀ i, 1 ≤ i → i ≤ n → d (i - 1) - 2 * d i + d (i + 1) = -(κ * ledger (E i) (N + 1))) :
    ∀ i, i ≤ n + 1 → 0 ≤ d i :=
  TRANSVERSE.the_delay_is_nonneg_on_every_ray n κ hκ d (fun i => ledger (E i) (N + 1)) h0 hn hlaw
    (fun i _ _ => settled_total_nonneg M r (E i) hr (hrule i) N (hexit i))

/-- EVERY TAIL OBEYS THE RULE. The loan rule speaks of one step or of two neighbours, so it holds of the history read
    from any step on. -/
theorem loan_rule_shift (M r : ℝ) (e : ℕ → ℝ) (hrule : LoanRule M r e) (m : ℕ) :
    LoanRule M r (fun i => e (m + i)) := by
  refine ⟨fun k => hrule.1 (m + k), fun k hk => ?_⟩
  simp only at hk ⊢
  rw [← Nat.add_assoc]
  exact hrule.2 (m + k) hk

/-- The ledger of a history is the ledger of its first a steps plus the ledger of the history read from step a. -/
theorem ledger_add (e : ℕ → ℝ) (a : ℕ) : ∀ b, ledger e (a + b) = ledger e a + ledger (fun i => e (a + i)) b
  | 0 => by simp [ledger]
  | b + 1 => by
      show ledger e (a + b + 1) = ledger e a + ledger (fun i => e (a + i)) (b + 1)
      simp only [ledger]
      rw [ledger_add e a b]
      ring

/-- A CLOSED HISTORY REPAYS AT PAR. Under the loan rule, with interest or without, let a history end settled with its
    total back at zero. Then every step of it that repays no loan is a loan or nothing, and every loan in it is repaid
    exactly, the repayment carrying no surplus and the rate of interest zero. No registration hides inside a
    repayment. -/
theorem a_closed_history_repays_exactly (M r : ℝ) (e : ℕ → ℝ) (hr : 0 ≤ r) (hrule : LoanRule M r e) (n : ℕ)
    (hn : 0 ≤ e n) (hclosed : ledger e (n + 1) = 0) :
    (∀ k, k ≤ n → (k = 0 ∨ 0 ≤ e (k - 1)) → e k ≤ 0) ∧
    (∀ k, k ≤ n → e k < 0 → e k + e (k + 1) = 0 ∧ r = 0) := by
  refine ⟨fun k hk hkc => ?_, fun k hk hneg => ?_⟩
  · by_contra h
    push_neg at h
    exact lt_irrefl _ (a_closed_history_registers_nothing M r e hr hrule (e k) h n hn hclosed k hk hkc)
  · have hkn : k < n := by
      rcases Nat.lt_or_ge k n with h | h
      · exact h
      · have hk' : k = n := by omega
        rw [hk'] at hneg
        linarith
    have hprev : 0 ≤ ledger e k := by
      rcases Nat.eq_zero_or_pos k with h0 | hpos
      · rw [h0]; simp [ledger]
      · obtain ⟨j, rfl⟩ : ∃ j, k = j + 1 := ⟨k - 1, by omega⟩
        apply settled_total_nonneg M r e hr hrule j
        by_contra hc
        push_neg at hc
        have hrep := hrule.2 j hc
        nlinarith
    have htail : 0 ≤ ledger (fun i => e (k + 1 + 1 + i)) (n - k - 1) := by
      rcases Nat.eq_zero_or_pos (n - k - 1) with h0 | hpos
      · rw [h0]; simp [ledger]
      · obtain ⟨q, hq⟩ : ∃ q, n - k - 1 = q + 1 := ⟨n - k - 2, by omega⟩
        rw [hq]
        have hs : 0 ≤ e (k + 1 + 1 + q) := by
          have hidx : k + 1 + 1 + q = n := by omega
          rw [hidx]; exact hn
        exact settled_total_nonneg M r (fun i => e (k + 1 + 1 + i)) hr (loan_rule_shift M r e hrule (k + 1 + 1)) q hs
    have hsplit := ledger_add e (k + 1 + 1) (n - k - 1)
    have hidx : k + 1 + 1 + (n - k - 1) = n + 1 := by omega
    rw [hidx] at hsplit
    have hpair : ledger e (k + 1 + 1) = ledger e k + e k + e (k + 1) := by simp only [ledger]
    rw [hsplit, hpair] at hclosed
    have hrep := hrule.2 k hneg
    have hint : 0 ≤ -r * e k := by nlinarith [mul_nonneg hr (le_of_lt (neg_pos.mpr hneg))]
    have hsum : e k + e (k + 1) = 0 := by nlinarith
    refine ⟨hsum, ?_⟩
    have hre : r * e k = 0 := by nlinarith
    exact (mul_eq_zero.mp hre).resolve_right (ne_of_lt hneg)

/-- THE ZERO-TEMPERATURE LIMIT. When the bath lends nothing, the bound on loans zero, a closed settled history is a
    history in which nothing happens: every step of it is zero. The positive-temperature theorem returns the
    zero-temperature one. -/
theorem the_zero_temperature_limit (r : ℝ) (e : ℕ → ℝ) (hr : 0 ≤ r) (hrule : LoanRule 0 r e) (n : ℕ)
    (hn : 0 ≤ e n) (hclosed : ledger e (n + 1) = 0) : ∀ k, k ≤ n → e k = 0 := by
  intro k hk
  have hnn : ∀ j, 0 ≤ e j := fun j => by have := hrule.1 j; linarith
  have hk0 := (a_closed_history_repays_exactly 0 r e hr hrule n hn hclosed).1 k hk
    (by rcases Nat.eq_zero_or_pos k with h | h
        · exact Or.inl h
        · exact Or.inr (hnn (k - 1)))
  exact le_antisymm hk0 (hnn k)

/-- AT POSITIVE INTEREST NOTHING HAPPENS. If every loan is repaid with interest, a closed settled history borrows
    nothing, and every step of it is zero. -/
theorem at_positive_interest_nothing_happens (M r : ℝ) (e : ℕ → ℝ) (hr : 0 < r) (hrule : LoanRule M r e) (n : ℕ)
    (hn : 0 ≤ e n) (hclosed : ledger e (n + 1) = 0) : ∀ k, k ≤ n → e k = 0 := by
  have hx := a_closed_history_repays_exactly M r e (le_of_lt hr) hrule n hn hclosed
  have hnn : ∀ k, k ≤ n → 0 ≤ e k := by
    intro k hk
    by_contra hc
    push_neg at hc
    have := (hx.2 k hk hc).2
    linarith
  intro k hk
  have hk0 := hx.1 k hk
    (by rcases Nat.eq_zero_or_pos k with h | h
        · exact Or.inl h
        · exact Or.inr (hnn (k - 1) (by omega)))
  exact le_antisymm hk0 (hnn k hk)

/-- MATCHED LOANS on the window of steps 0 to n, the loan rule with no direction of time. Every negative step of the
    window has a payer of its own: its neighbour after it or its neighbour before it, inside the window, paying at
    least 1 + r times the loan; no two loans share a payer. -/
def Matched (r : ℝ) (n : ℕ) (e : ℕ → ℝ) : Prop :=
  ∃ p : ℕ → ℕ, (∀ k, k ≤ n → e k < 0 → (p k = k + 1 ∨ p k + 1 = k) ∧ p k ≤ n ∧ -(1 + r) * e k ≤ e (p k)) ∧
    (∀ j k, j ≤ n → k ≤ n → e j < 0 → e k < 0 → p j = p k → j = k)

/-- UNDER MATCHED LOANS THE TOTAL IS NONNEGATIVE. Every loan of the window is outweighed by its own payer, and the
    payers are distinct nonnegative steps, so the window sums to zero or more. -/
theorem matched_total_nonneg (r : ℝ) (n : ℕ) (e : ℕ → ℝ) (hr : 0 ≤ r) (h : Matched r n e) :
    0 ≤ ∑ i ∈ range (n + 1), e i := by
  obtain ⟨p, hp, hinj⟩ := h
  have hsplit := Finset.sum_filter_add_sum_filter_not (range (n + 1)) (fun i => e i < 0) e
  have hmemN : ∀ k ∈ (range (n + 1)).filter (fun i => e i < 0), k ≤ n ∧ e k < 0 := by
    intro k hk
    rw [Finset.mem_filter, Finset.mem_range] at hk
    exact ⟨by omega, hk.2⟩
  have hpay : ∀ k ∈ (range (n + 1)).filter (fun i => e i < 0), 0 ≤ e (p k) := by
    intro k hk
    obtain ⟨hkn, hkneg⟩ := hmemN k hk
    have hb := (hp k hkn hkneg).2.2
    nlinarith
  have hsub : ((range (n + 1)).filter (fun i => e i < 0)).image p ⊆ (range (n + 1)).filter (fun i => ¬ e i < 0) := by
    intro x hx
    rw [Finset.mem_image] at hx
    obtain ⟨k, hk, rfl⟩ := hx
    obtain ⟨hkn, hkneg⟩ := hmemN k hk
    have hpn := (hp k hkn hkneg).2.1
    rw [Finset.mem_filter, Finset.mem_range]
    exact ⟨by omega, not_lt.mpr (hpay k hk)⟩
  have himg : ∑ x ∈ ((range (n + 1)).filter (fun i => e i < 0)).image p, e x =
      ∑ k ∈ (range (n + 1)).filter (fun i => e i < 0), e (p k) := by
    apply Finset.sum_image
    intro a ha b hb hab
    obtain ⟨han, haneg⟩ := hmemN a ha
    obtain ⟨hbn, hbneg⟩ := hmemN b hb
    exact hinj a b han hbn haneg hbneg hab
  have hle : ∑ x ∈ ((range (n + 1)).filter (fun i => e i < 0)).image p, e x ≤
      ∑ x ∈ (range (n + 1)).filter (fun i => ¬ e i < 0), e x := by
    apply Finset.sum_le_sum_of_subset_of_nonneg hsub
    intro i hi _
    rw [Finset.mem_filter] at hi
    exact not_lt.mp hi.2
  have hpairs : 0 ≤ ∑ k ∈ (range (n + 1)).filter (fun i => e i < 0), (e k + e (p k)) := by
    apply Finset.sum_nonneg
    intro k hk
    obtain ⟨hkn, hkneg⟩ := hmemN k hk
    have hb := (hp k hkn hkneg).2.2
    nlinarith
  rw [Finset.sum_add_distrib] at hpairs
  linarith

/-- THE FORWARD RULE IS MATCHED. A history obeying the loan rule that ends settled has matched loans on its window:
    each loan is paid by the step after it. -/
theorem the_loan_rule_is_matched (M r : ℝ) (e : ℕ → ℝ) (hrule : LoanRule M r e) (n : ℕ) (hn : 0 ≤ e n) :
    Matched r n e := by
  refine ⟨fun k => k + 1, fun k hk hneg => ?_, fun j k _ _ _ _ h => by simpa using h⟩
  have hkn : k < n := by
    rcases Nat.lt_or_ge k n with h | h
    · exact h
    · have hk' : k = n := by omega
      rw [hk'] at hneg
      linarith
  refine ⟨Or.inl rfl, ?_, hrule.2 k hneg⟩
  show k + 1 ≤ n
  omega

/-- MATCHED LOANS ARE BLIND TO THE DIRECTION OF TIME. Read the window backward, step i of the reversed history being
    step n − i of the original, and the loans are still matched: a payer after becomes a payer before, and the
    reverse. -/
theorem matched_reverse (r : ℝ) (n : ℕ) (e : ℕ → ℝ) (h : Matched r n e) : Matched r n (fun i => e (n - i)) := by
  obtain ⟨p, hp, hinj⟩ := h
  refine ⟨fun i => n - p (n - i), fun i hi hneg => ?_, fun i j hi hj hin hjn hij => ?_⟩
  · have hneg' : e (n - i) < 0 := hneg
    obtain ⟨hdir, hpn, hpay⟩ := hp (n - i) (by omega) hneg'
    have hpp : n - (n - p (n - i)) = p (n - i) := by omega
    show (n - p (n - i) = i + 1 ∨ n - p (n - i) + 1 = i) ∧ n - p (n - i) ≤ n ∧
      -(1 + r) * e (n - i) ≤ e (n - (n - p (n - i)))
    refine ⟨?_, by omega, by rw [hpp]; exact hpay⟩
    rcases hdir with hd | hd
    · right; omega
    · left; omega
  · have hin' : e (n - i) < 0 := hin
    have hjn' : e (n - j) < 0 := hjn
    have hij' : n - p (n - i) = n - p (n - j) := hij
    have hpi := (hp (n - i) (by omega) hin').2.1
    have hpj := (hp (n - j) (by omega) hjn').2.1
    have hq : p (n - i) = p (n - j) := by omega
    have := hinj (n - i) (n - j) (by omega) (by omega) hin' hjn' hq
    omega

/-- The reversed window carries the same total. -/
theorem reverse_total (n : ℕ) (e : ℕ → ℝ) : ∑ i ∈ range (n + 1), e (n - i) = ∑ i ∈ range (n + 1), e i := by
  have := Finset.sum_range_reflect e (n + 1)
  simpa using this

/-- The Casimir-shaped dip read backward in time: paid before it falls, then nothing. -/
def reversedFlux : ℕ → ℝ
  | 0 => 0
  | 1 => 3
  | 2 => -1
  | _ + 3 => 0

/-- THE REVERSED DIP BREAKS THE FORWARD RULE AND KEEPS THE MATCHED ONE. Its negative step is followed by nothing, so
    the rule that repays after fails at every rate; its payer stands before it, so its loans are matched at rate 2,
    and its total is 2, the total of the forward dip. -/
theorem the_reversed_dip (M r : ℝ) (hr : 0 ≤ r) :
    ¬ LoanRule M r reversedFlux ∧ Matched 2 3 reversedFlux ∧ ∑ i ∈ range 4, reversedFlux i = 2 := by
  refine ⟨fun h => ?_, ⟨fun k => if k = 2 then 1 else k + 1, fun k hk hneg => ?_, fun j k hj hk hjn hkn _ => ?_⟩, ?_⟩
  · have := h.2 2 (by norm_num [reversedFlux, (rfl : reversedFlux 3 = 0)])
    norm_num [reversedFlux, (rfl : reversedFlux 3 = 0)] at this
    linarith
  · interval_cases k <;> norm_num [reversedFlux, (rfl : reversedFlux 3 = 0)] at hneg ⊢
  · interval_cases j <;> interval_cases k <;> norm_num [reversedFlux, (rfl : reversedFlux 3 = 0)] at hjn hkn ⊢
  · norm_num [Finset.sum_range_succ, reversedFlux, (rfl : reversedFlux 3 = 0)]

/-- A SHARED PAYER BREAKS THE BOUND. In the history −2, 2, −2, 0 each loan stands beside a step that pays it in full,
    but both lean on the same step, and the total is −2. The matching is what the averaged bar needs. -/
def sharedPayer : ℕ → ℝ
  | 0 => -2
  | 1 => 2
  | 2 => -2
  | _ + 3 => 0

theorem a_shared_payer_breaks_the_bound :
    -sharedPayer 0 ≤ sharedPayer 1 ∧ -sharedPayer 2 ≤ sharedPayer 1 ∧ 0 ≤ sharedPayer 3 ∧
    ∑ i ∈ range 4, sharedPayer i = -2 := by
  norm_num [Finset.sum_range_succ, sharedPayer, (rfl : sharedPayer 3 = 0)]

/-- NO PASSAGE UNDER MATCHED LOANS: for any field whose null energy along the ray has matched loans on the window, a
    bundle obeying the step-form focusing law that converges at the entrance converges at the exit, in either
    direction of time. -/
theorem no_traversable_passage_under_matched_loans (r : ℝ) (hr : 0 ≤ r) (n : ℕ) (ρ : ℕ → ℝ) (hm : Matched r n ρ)
    (θ σ : ℕ → ℝ) (hR : ∀ i, θ (i + 1) = θ i - θ i ^ 2 / 2 - σ i ^ 2 - ρ i) (h0 : θ 0 < 0) : θ (n + 1) < 0 :=
  SHORTCUT.no_traversable_passage θ ρ (SHORTCUT.raychaudhuri_focuses θ σ ρ hR) h0 (n + 1)
    (matched_total_nonneg r n ρ hr hm)

/-- NO EARLY RAY UNDER MATCHED LOANS: rays whose null energy has matched loans on the window are all delayed under
    the weak-field law across the rays. -/
theorem no_ray_arrives_early_under_matched_loans (n N : ℕ) (κ : ℝ) (hκ : 0 ≤ κ) (r : ℝ) (hr : 0 ≤ r)
    (E : ℕ → ℕ → ℝ) (hm : ∀ i, Matched r N (E i)) (d : ℕ → ℝ) (h0 : d 0 = 0) (hn : d (n + 1) = 0)
    (hlaw : ∀ i, 1 ≤ i → i ≤ n → d (i - 1) - 2 * d i + d (i + 1) = -(κ * ∑ j ∈ range (N + 1), E i j)) :
    ∀ i, i ≤ n + 1 → 0 ≤ d i :=
  TRANSVERSE.the_delay_is_nonneg_on_every_ray n κ hκ d (fun i => ∑ j ∈ range (N + 1), E i j) h0 hn hlaw
    (fun i _ _ => matched_total_nonneg r N (E i) hr (hm i))

end LOAN

/-! ## Part XVI. The capstone -/

namespace NTM
open SPHYS.Arrow CHRONO SHORTCUT Finset

/-- NO TIME MACHINE. Einstein's loops exist and carry nothing: every event registers and pays heat, the only closed
    history is one where nothing happens, for one record and for a world of any number of records; no history
    unwrites a registration; the twins settle by the count each clock registers, a count that takes one value in
    every frame, the straight path registering most. Wormholes and warp drives need the negative energy no field of
    quanta has: its averaged null energy is its momentum, no converging bundle reopens, no ray arrives early under the
    weak-field law across the rays, and along the Casimir plates the null energy is exactly zero. At a positive
    temperature a closed history registers nothing, every loan in it repaid at par, and when the bath lends nothing
    every step of it is zero; for every field whose null energy obeys the loan rule no bundle reopens past a settled
    exit and no negative total is sustained, while the rule admits a genuine dip; the matched form of the rule is
    blind to the direction of time, and no bundle reopens under it. -/
theorem no_time_machine :
    ((∀ u v, eventStep u v → u.2 + 2 ≤ v.2) ∧
    (∀ (a : Bool × ℝ) (n : ℕ), 0 < n → ¬ Path eventStep a a n) ∧
    (∀ (h : ℕ → ℝ) (s0 : Bool) {m n : ℕ}, (run h s0 n, heat h s0 n) = (run h s0 m, heat h s0 m) →
      ∀ k, m ≤ k → k < n → run h s0 (k + 1) = run h s0 k) ∧
    (∀ (h : ℕ → ℝ) (s0 : Bool) (n : ℕ), 2 * (registrations h s0 n : ℝ) ≤ heat h s0 n) ∧
    Path (fun (_ _ : Unit) => True) () () 1 ∧
    (∀ {E : Type} {r r' : List E} {n : ℕ} (e : E), e ∈ r → Path Append r r' n → e ∈ r') ∧
    (∀ (v : ℝ → ℝ) (T : ℝ), 0 < T → ContinuousOn v (Set.Icc 0 T) →
      registeredTime v T ≤ registeredTime (fun _ => 0) T ∧
      ((∃ c ∈ Set.Icc 0 T, v c ≠ 0) → registeredTime v T < registeredTime (fun _ => 0) T))) ∧
    ((∀ {M J : ℕ} (ζ : ℂ) (N : ℕ), ζ ^ N = 1 → ∀ (p n : Fin M → ℕ) (w : Fin J → ℂ) (m : Fin J → ℕ),
      (∀ j, ζ ^ m j ≠ 1) → ∑ x ∈ range N, density ζ p n w m x = N * momentum p n) ∧
    (∀ {M J : ℕ} (ζ : ℂ) (N : ℕ), ζ ^ N = 1 → ∀ (p n : Fin M → ℕ) (w : Fin J → ℂ) (m : Fin J → ℕ),
      (∀ j, ζ ^ m j ≠ 1) → ∀ θ σ : ℕ → ℝ,
      (∀ i, θ (i + 1) = θ i - θ i ^ 2 / 2 - σ i ^ 2 - density ζ p n w m i) → θ 0 < 0 → θ N < 0) ∧
    (∀ {M J : ℕ} (κ : ℝ), 0 < κ → ∀ (ζ : ℂ) (N : ℕ), ζ ^ N = 1 → ∀ (p n : Fin M → ℕ) (w : Fin J → ℂ)
      (m : Fin J → ℕ), (∀ j, ζ ^ m j ≠ 1) → 0 ≤ delay κ (density ζ p n w m) N) ∧
    (∀ (θ ρ : ℕ → ℝ), (∀ i, θ (i + 1) ≤ θ i - ρ i) → θ 0 < 0 → ∀ N, 0 ≤ θ N → ∑ i ∈ range N, ρ i < 0) ∧
    (∀ (κ : ℝ), 0 < κ → ∀ (ρ : ℕ → ℝ) (N : ℕ), delay κ ρ N < 0 → ∑ i ∈ range N, ρ i < 0) ∧
    (∀ c a b : ℝ, a ^ 2 + b ^ 2 = 1 → casimirNull c a b 0 = 0)) ∧
    (∀ (K : ℕ) (a : (Fin K → Bool) × ℝ) (n : ℕ), 0 < n → ¬ Path WORLD.worldEvent a a n) ∧
    (∀ (u : ℝ), u ^ 2 < 1 → ∀ l : List FRAME.Ev, FRAME.pathCount (l.map (FRAME.boost u)) = FRAME.pathCount l) ∧
    (∀ p q r : FRAME.Ev, |q.2 - p.2| ≤ q.1 - p.1 → |r.2 - q.2| ≤ r.1 - q.1 →
      FRAME.segCount p q + FRAME.segCount q r ≤ FRAME.segCount p r) ∧
    (∀ (n : ℕ) (κ : ℝ), 0 ≤ κ → ∀ d ρ : ℕ → ℝ, d 0 = 0 → d (n + 1) = 0 →
      (∀ i, 1 ≤ i → i ≤ n → d (i - 1) - 2 * d i + d (i + 1) = -(κ * ρ i)) →
      (∀ i, 1 ≤ i → i ≤ n → 0 ≤ ρ i) → ∀ i, i ≤ n + 1 → 0 ≤ d i) ∧
    (∀ (M r : ℝ) (e : ℕ → ℝ), 0 ≤ r → AVG.LoanRule M r e → ∀ c : ℝ, 0 < c → ∀ n : ℕ, 0 ≤ e n →
      AVG.ledger e (n + 1) = 0 → ∀ k, k ≤ n → (k = 0 ∨ 0 ≤ e (k - 1)) → e k < c) ∧
    (∀ (M r : ℝ) (ρ : ℕ → ℝ), 0 ≤ r → AVG.LoanRule M r ρ → ∀ θ σ : ℕ → ℝ,
      (∀ i, θ (i + 1) = θ i - θ i ^ 2 / 2 - σ i ^ 2 - ρ i) → θ 0 < 0 → ∀ n, 0 ≤ ρ n → θ (n + 1) < 0) ∧
    (∀ (M r : ℝ) (e : ℕ → ℝ), 0 ≤ r → AVG.LoanRule M r e → ∀ n,
      ¬ (AVG.ledger e (n + 1) < 0 ∧ AVG.ledger e (n + 2) < 0)) ∧
    AVG.LoanRule 2 0 LOAN.flips ∧ AVG.casimirFlux 0 < 0 ∧
    (∀ (M r : ℝ) (e : ℕ → ℝ), 0 ≤ r → AVG.LoanRule M r e → ∀ n : ℕ, 0 ≤ e n → AVG.ledger e (n + 1) = 0 →
      ∀ k, k ≤ n → e k < 0 → e k + e (k + 1) = 0 ∧ r = 0) ∧
    (∀ (r : ℝ) (e : ℕ → ℝ), 0 ≤ r → AVG.LoanRule 0 r e → ∀ n : ℕ, 0 ≤ e n → AVG.ledger e (n + 1) = 0 →
      ∀ k, k ≤ n → e k = 0) ∧
    (∀ (r : ℝ) (n : ℕ) (e : ℕ → ℝ), LOAN.Matched r n e → LOAN.Matched r n (fun i => e (n - i))) ∧
    (∀ (r : ℝ), 0 ≤ r → ∀ (n : ℕ) (ρ : ℕ → ℝ), LOAN.Matched r n ρ → ∀ θ σ : ℕ → ℝ,
      (∀ i, θ (i + 1) = θ i - θ i ^ 2 / 2 - σ i ^ 2 - ρ i) → θ 0 < 0 → θ (n + 1) < 0) :=
  ⟨CHRONO.chronology_protection, SHORTCUT.no_shortcut_through_spacetime,
   fun _ a n hn => WORLD.no_closed_history_of_the_world a n hn,
   fun u hu => FRAME.the_path_count_is_frame_free u hu,
   FRAME.the_straight_path_registers_most,
   TRANSVERSE.the_delay_is_nonneg_on_every_ray,
   fun M r e hr hrule c hc n hn hcl => LOAN.a_closed_history_registers_nothing M r e hr hrule c hc n hn hcl,
   fun M r ρ hr hrule θ σ hR h0 n hn => LOAN.no_traversable_passage_under_the_loan_rule M r hr ρ hrule θ σ hR h0 n hn,
   fun M r e hr hrule n => AVG.no_sustained_negative M r e hr hrule n,
   LOAN.thermal_flips_close.1, AVG.casimir_dips,
   fun M r e hr hrule n hn hcl => (LOAN.a_closed_history_repays_exactly M r e hr hrule n hn hcl).2,
   fun r e hr hrule n hn hcl => LOAN.the_zero_temperature_limit r e hr hrule n hn hcl,
   fun r n e h => LOAN.matched_reverse r n e h,
   fun r hr n ρ hm θ σ hR h0 => LOAN.no_traversable_passage_under_matched_loans r hr n ρ hm θ σ hR h0⟩

end NTM

#print axioms CHRONO.every_event_registers
#print axioms CHRONO.the_only_closed_history_is_one_where_nothing_happens
#print axioms CHRONO.no_history_unwrites_a_registration
#print axioms CHRONO.no_twin_paradox
#print axioms SHORTCUT.averaged_null_energy_condition
#print axioms SHORTCUT.no_traversable_passage_for_the_field_of_quanta
#print axioms SHORTCUT.no_shortcut_for_the_field_of_quanta
#print axioms SHORTCUT.casimir_null_energy_along_the_plates
#print axioms WORLD.no_closed_history_of_the_world
#print axioms FRAME.the_twins_in_every_frame
#print axioms TRANSVERSE.no_ray_arrives_early_through_the_field_of_quanta
#print axioms AVG.averaged_condition
#print axioms LOAN.a_closed_history_registers_nothing
#print axioms LOAN.no_ray_arrives_early_under_the_loan_rule
#print axioms LOAN.a_closed_history_repays_exactly
#print axioms LOAN.matched_total_nonneg
#print axioms LOAN.no_ray_arrives_early_under_matched_loans
#print axioms SHORTCUT.a_zero_mode_adds_nothing
#print axioms NTM.no_time_machine
