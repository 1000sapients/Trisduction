/-
  Nietzsche_Death_Kernel.lean
  The kernel of "Nietzsche Is Wrong About the Death. The Living Does Not Die.", the
  fourth of six papers on Søren Kierkegaard and Friedrich Nietzsche, and the first on
  Nietzsche.
  Core Lean 4.19.0. No import, no axiom, no proof left open.

  The state and its three axes are carried from Reason Is the Gift, whose state is
  Indictment I's: the imprint (L1), what stands; the impression (L2), what the real
  makes on the one who holds it, the axis on which the paper reads what men hold; the
  kinetics (L3), the act, the axis on which the paper reads a deed. That each axis is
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

  The model has no term for Allah ﷻ, and none for a man, a belief, a death, a murder, a
  time, a return or a judgment; the readings named `held`, `made`, `again` and `reckoning`
  are maps on the states, named for what the paper sets on them. The paper sets his
  sentences and the books' on the model by twelve identifications, listed in its Section 3.
  Among them: what men hold, the belief of his §343, as the reading `held`, which registers
  the impression alone (Laws 2, 4 to 7, 9, 10 and 16); a god men make, the image of Isa
  44:13, and the «Gott» his §125 names killed, as his own §343 glosses it, as a reading
  `made g` read from `held` (Laws 4 to 6, 9, 10 and 16); men ceasing to hold, and every
  act of men's hands on what they hold, as a change of the impression alone, `unbelief`
  and `byHand` (Laws 2, 4, 7, 9 and 16); what stands, the heavens and the earth as made,
  as the imprint (Laws 5 to 9 and 16, Gift Law 7); the shadow of his §108 as a reading
  read through a further map from `made g` (Gift Law 1 and Law 3); a deed as the act, and
  its opposite as `flip` (Laws 5, 11, 12, 14 and 16); the question of his §341, put alike
  at every deed, as the reading `again` (Laws 11, 12 and 14); the life given back, at
  every count the state as it was, as `returns n` (Law 13, with Gift Law 4); the
  reckoning of the books as the reading `reckoning`, which registers the deed (Law 14);
  the one returned at his death, by the sentence «im Nu bin ich ein Nichts», as the empty
  reading (Law 15, Gift Laws 7 and 11); and what men will into the place of the dead,
  with the one the man of §341 would hail as a god, as `made g` read from their willing,
  their ceasing to will being `unbelief` (Laws 4, 5 and 16). Those are the paper's
  identifications; every law is a theorem
  about the model. No reading of the model is set for Allah ﷻ: the Living who does not
  die is read at TEXT on the verses, never as a reading, never as read from or as a
  source, and never counted; the model shows only that an act of men's hands moves what
  men hold alone and leaves what stands as it was.
  Law 1 states what Gift Law 1 proved, said of a reading read from another: the statement
  of Hegel III, Law 1, and of Schopenhauer I, Law 1; Law 3 states Hegel III, Law 9, which
  Heidegger I restates as its Law 3 and Schopenhauer I as its Law 10; the first conjunct of
  Law 5 is an instance of Schopenhauer I, Law 4, whose eye registers the impression alone
  as `held` does here; Law 8 is built in the form of Schopenhauer III, Law 19, with the
  imprint in the place of the address; the second conjunct of Law 9 is the first conjunct
  of Schopenhauer I, Law 11; Law 10 is Schopenhauer I, Law 14, at `made g`; the third
  conjunct of Law 14 is an instance of Schopenhauer III, Law 23, and its first and third
  conjuncts pair the two measures as Law 6 of Spinoza Is Wrong About God pairs them, on other
  readings; the first conjunct of Law 15 is Hegel III, Law 9, at the empty reading, and its
  second an instance of Heidegger I, Law 4. Each is restated so that the file compiles alone,
  and the paper cites them.
-/
set_option autoImplicit false
namespace NietzscheDeath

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

/-- The three axes read as theses: the imprint, the impression, the deed. -/
def imprint : State → Bool := fun s => s.1
def impression : State → Bool := fun s => s.2.1
def deed : State → Bool := fun s => s.2.2

/-- What men hold: the impression alone, the reading the paper calls `held`. -/
def held : State → Bool := fun s => s.2.1

/-- A thing made from what men hold: whatever a map `g` takes their holding to. -/
def made {α : Type} (g : Bool → α) : State → α := fun s => g (held s)

/-- An act of men's hands on what they hold: it changes the impression by `a`, and
    leaves what stands and the deed as they were. -/
def byHand (a : Bool → Bool) : State → State := fun s => (s.1, a s.2.1, s.2.2)

/-- Men cease to hold: the act that empties the impression. -/
def unbelief : State → State := byHand (fun _ => false)

/-- The opposite deed: the state with the act reversed, all else as it was. -/
def flip : State → State := fun s => (s.1, s.2.1, !s.2.2)

/-- The question of his §341, put alike at every deed: once more. -/
def again : State → Bool := fun _ => true

/-- The life given back, taken `n` times: at every `n`, the state as it was. -/
def returns : Nat → State → State
  | 0, s => s
  | n + 1, s => returns n s

/-- The reckoning: the reading that registers the deed. -/
def reckoning : State → Bool := fun s => s.2.2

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

/-! ## II · What men hold, and what is read from it -/

/-- Law 1. What is read from a reading holds no thesis that reading does not hold: Gift
    Law 1, said of a reading read from another, with the map quantified; cited. (The
    statement of Hegel III, Law 1, and of Schopenhauer I, Law 1.) -/
theorem what_is_read_from_holds_no_more {α β : Type} (r : State → α) (u : State → β)
    (P : State → Bool) (h : ReadFrom r u) (hr : Holds r P) : Holds u P :=
  match h with
  | ⟨g, hg⟩ => fun s t e => hr s t ((hg s).trans ((congrArg g e).trans (hg t).symm))

/-- Law 2. A belief can die: what men hold tells two states apart, and once men cease to
    hold, it says no at every state. -/
theorem a_belief_can_die : ¬ Constant held ∧ ∀ s : State, held (unbelief s) = false :=
  ⟨fun h => absurd (h (false, true, false) (false, false, false)) (by decide),
   fun _ => rfl⟩

/-- Law 3. Whatever is read from a reading that registers every state alike registers every
    state alike. (The statement of Hegel III, Law 9, restated as Heidegger I, Law 3.) -/
theorem what_is_read_from_the_empty_is_empty {α β : Type} (r : State → α) (n : State → β)
    (hn : Constant n) (h : ReadFrom r n) : Constant r :=
  match h with
  | ⟨g, hg⟩ => fun s t => (hg s).trans ((congrArg g (hn s t)).trans (hg t).symm)

/-- Law 4. What is made from what men hold is read from their holding, and it is emptied
    by emptying that holding: once men cease to hold, the made registers every state
    alike, and it is read from the empty reading. -/
theorem what_is_held_from_men_dies_with_their_holding {α : Type} (g : Bool → α) :
    ReadFrom (made g) held ∧ Constant (fun s => made g (unbelief s)) ∧
      ReadFrom (fun s => made g (unbelief s)) none :=
  ⟨⟨g, fun _ => rfl⟩, fun _ _ => rfl, ⟨fun _ => g false, fun _ => rfl⟩⟩

/-- Law 5. What is made from what men hold holds neither what stands nor the deed. (The
    first conjunct is an instance of Schopenhauer I, Law 4.) -/
theorem the_made_holds_neither_what_stands_nor_the_deed {α : Type} (g : Bool → α) :
    ¬ Holds (made g) imprint ∧ ¬ Holds (made g) deed :=
  ⟨fun h => absurd (h (true, false, false) (false, false, false) rfl) (by decide),
   fun h => absurd (h (false, false, true) (false, false, false) rfl) (by decide)⟩

/-- Law 6. What is made from what men hold agrees with what stands in name only: every
    thesis both hold says the same of every state. -/
theorem the_made_shares_with_what_stands_the_name_only {α : Type} (g : Bool → α) :
    NameOnly (made g) one :=
  fun _ hm ho s t => (hm s (t.1, s.2.1, s.2.2) rfl).trans (ho (t.1, s.2.1, s.2.2) t rfl)

/-! ## III · What men's hands reach, and what stands -/

/-- Law 7. Every act of men's hands on what they hold leaves what stands as it was, and
    at the full state their ceasing to hold changes what they hold: the murder reaches what
    men hold and not what stands. -/
theorem the_murder_reaches_what_men_hold_and_not_what_stands :
    (∀ (a : Bool → Bool) (s : State), one (byHand a s) = one s) ∧
      held (unbelief (true, true, true)) ≠ held (true, true, true) :=
  ⟨fun _ _ => rfl, by decide⟩

/-- Law 8. A reading that holds what stands is read from no reading that lacks it. (The
    form of Schopenhauer III, Law 19, with the imprint in the place of the address.) -/
theorem what_holds_what_stands_is_not_read_from_what_lacks_it {α β : Type} (r : State → α)
    (u : State → β) (hr : Holds r imprint) (hu : ¬ Holds u imprint) : ¬ ReadFrom r u :=
  fun h => hu (what_is_read_from_holds_no_more r u imprint h hr)

/-- Law 9. What stands is read neither from what men hold nor from anything made of it,
    it is not constant, and no act of men's hands makes it constant. -/
theorem no_act_of_the_readers_makes_what_stands_constant :
    (∀ {α : Type} (g : Bool → α), ¬ ReadFrom one (made g)) ∧ ¬ Constant one ∧
      ∀ a : Bool → Bool, ¬ Constant (fun s => one (byHand a s)) :=
  have hc : ¬ Constant one := fun h => absurd (h (true, false, false) (false, false, false))
    (by decide)
  ⟨fun g => what_holds_what_stands_is_not_read_from_what_lacks_it one (made g)
      none_loses_the_imprint.1 (the_made_holds_neither_what_stands_nor_the_deed g).1,
   hc, fun _ h => hc h⟩

/-- Law 10. What is made from what men hold, when it tells their holding apart, is alike
    with what they hold: the made is alike with what its makers hold. (Schopenhauer I,
    Law 14, at the made.) -/
theorem the_made_is_alike_with_what_its_makers_hold {α : Type} (g : Bool → α)
    (hg : g false ≠ g true) : Alike (made g) held :=
  have inj : ∀ a b : Bool, g a = g b → a = b := fun a b e =>
    match a, b, e with
    | false, false, _ => rfl
    | true, true, _ => rfl
    | false, true, e => absurd e hg
    | true, false, e => absurd e.symm hg
  ⟨impression, fun s t e => inj s.2.1 t.2.1 e, fun _ _ e => e,
   ⟨(false, true, false), (false, false, false), by decide⟩⟩

/-! ## IV · The return and the reckoning -/

/-- Law 11. A reading that registers a deed and its opposite alike holds no thesis that
    tells them apart, and it does not hold the deed. -/
theorem the_same_on_a_deed_and_its_opposite_holds_nothing_of_it {α : Type} (r : State → α)
    (hf : ∀ s : State, r (flip s) = r s) :
    (∀ P : State → Bool, Holds r P → ∀ s : State, P (flip s) = P s) ∧ ¬ Holds r deed :=
  ⟨fun _ h s => h (flip s) s (hf s),
   fun h => absurd (h (flip (false, false, false)) (false, false, false) (hf _)) (by decide)⟩

/-- Law 12. The question of his §341 is the same at a deed and at its opposite, it
    registers every state alike, and it does not hold the deed. -/
theorem once_more_is_said_alike_of_every_deed :
    (∀ s : State, again (flip s) = again s) ∧ Constant again ∧ ¬ Holds again deed :=
  ⟨fun _ => rfl, fun _ _ => rfl,
   (the_same_on_a_deed_and_its_opposite_holds_nothing_of_it again (fun _ => rfl)).2⟩

/-- Law 13. The life given back any number of times is the same state, and what the return
    holds, at any number of times, is exactly what the whole holds: numberless times give
    nothing new. -/
theorem numberless_times_give_nothing_new :
    (∀ (n : Nat) (s : State), returns n s = s) ∧
      ∀ (n : Nat) (P : State → Bool), Holds (returns n) P ↔ Holds three P :=
  have hr : ∀ (n : Nat) (s : State), returns n s = s := fun n =>
    Nat.rec (motive := fun n => ∀ s : State, returns n s = s) (fun _ => rfl)
      (fun _ ih s => ih s) n
  ⟨hr, fun n P =>
    ⟨fun _ => three_holds_every_thesis P,
     fun h s t e => h s t ((hr n s).symm.trans (e.trans (hr n t)))⟩⟩

/-- Law 14. The reckoning is greater than the question of his §341 and is not read from it,
    and a measure that ranks by refusals ranks the question above the reckoning. (The
    third conjunct is an instance of Schopenhauer III, Law 23; the first and the third pair
    the measures as Law 6 of Spinoza Is Wrong About God pairs them, on other readings.) -/
theorem the_reckoning_is_greater_and_the_measure_of_refusals_ranks_the_lesser :
    Greater reckoning again ∧ ¬ ReadFrom reckoning again ∧ Purer again reckoning :=
  have hd : Holds reckoning deed := fun _ _ e => e
  have hn : ¬ Holds again deed := once_more_is_said_alike_of_every_deed.2.2
  have up : ∀ P : State → Bool, Holds again P → Holds reckoning P :=
    fun _ h s t _ => h s t rfl
  ⟨⟨up, ⟨deed, hd, hn⟩⟩,
   fun h => hn (what_is_read_from_holds_no_more reckoning again deed h hd),
   ⟨fun P hr ha => hr (up P ha), ⟨deed, hn, hd⟩⟩⟩

/-- Law 15. Whatever is read from the empty reading is constant, and a return that gives
    back anything, telling two states apart, is not read from the empty reading: a return
    that gives back a life is not read from the one returned, if at his death he is
    nothing. (The first conjunct is Hegel III, Law 9, at the empty reading; the second is
    an instance of Heidegger I, Law 4.) -/
theorem a_return_is_not_read_from_the_one_who_is_nothing :
    (∀ {α : Type} (r : State → α), ReadFrom r none → Constant r) ∧
      ∀ {α : Type} (r : State → α), (∃ s t : State, r s ≠ r t) → ¬ ReadFrom r none :=
  ⟨fun r h => what_is_read_from_the_empty_is_empty r none (fun _ _ => rfl) h,
   fun r ⟨s, t, hne⟩ h =>
     hne (what_is_read_from_the_empty_is_empty r none (fun _ _ => rfl) h s t)⟩

/-! ## V · What is set in the place of the dead -/

/-- Law 16. What men will into the place of the dead, read from their willing, is emptied
    when their willing is emptied, holds neither what stands nor the deed, is not what
    stands, and agrees with what stands in name only: what lives because men will it is
    made. -/
theorem what_lives_because_we_will_it_is_made {α : Type} (g : Bool → α) :
    Constant (fun s => made g (unbelief s)) ∧ ¬ Holds (made g) imprint ∧
      ¬ Holds (made g) deed ∧ ¬ ReadFrom one (made g) ∧ NameOnly (made g) one :=
  ⟨(what_is_held_from_men_dies_with_their_holding g).2.1,
   (the_made_holds_neither_what_stands_nor_the_deed g).1,
   (the_made_holds_neither_what_stands_nor_the_deed g).2,
   no_act_of_the_readers_makes_what_stands_constant.1 g,
   the_made_shares_with_what_stands_the_name_only g⟩

end NietzscheDeath

#print axioms NietzscheDeath.deeper_adds_nothing
#print axioms NietzscheDeath.three_holds_every_thesis
#print axioms NietzscheDeath.none_loses_the_imprint
#print axioms NietzscheDeath.emptiness_holds_only_the_trivial
#print axioms NietzscheDeath.it_is_not_nothing
#print axioms NietzscheDeath.what_is_read_from_holds_no_more
#print axioms NietzscheDeath.a_belief_can_die
#print axioms NietzscheDeath.what_is_read_from_the_empty_is_empty
#print axioms NietzscheDeath.what_is_held_from_men_dies_with_their_holding
#print axioms NietzscheDeath.the_made_holds_neither_what_stands_nor_the_deed
#print axioms NietzscheDeath.the_made_shares_with_what_stands_the_name_only
#print axioms NietzscheDeath.the_murder_reaches_what_men_hold_and_not_what_stands
#print axioms NietzscheDeath.what_holds_what_stands_is_not_read_from_what_lacks_it
#print axioms NietzscheDeath.no_act_of_the_readers_makes_what_stands_constant
#print axioms NietzscheDeath.the_made_is_alike_with_what_its_makers_hold
#print axioms NietzscheDeath.the_same_on_a_deed_and_its_opposite_holds_nothing_of_it
#print axioms NietzscheDeath.once_more_is_said_alike_of_every_deed
#print axioms NietzscheDeath.numberless_times_give_nothing_new
#print axioms NietzscheDeath.the_reckoning_is_greater_and_the_measure_of_refusals_ranks_the_lesser
#print axioms NietzscheDeath.a_return_is_not_read_from_the_one_who_is_nothing
#print axioms NietzscheDeath.what_lives_because_we_will_it_is_made
