/-
  Kierkegaard_Despair_Kernel.lean
  The kernel of "Kierkegaard Is Wrong About Despair. Not Every Man Is in Despair.", the
  third of six papers on Søren Kierkegaard and Friedrich Nietzsche, and the third on
  Kierkegaard.
  Core Lean 4.19.0. No import, no axiom, no proof left open.

  The state and its three axes are carried from Reason Is the Gift, whose state is
  Indictment I's: the imprint (L1), what stands, which the paper reads as the first
  making of the soul; the impression (L2), what the real makes on the one who knows,
  the axis on which the paper reads what is shown to the soul; the kinetics (L3), the act
  that binds the one to the other, the axis on which the paper reads the soul's taking of
  a way, its deed and its turning. That each axis is one bit, and that every state exists,
  are Indictment I's two premises; here they are the type of the model, its eight states,
  and no law takes either as a hypothesis.
  A reading sends a state to what it registers; a thesis is a yes-or-no verdict on a
  state; a reading holds a thesis when the thesis cannot differ between two states the
  reading registers alike. A reading determines when it tells every two states apart, and
  it is constant when it registers every state alike. A reading is read from another when
  some map takes what the other registers to what it registers. One reading is greater
  than another when it holds every thesis the other holds and one more; one is purer than
  another when it refuses every thesis the other refuses and one more. Two readings agree
  in name only when every thesis both hold says the same of every state; they are alike
  when some thesis both hold tells two states apart.

  The model has no term for Allah ﷻ, and none for a self, a spirit, a sin, a despair, an
  anxiety, a power or a time; the readings named `deed`, `relation` and `way` are maps on
  the states, named for what the paper sets on them. The paper sets his sentences and the
  Book's on the model by twelve identifications, listed in its Section 3, whose Section 12
  names the laws each bears on. Among them: the soul's first making, the synthesis his
  p. 130 says was from the hand in the right relation, as the imprint (Laws 3, 4 and 17);
  his self, the derived, posited relation of his p. 128, as the reading `relation`, which
  registers what stands and what is shown and not the act (Laws 2, 8 and 9); his despair,
  which his p. 130 says lies in the man himself and which he could not have were the
  synthesis not from the hand in the right relation, as a thesis no wherever the imprint
  is no, no at the state his formula describes and yes at the state that differs from it
  in the act alone, which Law 17 gives is held neither by the making read alone, nor by
  `relation`, nor by `way`, nor by `deed` (Laws 6, 7, 9 and 17); his sentence that no man has
  lived or lives outside Christendom who is not in despair as saying of each man it names
  that the thesis of his despair is yes at his state, read over the states those men are
  in and not over every state, so that no law convicts it (Laws 5, 6 and 7 say what a
  thesis yes of every state would be, and are set on no sentence of his); the state his formula describes, in which despair is wholly
  rooted out, as the state in which every axis is yes (Laws 6 and 7); the deed and its
  turning as the reading `deed` (Laws 4, 8, 9 and 18); his sin, his despair before Gud,
  as the thesis of his despair (Laws 9 and 17); his definition of faith, which his p. 161
  says is his formula, as a thesis yes at the state of the formula and no at the state
  that differs from it in the act alone (Law 9); his anxiety, freedom's actuality as
  possibility for possibility, which refers to nothing definite, as a reading that does
  not hold the taking, of which a reading read from the empty reading is the furthest
  (Law 16; Laws 12, 13 and 15 at that furthest reading); and the way shown, the two ways set before the
  soul, as the reading `way` (Laws 3, 14, 15 and 16).
  The verses are witnesses of the shape of the laws, Laws 10, 11 and 18 among them. Those
  are the paper's identifications; every law is a theorem about the model.
  No reading of the model is set for Allah ﷻ; his «Gud» and «den Magt, som satte det»
  are read at IDENTIFICATION of position only, as the position from which the self is
  posited, and never as a reading.
  Law 1 states what Gift Law 1 proved, said of a reading read from another, and is Law 1
  of Spinoza Is Wrong About God whole; the first, second and fifth conjuncts of Law 2
  state the first conjuncts of Gift Laws 2, 18 and 6; the first conjunct of Law 4 is the
  third conjunct of Gift Law 23; the first conjunct of Law 9 restates Gift Law 8, and its
  third is the second conjunct of Gift Law 5;
  Laws 12, 13 and 14 state Heidegger I, Laws 2, 3 and 4, the first two of which that
  kernel gives as the statements of Hegel II, Law 2, and Hegel III, Law 9; the first
  conjunct of Law 15 is Law 13 said of the empty reading, and one direction of Hegel III,
  Law 10; and the fourth conjunct of Law 16 is an instance of Heidegger I, Law 4.
  Laws 3, 5, 6, 7, 8 and 17 are this paper's, the first conjunct of Law 5 following at
  once from Gift Law 11; so are Laws 10, 11 and 18, built in the form of Law 6 of Spinoza
  Is Wrong About God, Law 10 in the form of its second conjunct, on other readings, and
  restating none of it. The reading `relation` is the reading `two` of Reason Is the Gift. Each law an earlier kernel proved is restated so that the file compiles alone,
  and the paper cites it.
-/
set_option autoImplicit false
namespace KierkegaardDespair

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

/-- The act alone: the deed and its turning, the reading the paper calls `deed`. -/
def deed : State → Bool := fun s => s.2.2

/-- What stands and what is shown, without the act: the reading the paper calls
    `relation`. -/
def relation : State → Bool × Bool := fun s => (s.1, s.2.1)

/-- What is shown and what is taken, without the making: the reading the paper calls
    `way`. -/
def way : State → Bool × Bool := fun s => (s.2.1, s.2.2)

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

/-- Carried, Gift Law 20. The whole tells the full state from the state in which every axis
    is no. -/
theorem it_is_not_nothing : three (true, true, true) ≠ three (false, false, false) :=
  fun h => by cases h

/-! ## II · The self posited -/

/-- Law 1. What is read from a reading holds no thesis that reading does not hold: Gift
    Law 1, said of a reading read from another, with the map quantified, and Law 1 of
    Spinoza Is Wrong About God whole; cited. -/
theorem what_is_read_from_holds_no_more {α β : Type} (r : State → α) (u : State → β)
    (P : State → Bool) (h : ReadFrom r u) (hr : Holds r P) : Holds u P :=
  match h with
  | ⟨g, hg⟩ => fun s t e => hr s t ((hg s).trans ((congrArg g e).trans (hg t).symm))

/-- Law 2. The relation is read from the whole, the whole is not read from it, the relation
    does not determine, and it holds what stands and what is shown: a derived relation does
    not give back the whole it is read from. (The first, second and fifth conjuncts state
    the first conjuncts of Gift Laws 2, 18 and 6.) -/
theorem the_derived_relation_does_not_give_back_the_whole :
    ReadFrom relation three ∧ ¬ ReadFrom three relation ∧ ¬ Determines relation ∧
    Holds relation imprint ∧ Holds relation impression :=
  have hd : ¬ Determines relation := fun h =>
    absurd (h (true, true, true) (true, true, false) rfl) (by decide)
  ⟨⟨fun s => (s.1, s.2.1), fun _ => rfl⟩,
   fun h => match h with
     | ⟨g, hg⟩ => hd (fun s t e => (hg s).trans ((congrArg g e).trans (hg t).symm)),
   hd,
   fun s t e => show s.1 = t.1 from congrArg (fun p : Bool × Bool => p.1) e,
   fun s t e => show s.2.1 = t.2.1 from congrArg (fun p : Bool × Bool => p.2) e⟩

/-! ## III · The first making, and what the way tells apart -/

/-- Law 3. A thesis held by the way, what is shown and what is taken, that tells two states
    apart is not held by the first making read alone: what the way tells apart the making
    does not hold. -/
theorem what_the_way_tells_apart_the_making_does_not_hold (P : State → Bool)
    (hw : Holds way P) (hne : ∃ s t : State, P s ≠ P t) : ¬ Holds one P :=
  fun ho =>
    match hne with
    | ⟨s, t, h⟩ =>
      h ((hw s (true, s.2.1, s.2.2) rfl).trans
        ((ho (true, s.2.1, s.2.2) (true, t.2.1, t.2.2) rfl).trans
          (hw (true, t.2.1, t.2.2) t rfl)))

/-- Law 4. The deed does not hold what stands and does not determine, and at either value of
    the act there is a state in which what stands is yes: no value of the act removes what
    stands, and the act does not decide it either way. (The first conjunct is the third conjunct of Gift Law 23.) -/
theorem the_act_does_not_remove_what_stands :
    ¬ Holds deed imprint ∧ ¬ Determines deed ∧
    ∀ b : Bool, ∃ s : State, act s = b ∧ imprint s = true :=
  ⟨fun h => absurd (h (true, true, true) (false, true, true) rfl) (by decide),
   fun h => absurd (h (true, true, true) (false, true, true) rfl) (by decide),
   fun b => ⟨(true, true, b), rfl, rfl⟩⟩

/-! ## IV · What is said of every state alike -/

/-- Law 5. A thesis said yes of every state is held by the empty reading, and the empty
    reading holds neither what is shown nor the act: what is said of every soul alike is
    held by the reading `none`, and it is no verdict on what is shown to any soul or on what
    it does. (The first conjunct follows at once from Gift Law 11.) -/
theorem what_is_said_of_every_state_is_said_of_none :
    (∀ P : State → Bool, (∀ s : State, P s = true) → Holds none P) ∧
    ¬ Holds none impression ∧ ¬ Holds none act :=
  ⟨fun P h => (emptiness_holds_only_the_trivial P).2 (fun s t => (h s).trans (h t).symm),
   fun h => absurd (h (false, true, false) (false, false, false) rfl) (by decide),
   fun h => absurd (h (false, false, true) (false, false, false) rfl) (by decide)⟩

/-- Law 6. The state in which every axis is yes is a state of the model, and a thesis that
    says no there is not yes at every state: the universal fails at the soul at rest. -/
theorem the_universal_fails_at_the_soul_at_rest :
    (imprint (true, true, true) = true ∧ impression (true, true, true) = true ∧
      act (true, true, true) = true) ∧
    ∀ P : State → Bool, P (true, true, true) = false → ¬ ∀ s : State, P s = true :=
  ⟨⟨rfl, rfl, rfl⟩,
   fun P h hall => absurd ((hall (true, true, true)).symm.trans h) (by decide)⟩

/-- Law 7. No thesis is both yes at every state and a thesis that tells two states apart:
    a thesis said yes of every state does not tell the state his formula describes from the
    rest. -/
theorem the_universal_and_the_telling_apart_do_not_stand_together (P : State → Bool) :
    ¬ ((∀ s : State, P s = true) ∧ ∃ s t : State, P s ≠ P t) :=
  fun ⟨hall, ⟨s, t, hne⟩⟩ => hne ((hall s).trans (hall t).symm)

/-! ## V · The deed, the standing, and the turning -/

/-- Law 8. The deed is not read from the relation, the relation is not read from the deed,
    and there is a state in which the act is no and what is shown and what stands are yes: a
    deed read on the act is told apart from the standing of the self. -/
theorem the_deed_is_told_apart_from_the_standing :
    ¬ ReadFrom deed relation ∧ ¬ ReadFrom relation deed ∧
    ∃ s : State, act s = false ∧ impression s = true ∧ imprint s = true :=
  have hra : ¬ Holds relation act := fun h =>
    absurd (h (true, true, true) (true, true, false) rfl) (by decide)
  have hdi : ¬ Holds deed imprint := the_act_does_not_remove_what_stands.1
  ⟨fun h => hra (what_is_read_from_holds_no_more deed relation act h (fun _ _ e => e)),
   fun h => hdi (what_is_read_from_holds_no_more relation deed imprint h
     (fun s t e => show s.1 = t.1 from congrArg (fun p : Bool × Bool => p.1) e)),
   ⟨(true, true, false), rfl, rfl, rfl⟩⟩

/-- Law 9. The relation registers alike the two states that differ in the act alone, which
    the deed tells apart; every thesis the relation holds says the same of both; and the
    relation does not hold the act: a definition held by the standing does not see the deed
    or its turning. (The first conjunct restates Gift Law 8, and the third is the second
    conjunct of Gift Law 5.) -/
theorem the_standing_does_not_see_the_turning :
    (∀ a b : Bool, relation (a, b, false) = relation (a, b, true) ∧
      deed (a, b, false) ≠ deed (a, b, true)) ∧
    (∀ P : State → Bool, Holds relation P → ∀ a b : Bool, P (a, b, false) = P (a, b, true)) ∧
    ¬ Holds relation act :=
  ⟨fun _ _ => ⟨rfl, fun h => by cases h⟩,
   fun _ hp a b => hp (a, b, false) (a, b, true) rfl,
   fun h => absurd (h (true, true, true) (true, true, false) rfl) (by decide)⟩

/-- Law 10. The whole is greater than the relation, and the relation is not greater than
    the whole: what is held in the standing alone, with nothing acting, is not the greatest
    by its own measure. (The form of the second conjunct of Law 6 of
    Spinoza Is Wrong About God, on other readings.) -/
theorem the_standing_alone_is_not_the_greatest :
    Greater three relation ∧ ¬ Greater relation three :=
  have hra : ¬ Holds relation act := the_standing_does_not_see_the_turning.2.2
  ⟨⟨fun P _ => three_holds_every_thesis P, ⟨act, three_holds_every_thesis act, hra⟩⟩,
   fun ⟨h, _⟩ => hra (h act (three_holds_every_thesis act))⟩

/-- Law 11. A measure that ranks by refusals ranks the relation above the whole, and the
    whole is the greater: the measure that refuses the deed ranks the lesser first. (The
    form of Law 6 of Spinoza Is Wrong About God, on other readings.) -/
theorem the_measure_that_refuses_the_deed_ranks_the_lesser :
    (Purer relation three ∧ ¬ Purer three relation) ∧
    (Greater three relation ∧ ¬ Greater relation three) :=
  have hra : ¬ Holds relation act := the_standing_does_not_see_the_turning.2.2
  ⟨⟨⟨fun P h3 => absurd (three_holds_every_thesis P) h3,
     ⟨act, hra, three_holds_every_thesis act⟩⟩,
    fun ⟨_, ⟨P, h3, _⟩⟩ => h3 (three_holds_every_thesis P)⟩,
   the_standing_alone_is_not_the_greatest⟩

/-! ## VI · The possibility read from nothing, and the way shown -/

/-- Law 12. The nothing determines nothing: two distinct states stand behind its one face.
    (The statement of Heidegger I, Law 2, which is the statement of Hegel II, Law 2.) -/
theorem the_nothing_determines_nothing {α : Type} (n : State → α) (hn : Constant n) :
    ¬ Determines n :=
  fun h => absurd (h (true, true, true) (false, false, false) (hn _ _)) (fun e => by cases e)

/-- Law 13. Whatever is read from a reading that registers every state alike registers
    every state alike. (The statement of Heidegger I, Law 3, which is the statement of
    Hegel III, Law 9.) -/
theorem what_is_read_from_the_nothing_is_nothing {α β : Type} (r : State → α)
    (n : State → β) (hn : Constant n) (h : ReadFrom r n) : Constant r :=
  match h with
  | ⟨g, hg⟩ => fun s t => (hg s).trans ((congrArg g (hn s t)).trans (hg t).symm)

/-- Law 14. A reading that tells some two states apart was not read from the nothing.
    (The statement of Heidegger I, Law 4.) -/
theorem what_tells_apart_is_not_read_from_the_nothing {α β : Type} (r : State → α)
    (n : State → β) (hn : Constant n) (h : ∃ s t : State, r s ≠ r t) : ¬ ReadFrom r n :=
  fun hr =>
    match h with
    | ⟨s, t, hne⟩ => hne (what_is_read_from_the_nothing_is_nothing r n hn hr s t)

/-- Law 15. A reading read from the empty reading registers every state alike, holds
    neither the act nor what is shown, agrees with the way in name only, and is not alike
    with it: a possibility of possibility read from nothing tells no taking from another.
    (The first conjunct is Law 13 said of the empty reading, and one direction of
    Hegel III, Law 10.) -/
theorem a_possibility_read_from_nothing_holds_no_taking {α : Type} (r : State → α)
    (h : ReadFrom r none) :
    Constant r ∧ ¬ Holds r act ∧ ¬ Holds r impression ∧ NameOnly r way ∧ ¬ Alike r way :=
  have hc : Constant r := what_is_read_from_the_nothing_is_nothing r none (fun _ _ => rfl) h
  ⟨hc,
   fun ha => absurd (ha (false, false, true) (false, false, false)
     (hc (false, false, true) (false, false, false))) (by decide),
   fun hi => absurd (hi (false, true, false) (false, false, false)
     (hc (false, true, false) (false, false, false))) (by decide),
   fun _ hr _ s t => hr s t (hc s t),
   fun ⟨_, hr, _, ⟨s, t, hne⟩⟩ => hne (hr s t (hc s t))⟩

/-- Law 16. The way holds what is shown and the act, tells apart the two takings at every
    standing, and is not read from the empty reading: the way shown tells the two takings
    apart. (The fourth conjunct is an instance of Heidegger I, Law 4.) -/
theorem the_way_shown_tells_the_two_takings_apart :
    Holds way impression ∧ Holds way act ∧
    (∀ a b : Bool, way (a, b, true) ≠ way (a, b, false)) ∧ ¬ ReadFrom way none :=
  ⟨fun s t e => show s.2.1 = t.2.1 from congrArg (fun p : Bool × Bool => p.1) e,
   fun s t e => show s.2.2 = t.2.2 from congrArg (fun p : Bool × Bool => p.2) e,
   fun _ _ h => absurd (show true = false from congrArg (fun p : Bool × Bool => p.2) h)
     (by decide),
   what_tells_apart_is_not_read_from_the_nothing way none (fun _ _ => rfl)
     ⟨(false, false, true), (false, false, false),
      fun h => absurd (show true = false from congrArg (fun p : Bool × Bool => p.2) h)
        (by decide)⟩⟩

/-! ## VII · The misrelation, and the deed alone -/

/-- Law 17. A thesis that is no wherever what stands is no, no at the state in which every
    axis is yes, and yes at the state that differs from it in the act alone, is held
    neither by the first making read alone, nor by the relation, nor by the way, nor by the
    deed; and such a thesis exists: the misrelation needs the making and the act together. -/
theorem the_misrelation_needs_the_making_and_the_act :
    (∀ P : State → Bool, (∀ s : State, imprint s = false → P s = false) →
      P (true, true, true) = false → P (true, true, false) = true →
      ¬ Holds one P ∧ ¬ Holds relation P ∧ ¬ Holds way P ∧ ¬ Holds deed P) ∧
    ∃ P : State → Bool, (∀ s : State, imprint s = false → P s = false) ∧
      P (true, true, true) = false ∧ P (true, true, false) = true :=
  ⟨fun P h0 h1 h2 =>
    have hw : P (false, true, false) = false := h0 (false, true, false) rfl
    ⟨fun h => absurd ((h1.symm.trans (h (true, true, true) (true, true, false) rfl)).trans h2)
       (by decide),
     fun h => absurd ((h1.symm.trans (h (true, true, true) (true, true, false) rfl)).trans h2)
       (by decide),
     fun h => absurd ((hw.symm.trans (h (false, true, false) (true, true, false) rfl)).trans h2)
       (by decide),
     fun h => absurd ((hw.symm.trans (h (false, true, false) (true, true, false) rfl)).trans h2)
       (by decide)⟩,
   ⟨fun s => s.1 && !s.2.2,
    fun s h => show (s.1 && !s.2.2) = false from
      congrArg (fun x : Bool => x && !s.2.2) (show s.1 = false from h),
    rfl, rfl⟩⟩

/-- Law 18. The whole is greater than the deed, and the deed is not greater than the whole;
    a measure that ranks by refusals ranks the deed above the whole, and not the whole above
    the deed: the deed alone, with nothing standing, is not the greatest either, and the
    measure that refuses the standing ranks the lesser first. (Law 11 with the deed in place
    of the relation and its two pairs in the other order, the Greater pair first; Law 11
    is in the form of Law 6 of Spinoza Is Wrong About God.) -/
theorem the_deed_alone_is_not_the_greatest :
    (Greater three deed ∧ ¬ Greater deed three) ∧ (Purer deed three ∧ ¬ Purer three deed) :=
  have hdi : ¬ Holds deed imprint := the_act_does_not_remove_what_stands.1
  ⟨⟨⟨fun P _ => three_holds_every_thesis P, ⟨imprint, three_holds_every_thesis imprint, hdi⟩⟩,
    fun ⟨h, _⟩ => hdi (h imprint (three_holds_every_thesis imprint))⟩,
   ⟨⟨fun P h3 => absurd (three_holds_every_thesis P) h3,
     ⟨imprint, hdi, three_holds_every_thesis imprint⟩⟩,
    fun ⟨_, ⟨P, h3, _⟩⟩ => h3 (three_holds_every_thesis P)⟩⟩

end KierkegaardDespair

#print axioms KierkegaardDespair.deeper_adds_nothing
#print axioms KierkegaardDespair.three_holds_every_thesis
#print axioms KierkegaardDespair.none_loses_the_imprint
#print axioms KierkegaardDespair.emptiness_holds_only_the_trivial
#print axioms KierkegaardDespair.it_is_not_nothing
#print axioms KierkegaardDespair.what_is_read_from_holds_no_more
#print axioms KierkegaardDespair.the_derived_relation_does_not_give_back_the_whole
#print axioms KierkegaardDespair.what_the_way_tells_apart_the_making_does_not_hold
#print axioms KierkegaardDespair.the_act_does_not_remove_what_stands
#print axioms KierkegaardDespair.what_is_said_of_every_state_is_said_of_none
#print axioms KierkegaardDespair.the_universal_fails_at_the_soul_at_rest
#print axioms KierkegaardDespair.the_universal_and_the_telling_apart_do_not_stand_together
#print axioms KierkegaardDespair.the_deed_is_told_apart_from_the_standing
#print axioms KierkegaardDespair.the_standing_does_not_see_the_turning
#print axioms KierkegaardDespair.the_standing_alone_is_not_the_greatest
#print axioms KierkegaardDespair.the_measure_that_refuses_the_deed_ranks_the_lesser
#print axioms KierkegaardDespair.the_nothing_determines_nothing
#print axioms KierkegaardDespair.what_is_read_from_the_nothing_is_nothing
#print axioms KierkegaardDespair.what_tells_apart_is_not_read_from_the_nothing
#print axioms KierkegaardDespair.a_possibility_read_from_nothing_holds_no_taking
#print axioms KierkegaardDespair.the_way_shown_tells_the_two_takings_apart
#print axioms KierkegaardDespair.the_misrelation_needs_the_making_and_the_act
#print axioms KierkegaardDespair.the_deed_alone_is_not_the_greatest
