/-
  Spinoza_Scripture_Kernel.lean
  The kernel of "Spinoza Is Wrong About Scripture. The Hand Is Not the Verdict."
  Core Lean 4.19.0. No import, no axiom, no proof left open.

  The state and its three axes are carried from Reason Is the Gift, whose state is
  Indictment I's: the imprint (L1), what stands; the impression (L2), what
  the real makes on the one who knows; the kinetics (L3), the act that binds the one to the
  other. That each axis is one bit is Indictment I's premise, carried here.
  A reading sends a state to what it registers; a thesis is a yes-or-no claim on a state;
  a reading holds a thesis when the thesis cannot differ between two states the reading
  registers alike. A reading determines when it tells every two states apart, and it is
  constant when it registers every state alike. A reading is read from another when some
  map takes what the other registers to what it registers. One reading is greater than
  another when it holds every thesis the other holds, and at least one more.

  The model has no term for Allah ﷻ, and none for a scribe, a prophet, a reader or a mind.
  The paper sets his sentences and the Book's on the model by sixteen identifications,
  listed in its Section 3. Among them: the letter, what stands written, as the first axis;
  the address, who speaks to whom, as the second; the heart, what moves the hearer to do,
  as the third; a copy made by a hand as a map from state to state, faithful when it
  determines (Laws 1 to 5 and 7); a copy that drops a portion as a map that loses an axis
  (Law 6); his verdict that the Word is not in a certain number of books as a verdict on
  the books as written, and the verdict on a copy as a verdict on what it holds (Law 3);
  the use of a reader, and the verdict his Treatise reads from it, as readings
  (Laws 8, 9 and 17); the Word as his chapter XII seats it, in the mind and kept by what moves
  to devotion, as the reading of the third axis alone (Laws 10, 11, 12 and 15); the heart
  and the written read together, and the heart added to the letter (Laws 12 and 13); what
  his method of chapter VII concludes, as a reading read from the letter and its history
  alone (Law 14); and a ranking that calls the Word truer by what it is not, as a measure
  that ranks by negations (Law 16). Those are the paper's identifications; every law is a
  theorem about the model. Law 13 states, through read-from, what Gift Law 1 proves; it is
  also Hegel III Law 1, restated as Heidegger II Law 2 and Heidegger III Law 1. Law 7 is
  Hegel II Law 13. Law 8 joins Law 13 to Hegel III Law 2. Law 11 and the last two parts of
  Law 15 restate Ghazālī Law 9 (`one_kept_loses_two`) in its third part. The paper says so,
  and grades each CITED where it is used. Ghazālī Law 8 (`each_answers_for_itself`) in its
  first part and Gift Law 6 (`one_loses_the_impression`) in its second are the base cases
  of Laws 10 and 14, which extend them to every reading read from those.
-/
set_option autoImplicit false
namespace SpinozaScripture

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

/-- `u` is greater than `r`: it holds every thesis `r` holds, and at least one more. -/
def Greater {α β : Type} (u : State → α) (r : State → β) : Prop :=
  (∀ P : State → Bool, Holds r P → Holds u P) ∧ ∃ P : State → Bool, Holds u P ∧ ¬ Holds r P

/-- The readings of Reason Is the Gift: the whole, the imprint alone, none. -/
def three : State → State := fun s => s
def one : State → Bool := fun s => s.1
def none : State → Unit := fun _ => ()

/-- The imprint read alone, as a thesis. -/
def imprint : State → Bool := fun s => s.1

/-- The letter, what stands written (L1), as a thesis. -/
def letter : State → Bool := fun s => s.1

/-- The address, who speaks to whom (L2), as a thesis. -/
def address : State → Bool := fun s => s.2.1

/-- The heart, what moves the hearer to do (L3), as a thesis. -/
def heart : State → Bool := fun s => s.2.2

/-- The Word as chapter XII seats it: in the mind, kept by what moves to devotion. -/
def inTheMind : State → Bool := fun s => s.2.2

/-- On the heart and on the doorposts: the letter and the heart read together. -/
def heartAndDoor : State → Bool × Bool := fun s => (s.1, s.2.2)

/-- A reading of everything but the letter: the address and the heart. -/
def withoutTheLetter : State → Bool × Bool := fun s => (s.2.1, s.2.2)

/-- A scribe's copy: the same state written out in another order. -/
def hand : State → State := fun s => (s.2.2, s.1, s.2.1)

/-- A copy that drops a portion: the letter left blank, the rest kept. -/
def slip : State → State := fun s => (false, s.2.1, s.2.2)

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

/-- Carried, Gift Law 20. The whole tells the full state from the empty one. -/
theorem it_is_not_nothing : three (true, true, true) ≠ three (false, false, false) :=
  fun h => by cases h

/-! ## II · The hand -/

/-- Law 1. A copy made through a map that tells apart what it receives holds exactly the
    theses its source holds. -/
theorem a_faithful_hand_loses_nothing {α β : Type} (r : State → α) (g : α → β)
    (hg : ∀ x y : α, g x = g y → x = y) (P : State → Bool) :
    Holds (fun s => g (r s)) P ↔ Holds r P :=
  ⟨fun h s t e => h s t (congrArg g e), fun h s t e => h s t (hg _ _ e)⟩

/-- Law 2. A copy made by a hand, in another order, determines and holds every thesis. -/
theorem made_by_hand_and_true : Determines hand ∧ ∀ P : State → Bool, Holds hand P := by
  have hd : Determines hand := by
    intro s t e
    obtain ⟨a, b, c⟩ := s
    obtain ⟨a', b', c'⟩ := t
    have h1 : a = a' := congrArg (fun x : State => x.2.1) e
    have h2 : b = b' := congrArg (fun x : State => x.2.2) e
    have h3 : c = c' := congrArg (fun x : State => x.1) e
    rw [h1, h2, h3]
  exact ⟨hd, fun P s t e => congrArg P (hd s t e)⟩

/-- Law 3. That a copy was made by a hand decides nothing: one copy by a hand holds every
    thesis, another loses the letter. -/
theorem the_hand_is_not_the_verdict :
    (∀ P : State → Bool, Holds hand P) ∧ ¬ Holds slip letter :=
  ⟨made_by_hand_and_true.2,
   fun h => nomatch h (true, false, false) (false, false, false) rfl⟩

/-- Law 4. The rule that no copy made by a hand determines fails. -/
theorem the_rule_of_the_hand_fails : ¬ ∀ c : State → State, ¬ Determines c :=
  fun h => h hand made_by_hand_and_true.1

/-- Law 5. Two faithful copies hold the same theses, whoever made either. -/
theorem the_rule_turned_on_itself (c₁ c₂ : State → State)
    (h₁ : Determines c₁) (h₂ : Determines c₂) (P : State → Bool) :
    Holds c₁ P ↔ Holds c₂ P :=
  ⟨fun _ s t e => congrArg P (h₂ s t e), fun _ s t e => congrArg P (h₁ s t e)⟩

/-- Law 6. The slip, the copy that writes the letter blank, loses the letter and keeps the
    address and the heart, and the whole still holds the letter. -/
theorem a_portion_forgotten_is_a_portion :
    ¬ Holds slip letter ∧ Holds slip address ∧ Holds slip heart ∧ Holds three letter := by
  refine ⟨?_, ?_, ?_, three_holds_every_thesis letter⟩
  · exact fun h => nomatch h (true, false, false) (false, false, false) rfl
  · intro s t e
    have h := congrArg (fun x : State => x.2.1) e
    exact h
  · intro s t e
    have h := congrArg (fun x : State => x.2.2) e
    exact h

/-- Law 7. A copy holds every thesis exactly when it determines: to add nothing and to
    subtract nothing is to tell every two states apart. Cited: Hegel II, Law 13
    (`the_true_is_the_whole`), restated. -/
theorem neither_add_nor_subtract {α : Type} (c : State → α) :
    (∀ P : State → Bool, Holds c P) ↔ Determines c := by
  constructor
  · intro hP s t e
    have h : decide (s = s) = decide (t = s) := hP (fun x => decide (x = s)) s t e
    exact (of_decide_eq_true (h.symm.trans (decide_eq_true rfl))).symm
  · intro hd P s t e
    exact congrArg P (hd s t e)

/-! ## III · The use and the verdict -/

/-- Law 8. A verdict read from a use holds, when the use is constant, only what says the
    same of every state. (Law 13 joined to Hegel III, Law 2, `before_the_world_a_shadow`.) -/
theorem the_verdict_of_use_dies_with_the_use {α β : Type} (v : State → α) (u : State → β)
    (hv : ReadFrom v u) (hu : Constant u) (P : State → Bool) (hP : Holds v P) :
    ∀ s t : State, P s = P t := by
  obtain ⟨g, hg⟩ := hv
  intro s t
  apply hP s t
  rw [hg s, hg t, hu s t]

/-- Law 9. When the use is constant, the whole still holds the address, and the use does
    not. -/
theorem neglect_does_not_empty_the_book {β : Type} (u : State → β) (hu : Constant u) :
    Holds three address ∧ ¬ Holds u address :=
  ⟨three_holds_every_thesis address,
   fun h => nomatch h (false, true, false) (false, false, false) (hu _ _)⟩

/-! ## IV · The relocation -/

/-- Law 10. A reading read from the address and the heart alone loses the letter. Its base
    case, the address and the heart read alone, is Ghazālī Law 8 (`each_answers_for_itself`)
    in its first part. -/
theorem what_is_read_without_the_letter_loses_it {α : Type} (r : State → α)
    (hr : ReadFrom r withoutTheLetter) : ¬ Holds r letter := by
  obtain ⟨g, hg⟩ := hr
  intro h
  have e : r (true, false, false) = r (false, false, false) := by
    rw [hg (true, false, false), hg (false, false, false)]
    rfl
  exact nomatch h (true, false, false) (false, false, false) e

/-- Law 11. The Word read in the mind alone loses the address. Cited: Ghazālī Law 9
    (`one_kept_loses_two`), the second half of its third part, restated. -/
theorem the_mind_alone_loses_the_address : ¬ Holds inTheMind address :=
  fun h => nomatch h (false, true, false) (false, false, false) rfl

/-- Law 12. The letter and the heart read together are greater than the heart alone, and
    the heart alone is not greater than the two. -/
theorem the_heart_and_the_door_are_greater :
    Greater heartAndDoor inTheMind ∧ ¬ Greater inTheMind heartAndDoor := by
  have hl : ¬ Holds inTheMind letter :=
    fun h => nomatch h (true, false, false) (false, false, false) rfl
  have hd : Holds heartAndDoor letter := fun _ _ e => congrArg (fun p : Bool × Bool => p.1) e
  refine ⟨⟨?_, letter, hd, hl⟩, ?_⟩
  · intro P hP s t e
    have h := congrArg (fun p : Bool × Bool => p.2) e
    exact hP s t h
  · intro hg
    exact hl (hg.1 letter hd)

/-- Law 13. What a reading read from another holds, the other holds: what is added to a
    reading replaces nothing it held. (Gift Law 1, said through read-from.) Cited: Hegel III,
    Law 1 (`what_is_read_from_the_world_holds_no_more`), restated. -/
theorem what_is_added_replaces_nothing {α β : Type} (r : State → α) (u : State → β)
    (hr : ReadFrom r u) (P : State → Bool) (h : Holds r P) : Holds u P := by
  obtain ⟨g, hg⟩ := hr
  apply deeper_adds_nothing u g P
  intro s t e
  apply h s t
  rw [hg s, hg t]
  exact e

/-! ## V · The method -/

/-- Law 14. A reading read from the letter alone loses the address. Its base case, the
    letter read alone, is Gift Law 6 (`one_loses_the_impression`) in its second part. -/
theorem what_is_read_from_the_letter_alone_loses_the_address {α : Type} (r : State → α)
    (hr : ReadFrom r one) : ¬ Holds r address := by
  obtain ⟨g, hg⟩ := hr
  intro h
  have e : r (false, true, false) = r (false, false, false) := by
    rw [hg (false, true, false), hg (false, false, false)]
    rfl
  exact nomatch h (false, true, false) (false, false, false) e

/-- Law 15. The whole holds the letter and the address, and the Word read in the mind alone
    holds neither. (Gift Law 4 in its first two parts.) Cited: Ghazālī Law 9
    (`one_kept_loses_two`), its third part, restated in the last two. -/
theorem scripture_alone_holds_what_the_mind_loses :
    Holds three letter ∧ Holds three address ∧ ¬ Holds inTheMind letter ∧
      ¬ Holds inTheMind address :=
  ⟨three_holds_every_thesis letter, three_holds_every_thesis address,
   what_is_read_without_the_letter_loses_it inTheMind ⟨fun x => x.2, fun _ => rfl⟩,
   the_mind_alone_loses_the_address⟩

/-! ## VI · The ranking -/

/-- Law 16. A measure that ranks by negations, setting higher whatever holds fewer theses,
    ranks the heart alone above the letter and the heart read together: the lesser above
    the greater. -/
theorem a_measure_by_negations_ranks_the_lesser_higher
    (μ : ((State → Bool) → Prop) → Nat)
    (hμ : ∀ A B : (State → Bool) → Prop, (∀ P, A P → B P) → (∃ P, B P ∧ ¬ A P) →
      μ B < μ A) :
    μ (Holds heartAndDoor) < μ (Holds inTheMind) :=
  hμ (Holds inTheMind) (Holds heartAndDoor) the_heart_and_the_door_are_greater.1.1
    the_heart_and_the_door_are_greater.1.2

/-! ## VII · The verdict under neglect -/

/-- Law 17. A verdict read from a use does not hold the letter when the use is constant.
    (Law 8, said of the letter.) -/
theorem the_verdict_of_neglect_loses_the_letter {α β : Type} (v : State → α) (u : State → β)
    (hv : ReadFrom v u) (hu : Constant u) : ¬ Holds v letter :=
  fun h => nomatch the_verdict_of_use_dies_with_the_use v u hv hu letter h
    (true, false, false) (false, false, false)

end SpinozaScripture

#print axioms SpinozaScripture.deeper_adds_nothing
#print axioms SpinozaScripture.three_holds_every_thesis
#print axioms SpinozaScripture.none_loses_the_imprint
#print axioms SpinozaScripture.emptiness_holds_only_the_trivial
#print axioms SpinozaScripture.it_is_not_nothing
#print axioms SpinozaScripture.a_faithful_hand_loses_nothing
#print axioms SpinozaScripture.made_by_hand_and_true
#print axioms SpinozaScripture.the_hand_is_not_the_verdict
#print axioms SpinozaScripture.the_rule_of_the_hand_fails
#print axioms SpinozaScripture.the_rule_turned_on_itself
#print axioms SpinozaScripture.a_portion_forgotten_is_a_portion
#print axioms SpinozaScripture.neither_add_nor_subtract
#print axioms SpinozaScripture.the_verdict_of_use_dies_with_the_use
#print axioms SpinozaScripture.neglect_does_not_empty_the_book
#print axioms SpinozaScripture.what_is_read_without_the_letter_loses_it
#print axioms SpinozaScripture.the_mind_alone_loses_the_address
#print axioms SpinozaScripture.the_heart_and_the_door_are_greater
#print axioms SpinozaScripture.what_is_added_replaces_nothing
#print axioms SpinozaScripture.what_is_read_from_the_letter_alone_loses_the_address
#print axioms SpinozaScripture.scripture_alone_holds_what_the_mind_loses
#print axioms SpinozaScripture.a_measure_by_negations_ranks_the_lesser_higher
#print axioms SpinozaScripture.the_verdict_of_neglect_loses_the_letter
