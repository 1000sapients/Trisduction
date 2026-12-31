/-
  Hegel_Whole_Kernel.lean
  The kernel of "Hegel Is Wrong About the Whole. The Whole Is Not a Result."
  Core Lean 4.19.0. No import, no axiom, no proof left open.

  The state is Indictment I's: the imprint (L1), what stands and is carried; the impression
  (L2), what the real makes on the one who knows; the kinetics (L3), the act that binds the
  one to the other. That each axis is one bit is Indictment I's premise, carried here.
  A reading sends a state to what it registers; a thesis is a yes-or-no claim on a state;
  a reading holds a thesis when the thesis cannot differ between two states the reading
  registers alike. A reading determines when it tells every two states apart, and is
  constant when it registers every state alike.

  A course is a sequence of stages, each a reading. A course takes nothing from outside
  when each stage is read from the stage before it alone: "von Aussen nichts
  hereinnehmendem Gange" (Logic 1812, Introduction, p. XX). His beginning, pure being, is read,
  on the first of the two branches his p. 22 allows, as a constant stage: "reine
  Unbestimmtheit und Leere" (p. 22). Those readings are the paper's identifications; every
  law below is a theorem about the model.

  Carried from the kernel of the author's Epistemic Completion paper, where their namespace
  is Furqan.Armed: SelfGrounding and external_proof_adds_nothing, which need no import. Their
  statements and proofs are carried verbatim; here their namespace is HegelWhole.Armed.
-/
set_option autoImplicit false
namespace HegelWhole

abbrev State := Bool × Bool × Bool

/-- A reading holds a thesis: equal registration forces an equal verdict. -/
def Holds {α : Type} (r : State → α) (P : State → Bool) : Prop :=
  ∀ s t : State, r s = r t → P s = P t

/-- A reading determines: it tells every two states apart. -/
def Determines {α : Type} (r : State → α) : Prop :=
  ∀ s t : State, r s = r t → s = t

/-- A reading is constant: it registers every state alike. -/
def Constant {α : Type} (r : State → α) : Prop :=
  ∀ s t : State, r s = r t

/-- The readings of Reason Is the Gift: the whole, the imprint alone, none. -/
def three : State → State := fun s => s
def one : State → Bool := fun s => s.1
def none : State → Unit := fun _ => ()

/-! ## I · Carried from Reason Is the Gift (its Laws 1, 4, 9, 11, 17 and 20) -/

/-- Carried, Gift Law 1. A reading read through a further map holds nothing the first did not. -/
theorem deeper_adds_nothing {α β : Type} (r : State → α) (g : α → β) (P : State → Bool)
    (h : Holds (fun s => g (r s)) P) : Holds r P :=
  fun s t e => h s t (congrArg g e)

/-- Carried, Gift Law 4. The whole holds every thesis. -/
theorem three_holds_every_thesis (P : State → Bool) : Holds three P :=
  fun _ _ e => congrArg P e

/-- Carried, Gift Law 9. Under the imprint alone, distinct states read as one. -/
theorem monism_cannot_differentiate :
    ∃ s t : State, s ≠ t ∧ one s = one t :=
  ⟨(true, false, false), (true, true, true), (fun h => by cases h), rfl⟩

/-- Carried, Gift Law 11. The empty reading holds a thesis exactly when the thesis says the
    same of every state. -/
theorem emptiness_holds_only_the_trivial (P : State → Bool) :
    Holds none P ↔ ∀ s t : State, P s = P t :=
  ⟨fun h s t => h s t rfl, fun h s t _ => h s t⟩

/-- Carried, Gift Law 17. A reading the state can be recovered from tells every two states
    apart. -/
theorem recovery_needs_the_whole {α : Type} (r : State → α)
    (h : ∃ g : α → State, ∀ s, g (r s) = s) : ∀ s t, r s = r t → s = t :=
  match h with
  | ⟨g, hg⟩ => fun s t e => (hg s).symm.trans ((congrArg g e).trans (hg t))

/-- Carried, Gift Law 20. The whole tells states apart. -/
theorem it_is_not_nothing : three (true, true, true) ≠ three (false, false, false) :=
  fun h => by cases h

/-! ## II · The night and the empty beginning -/

/-- Law 1. A constant reading holds a thesis exactly when the thesis says the same of every
    state: the night in which all cows are black holds nothing that distinguishes. -/
theorem the_night_holds_nothing {α : Type} (r : State → α) (hc : Constant r)
    (P : State → Bool) : Holds r P ↔ ∀ s t : State, P s = P t :=
  ⟨fun h s t => h s t (hc s t), fun h s t _ => h s t⟩

/-- Law 2. A constant reading determines nothing. -/
theorem a_constant_determines_nothing {α : Type} (r : State → α) (hc : Constant r) :
    ¬ Determines r :=
  fun hd => nomatch hd (true, true, true) (false, false, false) (hc _ _)

/-- Law 3. Whatever is read from a constant beginning alone is constant. -/
theorem nothing_comes_of_the_empty_beginning {α β : Type} (r : State → α) (hc : Constant r)
    (f : α → β) : Constant (fun s => f (r s)) :=
  fun s t => congrArg f (hc s t)

/-! ## III · A course that takes nothing from outside -/

/-- Law 4. A course whose every stage is read from the stage before it alone, begun from a
    constant stage, is constant at every stage. -/
theorem a_course_from_nothing_stays_nothing {α : Type}
    (R : Nat → State → α) (F : Nat → α → α)
    (h0 : Constant (R 0)) (hstep : ∀ n s, R (n+1) s = F n (R n s)) :
    ∀ n, Constant (R n) := by
  intro n
  induction n with
  | zero => exact h0
  | succ k ih => intro s t; rw [hstep, hstep, ih s t]

/-- Law 5. So no stage of it determines. -/
theorem no_stage_of_it_determines {α : Type}
    (R : Nat → State → α) (F : Nat → α → α)
    (h0 : Constant (R 0)) (hstep : ∀ n s, R (n+1) s = F n (R n s)) :
    ∀ n, ¬ Determines (R n) :=
  fun n => a_constant_determines_nothing (R n)
    (a_course_from_nothing_stays_nothing R F h0 hstep n)

/-- Law 6. The end was in the beginning: in a course that takes nothing from outside, every
    thesis a later stage holds, the first stage held; so if some stage determines, the first
    stage determined already. -/
theorem the_end_was_in_the_beginning {α : Type}
    (R : Nat → State → α) (F : Nat → α → α)
    (hstep : ∀ n s, R (n+1) s = F n (R n s)) :
    (∀ (n : Nat) (P : State → Bool), Holds (R n) P → Holds (R 0) P) ∧
    (∀ N : Nat, Determines (R N) → Determines (R 0)) := by
  have carry : ∀ n s t, R 0 s = R 0 t → R n s = R n t := by
    intro n
    induction n with
    | zero => intro s t e; exact e
    | succ k ih => intro s t e; rw [hstep, hstep, ih s t e]
  exact ⟨fun n _ h s t e => h s t (carry n s t e),
         fun N hN s t e => hN s t (carry N s t e)⟩

/-- Law 7. A course that may read the state at each step, begun from a constant stage: if every
    step before the N-th reads only the stage before it, the N-th stage is constant; so if the
    N-th stage determines, not every step before it read only the stage before it. And such a
    course exists: its first stage is constant, its step reads the state, and its second
    stage determines. -/
theorem a_course_that_reaches_the_whole_took_from_outside {α : Type}
    (R : Nat → State → α) (F : Nat → α → State → α)
    (h0 : Constant (R 0)) (hstep : ∀ n s, R (n+1) s = F n (R n s) s) (N : Nat) :
    ((∀ n, n < N → ∃ G : α → α, ∀ s, F n (R n s) s = G (R n s)) → Constant (R N)) ∧
    (Determines (R N) → ¬ ∀ n, n < N → ∃ G : α → α, ∀ s, F n (R n s) s = G (R n s)) ∧
    (∃ (R' : Nat → State → State) (F' : Nat → State → State → State),
      Constant (R' 0) ∧ (∀ n s, R' (n+1) s = F' n (R' n s) s) ∧ Determines (R' 1)) := by
  have upto : (∀ n, n < N → ∃ G : α → α, ∀ s, F n (R n s) s = G (R n s)) →
      ∀ n, n ≤ N → Constant (R n) := by
    intro hall n
    induction n with
    | zero => intro _; exact h0
    | succ k ih =>
      intro hk s t
      have hlt : k < N := Nat.lt_of_succ_le hk
      have ihk : Constant (R k) := ih (Nat.le_of_succ_le hk)
      match hall k hlt with
      | ⟨G, hG⟩ => rw [hstep, hstep, hG, hG, ihk s t]
  exact ⟨fun hall => upto hall N (Nat.le_refl N),
         fun hd hall => a_constant_determines_nothing (R N) (upto hall N (Nat.le_refl N)) hd,
         ⟨fun n s => match n with
            | 0 => (false, false, false)
            | _ + 1 => s,
          fun _ _ s => s, fun _ _ => rfl, fun _ _ => rfl, fun _ _ e => e⟩⟩

/-- Law 15. A course that may read the state at each step, from any first stage: if every step
    before the N-th reads only the stage before it, every thesis the N-th stage holds the first
    stage held, and if the N-th stage determines, the first stage determined. -/
theorem a_course_that_takes_nothing_in_carries_only_its_first {α : Type}
    (R : Nat → State → α) (F : Nat → α → State → α)
    (hstep : ∀ n s, R (n+1) s = F n (R n s) s) (N : Nat)
    (hall : ∀ n, n < N → ∃ G : α → α, ∀ s, F n (R n s) s = G (R n s)) :
    (∀ P : State → Bool, Holds (R N) P → Holds (R 0) P) ∧
    (Determines (R N) → Determines (R 0)) := by
  have carry : ∀ n, n ≤ N → ∀ s t, R 0 s = R 0 t → R n s = R n t := by
    intro n
    induction n with
    | zero => intro _ s t e; exact e
    | succ k ih =>
      intro hk s t e
      have hlt : k < N := Nat.lt_of_succ_le hk
      match hall k hlt with
      | ⟨G, hG⟩ => rw [hstep, hstep, hG, hG, ih (Nat.le_of_succ_le hk) s t e]
  exact ⟨fun P h s t e => h s t (carry N (Nat.le_refl N) s t e),
         fun hN s t e => hN s t (carry N (Nat.le_refl N) s t e)⟩

/-- Law 8. The circle cannot close on the whole: a constant first stage, a first that is also
    the last, and a last that determines cannot all stand. -/
theorem the_circle_cannot_close_on_the_whole {α : Type} (R0 Rlast : State → α)
    (empty_beginning : Constant R0) (first_is_last : R0 = Rlast)
    (last_is_whole : Determines Rlast) : False := by
  subst first_is_last
  exact a_constant_determines_nothing R0 empty_beginning last_is_whole

/-! ## IV · What the whole is -/

/-- Law 9. A reading that determines holds every thesis and registers two states alike exactly
    when they are one: it is the whole under another name. -/
theorem whatever_determines_is_the_given_whole {α : Type} (r : State → α)
    (h : Determines r) :
    (∀ P : State → Bool, Holds r P) ∧ ∀ s t : State, r s = r t ↔ three s = three t :=
  ⟨fun P s t e => congrArg P (h s t e), fun s t => ⟨fun e => h s t e, fun e => by
    have e' : s = t := e
    rw [e']⟩⟩

/-- Law 10. The whole is given at the start: it determines and holds every thesis, with no
    course; and a course that takes nothing from outside and determines at some stage held
    every thesis at its first stage. -/
theorem the_whole_is_given_at_the_start :
    (Determines three ∧ ∀ P : State → Bool, Holds three P) ∧
    (∀ {α : Type} (R : Nat → State → α) (F : Nat → α → α),
      (∀ n s, R (n+1) s = F n (R n s)) →
      ∀ N, Determines (R N) → ∀ P : State → Bool, Holds (R 0) P) :=
  ⟨⟨fun _ _ e => e, three_holds_every_thesis⟩,
   fun R F hs N hN => (whatever_determines_is_the_given_whole (R 0)
     ((the_end_was_in_the_beginning R F hs).2 N hN)).1⟩

/-- Law 11. Knowing nothing is not reading nothing: let what is known begin empty, let every
    thesis known at any stage be held by one reader, and let every thesis come to be known at
    some stage. Then the reader determines, and at the first stage it held every thesis while
    none was known. A reader that does not determine, the empty reading among them, cannot
    carry such a knowing. -/
theorem knowing_nothing_is_not_reading_nothing {α : Type} (r : State → α)
    (K : Nat → (State → Bool) → Prop)
    (hK : ∀ P, ¬ K 0 P) (hread : ∀ n P, K n P → Holds r P) (hall : ∀ P, ∃ n, K n P) :
    Determines r ∧ (∀ P : State → Bool, Holds r P ∧ ¬ K 0 P) :=
  have hd : Determines r := fun s t e =>
    match hall (fun x => decide (x = s)) with
    | ⟨n, hn⟩ =>
      have h1 : decide (t = s) = true :=
        (hread n _ hn s t e).symm.trans (decide_eq_true rfl)
      (of_decide_eq_true h1).symm
  ⟨hd, fun P => ⟨fun s t e => congrArg P (hd s t e), hK P⟩⟩

/-! ## V · Carried from the Completion kernel (there Furqan.Armed), statements and proofs verbatim -/

namespace Armed

/-- A self-grounding root: acts occur, and every act instances the root. -/
structure SelfGrounding (R : Prop) where
  Act       : Type
  anAct     : Act
  instances : Act → R

/-- An external proof of a self-grounding root adds nothing to it. -/
theorem external_proof_adds_nothing {R : Prop} (G : SelfGrounding R) (Q : Prop) : (Q → R) ↔ R :=
  ⟨fun _ => G.instances G.anAct, fun r _ => r⟩

end Armed

/-! ## VI · The whole is not a result -/

/-- Law 12. The whole is not a result of his course: a course from a constant beginning that
    takes nothing from outside determines at no stage; if any stage of a course that takes
    nothing from outside determines, the first did; a course from a constant beginning whose
    N-th stage determines did not read only the stage before at every step; the circle with a
    constant first cannot close on a last that determines; whatever determines holds every
    thesis and registers two states alike exactly when the whole does; and the whole
    determines and holds every thesis. -/
theorem the_whole_is_not_a_result :
    (∀ {α : Type} (R : Nat → State → α) (F : Nat → α → α),
      Constant (R 0) → (∀ n s, R (n+1) s = F n (R n s)) → ∀ n, ¬ Determines (R n)) ∧
    (∀ {α : Type} (R : Nat → State → α) (F : Nat → α → α),
      (∀ n s, R (n+1) s = F n (R n s)) → ∀ N, Determines (R N) → Determines (R 0)) ∧
    (∀ {α : Type} (R : Nat → State → α) (F : Nat → α → State → α),
      Constant (R 0) → (∀ n s, R (n+1) s = F n (R n s) s) → ∀ N, Determines (R N) →
      ¬ ∀ n, n < N → ∃ G : α → α, ∀ s, F n (R n s) s = G (R n s)) ∧
    (∀ {α : Type} (R0 Rlast : State → α), Constant R0 → R0 = Rlast → ¬ Determines Rlast) ∧
    (∀ {α : Type} (r : State → α), Determines r →
      (∀ P : State → Bool, Holds r P) ∧ ∀ s t : State, r s = r t ↔ three s = three t) ∧
    (Determines three ∧ ∀ P : State → Bool, Holds three P) :=
  ⟨fun R F h0 hs => no_stage_of_it_determines R F h0 hs,
   fun R F hs N hN => (the_end_was_in_the_beginning R F hs).2 N hN,
   fun R F h0 hs N hd => (a_course_that_reaches_the_whole_took_from_outside R F h0 hs N).2.1 hd,
   fun R0 Rl hc he hd => the_circle_cannot_close_on_the_whole R0 Rl hc he hd,
   fun r h => whatever_determines_is_the_given_whole r h,
   the_whole_is_given_at_the_start.1⟩

/-! ## VII · The true is the whole -/

/-- Law 13. The true is the whole: a reading holds every thesis exactly when it determines. -/
theorem the_true_is_the_whole {α : Type} (r : State → α) :
    (∀ P : State → Bool, Holds r P) ↔ Determines r :=
  ⟨fun h s t e =>
    have h1 : decide (t = s) = true :=
      (h (fun x => decide (x = s)) s t e).symm.trans (decide_eq_true rfl)
    (of_decide_eq_true h1).symm,
   fun hd P s t e => congrArg P (hd s t e)⟩

/-- Law 14. A reading that registers two distinct states alike loses a thesis: it does not hold
    the thesis that says of a state whether it is the first of the two. -/
theorem a_twin_loses_a_thesis {α : Type} (r : State → α) (s t : State)
    (e : r s = r t) (hne : s ≠ t) : ¬ Holds r (fun x => decide (x = s)) :=
  fun h =>
    have h1 : decide (t = s) = true := (h s t e).symm.trans (decide_eq_true rfl)
    hne (of_decide_eq_true h1).symm

end HegelWhole

#print axioms HegelWhole.deeper_adds_nothing
#print axioms HegelWhole.three_holds_every_thesis
#print axioms HegelWhole.monism_cannot_differentiate
#print axioms HegelWhole.emptiness_holds_only_the_trivial
#print axioms HegelWhole.recovery_needs_the_whole
#print axioms HegelWhole.it_is_not_nothing
#print axioms HegelWhole.the_night_holds_nothing
#print axioms HegelWhole.a_constant_determines_nothing
#print axioms HegelWhole.nothing_comes_of_the_empty_beginning
#print axioms HegelWhole.a_course_from_nothing_stays_nothing
#print axioms HegelWhole.no_stage_of_it_determines
#print axioms HegelWhole.the_end_was_in_the_beginning
#print axioms HegelWhole.a_course_that_reaches_the_whole_took_from_outside
#print axioms HegelWhole.a_course_that_takes_nothing_in_carries_only_its_first
#print axioms HegelWhole.the_circle_cannot_close_on_the_whole
#print axioms HegelWhole.whatever_determines_is_the_given_whole
#print axioms HegelWhole.the_whole_is_given_at_the_start
#print axioms HegelWhole.knowing_nothing_is_not_reading_nothing
#print axioms HegelWhole.the_whole_is_not_a_result
#print axioms HegelWhole.the_true_is_the_whole
#print axioms HegelWhole.a_twin_loses_a_thesis
#print axioms HegelWhole.Armed.SelfGrounding
#print axioms HegelWhole.Armed.external_proof_adds_nothing
