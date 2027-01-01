/-
  Spinoza_Freedom_Kernel.lean
  The kernel of "Spinoza Is Wrong About Freedom. The Stone Is Not the Sage."
  Core Lean 4.19.0. No import, no axiom, no proof left open.

  The state and its three axes are carried from Reason Is the Gift, whose state is
  Indictment I's: the imprint (L1), what stands; the impression (L2), what the real makes
  on the one who knows; the kinetics (L3), the act that binds the one to the other. That
  each axis is one bit is Indictment I's premise, carried here. A reading sends a state to
  what it registers; a thesis is a yes-or-no claim on a state; a reading holds a thesis
  when the thesis cannot differ between two states the reading registers alike. A reading
  determines when it tells every two states apart, and it is constant when it registers
  every state alike. A reading is read from another when some map takes what the other
  registers to what it registers; the paper reads this as being enclosed in the other, and
  as being determined by it.

  The model has no term for Allah ﷻ, and none for a will, a stone, a sage or an infant.
  The paper sets his sentences and the Book's on the model by twelve identifications,
  listed in its Section 3. Among them: the idea, his intellect, on the first axis; the
  address, the word heard and answered, on the second; the act, the striving, on the
  third. The stone of his letter as the reading of the act alone (Laws 1 to 3); its
  consciousness of its striving as a map of that act (Law 2); his sage, conscious of
  himself, of Deus and of things, as the reading of the idea and the act (Laws 4, 5 and
  18); the one addressed as the reading of the address and the act (Laws 9, 10, 12 and
  15); the will of the hearers enclosed in another will, «إلا أن يشاء الله», as a reading
  read from the whole (Laws 7 to 12 and 15), and his predetermination and the determination
  of his I P29 as that relation, being read from the whole, which is not by itself to lose
  the address (Law 20); his cause determined by another cause, and so
  on to infinity, as a chain of readings each read from the next (Law 11); his free thing
  as a reading such that every reading it is read from is read from it (Law 19), and his
  compelled as a reading read from another that is not read from it, as every reading is
  that fails a thesis (Law 21); a will
  that is the idea, his «unum, & idem», as a reading read from the idea alone (Laws 13 and
  14); his born, ignorant of the causes and conscious of their appetite, as the stone's
  reading (Laws 1, 2 and 19); the newborn of the Book, brought out knowing nothing, as a
  reading that does not hold the idea (Law 19) and, more strongly, as a constant reading,
  and the hearing, the sights and the hearts made for it, of shape, as the three theses
  the whole holds (Laws 16, 17 and 19). Enclosure in the whole is not erasure (Laws 9, 12
  and 15); enclosure in the stone or in the idea takes the address (Laws 3 and 14). Those
  are the paper's identifications; every law is a theorem about the model. Laws 1, 5, 7,
  8, 10, 13, 14, 16 and 19 state, whole or in part, what the author's earlier kernels
  proved, and Law 18 implies a part of one of them; they are restated so that the file
  compiles alone, and the paper cites them.
-/
set_option autoImplicit false
namespace SpinozaFreedom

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

/-- One reading is greater than another: it holds every thesis the other holds, and one
    the other does not. -/
def Greater {α β : Type} (u : State → α) (r : State → β) : Prop :=
  (∀ P : State → Bool, Holds r P → Holds u P) ∧ ∃ P : State → Bool, Holds u P ∧ ¬ Holds r P

/-- The readings of Reason Is the Gift: the whole, the imprint alone, none. -/
def three : State → State := fun s => s
def one : State → Bool := fun s => s.1
def none : State → Unit := fun _ => ()

/-- The imprint read alone, as a thesis: the idea. -/
def imprint : State → Bool := fun s => s.1

/-- The second axis, as a thesis: the address, the word heard and answered. -/
def address : State → Bool := fun s => s.2.1

/-- The third axis, as a thesis: the act, the striving. -/
def act : State → Bool := fun s => s.2.2

/-- The stone: the act alone. -/
def stone : State → Bool := fun s => s.2.2

/-- His sage: the idea and the act. -/
def sage : State → Bool × Bool := fun s => (s.1, s.2.2)

/-- The one addressed: the address and the act. -/
def hearer : State → Bool × Bool := fun s => (s.2.1, s.2.2)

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

/-! ## II · The stone -/

/-- Law 1. The stone holds the act, and neither the idea nor the address. (Its second part
    is the third part of Gift Law 23; its second and third parts are the third part of
    Ghazālī I, Law 9.) -/
theorem the_stone_does_not_hear :
    Holds stone act ∧ ¬ Holds stone imprint ∧ ¬ Holds stone address :=
  ⟨fun _ _ e => e,
   (fun h => nomatch h (true, false, false) (false, false, false) rfl),
   (fun h => nomatch h (false, true, false) (false, false, false) rfl)⟩

/-- Law 2. The stone conscious of its striving holds exactly what the stone holds: what it
    knows of itself is read from what it does. -/
theorem its_consciousness_adds_nothing {β : Type} (c : Bool → β) (P : State → Bool) :
    Holds (fun s => (stone s, c (stone s))) P ↔ Holds stone P :=
  ⟨fun h s t e => h s t (congrArg (fun x => (x, c x)) e),
   fun h s t e => h s t (congrArg Prod.fst e)⟩

/-- Law 3. Whatever is read from the stone, however composed, does not hold the address. -/
theorem what_is_read_from_the_stone_does_not_hear {α : Type} (r : State → α)
    (h : ReadFrom r stone) : ¬ Holds r address :=
  fun hr =>
    match h with
    | ⟨g, hg⟩ =>
      the_stone_does_not_hear.2.2 (fun s t e =>
        hr s t ((hg s).trans ((congrArg g e).trans (hg t).symm)))

/-! ## III · The sage and the measure -/

/-- Law 4. His sage is greater than the stone: it holds every thesis the stone holds, and
    one the stone does not. (The proof's witness is the idea, which his sage registers and
    the stone does not hold, Law 1.) -/
theorem the_sage_exceeds_the_stone : Greater sage stone :=
  ⟨fun _ h s t e => h s t (congrArg (fun x : Bool × Bool => x.2) e : (sage s).2 = (sage t).2),
   imprint, fun s t e => (congrArg (fun x : Bool × Bool => x.1) e : (sage s).1 = (sage t).1),
   the_stone_does_not_hear.2.1⟩

/-- Law 5. The whole is greater than his sage, and by the address: the whole holds it, the
    sage does not. (Its third part is the second part of Ghazālī I, Law 8.) -/
theorem the_whole_exceeds_his_sage_by_the_address :
    Greater three sage ∧ Holds three address ∧ ¬ Holds sage address :=
  ⟨⟨fun P _ => three_holds_every_thesis P, address, three_holds_every_thesis address,
    fun h => nomatch h (false, true, false) (false, false, false) rfl⟩,
   three_holds_every_thesis address,
   fun h => nomatch h (false, true, false) (false, false, false) rfl⟩

/-- Law 6. The greater by its own measure: it holds every thesis the lesser holds, and one
    more; and a measure that ranks by what is not held ranks the lesser above it, for the
    lesser fails every thesis the greater fails, and one the greater holds. -/
theorem the_greater_by_its_own_measure {α β : Type} (u : State → α) (r : State → β)
    (h : Greater u r) :
    (∀ P : State → Bool, Holds r P → Holds u P) ∧
    (∀ P : State → Bool, ¬ Holds u P → ¬ Holds r P) ∧
    (∃ P : State → Bool, ¬ Holds r P ∧ Holds u P) :=
  ⟨h.1, fun P hu hr => hu (h.1 P hr),
   match h.2 with
   | ⟨P, hu, hr⟩ => ⟨P, hr, hu⟩⟩

/-! ## IV · Enclosure -/

/-- Law 7. Every reading is enclosed in the whole. -/
theorem every_reading_is_enclosed_in_the_whole {α : Type} (r : State → α) :
    ReadFrom r three :=
  ⟨r, fun _ => rfl⟩

/-- Law 8. What encloses a reading holds every thesis the reading holds. -/
theorem the_enclosing_holds_what_it_encloses {α β : Type} (r : State → α) (u : State → β)
    (h : ReadFrom r u) (P : State → Bool) (hr : Holds r P) : Holds u P :=
  match h with
  | ⟨g, hg⟩ => fun s t e => hr s t ((hg s).trans ((congrArg g e).trans (hg t).symm))

/-- Law 9. Enclosure is not erasure: the one addressed is enclosed in the whole, holds the
    address, and is not constant. -/
theorem enclosure_is_not_erasure :
    ReadFrom hearer three ∧ Holds hearer address ∧ ¬ Constant hearer :=
  ⟨every_reading_is_enclosed_in_the_whole hearer,
   fun _ _ e => congrArg Prod.fst e,
   fun h => nomatch h (false, true, false) (false, false, false)⟩

/-- Law 10. The enclosed is not the enclosing: the one addressed is read from the whole, and
    the whole is not read from it. (Its second part is a part of the third part of
    Ghazālī I, Law 7, and an instance of Heidegger III, Law 13.) -/
theorem the_enclosed_is_not_the_enclosing :
    ReadFrom hearer three ∧ ¬ ReadFrom three hearer :=
  ⟨every_reading_is_enclosed_in_the_whole hearer,
   fun h =>
     match h with
     | ⟨g, hg⟩ =>
       absurd ((hg (true, false, false)).trans (hg (false, false, false)).symm)
         (fun e => by cases e)⟩

/-- Law 11. A reading determined by a cause that is determined by another is determined by
    that other, and that other holds every thesis it holds. -/
theorem determined_by_a_cause_determined_by_another {α β γ : Type} (r : State → α)
    (u : State → β) (w : State → γ) (hru : ReadFrom r u) (huw : ReadFrom u w) :
    ReadFrom r w ∧ ∀ P : State → Bool, Holds r P → Holds w P :=
  match hru, huw with
  | ⟨g, hg⟩, ⟨k, hk⟩ =>
    ⟨⟨fun x => g (k x), fun s => (hg s).trans (congrArg g (hk s))⟩,
     fun P hr => the_enclosing_holds_what_it_encloses r w
       ⟨fun x => g (k x), fun s => (hg s).trans (congrArg g (hk s))⟩ P hr⟩

/-- Law 12. The rule that a reading enclosed in another does not hold the address fails. -/
theorem the_rule_of_the_deleted_will_fails :
    ¬ (∀ r : State → Bool × Bool, ReadFrom r three → ¬ Holds r address) :=
  fun h => h hearer enclosure_is_not_erasure.1 enclosure_is_not_erasure.2.1

/-! ## V · The will that is the idea -/

/-- Law 13. The address is not read from the idea. (It is a part of the second part of
    Ghazālī I, Law 7.) -/
theorem the_address_is_not_read_from_the_idea : ¬ ReadFrom address imprint :=
  fun h =>
    match h with
    | ⟨g, hg⟩ =>
      absurd ((hg (false, true, false)).trans (hg (false, false, false)).symm)
        (fun e => by cases e)

/-- Law 14. A will read from the idea alone does not hold the address. (It follows from
    Law 8 with the second part of Gift Law 6: a reading read from the idea that held the
    address would give the imprint read alone the address, by Law 8, and that part denies
    it. Said of the imprint read alone, it is that second part.) -/
theorem a_will_that_is_the_idea_does_not_hear {α : Type} (r : State → α)
    (h : ReadFrom r imprint) : ¬ Holds r address :=
  fun hr =>
    match h with
    | ⟨g, hg⟩ =>
      absurd (hr (false, true, false) (false, false, false)
        ((hg (false, true, false)).trans (hg (false, false, false)).symm))
        (fun e => by cases e)

/-! ## VI · Enclosure in the whole and the address -/

/-- Law 15. Both enclosed in the whole, and only the one addressed hears: the one addressed
    and the stone are both read from the whole, and the one holds the address, the other
    not. Enclosure in the whole neither gives the address nor takes it away; enclosure in
    the stone (Law 3) or in the idea (Law 14) takes it. -/
theorem both_enclosed_in_the_whole_and_only_the_hearer_hears :
    (ReadFrom hearer three ∧ Holds hearer address) ∧
    (ReadFrom stone three ∧ ¬ Holds stone address) :=
  ⟨⟨enclosure_is_not_erasure.1, enclosure_is_not_erasure.2.1⟩,
   ⟨every_reading_is_enclosed_in_the_whole stone, the_stone_does_not_hear.2.2⟩⟩

/-! ## VII · The infant and the gift -/

/-- Law 16. The whole is not read from a reading that knows nothing, and such a reading is
    read from the whole. (Its first part, of a constant reading, is the third part of
    Heidegger I, Law 9; its second part is Law 7.) -/
theorem the_gift_is_not_drawn_from_knowing_nothing {β : Type} (n : State → β)
    (hn : Constant n) : ¬ ReadFrom three n ∧ ReadFrom n three :=
  ⟨fun h =>
     match h with
     | ⟨g, hg⟩ =>
       it_is_not_nothing ((hg (true, true, true)).trans
         ((congrArg g (hn (true, true, true) (false, false, false))).trans
           (hg (false, false, false)).symm)),
   every_reading_is_enclosed_in_the_whole n⟩

/-- Law 17. Each of the three is held by the whole, and none of them by the empty reading. -/
theorem each_gift_is_held_by_the_whole_and_lost_by_none :
    (Holds three imprint ∧ Holds three address ∧ Holds three act) ∧
    (¬ Holds none imprint ∧ ¬ Holds none address ∧ ¬ Holds none act) :=
  ⟨⟨three_holds_every_thesis imprint, three_holds_every_thesis address,
    three_holds_every_thesis act⟩,
   ⟨none_loses_the_imprint.2,
    (fun h => nomatch h (false, true, false) (false, false, false) rfl),
    (fun h => nomatch h (false, false, true) (false, false, false) rfl)⟩⟩

/-- Law 18. The idea and the act leave the choice either way: for every state there is a
    state with the same idea and the same act and the other address. The either way is
    relative to the idea and the act; the whole holds every thesis. (It implies the third
    conjunct of the first part of Ghazālī I, Law 7, which says in the form of a map that
    the address is not read from the idea and the act; it says more, for it gives every
    state its twin.) -/
theorem the_idea_and_the_act_leave_the_choice_either_way :
    ∀ s : State, ∃ t : State, sage t = sage s ∧ address t ≠ address s :=
  fun s =>
    match s with
    | (a, true, c) => ⟨(a, false, c), rfl, fun h => by cases h⟩
    | (a, false, c) => ⟨(a, true, c), rfl, fun h => by cases h⟩

/-! ## VIII · The newborn, the born and the free -/

/-- Law 19. A constant reading holds a thesis exactly when the thesis says the same of every
    state, and so holds none of the three; a reading that does not hold the idea does not
    give the whole; the whole is not read from the stone; and every reading a reading is
    read from is read from it exactly when the whole is read from it, and a reading the
    whole is read from determines. (Its first part says of every constant reading what
    Heidegger I, Law 1, says; its second is, of the idea, the last part of the first part
    of Heidegger II, Law 15; its third is an instance of Heidegger III, Law 13; its fourth
    ends in Heidegger I, Law 11.) -/
theorem the_born_gives_no_whole_and_the_free_gives_it :
    (∀ {β : Type} (n : State → β), Constant n →
      (∀ P : State → Bool, Holds n P ↔ ∀ s t : State, P s = P t) ∧
      ¬ Holds n imprint ∧ ¬ Holds n address ∧ ¬ Holds n act) ∧
    (∀ {α : Type} (r : State → α), ¬ Holds r imprint → ¬ ReadFrom three r) ∧
    ¬ ReadFrom three stone ∧
    (∀ {α : Type} (r : State → α),
      ((∀ (β : Type) (u : State → β), ReadFrom r u → ReadFrom u r) ↔ ReadFrom three r) ∧
      (ReadFrom three r → Determines r)) :=
  ⟨fun _ hn =>
     ⟨fun _ => ⟨fun h s t => h s t (hn s t), fun h s t _ => h s t⟩,
      (fun h => nomatch h (true, false, false) (false, false, false)
        (hn (true, false, false) (false, false, false))),
      (fun h => nomatch h (false, true, false) (false, false, false)
        (hn (false, true, false) (false, false, false))),
      (fun h => nomatch h (false, false, true) (false, false, false)
        (hn (false, false, true) (false, false, false)))⟩,
   fun r hr h => hr (the_enclosing_holds_what_it_encloses three r h imprint
     (three_holds_every_thesis imprint)),
   fun h => the_stone_does_not_hear.2.1 (the_enclosing_holds_what_it_encloses three stone h
     imprint (three_holds_every_thesis imprint)),
   fun r =>
     ⟨⟨fun h => h State three (every_reading_is_enclosed_in_the_whole r),
       fun h _ u _ => (determined_by_a_cause_determined_by_another u three r
         (every_reading_is_enclosed_in_the_whole u) h).1⟩,
      fun h =>
        match h with
        | ⟨g, hg⟩ => fun s t e => (hg s).trans ((congrArg g e).trans (hg t).symm)⟩⟩

/-! ## IX · The determination and the compelled -/

/-- Law 20. The whole is read from the whole, and it holds the address: the model's witness
    that to be determined from the whole is not by itself to lose the address. That being
    read from the whole does not force the loss is also Law 9; the stone, read from the
    whole, does not hold it (Law 15). (It is Law 7 said of the whole, joined to Gift Law 4.) -/
theorem the_whole_is_read_from_the_whole_and_holds_the_address :
    ReadFrom three three ∧ Holds three address :=
  ⟨every_reading_is_enclosed_in_the_whole three, three_holds_every_thesis address⟩

/-- Law 21. A reading that fails a thesis is compelled in his sense: it is read from the
    whole, and the whole is not read from it. (It is Laws 7 and 8 joined to Gift Law 4, and
    widens the second part of Law 19 to every thesis.) -/
theorem what_fails_a_thesis_is_compelled {α : Type} (r : State → α) (P : State → Bool)
    (h : ¬ Holds r P) : ReadFrom r three ∧ ¬ ReadFrom three r :=
  ⟨every_reading_is_enclosed_in_the_whole r,
   fun hr => h (the_enclosing_holds_what_it_encloses three r hr P (three_holds_every_thesis P))⟩

end SpinozaFreedom

#print axioms SpinozaFreedom.deeper_adds_nothing
#print axioms SpinozaFreedom.three_holds_every_thesis
#print axioms SpinozaFreedom.none_loses_the_imprint
#print axioms SpinozaFreedom.emptiness_holds_only_the_trivial
#print axioms SpinozaFreedom.it_is_not_nothing
#print axioms SpinozaFreedom.the_stone_does_not_hear
#print axioms SpinozaFreedom.its_consciousness_adds_nothing
#print axioms SpinozaFreedom.what_is_read_from_the_stone_does_not_hear
#print axioms SpinozaFreedom.the_sage_exceeds_the_stone
#print axioms SpinozaFreedom.the_whole_exceeds_his_sage_by_the_address
#print axioms SpinozaFreedom.the_greater_by_its_own_measure
#print axioms SpinozaFreedom.every_reading_is_enclosed_in_the_whole
#print axioms SpinozaFreedom.the_enclosing_holds_what_it_encloses
#print axioms SpinozaFreedom.enclosure_is_not_erasure
#print axioms SpinozaFreedom.the_enclosed_is_not_the_enclosing
#print axioms SpinozaFreedom.determined_by_a_cause_determined_by_another
#print axioms SpinozaFreedom.the_rule_of_the_deleted_will_fails
#print axioms SpinozaFreedom.the_address_is_not_read_from_the_idea
#print axioms SpinozaFreedom.a_will_that_is_the_idea_does_not_hear
#print axioms SpinozaFreedom.both_enclosed_in_the_whole_and_only_the_hearer_hears
#print axioms SpinozaFreedom.the_gift_is_not_drawn_from_knowing_nothing
#print axioms SpinozaFreedom.each_gift_is_held_by_the_whole_and_lost_by_none
#print axioms SpinozaFreedom.the_idea_and_the_act_leave_the_choice_either_way
#print axioms SpinozaFreedom.the_born_gives_no_whole_and_the_free_gives_it
#print axioms SpinozaFreedom.the_whole_is_read_from_the_whole_and_holds_the_address
#print axioms SpinozaFreedom.what_fails_a_thesis_is_compelled
