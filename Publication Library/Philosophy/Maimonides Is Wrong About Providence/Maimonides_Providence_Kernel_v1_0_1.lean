/-
  Maimonides_Providence_Kernel.lean
  The kernel of "Maimonides Is Wrong About Providence. The Verse He Did Not Find Is in the
  Prophets."
  Core Lean 4.19.0. No import, no axiom, no proof left open.

  The state and its three axes are carried from Reason Is the Gift, whose state is
  Indictment I's: the imprint (L1), what stands; the impression (L2), what the real makes on
  the one who knows; the kinetics (L3), the act that binds the one to the other. In this
  kernel the three bits carry only the kind, the place and the fall below; the glosses name
  the bits, and no law rests on them. That each axis is one bit is Indictment I's premise,
  carried here. A reading sends a state to what it registers; a thesis is a yes-or-no claim
  on a state; a reading holds a thesis when the thesis cannot differ between two states the
  reading registers alike. A reading determines when it tells every two states apart, and it
  is constant when it registers every state alike. A reading is read from another when some
  map takes what the other registers to what it registers.

  The model has no term for Allah ﷻ, and none for a leaf, a beast, a city or a book. The
  paper sets his sentences and the Book's on the model by ten identifications, listed in its
  Section 3. Among them: his providence over the species as the imprint read alone, the
  kind, which registers two of one kind alike (Laws 4 to 7, 9, 13, 15 and 16); the knowing he grants of
  every thing as a reading that tells every two states apart (Laws 8, 9, 11 and 16); the
  falling of the leaf as a thesis on the act (Laws 7, 8, 9, 13, 14 and 16); his pure chance,
  which he takes from Aristotle and makes pure of providence, decree and particular will,
  as a governing that registers nothing, the empty reading (Laws 13 and 16); governed as held, and left ungoverned as not held
  (Laws 10, 11 and 16); the cattle of one city as told apart from their kind on the second
  axis (Laws 7 and 15); being in a book as being held by the whole (Law 14); the knowing and
  seeing his own proof-texts take as providence over a man, as a rule from the known to the
  governed (Law 12); and his "I have not found" as a universal negative over the books of
  the prophets (Laws 1 and 2). Those are the paper's identifications; every law is a theorem
  about the model. Laws 3, 5, 7 and 8, and the third part of Law 15, state what earlier
  kernels of the author proved (Hegel I, Law 16, its second part; Heidegger I, Law 17, said
  of the kind; al-Ghazālī I, Law 9, its first part, its two halves in the other order;
  Hegel II, Law 9, its first part; al-Ghazālī I, Law 7, the third negation of its second
  part); they are restated so that the file compiles alone, and the paper cites them.
-/
set_option autoImplicit false
namespace MaimonidesProvidence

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

/-- `r` is read from `u`: some map takes what `u` registers to what `r` registers. -/
def ReadFrom {α β : Type} (r : State → α) (u : State → β) : Prop :=
  ∃ g : β → α, ∀ s, r s = g (u s)

/-- One reading is greater than another: it holds every thesis the other holds, and one more. -/
def Greater {α β : Type} (u : State → α) (r : State → β) : Prop :=
  (∀ P : State → Bool, Holds r P → Holds u P) ∧ ∃ P : State → Bool, Holds u P ∧ ¬ Holds r P

/-- Two readings tell apart the same pairs of states: they are one reading under two names. -/
def TellAlike {α β : Type} (k : State → α) (g : State → β) : Prop :=
  ∀ s t : State, k s = k t ↔ g s = g t

/-- The readings of Reason Is the Gift: the whole, the imprint alone, none. -/
def three : State → State := fun s => s
def one : State → Bool := fun s => s.1
def none : State → Unit := fun _ => ()

/-- The imprint read alone, as a thesis. -/
def imprint : State → Bool := fun s => s.1

/-- The kind: the imprint read alone, as the reading of the species. -/
def kind : State → Bool := one

/-- Where the individual is found, read on the second axis. -/
def place : State → Bool := fun s => s.2.1

/-- The act, read on the third axis: the leaf falls, or it does not. -/
def fall : State → Bool := fun s => s.2.2

/-! ## I · Carried from Reason Is the Gift (its Laws 1, 4, 7, 11 and 20) -/

/-- Carried, Gift Law 1. A reading read through a further map holds nothing the first did not. -/
theorem deeper_adds_nothing {α β : Type} (r : State → α) (g : α → β) (P : State → Bool)
    (h : Holds (fun s => g (r s)) P) : Holds r P :=
  fun s t e => h s t (congrArg g e)

/-- Carried, Gift Law 4. The whole holds every thesis. -/
theorem three_holds_every_thesis (P : State → Bool) : Holds three P :=
  fun _ _ e => congrArg P e

/-- Carried, Gift Law 7. The empty reading loses the imprint itself. -/
theorem none_loses_the_imprint : Holds one imprint ∧ ¬ Holds none imprint :=
  ⟨fun _ _ e => e,
   fun h => nomatch h (false, false, false) (true, false, false) rfl⟩

/-- Carried, Gift Law 11. The empty reading holds a thesis exactly when the thesis says the
    same of every state. -/
theorem emptiness_holds_only_the_trivial (P : State → Bool) :
    Holds none P ↔ ∀ s t : State, P s = P t :=
  ⟨fun h s t => h s t rfl, fun h s t _ => h s t⟩

/-- Carried, Gift Law 20. The whole tells the state of all yes from the state of all no. -/
theorem it_is_not_nothing : three (true, true, true) ≠ three (false, false, false) :=
  fun h => by cases h

/-! ## II · The universal negative -/

/-- Law 1. One instance refutes a universal negative. -/
theorem one_instance_refutes_a_universal_negative {T : Type} (C : T → Prop) (t : T)
    (h : C t) : ¬ ∀ u : T, ¬ C u :=
  fun hall => hall t h

/-- Law 2. Not found among the texts read is not absent from the texts: a negative about
    what was read can be true while the negative about every text is false. -/
theorem not_found_is_not_absent :
    ∃ (Read C : Bool → Prop), (¬ ∃ t : Bool, Read t ∧ C t) ∧ ∃ t : Bool, C t :=
  ⟨fun t => t = false, fun t => t = true,
   fun ⟨_, hr, hc⟩ => Bool.noConfusion (hr.symm.trans hc),
   ⟨true, rfl⟩⟩

/-! ## III · The kind -/

/-- Law 3. A reading does not hold a thesis that parts two states the reading registers
    alike. (The second part of Hegel I, Law 16.) -/
theorem what_parts_two_registered_alike_is_not_held {α : Type} (r : State → α)
    (P : State → Bool) (h : ∃ s t : State, r s = r t ∧ P s ≠ P t) : ¬ Holds r P :=
  fun hr =>
    match h with
    | ⟨s, t, e, hne⟩ => hne (hr s t e)

/-- Law 4. The kind holds a thesis exactly when the thesis is fixed by the kind. -/
theorem the_kind_holds_what_the_kind_fixes (P : State → Bool) :
    Holds kind P ↔ ∀ s t : State, s.1 = t.1 → P s = P t :=
  Iff.rfl

/-- Law 5. A thesis read from the kind is held by the kind: what is given to each species,
    the species holds. (Heidegger I, Law 17, said of the kind.) -/
theorem what_is_read_from_the_kind_the_kind_holds (P : State → Bool) (h : ReadFrom P kind) :
    Holds kind P :=
  match h with
  | ⟨g, hg⟩ => fun s t e => (hg s).trans ((congrArg g e).trans (hg t).symm)

/-- Law 6. The kind does not tell two of one kind apart. -/
theorem the_kind_does_not_tell_the_individual : ¬ Determines kind :=
  fun h => absurd (h (true, true, true) (true, false, false) rfl) (fun e => by cases e)

/-- Law 7. The kind holds neither the fall nor the place: two of one kind may part on
    either. (The first part of al-Ghazālī I, Law 9, its two halves in the other order.) -/
theorem the_kind_holds_neither_the_fall_nor_the_place :
    ¬ Holds kind fall ∧ ¬ Holds kind place :=
  ⟨what_parts_two_registered_alike_is_not_held kind fall
     ⟨(true, false, true), (true, false, false), rfl, fun e => by cases e⟩,
   what_parts_two_registered_alike_is_not_held kind place
     ⟨(true, true, false), (true, false, false), rfl, fun e => by cases e⟩⟩

/-! ## IV · The known and the governed -/

/-- Law 8. A reading that tells every two states apart holds every thesis. (The first part
    of Hegel II, Law 9.) -/
theorem what_tells_every_particular_apart_holds_every_thesis {α : Type} (r : State → α)
    (h : Determines r) (P : State → Bool) : Holds r P :=
  fun s t e => congrArg P (h s t e)

/-- Law 9. A reading that tells every two states apart is greater than the kind: it holds
    every thesis the kind holds, and a thesis the kind does not hold. (It follows from Laws 8
    and 7; the proof takes the fall as that thesis.) -/
theorem what_tells_every_particular_apart_is_greater_than_the_kind {α : Type} (k : State → α)
    (h : Determines k) : Greater k kind :=
  ⟨fun P _ => what_tells_every_particular_apart_holds_every_thesis k h P,
   ⟨fall, what_tells_every_particular_apart_holds_every_thesis k h fall,
    the_kind_holds_neither_the_fall_nor_the_place.1⟩⟩

/-- Law 10. Two readings that tell apart the same pairs of states hold the same theses. -/
theorem one_reading_does_not_split {α β : Type} (k : State → α) (g : State → β)
    (h : TellAlike k g) (P : State → Bool) : Holds k P ↔ Holds g P :=
  ⟨fun hk s t e => hk s t ((h s t).2 e), fun hg s t e => hg s t ((h s t).1 e)⟩

/-- Law 11. Where a reading tells every two states apart and another leaves a thesis
    unheld, the two are not one reading: to know every particular and leave one ungoverned
    takes two readings. -/
theorem the_split_takes_two_readings {α β : Type} (k : State → α) (g : State → β)
    (hk : Determines k) (P : State → Bool) (hg : ¬ Holds g P) : ¬ TellAlike k g :=
  fun h => hg ((one_reading_does_not_split k g h P).1
    (what_tells_every_particular_apart_holds_every_thesis k hk P))

/-- Law 12. A rule that reads the governed from the known, with everything known, leaves
    nothing ungoverned: where one thing is ungoverned and everything known, the rule fails. -/
theorem knowing_taken_as_proof_proves_too_much {T : Type} (K G : T → Prop)
    (all : ∀ x : T, K x) (leaf : T) (h : ¬ G leaf) : ¬ ∀ x : T, K x → G x :=
  fun rule => h (rule leaf (all leaf))

/-! ## V · Chance, the written and the city -/

/-- Law 13. The empty reading holds neither the fall nor the kind: a governing that
    registers nothing holds neither. -/
theorem pure_chance_holds_no_fall : ¬ Holds none fall ∧ ¬ Holds none kind :=
  ⟨fun h => absurd ((emptiness_holds_only_the_trivial fall).1 h (false, false, true)
      (false, false, false)) (fun e => by cases e),
   fun h => none_loses_the_imprint.2 h⟩

/-- Law 14. The whole holds the fall, and the fall still parts two states: to be held is
    not to be made the same in every state. -/
theorem the_written_fall_still_parts_two_states :
    Holds three fall ∧ fall (false, false, true) ≠ fall (false, false, false) :=
  ⟨three_holds_every_thesis fall, fun e => by cases e⟩

/-- Law 15. The place is held by the whole, not held by the kind, and not read from it:
    the thesis of the place, which parts two of one kind, the kind does not hold. (Its third part is
    al-Ghazālī I, Law 7, the third negation of its second part.) -/
theorem the_city_is_not_the_kind :
    Holds three place ∧ ¬ Holds kind place ∧ ¬ ReadFrom place kind :=
  ⟨three_holds_every_thesis place, the_kind_holds_neither_the_fall_nor_the_place.2,
   fun hr => the_kind_holds_neither_the_fall_nor_the_place.2
     (what_is_read_from_the_kind_the_kind_holds place hr)⟩

/-- Law 16. The leaf known is not left to chance: a reading that tells every two states
    apart holds the fall; the empty reading and the kind do not; it is greater than the
    kind; and every reading that leaves the fall unheld is a second reading, not it. -/
theorem the_known_leaf_is_not_left_to_chance {α : Type} (k : State → α) (hk : Determines k) :
    Holds k fall ∧ ¬ Holds none fall ∧ ¬ Holds kind fall ∧ Greater k kind ∧
    (∀ {β : Type} (g : State → β), ¬ Holds g fall → ¬ TellAlike k g) :=
  ⟨what_tells_every_particular_apart_holds_every_thesis k hk fall,
   pure_chance_holds_no_fall.1,
   the_kind_holds_neither_the_fall_nor_the_place.1,
   what_tells_every_particular_apart_is_greater_than_the_kind k hk,
   fun g hg => the_split_takes_two_readings k g hk fall hg⟩

end MaimonidesProvidence

#print axioms MaimonidesProvidence.deeper_adds_nothing
#print axioms MaimonidesProvidence.three_holds_every_thesis
#print axioms MaimonidesProvidence.none_loses_the_imprint
#print axioms MaimonidesProvidence.emptiness_holds_only_the_trivial
#print axioms MaimonidesProvidence.it_is_not_nothing
#print axioms MaimonidesProvidence.one_instance_refutes_a_universal_negative
#print axioms MaimonidesProvidence.not_found_is_not_absent
#print axioms MaimonidesProvidence.what_parts_two_registered_alike_is_not_held
#print axioms MaimonidesProvidence.the_kind_holds_what_the_kind_fixes
#print axioms MaimonidesProvidence.what_is_read_from_the_kind_the_kind_holds
#print axioms MaimonidesProvidence.the_kind_does_not_tell_the_individual
#print axioms MaimonidesProvidence.the_kind_holds_neither_the_fall_nor_the_place
#print axioms MaimonidesProvidence.what_tells_every_particular_apart_holds_every_thesis
#print axioms MaimonidesProvidence.what_tells_every_particular_apart_is_greater_than_the_kind
#print axioms MaimonidesProvidence.one_reading_does_not_split
#print axioms MaimonidesProvidence.the_split_takes_two_readings
#print axioms MaimonidesProvidence.knowing_taken_as_proof_proves_too_much
#print axioms MaimonidesProvidence.pure_chance_holds_no_fall
#print axioms MaimonidesProvidence.the_written_fall_still_parts_two_states
#print axioms MaimonidesProvidence.the_city_is_not_the_kind
#print axioms MaimonidesProvidence.the_known_leaf_is_not_left_to_chance
