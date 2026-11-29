/-
  Averaged_Condition_Seed_CC.lean · seed v0.1 · Lean 4.33.1 with Mathlib.
  Claude-coded (_CC), written under the direct supervision of the author.

  RATIONALE. The exotic-matter row of the chart (Alcubierre, wormholes) needs negative energy
    sustained and macroscopic. Negative energy itself exists and is measured: between Casimir
    plates the energy density is locally negative, and the record cites Casimir as a measured
    witness (TOE of All TOEs, witness table V_E, Lamoreaux; Immanent Gravity v4.11.0: "Quantum
    fields admit local negative energy densities, the Casimir effect among them, bounded by
    quantum inequalities"). A pointwise bar would therefore be falsified by the record's own
    evidence. Per the seal of 2026-11-29 (casimir-averaged-condition-seal), the bar is stated
    AVERAGED, never pointwise: excursions permitted, the accumulated total never nets below
    its price.
  DESIGN. Parts I to III carried word for word from SPHYS_Two_Branches_CC.lean in its
    Lean 4.33.1-patched form — the same carried text as the Chronology Protection seed
    (patched 2026-11-29, LOG-7431) — whose heat is already an accumulated ledger along a run.
    Part E, new, namespace AVG: the signed energy ledger of a history (ledger), the local loan
    rule (LoanRule: no step borrows more than M; a negative step is repaid at the next step
    with interest, factor 1 + r — the discrete shape of the quantum inequalities), and the
    averaged bar proved from that local rule alone: the debt is bounded (debt_bounded), a
    history ending on a settled step has nonnegative total (settled_total_nonneg), a dip is
    repaid with interest within two steps (dip_repaid_with_interest), and a negative total
    never persists two steps running (no_sustained_negative) — so no enduring exotic
    configuration exists. The witness casimirFlux obeys the rule while taking a genuine
    negative step: the rule is not a pointwise ban in disguise. Capstone averaged_condition.
  STANDING. What remains a reading: that a physical history's energy flux is kept on such a
    ledger with the loan rule as its local law — the discrete form of the boundedness the
    record already states. Every step from there to the bar is a theorem.
  NON-NEGOTIABLE. No axiom declared, no sorry. The carried block is the record's own text in
    its patched form; it is not re-edited here.
  RISKS. The model is discrete and its histories start at the vacuum (ledger 0 = 0). The dip
    bound M and the interest rate r are parameters: the bar is proved for every M ≥ 0 and
    r ≥ 0, which is both the strength and the stated limit of the result.
-/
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

/-! ## Part E. The averaged condition (new) -/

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
contributes `e k`, which may be negative — a Casimir-type dip is a negative step. The ledger is
an accumulated sum along the history, never a pointwise density: this is the averaged object. -/
def ledger (e : ℕ → ℝ) : ℕ → ℝ
  | 0 => 0
  | n + 1 => ledger e n + e n

/-- The local loan rule, the discrete shape of the quantum inequalities. Two local clauses:
no step borrows more than `M` (`-M ≤ e k` at every step), and a negative step is repaid at the
very next step with interest (`e (k+1) ≥ -(1 + r) * e k`, the repayment exceeding the dip by the
factor `1 + r`). Each clause speaks of one step, or of two neighbours — nothing global is assumed. -/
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
exotic configuration — a warp bubble held open, a wormhole throat kept patent — needs exactly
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
sustained — while a Casimir-shaped history with a genuine negative step obeys the rule.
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

#print axioms AVG.invariant
#print axioms AVG.no_sustained_negative
#print axioms AVG.casimir_flux_obeys
#print axioms AVG.averaged_condition
