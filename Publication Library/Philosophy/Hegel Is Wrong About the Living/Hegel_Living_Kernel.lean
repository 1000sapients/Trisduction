/-
  Hegel_Living_Kernel.lean
  The kernel of "Hegel Is Wrong About the Living. The Living Needs No World."
  Core Lean 4.19.0. No import, no axiom, no proof left open.

  The state is Indictment I's, three axes; the glosses on them are carried from the kernel of
  Reason Is the Gift, with "and is carried" added to the first: the imprint (L1), what stands
  and is carried; the impression (L2), what the real makes on the one who knows; the
  kinetics (L3), the act that binds the one to the other. That each axis is one
  bit is Indictment I's premise, carried here.
  A reading sends a state to what it registers; a thesis is a yes-or-no claim on a state;
  a reading holds a thesis when the thesis cannot differ between two states the reading
  registers alike. A reading determines when it tells every two states apart, and is
  constant when it registers every state alike. A reading is read from another when some
  map takes what the other registers to what it registers.

  What is modelled is the creature's reading and the object his sentences build from it.
  His absolute, as his sentences define it, is read as a register read from man's knowing
  and from the remembered history of spirits; that the history is one of the world's
  readings is itself one of the paper's readings. The model has no term for
  Allah ﷻ: the kernel says nothing of Him, and the Book's sentences on the Living stand in
  the paper as text, never as an object of the model. Those readings are the paper's
  identifications; every law below is a theorem about the model.
-/
set_option autoImplicit false
namespace HegelLiving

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

/-! ## I · Carried from Reason Is the Gift (its Laws 1, 4, 9, 11 and 20) -/

/-- Carried, Gift Law 1. A reading read through a further map holds nothing the first did not. -/
theorem deeper_adds_nothing {α β : Type} (r : State → α) (g : α → β) (P : State → Bool)
    (h : Holds (fun s => g (r s)) P) : Holds r P :=
  fun s t e => h s t (congrArg g e)

/-- Carried, Gift Law 4. The whole holds every thesis. -/
theorem three_holds_every_thesis (P : State → Bool) : Holds three P :=
  fun _ _ e => congrArg P e

/-- Carried, Gift Law 9. Under the imprint alone, distinct states read as one. -/
theorem monism_cannot_differentiate :
    ∃ s t : State, s ≠ t ∧ one s = one t :=
  ⟨(true, false, false), (true, true, true), (fun h => by cases h), rfl⟩

/-- Carried, Gift Law 11. The empty reading holds a thesis exactly when the thesis says the
    same of every state. -/
theorem emptiness_holds_only_the_trivial (P : State → Bool) :
    Holds none P ↔ ∀ s t : State, P s = P t :=
  ⟨fun h s t => h s t rfl, fun h s t _ => h s t⟩

/-- Carried, Gift Law 20. The whole tells the full state from the empty one. -/
theorem it_is_not_nothing : three (true, true, true) ≠ three (false, false, false) :=
  fun h => by cases h

/-! ## II · A register built from the world -/

/-- Law 1. A register read from the world's readings holds nothing they do not hold. -/
theorem what_is_read_from_the_world_holds_no_more {α β : Type}
    (M : State → α) (G : State → β) (P : State → Bool) :
    ReadFrom G M → Holds G P → Holds M P :=
  fun ⟨g, hg⟩ hG s t e => hG s t ((hg s).trans ((congrArg g e).trans (hg t).symm))

/-- Law 2. A register that does not depend on the state holds only what says the same of every
    state: before the world, a shadow. -/
theorem before_the_world_a_shadow {β : Type} (G : State → β) (hc : Constant G)
    (P : State → Bool) : Holds G P ↔ ∀ s t : State, P s = P t :=
  ⟨fun h s t => h s t (hc s t), fun h s t _ => h s t⟩

/-- Law 3. A register read from an empty record of the world holds only what says the same of
    every state: without its world, lifeless. -/
theorem without_its_world_lifeless {β : Type} (F : Unit → β) (P : State → Bool) :
    Holds (fun s => F (none s)) P ↔ ∀ s t : State, P s = P t :=
  ⟨fun h s t => h s t rfl, fun h s t _ => h s t⟩

/-- Law 4. Two registers each read from the other hold exactly the same theses: no thesis tells
    the one from the other. -/
theorem two_names_for_one_register {α β : Type} (G : State → α) (M : State → β) :
    ReadFrom G M → ReadFrom M G → ∀ P : State → Bool, Holds G P ↔ Holds M P :=
  fun hGM hMG P =>
    ⟨what_is_read_from_the_world_holds_no_more M G P hGM,
     what_is_read_from_the_world_holds_no_more G M P hMG⟩

/-- Law 5. A register read from a reading that reads two distinct states as one reads those two
    as one too, and does not determine: what is built from a part is a part. -/
theorem built_from_a_part_it_is_a_part {α β : Type} (M : State → α) (G : State → β)
    (hGM : ReadFrom G M) (hM : ∃ s t : State, s ≠ t ∧ M s = M t) :
    (∃ s t : State, s ≠ t ∧ G s = G t) ∧ ¬ Determines G :=
  match hGM, hM with
  | ⟨g, hg⟩, ⟨s, t, hne, e⟩ =>
    have hGst : G s = G t := (hg s).trans ((congrArg g e).trans (hg t).symm)
    ⟨⟨s, t, hne, hGst⟩, fun hd => hne (hd s t hGst)⟩

/-! ## III · Thought thinking itself -/

/-- Law 6. A reading paired with itself holds exactly what it holds alone: the echo adds
    nothing. -/
theorem the_echo_adds_nothing {α : Type} (r : State → α) (P : State → Bool) :
    Holds (fun s => (r s, r s)) P ↔ Holds r P :=
  ⟨fun h s t e => h s t (congrArg (fun x => (x, x)) e),
   fun h s t e => h s t (congrArg Prod.fst e)⟩

/-- Law 7. The whole read through itself is the whole, and it tells every two states apart as
    it stands: it needs no second reading of itself. The first conjunct is not the whole's
    alone: it holds of every reading of the state into the state that, read through itself, is
    itself, such as the one that keeps the imprint and sets the other two axes to false. The
    second, that it determines, is what marks the whole. -/
theorem the_whole_needs_no_second_reading :
    (fun s => three (three s)) = three ∧ Determines three :=
  ⟨rfl, fun _ _ e => e⟩

/-! ## IV · The absolute of his sentences lives by the world -/

/-- Law 8. Laws 1, 3, 4, 5 and 6 in one statement: a register read from the world's readings
    holds no more than they; read from no record of the world it holds nothing that
    distinguishes; read from them and they from it, it holds exactly what they hold; built from
    a reading that merges two states it merges them and does not determine; and the echo adds
    nothing. Its name is the paper's reading of the five, at IDENTIFICATION, not a term of the
    statement: it names the living case, a register read from the world's readings that tells
    some two states apart, and the statement does not single that case out, for a register
    that tells no two states apart is read from every reading (Law 12). -/
theorem his_absolute_lives_by_the_world :
    (∀ {α β : Type} (M : State → α) (G : State → β) (P : State → Bool),
      ReadFrom G M → Holds G P → Holds M P) ∧
    (∀ {β : Type} (F : Unit → β) (P : State → Bool),
      Holds (fun s => F (none s)) P ↔ ∀ s t : State, P s = P t) ∧
    (∀ {α β : Type} (G : State → α) (M : State → β),
      ReadFrom G M → ReadFrom M G → ∀ P : State → Bool, Holds G P ↔ Holds M P) ∧
    (∀ {α β : Type} (M : State → α) (G : State → β),
      ReadFrom G M → (∃ s t : State, s ≠ t ∧ M s = M t) →
        (∃ s t : State, s ≠ t ∧ G s = G t) ∧ ¬ Determines G) ∧
    (∀ {α : Type} (r : State → α) (P : State → Bool),
      Holds (fun s => (r s, r s)) P ↔ Holds r P) :=
  ⟨fun M G P => what_is_read_from_the_world_holds_no_more M G P,
   fun F P => without_its_world_lifeless F P,
   fun G M => two_names_for_one_register G M,
   fun M G => built_from_a_part_it_is_a_part M G,
   fun r P => the_echo_adds_nothing r P⟩

/-! ## V · What the readings rest on -/

/-- Law 9. A register read from a register that does not depend on the state does not depend on
    it either: a shadow grounds only shadows. -/
theorem a_shadow_grounds_only_shadows {α β : Type} (L : State → α) (W : State → β)
    (hc : Constant L) (hWL : ReadFrom W L) : Constant W :=
  match hWL with
  | ⟨g, hg⟩ => fun s t => (hg s).trans ((congrArg g (hc s t)).trans (hg t).symm)

/-- Law 10. A register does not depend on the state exactly when it is read from the empty
    reading: before the world and without the world are one class. -/
theorem before_and_without_are_one {β : Type} (G : State → β) :
    Constant G ↔ ReadFrom G none :=
  ⟨fun hc => ⟨fun _ => G (false, false, false), fun s => hc s (false, false, false)⟩,
   fun ⟨_, hg⟩ s t => (hg s).trans (hg t).symm⟩

/-- Law 11. Every register is read from the whole: to be read from a reading is, by itself, no
    charge. -/
theorem every_register_is_read_from_the_whole {β : Type} (G : State → β) :
    ReadFrom G three :=
  ⟨G, fun _ => rfl⟩

/-- Law 12. A register that does not depend on the state is read from every reading of the
    world: to be read from the world's readings is not, by itself, to live by them. -/
theorem a_shadow_is_read_from_every_world {α β : Type} (G : State → β) (M : State → α)
    (hc : Constant G) : ReadFrom G M :=
  ⟨fun _ => G (false, false, false), fun s => hc s (false, false, false)⟩

/-! ## VI · The echo determines as the reading does -/

/-- Law 13. A reading paired with itself determines exactly when the reading does: the echo
    makes no reading determine that did not, and the whole paired with itself, which is not
    `three`, determines as `three` does. -/
theorem an_echo_determines_exactly_when_the_reading_does {β : Type} (r : State → β) :
    Determines (fun s => (r s, r s)) ↔ Determines r :=
  ⟨fun h s t e => h s t (congrArg (fun x => (x, x)) e),
   fun h s t e => h s t (congrArg Prod.fst e)⟩

end HegelLiving

#print axioms HegelLiving.deeper_adds_nothing
#print axioms HegelLiving.three_holds_every_thesis
#print axioms HegelLiving.monism_cannot_differentiate
#print axioms HegelLiving.emptiness_holds_only_the_trivial
#print axioms HegelLiving.it_is_not_nothing
#print axioms HegelLiving.what_is_read_from_the_world_holds_no_more
#print axioms HegelLiving.before_the_world_a_shadow
#print axioms HegelLiving.without_its_world_lifeless
#print axioms HegelLiving.two_names_for_one_register
#print axioms HegelLiving.built_from_a_part_it_is_a_part
#print axioms HegelLiving.the_echo_adds_nothing
#print axioms HegelLiving.the_whole_needs_no_second_reading
#print axioms HegelLiving.his_absolute_lives_by_the_world
#print axioms HegelLiving.a_shadow_grounds_only_shadows
#print axioms HegelLiving.before_and_without_are_one
#print axioms HegelLiving.every_register_is_read_from_the_whole
#print axioms HegelLiving.a_shadow_is_read_from_every_world
#print axioms HegelLiving.an_echo_determines_exactly_when_the_reading_does
