/-
  Ghazali_Cause_Kernel.lean
  The kernel of "Al-Ghazālī Is Wrong About Cause. Fire Burns."
  Core Lean 4.19.0. No import, no axiom, no proof left open.

  The state is Indictment I's, glossed as Reason Is the Gift glosses it: the imprint (L1),
  what stands; the impression (L2), what the real makes on the one who knows; the kinetics
  (L3), the act that binds the one to the other. The laws hold of every axis alike (Law 9),
  so the roles are not the model's: the order is declared with the paper's identification,
  L1 what stands, L2 what receives, L3 the act binding the first to the second. Here the
  impression is read on whatever receives, a knower or a thing. That each axis is one bit,
  and that every state exists, are Indictment I's premises, carried here. That the made
  state of one meeting has these three axes and no fourth is this paper's premise of
  closure: a means of its making is no axis and no bit, for the model registers the act and
  not by whose hand it is made; no proof below uses the premise. A reading holds a thesis
  when the thesis cannot differ between two states the reading registers alike. Two states
  are alike under a reading when the reading registers them alike and they are two. A will at
  a reading is a verdict that reading does not hold. Reading the meeting he grants is seen at
  the whole, the meeting of fire and cotton alone as the pair, the burning as the binder and
  the binder as the fire's act where the fire and the cotton meet, his "like" as a like under
  a reading and his will as a will at it, is the paper's identification; every law below is
  a theorem about the model, and none fixes which value the binder has (Law 10).

  Carried, restated so the file compiles alone: from Reason Is the Gift, Laws 4, 5, 8, 15,
  16 and 21 (three_holds_every_thesis, two_loses_the_binder, duality_cannot_bind,
  no_will_at_the_whole, at_the_floor_only_wills, the_third_settles_the_pair); from
  Indictment I, keepAxes, fewer_than_all_axes_leave_a_twin and all_the_axes_lock. These two
  speak of states of any count of axes, read by keepAxes, which writes no on what it drops.
-/
set_option autoImplicit false
namespace GhazaliCause

abbrev State := Bool × Bool × Bool

/-- A reading holds a thesis: equal registration forces an equal verdict. -/
def Holds {α : Type} (r : State → α) (P : State → Bool) : Prop :=
  ∀ s t : State, r s = r t → P s = P t

def three : State → State := fun s => s
def two : State → Bool × Bool := fun s => (s.1, s.2.1)
def one : State → Bool := fun s => s.1
def none : State → Unit := fun _ => ()
def kinetics : State → Bool := fun s => s.2.2

/-- A will at a reading: a verdict that reading does not hold. -/
def Will {α : Type} (r : State → α) (v : State → Bool) : Prop := ¬ Holds r v

/-! ## I · Carried from Reason Is the Gift -/

/-- Reason Is the Gift's Law 4. The whole holds every thesis. -/
theorem three_holds_every_thesis (P : State → Bool) : Holds three P :=
  fun _ _ e => congrArg P e

/-- Reason Is the Gift's Law 5. The pair loses the binder. -/
theorem two_loses_the_binder : Holds three kinetics ∧ ¬ Holds two kinetics :=
  ⟨three_holds_every_thesis kinetics,
   fun h => nomatch h (false, false, false) (false, false, true) rfl⟩

/-- Reason Is the Gift's Law 8. Beneath every value of the pair both bindings lie. -/
theorem duality_cannot_bind :
    ∀ p : Bool × Bool, ∃ s t : State, two s = p ∧ two t = p ∧ s.2.2 ≠ t.2.2 :=
  fun ⟨a, b⟩ => ⟨(a, b, false), (a, b, true), rfl, rfl, fun h => by cases h⟩

/-- Reason Is the Gift's Law 15. At the whole no verdict is a will. -/
theorem no_will_at_the_whole (v : State → Bool) : ¬ Will three v :=
  fun h => h (three_holds_every_thesis v)

/-- Reason Is the Gift's Law 16. At the empty reading every verdict that distinguishes is a will, and so
    is its contrary. -/
theorem at_the_floor_only_wills (v : State → Bool) (s t : State) (hv : v s ≠ v t) :
    Will none v ∧ Will none (fun x => !v x) := by
  refine ⟨fun h => hv (h s t rfl), fun h => hv ?_⟩
  have e : (!v s) = (!v t) := h s t rfl
  cases hs : v s <;> cases ht : v t <;> rw [hs, ht] at e <;> first | rfl | exact nomatch e

/-- Reason Is the Gift's Law 21. The third settles the pair: for every pair and binding, one state only. -/
theorem the_third_settles_the_pair (p : Bool × Bool) (k : Bool) :
    ∃ s : State, two s = p ∧ s.2.2 = k ∧ ∀ t : State, two t = p → t.2.2 = k → t = s :=
  match p with
  | (x, y) => ⟨(x, y, k), rfl, rfl, fun t h1 h2 => by
      obtain ⟨a, b, c⟩ := t
      have e1 : (a, b) = (x, y) := h1
      have e2 : c = k := h2
      cases e1
      cases e2
      rfl⟩

/-! ## II · Carried from Indictment I: the twin, at any count of axes -/

/-- A reading of a state of `n` axes that keeps the axes `keep` marks and ties the rest down. -/
def keepAxes {n : Nat} (keep : Fin n → Bool) (s : Fin n → Bool) : Fin n → Bool :=
  fun i => keep i && s i

/-- A reading that drops one axis leaves a twin, and the dropped axis tells the twins apart. -/
theorem fewer_than_all_axes_leave_a_twin {n : Nat} (keep : Fin n → Bool) (j : Fin n)
    (hj : keep j = false) :
    ∃ a b : Fin n → Bool, (∀ i, keepAxes keep a i = keepAxes keep b i) ∧ a j ≠ b j := by
  refine ⟨fun _ => false, fun i => decide (i = j), ?_, ?_⟩
  · intro i
    show (keep i && false) = (keep i && decide (i = j))
    by_cases h : i = j
    · rw [h, hj]
      rfl
    · rw [decide_eq_false h]
  · show false ≠ decide (j = j)
    rw [decide_eq_true rfl]
    exact Bool.noConfusion

/-- What the reading that keeps every axis reads alike agrees axis by axis. -/
theorem all_the_axes_lock {n : Nat} (a b : Fin n → Bool)
    (h : ∀ i, keepAxes (fun _ => true) a i = keepAxes (fun _ => true) b i) : ∀ i, a i = b i :=
  fun i => h i

/-! ## III · At it, and by it -/

/-- Law 1. Seeing the at does not unsee the by: over every value the pair registers a state
    with the binder lies, so no value of the pair says the binder is absent. The meeting seen
    whole is read at the whole, which holds the binder (three_holds_every_thesis); the meeting
    alone is the pair, and no value of it says the binder present either (Law 10). -/
theorem seeing_at_does_not_unsee_by (p : Bool × Bool) :
    ¬ ∀ s : State, two s = p → kinetics s = false :=
  match p with
  | (a, b) => fun h => nomatch h (a, b, true) rfl

/-- Law 2. A changed outcome is a changed state: what does not burn is not the state that
    burns, even where only the binder changed. -/
theorem a_changed_outcome_is_a_changed_state (P : State → Bool) (s t : State)
    (h : P s ≠ P t) : three s ≠ three t :=
  fun e => h (congrArg P e)

/-! ## IV · The like, and the will between likes -/

/-- Alike under a reading: registered alike, and yet two. -/
def Alike {α : Type} (r : State → α) (s t : State) : Prop := r s = r t ∧ s ≠ t

/-- Law 3. Likes stand only below the whole. -/
theorem likes_stand_only_below_the_whole :
    (∃ s t : State, Alike two s t) ∧ (∃ s t : State, Alike one s t) ∧
    (∃ s t : State, Alike none s t) ∧ ¬ ∃ s t : State, Alike three s t :=
  ⟨⟨(false, false, false), (false, false, true), rfl, fun h => by cases h⟩,
   ⟨(false, false, false), (false, true, false), rfl, fun h => by cases h⟩,
   ⟨(false, false, false), (true, false, false), rfl, fun h => by cases h⟩,
   fun ⟨_, _, e, hne⟩ => hne e⟩

/-- Law 4. What tells a like from its like at a reading is a will at that reading. -/
theorem the_distinguisher_of_likes_is_a_will {α : Type} (r : State → α) (v : State → Bool)
    (s t : State) (h : Alike r s t) (hv : v s ≠ v t) : Will r v :=
  fun hold => hv (hold s t h.1)

/-- Law 5. A unique best leaves no like to choose: if only one state meets the best, no two
    states meet it. -/
theorem a_unique_best_leaves_no_like (B : State → Prop) (h : ∀ s t, B s → B t → s = t) :
    ¬ ∃ s t : State, B s ∧ B t ∧ s ≠ t :=
  fun ⟨s, t, hs, ht, hne⟩ => hne (h s t hs ht)

/-! ## V · Fire burns -/

/-- Law 6. Fire burns: the burning is the world's own third axis. It is held at the whole
    and lost at the pair, where it is a will in this file's sense; the loss also follows
    from duality_cannot_bind. The pair cannot settle it and no value of the pair says it
    absent; the third settles it in one state; at the whole no verdict is a will and no two
    states are alike; at no reading that holds the burning is it a will, which follows from
    the definition of a will; and two states that differ in the binder are two states of the
    whole. The law holds of the world and names no path; where each path puts the act is the
    paper's identification, and the laws classify the readings without choosing them. Every
    conjunct holds of the binder's contrary too (Law 10): that the meeting burns is not the
    kernel's to say. -/
theorem fire_burns :
    (Holds three kinetics ∧ ¬ Holds two kinetics) ∧
    (∀ p : Bool × Bool, ∃ s t : State, two s = p ∧ two t = p ∧ s.2.2 ≠ t.2.2) ∧
    (∀ p : Bool × Bool, ¬ ∀ s : State, two s = p → kinetics s = false) ∧
    (∀ (p : Bool × Bool) (k : Bool), ∃ s : State, two s = p ∧ s.2.2 = k ∧
        ∀ t : State, two t = p → t.2.2 = k → t = s) ∧
    (∀ v : State → Bool, ¬ Will three v) ∧
    (∀ {α : Type} (r : State → α), Holds r kinetics → ¬ Will r kinetics) ∧
    (¬ ∃ s t : State, Alike three s t) ∧
    (∀ s t : State, kinetics s ≠ kinetics t → three s ≠ three t) :=
  ⟨two_loses_the_binder, duality_cannot_bind, seeing_at_does_not_unsee_by,
   the_third_settles_the_pair,
   no_will_at_the_whole, fun _ h hw => hw h, likes_stand_only_below_the_whole.2.2.2,
   fun s t h => a_changed_outcome_is_a_changed_state kinetics s t h⟩

/-! ## VI · A cause read from the state, and yes and no -/

/-- Law 7. A cause read from the state adds no axis: paired with every state, any value read
    from the state, fixed or varying, tells apart exactly the states the whole tells apart. A
    cause that never varies is the case `f := fun _ => c`. A respect that varies apart from the
    three axes is no reading of the state, and only closure, a premise, excludes it. -/
theorem a_cause_read_from_the_state_adds_no_axis {β : Type} (f : State → β) :
    ∀ s t : State, ((s, f s) = (t, f t)) ↔ three s = three t :=
  fun s t => ⟨fun e => congrArg Prod.fst e, fun e => by
    have h : s = t := e
    subst h
    rfl⟩

/-- Law 8. Yes and no are held alike: a reading holds a thesis exactly when it holds the
    contrary, and the laws on the binder prove of it whatever its value. -/
theorem yes_and_no_are_held_alike {α : Type} (r : State → α) (P : State → Bool) :
    Holds r P ↔ Holds r (fun s => !P s) := by
  constructor
  · intro h s t e
    show (!P s) = (!P t)
    rw [h s t e]
  · intro h s t e
    have e' : (!P s) = (!P t) := h s t e
    cases hs : P s <;> cases ht : P t <;> rw [hs, ht] at e' <;> first | rfl | exact nomatch e'

/-! ## VII · Every axis alike, and the binder either way -/

/-- Law 9. Every axis settles the other two, and the reading that drops it loses it: what Law 21
    of Reason Is the Gift says of the third, the model says of the first and the second alike.
    The roles of the axes are therefore not the model's; they are the paper's identification. -/
theorem every_axis_settles_the_other_two :
    (∀ (p : Bool × Bool) (k : Bool), ∃ s : State, (s.2.1, s.2.2) = p ∧ s.1 = k ∧
        ∀ t : State, (t.2.1, t.2.2) = p → t.1 = k → t = s) ∧
    (∀ (p : Bool × Bool) (k : Bool), ∃ s : State, (s.1, s.2.2) = p ∧ s.2.1 = k ∧
        ∀ t : State, (t.1, t.2.2) = p → t.2.1 = k → t = s) ∧
    (∀ (p : Bool × Bool) (k : Bool), ∃ s : State, two s = p ∧ s.2.2 = k ∧
        ∀ t : State, two t = p → t.2.2 = k → t = s) ∧
    ¬ Holds (fun s : State => (s.2.1, s.2.2)) (fun s => s.1) ∧
    ¬ Holds (fun s : State => (s.1, s.2.2)) (fun s => s.2.1) ∧
    ¬ Holds two kinetics :=
  ⟨(fun p k => match p with
    | (y, z) => ⟨(k, y, z), rfl, rfl, fun t h1 h2 => by
        obtain ⟨a, b, c⟩ := t
        have e1 : (b, c) = (y, z) := h1
        have e2 : a = k := h2
        cases e1
        cases e2
        rfl⟩),
   (fun p k => match p with
    | (x, z) => ⟨(x, k, z), rfl, rfl, fun t h1 h2 => by
        obtain ⟨a, b, c⟩ := t
        have e1 : (a, c) = (x, z) := h1
        have e2 : b = k := h2
        cases e1
        cases e2
        rfl⟩),
   the_third_settles_the_pair,
   fun h => (nomatch h (false, false, false) (true, false, false) rfl),
   fun h => (nomatch h (false, false, false) (false, true, false) rfl),
   two_loses_the_binder.2⟩

/-- Law 10. The laws read the binder either way: the whole holds the burning and its absence,
    the pair holds neither, and over every value of the pair no value says the burning absent
    and none says it present. Which value a meeting has is not the kernel's; that the burning
    is seen at the meeting is the paper's text. -/
theorem the_binder_read_either_way :
    (Holds three kinetics ∧ Holds three (fun s => !kinetics s)) ∧
    (¬ Holds two kinetics ∧ ¬ Holds two (fun s => !kinetics s)) ∧
    (∀ p : Bool × Bool, (¬ ∀ s : State, two s = p → kinetics s = false) ∧
        (¬ ∀ s : State, two s = p → kinetics s = true)) :=
  ⟨⟨three_holds_every_thesis kinetics, three_holds_every_thesis (fun s => !kinetics s)⟩,
   ⟨two_loses_the_binder.2, fun h => (nomatch h (false, false, false) (false, false, true) rfl)⟩,
   fun p => match p with
    | (a, b) => ⟨fun h => (nomatch h (a, b, true) rfl), fun h => (nomatch h (a, b, false) rfl)⟩⟩

end GhazaliCause

#print axioms GhazaliCause.three_holds_every_thesis
#print axioms GhazaliCause.two_loses_the_binder
#print axioms GhazaliCause.duality_cannot_bind
#print axioms GhazaliCause.no_will_at_the_whole
#print axioms GhazaliCause.at_the_floor_only_wills
#print axioms GhazaliCause.the_third_settles_the_pair
#print axioms GhazaliCause.fewer_than_all_axes_leave_a_twin
#print axioms GhazaliCause.all_the_axes_lock
#print axioms GhazaliCause.seeing_at_does_not_unsee_by
#print axioms GhazaliCause.a_changed_outcome_is_a_changed_state
#print axioms GhazaliCause.likes_stand_only_below_the_whole
#print axioms GhazaliCause.the_distinguisher_of_likes_is_a_will
#print axioms GhazaliCause.a_unique_best_leaves_no_like
#print axioms GhazaliCause.fire_burns
#print axioms GhazaliCause.a_cause_read_from_the_state_adds_no_axis
#print axioms GhazaliCause.yes_and_no_are_held_alike
#print axioms GhazaliCause.every_axis_settles_the_other_two
#print axioms GhazaliCause.the_binder_read_either_way
