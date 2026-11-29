/-
SPHYS_Quantum_Mechanics_CC.lean · the kernel of "Quantum Mechanics Subsumed by Geometry at Theorem Grade. No Wave, No Duality, No Collapse"
  RATIONALE. Quantum mechanics is read here geometry first. The state is a direction, the law is a rotation, and a
    number enters only where a registration is made: the frequency of a registration is the squared length of a
    projection, and the quantum is the count. Each of five readings of the accepted foundation is located and replaced
    by a theorem: the state read as a wave in space, one circle read as two natures, a collapse given an order no
    record shows, a sorting read as a rewritten past, and a law that leaves out its record.
  DESIGN. Nine parts.
    Part I     (GEOM) geometry before number: no_registration_reads_the_phase,
               the_frequency_is_the_squared_cosine_of_the_angle, the_frequencies_of_one_registration_sum_to_one,
               the_spread_of_a_registration_is_set_by_its_frequencies,
               uncertainty_is_the_ball.
    Part II    (SPACE) error one, the state read as a wave in space: one_wave_per_site_has_no_twist,
               the_bell_pair_has_a_twist, the_pair_state_is_not_two_waves, waves_in_space_have_no_twist_anywhere,
               a_twist_anywhere_is_no_pair_of_waves, the_state_outgrows_space,
               the_state_never_fits_in_space.
    Part III   (CIRCLE) error two, one circle read as two natures: trace_norm_sq_of_opposite_eigenvalues,
               the_record_operator_has_opposite_eigenvalues, the_record_operator_has_two_real_eigenvalues,
               the_distinguishability_of_the_record, no_registration_of_the_marker_beats_the_trace_norm,
               the_record_operator_of_a_complex_marker, the_circle_holds_for_a_complex_overlap,
               a_complex_overlap_moves_the_fringe_and_keeps_its_depth, the_visibility_squared, duality_is_one_circle,
               predictability_and_fringe_within_the_circle, the_fringe_depth_is_the_overlap,
               the_visibility_is_the_contrast_of_the_count,
               a_relative_phase_moves_the_count, the_path_registration_does_not_read_the_relative_phase,
               a_turned_record_dims_the_fringe, turning_back_restores_the_fringe,
               every_depth_between_is_reached.
    Part IV    (ORDER) error three, a collapse given an order no record shows: spacelike_pairs_are_ordered_both_ways,
               the_pair_registered_gives_the_joint_table, the_joint_table_has_the_correlation_of_the_pair,
               both_collapse_orders_give_one_table, every_joint_table_has_both_collapse_orders,
               the_far_setting_moves_no_near_count.
    Part V     (SORT) error four, a sorting read as a rewritten past: the_subset_count,
               a_later_registration_sorts_and_moves_nothing, the_total_is_the_unsorted_count,
               the_erased_subsets_carry_opposite_fringes, the_erased_subsets_have_the_contrast_of_the_weights,
               a_later_registration_can_make_a_whole_fringe,
               an_orthogonal_record_leaves_a_flat_total, every_perpendicular_direction_is_a_turn_of_the_partner,
               a_later_registration_sorts_complex_markers_and_moves_nothing.
    Part VI    (LAW) error five, a law that leaves out its record: the_law_yields_no_single_outcome,
               the_decohered_record_keeps_both_outcomes.
    Part VII   (COUNT) the quantum is a count: one_quantum_registers_once, the_mean_square_bounds_the_square_mean,
               a_classical_wave_fires_both_detectors, every_distribution_has_mean_square_at_least_square_mean,
               every_classical_wave_fires_both_detectors.
    Part VIII  (BOUND) the joint table and gravity: every_local_table_stays_within_two,
               the_entangled_pair_reaches_two_root_two, two_root_two_exceeds_two, two_squares_within_eight, le_two_root_two,
               the_square_has_its_diagonal,
               no_setting_takes_the_pair_past_two_root_two, four_unit_vectors_stay_within_two_root_two,
               every_state_keeps_four_registrations_within_two_root_two,
               the_average_source_is_where_no_registration_finds_the_mass.
    Part IX    (QM) the capstone quantum_mechanics_subsumed.
  CHECKED. This file compiles on Lean 4.19.0 with Mathlib v4.19.0 and on Lean 4.33.1 with Mathlib 0df444a3, with no
    error and no warning on either, and no #print axioms line
    depends on an axiom beyond [propext, Classical.choice, Quot.sound]; a_twist_anywhere_is_no_pair_of_waves, a
    statement of ring algebra alone, uses only propext and Quot.sound on 4.19.0, and propext alone on 4.33.1.
  STANDING. Read, not proved, each at its grade in the record: that the frequency of a registration is the squared
    length of the projection of the state on the registered direction (Born's rule, forced by Gleason's theorem in
    three or more dimensions); that a which-path record is a unit vector of a marker carried by each path; that the
    count of one quantum is one registration; that a classical wave is a random intensity split by the beam splitter
    in the ratio of its transmission; that the law of gravity is unquantized, its geometry a reading with no partner,
    a premise carried from an earlier record where it is derived from that record's own premises. The correlation of
    the entangled pair is not read: Part IV derives it from the pair of Part II and the frequency of a registration.
  NON-NEGOTIABLE. No axiom declared, no sorry, no native_decide. Complex amplitudes are carried as real pairs, or as
    elements of an arbitrary commutative ring in the two twist theorems, or as vectors of an arbitrary real inner
    product space in the two theorems on four registrations, so no statement depends on the Complex API. Definitions close by simp only, never by unfold.
  RISKS. Toolchains change their tactics. No closing step here runs field_simp before linear_combination, the
    pattern that breaks across toolchains; the one field_simp closes a cancellation on its own; each linear_combination states its coefficients against ring alone, and
    each division is cleared by div_self or a named lemma. Trigonometric.Basic is imported by name, since on 4.33.1
    Trigonometric.Deriv no longer brings π and cos_pi with it. The integrals of Part VII use only integral_nonneg,
    integral_add, integral_sub, integral_const_mul and integral_const, whose statements agree on both toolchains.
-/
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.MeasureTheory.Integral.Bochner.Basic
import Mathlib.Analysis.InnerProductSpace.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity

open Real

namespace QM

/-! ## Part I · GEOM · geometry before number -/
/-- The frequency a registration reads from a complex amplitude `a + i b`: its squared length. -/
def freq (a b : ℝ) : ℝ := a ^ 2 + b ^ 2

/-- The real part of the amplitude of registering the direction `u` on the state `z`, two components, each complex
number carried as a real pair: `conj u₀ z₀ + conj u₁ z₁`. -/
def regRe (ur0 ui0 ur1 ui1 zr0 zi0 zr1 zi1 : ℝ) : ℝ := ur0 * zr0 + ui0 * zi0 + ur1 * zr1 + ui1 * zi1

/-- The imaginary part of the same amplitude. -/
def regIm (ur0 ui0 ur1 ui1 zr0 zi0 zr1 zi1 : ℝ) : ℝ := ur0 * zi0 - ui0 * zr0 + ur1 * zi1 - ui1 * zr1

theorem regRe_turned (θ ur0 ui0 ur1 ui1 zr0 zi0 zr1 zi1 : ℝ) :
    regRe ur0 ui0 ur1 ui1 (zr0 * cos θ - zi0 * sin θ) (zr0 * sin θ + zi0 * cos θ)
      (zr1 * cos θ - zi1 * sin θ) (zr1 * sin θ + zi1 * cos θ)
      = cos θ * regRe ur0 ui0 ur1 ui1 zr0 zi0 zr1 zi1 - sin θ * regIm ur0 ui0 ur1 ui1 zr0 zi0 zr1 zi1 := by
  simp only [regRe, regIm]; ring

theorem regIm_turned (θ ur0 ui0 ur1 ui1 zr0 zi0 zr1 zi1 : ℝ) :
    regIm ur0 ui0 ur1 ui1 (zr0 * cos θ - zi0 * sin θ) (zr0 * sin θ + zi0 * cos θ)
      (zr1 * cos θ - zi1 * sin θ) (zr1 * sin θ + zi1 * cos θ)
      = sin θ * regRe ur0 ui0 ur1 ui1 zr0 zi0 zr1 zi1 + cos θ * regIm ur0 ui0 ur1 ui1 zr0 zi0 zr1 zi1 := by
  simp only [regRe, regIm]; ring

/-- The overall phase is a turn of every amplitude by one angle. No registration, in any direction, reads it. -/
theorem no_registration_reads_the_phase (θ ur0 ui0 ur1 ui1 zr0 zi0 zr1 zi1 : ℝ) :
    freq (regRe ur0 ui0 ur1 ui1 (zr0 * cos θ - zi0 * sin θ) (zr0 * sin θ + zi0 * cos θ)
            (zr1 * cos θ - zi1 * sin θ) (zr1 * sin θ + zi1 * cos θ))
         (regIm ur0 ui0 ur1 ui1 (zr0 * cos θ - zi0 * sin θ) (zr0 * sin θ + zi0 * cos θ)
            (zr1 * cos θ - zi1 * sin θ) (zr1 * sin θ + zi1 * cos θ))
      = freq (regRe ur0 ui0 ur1 ui1 zr0 zi0 zr1 zi1) (regIm ur0 ui0 ur1 ui1 zr0 zi0 zr1 zi1) := by
  rw [regRe_turned, regIm_turned]
  simp only [freq]
  linear_combination (regRe ur0 ui0 ur1 ui1 zr0 zi0 zr1 zi1 ^ 2 + regIm ur0 ui0 ur1 ui1 zr0 zi0 zr1 zi1 ^ 2)
    * sin_sq_add_cos_sq θ

/-- The frequency of registering the direction at angle `θ` on a state at angle `α` is the squared cosine of the angle
between them. Here the continuous enters the number, and only here. -/
theorem the_frequency_is_the_squared_cosine_of_the_angle (θ α : ℝ) :
    (cos θ * cos α + sin θ * sin α) ^ 2 = cos (θ - α) ^ 2 := by
  rw [cos_sub]

/-- A registration in the plane ends in one of two outcomes, along one of two perpendicular directions. The
frequencies of the two outcomes are the squared projections of a unit state on them, and they sum to one: Pythagoras,
not a rule laid on from outside. -/
theorem the_frequencies_of_one_registration_sum_to_one (x y θ : ℝ) (h : x ^ 2 + y ^ 2 = 1) :
    (cos θ * x + sin θ * y) ^ 2 + (-(sin θ) * x + cos θ * y) ^ 2 = 1 := by
  linear_combination (x ^ 2 + y ^ 2) * sin_sq_add_cos_sq θ + h

/-- A registration of two outcomes, scored `+1` and `-1` and made with frequencies `(1 + x)/2` and `(1 - x)/2`, has
mean `x` and spread `1 - x²`. The spread is set by the frequencies of the preparation; no disturbance enters it. -/
theorem the_spread_of_a_registration_is_set_by_its_frequencies (x : ℝ) :
    (1 + x) / 2 * (1 - x) ^ 2 + (1 - x) / 2 * (-1 - x) ^ 2 = 1 - x ^ 2 ∧
    (1 + x) / 2 * 1 + (1 - x) / 2 * (-1) = x := by
  constructor <;> ring

/-- The state of a two-outcome system is a point of the unit ball. The product of the spreads of two registrations
along perpendicular axes of the ball is at least the square of the third coordinate: the uncertainty relation is the
ball. -/
theorem uncertainty_is_the_ball (x y z : ℝ) (h : x ^ 2 + y ^ 2 + z ^ 2 ≤ 1) :
    y ^ 2 ≤ (1 - x ^ 2) * (1 - z ^ 2) := by
  nlinarith [mul_nonneg (sq_nonneg x) (sq_nonneg z)]

/-! ## Part II · SPACE · error one, the state read as a wave in space -/
/-- The twist of a two-site table of amplitudes `ψ₀₀, ψ₀₁, ψ₁₀, ψ₁₁`. -/
def twist (a b c d : ℝ) : ℝ := a * d - b * c

/-- One wave on each site, `ψᵢⱼ = aᵢ bⱼ`, has no twist. -/
theorem one_wave_per_site_has_no_twist (a₀ a₁ b₀ b₁ : ℝ) :
    twist (a₀ * b₀) (a₀ * b₁) (a₁ * b₀) (a₁ * b₁) = 0 := by
  simp only [twist]; ring

/-- The entangled pair, `ψ₀₀ = ψ₁₁ = r`, `ψ₀₁ = ψ₁₀ = 0`, has a twist. -/
theorem the_bell_pair_has_a_twist (r : ℝ) (hr : r ≠ 0) : twist r 0 0 r ≠ 0 := by
  simp only [twist]
  intro h
  apply hr
  nlinarith [sq_nonneg r]

/-- The state of the entangled pair is not one wave for each particle. -/
theorem the_pair_state_is_not_two_waves (r : ℝ) (hr : r ≠ 0) :
    ¬ ∃ a₀ a₁ b₀ b₁ : ℝ, a₀ * b₀ = r ∧ a₀ * b₁ = 0 ∧ a₁ * b₀ = 0 ∧ a₁ * b₁ = r := by
  rintro ⟨a₀, a₁, b₀, b₁, h₁, h₂, h₃, h₄⟩
  have h := one_wave_per_site_has_no_twist a₀ a₁ b₀ b₁
  rw [h₁, h₂, h₃, h₄] at h
  exact the_bell_pair_has_a_twist r hr h

/-- Space of any kind, discrete or continuous, and amplitudes in any commutative ring, the real or the complex numbers
alike: one wave on each coordinate gives the state `f x * g y`, which has no twist at any four points. The twist is
written out, `ψ x₀ y₀ * ψ x₁ y₁ - ψ x₀ y₁ * ψ x₁ y₀`, so that it reads in every ring. -/
theorem waves_in_space_have_no_twist_anywhere {R α β : Type*} [CommRing R] (f : α → R) (g : β → R)
    (x₀ x₁ : α) (y₀ y₁ : β) :
    f x₀ * g y₀ * (f x₁ * g y₁) - f x₀ * g y₁ * (f x₁ * g y₀) = 0 := by
  ring

/-- A state with a twist at any four points, however fine the space and whatever the ring of its amplitudes, is not a
pair of waves in space. -/
theorem a_twist_anywhere_is_no_pair_of_waves {R α β : Type*} [CommRing R] (ψ : α → β → R) (x₀ x₁ : α) (y₀ y₁ : β)
    (h : ψ x₀ y₀ * ψ x₁ y₁ - ψ x₀ y₁ * ψ x₁ y₀ ≠ 0) :
    ¬ ∃ (f : α → R) (g : β → R), ∀ x y, ψ x y = f x * g y := by
  rintro ⟨f, g, hfg⟩
  apply h
  rw [hfg x₀ y₀, hfg x₀ y₁, hfg x₁ y₀, hfg x₁ y₁]
  exact waves_in_space_have_no_twist_anywhere f g x₀ x₁ y₀ y₁

/-- `n` particles on `d` sites: one wave each needs `n d` numbers; the state needs `d ^ n`. From three particles on,
the state outgrows every assignment of one wave per particle. -/
theorem the_state_outgrows_space (d k : ℕ) (hd : 2 ≤ d) : (k + 3) * d < d ^ (k + 3) := by
  induction k with
  | zero =>
    have e : d ^ (0 + 3) = d * d * d := by ring
    rw [e]
    nlinarith
  | succ k ih =>
    have e : d ^ (k + 1 + 3) = d ^ (k + 3) * d := by ring
    rw [e]
    have h1 : d ≤ (k + 3) * d := by nlinarith
    have h2 : 2 * d ^ (k + 3) ≤ d ^ (k + 3) * d := by nlinarith
    nlinarith

/-- The same statement as a sentence about space: no assignment of one wave per particle has room for the state. -/
theorem the_state_never_fits_in_space (d n : ℕ) (hd : 2 ≤ d) (hn : 3 ≤ n) : n * d < d ^ n := by
  obtain ⟨k, rfl⟩ : ∃ k, n = k + 3 := ⟨n - 3, by omega⟩
  exact the_state_outgrows_space d k hd

/-! ## Part III · CIRCLE · error two, one circle read as two natures -/
/-- Two eigenvalues of opposite sign: the squared sum of their sizes is the squared trace less four times the
determinant. -/
theorem trace_norm_sq_of_opposite_eigenvalues (l₁ l₂ : ℝ) (h : l₁ * l₂ ≤ 0) :
    (|l₁| + |l₂|) ^ 2 = (l₁ + l₂) ^ 2 - 4 * (l₁ * l₂) := by
  have key : |l₁| * |l₂| = -(l₁ * l₂) := by rw [← abs_mul, abs_of_nonpos h]
  linear_combination sq_abs l₁ + sq_abs l₂ + 2 * key

/-- The record operator `w₁ P₁ − w₂ P₂` of the unit markers `(1, 0)` and `(c, s)` has entries
`w₁ − w₂ c²`, `−w₂ c s` and `−w₂ s²`: its trace is `w₁ − w₂` and its determinant `−w₁ w₂ s²`, never positive. -/
theorem the_record_operator_has_opposite_eigenvalues (w₁ w₂ c s : ℝ) (h₁ : 0 ≤ w₁) (h₂ : 0 ≤ w₂)
    (hcs : c ^ 2 + s ^ 2 = 1) :
    (w₁ - w₂ * c ^ 2) + (-(w₂ * s ^ 2)) = w₁ - w₂ ∧
    (w₁ - w₂ * c ^ 2) * (-(w₂ * s ^ 2)) - (-(w₂ * c * s)) ^ 2 = -(w₁ * w₂ * s ^ 2) ∧
    -(w₁ * w₂ * s ^ 2) ≤ 0 := by
  refine ⟨by linear_combination (-w₂) * hcs, by ring, ?_⟩
  have := mul_nonneg (mul_nonneg h₁ h₂) (sq_nonneg s)
  linarith

/-- A real symmetric operator of trace `t` and determinant `δ ≤ 0` has two real eigenvalues. -/
theorem the_record_operator_has_two_real_eigenvalues (t δ : ℝ) (hδ : δ ≤ 0) :
    ∃ l₁ l₂ : ℝ, l₁ + l₂ = t ∧ l₁ * l₂ = δ := by
  have hpos : 0 ≤ t ^ 2 - 4 * δ := by nlinarith [sq_nonneg t]
  refine ⟨(t + Real.sqrt (t ^ 2 - 4 * δ)) / 2, (t - Real.sqrt (t ^ 2 - 4 * δ)) / 2, by ring, ?_⟩
  have hs := Real.sq_sqrt hpos
  linear_combination (-1 / 4 : ℝ) * hs

/-- The distinguishability of the record, the trace norm of `w₁ P₁ − w₂ P₂`, squared: `(w₁ − w₂)² + 4 w₁ w₂ s²`. -/
theorem the_distinguishability_of_the_record (w₁ w₂ s l₁ l₂ : ℝ) (h₁ : 0 ≤ w₁) (h₂ : 0 ≤ w₂)
    (hsum : l₁ + l₂ = w₁ - w₂) (hprod : l₁ * l₂ = -(w₁ * w₂ * s ^ 2)) :
    (|l₁| + |l₂|) ^ 2 = (w₁ - w₂) ^ 2 + 4 * w₁ * w₂ * s ^ 2 := by
  have hneg : l₁ * l₂ ≤ 0 := by
    rw [hprod]; have := mul_nonneg (mul_nonneg h₁ h₂) (sq_nonneg s); linarith
  rw [trace_norm_sq_of_opposite_eigenvalues l₁ l₂ hneg, hsum, hprod]
  ring

/-- No registration of the marker guesses the path with a margin larger than the trace norm. For the symmetric
operator with entries `a, b, d` and a registration along the unit direction `(c, s)`, the margin of guessing is
`2 (a c² + 2 b c s + d s²) − (a + d)`, and its square never exceeds the squared trace less four times the determinant,
which is the squared trace norm when the eigenvalues have opposite signs. -/
theorem no_registration_of_the_marker_beats_the_trace_norm (a b d c s : ℝ) (hcs : c ^ 2 + s ^ 2 = 1) :
    (2 * (a * c ^ 2 + 2 * b * c * s + d * s ^ 2) - (a + d)) ^ 2 ≤ (a + d) ^ 2 - 4 * (a * d - b ^ 2) := by
  have e : 2 * (a * c ^ 2 + 2 * b * c * s + d * s ^ 2) - (a + d)
      = (a - d) * (c ^ 2 - s ^ 2) + 2 * b * (2 * c * s) := by
    linear_combination (a + d) * hcs
  have hu : (c ^ 2 - s ^ 2) ^ 2 + (2 * c * s) ^ 2 = 1 := by
    linear_combination (c ^ 2 + s ^ 2 + 1) * hcs
  have lag : ((a - d) * (c ^ 2 - s ^ 2) + 2 * b * (2 * c * s)) ^ 2
      + ((a - d) * (2 * c * s) - 2 * b * (c ^ 2 - s ^ 2)) ^ 2
      = ((a - d) ^ 2 + 4 * b ^ 2) * ((c ^ 2 - s ^ 2) ^ 2 + (2 * c * s) ^ 2) := by ring
  rw [e]
  rw [hu, mul_one] at lag
  nlinarith [sq_nonneg ((a - d) * (2 * c * s) - 2 * b * (c ^ 2 - s ^ 2))]

/-- A marker whose overlap carries a phase, `c = cᵣ + i cᵢ`, with second component `s`: the record operator has
diagonal entries `w₁ − w₂ |c|²` and `−w₂ s²` and an off-diagonal pair of squared size `w₂² |c|² s²`. Its trace and
determinant are those of the real case with `|c|²` in place of `c²`. -/
theorem the_record_operator_of_a_complex_marker (w₁ w₂ cr ci s : ℝ) (hcs : cr ^ 2 + ci ^ 2 + s ^ 2 = 1) :
    (w₁ - w₂ * (cr ^ 2 + ci ^ 2)) + (-(w₂ * s ^ 2)) = w₁ - w₂ ∧
    (w₁ - w₂ * (cr ^ 2 + ci ^ 2)) * (-(w₂ * s ^ 2)) - w₂ ^ 2 * (cr ^ 2 + ci ^ 2) * s ^ 2
      = -(w₁ * w₂ * s ^ 2) := by
  constructor
  · linear_combination (-w₂) * hcs
  · ring

/-- The circle holds for an overlap with a phase: distinguishability squared plus `4 w₁ w₂ |c|²`, the visibility
squared, is one. -/
theorem the_circle_holds_for_a_complex_overlap (w₁ w₂ cr ci s l₁ l₂ : ℝ) (h₁ : 0 ≤ w₁) (h₂ : 0 ≤ w₂)
    (hw : w₁ + w₂ = 1) (hcs : cr ^ 2 + ci ^ 2 + s ^ 2 = 1) (hsum : l₁ + l₂ = w₁ - w₂)
    (hprod : l₁ * l₂ = -(w₁ * w₂ * s ^ 2)) :
    (|l₁| + |l₂|) ^ 2 + 4 * w₁ * w₂ * (cr ^ 2 + ci ^ 2) = 1 := by
  rw [the_distinguishability_of_the_record w₁ w₂ s l₁ l₂ h₁ h₂ hsum hprod]
  have hw2 : (w₁ + w₂) ^ 2 = 1 := by rw [hw]; norm_num
  linear_combination (4 * w₁ * w₂) * hcs + hw2

/-- The phase of the overlap moves the fringe and keeps its depth: the cross term `cᵣ cos φ − cᵢ sin φ` never exceeds
the size of the overlap, `cᵣ² + cᵢ²` when squared. -/
theorem a_complex_overlap_moves_the_fringe_and_keeps_its_depth (cr ci φ : ℝ) :
    (cr * cos φ - ci * sin φ) ^ 2 ≤ cr ^ 2 + ci ^ 2 := by
  nlinarith [sq_nonneg (cr * sin φ + ci * cos φ), sin_sq_add_cos_sq φ]

/-- The fringe visibility of a two-path count with weights `w₁, w₂` and record overlap `c`. -/
noncomputable def visibility (w₁ w₂ c : ℝ) : ℝ := 2 * Real.sqrt (w₁ * w₂) * |c|

theorem the_visibility_squared (w₁ w₂ c : ℝ) (h₁ : 0 ≤ w₁) (h₂ : 0 ≤ w₂) :
    visibility w₁ w₂ c ^ 2 = 4 * w₁ * w₂ * c ^ 2 := by
  simp only [visibility]
  have hs := Real.sq_sqrt (mul_nonneg h₁ h₂)
  have ha := sq_abs c
  calc (2 * Real.sqrt (w₁ * w₂) * |c|) ^ 2 = 4 * (Real.sqrt (w₁ * w₂)) ^ 2 * |c| ^ 2 := by ring
    _ = 4 * w₁ * w₂ * c ^ 2 := by rw [hs, ha]; ring

/-- Duality is one circle. For a pure record, distinguishability squared plus visibility squared is one: wave and
particle are two ends of one curve, not two natures. -/
theorem duality_is_one_circle (w₁ w₂ c s l₁ l₂ : ℝ) (h₁ : 0 ≤ w₁) (h₂ : 0 ≤ w₂) (hw : w₁ + w₂ = 1)
    (hcs : c ^ 2 + s ^ 2 = 1) (hsum : l₁ + l₂ = w₁ - w₂) (hprod : l₁ * l₂ = -(w₁ * w₂ * s ^ 2)) :
    (|l₁| + |l₂|) ^ 2 + visibility w₁ w₂ c ^ 2 = 1 := by
  rw [the_distinguishability_of_the_record w₁ w₂ s l₁ l₂ h₁ h₂ hsum hprod,
    the_visibility_squared w₁ w₂ c h₁ h₂]
  have hw2 : (w₁ + w₂) ^ 2 = 1 := by rw [hw]; norm_num
  linear_combination (4 * w₁ * w₂) * hcs + hw2

/-- Knowing the path in advance and seeing the fringe share the same circle: predictability squared plus visibility
squared is at most one. -/
theorem predictability_and_fringe_within_the_circle (w₁ w₂ c : ℝ) (h₁ : 0 ≤ w₁) (h₂ : 0 ≤ w₂)
    (hw : w₁ + w₂ = 1) (hc : c ^ 2 ≤ 1) :
    (w₁ - w₂) ^ 2 + visibility w₁ w₂ c ^ 2 ≤ 1 := by
  rw [the_visibility_squared w₁ w₂ c h₁ h₂]
  have hw2 : (w₁ - w₂) ^ 2 + 4 * w₁ * w₂ = 1 := by
    have : (w₁ - w₂) ^ 2 + 4 * w₁ * w₂ = (w₁ + w₂) ^ 2 := by ring
    rw [this, hw]; norm_num
  have := mul_nonneg (mul_nonneg h₁ h₂) (sub_nonneg.mpr hc)
  nlinarith

/-- The count behind the screen at relative phase `φ`, read as a rate: the registrations at a point of the screen per
particle sent, in units of their mean over the phase, which is `w₁ + w₂`. -/
noncomputable def count (w₁ w₂ c φ : ℝ) : ℝ := w₁ + w₂ + 2 * Real.sqrt (w₁ * w₂) * c * cos φ

/-- The depth of the fringe is the overlap of the record: the count never strays from its mean by more than the
visibility, and it reaches that bound at the phases zero and `π`. -/
theorem the_fringe_depth_is_the_overlap (w₁ w₂ c φ : ℝ) :
    |count w₁ w₂ c φ - (w₁ + w₂)| ≤ visibility w₁ w₂ c ∧
    count w₁ w₂ c 0 - (w₁ + w₂) = 2 * Real.sqrt (w₁ * w₂) * c ∧
    count w₁ w₂ c π - (w₁ + w₂) = -(2 * Real.sqrt (w₁ * w₂) * c) := by
  refine ⟨?_, ?_, ?_⟩
  · simp only [count, visibility]
    have e : w₁ + w₂ + 2 * Real.sqrt (w₁ * w₂) * c * cos φ - (w₁ + w₂)
        = (2 * Real.sqrt (w₁ * w₂)) * (c * cos φ) := by ring
    rw [e, abs_mul, abs_mul c]
    have h0 : |2 * Real.sqrt (w₁ * w₂)| = 2 * Real.sqrt (w₁ * w₂) :=
      abs_of_nonneg (by positivity)
    rw [h0]
    have hc := abs_cos_le_one φ
    have hca := abs_nonneg c
    have hs : 0 ≤ 2 * Real.sqrt (w₁ * w₂) := by positivity
    nlinarith [mul_le_mul_of_nonneg_left hc hca]
  · simp only [count]; rw [cos_zero]; ring
  · simp only [count]; rw [cos_pi]; ring

/-- The visibility is the contrast of the count over the phase, `(max − min)/(max + min)`: for a count of mean one,
every count lies between `1 − V` and `1 + V`, both are reached (at the phases zero and `π`, in the order the sign of
`c` sets), and their contrast is `V = 2 √(w₁ w₂) |c|`. -/
theorem the_visibility_is_the_contrast_of_the_count (w₁ w₂ c : ℝ) (hw : w₁ + w₂ = 1) :
    (∀ φ, 1 - visibility w₁ w₂ c ≤ count w₁ w₂ c φ ∧ count w₁ w₂ c φ ≤ 1 + visibility w₁ w₂ c) ∧
    (∃ φ, count w₁ w₂ c φ = 1 + visibility w₁ w₂ c) ∧
    (∃ φ, count w₁ w₂ c φ = 1 - visibility w₁ w₂ c) ∧
    ((1 + visibility w₁ w₂ c) - (1 - visibility w₁ w₂ c)) /
      ((1 + visibility w₁ w₂ c) + (1 - visibility w₁ w₂ c)) = visibility w₁ w₂ c := by
  refine ⟨fun φ => ?_, ?_, ?_, by ring⟩
  · have h := (the_fringe_depth_is_the_overlap w₁ w₂ c φ).1
    rw [hw] at h
    have h' := abs_le.mp h
    constructor <;> linarith [h'.1, h'.2]
  · by_cases hc : 0 ≤ c
    · refine ⟨0, ?_⟩
      have h := (the_fringe_depth_is_the_overlap w₁ w₂ c 0).2.1
      simp only [visibility]; rw [abs_of_nonneg hc]; linarith
    · refine ⟨π, ?_⟩
      have h := (the_fringe_depth_is_the_overlap w₁ w₂ c 0).2.2
      simp only [visibility]; rw [abs_of_neg (not_le.mp hc)]; linarith
  · by_cases hc : 0 ≤ c
    · refine ⟨π, ?_⟩
      have h := (the_fringe_depth_is_the_overlap w₁ w₂ c 0).2.2
      simp only [visibility]; rw [abs_of_nonneg hc]; linarith
    · refine ⟨0, ?_⟩
      have h := (the_fringe_depth_is_the_overlap w₁ w₂ c 0).2.1
      simp only [visibility]; rw [abs_of_neg (not_le.mp hc)]; linarith

/-- The relative phase is read only by a count that mixes the paths: the same weights at phases zero and `π` give
counts that differ by twice the depth. -/
theorem a_relative_phase_moves_the_count (w₁ w₂ : ℝ) (h₁ : 0 < w₁) (h₂ : 0 < w₂) :
    count w₁ w₂ 1 0 - count w₁ w₂ 1 π = 4 * Real.sqrt (w₁ * w₂) ∧ 0 < 4 * Real.sqrt (w₁ * w₂) := by
  refine ⟨?_, by have := Real.sqrt_pos.mpr (mul_pos h₁ h₂); linarith⟩
  simp only [count]; rw [cos_zero, cos_pi]; ring

/-- Registered on the paths themselves, the second path is counted with frequency `w₂` at every relative phase: the
phase turns its amplitude and a turn changes no length. A path registration does not read the relative phase. -/
theorem the_path_registration_does_not_read_the_relative_phase (w₂ φ : ℝ) (h₂ : 0 ≤ w₂) :
    (Real.sqrt w₂ * cos φ) ^ 2 + (Real.sqrt w₂ * sin φ) ^ 2 = w₂ := by
  linear_combination (Real.sqrt w₂) ^ 2 * sin_sq_add_cos_sq φ + Real.sq_sqrt h₂

theorem sqrt_quarter : Real.sqrt (1 / 2 * (1 / 2)) = 1 / 2 := by
  rw [show (1 : ℝ) / 2 * (1 / 2) = (1 / 2) ^ 2 by ring]
  exact Real.sqrt_sq (by norm_num)

/-- A which-path record made by turning a marker through the angle `θ` dims the fringe to `|cos θ|`. A turn is
reversible and releases nothing: the record, not heat, takes the fringe. -/
theorem a_turned_record_dims_the_fringe (θ : ℝ) : visibility (1 / 2) (1 / 2) (cos θ) = |cos θ| := by
  simp only [visibility]; rw [sqrt_quarter]; ring

/-- Turning the marker back restores the whole fringe. -/
theorem turning_back_restores_the_fringe : visibility (1 / 2) (1 / 2) (cos 0) = 1 := by
  rw [a_turned_record_dims_the_fringe, cos_zero, abs_one]

/-- Every depth of fringe between none and all is reached by some record: there are not two natures but one
continuum. -/
theorem every_depth_between_is_reached (v : ℝ) (h0 : 0 ≤ v) (h1 : v ≤ 1) :
    ∃ c : ℝ, c ^ 2 ≤ 1 ∧ visibility (1 / 2) (1 / 2) c = v := by
  refine ⟨v, by nlinarith, ?_⟩
  simp only [visibility]; rw [sqrt_quarter, abs_of_nonneg h0]; ring

/-! ## Part IV · ORDER · error three, a collapse given an order no record shows -/
/-- The time of an event in the frame moving at speed `u`, light speed one. -/
noncomputable def boostTime (u t x : ℝ) : ℝ := (t - u * x) / Real.sqrt (1 - u ^ 2)

/-- Two registrations apart in space by more than light covers: one frame puts the first first, another frame puts it
second. -/
theorem spacelike_pairs_are_ordered_both_ways (t x : ℝ) (ht : 0 < t) (hx : t < x) :
    0 < boostTime 0 t x ∧ ∃ u : ℝ, 0 < u ∧ u < 1 ∧ boostTime u t x < 0 := by
  have hx0 : 0 < x := by linarith
  have hxne : x ≠ 0 := ne_of_gt hx0
  refine ⟨?_, (t + x) / (2 * x), ?_, ?_, ?_⟩
  · simp only [boostTime]
    rw [show (1 : ℝ) - 0 ^ 2 = 1 by norm_num, Real.sqrt_one]
    linarith
  · positivity
  · rw [div_lt_one (by positivity)]; linarith
  · have hux : (t + x) / (2 * x) * x = (t + x) / 2 := by
      calc (t + x) / (2 * x) * x = (t + x) / 2 * (x / x) := by ring
        _ = (t + x) / 2 := by rw [div_self hxne, mul_one]
    have hu1 : (t + x) / (2 * x) < 1 := by rw [div_lt_one (by positivity)]; linarith
    have hu0 : 0 < (t + x) / (2 * x) := by positivity
    have hden : 0 < Real.sqrt (1 - ((t + x) / (2 * x)) ^ 2) := by
      apply Real.sqrt_pos.mpr; nlinarith
    simp only [boostTime]
    apply div_neg_of_neg_of_pos _ hden
    rw [hux]; linarith

/-- The joint table of the entangled pair: the frequency of the outcomes `a, b ∈ {1, −1}` at settings `x, y`. -/
noncomputable def joint (a b x y : ℝ) : ℝ := (1 + a * b * cos (x - y)) / 4

/-- The correlation of the entangled pair at settings `x, y`. -/
noncomputable def corr (x y : ℝ) : ℝ := cos (x - y)

/-- The pair of Part II, `ψ₀₀ = ψ₁₁ = 1/√2`, registered on the near side along the direction at angle `α` (outcome
`+1`, and `−1` along its perpendicular) and on the far side at angle `β`: the amplitude of each pair of outcomes is
`(u₀ v₀ + u₁ v₁)/√2`, and its square is the joint table at the settings `2α, 2β`. The table is derived from the state
and the frequency of a registration; it is not read. -/
theorem the_pair_registered_gives_the_joint_table (α β : ℝ) :
    (cos α * cos β + sin α * sin β) ^ 2 / 2 = joint 1 1 (2 * α) (2 * β) ∧
    (cos α * -sin β + sin α * cos β) ^ 2 / 2 = joint 1 (-1) (2 * α) (2 * β) ∧
    (-sin α * cos β + cos α * sin β) ^ 2 / 2 = joint (-1) 1 (2 * α) (2 * β) ∧
    (-sin α * -sin β + cos α * cos β) ^ 2 / 2 = joint (-1) (-1) (2 * α) (2 * β) := by
  have hc : cos (2 * α - 2 * β) = 2 * (cos α * cos β + sin α * sin β) ^ 2 - 1 := by
    rw [show 2 * α - 2 * β = 2 * (α - β) by ring, cos_two_mul, cos_sub]
  have hα := sin_sq_add_cos_sq α
  have hβ := sin_sq_add_cos_sq β
  simp only [joint]
  rw [hc]
  refine ⟨by ring, ?_, ?_, by ring⟩
  · linear_combination ((sin β ^ 2 + cos β ^ 2) / 2) * hα + (1 / 2) * hβ
  · linear_combination ((sin β ^ 2 + cos β ^ 2) / 2) * hα + (1 / 2) * hβ

/-- The correlation of the joint table, the sum of `a b P(a, b)` over the four pairs of outcomes, is `corr x y`: at
equal settings the two outcomes always agree. -/
theorem the_joint_table_has_the_correlation_of_the_pair (x y : ℝ) :
    joint 1 1 x y - joint 1 (-1) x y - joint (-1) 1 x y + joint (-1) (-1) x y = corr x y := by
  simp only [joint, corr]; ring

/-- Collapse first at the near side, or first at the far side: both orders give one and the same joint table, so no
record shows which came first. -/
theorem both_collapse_orders_give_one_table (a b x y : ℝ) :
    1 / 2 * ((1 + a * b * cos (x - y)) / 2) = joint a b x y ∧
    1 / 2 * ((1 + b * a * cos (y - x)) / 2) = joint a b x y := by
  have e : cos (y - x) = cos (x - y) := by rw [← neg_sub, cos_neg]
  simp only [joint]
  constructor
  · ring
  · rw [e]; ring

/-- Any joint table, of any state and any outcomes: a collapse first at the near side multiplies the near marginal by
the far conditional, a collapse first at the far side the reverse, and both return the table cell by cell. -/
theorem every_joint_table_has_both_collapse_orders (p pa pb : ℝ) (ha : pa ≠ 0) (hb : pb ≠ 0) :
    pa * (p / pa) = p ∧ pb * (p / pb) = p := by
  constructor <;> field_simp

/-- The far setting moves no near count. -/
theorem the_far_setting_moves_no_near_count (a x y : ℝ) : joint a 1 x y + joint a (-1) x y = 1 / 2 := by
  simp only [joint]; ring

/-! ## Part V · SORT · error four, a sorting read as a rewritten past -/
/-- The count of the subset whose marker registers along a direction with projections `x₁, x₂` of the two markers, a rate
in the units of `count`. -/
noncomputable def subCount (w₁ w₂ x₁ x₂ φ : ℝ) : ℝ :=
  w₁ * x₁ ^ 2 + w₂ * x₂ ^ 2 + 2 * Real.sqrt (w₁ * w₂) * cos φ * x₁ * x₂

/-- The subset count is the squared length of the amplitude `√w₁ x₁ + e^{iφ} √w₂ x₂`. -/
theorem the_subset_count (w₁ w₂ x₁ x₂ φ : ℝ) (h₁ : 0 ≤ w₁) (h₂ : 0 ≤ w₂) :
    (Real.sqrt w₁ * x₁ + Real.sqrt w₂ * cos φ * x₂) ^ 2 + (Real.sqrt w₂ * sin φ * x₂) ^ 2
      = subCount w₁ w₂ x₁ x₂ φ := by
  simp only [subCount]
  rw [Real.sqrt_mul h₁]
  linear_combination x₁ ^ 2 * Real.sq_sqrt h₁ + x₂ ^ 2 * Real.sq_sqrt h₂
    + x₂ ^ 2 * (Real.sqrt w₂) ^ 2 * sin_sq_add_cos_sq φ

/-- A later registration on the markers, along any pair of perpendicular directions, sorts the counts into two
subsets whose sum is the count unsorted. Whatever is chosen later, the total does not move. -/
theorem a_later_registration_sorts_and_moves_nothing (w₁ w₂ φ θ p₁ q₁ p₂ q₂ : ℝ) :
    subCount w₁ w₂ (cos θ * p₁ + sin θ * q₁) (cos θ * p₂ + sin θ * q₂) φ
      + subCount w₁ w₂ (-(sin θ) * p₁ + cos θ * q₁) (-(sin θ) * p₂ + cos θ * q₂) φ
      = w₁ * (p₁ ^ 2 + q₁ ^ 2) + w₂ * (p₂ ^ 2 + q₂ ^ 2)
        + 2 * Real.sqrt (w₁ * w₂) * cos φ * (p₁ * p₂ + q₁ * q₂) := by
  simp only [subCount]
  linear_combination (w₁ * (p₁ ^ 2 + q₁ ^ 2) + w₂ * (p₂ ^ 2 + q₂ ^ 2)
    + 2 * Real.sqrt (w₁ * w₂) * cos φ * (p₁ * p₂ + q₁ * q₂)) * sin_sq_add_cos_sq θ

/-- For unit markers the sorted total is the count at the overlap of the markers, the count with no later choice. -/
theorem the_total_is_the_unsorted_count (w₁ w₂ φ θ p₁ q₁ p₂ q₂ : ℝ)
    (hm₁ : p₁ ^ 2 + q₁ ^ 2 = 1) (hm₂ : p₂ ^ 2 + q₂ ^ 2 = 1) :
    subCount w₁ w₂ (cos θ * p₁ + sin θ * q₁) (cos θ * p₂ + sin θ * q₂) φ
      + subCount w₁ w₂ (-(sin θ) * p₁ + cos θ * q₁) (-(sin θ) * p₂ + cos θ * q₂) φ
      = count w₁ w₂ (p₁ * p₂ + q₁ * q₂) φ := by
  rw [a_later_registration_sorts_and_moves_nothing]
  simp only [count]
  rw [hm₁, hm₂]
  ring

/-- The count of the subset whose marker registers along a complex direction: the projections of the two markers on
that direction, `x₁ = x₁r + i x₁i` and `x₂ = x₂r + i x₂i`, carried as real pairs, enter the amplitude
`√w₁ x₁ + e^{iφ} √w₂ x₂`, and the count is its squared size. With `x₁i = x₂i = 0` this is `subCount`. -/
noncomputable def subCountC (w₁ w₂ φ x₁r x₁i x₂r x₂i : ℝ) : ℝ :=
  freq (Real.sqrt w₁ * x₁r + Real.sqrt w₂ * (cos φ * x₂r - sin φ * x₂i))
    (Real.sqrt w₁ * x₁i + Real.sqrt w₂ * (sin φ * x₂r + cos φ * x₂i))

/-- Every unit direction `v` perpendicular to a unit direction `u = (u₀, u₁)` of two complex components is the partner
`(−ū₁, ū₀)` turned by one complex number `μ`: `v = μ (−ū₁, ū₀)`, with `μ = ⟨(−ū₁, ū₀), v⟩`. RATIONALE: this is what
lets the complex eraser be stated for every pair of perpendicular directions and not only for one chosen partner.
DESIGN: each of the four real components is a linear combination of the unit condition and the two real equations of
perpendicularity, with coefficients found by division and checked by ring. RISK: none beyond ring. -/
theorem every_perpendicular_direction_is_a_turn_of_the_partner (ur0 ui0 ur1 ui1 vr0 vi0 vr1 vi1 : ℝ)
    (hu : ur0 ^ 2 + ui0 ^ 2 + ur1 ^ 2 + ui1 ^ 2 = 1)
    (hor : regRe ur0 ui0 ur1 ui1 vr0 vi0 vr1 vi1 = 0) (hoi : regIm ur0 ui0 ur1 ui1 vr0 vi0 vr1 vi1 = 0) :
    ∃ μr μi : ℝ, vr0 = -(μr * ur1 + μi * ui1) ∧ vi0 = μr * ui1 - μi * ur1 ∧
      vr1 = μr * ur0 + μi * ui0 ∧ vi1 = μi * ur0 - μr * ui0 := by
  simp only [regRe, regIm] at hor hoi
  exact ⟨-ur1 * vr0 + ui1 * vi0 + ur0 * vr1 - ui0 * vi1, -ur1 * vi0 - ui1 * vr0 + ur0 * vi1 + ui0 * vr1,
    by linear_combination (-vr0) * hu + ur0 * hor - ui0 * hoi,
    by linear_combination (-vi0) * hu + ui0 * hor + ur0 * hoi,
    by linear_combination (-vr1) * hu + ur1 * hor - ui1 * hoi,
    by linear_combination (-vi1) * hu + ui1 * hor + ur1 * hoi⟩

/-- The eraser with complex markers and a complex later registration. Let the markers `m = (m₀, m₁)` and `n = (n₀, n₁)`
of the two paths have complex components, and let the later registration be along any pair of perpendicular unit
directions `u, v` of two complex components. The two subset counts sum to `w₁ ‖m‖² + w₂ ‖n‖² + 2 √(w₁ w₂) Re(e^{iφ}
⟨m, n⟩)`, the count with no later choice at the complex overlap `⟨m, n⟩`, whatever `u` and `v` are. RATIONALE: the
second falsifier ranges over every later direction, so the theorem it fires on must cover every later direction.
DESIGN: `v` is the partner of `u` turned by `μ` (`every_perpendicular_direction_is_a_turn_of_the_partner`), `|μ| = 1`
from the unit length of `v`, and the sum is then one ring identity: the counts along `u` and along the partner add to
`‖u‖²` times the squared size of the amplitude vector, the completeness of the pair. RISK: the ring identity is large;
it is stated once with the square roots as free variables `s₁, s₂` so that ring sees a polynomial. NON-NEGOTIABLE: no
complex number of the library; every component is a real. -/
theorem a_later_registration_sorts_complex_markers_and_moves_nothing
    (w₁ w₂ φ ur0 ui0 ur1 ui1 vr0 vi0 vr1 vi1 mr0 mi0 mr1 mi1 nr0 ni0 nr1 ni1 : ℝ)
    (h₁ : 0 ≤ w₁) (h₂ : 0 ≤ w₂)
    (hu : ur0 ^ 2 + ui0 ^ 2 + ur1 ^ 2 + ui1 ^ 2 = 1) (hv : vr0 ^ 2 + vi0 ^ 2 + vr1 ^ 2 + vi1 ^ 2 = 1)
    (hor : regRe ur0 ui0 ur1 ui1 vr0 vi0 vr1 vi1 = 0) (hoi : regIm ur0 ui0 ur1 ui1 vr0 vi0 vr1 vi1 = 0) :
    subCountC w₁ w₂ φ (regRe ur0 ui0 ur1 ui1 mr0 mi0 mr1 mi1) (regIm ur0 ui0 ur1 ui1 mr0 mi0 mr1 mi1)
        (regRe ur0 ui0 ur1 ui1 nr0 ni0 nr1 ni1) (regIm ur0 ui0 ur1 ui1 nr0 ni0 nr1 ni1)
      + subCountC w₁ w₂ φ (regRe vr0 vi0 vr1 vi1 mr0 mi0 mr1 mi1) (regIm vr0 vi0 vr1 vi1 mr0 mi0 mr1 mi1)
        (regRe vr0 vi0 vr1 vi1 nr0 ni0 nr1 ni1) (regIm vr0 vi0 vr1 vi1 nr0 ni0 nr1 ni1)
      = w₁ * (mr0 ^ 2 + mi0 ^ 2 + mr1 ^ 2 + mi1 ^ 2) + w₂ * (nr0 ^ 2 + ni0 ^ 2 + nr1 ^ 2 + ni1 ^ 2)
        + 2 * Real.sqrt (w₁ * w₂) * (cos φ * regRe mr0 mi0 mr1 mi1 nr0 ni0 nr1 ni1
          - sin φ * regIm mr0 mi0 mr1 mi1 nr0 ni0 nr1 ni1) := by
  obtain ⟨μr, μi, e0r, e0i, e1r, e1i⟩ :=
    every_perpendicular_direction_is_a_turn_of_the_partner ur0 ui0 ur1 ui1 vr0 vi0 vr1 vi1 hu hor hoi
  subst e0r e0i e1r e1i
  have hμ : μr ^ 2 + μi ^ 2 = 1 := by
    have h : (μr ^ 2 + μi ^ 2) * (ur0 ^ 2 + ui0 ^ 2 + ur1 ^ 2 + ui1 ^ 2) = 1 := by rw [← hv]; ring
    rw [hu, mul_one] at h; exact h
  have key : ∀ s₁ s₂ c s : ℝ,
      freq (s₁ * regRe ur0 ui0 ur1 ui1 mr0 mi0 mr1 mi1
          + s₂ * (c * regRe ur0 ui0 ur1 ui1 nr0 ni0 nr1 ni1 - s * regIm ur0 ui0 ur1 ui1 nr0 ni0 nr1 ni1))
        (s₁ * regIm ur0 ui0 ur1 ui1 mr0 mi0 mr1 mi1
          + s₂ * (s * regRe ur0 ui0 ur1 ui1 nr0 ni0 nr1 ni1 + c * regIm ur0 ui0 ur1 ui1 nr0 ni0 nr1 ni1))
      + freq (s₁ * regRe (-(μr * ur1 + μi * ui1)) (μr * ui1 - μi * ur1) (μr * ur0 + μi * ui0)
            (μi * ur0 - μr * ui0) mr0 mi0 mr1 mi1
          + s₂ * (c * regRe (-(μr * ur1 + μi * ui1)) (μr * ui1 - μi * ur1) (μr * ur0 + μi * ui0)
            (μi * ur0 - μr * ui0) nr0 ni0 nr1 ni1
            - s * regIm (-(μr * ur1 + μi * ui1)) (μr * ui1 - μi * ur1) (μr * ur0 + μi * ui0)
            (μi * ur0 - μr * ui0) nr0 ni0 nr1 ni1))
        (s₁ * regIm (-(μr * ur1 + μi * ui1)) (μr * ui1 - μi * ur1) (μr * ur0 + μi * ui0)
            (μi * ur0 - μr * ui0) mr0 mi0 mr1 mi1
          + s₂ * (s * regRe (-(μr * ur1 + μi * ui1)) (μr * ui1 - μi * ur1) (μr * ur0 + μi * ui0)
            (μi * ur0 - μr * ui0) nr0 ni0 nr1 ni1
            + c * regIm (-(μr * ur1 + μi * ui1)) (μr * ui1 - μi * ur1) (μr * ur0 + μi * ui0)
            (μi * ur0 - μr * ui0) nr0 ni0 nr1 ni1))
      = (ur0 ^ 2 + ui0 ^ 2 + ur1 ^ 2 + ui1 ^ 2) * (s₁ ^ 2 * (mr0 ^ 2 + mi0 ^ 2 + mr1 ^ 2 + mi1 ^ 2)
          + s₂ ^ 2 * (c ^ 2 + s ^ 2) * (nr0 ^ 2 + ni0 ^ 2 + nr1 ^ 2 + ni1 ^ 2)
          + 2 * s₁ * s₂ * (c * regRe mr0 mi0 mr1 mi1 nr0 ni0 nr1 ni1 - s * regIm mr0 mi0 mr1 mi1 nr0 ni0 nr1 ni1))
        + (μr ^ 2 + μi ^ 2 - 1) * freq (s₁ * regRe (-ur1) ui1 ur0 (-ui0) mr0 mi0 mr1 mi1
            + s₂ * (c * regRe (-ur1) ui1 ur0 (-ui0) nr0 ni0 nr1 ni1 - s * regIm (-ur1) ui1 ur0 (-ui0) nr0 ni0 nr1 ni1))
          (s₁ * regIm (-ur1) ui1 ur0 (-ui0) mr0 mi0 mr1 mi1
            + s₂ * (s * regRe (-ur1) ui1 ur0 (-ui0) nr0 ni0 nr1 ni1 + c * regIm (-ur1) ui1 ur0 (-ui0) nr0 ni0 nr1 ni1)) := by
    intro s₁ s₂ c s
    simp only [freq, regRe, regIm]; ring
  simp only [subCountC]
  rw [key, hu, hμ, sub_self, zero_mul, add_zero, one_mul, Real.sq_sqrt h₁, Real.sq_sqrt h₂, cos_sq_add_sin_sq,
    mul_one, Real.sqrt_mul h₁]
  ring

/-- Perpendicular markers, registered later along the diagonals: the two subsets carry fringes of opposite sign. -/
theorem the_erased_subsets_carry_opposite_fringes (w₁ w₂ φ s : ℝ) (hs : s ^ 2 = 1 / 2) :
    subCount w₁ w₂ s s φ = (w₁ + w₂) / 2 + Real.sqrt (w₁ * w₂) * cos φ ∧
    subCount w₁ w₂ (-s) s φ = (w₁ + w₂) / 2 - Real.sqrt (w₁ * w₂) * cos φ := by
  simp only [subCount]
  constructor
  · linear_combination (w₁ + w₂ + 2 * Real.sqrt (w₁ * w₂) * cos φ) * hs
  · linear_combination (w₁ + w₂ - 2 * Real.sqrt (w₁ * w₂) * cos φ) * hs

/-- The contrast of each erased subset over the phase is `2 √(w₁ w₂)`: every count of the subset lies between
`1/2 − √(w₁ w₂)` and `1/2 + √(w₁ w₂)`, both are reached, and the fringe is whole at equal weights. -/
theorem the_erased_subsets_have_the_contrast_of_the_weights (w₁ w₂ s : ℝ) (hs : s ^ 2 = 1 / 2)
    (hw : w₁ + w₂ = 1) :
    (∀ φ, 1 / 2 - Real.sqrt (w₁ * w₂) ≤ subCount w₁ w₂ s s φ ∧
      subCount w₁ w₂ s s φ ≤ 1 / 2 + Real.sqrt (w₁ * w₂) ∧
      1 / 2 - Real.sqrt (w₁ * w₂) ≤ subCount w₁ w₂ (-s) s φ ∧
      subCount w₁ w₂ (-s) s φ ≤ 1 / 2 + Real.sqrt (w₁ * w₂)) ∧
    subCount w₁ w₂ s s 0 = 1 / 2 + Real.sqrt (w₁ * w₂) ∧ subCount w₁ w₂ s s π = 1 / 2 - Real.sqrt (w₁ * w₂) ∧
    subCount w₁ w₂ (-s) s π = 1 / 2 + Real.sqrt (w₁ * w₂) ∧
    subCount w₁ w₂ (-s) s 0 = 1 / 2 - Real.sqrt (w₁ * w₂) ∧
    ((1 / 2 + Real.sqrt (w₁ * w₂)) - (1 / 2 - Real.sqrt (w₁ * w₂))) /
      ((1 / 2 + Real.sqrt (w₁ * w₂)) + (1 / 2 - Real.sqrt (w₁ * w₂))) = 2 * Real.sqrt (w₁ * w₂) := by
  have hq : 0 ≤ Real.sqrt (w₁ * w₂) := Real.sqrt_nonneg _
  refine ⟨fun φ => ?_, ?_, ?_, ?_, ?_, by ring⟩
  · obtain ⟨e₁, e₂⟩ := the_erased_subsets_carry_opposite_fringes w₁ w₂ φ s hs
    rw [e₁, e₂, hw]
    have k₁ := mul_le_mul_of_nonneg_left (neg_one_le_cos φ) hq
    have k₂ := mul_le_mul_of_nonneg_left (cos_le_one φ) hq
    refine ⟨?_, ?_, ?_, ?_⟩ <;> linarith
  · rw [(the_erased_subsets_carry_opposite_fringes w₁ w₂ 0 s hs).1, cos_zero, hw]; ring
  · rw [(the_erased_subsets_carry_opposite_fringes w₁ w₂ π s hs).1, cos_pi, hw]; ring
  · rw [(the_erased_subsets_carry_opposite_fringes w₁ w₂ π s hs).2, cos_pi, hw]; ring
  · rw [(the_erased_subsets_carry_opposite_fringes w₁ w₂ 0 s hs).2, cos_zero, hw]; ring

/-- A later registration can make a whole fringe at any two weights, neither zero: along a direction whose projections
give `w₁ x₁² = w₂ x₂²`, the subset count runs from `4 w₁ x₁²` at the phase zero down to zero at `π`, and when that count
is not zero its contrast is one. For perpendicular markers this is the direction at angle `θ` with `tan² θ = w₁ / w₂`.
With one weight zero there is one path, the subset count is zero, and there is no fringe to sort. -/
theorem a_later_registration_can_make_a_whole_fringe (w₁ w₂ x₁ x₂ : ℝ) (h₁ : 0 ≤ w₁) (h₂ : 0 ≤ w₂)
    (hx : 0 ≤ x₁ * x₂) (he : w₁ * x₁ ^ 2 = w₂ * x₂ ^ 2) :
    (∀ φ, 0 ≤ subCount w₁ w₂ x₁ x₂ φ ∧ subCount w₁ w₂ x₁ x₂ φ ≤ 4 * (w₁ * x₁ ^ 2)) ∧
    subCount w₁ w₂ x₁ x₂ 0 = 4 * (w₁ * x₁ ^ 2) ∧ subCount w₁ w₂ x₁ x₂ π = 0 ∧
    (0 < w₁ * x₁ ^ 2 → (subCount w₁ w₂ x₁ x₂ 0 - subCount w₁ w₂ x₁ x₂ π) /
      (subCount w₁ w₂ x₁ x₂ 0 + subCount w₁ w₂ x₁ x₂ π) = 1) := by
  have hA : 0 ≤ Real.sqrt (w₁ * w₂) * (x₁ * x₂) := mul_nonneg (Real.sqrt_nonneg _) hx
  have hB : 0 ≤ w₁ * x₁ ^ 2 := mul_nonneg h₁ (sq_nonneg _)
  have hsq : (Real.sqrt (w₁ * w₂) * (x₁ * x₂)) ^ 2 = (w₁ * x₁ ^ 2) ^ 2 := by
    rw [mul_pow, Real.sq_sqrt (mul_nonneg h₁ h₂)]
    linear_combination (-(w₁ * x₁ ^ 2)) * he
  have hk : Real.sqrt (w₁ * w₂) * (x₁ * x₂) = w₁ * x₁ ^ 2 := by
    calc Real.sqrt (w₁ * w₂) * (x₁ * x₂) = Real.sqrt ((Real.sqrt (w₁ * w₂) * (x₁ * x₂)) ^ 2) :=
          (Real.sqrt_sq hA).symm
      _ = Real.sqrt ((w₁ * x₁ ^ 2) ^ 2) := by rw [hsq]
      _ = w₁ * x₁ ^ 2 := Real.sqrt_sq hB
  have hf : ∀ φ, subCount w₁ w₂ x₁ x₂ φ = 2 * (w₁ * x₁ ^ 2) + 2 * (w₁ * x₁ ^ 2) * cos φ := by
    intro φ
    simp only [subCount]
    have e : 2 * Real.sqrt (w₁ * w₂) * cos φ * x₁ * x₂ = 2 * cos φ * (Real.sqrt (w₁ * w₂) * (x₁ * x₂)) := by
      ring
    rw [e, hk, ← he]; ring
  have h0 : subCount w₁ w₂ x₁ x₂ 0 = 4 * (w₁ * x₁ ^ 2) := by rw [hf 0, cos_zero]; ring
  have hπ : subCount w₁ w₂ x₁ x₂ π = 0 := by rw [hf π, cos_pi]; ring
  refine ⟨fun φ => ?_, h0, hπ, fun hpos => ?_⟩
  · rw [hf φ]
    have k₁ := mul_le_mul_of_nonneg_left (neg_one_le_cos φ) hB
    have k₂ := mul_le_mul_of_nonneg_left (cos_le_one φ) hB
    constructor <;> linarith
  · rw [h0, hπ, sub_zero, add_zero]
    exact div_self (mul_pos (by norm_num) hpos).ne'

/-- With perpendicular markers the total is flat at every phase: no fringe was ever in the total, so none was erased
from the past. -/
theorem an_orthogonal_record_leaves_a_flat_total (w₁ w₂ φ : ℝ) : count w₁ w₂ 0 φ = w₁ + w₂ := by
  simp only [count]; ring

/-! ## Part VI · LAW · error five, a law that leaves out its record -/
/-- A reversible law that carries each path to its own record carries their sum to the sum of the records, and to
neither record alone. The law yields no single outcome; the outcome is supplied by the registration. -/
theorem the_law_yields_no_single_outcome {V W : Type*} [AddCommGroup V] [Module ℝ V] [AddCommGroup W]
    [Module ℝ W] (L : V →ₗ[ℝ] W) (e₀ e₁ : V) (f₀ f₁ : W) (h₀ : L e₀ = f₀) (h₁ : L e₁ = f₁)
    (hind : ∀ s t : ℝ, s • f₀ + t • f₁ = 0 → s = 0 ∧ t = 0) (k : ℝ) :
    L (e₀ + e₁) ≠ k • f₀ ∧ L (e₀ + e₁) ≠ k • f₁ := by
  rw [map_add, h₀, h₁]
  constructor
  · intro h
    have h' : (1 - k) • f₀ + (1 : ℝ) • f₁ = 0 := by
      rw [sub_smul, one_smul, one_smul, ← h]; abel
    exact one_ne_zero (hind _ _ h').2
  · intro h
    have h' : (1 : ℝ) • f₀ + (1 - k) • f₁ = 0 := by
      rw [sub_smul, one_smul, one_smul, ← h]; abel
    exact one_ne_zero (hind _ _ h').1

/-- Decoherence, a record whose markers are perpendicular, flattens the count and leaves both outcomes registered
with their own frequencies. It chooses none of them. -/
theorem the_decohered_record_keeps_both_outcomes (w₁ w₂ : ℝ) (h₁ : 0 < w₁) (h₂ : 0 < w₂) :
    (∀ φ : ℝ, count w₁ w₂ 0 φ = w₁ + w₂) ∧ 0 < w₁ ∧ 0 < w₂ :=
  ⟨fun φ => an_orthogonal_record_leaves_a_flat_total w₁ w₂ φ, h₁, h₂⟩

/-! ## Part VII · COUNT · the quantum is a count -/
/-- One quantum split between two detectors registers once: never at both. -/
theorem one_quantum_registers_once (n₁ n₂ : ℕ) (h : n₁ + n₂ = 1) : n₁ * n₂ = 0 := by
  rcases (show n₁ = 0 ∨ n₁ = 1 by omega) with h₁ | h₁
  · subst h₁; omega
  · subst h₁; omega

/-- For any distribution over finitely many intensities, the mean square is at least the square of the mean. -/
theorem the_mean_square_bounds_the_square_mean {n : ℕ} (p I : Fin n → ℝ) (hp : ∀ i, 0 ≤ p i)
    (hsum : ∑ i, p i = 1) : (∑ i, p i * I i) ^ 2 ≤ ∑ i, p i * I i ^ 2 := by
  have hnn : 0 ≤ ∑ i, p i * (I i - ∑ j, p j * I j) ^ 2 :=
    Finset.sum_nonneg (fun i _ => mul_nonneg (hp i) (sq_nonneg _))
  have key : ∀ m : ℝ, ∑ i, p i * (I i - m) ^ 2
      = ∑ i, p i * I i ^ 2 - 2 * m * ∑ i, p i * I i + m ^ 2 * ∑ i, p i := by
    intro m
    rw [Finset.mul_sum, Finset.mul_sum, ← Finset.sum_sub_distrib, ← Finset.sum_add_distrib]
    exact Finset.sum_congr rfl (fun i _ => by ring)
  rw [key, hsum] at hnn
  nlinarith [hnn]

/-- A classical wave of random intensity, split in the ratio `t : 1 − t`, fires both detectors at least as often as
independent firing would: the joint rate is at least the product of the single rates. -/
theorem a_classical_wave_fires_both_detectors {n : ℕ} (p I : Fin n → ℝ) (hp : ∀ i, 0 ≤ p i)
    (hsum : ∑ i, p i = 1) (t : ℝ) (ht₀ : 0 ≤ t) (ht₁ : t ≤ 1) :
    (t * ∑ i, p i * I i) * ((1 - t) * ∑ i, p i * I i) ≤ t * (1 - t) * ∑ i, p i * I i ^ 2 := by
  have hv := the_mean_square_bounds_the_square_mean p I hp hsum
  have hm : 0 ≤ t * (1 - t) := mul_nonneg ht₀ (by linarith)
  calc (t * ∑ i, p i * I i) * ((1 - t) * ∑ i, p i * I i)
        = t * (1 - t) * (∑ i, p i * I i) ^ 2 := by ring
    _ ≤ t * (1 - t) * ∑ i, p i * I i ^ 2 := mul_le_mul_of_nonneg_left hv hm

/-- For every distribution of intensity with a finite mean square, discrete or continuous, bounded or not, the mean
square is at least the square of the mean: the integral of `(I − m)²` is not negative. No limit is taken. -/
theorem every_distribution_has_mean_square_at_least_square_mean {Ω : Type*} [MeasurableSpace Ω]
    (μ : MeasureTheory.Measure Ω) [MeasureTheory.IsProbabilityMeasure μ] (I : Ω → ℝ)
    (hI : MeasureTheory.Integrable I μ) (hI2 : MeasureTheory.Integrable (fun ω => I ω ^ 2) μ) :
    (∫ ω, I ω ∂μ) ^ 2 ≤ ∫ ω, I ω ^ 2 ∂μ := by
  set m := ∫ ω, I ω ∂μ with hm
  have h0 : 0 ≤ ∫ ω, (I ω - m) ^ 2 ∂μ := MeasureTheory.integral_nonneg (fun ω => sq_nonneg _)
  have hexp : (fun ω => (I ω - m) ^ 2) = fun ω => (I ω ^ 2 - 2 * m * I ω) + m ^ 2 := by
    funext ω; ring
  have h1 : MeasureTheory.Integrable (fun ω => 2 * m * I ω) μ := hI.const_mul (2 * m)
  have h2 : MeasureTheory.Integrable (fun ω => I ω ^ 2 - 2 * m * I ω) μ := hI2.sub h1
  rw [hexp, MeasureTheory.integral_add h2 (MeasureTheory.integrable_const _),
    MeasureTheory.integral_sub hI2 h1, MeasureTheory.integral_const_mul, MeasureTheory.integral_const] at h0
  simp only [MeasureTheory.Measure.real, MeasureTheory.measure_univ, ENNReal.toReal_one, one_smul] at h0
  nlinarith [h0]

/-- Every classical wave, its intensity of any distribution with a finite mean square (thermal light, unbounded,
among them), split in the ratio `t : 1 − t`, fires both detectors at least as often as independent firing would. -/
theorem every_classical_wave_fires_both_detectors {Ω : Type*} [MeasurableSpace Ω]
    (μ : MeasureTheory.Measure Ω) [MeasureTheory.IsProbabilityMeasure μ] (I : Ω → ℝ)
    (hI : MeasureTheory.Integrable I μ) (hI2 : MeasureTheory.Integrable (fun ω => I ω ^ 2) μ)
    (t : ℝ) (ht₀ : 0 ≤ t) (ht₁ : t ≤ 1) :
    t * (∫ ω, I ω ∂μ) * ((1 - t) * ∫ ω, I ω ∂μ) ≤ t * (1 - t) * ∫ ω, I ω ^ 2 ∂μ := by
  have h := every_distribution_has_mean_square_at_least_square_mean μ I hI hI2
  have ht : 0 ≤ t * (1 - t) := mul_nonneg ht₀ (by linarith)
  nlinarith [mul_le_mul_of_nonneg_left h ht]

/-! ## Part VIII · BOUND · the joint table, and gravity -/
/-- Every table of local answers, each `+1` or `−1`, keeps the four-setting sum `S = a b + a b′ + a′ b − a′ b′`, the
four products with the last sign reversed, within two in size. The plain sum of the four products is not bounded so:
at `a = a′ = b = b′ = 1` it is four. -/
theorem every_local_table_stays_within_two (a a' b b' : ℝ) (ha : a = 1 ∨ a = -1) (ha' : a' = 1 ∨ a' = -1)
    (hb : b = 1 ∨ b = -1) (hb' : b' = 1 ∨ b' = -1) :
    |a * b + a * b' + a' * b - a' * b'| ≤ 2 := by
  rcases ha with rfl | rfl <;> rcases ha' with rfl | rfl <;> rcases hb with rfl | rfl <;>
    rcases hb' with rfl | rfl <;> (rw [abs_le]; constructor <;> norm_num)

/-- With the correlations of the joint table of the entangled pair in place of the products, the four-setting sum `S`
reaches `2 √2`, the diagonal of the square of side two. -/
theorem the_entangled_pair_reaches_two_root_two :
    corr 0 (π / 4) + corr 0 (-(π / 4)) + corr (π / 2) (π / 4) - corr (π / 2) (-(π / 4))
      = 2 * Real.sqrt 2 := by
  have e₁ : (0 : ℝ) - π / 4 = -(π / 4) := by ring
  have e₂ : (0 : ℝ) - -(π / 4) = π / 4 := by ring
  have e₃ : π / 2 - π / 4 = π / 4 := by ring
  have e₄ : π / 2 - -(π / 4) = π - π / 4 := by ring
  simp only [corr]
  rw [e₁, e₂, e₃, e₄, cos_neg, cos_pi_sub, cos_pi_div_four]
  ring

theorem two_root_two_exceeds_two : 2 < 2 * Real.sqrt 2 := by
  have h := Real.sq_sqrt (show (0 : ℝ) ≤ 2 by norm_num)
  have h0 := Real.sqrt_nonneg 2
  nlinarith

theorem two_squares_within_eight (X Y A B : ℝ) (hX : X ^ 2 ≤ A) (hY : Y ^ 2 ≤ B) (h : A + B = 4) :
    (X + Y) ^ 2 ≤ 8 := by
  nlinarith [sq_nonneg (X - Y)]

theorem le_two_root_two (S : ℝ) (h : S ^ 2 ≤ 8) : S ≤ 2 * Real.sqrt 2 := by
  nlinarith [Real.sq_sqrt (show (0 : ℝ) ≤ 2 by norm_num), Real.sqrt_nonneg 2]

/-- The core of the ceiling: unit directions `(ca, sa), (ca', sa')` and `(cb, sb), (cb', sb')` keep the four-setting sum
`S` of their inner products, the last with its sign reversed, within `2 √2`. -/
theorem the_square_has_its_diagonal (ca sa ca' sa' cb sb cb' sb' : ℝ) (ha : sa ^ 2 + ca ^ 2 = 1)
    (ha' : sa' ^ 2 + ca' ^ 2 = 1) (hb : sb ^ 2 + cb ^ 2 = 1) (hb' : sb' ^ 2 + cb' ^ 2 = 1) :
    (ca * cb + sa * sb) + (ca * cb' + sa * sb') + (ca' * cb + sa' * sb) - (ca' * cb' + sa' * sb')
      ≤ 2 * Real.sqrt 2 := by
  have e₁ : (ca * (cb + cb') + sa * (sb + sb')) ^ 2
      = ((cb + cb') ^ 2 + (sb + sb') ^ 2) - (ca * (sb + sb') - sa * (cb + cb')) ^ 2 := by
    linear_combination ((cb + cb') ^ 2 + (sb + sb') ^ 2) * ha
  have e₂ : (ca' * (cb - cb') + sa' * (sb - sb')) ^ 2
      = ((cb - cb') ^ 2 + (sb - sb') ^ 2) - (ca' * (sb - sb') - sa' * (cb - cb')) ^ 2 := by
    linear_combination ((cb - cb') ^ 2 + (sb - sb') ^ 2) * ha'
  have hsum : (cb + cb') ^ 2 + (sb + sb') ^ 2 + ((cb - cb') ^ 2 + (sb - sb') ^ 2) = 4 := by
    linear_combination 2 * hb + 2 * hb'
  have e : (ca * cb + sa * sb) + (ca * cb' + sa * sb') + (ca' * cb + sa' * sb) - (ca' * cb' + sa' * sb')
      = (ca * (cb + cb') + sa * (sb + sb')) + (ca' * (cb - cb') + sa' * (sb - sb')) := by ring
  have hX : (ca * (cb + cb') + sa * (sb + sb')) ^ 2 ≤ (cb + cb') ^ 2 + (sb + sb') ^ 2 := by
    rw [e₁]; linarith [sq_nonneg (ca * (sb + sb') - sa * (cb + cb'))]
  have hY : (ca' * (cb - cb') + sa' * (sb - sb')) ^ 2 ≤ (cb - cb') ^ 2 + (sb - sb') ^ 2 := by
    rw [e₂]; linarith [sq_nonneg (ca' * (sb - sb') - sa' * (cb - cb'))]
  rw [e]
  exact le_two_root_two _ (two_squares_within_eight _ _ _ _ hX hY hsum)

/-- No choice of the four settings takes the four-setting sum `S` of the correlations of the entangled pair past
`2 √2`: the diagonal is the ceiling, as two is the ceiling of local tables. -/
theorem no_setting_takes_the_pair_past_two_root_two (a a' b b' : ℝ) :
    corr a b + corr a b' + corr a' b - corr a' b' ≤ 2 * Real.sqrt 2 := by
  simp only [corr]
  rw [cos_sub, cos_sub, cos_sub, cos_sub]
  exact the_square_has_its_diagonal (cos a) (sin a) (cos a') (sin a') (cos b) (sin b) (cos b') (sin b')
    (sin_sq_add_cos_sq a) (sin_sq_add_cos_sq a') (sin_sq_add_cos_sq b) (sin_sq_add_cos_sq b')

open RealInnerProductSpace in
/-- Four unit vectors of any real inner product space, of any dimension, keep the four-setting sum
`⟪u, v⟫ + ⟪u, v′⟫ + ⟪u′, v⟫ − ⟪u′, v′⟫`, the last inner product with its sign reversed, within `2√2`. RATIONALE: `the_square_has_its_diagonal` is this statement for four unit directions of the plane; the
proof is the same diagonal in every dimension: `‖v + v′‖² + ‖v − v′‖² = 4`, so the two lengths are the legs of a right
triangle whose hypotenuse is two, and their sum is at most the diagonal of the square of side two. A space of complex
amplitudes carried as real pairs is a real inner product space, its inner product the real part of the complex one,
so the bound covers complex amplitudes as it stands. RISK: the inner-product notation differs between toolchains; it
is used here only through the scoped notation and four lemmas whose statements agree on both. -/
theorem four_unit_vectors_stay_within_two_root_two {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    (u u' v v' : E) (hu : ‖u‖ = 1) (hu' : ‖u'‖ = 1) (hv : ‖v‖ = 1) (hv' : ‖v'‖ = 1) :
    ⟪u, v⟫ + ⟪u, v'⟫ + ⟪u', v⟫ - ⟪u', v'⟫ ≤ 2 * Real.sqrt 2 := by
  have h1 : ⟪u, v⟫ + ⟪u, v'⟫ = ⟪u, v + v'⟫ := (inner_add_right u v v').symm
  have h2 : ⟪u', v⟫ - ⟪u', v'⟫ = ⟪u', v - v'⟫ := (inner_sub_right u' v v').symm
  have b1 : ⟪u, v + v'⟫ ≤ ‖v + v'‖ := by
    have h := real_inner_le_norm u (v + v'); rw [hu, one_mul] at h; exact h
  have b2 : ⟪u', v - v'⟫ ≤ ‖v - v'‖ := by
    have h := real_inner_le_norm u' (v - v'); rw [hu', one_mul] at h; exact h
  have hp : ‖v + v'‖ ^ 2 + ‖v - v'‖ ^ 2 = 4 := by
    rw [norm_add_sq_real, norm_sub_sq_real, hv, hv']; ring
  have hs : Real.sqrt 2 ^ 2 = 2 := Real.sq_sqrt (by norm_num)
  have hq : ‖v + v'‖ + ‖v - v'‖ ≤ 2 * Real.sqrt 2 := by
    nlinarith [norm_nonneg (v + v'), norm_nonneg (v - v'), Real.sqrt_nonneg 2, sq_nonneg (‖v + v'‖ - ‖v - v'‖)]
  linarith

open RealInnerProductSpace in
/-- Tsirelson's bound for every state of every system. Let `ψ` be a unit state of any real inner product space, which
includes every space of complex amplitudes carried as real pairs, and let `A, A′` (near) and `B, B′` (far) be any four
registrations of two outcomes scored `±1`: maps that are symmetric for the inner product and square to the identity.
The four correlations keep the four-setting sum `⟪ψ, A (B ψ)⟫ + ⟪ψ, A (B′ ψ)⟫ + ⟪ψ, A′ (B ψ)⟫ − ⟪ψ, A′ (B′ ψ)⟫` within
`2√2`, in any dimension and at any registrations, complex directions included. When the near and far registrations commute, as registrations on two separate systems do, each
correlation is the real expectation of the joint registration. RATIONALE: the bound of Tsirelson is a statement about
every state and every registration; this is that statement, and the pair of Part II at its four planar settings
reaches it. DESIGN: by symmetry `⟪ψ, A (B ψ)⟫ = ⟪A ψ, B ψ⟫`, and `A ψ, B ψ` are unit vectors because each map squares
to the identity, so `four_unit_vectors_stay_within_two_root_two` closes it. NON-NEGOTIABLE: the maps need not be
linear; symmetry and squaring to the identity are all the proof uses. -/
theorem every_state_keeps_four_registrations_within_two_root_two {E : Type*} [NormedAddCommGroup E]
    [InnerProductSpace ℝ E] (ψ : E) (hψ : ‖ψ‖ = 1) (A A' B B' : E → E)
    (hA : ∀ x y, ⟪A x, y⟫ = ⟪x, A y⟫) (hA' : ∀ x y, ⟪A' x, y⟫ = ⟪x, A' y⟫)
    (hB : ∀ x y, ⟪B x, y⟫ = ⟪x, B y⟫) (hB' : ∀ x y, ⟪B' x, y⟫ = ⟪x, B' y⟫)
    (hA2 : ∀ x, A (A x) = x) (hA'2 : ∀ x, A' (A' x) = x) (hB2 : ∀ x, B (B x) = x) (hB'2 : ∀ x, B' (B' x) = x) :
    ⟪ψ, A (B ψ)⟫ + ⟪ψ, A (B' ψ)⟫ + ⟪ψ, A' (B ψ)⟫ - ⟪ψ, A' (B' ψ)⟫ ≤ 2 * Real.sqrt 2 := by
  have unit : ∀ T : E → E, (∀ x y, ⟪T x, y⟫ = ⟪x, T y⟫) → (∀ x, T (T x) = x) → ‖T ψ‖ = 1 := by
    intro T hT hT2
    have h : ‖T ψ‖ ^ 2 = 1 := by
      rw [← real_inner_self_eq_norm_sq, hT, hT2, real_inner_self_eq_norm_sq, hψ]; norm_num
    rw [← Real.sqrt_sq (norm_nonneg (T ψ)), h, Real.sqrt_one]
  rw [← hA ψ (B ψ), ← hA ψ (B' ψ), ← hA' ψ (B ψ), ← hA' ψ (B' ψ)]
  exact four_unit_vectors_stay_within_two_root_two (A ψ) (A' ψ) (B ψ) (B' ψ) (unit A hA hA2) (unit A' hA' hA'2)
    (unit B hB hB2) (unit B' hB' hB'2)

/-- A gravity sourced by the average of a superposed mass puts the source where no registration ever finds the mass. -/
theorem the_average_source_is_where_no_registration_finds_the_mass (w₁ w₂ x₁ x₂ : ℝ) (h₁ : 0 < w₁)
    (h₂ : 0 < w₂) (hw : w₁ + w₂ = 1) (hx : x₁ ≠ x₂) :
    w₁ * x₁ + w₂ * x₂ ≠ x₁ ∧ w₁ * x₁ + w₂ * x₂ ≠ x₂ := by
  constructor
  · intro h
    have e : w₂ * (x₂ - x₁) = 0 := by linear_combination h - x₁ * hw
    rcases mul_eq_zero.mp e with e' | e'
    · linarith
    · exact hx (by linarith)
  · intro h
    have e : w₁ * (x₁ - x₂) = 0 := by linear_combination h - x₂ * hw
    rcases mul_eq_zero.mp e with e' | e'
    · linarith
    · exact hx (by linarith)

/-! ## Part IX · QM · the capstone -/
open RealInnerProductSpace in
/-- Quantum mechanics subsumed: no registration reads the phase; the state of a pair is not two waves; duality is
one circle; no record shows a collapse order; a later registration moves no total, for real and for complex markers
and directions; the law yields no single outcome; one quantum registers once while a classical wave fires both
detectors; the joint table exceeds every local table, and no state of any system, at any four registrations, exceeds
`2√2`; and a gravity sourced by the average puts the mass where no registration finds it. -/
theorem quantum_mechanics_subsumed :
    (∀ θ ur0 ui0 ur1 ui1 zr0 zi0 zr1 zi1 : ℝ,
      freq (regRe ur0 ui0 ur1 ui1 (zr0 * cos θ - zi0 * sin θ) (zr0 * sin θ + zi0 * cos θ)
              (zr1 * cos θ - zi1 * sin θ) (zr1 * sin θ + zi1 * cos θ))
           (regIm ur0 ui0 ur1 ui1 (zr0 * cos θ - zi0 * sin θ) (zr0 * sin θ + zi0 * cos θ)
              (zr1 * cos θ - zi1 * sin θ) (zr1 * sin θ + zi1 * cos θ))
        = freq (regRe ur0 ui0 ur1 ui1 zr0 zi0 zr1 zi1) (regIm ur0 ui0 ur1 ui1 zr0 zi0 zr1 zi1)) ∧
    (∀ r : ℝ, r ≠ 0 → ¬ ∃ a₀ a₁ b₀ b₁ : ℝ, a₀ * b₀ = r ∧ a₀ * b₁ = 0 ∧ a₁ * b₀ = 0 ∧ a₁ * b₁ = r) ∧
    (∀ d n : ℕ, 2 ≤ d → 3 ≤ n → n * d < d ^ n) ∧
    (∀ w₁ w₂ c s l₁ l₂ : ℝ, 0 ≤ w₁ → 0 ≤ w₂ → w₁ + w₂ = 1 → c ^ 2 + s ^ 2 = 1 → l₁ + l₂ = w₁ - w₂ →
      l₁ * l₂ = -(w₁ * w₂ * s ^ 2) → (|l₁| + |l₂|) ^ 2 + visibility w₁ w₂ c ^ 2 = 1) ∧
    (∀ θ : ℝ, visibility (1 / 2) (1 / 2) (cos θ) = |cos θ|) ∧
    (∀ t x : ℝ, 0 < t → t < x → 0 < boostTime 0 t x ∧ ∃ u : ℝ, 0 < u ∧ u < 1 ∧ boostTime u t x < 0) ∧
    (∀ a b x y : ℝ, 1 / 2 * ((1 + a * b * cos (x - y)) / 2) = joint a b x y ∧
      1 / 2 * ((1 + b * a * cos (y - x)) / 2) = joint a b x y) ∧
    (∀ w₁ w₂ φ θ p₁ q₁ p₂ q₂ : ℝ, p₁ ^ 2 + q₁ ^ 2 = 1 → p₂ ^ 2 + q₂ ^ 2 = 1 →
      subCount w₁ w₂ (cos θ * p₁ + sin θ * q₁) (cos θ * p₂ + sin θ * q₂) φ
        + subCount w₁ w₂ (-(sin θ) * p₁ + cos θ * q₁) (-(sin θ) * p₂ + cos θ * q₂) φ
        = count w₁ w₂ (p₁ * p₂ + q₁ * q₂) φ) ∧
    (∀ (L : (ℝ × ℝ) →ₗ[ℝ] (ℝ × ℝ)) (e₀ e₁ f₀ f₁ : ℝ × ℝ), L e₀ = f₀ → L e₁ = f₁ →
      (∀ s t : ℝ, s • f₀ + t • f₁ = 0 → s = 0 ∧ t = 0) → ∀ k : ℝ,
      L (e₀ + e₁) ≠ k • f₀ ∧ L (e₀ + e₁) ≠ k • f₁) ∧
    (∀ n₁ n₂ : ℕ, n₁ + n₂ = 1 → n₁ * n₂ = 0) ∧
    (∀ (n : ℕ) (p I : Fin n → ℝ), (∀ i, 0 ≤ p i) → ∑ i, p i = 1 → ∀ t : ℝ, 0 ≤ t → t ≤ 1 →
      (t * ∑ i, p i * I i) * ((1 - t) * ∑ i, p i * I i) ≤ t * (1 - t) * ∑ i, p i * I i ^ 2) ∧
    (corr 0 (π / 4) + corr 0 (-(π / 4)) + corr (π / 2) (π / 4) - corr (π / 2) (-(π / 4))
      = 2 * Real.sqrt 2 ∧ 2 < 2 * Real.sqrt 2 ∧
      ∀ a a' b b' : ℝ, corr a b + corr a b' + corr a' b - corr a' b' ≤ 2 * Real.sqrt 2) ∧
    (∀ w₁ w₂ x₁ x₂ : ℝ, 0 < w₁ → 0 < w₂ → w₁ + w₂ = 1 → x₁ ≠ x₂ →
      w₁ * x₁ + w₂ * x₂ ≠ x₁ ∧ w₁ * x₁ + w₂ * x₂ ≠ x₂) ∧
    (∀ w₁ w₂ φ ur0 ui0 ur1 ui1 vr0 vi0 vr1 vi1 mr0 mi0 mr1 mi1 nr0 ni0 nr1 ni1 : ℝ, 0 ≤ w₁ → 0 ≤ w₂ →
      ur0 ^ 2 + ui0 ^ 2 + ur1 ^ 2 + ui1 ^ 2 = 1 → vr0 ^ 2 + vi0 ^ 2 + vr1 ^ 2 + vi1 ^ 2 = 1 →
      regRe ur0 ui0 ur1 ui1 vr0 vi0 vr1 vi1 = 0 → regIm ur0 ui0 ur1 ui1 vr0 vi0 vr1 vi1 = 0 →
      subCountC w₁ w₂ φ (regRe ur0 ui0 ur1 ui1 mr0 mi0 mr1 mi1) (regIm ur0 ui0 ur1 ui1 mr0 mi0 mr1 mi1)
          (regRe ur0 ui0 ur1 ui1 nr0 ni0 nr1 ni1) (regIm ur0 ui0 ur1 ui1 nr0 ni0 nr1 ni1)
        + subCountC w₁ w₂ φ (regRe vr0 vi0 vr1 vi1 mr0 mi0 mr1 mi1) (regIm vr0 vi0 vr1 vi1 mr0 mi0 mr1 mi1)
          (regRe vr0 vi0 vr1 vi1 nr0 ni0 nr1 ni1) (regIm vr0 vi0 vr1 vi1 nr0 ni0 nr1 ni1)
        = w₁ * (mr0 ^ 2 + mi0 ^ 2 + mr1 ^ 2 + mi1 ^ 2) + w₂ * (nr0 ^ 2 + ni0 ^ 2 + nr1 ^ 2 + ni1 ^ 2)
          + 2 * Real.sqrt (w₁ * w₂) * (cos φ * regRe mr0 mi0 mr1 mi1 nr0 ni0 nr1 ni1
            - sin φ * regIm mr0 mi0 mr1 mi1 nr0 ni0 nr1 ni1)) ∧
    (∀ (E : Type) [NormedAddCommGroup E] [InnerProductSpace ℝ E] (ψ : E), ‖ψ‖ = 1 → ∀ A A' B B' : E → E,
      (∀ x y, ⟪A x, y⟫ = ⟪x, A y⟫) → (∀ x y, ⟪A' x, y⟫ = ⟪x, A' y⟫) →
      (∀ x y, ⟪B x, y⟫ = ⟪x, B y⟫) → (∀ x y, ⟪B' x, y⟫ = ⟪x, B' y⟫) →
      (∀ x, A (A x) = x) → (∀ x, A' (A' x) = x) → (∀ x, B (B x) = x) → (∀ x, B' (B' x) = x) →
      ⟪ψ, A (B ψ)⟫ + ⟪ψ, A (B' ψ)⟫ + ⟪ψ, A' (B ψ)⟫ - ⟪ψ, A' (B' ψ)⟫ ≤ 2 * Real.sqrt 2) :=
  ⟨no_registration_reads_the_phase,
   the_pair_state_is_not_two_waves,
   the_state_never_fits_in_space,
   duality_is_one_circle,
   a_turned_record_dims_the_fringe,
   spacelike_pairs_are_ordered_both_ways,
   both_collapse_orders_give_one_table,
   the_total_is_the_unsorted_count,
   fun L e₀ e₁ f₀ f₁ h₀ h₁ hind k => the_law_yields_no_single_outcome L e₀ e₁ f₀ f₁ h₀ h₁ hind k,
   one_quantum_registers_once,
   fun _ p I hp hsum t ht₀ ht₁ => a_classical_wave_fires_both_detectors p I hp hsum t ht₀ ht₁,
   ⟨the_entangled_pair_reaches_two_root_two, two_root_two_exceeds_two, no_setting_takes_the_pair_past_two_root_two⟩,
   the_average_source_is_where_no_registration_finds_the_mass,
   a_later_registration_sorts_complex_markers_and_moves_nothing,
   fun _ _ _ ψ hψ A A' B B' hA hA' hB hB' hA2 hA'2 hB2 hB'2 =>
     every_state_keeps_four_registrations_within_two_root_two ψ hψ A A' B B' hA hA' hB hB' hA2 hA'2 hB2 hB'2⟩

end QM

#print axioms QM.no_registration_reads_the_phase
#print axioms QM.the_pair_state_is_not_two_waves
#print axioms QM.a_twist_anywhere_is_no_pair_of_waves
#print axioms QM.the_state_never_fits_in_space
#print axioms QM.duality_is_one_circle
#print axioms QM.the_circle_holds_for_a_complex_overlap
#print axioms QM.no_registration_of_the_marker_beats_the_trace_norm
#print axioms QM.the_fringe_depth_is_the_overlap
#print axioms QM.a_turned_record_dims_the_fringe
#print axioms QM.spacelike_pairs_are_ordered_both_ways
#print axioms QM.both_collapse_orders_give_one_table
#print axioms QM.every_joint_table_has_both_collapse_orders
#print axioms QM.the_total_is_the_unsorted_count
#print axioms QM.the_erased_subsets_carry_opposite_fringes
#print axioms QM.a_later_registration_can_make_a_whole_fringe
#print axioms QM.the_law_yields_no_single_outcome
#print axioms QM.a_classical_wave_fires_both_detectors
#print axioms QM.the_entangled_pair_reaches_two_root_two
#print axioms QM.the_pair_registered_gives_the_joint_table
#print axioms QM.the_visibility_is_the_contrast_of_the_count
#print axioms QM.every_classical_wave_fires_both_detectors
#print axioms QM.no_setting_takes_the_pair_past_two_root_two
#print axioms QM.a_later_registration_sorts_complex_markers_and_moves_nothing
#print axioms QM.every_state_keeps_four_registrations_within_two_root_two
#print axioms QM.the_frequency_is_the_squared_cosine_of_the_angle
#print axioms QM.the_average_source_is_where_no_registration_finds_the_mass
#print axioms QM.quantum_mechanics_subsumed
