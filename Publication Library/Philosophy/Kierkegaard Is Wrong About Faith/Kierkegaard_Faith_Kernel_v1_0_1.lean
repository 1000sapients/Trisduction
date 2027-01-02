/-
  Kierkegaard_Faith_Kernel.lean
  The kernel of "Kierkegaard Is Wrong About Faith. Faith Does Not Begin Where Thinking
  Stops.", the first of three papers on Søren Kierkegaard.
  Core Lean 4.19.0. No import, no axiom, no proof left open.

  The state and its three axes are carried from Reason Is the Gift, whose state is
  Indictment I's: the imprint (L1), what stands, on which the paper reads the what to
  which an act is turned, as it stands, true or made; the impression (L2), what the real makes on the one who knows, the axis on which
  the paper reads knowing; the kinetics (L3), the act that binds the one to the other, on
  which the paper reads the act of trust, the turning of the heart. That each axis is one
  bit, and that every state exists, are Indictment I's two premises, carried here.
  A reading sends a state to what it registers; a thesis is a yes-or-no verdict on a
  state; a reading holds a thesis when the thesis cannot differ between two states the
  reading registers alike. A reading determines when it tells every two states apart, and
  it is constant when it registers every state alike. A reading is read from another when
  some map takes what the other registers to what it registers. One reading is greater
  than another when it holds every thesis the other holds and one more; one is purer than
  another when it refuses every thesis the other refuses and one more. Two readings agree
  in name only when every thesis both hold says the same of every state; they are alike
  when some thesis both hold tells two states apart.

  The model has no term for Allah ﷻ, and none for a heart, a lip, a house of prayer, an
  image, a passion or a mind; the readings named `how`, `assent` and `trust` are maps on
  the states, named for what the paper sets on them. The paper sets his sentences and the
  Book's on the model by eleven identifications, listed in its Section 3. Among them: his
  inwardness, the how of a relation, whose maximum he names «Uendelighedens Lidenskab», and
  his faith so defined, as the reading `how`, which registers the act alone (Laws 3, 5 to
  7, 9 to 12 and 14 to 16, and the first conjunct of Law 4); the true notion held «i Viden»
  without the act as the reading `assent`, which registers the knowing alone, with the
  lips without the heart as its shape (Laws 2 and 6, the second conjunct of Law 4, the
  first two conjuncts of Law 15 and the first of Law 16); knowing joined to the act as the reading `trust`, with
  the love of the whole heart and the whole mind as its shape (Laws 2, 4 to 6, 9 and 13);
  his «Tænkningen hører op» as the refusal of the knowing thesis, and his measure as the
  measure by refusals among the readings that keep the act (Laws 3, 5, 14 and 16, and the
  first conjunct of Law 4); what FB 96 and 97 name the absurd by, «at for Gud er Alting
  muligt», as what stands, in the one sense of the axis (Laws 3, 7 and 13); the what of a prayer as the imprint, and his «Gud» and «Afgud» in the sentence
  of the two prayers as its two positions (Laws 9 to 12); his two prayers as two states
  (Law 12); and the road of Deut 4:39, to know, to return it to the heart, and what
  stands, as the shape of the reading `three` (Laws 13 and 14). Those are the
  paper's identifications; every law is a theorem about the model. No reading of the
  model is set for Allah ﷻ: «Gud» is read only as a position of the imprint, and what the
  verses say of Him is read at TEXT.
  The readings `assent`, `how` and `trust` are, in the same Lean terms, the address, the act
  and the voice of Maimonides I, and the knowing, the drive and the counsel of
  Schopenhauer II. Laws 1 to 7, 9, 10 and 12 to 16 state, whole or in part, laws of
  earlier kernels on the same readings, or are built in their form, and the comment of
  each names them: Gift Laws 1, 7, 8 and 19; Ghazālī I, Laws 7 and 9; Maimonides I, Laws
  1, 3, 5 to 9 and 16; Maimonides II, Law 11; Spinoza V, Laws 6, 10 and 19; Spinoza VI,
  Laws 15 and 19; Schopenhauer I, Laws 1, 2 and 13; Schopenhauer II, Laws 8, 9, 11 and
  23; and Schopenhauer III, Laws 6, 17, 22 and 23. Laws 8 and 11, the second conjunct of
  Law 3, the first part of the second conjunct and the third and fourth conjuncts of Law
  12, the first, second, fourth, seventh and eighth conjuncts of Law 15, and the third
  conjunct of Law 16 are this paper's. Each is restated so that the file compiles alone,
  and the paper cites them.
-/
set_option autoImplicit false
namespace KierkegaardFaith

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

/-- The three axes read as theses: the imprint, the impression, the act. -/
def imprint : State → Bool := fun s => s.1
def impression : State → Bool := fun s => s.2.1
def act : State → Bool := fun s => s.2.2

/-- The act alone: his inwardness, the how of the relation, the reading the paper calls
    `how`. -/
def how : State → Bool := fun s => s.2.2

/-- The knowing alone, without the act: the reading the paper calls `assent`. -/
def assent : State → Bool := fun s => s.2.1

/-- Knowing joined to the act: the reading the paper calls `trust`. -/
def trust : State → Bool × Bool := fun s => (s.2.1, s.2.2)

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

/-! ## II · The lips and the heart -/

/-- Law 1. What is read from a reading holds no thesis that reading does not hold: Gift
    Law 1, said of a reading read from another, with the map quantified, and Schopenhauer I,
    Law 1; cited. -/
theorem what_is_read_from_holds_no_more {α β : Type} (r : State → α) (u : State → β)
    (P : State → Bool) (h : ReadFrom r u) (hr : Holds r P) : Holds u P :=
  match h with
  | ⟨g, hg⟩ => fun s t e => hr s t ((hg s).trans ((congrArg g e).trans (hg t).symm))

/-- Law 2. The knowing alone is read from the whole, and it does not hold the act and does
    not determine; knowing joined to the act holds both the knowing and the act: the lips
    without the heart do not hold the heart, and the reading that joins them holds both.
    (The first conjunct states the second of Schopenhauer I, Law 2; the second and third,
    the second and third of Spinoza V, Law 10; the fourth and fifth, the second and third
    of Maimonides I, Law 1.) -/
theorem the_lips_alone_do_not_hold_the_heart :
    ReadFrom assent three ∧ ¬ Holds assent act ∧ ¬ Determines assent ∧
    Holds trust impression ∧ Holds trust act :=
  have hr : ReadFrom assent three := ⟨fun s => s.2.1, fun _ => rfl⟩
  have ha : ¬ Holds assent act := fun h =>
    nomatch h (false, false, false) (false, false, true) rfl
  have hd : ¬ Determines assent := fun h =>
    absurd (h (false, false, false) (false, false, true) rfl) (by decide)
  have hi : Holds trust impression := fun s t e =>
    have h : (trust s).1 = (trust t).1 := congrArg (fun p : Bool × Bool => p.1) e
    h
  have hc : Holds trust act := fun s t e =>
    have h : (trust s).2 = (trust t).2 := congrArg (fun p : Bool × Bool => p.2) e
    h
  ⟨hr, ha, hd, hi, hc⟩

/-! ## III · Where thinking stops -/

/-- Law 3. The act alone holds the act and is not constant, but it does not determine, and
    it holds neither the knowing nor what stands: the passion is not nothing, and it keeps
    neither of the other two. (The first, fourth and fifth conjuncts state Maimonides I,
    Law 3, and the fourth and fifth the third conjunct of Ghazālī I, Law 9; the third
    states the second conjunct of Schopenhauer II, Law 9.) -/
theorem the_act_alone_keeps_neither :
    Holds how act ∧ ¬ Constant how ∧ ¬ Determines how ∧
    ¬ Holds how impression ∧ ¬ Holds how imprint :=
  have ha : Holds how act := fun _ _ e => e
  have hc : ¬ Constant how := fun h =>
    absurd (h (false, false, true) (false, false, false)) (by decide)
  have hd : ¬ Determines how := fun h =>
    absurd (h (true, false, false) (false, false, false) rfl) (by decide)
  have hk : ¬ Holds how impression := fun h =>
    nomatch h (false, false, false) (false, true, false) rfl
  have hs : ¬ Holds how imprint := fun h =>
    nomatch h (false, false, false) (true, false, false) rfl
  ⟨ha, hc, hd, hk, hs⟩

/-- Law 4. Knowing joined to the act is greater than the act alone and greater than the
    knowing alone: it holds every thesis the act alone holds, and the knowing; and every
    thesis the knowing alone holds, and the act. (The first conjunct states the second of
    Maimonides I, Law 7; the second, the fifth of Maimonides I, Law 9.) -/
theorem knowing_joined_to_the_act_is_greater :
    Greater trust how ∧ Greater trust assent :=
  have hh : ReadFrom how trust := ⟨fun p : Bool × Bool => p.2, fun _ => rfl⟩
  have ha : ReadFrom assent trust := ⟨fun p : Bool × Bool => p.1, fun _ => rfl⟩
  ⟨⟨fun P hp => what_is_read_from_holds_no_more how trust P hh hp,
    ⟨impression, the_lips_alone_do_not_hold_the_heart.2.2.2.1,
     the_act_alone_keeps_neither.2.2.2.1⟩⟩,
   ⟨fun P hp => what_is_read_from_holds_no_more assent trust P ha hp,
    ⟨act, the_lips_alone_do_not_hold_the_heart.2.2.2.2,
     the_lips_alone_do_not_hold_the_heart.2.1⟩⟩⟩

/-- Law 5. A measure that ranks by refusals ranks the act alone above knowing joined to the
    act, and knowing joined to the act is the greater: the measure by where thinking has
    stopped ranks the lesser first. (Schopenhauer II, Law 8, on the same readings; its
    second part is Maimonides I, Law 8, and its first is Schopenhauer III, Law 23, at
    `trust` and `how`; the form of Schopenhauer I, Law 13.) -/
theorem the_measure_of_stopped_thinking_ranks_the_lesser :
    (Purer how trust ∧ ¬ Purer trust how) ∧ (Greater trust how ∧ ¬ Greater how trust) :=
  have hg := knowing_joined_to_the_act_is_greater.1
  ⟨⟨⟨fun P hs he => hs (hg.1 P he),
     match hg.2 with
     | ⟨P, hs, he⟩ => ⟨P, he, hs⟩⟩,
    fun ⟨_, ⟨P, hs, he⟩⟩ => hs (hg.1 P he)⟩,
   ⟨hg, fun ⟨_, ⟨P, he, hs⟩⟩ => hs (hg.1 P he)⟩⟩

/-- Law 6. Knowing and the act of trust are one class, not two ranks: each is read from
    knowing joined to the act; neither is read from the other; neither is greater than the other.
    (The first and second conjuncts state the first and second of Maimonides II, Law 11;
    the third and fourth, two conjuncts of Ghazālī I, Law 7; the fifth and sixth, the third
    and fourth of Maimonides I, Law 16.) -/
theorem knowing_and_trusting_are_one_class :
    ReadFrom assent trust ∧ ReadFrom how trust ∧
    ¬ ReadFrom assent how ∧ ¬ ReadFrom how assent ∧
    ¬ Greater assent how ∧ ¬ Greater how assent :=
  have hai : Holds assent impression := fun _ _ e => e
  have hha : Holds how act := the_act_alone_keeps_neither.1
  have hhi : ¬ Holds how impression := the_act_alone_keeps_neither.2.2.2.1
  have haa : ¬ Holds assent act := the_lips_alone_do_not_hold_the_heart.2.1
  ⟨⟨fun p : Bool × Bool => p.1, fun _ => rfl⟩,
   ⟨fun p : Bool × Bool => p.2, fun _ => rfl⟩,
   fun h => hhi (what_is_read_from_holds_no_more assent how impression h hai),
   fun h => haa (what_is_read_from_holds_no_more how assent act h hha),
   fun ⟨hg, _⟩ => haa (hg act hha),
   fun ⟨hg, _⟩ => hhi (hg impression hai)⟩

/-- Law 7. Whatever is read from the act alone holds no thesis the act alone does not hold,
    and it holds neither the knowing nor what stands: a reading read from the passion holds
    no more than the passion. (The first conjunct states Maimonides I, Law 6; the second
    and third, Schopenhauer II, Law 11.) -/
theorem what_hangs_on_the_act_alone_holds_neither {α : Type} (r : State → α)
    (h : ReadFrom r how) :
    (∀ P : State → Bool, Holds r P → Holds how P) ∧ ¬ Holds r impression ∧ ¬ Holds r imprint :=
  ⟨fun P hr => what_is_read_from_holds_no_more r how P h hr,
   fun hr => the_act_alone_keeps_neither.2.2.2.1
     (what_is_read_from_holds_no_more r how impression h hr),
   fun hr => the_act_alone_keeps_neither.2.2.2.2
     (what_is_read_from_holds_no_more r how imprint h hr)⟩

/-- Law 8. The act stands with the knowing and without it, and the knowing stands without the
    act: on the model the act is not the contradiction of the knowing, and neither brings
    the other. -/
theorem the_act_and_the_knowing_stand_together :
    (∃ s : State, impression s = true ∧ act s = true) ∧
    (∃ s : State, impression s = false ∧ act s = true) ∧
    (∃ s : State, impression s = true ∧ act s = false) :=
  ⟨⟨(true, true, true), rfl, rfl⟩, ⟨(false, false, true), rfl, rfl⟩,
   ⟨(true, true, false), rfl, rfl⟩⟩

/-! ## IV · The how and the what -/

/-- Law 9. Neither what stands, nor the whole, nor knowing joined to the act is read from the
    act alone: the how does not make the what. (The first conjunct states a conjunct of
    Ghazālī I, Law 7; the second, the third part of Spinoza VI, Law 19; the third, the
    second conjunct of Maimonides I, Law 5.) -/
theorem the_how_does_not_make_the_what :
    ¬ ReadFrom one how ∧ ¬ ReadFrom three how ∧ ¬ ReadFrom trust how :=
  ⟨fun h => (what_hangs_on_the_act_alone_holds_neither one h).2.2 (fun _ _ e => e),
   fun h => (what_hangs_on_the_act_alone_holds_neither three h).2.2
     (three_holds_every_thesis imprint),
   fun h => (what_hangs_on_the_act_alone_holds_neither trust h).2.1
     the_lips_alone_do_not_hold_the_heart.2.2.2.1⟩

/-- Law 10. Under every value of the act lie two states that differ in what stands, and what
    stands, read alone, tells them apart: the true and the made are told apart by what
    stands, never by the act. (The form of Gift Law 8, on the act and what stands; the
    second conjunct is the first of Gift Law 7.) -/
theorem one_act_two_objects :
    (∀ b : Bool, ∃ s t : State, how s = b ∧ how t = b ∧ imprint s ≠ imprint t) ∧
    Holds one imprint :=
  ⟨fun b => ⟨(true, false, b), (false, false, b), rfl, rfl, fun h => nomatch h⟩,
   fun _ _ e => e⟩

/-- Law 11. The act alone and what stands agree in name only, and they are not alike: no
    thesis both hold tells two states apart. -/
theorem the_how_and_the_what_agree_in_name_only : NameOnly how one ∧ ¬ Alike how one :=
  have hn : NameOnly how one := fun _ hh ho s t =>
    (ho s (s.1, t.2.1, t.2.2) rfl).trans (hh (s.1, t.2.1, t.2.2) t rfl)
  ⟨hn, fun ⟨P, hh, ho, s, t, hne⟩ => hne (hn P hh ho s t)⟩

/-- Law 12. His two prayers, set as two states: the first with what stands yes, the knowing
    yes and the act no; the second with what stands no, the knowing no and the act yes. At
    both, the verdict that names what stands by the act, yes where the act is yes, which is
    `how` itself, names it wrongly; on these two states alone what stands is the act's
    negation, so the law refuses that verdict and no other. Neither is the full state: the
    first lacks the act, the second the knowing and what stands. (The first conjunct is the first of Schopenhauer III, Law 6, reordered; two of
    the three parts of the second are the first conjunct of Schopenhauer III, Law 22.) -/
theorem his_two_prayers_each_lack_a_half :
    (imprint (true, true, false) = true ∧ impression (true, true, false) = true ∧
      act (true, true, false) = false) ∧
    (imprint (false, false, true) = false ∧ impression (false, false, true) = false ∧
      act (false, false, true) = true) ∧
    (how (true, true, false) ≠ imprint (true, true, false) ∧
      how (false, false, true) ≠ imprint (false, false, true)) ∧
    (three (true, true, false) ≠ (true, true, true) ∧
      three (false, false, true) ≠ (true, true, true)) := by
  decide

/-! ## V · The whole road -/

/-- Law 13. The whole is greater than knowing joined to the act, it determines, and it holds
    what stands, the knowing and the act: to know, to return it to the heart, and what
    stands, together. (The first conjunct states the first of Maimonides I, Law 7, and its
    first half is Gift Law 19 at `trust`; the second to fifth state Spinoza V, Law 19.) -/
theorem the_whole_road_is_greater :
    Greater three trust ∧ Determines three ∧
    Holds three imprint ∧ Holds three impression ∧ Holds three act :=
  ⟨⟨fun Q _ => three_holds_every_thesis Q,
    ⟨imprint, three_holds_every_thesis imprint,
     fun h => nomatch h (true, false, false) (false, false, false) rfl⟩⟩,
   fun _ _ e => e,
   three_holds_every_thesis imprint, three_holds_every_thesis impression,
   three_holds_every_thesis act⟩

/-- Law 14. A measure that ranks by refusals ranks the act alone above the whole, and the
    whole is the greater: the measure by where thinking has stopped ranks the act alone
    above the whole road, the lesser first. (The form of Spinoza V, Law 6, on the whole and
    the act; the first part is Schopenhauer III, Law 23, at the whole and `how`, and the
    first conjunct of the second is the first of Schopenhauer II, Law 9.) -/
theorem the_refusals_rank_the_act_above_the_whole :
    (Purer how three ∧ ¬ Purer three how) ∧ (Greater three how ∧ ¬ Greater how three) :=
  have hg : Greater three how :=
    ⟨fun P _ => three_holds_every_thesis P,
     ⟨imprint, three_holds_every_thesis imprint, the_act_alone_keeps_neither.2.2.2.2⟩⟩
  ⟨⟨⟨fun P hs he => hs (hg.1 P he),
     match hg.2 with
     | ⟨P, hs, he⟩ => ⟨P, he, hs⟩⟩,
    fun ⟨_, ⟨P, hs, he⟩⟩ => hs (hg.1 P he)⟩,
   ⟨hg, fun ⟨_, ⟨P, he, hs⟩⟩ => hs (hg.1 P he)⟩⟩

/-! ## VI · The two relations hold of both pairs -/

/-- Law 15. Knowing and the act agree in name only and are not alike, as the act and what
    stands do (Law 11); and the act and what stands are each read from the whole, neither
    is read from the other, and neither is greater than the other, as knowing and the act
    are each read from `trust` and unranked (Law 6). On this model the two relations hold
    of both pairs, and neither tells the one pairing from the other. (The third conjunct
    states the first of the second part of Spinoza VI, Law 15; the fifth and sixth, two
    conjuncts of Ghazālī I, Law 7.) -/
theorem one_class_and_name_only_hold_of_both_pairs :
    NameOnly assent how ∧ ¬ Alike assent how ∧
    ReadFrom how three ∧ ReadFrom one three ∧ ¬ ReadFrom one how ∧ ¬ ReadFrom how one ∧
    ¬ Greater one how ∧ ¬ Greater how one :=
  have hn : NameOnly assent how := fun _ ha hh s t =>
    (ha s (t.1, s.2.1, t.2.2) rfl).trans (hh (t.1, s.2.1, t.2.2) t rfl)
  ⟨hn, fun ⟨P, h1, h2, s, t, hne⟩ => hne (hn P h1 h2 s t),
   ⟨fun s => s.2.2, fun _ => rfl⟩, ⟨fun s => s.1, fun _ => rfl⟩,
   the_how_does_not_make_the_what.1,
   fun ⟨g, hg⟩ => absurd ((hg (false, false, false)).trans (hg (false, false, true)).symm)
     (by decide),
   fun ⟨hg, _⟩ => absurd (hg act the_act_alone_keeps_neither.1 (false, false, false)
     (false, false, true) rfl) (by decide),
   fun ⟨hg, _⟩ => the_act_alone_keeps_neither.2.2.2.2 (hg imprint (fun _ _ e => e))⟩

/-! ## VII · The measure by refusals at its limit -/

/-- Law 16. Neither the knowing alone nor the act alone is purer than the other, as neither
    is greater (Law 6); the empty reading is purer than the act alone, for it refuses the
    act as well; and no reading that holds the act is purer than the act alone: among the
    readings that keep the act, the act alone is first by refusals. (The first conjunct is
    Schopenhauer II, Law 23, reordered; the second is built in the form of the first
    conjunct of the first part of Schopenhauer III, Law 17, at `how`.) -/
theorem the_refusals_at_their_limit :
    (¬ Purer assent how ∧ ¬ Purer how assent) ∧ Purer none how ∧
    (∀ {α : Type} (r : State → α), Holds r act → ¬ Purer r how) :=
  ⟨⟨fun ⟨h, _⟩ => h impression the_act_alone_keeps_neither.2.2.2.1 (fun _ _ e => e),
    fun ⟨h, _⟩ => h act the_lips_alone_do_not_hold_the_heart.2.1
      the_act_alone_keeps_neither.1⟩,
   ⟨fun _ hn h0 => hn (fun s t _ => h0 s t rfl),
    ⟨act, (fun h0 => nomatch h0 (false, false, false) (false, false, true) rfl),
     the_act_alone_keeps_neither.1⟩⟩,
   fun _ ha ⟨_, ⟨_, hr, hh⟩⟩ => hr (fun s t e => hh s t (ha s t e))⟩

end KierkegaardFaith

#print axioms KierkegaardFaith.deeper_adds_nothing
#print axioms KierkegaardFaith.three_holds_every_thesis
#print axioms KierkegaardFaith.none_loses_the_imprint
#print axioms KierkegaardFaith.emptiness_holds_only_the_trivial
#print axioms KierkegaardFaith.it_is_not_nothing
#print axioms KierkegaardFaith.what_is_read_from_holds_no_more
#print axioms KierkegaardFaith.the_lips_alone_do_not_hold_the_heart
#print axioms KierkegaardFaith.the_act_alone_keeps_neither
#print axioms KierkegaardFaith.knowing_joined_to_the_act_is_greater
#print axioms KierkegaardFaith.the_measure_of_stopped_thinking_ranks_the_lesser
#print axioms KierkegaardFaith.knowing_and_trusting_are_one_class
#print axioms KierkegaardFaith.what_hangs_on_the_act_alone_holds_neither
#print axioms KierkegaardFaith.the_act_and_the_knowing_stand_together
#print axioms KierkegaardFaith.the_how_does_not_make_the_what
#print axioms KierkegaardFaith.one_act_two_objects
#print axioms KierkegaardFaith.the_how_and_the_what_agree_in_name_only
#print axioms KierkegaardFaith.his_two_prayers_each_lack_a_half
#print axioms KierkegaardFaith.the_whole_road_is_greater
#print axioms KierkegaardFaith.the_refusals_rank_the_act_above_the_whole
#print axioms KierkegaardFaith.one_class_and_name_only_hold_of_both_pairs
#print axioms KierkegaardFaith.the_refusals_at_their_limit
