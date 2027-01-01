/-
  Maimonides_Attributes_Kernel.lean
  The kernel of "Maimonides Is Wrong About the Attributes. Negation Sweeps the Idols, Not
  the Name."
  Core Lean 4.19.0. No import, no axiom, no proof left open.

  The state and its three axes are carried from Reason Is the Gift, whose state is
  Indictment I's: the imprint (L1), what stands; the impression (L2), what the real makes
  on the one who knows; the kinetics (L3), the act that binds the one to the other. That
  each axis is one bit is Indictment I's premise, carried here.
  A reading sends a state to what it registers; a thesis is a yes-or-no claim on a state;
  a reading holds a thesis when the thesis cannot differ between two states the reading
  registers alike. A reading is constant when it registers every state alike. A reading
  is read from another when some
  map takes what the other registers to what it registers. One reading is greater than
  another when it holds every thesis the other holds, and one more; one reading has more
  negations than another when it refuses every thesis the other refuses, and one more.

  The model has no term for Allah ﷻ, and none for a body, a place, a name or a prayer.
  The paper sets his sentences and the Book's on the model by identifications listed in
  its Section 3. Among them: the form, the likeness and the image as the thesis on the
  first axis (formT); the Name called upon, the hearing of the call and the answer as the
  thesis on the second (nameT); the act, his «actions qui émanent de Dieu», as the thesis
  on the third (actT); what the verses say of Him, the form fenced and the address kept, as
  the reading of the second and third axes (address); his reading of the attributes as
  actions alone (Guide I.54), and the act part of the end of his road of negations (I.58),
  as the reading of the third axis (acts); the idol, the form that does not hear, as the
  reading of the first axis alone (one); his silence (I.59) and his grasp that He is and
  not what He is (I.58), as constant readings; a negation held, as the Not of a thesis;
  and the ear planted (Ps 94:9) as a reading read from the one who planted it. Those are
  the paper's identifications; every law is a theorem about the model. Law 5 states, of
  read-from, what Gift Law 1 proved, in the words of Hegel III Law 1; it is restated so
  that the file compiles alone, and the paper cites it. Law 10 is Heidegger III Law 10
  said of the acts and the Name, with the second part of Law 9, restated the same way.
-/
set_option autoImplicit false
namespace MaimonidesAttributes

abbrev State := Bool × Bool × Bool

/-- A reading holds a thesis: equal registration forces an equal verdict. -/
def Holds {α : Type} (r : State → α) (P : State → Bool) : Prop :=
  ∀ s t : State, r s = r t → P s = P t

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

/-! ## II · The three theses and the readings of this paper -/

/-- The form, the likeness, the image: the thesis on the first axis. -/
def formT : State → Bool := fun s => s.1
/-- The Name called upon, the hearing and the answer: the thesis on the second axis. -/
def nameT : State → Bool := fun s => s.2.1
/-- The act: the thesis on the third axis. -/
def actT : State → Bool := fun s => s.2.2

/-- What the verses say of Him: the form fenced, the address and the act kept. -/
def address : State → Bool × Bool := fun s => (s.2.1, s.2.2)
/-- The attributes read as actions alone. -/
def acts : State → Bool := fun s => s.2.2

/-- `u` is greater than `r`: it holds every thesis `r` holds, and one more. -/
def Greater {α β : Type} (u : State → α) (r : State → β) : Prop :=
  (∀ P : State → Bool, Holds r P → Holds u P) ∧ ∃ P : State → Bool, Holds u P ∧ ¬ Holds r P

/-- `r` has more negations than `u`: it refuses every thesis `u` refuses, and one more. -/
def MoreNegations {α β : Type} (r : State → α) (u : State → β) : Prop :=
  (∀ P : State → Bool, ¬ Holds u P → ¬ Holds r P) ∧
    ∃ P : State → Bool, ¬ Holds r P ∧ Holds u P

/-- The Not of a thesis. -/
def neg (P : State → Bool) : State → Bool := fun s => !(P s)

/-! ## III · The fence and the sweep -/

/-- Law 1. One reading refuses the form and holds the Name and the act. -/
theorem the_address_without_the_form :
    ¬ Holds address formT ∧ Holds address nameT ∧ Holds address actT := by
  refine ⟨?_, ?_, ?_⟩
  · intro h
    have e := h (true, false, false) (false, false, false) rfl
    exact absurd e (by decide)
  · intro s t h
    exact congrArg Prod.fst h
  · intro s t h
    exact congrArg Prod.snd h

/-- Law 2. Refusing the form does not force refusing the Name. -/
theorem unlikeness_does_not_force_silence :
    ¬ (∀ r : State → Bool × Bool, ¬ Holds r formT → ¬ Holds r nameT) := by
  intro h
  exact h address the_address_without_the_form.1 the_address_without_the_form.2.1

/-- Law 3. A constant reading holds the form exactly when it holds the Name: it refuses
    the form, the Name and the act alike. In its name the idol stands for its thesis, the
    form, which the idol holds (Law 4). -/
theorem the_sweep_cannot_tell_the_idol_from_the_name {β : Type} (n : State → β)
    (hn : Constant n) :
    (Holds n formT ↔ Holds n nameT) ∧ ¬ Holds n formT ∧ ¬ Holds n nameT ∧ ¬ Holds n actT := by
  have hf : ¬ Holds n formT := by
    intro h
    have e := h (true, false, false) (false, false, false) (hn _ _)
    exact absurd e (by decide)
  have hv : ¬ Holds n nameT := by
    intro h
    have e := h (false, true, false) (false, false, false) (hn _ _)
    exact absurd e (by decide)
  have ha : ¬ Holds n actT := by
    intro h
    have e := h (false, false, true) (false, false, false) (hn _ _)
    exact absurd e (by decide)
  exact ⟨⟨fun h => absurd h hf, fun h => absurd h hv⟩, hf, hv, ha⟩

/-- Law 4. The idol holds the form, and neither the Name nor the act. -/
theorem the_idol_has_the_form_and_does_not_hear :
    Holds one formT ∧ ¬ Holds one nameT ∧ ¬ Holds one actT := by
  refine ⟨fun _ _ e => e, ?_, ?_⟩
  · intro h
    have e := h (false, true, false) (false, false, false) rfl
    exact absurd e (by decide)
  · intro h
    have e := h (false, false, true) (false, false, false) rfl
    exact absurd e (by decide)

/-! ## IV · The hearing -/

/-- Law 5. Whatever a reading that holds a thesis is read from holds the thesis too: what
    planted a reading that hears, hears. (The statement of Gift Law 1, said of read-from.) -/
theorem the_planter_of_the_ear_hears {α β : Type} (ear : State → α) (u : State → β)
    (P : State → Bool) (h : ReadFrom ear u) (he : Holds ear P) : Holds u P :=
  match h with
  | ⟨g, hg⟩ => fun s t e => he s t ((hg s).trans ((congrArg g e).trans (hg t).symm))

/-- Law 6. The verses tell Him from the idol on the Name: the reading that keeps the address
    holds the Name the idol lacks, the idol holds the form that reading refuses, and neither
    reading is read from the other. -/
theorem the_hearing_tells_him_from_the_idol :
    (Holds address nameT ∧ ¬ Holds one nameT) ∧ (Holds one formT ∧ ¬ Holds address formT) ∧
    (¬ ReadFrom one address ∧ ¬ ReadFrom address one) :=
  ⟨⟨the_address_without_the_form.2.1, the_idol_has_the_form_and_does_not_hear.2.1⟩,
   ⟨the_idol_has_the_form_and_does_not_hear.1, the_address_without_the_form.1⟩,
   ⟨fun h => the_address_without_the_form.1
      (the_planter_of_the_ear_hears one address formT h the_idol_has_the_form_and_does_not_hear.1),
    fun h => the_idol_has_the_form_and_does_not_hear.2.1
      (the_planter_of_the_ear_hears address one nameT h the_address_without_the_form.2.1)⟩⟩

/-- Law 7. Whatever a constant reading holds, every reading holds; so a constant reading
    holds no thesis that the idol lacks. -/
theorem silence_holds_nothing_the_idol_lacks {β : Type} (n : State → β) (hn : Constant n) :
    (∀ {α : Type} (u : State → α) (P : State → Bool), Holds n P → Holds u P) ∧
    ¬ ∃ P : State → Bool, Holds n P ∧ ¬ Holds one P :=
  ⟨fun _ _ h s t _ => h s t (hn s t),
   fun ⟨_, hP, hno⟩ => hno (fun s t _ => hP s t (hn s t))⟩

/-- Law 8. A constant reading plants no ear: no reading that holds the Name is read from it. -/
theorem silence_plants_no_ear {α β : Type} (n : State → β) (hn : Constant n)
    (ear : State → α) (he : Holds ear nameT) : ¬ ReadFrom ear n :=
  fun h => (the_sweep_cannot_tell_the_idol_from_the_name n hn).2.2.1
    (the_planter_of_the_ear_hears ear n nameT h he)

/-! ## V · The Name and the acts -/

/-- Law 9. The attributes read as actions alone hold the act and lose the Name; they refuse
    the form as well. -/
theorem the_acts_alone_lose_the_name :
    Holds acts actT ∧ ¬ Holds acts nameT ∧ ¬ Holds acts formT := by
  refine ⟨fun _ _ e => e, ?_, ?_⟩
  · intro h
    have e := h (false, true, false) (false, false, false) rfl
    exact absurd e (by decide)
  · intro h
    have e := h (true, false, false) (false, false, false) rfl
    exact absurd e (by decide)

/-- Law 10. The Name is not read from the acts: no map takes the act to the Name. It is
    Heidegger III Law 10 said of the acts and the Name, with the second part of Law 9. -/
theorem the_name_is_not_read_from_the_acts : ¬ ReadFrom nameT acts := by
  intro ⟨g, hg⟩
  have h1 : nameT (false, true, false) = g (acts (false, true, false)) := hg _
  have h2 : nameT (false, false, false) = g (acts (false, false, false)) := hg _
  have e : nameT (false, true, false) = nameT (false, false, false) := h1.trans h2.symm
  exact absurd e (by decide)

/-- Law 11. The Name and the acts are read from one reading, the address: many theses held
    by one reading are not many readings. -/
theorem the_name_and_the_acts_from_one_reading :
    ReadFrom nameT address ∧ ReadFrom acts address ∧ ReadFrom actT address :=
  ⟨⟨Prod.fst, fun _ => rfl⟩, ⟨Prod.snd, fun _ => rfl⟩, ⟨Prod.snd, fun _ => rfl⟩⟩

/-! ## VI · The measure -/

/-- Law 12. A reading holds the Not of a thesis exactly when it holds the thesis. -/
theorem a_negation_is_held_with_its_thesis {α : Type} (r : State → α) (P : State → Bool) :
    Holds r (neg P) ↔ Holds r P := by
  constructor
  · intro h s t e
    have h' : neg P s = neg P t := h s t e
    revert h'
    show (!(P s)) = (!(P t)) → P s = P t
    cases P s <;> cases P t <;> decide
  · intro h s t e
    show (!(P s)) = (!(P t))
    rw [h s t e]

/-- Law 13. Counted as theses held, more negations is the greater: a reading that holds every
    negation another holds, and one more, is greater than it, and conversely. -/
theorem negations_held_are_theses_held {α β : Type} (u : State → α) (r : State → β) :
    ((∀ P : State → Bool, Holds r (neg P) → Holds u (neg P)) ∧
      ∃ P : State → Bool, Holds u (neg P) ∧ ¬ Holds r (neg P)) ↔ Greater u r := by
  constructor
  · intro ⟨h1, P, hu, hr⟩
    refine ⟨fun Q hQ => ?_, P, ?_, ?_⟩
    · exact (a_negation_is_held_with_its_thesis u Q).mp
        (h1 Q ((a_negation_is_held_with_its_thesis r Q).mpr hQ))
    · exact (a_negation_is_held_with_its_thesis u P).mp hu
    · intro h
      exact hr ((a_negation_is_held_with_its_thesis r P).mpr h)
  · intro ⟨h1, P, hu, hr⟩
    refine ⟨fun Q hQ => ?_, P, ?_, ?_⟩
    · exact (a_negation_is_held_with_its_thesis u Q).mpr
        (h1 Q ((a_negation_is_held_with_its_thesis r Q).mp hQ))
    · exact (a_negation_is_held_with_its_thesis u P).mpr hu
    · intro h
      exact hr ((a_negation_is_held_with_its_thesis r P).mp h)

/-- Law 14. The negations that remove the form, the Name and the act descend in a chain:
    the whole is greater than the address, the address than the acts, and the acts than the
    empty reading, which holds only what every reading holds. -/
theorem the_negations_descend_to_silence :
    Greater three address ∧ Greater address acts ∧ Greater acts none := by
  refine ⟨⟨fun P hP => ?_, formT, ?_, ?_⟩,
          ⟨fun P hP => ?_, nameT, ?_, ?_⟩,
          ⟨fun P hP => ?_, actT, ?_, ?_⟩⟩
  · exact fun s t e => hP s t (congrArg address e)
  · exact fun s t e => congrArg formT e
  · exact the_address_without_the_form.1
  · exact fun s t e => hP s t (congrArg Prod.snd e)
  · exact the_address_without_the_form.2.1
  · exact the_acts_alone_lose_the_name.2.1
  · exact fun s t _ => hP s t rfl
  · exact the_acts_alone_lose_the_name.1
  · exact (the_sweep_cannot_tell_the_idol_from_the_name none (fun _ _ => rfl)).2.2.2

/-- Law 15. Counted as theses removed, his measure ranks the lesser above the greater:
    whenever one reading is greater than another, the lesser has more negations. -/
theorem the_measure_ranks_the_lesser_above_the_greater {α β : Type} (u : State → α)
    (r : State → β) (h : Greater u r) : MoreNegations r u :=
  match h with
  | ⟨h1, P, hu, hr⟩ => ⟨fun Q hnu hrQ => hnu (h1 Q hrQ), P, hr, hu⟩

/-- Law 16. More negations, the inclusion of the theses refused, does not draw the line
    between Him and the idol: the reading the verses give and the idol each hold a thesis the
    other refuses, so neither is greater and neither has more negations than the other; and
    the empty reading has more negations than both. -/
theorem the_count_does_not_draw_the_line :
    (¬ Greater address one ∧ ¬ Greater one address) ∧
    (¬ MoreNegations address one ∧ ¬ MoreNegations one address) ∧
    (MoreNegations none one ∧ MoreNegations none address) := by
  have triv : ∀ {α : Type} (u : State → α) (P : State → Bool), Holds none P → Holds u P :=
    (silence_holds_nothing_the_idol_lacks none (fun _ _ => rfl)).1
  have sw := the_sweep_cannot_tell_the_idol_from_the_name none (fun _ _ => rfl)
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩, ⟨?_, ?_⟩⟩
  · intro ⟨h, _⟩
    exact the_address_without_the_form.1 (h formT the_idol_has_the_form_and_does_not_hear.1)
  · intro ⟨h, _⟩
    exact the_idol_has_the_form_and_does_not_hear.2.1 (h nameT the_address_without_the_form.2.1)
  · intro ⟨h, _⟩
    exact h nameT the_idol_has_the_form_and_does_not_hear.2.1 the_address_without_the_form.2.1
  · intro ⟨h, _⟩
    exact h formT the_address_without_the_form.1 the_idol_has_the_form_and_does_not_hear.1
  · exact the_measure_ranks_the_lesser_above_the_greater one none
      ⟨fun P hP => triv one P hP, formT, the_idol_has_the_form_and_does_not_hear.1, sw.2.1⟩
  · exact the_measure_ranks_the_lesser_above_the_greater address none
      ⟨fun P hP => triv address P hP, nameT, the_address_without_the_form.2.1, sw.2.2.1⟩

/-- Law 17. Nothing is greater than the whole, and there is no reading than which the whole
    has more negations: his measure ranks no reading below the whole. -/
theorem nothing_is_greater_than_the_whole {α : Type} (u : State → α) :
    ¬ Greater u three ∧ ¬ MoreNegations three u :=
  ⟨fun ⟨_, P, _, hn⟩ => hn (three_holds_every_thesis P),
   fun ⟨_, P, hn, _⟩ => hn (three_holds_every_thesis P)⟩

/-- Law 18. The lesser by its own maximum: there is no reading than which a constant reading
    is greater, the reading of the acts is greater than it, and no reading has more
    negations than it: his measure ranks no reading above it. -/
theorem the_lesser_by_its_own_maximum {β : Type} (n : State → β) (hn : Constant n) :
    (∀ {α : Type} (u : State → α), ¬ Greater n u) ∧ Greater acts n ∧
    (∀ {α : Type} (u : State → α), ¬ MoreNegations u n) := by
  have triv : ∀ {α : Type} (u : State → α) (P : State → Bool), Holds n P → Holds u P :=
    (silence_holds_nothing_the_idol_lacks n hn).1
  refine ⟨fun u ⟨_, P, hP, hno⟩ => hno (triv u P hP), ⟨fun P hP => triv acts P hP, actT,
    the_acts_alone_lose_the_name.1, (the_sweep_cannot_tell_the_idol_from_the_name n hn).2.2.2⟩,
    fun u ⟨_, P, hno, hP⟩ => hno (triv u P hP)⟩

/-! ## VII · The title -/

/-- Law 19. Negation sweeps the idols, not the Name. The reading the verses give refuses the
    form and holds the Name and the act; the idol holds the form and not the Name; a constant
    reading refuses the form and the Name alike and holds no thesis the idol lacks, and no
    ear is read from it; the acts alone lose the Name, which is not read from them; and the
    reading that holds the act is greater than the constant one, above which the measure of
    negations ranks no reading. -/
theorem negation_sweeps_the_idols_not_the_name {β : Type} (n : State → β) (hn : Constant n) :
    (¬ Holds address formT ∧ Holds address nameT ∧ Holds address actT) ∧
    (Holds one formT ∧ ¬ Holds one nameT) ∧
    (¬ Holds n formT ∧ ¬ Holds n nameT ∧ ¬ ∃ P : State → Bool, Holds n P ∧ ¬ Holds one P) ∧
    (∀ {α : Type} (ear : State → α), Holds ear nameT → ¬ ReadFrom ear n) ∧
    (¬ Holds acts nameT ∧ ¬ ReadFrom nameT acts) ∧
    (Greater acts n ∧ ∀ {α : Type} (u : State → α), ¬ MoreNegations u n) :=
  ⟨the_address_without_the_form,
   ⟨the_idol_has_the_form_and_does_not_hear.1, the_idol_has_the_form_and_does_not_hear.2.1⟩,
   ⟨(the_sweep_cannot_tell_the_idol_from_the_name n hn).2.1,
    (the_sweep_cannot_tell_the_idol_from_the_name n hn).2.2.1,
    (silence_holds_nothing_the_idol_lacks n hn).2⟩,
   fun ear he => silence_plants_no_ear n hn ear he,
   ⟨the_acts_alone_lose_the_name.2.1, the_name_is_not_read_from_the_acts⟩,
   ⟨(the_lesser_by_its_own_maximum n hn).2.1, (the_lesser_by_its_own_maximum n hn).2.2⟩⟩

end MaimonidesAttributes

#print axioms MaimonidesAttributes.deeper_adds_nothing
#print axioms MaimonidesAttributes.three_holds_every_thesis
#print axioms MaimonidesAttributes.none_loses_the_imprint
#print axioms MaimonidesAttributes.emptiness_holds_only_the_trivial
#print axioms MaimonidesAttributes.it_is_not_nothing
#print axioms MaimonidesAttributes.the_address_without_the_form
#print axioms MaimonidesAttributes.unlikeness_does_not_force_silence
#print axioms MaimonidesAttributes.the_sweep_cannot_tell_the_idol_from_the_name
#print axioms MaimonidesAttributes.the_idol_has_the_form_and_does_not_hear
#print axioms MaimonidesAttributes.the_planter_of_the_ear_hears
#print axioms MaimonidesAttributes.the_hearing_tells_him_from_the_idol
#print axioms MaimonidesAttributes.silence_holds_nothing_the_idol_lacks
#print axioms MaimonidesAttributes.silence_plants_no_ear
#print axioms MaimonidesAttributes.the_acts_alone_lose_the_name
#print axioms MaimonidesAttributes.the_name_is_not_read_from_the_acts
#print axioms MaimonidesAttributes.the_name_and_the_acts_from_one_reading
#print axioms MaimonidesAttributes.a_negation_is_held_with_its_thesis
#print axioms MaimonidesAttributes.negations_held_are_theses_held
#print axioms MaimonidesAttributes.the_negations_descend_to_silence
#print axioms MaimonidesAttributes.the_measure_ranks_the_lesser_above_the_greater
#print axioms MaimonidesAttributes.the_count_does_not_draw_the_line
#print axioms MaimonidesAttributes.nothing_is_greater_than_the_whole
#print axioms MaimonidesAttributes.the_lesser_by_its_own_maximum
#print axioms MaimonidesAttributes.negation_sweeps_the_idols_not_the_name
