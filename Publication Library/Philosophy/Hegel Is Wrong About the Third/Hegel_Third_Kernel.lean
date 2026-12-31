/-
  Hegel_Third_Kernel.lean
  The kernel of "Hegel Is Wrong About the Third. Two Do Not Make Three."
  Core Lean 4.19.0. No import, no axiom, no proof left open.

  The state is Indictment I's, three axes; the glosses on them are this paper's: the imprint
  (L1), what stands and is carried; the impression (L2), what the real makes on the one who
  knows; the kinetics (L3), the act that binds the one to the other. That each axis is one
  bit is Indictment I's premise, carried here.
  A reading sends a state to what it registers; a thesis is a yes-or-no claim on a state;
  a reading holds a thesis when the thesis cannot differ between two states the reading
  registers alike. A reading determines when it tells every two states apart. A reading is
  read from another when some map takes what the other registers to what it registers.

  His being and his nothing are read as the empty reading, each of them: "reine
  Unbestimmtheit und Leere" (Logic 1812, p. 22), "dieselbe Bestimmung oder vielmehr
  Bestimmungslosigkeit" (p. 23). Granted more than his page grants, they are read as the
  imprint and the impression (Law 13). A synthesis of the pair is any reading read from the
  pair. An opposite fixed by a concept is a reading read from it (Law 14); an opposite thesis
  that tells apart two states the concept registers alike makes their unity hold a thesis the
  concept does not hold (Law 16). A result keeps a moment when the moment is read from the
  result; it ends a thesis of the moment when the moment holds it and the result does not.
  The unity of a concept and its opposite keeps them both (Law 17). Those readings are the
  paper's identifications; every law below is a theorem about the model.
-/
set_option autoImplicit false
namespace HegelThird

abbrev State := Bool × Bool × Bool

/-- A reading holds a thesis: equal registration forces an equal verdict. -/
def Holds {α : Type} (r : State → α) (P : State → Bool) : Prop :=
  ∀ s t : State, r s = r t → P s = P t

/-- A reading determines: it tells every two states apart. -/
def Determines {α : Type} (r : State → α) : Prop :=
  ∀ s t : State, r s = r t → s = t

/-- `r` is read from `u`: some map takes what `u` registers to what `r` registers. -/
def ReadFrom {α β : Type} (r : State → α) (u : State → β) : Prop :=
  ∃ g : β → α, ∀ s, r s = g (u s)

/-- The readings of Reason Is the Gift: the whole, the pair, the imprint alone, none. -/
def three : State → State := fun s => s
def two : State → Bool × Bool := fun s => (s.1, s.2.1)
def one : State → Bool := fun s => s.1
def none : State → Unit := fun _ => ()

/-- The three axes, each read alone. -/
def imprint    : State → Bool := fun s => s.1
def impression : State → Bool := fun s => s.2.1
def kinetics   : State → Bool := fun s => s.2.2

/-! ## I · Carried from Reason Is the Gift (its Laws 1, 4, 5, 11, 20 and 21) -/

/-- Carried, Gift Law 1. A reading read through a further map holds nothing the first did not. -/
theorem deeper_adds_nothing {α β : Type} (r : State → α) (g : α → β) (P : State → Bool)
    (h : Holds (fun s => g (r s)) P) : Holds r P :=
  fun s t e => h s t (congrArg g e)

/-- Carried, Gift Law 4. The whole holds every thesis. -/
theorem three_holds_every_thesis (P : State → Bool) : Holds three P :=
  fun _ _ e => congrArg P e

/-- Carried, Gift Law 5. The pair loses the binder. -/
theorem two_loses_the_binder : Holds three kinetics ∧ ¬ Holds two kinetics :=
  ⟨three_holds_every_thesis kinetics,
   fun h => nomatch h (false, false, false) (false, false, true) rfl⟩

/-- Carried, Gift Law 11. The empty reading holds a thesis exactly when the thesis says the
    same of every state. -/
theorem emptiness_holds_only_the_trivial (P : State → Bool) :
    Holds none P ↔ ∀ s t : State, P s = P t :=
  ⟨fun h s t => h s t rfl, fun h s t _ => h s t⟩

/-- Carried, Gift Law 20. The whole tells states apart. -/
theorem it_is_not_nothing : three (true, true, true) ≠ three (false, false, false) :=
  fun h => by cases h

/-- Carried, Gift Law 21. The third settles the pair: for every reading of the pair and every
    binding there is one state, and only one, that carries both. -/
theorem the_third_settles_the_pair (p : Bool × Bool) (k : Bool) :
    ∃ s : State, two s = p ∧ s.2.2 = k ∧ ∀ t : State, two t = p → t.2.2 = k → t = s :=
  match p with
  | (x, y) => ⟨(x, y, k), rfl, rfl, fun t h1 h2 => by
      obtain ⟨a, b, c⟩ := t
      have e1 : (a, b) = (x, y) := h1
      have e2 : c = k := h2
      cases e1
      cases e2
      rfl⟩

/-! ## II · His first triad: being, nothing, becoming -/

/-- Pure being, read as his page reads it: no determination, the empty reading. -/
def being : State → Unit := fun _ => ()
/-- Pure nothing, read the same way: the same lack of determination. -/
def nothing : State → Unit := fun _ => ()

/-- Law 1. Pure being and pure nothing are one reading, and it holds only the theses that say
    the same of every state. -/
theorem being_is_nothing :
    being = nothing ∧ ∀ P : State → Bool, Holds being P ↔ ∀ s t : State, P s = P t :=
  ⟨rfl, fun P => emptiness_holds_only_the_trivial P⟩

/-- Law 2. Their difference is registered nowhere: whatever is said of the one is said of the
    other. -/
theorem their_difference_is_registered_nowhere (Φ : (State → Unit) → Prop) :
    Φ being ↔ Φ nothing :=
  Iff.rfl

/-- Law 3. Whatever is read from being and nothing together says the same of every state. -/
theorem becoming_from_them_tells_nothing_apart {β : Type} (f : Unit × Unit → β) (s t : State) :
    f (being s, nothing s) = f (being t, nothing t) :=
  rfl

/-- Law 4. A becoming that tells two states apart was not read from being and nothing: what
    moves in it was given, not made by them. -/
theorem a_becoming_that_moves_was_given {β : Type} (b : State → β)
    (h : ∃ s t : State, b s ≠ b t) : ¬ ReadFrom b (fun s => (being s, nothing s)) :=
  fun ⟨_, hg⟩ =>
    match h with
    | ⟨s, t, hne⟩ => hne ((hg s).trans (hg t).symm)

/-! ## III · The third read from the pair -/

/-- Law 5. The binder is no function of the pair. -/
theorem the_third_is_not_made_by_the_pair :
    ¬ ∃ g : Bool → Bool → Bool, ∀ s : State, s.2.2 = g s.1 s.2.1 :=
  fun ⟨g, hg⟩ =>
    have h1 : true = g true true := hg (true, true, true)
    have h2 : false = g true true := hg (true, true, false)
    Bool.noConfusion (h1.trans h2.symm)

/-- Law 6. No synthesis of the pair holds the binder's thesis. -/
theorem no_synthesis_of_the_pair_holds_the_binder {β : Type} (syn : Bool × Bool → β) :
    ¬ Holds (fun s => syn (two s)) kinetics :=
  fun h => two_loses_the_binder.2 (deeper_adds_nothing two syn kinetics h)

/-- Law 7. Every synthesis of the pair reads two distinct states as one. -/
theorem every_synthesis_of_the_pair_leaves_a_twin {β : Type} (syn : Bool × Bool → β) :
    ∃ s t : State, s ≠ t ∧ syn (two s) = syn (two t) :=
  ⟨(false, false, false), (false, false, true), (fun h => by cases h), rfl⟩

/-- Law 8. The unity of a thesis and its opposite holds exactly what the thesis holds. -/
theorem the_unity_with_its_opposite_adds_nothing (P Q : State → Bool) :
    Holds (fun s => (P s, !(P s))) Q ↔ Holds P Q :=
  ⟨fun h s t e => h s t (congrArg (fun b => (b, !b)) e),
   fun h s t e => h s t (congrArg Prod.fst e)⟩

/-- Law 9. A result read from a reading holds nothing that reading did not; so a result that
    holds a thesis that reading does not hold was not read from it. -/
theorem what_the_result_holds_beyond_its_moment_was_given {α β : Type}
    (r : State → α) (u : State → β) (P : State → Bool) :
    (ReadFrom u r → Holds u P → Holds r P) ∧ (Holds u P → ¬ Holds r P → ¬ ReadFrom u r) :=
  have keep : ReadFrom u r → Holds u P → Holds r P := fun ⟨g, hg⟩ hu s t e =>
    hu s t ((hg s).trans ((congrArg g e).trans (hg t).symm))
  ⟨keep, fun hu hr hf => hr (keep hf hu)⟩

/-! ## IV · Aufheben -/

/-- A result keeps a moment when the moment is read from the result. -/
def Keeps {α β : Type} (u : State → β) (r : State → α) : Prop := ReadFrom r u
/-- A result ends a thesis of a moment when the moment holds it and the result does not. -/
def Ends {α β : Type} (u : State → β) (r : State → α) (P : State → Bool) : Prop :=
  Holds r P ∧ ¬ Holds u P

/-- Law 10. What a result keeps it does not end, and what it ends it did not keep. -/
theorem to_keep_is_not_to_end {α β : Type} (u : State → β) (r : State → α) :
    (Keeps u r → ∀ P, ¬ Ends u r P) ∧ (∀ P, Ends u r P → ¬ Keeps u r) :=
  have k : Keeps u r → ∀ P, ¬ Ends u r P := fun ⟨g, hg⟩ _ ⟨hr, hu⟩ =>
    hu (fun s t e => hr s t ((hg s).trans ((congrArg g e).trans (hg t).symm)))
  ⟨k, fun P he hk => k hk P he⟩

/-! ## V · The moments stand together -/

/-- Law 11. The three axes read together tell every two states apart; no axis read alone holds
    the thesis of another; and without any one of them, two distinct states are read as one. -/
theorem the_moments_stand_together :
    Determines (fun s => (imprint s, impression s, kinetics s)) ∧
    ¬ Holds imprint impression ∧ ¬ Holds imprint kinetics ∧
    ¬ Holds impression imprint ∧ ¬ Holds impression kinetics ∧
    ¬ Holds kinetics imprint ∧ ¬ Holds kinetics impression ∧
    (∃ s t : State, s ≠ t ∧ (impression s, kinetics s) = (impression t, kinetics t)) ∧
    (∃ s t : State, s ≠ t ∧ (imprint s, kinetics s) = (imprint t, kinetics t)) ∧
    (∃ s t : State, s ≠ t ∧ (imprint s, impression s) = (imprint t, impression t)) :=
  ⟨fun _ _ e => e,
   fun h => (nomatch h (false, false, false) (false, true, false) rfl),
   fun h => (nomatch h (false, false, false) (false, false, true) rfl),
   fun h => (nomatch h (false, false, false) (true, false, false) rfl),
   fun h => (nomatch h (false, false, false) (false, false, true) rfl),
   fun h => (nomatch h (false, false, false) (true, false, false) rfl),
   fun h => (nomatch h (false, false, false) (false, true, false) rfl),
   ⟨(false, false, false), (true, false, false), by decide, rfl⟩,
   ⟨(false, false, false), (false, true, false), by decide, rfl⟩,
   ⟨(false, false, false), (false, false, true), by decide, rfl⟩⟩

/-! ## VI · Two do not make three -/

/-- Law 12. Two do not make three: the binder is no function of the pair; no synthesis of the
    pair holds it, and every synthesis leaves a twin; the kinetics is not read from being and
    nothing; the unity of a thesis with its negation adds nothing; and the third, given with
    the pair, fixes with it one state and only one, and the whole tells every two states
    apart. -/
theorem two_do_not_make_three :
    (¬ ∃ g : Bool → Bool → Bool, ∀ s : State, s.2.2 = g s.1 s.2.1) ∧
    (∀ {β : Type} (syn : Bool × Bool → β), ¬ Holds (fun s => syn (two s)) kinetics) ∧
    (∀ {β : Type} (syn : Bool × Bool → β), ∃ s t : State, s ≠ t ∧ syn (two s) = syn (two t)) ∧
    (¬ ReadFrom kinetics (fun s => (being s, nothing s))) ∧
    (∀ P Q : State → Bool, Holds (fun s => (P s, !(P s))) Q ↔ Holds P Q) ∧
    (∀ (p : Bool × Bool) (k : Bool),
      ∃ s : State, two s = p ∧ s.2.2 = k ∧ ∀ t : State, two t = p → t.2.2 = k → t = s) ∧
    Determines three :=
  ⟨the_third_is_not_made_by_the_pair,
   fun syn => no_synthesis_of_the_pair_holds_the_binder syn,
   fun syn => every_synthesis_of_the_pair_leaves_a_twin syn,
   a_becoming_that_moves_was_given kinetics
     ⟨(false, false, false), (false, false, true), fun h => Bool.noConfusion h⟩,
   the_unity_with_its_opposite_adds_nothing,
   the_third_settles_the_pair,
   fun _ _ e => e⟩

/-! ## VII · Granted more, and the containment -/

/-- Law 13. Granted more: read being and nothing as the imprint and the impression, and their
    unity as their joint reading. That reading is the pair itself; it tells some two states
    apart; it does not hold the binder's thesis; and it reads two distinct states as one. What
    is true of every reading read from the pair is `deeper_adds_nothing` with Laws 6 and 7. -/
theorem their_unity_is_the_pair :
    (fun s : State => (imprint s, impression s)) = two ∧
    (∃ s t : State, two s ≠ two t) ∧
    ¬ Holds two kinetics ∧
    (∃ s t : State, s ≠ t ∧ two s = two t) :=
  ⟨rfl,
   ⟨(false, false, false), (true, false, false), fun h => Bool.noConfusion (congrArg Prod.fst h)⟩,
   two_loses_the_binder.2,
   ⟨(false, false, false), (false, false, true), by decide, rfl⟩⟩

/-- Law 14. The unity of a reading with whatever it fixes holds exactly what the reading holds:
    an opposite fixed by the concept adds nothing. -/
theorem an_opposite_the_concept_fixes_adds_nothing {α β : Type} (r : State → α) (f : α → β)
    (Q : State → Bool) :
    Holds (fun s => (r s, f (r s))) Q ↔ Holds r Q :=
  ⟨fun h s t e => h s t (congrArg (fun a => (a, f a)) e),
   fun h s t e => h s t (congrArg Prod.fst e)⟩

/-- Law 15. A reading read from another need not keep it: the empty reading is read from the
    whole, and the whole is not read back from it. -/
theorem a_result_need_not_keep_its_source : ReadFrom none three ∧ ¬ Keeps none three :=
  ⟨⟨fun _ => (), fun _ => rfl⟩,
   fun ⟨_, hg⟩ => it_is_not_nothing ((hg (true, true, true)).trans (hg (false, false, false)).symm)⟩

/-- Law 16. Where two states a concept registers alike differ on an opposite, the unity of the
    concept with that opposite holds the opposite's thesis, and the concept does not: the
    opposite is not fixed by the concept, and the unity is richer than the concept by it. -/
theorem an_unfixed_opposite_makes_the_unity_richer {α : Type} (c : State → α) (o : State → Bool)
    (s t : State) (hc : c s = c t) (ho : o s ≠ o t) :
    Holds (fun x => (c x, o x)) o ∧ ¬ Holds c o :=
  ⟨fun _ _ e => congrArg Prod.snd e, fun h => ho (h s t hc)⟩

/-- Law 17. The unity of a concept and its opposite keeps them both: each is read back from the
    unity. -/
theorem the_unity_keeps_its_concept {α β : Type} (c : State → α) (o : State → β) :
    Keeps (fun x => (c x, o x)) c ∧ Keeps (fun x => (c x, o x)) o :=
  ⟨⟨Prod.fst, fun _ => rfl⟩, ⟨Prod.snd, fun _ => rfl⟩⟩

end HegelThird

#print axioms HegelThird.deeper_adds_nothing
#print axioms HegelThird.three_holds_every_thesis
#print axioms HegelThird.two_loses_the_binder
#print axioms HegelThird.emptiness_holds_only_the_trivial
#print axioms HegelThird.it_is_not_nothing
#print axioms HegelThird.the_third_settles_the_pair
#print axioms HegelThird.being_is_nothing
#print axioms HegelThird.their_difference_is_registered_nowhere
#print axioms HegelThird.becoming_from_them_tells_nothing_apart
#print axioms HegelThird.a_becoming_that_moves_was_given
#print axioms HegelThird.the_third_is_not_made_by_the_pair
#print axioms HegelThird.no_synthesis_of_the_pair_holds_the_binder
#print axioms HegelThird.every_synthesis_of_the_pair_leaves_a_twin
#print axioms HegelThird.the_unity_with_its_opposite_adds_nothing
#print axioms HegelThird.what_the_result_holds_beyond_its_moment_was_given
#print axioms HegelThird.to_keep_is_not_to_end
#print axioms HegelThird.the_moments_stand_together
#print axioms HegelThird.two_do_not_make_three
#print axioms HegelThird.their_unity_is_the_pair
#print axioms HegelThird.an_opposite_the_concept_fixes_adds_nothing
#print axioms HegelThird.a_result_need_not_keep_its_source
#print axioms HegelThird.an_unfixed_opposite_makes_the_unity_richer
#print axioms HegelThird.the_unity_keeps_its_concept
