/-
  Kierkegaard_Abraham_Kernel.lean
  The kernel of "Kierkegaard Is Wrong About Abraham. The Trial Was Named, and the Knife
  Was Stayed.", the second of six papers on Søren Kierkegaard and Friedrich Nietzsche.
  Core Lean 4.19.0. No import, no axiom, no proof left open.

  The state and its three axes are carried from Reason Is the Gift, whose state is
  Indictment I's: the imprint (L1), what stands, which this paper reads as the justice
  the books name; the impression (L2), which this paper reads as the address, the word
  given and answered; the kinetics (L3), the act, which this paper reads as the deed of
  the trial. That each axis is one bit, and that every state exists, are Indictment I's
  two premises, carried here.
  A reading sends a state to what it registers; a thesis is a yes-or-no verdict on a
  state; a reading holds a thesis when the thesis cannot differ between two states the
  reading registers alike. A reading determines when it tells every two states apart, and
  it is constant when it registers every state alike. A reading is read from another when
  some map takes what the other registers to what it registers. One reading is greater
  than another when it holds every thesis the other holds and one more; one is purer than
  another when it refuses every thesis the other refuses and one more. Two readings agree
  in name only when every thesis both hold says the same of every state; they are alike
  when some thesis both hold tells two states apart.

  The model has no term for Allah ﷻ, and none for a father, a son, a mountain, a knife, a
  ram, a command, a duty or a faith; the reading named `trial` is a map on the states,
  named for what the paper sets on it. The paper sets his sentences and the Book's on the
  model by twelve identifications, listed in its Section 3. Each carries the laws whose
  statements name what it sets, and for the three axes the thesis of the axis or a reading
  other than the whole that registers it; its Section 12 prints the same lists. The
  justice the books name as the imprint (Laws 2 to 6, 8, 10, 12, 19 and 20, and Gift Law
  7); the address, the word given and answered, as the second axis (Laws 2, 10, 14 to 16
  and 18 to 20); the deed of the trial as the act (Laws 2 to 6, 8, 10, 12, 15, 16 and 18
  to 20); the trial read alone, his suspension of the ethical and his silence, as the
  reading `trial`, which registers the act alone (Laws 2 to 6, 8, 10, 12, 15 and 16); the
  trial held inside the justice as the reading `held` (Laws 3, 4, 6, 8, 10, 12, 19 and
  20); the word with the deed as the reading `spoken`, and the word alone as `word` (Laws
  10, 14 to 16 and 18 to 20); the vision made true as the thesis `fulfilled`, that the
  word is given and the deed done, and the vision made true read with its doers of good as
  the thesis `rewarded`, that the justice stands, the word is given and the deed done, with
  His reward in that verse set on no reading (Laws 10 and 20); his universal, the
  ethical, as the reading `one`, the justice read alone (Law 12 and Gift Law 7); his
  suspension and his private undertaking as readings read from `trial`, and his ranking by
  what the deed oversteps as the measure by refusals (Laws 1, 5, 6, 8 and 15, and Gift Law
  1); his single one above the universal as the statement that `trial` is greater than `one`
  (Law 12); his word that says nothing as a constant reading, read from the empty reading
  (Laws 1, 14, 17 and 18, and Gift Laws 7 and 11); and his «Gud», «Herren», «Guddommen»,
  «det Absolute» and «det Guddommelige» as positions only, on which no law is set. The
  books' whole telling of the trial is read with the whole reading, the state itself, and
  that is no further identification (Laws 13 and 19). Every law is a theorem about the
  model, and no reading of the model is set for Allah ﷻ: His trying, His seeing to the
  lamb, His ransom and His reward are read at TEXT on the verses, never as a reading.
  As maps, `trial` is the `stone` of Spinoza Is Wrong About Freedom, the `drive` of
  Schopenhauer Is Wrong About the Will, the `toil` of Schopenhauer Is Wrong About the
  Denial and the `act` of Maimonides Is Wrong About the Imagery; `held` is the `sage` of
  the first, the `goodAndToil` of the third and the `nature` of Spinoza Is Wrong About
  God; `spoken` is the `voice` of that paper and of Maimonides Is Wrong About the Imagery,
  the `counsel` of the second and the `addressed` of the third; `word` is the `turned` of
  Spinoza Is Wrong About God and of the third.
  On these maps seventeen of the twenty numbered laws state,
  whole or in part or as an instance, laws of earlier papers. Law 1 states Gift Law 1,
  said of a reading read from another. The first three conjuncts of Law 2 are Law 1 of
  Spinoza Is Wrong About Freedom, and its second conjunct is the third conjunct of Gift
  Law 23. Law 3 is an instance of Laws 14 and 15 of Schopenhauer Is Wrong About the World.
  The first conjunct of Law 4 is Law 4 of Spinoza Is Wrong About Freedom and the second
  conjunct of Law 3 of Schopenhauer Is Wrong About the Denial. The second conjunct of
  Law 5 and the third conjunct of Law 8 are the second conjunct of Law 11 of Schopenhauer
  Is Wrong About the Will. Law 6 is Law 5 of Schopenhauer Is Wrong About the Denial. The
  first conjunct of Law 7 states Law 18 of Schopenhauer Is Wrong About the World, and its
  second conjunct the first conjunct of Law 11 of Spinoza Is Wrong About Freedom. Law 9
  is Heidegger I, Law 17, with read from unfolded. The first conjunct of Law 12 is the
  second conjunct of Law 2 of Schopenhauer Is Wrong About the Denial, and its fourth and
  fifth conjuncts are Law 3 of that paper. The first conjunct of Law 13 is Hegel III,
  Law 11. Law 14 is the first two conjuncts of Law 14 of Schopenhauer Is Wrong About the
  Denial. The first conjunct of Law 15 is Law 3 of Spinoza Is Wrong About Freedom and
  Law 18 of Schopenhauer Is Wrong About the Denial. The first conjunct of Law 16 is the
  first conjunct of Law 8 of Maimonides Is Wrong About the Imagery and of Law 7 of
  Schopenhauer Is Wrong About the Will, and the second conjunct of Law 15 of Schopenhauer
  Is Wrong About the Denial.
  Law 17 states Heidegger I, Law 3, and Law 18 is an instance of Heidegger I, Law 4. The
  first conjunct of Law 19 is Law 5 of Spinoza Is Wrong About God, and its last conjunct
  is the first conjunct of Law 19 of that paper. Laws 10, 11 and 20 are this paper's. Each
  is restated so that the file compiles alone, and the paper cites them.
-/
set_option autoImplicit false
namespace KierkegaardAbraham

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

/-- The deed alone, without the justice and without the word: the reading the paper calls
    `trial`. -/
def trial : State → Bool := fun s => s.2.2

/-- The justice and the deed, without the word: the reading the paper calls `held`. -/
def held : State → Bool × Bool := fun s => (s.1, s.2.2)

/-- The word and the deed, without the justice: the reading the paper calls `spoken`. -/
def spoken : State → Bool × Bool := fun s => (s.2.1, s.2.2)

/-- The word alone: the reading the paper calls `word`. -/
def word : State → Bool := fun s => s.2.1

/-- The word given and the deed done: the thesis the paper calls `fulfilled`. -/
def fulfilled : State → Bool := fun s => s.2.1 && s.2.2

/-- The justice standing, the word given and the deed done: the thesis the paper calls
    `rewarded`. -/
def rewarded : State → Bool := fun s => s.1 && s.2.1 && s.2.2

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

/-! ## II · The trial read alone -/

/-- Law 1. What is read from a reading holds no thesis that reading does not hold: Gift
    Law 1, said of a reading read from another, with the map quantified; cited. -/
theorem what_is_read_from_holds_no_more {α β : Type} (r : State → α) (u : State → β)
    (P : State → Bool) (h : ReadFrom r u) (hr : Holds r P) : Holds u P :=
  match h with
  | ⟨g, hg⟩ => fun s t e => hr s t ((hg s).trans ((congrArg g e).trans (hg t).symm))

/-- Law 2. The trial read alone holds the deed, and holds neither the justice nor the word;
    it registers alike a state in which the justice stands and one in which it does not:
    the deed alone cannot tell the trial from the murder, the names the paper gives the
    deed with the justice standing and the deed with the justice absent. (The first three
    conjuncts are Law 1 of Spinoza Is Wrong About Freedom; the second is the third
    conjunct of Gift Law 23.) -/
theorem the_deed_alone_cannot_tell_the_trial_from_the_murder :
    Holds trial act ∧ ¬ Holds trial imprint ∧ ¬ Holds trial address ∧
    ∃ s t : State, trial s = trial t ∧ imprint s ≠ imprint t :=
  ⟨fun _ _ e => e,
   fun h => absurd (h (true, false, true) (false, false, true) rfl) (by decide),
   fun h => absurd (h (false, true, true) (false, false, true) rfl) (by decide),
   ⟨(true, false, true), (false, false, true), rfl, by decide⟩⟩

/-- Law 3. The trial read alone and the trial held inside the justice are alike, and do not
    agree in name only: both hold the deed, and the deed tells two states apart; the two
    read one deed. (An instance of Laws 14 and 15 of Schopenhauer Is Wrong About the
    World.) -/
theorem the_two_readings_read_one_deed : Alike trial held ∧ ¬ NameOnly trial held :=
  have hta : Holds trial act := fun _ _ e => e
  have hha : Holds held act := fun s t e =>
    have h : (held s).2 = (held t).2 := congrArg (fun p : Bool × Bool => p.2) e
    h
  ⟨⟨act, hta, hha, ⟨(false, false, true), (false, false, false), by decide⟩⟩,
   fun hn => absurd (hn act hta hha (false, false, true) (false, false, false)) (by decide)⟩

/-! ## III · The suspension and the justice -/

/-- Law 4. `held` is greater than `trial`: it holds every thesis `trial` holds, and the
    justice; `trial` is read from `held`, and `held` is not read from `trial`. (The first
    conjunct is Law 4 of Spinoza Is Wrong About Freedom and the second conjunct of Law 3 of
    Schopenhauer Is Wrong About the Denial.) -/
theorem the_trial_held_in_justice_is_greater :
    Greater held trial ∧ ReadFrom trial held ∧ ¬ ReadFrom held trial :=
  have hr : ReadFrom trial held := ⟨fun p : Bool × Bool => p.2, fun _ => rfl⟩
  have hi : Holds held imprint := fun s t e =>
    have h : (held s).1 = (held t).1 := congrArg (fun p : Bool × Bool => p.1) e
    h
  have hn : ¬ Holds trial imprint := the_deed_alone_cannot_tell_the_trial_from_the_murder.2.1
  ⟨⟨fun P ht => what_is_read_from_holds_no_more trial held P hr ht, ⟨imprint, hi, hn⟩⟩,
   hr,
   fun h => hn (what_is_read_from_holds_no_more held trial imprint h hi)⟩

/-- Law 5. A reading that holds the justice is not read from the trial alone, and a reading
    read from the trial alone does not hold the justice: what holds the justice is not its
    suspension. (The second conjunct is the second conjunct of Law 11 of Schopenhauer Is
    Wrong About the Will.) -/
theorem what_holds_the_justice_is_not_its_suspension {α : Type} (r : State → α) :
    (Holds r imprint → ¬ ReadFrom r trial) ∧ (ReadFrom r trial → ¬ Holds r imprint) :=
  ⟨fun hi h => the_deed_alone_cannot_tell_the_trial_from_the_murder.2.1
      (what_is_read_from_holds_no_more r trial imprint h hi),
   fun h hi => the_deed_alone_cannot_tell_the_trial_from_the_murder.2.1
      (what_is_read_from_holds_no_more r trial imprint h hi)⟩

/-- Law 6. A measure that ranks by refusals ranks `trial` above `held`, and `held` is the
    greater: the measure by what the deed oversteps ranks the lesser first. (Law 5 of
    Schopenhauer Is Wrong About the Denial.) -/
theorem the_measure_of_the_suspension_ranks_the_lesser :
    (Purer trial held ∧ ¬ Purer held trial) ∧ (Greater held trial ∧ ¬ Greater trial held) :=
  have hg := the_trial_held_in_justice_is_greater.1
  ⟨⟨⟨fun P hs he => hs (hg.1 P he),
     match hg.2 with
     | ⟨P, hs, he⟩ => ⟨P, he, hs⟩⟩,
    fun ⟨_, ⟨P, hs, he⟩⟩ => hs (hg.1 P he)⟩,
   ⟨hg, fun ⟨_, ⟨P, he, hs⟩⟩ => hs (hg.1 P he)⟩⟩

/-- Law 7. Every reading is read from itself, and what is read from a reading is read from
    whatever that reading is read from: read from is reflexive and transitive. (The first
    conjunct states Law 18 of Schopenhauer Is Wrong About the World, and the second the
    first conjunct of Law 11 of Spinoza Is Wrong About Freedom.) -/
theorem read_from_is_reflexive_and_transitive {α β γ : Type} (w : State → α)
    (o : State → β) (m : State → γ) :
    ReadFrom w w ∧ (ReadFrom o w → ReadFrom m o → ReadFrom m w) :=
  ⟨⟨fun x => x, fun _ => rfl⟩,
   fun ho hm =>
     match ho, hm with
     | ⟨g, hg⟩, ⟨f, hf⟩ => ⟨fun x => f (g x), fun s => (hf s).trans (congrArg f (hg s))⟩⟩

/-- Law 8. Whatever is read from the trial alone is read from the trial held inside the
    justice, holds no thesis that reading does not hold, and does not hold the justice: the
    cut is read from what it was cut from, and adds nothing to it. (The third conjunct is
    the second conjunct of Law 11 of Schopenhauer Is Wrong About the Will.) -/
theorem the_cut_is_read_from_what_it_was_cut_from {α : Type} (r : State → α)
    (h : ReadFrom r trial) :
    ReadFrom r held ∧ (∀ P : State → Bool, Holds r P → Holds held P) ∧ ¬ Holds r imprint :=
  have hrh : ReadFrom r held :=
    (read_from_is_reflexive_and_transitive held trial r).2
      the_trial_held_in_justice_is_greater.2.1 h
  ⟨hrh, fun P hp => what_is_read_from_holds_no_more r held P hrh hp,
   (what_holds_the_justice_is_not_its_suspension r).2 h⟩

/-! ## IV · The word made true -/

/-- Law 9. A thesis that is a function of what a reading registers is held by that reading.
    (Heidegger I, Law 17, with read from unfolded.) -/
theorem a_thesis_drawn_from_a_reading_is_held {α : Type} (r : State → α) (P : State → Bool)
    (h : ∃ f : α → Bool, ∀ s, P s = f (r s)) : Holds r P :=
  match h with
  | ⟨f, hf⟩ => fun s t e => (hf s).trans ((congrArg f e).trans (hf t).symm)

/-- Law 10. The word with the deed holds that the word is given and the deed done; the deed
    alone, the word alone, and the justice with the deed do not: the vision made true is held
    by the word with the deed, and not by these three. -/
theorem the_vision_made_true_is_held_by_the_word_with_the_deed :
    Holds spoken fulfilled ∧ ¬ Holds trial fulfilled ∧ ¬ Holds word fulfilled ∧
    ¬ Holds held fulfilled :=
  ⟨a_thesis_drawn_from_a_reading_is_held spoken fulfilled
     ⟨fun p : Bool × Bool => p.1 && p.2, fun _ => rfl⟩,
   fun h => absurd (h (false, true, true) (false, false, true) rfl) (by decide),
   fun h => absurd (h (false, true, true) (false, true, false) rfl) (by decide),
   fun h => absurd (h (false, true, true) (false, false, true) rfl) (by decide)⟩

/-! ## V · The single one and the universal -/

/-- Law 11. A reading that refuses a thesis another reading holds is not greater than it. -/
theorem what_refuses_what_another_holds_is_not_greater {α β : Type} (u : State → α)
    (r : State → β) (P : State → Bool) (hr : Holds r P) (hu : ¬ Holds u P) : ¬ Greater u r :=
  fun h => hu (h.1 P hr)

/-- Law 12. The justice read alone does not hold the deed; the trial alone is not greater
    than the justice alone, nor the justice alone than the trial; and the trial held inside
    the justice is greater than each: the single one and the universal cross, and what
    holds both is above both. (The first conjunct is the second conjunct of Law 2, and the fourth
    and fifth are Law 3, of Schopenhauer Is Wrong About the Denial.) -/
theorem the_single_one_and_the_universal_cross :
    ¬ Holds one act ∧ ¬ Greater trial one ∧ ¬ Greater one trial ∧
    Greater held one ∧ Greater held trial :=
  have hoa : ¬ Holds one act := fun h =>
    absurd (h (false, false, true) (false, false, false) rfl) (by decide)
  have hro : ReadFrom one held := ⟨fun p : Bool × Bool => p.1, fun _ => rfl⟩
  have hha : Holds held act := fun s t e =>
    have h : (held s).2 = (held t).2 := congrArg (fun p : Bool × Bool => p.2) e
    h
  ⟨hoa,
   what_refuses_what_another_holds_is_not_greater trial one imprint (fun _ _ e => e)
     the_deed_alone_cannot_tell_the_trial_from_the_murder.2.1,
   what_refuses_what_another_holds_is_not_greater one trial act (fun _ _ e => e) hoa,
   ⟨fun P ho => what_is_read_from_holds_no_more one held P hro ho, ⟨act, hha, hoa⟩⟩,
   the_trial_held_in_justice_is_greater.1⟩

/-- Law 13. Every reading is read from the whole, and no reading is greater than the whole:
    no part is raised above the whole by the measure of what it holds. (The first
    conjunct is Hegel III, Law 11.) -/
theorem no_part_is_greater_than_the_whole {α : Type} (r : State → α) :
    ReadFrom r three ∧ ¬ Greater r three :=
  ⟨⟨r, fun _ => rfl⟩, fun ⟨_, ⟨P, _, hn⟩⟩ => hn (three_holds_every_thesis P)⟩

/-! ## VI · The word given and answered -/

/-- Law 14. The word holds the address, and the word is not constant: the word tells two
    states apart. (The first two conjuncts of Law 14 of Schopenhauer Is Wrong About the
    Denial.) -/
theorem the_word_holds_the_address_and_is_not_constant :
    Holds word address ∧ ¬ Constant word :=
  ⟨fun _ _ e => e, fun h => absurd (h (false, true, false) (false, false, false)) (by decide)⟩

/-- Law 15. Whatever is read from the trial alone does not hold the address, and neither the
    whole nor the word is read from the trial alone: a silence read as the whole loses the
    address. (The first conjunct is Law 3 of Spinoza Is Wrong About Freedom and Law 18 of
    Schopenhauer Is Wrong About the Denial.) -/
theorem silence_read_as_the_whole_loses_the_address {α : Type} (r : State → α)
    (h : ReadFrom r trial) :
    ¬ Holds r address ∧ ¬ ReadFrom three trial ∧ ¬ ReadFrom word trial :=
  have hta : ¬ Holds trial address := the_deed_alone_cannot_tell_the_trial_from_the_murder.2.2.1
  ⟨fun hr => hta (what_is_read_from_holds_no_more r trial address h hr),
   fun h3 => hta (what_is_read_from_holds_no_more three trial address h3
     (three_holds_every_thesis address)),
   fun hw => hta (what_is_read_from_holds_no_more word trial address hw
     the_word_holds_the_address_and_is_not_constant.1)⟩

/-- Law 16. `spoken` is greater than `trial`: it holds every thesis `trial` holds, and the
    address; `trial` is read from `spoken`, and `spoken` is not read from `trial`: speech
    held with the trial holds more than the silence. (The first conjunct is the first
    conjunct of Law 8 of Maimonides Is Wrong About the Imagery and of Law 7 of Schopenhauer
    Is Wrong About the Will, and the second conjunct of Law 15 of Schopenhauer Is Wrong
    About the Denial.) -/
theorem speech_held_with_the_trial_is_greater :
    Greater spoken trial ∧ ReadFrom trial spoken ∧ ¬ ReadFrom spoken trial :=
  have hr : ReadFrom trial spoken := ⟨fun p : Bool × Bool => p.2, fun _ => rfl⟩
  have hi : Holds spoken address := fun s t e =>
    have h : (spoken s).1 = (spoken t).1 := congrArg (fun p : Bool × Bool => p.1) e
    h
  have hn : ¬ Holds trial address := the_deed_alone_cannot_tell_the_trial_from_the_murder.2.2.1
  ⟨⟨fun P ht => what_is_read_from_holds_no_more trial spoken P hr ht, ⟨address, hi, hn⟩⟩,
   hr,
   fun h => hn (what_is_read_from_holds_no_more spoken trial address h hi)⟩

/-- Law 17. Whatever is read from a reading that registers every state alike registers every
    state alike. (The statement of Heidegger I, Law 3.) -/
theorem what_is_read_from_a_constant_is_constant {α β : Type} (r : State → α)
    (n : State → β) (hn : Constant n) (h : ReadFrom r n) : Constant r :=
  match h with
  | ⟨g, hg⟩ => fun s t => (hg s).trans ((congrArg g (hn s t)).trans (hg t).symm)

/-- Law 18. Neither the word nor the word with the deed is read from the empty reading: a word
    that tells two states apart is not drawn from a word that says nothing. (An instance of
    Heidegger I, Law 4.) -/
theorem the_word_is_not_drawn_from_nothing : ¬ ReadFrom word none ∧ ¬ ReadFrom spoken none :=
  have hs : ¬ Constant spoken := fun h =>
    absurd (h (false, true, false) (false, false, false)) (by decide)
  ⟨fun h => the_word_holds_the_address_and_is_not_constant.2
      (what_is_read_from_a_constant_is_constant word none (fun _ _ => rfl) h),
   fun h => hs (what_is_read_from_a_constant_is_constant spoken none (fun _ _ => rfl) h)⟩

/-! ## VII · The whole telling -/

/-- Law 19. The whole is greater than the trial held inside the justice and than the word with
    the deed; neither of these determines, and the whole determines: the trial told whole,
    named, spoken and held inside the justice, tells every two states apart. (The first
    conjunct is Law 5 of Spinoza Is Wrong About God, and its last conjunct the first
    conjunct of Law 19 of that paper.) -/
theorem the_whole_telling_is_greater :
    Greater three held ∧ Greater three spoken ∧ ¬ Determines held ∧ ¬ Determines spoken ∧
    Determines three :=
  have hha : ¬ Holds held address := fun h =>
    absurd (h (false, true, false) (false, false, false) rfl) (by decide)
  have hsi : ¬ Holds spoken imprint := fun h =>
    absurd (h (true, false, false) (false, false, false) rfl) (by decide)
  ⟨⟨fun P _ => three_holds_every_thesis P, ⟨address, three_holds_every_thesis address, hha⟩⟩,
   ⟨fun P _ => three_holds_every_thesis P, ⟨imprint, three_holds_every_thesis imprint, hsi⟩⟩,
   fun h => absurd (h (false, true, false) (false, false, false) rfl) (by decide),
   fun h => absurd (h (true, false, false) (false, false, false) rfl) (by decide),
   fun _ _ e => e⟩

/-- Law 20. The vision made true read with its doers of good, `rewarded`, is held by the whole
    and by neither the word with the deed nor the trial held inside the justice; and, with the
    word given, the word with the deed registers alike the deed with the justice standing and
    with it absent, on which the vision made true says the same and `rewarded` does not. -/
theorem the_verse_whole_is_held_by_the_whole_telling :
    Holds three rewarded ∧ ¬ Holds spoken rewarded ∧ ¬ Holds held rewarded ∧
    (spoken (true, true, true) = spoken (false, true, true) ∧
      fulfilled (true, true, true) = fulfilled (false, true, true) ∧
      rewarded (true, true, true) ≠ rewarded (false, true, true)) :=
  ⟨three_holds_every_thesis rewarded,
   fun h => absurd (h (true, true, true) (false, true, true) rfl) (by decide),
   fun h => absurd (h (true, true, true) (true, false, true) rfl) (by decide),
   ⟨rfl, rfl, by decide⟩⟩

end KierkegaardAbraham

#print axioms KierkegaardAbraham.deeper_adds_nothing
#print axioms KierkegaardAbraham.three_holds_every_thesis
#print axioms KierkegaardAbraham.none_loses_the_imprint
#print axioms KierkegaardAbraham.emptiness_holds_only_the_trivial
#print axioms KierkegaardAbraham.it_is_not_nothing
#print axioms KierkegaardAbraham.what_is_read_from_holds_no_more
#print axioms KierkegaardAbraham.the_deed_alone_cannot_tell_the_trial_from_the_murder
#print axioms KierkegaardAbraham.the_two_readings_read_one_deed
#print axioms KierkegaardAbraham.the_trial_held_in_justice_is_greater
#print axioms KierkegaardAbraham.what_holds_the_justice_is_not_its_suspension
#print axioms KierkegaardAbraham.the_measure_of_the_suspension_ranks_the_lesser
#print axioms KierkegaardAbraham.read_from_is_reflexive_and_transitive
#print axioms KierkegaardAbraham.the_cut_is_read_from_what_it_was_cut_from
#print axioms KierkegaardAbraham.a_thesis_drawn_from_a_reading_is_held
#print axioms KierkegaardAbraham.the_vision_made_true_is_held_by_the_word_with_the_deed
#print axioms KierkegaardAbraham.what_refuses_what_another_holds_is_not_greater
#print axioms KierkegaardAbraham.the_single_one_and_the_universal_cross
#print axioms KierkegaardAbraham.no_part_is_greater_than_the_whole
#print axioms KierkegaardAbraham.the_word_holds_the_address_and_is_not_constant
#print axioms KierkegaardAbraham.silence_read_as_the_whole_loses_the_address
#print axioms KierkegaardAbraham.speech_held_with_the_trial_is_greater
#print axioms KierkegaardAbraham.what_is_read_from_a_constant_is_constant
#print axioms KierkegaardAbraham.the_word_is_not_drawn_from_nothing
#print axioms KierkegaardAbraham.the_whole_telling_is_greater
#print axioms KierkegaardAbraham.the_verse_whole_is_held_by_the_whole_telling
