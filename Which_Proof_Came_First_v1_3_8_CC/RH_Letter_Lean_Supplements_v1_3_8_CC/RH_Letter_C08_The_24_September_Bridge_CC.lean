/-
RH_Letter_C08_The_24_September_Bridge_CC.lean
Standalone supplement to the RH record: RA_Bridge_RH_Mathlib.lean (git 10b596d, first pushed 24 September 2026,
21:56:58 UTC) and RA_SeatBridge_RH_Mathlib.lean (git eac88f7, 21:57:01 UTC).
Claim of the letter (§2 item 2, Exhibits B and F, ref. 40): on 24 September Mathlib's own RiemannHypothesis was
derived in Lean from declared premises, the bridge among them, with the bridge proved equivalent to the
hypothesis, on the three standard axioms; and the side premises are satisfiable, so the equivalence holds with
nothing left open.

Design and rules (read before editing):
  · Standalone: imports Mathlib only. The two namespaces are copied verbatim from the two commits (their
    header comments are summarized here, their code is unchanged). The last section is new: it discharges the
    side premises of register_bridge_iff_rh (an empty and a one-point substrate, K := True).
  · Non-negotiable: no `axiom`, no `sorry`, no `native_decide`. The #print axioms lines are the receipt.
  · Target: Lean 4.19.0, Mathlib v4.19.0.
-/
import Mathlib.NumberTheory.LSeries.RiemannZeta

/-! ### 10b596d, verbatim: Li's criterion carried as a hypothesis on coefficients Mathlib does not yet define -/
namespace RAChain

/-- A substrate: existents and their energies. -/
structure Substrate where
  U  : Type
  ΔE : U → ℝ

/-- The Root Axiom: to exist is to actuate, positive energy. -/
def RA (S : Substrate) : Prop := ∀ x : S.U, 0 < S.ΔE x

/-- Li's criterion for ζ, carried as a named hypothesis on the coefficients `lam`. -/
def LiCriterion (lam : ℕ → ℝ) : Prop := RiemannHypothesis ↔ ∀ n : ℕ, 1 ≤ n → 0 ≤ lam n

/-- The bridge for ζ: an existent for each index, and a reading from its positivity to the
    nonnegativity of the actual Li coefficient. -/
structure Bridge (S : Substrate) (lam : ℕ → ℝ) where
  φ    : ℕ → S.U
  read : ∀ n : ℕ, 1 ≤ n → 0 < S.ΔE (φ n) → 0 ≤ lam n

/-- THE CHAIN. RA, the bridge for ζ, and Li's criterion give Mathlib's Riemann Hypothesis. -/
theorem rh_of_ra_bridge (S : Substrate) (lam : ℕ → ℝ)
    (hRA : RA S) (B : Bridge S lam) (hLi : LiCriterion lam) : RiemannHypothesis :=
  hLi.mpr (fun n hn => B.read n hn (hRA (B.φ n)))

/-- THE PRICE, STATED. Given RA on a nonempty substrate and Li's criterion, a bridge for ζ exists
    exactly when the Riemann Hypothesis holds: the bridge carries the whole bit. -/
theorem bridge_iff_rh (S : Substrate) (lam : ℕ → ℝ) (hRA : RA S) (x₀ : S.U)
    (hLi : LiCriterion lam) : Nonempty (Bridge S lam) ↔ RiemannHypothesis :=
  ⟨fun ⟨B⟩ => rh_of_ra_bridge S lam hRA B hLi,
   fun h => ⟨⟨fun _ => x₀, fun n hn _ => hLi.mp h n hn⟩⟩⟩

end RAChain

/-! ### eac88f7, verbatim: the register bridge -/
namespace RASeatChain

/-- The i-part of the seat image φ(s). -/
noncomputable def seatI (s : ℂ) : ℝ := 2 * s.re - 1

/-- φ(s) is fixed by conjugation: the i-part equals its negation. -/
def OnSeat (s : ℂ) : Prop := -(seatI s) = seatI s

/-- THE SEAT BRIDGE (theorem): on the seat exactly on the critical line. -/
theorem onSeat_iff_line (s : ℂ) : OnSeat s ↔ s.re = 1 / 2 := by
  unfold OnSeat seatI
  constructor <;> intro h <;> linarith

/-- A nontrivial zero of ζ, in Mathlib's own terms. -/
def NontrivialZero (s : ℂ) : Prop :=
  riemannZeta s = 0 ∧ (¬ ∃ n : ℕ, s = -2 * (n + 1)) ∧ s ≠ 1

/-- Formal occupancy: every nontrivial zero sits on the seat. -/
def Occupancy : Prop := ∀ s : ℂ, NontrivialZero s → OnSeat s

structure Substrate where
  U  : Type
  ΔE : U → ℝ

def RA (S : Substrate) : Prop := ∀ x : S.U, 0 < S.ΔE x

/-- The register bridge: the kinetic seal K carried into the formal string as occupancy. -/
def RegisterBridge (K : Prop) : Prop := K → Occupancy

/-- THE COMPLETE CONDITIONAL PROOF, in Mathlib's statement of the hypothesis. -/
theorem rh_of_ra_seat (S : Substrate) (K : Prop)
    (hRA : RA S) (kinetic_of_RA : RA S → K) (hB : RegisterBridge K) : RiemannHypothesis :=
  fun s hz htriv hne => (onSeat_iff_line s).mp (hB (kinetic_of_RA hRA) s ⟨hz, htriv, hne⟩)

/-- Where the bit sits: once the kinetic seal holds, the register bridge is the hypothesis. -/
theorem register_bridge_iff_rh (S : Substrate) (K : Prop)
    (hRA : RA S) (kinetic_of_RA : RA S → K) : RegisterBridge K ↔ RiemannHypothesis :=
  ⟨fun hB => rh_of_ra_seat S K hRA kinetic_of_RA hB,
   fun h _ s ⟨hz, htriv, hne⟩ => (onSeat_iff_line s).mpr (h s hz htriv hne)⟩

end RASeatChain

/-! ### The side premises are satisfiable: the register bridge is the hypothesis, nothing left open -/
namespace RHLetterC08
open RASeatChain
def unitS : Substrate := ⟨Unit, fun _ => 1⟩
theorem ra_unit : RA unitS := fun _ => one_pos
def emptyS : Substrate := ⟨Empty, fun e => e.elim⟩
theorem ra_empty : RA emptyS := fun e => e.elim
theorem register_bridge_is_the_hypothesis : RegisterBridge True ↔ RiemannHypothesis :=
  register_bridge_iff_rh unitS True ra_unit (fun _ => trivial)
theorem register_bridge_is_the_hypothesis_on_the_empty_substrate : RegisterBridge True ↔ RiemannHypothesis :=
  register_bridge_iff_rh emptyS True ra_empty (fun _ => trivial)
end RHLetterC08

#print axioms RAChain.rh_of_ra_bridge
#print axioms RAChain.bridge_iff_rh
#print axioms RASeatChain.rh_of_ra_seat
#print axioms RASeatChain.register_bridge_iff_rh
#print axioms RHLetterC08.register_bridge_is_the_hypothesis
#print axioms RHLetterC08.register_bridge_is_the_hypothesis_on_the_empty_substrate
