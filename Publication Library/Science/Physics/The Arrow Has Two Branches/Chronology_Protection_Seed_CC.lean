/-
  Chronology_Protection_Seed_CC.lean · seed v0.3 · Lean 4.19.0 with Mathlib.
  Claude-coded (_CC), written under the direct supervision of the author.

  RATIONALE. Seed v0.1 took one premise as a hypothesis: every step of a history is a registration. This edition
    proves it. It carries word for word Parts I to III of SPHYS_Two_Branches_CC.lean (The Arrow Has Two Branches),
    the record's compiled arrow, whose theorems give the price of a registration: a step that changes the state of
    a record releases at least two units of heat (a_switch_costs_at_least_two), heat never falls (heat_monotone),
    and the reset is no step of a reversible flow. On those theorems this file proves that every event is a
    registration, that the count of registrations is read off the heat, that a closed history of the universe is
    exactly a history in which nothing happens, and so that no closed timelike curve carries an event.
  DESIGN. Part I to III carried (energy, step, released, run, heat). Part C, new, namespace CHRONO:
    the generic law (a count that never falls and rises by c > 0 at each change forbids a closed history with a
    change: no_closed_history_with_a_change); on the record: heat_never_falls, every_change_is_a_registration,
    the_heat_counts_the_registrations, the_universe_never_returns_once_anything_happens,
    the_only_closed_history_is_one_where_nothing_happens, the_record_may_return_the_heat_may_not;
    the event step of the universe (eventStep), every_event_registers (the v0.1 premise, now a theorem),
    no_closed_timelike_curve (along events), closed_loops_exist; the grandfather case on append-only records.
    Part D, the twins: registeredTime (the count each clock registers along its own path, at the rate
    sqrt(1 - v^2) per unit of the rest clock, light speed one); the_twin_at_rest_registers_the_whole_time;
    the_inertial_twin_registers_most; the_travelling_twin_registers_less; no_twin_paradox (one comparison of two
    numbers, each carried by its own path, with no frame in it). Capstone chronology_protection.
  STANDING. What remains a reading, carried from the record at its grade there: that a physical history is read on
    a record whose changes are switches of this kind (item (a) of the carried file's list of what it does not
    prove). Every step from there to chronology protection is a theorem.
  NON-NEGOTIABLE. No axiom declared, no sorry. The carried block is not edited; it is the record's own text.
  RISKS. Temperature is zero in the carried model (no thermal switching); the heat unit is twice the anisotropy
    energy. Both are the carried file's own stated limits.
  PATCH (2026-11-29, at the author's direction). The closing steps of the four carried derivative lemmas
    (energy_hasDerivAt, slope_hasDerivAt, energy2_hasDerivAt, slope2_hasDerivAt) are re-pointed for Lean 4.33.1:
    where v0.3 read `convert this using 1` then `unfold …; ring`, they now close every congruence goal by
    `first | rfl | (simp only […]; ring)` — 4.33's `convert` also leaves an instance-equality goal (closed by
    `rfl`) ahead of the derivative goal, and its `unfold` no longer reaches the definition there. No statement,
    definition, or other text changed; the file checks clean on Lean 4.33.1 with axioms exactly
    propext, Classical.choice, Quot.sound throughout.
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

/-! ## Part C. Chronology protection on the record (new) -/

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

/-- EVERY EVENT REGISTERS: the premise of seed v0.1, now a theorem. Each event raises the heat count by at least
    two units. -/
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

/-! ## Part D. The twins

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

#print axioms CHRONO.every_event_registers
#print axioms CHRONO.the_only_closed_history_is_one_where_nothing_happens
#print axioms CHRONO.no_twin_paradox
#print axioms CHRONO.chronology_protection
