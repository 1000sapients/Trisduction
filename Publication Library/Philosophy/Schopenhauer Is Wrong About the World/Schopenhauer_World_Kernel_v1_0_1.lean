/-
  Schopenhauer_World_Kernel.lean
  The kernel of "Schopenhauer Is Wrong About the World. The World Is Not My
  Representation.", the first of three papers on Arthur Schopenhauer.
  Core Lean 4.19.0. No import, no axiom, no proof left open.

  The state and its three axes are carried from Reason Is the Gift, whose state is
  Indictment I's: the imprint (L1), what stands; the impression (L2), what the real
  makes on the one who knows, the axis on which the paper reads the world as known; the
  kinetics (L3), the act that binds the one to the other. That each axis is one bit, and
  that every state exists, are Indictment I's two premises, carried here.
  A reading sends a state to what it registers; a thesis is a yes-or-no verdict on a
  state; a reading holds a thesis when the thesis cannot differ between two states the
  reading registers alike. A reading determines when it tells every two states apart, and
  it is constant when it registers every state alike. A reading is read from another when
  some map takes what the other registers to what it registers. One reading is greater
  than another when it holds every thesis the other holds and one more; one is purer than
  another when it refuses every thesis the other refuses and one more. Two readings agree
  in name only when every thesis both hold says the same of every state; they are alike
  when some thesis both hold tells two states apart.

  The model has no term for Allah ﷻ, and none for a subject, an organ of sight, a heaven,
  a time, a will or a consciousness; the reading named `eye` is a map on the states, named
  for what the paper sets on it. The paper sets his sentences and the Book's on the model
  by twelve identifications, listed in its Section 3. Among them: his world as
  representation, what is for the knower, as the reading `eye`, which registers the
  impression alone (Laws 2 to 4, 8, 9, 12, 13, 16 and 17); his subject as the bearer of a
  reading when that reading is read from it (Laws 3, 4, 8 and 9); the heavens as made,
  what stands, as the imprint (Laws 3 to 5, 8, 9, 11 to 13, 16 and 17); the order of
  making in which the first eye stands, and his long chain of causes, as readings the
  eye is read from (Laws 6, 8 and 9); his past without the subject, «ohne dasselbe nichts»,
  as the empty reading (Laws 10 and 11); the world held and shown to the knower as the
  reading `shown`, which registers what stands and what is known (Laws 12 and 13); an
  appearance as a reading read from what it is the appearance of (Laws 14, 15 and 17);
  and a later idealism's one consciousness and its universe as readings, the universe
  read from that consciousness and from the knowing of a dissociated part, and holding
  the impression (Laws 16 and 17). Those are the paper's identifications; every law is a
  theorem about the model. No reading of the model is set for Allah ﷻ, and His holding
  is read at TEXT on the verses, never as read from: the made is read as the appearance
  of no reading set for Him, for by Law 14 an appearance that tells two states apart is
  alike with what it is the appearance of.
  Law 1 states what Gift Law 1 proved, said of a reading read from another; the second
  conjunct of Law 2 is an instance of Hegel III, Law 11, and of Law 7 of Spinoza Is
  Wrong About Freedom; the second conjunct of Law 3 is the second conjunct of Gift
  Law 23; the second conjunct of Law 5 is the first conjunct of Gift Law 7; the second
  conjunct of Law 6 states Heidegger II, Law 4; Law 7 states the first conjunct of
  Law 11 of Spinoza Is Wrong About Freedom; the first conjunct of Law 9 is Hegel III,
  Law 4, at the eye; Law 10 states Heidegger I, Law 3; the second conjunct of Law 11 is
  an instance of Heidegger I, Law 4; that `eye` is purer than `shown`, the first half of
  the first conjunct of Law 13, is what Law 15 of Maimonides Is Wrong About the Attributes
  gives at the greater of Law 12, its more negations being the purer here; and the first
  conjunct of Law 16 states Gift Law 17. Law 18 states that read from is reflexive.
  Law 13 is built here in the form of Law 6 of Spinoza Is Wrong About God, on other
  readings, and Law 15 follows at once from the first part of Law 18 of that paper.
  The reading `shown` is the reading `two` of Reason Is the Gift. Each is restated so
  that the file compiles alone, and the paper cites them.
-/
set_option autoImplicit false
namespace SchopenhauerWorld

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

/-- The impression alone: the world as known, the reading the paper calls `eye`. -/
def eye : State → Bool := fun s => s.2.1

/-- What stands and what is known, without the act: the reading the paper calls `shown`. -/
def shown : State → Bool × Bool := fun s => (s.1, s.2.1)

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

/-! ## II · For the knower, and not borne by the knower -/

/-- Law 1. What is read from a reading holds no thesis that reading does not hold: Gift
    Law 1, said of a reading read from another, with the map quantified; cited. -/
theorem what_is_read_from_holds_no_more {α β : Type} (r : State → α) (u : State → β)
    (P : State → Bool) (h : ReadFrom r u) (hr : Holds r P) : Holds u P :=
  match h with
  | ⟨g, hg⟩ => fun s t e => hr s t ((hg s).trans ((congrArg g e).trans (hg t).symm))

/-- Law 2. The eye holds the known, and it is read from the whole: the world as known is
    for the knower, and the knower's reading is read from the state. -/
theorem the_known_is_for_the_knower : Holds eye impression ∧ ReadFrom eye three :=
  ⟨fun _ _ e => e, ⟨fun s => s.2.1, fun _ => rfl⟩⟩

/-- Law 3. The eye does not determine, does not hold what stands, and neither what stands
    nor the whole is read from it: to be for the knower is not to be borne by the knower. -/
theorem for_the_knower_is_not_borne_by_the_knower :
    ¬ Determines eye ∧ ¬ Holds eye imprint ∧ ¬ ReadFrom one eye ∧ ¬ ReadFrom three eye :=
  have hd : ¬ Determines eye := fun h =>
    absurd (h (true, true, false) (false, true, false) rfl) (by decide)
  have hi : ¬ Holds eye imprint := fun h =>
    absurd (h (true, true, false) (false, true, false) rfl) (by decide)
  ⟨hd, hi,
   fun h => hi (what_is_read_from_holds_no_more one eye imprint h (fun _ _ e => e)),
   fun h => hi (what_is_read_from_holds_no_more three eye imprint h
     (three_holds_every_thesis imprint))⟩

/-- Law 4. Whatever is read from the eye, whatever hangs on the knower, does not hold what
    stands. -/
theorem what_hangs_on_the_eye_holds_not_what_stands {α : Type} (r : State → α)
    (h : ReadFrom r eye) : ¬ Holds r imprint :=
  fun hr => for_the_knower_is_not_borne_by_the_knower.2.1
    (what_is_read_from_holds_no_more r eye imprint h hr)

/-- Law 5. A state in which what stands is yes and the impression is no is a state of the
    model, and what stands, read alone, holds the imprint: on the model, what stands without
    an eye is no contradiction. -/
theorem what_stands_without_an_eye_is_a_state :
    (∃ s : State, imprint s = true ∧ impression s = false) ∧ Holds one imprint :=
  ⟨⟨(true, false, false), rfl, rfl⟩, fun _ _ e => e⟩

/-! ## III · The order and its first eye -/

/-- Law 6. A member read from an order holds nothing the order does not hold, and an order
    that holds a thesis its member does not hold is not read from that member: the order is
    not the appearance of its member. (The second conjunct is the statement of Heidegger II,
    Law 4.) -/
theorem the_order_is_not_the_appearance_of_its_member {α β : Type} (o : State → α)
    (m : State → β) (P : State → Bool) (hm : ReadFrom m o) (ho : Holds o P)
    (hn : ¬ Holds m P) :
    (∀ Q : State → Bool, Holds m Q → Holds o Q) ∧ ¬ ReadFrom o m :=
  ⟨fun Q hq => what_is_read_from_holds_no_more m o Q hm hq,
   fun h => hn (what_is_read_from_holds_no_more o m P h ho)⟩

/-- Law 7. What is read from an order is read from whatever the order is read from: read
    from is transitive, and the member of the order, the eye among them, is read from every
    reading the order is read from. (The first conjunct of Law 11 of Spinoza Is Wrong About
    Freedom.) -/
theorem the_eye_is_read_from_what_the_order_is_read_from {α β γ : Type} (w : State → α)
    (o : State → β) (m : State → γ) (ho : ReadFrom o w) (hm : ReadFrom m o) : ReadFrom m w :=
  match ho, hm with
  | ⟨g, hg⟩, ⟨f, hf⟩ => ⟨fun x => f (g x), fun s => (hf s).trans (congrArg f (hg s))⟩

/-- Law 8. The eye read from a chain, the chain read from the eye, and the chain holding
    what stands: the three do not stand together. -/
theorem his_two_views_and_the_standing_do_not_stand_together {α : Type} (c : State → α) :
    ¬ (ReadFrom eye c ∧ ReadFrom c eye ∧ Holds c imprint) :=
  fun ⟨_, hc, hi⟩ => what_hangs_on_the_eye_holds_not_what_stands c hc hi

/-- Law 9. A chain read from the eye, from which the eye is read, holds exactly what the eye
    holds, and does not hold what stands: the chain is one name with the eye. -/
theorem his_resolution_makes_the_chain_one_name_with_the_eye {α : Type} (c : State → α)
    (h1 : ReadFrom c eye) (h2 : ReadFrom eye c) :
    (∀ P : State → Bool, Holds c P ↔ Holds eye P) ∧ ¬ Holds c imprint :=
  ⟨fun P => ⟨fun hc => what_is_read_from_holds_no_more c eye P h1 hc,
             fun he => what_is_read_from_holds_no_more eye c P h2 he⟩,
   what_hangs_on_the_eye_holds_not_what_stands c h1⟩

/-! ## IV · Without the eye, and the before -/

/-- Law 10. Whatever is read from a reading that registers every state alike registers every
    state alike. (The statement of Heidegger I, Law 3.) -/
theorem what_is_read_from_the_empty_is_empty {α β : Type} (r : State → α) (n : State → β)
    (hn : Constant n) (h : ReadFrom r n) : Constant r :=
  match h with
  | ⟨g, hg⟩ => fun s t => (hg s).trans ((congrArg g (hn s t)).trans (hg t).symm)

/-- Law 11. What stands is not constant, and it is not read from the empty reading: the
    before that holds what stands is not drawn from nothing. (The second conjunct is an
    instance of Heidegger I, Law 4.) -/
theorem what_stands_is_not_drawn_from_nothing : ¬ Constant one ∧ ¬ ReadFrom one none :=
  have hc : ¬ Constant one := fun h => absurd (h (true, false, false) (false, false, false))
    (by decide)
  ⟨hc, fun h => hc (what_is_read_from_the_empty_is_empty one none (fun _ _ => rfl) h)⟩

/-! ## V · The greater -/

/-- Law 12. `shown` is greater than `eye`: it holds every thesis `eye` holds, and what
    stands; `eye` is read from `shown`, and `shown` is not read from `eye`. -/
theorem the_world_held_and_shown_is_greater :
    Greater shown eye ∧ ReadFrom eye shown ∧ ¬ ReadFrom shown eye :=
  have hr : ReadFrom eye shown := ⟨fun p : Bool × Bool => p.2, fun _ => rfl⟩
  have hs : Holds shown imprint := fun s t e =>
    have h : (shown s).1 = (shown t).1 := congrArg (fun p : Bool × Bool => p.1) e
    h
  ⟨⟨fun P he => what_is_read_from_holds_no_more eye shown P hr he,
    ⟨imprint, hs, for_the_knower_is_not_borne_by_the_knower.2.1⟩⟩,
   hr,
   fun h => what_hangs_on_the_eye_holds_not_what_stands shown h hs⟩

/-- Law 13. A measure that ranks by refusals ranks `eye` above `shown`, and `shown` is the
    greater: the measure of what stands only for a subject ranks the lesser first. (The form
    of Law 6 of Spinoza Is Wrong About God, on other readings.) -/
theorem the_measure_of_the_subject_ranks_the_lesser :
    (Purer eye shown ∧ ¬ Purer shown eye) ∧ (Greater shown eye ∧ ¬ Greater eye shown) :=
  have hg := the_world_held_and_shown_is_greater.1
  ⟨⟨⟨fun P hs he => hs (hg.1 P he),
     match hg.2 with
     | ⟨P, hs, he⟩ => ⟨P, he, hs⟩⟩,
    fun ⟨_, ⟨P, hs, he⟩⟩ => hs (hg.1 P he)⟩,
   ⟨hg, fun ⟨_, ⟨P, he, hs⟩⟩ => hs (hg.1 P he)⟩⟩

/-! ## VI · The appearance and the one it is the appearance of -/

/-- Law 14. What is read from a bearer and holds a thesis that tells two states apart is
    alike with its bearer: an appearance that tells two states apart is, as appearance, like
    what it is the appearance of. -/
theorem an_appearance_is_like_its_bearer {α β : Type} (a : State → α) (b : State → β)
    (h : ReadFrom a b) (ht : ∃ P : State → Bool, Holds a P ∧ ∃ s t : State, P s ≠ P t) :
    Alike a b :=
  match ht with
  | ⟨P, ha, hne⟩ => ⟨P, ha, what_is_read_from_holds_no_more a b P h ha, hne⟩

/-- Law 15. What is read from a bearer and holds a thesis that tells two states apart does
    not agree with its bearer in name only: an appearance that tells two states apart does
    not keep the unlikeness. -/
theorem an_appearance_does_not_keep_the_unlikeness {α β : Type} (a : State → α)
    (b : State → β) (h : ReadFrom a b)
    (ht : ∃ P : State → Bool, Holds a P ∧ ∃ s t : State, P s ≠ P t) : ¬ NameOnly a b :=
  fun hn =>
    match an_appearance_is_like_its_bearer a b h ht with
    | ⟨P, ha, hb, ⟨s, t, hne⟩⟩ => hne (hn P ha hb s t)

/-- Law 16. A reading the whole is read from determines (the statement of Gift Law 17),
    holds what stands, and the world as known is alike with it: a sole primitive tells every
    state apart, and what is known of it is like it. -/
theorem a_sole_primitive_determines_and_is_alike_with_the_known {α : Type} (c : State → α)
    (h : ReadFrom three c) : Determines c ∧ Holds c imprint ∧ Alike eye c :=
  match h with
  | ⟨g, hg⟩ =>
    have hd : Determines c := fun s t e => (hg s).trans ((congrArg g e).trans (hg t).symm)
    have he : ReadFrom eye c := ⟨fun x => (g x).2.1, fun s => congrArg (fun p : State => p.2.1) (hg s)⟩
    ⟨hd, fun s t e => congrArg imprint (hd s t e),
     an_appearance_is_like_its_bearer eye c he
       ⟨impression, the_known_is_for_the_knower.1, ⟨(false, true, false), (false, false, false),
         by decide⟩⟩⟩

/-- Law 17. A universe read from a posited primitive and read from a part's knowing, and
    holding the impression, does not hold what stands, is alike with that primitive, and
    does not agree with it in name only: the look from outside keeps neither the standing
    nor the unlikeness. -/
theorem the_look_from_outside_keeps_neither_the_standing_nor_the_unlikeness {α β : Type}
    (u : State → α) (c : State → β) (hc : ReadFrom u c) (he : ReadFrom u eye)
    (hi : Holds u impression) : ¬ Holds u imprint ∧ Alike u c ∧ ¬ NameOnly u c :=
  have ht : ∃ P : State → Bool, Holds u P ∧ ∃ s t : State, P s ≠ P t :=
    ⟨impression, hi, ⟨(false, true, false), (false, false, false), by decide⟩⟩
  ⟨what_hangs_on_the_eye_holds_not_what_stands u he,
   an_appearance_is_like_its_bearer u c hc ht,
   an_appearance_does_not_keep_the_unlikeness u c hc ht⟩

/-! ## VII · Read from is reflexive -/

/-- Law 18. Every reading is read from itself: read from is reflexive, the map being the
    identity. -/
theorem every_reading_is_read_from_itself {α : Type} (r : State → α) : ReadFrom r r :=
  ⟨fun x => x, fun _ => rfl⟩

end SchopenhauerWorld

#print axioms SchopenhauerWorld.deeper_adds_nothing
#print axioms SchopenhauerWorld.three_holds_every_thesis
#print axioms SchopenhauerWorld.none_loses_the_imprint
#print axioms SchopenhauerWorld.emptiness_holds_only_the_trivial
#print axioms SchopenhauerWorld.it_is_not_nothing
#print axioms SchopenhauerWorld.what_is_read_from_holds_no_more
#print axioms SchopenhauerWorld.the_known_is_for_the_knower
#print axioms SchopenhauerWorld.for_the_knower_is_not_borne_by_the_knower
#print axioms SchopenhauerWorld.what_hangs_on_the_eye_holds_not_what_stands
#print axioms SchopenhauerWorld.what_stands_without_an_eye_is_a_state
#print axioms SchopenhauerWorld.the_order_is_not_the_appearance_of_its_member
#print axioms SchopenhauerWorld.the_eye_is_read_from_what_the_order_is_read_from
#print axioms SchopenhauerWorld.his_two_views_and_the_standing_do_not_stand_together
#print axioms SchopenhauerWorld.his_resolution_makes_the_chain_one_name_with_the_eye
#print axioms SchopenhauerWorld.what_is_read_from_the_empty_is_empty
#print axioms SchopenhauerWorld.what_stands_is_not_drawn_from_nothing
#print axioms SchopenhauerWorld.the_world_held_and_shown_is_greater
#print axioms SchopenhauerWorld.the_measure_of_the_subject_ranks_the_lesser
#print axioms SchopenhauerWorld.an_appearance_is_like_its_bearer
#print axioms SchopenhauerWorld.an_appearance_does_not_keep_the_unlikeness
#print axioms SchopenhauerWorld.a_sole_primitive_determines_and_is_alike_with_the_known
#print axioms SchopenhauerWorld.the_look_from_outside_keeps_neither_the_standing_nor_the_unlikeness
#print axioms SchopenhauerWorld.every_reading_is_read_from_itself
