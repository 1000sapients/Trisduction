import Mathlib.RingTheory.Derivation.Lie
import Mathlib.Algebra.Lie.Basic
import Mathlib.Tactic.Abel
import Mathlib.Tactic.Module
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.Polynomial.Derivative
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Tactic.NormNum
import Mathlib.Data.Set.Card
import Mathlib.Data.Finset.Card
import Mathlib.Data.Finset.Image
import Mathlib.Logic.Function.Iterate
import Mathlib.Tactic.Common
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Algebra.Field.Basic
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith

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

/-!
# The Irreducible Triad: Stillness, Motion and the Registrar, with Gravity, Magnetism and the Atom of Being

Irreducible Triad - Stillness, Motion and the Registrar, with Gravity, Magnetism and the Atom of Being - SPHYS Triad
CC.lean, edition 2.2.1 (3 December 2026). Hardened on the cores of the gravity master and the quantum master.

RATIONALE. Edition 1 proved a form for the triad on a bare fold. This edition seats the triad on the structure the
masters already prove from: the seat (`SPHYS.Quantization.Seat`), a fold, an involution, and a registration the fold
keeps. Stillness is the seat's line, Motion its fold, the Registrar its registration. The file proves:
(1) Existence, one in count and three in definition. A point exists when it stands in a composite, a configuration
    closed under the fold and witnessed. A point exists exactly when the fold fixes it; there Motion's form and
    Stillness reduce to one equation, the witness holds of itself, and its orbit is one point on one
    registration. A point the fold moves is no existent but one of two points on one registration, and a seat whose
    fold fixes nothing holds no existent. The legs are aspects of the one existent, not parts of it (Part XV);
(2) the legs in definition. Motion's form with the witness gives Stillness and Stillness gives Motion's form; no law
    that holds on every seat gives the witness from Stillness and Motion's form, or Stillness from one leg alone. The
    legs are independent in definition, and the examples that show it are failures of existence, not legs had apart
    (Parts VIII, IX, XV);
(3) the minimum quanta of the composite. The orbit of a point holds one registration, one point on the line and two
    off it, and no third way (Part X);
(4) gravity as the Registrar's gathering reading. Kept by the particle map, blind to charge, counting the neutral;
    its field, read off the record, holding no commutator and so no ladder; its law, within the family
    a·Ric + b·Scal·g + c·g, forced by conservation on every geometry with the vacuum term free; the forced law's
    reading of ordinary matter of one sign and of the vacuum's form negative where its density is positive (Part XI);
(5) magnetism as the dividing force of Motion. The force on a moving charge splits in exactly one way, coordinate by
    coordinate and as a vector (`the_lorentz_split_as_vectors_is_the_only_one`), into a part kept by the reversal of
    velocity (the electric force) and a part turned by it (the magnetic force); the magnetic part is silent at rest,
    does no work, and is cancelled by an opposite charge; under the two folds of a moving charge the forces fill four
    cells (Part XII);
(6) the atom of being as the Registrar's record. One quantum registers once, a registered record hides every cross
    term, a registration of two or more outcomes raises its reservoir's entropy, a reversible record registers
    nothing, and the registration of a composite of n existents costs at least k ln n (Part XIII).
Part XIV joins (2) to (6) in one term; Part XV closes on (1).

TERMS. One word, one sense, in the text this file adds to its carried blocks.
  Part. A bare Part number names a Part of this file: Parts I to VII are edition 1 (block T1) and Parts VIII to XV are
    new. The carried blocks keep their masters' numbering and are cited with their block or master file, as block Q,
    Part III.
  Existent. Block Q, as its master does, calls every member of a configuration an existent, on the line or off it. In
    the text this file adds, that is a member; `Existent`, and an existent unqualified, is a point that stands in some
    composite (Part XV), and so lies on the line.
  Registrar and witness. The Registrar is a seat's registration. The witness is the condition it puts on a
    configuration: no two members share a registration.
  Reading. A reading, in Parts V and XIII, multiplies states by a quantity with invertible values. Gravity's reading of
    a particle, in Part XI and block Q, is the registration of the particle seat. The forced law's reading of a fluid,
    in Part XI, is its trace reversal along the fluid's own time.

DESIGN. The cores are carried, not cited. Six blocks are copied byte for byte, each between markers that name its file,
its lines and its md5, so that a reader holding the masters can cut the same lines and compare them byte for byte. The
build cut them with `assemble_triad2.py` and checked them with `verify_carried.py`, which re-cuts every block from its
marker alone; neither tool is part of this file, and neither is needed to repeat the check.
  Block G: connections, curvature, the two Bianchi identities, the frame, the contracted identity, the family of laws
    and what conservation forces, the conserved scalar source, the witness geometry, the forcing on every geometry,
    and the trace reversal with the active density (SPHYS_Gravity_Forced_CC.lean).
  Block Q: the seat, the atoms, the count, the pair off the line, the vacant seat, recording, the particle map and the
    time mirror (SPHYS_Quantization_Forced_CC.lean).
  Block R: the field of the record (SPHYS_Record_CC.lean, Part XIII).
  Block M: the count and the criterion of a registration (SPHYS_Quantum_Mechanics_CC.lean, Parts VII and IX).
  Block H: the vectors of three dimensions (SPHYS_Quantum_Mechanics_CC.lean, namespace Hilbert).
  Block T1: edition 1.0.0 of this file, Parts I to VII.
  New in edition 2.0.0: Parts VIII to XIV. New in 2.1.0: Part XV, and Part IX read as independence in definition, its
  theorems renamed to say so. New in 2.2: the TERMS paragraph; the bridges listed one by one; the full sign law
  (`kinds_compose_as_signs`); the divergence of the forced law where two cancels
  (`the_forced_law_has_no_divergence_where_two_cancels`); the domain of the vacuum's sign
  (`the_vacuum_form_is_read_negative_iff`); the split of the force on a moving charge as vectors, with its uniqueness
  (`the_lorentz_force_splits_as_vectors`, `the_lorentz_split_as_vectors_is_the_only_one`); the count, the orbit
  counts, the forced law's readings and the vector split in the capstones; and the prose of Parts VIII to XV restated
  to match the statements it describes.

READING, NOT THEOREM. In the register this file serves, Stillness, Motion and the Registrar are read as L1, L2 and L3,
Existence as `Existent` (a point that stands in some composite of a seat), and the atom of being as an outcome
registered once under the criterion of block M. These readings name; no theorem depends on them, and the kernel proves
what follows for `Existent` and for the criterion, not for the words. The physical identifications are bridges outside
the kernel:
  the fold of motion is the reversal of velocity;
  the particle map reverses every additive charge;
  gravity's reading of a particle is the frequency of its energy, as block Q's particle model defines `grav`; the
    gravity master's premise P3 (SPHYS_Gravity_Forced_CC.lean, Part X, not carried) asks only that gravity read some
    function of the registration;
  the field of gravity is read off the registered record, the gravity master's postulate, which block R's theorems
    take as their setting;
  the law of gravity lies in the family a·Ric + b·Scal·g + c·g (premise P1, which rests there on Lovelock's theorem in
    four dimensions, cited and not proved), and its source is conserved (premise P2);
  the force on a moving charge is q (E + v × B).
What the kernel proves is what follows on each fold once its bridge is crossed.

RISK. (i) The split into kinds needs 2 invertible; theorems carry `(2 : K) ≠ 0` where they use it. (ii) Independence in
definition is shown on two small seats (two points and four points): no law that holds on every seat gives the witness
from Stillness and Motion's form. It says nothing of seats with more structure. (iii) Inseparability is proved in
being, at the level of a point: every existent carries all three legs, and no configuration of Part IX holds an
existent with a leg missing (Part XV). At one point alone the witness holds of itself; what the Registrar adds is seen
where two existents stand together. (iv) The fourth cell of the table of forces (kept by the charge, turned by motion)
is shown inhabited by a pull of the magnetic form with a mass for its charge; that gravity fills it is a bridge, not a
theorem. (v) The sign results on the active density use its reading in four dimensions, ρ + 3p, over the reals.

NON-NEGOTIABLES. No `sorry`, no axiom declared, no `native_decide`. The carried blocks are byte-identical to their
masters. Every theorem, carried or new, is guarded at the foot by the weakest grade both toolchains admit (Lean 4.19.0
with Mathlib 4.19.0, Lean 4.33.1 with Mathlib 0df444a3). The build is silent.
-/

-- CARRIED BLOCK G · SPHYS_Gravity_Forced_CC.lean · lines 95-1146, 1397-1400, 1456-1593 · md5 fac5ac4efc78432dd609f1a86fcb16d2 · byte for byte
namespace SPHYS.Geometry

/-! ## Part I. Connections and curvature -/

/-- A torsion-free connection on a Lie ring of vector fields. -/
structure Connection (L : Type*) [LieRing L] where
  /-- The covariant derivative, additive in the direction and in the field. -/
  nabla : L →+ L →+ L
  /-- No torsion. -/
  torsion : ∀ X Y : L, nabla X Y - nabla Y X = ⁅X, Y⁆

variable {L : Type*} [LieRing L] (C : Connection L)

/-- The curvature of a connection. -/
def curv (X Y Z : L) : L :=
  C.nabla X (C.nabla Y Z) - C.nabla Y (C.nabla X Z) - C.nabla ⁅X, Y⁆ Z

/-- Curvature changes sign when its first two arguments are exchanged. -/
theorem curv_antisymm (X Y Z : L) : curv C X Y Z = - curv C Y X Z := by
  unfold curv
  have h : ⁅X, Y⁆ = -⁅Y, X⁆ := (lie_skew X Y).symm
  rw [h, map_neg, AddMonoidHom.neg_apply]
  abel

/-- Curvature is additive in its second argument, stated for a difference. -/
theorem curv_sub_mid (X A B Z : L) : curv C X (A - B) Z = curv C X A Z - curv C X B Z := by
  unfold curv
  simp only [map_sub, AddMonoidHom.sub_apply, lie_sub]
  abel

/-! ## Part II. The two identities -/

/-- THE FIRST BIANCHI IDENTITY. The cyclic sum of the curvature vanishes. -/
theorem first_bianchi (X Y Z : L) : curv C X Y Z + curv C Y Z X + curv C Z X Y = 0 := by
  have h1 : C.nabla X (C.nabla Y Z) - C.nabla X (C.nabla Z Y) = C.nabla X ⁅Y, Z⁆ := by
    rw [← map_sub, C.torsion]
  have h2 : C.nabla Y (C.nabla Z X) - C.nabla Y (C.nabla X Z) = C.nabla Y ⁅Z, X⁆ := by
    rw [← map_sub, C.torsion]
  have h3 : C.nabla Z (C.nabla X Y) - C.nabla Z (C.nabla Y X) = C.nabla Z ⁅X, Y⁆ := by
    rw [← map_sub, C.torsion]
  have k1 : C.nabla X ⁅Y, Z⁆ - C.nabla ⁅Y, Z⁆ X = ⁅X, ⁅Y, Z⁆⁆ := C.torsion _ _
  have k2 : C.nabla Y ⁅Z, X⁆ - C.nabla ⁅Z, X⁆ Y = ⁅Y, ⁅Z, X⁆⁆ := C.torsion _ _
  have k3 : C.nabla Z ⁅X, Y⁆ - C.nabla ⁅X, Y⁆ Z = ⁅Z, ⁅X, Y⁆⁆ := C.torsion _ _
  calc curv C X Y Z + curv C Y Z X + curv C Z X Y
      = (C.nabla X (C.nabla Y Z) - C.nabla X (C.nabla Z Y))
        + (C.nabla Y (C.nabla Z X) - C.nabla Y (C.nabla X Z))
        + (C.nabla Z (C.nabla X Y) - C.nabla Z (C.nabla Y X))
        - C.nabla ⁅X, Y⁆ Z - C.nabla ⁅Y, Z⁆ X - C.nabla ⁅Z, X⁆ Y := by unfold curv; abel
    _ = C.nabla X ⁅Y, Z⁆ + C.nabla Y ⁅Z, X⁆ + C.nabla Z ⁅X, Y⁆
        - C.nabla ⁅X, Y⁆ Z - C.nabla ⁅Y, Z⁆ X - C.nabla ⁅Z, X⁆ Y := by rw [h1, h2, h3]
    _ = (C.nabla X ⁅Y, Z⁆ - C.nabla ⁅Y, Z⁆ X) + (C.nabla Y ⁅Z, X⁆ - C.nabla ⁅Z, X⁆ Y)
        + (C.nabla Z ⁅X, Y⁆ - C.nabla ⁅X, Y⁆ Z) := by abel
    _ = ⁅X, ⁅Y, Z⁆⁆ + ⁅Y, ⁅Z, X⁆⁆ + ⁅Z, ⁅X, Y⁆⁆ := by rw [k1, k2, k3]
    _ = 0 := lie_jacobi X Y Z

/-- The covariant derivative of the curvature in the direction X. -/
def dcurv (X Y Z W : L) : L :=
  C.nabla X (curv C Y Z W) - curv C (C.nabla X Y) Z W - curv C Y (C.nabla X Z) W
    - curv C Y Z (C.nabla X W)

/-- THE SECOND BIANCHI IDENTITY. The cyclic sum of the covariant derivative of the curvature vanishes. -/
theorem second_bianchi (X Y Z W : L) :
    dcurv C X Y Z W + dcurv C Y Z X W + dcurv C Z X Y W = 0 := by
  -- the Jacobi identity, read through the connection
  have J : C.nabla ⁅X, ⁅Y, Z⁆⁆ W + C.nabla ⁅Y, ⁅Z, X⁆⁆ W + C.nabla ⁅Z, ⁅X, Y⁆⁆ W = 0 := by
    rw [← AddMonoidHom.add_apply, ← AddMonoidHom.add_apply, ← map_add, ← map_add, lie_jacobi,
      map_zero, AddMonoidHom.zero_apply]
  -- the triple derivatives cancel in the cyclic sum; what is left is curvature with a bracket or a derivative inside
  have key : dcurv C X Y Z W + dcurv C Y Z X W + dcurv C Z X Y W
        + (C.nabla ⁅X, ⁅Y, Z⁆⁆ W + C.nabla ⁅Y, ⁅Z, X⁆⁆ W + C.nabla ⁅Z, ⁅X, Y⁆⁆ W)
      = -(curv C X ⁅Y, Z⁆ W + curv C Y ⁅Z, X⁆ W + curv C Z ⁅X, Y⁆ W)
        - (curv C (C.nabla X Y) Z W + curv C Y (C.nabla X Z) W + curv C (C.nabla Y Z) X W
          + curv C Z (C.nabla Y X) W + curv C (C.nabla Z X) Y W + curv C X (C.nabla Z Y) W) := by
    unfold dcurv curv
    simp only [map_sub]
    abel
  rw [J, add_zero] at key
  rw [key, ← C.torsion Y Z, ← C.torsion Z X, ← C.torsion X Y, curv_sub_mid, curv_sub_mid, curv_sub_mid,
    curv_antisymm C (C.nabla Y Z) X, curv_antisymm C (C.nabla X Y) Z, curv_antisymm C (C.nabla Z X) Y]
  abel

/-! ## Part III. The hypotheses are not empty -/

section Inhabited
variable {𝔤 : Type*} [LieRing 𝔤] [LieAlgebra ℚ 𝔤]

/-- Half the bracket: a torsion-free connection on every Lie algebra over the rationals. -/
def halfBracket (𝔤 : Type*) [LieRing 𝔤] [LieAlgebra ℚ 𝔤] : Connection 𝔤 where
  nabla := AddMonoidHom.mk' (fun X => AddMonoidHom.mk' (fun Y => (1 / 2 : ℚ) • ⁅X, Y⁆)
      (fun a b => by
        show (1 / 2 : ℚ) • ⁅X, a + b⁆ = (1 / 2 : ℚ) • ⁅X, a⁆ + (1 / 2 : ℚ) • ⁅X, b⁆
        rw [lie_add, smul_add]))
    (fun a b => by
      ext Y
      show (1 / 2 : ℚ) • ⁅a + b, Y⁆ = (1 / 2 : ℚ) • ⁅a, Y⁆ + (1 / 2 : ℚ) • ⁅b, Y⁆
      rw [add_lie, smul_add])
  torsion := fun X Y => by
    show (1 / 2 : ℚ) • ⁅X, Y⁆ - (1 / 2 : ℚ) • ⁅Y, X⁆ = ⁅X, Y⁆
    have h : ⁅Y, X⁆ = -⁅X, Y⁆ := (lie_skew Y X).symm
    rw [h, smul_neg, sub_neg_eq_add, ← add_smul]
    norm_num

theorem halfBracket_apply (X Y : 𝔤) : (halfBracket 𝔤).nabla X Y = (1 / 2 : ℚ) • ⁅X, Y⁆ := rfl

/-- Its curvature is minus a quarter of the double bracket. -/
theorem halfBracket_curv (X Y Z : 𝔤) :
    curv (halfBracket 𝔤) X Y Z = (-(1 / 4) : ℚ) • ⁅⁅X, Y⁆, Z⁆ := by
  unfold curv
  simp only [halfBracket_apply, lie_smul]
  have hj : ⁅⁅X, Y⁆, Z⁆ = ⁅X, ⁅Y, Z⁆⁆ - ⁅Y, ⁅X, Z⁆⁆ := by rw [lie_lie]
  rw [hj, smul_smul, smul_smul]
  module

end Inhabited

/-! ## Part IV. The vector fields of a commutative algebra -/

section VectorFields
variable {𝕜 A : Type*} [CommRing 𝕜] [CommRing A] [Algebra 𝕜 A]

/-- The first Bianchi identity for the derivations of any commutative algebra. -/
theorem first_bianchi_of_vector_fields (C : Connection (Derivation 𝕜 A A)) (X Y Z : Derivation 𝕜 A A) :
    curv C X Y Z + curv C Y Z X + curv C Z X Y = 0 := first_bianchi C X Y Z

/-- The second Bianchi identity for the derivations of any commutative algebra. -/
theorem second_bianchi_of_vector_fields (C : Connection (Derivation 𝕜 A A)) (X Y Z W : Derivation 𝕜 A A) :
    dcurv C X Y Z W + dcurv C Y Z X W + dcurv C Z X Y W = 0 := second_bianchi C X Y Z W

end VectorFields


/-! ## Part V. Functions, a metric, and the linearity of curvature
    A geometry in the form of Lie and Rinehart: a commutative ring A of functions, a Lie ring L of vector fields that
    is a module over A, the action of a field on a function, a torsion-free connection that obeys the Leibniz rule,
    and a metric the connection preserves. Every field below is part of the definition of one of those objects.
    No field is an identity of curvature. -/

structure Geom (A : Type*) [CommRing A] (L : Type*) [LieRing L] [Module A L] where
  /-- A vector field differentiates a function. -/
  act : L → A → A
  act_add : ∀ (X : L) (f h : A), act X (f + h) = act X f + act X h
  act_mul : ∀ (X : L) (f h : A), act X (f * h) = act X f * h + f * act X h
  add_act : ∀ (X Y : L) (f : A), act (X + Y) f = act X f + act Y f
  smul_act : ∀ (f : A) (X : L) (h : A), act (f • X) h = f * act X h
  /-- The bracket acts as the commutator. -/
  lie_act : ∀ (X Y : L) (f : A), act ⁅X, Y⁆ f = act X (act Y f) - act Y (act X f)
  /-- The bracket and multiplication by a function. -/
  bracket_smul : ∀ (X : L) (f : A) (Y : L), ⁅X, f • Y⁆ = act X f • Y + f • ⁅X, Y⁆
  /-- A torsion-free connection. -/
  conn : Connection L
  nabla_smul : ∀ (f : A) (X Y : L), conn.nabla (f • X) Y = f • conn.nabla X Y
  /-- The Leibniz rule. -/
  nabla_leib : ∀ (X : L) (f : A) (Y : L), conn.nabla X (f • Y) = act X f • Y + f • conn.nabla X Y
  /-- The metric. -/
  g : L → L → A
  g_symm : ∀ (X Y : L), g X Y = g Y X
  g_add : ∀ (X Y Z : L), g (X + Y) Z = g X Z + g Y Z
  g_smul : ∀ (f : A) (X Z : L), g (f • X) Z = f * g X Z
  /-- The connection preserves the metric. -/
  compat : ∀ (X Y Z : L), act X (g Y Z) = g (conn.nabla X Y) Z + g Y (conn.nabla X Z)

section Geometry
variable {A : Type*} [CommRing A] {L : Type*} [LieRing L] [Module A L] (G : Geom A L)

theorem act_zero (X : L) : G.act X 0 = 0 := by
  have h := G.act_add X 0 0
  rw [add_zero] at h
  linear_combination -h

theorem act_one (X : L) : G.act X 1 = 0 := by
  have h := G.act_mul X 1 1
  simp only [mul_one, one_mul] at h
  linear_combination -h

theorem act_neg (X : L) (f : A) : G.act X (-f) = - G.act X f := by
  have h := G.act_add X f (-f)
  rw [add_neg_cancel, act_zero] at h
  linear_combination -h

theorem act_sub (X : L) (f h : A) : G.act X (f - h) = G.act X f - G.act X h := by
  rw [sub_eq_add_neg, G.act_add, act_neg]; ring

theorem g_neg_left (X Z : L) : G.g (-X) Z = - G.g X Z := by
  have h := G.g_smul (-1) X Z
  rw [neg_one_smul] at h
  rw [h]; ring

theorem g_zero_left (Z : L) : G.g 0 Z = 0 := by
  have h := G.g_smul 0 (0 : L) Z
  rw [zero_smul, zero_mul] at h
  exact h

theorem g_sub_left (X Y Z : L) : G.g (X - Y) Z = G.g X Z - G.g Y Z := by
  rw [sub_eq_add_neg, G.g_add, g_neg_left]; ring

theorem g_add_right (X Y Z : L) : G.g X (Y + Z) = G.g X Y + G.g X Z := by
  rw [G.g_symm, G.g_add, G.g_symm Y, G.g_symm Z]

theorem g_smul_right (f : A) (X Z : L) : G.g X (f • Z) = f * G.g X Z := by
  rw [G.g_symm, G.g_smul, G.g_symm]

theorem smul_bracket (f : A) (X Y : L) : ⁅f • X, Y⁆ = f • ⁅X, Y⁆ - G.act Y f • X := by
  have h := G.bracket_smul Y f X
  calc ⁅f • X, Y⁆ = -⁅Y, f • X⁆ := (lie_skew _ _).symm
    _ = -(G.act Y f • X + f • ⁅Y, X⁆) := by rw [h]
    _ = f • ⁅X, Y⁆ - G.act Y f • X := by rw [← lie_skew X Y]; module

/-- Curvature is additive in each of its three arguments. -/
theorem curv_add_left (X X' Y Z : L) :
    curv G.conn (X + X') Y Z = curv G.conn X Y Z + curv G.conn X' Y Z := by
  unfold curv; simp only [map_add, AddMonoidHom.add_apply, add_lie]; abel

theorem curv_add_mid (X Y Y' Z : L) :
    curv G.conn X (Y + Y') Z = curv G.conn X Y Z + curv G.conn X Y' Z := by
  unfold curv; simp only [map_add, AddMonoidHom.add_apply, lie_add]; abel

theorem curv_add_right (X Y Z Z' : L) :
    curv G.conn X Y (Z + Z') = curv G.conn X Y Z + curv G.conn X Y Z' := by
  unfold curv; simp only [map_add]; abel

/-- CURVATURE IS A TENSOR: it is linear over functions in each argument. This is proved, from the Leibniz rule and
    from the bracket acting as the commutator. -/
theorem curv_smul_left (f : A) (X Y Z : L) : curv G.conn (f • X) Y Z = f • curv G.conn X Y Z := by
  unfold curv
  simp only [smul_bracket G, map_sub, AddMonoidHom.sub_apply, G.nabla_smul, G.nabla_leib]
  module

theorem curv_smul_mid (f : A) (X Y Z : L) : curv G.conn X (f • Y) Z = f • curv G.conn X Y Z := by
  rw [curv_antisymm, curv_smul_left, curv_antisymm G.conn Y X Z]
  module

theorem curv_smul_right (f : A) (X Y Z : L) : curv G.conn X Y (f • Z) = f • curv G.conn X Y Z := by
  unfold curv
  simp only [G.nabla_leib, map_add, G.lie_act]
  module

/-- The curvature with its last index lowered. -/
def Rm (X Y Z W : L) : A := G.g (curv G.conn X Y Z) W

theorem Rm_antisymm12 (X Y Z W : L) : Rm G X Y Z W = - Rm G Y X Z W := by
  unfold Rm; rw [curv_antisymm, g_neg_left]

/-- THE LOWERED CURVATURE IS ANTISYMMETRIC IN ITS LAST PAIR. From the metric being preserved; no division. -/
theorem Rm_antisymm34 (X Y Z W : L) : Rm G X Y Z W + Rm G X Y W Z = 0 := by
  unfold Rm curv
  simp only [g_sub_left]
  have c1 := G.compat X (G.conn.nabla Y Z) W
  have c2 := G.compat X (G.conn.nabla Y W) Z
  have c3 := G.compat Y (G.conn.nabla X Z) W
  have c4 := G.compat Y (G.conn.nabla X W) Z
  have c5 := G.compat ⁅X, Y⁆ Z W
  have s5 := G.g_symm Z (G.conn.nabla ⁅X, Y⁆ W)
  have t1 := G.g_symm (G.conn.nabla Y Z) (G.conn.nabla X W)
  have t2 := G.g_symm (G.conn.nabla Y W) (G.conn.nabla X Z)
  have la := G.lie_act X Y (G.g Z W)
  have h6 : G.act Y (G.g Z W) = G.g (G.conn.nabla Y Z) W + G.g (G.conn.nabla Y W) Z := by
    rw [G.compat, G.g_symm Z]
  have h7 : G.act X (G.g Z W) = G.g (G.conn.nabla X Z) W + G.g (G.conn.nabla X W) Z := by
    rw [G.compat, G.g_symm Z]
  have d6 : G.act X (G.act Y (G.g Z W))
      = G.act X (G.g (G.conn.nabla Y Z) W) + G.act X (G.g (G.conn.nabla Y W) Z) := by rw [h6, G.act_add]
  have d7 : G.act Y (G.act X (G.g Z W))
      = G.act Y (G.g (G.conn.nabla X Z) W) + G.act Y (G.g (G.conn.nabla X W) Z) := by rw [h7, G.act_add]
  linear_combination (-c1) - c2 + c3 + c4 + c5 + s5 - t1 - t2 - la - d6 + d7

/-- The covariant derivative of the lowered curvature. -/
def dRm (X Y Z W V : L) : A :=
  G.act X (Rm G Y Z W V) - Rm G (G.conn.nabla X Y) Z W V - Rm G Y (G.conn.nabla X Z) W V
    - Rm G Y Z (G.conn.nabla X W) V - Rm G Y Z W (G.conn.nabla X V)

theorem dRm_eq (X Y Z W V : L) : dRm G X Y Z W V = G.g (dcurv G.conn X Y Z W) V := by
  unfold dRm Rm dcurv
  simp only [g_sub_left]
  have c := G.compat X (curv G.conn Y Z W) V
  linear_combination c

/-- THE SECOND BIANCHI IDENTITY for the lowered curvature. -/
theorem second_bianchi_Rm (X Y Z W V : L) :
    dRm G X Y Z W V + dRm G Y Z X W V + dRm G Z X Y W V = 0 := by
  rw [dRm_eq, dRm_eq, dRm_eq, ← G.g_add, ← G.g_add, second_bianchi, g_zero_left]

end Geometry


/-! ## Part VI. A frame, the Ricci curvature, and the contracted identity
    An orthonormal frame: finitely many fields, orthogonal, each of square plus or minus one, in which every field
    expands. The fields of `Frame` say that and nothing about curvature. -/

section Contracted
variable {A : Type*} [CommRing A] {L : Type*} [LieRing L] [Module A L] (G : Geom A L)
variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- The sign plus one or minus one, as a function. -/
def sgn (A : Type*) [CommRing A] (b : Bool) : A := if b then 1 else -1

structure Frame (G : Geom A L) (ι : Type*) [Fintype ι] [DecidableEq ι] where
  e : ι → L
  pos : ι → Bool
  ortho : ∀ i j, G.g (e i) (e j) = if i = j then sgn A (pos i) else 0
  complete : ∀ X : L, X = ∑ i, (sgn A (pos i) * G.g X (e i)) • e i

variable (F : Frame G ι)

/-- The sign of the i-th field of the frame. -/
def Frame.eps {G : Geom A L} (F : Frame G ι) (i : ι) : A := sgn A (F.pos i)

theorem act_eps (X : L) (i : ι) : G.act X (F.eps i) = 0 := by
  unfold Frame.eps sgn
  split
  · exact act_one G X
  · rw [act_neg, act_one, neg_zero]

theorem act_eps_mul (X : L) (i : ι) (f : A) : G.act X (F.eps i * f) = F.eps i * G.act X f := by
  rw [G.act_mul, act_eps, zero_mul, zero_add]

omit [Fintype ι] in
theorem act_sum (X : L) (s : Finset ι) (f : ι → A) : G.act X (∑ i ∈ s, f i) = ∑ i ∈ s, G.act X (f i) := by
  classical
  refine Finset.induction_on s ?_ ?_
  · rw [Finset.sum_empty, Finset.sum_empty]; exact act_zero G X
  · intro a s ha ih
    rw [Finset.sum_insert ha, Finset.sum_insert ha, G.act_add, ih]

/-- A form in two fields that is linear over functions in each. -/
structure IsBilin (B : L → L → A) : Prop where
  add_left : ∀ U U' V, B (U + U') V = B U V + B U' V
  smul_left : ∀ (f : A) U V, B (f • U) V = f * B U V
  add_right : ∀ U V V', B U (V + V') = B U V + B U V'
  smul_right : ∀ (f : A) U V, B U (f • V) = f * B U V

omit [Fintype ι] in
theorem IsBilin.sum_left {B : L → L → A} (hB : IsBilin B) (s : Finset ι) (c : ι → A) (v : ι → L) (W : L) :
    B (∑ i ∈ s, c i • v i) W = ∑ i ∈ s, c i * B (v i) W := by
  classical
  refine Finset.induction_on s ?_ ?_
  · rw [Finset.sum_empty, Finset.sum_empty]
    have h := hB.smul_left 0 (0 : L) W
    rw [zero_smul, zero_mul] at h
    exact h
  · intro a s ha ih
    rw [Finset.sum_insert ha, Finset.sum_insert ha, hB.add_left, hB.smul_left, ih]

omit [Fintype ι] in
theorem IsBilin.sum_right {B : L → L → A} (hB : IsBilin B) (s : Finset ι) (c : ι → A) (v : ι → L) (W : L) :
    B W (∑ i ∈ s, c i • v i) = ∑ i ∈ s, c i * B W (v i) := by
  classical
  refine Finset.induction_on s ?_ ?_
  · rw [Finset.sum_empty, Finset.sum_empty]
    have h := hB.smul_right 0 W (0 : L)
    rw [zero_smul, zero_mul] at h
    exact h
  · intro a s ha ih
    rw [Finset.sum_insert ha, Finset.sum_insert ha, hB.add_right, hB.smul_right, ih]

/-- The connection turns the frame by an antisymmetric array: the metric is preserved and the frame's squares are
    constants. -/
theorem frame_turn_antisymm (X : L) (a c : ι) :
    G.g (G.conn.nabla X (F.e a)) (F.e c) + G.g (G.conn.nabla X (F.e c)) (F.e a) = 0 := by
  have h := G.compat X (F.e a) (F.e c)
  have h0 : G.act X (G.g (F.e a) (F.e c)) = 0 := by
    rw [F.ortho]
    split
    · exact act_eps G F X a
    · exact act_zero G X
  rw [h0, G.g_symm (F.e a) (G.conn.nabla X (F.e c))] at h
  linear_combination -h

/-- A TRACE COMMUTES WITH THE COVARIANT DERIVATIVE. For every bilinear form, the terms in which the derivative falls
    on the frame cancel in the trace. -/
theorem trace_commute {B : L → L → A} (hB : IsBilin B) (X : L) :
    ∑ a, F.eps a * (B (G.conn.nabla X (F.e a)) (F.e a) + B (F.e a) (G.conn.nabla X (F.e a))) = 0 := by
  have h1 : ∀ a, B (G.conn.nabla X (F.e a)) (F.e a)
      = ∑ c, (F.eps c * G.g (G.conn.nabla X (F.e a)) (F.e c)) * B (F.e c) (F.e a) := by
    intro a
    have hx := F.complete (G.conn.nabla X (F.e a))
    calc B (G.conn.nabla X (F.e a)) (F.e a)
        = B (∑ c, (sgn A (F.pos c) * G.g (G.conn.nabla X (F.e a)) (F.e c)) • F.e c) (F.e a) := by rw [← hx]
      _ = _ := hB.sum_left _ _ _ _
  have h2 : ∀ a, B (F.e a) (G.conn.nabla X (F.e a))
      = ∑ c, (F.eps c * G.g (G.conn.nabla X (F.e a)) (F.e c)) * B (F.e a) (F.e c) := by
    intro a
    have hx := F.complete (G.conn.nabla X (F.e a))
    calc B (F.e a) (G.conn.nabla X (F.e a))
        = B (F.e a) (∑ c, (sgn A (F.pos c) * G.g (G.conn.nabla X (F.e a)) (F.e c)) • F.e c) := by rw [← hx]
      _ = _ := hB.sum_right _ _ _ _
  have step : ∑ a, F.eps a * (B (G.conn.nabla X (F.e a)) (F.e a) + B (F.e a) (G.conn.nabla X (F.e a)))
      = (∑ a, ∑ c, F.eps a * (F.eps c * G.g (G.conn.nabla X (F.e a)) (F.e c) * B (F.e c) (F.e a)))
        + ∑ a, ∑ c, F.eps a * (F.eps c * G.g (G.conn.nabla X (F.e a)) (F.e c) * B (F.e a) (F.e c)) := by
    rw [← Finset.sum_add_distrib]
    apply Finset.sum_congr rfl
    intro a _
    rw [h1 a, h2 a, mul_add, Finset.mul_sum, Finset.mul_sum]
  rw [step, Finset.sum_comm, ← Finset.sum_add_distrib]
  apply Finset.sum_eq_zero
  intro a _
  rw [← Finset.sum_add_distrib]
  apply Finset.sum_eq_zero
  intro c _
  have h := frame_turn_antisymm G F X a c
  linear_combination (F.eps a * F.eps c * B (F.e a) (F.e c)) * h

/-- The Ricci curvature: the trace of the curvature over its first and last arguments. -/
def Ric (Y Z : L) : A := ∑ i, F.eps i * Rm G (F.e i) Y Z (F.e i)

/-- The scalar curvature: the trace of the Ricci curvature. -/
def Scal : A := ∑ j, F.eps j * Ric G F (F.e j) (F.e j)

theorem Rm_bilin_outer (Y Z : L) : IsBilin (fun U V => Rm G U Y Z V) where
  add_left := fun U U' V => by show Rm G (U + U') Y Z V = _; unfold Rm; rw [curv_add_left, G.g_add]
  smul_left := fun f U V => by show Rm G (f • U) Y Z V = _; unfold Rm; rw [curv_smul_left, G.g_smul]
  add_right := fun U V V' => by show Rm G U Y Z (V + V') = _; unfold Rm; rw [g_add_right]
  smul_right := fun f U V => by show Rm G U Y Z (f • V) = _; unfold Rm; rw [g_smul_right]

theorem Ric_bilin : IsBilin (Ric G F) where
  add_left := fun U U' V => by
    unfold Ric Rm
    rw [← Finset.sum_add_distrib]
    apply Finset.sum_congr rfl
    intro i _
    rw [curv_add_mid, G.g_add]; ring
  smul_left := fun f U V => by
    unfold Ric Rm
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro i _
    rw [curv_smul_mid, G.g_smul]; ring
  add_right := fun U V V' => by
    unfold Ric Rm
    rw [← Finset.sum_add_distrib]
    apply Finset.sum_congr rfl
    intro i _
    rw [curv_add_right, G.g_add]; ring
  smul_right := fun f U V => by
    unfold Ric Rm
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro i _
    rw [curv_smul_right, G.g_smul]; ring

/-- The covariant derivative of the Ricci curvature. -/
def dRic (X Y Z : L) : A :=
  G.act X (Ric G F Y Z) - Ric G F (G.conn.nabla X Y) Z - Ric G F Y (G.conn.nabla X Z)

/-- The derivative of the trace is the trace of the derivative. -/
theorem dRic_eq (X Y Z : L) : dRic G F X Y Z = ∑ b, F.eps b * dRm G X (F.e b) Y Z (F.e b) := by
  have tc := trace_commute G F (Rm_bilin_outer G Y Z) X
  simp only [mul_add, Finset.sum_add_distrib] at tc
  unfold dRic Ric dRm
  rw [act_sum]
  simp only [act_eps_mul, mul_sub, Finset.sum_sub_distrib]
  linear_combination tc

/-- The derivative of the scalar curvature is the trace of the derivative of the Ricci curvature. -/
theorem dScal_eq (Z : L) : ∑ a, F.eps a * dRic G F Z (F.e a) (F.e a) = G.act Z (Scal G F) := by
  have tc := trace_commute G F (Ric_bilin G F) Z
  simp only [mul_add, Finset.sum_add_distrib] at tc
  unfold Scal dRic
  rw [act_sum]
  simp only [act_eps_mul, mul_sub, Finset.sum_sub_distrib]
  linear_combination -tc

theorem dRm_antisymm12 (X Y Z W V : L) : dRm G X Y Z W V = - dRm G X Z Y W V := by
  unfold dRm
  rw [Rm_antisymm12 G Y Z W V, Rm_antisymm12 G (G.conn.nabla X Y) Z W V, Rm_antisymm12 G Y (G.conn.nabla X Z) W V,
    Rm_antisymm12 G Y Z (G.conn.nabla X W) V, Rm_antisymm12 G Y Z W (G.conn.nabla X V), act_neg]
  ring

theorem dRm_antisymm34 (X Y Z W V : L) : dRm G X Y Z W V + dRm G X Y Z V W = 0 := by
  unfold dRm
  have h := Rm_antisymm34 G Y Z W V
  have hA : G.act X (Rm G Y Z W V) + G.act X (Rm G Y Z V W) = 0 := by rw [← G.act_add, h, act_zero]
  have k1 := Rm_antisymm34 G (G.conn.nabla X Y) Z W V
  have k2 := Rm_antisymm34 G Y (G.conn.nabla X Z) W V
  have k3 := Rm_antisymm34 G Y Z (G.conn.nabla X W) V
  have k4 := Rm_antisymm34 G Y Z W (G.conn.nabla X V)
  linear_combination hA - k1 - k2 - k3 - k4

/-- The divergence of the Ricci curvature. -/
def divRic (Z : L) : A := ∑ a, F.eps a * dRic G F (F.e a) Z (F.e a)

/-- THE CONTRACTED BIANCHI IDENTITY. Twice the divergence of the Ricci curvature is the derivative of the scalar
    curvature. Proved from the second Bianchi identity by two traces; no division. -/
theorem contracted_bianchi (Z : L) : 2 * divRic G F Z = G.act Z (Scal G F) := by
  have sb : ∀ a b, dRm G (F.e a) (F.e b) Z (F.e a) (F.e b) + dRm G (F.e b) Z (F.e a) (F.e a) (F.e b)
      + dRm G Z (F.e a) (F.e b) (F.e a) (F.e b) = 0 := fun a b => second_bianchi_Rm G _ _ _ _ _
  have H0 : (∑ a, ∑ b, F.eps a * F.eps b * dRm G (F.e a) (F.e b) Z (F.e a) (F.e b))
      + (∑ a, ∑ b, F.eps a * F.eps b * dRm G (F.e b) Z (F.e a) (F.e a) (F.e b))
      + (∑ a, ∑ b, F.eps a * F.eps b * dRm G Z (F.e a) (F.e b) (F.e a) (F.e b)) = 0 := by
    rw [← Finset.sum_add_distrib, ← Finset.sum_add_distrib]
    apply Finset.sum_eq_zero
    intro a _
    rw [← Finset.sum_add_distrib, ← Finset.sum_add_distrib]
    apply Finset.sum_eq_zero
    intro b _
    rw [← mul_add, ← mul_add, sb a b, mul_zero]
  have E1 : (∑ a, ∑ b, F.eps a * F.eps b * dRm G (F.e a) (F.e b) Z (F.e a) (F.e b)) = divRic G F Z := by
    unfold divRic
    apply Finset.sum_congr rfl
    intro a _
    rw [dRic_eq, Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro b _
    ring
  have E2 : (∑ a, ∑ b, F.eps a * F.eps b * dRm G (F.e b) Z (F.e a) (F.e a) (F.e b)) = divRic G F Z := by
    rw [Finset.sum_comm]
    unfold divRic
    apply Finset.sum_congr rfl
    intro b _
    rw [dRic_eq, Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro a _
    have h1 := dRm_antisymm12 G (F.e b) Z (F.e a) (F.e a) (F.e b)
    have h2 := dRm_antisymm34 G (F.e b) (F.e a) Z (F.e a) (F.e b)
    linear_combination (F.eps a * F.eps b) * h1 - (F.eps a * F.eps b) * h2
  have E3 : (∑ a, ∑ b, F.eps a * F.eps b * dRm G Z (F.e a) (F.e b) (F.e a) (F.e b))
      = - G.act Z (Scal G F) := by
    rw [← dScal_eq, ← Finset.sum_neg_distrib]
    apply Finset.sum_congr rfl
    intro a _
    rw [dRic_eq, Finset.mul_sum, ← Finset.sum_neg_distrib]
    apply Finset.sum_congr rfl
    intro b _
    have h1 := dRm_antisymm12 G Z (F.e a) (F.e b) (F.e a) (F.e b)
    linear_combination (F.eps a * F.eps b) * h1
  rw [E1, E2, E3] at H0
  linear_combination H0

end Contracted

/-! ## Part VI-b. Every contraction of the curvature is the Ricci curvature, or the scalar, or nothing

RATIONALE. The law is taken in the family a Ric + b Scal g + c g. That every conserved second-order law lies in the
family is Lovelock's theorem, cited. This part proves the piece of it that is plain algebra: a symmetric law made by
contracting the curvature with the metric can only be a multiple of Ric, and a scalar made by contracting it fully
can only be a multiple of Scal. There is nothing else to build a law from.
DESIGN. The four slots of the curvature can be paired in six ways; each is computed. The pair symmetry of the
curvature is derived from the first Bianchi identity and the two antisymmetries by one explicit combination.
RISK. That every invariant linear law is a combination of contractions is Weyl's first fundamental theorem for the
orthogonal group, cited and not proved here. The pair symmetry needs a ring in which 2 x = 0 gives x = 0. -/
section Contractions
variable {A : Type*} [CommRing A] {L : Type*} [LieRing L] [Module A L] (G : Geom A L)
variable {ι : Type*} [Fintype ι] [DecidableEq ι] (F : Frame G ι)

/-- The first Bianchi identity, with all four slots. -/
theorem Rm_bianchi (X Y Z W : L) : Rm G X Y Z W + Rm G Y Z X W + Rm G Z X Y W = 0 := by
  unfold Rm
  rw [← G.g_add, ← G.g_add, first_bianchi, g_zero_left]

/-- Twice the pair symmetry: an explicit combination of the Bianchi identity and the two antisymmetries. -/
theorem two_pair_symm (X Y Z W : L) : 2 * Rm G X Y Z W = 2 * Rm G Z W X Y := by
  linear_combination
    Rm_antisymm34 G X Y Z W + Rm_bianchi G X Y Z W - Rm_bianchi G X Y W Z - Rm_antisymm12 G X Z Y W
    + Rm_antisymm34 G X Z Y W - Rm_bianchi G X Z W Y + Rm_antisymm12 G X W Y Z - Rm_antisymm34 G X W Y Z
    + Rm_antisymm12 G X W Z Y - Rm_antisymm34 G Y Z X W + Rm_bianchi G Y Z W X + Rm_antisymm34 G Y W X Z
    - Rm_antisymm12 G Y W Z X - Rm_antisymm34 G Z W X Y

/-- A ring with no 2-torsion. -/
def NoTwoTorsion (A : Type*) [CommRing A] : Prop := ∀ x : A, 2 * x = 0 → x = 0

/-- THE PAIR SYMMETRY OF THE CURVATURE. -/
theorem pair_symm (h2 : NoTwoTorsion A) (X Y Z W : L) : Rm G X Y Z W = Rm G Z W X Y := by
  have h := two_pair_symm G X Y Z W
  have : 2 * (Rm G X Y Z W - Rm G Z W X Y) = 0 := by linear_combination h
  exact sub_eq_zero.mp (h2 _ this)

/-- The Ricci curvature is symmetric. -/
theorem Ric_symm (h2 : NoTwoTorsion A) (Y Z : L) : Ric G F Y Z = Ric G F Z Y := by
  unfold Ric
  apply Finset.sum_congr rfl
  intro i _
  have p := pair_symm G h2 (F.e i) Y Z (F.e i)
  have a := Rm_antisymm12 G Z (F.e i) (F.e i) Y
  have b := Rm_antisymm34 G (F.e i) Z (F.e i) Y
  rw [p, a]
  linear_combination -(F.eps i) * b

/-- Slots one and two: nothing. -/
theorem contract_12 (Y Z : L) : ∑ i, F.eps i * Rm G (F.e i) (F.e i) Y Z = 0 := by
  apply Finset.sum_eq_zero
  intro i _
  have h : curv G.conn (F.e i) (F.e i) Y = 0 := by
    unfold curv
    rw [lie_self, map_zero]
    simp
  unfold Rm
  rw [h, g_zero_left, mul_zero]

/-- Slots three and four: nothing. -/
theorem contract_34 (h2 : NoTwoTorsion A) (Y Z : L) : ∑ i, F.eps i * Rm G Y Z (F.e i) (F.e i) = 0 := by
  apply Finset.sum_eq_zero
  intro i _
  have a := Rm_antisymm34 G Y Z (F.e i) (F.e i)
  have : Rm G Y Z (F.e i) (F.e i) = 0 := h2 _ (by linear_combination a)
  rw [this, mul_zero]

/-- Slots one and four: the Ricci curvature, by definition. -/
theorem contract_14 (Y Z : L) : ∑ i, F.eps i * Rm G (F.e i) Y Z (F.e i) = Ric G F Y Z := rfl

/-- Slots one and three: minus the Ricci curvature. -/
theorem contract_13 (Y Z : L) : ∑ i, F.eps i * Rm G (F.e i) Y (F.e i) Z = - Ric G F Y Z := by
  unfold Ric
  rw [← Finset.sum_neg_distrib]
  apply Finset.sum_congr rfl
  intro i _
  linear_combination F.eps i * Rm_antisymm34 G (F.e i) Y (F.e i) Z

/-- Slots two and four: minus the Ricci curvature. -/
theorem contract_24 (Y Z : L) : ∑ i, F.eps i * Rm G Y (F.e i) Z (F.e i) = - Ric G F Y Z := by
  unfold Ric
  rw [← Finset.sum_neg_distrib]
  apply Finset.sum_congr rfl
  intro i _
  linear_combination F.eps i * Rm_antisymm12 G Y (F.e i) Z (F.e i)

/-- Slots two and three: the Ricci curvature. -/
theorem contract_23 (Y Z : L) : ∑ i, F.eps i * Rm G Y (F.e i) (F.e i) Z = Ric G F Y Z := by
  unfold Ric
  apply Finset.sum_congr rfl
  intro i _
  linear_combination F.eps i * Rm_antisymm12 G Y (F.e i) (F.e i) Z - F.eps i * Rm_antisymm34 G (F.e i) Y (F.e i) Z

/-- THE FULL CONTRACTIONS. Pairing the slots (14)(23) gives the scalar curvature, (13)(24) gives minus it, and
(12)(34) gives nothing. -/
theorem full_contract_14_23 : ∑ j, F.eps j * ∑ i, F.eps i * Rm G (F.e i) (F.e j) (F.e j) (F.e i) = Scal G F := rfl

theorem full_contract_13_24 : ∑ j, F.eps j * ∑ i, F.eps i * Rm G (F.e i) (F.e j) (F.e i) (F.e j) = - Scal G F := by
  unfold Scal
  rw [← Finset.sum_neg_distrib]
  apply Finset.sum_congr rfl
  intro j _
  rw [contract_13]
  ring

theorem full_contract_12_34 : ∑ j, F.eps j * ∑ i, F.eps i * Rm G (F.e i) (F.e i) (F.e j) (F.e j) = 0 := by
  apply Finset.sum_eq_zero
  intro j _
  rw [contract_12, mul_zero]
end Contractions


/-! ## Part VII. The family of laws, and what conservation forces
    The family a·Ric + b·Scal·g + c·g, with a, b and c constants. Its divergence is computed, and conservation on a
    geometry whose scalar curvature is not constant forces a + 2b = 0. The term in c is free. -/

section Forcing
variable {A : Type*} [CommRing A] {L : Type*} [LieRing L] [Module A L] (G : Geom A L)
variable {ι : Type*} [Fintype ι] [DecidableEq ι] (F : Frame G ι)

/-- A constant: a function every field differentiates to zero. -/
def Const (c : A) : Prop := ∀ X : L, G.act X c = 0

theorem const_one : Const G (1 : A) := fun X => act_one G X

theorem const_add {a b : A} (ha : Const G a) (hb : Const G b) : Const G (a + b) := fun X => by
  rw [G.act_add, ha X, hb X, add_zero]

theorem const_neg {a : A} (ha : Const G a) : Const G (-a) := fun X => by
  rw [act_neg, ha X, neg_zero]

omit [Fintype ι] in
theorem act_sum_field (s : Finset ι) (c : ι → A) (v : ι → L) (f : A) :
    G.act (∑ i ∈ s, c i • v i) f = ∑ i ∈ s, c i * G.act (v i) f := by
  classical
  refine Finset.induction_on s ?_ ?_
  · rw [Finset.sum_empty, Finset.sum_empty]
    have h := G.smul_act 0 (0 : L) f
    rw [zero_smul, zero_mul] at h
    exact h
  · intro a s ha ih
    rw [Finset.sum_insert ha, Finset.sum_insert ha, G.add_act, G.smul_act, ih]

/-- A field differentiates a function through its components in the frame. -/
theorem act_in_frame (Z : L) (f : A) :
    G.act Z f = ∑ i, (F.eps i * G.g Z (F.e i)) * G.act (F.e i) f := by
  calc G.act Z f = G.act (∑ i, (sgn A (F.pos i) * G.g Z (F.e i)) • F.e i) f := by rw [← F.complete Z]
    _ = _ := act_sum_field G _ _ _ _

/-- The law with coefficients a, b, c. -/
def Law (a b c : A) (Y Z : L) : A := a * Ric G F Y Z + b * (Scal G F * G.g Y Z) + c * G.g Y Z

/-- Its covariant derivative. -/
def dLaw (a b c : A) (X Y Z : L) : A :=
  G.act X (Law G F a b c Y Z) - Law G F a b c (G.conn.nabla X Y) Z - Law G F a b c Y (G.conn.nabla X Z)

/-- Its divergence. -/
def divLaw (a b c : A) (Z : L) : A := ∑ i, F.eps i * dLaw G F a b c (F.e i) Z (F.e i)

theorem dLaw_eq {a b c : A} (ha : Const G a) (hb : Const G b) (hc : Const G c) (X Y Z : L) :
    dLaw G F a b c X Y Z = a * dRic G F X Y Z + b * (G.act X (Scal G F) * G.g Y Z) := by
  unfold dLaw Law dRic
  simp only [G.act_add, G.act_mul, ha X, hb X, hc X]
  have cp := G.compat X Y Z
  linear_combination (b * Scal G F + c) * cp

/-- THE DIVERGENCE OF THE FAMILY. Twice the divergence of the law is (a + 2b) times the derivative of the scalar
    curvature. The term in c does not appear. -/
theorem twice_div_law {a b c : A} (ha : Const G a) (hb : Const G b) (hc : Const G c) (Z : L) :
    2 * divLaw G F a b c Z = (a + 2 * b) * G.act Z (Scal G F) := by
  have cb := contracted_bianchi G F Z
  have hsum : divLaw G F a b c Z = a * divRic G F Z + b * G.act Z (Scal G F) := by
    unfold divLaw divRic
    rw [act_in_frame G F Z (Scal G F), Finset.mul_sum, Finset.mul_sum, ← Finset.sum_add_distrib]
    apply Finset.sum_congr rfl
    intro i _
    rw [dLaw_eq G F ha hb hc, G.g_symm Z (F.e i)]
    ring
  rw [hsum]
  linear_combination a * cb

/-- CONSERVATION FORCES THE RATIO. On a geometry where the scalar curvature is not constant in some direction, a law
    of the family whose divergence vanishes has a + 2b = 0. -/
theorem conservation_forces_the_ratio [NoZeroDivisors A] {a b c : A}
    (ha : Const G a) (hb : Const G b) (hc : Const G c)
    (hcons : ∀ Z : L, divLaw G F a b c Z = 0) (Z₀ : L) (hne : G.act Z₀ (Scal G F) ≠ 0) :
    a + 2 * b = 0 := by
  have h := twice_div_law G F ha hb hc Z₀
  rw [hcons Z₀, mul_zero] at h
  rcases mul_eq_zero.mp h.symm with h0 | h0
  · exact h0
  · exact absurd h0 hne

/-- AND THE FORCED LAW IS CONSERVED, with the term in c free: where a + 2b = 0, twice the divergence vanishes on
    every geometry and in every direction. -/
theorem the_forced_law_is_conserved {a b c : A} (ha : Const G a) (hb : Const G b) (hc : Const G c)
    (hab : a + 2 * b = 0) (Z : L) : 2 * divLaw G F a b c Z = 0 := by
  rw [twice_div_law G F ha hb hc Z, hab, zero_mul]

/-- EINSTEIN'S LAW IS CONSERVED. Twice the Ricci curvature minus the scalar curvature times the metric, with any
    constant multiple of the metric added, has no divergence. -/
theorem einstein_law_is_conserved {c : A} (hc : Const G c) (Z : L) :
    2 * divLaw G F (1 + 1) (-1) c Z = 0 :=
  the_forced_law_is_conserved G F (const_add G (const_one G) (const_one G)) (const_neg G (const_one G)) hc
    (by ring) Z

end Forcing

/-! ## Part VII-b. The source is conserved: a theorem for the scalar field

RATIONALE. The forcing theorem takes the conservation of the law as its hypothesis. For that hypothesis not to stand
bare, the source side must be shown conserved by the matter's own equation. Here it is proved for the scalar field:
the divergence of its stress tensor is the field equation times the gradient. No conservation is assumed.
DESIGN. T2 is twice the stress tensor, so that no division by two is needed in a general ring.
RISK. One matter model is treated. The statement for all matter needs an action principle and is not formalised. -/
section Matter
variable {A : Type*} [CommRing A] {L : Type*} [LieRing L] [Module A L] (G : Geom A L)
variable {ι : Type*} [Fintype ι] [DecidableEq ι] (F : Frame G ι) (φ μ : A)

theorem act_two (X : L) : G.act X (2 : A) = 0 := by
  have h : (2 : A) = 1 + 1 := by norm_num
  rw [h, G.act_add, act_one, add_zero]

/-- The second covariant derivative of a function. -/
def Hess (X Y : L) : A := G.act X (G.act Y φ) - G.act (G.conn.nabla X Y) φ

/-- It is symmetric, because the connection has no torsion. -/
theorem Hess_symm (X Y : L) : Hess G φ X Y = Hess G φ Y X := by
  unfold Hess
  have t : G.conn.nabla X Y = ⁅X, Y⁆ + G.conn.nabla Y X := sub_eq_iff_eq_add.mp (G.conn.torsion X Y)
  rw [t, G.add_act, G.lie_act]
  ring

/-- The wave operator. -/
def Box : A := ∑ a, F.eps a * Hess G φ (F.e a) (F.e a)
/-- The squared gradient. -/
def Nrm : A := ∑ a, F.eps a * (G.act (F.e a) φ * G.act (F.e a) φ)
/-- Twice the stress tensor of the scalar field with mass term μ. -/
def T2 (Y Z : L) : A := 2 * (G.act Y φ * G.act Z φ) - G.g Y Z * (Nrm G F φ + μ * (φ * φ))
/-- Its covariant derivative. -/
def dT2 (X Y Z : L) : A :=
  G.act X (T2 G F φ μ Y Z) - T2 G F φ μ (G.conn.nabla X Y) Z - T2 G F φ μ Y (G.conn.nabla X Z)
/-- Its divergence. -/
def divT2 (Z : L) : A := ∑ a, F.eps a * dT2 G F φ μ (F.e a) Z (F.e a)

theorem dphi_bilin : IsBilin (fun U V : L => G.act U φ * G.act V φ) where
  add_left U U' V := by simp only [G.add_act]; ring
  smul_left f U V := by simp only [G.smul_act]; ring
  add_right U V V' := by simp only [G.add_act]; ring
  smul_right f U V := by simp only [G.smul_act]; ring

theorem dT2_eq (hμ : Const G μ) (X Y Z : L) :
    dT2 G F φ μ X Y Z = 2 * (Hess G φ X Y * G.act Z φ) + 2 * (G.act Y φ * Hess G φ X Z)
      - G.g Y Z * (G.act X (Nrm G F φ) + μ * (2 * (φ * G.act X φ))) := by
  unfold dT2 T2 Hess
  simp only [act_sub, G.act_mul, G.act_add, act_two, hμ X]
  have cp := G.compat X Y Z
  linear_combination (-(Nrm G F φ + μ * (φ * φ))) * cp

/-- The derivative of the squared gradient. The terms in which the derivative falls on the frame cancel. -/
theorem act_Nrm (Z : L) :
    G.act Z (Nrm G F φ) = 2 * ∑ a, F.eps a * (G.act (F.e a) φ * Hess G φ (F.e a) Z) := by
  have tc : ∑ a, F.eps a * (G.act (G.conn.nabla Z (F.e a)) φ * G.act (F.e a) φ
      + G.act (F.e a) φ * G.act (G.conn.nabla Z (F.e a)) φ) = 0 := trace_commute G F (dphi_bilin G φ) Z
  unfold Nrm
  rw [act_sum, Finset.mul_sum]
  have h : ∀ a ∈ (Finset.univ : Finset ι), G.act Z (F.eps a * (G.act (F.e a) φ * G.act (F.e a) φ))
      = 2 * (F.eps a * (G.act (F.e a) φ * Hess G φ (F.e a) Z))
        + F.eps a * (G.act (G.conn.nabla Z (F.e a)) φ * G.act (F.e a) φ
          + G.act (F.e a) φ * G.act (G.conn.nabla Z (F.e a)) φ) := by
    intro a _
    rw [act_eps_mul, G.act_mul, Hess_symm G φ (F.e a) Z]
    unfold Hess
    ring
  rw [Finset.sum_congr rfl h, Finset.sum_add_distrib, tc, add_zero]

/-- THE DIVERGENCE OF THE STRESS TENSOR IS THE FIELD EQUATION TIMES THE GRADIENT. -/
theorem div_T2 (hμ : Const G μ) (Z : L) :
    divT2 G F φ μ Z = 2 * ((Box G F φ - μ * φ) * G.act Z φ) := by
  have hN := act_Nrm G F φ Z
  have fN := act_in_frame G F Z (Nrm G F φ)
  have fφ := act_in_frame G F Z φ
  have key : divT2 G F φ μ Z
      = 2 * ∑ a, F.eps a * (G.act (F.e a) φ * Hess G φ (F.e a) Z)
        + 2 * (G.act Z φ * ∑ a, F.eps a * Hess G φ (F.e a) (F.e a))
        - ∑ a, (F.eps a * G.g Z (F.e a)) * G.act (F.e a) (Nrm G F φ)
        - 2 * (μ * φ) * ∑ a, (F.eps a * G.g Z (F.e a)) * G.act (F.e a) φ := by
    unfold divT2
    simp only [dT2_eq G F φ μ hμ, Finset.mul_sum]
    rw [← Finset.sum_add_distrib, ← Finset.sum_sub_distrib, ← Finset.sum_sub_distrib]
    apply Finset.sum_congr rfl
    intro a _
    rw [Hess_symm G φ (F.e a) Z]
    ring
  rw [key, ← fN, ← fφ, hN]
  unfold Box
  ring

/-- THE FIELD EQUATION CONSERVES THE SOURCE. -/
theorem field_equation_conserves_the_source (hμ : Const G μ) (h : Box G F φ = μ * φ) (Z : L) :
    divT2 G F φ μ Z = 0 := by
  rw [div_T2 G F φ μ hμ, h]; ring

/-- AND CONVERSELY. Where the field varies along some direction, conservation of the source is the field equation. -/
theorem conservation_is_the_field_equation [NoZeroDivisors A] (h2 : (2 : A) ≠ 0) (hμ : Const G μ) (Z : L)
    (hZ : G.act Z φ ≠ 0) (h : divT2 G F φ μ Z = 0) : Box G F φ = μ * φ := by
  rw [div_T2 G F φ μ hμ] at h
  rcases mul_eq_zero.mp h with h' | h'
  · exact absurd h' h2
  · rcases mul_eq_zero.mp h' with h'' | h''
    · exact sub_eq_zero.mp h''
    · exact absurd h'' hZ
/-- THE LAW EQUATED TO A FIELD ON ITS EQUATION IS CONSERVED. If a law of the family equals a constant times the
stress tensor of a scalar field, and the field obeys its equation, the divergence of the law vanishes. This is where
the hypothesis of the forcing theorem comes from: it is the matter's own equation, carried across the equality. -/
theorem law_sourced_by_a_field_is_conserved {a b c κ : A} (hκ : Const G κ) (hμ : Const G μ)
    (hlaw : ∀ Y Z : L, Law G F a b c Y Z = κ * T2 G F φ μ Y Z) (hfield : Box G F φ = μ * φ) (Z : L) :
    divLaw G F a b c Z = 0 := by
  have h0 := field_equation_conserves_the_source G F φ μ hμ hfield Z
  unfold divT2 at h0
  unfold divLaw dLaw
  simp only [hlaw, G.act_mul, show ∀ X : L, G.act X κ = 0 from hκ]
  have e : ∀ i ∈ (Finset.univ : Finset ι),
      F.eps i * (0 * T2 G F φ μ Z (F.e i) + κ * G.act (F.e i) (T2 G F φ μ Z (F.e i))
        - κ * T2 G F φ μ (G.conn.nabla (F.e i) Z) (F.e i) - κ * T2 G F φ μ Z (G.conn.nabla (F.e i) (F.e i)))
      = κ * (F.eps i * dT2 G F φ μ (F.e i) Z (F.e i)) := by
    intro i _
    unfold dT2
    ring
  rw [Finset.sum_congr rfl e, ← Finset.mul_sum, h0, mul_zero]
end Matter


/-! ## Part VIII. A geometry whose scalar curvature is not constant
    The surface with metric dx² + f(x)² dy², written in its orthonormal frame e₁ = ∂x, e₂ = f⁻¹∂y, with the
    logarithmic derivative of f equal to x. Functions are the rational polynomials in x. A field is a pair (a, b),
    read a·e₁ + b·e₂. Every structure of Parts I to VI is built for it and every law they ask is proved, the
    Jacobi identity included. Its scalar curvature is computed: −2(1 + x²). -/

noncomputable section Witness
open Polynomial

/-- The fields of the model. -/
def V := ℚ[X] × ℚ[X]

instance : AddCommGroup V := inferInstanceAs (AddCommGroup (ℚ[X] × ℚ[X]))
instance : Module ℚ[X] V := inferInstanceAs (Module ℚ[X] (ℚ[X] × ℚ[X]))

theorem V.ext {p q : V} (h1 : p.1 = q.1) (h2 : p.2 = q.2) : p = q := Prod.ext h1 h2
theorem V.add_fst (p q : V) : (p + q).1 = p.1 + q.1 := rfl
theorem V.add_snd (p q : V) : (p + q).2 = p.2 + q.2 := rfl
theorem V.sub_fst (p q : V) : (p - q).1 = p.1 - q.1 := rfl
theorem V.sub_snd (p q : V) : (p - q).2 = p.2 - q.2 := rfl
theorem V.zero_fst : (0 : V).1 = 0 := rfl
theorem V.zero_snd : (0 : V).2 = 0 := rfl
theorem V.smul_fst (f : ℚ[X]) (p : V) : (f • p).1 = f * p.1 := rfl
theorem V.smul_snd (f : ℚ[X]) (p : V) : (f • p).2 = f * p.2 := rfl

/-- The bracket of two fields of the model: e₂ differentiates no function, and [e₁, e₂] = −x·e₂. -/
def vbr (p q : V) : V :=
  (p.1 * derivative q.1 - q.1 * derivative p.1,
   p.1 * derivative q.2 - q.1 * derivative p.2 - X * (p.1 * q.2 - q.1 * p.2))

theorem vbr_fst (p q : V) : (vbr p q).1 = p.1 * derivative q.1 - q.1 * derivative p.1 := rfl
theorem vbr_snd (p q : V) :
    (vbr p q).2 = p.1 * derivative q.2 - q.1 * derivative p.2 - X * (p.1 * q.2 - q.1 * p.2) := rfl

instance : LieRing V :=
  { (inferInstance : AddCommGroup V) with
    bracket := vbr
    add_lie := fun x y z => by
      apply V.ext <;> simp only [vbr_fst, vbr_snd, V.add_fst, V.add_snd, map_add] <;> ring
    lie_add := fun x y z => by
      apply V.ext <;> simp only [vbr_fst, vbr_snd, V.add_fst, V.add_snd, map_add] <;> ring
    lie_self := fun x => by
      apply V.ext <;> simp only [vbr_fst, vbr_snd, V.zero_fst, V.zero_snd] <;> ring
    leibniz_lie := fun x y z => by
      apply V.ext <;>
        simp only [vbr_fst, vbr_snd, V.add_fst, V.add_snd, map_sub, derivative_mul, derivative_X] <;>
        ring }

theorem lie_eq (p q : V) : ⁅p, q⁆ = vbr p q := rfl

/-- The connection of the model: ∇_{e₂} e₁ = x·e₂ and ∇_{e₂} e₂ = −x·e₁, the others zero. -/
def vnab (p q : V) : V :=
  (p.1 * derivative q.1 - X * p.2 * q.2, p.1 * derivative q.2 + X * p.2 * q.1)

theorem vnab_fst (p q : V) : (vnab p q).1 = p.1 * derivative q.1 - X * p.2 * q.2 := rfl
theorem vnab_snd (p q : V) : (vnab p q).2 = p.1 * derivative q.2 + X * p.2 * q.1 := rfl

def vnabla : V →+ V →+ V :=
  AddMonoidHom.mk' (fun p => AddMonoidHom.mk' (vnab p) (fun a b => by
      apply V.ext <;> simp only [vnab_fst, vnab_snd, V.add_fst, V.add_snd, map_add] <;> ring))
    (fun a b => by
      refine AddMonoidHom.ext fun q => ?_
      show vnab (a + b) q = vnab a q + vnab b q
      apply V.ext <;> simp only [vnab_fst, vnab_snd, V.add_fst, V.add_snd] <;> ring)

theorem vnabla_apply (p q : V) : vnabla p q = vnab p q := rfl

/-- The model: a geometry in the sense of Part V, every law proved. -/
def model : Geom ℚ[X] V where
  act := fun p f => p.1 * derivative f
  act_add := fun p f h => by rw [map_add, mul_add]
  act_mul := fun p f h => by rw [derivative_mul]; ring
  add_act := fun p q f => by rw [V.add_fst, add_mul]
  smul_act := fun f p h => by rw [V.smul_fst, mul_assoc]
  lie_act := fun p q f => by simp only [lie_eq, vbr_fst, derivative_mul]; ring
  bracket_smul := fun p f q => by
    rw [lie_eq, lie_eq]
    apply V.ext <;>
      simp only [vbr_fst, vbr_snd, V.add_fst, V.add_snd, V.smul_fst, V.smul_snd, derivative_mul] <;> ring
  conn :=
    { nabla := vnabla
      torsion := fun p q => by
        rw [lie_eq, vnabla_apply, vnabla_apply]
        apply V.ext <;> simp only [vnab_fst, vnab_snd, vbr_fst, vbr_snd, V.sub_fst, V.sub_snd] <;> ring }
  nabla_smul := fun f p q => by
    show vnab (f • p) q = f • vnab p q
    apply V.ext <;> simp only [vnab_fst, vnab_snd, V.smul_fst, V.smul_snd] <;> ring
  nabla_leib := fun p f q => by
    show vnab p (f • q) = (p.1 * derivative f) • q + f • vnab p q
    apply V.ext <;>
      simp only [vnab_fst, vnab_snd, V.add_fst, V.add_snd, V.smul_fst, V.smul_snd, derivative_mul] <;> ring
  g := fun p q => p.1 * q.1 + p.2 * q.2
  g_symm := fun p q => by ring
  g_add := fun p q r => by rw [V.add_fst, V.add_snd]; ring
  g_smul := fun f p r => by rw [V.smul_fst, V.smul_snd]; ring
  compat := fun p q r => by
    show p.1 * derivative (q.1 * r.1 + q.2 * r.2)
      = (vnab p q).1 * r.1 + (vnab p q).2 * r.2 + (q.1 * (vnab p r).1 + q.2 * (vnab p r).2)
    simp only [vnab_fst, vnab_snd, map_add, derivative_mul]; ring

theorem model_act (p : V) (f : ℚ[X]) : model.act p f = p.1 * derivative f := rfl
theorem model_g (p q : V) : model.g p q = p.1 * q.1 + p.2 * q.2 := rfl
theorem model_nabla (p q : V) : model.conn.nabla p q = vnab p q := rfl

/-- THE CURVATURE OF THE MODEL, computed: R(p, q)r = K·(g(q, r)·p − g(p, r)·q) with K = −(1 + x²). -/
theorem model_curv (p q r : V) :
    curv model.conn p q r
      = ((-(1 + X ^ 2)) * (r.2 * (q.2 * p.1 - p.2 * q.1)), (-(1 + X ^ 2)) * (r.1 * (q.1 * p.2 - p.1 * q.2))) := by
  unfold curv
  rw [model_nabla, model_nabla, model_nabla, model_nabla, model_nabla, lie_eq]
  apply V.ext <;>
    simp only [vnab_fst, vnab_snd, vbr_fst, vbr_snd, V.sub_fst, V.sub_snd, map_add, map_sub,
      derivative_mul, derivative_X] <;>
    ring

/-- The orthonormal frame of the model. -/
def e₁ : V := (1, 0)
def e₂ : V := (0, 1)

def modelFrame : Frame model Bool where
  e := fun i => if i then e₂ else e₁
  pos := fun _ => true
  ortho := fun i j => by
    cases i <;> cases j <;> simp [model, e₁, e₂, sgn]
  -- Each component is written out and checked by definitional unfolding, then by `ring`: the two toolchains
  -- simplify the projections of this type synonym differently, and `show` reads neither's simp set.
  complete := fun p => by
    rw [Fintype.sum_bool]
    apply V.ext
    · show p.1 = (1 * (p.1 * 0 + p.2 * 1)) * 0 + (1 * (p.1 * 1 + p.2 * 0)) * 1
      ring
    · show p.2 = (1 * (p.1 * 0 + p.2 * 1)) * 1 + (1 * (p.1 * 1 + p.2 * 0)) * 0
      ring

/-- THE SCALAR CURVATURE OF THE MODEL is −2(1 + x²). -/
theorem model_scal : Scal model modelFrame = -2 * (1 + X ^ 2) := by
  unfold Scal Ric Rm
  simp only [Fintype.sum_bool, Frame.eps, modelFrame, sgn, model_curv, e₁, e₂, if_true]
  simp only [model]
  simp
  try ring

/-- IT IS NOT CONSTANT: the first field of the frame differentiates it to −4x, which is not zero. -/
theorem model_dScal_ne : model.act e₁ (Scal model modelFrame) ≠ 0 := by
  rw [model_scal, model_act]
  intro h
  have h1 := congrArg (Polynomial.eval 1) h
  simp [e₁] at h1

end Witness

/-! ## Part IX. Conservation on every geometry forces Einstein's law -/

section Capstone
variable {A : Type*} [CommRing A] {L : Type*} [LieRing L] [Module A L] (G : Geom A L)

theorem const_natCast (n : ℕ) : Const G (n : A) := by
  induction n with
  | zero => intro X; rw [Nat.cast_zero]; exact act_zero G X
  | succ k ih => rw [Nat.cast_succ]; exact const_add G ih (const_one G)

/-- Every integer is a constant of every geometry. -/
theorem const_intCast (n : ℤ) : Const G (n : A) := by
  cases n with
  | ofNat k => simpa using const_natCast G k
  | negSucc k => rw [Int.cast_negSucc]; exact const_neg G (const_natCast G (k + 1))

end Capstone

/-- CONSERVATION ON EVERY GEOMETRY FORCES THE RATIO. Let a, b and c be integers. If the law a·Ric + b·Scal·g + c·g
    has no divergence on every geometry, in every frame and in every direction, then a + 2b = 0. No hypothesis on
    any geometry is left: the geometry of Part VIII is the one on which every other ratio fails. -/
theorem conservation_on_every_geometry_forces_the_ratio (a b c : ℤ)
    (h : ∀ (A : Type) [CommRing A] (L : Type) [LieRing L] [Module A L] (G : Geom A L)
        (ι : Type) [Fintype ι] [DecidableEq ι] (F : Frame G ι) (Z : L),
        divLaw G F (a : A) (b : A) (c : A) Z = 0) :
    a + 2 * b = 0 := by
  have hm := conservation_forces_the_ratio model modelFrame (const_intCast model a) (const_intCast model b)
    (const_intCast model c) (fun Z => h _ _ model _ modelFrame Z) e₁ model_dScal_ne
  have hq : (a : ℚ) + 2 * (b : ℚ) = 0 := by simpa using congrArg (Polynomial.eval 0) hm
  have hz : ((a + 2 * b : ℤ) : ℚ) = 0 := by push_cast; exact hq
  exact Int.cast_eq_zero.mp hz

/-- AND THAT RATIO IS CONSERVED ON EVERY GEOMETRY, with c free: for all integers a, b, c with a + 2b = 0, twice the
    divergence vanishes on every geometry, in every frame and in every direction. -/
theorem the_forced_ratio_is_conserved_on_every_geometry (a b c : ℤ) (hab : a + 2 * b = 0)
    {A : Type*} [CommRing A] {L : Type*} [LieRing L] [Module A L] (G : Geom A L)
    {ι : Type*} [Fintype ι] [DecidableEq ι] (F : Frame G ι) (Z : L) :
    2 * divLaw G F (a : A) (b : A) (c : A) Z = 0 :=
  the_forced_law_is_conserved G F (const_intCast G a) (const_intCast G b) (const_intCast G c)
    (by exact_mod_cast congrArg (Int.cast : ℤ → A) hab) Z

/-- Twice Einstein's tensor: 2·Ric − Scal·g. -/
def Einstein2 {A : Type*} [CommRing A] {L : Type*} [LieRing L] [Module A L] (G : Geom A L)
    {ι : Type*} [Fintype ι] [DecidableEq ι] (F : Frame G ι) (Y Z : L) : A :=
  2 * Ric G F Y Z - Scal G F * G.g Y Z

/-! ## Part X-b. The trace reversal, the active density, and the dimension

RATIONALE. The forced law reads a source through its trace reversal. This part computes that reading for a fluid in
any number of dimensions n: along the fluid's own time it is (n - 3) ρ + (n - 1) p, across it ρ - p. In four
dimensions these are ρ + 3p and ρ - p. For matter at rest the space reading equals the time reading exactly when
n = 4, and the time reading vanishes exactly when n = 3.
DESIGN. n is the number of fields of the frame. Nothing is assumed about the signature beyond g(u, u) = -1 for the
fluid's velocity. The trace of a form is taken in the frame; Parseval's identity comes from completeness.
RISK. That the weak-field potentials are sourced by these two readings is derived in SPHYS_WeakField_CC.lean, in
coordinates, to first order and for a static field. -/
section TraceReversal
variable {A : Type*} [CommRing A] {L : Type*} [LieRing L] [Module A L] (G : Geom A L)
variable {ι : Type*} [Fintype ι] [DecidableEq ι] (F : Frame G ι)

theorem eps_sq (i : ι) : F.eps i * F.eps i = 1 := by
  unfold Frame.eps sgn
  split <;> ring

theorem g_bilin : IsBilin G.g where
  add_left := G.g_add
  smul_left := G.g_smul
  add_right := g_add_right G
  smul_right := g_smul_right G

/-- Parseval's identity in the frame. -/
theorem parseval (X Y : L) : ∑ i, F.eps i * (G.g X (F.e i) * G.g (F.e i) Y) = G.g X Y := by
  symm
  calc G.g X Y = G.g (∑ i, (sgn A (F.pos i) * G.g X (F.e i)) • F.e i) Y := by rw [← F.complete X]
    _ = ∑ i, (sgn A (F.pos i) * G.g X (F.e i)) * G.g (F.e i) Y := (g_bilin G).sum_left _ _ _ _
    _ = _ := Finset.sum_congr rfl (fun i _ => by unfold Frame.eps; ring)

/-- The trace of the metric is the number of dimensions. -/
theorem frame_trace_g : ∑ i, F.eps i * G.g (F.e i) (F.e i) = (Fintype.card ι : A) := by
  have h : ∀ i ∈ (Finset.univ : Finset ι), F.eps i * G.g (F.e i) (F.e i) = 1 := by
    intro i _
    rw [F.ortho, if_pos rfl]
    exact eps_sq G F i
  rw [Finset.sum_congr rfl h]
  simp

/-- The trace of a form, in the frame. -/
def tr (T : L → L → A) : A := ∑ i, F.eps i * T (F.e i) (F.e i)

/-- The trace of the forced law is (2 - n) times the scalar curvature. -/
theorem trace_Einstein2 : tr G F (Einstein2 G F) = (2 - (Fintype.card ι : A)) * Scal G F := by
  have h1 : ∑ i, F.eps i * (2 * Ric G F (F.e i) (F.e i)) = 2 * Scal G F := by
    unfold Scal
    rw [Finset.mul_sum]
    exact Finset.sum_congr rfl (fun i _ => by ring)
  have h2 : ∑ i, F.eps i * (Scal G F * G.g (F.e i) (F.e i)) = Scal G F * (Fintype.card ι : A) := by
    rw [← frame_trace_g G F, Finset.mul_sum]
    exact Finset.sum_congr rfl (fun i _ => by ring)
  unfold tr Einstein2
  simp only [mul_sub]
  rw [Finset.sum_sub_distrib, h1, h2]
  ring

/-- The trace reversal of a form in n dimensions, cleared of its denominator. -/
def rev (T : L → L → A) (Y Z : L) : A := ((Fintype.card ι : A) - 2) * T Y Z - G.g Y Z * tr G F T

/-- THE TRACE REVERSAL. If the forced law equals κ T, then (n - 2) times twice the Ricci curvature is κ times the
trace reversal of T. This is what the curvature reads of a source. -/
theorem trace_reversal (T : L → L → A) (κ : A) (h : ∀ Y Z : L, Einstein2 G F Y Z = κ * T Y Z) (Y Z : L) :
    ((Fintype.card ι : A) - 2) * (2 * Ric G F Y Z) = κ * rev G F T Y Z := by
  have ht : tr G F (Einstein2 G F) = κ * tr G F T := by
    unfold tr
    simp only [h]
    rw [Finset.mul_sum]
    exact Finset.sum_congr rfl (fun i _ => by ring)
  rw [trace_Einstein2] at ht
  have hy := h Y Z
  unfold Einstein2 at hy
  unfold rev
  linear_combination ((Fintype.card ι : A) - 2) * hy - G.g Y Z * ht

/-- A fluid of density ρ and pressure p moving along u. -/
def fluid (u : L) (ρ p : A) (Y Z : L) : A := (ρ + p) * (G.g u Y * G.g u Z) + p * G.g Y Z

theorem tr_fluid (u : L) (ρ p : A) (hu : G.g u u = -1) :
    tr G F (fluid G u ρ p) = -(ρ + p) + (Fintype.card ι : A) * p := by
  have h1 : ∑ i, F.eps i * (G.g u (F.e i) * G.g u (F.e i)) = -1 := by
    rw [← hu, ← parseval G F u u]
    exact Finset.sum_congr rfl (fun i _ => by rw [G.g_symm (F.e i) u])
  have h2 := frame_trace_g G F
  unfold tr fluid
  simp only [mul_add]
  rw [Finset.sum_add_distrib]
  have e1 : ∑ i, F.eps i * ((ρ + p) * (G.g u (F.e i) * G.g u (F.e i)))
      = (ρ + p) * ∑ i, F.eps i * (G.g u (F.e i) * G.g u (F.e i)) := by
    rw [Finset.mul_sum]
    exact Finset.sum_congr rfl (fun i _ => by ring)
  have e2 : ∑ i, F.eps i * (p * G.g (F.e i) (F.e i)) = p * ∑ i, F.eps i * G.g (F.e i) (F.e i) := by
    rw [Finset.mul_sum]
    exact Finset.sum_congr rfl (fun i _ => by ring)
  rw [e1, e2, h1, h2]
  ring

/-- THE ACTIVE DENSITY IN n DIMENSIONS. Along the fluid's own time the curvature reads (n - 3) ρ + (n - 1) p. -/
theorem active_density (u : L) (ρ p : A) (hu : G.g u u = -1) :
    rev G F (fluid G u ρ p) u u = ((Fintype.card ι : A) - 3) * ρ + ((Fintype.card ι : A) - 1) * p := by
  unfold rev
  rw [tr_fluid G F u ρ p hu]
  unfold fluid
  rw [hu]
  ring

/-- THE SPACE READING. Across the fluid, along a unit direction at rest with it, the curvature reads ρ - p. -/
theorem space_reading (u w : L) (ρ p : A) (hu : G.g u u = -1) (hw : G.g w w = 1) (huw : G.g u w = 0) :
    rev G F (fluid G u ρ p) w w = ρ - p := by
  unfold rev
  rw [tr_fluid G F u ρ p hu]
  unfold fluid
  rw [hw, huw]
  ring

/-- In four dimensions the active density is ρ + 3 p. -/
theorem active_density_in_four (hn : Fintype.card ι = 4) (u : L) (ρ p : A) (hu : G.g u u = -1) :
    rev G F (fluid G u ρ p) u u = ρ + 3 * p := by
  rw [active_density G F u ρ p hu, hn]
  push_cast
  ring

/-- FOUR DIMENSIONS ARE SINGLED OUT. For matter at rest, without pressure, the space reading equals the time reading
exactly when (n - 4) ρ = 0. -/
theorem space_reads_what_time_reads_iff (u w : L) (ρ : A) (hu : G.g u u = -1) (hw : G.g w w = 1)
    (huw : G.g u w = 0) :
    rev G F (fluid G u ρ 0) w w = rev G F (fluid G u ρ 0) u u ↔ ((Fintype.card ι : A) - 4) * ρ = 0 := by
  rw [active_density G F u ρ 0 hu, space_reading G F u w ρ 0 hu hw huw]
  constructor
  · intro h; linear_combination -h
  · intro h; linear_combination -h

/-- AND THREE ARE EXCLUDED. For matter at rest, without pressure, the time reading is (n - 3) ρ: in three dimensions
of spacetime a body at rest has no weight. -/
theorem weight_of_matter_at_rest (u : L) (ρ : A) (hu : G.g u u = -1) :
    rev G F (fluid G u ρ 0) u u = ((Fintype.card ι : A) - 3) * ρ := by
  rw [active_density G F u ρ 0 hu]; ring
end TraceReversal
-- END CARRIED BLOCK G

end SPHYS.Geometry

section CarriedQ
-- CARRIED BLOCK Q · SPHYS_Quantization_Forced_CC.lean · lines 47-358 · md5 dd5426442331e0cc7dc78eb1977b5bdc · byte for byte
set_option autoImplicit false
namespace SPHYS.Quantization

/-! ## Part I · the seat and the atoms -/

/-- A SEAT: a set with a fold, an involution, and a registration the fold keeps. -/
structure Seat (X Y : Type) where
  fold : X → X
  involutive : ∀ a, fold (fold a) = a
  reg : X → Y
  keeps : ∀ a, reg (fold a) = reg a

section General
variable {X Y : Type} (σ : Seat X Y)

/-- FORM: the configuration is closed under the fold. -/
def Folded (S : X → Prop) : Prop := ∀ a, S a → S (σ.fold a)
/-- WITNESS: no two existents share a registration. -/
def Witnessed (S : X → Prop) : Prop := ∀ a b, S a → S b → σ.reg a = σ.reg b → a = b
/-- ON THE LINE: every existent is fixed by the fold. -/
def AllFixed (S : X → Prop) : Prop := ∀ a, S a → σ.fold a = a
/-- QUANTIZED BY THE REGISTRATION: the registration is one-to-one on the configuration. -/
def Quantized (S : X → Prop) : Prop := Set.InjOn σ.reg {a | S a}

/-- Quantized is the witness: the two are one proposition. -/
theorem quantized_iff_witnessed (S : X → Prop) : Quantized σ S ↔ Witnessed σ S :=
  ⟨fun h _ _ ha hb e => h ha hb e, fun w _ ha _ hb e => w _ _ ha hb e⟩

/-- THE TRIAXIAL THEOREM. A folded and witnessed configuration lies on the line. -/
theorem the_triaxial_theorem (S : X → Prop) (form : Folded σ S) (witness : Witnessed σ S) : AllFixed σ S :=
  fun a ha => witness (σ.fold a) a (form a ha) ha (σ.keeps a)

/-- THE EXISTENTS ARE ATOMS. In a folded and witnessed configuration: (I) each existent is one point, its own
    partner; (II) two existents are one exactly when their registrations are one; (III) the configuration is
    quantized by the registration. -/
theorem the_existents_are_atoms (S : X → Prop) (form : Folded σ S) (witness : Witnessed σ S) :
    (∀ a, S a → σ.fold a = a) ∧
    (∀ a b, S a → S b → (a = b ↔ σ.reg a = σ.reg b)) ∧
    Quantized σ S :=
  ⟨the_triaxial_theorem σ S form witness,
   fun a b ha hb => ⟨fun h => h ▸ rfl, witness a b ha hb⟩,
   (quantized_iff_witnessed σ S).mpr witness⟩

/-! ## Part II · the count -/

/-- THE COUNT IS THE COUNT OF REGISTRATIONS. A witnessed configuration has as many registrations as existents. -/
theorem the_count_is_the_count_of_registrations (S : X → Prop) (witness : Witnessed σ S) :
    (σ.reg '' {a | S a}).ncard = {a | S a}.ncard :=
  by rw [Set.ncard_def, Set.ncard_def, ((quantized_iff_witnessed σ S).mpr witness).encard_image]

/-- THE COUNT, ON A FINITE LIST. Finitely many existents of a witnessed configuration have that many
    registrations: n existents, n registrations, for every whole number n. -/
theorem finitely_many_existents_have_that_many_registrations [DecidableEq Y] (S : X → Prop)
    (witness : Witnessed σ S) (s : Finset X) (hs : ∀ a ∈ s, S a) : (s.image σ.reg).card = s.card :=
  Finset.card_image_of_injOn (fun a ha b hb e => witness a b (hs a ha) (hs b hb) e)

/-! ## Part III · off the line: the pair, and the dichotomy -/

/-- OFF THE LINE AN EXISTENT IS TWO. In a folded configuration, an existent the fold moves has its partner in the
    configuration, the two are two, and they hold one registration. -/
theorem off_the_line_an_existent_is_two (S : X → Prop) (form : Folded σ S) (a : X) (ha : S a)
    (off : σ.fold a ≠ a) : S (σ.fold a) ∧ σ.fold a ≠ a ∧ σ.reg (σ.fold a) = σ.reg a :=
  ⟨form a ha, off, σ.keeps a⟩

/-- The orbit of a point has one registration. -/
theorem the_orbit_has_one_registration (a : X) : (σ.reg '' ({a, σ.fold a} : Set X)).ncard = 1 := by
  have e : σ.reg '' ({a, σ.fold a} : Set X) = {σ.reg a} := by
    rw [Set.image_pair, σ.keeps a, Set.pair_eq_singleton]
  rw [e, Set.ncard_singleton]

/-- On the line the orbit is one point: the registration is held whole. -/
theorem on_the_line_the_orbit_is_one_point (a : X) (on : σ.fold a = a) : ({a, σ.fold a} : Set X).ncard = 1 := by
  rw [on, Set.pair_eq_singleton, Set.ncard_singleton]

/-- Off the line the orbit is two points: the registration is held by halves. -/
theorem off_the_line_the_orbit_is_two_points (a : X) (off : σ.fold a ≠ a) :
    ({a, σ.fold a} : Set X).ncard = 2 :=
  Set.ncard_pair (Ne.symm off)

/-- WHOLE OR BY HALVES, AND NO THIRD. In a folded configuration every existent is its own partner, or it shares
    its registration with a second existent. -/
theorem whole_or_by_halves (S : X → Prop) (form : Folded σ S) (a : X) (ha : S a) :
    σ.fold a = a ∨ (S (σ.fold a) ∧ σ.fold a ≠ a ∧ σ.reg (σ.fold a) = σ.reg a) := by
  by_cases h : σ.fold a = a
  · exact Or.inl h
  · exact Or.inr (off_the_line_an_existent_is_two σ S form a ha h)

/-- THE WITNESS FAILS EXACTLY OFF THE LINE. On a seat whose registration tells apart the points of the line, a
    folded configuration is quantized exactly when it lies on the line. -/
theorem quantized_iff_on_the_line
    (faithful : ∀ a b, σ.fold a = a → σ.fold b = b → σ.reg a = σ.reg b → a = b)
    (S : X → Prop) (form : Folded σ S) : Quantized σ S ↔ AllFixed σ S :=
  ⟨fun q => the_triaxial_theorem σ S form ((quantized_iff_witnessed σ S).mp q),
   fun fx => (quantized_iff_witnessed σ S).mpr (fun a b ha hb e => faithful a b (fx a ha) (fx b hb) e)⟩

/-- ONE EXISTENT OFF THE LINE ENDS THE COUNT. A folded configuration with an existent the fold moves is not
    quantized by the registration. -/
theorem one_existent_off_the_line_ends_the_count (S : X → Prop) (form : Folded σ S) (a : X) (ha : S a)
    (off : σ.fold a ≠ a) : ¬ Quantized σ S :=
  fun q => off (the_triaxial_theorem σ S form ((quantized_iff_witnessed σ S).mp q) a ha)

/-! ## Part IV · the vacant seat -/

/-- ON A VACANT SEAT A WITNESSED EXISTENT STANDS WITHOUT ITS PARTNER. Where the fold fixes no point, a quantized
    configuration holds no existent together with its image under the fold. Form is not asked. -/
theorem on_a_vacant_seat_a_witnessed_existent_stands_alone (vacant : ∀ a, σ.fold a ≠ a) (S : X → Prop)
    (witness : Witnessed σ S) : ∀ a, S a → ¬ S (σ.fold a) :=
  fun a ha hfa => vacant a (witness (σ.fold a) a hfa ha (σ.keeps a))

/-- On a vacant seat form and the count exclude each other wherever there is an existent. -/
theorem on_a_vacant_seat_form_and_count_exclude (vacant : ∀ a, σ.fold a ≠ a) (S : X → Prop)
    (form : Folded σ S) (witness : Witnessed σ S) : ∀ a, ¬ S a :=
  fun a ha => vacant a (the_triaxial_theorem σ S form witness a ha)

end General

/-! ## Part V · recording, one step -/

section Recording
variable {X : Type} (σ : Seat X X)

/-- RECORDING IS ONE STEP. Where registering twice is registering once, the record of the record is the record,
    and every further recording returns it. -/
theorem recording_is_one_step (idem : ∀ a, σ.reg (σ.reg a) = σ.reg a) (S : Set X) :
    σ.reg '' (σ.reg '' S) = σ.reg '' S ∧ ∀ n : Nat, (Set.image σ.reg)^[n + 1] S = σ.reg '' S := by
  have h1 : σ.reg '' (σ.reg '' S) = σ.reg '' S := by
    ext q
    constructor
    · rintro ⟨p, ⟨r, hr, rfl⟩, rfl⟩
      exact ⟨r, hr, (idem r).symm⟩
    · rintro ⟨r, hr, rfl⟩
      exact ⟨σ.reg r, ⟨r, hr, rfl⟩, idem r⟩
  refine ⟨h1, fun n => ?_⟩
  induction n with
  | zero => rfl
  | succ n ih => rw [Function.iterate_succ_apply', ih, h1]

/-- THE PRIOR IS THE POSTERIOR EXACTLY ON THE LINE. Where the registration returns a point exactly when the fold
    does, a configuration is its own record exactly when it lies on the line. -/
theorem self_recorded_iff_on_the_line (idem : ∀ a, σ.reg (σ.reg a) = σ.reg a)
    (lands : ∀ a, σ.reg a = a ↔ σ.fold a = a) (S : Set X) :
    σ.reg '' S = S ↔ ∀ a ∈ S, σ.fold a = a := by
  constructor
  · intro h a ha
    have ha' : a ∈ σ.reg '' S := by rw [h]; exact ha
    obtain ⟨p, _, rfl⟩ := ha'
    exact (lands _).mp (idem p)
  · intro fx
    ext q
    constructor
    · rintro ⟨p, hp, rfl⟩
      rw [(lands p).mpr (fx p hp)]; exact hp
    · intro hq
      exact ⟨q, hq, (lands q).mpr (fx q hq)⟩

end Recording

/-! ## Part VI · the particle map, with gravity's reading as the registration -/

/-- An energy: a frequency and a rate of decay. -/
structure Energy where
  freq : Int
  rate : Int
  deriving DecidableEq

/-- A particle: electric charge times three, colour, baryon number times three, lepton number, and an energy. -/
structure Particle where
  q3 : Int
  colour : Int
  b3 : Int
  lepton : Int
  energy : Energy
  deriving DecidableEq

/-- The particle map: every additive charge reversed, the energy kept. -/
def bar (c : Particle) : Particle := ⟨-c.q3, -c.colour, -c.b3, -c.lepton, c.energy⟩
/-- Neutral: every additive charge zero. -/
def Neutral (c : Particle) : Prop := c.q3 = 0 ∧ c.colour = 0 ∧ c.b3 = 0 ∧ c.lepton = 0
/-- Gravity's reading: the frequency of the energy, and nothing of the charges. -/
def grav (c : Particle) : Int := c.energy.freq

theorem bar_involutive (c : Particle) : bar (bar c) = c := by
  obtain ⟨q, k, b, l, E⟩ := c
  simp [bar]

theorem bar_fixed_iff_neutral (c : Particle) : bar c = c ↔ Neutral c := by
  obtain ⟨q, k, b, l, E⟩ := c
  simp only [bar, Neutral, Particle.mk.injEq, and_true]
  constructor
  · rintro ⟨h1, h2, h3, h4⟩; exact ⟨by omega, by omega, by omega, by omega⟩
  · rintro ⟨h1, h2, h3, h4⟩; exact ⟨by omega, by omega, by omega, by omega⟩

/-- THE SEAT OF THE PARTICLE MAP: the fold is the particle map, the registration is gravity's reading. Gravity's
    reading is a registration because the particle map keeps the energy. -/
def particleSeat : Seat Particle Int := ⟨bar, bar_involutive, grav, fun _ => rfl⟩

/-- GRAVITY COUNTS THE NEUTRAL. In a configuration of particles closed under the particle map, in which gravity
    reads no two members alike, every member is neutral, its own antiparticle, and the members are counted by
    gravity's reading. -/
theorem gravity_counts_the_neutral (S : Particle → Prop) (form : Folded particleSeat S)
    (witness : Witnessed particleSeat S) :
    (∀ c, S c → Neutral c) ∧ (∀ c d, S c → S d → (c = d ↔ grav c = grav d)) ∧ Quantized particleSeat S :=
  ⟨fun c hc => (bar_fixed_iff_neutral c).mp (the_triaxial_theorem particleSeat S form witness c hc),
   (the_existents_are_atoms particleSeat S form witness).2.1,
   (the_existents_are_atoms particleSeat S form witness).2.2⟩

/-- A CHARGED PARTICLE IS TWO ON ONE READING. A particle that is not neutral and its antiparticle are two
    existents, and gravity reads them alike. -/
theorem a_charged_particle_is_two_on_one_reading (c : Particle) (h : ¬ Neutral c) :
    bar c ≠ c ∧ grav (bar c) = grav c :=
  ⟨fun e => h ((bar_fixed_iff_neutral c).mp e), rfl⟩

/-- MATTER WITH ITS ANTIMATTER IS NOT COUNTED BY GRAVITY. A configuration closed under the particle map that holds
    one charged particle is not quantized by gravity's reading. -/
theorem matter_with_antimatter_is_not_counted_by_gravity (S : Particle → Prop) (form : Folded particleSeat S)
    (c : Particle) (hc : S c) (h : ¬ Neutral c) : ¬ Quantized particleSeat S :=
  one_existent_off_the_line_ends_the_count particleSeat S form c hc
    (fun e => h ((bar_fixed_iff_neutral c).mp e))

/-- GRAVITY DOES NOT TELL ALL THE NEUTRAL APART (audit of 26 November 2026). The converse of
    `gravity_counts_the_neutral` fails in the model: two neutral particles of one frequency and different rates
    are two, and gravity reads them alike. So the particle seat does not meet the hypothesis of
    `quantized_iff_on_the_line`, and of gravity the paper claims one direction only.
    NON-NEGOTIABLE: this theorem stays, so the text cannot say "exactly when" of gravity. -/
theorem gravity_does_not_tell_all_the_neutral_apart :
    ∃ c d : Particle, Neutral c ∧ Neutral d ∧ c ≠ d ∧ grav c = grav d :=
  ⟨⟨0, 0, 0, 0, ⟨0, 0⟩⟩, ⟨0, 0, 0, 0, ⟨0, 1⟩⟩, ⟨rfl, rfl, rfl, rfl⟩, ⟨rfl, rfl, rfl, rfl⟩, by decide, rfl⟩

/-- The full label of a particle is not a registration of the particle map: there is a particle whose label the
    map changes. Only what the fold keeps can count. -/
theorem the_charges_are_not_a_registration : ∃ c : Particle, (bar c).q3 ≠ c.q3 :=
  ⟨⟨1, 0, 0, 0, ⟨0, 0⟩⟩, by decide⟩

/-! ## Part VII · the time mirror, with the frequency as the registration -/

/-- The time mirror of a particle: the rate of its energy reversed, everything else kept. -/
def tmirror (c : Particle) : Particle := ⟨c.q3, c.colour, c.b3, c.lepton, ⟨c.energy.freq, -c.energy.rate⟩⟩
/-- Stationary: the rate is zero. -/
def Stationary (c : Particle) : Prop := c.energy.rate = 0
/-- The level of a particle: its charges and its frequency, without the rate. -/
def level (c : Particle) : Int × Int × Int × Int × Int := (c.q3, c.colour, c.b3, c.lepton, c.energy.freq)

theorem tmirror_involutive (c : Particle) : tmirror (tmirror c) = c := by
  obtain ⟨q, k, b, l, ⟨f, r⟩⟩ := c
  simp [tmirror]

theorem tmirror_fixed_iff_stationary (c : Particle) : tmirror c = c ↔ Stationary c := by
  obtain ⟨q, k, b, l, ⟨f, r⟩⟩ := c
  simp only [tmirror, Stationary, Particle.mk.injEq, Energy.mk.injEq, true_and]
  constructor
  · intro h; omega
  · intro h; omega

/-- THE SEAT OF THE TIME MIRROR: the fold reverses the rate, the registration is the level. -/
def timeSeat : Seat Particle (Int × Int × Int × Int × Int) := ⟨tmirror, tmirror_involutive, level, fun _ => rfl⟩

/-- The level tells the stationary apart: two stationary particles of one level are one particle. -/
theorem the_level_tells_the_stationary_apart (c d : Particle) (hc : timeSeat.fold c = c)
    (hd : timeSeat.fold d = d) (e : timeSeat.reg c = timeSeat.reg d) : c = d := by
  have sc : Stationary c := (tmirror_fixed_iff_stationary c).mp hc
  have sd : Stationary d := (tmirror_fixed_iff_stationary d).mp hd
  obtain ⟨q, k, b, l, ⟨f, r⟩⟩ := c
  obtain ⟨q', k', b', l', ⟨f', r'⟩⟩ := d
  simp only [Stationary] at sc sd
  simp only [timeSeat, level, Prod.mk.injEq] at e
  obtain ⟨e1, e2, e3, e4, e5⟩ := e
  subst e1 e2 e3 e4 e5 sc sd
  rfl

/-- THE LEVELS ARE THE STATIONARY. A configuration closed under the time mirror is quantized by its levels
    exactly when every member is stationary. -/
theorem the_levels_are_the_stationary (S : Particle → Prop) (form : Folded timeSeat S) :
    Quantized timeSeat S ↔ ∀ c, S c → Stationary c :=
  (quantized_iff_on_the_line timeSeat the_level_tells_the_stationary_apart S form).trans
    ⟨fun fx c hc => (tmirror_fixed_iff_stationary c).mp (fx c hc),
     fun st c hc => (tmirror_fixed_iff_stationary c).mpr (st c hc)⟩

/-- A DECAYING MODE IS TWO ON ONE LEVEL. A particle whose rate is not zero and its time mirror are two existents
    on one level. -/
theorem a_decaying_mode_is_two_on_one_level (c : Particle) (h : ¬ Stationary c) :
    tmirror c ≠ c ∧ level (tmirror c) = level c :=
  ⟨fun e => h ((tmirror_fixed_iff_stationary c).mp e), rfl⟩

/-! ## Part VIII · one term -/

/-- GENERALIZED QUANTIZATION. One term, nothing before the colon. On every seat and for every configuration:
    (I) form and witness make every existent one point, on the line; (II) a quantized configuration has as many
    registrations as existents; (III) in a folded configuration every existent holds its registration whole or by
    halves; (IV) in a folded configuration one existent off the line ends the count. On the two folds of physics:
    (V) in a folded configuration what gravity counts is neutral, and gravity reads a charged pair as one;
    (VI) a configuration folded under the time mirror is quantized by its levels exactly when every member is
    stationary, and a decaying mode is two on one level. -/
theorem generalized_quantization :
    (∀ (X Y : Type) (σ : Seat X Y) (S : X → Prop), Folded σ S → Witnessed σ S →
      (∀ a, S a → σ.fold a = a) ∧ Quantized σ S) ∧
    (∀ (X Y : Type) (σ : Seat X Y) (S : X → Prop), Witnessed σ S →
      (σ.reg '' {a | S a}).ncard = {a | S a}.ncard) ∧
    (∀ (X Y : Type) (σ : Seat X Y) (S : X → Prop), Folded σ S → ∀ a, S a →
      σ.fold a = a ∨ (S (σ.fold a) ∧ σ.fold a ≠ a ∧ σ.reg (σ.fold a) = σ.reg a)) ∧
    (∀ (X Y : Type) (σ : Seat X Y) (S : X → Prop), Folded σ S → ∀ a, S a → σ.fold a ≠ a → ¬ Quantized σ S) ∧
    ((∀ S : Particle → Prop, Folded particleSeat S → Witnessed particleSeat S → ∀ c, S c → Neutral c) ∧
      (∀ c : Particle, ¬ Neutral c → bar c ≠ c ∧ grav (bar c) = grav c)) ∧
    ((∀ S : Particle → Prop, Folded timeSeat S → (Quantized timeSeat S ↔ ∀ c, S c → Stationary c)) ∧
      (∀ c : Particle, ¬ Stationary c → tmirror c ≠ c ∧ level (tmirror c) = level c)) :=
  ⟨fun _ _ σ S f w => ⟨the_triaxial_theorem σ S f w, (the_existents_are_atoms σ S f w).2.2⟩,
   fun _ _ σ S w => the_count_is_the_count_of_registrations σ S w,
   fun _ _ σ S f a ha => whole_or_by_halves σ S f a ha,
   fun _ _ σ S f a ha off => one_existent_off_the_line_ends_the_count σ S f a ha off,
   ⟨fun S f w => (gravity_counts_the_neutral S f w).1, a_charged_particle_is_two_on_one_reading⟩,
   ⟨the_levels_are_the_stationary, a_decaying_mode_is_two_on_one_level⟩⟩

end SPHYS.Quantization
-- END CARRIED BLOCK Q
end CarriedQ

namespace SPHYS.Record
-- CARRIED BLOCK R · SPHYS_Record_CC.lean · lines 645-691 · md5 3acc14f1082fef61038ded5e2961fd6d · byte for byte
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
-- END CARRIED BLOCK R
end SPHYS.Record

namespace QM

open Real

-- CARRIED BLOCK M · SPHYS_Quantum_Mechanics_CC.lean · lines 861-866, 1037-1140 · md5 12583f9ba03a013797486d3ee346d80c · byte for byte
/-! ## Part VII · COUNT · the quantum is a count -/
/-- One quantum split between two detectors registers once: never at both. -/
theorem one_quantum_registers_once (n₁ n₂ : ℕ) (h : n₁ + n₂ = 1) : n₁ * n₂ = 0 := by
  rcases (show n₁ = 0 ∨ n₁ = 1 by omega) with h₁ | h₁
  · subst h₁; omega
  · subst h₁; omega

/-! ## Part IX · REG · what counts as a registration, and the friend of Wigner -/
/-- The heat clause of the criterion of a registration. The writing of a record is a registration when it released
into a reservoir at least the heat `k T ln 2` for each bit the record holds (the clause of the copies is
`registersRecord` below). RATIONALE: heat in a reservoir is a physical quantity that no observer's choice sets; a
record that released none was written by a reversible turn and can be turned back, and the reversible law of Part VI
never closes it into one outcome. DESIGN: a predicate on the heat `Q`, the energy `kT` of the reservoir's temperature
and the bits of the record. NON-NEGOTIABLE: the criterion is a definition of the theory, read and not proved; the
theorems prove what follows from it. -/
def registers (Q kT bits : ℝ) : Prop := kT * Real.log 2 * bits ≤ Q

/-- A record written by a reversible turn releases no heat, so at any temperature above zero it is no registration:
the turned marker of Part III, which dims the fringe and can be turned back, never registered. -/
theorem a_reversible_record_is_no_registration (kT bits : ℝ) (hT : 0 < kT) (hb : 0 < bits) :
    ¬ registers 0 kT bits := by
  intro h
  simp only [registers] at h
  have : 0 < kT * Real.log 2 * bits := mul_pos (mul_pos hT (Real.log_pos (by norm_num))) hb
  linarith

/-- What a laboratory shows when the reservoir that holds its record is left alone: the mean of a registration on the
laboratory is the double sum of the laboratory terms `x i j`, each weighted by the overlap `g i j` of the reservoir's
copies of outcomes `i` and `j`. Over any commutative ring, so complex amplitudes enter as they stand. -/
def labMean {R : Type*} [CommRing R] {n : ℕ} (x g : Fin n → Fin n → R) : R := ∑ i, ∑ j, x i j * g i j

/-- A registered record hides every cross term. When the reservoir's copies are perpendicular (`g i j` is one when
`i = j` and zero otherwise), the laboratory's mean is the mixture of its outcomes: no registration on the laboratory
alone reads a cross term between registered outcomes, so each registered outcome stands as a fact. RISK: this is the
algebra of decoherence and holds in the accepted theory too; what the criterion adds is that the reservoir's copy,
once heat has carried it, is not undone. -/
theorem a_registered_record_hides_every_cross_term {R : Type*} [CommRing R] {n : ℕ} (x : Fin n → Fin n → R) :
    labMean x (fun i j => if i = j then 1 else 0) = ∑ i, x i i := by
  simp only [labMean]
  refine Finset.sum_congr rfl (fun i _ => ?_)
  simp [mul_ite, mul_one, mul_zero, Finset.sum_ite_eq]

/-- The bits a record holds: a record of `n` outcomes whose copies are perpendicular holds `log₂ n` bits. -/
noncomputable def bitsHeld (n : ℕ) : ℝ := Real.log n / Real.log 2

/-- Perpendicular copies: the reservoir's copies of outcomes `i` and `j` overlap by one when `i = j` and by zero
otherwise. Over any commutative ring, so complex overlaps enter as they stand. -/
def perpendicularCopies {R : Type*} [CommRing R] {n : ℕ} (g : Fin n → Fin n → R) : Prop :=
  ∀ i j, g i j = if i = j then 1 else 0

/-- The entropy clause of the criterion: the writing raised the reservoir's entropy `dS` by at least `k ln 2` for
each of the `log₂ n` bits. An entropy is defined for every reservoir, in equilibrium or not, so the clause needs no
temperature. -/
def registersEntropy (dS k : ℝ) (n : ℕ) : Prop := k * Real.log 2 * bitsHeld n ≤ dS

/-- The criterion of a registration, whole. The writing of a record of `n` outcomes is a registration when the
reservoir holds the outcomes in perpendicular copies and the writing raised its entropy by at least `k ln 2` for each
of the `log₂ n` bits the record then holds. RATIONALE: the bits are fixed by the copies and not by the weights of the
outcomes, so no state and no observer sets them; a record whose copies overlap holds no registered bit. The theory's
premise beside this definition: a registration ends in one outcome, and no operation undoes it. -/
def registersRecord {R : Type*} [CommRing R] {n : ℕ} (g : Fin n → Fin n → R) (dS k : ℝ) : Prop :=
  perpendicularCopies g ∧ registersEntropy dS k n

/-- The heat a registration of `n` outcomes needs is `k T ln n`: `log₂ n` bits at `k T ln 2` each. -/
theorem the_heat_of_a_registration_is_kT_log_n (kT : ℝ) (n : ℕ) :
    kT * Real.log 2 * bitsHeld n = kT * Real.log n := by
  have h2 : Real.log 2 ≠ 0 := ne_of_gt (Real.log_pos (by norm_num))
  simp only [bitsHeld]
  calc kT * Real.log 2 * (Real.log n / Real.log 2) = kT * Real.log n * (Real.log 2 / Real.log 2) := by ring
    _ = kT * Real.log n := by rw [div_self h2, mul_one]

/-- At a reservoir of temperature `T > 0` the entropy clause is the heat clause: a heat `Q` raises the reservoir's
entropy by `Q / T`, and `k T ln 2` of heat per bit is `k ln 2` of entropy per bit. -/
theorem the_heat_form_is_the_entropy_form (Q T k : ℝ) (n : ℕ) (hT : 0 < T) :
    registers Q (k * T) (bitsHeld n) ↔ registersEntropy (Q / T) k n := by
  simp only [registers, registersEntropy]
  rw [le_div_iff₀ hT]
  have e : k * T * Real.log 2 * bitsHeld n = k * Real.log 2 * bitsHeld n * T := by ring
  constructor
  · intro h; linarith
  · intro h; linarith

/-- A record written by a reversible turn raises no entropy, so it is no registration of two or more outcomes at
any temperature, zero included: the entropy clause has no temperature in it to vanish. -/
theorem a_reversible_record_registers_at_no_temperature (k : ℝ) (n : ℕ) (hk : 0 < k) (hn : 2 ≤ n) :
    ¬ registersEntropy 0 k n := by
  intro h
  simp only [registersEntropy] at h
  rw [the_heat_of_a_registration_is_kT_log_n k n] at h
  have hn' : (1 : ℝ) < n := by exact_mod_cast (by omega : 1 < n)
  have : 0 < k * Real.log n := mul_pos hk (Real.log_pos hn')
  linarith

/-- A record the criterion registers hides every cross term from registrations on its laboratory alone: the
theorem above, now on the records the criterion calls registered. An operation on the laboratory alone followed by a
registration on it is a registration on it, so no operation on the laboratory alone returns a cross term; that none on
laboratory and reservoir together undoes the registration is the theory's premise, not this theorem. -/
theorem a_registered_record_hides_every_cross_term_of_its_laboratory {R : Type*} [CommRing R] {n : ℕ}
    (x g : Fin n → Fin n → R) (dS k : ℝ) (h : registersRecord g dS k) : labMean x g = ∑ i, x i i := by
  have hg : g = fun i j => if i = j then 1 else 0 := funext fun i => funext fun j => h.1 i j
  rw [hg]; exact a_registered_record_hides_every_cross_term x

/-- A record whose copies overlap never registers, whatever entropy its writing raised: it holds no registered bit,
dims the fringe by its overlap (Part III), and the reversible law describes it whole. -/
theorem a_record_whose_copies_overlap_never_registers {R : Type*} [CommRing R] {n : ℕ}
    (g : Fin n → Fin n → R) (i j : Fin n) (hij : i ≠ j) (h : g i j ≠ 0) (dS k : ℝ) :
    ¬ registersRecord g dS k := by
  intro hr
  have e := hr.1 i j
  rw [if_neg hij] at e
  exact h e
-- END CARRIED BLOCK M

end QM

-- CARRIED BLOCK H · SPHYS_Quantum_Mechanics_CC.lean · lines 1838-1864 · md5 12583f9ba03a013797486d3ee346d80c · byte for byte
namespace Hilbert

/-- A vector of ℝ³ in coordinates. -/
@[ext] structure V3 where
  x : ℝ
  y : ℝ
  z : ℝ

/-- The dot product. -/
def dot (u v : V3) : ℝ := u.x * v.x + u.y * v.y + u.z * v.z
/-- The sum of two vectors. -/
def vadd (u v : V3) : V3 := ⟨u.x + v.x, u.y + v.y, u.z + v.z⟩
/-- A vector scaled by a real. -/
def smul (a : ℝ) (u : V3) : V3 := ⟨a * u.x, a * u.y, a * u.z⟩
/-- The opposite vector. -/
def vneg (u : V3) : V3 := ⟨-u.x, -u.y, -u.z⟩
/-- The cross product. -/
def cross (u v : V3) : V3 := ⟨u.y * v.z - u.z * v.y, u.z * v.x - u.x * v.z, u.x * v.y - u.y * v.x⟩

theorem dot_comm (u v : V3) : dot u v = dot v u := by unfold dot; ring

theorem dot_self_nonneg (u : V3) : 0 ≤ dot u u := by
  unfold dot; nlinarith [mul_self_nonneg u.x, mul_self_nonneg u.y, mul_self_nonneg u.z]

theorem dot_cross_left (u v : V3) : dot u (cross u v) = 0 := by unfold dot cross; ring

theorem dot_cross_right (u v : V3) : dot v (cross u v) = 0 := by unfold dot cross; ring
-- END CARRIED BLOCK H

end Hilbert

-- CARRIED BLOCK T1 · SPHYS_Triad_CC.lean · lines 48-247 · md5 b586dffb2bc29dfa1beed359c38f854e · byte for byte
namespace SPHYS.Triad

/-! ## Part I. Stillness: the line a fold fixes -/

/-- A FOLD on a set: a map that, done twice, is nothing. -/
structure Fold (S : Type*) where
  σ : S → S
  invol : ∀ x, σ (σ x) = x

variable {S K : Type*}

/-- STILLNESS: the points the fold fixes. -/
def still (F : Fold S) : Set S := {x | F.σ x = x}

/-- THE GATHERING KIND: a quantity the fold keeps, one reading on both sides of the fold. -/
def Gathering (F : Fold S) (f : S → K) : Prop := ∀ x, f (F.σ x) = f x

/-- THE DIVIDING KIND: a quantity the fold turns to its opposite, two signs. -/
def Dividing [Neg K] (F : Fold S) (f : S → K) : Prop := ∀ x, f (F.σ x) = -f x

/-- Where 2 is not zero in a field, a quantity equal to its own negative is zero. -/
theorem twice_zero_is_zero [Field K] (h2 : (2 : K) ≠ 0) (a : K) (ha : a + a = 0) : a = 0 := by
  have h : (2 : K) * a = 0 := by linear_combination ha
  rcases mul_eq_zero.mp h with h | h
  · exact absurd h h2
  · exact h

/-! ## Part II. The dividing kind is silent on Stillness -/

/-- A QUANTITY OF THE DIVIDING KIND IS SILENT ON STILLNESS: at every point the fold fixes, it is zero. -/
theorem a_dividing_quantity_is_silent_at_stillness [Field K] (h2 : (2 : K) ≠ 0) (F : Fold S) (f : S → K)
    (hf : Dividing F f) (x : S) (hx : x ∈ still F) : f x = 0 := by
  have h := hf x
  have hx' : F.σ x = x := hx
  rw [hx'] at h
  exact twice_zero_is_zero h2 _ (by linear_combination h)

/-- A QUANTITY OF BOTH KINDS IS ZERO EVERYWHERE: the two kinds share nothing but zero. -/
theorem a_quantity_of_both_kinds_is_zero [Field K] (h2 : (2 : K) ≠ 0) (F : Fold S) (f : S → K)
    (hg : Gathering F f) (hd : Dividing F f) (x : S) : f x = 0 :=
  twice_zero_is_zero h2 _ (by linear_combination hd x - hg x)

/-! ## Part III. Every quantity splits, in exactly one way, into the two kinds -/

/-- The gathering part of a quantity: the mean of its two readings across the fold. -/
def gatherPart [Field K] (F : Fold S) (f : S → K) : S → K := fun x => (f x + f (F.σ x)) / 2

/-- The dividing part of a quantity: half the difference of its two readings across the fold. -/
def dividePart [Field K] (F : Fold S) (f : S → K) : S → K := fun x => (f x - f (F.σ x)) / 2

/-- The gathering part is of the gathering kind. -/
theorem the_gathering_part_gathers [Field K] (F : Fold S) (f : S → K) : Gathering F (gatherPart F f) := by
  intro x
  show (f (F.σ x) + f (F.σ (F.σ x))) / 2 = (f x + f (F.σ x)) / 2
  rw [F.invol x]
  ring

/-- The dividing part is of the dividing kind. -/
theorem the_dividing_part_divides [Field K] (F : Fold S) (f : S → K) : Dividing F (dividePart F f) := by
  intro x
  show (f (F.σ x) - f (F.σ (F.σ x))) / 2 = -((f x - f (F.σ x)) / 2)
  rw [F.invol x]
  ring

/-- EVERY QUANTITY IS THE SUM OF ITS TWO PARTS. -/
theorem every_quantity_is_its_two_parts [Field K] (h2 : (2 : K) ≠ 0) (F : Fold S) (f : S → K) (x : S) :
    gatherPart F f x + dividePart F f x = f x := by
  show (f x + f (F.σ x)) / 2 + (f x - f (F.σ x)) / 2 = f x
  rw [← add_div, div_eq_iff h2]
  ring

/-- THE SPLIT IS THE ONLY ONE: a quantity of the gathering kind and one of the dividing kind that sum to `f` are the
two parts of `f`. -/
theorem the_split_is_the_only_one [Field K] (h2 : (2 : K) ≠ 0) (F : Fold S) (f g h : S → K)
    (hg : Gathering F g) (hh : Dividing F h) (hsum : ∀ x, g x + h x = f x) (x : S) :
    g x = gatherPart F f x ∧ h x = dividePart F f x := by
  have e1 := hsum x
  have e2 := hsum (F.σ x)
  rw [hg x, hh x] at e2
  constructor
  · show g x = (f x + f (F.σ x)) / 2
    rw [eq_div_iff h2]
    linear_combination e1 + e2
  · show h x = (f x - f (F.σ x)) / 2
    rw [eq_div_iff h2]
    linear_combination e1 - e2

/-! ## Part IV. Motion that respects the fold keeps Stillness and both kinds -/

/-- MOTION KEEPS STILLNESS: a map that commutes with the fold carries the still line into itself. -/
theorem motion_keeps_stillness (F : Fold S) (φ : S → S) (hφ : ∀ x, φ (F.σ x) = F.σ (φ x)) (x : S)
    (hx : x ∈ still F) : φ x ∈ still F := by
  have hx' : F.σ x = x := hx
  show F.σ (φ x) = φ x
  rw [← hφ x, hx']

/-- MOTION NEVER TURNS THE GATHERING KIND INTO ANOTHER. -/
theorem motion_keeps_the_gathering_kind (F : Fold S) (φ : S → S) (hφ : ∀ x, φ (F.σ x) = F.σ (φ x))
    (f : S → K) (hf : Gathering F f) : Gathering F (f ∘ φ) := by
  intro x
  show f (φ (F.σ x)) = f (φ x)
  rw [hφ x, hf (φ x)]

/-- MOTION NEVER TURNS THE DIVIDING KIND INTO ANOTHER. -/
theorem motion_keeps_the_dividing_kind [Neg K] (F : Fold S) (φ : S → S) (hφ : ∀ x, φ (F.σ x) = F.σ (φ x))
    (f : S → K) (hf : Dividing F f) : Dividing F (f ∘ φ) := by
  intro x
  show f (φ (F.σ x)) = -f (φ x)
  rw [hφ x, hf (φ x)]

/-! ## Part V. The Registrar: reading and writing -/

/-- A READING ACTS ON STATES by multiplication at each point. -/
def readAct [CommRing K] (f : S → K) (φ : S → K) : S → K := fun x => f x * φ x

/-- A READING WITH INVERTIBLE VALUES LOSES NO STATE: its action is one to one. -/
theorem a_reading_loses_no_state [CommRing K] (f g : S → K) (h : ∀ x, f x * g x = 1) :
    Function.Injective (readAct f) := by
  intro φ χ hφχ
  funext x
  have h' : f x * φ x = f x * χ x := congrFun hφχ x
  linear_combination g x * h' + (χ x - φ x) * h x

/-- TWO READINGS MAKE A READING: invertible values compose to invertible values. -/
theorem two_readings_make_a_reading [CommRing K] (f g f' g' : S → K) (h : ∀ x, f x * g x = 1)
    (h' : ∀ x, f' x * g' x = 1) (x : S) : (f x * f' x) * (g x * g' x) = 1 := by
  linear_combination (f' x * g' x) * h x + h' x

/-- The product of a list of readings, read at a point. -/
def readingProd [CommRing K] : List (S → K) → S → K
  | [] => fun _ => 1
  | f :: l => fun x => f x * readingProd l x

/-- ANY NUMBER OF READINGS IS A READING. -/
theorem any_number_of_readings_is_a_reading [CommRing K] (l : List (S → K))
    (hl : ∀ f ∈ l, ∃ g : S → K, ∀ x, f x * g x = 1) : ∃ g : S → K, ∀ x, readingProd l x * g x = 1 := by
  induction l with
  | nil => exact ⟨fun _ => 1, fun x => by simp [readingProd]⟩
  | cons f l ih =>
    obtain ⟨g, hg⟩ := hl f (by simp)
    obtain ⟨g', hg'⟩ := ih (fun f' hf' => hl f' (by simp [hf']))
    refine ⟨fun x => g x * g' x, fun x => ?_⟩
    show f x * readingProd l x * (g x * g' x) = 1
    linear_combination (readingProd l x * g' x) * hg x + hg' x

/-- ANY NUMBER OF READINGS WRITES NOTHING: their joint action is one to one, so no state is merged and no record is
written. -/
theorem any_number_of_readings_writes_nothing [CommRing K] (l : List (S → K))
    (hl : ∀ f ∈ l, ∃ g : S → K, ∀ x, f x * g x = 1) : Function.Injective (readAct (readingProd l)) := by
  obtain ⟨g, hg⟩ := any_number_of_readings_is_a_reading l hl
  exact a_reading_loses_no_state _ g hg

/-- NO READING ERASES: on a set that is not empty, no reading with invertible values sends every state to zero. -/
theorem no_reading_erases [Field K] [Nonempty S] :
    ¬ ∃ f g : S → K, (∀ x, f x * g x = 1) ∧ ∀ φ : S → K, readAct f φ = fun _ => 0 := by
  rintro ⟨f, g, hfg, hz⟩
  obtain ⟨x⟩ := ‹Nonempty S›
  have h0 : f x * 1 = 0 := congrFun (hz (fun _ => 1)) x
  have h1 := hfg x
  rw [mul_one] at h0
  rw [h0, zero_mul] at h1
  exact zero_ne_one h1

/-! ## Part VI. One sign gathers without cancelling; two signs can cancel -/

/-- ENTRIES OF ONE SIGN NEVER CANCEL: two quantities that are not negative sum to zero only if both are zero. -/
theorem entries_of_one_sign_never_cancel (a b : ℝ) (ha : 0 ≤ a) (hb : 0 ≤ b) (h : a + b = 0) :
    a = 0 ∧ b = 0 :=
  ⟨by linarith, by linarith⟩

/-- ENTRIES OF TWO SIGNS CAN CANCEL: two quantities, neither zero, can sum to zero. -/
theorem entries_of_two_signs_can_cancel : ∃ a b : ℝ, a ≠ 0 ∧ b ≠ 0 ∧ a + b = 0 :=
  ⟨1, -1, by norm_num, by norm_num, by norm_num⟩

/-! ## Part VII. The form of the triad -/

/-- THE FORM OF THE TRIAD. On any set with a fold, over a field where 2 is not zero: every quantity is the sum of a
part of the gathering kind and a part of the dividing kind, and of no other such pair; the dividing kind is silent on
Stillness; Motion that respects the fold keeps Stillness and both kinds; and any number of readings is a reading that
writes nothing. -/
theorem the_form_of_the_triad [Field K] (h2 : (2 : K) ≠ 0) (F : Fold S) :
    (∀ f : S → K, Gathering F (gatherPart F f) ∧ Dividing F (dividePart F f) ∧
      ∀ x, gatherPart F f x + dividePart F f x = f x) ∧
    (∀ f g h : S → K, Gathering F g → Dividing F h → (∀ x, g x + h x = f x) →
      ∀ x, g x = gatherPart F f x ∧ h x = dividePart F f x) ∧
    (∀ f : S → K, Dividing F f → ∀ x ∈ still F, f x = 0) ∧
    (∀ φ : S → S, (∀ x, φ (F.σ x) = F.σ (φ x)) →
      (∀ x ∈ still F, φ x ∈ still F) ∧
      (∀ f : S → K, Gathering F f → Gathering F (f ∘ φ)) ∧
      (∀ f : S → K, Dividing F f → Dividing F (f ∘ φ))) ∧
    (∀ l : List (S → K), (∀ f ∈ l, ∃ g : S → K, ∀ x, f x * g x = 1) →
      Function.Injective (readAct (readingProd l))) :=
  ⟨fun f => ⟨the_gathering_part_gathers F f, the_dividing_part_divides F f,
      every_quantity_is_its_two_parts h2 F f⟩,
   fun f g h hg hh hs x => the_split_is_the_only_one h2 F f g h hg hh hs x,
   fun f hf x hx => a_dividing_quantity_is_silent_at_stillness h2 F f hf x hx,
   fun φ hφ => ⟨fun x hx => motion_keeps_stillness F φ hφ x hx,
      fun f hf => motion_keeps_the_gathering_kind F φ hφ f hf,
      fun f hf => motion_keeps_the_dividing_kind F φ hφ f hf⟩,
   fun l hl => any_number_of_readings_writes_nothing l hl⟩
-- END CARRIED BLOCK T1

/-! ## Part VIII. The seat is a fold: Stillness, Motion and the Registrar on one structure

RATIONALE. Parts I to VII hold for any fold. The seat of the gravity master (`SPHYS.Quantization.Seat`, block Q) is a
fold with a registration the fold keeps. Here the two are joined: Stillness is the seat's line, Motion is its fold, and
the Registrar is its registration. DESIGN: one map `seatFold` reads a seat as a fold, so that the kinds and the still
line of Parts I to VII apply on a seat (Parts XI, XIV, XV); Parts IX, X and XIII state the legs on the seat's own
predicates, and Part XII states its folds directly.
-/

/-- THE FOLD OF A SEAT: the seat's own involution, read as a fold. -/
def seatFold {X Y : Type} (σ : Quantization.Seat X Y) : Fold X := ⟨σ.fold, σ.involutive⟩

/-- STILLNESS IS THE SEAT'S LINE: a configuration lies on the line exactly when each of its members is still. -/
theorem stillness_is_the_line {X Y : Type} (σ : Quantization.Seat X Y) (S : X → Prop) :
    Quantization.AllFixed σ S ↔ ∀ a, S a → a ∈ still (seatFold σ) := Iff.rfl

/-- THE REGISTRAR GATHERS. Every registration of a seat is a quantity of the gathering kind under the seat's fold. -/
theorem every_registration_gathers {X K : Type} (σ : Quantization.Seat X K) : Gathering (seatFold σ) σ.reg :=
  σ.keeps

/-- THE REGISTRAR NEVER DIVIDES. A registration of the dividing kind, with values in a field where 2 is not zero, is
zero at every point: the Registrar records no quantity of two signs. -/
theorem a_registration_of_the_dividing_kind_is_zero {X K : Type} [Field K] (h2 : (2 : K) ≠ 0)
    (σ : Quantization.Seat X K) (hd : Dividing (seatFold σ) σ.reg) (a : X) : σ.reg a = 0 :=
  a_quantity_of_both_kinds_is_zero h2 (seatFold σ) σ.reg (every_registration_gathers σ) hd a

/-! ## Part IX. The legs are independent in definition

RATIONALE. The composite is a configuration with all three legs: on the line (Stillness), closed under the fold
(Motion's form) and witnessed (the Registrar's witness). The gravity master proves that Motion's form and the witness
give Stillness (`the_triaxial_theorem`). Here the rest of what follows from what is settled. Stillness gives Motion's
form, so the composite follows from each pair that holds the witness. No law that holds on every seat gives the witness
from Stillness and Motion's form, or Stillness from one leg alone: two seats, of two points and of four, show the three.
READING. These theorems say which conditions follow from which. They show the legs are independent in definition. They
do not show that a leg can be had apart in being: no configuration below holds an existent with a leg missing (Part XV,
`the_separations_are_failures_of_existence`).
RISK. Stillness gives Motion's form in definition, so the two are not independent there; the witness is the leg no
other pair gives. -/

/-- STILLNESS HOLDS MOTION'S FORM: a configuration on the line is closed under the fold. -/
theorem stillness_holds_the_form {X Y : Type} (σ : Quantization.Seat X Y) (S : X → Prop)
    (h : Quantization.AllFixed σ S) : Quantization.Folded σ S := by
  intro a ha
  rw [h a ha]
  exact ha

/-- THE COMPOSITE, TWO WAYS: Stillness with the witness is Motion's form with the witness. -/
theorem the_composite_two_ways {X Y : Type} (σ : Quantization.Seat X Y) (S : X → Prop) :
    (Quantization.AllFixed σ S ∧ Quantization.Witnessed σ S) ↔
      (Quantization.Folded σ S ∧ Quantization.Witnessed σ S) :=
  ⟨fun h => ⟨stillness_holds_the_form σ S h.1, h.2⟩,
   fun h => ⟨Quantization.the_triaxial_theorem σ S h.1 h.2, h.2⟩⟩

/-- MOTION IS LIVE EXACTLY WHERE THE FOLD MOVES A POINT: there is a configuration closed under the fold and not on
the line exactly when some point is moved. Where nothing moves, every configuration is still and the triaxial theorem
says nothing; where a point moves, its orbit is such a configuration. -/
theorem motion_is_live_iff {X Y : Type} (σ : Quantization.Seat X Y) :
    (∃ S : X → Prop, Quantization.Folded σ S ∧ ¬ Quantization.AllFixed σ S) ↔ ∃ a, σ.fold a ≠ a := by
  constructor
  · rintro ⟨S, -, hS⟩
    by_contra h
    exact hS (fun a _ => Classical.byContradiction (fun hne => h ⟨a, hne⟩))
  · rintro ⟨a, ha⟩
    refine ⟨fun x => x = a ∨ x = σ.fold a, ?_, fun h => ha (h a (Or.inl rfl))⟩
    intro x hx
    rcases hx with hx | hx
    · exact Or.inr (by rw [hx])
    · exact Or.inl (by rw [hx, σ.involutive])

/-- THE SEAT OF BARE MOTION: two points the fold exchanges, read alike. -/
def swapSeat : Quantization.Seat Bool Unit := ⟨fun b => !b, fun b => by cases b <;> rfl, fun _ => (), fun _ => rfl⟩

/-- THE SEAT OF A HALF-MOVED PLANE: four points; the fold exchanges the two of one row and fixes the two of the
other; all are read alike. -/
def rowSeat : Quantization.Seat (Bool × Bool) Unit :=
  ⟨fun p => (p.1, if p.1 then !p.2 else p.2), fun p => by obtain ⟨a, b⟩ := p; cases a <;> cases b <;> rfl,
   fun _ => (), fun _ => rfl⟩

/-- MOTION'S FORM DOES NOT GIVE STILLNESS: a configuration closed under the fold that is neither witnessed nor on the
line. -/
theorem motions_form_does_not_give_stillness :
    Quantization.Folded swapSeat (fun _ => True) ∧ ¬ Quantization.Witnessed swapSeat (fun _ => True) ∧
      ¬ Quantization.AllFixed swapSeat (fun _ => True) :=
  ⟨fun _ _ => trivial,
   fun w => by simpa using w true false trivial trivial rfl,
   fun h => by simpa [swapSeat] using h true trivial⟩

/-- THE WITNESS DOES NOT GIVE STILLNESS: a witnessed configuration that is neither closed under the fold nor on the
line. -/
theorem the_witness_does_not_give_stillness :
    Quantization.Witnessed swapSeat (fun b => b = true) ∧ ¬ Quantization.Folded swapSeat (fun b => b = true) ∧
      ¬ Quantization.AllFixed swapSeat (fun b => b = true) :=
  ⟨fun _ _ ha hb _ => ha.trans hb.symm,
   fun f => by simpa [swapSeat] using f true rfl,
   fun h => by simpa [swapSeat] using h true rfl⟩

/-- STILLNESS AND MOTION'S FORM DO NOT GIVE THE WITNESS: on a seat whose fold moves a point, a configuration on the
line and closed under the fold holds two points read alike. -/
theorem stillness_and_form_do_not_give_the_witness :
    rowSeat.fold (true, false) ≠ (true, false) ∧
      Quantization.AllFixed rowSeat (fun p => p.1 = false) ∧ Quantization.Folded rowSeat (fun p => p.1 = false) ∧
      ¬ Quantization.Witnessed rowSeat (fun p => p.1 = false) := by
  refine ⟨by decide, ?_, ?_, ?_⟩
  · rintro ⟨a, b⟩ h
    have h' : a = false := h
    subst h'
    rfl
  · rintro ⟨a, b⟩ h
    have h' : a = false := h
    subst h'
    exact rfl
  · intro w
    have e := w (false, false) (false, true) rfl rfl rfl
    simp at e

/-- THE LEGS IN DEFINITION. On every seat, Motion's form with the witness gives Stillness, and Stillness gives
Motion's form. No law that holds on every seat gives the witness from Stillness and Motion's form, nor Stillness from
Motion's form alone or from the witness alone. So the composite follows from each pair that holds the witness, and
from no other. -/
theorem the_legs_in_definition :
    (∀ (X Y : Type) (σ : Quantization.Seat X Y) (S : X → Prop),
      Quantization.Folded σ S → Quantization.Witnessed σ S → Quantization.AllFixed σ S) ∧
    (∀ (X Y : Type) (σ : Quantization.Seat X Y) (S : X → Prop),
      Quantization.AllFixed σ S → Quantization.Folded σ S) ∧
    ¬ (∀ (X Y : Type) (σ : Quantization.Seat X Y) (S : X → Prop),
      Quantization.AllFixed σ S → Quantization.Folded σ S → Quantization.Witnessed σ S) ∧
    ¬ (∀ (X Y : Type) (σ : Quantization.Seat X Y) (S : X → Prop),
      Quantization.Folded σ S → Quantization.AllFixed σ S) ∧
    ¬ (∀ (X Y : Type) (σ : Quantization.Seat X Y) (S : X → Prop),
      Quantization.Witnessed σ S → Quantization.AllFixed σ S) :=
  ⟨fun _ _ σ S f w => Quantization.the_triaxial_theorem σ S f w,
   fun _ _ σ S h => stillness_holds_the_form σ S h,
   fun h => stillness_and_form_do_not_give_the_witness.2.2.2
     (h _ _ rowSeat _ stillness_and_form_do_not_give_the_witness.2.1
       stillness_and_form_do_not_give_the_witness.2.2.1),
   fun h => motions_form_does_not_give_stillness.2.2 (h _ _ swapSeat _ motions_form_does_not_give_stillness.1),
   fun h => the_witness_does_not_give_stillness.2.2 (h _ _ swapSeat _ the_witness_does_not_give_stillness.1)⟩

/-! ## Part X. The minimum composite and its quanta -/

/-- THE MINIMUM QUANTA. On every seat: the orbit of a point under Motion holds one registration; on the line the orbit
is one point and off the line two; in a configuration closed under the fold every member holds its registration
whole or by halves, and no third way; and in the composite every member is one point on the line, two members are
one exactly when their registrations are one, and the configuration is quantized by the registration. -/
theorem the_minimum_quanta {X Y : Type} (σ : Quantization.Seat X Y) :
    (∀ a, (σ.reg '' ({a, σ.fold a} : Set X)).ncard = 1) ∧
    (∀ a, σ.fold a = a → ({a, σ.fold a} : Set X).ncard = 1) ∧
    (∀ a, σ.fold a ≠ a → ({a, σ.fold a} : Set X).ncard = 2) ∧
    (∀ S : X → Prop, Quantization.Folded σ S → ∀ a, S a →
      σ.fold a = a ∨ (S (σ.fold a) ∧ σ.fold a ≠ a ∧ σ.reg (σ.fold a) = σ.reg a)) ∧
    (∀ S : X → Prop, Quantization.Folded σ S → Quantization.Witnessed σ S →
      (∀ a, S a → σ.fold a = a) ∧ (∀ a b, S a → S b → (a = b ↔ σ.reg a = σ.reg b)) ∧
        Quantization.Quantized σ S) :=
  ⟨Quantization.the_orbit_has_one_registration σ,
   Quantization.on_the_line_the_orbit_is_one_point σ,
   Quantization.off_the_line_the_orbit_is_two_points σ,
   Quantization.whole_or_by_halves σ,
   Quantization.the_existents_are_atoms σ⟩

/-! ## Part XI. Gravity: the Registrar's gathering reading

RATIONALE. On the particle map (block Q) gravity's reading is the seat's registration, so it is of the gathering
kind; electric charge is of the dividing kind. On the time mirror the level gathers and the rate divides. Read off
the record, as the gravity master postulates, the field holds no commutator (block R), so it has no ladder. Within
the family a·Ric + b·Scal·g + c·g, with its source conserved (the gravity master's premises P1 and P2), its law is
forced by conservation on every geometry, the term in the metric left free (block G). The forced law's reading of a
fluid in four dimensions is ρ + 3p (block G): one-signed for ordinary matter, negative for a source whose pressure
is below minus a third of its density, the vacuum's form of positive density among them.
BRIDGE, NOT THEOREM: that gravity's reading of a particle is the frequency of its energy is block Q's particle model;
the gravity master's premise P3 asks only that gravity read some function of the registration. -/

/-- GRAVITY GATHERS: gravity's reading of a particle is of the gathering kind under the particle map; matter and
antimatter are read alike. -/
theorem gravity_gathers : Gathering (seatFold Quantization.particleSeat) Quantization.grav :=
  every_registration_gathers Quantization.particleSeat

/-- THE CHARGE DIVIDES: electric charge (three times the charge, read in ℚ) is of the dividing kind under the particle
map. -/
theorem the_charge_divides : Dividing (seatFold Quantization.particleSeat) (fun c => ((c.q3 : ℤ) : ℚ)) := by
  intro c
  show (((Quantization.bar c).q3 : ℤ) : ℚ) = -((c.q3 : ℤ) : ℚ)
  simp [Quantization.bar]

/-- THE CHARGE IS SILENT ON THE STILL LINE: a particle the particle map fixes carries no charge. -/
theorem the_charge_is_silent_on_the_still_line (c : Quantization.Particle)
    (hc : c ∈ still (seatFold Quantization.particleSeat)) : c.q3 = 0 := by
  have h : ((c.q3 : ℤ) : ℚ) = 0 :=
    a_dividing_quantity_is_silent_at_stillness (two_ne_zero : (2 : ℚ) ≠ 0) _ _ the_charge_divides c hc
  exact_mod_cast h

/-- NO REGISTRATION READS THE CHARGE: the charge divides and is not zero, so it does not gather; gravity, a
registration, cannot read it. -/
theorem no_registration_reads_the_charge :
    ¬ Gathering (seatFold Quantization.particleSeat) (fun c => ((c.q3 : ℤ) : ℚ)) := by
  intro hg
  have h : (((1 : ℤ) : ℤ) : ℚ) = 0 :=
    a_quantity_of_both_kinds_is_zero (two_ne_zero : (2 : ℚ) ≠ 0) _ _ hg the_charge_divides ⟨1, 0, 0, 0, ⟨0, 0⟩⟩
  norm_num at h

/-- THE RATE DIVIDES under the time mirror. -/
theorem the_rate_divides : Dividing (seatFold Quantization.timeSeat) (fun c => ((c.energy.rate : ℤ) : ℚ)) := by
  intro c
  show (((Quantization.tmirror c).energy.rate : ℤ) : ℚ) = -((c.energy.rate : ℤ) : ℚ)
  simp [Quantization.tmirror]

/-- THE LEVEL GATHERS under the time mirror. -/
theorem the_level_gathers : Gathering (seatFold Quantization.timeSeat) Quantization.level :=
  every_registration_gathers Quantization.timeSeat

/-- GRAVITY'S LAW IS FORCED AND ITS VACUUM TERM IS FREE. A law a·Ric + b·Scal·g + c·g with integer coefficients that
has no divergence on every geometry has a + 2b = 0; and for every law with a + 2b = 0, whatever c, twice its
divergence vanishes on every geometry. Where 2x = 0 gives x = 0 the divergence itself vanishes
(`the_forced_law_has_no_divergence_where_two_cancels`). -/
theorem gravitys_law_is_forced (a b c : ℤ) :
    ((∀ (A : Type) [CommRing A] (L : Type) [LieRing L] [Module A L] (G : Geometry.Geom A L)
        (ι : Type) [Fintype ι] [DecidableEq ι] (F : Geometry.Frame G ι) (Z : L),
        Geometry.divLaw G F (a : A) (b : A) (c : A) Z = 0) → a + 2 * b = 0) ∧
    (a + 2 * b = 0 → ∀ (A : Type) [CommRing A] (L : Type) [LieRing L] [Module A L] (G : Geometry.Geom A L)
        (ι : Type) [Fintype ι] [DecidableEq ι] (F : Geometry.Frame G ι) (Z : L),
        2 * Geometry.divLaw G F (a : A) (b : A) (c : A) Z = 0) := by
  refine ⟨Geometry.conservation_on_every_geometry_forces_the_ratio a b c, ?_⟩
  intro hab A _ L _ _ G ι _ _ F Z
  exact Geometry.the_forced_ratio_is_conserved_on_every_geometry a b c hab G F Z

/-- WHERE TWO CANCELS, THE FORCED LAW HAS NO DIVERGENCE. On a geometry whose functions satisfy 2x = 0 only at x = 0,
every law with a + 2b = 0 has no divergence, whatever c. -/
theorem the_forced_law_has_no_divergence_where_two_cancels (a b c : ℤ) (hab : a + 2 * b = 0)
    {A : Type*} [CommRing A] (h2 : Geometry.NoTwoTorsion A) {L : Type*} [LieRing L] [Module A L]
    (G : Geometry.Geom A L) {ι : Type*} [Fintype ι] [DecidableEq ι] (F : Geometry.Frame G ι) (Z : L) :
    Geometry.divLaw G F (a : A) (b : A) (c : A) Z = 0 :=
  h2 _ (Geometry.the_forced_ratio_is_conserved_on_every_geometry a b c hab G F Z)

/-- ORDINARY MATTER IS READ WITH ONE SIGN. In four dimensions, along a fluid's own time, the forced law reads ρ + 3p,
which is not negative where neither density nor pressure is. -/
theorem ordinary_matter_reads_one_sign {L : Type*} [LieRing L] [Module ℝ L] (G : Geometry.Geom ℝ L)
    {ι : Type*} [Fintype ι] [DecidableEq ι] (F : Geometry.Frame G ι) (hn : Fintype.card ι = 4) (u : L)
    (hu : G.g u u = -1) (ρ p : ℝ) (hρ : 0 ≤ ρ) (hp : 0 ≤ p) :
    0 ≤ Geometry.rev G F (Geometry.fluid G u ρ p) u u := by
  rw [Geometry.active_density_in_four G F hn u ρ p hu]
  linarith

/-- THE VACUUM'S FORM IS READ AS MINUS TWICE ITS DENSITY. A source whose pressure is minus its density is read -2ρ,
negative exactly where its density is positive (`the_vacuum_form_is_read_negative_iff`). -/
theorem the_vacuum_form_reads_minus_twice_its_density {L : Type*} [LieRing L] [Module ℝ L] (G : Geometry.Geom ℝ L)
    {ι : Type*} [Fintype ι] [DecidableEq ι] (F : Geometry.Frame G ι) (hn : Fintype.card ι = 4) (u : L)
    (hu : G.g u u = -1) (ρ : ℝ) :
    Geometry.rev G F (Geometry.fluid G u ρ (-ρ)) u u = -2 * ρ := by
  rw [Geometry.active_density_in_four G F hn u ρ (-ρ) hu]
  ring

/-- THE VACUUM'S FORM IS READ NEGATIVE EXACTLY WHERE ITS DENSITY IS POSITIVE. -/
theorem the_vacuum_form_is_read_negative_iff {L : Type*} [LieRing L] [Module ℝ L] (G : Geometry.Geom ℝ L)
    {ι : Type*} [Fintype ι] [DecidableEq ι] (F : Geometry.Frame G ι) (hn : Fintype.card ι = 4) (u : L)
    (hu : G.g u u = -1) (ρ : ℝ) :
    Geometry.rev G F (Geometry.fluid G u ρ (-ρ)) u u < 0 ↔ 0 < ρ := by
  rw [the_vacuum_form_reads_minus_twice_its_density G F hn u hu ρ]
  constructor <;> intro h <;> linarith

/-- THE READING IS NEGATIVE EXACTLY BELOW A THIRD: ρ + 3p < 0 exactly when 3p < -ρ. -/
theorem the_reading_is_negative_iff {L : Type*} [LieRing L] [Module ℝ L] (G : Geometry.Geom ℝ L)
    {ι : Type*} [Fintype ι] [DecidableEq ι] (F : Geometry.Frame G ι) (hn : Fintype.card ι = 4) (u : L)
    (hu : G.g u u = -1) (ρ p : ℝ) :
    Geometry.rev G F (Geometry.fluid G u ρ p) u u < 0 ↔ 3 * p < -ρ := by
  rw [Geometry.active_density_in_four G F hn u ρ p hu]
  constructor <;> intro h <;> linarith

/-- ORDINARY SOURCES NEVER CANCEL: the numbers ρ + 3p, the forced law's readings in four dimensions, of finitely many
sources of density and pressure not negative sum to zero only when every source is empty. -/
theorem ordinary_sources_never_cancel (l : List (ℝ × ℝ)) (h : ∀ x ∈ l, 0 ≤ x.1 ∧ 0 ≤ x.2)
    (hs : (l.map (fun x => x.1 + 3 * x.2)).sum = 0) : ∀ x ∈ l, x.1 = 0 ∧ x.2 = 0 := by
  induction l with
  | nil => intro x hx; simp at hx
  | cons y l ih =>
    have hy := h y (by simp)
    have hl : ∀ x ∈ l, 0 ≤ x.1 ∧ 0 ≤ x.2 := fun x hx => h x (by simp [hx])
    have hnn : 0 ≤ (l.map (fun x => x.1 + 3 * x.2)).sum := by
      apply List.sum_nonneg
      intro z hz
      obtain ⟨x, hx, rfl⟩ := List.mem_map.mp hz
      have := hl x hx
      linarith
    rw [List.map_cons, List.sum_cons] at hs
    have hrest : (l.map (fun x => x.1 + 3 * x.2)).sum = 0 := by linarith
    intro x hx
    rcases List.mem_cons.mp hx with rfl | hx
    · constructor <;> linarith
    · exact ih hl hrest x hx

/-- A SOURCE OF THE SECOND SIGN CAN CANCEL: matter of density 2 without pressure and a source of the vacuum's form of
density 1 are read 2 and -2. -/
theorem a_source_of_the_second_sign_can_cancel :
    ∃ ρ ρ' : ℝ, 0 < ρ ∧ 0 < ρ' ∧ (ρ + 3 * 0) + (ρ' + 3 * (-ρ')) = 0 :=
  ⟨2, 1, by norm_num, by norm_num, by norm_num⟩

/-- GRAVITY IN THE TRIAD. Gravity's reading gathers and charge, which divides, is no registration; a configuration
closed under the particle map and witnessed by gravity holds only the neutral, and a charged particle with its
antiparticle is two on one reading; the field read off the record has no ladder on any space of states; conservation
on every geometry forces a + 2b = 0; in four dimensions the forced law reads ordinary matter with one sign and the
vacuum's form as -2ρ; and the numbers ρ + 3p of ordinary sources sum to zero only when every source is empty, while
ρ + 3(-ρ) is negative for ρ > 0. -/
theorem gravity_in_the_triad :
    Gathering (seatFold Quantization.particleSeat) Quantization.grav ∧
    ¬ Gathering (seatFold Quantization.particleSeat) (fun c => ((c.q3 : ℤ) : ℚ)) ∧
    (∀ S : Quantization.Particle → Prop, Quantization.Folded Quantization.particleSeat S →
      Quantization.Witnessed Quantization.particleSeat S → ∀ c, S c → Quantization.Neutral c) ∧
    (∀ c : Quantization.Particle, ¬ Quantization.Neutral c →
      Quantization.bar c ≠ c ∧ Quantization.grav (Quantization.bar c) = Quantization.grav c) ∧
    (∀ (Rec A E : Type) [CommRing A] [Ring E] [Nontrivial E] (ρ : (Rec → A) →+* E) (F G : Rec → A),
      ρ F * ρ G - ρ G * ρ F ≠ 1) ∧
    (∀ a b c : ℤ, (∀ (A : Type) [CommRing A] (L : Type) [LieRing L] [Module A L] (G : Geometry.Geom A L)
        (ι : Type) [Fintype ι] [DecidableEq ι] (F : Geometry.Frame G ι) (Z : L),
        Geometry.divLaw G F (a : A) (b : A) (c : A) Z = 0) → a + 2 * b = 0) ∧
    (∀ (L : Type) [LieRing L] [Module ℝ L] (G : Geometry.Geom ℝ L) (ι : Type) [Fintype ι] [DecidableEq ι]
        (F : Geometry.Frame G ι), Fintype.card ι = 4 → ∀ u : L, G.g u u = -1 →
        (∀ ρ p : ℝ, 0 ≤ ρ → 0 ≤ p → 0 ≤ Geometry.rev G F (Geometry.fluid G u ρ p) u u) ∧
        ∀ ρ : ℝ, Geometry.rev G F (Geometry.fluid G u ρ (-ρ)) u u = -2 * ρ) ∧
    (∀ l : List (ℝ × ℝ), (∀ x ∈ l, 0 ≤ x.1 ∧ 0 ≤ x.2) →
      (l.map (fun x => x.1 + 3 * x.2)).sum = 0 → ∀ x ∈ l, x.1 = 0 ∧ x.2 = 0) ∧
    (∀ ρ : ℝ, 0 < ρ → ρ + 3 * (-ρ) < 0) := by
  refine ⟨gravity_gathers, no_registration_reads_the_charge,
    fun S f w => (Quantization.gravity_counts_the_neutral S f w).1,
    Quantization.a_charged_particle_is_two_on_one_reading, ?_,
    fun a b c => (gravitys_law_is_forced a b c).1, ?_, ordinary_sources_never_cancel, ?_⟩
  · intro Rec A E _ _ _ ρ F G
    exact Record.the_field_of_the_record_has_no_ladder ρ F G
  · intro L _ _ G ι _ _ F hn u hu
    exact ⟨fun ρ p hρ hp => ordinary_matter_reads_one_sign G F hn u hu ρ p hρ hp,
      fun ρ => the_vacuum_form_reads_minus_twice_its_density G F hn u hu ρ⟩
  · intro ρ hρ
    linarith

/-! ## Part XII. Magnetism: the dividing force of Motion

RATIONALE. The fold of motion reverses a velocity; its still line is rest. The force on a moving charge,
q (E + v × B), splits under that fold in exactly one way (Part III): the electric force is its gathering part and the
magnetic force its dividing part. So the magnetic force is silent at rest (Part II); by direct computation it does no
work and is cancelled by an opposite charge. Under the two folds of a moving charge (the charge reversed, the velocity
reversed), which commute, kinds compose as signs (`kinds_compose_as_signs`), and the forces fill four cells.
BRIDGE, NOT THEOREM: the force law q (E + v × B) is taken as given; the file proves its split. -/

/-- A velocity reversed twice is the velocity. -/
theorem vneg_vneg (v : Hilbert.V3) : Hilbert.vneg (Hilbert.vneg v) = v := by
  ext <;> simp [Hilbert.vneg]

/-- THE FOLD OF MOTION: a velocity reversed. -/
def motionFold : Fold Hilbert.V3 := ⟨Hilbert.vneg, vneg_vneg⟩

/-- THE STILL LINE OF MOTION IS REST: the only velocity the fold fixes is zero. -/
theorem the_still_line_of_motion_is_rest (v : Hilbert.V3) : v ∈ still motionFold ↔ v = ⟨0, 0, 0⟩ := by
  constructor
  · intro h
    have h' : Hilbert.vneg v = v := h
    have hx : -v.x = v.x := congrArg Hilbert.V3.x h'
    have hy : -v.y = v.y := congrArg Hilbert.V3.y h'
    have hz : -v.z = v.z := congrArg Hilbert.V3.z h'
    ext
    · show v.x = 0
      linarith
    · show v.y = 0
      linarith
    · show v.z = 0
      linarith
  · rintro rfl
    show Hilbert.vneg ⟨0, 0, 0⟩ = ⟨0, 0, 0⟩
    ext <;> simp [Hilbert.vneg]

/-- The electric force on a charge `q` in a field `E`: the same at every velocity. -/
def electricForce (q : ℝ) (E : Hilbert.V3) (_v : Hilbert.V3) : Hilbert.V3 := Hilbert.smul q E

/-- The magnetic force on a charge `q` moving at `v` in a field `B`: `q v × B`. -/
def magneticForce (q : ℝ) (B v : Hilbert.V3) : Hilbert.V3 := Hilbert.smul q (Hilbert.cross v B)

/-- The force on a moving charge: the electric force and the magnetic force added. -/
def lorentzForce (q : ℝ) (E B v : Hilbert.V3) : Hilbert.V3 :=
  Hilbert.vadd (electricForce q E v) (magneticForce q B v)

/-- A component of a vector: one of its three coordinates. -/
def IsComponent (π : Hilbert.V3 → ℝ) : Prop := π = Hilbert.V3.x ∨ π = Hilbert.V3.y ∨ π = Hilbert.V3.z

/-- THE ELECTRIC FORCE GATHERS under the fold of motion. -/
theorem the_electric_force_gathers (q : ℝ) (E : Hilbert.V3) (π : Hilbert.V3 → ℝ) :
    Gathering motionFold (fun v => π (electricForce q E v)) := fun _ => rfl

/-- THE MAGNETIC FORCE DIVIDES under the fold of motion, component by component. -/
theorem the_magnetic_force_divides (q : ℝ) (B : Hilbert.V3) (π : Hilbert.V3 → ℝ) (hπ : IsComponent π) :
    Dividing motionFold (fun v => π (magneticForce q B v)) := by
  rcases hπ with rfl | rfl | rfl <;> intro v <;>
    simp only [motionFold, magneticForce, Hilbert.smul, Hilbert.cross, Hilbert.vneg] <;> ring

/-- THE FORCE ON A MOVING CHARGE SPLITS INTO ELECTRIC AND MAGNETIC, IN EXACTLY ONE WAY: component by component, the
electric force is the gathering part of the whole force under the fold of motion, and the magnetic force is its
dividing part. -/
theorem the_lorentz_force_splits (q : ℝ) (E B : Hilbert.V3) (π : Hilbert.V3 → ℝ) (hπ : IsComponent π)
    (v : Hilbert.V3) :
    π (electricForce q E v) = gatherPart motionFold (fun w => π (lorentzForce q E B w)) v ∧
    π (magneticForce q B v) = dividePart motionFold (fun w => π (lorentzForce q E B w)) v :=
  the_split_is_the_only_one (two_ne_zero : (2 : ℝ) ≠ 0) motionFold (fun w => π (lorentzForce q E B w))
    (fun w => π (electricForce q E w)) (fun w => π (magneticForce q B w))
    (the_electric_force_gathers q E π) (the_magnetic_force_divides q B π hπ)
    (fun w => by rcases hπ with rfl | rfl | rfl <;> rfl) v

/-- THE SPLIT, AS VECTORS. The electric force is half the sum of the whole force at a velocity and at its reversal,
and the magnetic force is half the difference: the gathering and the dividing parts, read on the whole vector. -/
theorem the_lorentz_force_splits_as_vectors (q : ℝ) (E B v : Hilbert.V3) :
    electricForce q E v =
      Hilbert.smul (1 / 2) (Hilbert.vadd (lorentzForce q E B v) (lorentzForce q E B (Hilbert.vneg v))) ∧
    magneticForce q B v =
      Hilbert.smul (1 / 2)
        (Hilbert.vadd (lorentzForce q E B v) (Hilbert.vneg (lorentzForce q E B (Hilbert.vneg v)))) := by
  constructor <;> ext <;>
    simp only [electricForce, magneticForce, lorentzForce, Hilbert.smul, Hilbert.vadd, Hilbert.vneg, Hilbert.cross] <;>
    ring

/-- THE SPLIT, AS VECTORS, IS THE ONLY ONE. Two vector fields of velocity, one kept by the reversal of velocity and
one turned by it, that add to the force on a moving charge are the electric force and the magnetic force. -/
theorem the_lorentz_split_as_vectors_is_the_only_one (q : ℝ) (E B : Hilbert.V3) (g h : Hilbert.V3 → Hilbert.V3)
    (hg : ∀ v, g (Hilbert.vneg v) = g v) (hh : ∀ v, h (Hilbert.vneg v) = Hilbert.vneg (h v))
    (hs : ∀ v, Hilbert.vadd (g v) (h v) = lorentzForce q E B v) (v : Hilbert.V3) :
    g v = electricForce q E v ∧ h v = magneticForce q B v := by
  have e1 := hs v
  have e2 := hs (Hilbert.vneg v)
  rw [hg v, hh v] at e2
  have x1 := congrArg Hilbert.V3.x e1
  have y1 := congrArg Hilbert.V3.y e1
  have z1 := congrArg Hilbert.V3.z e1
  have x2 := congrArg Hilbert.V3.x e2
  have y2 := congrArg Hilbert.V3.y e2
  have z2 := congrArg Hilbert.V3.z e2
  simp only [Hilbert.vadd, Hilbert.vneg, lorentzForce, electricForce, magneticForce, Hilbert.smul, Hilbert.cross]
    at x1 y1 z1 x2 y2 z2
  refine ⟨?_, ?_⟩ <;> ext <;> simp only [electricForce, magneticForce, Hilbert.smul, Hilbert.cross] <;> linarith

/-- THE MAGNETIC FORCE IS SILENT AT REST, by the silence of the dividing kind on the still line. -/
theorem the_magnetic_force_is_silent_at_rest (q : ℝ) (B : Hilbert.V3) (π : Hilbert.V3 → ℝ) (hπ : IsComponent π) :
    π (magneticForce q B ⟨0, 0, 0⟩) = 0 :=
  a_dividing_quantity_is_silent_at_stillness (two_ne_zero : (2 : ℝ) ≠ 0) motionFold _
    (the_magnetic_force_divides q B π hπ) _ ((the_still_line_of_motion_is_rest _).mpr rfl)

/-- THE MAGNETIC FORCE DOES NO WORK: it is perpendicular to the velocity. -/
theorem the_magnetic_force_does_no_work (q : ℝ) (B v : Hilbert.V3) : Hilbert.dot v (magneticForce q B v) = 0 := by
  simp only [Hilbert.dot, magneticForce, Hilbert.smul, Hilbert.cross]
  ring

/-- ONLY THE GATHERING FORCE WORKS: the power of the whole force is the power of the electric force. -/
theorem only_the_gathering_force_works (q : ℝ) (E B v : Hilbert.V3) :
    Hilbert.dot v (lorentzForce q E B v) = q * Hilbert.dot v E := by
  simp only [Hilbert.dot, lorentzForce, electricForce, magneticForce, Hilbert.vadd, Hilbert.smul, Hilbert.cross]
  ring

/-- OPPOSITE CHARGES CANCEL IN THE MAGNETIC FORCE: the dividing kind has two signs. -/
theorem opposite_charges_cancel_in_the_magnetic_force (q : ℝ) (B v : Hilbert.V3) :
    Hilbert.vadd (magneticForce q B v) (magneticForce (-q) B v) = ⟨0, 0, 0⟩ := by
  ext <;> simp only [Hilbert.vadd, magneticForce, Hilbert.smul, Hilbert.cross] <;> ring

/-- Two folds that commute make a fold. -/
def Fold.comp (F G : Fold S) (hc : ∀ x, F.σ (G.σ x) = G.σ (F.σ x)) : Fold S :=
  ⟨fun x => F.σ (G.σ x), fun x => by
    show F.σ (G.σ (F.σ (G.σ x))) = x
    rw [← hc (G.σ x), G.invol x, F.invol x]⟩

/-- TWO DIVIDINGS MAKE A GATHERING: a quantity turned by each of two commuting folds is kept by the two together. -/
theorem two_dividings_make_a_gathering [Ring K] (F G : Fold S) (hc : ∀ x, F.σ (G.σ x) = G.σ (F.σ x))
    (f : S → K) (hF : Dividing F f) (hG : Dividing G f) : Gathering (Fold.comp F G hc) f := by
  intro x
  show f (F.σ (G.σ x)) = f x
  rw [hF (G.σ x), hG x, neg_neg]

/-- A GATHERING AND A DIVIDING MAKE A DIVIDING: a quantity kept by one fold and turned by another that commutes with
it is turned by the two together. -/
theorem a_gathering_and_a_dividing_make_a_dividing [Ring K] (F G : Fold S) (hc : ∀ x, F.σ (G.σ x) = G.σ (F.σ x))
    (f : S → K) (hF : Gathering F f) (hG : Dividing G f) : Dividing (Fold.comp F G hc) f := by
  intro x
  show f (F.σ (G.σ x)) = -f x
  rw [hF (G.σ x), hG x]

/-- A DIVIDING AND A GATHERING MAKE A DIVIDING: a quantity turned by one fold and kept by another that commutes with
it is turned by the two together. -/
theorem a_dividing_and_a_gathering_make_a_dividing [Ring K] (F G : Fold S) (hc : ∀ x, F.σ (G.σ x) = G.σ (F.σ x))
    (f : S → K) (hF : Dividing F f) (hG : Gathering G f) : Dividing (Fold.comp F G hc) f := by
  intro x
  show f (F.σ (G.σ x)) = -f x
  rw [hF (G.σ x), hG x]

/-- TWO GATHERINGS MAKE A GATHERING: a quantity kept by each of two commuting folds is kept by the two together. -/
theorem two_gatherings_make_a_gathering [Ring K] (F G : Fold S) (hc : ∀ x, F.σ (G.σ x) = G.σ (F.σ x))
    (f : S → K) (hF : Gathering F f) (hG : Gathering G f) : Gathering (Fold.comp F G hc) f := by
  intro x
  show f (F.σ (G.σ x)) = f x
  rw [hF (G.σ x), hG x]

/-- KINDS COMPOSE AS SIGNS. Under two commuting folds, read the gathering kind as the sign + and the dividing kind as
the sign -: a quantity of one kind under each fold is, under the two together, of the kind of the product of the
signs, in all four cases. -/
theorem kinds_compose_as_signs [Ring K] (F G : Fold S) (hc : ∀ x, F.σ (G.σ x) = G.σ (F.σ x)) (f : S → K) :
    (Gathering F f → Gathering G f → Gathering (Fold.comp F G hc) f) ∧
    (Gathering F f → Dividing G f → Dividing (Fold.comp F G hc) f) ∧
    (Dividing F f → Gathering G f → Dividing (Fold.comp F G hc) f) ∧
    (Dividing F f → Dividing G f → Gathering (Fold.comp F G hc) f) :=
  ⟨two_gatherings_make_a_gathering F G hc f, a_gathering_and_a_dividing_make_a_dividing F G hc f,
   a_dividing_and_a_gathering_make_a_dividing F G hc f, two_dividings_make_a_gathering F G hc f⟩

/-- The fold of the charge on a moving charge: the charge reversed, the velocity kept. -/
def chargeFold : Fold (ℝ × Hilbert.V3) := ⟨fun p => (-p.1, p.2), fun p => by
  show (- -p.1, p.2) = p
  rw [neg_neg]⟩

/-- The fold of motion on a moving charge: the velocity reversed, the charge kept. -/
def velocityFold : Fold (ℝ × Hilbert.V3) := ⟨fun p => (p.1, Hilbert.vneg p.2), fun p => by
  show (p.1, Hilbert.vneg (Hilbert.vneg p.2)) = p
  rw [vneg_vneg]⟩

/-- The two folds of a moving charge commute. -/
theorem the_two_folds_commute (p : ℝ × Hilbert.V3) :
    chargeFold.σ (velocityFold.σ p) = velocityFold.σ (chargeFold.σ p) := rfl

/-- A pull of a mass `m` that turns with motion: the magnetic form with a mass for its charge. -/
def motionPull (m : ℝ) (B v : Hilbert.V3) : Hilbert.V3 := Hilbert.smul m (Hilbert.cross v B)

/-- THE TABLE OF THE FORCES. Under the two folds of a moving charge, component by component: a pull `m g` of a mass
is kept by both; the electric force is turned by the charge and kept by motion; the magnetic force is turned by both
and kept by the two together; and a pull of a mass that turns with motion fills the fourth cell, kept by the charge
and turned by motion. -/
theorem the_table_of_the_forces (m : ℝ) (g E B : Hilbert.V3) (π : Hilbert.V3 → ℝ) (hπ : IsComponent π) :
    (Gathering chargeFold (fun _ => π (Hilbert.smul m g)) ∧
      Gathering velocityFold (fun _ => π (Hilbert.smul m g))) ∧
    (Dividing chargeFold (fun p => π (electricForce p.1 E p.2)) ∧
      Gathering velocityFold (fun p => π (electricForce p.1 E p.2))) ∧
    (Dividing chargeFold (fun p => π (magneticForce p.1 B p.2)) ∧
      Dividing velocityFold (fun p => π (magneticForce p.1 B p.2)) ∧
      Gathering (Fold.comp chargeFold velocityFold the_two_folds_commute) (fun p => π (magneticForce p.1 B p.2))) ∧
    (Gathering chargeFold (fun p => π (motionPull m B p.2)) ∧
      Dividing velocityFold (fun p => π (motionPull m B p.2))) := by
  have hcm : Dividing chargeFold (fun p => π (magneticForce p.1 B p.2)) := by
    rcases hπ with rfl | rfl | rfl <;> intro p <;>
      simp only [chargeFold, magneticForce, Hilbert.smul, Hilbert.cross] <;> ring
  have hvm : Dividing velocityFold (fun p => π (magneticForce p.1 B p.2)) := by
    rcases hπ with rfl | rfl | rfl <;> intro p <;>
      simp only [velocityFold, magneticForce, Hilbert.smul, Hilbert.cross, Hilbert.vneg] <;> ring
  refine ⟨⟨fun _ => rfl, fun _ => rfl⟩, ⟨?_, fun _ => rfl⟩,
    ⟨hcm, hvm, two_dividings_make_a_gathering chargeFold velocityFold the_two_folds_commute _ hcm hvm⟩,
    ⟨fun _ => rfl, ?_⟩⟩
  · rcases hπ with rfl | rfl | rfl <;> intro p <;>
      simp only [chargeFold, electricForce, Hilbert.smul] <;> ring
  · rcases hπ with rfl | rfl | rfl <;> intro p <;>
      simp only [velocityFold, motionPull, Hilbert.smul, Hilbert.cross, Hilbert.vneg] <;> ring

/-- MAGNETISM IN THE TRIAD. The still line of motion is rest; the force on a moving charge splits in exactly one way,
coordinate by coordinate and as a vector, into the electric force (gathering) and the magnetic force (dividing); the
magnetic force is silent at rest; only the electric force works; and opposite charges cancel in the magnetic force. -/
theorem magnetism_in_the_triad :
    (∀ v : Hilbert.V3, v ∈ still motionFold ↔ v = ⟨0, 0, 0⟩) ∧
    (∀ (q : ℝ) (E B : Hilbert.V3) (π : Hilbert.V3 → ℝ), IsComponent π → ∀ v,
      π (electricForce q E v) = gatherPart motionFold (fun w => π (lorentzForce q E B w)) v ∧
      π (magneticForce q B v) = dividePart motionFold (fun w => π (lorentzForce q E B w)) v) ∧
    (∀ (q : ℝ) (E B : Hilbert.V3) (g h : Hilbert.V3 → Hilbert.V3), (∀ v, g (Hilbert.vneg v) = g v) →
      (∀ v, h (Hilbert.vneg v) = Hilbert.vneg (h v)) → (∀ v, Hilbert.vadd (g v) (h v) = lorentzForce q E B v) →
      ∀ v, g v = electricForce q E v ∧ h v = magneticForce q B v) ∧
    (∀ (q : ℝ) (B : Hilbert.V3) (π : Hilbert.V3 → ℝ), IsComponent π → π (magneticForce q B ⟨0, 0, 0⟩) = 0) ∧
    (∀ (q : ℝ) (E B v : Hilbert.V3), Hilbert.dot v (lorentzForce q E B v) = q * Hilbert.dot v E) ∧
    (∀ (q : ℝ) (B v : Hilbert.V3), Hilbert.vadd (magneticForce q B v) (magneticForce (-q) B v) = ⟨0, 0, 0⟩) :=
  ⟨the_still_line_of_motion_is_rest, the_lorentz_force_splits, the_lorentz_split_as_vectors_is_the_only_one,
   the_magnetic_force_is_silent_at_rest,
   only_the_gathering_force_works, opposite_charges_cancel_in_the_magnetic_force⟩

/-! ## Part XIII. The Registrar's record: the atom of being

RATIONALE. The Registrar has two acts. A reading has invertible values and writes nothing (Part V); a map that merges
two states has no inverse values. Where registering twice is registering once, a record is written in one step (block Q,
`recording_is_one_step`); one quantum registers once (block M); a registered record hides every cross term (block M);
a registration of two or more outcomes raises the entropy of its reservoir, so a reversible record registers nothing
(block M); and the registration of a composite of n existents, counted by its registrations (block Q), costs at least
k ln n. -/

/-- A WRITE IS NO READING: a map that merges two states has no inverse values. -/
theorem a_write_is_no_reading [CommRing K] (f φ χ : S → K) (hne : φ ≠ χ) (h : readAct f φ = readAct f χ) :
    ¬ ∃ g : S → K, ∀ x, f x * g x = 1 :=
  fun ⟨g, hg⟩ => hne (a_reading_loses_no_state f g hg h)

/-- EVERY REGISTRATION OF TWO OR MORE OUTCOMES COSTS: it raises its reservoir's entropy by more than zero. -/
theorem every_registration_costs (dS k : ℝ) (n : ℕ) (hk : 0 < k) (hn : 2 ≤ n)
    (h : QM.registersEntropy dS k n) : 0 < dS := by
  simp only [QM.registersEntropy] at h
  rw [QM.the_heat_of_a_registration_is_kT_log_n k n] at h
  have hn' : (1 : ℝ) < n := by exact_mod_cast (by omega : 1 < n)
  have : 0 < k * Real.log n := mul_pos hk (Real.log_pos hn')
  linarith

/-- THE COST OF THE COMPOSITE: a witnessed configuration of finitely many members, its registration made, raises
its reservoir's entropy by at least k ln n, n the count of its members. At n = 0 Lean's logarithm reads 0
(`Real.log_zero`), and the bound says only that the cost is not negative. -/
theorem the_registration_of_the_composite_costs_k_log_of_its_count {X Y : Type} [DecidableEq Y]
    (σ : Quantization.Seat X Y) (S : X → Prop) (witness : Quantization.Witnessed σ S) (s : Finset X)
    (hs : ∀ a ∈ s, S a) (dS k : ℝ) (h : QM.registersEntropy dS k (s.image σ.reg).card) :
    k * Real.log s.card ≤ dS := by
  rw [Quantization.finitely_many_existents_have_that_many_registrations σ S witness s hs] at h
  simp only [QM.registersEntropy] at h
  rwa [QM.the_heat_of_a_registration_is_kT_log_n] at h

/-- THE REGISTRAR IN THE TRIAD. Any number of readings writes nothing; one quantum registers once; a registered record
hides every cross term; a reversible record of two or more outcomes registers nothing; and the registration of a
witnessed composite costs at least k ln of its count. -/
theorem the_registrar_in_the_triad :
    (∀ (S K : Type) [CommRing K] (l : List (S → K)), (∀ f ∈ l, ∃ g : S → K, ∀ x, f x * g x = 1) →
      Function.Injective (readAct (readingProd l))) ∧
    (∀ n₁ n₂ : ℕ, n₁ + n₂ = 1 → n₁ * n₂ = 0) ∧
    (∀ (n : ℕ) (x : Fin n → Fin n → ℝ), QM.labMean x (fun i j => if i = j then 1 else 0) = ∑ i, x i i) ∧
    (∀ (k : ℝ) (n : ℕ), 0 < k → 2 ≤ n → ¬ QM.registersEntropy 0 k n) ∧
    (∀ (X Y : Type) [DecidableEq Y] (σ : Quantization.Seat X Y) (S : X → Prop), Quantization.Witnessed σ S →
      ∀ s : Finset X, (∀ a ∈ s, S a) → ∀ dS k : ℝ, QM.registersEntropy dS k (s.image σ.reg).card →
        k * Real.log s.card ≤ dS) := by
  refine ⟨?_, QM.one_quantum_registers_once, ?_, ?_, ?_⟩
  · intro S K _ l hl
    exact any_number_of_readings_writes_nothing l hl
  · intro n x
    exact QM.a_registered_record_hides_every_cross_term x
  · intro k n hk hn
    exact QM.a_reversible_record_registers_at_no_temperature k n hk hn
  · intro X Y _ σ S w s hs dS k h
    exact the_registration_of_the_composite_costs_k_log_of_its_count σ S w s hs dS k h

/-! ## Part XIV. The irreducible triadic composite -/

/-- THE IRREDUCIBLE TRIADIC COMPOSITE. (1) On every seat, Motion's form with the witness gives Stillness and a
quantized configuration, and a witnessed configuration has as many registrations as members. (2) The orbit of a point
holds one registration: one point on the line, two off it. (3) No law holding on every seat gives the witness from
Stillness and Motion's form. (4) The Registrar gathers and never divides. (5) Gravity's reading gathers and charge
divides. (6) The magnetic force divides under motion and is silent at rest. (7) One quantum registers once, and a
registration of two or more outcomes costs. -/
theorem the_irreducible_triadic_composite :
    (∀ (X Y : Type) (σ : Quantization.Seat X Y) (S : X → Prop), Quantization.Folded σ S →
      Quantization.Witnessed σ S → Quantization.AllFixed σ S ∧ Quantization.Quantized σ S) ∧
    (∀ (X Y : Type) (σ : Quantization.Seat X Y) (S : X → Prop), Quantization.Witnessed σ S →
      (σ.reg '' {a | S a}).ncard = {a | S a}.ncard) ∧
    (∀ (X Y : Type) (σ : Quantization.Seat X Y) (a : X), (σ.reg '' ({a, σ.fold a} : Set X)).ncard = 1 ∧
      (σ.fold a = a → ({a, σ.fold a} : Set X).ncard = 1) ∧ (σ.fold a ≠ a → ({a, σ.fold a} : Set X).ncard = 2)) ∧
    ¬ (∀ (X Y : Type) (σ : Quantization.Seat X Y) (S : X → Prop),
      Quantization.AllFixed σ S → Quantization.Folded σ S → Quantization.Witnessed σ S) ∧
    (∀ (X K : Type) [Field K], (2 : K) ≠ 0 → ∀ σ : Quantization.Seat X K,
      Gathering (seatFold σ) σ.reg ∧ (Dividing (seatFold σ) σ.reg → ∀ a, σ.reg a = 0)) ∧
    Gathering (seatFold Quantization.particleSeat) Quantization.grav ∧
    Dividing (seatFold Quantization.particleSeat) (fun c => ((c.q3 : ℤ) : ℚ)) ∧
    (∀ (q : ℝ) (B : Hilbert.V3) (π : Hilbert.V3 → ℝ), IsComponent π →
      Dividing motionFold (fun v => π (magneticForce q B v)) ∧ π (magneticForce q B ⟨0, 0, 0⟩) = 0) ∧
    (∀ n₁ n₂ : ℕ, n₁ + n₂ = 1 → n₁ * n₂ = 0) ∧
    (∀ (dS k : ℝ) (n : ℕ), 0 < k → 2 ≤ n → QM.registersEntropy dS k n → 0 < dS) := by
  refine ⟨fun X Y σ S f w => ?_, fun _ _ σ S w => Quantization.the_count_is_the_count_of_registrations σ S w,
    fun _ _ σ a => ⟨Quantization.the_orbit_has_one_registration σ a,
      Quantization.on_the_line_the_orbit_is_one_point σ a, Quantization.off_the_line_the_orbit_is_two_points σ a⟩,
    the_legs_in_definition.2.2.1, ?_, gravity_gathers,
    the_charge_divides, fun q B π hπ => ⟨the_magnetic_force_divides q B π hπ,
      the_magnetic_force_is_silent_at_rest q B π hπ⟩, QM.one_quantum_registers_once, every_registration_costs⟩
  · obtain ⟨h1, -, h3⟩ := Quantization.the_existents_are_atoms σ S f w
    exact ⟨h1, h3⟩
  · intro X K _ h2 σ
    exact ⟨every_registration_gathers σ, fun hd a => a_registration_of_the_dividing_kind_is_zero h2 σ hd a⟩

/-! ## Part XV. Existence: one in count, three in definition

RATIONALE. That the three legs are never had apart is a claim about being, and Part IX, which is about definition,
does not reach it. Here it is stated at the level of a point. A point exists when it stands in some composite, a
configuration closed under the fold and witnessed. Then a point exists exactly when the fold fixes it. At such a point
Motion's form and Stillness reduce to the one equation `σ a = a`, the witness holds of itself, and its orbit is one
point holding one registration. A point the fold moves is no existent: with its partner it is two points on one
registration, the quantum held by halves. A seat whose fold fixes nothing holds no existent. So Existence is one in
count and three in definition: the legs are aspects of the one existent, not parts of it, and none of them is an
existent: an existent is a point, and each leg is a condition on a configuration.
DESIGN. Two definitions, `Composite` and `Existent`. Every theorem is stated on an arbitrary seat, save the reading of
the seats of Part IX.
RISK. At one point alone the witness holds of itself, since a single point is never read as another. What the
Registrar adds is seen where two existents stand together: a registration that reads every point alike lets a
composite hold one existent and no more (`a_blind_registrar_counts_one`). -/

/-- THE COMPOSITE: a configuration that carries the legs, closed under the fold and witnessed. Stillness follows by
the triaxial theorem. -/
def Composite {X Y : Type} (σ : Quantization.Seat X Y) (S : X → Prop) : Prop :=
  Quantization.Folded σ S ∧ Quantization.Witnessed σ S

/-- AN EXISTENT: a point that stands in some composite. -/
def Existent {X Y : Type} (σ : Quantization.Seat X Y) (a : X) : Prop := ∃ S, Composite σ S ∧ S a

/-- EXISTENCE IS THE LINE: a point is an existent exactly when the fold fixes it. -/
theorem existence_is_the_line {X Y : Type} (σ : Quantization.Seat X Y) (a : X) :
    Existent σ a ↔ σ.fold a = a := by
  constructor
  · rintro ⟨S, ⟨f, w⟩, ha⟩
    exact Quantization.the_triaxial_theorem σ S f w a ha
  · intro h
    refine ⟨fun x => x = a, ⟨?_, ?_⟩, rfl⟩
    · intro x hx
      have hx' : x = a := hx
      show σ.fold x = a
      rw [hx', h]
    · intro x y hx hy _
      have hx' : x = a := hx
      have hy' : y = a := hy
      rw [hx', hy']

/-- AT THE ATOM THE THREE ARE ONE FACT. For the configuration that is the point `a` alone: Motion's form holds exactly
when `σ a = a`; Stillness holds exactly when `σ a = a`; the witness holds; and where `σ a = a` the orbit of `a` is one
point holding one registration. -/
theorem at_the_atom_the_three_are_one_fact {X Y : Type} (σ : Quantization.Seat X Y) (a : X) :
    (Quantization.Folded σ (fun x => x = a) ↔ σ.fold a = a) ∧
    (Quantization.AllFixed σ (fun x => x = a) ↔ σ.fold a = a) ∧
    Quantization.Witnessed σ (fun x => x = a) ∧
    (σ.fold a = a → ({a, σ.fold a} : Set X).ncard = 1 ∧ (σ.reg '' ({a, σ.fold a} : Set X)).ncard = 1) := by
  refine ⟨⟨fun f => f a rfl, fun h x hx => ?_⟩, ⟨fun s => s a rfl, fun h x hx => ?_⟩, fun x y hx hy _ => ?_,
    fun h => ⟨Quantization.on_the_line_the_orbit_is_one_point σ a h, Quantization.the_orbit_has_one_registration σ a⟩⟩
  · have hx' : x = a := hx
    show σ.fold x = a
    rw [hx', h]
  · have hx' : x = a := hx
    rw [hx', h]
  · have hx' : x = a := hx
    have hy' : y = a := hy
    rw [hx', hy']

/-- AN EXISTENT CARRIES ALL THREE: it is still, it stands in a configuration closed under the fold and on the line,
and the registration tells it apart from every other member of that configuration. -/
theorem an_existent_carries_all_three {X Y : Type} (σ : Quantization.Seat X Y) (a : X) (h : Existent σ a) :
    a ∈ still (seatFold σ) ∧ ∃ S : X → Prop, S a ∧ Quantization.Folded σ S ∧ Quantization.AllFixed σ S ∧
      ∀ b, S b → σ.reg b = σ.reg a → b = a := by
  obtain ⟨S, ⟨f, w⟩, ha⟩ := h
  exact ⟨Quantization.the_triaxial_theorem σ S f w a ha, S, ha, f, Quantization.the_triaxial_theorem σ S f w,
    fun b hb e => w b a hb ha e⟩

/-- MOTION WITHOUT STILLNESS HOLDS NO EXISTENT: on a seat whose fold fixes no point there is no existent. -/
theorem motion_without_stillness_holds_no_existent {X Y : Type} (σ : Quantization.Seat X Y)
    (vacant : ∀ a, σ.fold a ≠ a) (a : X) : ¬ Existent σ a :=
  fun h => vacant a ((existence_is_the_line σ a).mp h)

/-- WHERE NOTHING MOVES, EVERY POINT EXISTS: rest is the fold that returns every point at once. -/
theorem where_nothing_moves_every_point_exists {X Y : Type} (σ : Quantization.Seat X Y) (rest : ∀ a, σ.fold a = a)
    (a : X) : Existent σ a :=
  (existence_is_the_line σ a).mpr (rest a)

/-- A BLIND REGISTRAR COUNTS ONE: where the registration reads every point alike, a composite holds at most one
existent. The Registrar is never absent; the least it does is count one. -/
theorem a_blind_registrar_counts_one {X Y : Type} (σ : Quantization.Seat X Y) (blind : ∀ a b, σ.reg a = σ.reg b)
    (S : X → Prop) (hS : Composite σ S) (a b : X) (ha : S a) (hb : S b) : a = b :=
  hS.2 a b ha hb (blind a b)

/-- OFF THE LINE THE ASPECTS APPEAR APART. A point the fold moves is no existent. With its partner it is two points on
one registration, closed under the fold, neither witnessed nor on the line: the pair, the quantum held by halves. -/
theorem off_the_line_the_aspects_appear_apart {X Y : Type} (σ : Quantization.Seat X Y) (a : X)
    (off : σ.fold a ≠ a) :
    ¬ Existent σ a ∧ ({a, σ.fold a} : Set X).ncard = 2 ∧ (σ.reg '' ({a, σ.fold a} : Set X)).ncard = 1 ∧
      Quantization.Folded σ (fun x => x = a ∨ x = σ.fold a) ∧
      ¬ Quantization.Witnessed σ (fun x => x = a ∨ x = σ.fold a) ∧
      ¬ Quantization.AllFixed σ (fun x => x = a ∨ x = σ.fold a) := by
  refine ⟨fun h => off ((existence_is_the_line σ a).mp h),
    Quantization.off_the_line_the_orbit_is_two_points σ a off,
    Quantization.the_orbit_has_one_registration σ a, ?_, ?_, ?_⟩
  · intro x hx
    rcases hx with hx | hx
    · exact Or.inr (by rw [hx])
    · exact Or.inl (by rw [hx, σ.involutive])
  · intro w
    exact off (w (σ.fold a) a (Or.inr rfl) (Or.inl rfl) (σ.keeps a))
  · intro s
    exact off (s a (Or.inl rfl))

/-- THE SEPARATIONS OF PART IX ARE FAILURES OF EXISTENCE, NOT LEGS HAD APART. On the seat of bare motion no point
exists, so its configurations with Motion's form alone or the witness alone hold no existent. On the half-moved plane
the two points of the still row each exist, but no composite holds both: the Registrar reads them as one. -/
theorem the_separations_are_failures_of_existence :
    (∀ b, ¬ Existent swapSeat b) ∧ Existent rowSeat (false, false) ∧ Existent rowSeat (false, true) ∧
      ¬ ∃ S, Composite rowSeat S ∧ S (false, false) ∧ S (false, true) := by
  refine ⟨fun b => motion_without_stillness_holds_no_existent swapSeat (fun c => by cases c <;> decide) b,
    (existence_is_the_line rowSeat _).mpr rfl, (existence_is_the_line rowSeat _).mpr rfl, ?_⟩
  rintro ⟨S, ⟨-, w⟩, h1, h2⟩
  have e := w _ _ h1 h2 rfl
  simp at e

/-- EXISTENCE IS ONE IN COUNT AND THREE IN DEFINITION. On every seat: a point exists exactly when the fold fixes it;
at an existent, Motion's form, Stillness and the witness of the point alone all hold, and its orbit is one point
holding one registration; a point the fold moves is no existent but one of two points on one registration; and a seat
whose fold fixes nothing holds no existent. And the legs are independent in definition: no law that holds on every
seat gives the witness from Stillness and Motion's form. -/
theorem existence_is_one_in_count_and_three_in_definition :
    (∀ (X Y : Type) (σ : Quantization.Seat X Y) (a : X), Existent σ a ↔ σ.fold a = a) ∧
    (∀ (X Y : Type) (σ : Quantization.Seat X Y) (a : X), Existent σ a →
      Quantization.Folded σ (fun x => x = a) ∧ Quantization.AllFixed σ (fun x => x = a) ∧
      Quantization.Witnessed σ (fun x => x = a) ∧ ({a, σ.fold a} : Set X).ncard = 1 ∧
      (σ.reg '' ({a, σ.fold a} : Set X)).ncard = 1) ∧
    (∀ (X Y : Type) (σ : Quantization.Seat X Y) (a : X), σ.fold a ≠ a →
      ¬ Existent σ a ∧ ({a, σ.fold a} : Set X).ncard = 2 ∧ (σ.reg '' ({a, σ.fold a} : Set X)).ncard = 1) ∧
    (∀ (X Y : Type) (σ : Quantization.Seat X Y), (∀ a, σ.fold a ≠ a) → ∀ a, ¬ Existent σ a) ∧
    ¬ (∀ (X Y : Type) (σ : Quantization.Seat X Y) (S : X → Prop),
      Quantization.AllFixed σ S → Quantization.Folded σ S → Quantization.Witnessed σ S) := by
  refine ⟨fun _ _ σ a => existence_is_the_line σ a, fun _ _ σ a h => ?_, fun _ _ σ a off => ?_,
    fun _ _ σ v a => motion_without_stillness_holds_no_existent σ v a, the_legs_in_definition.2.2.1⟩
  · have h' := (existence_is_the_line σ a).mp h
    obtain ⟨hf, hs, hw, ho⟩ := at_the_atom_the_three_are_one_fact σ a
    exact ⟨hf.mpr h', hs.mpr h', hw, (ho h').1, (ho h').2⟩
  · obtain ⟨h1, h2, h3, -, -, -⟩ := off_the_line_the_aspects_appear_apart σ a off
    exact ⟨h1, h2, h3⟩

end SPHYS.Triad

/-! ## The axiom guards. One line for each theorem of the file, carried or new, its grade the weakest that admits
    its axioms on both toolchains in this file's environment. The build fails if any theorem rests on an axiom its
    grade does not admit.
    GRADES THAT DIFFER FROM THE MASTER. The carried code is byte-identical; the environment is not. On Lean 4.19.0,
    under the union of the masters' imports, `bar_involutive` and `tmirror_involutive` close by simp with the
    same lemmas as in their master (`neg_neg` among them), but instance search applies `neg_neg` to the integers
    through `Int.instNormedCommRing`, which rests on Classical.choice, where the master's environment finds
    `Int.instCommRing`. The other four use the seats built on those two (`particleSeat`, `timeSeat`) and rest on
    what those rest on. On Lean 4.33.1 all six keep the master's grade. The guard states the weaker grade, which
    holds on both:
      SPHYS.Quantization.bar_involutive: nochoice in the master, standard here.
      SPHYS.Quantization.gravity_counts_the_neutral: nochoice in the master, standard here.
      SPHYS.Quantization.matter_with_antimatter_is_not_counted_by_gravity: nochoice in the master, standard here.
      SPHYS.Quantization.tmirror_involutive: nochoice in the master, standard here.
      SPHYS.Quantization.the_level_tells_the_stationary_apart: nochoice in the master, standard here.
      SPHYS.Quantization.the_levels_are_the_stationary: nochoice in the master, standard here. -/
#axiom_guard nochoice SPHYS.Geometry.curv_antisymm
#axiom_guard standard SPHYS.Geometry.curv_sub_mid
#axiom_guard standard SPHYS.Geometry.first_bianchi
#axiom_guard standard SPHYS.Geometry.second_bianchi
#axiom_guard standard SPHYS.Geometry.halfBracket_apply
#axiom_guard standard SPHYS.Geometry.halfBracket_curv
#axiom_guard standard SPHYS.Geometry.first_bianchi_of_vector_fields
#axiom_guard standard SPHYS.Geometry.second_bianchi_of_vector_fields
#axiom_guard nochoice SPHYS.Geometry.act_zero
#axiom_guard nochoice SPHYS.Geometry.act_one
#axiom_guard nochoice SPHYS.Geometry.act_neg
#axiom_guard nochoice SPHYS.Geometry.act_sub
#axiom_guard nochoice SPHYS.Geometry.g_neg_left
#axiom_guard nochoice SPHYS.Geometry.g_zero_left
#axiom_guard nochoice SPHYS.Geometry.g_sub_left
#axiom_guard nochoice SPHYS.Geometry.g_add_right
#axiom_guard nochoice SPHYS.Geometry.g_smul_right
#axiom_guard nochoice SPHYS.Geometry.smul_bracket
#axiom_guard nochoice SPHYS.Geometry.curv_add_left
#axiom_guard nochoice SPHYS.Geometry.curv_add_mid
#axiom_guard nochoice SPHYS.Geometry.curv_add_right
#axiom_guard standard SPHYS.Geometry.curv_smul_left
#axiom_guard standard SPHYS.Geometry.curv_smul_mid
#axiom_guard nochoice SPHYS.Geometry.curv_smul_right
#axiom_guard nochoice SPHYS.Geometry.Rm_antisymm12
#axiom_guard nochoice SPHYS.Geometry.Rm_antisymm34
#axiom_guard nochoice SPHYS.Geometry.dRm_eq
#axiom_guard standard SPHYS.Geometry.second_bianchi_Rm
#axiom_guard standard SPHYS.Geometry.act_eps
#axiom_guard standard SPHYS.Geometry.act_eps_mul
#axiom_guard standard SPHYS.Geometry.act_sum
#axiom_guard standard SPHYS.Geometry.IsBilin.sum_left
#axiom_guard standard SPHYS.Geometry.IsBilin.sum_right
#axiom_guard standard SPHYS.Geometry.frame_turn_antisymm
#axiom_guard standard SPHYS.Geometry.trace_commute
#axiom_guard standard SPHYS.Geometry.Rm_bilin_outer
#axiom_guard standard SPHYS.Geometry.Ric_bilin
#axiom_guard standard SPHYS.Geometry.dRic_eq
#axiom_guard standard SPHYS.Geometry.dScal_eq
#axiom_guard nochoice SPHYS.Geometry.dRm_antisymm12
#axiom_guard nochoice SPHYS.Geometry.dRm_antisymm34
#axiom_guard standard SPHYS.Geometry.contracted_bianchi
#axiom_guard standard SPHYS.Geometry.Rm_bianchi
#axiom_guard standard SPHYS.Geometry.two_pair_symm
#axiom_guard standard SPHYS.Geometry.pair_symm
#axiom_guard standard SPHYS.Geometry.Ric_symm
#axiom_guard standard SPHYS.Geometry.contract_12
#axiom_guard standard SPHYS.Geometry.contract_34
#axiom_guard standard SPHYS.Geometry.contract_14
#axiom_guard standard SPHYS.Geometry.contract_13
#axiom_guard standard SPHYS.Geometry.contract_24
#axiom_guard standard SPHYS.Geometry.contract_23
#axiom_guard standard SPHYS.Geometry.full_contract_14_23
#axiom_guard standard SPHYS.Geometry.full_contract_13_24
#axiom_guard standard SPHYS.Geometry.full_contract_12_34
#axiom_guard nochoice SPHYS.Geometry.const_one
#axiom_guard nochoice SPHYS.Geometry.const_add
#axiom_guard nochoice SPHYS.Geometry.const_neg
#axiom_guard standard SPHYS.Geometry.act_sum_field
#axiom_guard standard SPHYS.Geometry.act_in_frame
#axiom_guard standard SPHYS.Geometry.dLaw_eq
#axiom_guard standard SPHYS.Geometry.twice_div_law
#axiom_guard standard SPHYS.Geometry.conservation_forces_the_ratio
#axiom_guard standard SPHYS.Geometry.the_forced_law_is_conserved
#axiom_guard standard SPHYS.Geometry.einstein_law_is_conserved
#axiom_guard nochoice SPHYS.Geometry.act_two
#axiom_guard nochoice SPHYS.Geometry.Hess_symm
#axiom_guard nochoice SPHYS.Geometry.dphi_bilin
#axiom_guard standard SPHYS.Geometry.dT2_eq
#axiom_guard standard SPHYS.Geometry.act_Nrm
#axiom_guard standard SPHYS.Geometry.div_T2
#axiom_guard standard SPHYS.Geometry.field_equation_conserves_the_source
#axiom_guard standard SPHYS.Geometry.conservation_is_the_field_equation
#axiom_guard standard SPHYS.Geometry.law_sourced_by_a_field_is_conserved
#axiom_guard standard SPHYS.Geometry.V.ext
#axiom_guard standard SPHYS.Geometry.V.add_fst
#axiom_guard standard SPHYS.Geometry.V.add_snd
#axiom_guard standard SPHYS.Geometry.V.sub_fst
#axiom_guard standard SPHYS.Geometry.V.sub_snd
#axiom_guard standard SPHYS.Geometry.V.zero_fst
#axiom_guard standard SPHYS.Geometry.V.zero_snd
#axiom_guard standard SPHYS.Geometry.V.smul_fst
#axiom_guard standard SPHYS.Geometry.V.smul_snd
#axiom_guard standard SPHYS.Geometry.vbr_fst
#axiom_guard standard SPHYS.Geometry.vbr_snd
#axiom_guard standard SPHYS.Geometry.lie_eq
#axiom_guard standard SPHYS.Geometry.vnab_fst
#axiom_guard standard SPHYS.Geometry.vnab_snd
#axiom_guard standard SPHYS.Geometry.vnabla_apply
#axiom_guard standard SPHYS.Geometry.model_act
#axiom_guard standard SPHYS.Geometry.model_g
#axiom_guard standard SPHYS.Geometry.model_nabla
#axiom_guard standard SPHYS.Geometry.model_curv
#axiom_guard standard SPHYS.Geometry.model_scal
#axiom_guard standard SPHYS.Geometry.model_dScal_ne
#axiom_guard nochoice SPHYS.Geometry.const_natCast
#axiom_guard nochoice SPHYS.Geometry.const_intCast
#axiom_guard standard SPHYS.Geometry.conservation_on_every_geometry_forces_the_ratio
#axiom_guard standard SPHYS.Geometry.the_forced_ratio_is_conserved_on_every_geometry
#axiom_guard standard SPHYS.Geometry.eps_sq
#axiom_guard nochoice SPHYS.Geometry.g_bilin
#axiom_guard standard SPHYS.Geometry.parseval
#axiom_guard standard SPHYS.Geometry.frame_trace_g
#axiom_guard standard SPHYS.Geometry.trace_Einstein2
#axiom_guard standard SPHYS.Geometry.trace_reversal
#axiom_guard standard SPHYS.Geometry.tr_fluid
#axiom_guard standard SPHYS.Geometry.active_density
#axiom_guard standard SPHYS.Geometry.space_reading
#axiom_guard standard SPHYS.Geometry.active_density_in_four
#axiom_guard standard SPHYS.Geometry.space_reads_what_time_reads_iff
#axiom_guard standard SPHYS.Geometry.weight_of_matter_at_rest
#axiom_guard none SPHYS.Quantization.quantized_iff_witnessed
#axiom_guard none SPHYS.Quantization.the_triaxial_theorem
#axiom_guard none SPHYS.Quantization.the_existents_are_atoms
#axiom_guard standard SPHYS.Quantization.the_count_is_the_count_of_registrations
#axiom_guard standard SPHYS.Quantization.finitely_many_existents_have_that_many_registrations
#axiom_guard none SPHYS.Quantization.off_the_line_an_existent_is_two
#axiom_guard standard SPHYS.Quantization.the_orbit_has_one_registration
#axiom_guard standard SPHYS.Quantization.on_the_line_the_orbit_is_one_point
#axiom_guard standard SPHYS.Quantization.off_the_line_the_orbit_is_two_points
#axiom_guard standard SPHYS.Quantization.whole_or_by_halves
#axiom_guard none SPHYS.Quantization.quantized_iff_on_the_line
#axiom_guard none SPHYS.Quantization.one_existent_off_the_line_ends_the_count
#axiom_guard none SPHYS.Quantization.on_a_vacant_seat_a_witnessed_existent_stands_alone
#axiom_guard none SPHYS.Quantization.on_a_vacant_seat_form_and_count_exclude
#axiom_guard nochoice SPHYS.Quantization.recording_is_one_step
#axiom_guard nochoice SPHYS.Quantization.self_recorded_iff_on_the_line
#axiom_guard standard SPHYS.Quantization.bar_involutive
#axiom_guard nochoice SPHYS.Quantization.bar_fixed_iff_neutral
#axiom_guard standard SPHYS.Quantization.gravity_counts_the_neutral
#axiom_guard nochoice SPHYS.Quantization.a_charged_particle_is_two_on_one_reading
#axiom_guard standard SPHYS.Quantization.matter_with_antimatter_is_not_counted_by_gravity
#axiom_guard none SPHYS.Quantization.gravity_does_not_tell_all_the_neutral_apart
#axiom_guard none SPHYS.Quantization.the_charges_are_not_a_registration
#axiom_guard standard SPHYS.Quantization.tmirror_involutive
#axiom_guard nochoice SPHYS.Quantization.tmirror_fixed_iff_stationary
#axiom_guard standard SPHYS.Quantization.the_level_tells_the_stationary_apart
#axiom_guard standard SPHYS.Quantization.the_levels_are_the_stationary
#axiom_guard nochoice SPHYS.Quantization.a_decaying_mode_is_two_on_one_level
#axiom_guard standard SPHYS.Quantization.generalized_quantization
#axiom_guard nochoice SPHYS.Record.the_quantities_of_a_field_read_off_the_record_commute
#axiom_guard none SPHYS.Record.no_two_quantities_of_the_field_are_canonical
#axiom_guard nochoice SPHYS.Record.on_every_space_of_states_the_field_of_the_record_holds_no_commutator
#axiom_guard nochoice SPHYS.Record.a_canonical_partner_of_the_field_is_no_quantity_of_the_field
#axiom_guard nochoice SPHYS.Record.the_field_of_the_record_has_no_ladder
#axiom_guard nochoice QM.one_quantum_registers_once
#axiom_guard standard QM.a_reversible_record_is_no_registration
#axiom_guard standard QM.a_registered_record_hides_every_cross_term
#axiom_guard standard QM.the_heat_of_a_registration_is_kT_log_n
#axiom_guard standard QM.the_heat_form_is_the_entropy_form
#axiom_guard standard QM.a_reversible_record_registers_at_no_temperature
#axiom_guard standard QM.a_registered_record_hides_every_cross_term_of_its_laboratory
#axiom_guard standard QM.a_record_whose_copies_overlap_never_registers
#axiom_guard standard Hilbert.dot_comm
#axiom_guard standard Hilbert.dot_self_nonneg
#axiom_guard standard Hilbert.dot_cross_left
#axiom_guard standard Hilbert.dot_cross_right
#axiom_guard standard SPHYS.Triad.twice_zero_is_zero
#axiom_guard standard SPHYS.Triad.a_dividing_quantity_is_silent_at_stillness
#axiom_guard standard SPHYS.Triad.a_quantity_of_both_kinds_is_zero
#axiom_guard standard SPHYS.Triad.the_gathering_part_gathers
#axiom_guard standard SPHYS.Triad.the_dividing_part_divides
#axiom_guard standard SPHYS.Triad.every_quantity_is_its_two_parts
#axiom_guard standard SPHYS.Triad.the_split_is_the_only_one
#axiom_guard none SPHYS.Triad.motion_keeps_stillness
#axiom_guard none SPHYS.Triad.motion_keeps_the_gathering_kind
#axiom_guard none SPHYS.Triad.motion_keeps_the_dividing_kind
#axiom_guard nochoice SPHYS.Triad.a_reading_loses_no_state
#axiom_guard nochoice SPHYS.Triad.two_readings_make_a_reading
#axiom_guard nochoice SPHYS.Triad.any_number_of_readings_is_a_reading
#axiom_guard nochoice SPHYS.Triad.any_number_of_readings_writes_nothing
#axiom_guard standard SPHYS.Triad.no_reading_erases
#axiom_guard standard SPHYS.Triad.entries_of_one_sign_never_cancel
#axiom_guard standard SPHYS.Triad.entries_of_two_signs_can_cancel
#axiom_guard standard SPHYS.Triad.the_form_of_the_triad
#axiom_guard none SPHYS.Triad.stillness_is_the_line
#axiom_guard none SPHYS.Triad.every_registration_gathers
#axiom_guard standard SPHYS.Triad.a_registration_of_the_dividing_kind_is_zero
#axiom_guard none SPHYS.Triad.stillness_holds_the_form
#axiom_guard none SPHYS.Triad.the_composite_two_ways
#axiom_guard standard SPHYS.Triad.motion_is_live_iff
#axiom_guard nochoice SPHYS.Triad.motions_form_does_not_give_stillness
#axiom_guard nochoice SPHYS.Triad.the_witness_does_not_give_stillness
#axiom_guard nochoice SPHYS.Triad.stillness_and_form_do_not_give_the_witness
#axiom_guard nochoice SPHYS.Triad.the_legs_in_definition
#axiom_guard standard SPHYS.Triad.the_minimum_quanta
#axiom_guard standard SPHYS.Triad.gravity_gathers
#axiom_guard standard SPHYS.Triad.the_charge_divides
#axiom_guard standard SPHYS.Triad.the_charge_is_silent_on_the_still_line
#axiom_guard standard SPHYS.Triad.no_registration_reads_the_charge
#axiom_guard standard SPHYS.Triad.the_rate_divides
#axiom_guard standard SPHYS.Triad.the_level_gathers
#axiom_guard standard SPHYS.Triad.gravitys_law_is_forced
#axiom_guard standard SPHYS.Triad.the_forced_law_has_no_divergence_where_two_cancels
#axiom_guard standard SPHYS.Triad.ordinary_matter_reads_one_sign
#axiom_guard standard SPHYS.Triad.the_vacuum_form_reads_minus_twice_its_density
#axiom_guard standard SPHYS.Triad.the_vacuum_form_is_read_negative_iff
#axiom_guard standard SPHYS.Triad.the_reading_is_negative_iff
#axiom_guard standard SPHYS.Triad.ordinary_sources_never_cancel
#axiom_guard standard SPHYS.Triad.a_source_of_the_second_sign_can_cancel
#axiom_guard standard SPHYS.Triad.gravity_in_the_triad
#axiom_guard standard SPHYS.Triad.vneg_vneg
#axiom_guard standard SPHYS.Triad.the_still_line_of_motion_is_rest
#axiom_guard standard SPHYS.Triad.the_electric_force_gathers
#axiom_guard standard SPHYS.Triad.the_magnetic_force_divides
#axiom_guard standard SPHYS.Triad.the_lorentz_force_splits
#axiom_guard standard SPHYS.Triad.the_lorentz_force_splits_as_vectors
#axiom_guard standard SPHYS.Triad.the_lorentz_split_as_vectors_is_the_only_one
#axiom_guard standard SPHYS.Triad.the_magnetic_force_is_silent_at_rest
#axiom_guard standard SPHYS.Triad.the_magnetic_force_does_no_work
#axiom_guard standard SPHYS.Triad.only_the_gathering_force_works
#axiom_guard standard SPHYS.Triad.opposite_charges_cancel_in_the_magnetic_force
#axiom_guard nochoice SPHYS.Triad.two_dividings_make_a_gathering
#axiom_guard nochoice SPHYS.Triad.a_gathering_and_a_dividing_make_a_dividing
#axiom_guard nochoice SPHYS.Triad.a_dividing_and_a_gathering_make_a_dividing
#axiom_guard none SPHYS.Triad.two_gatherings_make_a_gathering
#axiom_guard nochoice SPHYS.Triad.kinds_compose_as_signs
#axiom_guard standard SPHYS.Triad.the_two_folds_commute
#axiom_guard standard SPHYS.Triad.the_table_of_the_forces
#axiom_guard standard SPHYS.Triad.magnetism_in_the_triad
#axiom_guard nochoice SPHYS.Triad.a_write_is_no_reading
#axiom_guard standard SPHYS.Triad.every_registration_costs
#axiom_guard standard SPHYS.Triad.the_registration_of_the_composite_costs_k_log_of_its_count
#axiom_guard standard SPHYS.Triad.the_registrar_in_the_triad
#axiom_guard standard SPHYS.Triad.the_irreducible_triadic_composite
#axiom_guard none SPHYS.Triad.existence_is_the_line
#axiom_guard standard SPHYS.Triad.at_the_atom_the_three_are_one_fact
#axiom_guard none SPHYS.Triad.an_existent_carries_all_three
#axiom_guard none SPHYS.Triad.motion_without_stillness_holds_no_existent
#axiom_guard none SPHYS.Triad.where_nothing_moves_every_point_exists
#axiom_guard none SPHYS.Triad.a_blind_registrar_counts_one
#axiom_guard standard SPHYS.Triad.off_the_line_the_aspects_appear_apart
#axiom_guard nochoice SPHYS.Triad.the_separations_are_failures_of_existence
#axiom_guard standard SPHYS.Triad.existence_is_one_in_count_and_three_in_definition
