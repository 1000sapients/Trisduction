/-
  Ghazali_Being_Kernel.lean
  The kernel of "Al-Ghazālī Is Wrong About Being. The World Is Not Nothing."
  Core Lean 4.19.0. No import, no axiom, no proof left open.

  The state is Indictment I's: the imprint (L1), what is fixed and carried; the impression
  (L2), what the real makes on the one who knows; the kinetics (L3), the act that binds the
  one to the other. Here the impression is read on whatever receives, a knower or a thing.
  That each axis is one bit, and that every state exists, are Indictment I's premises,
  carried here: the first is the type of the state, and the second enters no law. A reading
  holds a thesis when the thesis cannot differ between two states the reading registers
  alike. A reading needs no other when it holds every thesis by itself. A face reading sends
  every state to one value. Reading the world as the states; his "in itself" and "as
  itself" as one, the thing read by the reading that needs no other, never by the imprint
  alone; his "pure nothing" and his "face toward its Lord" as face readings; his "only" as
  leaving no other reading of being; his dark thing on the three axes, its being in itself
  that state read by the whole; and the comparative "greater" between made things as a
  strict comparison, is the paper's identification. The eight states are the model's; the
  model registers no value for the Maker, who is no state of the world and no axis of it.
  A state carries an axis when it is yes on it. Every law below is a theorem about the
  model.

  Carried, restated so the file compiles alone: from Reason Is the Gift, Laws 4, 9, 11, 17,
  18, 20 and 22 (three_holds_every_thesis, monism_cannot_differentiate,
  emptiness_holds_only_the_trivial, recovery_needs_the_whole, no_station_below_rebuilds_it,
  it_is_not_nothing, own_being_is_the_whole).
-/
set_option autoImplicit false
namespace GhazaliBeing

abbrev State := Bool × Bool × Bool

/-- A reading holds a thesis: equal registration forces an equal verdict. -/
def Holds {α : Type} (r : State → α) (P : State → Bool) : Prop :=
  ∀ s t : State, r s = r t → P s = P t

def three : State → State := fun s => s
def two : State → Bool × Bool := fun s => (s.1, s.2.1)
def one : State → Bool := fun s => s.1
def none : State → Unit := fun _ => ()

/-! ## I · Carried from Reason Is the Gift -/

/-- Reason Is the Gift's Law 4. The whole holds every thesis. -/
theorem three_holds_every_thesis (P : State → Bool) : Holds three P :=
  fun _ _ e => congrArg P e

/-- Reason Is the Gift's Law 9. Under the imprint alone, distinct states read as one. -/
theorem monism_cannot_differentiate :
    ∃ s t : State, s ≠ t ∧ one s = one t :=
  ⟨(true, false, false), (true, true, true), (fun h => by cases h), rfl⟩

/-- Reason Is the Gift's Law 11. The empty reading holds a thesis exactly when the thesis says the same of
    every state. -/
theorem emptiness_holds_only_the_trivial (P : State → Bool) :
    Holds none P ↔ ∀ s t : State, P s = P t :=
  ⟨fun h s t => h s t rfl, fun h s t _ => h s t⟩

/-- Reason Is the Gift's Law 17. A reading the state can be recovered from tells every two states apart. -/
theorem recovery_needs_the_whole {α : Type} (r : State → α)
    (h : ∃ g : α → State, ∀ s, g (r s) = s) : ∀ s t, r s = r t → s = t :=
  match h with
  | ⟨g, hg⟩ => fun s t e => (hg s).symm.trans ((congrArg g e).trans (hg t))

/-- Reason Is the Gift's Law 18. No station below rebuilds the whole. -/
theorem no_station_below_rebuilds_it :
    (¬ ∃ g : Bool × Bool → State, ∀ s, g (two s) = s) ∧
    (¬ ∃ g : Bool → State, ∀ s, g (one s) = s) ∧
    (¬ ∃ g : Unit → State, ∀ s, g (none s) = s) :=
  ⟨(fun h => nomatch recovery_needs_the_whole two h (false, false, false) (false, false, true) rfl),
   (fun h => nomatch recovery_needs_the_whole one h (false, false, false) (false, true, false) rfl),
   (fun h => nomatch recovery_needs_the_whole none h (false, false, false) (true, false, false) rfl)⟩

/-- Reason Is the Gift's Law 20. And it is not nothing: the whole tells states apart. -/
theorem it_is_not_nothing : three (true, true, true) ≠ three (false, false, false) :=
  fun h => by cases h

/-- Reason Is the Gift's Law 22. Own-being, located. A reading that needs no other, one that
    holds every thesis, tells every two states apart, as the whole does and no part does. -/
theorem own_being_is_the_whole {α : Type} (r : State → α) (h : ∀ P : State → Bool, Holds r P) :
    ∀ s t : State, r s = r t → s = t := by
  intro s t e
  have h1 := h (fun x => x.1) s t e
  have h2 := h (fun x => x.2.1) s t e
  have h3 := h (fun x => x.2.2) s t e
  obtain ⟨a, b, c⟩ := s
  obtain ⟨a', b', c'⟩ := t
  have e1 : a = a' := h1
  have e2 : b = b' := h2
  have e3 : c = c' := h3
  cases e1
  cases e2
  cases e3
  rfl

/-! ## II · The face alone -/

/-- Law 1. A reading that sends every state to one face holds only what is the same of all. -/
theorem one_face_holds_only_the_trivial {β : Type} (c : β) (P : State → Bool) :
    Holds (fun _ : State => c) P ↔ ∀ s t : State, P s = P t :=
  ⟨fun h s t => h s t rfl, fun h s t _ => h s t⟩

/-- Law 2. A face reading cannot hold that this is not that: whatever tells two states apart,
    it does not hold. -/
theorem one_face_cannot_tell_this_from_that {β : Type} (c : β) (P : State → Bool)
    (s t : State) (h : P s ≠ P t) : ¬ Holds (fun _ : State => c) P :=
  fun hold => h (hold s t rfl)

/-- Law 3. Neither of two face readings returns the things: no map recovers every state
    from what a face reading registers, whichever face it is. -/
theorem no_face_returns_the_thing {β γ : Type} (c : β) (d : γ) :
    (¬ ∃ g : β → State, ∀ s, g ((fun _ : State => c) s) = s) ∧
    (¬ ∃ g : γ → State, ∀ s, g ((fun _ : State => d) s) = s) :=
  ⟨(fun h => nomatch recovery_needs_the_whole (fun _ : State => c) h
      (false, false, false) (true, false, false) rfl),
   (fun h => nomatch recovery_needs_the_whole (fun _ : State => d) h
      (false, false, false) (true, false, false) rfl)⟩

/-! ## III · The world, and the greater -/

/-- Law 4. The world is eight states: the eight listed are each their own, and every state
    is one of them. -/
theorem the_world_is_eight :
    [(false, false, false), (false, false, true), (false, true, false), (false, true, true),
     (true, false, false), (true, false, true), (true, true, false), (true, true, true)].Nodup
      (α := State) ∧
    ∀ s : State, s ∈ [(false, false, false), (false, false, true), (false, true, false),
      (false, true, true), (true, false, false), (true, false, true), (true, true, false),
      (true, true, true)] :=
  ⟨by decide, fun ⟨a, b, c⟩ => by
    cases a <;> cases b <;> cases c <;>
      repeat (first | exact List.Mem.head _ | apply List.Mem.tail)⟩

/-- Law 5. On one face no value is greater than another: a strict comparison of what a face
    reading registers compares one value with itself, and finds no greater. -/
theorem on_one_face_nothing_is_greater {β : Type} (c : β) (lt : β → β → Prop)
    (irrefl : ∀ x, ¬ lt x x) (s t : State) :
    ¬ lt ((fun _ : State => c) s) ((fun _ : State => c) t) :=
  irrefl c

/-- How many of the three axes a state carries: on how many it is yes. -/
def rank (s : State) : Nat :=
  (if s.1 then 1 else 0) + (if s.2.1 then 1 else 0) + (if s.2.2 then 1 else 0)

/-- Flip every axis: yes to no, and no to yes. -/
def flip (s : State) : State := (!s.1, !s.2.1, !s.2.2)

/-- Law 6. At the whole there is a greater, by rank, a reading below the whole: among the
    states of the whole are two, one carrying more of the three than the other; not every
    two are ranked so: two states, each carrying one axis, have one rank; rank takes the four
    values 0 to 3; and which of two is greater is the convention of counting yes: flip every
    axis and a state's rank goes to three less its rank. -/
theorem at_the_whole_there_is_a_greater :
    (∃ s t : State, three s ≠ three t ∧ rank s < rank t) ∧
    (three (true, false, false) ≠ three (false, true, false) ∧
      rank (true, false, false) = rank (false, true, false)) ∧
    ((∀ s : State, rank s ≤ 3) ∧ rank (false, false, false) = 0 ∧
      rank (true, false, false) = 1 ∧ rank (true, true, false) = 2 ∧
      rank (true, true, true) = 3) ∧
    (∀ s : State, rank (flip s) = 3 - rank s) :=
  ⟨⟨(false, false, false), (true, true, true), (fun h => by cases h), by decide⟩,
   ⟨(fun h => by cases h), by decide⟩,
   ⟨fun ⟨a, b, c⟩ => by cases a <;> cases b <;> cases c <;> decide,
    by decide, by decide, by decide, by decide⟩,
   fun ⟨a, b, c⟩ => by cases a <;> cases b <;> cases c <;> decide⟩

/-! ## IV · Not nothing -/

/-- Law 7. The world is not read by a face alone. Every face reading, whatever its value,
    holds only what is the same of all, cannot tell this from that, has no map from it that
    returns every state, and finds no value greater than another; the whole holds every
    thesis, and some thesis is held by the whole and by no face reading; the world is eight
    states, each its own; the whole is not nothing; by rank it has two states of which one
    carries more, two of one rank, four ranks, and the flip; no station below rebuilds it,
    and no reading that reads two distinct states as one has a map back to the whole. -/
theorem the_world_is_not_nothing :
    (∀ {β : Type} (c : β) (P : State → Bool),
        Holds (fun _ : State => c) P ↔ ∀ s t : State, P s = P t) ∧
    (∀ {β : Type} (c : β) (P : State → Bool) (s t : State),
        P s ≠ P t → ¬ Holds (fun _ : State => c) P) ∧
    (∀ {β : Type} (c : β), ¬ ∃ g : β → State, ∀ s, g ((fun _ : State => c) s) = s) ∧
    (∀ {β : Type} (c : β) (lt : β → β → Prop), (∀ x, ¬ lt x x) →
        ∀ s t : State, ¬ lt ((fun _ : State => c) s) ((fun _ : State => c) t)) ∧
    (∀ P : State → Bool, Holds three P) ∧
    (∃ P : State → Bool, Holds three P ∧ ∀ {β : Type} (c : β), ¬ Holds (fun _ : State => c) P) ∧
    ([(false, false, false), (false, false, true), (false, true, false), (false, true, true),
      (true, false, false), (true, false, true), (true, true, false), (true, true, true)].Nodup
      (α := State) ∧
     ∀ s : State, s ∈ [(false, false, false), (false, false, true), (false, true, false),
      (false, true, true), (true, false, false), (true, false, true), (true, true, false),
      (true, true, true)]) ∧
    three (true, true, true) ≠ three (false, false, false) ∧
    ((∃ s t : State, three s ≠ three t ∧ rank s < rank t) ∧
     (three (true, false, false) ≠ three (false, true, false) ∧
      rank (true, false, false) = rank (false, true, false)) ∧
     ((∀ s : State, rank s ≤ 3) ∧ rank (false, false, false) = 0 ∧
      rank (true, false, false) = 1 ∧ rank (true, true, false) = 2 ∧
      rank (true, true, true) = 3) ∧
     (∀ s : State, rank (flip s) = 3 - rank s)) ∧
    ((¬ ∃ g : Bool × Bool → State, ∀ s, g (two s) = s) ∧
     (¬ ∃ g : Bool → State, ∀ s, g (one s) = s) ∧
     (¬ ∃ g : Unit → State, ∀ s, g (none s) = s)) ∧
    (∀ {α : Type} (r : State → α) (s t : State), s ≠ t → r s = r t →
        ¬ ∃ g : α → State, ∀ x, g (r x) = x) :=
  ⟨fun c P => one_face_holds_only_the_trivial c P,
   fun c P s t h => one_face_cannot_tell_this_from_that c P s t h,
   fun c => (no_face_returns_the_thing c c).1,
   fun c lt irr s t => on_one_face_nothing_is_greater c lt irr s t,
   three_holds_every_thesis,
   ⟨fun s => s.1, three_holds_every_thesis _,
    fun c => one_face_cannot_tell_this_from_that c (fun s => s.1)
      (true, false, false) (false, false, false) (by decide)⟩,
   the_world_is_eight, it_is_not_nothing,
   at_the_whole_there_is_a_greater, no_station_below_rebuilds_it,
   fun r s t hne e h => hne (recovery_needs_the_whole r h s t e)⟩

/-! ## V · The thing as itself -/

/-- Law 8. The thing as itself is its own three, and not nothing. A reading that needs no
    other, one that holds every thesis by itself, tells every two states apart; the whole is
    such a reading and is not nothing; no face reading is such a reading, whatever its value,
    and the empty reading is not. -/
theorem in_itself_it_is_not_nothing :
    (∀ {α : Type} (r : State → α), (∀ P : State → Bool, Holds r P) →
        ∀ s t : State, r s = r t → s = t) ∧
    (∀ P : State → Bool, Holds three P) ∧
    three (true, true, true) ≠ three (false, false, false) ∧
    (∀ {β : Type} (c : β), ¬ ∀ P : State → Bool, Holds (fun _ : State => c) P) ∧
    (¬ ∀ P : State → Bool, Holds none P) :=
  ⟨fun r h => own_being_is_the_whole r h,
   three_holds_every_thesis,
   it_is_not_nothing,
   (fun c h => nomatch own_being_is_the_whole (fun _ : State => c) h
     (false, false, false) (true, false, false) rfl),
   (fun h => nomatch own_being_is_the_whole none h (false, false, false) (true, false, false) rfl)⟩

/-- Law 9. The dark thing, read on the three axes: it is (the imprint), it is not existent for
    the one who sees (no impression), sight does not reach it (no kinetics); its being in
    itself is that state read by the whole. The whole tells it from the thing seen, which
    carries all three; the imprint alone reads the two as one, and does not hold every
    thesis, so the imprint is one of its three and not its being in itself; and the thesis
    that tells them, existent for the seer or not, is held by the whole and by no face
    reading. -/
theorem the_dark_thing_is_in_itself :
    three (true, false, false) ≠ three (true, true, true) ∧
    one (true, false, false) = one (true, true, true) ∧
    (¬ ∀ P : State → Bool, Holds one P) ∧
    Holds three (fun s : State => s.2.1) ∧
    (∀ {β : Type} (c : β), ¬ Holds (fun _ : State => c) (fun s : State => s.2.1)) :=
  ⟨(fun h => by cases h), rfl,
   (fun h => nomatch own_being_is_the_whole one h (true, false, false) (true, true, true) rfl),
   three_holds_every_thesis _,
   fun c => one_face_cannot_tell_this_from_that c (fun s : State => s.2.1)
     (true, false, false) (true, true, true) (by decide)⟩

end GhazaliBeing

#print axioms GhazaliBeing.three_holds_every_thesis
#print axioms GhazaliBeing.monism_cannot_differentiate
#print axioms GhazaliBeing.emptiness_holds_only_the_trivial
#print axioms GhazaliBeing.recovery_needs_the_whole
#print axioms GhazaliBeing.no_station_below_rebuilds_it
#print axioms GhazaliBeing.it_is_not_nothing
#print axioms GhazaliBeing.own_being_is_the_whole
#print axioms GhazaliBeing.one_face_holds_only_the_trivial
#print axioms GhazaliBeing.one_face_cannot_tell_this_from_that
#print axioms GhazaliBeing.no_face_returns_the_thing
#print axioms GhazaliBeing.the_world_is_eight
#print axioms GhazaliBeing.on_one_face_nothing_is_greater
#print axioms GhazaliBeing.at_the_whole_there_is_a_greater
#print axioms GhazaliBeing.the_world_is_not_nothing
#print axioms GhazaliBeing.in_itself_it_is_not_nothing
#print axioms GhazaliBeing.the_dark_thing_is_in_itself
