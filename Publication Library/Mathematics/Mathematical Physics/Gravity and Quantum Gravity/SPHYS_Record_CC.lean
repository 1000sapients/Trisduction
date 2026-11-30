/-
  SPHYS_Record_CC.lean · The record and the canonical pair.
  Lean 4.19.0 with Mathlib 4.19.0, and Lean 4.33.1 with Mathlib 0df444a3. No axiom declared, no open proof.

  RATIONALE. The file settles one question: can a reading of the record be a member of a canonical pair. A seat is any
  type `S`. A reading is a function on the seat with values in a ring whose multiplication commutes. The quantities are
  the linear maps of the readings, and a reading acts among them by multiplying. A canonical pair is a pair of quantities
  with commutator one.

  DESIGN. Part I: the quantity of a reading; readings commute; sums and products of readings are readings; a quantity that
  commutes with every reading is a reading. Part II: no reading is a member of a canonical pair, in either place, with a
  reading or with any other quantity; the same for a reading of the record, a function of the registered point.
  Part III: the other side. On the polynomials, where no single point is read, multiplication by the variable and the
  derivative are a canonical pair. So are a reading that rises at a fixed rate and the derivative over that rate. Part IV: the functions of a geometry. Commutation of the functions is not assumed. A
  metric that is symmetric and linear over the functions in its first place, with one field of square plus or minus
  one, forces the functions to commute; without the symmetry, or without such a field, they need not. Part V: where a
  field differentiates. The commutator of a field with a function is the function's derivative along the field, so a
  field that moves a function at unit rate is its canonical partner; and on the ring of all readings of a set of
  points, with constants unmoved, no field differentiates at all. Part VI: fields that are a module over the functions
  and act by the rule of the product. No metric enters. The commutator of two functions kills every derivative, so one
  coordinate forces the functions to commute, and in a ring with no divisors of zero functions that do not commute are
  not differentiated at all. Part II also holds the converse of its bar: a reading with a canonical partner on a space
  of states lives where no single point is read. Part VII: fields that are a module over the scalars only, the
  functions being any ring. A frame that resolves the fields by the metric makes the metric scalar, so the geometry
  commutes with every function and has no canonical partner among them; and a field keeps the functions that commute
  with all. Part VIII: rings with divisors of zero. Where one is a sum of functions times commutators, nothing is
  differentiated, and the two by two matrices are such a ring. Part IX: a source in two places. A reading never moves
  one point to another; a product of readings of the parts keeps a product; a reading of the joint record that does
  not factor entangles; a reading weighted by the state is not linear; and where every reading acts on the states, the
  reading of a point is a state and no reading has a partner. Part X: for a canonical pair with a ground state, the
  square of the amplitude returns the ground state once. Part XI: a sum over histories of two steps is the product of
  the steps. Part XII: a reading with invertible values is undone by a reading and loses no state, and a reading whose
  complex values have size one keeps the size of a state at every point.
  From edition 2.0.0, the postulate of gravity. Part XIII: no reading has a partner for any nonzero multiple of the
  identity; the quantities of a field read off a registered record commute; on every space of states, through any map
  that keeps sums and products, no two of them have a commutator that is a nonzero operator, a partner of one is no
  quantity of the field, and the field has no ladder. Part XIV: two bodies read from their registered sources give a
  product reading with no twist and phases that split; read configuration by configuration, as edition 1.0.0 read
  them, the phases of two split masses do not split; a source spread over a superposition sits where no registration
  finds the mass. Part XV: the criterion of a registration. Part XVI: the fingerprints of the source rule. Part XVII:
  its costs, bounded, and the momentum of the sources kept between registrations. Part XVIII: the capstone.

  RISK. Part II is stated for the space of ALL readings of the seat, where the reading of one registered point exists; the
  proof evaluates on that reading. On a space of readings that leaves it out, Part III shows a pair. The file does not say
  which space the states of a field of nature form, and it does not say that gravity is sourced by registered matter:
  that is the postulate of the paper, printed there. Parts XIII to XVIII take as given what the postulate gives, that
  every quantity of the field is a function of the registered record and that each body sources gravity from one
  registered point; Parts XIV to XVII carry theorems of the companion paper on quantum mechanics, proved again here so
  that the file stands alone. Part IV speaks of the functions of a geometry, the readings of its points. It
  does not speak of the readings of the states of a field, which Parts I to III treat. A geometry whose metric is
  symmetric only up to an adjoint is outside Part IV, and the first witness there shows that door is open. Part VI
  closes it for every geometry whose fields are a module over its functions, whatever its metric. A geometry whose
  fields are no module over its functions is the subject of Part VII: there the fields are a module over scalars that
  commute with every function, and a frame that resolves the fields by the metric makes the metric scalar. A geometry
  with no frame of fields, or with no fields, is outside the file.

  NON-NEGOTIABLES. No axiom is declared. No hypothesis states its conclusion. Every theorem is guarded below by the grade
  of its axioms.

  SUMMARY RULE. The sentences of this header are summaries. Each theorem states its own conditions, and where a summary
  and a statement differ the statement governs.
-/
import Mathlib.Algebra.Module.LinearMap.End
import Mathlib.Algebra.Polynomial.Derivative
import Mathlib.Algebra.Module.Pi
import Mathlib.Tactic.Ring
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.LinearCombination
import Mathlib.LinearAlgebra.Matrix.ToLin
import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.NormNum
import Mathlib.Algebra.Field.Basic
import Mathlib.Analysis.Complex.Basic

open Lean Elab Command in
/-- THE AXIOM GUARD. `#axiom_guard g n` fails the build unless every axiom the theorem `n` rests on is admitted by the
grade `g`: `none` admits no axiom, `nochoice` admits `propext` and `Quot.sound`, and `standard` admits those and
`Classical.choice`. An open proof rests on `sorryAx` and fails every grade. A guard that passes prints nothing, so the
build is silent. RATIONALE: a pinned `#print axioms` line names the exact set that one toolchain's library uses, and
the two toolchains this file compiles on, Lean 4.19.0 with Mathlib 4.19.0 and Lean 4.33.1 with Mathlib 0df444a3,
differ there; the grade is the claim, and it holds on both. -/
elab "#axiom_guard " g:ident n:ident : command => liftTermElabM do
  let c ← realizeGlobalConstNoOverloadWithInfo n
  let ok ← match g.getId.toString with
    | "none" => pure ([] : List Name)
    | "nochoice" => pure [``propext, ``Quot.sound]
    | "standard" => pure [``propext, ``Quot.sound, ``Classical.choice]
    | s => throwError "unknown grade {s}"
  for a in ← collectAxioms c do
    unless ok.contains a do
      throwError "{c} rests on the axiom {a}, beyond the grade {g.getId}"

namespace SPHYS.Record
variable {S L K : Type*} [CommRing K]

/-! ## Part I. The readings among the quantities. -/

/-- THE QUANTITY OF A READING. A reading `f` acts on the readings by multiplying, point by point. -/
def quantity (f : S → K) : Module.End K (S → K) where
  toFun φ := fun x => f x * φ x
  map_add' φ ψ := by funext x; simp [mul_add]
  map_smul' c φ := by funext x; simp [mul_left_comm]

/-- The quantity of a reading, at a point. -/
@[simp] theorem quantity_apply (f φ : S → K) (x : S) : quantity f φ x = f x * φ x := rfl

/-- READINGS COMMUTE. The quantities of two readings commute. -/
theorem readings_commute (f g : S → K) : quantity f * quantity g = quantity g * quantity f :=
  LinearMap.ext fun φ => funext fun x => by simp [Module.End.mul_apply, mul_left_comm]

/-- A PRODUCT OF READINGS IS A READING. -/
theorem a_product_of_readings_is_a_reading (f g : S → K) : quantity f * quantity g = quantity (f * g) :=
  LinearMap.ext fun φ => funext fun x => by simp [Module.End.mul_apply, mul_assoc]

/-- A SUM OF READINGS IS A READING. -/
theorem a_sum_of_readings_is_a_reading (f g : S → K) : quantity f + quantity g = quantity (f + g) :=
  LinearMap.ext fun φ => funext fun x => by simp [add_mul]

/-- THE READINGS ARE ALL THAT COMMUTES WITH THE READINGS. A quantity that commutes with the quantity of every reading
is the quantity of a reading: the one it gives the constant reading one. -/
theorem a_quantity_that_commutes_with_every_reading_is_a_reading (T : Module.End K (S → K))
    (h : ∀ f, T * quantity f = quantity f * T) : T = quantity (T fun _ => 1) :=
  LinearMap.ext fun φ => funext fun x => by
    have h1 := congrArg (fun A : Module.End K (S → K) => A (fun _ => 1) x) (h φ)
    simp only [Module.End.mul_apply, quantity_apply] at h1
    have h2 : quantity φ (fun _ => (1 : K)) = φ := funext fun y => by simp
    rw [h2] at h1; rw [h1]; simp [mul_comm]

/-! ## Part II. No reading is a member of a canonical pair. -/

/-- THE READING OF ONE POINT IS KEPT BY EVERY READING. The quantity of a reading `f` sends the reading of the single
point `x` to `f x` times itself. -/
theorem a_reading_keeps_the_reading_of_a_point [DecidableEq S] (f : S → K) (x : S) :
    quantity f (Pi.single x (1 : K) : S → K) = f x • (Pi.single x (1 : K) : S → K) := by
  funext y
  by_cases hy : y = x
  · subst hy; simp
  · simp [Pi.single_eq_of_ne hy]

/-- NO READING HAS A CANONICAL PARTNER. On a seat that is not empty, with values in which one is not zero, no linear map
of the readings has commutator one with the quantity of a reading. -/
theorem no_reading_has_a_canonical_partner [Nontrivial K] [Nonempty S] (f : S → K)
    (P : Module.End K (S → K)) : P * quantity f - quantity f * P ≠ 1 := by
  classical
  intro h
  obtain ⟨x⟩ := ‹Nonempty S›
  have h1 := congrArg (fun A : Module.End K (S → K) => A (Pi.single x (1 : K) : S → K) x) h
  simp only [LinearMap.sub_apply, Module.End.mul_apply, Module.End.one_apply, Pi.sub_apply, quantity_apply,
    a_reading_keeps_the_reading_of_a_point, map_smul, Pi.smul_apply, smul_eq_mul, sub_self, Pi.single_eq_same] at h1
  exact zero_ne_one h1

/-- NOR IN THE OTHER PLACE. Under the same conditions no linear map of the readings stands second to a reading in a
canonical pair. -/
theorem no_reading_is_first_in_a_canonical_pair [Nontrivial K] [Nonempty S] (f : S → K)
    (Q : Module.End K (S → K)) : quantity f * Q - Q * quantity f ≠ 1 := by
  classical
  intro h
  obtain ⟨x⟩ := ‹Nonempty S›
  have h1 := congrArg (fun A : Module.End K (S → K) => A (Pi.single x (1 : K) : S → K) x) h
  simp only [LinearMap.sub_apply, Module.End.mul_apply, Module.End.one_apply, Pi.sub_apply, quantity_apply,
    a_reading_keeps_the_reading_of_a_point, map_smul, Pi.smul_apply, smul_eq_mul, sub_self, Pi.single_eq_same] at h1
  exact zero_ne_one h1

/-- NO READING IS A MEMBER OF A CANONICAL PAIR. Both places at once. -/
theorem no_reading_is_a_member_of_a_canonical_pair [Nontrivial K] [Nonempty S] (f : S → K)
    (T : Module.End K (S → K)) : T * quantity f - quantity f * T ≠ 1 ∧ quantity f * T - T * quantity f ≠ 1 :=
  ⟨no_reading_has_a_canonical_partner f T, no_reading_is_first_in_a_canonical_pair f T⟩

/-- NO TWO READINGS ARE CANONICAL. -/
theorem no_two_readings_are_canonical [Nontrivial K] [Nonempty S] (f g : S → K) :
    quantity g * quantity f - quantity f * quantity g ≠ 1 := no_reading_has_a_canonical_partner f _

/-- NO READING OF THE RECORD IS A MEMBER OF A CANONICAL PAIR. Let `reg` send each state to its registered point and let
`g` be any function of the registered point. Then `g` after `reg` is a reading, and it is a member of no canonical
pair. -/
theorem no_reading_of_the_record_is_a_member_of_a_canonical_pair [Nontrivial K] [Nonempty S] (reg : S → L)
    (g : L → K) (T : Module.End K (S → K)) :
    T * quantity (g ∘ reg) - quantity (g ∘ reg) * T ≠ 1 ∧ quantity (g ∘ reg) * T - T * quantity (g ∘ reg) ≠ 1 :=
  no_reading_is_a_member_of_a_canonical_pair _ T

/-- IN A CANONICAL PAIR NEITHER MEMBER IS A READING. If two quantities have commutator one, neither is the quantity of
a reading. -/
theorem in_a_canonical_pair_neither_member_is_a_reading [Nontrivial K] [Nonempty S] (P Q : Module.End K (S → K))
    (h : P * Q - Q * P = 1) : (∀ f, Q ≠ quantity f) ∧ (∀ f, P ≠ quantity f) :=
  ⟨fun f hQ => no_reading_has_a_canonical_partner f P (hQ ▸ h),
   fun f hP => no_reading_is_first_in_a_canonical_pair f Q (hP ▸ h)⟩

/-- A READING WITH A CANONICAL PARTNER LIVES WHERE NO SINGLE POINT IS READ. Let `V` be any space of states, a subspace
of the readings that the reading `f` carries into itself, and let `P` be a linear map on `V` whose commutator with `f`
is the identity on `V`. Then `V` holds the reading of no single point. So a space of states that holds the reading of
one registered point gives no reading a canonical partner. -/
theorem a_reading_with_a_canonical_partner_lives_where_no_single_point_is_read [Nontrivial K] [DecidableEq S]
    (V : Submodule K (S → K)) (f : S → K) (hV : ∀ φ ∈ V, quantity f φ ∈ V) (P : V →ₗ[K] (S → K))
    (h : ∀ φ : V, P ⟨quantity f φ, hV φ φ.2⟩ - quantity f (P φ) = φ) (x : S) :
    (Pi.single x (1 : K) : S → K) ∉ V := by
  intro hx
  have he : (⟨quantity f (Pi.single x (1 : K)), hV _ hx⟩ : V) = f x • (⟨Pi.single x 1, hx⟩ : V) :=
    Subtype.ext (by simpa using a_reading_keeps_the_reading_of_a_point f x)
  have h1 := congrFun (h ⟨Pi.single x 1, hx⟩) x
  simp only [he, map_smul] at h1
  simp at h1

/-! ## Part III. The other side: where no single point is read. -/

open Polynomial in
/-- Multiplication by the variable, on the polynomials. -/
noncomputable def timesX : K[X] →ₗ[K] K[X] where
  toFun p := X * p
  map_add' p q := mul_add X p q
  map_smul' c p := by simp only [RingHom.id_apply, smul_eq_C_mul]; ring

open Polynomial in
/-- WHERE NO POINT IS READ, A READING HAS A PARTNER. On the polynomials the derivative and multiplication by the
variable have commutator one. The polynomials hold no reading of a single point. -/
theorem where_no_point_is_read_a_reading_has_a_partner :
    (derivative : K[X] →ₗ[K] K[X]) * timesX - timesX * derivative = 1 :=
  LinearMap.ext fun p => by simp [Module.End.mul_apply, timesX, derivative_mul]

open Polynomial in
/-- A READING THAT RISES AT A FIXED RATE HAS A PARTNER WHERE NO POINT IS READ. On the polynomials over a field, take the
reading that is the rate `c` times the variable, with `c` not zero: the potential of a uniform pull against the
height. The derivative divided by `c` has commutator one with it. On the polynomials the potential of a body has a
partner among the quantities of the body. -/
theorem where_no_point_is_read_a_potential_of_fixed_rate_has_a_partner {F : Type*} [Field F] (c : F) (hc : c ≠ 0) :
    (c⁻¹ • (derivative : F[X] →ₗ[F] F[X])) * (c • timesX) - (c • timesX) * (c⁻¹ • (derivative : F[X] →ₗ[F] F[X])) = 1 := by
  rw [smul_mul_smul_comm, smul_mul_smul_comm, inv_mul_cancel₀ hc, mul_inv_cancel₀ hc, one_smul, one_smul]
  exact where_no_point_is_read_a_reading_has_a_partner

/-! ## Part IV. The functions of a geometry commute. Commutation is not assumed: the ring is any ring. -/

section Geometry
variable {A M : Type*} [Ring A] [AddCommGroup M] [Module A M]

/-- A SYMMETRIC METRIC SLIDES TWO FUNCTIONS PAST EACH OTHER. Let `g` be symmetric and linear over the functions in its
first place. Then for any two functions and any two fields, the two products of the functions give the same multiple
of the metric. -/
theorem a_symmetric_metric_slides_two_functions_past_each_other (g : M → M → A)
    (g_symm : ∀ X Y, g X Y = g Y X) (g_smul : ∀ (f : A) (X Z : M), g (f • X) Z = f * g X Z)
    (f h : A) (X Z : M) : (f * h) * g X Z = (h * f) * g X Z := by
  have a : g (f • X) (h • Z) = f * (h * g X Z) := by rw [g_smul, g_symm X (h • Z), g_smul, g_symm Z X]
  have b : g (f • X) (h • Z) = h * (f * g X Z) := by rw [g_symm (f • X) (h • Z), g_smul, g_symm Z (f • X), g_smul]
  rw [mul_assoc, mul_assoc, ← a, ← b]

/-- A SYMMETRIC METRIC WITH A FIELD OF UNIT SQUARE FORCES THE FUNCTIONS TO COMMUTE. Let `g` be symmetric and linear
over the functions in its first place, and let one field have square one or minus one, as each field of a frame has.
Then any two functions commute. -/
theorem a_symmetric_metric_with_a_field_of_unit_square_forces_the_functions_to_commute (g : M → M → A)
    (g_symm : ∀ X Y, g X Y = g Y X) (g_smul : ∀ (f : A) (X Z : M), g (f • X) Z = f * g X Z)
    (e : M) (he : g e e = 1 ∨ g e e = -1) (f h : A) : f * h = h * f := by
  have k := a_symmetric_metric_slides_two_functions_past_each_other g g_symm g_smul f h e e
  rcases he with he | he <;> rw [he] at k
  · simpa using k
  · simpa using k

/-- NO TWO FUNCTIONS OF SUCH A GEOMETRY ARE CANONICAL. Under the same conditions, where one is not zero, no two
functions have commutator one. The components of the metric and of every curvature are among the functions. -/
theorem no_two_functions_of_a_geometry_are_canonical [Nontrivial A] (g : M → M → A)
    (g_symm : ∀ X Y, g X Y = g Y X) (g_smul : ∀ (f : A) (X Z : M), g (f • X) Z = f * g X Z)
    (e : M) (he : g e e = 1 ∨ g e e = -1) (a b : A) : a * b - b * a ≠ 1 := by
  intro k
  rw [a_symmetric_metric_with_a_field_of_unit_square_forces_the_functions_to_commute g g_symm g_smul e he a b,
    sub_self] at k
  exact zero_ne_one k

end Geometry

/-- WITHOUT THE SYMMETRY THE FUNCTIONS NEED NOT COMMUTE. On the two by two matrices, the product is linear over the
matrices in its first place and gives one on the unit field, and two matrices do not commute. A geometry whose
functions do not commute must give up the symmetry of its metric. -/
theorem without_the_symmetry_the_functions_need_not_commute :
    ∃ g : Matrix (Fin 2) (Fin 2) ℚ → Matrix (Fin 2) (Fin 2) ℚ → Matrix (Fin 2) (Fin 2) ℚ,
      (∀ f X Z, g (f • X) Z = f * g X Z) ∧ g 1 1 = 1 ∧ ∃ a b : Matrix (Fin 2) (Fin 2) ℚ, a * b ≠ b * a := by
  refine ⟨fun X Z => X * Z, fun f X Z => by simp [mul_assoc], by simp, !![0, 1; 0, 0], !![0, 0; 1, 0], fun h => ?_⟩
  have e := congrFun (congrFun h 0) 0
  simp [Matrix.mul_apply, Fin.sum_univ_two] at e

/-- WITHOUT A FIELD OF UNIT SQUARE THE FUNCTIONS NEED NOT COMMUTE. The zero form is symmetric and linear over any
ring. -/
theorem without_a_field_of_unit_square_the_functions_need_not_commute :
    ∃ g : Matrix (Fin 2) (Fin 2) ℚ → Matrix (Fin 2) (Fin 2) ℚ → Matrix (Fin 2) (Fin 2) ℚ,
      (∀ X Y, g X Y = g Y X) ∧ (∀ f X Z, g (f • X) Z = f * g X Z)
        ∧ ∃ a b : Matrix (Fin 2) (Fin 2) ℚ, a * b ≠ b * a := by
  refine ⟨fun _ _ => 0, fun _ _ => rfl, fun f X Z => by simp, !![0, 1; 0, 0], !![0, 0; 1, 0], fun h => ?_⟩
  have e := congrFun (congrFun h 0) 0
  simp [Matrix.mul_apply, Fin.sum_univ_two] at e

/-! ## Part VI. Fields that are a module over the functions. No metric enters, and commutation is not assumed. -/

section Fields
variable {A M : Type*} [Ring A] [AddCommGroup M] [Module A M]

/-- THE COMMUTATOR OF TWO FUNCTIONS KILLS EVERY DERIVATIVE. Let the fields be a module over the functions and act on
them by the rule of the product, with a function times a field acting as the function times the action. Then the
commutator of any two functions, times any derivative of any function, is zero. -/
theorem the_commutator_of_two_functions_kills_every_derivative (act : M → A → A)
    (act_mul : ∀ (X : M) (f h : A), act X (f * h) = act X f * h + f * act X h)
    (smul_act : ∀ (f : A) (X : M) (h : A), act (f • X) h = f * act X h) (f a b : A) (X : M) :
    (f * a - a * f) * act X b = 0 := by
  have h1 := act_mul (f • X) a b
  rw [smul_act, smul_act, smul_act, act_mul, mul_add, mul_assoc] at h1
  have h2 : f * (a * act X b) = a * (f * act X b) := add_left_cancel h1
  rw [sub_mul, mul_assoc, mul_assoc, h2, sub_self]

/-- ONE DERIVATIVE THAT IS NOT A DIVISOR OF ZERO FORCES THE FUNCTIONS TO COMMUTE. Under the same conditions, if some
field moves some function to a value that no function but zero multiplies to zero, any two functions commute. -/
theorem one_derivative_that_divides_no_zero_forces_the_functions_to_commute (act : M → A → A)
    (act_mul : ∀ (X : M) (f h : A), act X (f * h) = act X f * h + f * act X h)
    (smul_act : ∀ (f : A) (X : M) (h : A), act (f • X) h = f * act X h) (X : M) (b : A)
    (hb : ∀ c : A, c * act X b = 0 → c = 0) (f a : A) : f * a = a * f :=
  sub_eq_zero.mp (hb _ (the_commutator_of_two_functions_kills_every_derivative act act_mul smul_act f a b X))

/-- A COORDINATE FORCES THE FUNCTIONS TO COMMUTE. If some field moves some function at unit rate, any two functions
commute. -/
theorem a_coordinate_forces_the_functions_to_commute (act : M → A → A)
    (act_mul : ∀ (X : M) (f h : A), act X (f * h) = act X f * h + f * act X h)
    (smul_act : ∀ (f : A) (X : M) (h : A), act (f • X) h = f * act X h) (X : M) (b : A)
    (hb : act X b = 1) (f a : A) : f * a = a * f :=
  one_derivative_that_divides_no_zero_forces_the_functions_to_commute act act_mul smul_act X b
    (fun c hc => by rw [hb, mul_one] at hc; exact hc) f a

/-- FUNCTIONS THAT DO NOT COMMUTE ARE NOT DIFFERENTIATED. In a ring with no divisors of zero, if two functions do not
commute, every field sends every function to zero. -/
theorem functions_that_do_not_commute_are_not_differentiated [NoZeroDivisors A] (act : M → A → A)
    (act_mul : ∀ (X : M) (f h : A), act X (f * h) = act X f * h + f * act X h)
    (smul_act : ∀ (f : A) (X : M) (h : A), act (f • X) h = f * act X h) (f a : A) (hfa : f * a ≠ a * f)
    (X : M) (b : A) : act X b = 0 :=
  (mul_eq_zero.mp (the_commutator_of_two_functions_kills_every_derivative act act_mul smul_act f a b X)).resolve_left
    (sub_ne_zero.mpr hfa)

end Fields

/-- WHERE NOTHING IS DIFFERENTIATED THE FUNCTIONS NEED NOT COMMUTE. The zero action obeys both rules on the two by
two matrices, and two matrices do not commute. -/
theorem where_nothing_is_differentiated_the_functions_need_not_commute :
    ∃ act : Matrix (Fin 2) (Fin 2) ℚ → Matrix (Fin 2) (Fin 2) ℚ → Matrix (Fin 2) (Fin 2) ℚ,
      (∀ X f h, act X (f * h) = act X f * h + f * act X h) ∧ (∀ f X h, act (f • X) h = f * act X h)
        ∧ ∃ a b : Matrix (Fin 2) (Fin 2) ℚ, a * b ≠ b * a := by
  refine ⟨fun _ _ => 0, fun X f h => by simp, fun f X h => by simp, !![0, 1; 0, 0], !![0, 0; 1, 0], fun h => ?_⟩
  have e := congrFun (congrFun h 0) 0
  simp [Matrix.mul_apply, Fin.sum_univ_two] at e

/-! ## Part VII. Fields that are a module over the scalars only. The functions are any ring; the scalars commute with
all of them. -/

section Scalars
variable {C A M ι : Type*} [CommRing C] [Ring A] [Algebra C A] [AddCommGroup M] [Module C M] [Fintype ι]

/-- THE METRIC OF A GEOMETRY WITH A FRAME IS SCALAR. Let the functions be any ring, and let the fields be a module over
scalars that commute with every function. Let the metric be symmetric and linear over the scalars, and let a frame
resolve every field with the metric's components as coefficients, as the frame of the paper does: the component of `X`
along `e i` is the scalar `γ i X`, and `X` is the sum of `s i * γ i X` times `e i`. Then the metric of any two fields
is a scalar, and the formula gives it. -/
theorem the_metric_of_a_geometry_with_a_frame_is_scalar (g : M →ₗ[C] M →ₗ[C] A) (g_symm : ∀ X Y, g X Y = g Y X)
    (e : ι → M) (s : ι → C) (γ : ι → M → C) (comp : ∀ X i, g X (e i) = algebraMap C A (γ i X))
    (complete : ∀ X : M, X = ∑ i, (s i * γ i X) • e i) (X Y : M) :
    g X Y = algebraMap C A (∑ i, s i * γ i X * γ i Y) := by
  have h : g X Y = ∑ i, (s i * γ i X) • g (e i) Y := by
    conv_lhs => rw [complete X]
    simp only [map_sum, LinearMap.sum_apply, map_smul, LinearMap.smul_apply]
  rw [h, map_sum]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [g_symm (e i) Y, comp, Algebra.smul_def, ← map_mul]

/-- SO THE GEOMETRY COMMUTES WITH EVERY FUNCTION. Under the same conditions the metric of any two fields commutes with
every function, whether or not the functions commute with one another. -/
theorem the_metric_of_a_geometry_with_a_frame_commutes_with_every_function (g : M →ₗ[C] M →ₗ[C] A)
    (g_symm : ∀ X Y, g X Y = g Y X) (e : ι → M) (s : ι → C) (γ : ι → M → C)
    (comp : ∀ X i, g X (e i) = algebraMap C A (γ i X)) (complete : ∀ X : M, X = ∑ i, (s i * γ i X) • e i)
    (X Y : M) (a : A) : g X Y * a = a * g X Y := by
  rw [the_metric_of_a_geometry_with_a_frame_is_scalar g g_symm e s γ comp complete X Y]
  exact Algebra.commutes _ a

/-- AND NO COMPONENT OF IT HAS A CANONICAL PARTNER AMONG THE FUNCTIONS. Under the same conditions, where one is not
zero, no function has commutator one with the metric of two fields, in either place. -/
theorem no_function_is_canonical_with_the_metric_of_a_geometry_with_a_frame [Nontrivial A]
    (g : M →ₗ[C] M →ₗ[C] A) (g_symm : ∀ X Y, g X Y = g Y X) (e : ι → M) (s : ι → C) (γ : ι → M → C)
    (comp : ∀ X i, g X (e i) = algebraMap C A (γ i X)) (complete : ∀ X : M, X = ∑ i, (s i * γ i X) • e i)
    (X Y : M) (a : A) : a * g X Y - g X Y * a ≠ 1 ∧ g X Y * a - a * g X Y ≠ 1 := by
  have k := the_metric_of_a_geometry_with_a_frame_commutes_with_every_function g g_symm e s γ comp complete X Y a
  constructor
  · intro h; rw [k, sub_self] at h; exact zero_ne_one h
  · intro h; rw [k, sub_self] at h; exact zero_ne_one h

end Scalars

/-- A FIELD SENDS A FUNCTION THAT COMMUTES WITH ALL TO A FUNCTION THAT COMMUTES WITH ALL. Let `D` obey the rule of the
product on any ring. If `z` commutes with every function, so does `D z`. So the functions that commute with all are a
geometry of their own under the same fields. -/
theorem a_field_keeps_the_functions_that_commute_with_all {B : Type*} [Ring B] (D : B → B)
    (leib : ∀ f h, D (f * h) = D f * h + f * D h) (z : B) (hz : ∀ a, z * a = a * z) (a : B) :
    D z * a = a * D z := by
  have h1 := leib z a
  have h2 := leib a z
  rw [hz a, h2, hz (D a), add_comm (D z * a)] at h1
  exact (add_left_cancel h1).symm

/-! ## Part VIII. Where the commutators reach one. Rings with divisors of zero. -/

section Reach
variable {A M : Type*} [Ring A] [AddCommGroup M] [Module A M]

/-- WHERE THE COMMUTATORS REACH ONE NOTHING IS DIFFERENTIATED. Let the fields be a module over the functions and act by
the rule of the product, as in Part VI. If one is a sum of functions times commutators of functions, every field sends
every function to zero. No condition on divisors of zero is asked. -/
theorem where_the_commutators_reach_one_nothing_is_differentiated (act : M → A → A)
    (act_mul : ∀ (X : M) (f h : A), act X (f * h) = act X f * h + f * act X h)
    (smul_act : ∀ (f : A) (X : M) (h : A), act (f • X) h = f * act X h) {κ : Type*} (s : Finset κ)
    (c f a : κ → A) (h : ∑ k ∈ s, c k * (f k * a k - a k * f k) = 1) (X : M) (b : A) : act X b = 0 := by
  have z : (∑ k ∈ s, c k * (f k * a k - a k * f k)) * act X b = 0 := by
    rw [Finset.sum_mul]
    refine Finset.sum_eq_zero fun k _ => ?_
    rw [mul_assoc, the_commutator_of_two_functions_kills_every_derivative act act_mul smul_act, mul_zero]
  rwa [h, one_mul] at z

end Reach

/-- IN THE TWO BY TWO MATRICES THE COMMUTATORS REACH ONE. Over any ring of values that commutes, one is a matrix times
a commutator of two matrices. So by the theorem above, functions with values in the two by two matrices are
differentiated by no field that is a module over them. -/
theorem in_the_two_by_two_matrices_the_commutators_reach_one {R : Type*} [CommRing R] :
    ∃ c f a : Matrix (Fin 2) (Fin 2) R, c * (f * a - a * f) = 1 := by
  refine ⟨Matrix.of ![![1, 0], ![0, -1]], Matrix.of ![![0, 1], ![0, 0]], Matrix.of ![![0, 0], ![1, 0]], ?_⟩
  ext i j
  fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two]

/-! ## Part IX. A source in two places: what a reading does to a state that is no single point. -/

/-- A READING NEVER MOVES ONE POINT TO ANOTHER. The quantity of a reading, applied to the reading of the point `x`, is
zero at every other point. -/
theorem a_reading_never_moves_one_point_to_another [DecidableEq S] (f : S → K) (x y : S) (h : y ≠ x) :
    quantity f (Pi.single x (1 : K) : S → K) y = 0 := by
  simp [Pi.single_eq_of_ne h]

/-- A PRODUCT OF READINGS OF THE PARTS KEEPS A PRODUCT. On a seat of two parts, a reading that is a product of a
reading of each part sends a product of states to a product of states. -/
theorem a_product_of_readings_of_the_parts_keeps_a_product {T : Type*} (a φ : S → K) (b χ : T → K) :
    quantity (fun p : S × T => a p.1 * b p.2) (fun p => φ p.1 * χ p.2)
      = fun p => (a p.1 * φ p.1) * (b p.2 * χ p.2) := by
  funext p; simp only [quantity_apply]; ring

/-- A READING OF THE JOINT RECORD THAT DOES NOT FACTOR ENTANGLES. On two parts of two points each, let `u` be a reading
of the pair with `u(0,0) u(1,1)` different from `u(0,1) u(1,0)`. Applied to the product state that is one everywhere,
it gives a state that is the product of no two states of the parts. -/
theorem a_reading_of_the_joint_record_that_does_not_factor_entangles (u : Bool × Bool → K)
    (h : u (false, false) * u (true, true) ≠ u (false, true) * u (true, false)) :
    ¬ ∃ a b : Bool → K, ∀ x y, quantity u (fun _ => 1) (x, y) = a x * b y := by
  rintro ⟨a, b, hab⟩
  simp only [quantity_apply, mul_one] at hab
  apply h
  rw [hab false false, hab true true, hab false true, hab true false]; ring

/-- A READING WEIGHTED BY THE STATE IS NOT LINEAR. A map that multiplies a state by its own value is no linear map of
the states: it fails on a sum. So a geometry read off the mean of a state is no quantity. -/
theorem a_reading_weighted_by_the_state_is_not_linear :
    ¬ ∀ ψ χ : Unit → ℤ, (fun y => (ψ + χ) () * (ψ + χ) y) = (fun y => ψ () * ψ y) + fun y => χ () * χ y := by
  intro h
  have e := congrFun (h (fun _ => 1) (fun _ => 1)) ()
  norm_num at e

section EveryReading
variable {F : Type*} [Field F]

/-- WHERE EVERY READING ACTS, THE READING OF A POINT IS A STATE. Let `V` be a space of states that every reading
carries into itself, with values in a field. If some state is not zero at the point `x`, the reading of `x` is a
state. -/
theorem where_every_reading_acts_the_reading_of_a_point_is_a_state [DecidableEq S] (V : Submodule F (S → F))
    (hV : ∀ (h : S → F), ∀ φ ∈ V, quantity h φ ∈ V) (ψ : S → F) (hψ : ψ ∈ V) (x : S) (hx : ψ x ≠ 0) :
    (Pi.single x (1 : F) : S → F) ∈ V := by
  have k := hV (Pi.single x (ψ x)⁻¹) ψ hψ
  have e : quantity (Pi.single x (ψ x)⁻¹) ψ = (Pi.single x (1 : F) : S → F) := by
    funext y
    by_cases hy : y = x
    · subst hy; simp [hx]
    · simp [Pi.single_eq_of_ne hy]
  rwa [e] at k

/-- WHERE EVERY READING ACTS NO READING HAS A PARTNER. Let `V` be a space of states that every reading carries into
itself and that holds a state that is not zero. Then no linear map on `V` has commutator one with any reading. So a
canonical pair with a reading in it asks for a reading of the record that cannot be applied to a state. -/
theorem where_every_reading_acts_no_reading_has_a_partner [DecidableEq S] (V : Submodule F (S → F))
    (hV : ∀ (h : S → F), ∀ φ ∈ V, quantity h φ ∈ V) (ψ : S → F) (hψ : ψ ∈ V) (x : S) (hx : ψ x ≠ 0)
    (f : S → F) (P : V →ₗ[F] (S → F)) :
    ¬ ∀ φ : V, P ⟨quantity f φ, hV f φ φ.2⟩ - quantity f (P φ) = φ := fun h =>
  a_reading_with_a_canonical_partner_lives_where_no_single_point_is_read V f (hV f) P h x
    (where_every_reading_acts_the_reading_of_a_point_is_a_state V hV ψ hψ x hx)

end EveryReading

/-! ## Part X. The ground state and the amplitude. -/

section Amplitude
variable {W : Type*} [AddCommGroup W] [Module K W]

/-- THE AMPLITUDE ON THE GROUND STATE IS ONE QUANTUM. For any two quantities `P`, `Q` and a state `v` with `P v = 0`,
the sum `P + Q` sends `v` to `Q v`. -/
theorem the_amplitude_on_the_ground_state_is_one_quantum (P Q : Module.End K W) (v : W) (hv : P v = 0) :
    (P + Q) v = Q v := by
  simp [hv]

/-- THE AMPLITUDE SQUARED ON THE GROUND STATE. For a canonical pair `P`, `Q` and a ground state `v`, `P v = 0`, the
square of the amplitude `P + Q` sends `v` to `v` plus two quanta: the ground state comes back once. That one is the
fluctuation of the ground state. -/
theorem the_amplitude_squared_on_the_ground_state (P Q : Module.End K W) (h : P * Q - Q * P = 1) (v : W)
    (hv : P v = 0) : ((P + Q) * (P + Q)) v = v + Q (Q v) := by
  have h1 : P (Q v) = v := by
    have e := congrArg (fun T : Module.End K W => T v) h
    simpa [Module.End.mul_apply, hv] using e
  simp [Module.End.mul_apply, hv, h1]

end Amplitude

/-! ## Part XI. The sum over histories. -/

/-- A SUM OVER HISTORIES OF TWO STEPS IS THE PRODUCT OF THE STEPS. On a finite seat, the amplitude to go from `x` to
`z` in two steps, summed over every point between, is the entry of the product of the two steps. A sum over histories
is a power of a quantity and adds no quantity to the ring. -/
theorem a_sum_over_histories_of_two_steps_is_the_product_of_the_steps {n : Type*} [Fintype n]
    (T U : Matrix n n K) (x z : n) : (T * U) x z = ∑ y, T x y * U y z := Matrix.mul_apply

/-! ## Part XII. A reading loses nothing: no noise and no collapse. -/

/-- A READING WITH INVERTIBLE VALUES IS UNDONE BY A READING. If `f x * g x = 1` at every point, the quantities of `f` and
`g` undo each other on both sides. -/
theorem a_reading_with_invertible_values_is_undone_by_a_reading (f g : S → K) (h : ∀ x, f x * g x = 1) :
    quantity g * quantity f = 1 ∧ quantity f * quantity g = 1 := by
  constructor
  · refine LinearMap.ext fun φ => funext fun x => ?_
    simp only [Module.End.mul_apply, quantity_apply, Module.End.one_apply]
    rw [← mul_assoc, mul_comm (g x), h, one_mul]
  · refine LinearMap.ext fun φ => funext fun x => ?_
    simp only [Module.End.mul_apply, quantity_apply, Module.End.one_apply]
    rw [← mul_assoc, h, one_mul]

/-- A READING WITH INVERTIBLE VALUES LOSES NO STATE. Under the same condition two states that the reading sends to one
state are one state. -/
theorem a_reading_with_invertible_values_loses_no_state (f g : S → K) (h : ∀ x, f x * g x = 1) (φ χ : S → K)
    (e : quantity f φ = quantity f χ) : φ = χ := by
  have k := (a_reading_with_invertible_values_is_undone_by_a_reading f g h).1
  have a := congrArg (quantity g) e
  have b : ∀ ψ : S → K, quantity g (quantity f ψ) = ψ := fun ψ => by
    have := congrArg (fun T : Module.End K (S → K) => T ψ) k
    simpa [Module.End.mul_apply] using this
  rwa [b, b] at a

/-- A PHASE KEEPS THE WEIGHT OF EVERY CONFIGURATION. With complex values, a reading whose value has size one at every
point leaves the size of a state unchanged at every point. Nothing is moved from one configuration to another and
nothing is lost: a reading of this kind is no source of noise and no collapse. -/
theorem a_phase_keeps_the_weight_of_every_configuration (f φ : S → ℂ) (h : ∀ x, ‖f x‖ = 1) (x : S) :
    ‖quantity f φ x‖ = ‖φ x‖ := by
  rw [quantity_apply, norm_mul, h, one_mul]

/-! ## Part V. Where a field differentiates. -/

/-- THE COMMUTATOR OF A FIELD AND A FUNCTION IS THE DERIVATIVE. Let `D` obey the rule of the product on a ring whose
multiplication commutes. Then `D` after multiplying by `f`, less multiplying by `f` after `D`, is multiplying by
`D f`. -/
theorem the_commutator_of_a_field_and_a_function_is_the_derivative {B : Type*} [CommRing B] (D : B → B)
    (leib : ∀ f h, D (f * h) = D f * h + f * D h) (f h : B) : D (f * h) - f * D h = D f * h := by
  rw [leib]; ring

/-- A FIELD THAT MOVES A FUNCTION AT UNIT RATE IS ITS CANONICAL PARTNER. If `D f = 1`, the commutator of `D` and
multiplying by `f` is the identity. -/
theorem a_field_that_moves_a_function_at_unit_rate_is_its_canonical_partner {B : Type*} [CommRing B] (D : B → B)
    (leib : ∀ f h, D (f * h) = D f * h + f * D h) (f : B) (hf : D f = 1) (h : B) :
    D (f * h) - f * D h = h := by
  rw [the_commutator_of_a_field_and_a_function_is_the_derivative D leib, hf, one_mul]

/-- WHERE SINGLE POINTS ARE READ NO FIELD DIFFERENTIATES. On the ring of all readings of a set of points, a map that
obeys the rule of the product and sends every constant to zero sends every reading to zero. -/
theorem where_single_points_are_read_no_field_differentiates (D : (S → K) → (S → K))
    (leib : ∀ f h, D (f * h) = D f * h + f * D h) (const : ∀ c : K, D (fun _ => c) = 0) (f : S → K) :
    D f = 0 := by
  classical
  funext x
  have ee : (Pi.single x (1 : K) : S → K) * Pi.single x 1 = Pi.single x 1 := by
    funext y
    by_cases hy : y = x
    · subst hy; simp
    · simp [Pi.single_eq_of_ne hy]
  have h1 := congrFun (leib (Pi.single x (1 : K)) (Pi.single x 1)) x
  rw [ee] at h1
  simp only [Pi.add_apply, Pi.mul_apply, Pi.single_eq_same, mul_one, one_mul] at h1
  have de : D (Pi.single x (1 : K)) x = 0 := by
    have := sub_eq_zero.mpr h1.symm; simpa using this
  have fe : f * Pi.single x (1 : K) = (fun _ => f x) * Pi.single x (1 : K) := by
    funext y
    by_cases hy : y = x
    · subst hy; simp
    · simp [Pi.single_eq_of_ne hy]
  have h2 := congrFun (leib f (Pi.single x (1 : K))) x
  have h3 := congrFun (leib (fun _ => f x) (Pi.single x (1 : K))) x
  rw [fe, h3] at h2
  simp only [Pi.add_apply, Pi.mul_apply, Pi.single_eq_same, mul_one, const, de, mul_zero, add_zero,
    Pi.zero_apply, zero_mul] at h2
  simpa using h2.symm

end SPHYS.Record

namespace SPHYS.Record

/-! ## Part XIII. The postulate of gravity: the field of the record holds no commutator, on any space of states. -/

/-
  RATIONALE. Edition 1 barred a canonical partner from a reading of the record among ALL the linear maps of the states,
    and so needed that every reading acts on every state, which fails on the square-integrable functions of a
    continuous coordinate. Canonical quantization of a field asks for less and for something else: a canonical pair
    among the field's own quantities, the field and its conjugate. Under the postulate of gravity every quantity of the
    field is a function of the registered record, the source points and their registered motions, so the quantities
    of the field are a commutative ring, and a map into the operators of any space of states that keeps sums and
    products sends them to operators that commute. No condition on the space of states enters.
  DESIGN. The record is any type `Rec`; the quantities of the field are the functions `Rec → A`, `A` a commutative
    ring; a space of states is represented by any ring `E` of its operators and any ring map `ρ` into it.
  RISK. That every quantity of the field is a function of the record is the postulate's content, read in the text; the
    theorems prove what follows once it is granted. A partner that is not a quantity of the field, the momentum of a
    test body on the square-integrable functions of its coordinate, is not barred, and Part III shows one.
-/

/-- NO READING HAS A PARTNER AT ANY NONZERO CONSTANT. Part II bars commutator one; canonical quantization asks for
`iħ` times the identity. On a seat that is not empty, with values in any commutative ring, no linear map of the
readings has commutator `c • 1`, `c ≠ 0`, with a reading, in either order. -/
theorem no_reading_has_a_partner_at_any_nonzero_constant {S K : Type*} [CommRing K] [Nonempty S] (f : S → K)
    (P : Module.End K (S → K)) (c : K) (hc : c ≠ 0) :
    P * quantity f - quantity f * P ≠ c • 1 ∧ quantity f * P - P * quantity f ≠ c • 1 := by
  classical
  obtain ⟨x⟩ := ‹Nonempty S›
  constructor
  · intro h
    have h1 := congrArg (fun T : Module.End K (S → K) => T (Pi.single x (1 : K) : S → K) x) h
    simp only [LinearMap.sub_apply, Module.End.mul_apply, LinearMap.smul_apply, Module.End.one_apply,
      Pi.sub_apply, quantity_apply, a_reading_keeps_the_reading_of_a_point, map_smul, Pi.smul_apply, smul_eq_mul,
      sub_self, Pi.single_eq_same, mul_one] at h1
    exact hc h1.symm
  · intro h
    have h1 := congrArg (fun T : Module.End K (S → K) => T (Pi.single x (1 : K) : S → K) x) h
    simp only [LinearMap.sub_apply, Module.End.mul_apply, LinearMap.smul_apply, Module.End.one_apply,
      Pi.sub_apply, quantity_apply, a_reading_keeps_the_reading_of_a_point, map_smul, Pi.smul_apply, smul_eq_mul,
      sub_self, Pi.single_eq_same, mul_one] at h1
    exact hc h1.symm

section FieldOfTheRecord
variable {Rec A E : Type*} [CommRing A] [Ring E]

/-- THE QUANTITIES OF A FIELD READ OFF THE RECORD COMMUTE. Under the postulate of gravity each quantity of the field,
its value at a point, its rate there and every curvature computed from them, is a function of the registered record
`Rec`, with values in a commutative ring `A`. Any two of them commute. -/
theorem the_quantities_of_a_field_read_off_the_record_commute (F G : Rec → A) : F * G = G * F := mul_comm F G

/-- NO TWO QUANTITIES OF THE FIELD ARE CANONICAL. On a record that is not empty, no two quantities of the field have
for commutator the constant `c`, for any `c ≠ 0`. -/
theorem no_two_quantities_of_the_field_are_canonical [Nonempty Rec] (F G : Rec → A) (c : A) (hc : c ≠ 0) :
    F * G - G * F ≠ fun _ => c := by
  intro h
  obtain ⟨r⟩ := ‹Nonempty Rec›
  have e := congrFun h r
  simp only [Pi.sub_apply, Pi.mul_apply] at e
  rw [mul_comm, sub_self] at e
  exact hc e.symm

/-- ON EVERY SPACE OF STATES THE FIELD OF THE RECORD HOLDS NO COMMUTATOR. Let the quantities of the field act on any
space of states, finite or not, the square-integrable functions of a continuous coordinate among them, through any map
`ρ` into the operators `E` of that space that keeps sums and products. Then no two of them have for commutator any
operator `c ≠ 0`, `iħ` times the identity among them. No single point need be read: the bar is on the field's own
quantities, not on every operator of the states. -/
theorem on_every_space_of_states_the_field_of_the_record_holds_no_commutator (ρ : (Rec → A) →+* E)
    (F G : Rec → A) (c : E) (hc : c ≠ 0) : ρ F * ρ G - ρ G * ρ F ≠ c := by
  rw [← map_mul, ← map_mul, mul_comm F G, sub_self]
  exact fun h => hc h.symm

/-- THE CANONICAL PARTNER OF A QUANTITY OF THE FIELD IS NO QUANTITY OF THE FIELD. If an operator `Q` of the states has
commutator `c ≠ 0` with a quantity of the field, in either order, then `Q` is the image of no quantity of the field.
The partner the textbooks give the potential of gravity, the momentum of a test body, is a quantity of matter. -/
theorem a_canonical_partner_of_the_field_is_no_quantity_of_the_field (ρ : (Rec → A) →+* E) (F : Rec → A) (Q c : E)
    (hc : c ≠ 0) (h : Q * ρ F - ρ F * Q = c ∨ ρ F * Q - Q * ρ F = c) : ∀ G : Rec → A, Q ≠ ρ G := by
  rintro G rfl
  rcases h with h | h
  · exact on_every_space_of_states_the_field_of_the_record_holds_no_commutator ρ G F c hc h
  · exact on_every_space_of_states_the_field_of_the_record_holds_no_commutator ρ F G c hc h

/-- THE FIELD OF THE RECORD HAS NO LADDER. A free field has quanta when steps that raise and lower a count are a
canonical pair (Section 20.8 of the paper). On any space of states that is not zero, no two quantities of the field are
such steps. So the gravitational wave, whose amplitude and steps would be quantities of the field, has no quanta. -/
theorem the_field_of_the_record_has_no_ladder [Nontrivial E] (ρ : (Rec → A) →+* E) (F G : Rec → A) :
    ρ F * ρ G - ρ G * ρ F ≠ 1 :=
  on_every_space_of_states_the_field_of_the_record_holds_no_commutator ρ F G 1 one_ne_zero

end FieldOfTheRecord

/-! ## Part XIV. Under the postulate two bodies stay a product; read configuration by configuration they would not. -/

/-- THE REGISTERED SOURCES GIVE A PRODUCT READING. Under the postulate body one's configurations sit at the places
`x₁ i` and body two's at `x₂ j`, and each body sources gravity from one registered point, `s₁` and `s₂`. The reading of
the pair takes, at each pair of configurations, body one's value from body two's source point and body two's from body
one's: `φ (x₁ i) s₂ * φ (x₂ j) s₁`. It is a product of a reading of each body, so it sends a product of states to a
product of states. -/
theorem the_registered_sources_give_a_product_reading {S T E K : Type*} [CommRing K] (x₁ : S → E) (x₂ : T → E)
    (s₁ s₂ : E) (φ : E → E → K) (ψ : S → K) (χ : T → K) :
    quantity (fun p : S × T => φ (x₁ p.1) s₂ * φ (x₂ p.2) s₁) (fun p => ψ p.1 * χ p.2)
      = fun p => (φ (x₁ p.1) s₂ * ψ p.1) * (φ (x₂ p.2) s₁ * χ p.2) :=
  a_product_of_readings_of_the_parts_keeps_a_product (fun i => φ (x₁ i) s₂) ψ (fun j => φ (x₂ j) s₁) χ

/-- THE REGISTERED SOURCES ENTANGLE NOTHING. On two configurations of each body, the reading of the pair under the
postulate has no twist: `u(0,0) u(1,1) − u(0,1) u(1,0) = 0`. The hypothesis of
`a_reading_of_the_joint_record_that_does_not_factor_entangles` fails for it, at every place of the sources and for
every field `φ`, Newton's potential and its phase among them. -/
theorem the_registered_sources_entangle_nothing {E K : Type*} [CommRing K] (x₁ x₂ : Bool → E) (s₁ s₂ : E)
    (φ : E → E → K) :
    (φ (x₁ false) s₂ * φ (x₂ false) s₁) * (φ (x₁ true) s₂ * φ (x₂ true) s₁)
      - (φ (x₁ false) s₂ * φ (x₂ true) s₁) * (φ (x₁ true) s₂ * φ (x₂ false) s₁) = 0 := by
  ring

/-- THE PHASES FROM THE SOURCES SPLIT. Under the postulate the phase of each pair of configurations is body one's phase
from body two's source plus body two's from body one's, `α i + β j`, and the four phases have no twist. -/
theorem the_phases_from_the_sources_split (α β : Bool → ℝ) :
    (α false + β false) + (α true + β true) - ((α false + β true) + (α true + β false)) = 0 := by
  ring

/-- The inverse distance bends: for `0 < Δ < d`, twice `1/d` is less than `1/(d − Δ) + 1/(d + Δ)`. Carried from the
record on quantum mechanics, where each separation of the source rule from the mean field and from quantized gravity
rests on it. -/
theorem the_inverse_distance_bends (d Δ : ℝ) (h0 : 0 < Δ) (h1 : Δ < d) :
    2 / d < 1 / (d - Δ) + 1 / (d + Δ) := by
  have ha : 0 < d - Δ := by linarith
  have hb : 0 < d + Δ := by linarith
  have hd : 0 < d := by linarith
  have key : 1 / (d - Δ) + 1 / (d + Δ) - 2 / d = 2 * Δ ^ 2 / ((d - Δ) * (d + Δ) * d) := by
    field_simp
    ring
  have : 0 < 2 * Δ ^ 2 / ((d - Δ) * (d + Δ) * d) := by positivity
  linarith

/-- READ CONFIGURATION BY CONFIGURATION, THE PHASES DO NOT SPLIT. Edition 1 read gravity as giving each configuration
of an unregistered superposition the phase `K/r` of its own distance, as quantized gravity does. Mass one's branches
sit at `∓h`, mass two's at `d ∓ h`: the pairs at distance `d` gather `2K/d`, the crossed pairs
`K/(d − 2h) + K/(d + 2h)`, and the two differ, so the amplitudes take a twist and the masses entangle. That reading is
withdrawn; the postulate's phases split. -/
theorem the_quantized_phases_do_not_split (K d h : ℝ) (hK : 0 < K) (h0 : 0 < h) (h1 : 2 * h < d) :
    K / d + K / d ≠ K / (d - 2 * h) + K / (d + 2 * h) := by
  have hc := the_inverse_distance_bends d (2 * h) (by linarith) h1
  intro hE
  have e1 : K / d + K / d = K * (2 / d) := by ring
  have e2 : K / (d - 2 * h) + K / (d + 2 * h) = K * (1 / (d - 2 * h) + 1 / (d + 2 * h)) := by ring
  rw [e1, e2] at hE
  have := mul_lt_mul_of_pos_left hc hK
  linarith

/-- A gravity sourced by the average of a superposed mass puts the source where no registration ever finds the mass.
Carried from the record on quantum mechanics: the reason the postulate excludes a source spread over a superposition. -/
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

/-! ## Part XV. The criterion of a registration, carried from the record on quantum mechanics. -/

/-- The bits a record holds: a record of `n` outcomes whose copies are perpendicular holds `log₂ n` bits. -/
noncomputable def bitsHeld (n : ℕ) : ℝ := Real.log n / Real.log 2

/-- Perpendicular copies: the reservoir's copies of outcomes `i` and `j` overlap by one when `i = j` and by zero
otherwise. -/
def perpendicularCopies {R : Type*} [CommRing R] {n : ℕ} (g : Fin n → Fin n → R) : Prop :=
  ∀ i j, g i j = if i = j then 1 else 0

/-- The entropy clause: the writing raised the reservoir's entropy `dS` by at least `k ln 2` for each of the `log₂ n`
bits. -/
def registersEntropy (dS k : ℝ) (n : ℕ) : Prop := k * Real.log 2 * bitsHeld n ≤ dS

/-- THE CRITERION OF A REGISTRATION. The writing of a record of `n` outcomes is a registration when a reservoir holds
the outcomes in perpendicular copies and the writing raised its entropy by at least `k ln 2` for each of the `log₂ n`
bits. NON-NEGOTIABLE: a definition of the theory, read and not proved; the registered point of the postulate of
gravity is the point such a registration records. -/
def registersRecord {R : Type*} [CommRing R] {n : ℕ} (g : Fin n → Fin n → R) (dS k : ℝ) : Prop :=
  perpendicularCopies g ∧ registersEntropy dS k n

/-- The heat a registration of `n` outcomes needs is `k T ln n`: `log₂ n` bits at `k T ln 2` each. -/
theorem the_heat_of_a_registration_is_kT_log_n (kT : ℝ) (n : ℕ) :
    kT * Real.log 2 * bitsHeld n = kT * Real.log n := by
  have h2 : Real.log 2 ≠ 0 := ne_of_gt (Real.log_pos (by norm_num))
  simp only [bitsHeld]
  calc kT * Real.log 2 * (Real.log n / Real.log 2) = kT * Real.log n * (Real.log 2 / Real.log 2) := by ring
    _ = kT * Real.log n := by rw [div_self h2, mul_one]

/-- A record written by a reversible turn raises no entropy, so it is no registration of two or more outcomes at any
temperature, zero included. -/
theorem a_reversible_record_registers_at_no_temperature (k : ℝ) (n : ℕ) (hk : 0 < k) (hn : 2 ≤ n) :
    ¬ registersEntropy 0 k n := by
  intro h
  simp only [registersEntropy] at h
  rw [the_heat_of_a_registration_is_kT_log_n k n] at h
  have hn' : (1 : ℝ) < n := by exact_mod_cast (by omega : 1 < n)
  have : 0 < k * Real.log n := mul_pos hk (Real.log_pos hn')
  linarith

/-- A record whose copies overlap never registers, whatever entropy its writing raised. So a mass whose own fringe
survives was never registered, and its source stays where its last registration put it. -/
theorem a_record_whose_copies_overlap_never_registers {R : Type*} [CommRing R] {n : ℕ}
    (g : Fin n → Fin n → R) (i j : Fin n) (hij : i ≠ j) (h : g i j ≠ 0) (dS k : ℝ) :
    ¬ registersRecord g dS k := by
  intro hr
  have e := hr.1 i j
  rw [if_neg hij] at e
  exact h e

/-! ## Part XVI. The fingerprints of the postulate, carried from the record on quantum mechanics. -/

/-- The two-interferometer geometry: mass one's branches at `∓h` about its centre, mass two's centre at `d` and its
branches at `d ∓ h`, `K = G m² τ / ħ`. Under the source rule mass two, split and unregistered, keeps its source at its
centre, and mass one's interferometer takes this phase between its branches. -/
noncomputable def sourcePhase (K d h : ℝ) : ℝ := K * (1 / (d - h) - 1 / (d + h))

/-- The same phase when mass two's source is spread over its branches with weights `w` and `1 − w`: the mean field;
quantized gravity, and edition 1's reading configuration by configuration, give it at equal weights. -/
noncomputable def meanFieldPhase (K d h w : ℝ) : ℝ :=
  K * (w * (1 / (d - 2 * h) - 1 / d) + (1 - w) * (1 / d - 1 / (d + 2 * h)))

/-- Mass one's phase when mass two, split at equal weights, is registered at the start on its branch: under the
source rule its source then sits on that branch, and mass one's two phases are averaged. -/
noncomputable def registeredPhase (K d h : ℝ) : ℝ :=
  (K * (1 / (d - 2 * h) - 1 / d) + K * (1 / d - 1 / (d + 2 * h))) / 2

/-- Mass one's phase when mass two is registered after the fraction `s` of the run. -/
noncomputable def switchPhase (K d h s : ℝ) : ℝ := s * sourcePhase K d h + (1 - s) * registeredPhase K d h

/-- One mass alone, split with one arm on its own source and the other `Δ` away, a uniform sphere of radius `R`. -/
noncomputable def oneMassPhase (K R Δ : ℝ) : ℝ := K * (6 / (5 * R) - 1 / Δ)

/-- The source rule's phase is above zero: a mass split and unregistered still pulls, from its centre. -/
theorem the_source_phase_is_positive (K d h : ℝ) (hK : 0 < K) (h0 : 0 < h) (h1 : h < d) :
    0 < sourcePhase K d h := by
  have hc : 0 < d - h := by linarith
  have : 1 / (d + h) < 1 / (d - h) := one_div_lt_one_div_of_lt hc (by linarith)
  simp only [sourcePhase]
  exact mul_pos hK (by linarith)

/-- The source is not the mean field: at equal weights the mean field's phase exceeds the source rule's by
`6 K h³ / ((d² − 4h²)(d² − h²))`. -/
theorem the_source_is_not_the_mean_field (K d h : ℝ) (hK : 0 < K) (h0 : 0 < h) (h1 : 2 * h < d) :
    sourcePhase K d h < meanFieldPhase K d h (1 / 2) := by
  have ha : d - 2 * h ≠ 0 := by linarith
  have hb : d + 2 * h ≠ 0 := by linarith
  have hc : d - h ≠ 0 := by linarith
  have he : d + h ≠ 0 := by linarith
  have hd : d ≠ 0 := by linarith
  have key : meanFieldPhase K d h (1 / 2) - sourcePhase K d h
      = K * (6 * h ^ 3 / (((d - 2 * h) * (d + 2 * h)) * ((d - h) * (d + h)))) := by
    simp only [meanFieldPhase, sourcePhase]
    field_simp
    ring
  have p1 : 0 < d - 2 * h := by linarith
  have p2 : 0 < d - h := by linarith
  have : 0 < K * (6 * h ^ 3 / (((d - 2 * h) * (d + 2 * h)) * ((d - h) * (d + h)))) := by
    have : 0 < (d - 2 * h) * (d + 2 * h) := mul_pos p1 (by linarith)
    have : 0 < (d - h) * (d + h) := mul_pos p2 (by linarith)
    positivity
  linarith

/-- The mean field reads the weights of the other mass's branches; the source rule has no weight to read. -/
theorem the_mean_field_reads_the_weights (K d h w₁ w₂ : ℝ) (hK : 0 < K) (h0 : 0 < h) (h1 : 2 * h < d)
    (hw : w₁ ≠ w₂) : meanFieldPhase K d h w₁ ≠ meanFieldPhase K d h w₂ := by
  intro hE
  have hc := the_inverse_distance_bends d (2 * h) (by linarith) h1
  have e : meanFieldPhase K d h w₁ - meanFieldPhase K d h w₂
      = K * (w₁ - w₂) * (1 / (d - 2 * h) + 1 / (d + 2 * h) - 2 / d) := by
    simp only [meanFieldPhase]; ring
  have hne : K * (w₁ - w₂) * (1 / (d - 2 * h) + 1 / (d + 2 * h) - 2 / d) ≠ 0 := by
    apply mul_ne_zero (mul_ne_zero (ne_of_gt hK) (sub_ne_zero.mpr hw))
    linarith
  rw [hE, sub_self] at e
  exact hne e.symm

/-- The phase a registered mass two gives is the mean field's phase at equal weights. -/
theorem the_registered_phase_is_the_mean_field_phase (K d h : ℝ) :
    registeredPhase K d h = meanFieldPhase K d h (1 / 2) := by
  simp only [registeredPhase, meanFieldPhase]; ring

/-- Registering mass two moves mass one: over its two outcomes at equal weights, a registration of mass two takes mass
one's phase from `sourcePhase` up to `registeredPhase`; run by run it gives the phase of the outcome, which quantized
gravity conditioned on the same outcome also gives. Under quantized gravity a far registration moves no near count; splitting moves it. The postulate
trades the two switches. -/
theorem registering_mass_two_moves_mass_one (K d h : ℝ) (hK : 0 < K) (h0 : 0 < h) (h1 : 2 * h < d) :
    sourcePhase K d h < registeredPhase K d h := by
  rw [the_registered_phase_is_the_mean_field_phase]
  exact the_source_is_not_the_mean_field K d h hK h0 h1

/-- A later registration gives a smaller phase, at the rate of the separation. -/
theorem a_later_registration_gives_a_smaller_phase (K d h s₁ s₂ : ℝ) (hK : 0 < K) (h0 : 0 < h) (h1 : 2 * h < d)
    (hs : s₁ < s₂) : switchPhase K d h s₂ < switchPhase K d h s₁ := by
  have hr := registering_mass_two_moves_mass_one K d h hK h0 h1
  have e : switchPhase K d h s₁ - switchPhase K d h s₂
      = (s₂ - s₁) * (registeredPhase K d h - sourcePhase K d h) := by
    simp only [switchPhase]; ring
  have : 0 < (s₂ - s₁) * (registeredPhase K d h - sourcePhase K d h) := mul_pos (by linarith) (by linarith)
  linarith

/-- The one-mass phase is the energy of Penrose and Diósi read as a phase: with `K = G m² τ / ħ` it is
`G m² (6/(5R) − 1/Δ) τ / ħ`. -/
theorem the_one_mass_phase_is_the_collapse_energy_read_as_a_phase (G m τ hbar R Δ : ℝ) :
    oneMassPhase (G * m ^ 2 * τ / hbar) R Δ = G * m ^ 2 * (6 / (5 * R) - 1 / Δ) * τ / hbar := by
  simp only [oneMassPhase]; ring

/-- The one-mass phase is above zero at every geometry, `Δ ≥ 2R`. Quantized gravity gives none: each branch meets only
its own mass. -/
theorem the_one_mass_phase_is_positive (K R Δ : ℝ) (hK : 0 < K) (hR : 0 < R) (h : 2 * R ≤ Δ) :
    0 < oneMassPhase K R Δ := by
  have h1 : 1 / Δ ≤ 1 / (2 * R) := one_div_le_one_div_of_le (by linarith) h
  have h2 : 1 / (2 * R) < 6 / (5 * R) := by
    rw [div_lt_div_iff₀ (by positivity) (by positivity)]
    nlinarith
  have : 0 < 6 / (5 * R) - 1 / Δ := by linarith
  simp only [oneMassPhase]
  positivity

/-! ## Part XVII. The costs of the postulate, bounded; and the source the law reads is conserved between
registrations. -/

/-- The two sources pull each other equally and oppositely, so between registrations, where each source moves as a
body of its mass under the pull of the other, the momentum of the sources is conserved. The source that Einstein's law
reads is conserved on every stretch between registrations. -/
theorem between_registrations_the_sources_keep_their_momentum (G m₁ m₂ s₁ s₂ : ℝ) :
    G * m₁ * m₂ / (s₂ - s₁) ^ 2 + -(G * m₂ * m₁ / (s₁ - s₂) ^ 2) = 0 := by
  have e : (s₁ - s₂) ^ 2 = (s₂ - s₁) ^ 2 := by ring
  rw [e]; ring

/-- A run need not balance. Registered on the branches at `−h` and `d − h`, mass one has taken the impulse
`τ G m² / (d + h)²` from mass two's source and mass two `τ G m² / (d − h)²` from mass one's (`τG` stands for
`τ G m²`); the difference is above zero. -/
theorem a_run_need_not_balance (τG d h : ℝ) (hτ : 0 < τG) (h0 : 0 < h) (h1 : h < d) :
    τG / (d - h) ^ 2 - τG / (d + h) ^ 2 = τG * (4 * d * h) / ((d - h) ^ 2 * (d + h) ^ 2) ∧
    0 < τG / (d - h) ^ 2 - τG / (d + h) ^ 2 := by
  have ha : d - h ≠ 0 := by linarith
  have hb : d + h ≠ 0 := by linarith
  have e : τG / (d - h) ^ 2 - τG / (d + h) ^ 2 = τG * (4 * d * h) / ((d - h) ^ 2 * (d + h) ^ 2) := by
    field_simp
    ring
  refine ⟨e, ?_⟩
  rw [e]
  have hd : 0 < d := by linarith
  have hdh : 0 < d - h := by linarith
  have hdp : 0 < d + h := by linarith
  positivity

/-- The runs balance on their average only at matched weights: with weights `p` and `q`, the momentum the runs leave,
averaged, is `(1 − p − q)` times a run's. -/
theorem the_runs_balance_on_their_average (τG d h p q : ℝ) :
    (p * (τG / (d + h) ^ 2) + (1 - p) * (τG / (d - h) ^ 2))
      - (q * (τG / (d - h) ^ 2) + (1 - q) * (τG / (d + h) ^ 2))
      = (1 - p - q) * (τG / (d - h) ^ 2 - τG / (d + h) ^ 2) := by
  ring

/-- A registration moves the energy of the sources: at equal weights it falls on average by
`G m² h² / (d (d − h)(d + h))` (`Gm2` stands for `G m²`). -/
theorem a_registration_moves_the_energy_of_the_sources (Gm2 d h : ℝ) (hG : 0 < Gm2) (h0 : 0 < h) (h1 : h < d) :
    -(Gm2 / d) - (-(Gm2 / (d - h)) + -(Gm2 / (d + h))) / 2 = Gm2 * h ^ 2 / (d * ((d - h) * (d + h))) ∧
    0 < Gm2 * h ^ 2 / (d * ((d - h) * (d + h))) := by
  have ha : d - h ≠ 0 := by linarith
  have hb : d + h ≠ 0 := by linarith
  have hd : d ≠ 0 := by linarith
  constructor
  · field_simp
    ring
  · have p1 : 0 < d - h := by linarith
    have p2 : 0 < d + h := by linarith
    have p3 : 0 < d := by linarith
    positivity

/-- The average imbalance never exceeds one run's: `|1 − p − q| ≤ 1` for weights in `[0, 1]`. -/
theorem the_average_imbalance_never_exceeds_one_run (p q X : ℝ) (hp0 : 0 ≤ p) (hp1 : p ≤ 1) (hq0 : 0 ≤ q)
    (hq1 : q ≤ 1) : |(1 - p - q) * X| ≤ |X| := by
  rw [abs_mul]
  have h : |1 - p - q| ≤ 1 := abs_le.mpr ⟨by linarith, by linarith⟩
  nlinarith [mul_nonneg (sub_nonneg.mpr h) (abs_nonneg X)]

/-- A run's imbalance falls with the split: for `2h ≤ d` it is at most `64 τ G m² h / (9 d³)`. -/
theorem the_imbalance_of_a_run_falls_with_the_split (τG d h : ℝ) (hτ : 0 < τG) (h0 : 0 < h) (h1 : 2 * h ≤ d) :
    τG * (4 * d * h) / ((d - h) ^ 2 * (d + h) ^ 2) ≤ 64 * τG * h / (9 * d ^ 3) := by
  have hd : 0 < d := by linarith
  have hdh : 0 < d - h := by linarith
  have hdp : 0 < d + h := by linarith
  have hA : 3 * d ^ 2 ≤ 4 * (d ^ 2 - h ^ 2) := by nlinarith
  have hB : 9 * d ^ 4 ≤ 16 * ((d - h) ^ 2 * (d + h) ^ 2) := by
    have e : (d - h) ^ 2 * (d + h) ^ 2 = (d ^ 2 - h ^ 2) * (d ^ 2 - h ^ 2) := by ring
    rw [e]
    have := mul_le_mul hA hA (by positivity) (by nlinarith)
    nlinarith [this]
  rw [div_le_div_iff₀ (by positivity) (by positivity)]
  have hτh : 0 ≤ τG * h := le_of_lt (mul_pos hτ h0)
  nlinarith [mul_le_mul_of_nonneg_left hB hτh]

/-- The energy a registration moves, averaged over its outcomes at equal weights, falls as the square of the split: for
`2h ≤ d` it is at most `4 G m² h² / (3 d³)`. One registration moves it at first order
(`the_energy_one_registration_moves_falls_with_the_split`). -/
theorem the_energy_a_registration_moves_falls_as_the_square_of_the_split (Gm2 d h : ℝ) (hG : 0 < Gm2)
    (h0 : 0 < h) (h1 : 2 * h ≤ d) :
    Gm2 * h ^ 2 / (d * ((d - h) * (d + h))) ≤ 4 * Gm2 * h ^ 2 / (3 * d ^ 3) := by
  have hd : 0 < d := by linarith
  have hdh : 0 < d - h := by linarith
  have hdp : 0 < d + h := by linarith
  have hA : 3 * d ^ 2 ≤ 4 * ((d - h) * (d + h)) := by nlinarith
  rw [div_le_div_iff₀ (by positivity) (by positivity)]
  have hGh : 0 ≤ Gm2 * h ^ 2 * d := by positivity
  nlinarith [mul_le_mul_of_nonneg_left hA hGh]

/-- The energy one registration moves falls with the split, at first order. For `2h ≤ d`, registering mass two on its
near branch moves the energy of the sources by `G m² h / (d (d − h))`, at most `2 G m² h / d²`, and on its far branch by
`G m² h / (d (d + h))`, at most `G m² h / d²` (`Gm2` stands for `G m²`). The two moves have opposite signs, and their
average at equal weights falls as the square of the split
(`the_energy_a_registration_moves_falls_as_the_square_of_the_split`); one registration does not. -/
theorem the_energy_one_registration_moves_falls_with_the_split (Gm2 d h : ℝ) (hG : 0 < Gm2) (h0 : 0 < h)
    (h1 : 2 * h ≤ d) :
    Gm2 / (d - h) - Gm2 / d ≤ 2 * Gm2 * h / d ^ 2 ∧ Gm2 / d - Gm2 / (d + h) ≤ Gm2 * h / d ^ 2 := by
  have hd : 0 < d := by linarith
  have hdh : 0 < d - h := by linarith
  have hdp : 0 < d + h := by linarith
  constructor
  · rw [div_sub_div _ _ hdh.ne' hd.ne', div_le_div_iff₀ (by positivity) (by positivity)]
    nlinarith [mul_nonneg (mul_nonneg (mul_nonneg hG.le h0.le) hd.le) (sub_nonneg.mpr h1)]
  · rw [div_sub_div _ _ hd.ne' hdp.ne', div_le_div_iff₀ (by positivity) (by positivity)]
    nlinarith [mul_nonneg (mul_nonneg (mul_nonneg hG.le h0.le) h0.le) hd.le]

/-! ## Part XVIII. The gravity of the record on one postulate. -/

/-- THE GRAVITY OF THE RECORD ON ONE POSTULATE. Granted the postulate of gravity, so that the quantities of the field
are functions of the registered record: (1) on every space of states no two quantities of the field have a commutator
`c ≠ 0`; (2) a canonical partner of a quantity of the field is no quantity of the field; (3) two bodies read from their
registered sources stay a product, at every place and for every field; (4) read configuration by configuration the
phases of two bodies would not split; (5) the source rule's phase lies below the mean field's and below the phase a
registration of the other mass gives over its outcomes at equal weights; (6) a run's imbalance falls with the split,
and the energy a registration moves, averaged at equal weights, falls as its square. -/
theorem the_gravity_of_the_record_on_one_postulate {Rec A E P K : Type*} [CommRing A] [Ring E] [CommRing K]
    (ρ : (Rec → A) →+* E) :
    (∀ (F G : Rec → A) (c : E), c ≠ 0 → ρ F * ρ G - ρ G * ρ F ≠ c) ∧
    (∀ (F : Rec → A) (Q c : E), c ≠ 0 → (Q * ρ F - ρ F * Q = c ∨ ρ F * Q - Q * ρ F = c) →
      ∀ G : Rec → A, Q ≠ ρ G) ∧
    (∀ (x₁ x₂ : Bool → P) (s₁ s₂ : P) (φ : P → P → K),
      (φ (x₁ false) s₂ * φ (x₂ false) s₁) * (φ (x₁ true) s₂ * φ (x₂ true) s₁)
        - (φ (x₁ false) s₂ * φ (x₂ true) s₁) * (φ (x₁ true) s₂ * φ (x₂ false) s₁) = 0) ∧
    (∀ K d h : ℝ, 0 < K → 0 < h → 2 * h < d → K / d + K / d ≠ K / (d - 2 * h) + K / (d + 2 * h)) ∧
    (∀ K d h : ℝ, 0 < K → 0 < h → 2 * h < d →
      sourcePhase K d h < meanFieldPhase K d h (1 / 2) ∧ sourcePhase K d h < registeredPhase K d h) ∧
    (∀ τG d h : ℝ, 0 < τG → 0 < h → 2 * h ≤ d →
      τG * (4 * d * h) / ((d - h) ^ 2 * (d + h) ^ 2) ≤ 64 * τG * h / (9 * d ^ 3)) ∧
    (∀ Gm2 d h : ℝ, 0 < Gm2 → 0 < h → 2 * h ≤ d →
      Gm2 * h ^ 2 / (d * ((d - h) * (d + h))) ≤ 4 * Gm2 * h ^ 2 / (3 * d ^ 3)) :=
  ⟨fun F G c hc => on_every_space_of_states_the_field_of_the_record_holds_no_commutator ρ F G c hc,
   fun F Q c hc h => a_canonical_partner_of_the_field_is_no_quantity_of_the_field ρ F Q c hc h,
   fun x₁ x₂ s₁ s₂ φ => the_registered_sources_entangle_nothing x₁ x₂ s₁ s₂ φ,
   fun K d h hK h0 h1 => the_quantized_phases_do_not_split K d h hK h0 h1,
   fun K d h hK h0 h1 => ⟨the_source_is_not_the_mean_field K d h hK h0 h1,
     registering_mass_two_moves_mass_one K d h hK h0 h1⟩,
   fun τG d h hτ h0 h1 => the_imbalance_of_a_run_falls_with_the_split τG d h hτ h0 h1,
   fun Gm2 d h hG h0 h1 => the_energy_a_registration_moves_falls_as_the_square_of_the_split Gm2 d h hG h0 h1⟩

end SPHYS.Record


/-! ## THE CONES, PINNED. A change of any cone fails the build. -/



/-! ## The axiom guards. One line for each theorem of the file, its grade the weakest that admits its axioms on both
    toolchains. The build fails if any theorem rests on an axiom its grade does not admit. -/
#axiom_guard nochoice SPHYS.Record.quantity_apply
#axiom_guard nochoice SPHYS.Record.readings_commute
#axiom_guard nochoice SPHYS.Record.a_product_of_readings_is_a_reading
#axiom_guard nochoice SPHYS.Record.a_sum_of_readings_is_a_reading
#axiom_guard nochoice SPHYS.Record.a_quantity_that_commutes_with_every_reading_is_a_reading
#axiom_guard nochoice SPHYS.Record.a_reading_keeps_the_reading_of_a_point
#axiom_guard standard SPHYS.Record.no_reading_has_a_canonical_partner
#axiom_guard standard SPHYS.Record.no_reading_is_first_in_a_canonical_pair
#axiom_guard standard SPHYS.Record.no_reading_is_a_member_of_a_canonical_pair
#axiom_guard standard SPHYS.Record.no_two_readings_are_canonical
#axiom_guard standard SPHYS.Record.no_reading_of_the_record_is_a_member_of_a_canonical_pair
#axiom_guard standard SPHYS.Record.in_a_canonical_pair_neither_member_is_a_reading
#axiom_guard nochoice SPHYS.Record.a_reading_with_a_canonical_partner_lives_where_no_single_point_is_read
#axiom_guard standard SPHYS.Record.where_no_point_is_read_a_reading_has_a_partner
#axiom_guard standard SPHYS.Record.where_no_point_is_read_a_potential_of_fixed_rate_has_a_partner
#axiom_guard none SPHYS.Record.a_symmetric_metric_slides_two_functions_past_each_other
#axiom_guard nochoice SPHYS.Record.a_symmetric_metric_with_a_field_of_unit_square_forces_the_functions_to_commute
#axiom_guard nochoice SPHYS.Record.no_two_functions_of_a_geometry_are_canonical
#axiom_guard standard SPHYS.Record.without_the_symmetry_the_functions_need_not_commute
#axiom_guard standard SPHYS.Record.without_a_field_of_unit_square_the_functions_need_not_commute
#axiom_guard none SPHYS.Record.the_commutator_of_two_functions_kills_every_derivative
#axiom_guard nochoice SPHYS.Record.one_derivative_that_divides_no_zero_forces_the_functions_to_commute
#axiom_guard nochoice SPHYS.Record.a_coordinate_forces_the_functions_to_commute
#axiom_guard nochoice SPHYS.Record.functions_that_do_not_commute_are_not_differentiated
#axiom_guard standard SPHYS.Record.where_nothing_is_differentiated_the_functions_need_not_commute
#axiom_guard standard SPHYS.Record.the_metric_of_a_geometry_with_a_frame_is_scalar
#axiom_guard standard SPHYS.Record.the_metric_of_a_geometry_with_a_frame_commutes_with_every_function
#axiom_guard standard SPHYS.Record.no_function_is_canonical_with_the_metric_of_a_geometry_with_a_frame
#axiom_guard none SPHYS.Record.a_field_keeps_the_functions_that_commute_with_all
#axiom_guard standard SPHYS.Record.where_the_commutators_reach_one_nothing_is_differentiated
#axiom_guard standard SPHYS.Record.in_the_two_by_two_matrices_the_commutators_reach_one
#axiom_guard nochoice SPHYS.Record.a_reading_never_moves_one_point_to_another
#axiom_guard nochoice SPHYS.Record.a_product_of_readings_of_the_parts_keeps_a_product
#axiom_guard nochoice SPHYS.Record.a_reading_of_the_joint_record_that_does_not_factor_entangles
#axiom_guard nochoice SPHYS.Record.a_reading_weighted_by_the_state_is_not_linear
#axiom_guard standard SPHYS.Record.where_every_reading_acts_the_reading_of_a_point_is_a_state
#axiom_guard standard SPHYS.Record.where_every_reading_acts_no_reading_has_a_partner
#axiom_guard nochoice SPHYS.Record.the_amplitude_on_the_ground_state_is_one_quantum
#axiom_guard nochoice SPHYS.Record.the_amplitude_squared_on_the_ground_state
#axiom_guard standard SPHYS.Record.a_sum_over_histories_of_two_steps_is_the_product_of_the_steps
#axiom_guard nochoice SPHYS.Record.a_reading_with_invertible_values_is_undone_by_a_reading
#axiom_guard nochoice SPHYS.Record.a_reading_with_invertible_values_loses_no_state
#axiom_guard standard SPHYS.Record.a_phase_keeps_the_weight_of_every_configuration
#axiom_guard nochoice SPHYS.Record.the_commutator_of_a_field_and_a_function_is_the_derivative
#axiom_guard nochoice SPHYS.Record.a_field_that_moves_a_function_at_unit_rate_is_its_canonical_partner
#axiom_guard standard SPHYS.Record.where_single_points_are_read_no_field_differentiates
#axiom_guard standard SPHYS.Record.no_reading_has_a_partner_at_any_nonzero_constant
#axiom_guard nochoice SPHYS.Record.the_quantities_of_a_field_read_off_the_record_commute
#axiom_guard none SPHYS.Record.no_two_quantities_of_the_field_are_canonical
#axiom_guard nochoice SPHYS.Record.on_every_space_of_states_the_field_of_the_record_holds_no_commutator
#axiom_guard nochoice SPHYS.Record.a_canonical_partner_of_the_field_is_no_quantity_of_the_field
#axiom_guard nochoice SPHYS.Record.the_field_of_the_record_has_no_ladder
#axiom_guard nochoice SPHYS.Record.the_registered_sources_give_a_product_reading
#axiom_guard nochoice SPHYS.Record.the_registered_sources_entangle_nothing
#axiom_guard standard SPHYS.Record.the_phases_from_the_sources_split
#axiom_guard standard SPHYS.Record.the_inverse_distance_bends
#axiom_guard standard SPHYS.Record.the_quantized_phases_do_not_split
#axiom_guard standard SPHYS.Record.the_average_source_is_where_no_registration_finds_the_mass
#axiom_guard standard SPHYS.Record.the_heat_of_a_registration_is_kT_log_n
#axiom_guard standard SPHYS.Record.a_reversible_record_registers_at_no_temperature
#axiom_guard standard SPHYS.Record.a_record_whose_copies_overlap_never_registers
#axiom_guard standard SPHYS.Record.the_source_phase_is_positive
#axiom_guard standard SPHYS.Record.the_source_is_not_the_mean_field
#axiom_guard standard SPHYS.Record.the_mean_field_reads_the_weights
#axiom_guard standard SPHYS.Record.the_registered_phase_is_the_mean_field_phase
#axiom_guard standard SPHYS.Record.registering_mass_two_moves_mass_one
#axiom_guard standard SPHYS.Record.a_later_registration_gives_a_smaller_phase
#axiom_guard standard SPHYS.Record.the_one_mass_phase_is_the_collapse_energy_read_as_a_phase
#axiom_guard standard SPHYS.Record.the_one_mass_phase_is_positive
#axiom_guard standard SPHYS.Record.between_registrations_the_sources_keep_their_momentum
#axiom_guard standard SPHYS.Record.a_run_need_not_balance
#axiom_guard standard SPHYS.Record.the_runs_balance_on_their_average
#axiom_guard standard SPHYS.Record.a_registration_moves_the_energy_of_the_sources
#axiom_guard standard SPHYS.Record.the_average_imbalance_never_exceeds_one_run
#axiom_guard standard SPHYS.Record.the_imbalance_of_a_run_falls_with_the_split
#axiom_guard standard SPHYS.Record.the_energy_a_registration_moves_falls_as_the_square_of_the_split
#axiom_guard standard SPHYS.Record.the_energy_one_registration_moves_falls_with_the_split
#axiom_guard standard SPHYS.Record.the_gravity_of_the_record_on_one_postulate
