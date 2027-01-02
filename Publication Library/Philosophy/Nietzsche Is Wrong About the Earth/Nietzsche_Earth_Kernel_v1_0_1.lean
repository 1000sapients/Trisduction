/-
  Nietzsche_Earth_Kernel.lean
  The kernel of "Nietzsche Is Wrong About the Earth. The Meek Inherit It.", the fifth
  of six papers on Søren Kierkegaard and Friedrich Nietzsche, and the second on
  Nietzsche.
  Core Lean 4.19.0. No import, no axiom, no proof left open.

  The state and its three axes are carried from Reason Is the Gift, whose state is
  Indictment I's: the imprint (L1), what stands, the axis on which the paper reads the
  earth as made, set and given; the impression (L2), what the real makes on the one who
  knows, the axis on which the paper reads the knowing; the kinetics (L3), the act that
  binds the one to the other, the axis on which the paper reads power. That each axis is
  one bit, and that every state exists, are Indictment I's two premises, carried here.
  A reading sends a state to what it registers; a thesis is a yes-or-no verdict on a
  state; a reading holds a thesis when the thesis cannot differ between two states the
  reading registers alike. A reading determines when it tells every two states apart, and
  it is constant when it registers every state alike. A reading is read from another when
  some map takes what the other registers to what it registers. One reading is greater
  than another when it holds every thesis the other holds and one more; one is purer than
  another when it refuses every thesis the other refuses and one more. Two readings agree
  in name only when every thesis both hold says the same of every state; they are alike
  when some thesis both hold tells two states apart.

  The model has no term for Allah ﷻ, and none for a giver, an heir, an earth, a life, a
  man, an overman or a god; the readings named `power` and `wisdom` are maps on the
  states, named for what the paper sets on them. The paper sets his sentences and the
  Book's on the model by twelve identifications, listed in its Section 3. Among them:
  his will to power, said of life, of the living and of the world «und nichts
  ausserdem», as the reading `power`, which registers the act alone, and his life and his
  world one name with it (Laws 2, 3 and 5, and Laws 10, 11 and 13 where they are said of
  `power`); the earth as made, set and given, what stands, as the imprint, and the
  inheritance the books name as the imprint read alone (Laws 7 and 9); his earth where his
  prologue names its meaning, and the overcoming it teaches, as `power` (Laws 7 and 9);
  the meaning of the earth his page bids the will say, and the overman his page names what
  a creating will could create, as readings read from `power` (Laws 4 and 15); the one
  sentence of three books as one thesis three readings hold (Law 8); the wise in his
  wisdom alone as `wisdom`, and the boast the prophet allows, the boaster's knowing with
  the act and what stands in what it knows, as the whole (Law 11); his «Erde» in «bleibt
  der Erde treu», set against the hopes above the earth, as the imprint read alone
  (Laws 7, 9 and 16); the king's verdict on the poor man's lamb as a thesis that tells
  apart two states the act registers alike (Law 13); and the abyss beneath his rope as
  the empty reading (Law 16). Law 12 is set on no sentence of his. Those are the paper's
  identifications; every law is a theorem about the model. No reading of the model is
  set for Allah ﷻ: the giver of the inheritance and the owner of the power are read at
  TEXT on the verses, never as readings and never as read from, and «Gott» in his
  sentences is read as a position only.
  Law 1 states what Gift Law 1 proved, said of a reading read from another. Law 2 states
  Schopenhauer II, Law 4, whose `drive` is the map `power`; Law 3 states the second and
  third parts of its Law 9; the first two parts of Law 4 state its Law 11, in the other
  order; the third part of Law 7 is stated in the second part of its Law 15; and the first
  part of Law 11 states the first part of its Law 9. The first part of Law 5 states
  Spinoza V, Law 2, at `power`. Law 6 states Heidegger II, Law 4. The second part of
  Law 10 states the first part of Maimonides II, Law 17. The last two parts of Law 11
  state the fourth and third parts of Maimonides I, Law 16. The first part of Law 16 is an
  instance of Heidegger I, Law 3, and its second and third parts state Schopenhauer I,
  Law 11. Law 12 is built in the form of Spinoza V, Law 6, on other readings, and its
  second part states the first and third parts of Law 11. The second part of Law 13 is an
  instance of Law 6, with the verdict as the thesis. The second and third parts of Law 15
  are the first two parts of Law 4, and so state Schopenhauer II, Law 11. Each is
  restated so that the file compiles alone, and the paper cites them.
-/
set_option autoImplicit false
namespace NietzscheEarth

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

/-- The three axes read as theses: the imprint, the knowing, the act. -/
def imprint : State → Bool := fun s => s.1
def knowing : State → Bool := fun s => s.2.1
def act : State → Bool := fun s => s.2.2

/-- The act alone: the reading the paper calls `power`. -/
def power : State → Bool := fun s => s.2.2

/-- The knowing alone: the reading the paper calls `wisdom`. -/
def wisdom : State → Bool := fun s => s.2.1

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

/-! ## II · The act, and nothing besides -/

/-- Law 1. What is read from a reading holds no thesis that reading does not hold: Gift
    Law 1, said of a reading read from another, with the map quantified; cited. -/
theorem what_is_read_from_holds_no_more {α β : Type} (r : State → α) (u : State → β)
    (P : State → Bool) (h : ReadFrom r u) (hr : Holds r P) : Holds u P :=
  match h with
  | ⟨g, hg⟩ => fun s t e => hr s t ((hg s).trans ((congrArg g e).trans (hg t).symm))

/-- Law 2. `power` holds the act, and holds neither the knowing nor the imprint: the will
    to power, read as the act alone, holds neither the knowing nor what stands. (The
    statement of Schopenhauer II, Law 4.) -/
theorem the_will_to_power_keeps_the_act_alone :
    Holds power act ∧ ¬ Holds power knowing ∧ ¬ Holds power imprint :=
  ⟨fun _ _ e => e,
   fun h => absurd (h (false, true, false) (false, false, false) rfl) (by decide),
   fun h => absurd (h (true, false, false) (false, false, false) rfl) (by decide)⟩

/-- Law 3. `power` does not determine, and the whole is not read from it: the act and
    nothing besides leaves two states untold apart, and the whole is not read from it.
    (The second and third parts of Schopenhauer II, Law 9.) -/
theorem nothing_besides_is_not_the_whole : ¬ Determines power ∧ ¬ ReadFrom three power :=
  ⟨fun h => absurd (h (true, false, false) (false, false, false) rfl) (by decide),
   fun h => the_will_to_power_keeps_the_act_alone.2.1
     (what_is_read_from_holds_no_more three power knowing h (three_holds_every_thesis knowing))⟩

/-- Law 4. Whatever is read from `power` holds neither what stands nor the knowing, and does
    not determine: what the will to power says holds not what stands. (Its first two parts
    state Schopenhauer II, Law 11, in the other order.) -/
theorem what_the_will_says_holds_not_what_stands {α : Type} (r : State → α)
    (h : ReadFrom r power) : ¬ Holds r imprint ∧ ¬ Holds r knowing ∧ ¬ Determines r :=
  match h with
  | ⟨g, hg⟩ =>
    ⟨fun hr => the_will_to_power_keeps_the_act_alone.2.2
       (what_is_read_from_holds_no_more r power imprint ⟨g, hg⟩ hr),
     fun hr => the_will_to_power_keeps_the_act_alone.2.1
       (what_is_read_from_holds_no_more r power knowing ⟨g, hg⟩ hr),
     fun hd => absurd (hd (true, false, false) (false, false, false)
       ((hg (true, false, false)).trans (hg (false, false, false)).symm)) (by decide)⟩

/-- Law 5. A reading one name with `power`, each read from the other, holds exactly the
    theses `power` holds, holds neither what stands nor the knowing, and does not
    determine: his life and his world, one name with the will to power, hold the act alone.
    (The first conjunct states Spinoza V, Law 2, at `power`.) -/
theorem what_is_one_name_with_the_will_to_power_holds_the_act_alone {α : Type}
    (w : State → α) (h1 : ReadFrom w power) (h2 : ReadFrom power w) :
    (∀ P : State → Bool, Holds w P ↔ Holds power P) ∧
    ¬ Holds w imprint ∧ ¬ Holds w knowing ∧ ¬ Determines w :=
  ⟨fun P => ⟨fun hw => what_is_read_from_holds_no_more w power P h1 hw,
             fun hp => what_is_read_from_holds_no_more power w P h2 hp⟩,
   (what_the_will_says_holds_not_what_stands w h1).1,
   (what_the_will_says_holds_not_what_stands w h1).2.1,
   (what_the_will_says_holds_not_what_stands w h1).2.2⟩

/-! ## III · The heir and the meaning -/

/-- Law 6. What holds a thesis another reading does not hold is not read from that
    reading. (The statement of Heidegger II, Law 4.) -/
theorem what_holds_a_thesis_the_other_lacks_is_not_read_from_it {α β : Type}
    (r : State → α) (u : State → β) :
    (∃ P : State → Bool, Holds r P ∧ ¬ Holds u P) → ¬ ReadFrom r u :=
  fun ⟨P, hr, hn⟩ h => hn (what_is_read_from_holds_no_more r u P h hr)

/-- Law 7. The imprint read alone holds what stands, `power` does not, and the imprint read
    alone is not read from `power`: the earth given, as it stands, is not read from the
    overcoming. (Its third part is stated in the second part of Schopenhauer II,
    Law 15.) -/
theorem the_earth_given_is_not_read_from_the_overcoming :
    Holds one imprint ∧ ¬ Holds power imprint ∧ ¬ ReadFrom one power :=
  have hi : Holds one imprint := fun _ _ e => e
  ⟨hi, the_will_to_power_keeps_the_act_alone.2.2,
   what_holds_a_thesis_the_other_lacks_is_not_read_from_it one power
     ⟨imprint, hi, the_will_to_power_keeps_the_act_alone.2.2⟩⟩

/-- Law 8. Three readings that hold one thesis telling two states apart are alike, each with
    each: one sentence said in three books makes the three alike, not one in name only. -/
theorem one_sentence_in_three_books_makes_them_alike {α β γ : Type} (a : State → α)
    (b : State → β) (c : State → γ) (P : State → Bool) (ha : Holds a P) (hb : Holds b P)
    (hc : Holds c P) (ht : ∃ s t : State, P s ≠ P t) :
    Alike a b ∧ Alike b c ∧ Alike a c :=
  ⟨⟨P, ha, hb, ht⟩, ⟨P, hb, hc, ht⟩, ⟨P, ha, hc, ht⟩⟩

/-- Law 9. The imprint read alone and `power` agree in name only, they are not alike, and
    their theses tell the states apart differently: the inheritance the books name and the
    earth whose meaning his prologue bids the will say share the word earth and no thesis
    that tells the states apart. -/
theorem the_earth_given_and_his_earth_agree_in_name_only :
    NameOnly one power ∧ ¬ Alike one power ∧
    (∃ s t : State, imprint s ≠ imprint t ∧ act s = act t) ∧
    (∃ s t : State, act s ≠ act t ∧ imprint s = imprint t) :=
  have hn : NameOnly one power := fun P h1 h2 s t =>
    (h1 s (s.1, s.2.1, t.2.2) rfl).trans (h2 (s.1, s.2.1, t.2.2) t rfl)
  ⟨hn,
   fun ⟨P, h1, h2, ⟨s, t, hne⟩⟩ => hne (hn P h1 h2 s t),
   ⟨(true, false, false), (false, false, false), by decide, rfl⟩,
   ⟨(false, false, true), (false, false, false), by decide, rfl⟩⟩

/-! ## IV · The greater, and the measure -/

/-- Law 10. Whatever refuses a thesis has the whole greater than it, and nothing is greater
    than the whole: the greatest by the measure of what is held refuses no thesis, and a
    reading that refuses one is not the greatest. (Its second part states the first part
    of Maimonides II, Law 17.) -/
theorem what_refuses_a_thesis_is_not_the_greatest {α : Type} (u : State → α)
    (h : ∃ P : State → Bool, ¬ Holds u P) :
    Greater three u ∧ ∀ {β : Type} (r : State → β), ¬ Greater r three :=
  ⟨⟨fun P _ => three_holds_every_thesis P,
    match h with
    | ⟨P, hP⟩ => ⟨P, three_holds_every_thesis P, hP⟩⟩,
   fun _ ⟨_, ⟨P, _, h3⟩⟩ => h3 (three_holds_every_thesis P)⟩

/-- Law 11. The whole is greater than `power` and than `wisdom`; neither is greater than the
    whole, and neither of the two is greater than the other: might alone and wisdom alone
    are each less than the might joined to the knowing and to what stands. (Its first part
    states the first part of Schopenhauer II, Law 9, and its last two the fourth and third
    parts of Maimonides I, Law 16.) -/
theorem might_alone_and_wisdom_alone_are_less_than_the_joined :
    Greater three power ∧ Greater three wisdom ∧ ¬ Greater power three ∧
    ¬ Greater wisdom three ∧ ¬ Greater power wisdom ∧ ¬ Greater wisdom power :=
  have hw : Holds wisdom knowing := fun _ _ e => e
  have hwa : ¬ Holds wisdom act := fun h =>
    absurd (h (false, false, true) (false, false, false) rfl) (by decide)
  have hp := what_refuses_a_thesis_is_not_the_greatest power
    ⟨knowing, the_will_to_power_keeps_the_act_alone.2.1⟩
  have hq := what_refuses_a_thesis_is_not_the_greatest wisdom ⟨act, hwa⟩
  ⟨hp.1, hq.1, hp.2 power, hq.2 wisdom,
   fun ⟨hsub, _⟩ => the_will_to_power_keeps_the_act_alone.2.1 (hsub knowing hw),
   fun ⟨hsub, _⟩ => hwa (hsub act the_will_to_power_keeps_the_act_alone.1)⟩

/-- Law 12. A measure that ranks by refusals ranks `power` above the whole, and the whole is
    the greater: by the measure of what a reading is without, `power`, the act and nothing
    besides, stands first, the lesser above the greater. The paper sets this measure on no
    sentence of his. (Built in the form
    of Spinoza V, Law 6, on other readings; the second part states the first and third
    parts of Law 11, that is, the first part of Schopenhauer II, Law 9, and an instance of
    the first part of Maimonides II, Law 17.) -/
theorem the_measure_of_nothing_besides_ranks_the_lesser :
    (Purer power three ∧ ¬ Purer three power) ∧ (Greater three power ∧ ¬ Greater power three) :=
  ⟨⟨⟨fun P h3 => absurd (three_holds_every_thesis P) h3,
     ⟨knowing, the_will_to_power_keeps_the_act_alone.2.1, three_holds_every_thesis knowing⟩⟩,
    fun ⟨_, ⟨P, h3, _⟩⟩ => h3 (three_holds_every_thesis P)⟩,
   ⟨might_alone_and_wisdom_alone_are_less_than_the_joined.1,
    might_alone_and_wisdom_alone_are_less_than_the_joined.2.2.1⟩⟩

/-! ## V · The verdict -/

/-- Law 13. Two states that share the act and differ on what stands are registered alike by
    `power`, and a verdict that tells apart two states `power` registers alike is not read
    from `power`: the verdict on the taking of the lamb is not read from `power`, the act
    that took it. (The second part is an instance of Law 6, Heidegger II, Law 4, with the
    verdict as the thesis.) -/
theorem the_verdict_on_the_lamb_is_not_read_from_power :
    (∃ s t : State, power s = power t ∧ imprint s ≠ imprint t) ∧
    ∀ v : State → Bool, (∃ s t : State, power s = power t ∧ v s ≠ v t) → ¬ ReadFrom v power :=
  ⟨⟨(true, false, true), (false, false, true), rfl, by decide⟩,
   fun v ⟨s, t, hp, hv⟩ ⟨g, hg⟩ => hv ((hg s).trans ((congrArg g hp).trans (hg t).symm))⟩

/-! ## VI · The made and the place -/

/-- Law 14. What is read from a reading is not greater than it: what the will makes is not
    over the will that makes it. -/
theorem what_is_made_by_the_will_is_not_over_it {α β : Type} (o : State → α)
    (w : State → β) (h : ReadFrom o w) : ¬ Greater o w :=
  fun ⟨_, ⟨P, ho, hw⟩⟩ => hw (what_is_read_from_holds_no_more o w P h ho)

/-- Law 15. Whatever is read from `power` is not greater than `power`, holds neither what
    stands nor the knowing, and has the whole greater than it: what the creating will sets
    in the place holds neither what stands nor the knowing, and is less than the whole.
    (The second and third parts are the first two parts of Law 4, and so state
    Schopenhauer II, Law 11.) -/
theorem what_the_creating_will_sets_in_the_place_holds_not_what_stands {α : Type}
    (g : State → α) (h : ReadFrom g power) :
    ¬ Greater g power ∧ ¬ Holds g imprint ∧ ¬ Holds g knowing ∧ Greater three g :=
  ⟨what_is_made_by_the_will_is_not_over_it g power h,
   (what_the_will_says_holds_not_what_stands g h).1,
   (what_the_will_says_holds_not_what_stands g h).2.1,
   (what_refuses_a_thesis_is_not_the_greatest g
     ⟨imprint, (what_the_will_says_holds_not_what_stands g h).1⟩).1⟩

/-- Law 16. Whatever is read from the empty reading is constant; what stands is not constant,
    and it is not read from the empty reading: the abyss tells nothing apart, and the earth
    set under the feet is not read from it. (The first part is an instance of Heidegger I,
    Law 3; the second and third state Schopenhauer I, Law 11.) -/
theorem what_is_read_from_the_abyss_is_empty {α : Type} (r : State → α)
    (h : ReadFrom r none) : Constant r ∧ ¬ Constant one ∧ ¬ ReadFrom one none :=
  have hc : ¬ Constant one := fun hc =>
    absurd (hc (true, false, false) (false, false, false)) (by decide)
  ⟨match h with
   | ⟨g, hg⟩ => fun s t => (hg s).trans (hg t).symm,
   hc,
   fun h1 => match h1 with
     | ⟨g, hg⟩ => hc (fun s t => (hg s).trans (hg t).symm)⟩

end NietzscheEarth

#print axioms NietzscheEarth.deeper_adds_nothing
#print axioms NietzscheEarth.three_holds_every_thesis
#print axioms NietzscheEarth.none_loses_the_imprint
#print axioms NietzscheEarth.emptiness_holds_only_the_trivial
#print axioms NietzscheEarth.it_is_not_nothing
#print axioms NietzscheEarth.what_is_read_from_holds_no_more
#print axioms NietzscheEarth.the_will_to_power_keeps_the_act_alone
#print axioms NietzscheEarth.nothing_besides_is_not_the_whole
#print axioms NietzscheEarth.what_the_will_says_holds_not_what_stands
#print axioms NietzscheEarth.what_is_one_name_with_the_will_to_power_holds_the_act_alone
#print axioms NietzscheEarth.what_holds_a_thesis_the_other_lacks_is_not_read_from_it
#print axioms NietzscheEarth.the_earth_given_is_not_read_from_the_overcoming
#print axioms NietzscheEarth.one_sentence_in_three_books_makes_them_alike
#print axioms NietzscheEarth.the_earth_given_and_his_earth_agree_in_name_only
#print axioms NietzscheEarth.what_refuses_a_thesis_is_not_the_greatest
#print axioms NietzscheEarth.might_alone_and_wisdom_alone_are_less_than_the_joined
#print axioms NietzscheEarth.the_measure_of_nothing_besides_ranks_the_lesser
#print axioms NietzscheEarth.the_verdict_on_the_lamb_is_not_read_from_power
#print axioms NietzscheEarth.what_is_made_by_the_will_is_not_over_it
#print axioms NietzscheEarth.what_the_creating_will_sets_in_the_place_holds_not_what_stands
#print axioms NietzscheEarth.what_is_read_from_the_abyss_is_empty
