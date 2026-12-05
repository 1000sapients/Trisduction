/-
  Trisductive_Completion_Seal_CC.lean
  Deduction, Induction, Abduction, Trisduction: the Lean seal of the Trisductive Completion.

  RATIONALE. The paper claims that verification of the structure of evidence is a layer beneath inference, that
  its verdict has a closed form, that the form is forced, and that it parts from every aggregation rule exactly on
  redundant evidence. Every one of those claims that is mathematics is proved here, in Lean 4 against Mathlib, so
  that no reader trusts the prose. What a reader runs is this file; what the prose says is what it proves.

  DESIGN. Three parts.
    PART A, carried verbatim from the sealed Furqan kernel (Furqan_Criterion_Seal_v1_3_0_CC.lean, Zenodo DOI
      10.5281/zenodo.24125960, sha256 711506287d5855a628847fd4455ec2a87769b71a773edb2a5b5aa2dab3eaa78d), namespace Furqan unchanged:
        I    the wall: no four anticommuting imaginary axes in any associative ring without zero divisors where
             2 ≠ 0; three exist in the quaternions; the Hamilton landing ijk = −1. No classification theorem used.
        II   the lock: λ = Re(abc) = −det[a b c], λ² = det(R), 0 ≤ det(R) ≤ 1 on unit axes, invariance under every
             rotation of the frame, the ceiling exactly at orthogonality.
        III  orientation: no function of the correlation matrix carries the sign; λ carries it.
        IV   collapse: det(R) = 0 exactly when the rows are dependent; the count pinned at three.
        V    the twelve screens on four roles, the three verdict states, the pipeline in its order, the number read
             last, the order unique.
        VIII the self-grounding root, sections I and II of the armed seat: the denial of the root is an act and
             re-enacts it.
      Span sha256: lines 76-740 07b28a683c0c19c78c84bde5f4fb55d4c5276b890c914fcbdf3b67fe5b56ce66; lines 977-1024 eff314ec24c2ff0021704fda6aec2f4f9c75ada4e5ad80bc619105ebfdc337bc.
    PART B, new mass, namespace Completion:
        N    the verdict at any length N: the three-dimensional twin, λ² = det R for rows of any length, never
             negative, zero exactly on dependence, the strengths factor out, frame and relabeling invariance.
        B    the discriminator: odds and posterior rise strictly with every stream above likelihood ratio one, the
             echo included; no positive aggregate vanishes; marginal blindness.
        D    the dissolution theorem: lines in the span of a measured factor leave no residue.
        X    fresh cases computed exactly: the echo, three genuine lines, convergence on a foreground.
        T    twelve forced by a group: the rotation group of the tetrahedron acts simply transitively on the twelve
             directed conditions.
    PART C, the capstone `trisductive_completion_sealed`, nothing before its colon, and every axiom cone pinned.

  NON-NEGOTIABLES. No `sorry`, no `admit`, no `native_decide`, no user-declared axiom. The carried spans are
  byte-identical to the sealed source; only the two closing lines `end Armed` and `end Furqan` are added. Every
  cone is printed and pinned by `#guard_msgs` at the foot. Finite facts are decided by the kernel itself (`decide`).

  RISKS. A Mathlib upgrade may rename a matrix or quaternion lemma; the pins catch any drift in the cones.
  Toolchain: Lean 4.19.0, Mathlib v4.19.0 (c44e0c8ee63c), the toolchain the Furqan kernel was sealed on.
-/
import Mathlib.Algebra.Quaternion
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.LinearAlgebra.Matrix.ToLinearEquiv
import Mathlib.Data.Complex.ExponentialBounds
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Abel
import Mathlib.Data.Real.Sqrt
import Mathlib.GroupTheory.SpecificGroups.Alternating
import Mathlib.Data.Matrix.Notation
import Mathlib.Order.Monotone.Basic

/-! # PART A · CARRIED VERBATIM from Furqan_Criterion_Seal_v1_3_0_CC.lean, lines 76-740 and 977-1024 -/

open Matrix Quaternion

namespace Furqan

/-! ## I · The wall above three -/

section Wall

variable {R : Type*} [Ring R]

/-- Two anticommuting elements pass one another inside a product at the cost of one sign. -/
lemma pass (a b x : R) (h : a * b = -(b * a)) : a * (b * x) = -(b * (a * x)) := by
  rw [← mul_assoc, h, neg_mul, mul_assoc]

/-- A unit squaring to minus one cancels itself inside a product at the cost of one sign. -/
lemma cancel_sq (a x : R) (h : a * a = -1) : a * (a * x) = -x := by
  rw [← mul_assoc, h, neg_one_mul]

/-- Three pairwise anticommuting square roots of minus one compose to an element of square one. -/
theorem triple_sq_one (e₀ e₁ e₂ : R) (h₀ : e₀ * e₀ = -1) (h₁ : e₁ * e₁ = -1) (h₂ : e₂ * e₂ = -1)
    (h₁₀ : e₁ * e₀ = -(e₀ * e₁)) (h₂₀ : e₂ * e₀ = -(e₀ * e₂)) (h₂₁ : e₂ * e₁ = -(e₁ * e₂)) :
    (e₀ * e₁ * e₂) * (e₀ * e₁ * e₂) = 1 := by
  simp only [mul_assoc]
  rw [pass e₂ e₀ _ h₂₀, mul_neg, mul_neg, pass e₁ e₀ _ h₁₀, mul_neg, neg_neg, cancel_sq e₀ _ h₀,
    pass e₂ e₁ _ h₂₁, mul_neg, neg_neg, cancel_sq e₁ _ h₁, h₂, neg_neg]

/-- The wall: no associative ring without zero divisors and with 2 ≠ 0 carries four pairwise
anticommuting square roots of minus one. Four imaginary axes do not exist. -/
theorem no_four_imaginary_axes [NoZeroDivisors R] (h2 : (2 : R) ≠ 0)
    (e : Fin 4 → R) (hsq : ∀ i, e i * e i = -1)
    (hac : ∀ i j, i ≠ j → e i * e j = -(e j * e i)) : False := by
  haveI : Nontrivial R := nontrivial_of_ne (2 : R) 0 h2
  have huu : (e 0 * e 1 * e 2) * (e 0 * e 1 * e 2) = 1 :=
    triple_sq_one _ _ _ (hsq 0) (hsq 1) (hsq 2) (hac 1 0 (by decide)) (hac 2 0 (by decide))
      (hac 2 1 (by decide))
  have hcomm : e 3 * (e 0 * e 1 * e 2) = -((e 0 * e 1 * e 2) * e 3) := by
    simp only [mul_assoc]
    rw [pass (e 3) (e 0) _ (hac 3 0 (by decide)), pass (e 3) (e 1) _ (hac 3 1 (by decide)),
      mul_neg, neg_neg, hac 3 2 (by decide), mul_neg, mul_neg]
  set u := e 0 * e 1 * e 2 with hu
  have hfac : (u - 1) * (u + 1) = 0 := by
    rw [sub_mul, mul_add, mul_add, huu]; simp only [mul_one, one_mul]; abel
  have h3 : e 3 = 0 := by
    rcases mul_eq_zero.mp hfac with h | h
    · have hu1 : u = 1 := sub_eq_zero.mp h
      rw [hu1, mul_one, one_mul] at hcomm
      have : (2 : R) * e 3 = 0 := by rw [two_mul]; nth_rewrite 1 [hcomm]; exact neg_add_cancel _
      exact (mul_eq_zero.mp this).resolve_left h2
    · have hu1 : u = -1 := eq_neg_of_add_eq_zero_left h
      rw [hu1, mul_neg_one, neg_one_mul, neg_neg] at hcomm
      have : (2 : R) * e 3 = 0 := by rw [two_mul]; nth_rewrite 2 [← hcomm]; exact add_neg_cancel _
      exact (mul_eq_zero.mp this).resolve_left h2
  have := hsq 3
  rw [h3, zero_mul] at this
  exact zero_ne_one (neg_eq_zero.mp this.symm).symm

/-- The three imaginary units of the quaternions. -/
def qi : ℍ[ℝ] := ⟨0, 1, 0, 0⟩
def qj : ℍ[ℝ] := ⟨0, 0, 1, 0⟩
def qk : ℍ[ℝ] := ⟨0, 0, 0, 1⟩
/-- A unit axis with rational coordinates, (3i + 4k)/5: independent of i and j, orthogonal to neither of them
in sum. -/
noncomputable def qunit : ℍ[ℝ] := ⟨0, 3/5, 0, 4/5⟩

/-- Three imaginary axes exist: i, j, k square to minus one and anticommute pairwise. -/
theorem three_imaginary_axes_exist :
    ∃ e : Fin 3 → ℍ[ℝ], (∀ i, e i * e i = -1) ∧ ∀ i j, i ≠ j → e i * e j = -(e j * e i) := by
  refine ⟨![qi, qj, qk], ?_, ?_⟩
  · intro i
    fin_cases i <;> ext <;> simp [qi, qj, qk]
  · intro i j hij
    fin_cases i <;> fin_cases j <;> simp at hij <;> ext <;> simp [qi, qj, qk]

/-- The Hamilton landing: i j k = −1. -/
theorem hamilton_landing : qi * qj * qk = -1 := by
  ext <;> simp [qi, qj, qk]

/-- The quaternions are a ring of the wall's kind: no zero divisors and 2 ≠ 0. -/
theorem quaternion_two_ne_zero : (2 : ℍ[ℝ]) ≠ 0 := by
  intro h
  have h2 : (2 : ℍ[ℝ]).re = (0 : ℍ[ℝ]).re := congrArg (fun q : ℍ[ℝ] => q.re) h
  rw [QuaternionAlgebra.ofNat_re, QuaternionAlgebra.zero_re] at h2
  norm_num at h2

/-- The axis count is three: three exist, and four exist in no ring of the wall's kind. -/
theorem axis_count_is_three :
    (∃ e : Fin 3 → ℍ[ℝ], (∀ i, e i * e i = -1) ∧ ∀ i j, i ≠ j → e i * e j = -(e j * e i)) ∧
    ¬ ∃ e : Fin 4 → ℍ[ℝ], (∀ i, e i * e i = -1) ∧ ∀ i j, i ≠ j → e i * e j = -(e j * e i) :=
  ⟨three_imaginary_axes_exist, fun ⟨e, hsq, hac⟩ =>
    no_four_imaginary_axes quaternion_two_ne_zero e hsq hac⟩

/-- The clause 2 ≠ 0 is load-bearing: where 2 = 0 in a ring without zero divisors, every square root of −1
is 1, so all such units coincide and the axes collapse to one. -/
theorem char_two_units_coincide [NoZeroDivisors R] (h2 : (2 : R) = 0) (x : R) (hx : x * x = -1) :
    x = 1 := by
  have hneg : (-1 : R) = 1 := by
    have : (1 : R) + 1 = 0 := by rw [one_add_one_eq_two]; exact h2
    exact (neg_eq_of_add_eq_zero_left this)
  have h : (x - 1) * (x + 1) = 0 := by
    calc (x - 1) * (x + 1) = x * x - 1 := by
          rw [sub_mul, mul_add, mul_add, one_mul, mul_one, mul_one]; abel
      _ = 0 := by rw [hx, hneg, sub_self]
  rcases mul_eq_zero.mp h with h | h
  · exact sub_eq_zero.mp h
  · have := eq_neg_of_add_eq_zero_left h
    rw [this, hneg]

/-- A diagonal unit of the 2 × 2 quaternion matrices. -/
def diagUnit (u : ℍ[ℝ]) : Matrix (Fin 2) (Fin 2) ℍ[ℝ] := !![u, 0; 0, -u]

/-- The off-diagonal unit of the 2 × 2 quaternion matrices. -/
def swapUnit : Matrix (Fin 2) (Fin 2) ℍ[ℝ] := !![0, 1; -1, 0]

lemma diagUnit_sq (u : ℍ[ℝ]) (h : u * u = -1) : diagUnit u * diagUnit u = -1 := by
  refine Matrix.ext fun a b => ?_
  fin_cases a <;> fin_cases b <;> simp [diagUnit, Matrix.mul_apply, Fin.sum_univ_two, h]
  exact (neg_mul_neg u u).trans h

lemma swapUnit_sq : swapUnit * swapUnit = -1 := by
  refine Matrix.ext fun a b => ?_
  fin_cases a <;> fin_cases b <;> simp [swapUnit, Matrix.mul_apply, Fin.sum_univ_two]

lemma diagUnit_anti (u v : ℍ[ℝ]) (h : u * v = -(v * u)) :
    diagUnit u * diagUnit v = -(diagUnit v * diagUnit u) := by
  refine Matrix.ext fun a b => ?_
  fin_cases a <;> fin_cases b <;> simp [diagUnit, Matrix.mul_apply, Fin.sum_univ_two, h]
  exact (neg_mul_neg u v).trans (h.trans (congrArg Neg.neg (neg_mul_neg v u).symm))

lemma diagUnit_swap (u : ℍ[ℝ]) : diagUnit u * swapUnit = -(swapUnit * diagUnit u) := by
  refine Matrix.ext fun a b => ?_
  fin_cases a <;> fin_cases b <;> simp [diagUnit, swapUnit, Matrix.mul_apply, Fin.sum_univ_two]
  exact (mul_neg_one (-u)).trans (congrArg Neg.neg (neg_one_mul u).symm)

lemma qi_sq : qi * qi = -1 := by ext <;> simp [qi]
lemma qj_sq : qj * qj = -1 := by ext <;> simp [qj]
lemma qk_sq : qk * qk = -1 := by ext <;> simp [qk]
lemma qi_qj : qi * qj = -(qj * qi) := by ext <;> simp [qi, qj]
lemma qi_qk : qi * qk = -(qk * qi) := by ext <;> simp [qi, qk]
lemma qj_qk : qj * qk = -(qk * qj) := by ext <;> simp [qj, qk]

/-- The division clause carries the wall: in the 2 × 2 quaternion matrices four pairwise anticommuting
square roots of −1 exist. Drop the clause and the cap of three fails. -/
theorem four_units_without_division :
    (diagUnit qi * diagUnit qi = -1 ∧ diagUnit qj * diagUnit qj = -1 ∧
      diagUnit qk * diagUnit qk = -1 ∧ swapUnit * swapUnit = -1) ∧
    (diagUnit qi * diagUnit qj = -(diagUnit qj * diagUnit qi) ∧
      diagUnit qi * diagUnit qk = -(diagUnit qk * diagUnit qi) ∧
      diagUnit qj * diagUnit qk = -(diagUnit qk * diagUnit qj) ∧
      diagUnit qi * swapUnit = -(swapUnit * diagUnit qi) ∧
      diagUnit qj * swapUnit = -(swapUnit * diagUnit qj) ∧
      diagUnit qk * swapUnit = -(swapUnit * diagUnit qk)) :=
  ⟨⟨diagUnit_sq _ qi_sq, diagUnit_sq _ qj_sq, diagUnit_sq _ qk_sq, swapUnit_sq⟩,
   ⟨diagUnit_anti _ _ qi_qj, diagUnit_anti _ _ qi_qk, diagUnit_anti _ _ qj_qk,
    diagUnit_swap _, diagUnit_swap _, diagUnit_swap _⟩⟩

/-- And the 2 × 2 quaternion matrices have zero divisors: the clause is exactly what they lack. -/
theorem m2h_has_zero_divisors :
    ∃ A B : Matrix (Fin 2) (Fin 2) ℍ[ℝ], A ≠ 0 ∧ B ≠ 0 ∧ A * B = 0 := by
  refine ⟨!![1, 0; 0, 0], !![0, 0; 0, 1], ?_, ?_, ?_⟩
  · intro h; have := congrFun (congrFun h 0) 0; simp at this
  · intro h; have := congrFun (congrFun h 1) 1; simp at this
  · refine Matrix.ext fun a b => ?_
    fin_cases a <;> fin_cases b <;> simp [Matrix.mul_apply, Fin.sum_univ_two]

/-- Where 2 ≠ 0 a unit squaring to −1 cannot anticommute with itself, so a pairwise anticommuting family has
no repeated member: the wall counts distinct axes. -/
theorem anticommuting_family_injective {n : ℕ} (h2 : (2 : R) ≠ 0) (e : Fin n → R)
    (hsq : ∀ i, e i * e i = -1) (hac : ∀ i j, i ≠ j → e i * e j = -(e j * e i)) :
    Function.Injective e := by
  intro i j hij
  by_contra hne
  have h := hac i j hne
  rw [hij] at h
  have h0 : (2 : R) * (e j * e j) = 0 := by
    rw [two_mul]; nth_rewrite 1 [h]; exact neg_add_cancel _
  rw [hsq j, mul_neg_one, neg_eq_zero] at h0
  exact h2 h0

/-- The 2 × 2 quaternion matrices have 2 ≠ 0. -/
theorem m2h_two_ne_zero : (2 : Matrix (Fin 2) (Fin 2) ℍ[ℝ]) ≠ 0 := by
  intro h
  have h00 := congrFun (congrFun h 0) 0
  have : (2 : ℍ[ℝ]) = 0 := by simpa using h00
  exact quaternion_two_ne_zero this

end Wall

/-! ## II · The lock -/

section Lock

/-- The three imaginary coordinates of a quaternion. -/
def vec (q : ℍ[ℝ]) : Fin 3 → ℝ := ![q.imI, q.imJ, q.imK]

/-- The frame: the three axes as the rows of a matrix. -/
def frame (a b c : ℍ[ℝ]) : Matrix (Fin 3) (Fin 3) ℝ := Matrix.of ![vec a, vec b, vec c]

/-- The correlation matrix of the three axes: the Gram matrix of the rows. -/
def gram (a b c : ℍ[ℝ]) : Matrix (Fin 3) (Fin 3) ℝ := frame a b c * (frame a b c)ᵀ

/-- The lock scalar: the real part of the composed triad. -/
def lam (a b c : ℍ[ℝ]) : ℝ := (a * b * c).re

/-- The scalar part of the composed triad is minus the signed volume of the frame. -/
theorem lam_eq_neg_det (a b c : ℍ[ℝ]) (ha : a.re = 0) (hb : b.re = 0) (hc : c.re = 0) :
    lam a b c = -(frame a b c).det := by
  simp [lam, frame, vec, Matrix.det_fin_three, ha, hb, hc]
  ring

/-- The kernel identity: λ² = det(R). The squared signed volume is the Gram determinant. -/
theorem lock_identity (a b c : ℍ[ℝ]) (ha : a.re = 0) (hb : b.re = 0) (hc : c.re = 0) :
    (lam a b c) ^ 2 = (gram a b c).det := by
  rw [lam_eq_neg_det a b c ha hb hc, gram, Matrix.det_mul, Matrix.det_transpose]
  ring

/-- Hadamard on three rows, proved through Lagrange's identity: the squared volume is at most the
product of the squared lengths. -/
theorem volume_sq_le (a₁ a₂ a₃ b₁ b₂ b₃ c₁ c₂ c₃ : ℝ) :
    ((a₂ * b₃ - a₃ * b₂) * c₁ + (a₃ * b₁ - a₁ * b₃) * c₂ + (a₁ * b₂ - a₂ * b₁) * c₃) ^ 2 ≤
      (a₁ ^ 2 + a₂ ^ 2 + a₃ ^ 2) * (b₁ ^ 2 + b₂ ^ 2 + b₃ ^ 2) * (c₁ ^ 2 + c₂ ^ 2 + c₃ ^ 2) := by
  set u₁ := a₂ * b₃ - a₃ * b₂
  set u₂ := a₃ * b₁ - a₁ * b₃
  set u₃ := a₁ * b₂ - a₂ * b₁
  have hcs : (u₁ * c₁ + u₂ * c₂ + u₃ * c₃) ^ 2 ≤ (u₁ ^ 2 + u₂ ^ 2 + u₃ ^ 2) * (c₁ ^ 2 + c₂ ^ 2 + c₃ ^ 2) := by
    nlinarith [sq_nonneg (u₂ * c₃ - u₃ * c₂), sq_nonneg (u₃ * c₁ - u₁ * c₃),
      sq_nonneg (u₁ * c₂ - u₂ * c₁)]
  have hlag : u₁ ^ 2 + u₂ ^ 2 + u₃ ^ 2 =
      (a₁ ^ 2 + a₂ ^ 2 + a₃ ^ 2) * (b₁ ^ 2 + b₂ ^ 2 + b₃ ^ 2) - (a₁ * b₁ + a₂ * b₂ + a₃ * b₃) ^ 2 := by
    simp only [u₁, u₂, u₃]; ring
  have hc : 0 ≤ c₁ ^ 2 + c₂ ^ 2 + c₃ ^ 2 := by positivity
  calc (u₁ * c₁ + u₂ * c₂ + u₃ * c₃) ^ 2
      ≤ (u₁ ^ 2 + u₂ ^ 2 + u₃ ^ 2) * (c₁ ^ 2 + c₂ ^ 2 + c₃ ^ 2) := hcs
    _ ≤ (a₁ ^ 2 + a₂ ^ 2 + a₃ ^ 2) * (b₁ ^ 2 + b₂ ^ 2 + b₃ ^ 2) * (c₁ ^ 2 + c₂ ^ 2 + c₃ ^ 2) := by
        rw [hlag]
        exact mul_le_mul_of_nonneg_right (by nlinarith [sq_nonneg (a₁ * b₁ + a₂ * b₂ + a₃ * b₃)]) hc

/-- The squared length of an axis. -/
def nsq (q : ℍ[ℝ]) : ℝ := q.imI ^ 2 + q.imJ ^ 2 + q.imK ^ 2

/-- The lock is bounded: 0 ≤ det(R) ≤ 1 on three unit axes. The ceiling is the fully orthogonal
frame and the floor is collapse. -/
theorem lock_bounded (a b c : ℍ[ℝ]) (ha : a.re = 0) (hb : b.re = 0) (hc : c.re = 0)
    (ua : nsq a = 1) (ub : nsq b = 1) (uc : nsq c = 1) :
    0 ≤ (gram a b c).det ∧ (gram a b c).det ≤ 1 := by
  rw [← lock_identity a b c ha hb hc]
  refine ⟨sq_nonneg _, ?_⟩
  rw [lam_eq_neg_det a b c ha hb hc, neg_sq]
  have key := volume_sq_le a.imI a.imJ a.imK b.imI b.imJ b.imK c.imI c.imJ c.imK
  have hdet : (frame a b c).det =
      (a.imJ * b.imK - a.imK * b.imJ) * c.imI + (a.imK * b.imI - a.imI * b.imK) * c.imJ +
        (a.imI * b.imJ - a.imJ * b.imI) * c.imK := by
    simp [frame, vec, Matrix.det_fin_three]; ring
  rw [hdet]
  unfold nsq at ua ub uc
  rw [ua, ub, uc] at key
  linarith

/-- The real part is a trace: Re(pq) = Re(qp). -/
lemma re_mul_comm (p q : ℍ[ℝ]) : (p * q).re = (q * p).re := by
  simp [Quaternion.mul_re]; ring

/-- Frame invariance: rotating the three axes together by any nonzero quaternion leaves the lock
scalar unchanged. The verdict reads the configuration and never the coordinate labels. -/
theorem lock_frame_invariant (r a b c : ℍ[ℝ]) (hr : r ≠ 0) :
    lam (r * a * r⁻¹) (r * b * r⁻¹) (r * c * r⁻¹) = lam a b c := by
  unfold lam
  have h : r * a * r⁻¹ * (r * b * r⁻¹) * (r * c * r⁻¹) = r * (a * b * c) * r⁻¹ := by
    simp only [mul_assoc, inv_mul_cancel_left₀ hr]
  rw [h, re_mul_comm, ← mul_assoc, inv_mul_cancel₀ hr, one_mul]

/-- The dot product of the imaginary parts. -/
def dot (p q : ℍ[ℝ]) : ℝ := p.imI * q.imI + p.imJ * q.imJ + p.imK * q.imK

/-- The vector part of the composed triad: vec(abc) = −(a·b)c + (a·c)b − (b·c)a for pure a, b, c. -/
theorem triad_vector_part (a b c : ℍ[ℝ]) (ha : a.re = 0) (hb : b.re = 0) (hc : c.re = 0) :
    (a * b * c).imI = -(dot a b) * c.imI + (dot a c) * b.imI - (dot b c) * a.imI ∧
    (a * b * c).imJ = -(dot a b) * c.imJ + (dot a c) * b.imJ - (dot b c) * a.imJ ∧
    (a * b * c).imK = -(dot a b) * c.imK + (dot a c) * b.imK - (dot b c) * a.imK := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [dot, ha, hb, hc] <;> ring

/-- The landing: a frame of pairwise orthogonal axes composes onto the real line exactly, its vector part zero. -/
theorem orthogonal_triad_lands (a b c : ℍ[ℝ]) (ha : a.re = 0) (hb : b.re = 0) (hc : c.re = 0)
    (hab : dot a b = 0) (hac : dot a c = 0) (hbc : dot b c = 0) :
    (a * b * c).imI = 0 ∧ (a * b * c).imJ = 0 ∧ (a * b * c).imK = 0 := by
  obtain ⟨h1, h2, h3⟩ := triad_vector_part a b c ha hb hc
  rw [hab, hac, hbc] at h1 h2 h3
  exact ⟨by rw [h1]; ring, by rw [h2]; ring, by rw [h3]; ring⟩

/-- On an independent frame the composed triad lands on the real line exactly when the axes are pairwise
orthogonal. -/
theorem lands_iff_orthogonal (a b c : ℍ[ℝ]) (ha : a.re = 0) (hb : b.re = 0) (hc : c.re = 0)
    (hdet : (frame a b c).det ≠ 0) :
    vec (a * b * c) = 0 ↔ dot a b = 0 ∧ dot a c = 0 ∧ dot b c = 0 := by
  obtain ⟨h1, h2, h3⟩ := triad_vector_part a b c ha hb hc
  constructor
  · intro hv
    have c0 : (a * b * c).imI = 0 := by simpa only [vec, Matrix.cons_val_zero] using congrFun hv 0
    have c1 : (a * b * c).imJ = 0 := by simpa only [vec, Matrix.cons_val_one, Matrix.head_cons] using congrFun hv 1
    have c2 : (a * b * c).imK = 0 := by
      simpa only [vec, Matrix.cons_val_two, Matrix.tail_cons, Matrix.head_cons] using congrFun hv 2
    rw [c0] at h1; rw [c1] at h2; rw [c2] at h3
    set v : Fin 3 → ℝ := ![-(dot b c), dot a c, -(dot a b)] with hvdef
    have hvm : v ᵥ* frame a b c = 0 := by
      ext i
      fin_cases i <;>
        simp [Matrix.vecMul, dotProduct, Fin.sum_univ_three, frame, vec, hvdef] <;>
        linarith
    have hv0 : v = 0 := by
      by_contra hne
      exact hdet (Matrix.exists_vecMul_eq_zero_iff.mp ⟨v, hne, hvm⟩)
    have e0 := congrFun hv0 0; have e1 := congrFun hv0 1; have e2 := congrFun hv0 2
    simp [hvdef] at e0 e1 e2
    exact ⟨e2, e1, e0⟩
  · rintro ⟨hab, hac, hbc⟩
    obtain ⟨g1, g2, g3⟩ := orthogonal_triad_lands a b c ha hb hc hab hac hbc
    ext i; fin_cases i <;> simp [vec, g1, g2, g3]

/-- The correlation matrix entry by entry: squared lengths on the diagonal, inner products off it. -/
theorem gram_eq (a b c : ℍ[ℝ]) :
    gram a b c = !![nsq a, dot a b, dot a c; dot a b, nsq b, dot b c; dot a c, dot b c, nsq c] := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [gram, frame, vec, Matrix.mul_apply, Fin.sum_univ_three, nsq, dot] <;> ring

/-- The lock on unit axes in closed form. -/
theorem gram_det_unit (a b c : ℍ[ℝ]) (ua : nsq a = 1) (ub : nsq b = 1) (uc : nsq c = 1) :
    (gram a b c).det =
      1 + 2 * dot a b * dot a c * dot b c - dot a b ^ 2 - dot a c ^ 2 - dot b c ^ 2 := by
  rw [gram_eq, Matrix.det_fin_three]
  simp [ua, ub, uc]
  ring

/-- Cauchy–Schwarz for the imaginary parts, through Lagrange's identity. -/
theorem dot_sq_le (p q : ℍ[ℝ]) : dot p q ^ 2 ≤ nsq p * nsq q := by
  simp only [dot, nsq]
  nlinarith [sq_nonneg (p.imI * q.imJ - p.imJ * q.imI), sq_nonneg (p.imJ * q.imK - p.imK * q.imJ),
    sq_nonneg (p.imI * q.imK - p.imK * q.imI)]

/-- The ceiling exactly: on unit axes det(R) = 1 if and only if the axes are pairwise orthogonal. -/
theorem ceiling_iff_orthogonal (a b c : ℍ[ℝ]) (ua : nsq a = 1) (ub : nsq b = 1) (uc : nsq c = 1) :
    (gram a b c).det = 1 ↔ dot a b = 0 ∧ dot a c = 0 ∧ dot b c = 0 := by
  rw [gram_det_unit a b c ua ub uc]
  have hx1 : dot a b ^ 2 ≤ 1 := by have := dot_sq_le a b; rw [ua, ub] at this; linarith
  have hy1 : dot a c ^ 2 ≤ 1 := by have := dot_sq_le a c; rw [ua, uc] at this; linarith
  have hz1 : dot b c ^ 2 ≤ 1 := by have := dot_sq_le b c; rw [ub, uc] at this; linarith
  set x := dot a b; set y := dot a c; set z := dot b c
  constructor
  · intro h
    have hz : z ^ 2 = 0 := by
      nlinarith [sq_nonneg (x - y * z), mul_nonneg (sq_nonneg y) (sub_nonneg.2 hz1), sq_nonneg z]
    have hz0 : z = 0 := pow_eq_zero_iff (n := 2) (by norm_num) |>.mp hz
    rw [hz0] at h
    have hx : x ^ 2 = 0 := by nlinarith [sq_nonneg x, sq_nonneg y]
    have hy : y ^ 2 = 0 := by nlinarith [sq_nonneg x, sq_nonneg y]
    exact ⟨pow_eq_zero_iff (n := 2) (by norm_num) |>.mp hx,
      pow_eq_zero_iff (n := 2) (by norm_num) |>.mp hy, hz0⟩
  · rintro ⟨h1, h2, h3⟩; rw [h1, h2, h3]; ring

/-- Landing is the ceiling: on a lock of unit axes the composed triad lands on the real line if and only if
det(R) = 1. Contact on every lock, landing exactly at the ceiling. -/
theorem lands_iff_ceiling (a b c : ℍ[ℝ]) (ha : a.re = 0) (hb : b.re = 0) (hc : c.re = 0)
    (ua : nsq a = 1) (ub : nsq b = 1) (uc : nsq c = 1) (hlock : (gram a b c).det ≠ 0) :
    vec (a * b * c) = 0 ↔ (gram a b c).det = 1 := by
  have hf : (frame a b c).det ≠ 0 := by
    intro h0; apply hlock
    rw [gram, Matrix.det_mul, Matrix.det_transpose, h0, zero_mul]
  rw [lands_iff_orthogonal a b c ha hb hc hf, ceiling_iff_orthogonal a b c ua ub uc]

/-- Three axes enclose a volume: the frame i, j, k has determinant one. -/
theorem three_axes_enclose_volume : (frame qi qj qk).det = 1 := by
  simp [frame, vec, qi, qj, qk, Matrix.det_fin_three]

end Lock

/-! ## III · Orientation blindness -/

section Blind

/-- Reflecting one axis flips the lock scalar. -/
theorem reflection_flips_lam (a b c : ℍ[ℝ]) : lam (-a) b c = -lam a b c := by
  simp [lam, neg_mul]
  ring

/-- Reflecting one axis leaves the magnitude det(R) fixed. -/
theorem reflection_fixes_magnitude (a b c : ℍ[ℝ]) (ha : a.re = 0) (hb : b.re = 0) (hc : c.re = 0) :
    (gram (-a) b c).det = (gram a b c).det := by
  have ha' : (-a).re = 0 := by simp [ha]
  rw [← lock_identity (-a) b c ha' hb hc, ← lock_identity a b c ha hb hc, reflection_flips_lam,
    neg_sq]

/-- Full negation leaves the correlation matrix identical, entry by entry. -/
theorem negation_fixes_gram (a b c : ℍ[ℝ]) : gram (-a) (-b) (-c) = gram a b c := by
  have h : frame (-a) (-b) (-c) = -frame a b c := by
    ext i j; fin_cases i <;> fin_cases j <;> simp [frame, vec]
  rw [gram, gram, h, Matrix.transpose_neg, neg_mul_neg]

/-- Orientation blindness: whatever verdict is read off the magnitude, it returns the same answer
on a claim and on its reflection, while the signed scalar flips. No function of the magnitude carries
the sign. -/
theorem no_scalar_carries_sign {α : Type*} (V : ℝ → α) (a b c : ℍ[ℝ])
    (ha : a.re = 0) (hb : b.re = 0) (hc : c.re = 0) :
    V (gram (-a) b c).det = V (gram a b c).det ∧ lam (-a) b c = -lam a b c := by
  rw [reflection_fixes_magnitude a b c ha hb hc]
  exact ⟨rfl, reflection_flips_lam a b c⟩

/-- Full negation of the frame flips the lock scalar. -/
theorem negation_flips_lam (a b c : ℍ[ℝ]) : lam (-a) (-b) (-c) = -lam a b c := by
  simp [lam]
  ring

/-- No function of the correlation matrix carries the sign: under full negation of the frame the
correlation matrix is identical, entry by entry, while the signed scalar flips. An instrument whose input is
the correlation matrix cannot read the direction of what it measures. -/
theorem no_gram_function_carries_sign {α : Type*} (V : Matrix (Fin 3) (Fin 3) ℝ → α) (a b c : ℍ[ℝ]) :
    V (gram (-a) (-b) (-c)) = V (gram a b c) ∧ lam (-a) (-b) (-c) = -lam a b c :=
  ⟨by rw [negation_fixes_gram], negation_flips_lam a b c⟩

/-- Contact is not landing: on the unit, nondegenerate frame i, j, (3i + 4k)/5 the composed triad has scalar
part −4/5 and a nonzero vector part. A lock touches the real line; it lands only at the ceiling. -/
theorem contact_is_not_landing :
    nsq qunit = 1 ∧ (frame qi qj qunit).det ≠ 0 ∧
      (qi * qj * qunit).re = -(4/5) ∧ (qi * qj * qunit).imJ = 3/5 := by
  refine ⟨by simp [nsq, qunit]; norm_num, ?_, by simp [qi, qj, qunit], by simp [qi, qj, qunit]⟩
  simp [frame, vec, qi, qj, qunit, Matrix.det_fin_three]

/-- A squared score is blind to the sign of what it scores: any reading of r² returns the same on r and on −r. -/
theorem squared_score_is_blind {α : Type*} (V : ℝ → α) (r : ℝ) : V ((-r) ^ 2) = V (r ^ 2) := by
  rw [neg_sq]

/-- λ is the orientation of the frame: one or three reflections flip it, two leave it. -/
theorem lam_tracks_orientation (a b c : ℍ[ℝ]) :
    lam (-a) b c = -lam a b c ∧ lam (-a) (-b) c = lam a b c ∧ lam (-a) (-b) (-c) = -lam a b c :=
  ⟨reflection_flips_lam a b c, by simp [lam], negation_flips_lam a b c⟩

/-- A preference: a score and the convention that says which way is better. -/
def prefers {X : Type*} (s : X → ℝ) (maximize : Bool) (x y : X) : Prop :=
  if maximize then s y < s x else s x < s y

/-- The convention is outside the score: on every pair the score separates, the two conventions disagree, and
the score with one convention is its negation with the other. The values never carry which way is better. -/
theorem convention_is_outside_the_score {X : Type*} (s : X → ℝ) (x y : X) (hxy : s x ≠ s y) :
    (prefers s true x y ↔ ¬ prefers s false x y) ∧ (prefers s true x y ↔ prefers (-s) false x y) := by
  simp only [prefers, if_true, Bool.false_eq_true, if_false, Pi.neg_apply, neg_lt_neg_iff]
  constructor
  · constructor
    · intro h h'; linarith
    · intro h; rcases lt_or_gt_of_ne hxy with h' | h'
      · exact absurd h' h
      · exact h'
  · trivial

end Blind

/-! ## IV · Collapse -/

section Collapse

/-- A third axis lying in the plane of the other two encloses no volume. -/
theorem coplanar_collapse (a b : Fin 3 → ℝ) (s t : ℝ) :
    (Matrix.of ![a, b, s • a + t • b]).det = 0 := by
  simp [Matrix.det_fin_three]; ring

/-- Three axes held in one node are one axis: rank one, no volume. -/
theorem one_node_collapse (a : Fin 3 → ℝ) (s t : ℝ) :
    (Matrix.of ![a, s • a, t • a]).det = 0 := by
  simp [Matrix.det_fin_three]; ring

/-- The Gram determinant of a collapsed frame is zero: the lock reads collapse exactly. -/
theorem collapse_reads_zero (M : Matrix (Fin 3) (Fin 3) ℝ) (h : M.det = 0) :
    (M * Mᵀ).det = 0 := by
  rw [Matrix.det_mul, Matrix.det_transpose, h, zero_mul]

/-- Collapse exactly: the frame encloses no volume if and only if its rows are linearly dependent. -/
theorem collapse_iff_dependent (M : Matrix (Fin 3) (Fin 3) ℝ) :
    (∃ v ≠ 0, v ᵥ* M = 0) ↔ M.det = 0 :=
  Matrix.exists_vecMul_eq_zero_iff

/-- A residue reads only its own dimension: write the third residue as its part in the plane of the other two
plus w times a direction n; the frame's determinant is w times the volume the other two leave for n. -/
theorem residue_reads_its_own_dimension (a b n : Fin 3 → ℝ) (s t w : ℝ) :
    (Matrix.of ![a, b, s • a + t • b + w • n]).det = w * (Matrix.of ![a, b, n]).det := by
  simp [Matrix.det_fin_three]; ring

/-- The count pinned from both sides: below three axes no volume, at three a volume, above three no axis. -/
theorem axis_count_pinned :
    (∀ a b : Fin 3 → ℝ, ∀ s t : ℝ, (Matrix.of ![a, b, s • a + t • b]).det = 0) ∧
    (frame qi qj qk).det = 1 ∧
    ¬ ∃ e : Fin 4 → ℍ[ℝ], (∀ i, e i * e i = -1) ∧ ∀ i j, i ≠ j → e i * e j = -(e j * e i) :=
  ⟨coplanar_collapse, three_axes_enclose_volume, axis_count_is_three.2⟩

end Collapse

/-! ## V · The twelve screens and the three states -/

section Screens

/-- The four roles of the closed figure: formal, empirical, registrational, and the seal vertex. -/
inductive Role
  | F | E | R | M
  deriving DecidableEq, Fintype, Repr

open Role

/-- The twelve screens of the paper, in its order, as directed edges source → target. -/
def screens : List (Role × Role) :=
  [(M, F), (M, E), (F, E), (E, F), (R, E), (E, R), (F, R), (E, M), (R, F), (F, M), (M, R), (R, M)]

/-- The census of the screens: twelve, no duplicate, no loop, every ordered pair of distinct roles
covered, out-degree three and in-degree three at every role. -/
theorem screens_census :
    screens.length = 12 ∧ screens.Nodup ∧ (∀ p ∈ screens, p.1 ≠ p.2) ∧
      (∀ a b : Role, a ≠ b → (a, b) ∈ screens) ∧
      (∀ a : Role, (screens.filter (fun p => p.1 = a)).length = 3 ∧
        (screens.filter (fun p => p.2 = a)).length = 3) := by
  decide

/-- The verdict economy. -/
inductive Verdict
  | sealed | broken | open_
  deriving DecidableEq, Fintype, Repr

/-- Three states and no fourth. -/
theorem three_states : Fintype.card Verdict = 3 := rfl

/-- What a failing screen outputs: broken or open, never sealed. -/
inductive Fault
  | broken | open_
  deriving DecidableEq, Repr

def Fault.verdict : Fault → Verdict
  | Fault.broken => Verdict.broken
  | Fault.open_ => Verdict.open_

/-- The first screen that does not pass, in order; `none` when every screen passes. -/
def firstFault : List (Option Fault) → Option Fault
  | [] => none
  | none :: rest => firstFault rest
  | some f :: _ => some f

/-- The admissibility clauses: every axis populated with variance, the covariate block conditioned so the
projection runs, the claim a directed sentence, and a determination of a value carrying a supplied witness. -/
structure Intake where
  populated : Fin 3 → Bool
  projectable : Bool
  directed : Bool
  witnessed : Bool

def Intake.admissible (x : Intake) : Bool :=
  x.populated 0 && x.populated 1 && x.populated 2 && x.projectable && x.directed && x.witnessed

/-- The instrument in its order: intake, then the screens with the first failure terminal, then collapse at or
below the floor, then the conditioning gate, the tenth screen read at the closure boundary. -/
noncomputable def pipeline (x : Intake) (scr : List (Option Fault)) (detR kappa eps K : ℝ) : Verdict :=
  if x.admissible then
    match firstFault scr with
    | some f => f.verdict
    | none => if detR ≤ eps then Verdict.broken else if K ≤ kappa then Verdict.open_ else Verdict.sealed
  else Verdict.open_

/-- An inadmissible assessment routes open before any number is read. -/
theorem inadmissible_routes_open (x : Intake) (h : x.admissible = false) (scr : List (Option Fault)) (d k e K : ℝ) :
    pipeline x scr d k e K = Verdict.open_ := by simp [pipeline, h]

/-- An unpopulated axis fails admissibility and routes open. -/
theorem unpopulated_axis_routes_open (x : Intake) (i : Fin 3) (h : x.populated i = false) (scr : List (Option Fault))
    (d k e K : ℝ) : pipeline x scr d k e K = Verdict.open_ := by
  apply inadmissible_routes_open
  fin_cases i <;> simp_all [Intake.admissible]

/-- The number never launders what the screens rejected: once a screen fails, the verdict is its output for
every value of the determinant and of the conditioning. -/
theorem screen_failure_ignores_number (x : Intake) (hx : x.admissible = true) (scr : List (Option Fault)) (f : Fault)
    (h : firstFault scr = some f) (d k e K : ℝ) : pipeline x scr d k e K = f.verdict := by
  simp [pipeline, hx, h]

/-- Collapse reads broken whatever the conditioning: collapse outranks the gate. -/
theorem collapse_outranks_conditioning (x : Intake) (hx : x.admissible = true) (scr : List (Option Fault))
    (hs : firstFault scr = none) (d k e K : ℝ) (hd : d ≤ e) : pipeline x scr d k e K = Verdict.broken := by
  simp [pipeline, hx, hs, hd]

/-- Above the floor, a frame outside the conditioning gate reads open. -/
theorem conditioning_reads_after_collapse (x : Intake) (hx : x.admissible = true) (scr : List (Option Fault))
    (hs : firstFault scr = none) (d k e K : ℝ) (hd : e < d) (hk : K ≤ k) :
    pipeline x scr d k e K = Verdict.open_ := by
  simp [pipeline, hx, hs, not_le.mpr hd, hk]

/-- Sealed, characterized: admissible, every screen passed, the determinant above the floor, the conditioning
inside the gate. -/
theorem seals_iff (x : Intake) (scr : List (Option Fault)) (d k e K : ℝ) :
    pipeline x scr d k e K = Verdict.sealed ↔
      x.admissible = true ∧ firstFault scr = none ∧ e < d ∧ k < K := by
  unfold pipeline
  by_cases hx : x.admissible = true
  · cases hs : firstFault scr with
    | some f => cases f <;> simp [hx, hs, Fault.verdict]
    | none =>
      simp only [hx, hs, if_true]
      by_cases hd : d ≤ e
      · simp [hd]
      · by_cases hk : K ≤ k
        · simp [hd, hk]
        · simp [hd, hk]; exact ⟨lt_of_not_le hd, lt_of_not_le hk⟩
  · simp [hx]

/-- The order is the instrument: any verdict rule meeting the five clauses of the order is this pipeline. -/
theorem pipeline_unique (W : Intake → List (Option Fault) → ℝ → ℝ → ℝ → ℝ → Verdict)
    (h1 : ∀ x scr d k e K, x.admissible = false → W x scr d k e K = Verdict.open_)
    (h2 : ∀ x scr f d k e K, x.admissible = true → firstFault scr = some f → W x scr d k e K = f.verdict)
    (h3 : ∀ x scr d k e K, x.admissible = true → firstFault scr = none → d ≤ e →
      W x scr d k e K = Verdict.broken)
    (h4 : ∀ x scr d k e K, x.admissible = true → firstFault scr = none → e < d → K ≤ k →
      W x scr d k e K = Verdict.open_)
    (h5 : ∀ x scr d k e K, x.admissible = true → firstFault scr = none → e < d → k < K →
      W x scr d k e K = Verdict.sealed) :
    W = pipeline := by
  funext x scr d k e K
  cases hx : x.admissible
  · rw [h1 x scr d k e K hx, inadmissible_routes_open x hx]
  · cases hs : firstFault scr with
    | some f => rw [h2 x scr f d k e K hx hs, screen_failure_ignores_number x hx scr f hs]
    | none =>
      by_cases hd : d ≤ e
      · rw [h3 x scr d k e K hx hs hd, collapse_outranks_conditioning x hx scr hs d k e K hd]
      · have hd' : e < d := lt_of_not_le hd
        by_cases hk : K ≤ k
        · rw [h4 x scr d k e K hx hs hd' hk, conditioning_reads_after_collapse x hx scr hs d k e K hd' hk]
        · have hk' : k < K := lt_of_not_le hk
          rw [h5 x scr d k e K hx hs hd' hk', ((seals_iff x scr d k e K).mpr ⟨hx, hs, hd', hk'⟩)]

/-- Each of the three states is reachable; none is vacuous. -/
theorem every_state_reachable :
    (∃ x scr d k e K, pipeline x scr d k e K = Verdict.sealed) ∧
    (∃ x scr d k e K, pipeline x scr d k e K = Verdict.broken) ∧
    (∃ x scr d k e K, pipeline x scr d k e K = Verdict.open_) := by
  let x : Intake := ⟨fun _ => true, true, true, true⟩
  have hx : x.admissible = true := rfl
  refine ⟨⟨x, [], 1, 0, 0, 1, ?_⟩, ⟨x, [], 0, 0, 0, 1, ?_⟩, ⟨x, [], 1, 2, 0, 1, ?_⟩⟩
  · exact (seals_iff x [] 1 0 0 1).mpr ⟨hx, rfl, by norm_num, by norm_num⟩
  · exact collapse_outranks_conditioning x hx [] rfl 0 0 0 1 le_rfl
  · exact conditioning_reads_after_collapse x hx [] rfl 1 2 0 1 (by norm_num) (by norm_num)

/-- A collapsed frame never seals. -/
theorem collapsed_never_seals (x : Intake) (scr : List (Option Fault)) (k e K : ℝ) (he : 0 ≤ e) :
    pipeline x scr 0 k e K ≠ Verdict.sealed := by
  intro h
  have := ((seals_iff x scr 0 k e K).mp h).2.2.1
  linarith

/-- Three axes held in one node never seal: generation, execution and verification in one hand collapse the
verdict. -/
theorem one_node_never_seals (x : Intake) (scr : List (Option Fault)) (a : Fin 3 → ℝ) (s t k e K : ℝ)
    (he : 0 ≤ e) :
    pipeline x scr ((Matrix.of ![a, s • a, t • a]) * (Matrix.of ![a, s • a, t • a])ᵀ).det k e K ≠
      Verdict.sealed := by
  rw [collapse_reads_zero _ (one_node_collapse a s t)]
  exact collapsed_never_seals x scr k e K he

/-- The number reads last: only when every screen passes do the determinant and the gate decide. -/
theorem number_reads_last (x : Intake) (hx : x.admissible = true) (scr : List (Option Fault))
    (h : firstFault scr = none) (d k e K : ℝ) :
    pipeline x scr d k e K =
      if d ≤ e then Verdict.broken else if K ≤ k then Verdict.open_ else Verdict.sealed := by
  simp [pipeline, hx, h]

end Screens

/-! ## VIII · The armed seat, carried

Carried verbatim from the PhysOS seat so that this kernel holds its own guard. Sources: Armed_Seat.lean
(sha256 2dd0abe148d69910…), Codex.lean (22d908f7d3d2c96b…) for the frame and the silence token, Census.lean
(6d21a9634f46e73f…) for the merge and the symmetric price. Only the namespace differs. -/

namespace Armed

/-! ### I · the deed -/

def SelfVerifying (P : Prop) : Prop := ¬P → P

/-- A self-verifying proposition holds: its lock opens on the deed of denying it. -/
theorem opens_on_the_deed (P : Prop) (utter : SelfVerifying P) : P :=
  Classical.byContradiction (fun n => n (utter n))

/-- The recursion is shared by every proposition, so it discriminates nothing by itself. -/
theorem recursion_is_shared (P : Prop) : SelfVerifying P ↔ P :=
  ⟨fun h => Classical.byContradiction (fun n => n (h n)), fun p _ => p⟩

/-! ### II · the root, self-grounding -/

/-- A self-grounding root: acts occur, and every act instances the root. -/
structure SelfGrounding (R : Prop) where
  Act       : Type
  anAct     : Act
  instances : Act → R

/-- A denial of the root is an act, and re-enacts it. -/
theorem denial_reenacts_root {R : Prop} (G : SelfGrounding R) (denial : G.Act) : R :=
  G.instances denial

/-- An external proof of a self-grounding root adds nothing to it. -/
theorem external_proof_adds_nothing {R : Prop} (G : SelfGrounding R) (Q : Prop) : (Q → R) ↔ R :=
  ⟨fun _ => G.instances G.anAct, fun r _ => r⟩

/-- A self-grounding root is self-verifying: the deed of denying it hands it over. -/
theorem denial_instantiates {R : Prop} (G : SelfGrounding R) : SelfVerifying R :=
  fun _ => G.instances G.anAct

/-- SEATED, UNDENIABLE: a self-grounding root holds, with no classical detour, by the act itself. -/
theorem seated_undeniable {R : Prop} (G : SelfGrounding R) : R :=
  G.instances G.anAct

/-- The Root Axiom at the constructed one-point domain: every act is a deed, and a deed actuates. -/
def RA : Prop := (0 : Int) < 1
def raSelfGrounding : SelfGrounding RA := ⟨Unit, (), fun _ => show (0 : Int) < 1 by decide⟩
theorem root_undeniable : RA := raSelfGrounding.instances ()

end Armed

end Furqan

/-! # PART B · THE COMPLETION · new mass, proved in this kernel

  Everything below is new to this kernel. It reads the carried PART A by name and re-proves none of it. -/

namespace Completion

open Matrix Equiv

/-! ## N · The verdict at any length

  The evidence lines are rows of any length N. The verdict reads their Gram matrix. -/

/-- The Gram matrix of three evidence rows of any length N, one row per warrant line. -/
def gramN {N : ℕ} (A : Matrix (Fin 3) (Fin N) ℝ) : Matrix (Fin 3) (Fin 3) ℝ := A * Aᵀ

/-- Each entry of the Gram matrix is the dot product of two evidence rows. -/
lemma gramN_apply {N : ℕ} (A : Matrix (Fin 3) (Fin N) ℝ) (i j : Fin 3) :
    gramN A i j = A i ⬝ᵥ A j := by
  simp [gramN, Matrix.mul_apply, dotProduct]

lemma dot_self_nonneg {N : ℕ} (x : Fin N → ℝ) : 0 ≤ x ⬝ᵥ x :=
  Finset.sum_nonneg (fun i _ => mul_self_nonneg (x i))

/-- A row whose dot product with itself vanishes is the zero row. -/
lemma dot_self_eq_zero {N : ℕ} {x : Fin N → ℝ} (h : x ⬝ᵥ x = 0) : x = 0 := by
  unfold dotProduct at h
  have hz := (Finset.sum_eq_zero_iff_of_nonneg (fun i _ => mul_self_nonneg (x i))).mp h
  funext i
  exact mul_self_eq_zero.mp (hz i (Finset.mem_univ i))

/-- Cauchy and Schwarz on the evidence rows, proved here from the square of one combination. -/
theorem cauchy_schwarz {N : ℕ} (x y : Fin N → ℝ) : (x ⬝ᵥ y) ^ 2 ≤ (x ⬝ᵥ x) * (y ⬝ᵥ y) := by
  rcases (dot_self_nonneg y).eq_or_lt with h | h
  · have hy : y = 0 := dot_self_eq_zero h.symm
    simp [hy]
  · have key := dot_self_nonneg ((y ⬝ᵥ y) • x - (x ⬝ᵥ y) • y)
    have expand : ((y ⬝ᵥ y) • x - (x ⬝ᵥ y) • y) ⬝ᵥ ((y ⬝ᵥ y) • x - (x ⬝ᵥ y) • y)
        = (y ⬝ᵥ y) * ((y ⬝ᵥ y) * (x ⬝ᵥ x) - (x ⬝ᵥ y) ^ 2) := by
      simp only [sub_dotProduct, dotProduct_sub, smul_dotProduct, dotProduct_smul, smul_eq_mul,
        dotProduct_comm y x]
      ring
    rw [expand] at key
    have := (mul_nonneg_iff_of_pos_left h).mp key
    nlinarith

/-- Two rows of any length have a two-dimensional lower-triangular twin with the same Gram entries. -/
lemma chol2 {q c r : ℝ} (hq : 0 ≤ q) (hr : 0 ≤ r) (hd : c ^ 2 ≤ q * r) :
    ∃ x y z : ℝ, x * x = q ∧ x * y = c ∧ y * y + z * z = r := by
  rcases hq.eq_or_lt with h0 | hpos
  · have hc : c = 0 := by
      have : c ^ 2 ≤ 0 := by rw [← h0] at hd; simpa using hd
      exact pow_eq_zero_iff (n := 2) (by norm_num) |>.mp (le_antisymm this (sq_nonneg c))
    exact ⟨0, 0, Real.sqrt r, by rw [← h0]; ring, by rw [hc]; ring,
      by rw [Real.mul_self_sqrt hr]; ring⟩
  · have hs : 0 < Real.sqrt q := Real.sqrt_pos.mpr hpos
    have hss : Real.sqrt q * Real.sqrt q = q := Real.mul_self_sqrt hq
    have hrr : 0 ≤ r - c ^ 2 / q := by
      rw [sub_nonneg, div_le_iff₀ hpos]
      linarith
    refine ⟨Real.sqrt q, c / Real.sqrt q, Real.sqrt (r - c ^ 2 / q), hss, ?_, ?_⟩
    · field_simp
    · rw [Real.mul_self_sqrt hrr, div_mul_div_comm, hss]
      ring

/-- THE THREE-DIMENSIONAL TWIN. Every triad of rows of any length has a three-dimensional twin with the identical
Gram matrix, built by Gram and Schmidt with real square roots. Nothing about the verdict is lost in reading the
triad in three dimensions. -/
theorem three_dim_twin {N : ℕ} (A : Matrix (Fin 3) (Fin N) ℝ) :
    ∃ B : Matrix (Fin 3) (Fin 3) ℝ, B * Bᵀ = gramN A := by
  set u := A 0 with hu
  set v := A 1 with hv
  set w := A 2 with hw
  have G00 : gramN A 0 0 = u ⬝ᵥ u := gramN_apply A 0 0
  have G01 : gramN A 0 1 = u ⬝ᵥ v := gramN_apply A 0 1
  have G02 : gramN A 0 2 = u ⬝ᵥ w := gramN_apply A 0 2
  have G10 : gramN A 1 0 = u ⬝ᵥ v := by rw [gramN_apply, dotProduct_comm]
  have G11 : gramN A 1 1 = v ⬝ᵥ v := gramN_apply A 1 1
  have G12 : gramN A 1 2 = v ⬝ᵥ w := gramN_apply A 1 2
  have G20 : gramN A 2 0 = u ⬝ᵥ w := by rw [gramN_apply, dotProduct_comm]
  have G21 : gramN A 2 1 = v ⬝ᵥ w := by rw [gramN_apply, dotProduct_comm]
  have G22 : gramN A 2 2 = w ⬝ᵥ w := gramN_apply A 2 2
  rcases (dot_self_nonneg u).eq_or_lt with hp | hp
  · -- the first line is empty: the twin of the other two sits in the plane of the last two coordinates
    have hu0 : u = 0 := dot_self_eq_zero hp.symm
    obtain ⟨x, y, z, h1, h2, h3⟩ := chol2 (dot_self_nonneg v) (dot_self_nonneg w) (cauchy_schwarz v w)
    refine ⟨!![0, 0, 0; x, 0, 0; y, z, 0], ?_⟩
    ext i j
    fin_cases i <;> fin_cases j <;>
      simp [Matrix.mul_apply, Fin.sum_univ_three, G00, G01, G02, G10, G11, G12, G20, G21, G22, hu0] <;>
      linarith
  · -- the first line is present: one square root, then the two-line twin of the Schur complement
    set p := u ⬝ᵥ u
    set a := u ⬝ᵥ v
    set b := u ⬝ᵥ w
    set q := v ⬝ᵥ v
    set r := w ⬝ᵥ w
    set c := v ⬝ᵥ w
    have hq' : 0 ≤ q - a ^ 2 / p := by
      rw [sub_nonneg, div_le_iff₀ hp]; nlinarith [cauchy_schwarz u v, dotProduct_comm u v]
    have hr' : 0 ≤ r - b ^ 2 / p := by
      rw [sub_nonneg, div_le_iff₀ hp]; nlinarith [cauchy_schwarz u w, dotProduct_comm u w]
    have hd' : (c - a * b / p) ^ 2 ≤ (q - a ^ 2 / p) * (r - b ^ 2 / p) := by
      have cs := cauchy_schwarz (p • v - a • u) (p • w - b • u)
      have e1 : (p • v - a • u) ⬝ᵥ (p • w - b • u) = p * (p * c - a * b) := by
        simp only [sub_dotProduct, dotProduct_sub, smul_dotProduct, dotProduct_smul, smul_eq_mul]
        rw [dotProduct_comm v u]; ring
      have e2 : (p • v - a • u) ⬝ᵥ (p • v - a • u) = p * (p * q - a ^ 2) := by
        simp only [sub_dotProduct, dotProduct_sub, smul_dotProduct, dotProduct_smul, smul_eq_mul]
        rw [dotProduct_comm v u]; ring
      have e3 : (p • w - b • u) ⬝ᵥ (p • w - b • u) = p * (p * r - b ^ 2) := by
        simp only [sub_dotProduct, dotProduct_sub, smul_dotProduct, dotProduct_smul, smul_eq_mul]
        rw [dotProduct_comm w u]; ring
      rw [e1, e2, e3] at cs
      have hp2 : 0 < p ^ 2 := by positivity
      have key : (p * c - a * b) ^ 2 ≤ (p * q - a ^ 2) * (p * r - b ^ 2) := by
        have : p ^ 2 * (p * c - a * b) ^ 2 ≤ p ^ 2 * ((p * q - a ^ 2) * (p * r - b ^ 2)) := by
          nlinarith [cs]
        exact le_of_mul_le_mul_left this hp2
      have ha : c - a * b / p = (p * c - a * b) / p := by field_simp; ring
      have hb : q - a ^ 2 / p = (p * q - a ^ 2) / p := by field_simp; ring
      have hc : r - b ^ 2 / p = (p * r - b ^ 2) / p := by field_simp; ring
      rw [ha, hb, hc, div_pow, div_mul_div_comm, ← sq]
      exact div_le_div_of_nonneg_right key (by positivity)
    obtain ⟨x, y, z, h1, h2, h3⟩ := chol2 hq' hr' hd'
    have hs : 0 < Real.sqrt p := Real.sqrt_pos.mpr hp
    have hss : Real.sqrt p * Real.sqrt p = p := Real.mul_self_sqrt hp.le
    have hs0 : Real.sqrt p ≠ 0 := hs.ne'
    refine ⟨!![Real.sqrt p, 0, 0; a / Real.sqrt p, x, 0; b / Real.sqrt p, y, z], ?_⟩
    have k1 : a / Real.sqrt p * (a / Real.sqrt p) = a ^ 2 / p := by
      rw [div_mul_div_comm, hss]; ring
    have k2 : a / Real.sqrt p * (b / Real.sqrt p) = a * b / p := by
      rw [div_mul_div_comm, hss]
    have k3 : b / Real.sqrt p * (b / Real.sqrt p) = b ^ 2 / p := by
      rw [div_mul_div_comm, hss]; ring
    have k4 : Real.sqrt p * (a / Real.sqrt p) = a := by field_simp
    have k5 : Real.sqrt p * (b / Real.sqrt p) = b := by field_simp
    have k6 : a / Real.sqrt p * Real.sqrt p = a := by field_simp
    have k7 : b / Real.sqrt p * Real.sqrt p = b := by field_simp
    ext i j
    fin_cases i <;> fin_cases j <;>
      simp [Matrix.mul_apply, Fin.sum_univ_three, G00, G01, G02, G10, G11, G12, G20, G21, G22,
        hss, k1, k2, k3, k4, k5, k6, k7] <;>
      linarith

/-- The verdict is never negative, at any length. -/
theorem gramN_det_nonneg {N : ℕ} (A : Matrix (Fin 3) (Fin N) ℝ) : 0 ≤ (gramN A).det := by
  obtain ⟨B, hB⟩ := three_dim_twin A
  rw [← hB, Matrix.det_mul, Matrix.det_transpose]
  exact mul_self_nonneg _

/-- The pure quaternion carried by a row of three coordinates. -/
def pureOf (v : Fin 3 → ℝ) : ℍ[ℝ] := ⟨0, v 0, v 1, v 2⟩

lemma frame_pureOf (B : Matrix (Fin 3) (Fin 3) ℝ) :
    Furqan.frame (pureOf (B 0)) (pureOf (B 1)) (pureOf (B 2)) = B := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [Furqan.frame, Furqan.vec, pureOf]

/-- THE VERDICT IDENTITY AT ANY LENGTH. Any three evidence rows read as three pure quaternions whose Gram matrix
is the Gram matrix of the rows, and the scalar part λ of their composed triad satisfies λ² = det R. -/
theorem verdict_identity_any_length {N : ℕ} (A : Matrix (Fin 3) (Fin N) ℝ) :
    ∃ a b c : ℍ[ℝ], a.re = 0 ∧ b.re = 0 ∧ c.re = 0 ∧
      Furqan.gram a b c = gramN A ∧ (Furqan.lam a b c) ^ 2 = (gramN A).det := by
  obtain ⟨B, hB⟩ := three_dim_twin A
  refine ⟨pureOf (B 0), pureOf (B 1), pureOf (B 2), rfl, rfl, rfl, ?_, ?_⟩
  · rw [Furqan.gram, frame_pureOf, hB]
  · rw [Furqan.lock_identity _ _ _ rfl rfl rfl, Furqan.gram, frame_pureOf, hB]

/-- COLLAPSE AT ANY LENGTH. The verdict is zero exactly when the evidence rows are linearly dependent. -/
theorem gramN_det_eq_zero_iff {N : ℕ} (A : Matrix (Fin 3) (Fin N) ℝ) :
    (gramN A).det = 0 ↔ ∃ v : Fin 3 → ℝ, v ≠ 0 ∧ v ᵥ* A = 0 := by
  rw [← Matrix.exists_vecMul_eq_zero_iff]
  constructor
  · rintro ⟨v, hv, h⟩
    refine ⟨v, hv, ?_⟩
    have hz : dotProduct (v ᵥ* A) (v ᵥ* A) = 0 := by
      have h1 : v ᵥ* A ᵥ* Aᵀ = 0 := by rw [Matrix.vecMul_vecMul]; exact h
      have h2 : dotProduct (v ᵥ* A ᵥ* Aᵀ) v = 0 := by rw [h1]; simp
      rw [Matrix.vecMul_transpose, dotProduct_comm, Matrix.dotProduct_mulVec] at h2
      exact h2
    exact dot_self_eq_zero hz
  · rintro ⟨v, hv, h⟩
    exact ⟨v, hv, by rw [gramN, ← Matrix.vecMul_vecMul, h, Matrix.zero_vecMul]⟩

/-- The strengths factor out: scaling the lines by s multiplies the verdict by the product of the squared
strengths, so the verdict on the unit lines is the verdict on the structure. -/
theorem strength_factorization {N : ℕ} (U : Matrix (Fin 3) (Fin N) ℝ) (s : Fin 3 → ℝ) :
    (gramN (Matrix.diagonal s * U)).det = (s 0 ^ 2 * s 1 ^ 2 * s 2 ^ 2) * (gramN U).det := by
  have h : gramN (Matrix.diagonal s * U) = Matrix.diagonal s * gramN U * Matrix.diagonal s := by
    simp only [gramN, Matrix.transpose_mul, Matrix.diagonal_transpose, Matrix.mul_assoc]
  rw [h, Matrix.det_mul, Matrix.det_mul, Matrix.det_diagonal, Fin.prod_univ_three]
  ring

/-- Frame invariance at any length: an orthogonal change of the observation frame leaves the Gram matrix, and
so the verdict, identical. -/
theorem observation_frame_invariant {N : ℕ} (A : Matrix (Fin 3) (Fin N) ℝ) (Q : Matrix (Fin N) (Fin N) ℝ)
    (hQ : Q * Qᵀ = 1) : gramN (A * Q) = gramN A := by
  simp only [gramN, Matrix.transpose_mul, Matrix.mul_assoc]
  rw [← Matrix.mul_assoc Q, hQ, Matrix.one_mul]

/-- Relabeling invariance: renaming the three lines leaves the verdict unchanged. -/
theorem relabel_invariant {N : ℕ} (A : Matrix (Fin 3) (Fin N) ℝ) (σ : Perm (Fin 3)) :
    (gramN (A.submatrix σ id)).det = (gramN A).det := by
  have h : gramN (A.submatrix σ id) = (gramN A).submatrix σ σ := by
    ext i j
    simp [gramN, Matrix.mul_apply]
  rw [h, Matrix.det_submatrix_equiv_self]

/-! ## B · The discriminator: the posterior rises, the verdict dies -/

/-- Posterior odds after k streams: each stream multiplies the odds by its likelihood ratio. -/
def odds (o₀ : ℝ) (L : ℕ → ℝ) : ℕ → ℝ
  | 0 => o₀
  | k + 1 => odds o₀ L k * L k

lemma odds_pos {o₀ : ℝ} (ho : 0 < o₀) {L : ℕ → ℝ} (hL : ∀ k, 1 < L k) : ∀ k, 0 < odds o₀ L k
  | 0 => ho
  | k + 1 => mul_pos (odds_pos ho hL k) (by linarith [hL k])

/-- Conditionalization rises with every stream whose likelihood ratio exceeds one. -/
theorem odds_strictly_rise {o₀ : ℝ} (ho : 0 < o₀) {L : ℕ → ℝ} (hL : ∀ k, 1 < L k) :
    StrictMono (odds o₀ L) := by
  apply strictMono_nat_of_lt_succ
  intro k
  show odds o₀ L k < odds o₀ L k * L k
  have := odds_pos ho hL k
  nlinarith [hL k]

/-- The posterior probability rises with the odds. -/
theorem posterior_strictly_rises {o₀ : ℝ} (ho : 0 < o₀) {L : ℕ → ℝ} (hL : ∀ k, 1 < L k) :
    StrictMono (fun k => odds o₀ L k / (1 + odds o₀ L k)) := by
  intro i j hij
  have hi := odds_pos ho hL i
  have hj := odds_pos ho hL j
  have h := odds_strictly_rise ho hL hij
  show odds o₀ L i / (1 + odds o₀ L i) < odds o₀ L j / (1 + odds o₀ L j)
  rw [div_lt_div_iff₀ (by linarith) (by linarith)]
  nlinarith

/-- The echo: one witness heard k times, the same likelihood ratio each time, still raises the posterior with
every hearing. The calculus has no register for the difference between three witnesses and one echoed. -/
theorem echo_raises_posterior {o₀ Λ : ℝ} (ho : 0 < o₀) (hΛ : 1 < Λ) :
    StrictMono (fun k => odds o₀ (fun _ => Λ) k / (1 + odds o₀ (fun _ => Λ) k)) :=
  posterior_strictly_rises ho (fun _ => hΛ)

/-- No positively weighted aggregate of positive inputs vanishes, collinear inputs included. -/
theorem positive_aggregate_never_vanishes {n : ℕ} (w x : Fin n → ℝ) (hw : ∀ i, 0 ≤ w i)
    (hsum : ∑ i, w i = 1) (hx : ∀ i, 0 < x i) : 0 < ∑ i, w i * x i := by
  obtain ⟨i, hi⟩ : ∃ i, 0 < w i := by
    by_contra h
    push_neg at h
    have : ∑ i, w i ≤ 0 := Finset.sum_nonpos (fun i _ => h i)
    linarith
  exact Finset.sum_pos' (fun j _ => mul_nonneg (hw j) (hx j).le)
    ⟨i, Finset.mem_univ _, mul_pos hi (hx i)⟩

/-- Three independent witnesses: three orthogonal unit lines. -/
def witnesses : Matrix (Fin 3) (Fin 3) ℝ := 1

/-- One witness heard three times: one unit line, echoed. -/
def echo : Matrix (Fin 3) (Fin 3) ℝ := Matrix.of fun _ => (1 : Matrix (Fin 3) (Fin 3) ℝ) 0

lemma witnesses_det : (gramN witnesses).det = 1 := by
  simp [gramN, witnesses]

lemma echo_det : (gramN echo).det = 0 := by
  have h : echo.det = 0 := Matrix.det_zero_of_row_eq (i := 0) (j := 1) (by decide) (by rfl)
  rw [gramN, Matrix.det_mul, h, zero_mul]

/-- MARGINAL BLINDNESS. Each line's evidence is read as a stream of exchangeable observations, so its report is any
statistic invariant under reordering the observations: a likelihood, a mean, a severity, a count. Whatever each
line reports and however the reports are combined, three independent witnesses and one witness echoed three
times return the same value, while the verdict reads 1 on the first and 0 on the second. No verdict built from the
lines one at a time certifies the structure between them. -/
theorem marginal_blindness {α β : Type} (s : (Fin 3 → ℝ) → α)
    (hs : ∀ (v : Fin 3 → ℝ) (σ : Perm (Fin 3)), s (v ∘ σ) = s v) (g : α → α → α → β) :
    g (s (witnesses 0)) (s (witnesses 1)) (s (witnesses 2)) = g (s (echo 0)) (s (echo 1)) (s (echo 2)) ∧
    (gramN witnesses).det = 1 ∧ (gramN echo).det = 0 := by
  have h1 : witnesses 1 = witnesses 0 ∘ Equiv.swap 0 1 := by
    funext j
    fin_cases j <;> simp [witnesses, Matrix.one_apply, Equiv.swap_apply_def]
  have h2 : witnesses 2 = witnesses 0 ∘ Equiv.swap 0 2 := by
    funext j
    fin_cases j <;> simp [witnesses, Matrix.one_apply, Equiv.swap_apply_def]
  refine ⟨?_, witnesses_det, echo_det⟩
  rw [h1, h2, hs, hs]
  rfl

/-! ## D · The dissolution theorem -/

/-- The residue: each line with its component in the measured factor block removed. The factor block has
orthonormal rows, F Fᵀ = 1. -/
def residue {N m : ℕ} (A : Matrix (Fin 3) (Fin N) ℝ) (F : Matrix (Fin m) (Fin N) ℝ) : Matrix (Fin 3) (Fin N) ℝ :=
  A - A * Fᵀ * F

/-- The residue carries nothing of the factor. -/
theorem residue_clears_factor {N m : ℕ} (A : Matrix (Fin 3) (Fin N) ℝ) (F : Matrix (Fin m) (Fin N) ℝ)
    (hF : F * Fᵀ = 1) : residue A F * Fᵀ = 0 := by
  rw [residue, Matrix.sub_mul, Matrix.mul_assoc (A * Fᵀ), hF, Matrix.mul_one, sub_self]

/-- The residue keeps everything that is off the factor. -/
theorem residue_keeps_the_rest {N m : ℕ} (A : Matrix (Fin 3) (Fin N) ℝ) (F : Matrix (Fin m) (Fin N) ℝ)
    (h : A * Fᵀ = 0) : residue A F = A := by
  rw [residue, h, Matrix.zero_mul, sub_zero]

/-- THE DISSOLUTION THEOREM. Lines lying in the span of a measured factor leave no residue, and the verdict on the
residue is zero, whatever the strengths of the lines and whatever their agreement before the factor was removed. -/
theorem dissolution {N m : ℕ} (C : Matrix (Fin 3) (Fin m) ℝ) (F : Matrix (Fin m) (Fin N) ℝ)
    (hF : F * Fᵀ = 1) : residue (C * F) F = 0 ∧ (gramN (residue (C * F) F)).det = 0 := by
  have h0 : residue (C * F) F = 0 := by
    rw [residue, Matrix.mul_assoc C F Fᵀ, hF, Matrix.mul_one, sub_self]
  refine ⟨h0, ?_⟩
  rw [h0]
  simp [gramN]

/-! ## X · Fresh cases, computed exactly -/

/-- Fresh case one, the echo: one source reported by three streams, at likelihood ratio 3 each and even prior
odds. The odds climb 1, 3, 9, 27 while the rows (2,1,0,0), (4,2,0,0), (6,3,0,0) give a verdict of 0. -/
def echoRows : Matrix (Fin 3) (Fin 4) ℝ := !![2, 1, 0, 0; 4, 2, 0, 0; 6, 3, 0, 0]

theorem fresh_echo :
    odds 1 (fun _ => 3) 1 = 3 ∧ odds 1 (fun _ => 3) 2 = 9 ∧ odds 1 (fun _ => 3) 3 = 27 ∧
    (gramN echoRows).det = 0 := by
  refine ⟨by norm_num [odds], by norm_num [odds], by norm_num [odds], ?_⟩
  rw [Matrix.det_fin_three]
  simp [gramN_apply, echoRows, dotProduct, Fin.sum_univ_four]
  norm_num

/-- Fresh case two, three genuine lines that overlap pairwise: (1,1,0,0), (0,1,1,0), (0,0,1,1). The verdict is 4. -/
def genuineRows : Matrix (Fin 3) (Fin 4) ℝ := !![1, 1, 0, 0; 0, 1, 1, 0; 0, 0, 1, 1]

theorem fresh_genuine : (gramN genuineRows).det = 4 := by
  rw [Matrix.det_fin_three]
  simp [gramN_apply, genuineRows, dotProduct, Fin.sum_univ_four]
  norm_num

/-- Fresh case three, convergence on a measured foreground: three lines that agree convincingly, verdict 4 before
the factor is removed, and every one of them carried by the foreground. The dissolution leaves no residue. -/
def foreground : Matrix (Fin 3) (Fin 4) ℝ := !![1, 0, 0, 0; 0, 1, 0, 0; 0, 0, 1, 0]
def foregroundMix : Matrix (Fin 3) (Fin 3) ℝ := !![1, 1, 0; 0, 1, 1; 1, 0, 1]

lemma foreground_orthonormal : foreground * foregroundᵀ = 1 := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [foreground, Matrix.mul_apply, Fin.sum_univ_four]

theorem fresh_foreground :
    (gramN (foregroundMix * foreground)).det = 4 ∧ residue (foregroundMix * foreground) foreground = 0 ∧
    (gramN (residue (foregroundMix * foreground) foreground)).det = 0 := by
  obtain ⟨h0, h1⟩ := dissolution foregroundMix foreground foreground_orthonormal
  refine ⟨?_, h0, h1⟩
  have hg : gramN (foregroundMix * foreground) = foregroundMix * foregroundMixᵀ := by
    rw [gramN, Matrix.transpose_mul, Matrix.mul_assoc, ← Matrix.mul_assoc foreground,
      foreground_orthonormal, Matrix.one_mul]
  rw [hg, Matrix.det_mul, Matrix.det_transpose]
  simp [foregroundMix, Matrix.det_fin_three]
  norm_num

/-! ## T · Twelve, forced by a group -/

/-- The twelve directed conditions: ordered pairs of distinct roles among the four vertices. -/
abbrev Cond := {p : Fin 4 × Fin 4 // p.1 ≠ p.2}

/-- There are twelve conditions. -/
theorem cond_card : Fintype.card Cond = 12 := by decide

/-- The rotation group of the tetrahedron, the alternating group on four letters, has order twelve. -/
theorem rotation_group_card : Fintype.card (alternatingGroup (Fin 4)) = 12 := by decide

/-- An even permutation of the four vertices that fixes two of them fixes all four: the rotation group acts freely
on the conditions. Decided by the kernel over all twenty-four permutations. -/
theorem even_fixing_two_is_identity : ∀ σ : Perm (Fin 4), ∀ a b : Fin 4, a ≠ b → σ a = a → σ b = b →
    Perm.sign σ = 1 → σ = 1 := by
  decide

/-- The rotation group reaches every condition from every condition: the action is transitive. -/
theorem twelve_transitive : ∀ p q : Cond,
    ∃ σ : Perm (Fin 4), Perm.sign σ = 1 ∧ σ p.1.1 = q.1.1 ∧ σ p.1.2 = q.1.2 := by
  decide

/-- THE TWELVE ARE A TORSOR. For any two conditions exactly one rotation of the tetrahedron, an even permutation
of its four vertices, carries the first to the second. The twelve conditions are one orbit with no distinguished
member and no room for a thirteenth. -/
theorem twelve_is_a_torsor (p q : Cond) :
    ∃! σ : Perm (Fin 4), Perm.sign σ = 1 ∧ σ p.1.1 = q.1.1 ∧ σ p.1.2 = q.1.2 := by
  obtain ⟨σ, hs, h1, h2⟩ := twelve_transitive p q
  refine ⟨σ, ⟨hs, h1, h2⟩, ?_⟩
  rintro τ ⟨ht, t1, t2⟩
  have key : σ⁻¹ * τ = 1 :=
    even_fixing_two_is_identity (σ⁻¹ * τ) p.1.1 p.1.2 p.2
      (by rw [Perm.mul_apply, t1, ← h1, Perm.inv_apply_self])
      (by rw [Perm.mul_apply, t2, ← h2, Perm.inv_apply_self])
      (by rw [Perm.sign_mul, Perm.sign_inv, hs, ht, mul_one])
  calc τ = σ * (σ⁻¹ * τ) := by rw [← mul_assoc, mul_inv_cancel, one_mul]
    _ = σ := by rw [key, mul_one]

/-- The rotations are exactly the alternating group. -/
theorem rotation_iff_even (σ : Perm (Fin 4)) : σ ∈ alternatingGroup (Fin 4) ↔ Perm.sign σ = 1 :=
  Equiv.Perm.mem_alternatingGroup

/-- Two anticommuting axes beget a third. The product of two anticommuting square roots of −1 is again a square root
  of −1 and anticommutes with both, so an algebra that composes more than one line carries at least three axes; with
  the wall (`Furqan.no_four_imaginary_axes`) it carries exactly three. Any ring, no other hypothesis. -/
theorem two_axes_beget_a_third {R : Type*} [Ring R] (i j : R) (hi : i * i = -1) (hj : j * j = -1)
    (hij : i * j = -(j * i)) :
    (i * j) * (i * j) = -1 ∧ i * (i * j) = -((i * j) * i) ∧ j * (i * j) = -((i * j) * j) := by
  have hji : j * i = -(i * j) := by rw [hij, neg_neg]
  refine ⟨?_, ?_, ?_⟩
  · calc (i * j) * (i * j) = i * (j * i) * j := by simp only [mul_assoc]
      _ = -((i * i) * (j * j)) := by rw [hji]; simp only [mul_neg, neg_mul, mul_assoc]
      _ = -1 := by rw [hi, hj]; simp
  · calc i * (i * j) = (i * i) * j := by rw [mul_assoc]
      _ = -j := by rw [hi]; simp
      _ = -((i * j) * i) := by
          rw [mul_assoc, hji]; simp only [mul_neg, ← mul_assoc, hi]; simp
  · calc j * (i * j) = (j * i) * j := by rw [mul_assoc]
      _ = i := by rw [hji]; simp only [neg_mul, mul_assoc, hj]; simp
      _ = -((i * j) * j) := by rw [mul_assoc, hj]; simp

end Completion


/-! # PART C · THE CAPSTONE AND THE PINS -/

namespace Completion

open Matrix Equiv

/-- THE TRISDUCTIVE COMPLETION, SEALED. Nothing before the colon. Nine faces in one statement:
  (1) the verdict identity at any length; (2) never negative, zero exactly on dependence; (3) the bound, the ceiling
  at orthogonality, the Hamilton landing; (4) rotation invariance and orientation carried by λ alone; (5) the wall;
  (6) twelve, as screens and as a torsor of the rotation group; (7) the discriminator: the echo raises the posterior
  while the verdict dies, marginal blindness, no positive aggregate vanishes; (8) the dissolution; (9) the root. -/
theorem trisductive_completion_sealed :
    (∀ (N : ℕ) (A : Matrix (Fin 3) (Fin N) ℝ), ∃ a b c : ℍ[ℝ], a.re = 0 ∧ b.re = 0 ∧ c.re = 0 ∧
        Furqan.gram a b c = gramN A ∧ (Furqan.lam a b c) ^ 2 = (gramN A).det) ∧
    (∀ (N : ℕ) (A : Matrix (Fin 3) (Fin N) ℝ), 0 ≤ (gramN A).det ∧
        ((gramN A).det = 0 ↔ ∃ v : Fin 3 → ℝ, v ≠ 0 ∧ v ᵥ* A = 0)) ∧
    (∀ a b c : ℍ[ℝ], a.re = 0 → b.re = 0 → c.re = 0 → Furqan.nsq a = 1 → Furqan.nsq b = 1 →
        Furqan.nsq c = 1 → 0 ≤ (Furqan.gram a b c).det ∧ (Furqan.gram a b c).det ≤ 1) ∧
    (∀ a b c : ℍ[ℝ], Furqan.nsq a = 1 → Furqan.nsq b = 1 → Furqan.nsq c = 1 →
        ((Furqan.gram a b c).det = 1 ↔ Furqan.dot a b = 0 ∧ Furqan.dot a c = 0 ∧ Furqan.dot b c = 0)) ∧
    Furqan.qi * Furqan.qj * Furqan.qk = -1 ∧
    (∀ r a b c : ℍ[ℝ], r ≠ 0 →
        Furqan.lam (r * a * r⁻¹) (r * b * r⁻¹) (r * c * r⁻¹) = Furqan.lam a b c) ∧
    (∀ a b c : ℍ[ℝ], Furqan.gram (-a) (-b) (-c) = Furqan.gram a b c ∧
        Furqan.lam (-a) (-b) (-c) = -Furqan.lam a b c) ∧
    (∀ (R : Type) [Ring R] [NoZeroDivisors R], (2 : R) ≠ 0 →
        ¬ ∃ e : Fin 4 → R, (∀ i, e i * e i = -1) ∧ ∀ i j, i ≠ j → e i * e j = -(e j * e i)) ∧
    Fintype.card Cond = 12 ∧ Fintype.card (alternatingGroup (Fin 4)) = 12 ∧
    (∀ p q : Cond, ∃! σ : Perm (Fin 4), Perm.sign σ = 1 ∧ σ p.1.1 = q.1.1 ∧ σ p.1.2 = q.1.2) ∧
    Furqan.screens.length = 12 ∧ Fintype.card Furqan.Verdict = 3 ∧
    (∀ o₀ Λ : ℝ, 0 < o₀ → 1 < Λ →
        StrictMono (fun k => odds o₀ (fun _ => Λ) k / (1 + odds o₀ (fun _ => Λ) k))) ∧
    (gramN echo).det = 0 ∧ (gramN witnesses).det = 1 ∧
    (∀ (α β : Type) (s : (Fin 3 → ℝ) → α), (∀ (v : Fin 3 → ℝ) (σ : Perm (Fin 3)), s (v ∘ σ) = s v) →
        ∀ g : α → α → α → β,
          g (s (witnesses 0)) (s (witnesses 1)) (s (witnesses 2)) = g (s (echo 0)) (s (echo 1)) (s (echo 2))) ∧
    (∀ (n : ℕ) (w x : Fin n → ℝ), (∀ i, 0 ≤ w i) → ∑ i, w i = 1 → (∀ i, 0 < x i) →
        0 < ∑ i, w i * x i) ∧
    (∀ (N m : ℕ) (C : Matrix (Fin 3) (Fin m) ℝ) (F : Matrix (Fin m) (Fin N) ℝ), F * Fᵀ = 1 →
        residue (C * F) F = 0 ∧ (gramN (residue (C * F) F)).det = 0) ∧
    (∀ (R : Prop) (G : Furqan.Armed.SelfGrounding R), G.Act → R) :=
  ⟨fun _ A => verdict_identity_any_length A,
   fun _ A => ⟨gramN_det_nonneg A, gramN_det_eq_zero_iff A⟩,
   fun a b c ha hb hc ua ub uc => Furqan.lock_bounded a b c ha hb hc ua ub uc,
   fun a b c ua ub uc => Furqan.ceiling_iff_orthogonal a b c ua ub uc,
   Furqan.hamilton_landing,
   fun r a b c hr => Furqan.lock_frame_invariant r a b c hr,
   fun a b c => ⟨Furqan.negation_fixes_gram a b c, Furqan.negation_flips_lam a b c⟩,
   fun _ _ _ h2 he => by
     obtain ⟨e, hsq, hac⟩ := he
     exact Furqan.no_four_imaginary_axes h2 e hsq hac,
   cond_card, rotation_group_card, twelve_is_a_torsor,
   Furqan.screens_census.1, Furqan.three_states,
   fun _ _ ho hΛ => echo_raises_posterior ho hΛ,
   echo_det, witnesses_det,
   fun _ _ s hs g => (marginal_blindness s hs g).1,
   fun _ w x hw hs hx => positive_aggregate_never_vanishes w x hw hs hx,
   fun _ _ C F hF => dissolution C F hF,
   fun _ G d => Furqan.Armed.denial_reenacts_root G d⟩

end Completion

/-! ## The pins: every cone printed and pinned. A changed cone fails the build. -/

/-- info: 'Completion.trisductive_completion_sealed' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms Completion.trisductive_completion_sealed

/-- info: 'Completion.verdict_identity_any_length' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms Completion.verdict_identity_any_length

/-- info: 'Completion.three_dim_twin' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms Completion.three_dim_twin

/-- info: 'Completion.gramN_det_nonneg' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms Completion.gramN_det_nonneg

/-- info: 'Completion.gramN_det_eq_zero_iff' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms Completion.gramN_det_eq_zero_iff

/-- info: 'Completion.cauchy_schwarz' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms Completion.cauchy_schwarz

/-- info: 'Completion.strength_factorization' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms Completion.strength_factorization

/-- info: 'Completion.observation_frame_invariant' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms Completion.observation_frame_invariant

/-- info: 'Completion.relabel_invariant' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms Completion.relabel_invariant

/-- info: 'Completion.odds_strictly_rise' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms Completion.odds_strictly_rise

/-- info: 'Completion.posterior_strictly_rises' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms Completion.posterior_strictly_rises

/-- info: 'Completion.echo_raises_posterior' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms Completion.echo_raises_posterior

/-- info: 'Completion.positive_aggregate_never_vanishes' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms Completion.positive_aggregate_never_vanishes

/-- info: 'Completion.marginal_blindness' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms Completion.marginal_blindness

/-- info: 'Completion.residue_clears_factor' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms Completion.residue_clears_factor

/-- info: 'Completion.residue_keeps_the_rest' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms Completion.residue_keeps_the_rest

/-- info: 'Completion.dissolution' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms Completion.dissolution

/-- info: 'Completion.fresh_echo' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms Completion.fresh_echo

/-- info: 'Completion.fresh_genuine' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms Completion.fresh_genuine

/-- info: 'Completion.fresh_foreground' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms Completion.fresh_foreground

/-- info: 'Completion.cond_card' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms Completion.cond_card

/-- info: 'Completion.rotation_group_card' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms Completion.rotation_group_card

/-- info: 'Completion.even_fixing_two_is_identity' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms Completion.even_fixing_two_is_identity

/-- info: 'Completion.twelve_transitive' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms Completion.twelve_transitive

/-- info: 'Completion.twelve_is_a_torsor' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms Completion.twelve_is_a_torsor

/-- info: 'Completion.rotation_iff_even' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms Completion.rotation_iff_even

/-- info: 'Furqan.no_four_imaginary_axes' depends on axioms: [propext] -/
#guard_msgs in #print axioms Furqan.no_four_imaginary_axes

/-- info: 'Completion.two_axes_beget_a_third' depends on axioms: [propext] -/
#guard_msgs in #print axioms Completion.two_axes_beget_a_third

/-- info: 'Furqan.axis_count_is_three' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms Furqan.axis_count_is_three

/-- info: 'Furqan.lock_identity' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms Furqan.lock_identity

/-- info: 'Furqan.lock_bounded' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms Furqan.lock_bounded

/-- info: 'Furqan.ceiling_iff_orthogonal' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms Furqan.ceiling_iff_orthogonal

/-- info: 'Furqan.lock_frame_invariant' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms Furqan.lock_frame_invariant

/-- info: 'Furqan.no_gram_function_carries_sign' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms Furqan.no_gram_function_carries_sign

/-- info: 'Furqan.collapse_iff_dependent' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms Furqan.collapse_iff_dependent

/-- info: 'Furqan.screens_census' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms Furqan.screens_census

/-- info: 'Furqan.number_reads_last' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms Furqan.number_reads_last

/-- info: 'Furqan.screen_failure_ignores_number' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms Furqan.screen_failure_ignores_number

/-- info: 'Furqan.pipeline_unique' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms Furqan.pipeline_unique

/-- info: 'Furqan.Armed.denial_reenacts_root' does not depend on any axioms -/
#guard_msgs in #print axioms Furqan.Armed.denial_reenacts_root

