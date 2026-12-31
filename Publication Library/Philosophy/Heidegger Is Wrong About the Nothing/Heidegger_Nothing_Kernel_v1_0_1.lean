/-
  Heidegger_Nothing_Kernel.lean
  The kernel of "Heidegger Is Wrong About the Nothing. The Nothing Gives Nothing."
  Core Lean 4.19.0. No import, no axiom, no proof left open.

  The state and its three axes are carried from Reason Is the Gift, whose state is
  Indictment I's: the imprint (L1), what stands; the impression (L2), what
  the real makes on the one who knows; the kinetics (L3), the act that binds the one to the
  other. That each axis is one bit is Indictment I's premise, carried here.
  A reading sends a state to what it registers; a thesis is a yes-or-no claim on a state;
  a reading holds a thesis when the thesis cannot differ between two states the reading
  registers alike. A reading determines when it tells every two states apart, and it is
  constant when it registers every state alike. A reading is read from another when some
  map takes what the other registers to what it registers.

  The model has no term for Allah ﷻ, and none for a maker, a knower or a mood. The paper
  sets his sentences and the Book's on the model by fourteen identifications, listed in its
  Section 3. Among them: his nothing as a constant reading, no object and no being at all
  (Was ist Metaphysik?, 1929, p. 20); what the nothing yields of itself as a reading read
  from it (Laws 3, 13 and 17); the revealing of beings as a reading that tells two states
  apart (Law 4); the nothing met in one with beings as a whole, and Dasein held out into
  it, as a reading joined to it, his «in eins mit» (Laws 5 and 6); an annihilation as an
  act whose every yield is constant (Laws 8 and 13); the Not of a thesis as its negation,
  and the Not before any thesis as the map alone (Laws 10, 15 and 19); to come to be from,
  as to be read from (Laws 9, 11, 12, 14 and 19); and the impossibility of determinability
  his p. 16 gives that before which anxiety is anxious, as holding no thesis that tells
  two states apart, which Law 18 proves, for values that can be compared, is to be
  constant; Laws 16 and 17 say that what the whole, or a thesis, is read from holds such
  a thesis. Those are the paper's identifications; every law is a theorem about the model.
  Laws 1, 2, 3, 11 and 19 state what earlier kernels of the author proved (Hegel II,
  Laws 1 and 2; Hegel III, Laws 9 and 12; Gift Law 17); they are restated so that the
  file compiles alone, and the paper cites them.
-/
set_option autoImplicit false
namespace HeideggerNothing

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

/-- The readings of Reason Is the Gift: the whole, the imprint alone, none. -/
def three : State → State := fun s => s
def one : State → Bool := fun s => s.1
def none : State → Unit := fun _ => ()

/-- The imprint read alone, as a thesis. -/
def imprint : State → Bool := fun s => s.1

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

/-! ## II · The nothing -/

/-- Law 1. A reading that registers every state alike holds a thesis exactly when the thesis
    says the same of every state. (The statement of Hegel II, Law 1.) -/
theorem the_nothing_holds_only_the_trivial {α : Type} (n : State → α) (hn : Constant n)
    (P : State → Bool) : Holds n P ↔ ∀ s t : State, P s = P t :=
  ⟨fun h s t => h s t (hn s t), fun h s t _ => h s t⟩

/-- Law 2. The nothing determines nothing: two distinct states stand behind its one face.
    (The statement of Hegel II, Law 2.) -/
theorem the_nothing_determines_nothing {α : Type} (n : State → α) (hn : Constant n) :
    ¬ Determines n :=
  fun h => absurd (h (true, true, true) (false, false, false) (hn _ _)) (fun e => by cases e)

/-- Law 3. Whatever is read from the nothing registers every state alike. (The statement of
    Hegel III, Law 9.) -/
theorem what_is_read_from_the_nothing_is_nothing {α β : Type} (r : State → α) (n : State → β)
    (hn : Constant n) (h : ReadFrom r n) : Constant r :=
  match h with
  | ⟨g, hg⟩ => fun s t => (hg s).trans ((congrArg g (hn s t)).trans (hg t).symm)

/-- Law 4. A reading that tells some two states apart was not read from the nothing. -/
theorem what_tells_apart_is_not_read_from_the_nothing {α β : Type} (r : State → α)
    (n : State → β) (hn : Constant n) (h : ∃ s t : State, r s ≠ r t) : ¬ ReadFrom r n :=
  fun hr =>
    match h with
    | ⟨s, t, hne⟩ => hne (what_is_read_from_the_nothing_is_nothing r n hn hr s t)

/-- Law 5. A reading joined to the nothing holds exactly what it holds alone. -/
theorem held_out_into_the_nothing_adds_nothing {α β : Type} (r : State → α) (n : State → β)
    (hn : Constant n) (P : State → Bool) :
    Holds (fun s => (r s, n s)) P ↔ Holds r P :=
  ⟨fun h s t e => h s t ((congrArg (fun x => (x, n s)) e).trans
      (congrArg (fun y => (r t, y)) (hn s t))),
   fun h s t e => h s t (congrArg Prod.fst e)⟩

/-- Law 6. Whatever is read from a reading joined to the nothing is read from the reading
    alone. -/
theorem what_comes_from_the_held_out_comes_from_the_reading {α β γ : Type} (r : State → α)
    (n : State → β) (hn : Constant n) (q : State → γ)
    (h : ReadFrom q (fun s => (r s, n s))) : ReadFrom q r :=
  match h with
  | ⟨g, hg⟩ => ⟨fun x => g (x, n (false, false, false)),
      fun s => (hg s).trans (congrArg (fun y => g (r s, y)) (hn s (false, false, false)))⟩

/-- Law 7. Two readings that each register every state alike hold exactly the same theses. -/
theorem two_nothings_hold_alike {α β : Type} (b : State → α) (n : State → β)
    (hb : Constant b) (hn : Constant n) (P : State → Bool) : Holds b P ↔ Holds n P :=
  ⟨fun h s t _ => h s t (hb s t), fun h s t _ => h s t (hn s t)⟩

/-- An act on readings annihilates when everything it yields registers every state alike. -/
def Annihilates {α β : Type} (N : (State → α) → (State → β)) : Prop :=
  ∀ r, Constant (N r)

/-- Law 8. Whatever an annihilating act yields holds only the theses that say the same of
    every state, and does not determine. -/
theorem what_annihilation_yields {α β : Type} (N : (State → α) → (State → β))
    (hN : Annihilates N) (r : State → α) :
    (∀ P : State → Bool, Holds (N r) P ↔ ∀ s t : State, P s = P t) ∧ ¬ Determines (N r) :=
  ⟨the_nothing_holds_only_the_trivial (N r) (hN r), the_nothing_determines_nothing (N r) (hN r)⟩

/-! ## III · What is given -/

/-- Law 9. The whole is given: it determines, it holds every thesis, and it is not read from
    the nothing. -/
theorem the_whole_is_given_not_drawn_from_nothing {β : Type} (n : State → β) (hn : Constant n) :
    Determines three ∧ (∀ P : State → Bool, Holds three P) ∧ ¬ ReadFrom three n :=
  ⟨fun _ _ e => e, three_holds_every_thesis,
   what_tells_apart_is_not_read_from_the_nothing three n hn
     ⟨(true, true, true), (false, false, false), it_is_not_nothing⟩⟩

/-- Law 10. The Not of a thesis is read from the thesis it negates; and where the thesis tells
    two states apart, its Not is not read from the nothing. -/
theorem the_not_is_read_from_what_it_negates (P : State → Bool) :
    ReadFrom (fun s => !(P s)) P ∧
    (∀ {β : Type} (n : State → β), Constant n → (∃ s t : State, P s ≠ P t) →
      ¬ ReadFrom (fun s => !(P s)) n) :=
  have inj : ∀ a b : Bool, (!a) = (!b) → a = b := fun a b =>
    match a, b with
    | true, true => fun _ => rfl
    | false, false => fun _ => rfl
    | true, false => fun h => Bool.noConfusion h
    | false, true => fun h => Bool.noConfusion h
  ⟨⟨fun b => !b, fun _ => rfl⟩,
   fun n hn h =>
     match h with
     | ⟨s, t, hne⟩ => what_tells_apart_is_not_read_from_the_nothing (fun x => !(P x)) n hn
         ⟨s, t, fun e => hne (inj (P s) (P t) e)⟩⟩

/-- Law 11. Whatever the whole is read from tells every two states apart. (Gift Law 17, said
    of a reading the whole is read from.) -/
theorem what_gives_the_whole_registers_the_whole {β : Type} (n : State → β)
    (h : ReadFrom three n) : Determines n :=
  match h with
  | ⟨g, hg⟩ => fun s t e =>
      ((hg s : s = g (n s))).trans ((congrArg g e).trans (hg t : t = g (n t)).symm)

/-- Law 12. The nothing gives nothing: it does not determine; what is read from it registers
    every state alike; nothing that tells two states apart is read from it, and the whole is
    not; joined to any reading it adds nothing, and what is read from the two is read from
    the reading alone; and the Not of a thesis that tells two states apart is not read from
    it. -/
theorem the_nothing_gives_nothing {β : Type} (n : State → β) (hn : Constant n) :
    ¬ Determines n ∧
    (∀ {α : Type} (r : State → α), ReadFrom r n → Constant r) ∧
    (∀ {α : Type} (r : State → α), (∃ s t : State, r s ≠ r t) → ¬ ReadFrom r n) ∧
    ¬ ReadFrom three n ∧
    (∀ {α : Type} (r : State → α) (P : State → Bool),
      Holds (fun s => (r s, n s)) P ↔ Holds r P) ∧
    (∀ {α γ : Type} (r : State → α) (q : State → γ),
      ReadFrom q (fun s => (r s, n s)) → ReadFrom q r) ∧
    (∀ P : State → Bool, (∃ s t : State, P s ≠ P t) → ¬ ReadFrom (fun s => !(P s)) n) :=
  ⟨the_nothing_determines_nothing n hn,
   fun r h => what_is_read_from_the_nothing_is_nothing r n hn h,
   fun r h => what_tells_apart_is_not_read_from_the_nothing r n hn h,
   fun h => the_nothing_determines_nothing n hn (what_gives_the_whole_registers_the_whole n h),
   fun r P => held_out_into_the_nothing_adds_nothing r n hn P,
   fun r q h => what_comes_from_the_held_out_comes_from_the_reading r n hn q h,
   fun P h => (the_not_is_read_from_what_it_negates P).2 n hn h⟩

/-! ## IV · What the nothing does, and what gives the whole -/

/-- Law 13. An act whose every yield is read from the nothing annihilates; and an act with a
    yield that tells two states apart does not annihilate. -/
theorem what_the_nothing_does_annihilates {α γ : Type} :
    (∀ {β : Type} (n : State → β), Constant n →
      ∀ N : (State → α) → (State → γ), (∀ r, ReadFrom (N r) n) → Annihilates N) ∧
    (∀ N : (State → α) → (State → γ), (∃ r : State → α, ∃ s t : State, N r s ≠ N r t) →
      ¬ Annihilates N) :=
  ⟨fun n hn N hN r => what_is_read_from_the_nothing_is_nothing (N r) n hn (hN r),
   fun _ h hA =>
     match h with
     | ⟨r, s, t, hne⟩ => hne (hA r s t)⟩

/-- Law 14. Whatever the whole is read from holds every thesis, as the whole does. -/
theorem what_gives_the_whole_holds_every_thesis {β : Type} (n : State → β)
    (h : ReadFrom three n) (P : State → Bool) : Holds n P :=
  fun s t e => congrArg P (what_gives_the_whole_registers_the_whole n h s t e)

/-! ## V · The Not before any thesis, what gives the whole, and what the nothing yields -/

/-- The Not before any thesis: the map that turns yes to no and no to yes, set alike at every
    state. -/
def bareNot : State → (Bool → Bool) := fun _ b => !b

/-- Law 15. The Not before any thesis is read from every reading, the nothing included; it
    registers every state alike, and holds only the theses that say the same of every
    state. -/
theorem the_not_before_any_thesis_is_a_nothing {β : Type} (u : State → β) :
    ReadFrom bareNot u ∧ Constant bareNot ∧
    (∀ P : State → Bool, Holds bareNot P ↔ ∀ s t : State, P s = P t) :=
  ⟨⟨fun _ b => !b, fun _ => rfl⟩, fun _ _ => rfl,
   fun P => the_nothing_holds_only_the_trivial bareNot (fun _ _ => rfl) P⟩

/-- Law 16. Whatever the whole is read from holds a thesis that tells two states apart: the
    imprint read alone. -/
theorem what_gives_the_whole_is_determinable {β : Type} (n : State → β)
    (h : ReadFrom three n) :
    Holds n imprint ∧ imprint (true, false, false) ≠ imprint (false, false, false) :=
  ⟨what_gives_the_whole_holds_every_thesis n h imprint, fun e => by cases e⟩

/-- Law 17. A thesis read from a reading is held by it, whether or not the reading is
    constant: whatever thesis the nothing yields, the nothing holds. -/
theorem what_the_nothing_yields_it_holds {β : Type} (n : State → β) (P : State → Bool)
    (h : ReadFrom P n) : Holds n P :=
  match h with
  | ⟨g, hg⟩ => fun s t e => (hg s).trans ((congrArg g e).trans (hg t).symm)

/-! ## VI · What holds no telling thesis, and what every reading gives -/

/-- Law 18. A reading into values that can be compared holds no thesis that tells two states
    apart exactly when it registers every state alike. -/
theorem to_hold_no_telling_thesis_is_to_be_constant {β : Type} [DecidableEq β]
    (n : State → β) :
    (∀ P : State → Bool, Holds n P → ∀ s t : State, P s = P t) ↔ Constant n :=
  ⟨fun h s t =>
    have hP : Holds n (fun x => decide (n x = n s)) :=
      fun _ _ e => congrArg (fun z => decide (z = n s)) e
    have e : decide (n s = n s) = decide (n t = n s) := h _ hP s t
    (of_decide_eq_true (e.symm.trans (decide_eq_true rfl))).symm,
   fun hc _ hP s t => hP s t (hc s t)⟩

/-- Law 19. A reading that registers every state alike is read from every reading. (The
    statement of Hegel III, Law 12.) -/
theorem the_nothing_is_read_from_every_reading {α β : Type} (n : State → β) (u : State → α)
    (hn : Constant n) : ReadFrom n u :=
  ⟨fun _ => n (false, false, false), fun s => hn s (false, false, false)⟩

end HeideggerNothing

#print axioms HeideggerNothing.deeper_adds_nothing
#print axioms HeideggerNothing.three_holds_every_thesis
#print axioms HeideggerNothing.none_loses_the_imprint
#print axioms HeideggerNothing.emptiness_holds_only_the_trivial
#print axioms HeideggerNothing.it_is_not_nothing
#print axioms HeideggerNothing.the_nothing_holds_only_the_trivial
#print axioms HeideggerNothing.the_nothing_determines_nothing
#print axioms HeideggerNothing.what_is_read_from_the_nothing_is_nothing
#print axioms HeideggerNothing.what_tells_apart_is_not_read_from_the_nothing
#print axioms HeideggerNothing.held_out_into_the_nothing_adds_nothing
#print axioms HeideggerNothing.what_comes_from_the_held_out_comes_from_the_reading
#print axioms HeideggerNothing.two_nothings_hold_alike
#print axioms HeideggerNothing.what_annihilation_yields
#print axioms HeideggerNothing.the_whole_is_given_not_drawn_from_nothing
#print axioms HeideggerNothing.the_not_is_read_from_what_it_negates
#print axioms HeideggerNothing.what_gives_the_whole_registers_the_whole
#print axioms HeideggerNothing.the_nothing_gives_nothing
#print axioms HeideggerNothing.what_the_nothing_does_annihilates
#print axioms HeideggerNothing.what_gives_the_whole_holds_every_thesis
#print axioms HeideggerNothing.the_not_before_any_thesis_is_a_nothing
#print axioms HeideggerNothing.what_gives_the_whole_is_determinable
#print axioms HeideggerNothing.what_the_nothing_yields_it_holds
#print axioms HeideggerNothing.to_hold_no_telling_thesis_is_to_be_constant
#print axioms HeideggerNothing.the_nothing_is_read_from_every_reading
