/-
  Nietzsche_Good_Kernel.lean
  The kernel of "Nietzsche Is Wrong About Good and Evil. The Good Was Told, Not
  Invented.", the sixth of six papers on Kierkegaard and Nietzsche, the third on
  Nietzsche.
  Core Lean 4.19.0. No import, no axiom, no proof left open.

  The state and its three axes are carried from Reason Is the Gift, whose state is
  Indictment I's: the imprint (L1), what stands; the impression (L2), what the real
  makes on the one who knows, the axis on which the paper reads the address, what is
  told and heard in the world; the kinetics (L3), the act that binds the one to the other, the axis
  on which the paper reads the doing and its force. That each axis is one bit, and
  that every state exists, are Indictment I's two premises, carried here.
  A reading sends a state to what it registers; a thesis is a reading to yes or no; a
  reading holds a thesis when the thesis cannot differ between two states the reading
  registers alike. A reading determines when it tells every two states apart, and
  it is constant when it registers every state alike. A reading is read from another when
  some map takes what the other registers to what it registers. One reading is greater
  than another when it holds every thesis the other holds and one more; one is purer than
  another when it refuses every thesis the other refuses and one more. Two readings agree
  in name only when every thesis both hold says the same of every state; they are alike
  when some thesis both hold tells two states apart. No law here uses constancy,
  agreement in name only or likeness; they are defined with the model.

  The model has no term for Allah ﷻ, and none for a master, a slave, a soul, a people,
  a prophet or a teller; the readings named `strength`, `resentment`, `told` and
  `hearer` are maps on the states, named for what the paper sets on them. The paper
  sets his sentences and the Book's on the model by twelve identifications, listed in
  its Section 3 with the sections that use each and the laws the paper applies through
  each; that list is the one map of them, and where this header names what ten of them
  set on the model, the list governs. His noble valuation, the good of those who felt themselves and their doing as
  good, and his quantum of force that is nothing but its doing, as the reading
  `strength`, which registers the act alone; his slave valuation, the No to an outside
  and the reversal of the value-positing glance, as the reading `resentment`, the
  reversal of `strength`; a value born of a valuation, and a name of a value coined from
  it, as a reading read from it; to call evil good and good evil, and his revaluation,
  as the reversal of a thesis or of a reading; what stands, the deed as it is under the
  verdict, as the imprint; the good told to the man, what is good and that it was told,
  as the reading `told`, which registers what stands and the address and leaves the
  doing to the hearer; the good laid in the soul as the imprint read alone, the map
  `one`, which is the map `imprint` read as a reading where the fifth reads it as a
  thesis, as `strength` is the map `act`; the one who hears and does as the reading `hearer`, which registers the address and the act; a
  measure that ranks by self-positing, which needs no one's approval, as the measure by
  refusals; and his refusal to impute the deed to the doer, that the right to impute to
  the bird of prey that it is a bird of prey is gained by revenge (GM I §13, 27), as a
  thesis that says no at every state. Those are the paper's identifications; every law is a
  theorem about the model. No reading of the model is set for Allah ﷻ:
  the good told is what is told, never the Teller, and His telling is read at TEXT on
  the verses.
  Law 1 states what Gift Law 1 proved, said of a reading read from another, as Law 1 of
  Spinoza Is Wrong About God and Law 1 of Schopenhauer Is Wrong About the World state
  it; Law 2 is Law 2 of Spinoza Is Wrong About God, and Law 4 of Hegel Is Wrong About
  the Living (Hegel III), said of readings; the first conjunct of Law 3 is the first conjunct of Heidegger I, Law 10;
  Law 4 is Schopenhauer III (Denial), Laws 9 and 10, whose `toil` and `denial` are
  `strength` and `resentment`; Law 5 is Maimonides II, Law 12, its sides exchanged; the
  first three conjuncts of Law 7 are Spinoza VI (Freedom), Law 1, whose `stone` is
  `strength`, and Maimonides I, Law 3, whose `act` is `strength`; the first and third
  conjuncts of Law 9 are Maimonides I, Law 6 and the first part of its Law 4, the third
  also Spinoza VI, Law 3, and Schopenhauer III, Law 18; the first conjunct of Law 10, and
  the address in its second, are the second conjuncts of Schopenhauer III, Laws 12 and
  13; the second and third conjuncts of Law 11 are the first conjunct of Gift Law 6 and
  the second conjunct of Gift Law 5; the first conjunct of Law 15 is the second conjunct
  of Gift Law 2, and its second an instance of Hegel III, Law 11; Law 16 is Maimonides I,
  Law 5 and the first conjunct of its Law 8, whose `voice` is `hearer`, with
  Schopenhauer III, Law 15; the first conjunct of Law 18 is Gift Law 10 in another form;
  the last conjunct of Law 19 is the second conjunct of Gift Law 7. Law 17 is built here
  in the form of Law 6 of Spinoza Is Wrong About God, on other readings, as Law 13 of
  Schopenhauer Is Wrong About the World is. The reading `told` is the reading `two` of
  Reason Is the Gift and the reading `shown` of Schopenhauer Is Wrong About the World;
  the reading `hearer` is the reading `voice` of Spinoza Is Wrong About God and of
  Maimonides I, and the reading `hearer` of Spinoza VI. Laws 6, 8, 12, 13, 14 and 20
  are this paper's. Each law is restated so that the file compiles alone, and the paper
  cites them.
-/
set_option autoImplicit false
namespace NietzscheGood

abbrev State := Bool × Bool × Bool

/-- A reading holds a thesis: equal registration forces an equal yes or no. -/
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

/-- `a` agrees with `b` in name only: every thesis both hold says the same of every state. -/
def NameOnly {α β : Type} (a : State → α) (b : State → β) : Prop :=
  ∀ P : State → Bool, Holds a P → Holds b P → ∀ s t : State, P s = P t

/-- `a` is alike with `b`: some thesis both hold tells two states apart. -/
def Alike {α β : Type} (a : State → α) (b : State → β) : Prop :=
  ∃ P : State → Bool, Holds a P ∧ Holds b P ∧ ∃ s t : State, P s ≠ P t

/-- The readings of Reason Is the Gift: the whole, the imprint alone, none. -/
def three : State → State := fun s => s
def one : State → Bool := fun s => s.1
def none : State → Unit := fun _ => ()

/-- The three axes read as theses: the imprint, the address, the act. -/
def imprint : State → Bool := fun s => s.1
def address : State → Bool := fun s => s.2.1
def act : State → Bool := fun s => s.2.2

/-- The act alone, the doing and its force: the reading the paper calls `strength`. -/
def strength : State → Bool := fun s => s.2.2

/-- The reversal of the act alone: the reading the paper calls `resentment`. -/
def resentment : State → Bool := fun s => !s.2.2

/-- What stands and the address, without the act: the reading the paper calls `told`. -/
def told : State → Bool × Bool := fun s => (s.1, s.2.1)

/-- The address and the act, without what stands: the reading the paper calls `hearer`. -/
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

/-! ## II · One name and its reversal -/

/-- Law 1. What is read from a reading holds no thesis that reading does not hold: Gift
    Law 1, said of a reading read from another, with the map quantified; cited. -/
theorem what_is_read_from_holds_no_more {α β : Type} (r : State → α) (u : State → β)
    (P : State → Bool) (h : ReadFrom r u) (hr : Holds r P) : Holds u P :=
  match h with
  | ⟨g, hg⟩ => fun s t e => hr s t ((hg s).trans ((congrArg g e).trans (hg t).symm))

/-- Law 2. Two readings, each read from the other, hold exactly the same theses: one name,
    and no thesis is held by the one and not by the other; cited. -/
theorem one_name_holds_the_same_theses {α β : Type} (g : State → α) (n : State → β)
    (h1 : ReadFrom g n) (h2 : ReadFrom n g) (P : State → Bool) : Holds g P ↔ Holds n P :=
  ⟨fun hg => what_is_read_from_holds_no_more g n P h1 hg,
   fun hn => what_is_read_from_holds_no_more n g P h2 hn⟩

/-- Law 3. A reading to yes or no and its reversal are each read from the other, and hold
    exactly the same theses: a reversal is one name with what it reverses. -/
theorem a_reversal_is_one_name_with_what_it_reverses (r : State → Bool) :
    ReadFrom (fun s => !(r s)) r ∧ ReadFrom r (fun s => !(r s)) ∧
    ∀ P : State → Bool, Holds (fun s => !(r s)) P ↔ Holds r P :=
  have h1 : ReadFrom (fun s => !(r s)) r := ⟨fun b => !b, fun _ => rfl⟩
  have h2 : ReadFrom r (fun s => !(r s)) :=
    ⟨fun b => !b, fun s => @Bool.casesOn (fun b => b = !!b) (r s) rfl rfl⟩
  ⟨h1, h2, fun P => one_name_holds_the_same_theses (fun s => !(r s)) r h1 h2 P⟩

/-- Law 4. `resentment` and `strength` are each read from the other and hold exactly the
    same theses: the two valuations are one name. -/
theorem the_two_moralities_are_one_name :
    ReadFrom resentment strength ∧ ReadFrom strength resentment ∧
    ∀ P : State → Bool, Holds resentment P ↔ Holds strength P :=
  a_reversal_is_one_name_with_what_it_reverses strength

/-- Law 5. A thesis and its reversal are held by exactly the same readings: to call the
    one the other changes nothing a reading can tell. -/
theorem a_thesis_and_its_reversal_are_held_by_the_same_readings {α : Type} (r : State → α)
    (P : State → Bool) : Holds r P ↔ Holds r (fun s => !(P s)) :=
  ⟨fun h s t e => congrArg (fun b => !b) (h s t e),
   fun h s t e =>
     have k : (!!(P s)) = (!!(P t)) := congrArg (fun b => !b) (h s t e)
     (@Bool.casesOn (fun b => b = !!b) (P s) rfl rfl).trans
       (k.trans (@Bool.casesOn (fun b => b = !!b) (P t) rfl rfl).symm)⟩

/-- Law 6. Whatever is read from the reversal of a reading holds no thesis that reading
    does not hold: a revaluation holds no more than what it reverses. -/
theorem a_revaluation_holds_no_more_than_what_it_reverses (r : State → Bool) {α : Type}
    (v : State → α) (h : ReadFrom v (fun s => !(r s))) (P : State → Bool)
    (hv : Holds v P) : Holds r P :=
  ((a_reversal_is_one_name_with_what_it_reverses r).2.2 P).mp
    (what_is_read_from_holds_no_more v (fun s => !(r s)) P h hv)

/-! ## III · Strength -/

/-- Law 7. `strength` holds the act, and holds neither what stands nor the address; it does
    not determine. -/
theorem strength_holds_the_act_and_not_what_stands :
    Holds strength act ∧ ¬ Holds strength imprint ∧ ¬ Holds strength address ∧
    ¬ Determines strength :=
  ⟨fun _ _ e => e,
   fun h => absurd (h (true, false, false) (false, false, false) rfl) (by decide),
   fun h => absurd (h (false, true, false) (false, false, false) rfl) (by decide),
   fun h => absurd (h (true, false, false) (false, false, false) rfl) (by decide)⟩

/-- Law 8. Every thesis `strength` holds says the same of two states that differ in what
    stands alone: what it calls so in itself does not see what stands. -/
theorem the_positers_in_itself_is_blind_to_what_stands (P : State → Bool)
    (h : Holds strength P) (b c : Bool) : P (true, b, c) = P (false, b, c) :=
  h (true, b, c) (false, b, c) rfl

/-- Law 9. Whatever is read from `strength` holds no thesis `strength` does not hold, and
    holds neither what stands nor the address. -/
theorem what_is_read_from_strength_holds_no_more_than_strength {α : Type} (v : State → α)
    (h : ReadFrom v strength) :
    (∀ P : State → Bool, Holds v P → Holds strength P) ∧ ¬ Holds v imprint ∧
    ¬ Holds v address :=
  ⟨fun P hv => what_is_read_from_holds_no_more v strength P h hv,
   fun hv => strength_holds_the_act_and_not_what_stands.2.1
     (what_is_read_from_holds_no_more v strength imprint h hv),
   fun hv => strength_holds_the_act_and_not_what_stands.2.2.1
     (what_is_read_from_holds_no_more v strength address h hv)⟩

/-- Law 10. `resentment` holds the act; whatever is read from it holds neither what stands
    nor the address: the value born of the reversal does not hold what stands. -/
theorem the_value_born_of_resentment_holds_not_what_stands :
    Holds resentment act ∧
    ∀ {α : Type} (v : State → α), ReadFrom v resentment →
      ¬ Holds v imprint ∧ ¬ Holds v address :=
  ⟨(the_two_moralities_are_one_name.2.2 act).mpr strength_holds_the_act_and_not_what_stands.1,
   fun v h =>
     ⟨fun hv => strength_holds_the_act_and_not_what_stands.2.1
        (a_revaluation_holds_no_more_than_what_it_reverses strength v h imprint hv),
      fun hv => strength_holds_the_act_and_not_what_stands.2.2.1
        (a_revaluation_holds_no_more_than_what_it_reverses strength v h address hv)⟩⟩

/-! ## IV · The good told -/

/-- Law 11. `told` holds what stands and the address, and does not hold the act: the doing
    is left to the one who hears. -/
theorem the_good_told_holds_what_stands_and_the_address :
    Holds told imprint ∧ Holds told address ∧ ¬ Holds told act :=
  ⟨fun s t e =>
     have h : (told s).1 = (told t).1 := congrArg (fun p : Bool × Bool => p.1) e
     h,
   fun s t e =>
     have h : (told s).2 = (told t).2 := congrArg (fun p : Bool × Bool => p.2) e
     h,
   fun h => absurd (h (false, false, true) (false, false, false) rfl) (by decide)⟩

/-- Law 12. What stands and its reversal are both held by `told` and by the imprint read
    alone; `strength` does not hold what stands, and `resentment` does not hold its
    reversal. The second and fourth conjuncts are instances of Law 5. -/
theorem told_and_the_imprint_hold_what_stands_both_ways :
    Holds told imprint ∧ Holds told (fun s => !(imprint s)) ∧
    Holds one imprint ∧ Holds one (fun s => !(imprint s)) ∧
    ¬ Holds strength imprint ∧ ¬ Holds resentment (fun s => !(imprint s)) :=
  have ht : Holds told imprint := the_good_told_holds_what_stands_and_the_address.1
  have ho : Holds one imprint := none_loses_the_imprint.1
  ⟨ht, (a_thesis_and_its_reversal_are_held_by_the_same_readings told imprint).mp ht,
   ho, (a_thesis_and_its_reversal_are_held_by_the_same_readings one imprint).mp ho,
   strength_holds_the_act_and_not_what_stands.2.1,
   fun h => strength_holds_the_act_and_not_what_stands.2.1
     ((the_two_moralities_are_one_name.2.2 imprint).mp
       ((a_thesis_and_its_reversal_are_held_by_the_same_readings resentment imprint).mpr h))⟩

/-- Law 13. A reading that holds what stands is read neither from `strength` nor from
    `resentment`: a good that holds what stands is read from neither valuation. -/
theorem a_good_that_holds_what_stands_is_read_from_neither_morality {α : Type}
    (g : State → α) (h : Holds g imprint) :
    ¬ ReadFrom g strength ∧ ¬ ReadFrom g resentment :=
  ⟨fun hr => (what_is_read_from_strength_holds_no_more_than_strength g hr).2.1 h,
   fun hr => (the_value_born_of_resentment_holds_not_what_stands.2 g hr).1 h⟩

/-- Law 14. `told` is read neither from `strength` nor from `resentment`, and neither of them
    is read from `told`. -/
theorem the_good_told_is_read_from_neither_morality :
    ¬ ReadFrom told strength ∧ ¬ ReadFrom told resentment ∧
    ¬ ReadFrom strength told ∧ ¬ ReadFrom resentment told :=
  have hn := a_good_that_holds_what_stands_is_read_from_neither_morality told
    the_good_told_holds_what_stands_and_the_address.1
  ⟨hn.1, hn.2,
   fun hr => the_good_told_holds_what_stands_and_the_address.2.2
     (what_is_read_from_holds_no_more strength told act hr
       strength_holds_the_act_and_not_what_stands.1),
   fun hr => the_good_told_holds_what_stands_and_the_address.2.2
     (what_is_read_from_holds_no_more resentment told act hr
       the_value_born_of_resentment_holds_not_what_stands.1)⟩

/-- Law 15. The imprint read alone is read from `told` and from the whole, and from neither
    `strength` nor `resentment`. -/
theorem the_good_laid_is_read_from_the_good_told_and_the_whole :
    ReadFrom one told ∧ ReadFrom one three ∧
    ¬ ReadFrom one strength ∧ ¬ ReadFrom one resentment :=
  have hn := a_good_that_holds_what_stands_is_read_from_neither_morality one
    none_loses_the_imprint.1
  ⟨⟨fun p => p.1, fun _ => rfl⟩, ⟨one, fun _ => rfl⟩, hn.1, hn.2⟩

/-! ## V · The measure -/

/-- Law 16. `hearer` is greater than `strength`; `strength` is read from `hearer`, and
    `hearer` is not read from `strength`. -/
theorem the_hearer_is_greater_than_the_positer :
    Greater hearer strength ∧ ReadFrom strength hearer ∧ ¬ ReadFrom hearer strength :=
  have hr : ReadFrom strength hearer := ⟨fun p => p.2, fun _ => rfl⟩
  have ha : Holds hearer address := fun s t e =>
    have h : (hearer s).1 = (hearer t).1 := congrArg (fun p : Bool × Bool => p.1) e
    h
  ⟨⟨fun P hs => what_is_read_from_holds_no_more strength hearer P hr hs,
    ⟨address, ha, strength_holds_the_act_and_not_what_stands.2.2.1⟩⟩,
   hr,
   fun h => (what_is_read_from_strength_holds_no_more_than_strength hearer h).2.2 ha⟩

/-- Law 17. A measure that ranks by refusals ranks `strength` above `hearer`, and `hearer`
    is the greater: by the measure of self-positing the lesser stands above the greater. -/
theorem the_measure_of_self_positing_ranks_the_lesser :
    (Purer strength hearer ∧ ¬ Purer hearer strength) ∧
    (Greater hearer strength ∧ ¬ Greater strength hearer) :=
  have hg := the_hearer_is_greater_than_the_positer.1
  ⟨⟨⟨fun P nh hs => nh (hg.1 P hs),
     match hg.2 with
     | ⟨P, hh, ns⟩ => ⟨P, ns, hh⟩⟩,
    fun ⟨_, ⟨P, nh, hs⟩⟩ => nh (hg.1 P hs)⟩,
   ⟨hg, fun ⟨h, _⟩ => match hg.2 with
     | ⟨P, hh, ns⟩ => ns (h P hh)⟩⟩

/-! ## VI · The verdict -/

/-- Law 18. Every thesis the imprint read alone holds gives one verdict to two states alike
    in what stands, however they differ in the address and the act; `strength` tells two
    such states apart where the imprint does not. -/
theorem the_verdict_does_not_weigh_strength :
    (∀ P : State → Bool, Holds one P →
      ∀ a b c b' c' : Bool, P (a, b, c) = P (a, b', c')) ∧
    strength (true, false, true) ≠ strength (true, false, false) ∧
    one (true, false, true) = one (true, false, false) :=
  ⟨fun _ h a b c b' c' => h (a, b, c) (a, b', c') rfl,
   fun h => (nomatch h),
   rfl⟩

/-- Law 19. A thesis that is no at every state is held by the empty reading and by every
    reading; the imprint is not held by the empty reading: a verdict that blames no one
    reads nothing. -/
theorem a_verdict_that_blames_no_one_reads_nothing :
    (∀ P : State → Bool, (∀ s, P s = false) → Holds none P) ∧
    (∀ {α : Type} (r : State → α) (P : State → Bool), (∀ s, P s = false) → Holds r P) ∧
    ¬ Holds none imprint :=
  ⟨fun P h => (emptiness_holds_only_the_trivial P).mpr (fun s t => (h s).trans (h t).symm),
   fun _ _ h s t _ => (h s).trans (h t).symm,
   none_loses_the_imprint.2⟩

/-- Law 20. Every thesis `hearer` holds says the same of two states that differ in what
    stands alone, and `hearer` does not hold what stands: the one who hears and does is
    greater than the positer in the address, not in what stands. -/
theorem the_hearer_is_blind_to_what_stands :
    (∀ P : State → Bool, Holds hearer P → ∀ b c : Bool, P (true, b, c) = P (false, b, c)) ∧
    ¬ Holds hearer imprint :=
  ⟨fun _ h b c => h (true, b, c) (false, b, c) rfl,
   fun h => absurd (h (true, false, false) (false, false, false) rfl) (by decide)⟩

end NietzscheGood

#print axioms NietzscheGood.deeper_adds_nothing
#print axioms NietzscheGood.three_holds_every_thesis
#print axioms NietzscheGood.none_loses_the_imprint
#print axioms NietzscheGood.emptiness_holds_only_the_trivial
#print axioms NietzscheGood.it_is_not_nothing
#print axioms NietzscheGood.what_is_read_from_holds_no_more
#print axioms NietzscheGood.one_name_holds_the_same_theses
#print axioms NietzscheGood.a_reversal_is_one_name_with_what_it_reverses
#print axioms NietzscheGood.the_two_moralities_are_one_name
#print axioms NietzscheGood.a_thesis_and_its_reversal_are_held_by_the_same_readings
#print axioms NietzscheGood.a_revaluation_holds_no_more_than_what_it_reverses
#print axioms NietzscheGood.strength_holds_the_act_and_not_what_stands
#print axioms NietzscheGood.the_positers_in_itself_is_blind_to_what_stands
#print axioms NietzscheGood.what_is_read_from_strength_holds_no_more_than_strength
#print axioms NietzscheGood.the_value_born_of_resentment_holds_not_what_stands
#print axioms NietzscheGood.the_good_told_holds_what_stands_and_the_address
#print axioms NietzscheGood.told_and_the_imprint_hold_what_stands_both_ways
#print axioms NietzscheGood.a_good_that_holds_what_stands_is_read_from_neither_morality
#print axioms NietzscheGood.the_good_told_is_read_from_neither_morality
#print axioms NietzscheGood.the_good_laid_is_read_from_the_good_told_and_the_whole
#print axioms NietzscheGood.the_hearer_is_greater_than_the_positer
#print axioms NietzscheGood.the_measure_of_self_positing_ranks_the_lesser
#print axioms NietzscheGood.the_verdict_does_not_weigh_strength
#print axioms NietzscheGood.a_verdict_that_blames_no_one_reads_nothing
#print axioms NietzscheGood.the_hearer_is_blind_to_what_stands
