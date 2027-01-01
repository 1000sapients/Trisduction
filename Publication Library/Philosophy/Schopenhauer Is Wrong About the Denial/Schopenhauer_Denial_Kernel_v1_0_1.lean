/-
  Schopenhauer_Denial_Kernel.lean
  The kernel of "Schopenhauer Is Wrong About the Denial. The Way Out of Toil Is Not
  Nothing.", the third of three papers on Arthur Schopenhauer.
  Core Lean 4.19.0. No import, no axiom, no proof left open.

  The state and its three axes are carried from Reason Is the Gift, whose state is
  Indictment I's: the imprint (L1), what stands, on which the paper reads the made as made
  and the very good said of it; the impression (L2), which the paper reads only as the
  address, what is turned from one to another: a comfort, an assent, a call back, an ease
  given to the one addressed; it sets no world and no knowing on it; the kinetics (L3),
  the act that binds the one to the other, on which the paper reads the toil and the
  striving. That each axis is one bit is Indictment I's premise, carried here.
  A reading sends a state to what it registers; a thesis is a yes-or-no verdict on a
  state; a reading holds a thesis when the thesis cannot differ between two states the
  reading registers alike. A reading determines when it tells every two states apart, and
  it is constant when it registers every state alike. A reading is read from another when
  some map takes what the other registers to what it registers. One reading is greater
  than another when it holds every thesis the other holds and one more; one is purer than
  another when it refuses every thesis the other refuses and one more.

  The model has no term for Allah ﷻ, and none for a soul, a birth, a guilt, a death, a
  knowing, a peace or a time. The paper sets his sentences and the books' on the model by
  thirteen identifications, listed in its Section 3. Among them: his will to live and the
  toil read alone as the act read alone, `toil` (Laws 2, 3, 5, 8 to 11, 15, 16, 18, 20,
  21); the very good of Gen 1:31, which his page calls optimism, as the imprint read
  alone, `one` (Laws 2 and 3), and, in the pair, Laws 4 and 5; the very good and the toil
  together as `goodAndToil`, the pair, which the names of Laws 2, 3 and 5 call the book,
  and a book read whole, with the comfort it names against the toil, as the whole (Laws 2
  to 5); his dilemma of consent, with the will as the act and the consent as the address
  (Laws 6 to 8 and 22), where on the rival assignment, both horns on the consent, no law
  speaks; his denial of the will to live as the Not of the act, `denial`, a relative
  nothing in his own words (Laws 9 to 15); the address read alone, `turned`: the assent in
  Law 8, the one called back in Law 14, the ease in Law 16; the Gospel's self-denial,
  which follows the one it goes after, and the toil the books give toward the Lord, as
  the act addressed, `addressed` (Law 15); the ease set with the hardship as a state at
  which the act and the address are both yes, and a payment as the toil's Not or a
  reading read from the toil (Law 16); his last nothing, read by his own rule and his own
  pages as read from the will, the Not of the will, `denial`, or the Not of the world, his
  mirror of the will (Laws 20 and 21), and read against that rule as the empty reading,
  with his last goal as the relation purer (Laws 17 and 20); the individual his page
  calls only appearance as a reading read from the will, the one who comes alone as a
  reading that holds the address, and, of shape, the primitive of the thesis its Section
  9 reads by extension as a reading that does not, with a part of it read from it (Laws
  18 and 19); his grace, which he glosses as a way of knowing, his quietive and the
  knowing that remains in his peace, as read from the will and its denial (Laws 13 and
  14).
  Those are the paper's identifications; every law is a theorem about the model.
  Law 1 states what Gift Law 1 proved, said of a reading read from another, and is cited;
  the first half of Law 9 is what Heidegger I, Law 10, proved of every thesis, said here
  of the act. Laws 2, 3, 4, 5, 15, 18 and 23 restate, in whole or in part, laws of the
  Maimonides and Spinoza papers on readings defined alike, Laws 10 and 11 are instances
  of their laws, and Law 17 follows the pattern of one of them; the halves of Laws 5 and
  17 that rank by refusals follow from their halves that rank by what is held, by Law 23,
  and Law 24, its converse, turns them back, so the two rankings are one fact.
  The paper names each in its Section 2. Each is restated so that the file compiles alone.
-/
set_option autoImplicit false
namespace SchopenhauerDenial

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

/-- `u` is greater than `r`: it holds every thesis `r` holds, and one more. -/
def Greater {α β : Type} (u : State → α) (r : State → β) : Prop :=
  (∀ P : State → Bool, Holds r P → Holds u P) ∧ ∃ P : State → Bool, Holds u P ∧ ¬ Holds r P

/-- `u` is purer than `r`: it refuses every thesis `r` refuses, and one more. -/
def Purer {α β : Type} (u : State → α) (r : State → β) : Prop :=
  (∀ P : State → Bool, ¬ Holds r P → ¬ Holds u P) ∧ ∃ P : State → Bool, ¬ Holds u P ∧ Holds r P

/-- The readings of Reason Is the Gift: the whole, the imprint alone, none. -/
def three : State → State := fun s => s
def one : State → Bool := fun s => s.1
def none : State → Unit := fun _ => ()

/-- The three axes read as theses: the imprint, the address, the act. -/
def imprint : State → Bool := fun s => s.1
def address : State → Bool := fun s => s.2.1
def act : State → Bool := fun s => s.2.2

/-- The act read alone: the toil, and the will to live as his pages give it. -/
def toil : State → Bool := fun s => s.2.2

/-- The imprint and the act, without the address: the very good and the toil together. -/
def goodAndToil : State → Bool × Bool := fun s => (s.1, s.2.2)

/-- The address and the act, without the imprint: the act addressed. -/
def addressed : State → Bool × Bool := fun s => (s.2.1, s.2.2)

/-- The address alone: the one called back, who returns. -/
def turned : State → Bool := fun s => s.2.1

/-- The Not of the act: the denial of the will, and a payment that would cancel the toil. -/
def denial : State → Bool := fun s => !s.2.2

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

/-! ## II · One verse, or the book read whole -/

/-- Law 1. What is read from a reading holds no thesis that reading does not hold: Gift
    Law 1, said of a reading read from another, with the map quantified; cited. -/
theorem what_is_read_from_holds_no_more {α β : Type} (r : State → α) (u : State → β)
    (P : State → Bool) (h : ReadFrom r u) (hr : Holds r P) : Holds u P :=
  match h with
  | ⟨g, hg⟩ => fun s t e => hr s t ((hg s).trans ((congrArg g e).trans (hg t).symm))

/-- Law 2. The reading that holds the very good and the toil together holds the imprint and
    the act; the very good read alone does not hold the act, and the toil read alone does
    not hold the imprint. -/
theorem either_verse_alone_drops_what_the_book_holds :
    (Holds goodAndToil imprint ∧ Holds goodAndToil act) ∧
    ¬ Holds one act ∧ ¬ Holds toil imprint :=
  ⟨⟨fun s t e =>
      have h : (goodAndToil s).1 = (goodAndToil t).1 := congrArg (fun p : Bool × Bool => p.1) e
      h,
    fun s t e =>
      have h : (goodAndToil s).2 = (goodAndToil t).2 := congrArg (fun p : Bool × Bool => p.2) e
      h⟩,
   fun h => absurd (h (false, false, true) (false, false, false) rfl) (by decide),
   fun h => absurd (h (true, false, false) (false, false, false) rfl) (by decide)⟩

/-- Law 3. The reading that holds the very good and the toil together is greater than the
    very good read alone and greater than the toil read alone: it holds every thesis each
    holds, and one more. -/
theorem the_book_is_greater_than_either_verse_alone :
    Greater goodAndToil one ∧ Greater goodAndToil toil :=
  ⟨⟨fun P h => what_is_read_from_holds_no_more one goodAndToil P
      ⟨fun p : Bool × Bool => p.1, fun _ => rfl⟩ h,
    ⟨act, either_verse_alone_drops_what_the_book_holds.1.2,
     either_verse_alone_drops_what_the_book_holds.2.1⟩⟩,
   ⟨fun P h => what_is_read_from_holds_no_more toil goodAndToil P
      ⟨fun p : Bool × Bool => p.2, fun _ => rfl⟩ h,
    ⟨imprint, either_verse_alone_drops_what_the_book_holds.1.1,
     either_verse_alone_drops_what_the_book_holds.2.2⟩⟩⟩

/-- Law 4. The very good and the toil without the address do not hold the comfort named
    against the toil; the whole, which holds it, is greater than the two together. -/
theorem the_comfort_is_held_by_the_whole_and_not_by_the_pair :
    ¬ Holds goodAndToil address ∧ Greater three goodAndToil :=
  have hna : ¬ Holds goodAndToil address :=
    fun h => absurd (h (false, true, false) (false, false, false) rfl) (by decide)
  ⟨hna, ⟨fun P _ => three_holds_every_thesis P,
    ⟨address, three_holds_every_thesis address, hna⟩⟩⟩

/-- Law 5. The relation purer, the measure by refusals, ranks the toil read alone above the
    reading that holds the very good and the toil together, and that reading is the
    greater. -/
theorem the_measure_of_refusals_ranks_one_verse_above_the_book :
    (Purer toil goodAndToil ∧ ¬ Purer goodAndToil toil) ∧
    (Greater goodAndToil toil ∧ ¬ Greater toil goodAndToil) :=
  have up : ∀ P : State → Bool, Holds toil P → Holds goodAndToil P :=
    the_book_is_greater_than_either_verse_alone.2.1
  ⟨⟨⟨fun P hg ht => hg (up P ht),
     ⟨imprint, either_verse_alone_drops_what_the_book_holds.2.2,
      either_verse_alone_drops_what_the_book_holds.1.1⟩⟩,
    fun ⟨_, ⟨P, hg, ht⟩⟩ => hg (up P ht)⟩,
   ⟨the_book_is_greater_than_either_verse_alone.2,
    fun ⟨_, ⟨P, ht, hg⟩⟩ => hg (up P ht)⟩⟩

/-! ## III · The dilemma of consent -/

/-- Law 6. At the state where existence stands, is assented to, and does not issue from
    his own will, neither horn of the dilemma holds: the will is no and the assent is yes;
    so it is false that at every state either the will is yes or the assent is no. -/
theorem the_dilemma_omits_the_given_and_assented :
    (imprint (true, true, false) = true ∧ act (true, true, false) = false ∧
      address (true, true, false) = true) ∧
    ¬ (∀ s : State, act s = true ∨ address s = false) :=
  ⟨⟨rfl, rfl, rfl⟩,
   fun h => match h (true, true, false) with
     | Or.inl e => absurd e (by decide)
     | Or.inr e => absurd e (by decide)⟩

/-- Law 7. At every state where the will and the consent are one verdict, one horn of the
    dilemma holds; and the will and the consent are not one thesis. -/
theorem where_will_and_consent_are_one_the_dilemma_closes :
    (∀ s : State, act s = address s → act s = true ∨ address s = false) ∧
    ¬ (∀ s : State, act s = address s) :=
  ⟨fun s =>
     match s with
     | (_, _, true) => fun _ => Or.inl rfl
     | (_, _, false) => fun e => Or.inr e.symm,
   fun h => absurd (h (true, true, false)) (by decide)⟩

/-- Law 8. The assent is not read from the will, and the will is not read from the
    assent. -/
theorem the_assent_is_not_read_from_the_will :
    ¬ ReadFrom turned toil ∧ ¬ ReadFrom toil turned :=
  ⟨fun h => absurd (what_is_read_from_holds_no_more turned toil address h (fun _ _ e => e)
      (false, true, false) (false, false, false) rfl) (by decide),
   fun h => absurd (what_is_read_from_holds_no_more toil turned act h (fun _ _ e => e)
      (false, false, true) (false, false, false) rfl) (by decide)⟩

/-! ## IV · The denial -/

/-- Law 9. The denial of the will, the Not of the act, is read from the will, and the will
    is read from its denial: a relative nothing exchanges signs with what it negates. The
    first half is Heidegger I, Law 10, said of the act. -/
theorem the_denial_and_the_will_are_each_read_from_the_other :
    ReadFrom denial toil ∧ ReadFrom toil denial :=
  ⟨⟨fun b => !b, fun _ => rfl⟩,
   ⟨fun b => !b, fun s =>
      match s with
      | (_, _, true) => rfl
      | (_, _, false) => rfl⟩⟩

/-- Law 10. The denial of the will holds exactly the theses the will holds. -/
theorem the_denial_holds_what_the_will_holds (P : State → Bool) :
    Holds denial P ↔ Holds toil P :=
  ⟨fun h => what_is_read_from_holds_no_more denial toil P
      the_denial_and_the_will_are_each_read_from_the_other.1 h,
   fun h => what_is_read_from_holds_no_more toil denial P
      the_denial_and_the_will_are_each_read_from_the_other.2 h⟩

/-- Law 11. The denial is the will's equal: neither is greater than the other, and neither
    is purer. -/
theorem the_denial_is_the_wills_equal :
    ¬ Greater denial toil ∧ ¬ Greater toil denial ∧
    ¬ Purer denial toil ∧ ¬ Purer toil denial :=
  ⟨fun ⟨_, ⟨P, hd, ht⟩⟩ => ht ((the_denial_holds_what_the_will_holds P).1 hd),
   fun ⟨_, ⟨P, ht, hd⟩⟩ => hd ((the_denial_holds_what_the_will_holds P).2 ht),
   fun ⟨_, ⟨P, hd, ht⟩⟩ => hd ((the_denial_holds_what_the_will_holds P).2 ht),
   fun ⟨_, ⟨P, ht, hd⟩⟩ => ht ((the_denial_holds_what_the_will_holds P).1 hd)⟩

/-- Law 12. The denial is not the empty reading: it tells two states apart and holds the
    act, which the empty reading does not hold. That it is a relative nothing is the
    paper's seventh identification, not this statement. -/
theorem the_denial_is_a_relative_nothing :
    ¬ Constant denial ∧ Holds denial act ∧ ¬ Holds none act :=
  ⟨fun h => absurd (h (false, false, true) (false, false, false)) (by decide),
   (the_denial_holds_what_the_will_holds act).2 (fun _ _ e => e),
   fun h => absurd (h (false, false, true) (false, false, false) rfl) (by decide)⟩

/-- Law 13. The denial does not hold the address, and nothing read from it holds the
    address. -/
theorem the_denial_holds_no_address :
    ¬ Holds denial address ∧
    (∀ (α : Type) (g : State → α), ReadFrom g denial → ¬ Holds g address) :=
  have hna : ¬ Holds denial address :=
    fun h => absurd (h (false, true, false) (false, false, false) rfl) (by decide)
  ⟨hna, fun _ g h hg => hna (what_is_read_from_holds_no_more g denial address h hg)⟩

/-- Law 14. The one called back holds the address and is no constant reading, and it is
    not read from the denial. -/
theorem the_return_is_not_read_from_the_denial :
    Holds turned address ∧ ¬ Constant turned ∧ ¬ ReadFrom turned denial :=
  ⟨fun _ _ e => e,
   fun h => absurd (h (false, true, false) (false, false, false)) (by decide),
   fun h => the_denial_holds_no_address.2 Bool turned h (fun _ _ e => e)⟩

/-- Law 15. The act addressed holds the address and the act; it is greater than the will
    read alone and greater than the denial. -/
theorem the_self_denial_that_follows_is_greater_than_the_denial :
    (Holds addressed address ∧ Holds addressed act) ∧
    Greater addressed toil ∧ Greater addressed denial :=
  have ha : Holds addressed address := fun s t e => congrArg (fun p : Bool × Bool => p.1) e
  have hc : Holds addressed act := fun s t e => congrArg (fun p : Bool × Bool => p.2) e
  have up : ∀ P : State → Bool, Holds toil P → Holds addressed P :=
    fun P h => what_is_read_from_holds_no_more toil addressed P
      ⟨fun p : Bool × Bool => p.2, fun _ => rfl⟩ h
  have hnt : ¬ Holds toil address :=
    fun h => absurd (h (false, true, false) (false, false, false) rfl) (by decide)
  ⟨⟨ha, hc⟩,
   ⟨up, ⟨address, ha, hnt⟩⟩,
   ⟨fun P h => up P ((the_denial_holds_what_the_will_holds P).1 h),
    ⟨address, ha, the_denial_holds_no_address.1⟩⟩⟩

/-- Law 16. The ease is set with the hardship: at one state both are yes, so the ease is not
    the Not of the toil; and the ease is not read from the toil. -/
theorem the_ease_is_set_with_the_hardship_and_is_not_its_not :
    (act (false, true, true) = true ∧ address (false, true, true) = true) ∧
    ¬ (∀ s : State, address s = !(act s)) ∧ ¬ ReadFrom turned toil :=
  ⟨⟨rfl, rfl⟩,
   fun h => absurd (h (false, true, true)) (by decide),
   the_assent_is_not_read_from_the_will.1⟩

/-- Law 17. The relation purer, the measure by refusals, ranks the empty reading above the
    whole, and the whole is the greater. -/
theorem the_measure_of_denial_ranks_the_nothing_first :
    (Purer none three ∧ ¬ Purer three none) ∧
    (Greater three none ∧ ¬ Greater none three) :=
  ⟨⟨⟨fun P h3 => absurd (three_holds_every_thesis P) h3,
     ⟨imprint, none_loses_the_imprint.2, three_holds_every_thesis imprint⟩⟩,
    fun ⟨_, ⟨P, h3, _⟩⟩ => h3 (three_holds_every_thesis P)⟩,
   ⟨⟨fun P _ => three_holds_every_thesis P,
     ⟨imprint, three_holds_every_thesis imprint, none_loses_the_imprint.2⟩⟩,
    fun ⟨_, ⟨P, _, h3⟩⟩ => h3 (three_holds_every_thesis P)⟩⟩

/-! ## V · The person -/

/-- Law 18. Whatever is read from the will alone does not hold the address. -/
theorem what_is_read_from_the_will_alone_is_not_addressed (α : Type) (g : State → α)
    (h : ReadFrom g toil) : ¬ Holds g address :=
  fun hg => absurd (what_is_read_from_holds_no_more g toil address h hg
    (false, true, false) (false, false, false) rfl) (by decide)

/-- Law 19. A reading that holds the address is read from no source that does not hold
    it. -/
theorem the_one_addressed_is_read_from_no_source_without_the_address
    (α β : Type) (u : State → β) (g : State → α)
    (hu : ¬ Holds u address) (hg : Holds g address) : ¬ ReadFrom g u :=
  fun h => hu (what_is_read_from_holds_no_more g u address h hg)

/-! ## VI · The last nothing -/

/-- Law 20. His last nothing holds no address on either reading: read as the empty reading,
    it does not hold the address, and purer ranks it above the whole; read as the Not of the
    will, it does not hold the address and holds exactly the theses the will holds; and the
    will itself does not hold the address. -/
theorem the_last_nothing_holds_no_address_on_either_horn :
    (¬ Holds none address ∧ Purer none three) ∧
    (¬ Holds denial address ∧ (∀ P : State → Bool, Holds denial P ↔ Holds toil P)) ∧
    ¬ Holds toil address :=
  ⟨⟨fun h => absurd ((emptiness_holds_only_the_trivial address).1 h (false, true, false)
        (false, false, false)) (by decide),
     the_measure_of_denial_ranks_the_nothing_first.1.1⟩,
   ⟨the_denial_holds_no_address.1, the_denial_holds_what_the_will_holds⟩,
   what_is_read_from_the_will_alone_is_not_addressed Bool toil ⟨fun b => b, fun _ => rfl⟩⟩

/-! ## VII · The Not of the will's mirror, the meeting of the horns, and the two measures -/

/-- Law 21. The Not of whatever is read from the will is read from the will, holds no thesis
    the will does not hold, and does not hold the address. -/
theorem the_not_of_what_is_read_from_the_will_holds_no_address (w : State → Bool)
    (h : ReadFrom w toil) :
    ReadFrom (fun s => !(w s)) toil ∧
    (∀ P : State → Bool, Holds (fun s => !(w s)) P → Holds toil P) ∧
    ¬ Holds (fun s => !(w s)) address :=
  match h with
  | ⟨g, hg⟩ =>
    have hr : ReadFrom (fun s => !(w s)) toil :=
      ⟨fun b => !(g b), fun s => congrArg (fun b => !b) (hg s)⟩
    ⟨hr, fun P hp => what_is_read_from_holds_no_more (fun s => !(w s)) toil P hr hp,
     what_is_read_from_the_will_alone_is_not_addressed Bool (fun s => !(w s)) hr⟩

/-- Law 22. At the state where the will is yes and the consent is no, both horns of the
    dilemma hold; and at every state where the will and the consent are one verdict, the
    two horns do not both hold. -/
theorem the_horns_meet_where_will_and_consent_part :
    (act (false, false, true) = true ∧ address (false, false, true) = false) ∧
    (∀ s : State, act s = address s → ¬ (act s = true ∧ address s = false)) :=
  ⟨⟨rfl, rfl⟩,
   fun _ e h => absurd (h.1.symm.trans (e.trans h.2)) (by decide)⟩

/-- Law 23. What is greater than a reading has that reading purer than it, and is not
    itself the purer: the measure by refusals ranks each pair the measure by what is held
    ranks, the other way. Its first part is the second and third parts of Spinoza VI,
    Law 6, said with the relation purer. -/
theorem the_greater_has_the_lesser_for_the_purer {α β : Type} (u : State → α)
    (r : State → β) (h : Greater u r) : Purer r u ∧ ¬ Purer u r :=
  ⟨⟨fun P hu hr => hu (h.1 P hr),
    match h.2 with
    | ⟨P, hu, hr⟩ => ⟨P, hr, hu⟩⟩,
   fun hp => match hp.2 with
    | ⟨P, hu, hr⟩ => hu (h.1 P hr)⟩

/-- Law 24. What is purer than a reading has that reading greater than it: the converse of
    Law 23, so the measure by refusals ranks a pair only where the measure by what is held
    ranks it the other way. -/
theorem the_purer_has_the_other_for_the_greater {α β : Type} (u : State → α)
    (r : State → β) (h : Purer r u) : Greater u r :=
  ⟨fun P hr s t e =>
    match hs : P s, ht : P t with
    | true, true => rfl
    | false, false => rfl
    | true, false =>
      absurd hr (h.1 P (fun hu => absurd ((hs.symm.trans (hu s t e)).trans ht) (by decide)))
    | false, true =>
      absurd hr (h.1 P (fun hu => absurd ((hs.symm.trans (hu s t e)).trans ht) (by decide))),
   match h.2 with
   | ⟨P, hr, hu⟩ => ⟨P, hu, hr⟩⟩

end SchopenhauerDenial

#print axioms SchopenhauerDenial.deeper_adds_nothing
#print axioms SchopenhauerDenial.three_holds_every_thesis
#print axioms SchopenhauerDenial.none_loses_the_imprint
#print axioms SchopenhauerDenial.emptiness_holds_only_the_trivial
#print axioms SchopenhauerDenial.it_is_not_nothing
#print axioms SchopenhauerDenial.what_is_read_from_holds_no_more
#print axioms SchopenhauerDenial.either_verse_alone_drops_what_the_book_holds
#print axioms SchopenhauerDenial.the_book_is_greater_than_either_verse_alone
#print axioms SchopenhauerDenial.the_comfort_is_held_by_the_whole_and_not_by_the_pair
#print axioms SchopenhauerDenial.the_measure_of_refusals_ranks_one_verse_above_the_book
#print axioms SchopenhauerDenial.the_dilemma_omits_the_given_and_assented
#print axioms SchopenhauerDenial.where_will_and_consent_are_one_the_dilemma_closes
#print axioms SchopenhauerDenial.the_assent_is_not_read_from_the_will
#print axioms SchopenhauerDenial.the_denial_and_the_will_are_each_read_from_the_other
#print axioms SchopenhauerDenial.the_denial_holds_what_the_will_holds
#print axioms SchopenhauerDenial.the_denial_is_the_wills_equal
#print axioms SchopenhauerDenial.the_denial_is_a_relative_nothing
#print axioms SchopenhauerDenial.the_denial_holds_no_address
#print axioms SchopenhauerDenial.the_return_is_not_read_from_the_denial
#print axioms SchopenhauerDenial.the_self_denial_that_follows_is_greater_than_the_denial
#print axioms SchopenhauerDenial.the_ease_is_set_with_the_hardship_and_is_not_its_not
#print axioms SchopenhauerDenial.the_measure_of_denial_ranks_the_nothing_first
#print axioms SchopenhauerDenial.what_is_read_from_the_will_alone_is_not_addressed
#print axioms SchopenhauerDenial.the_one_addressed_is_read_from_no_source_without_the_address
#print axioms SchopenhauerDenial.the_last_nothing_holds_no_address_on_either_horn
#print axioms SchopenhauerDenial.the_not_of_what_is_read_from_the_will_holds_no_address
#print axioms SchopenhauerDenial.the_horns_meet_where_will_and_consent_part
#print axioms SchopenhauerDenial.the_greater_has_the_lesser_for_the_purer
#print axioms SchopenhauerDenial.the_purer_has_the_other_for_the_greater
