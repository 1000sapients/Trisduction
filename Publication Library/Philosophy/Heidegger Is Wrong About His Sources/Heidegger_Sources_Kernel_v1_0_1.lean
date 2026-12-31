/-
  Heidegger_Sources_Kernel.lean
  The kernel of "Heidegger Is Wrong About His Sources. The Borrowed Is Not the Ground."
  Core Lean 4.19.0. No import, no axiom, no proof left open.

  The state and its three axes are carried from Reason Is the Gift, whose state is Indictment
  I's: the imprint (L1), what stands and is carried; the impression (L2), what the real makes
  on the one who knows; the kinetics (L3), the act that binds the one to the other. That each
  axis is one bit is Indictment I's premise, carried here. The model has no term for Allah ﷻ.
  A reading sends a state to what it registers; a thesis is a yes-or-no claim on a state; a
  reading holds a thesis when the thesis cannot differ between two states the reading
  registers alike, and then it decides the thesis. A reading is read from another when some
  map takes what the other registers to what it registers.

  A source read whole is read as the whole reading, three. The source with its giver struck
  is read as struck: the imprint and the impression kept, the kinetics dropped. The kinetics
  thesis is read as the act the source names its giver as giving: the breath of Genesis 2:7,
  the voice of Genesis 3:8. The model has no coordinate for the one who gives the act. His
  version is read as struck where his page drops that act, or keeps it and gives it to the
  being itself as its own, the act then read as what the being registers of itself; on the
  rival of the second, the act kept with its agent unnamed, his version keeps every axis, and
  Law 14 says it is the source said again. His condition of possibility is read as a reading
  the conditioned is read from; prior, as holding what the other does not; what an analysis
  registers of a matter it knows nothing of, as the empty reading. Those readings are the
  paper's identifications; every law below is a theorem about the model. Law 15 grants the
  struck reading first and prior over the address read on the impression alone.
-/
set_option autoImplicit false
namespace HeideggerSources

abbrev State := Bool × Bool × Bool

/-- A reading holds a thesis: equal registration forces an equal verdict. -/
def Holds {α : Type} (r : State → α) (P : State → Bool) : Prop :=
  ∀ s t : State, r s = r t → P s = P t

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

/-- Carried, Gift Law 9. Under the imprint alone, distinct states read as one: here the earth
    formed with no breath and the living one with the breath. -/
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

/-! ## II · The source and the struck -/

/-- The source read with its giver struck: the imprint and the impression kept, the kinetics,
    the act that binds, dropped. -/
def struck : State → Bool × Bool := fun s => (s.1, s.2.1)

/-- The kinetics thesis: whether the act that binds is set. -/
def kinetics : State → Bool := fun s => s.2.2

/-- Law 1. A reading read from its source holds no thesis the source does not hold. Cited:
    Hegel III, Law 1 (`what_is_read_from_the_world_holds_no_more`), restated. -/
theorem read_from_the_source_holds_no_more {α β : Type} (u : State → α) (src : State → β)
    (h : ReadFrom u src) (P : State → Bool) (hu : Holds u P) : Holds src P := by
  obtain ⟨g, hg⟩ := h
  intro s t e
  exact hu s t (by rw [hg s, hg t, e])

/-- Law 2. The struck reading is read from the whole. -/
theorem the_struck_is_read_from_the_whole : ReadFrom struck three :=
  ⟨fun s => (s.1, s.2.1), fun _ => rfl⟩

/-- Law 3. The struck reading registers alike two distinct states, which differ in the
    kinetics alone. -/
theorem the_struck_leaves_a_twin :
    struck (true, true, true) = struck (true, true, false) ∧
    ((true, true, true) : State) ≠ (true, true, false) :=
  ⟨rfl, by decide⟩

/-- Law 4. A reading that tells apart two states the derived registers alike is not read from
    the derived. -/
theorem the_source_is_not_read_from_the_derived {α β : Type} (u : State → α) (src : State → β)
    (s t : State) (hu : u s = u t) (hs : src s ≠ src t) : ¬ ReadFrom src u :=
  fun ⟨g, hg⟩ => hs (by rw [hg s, hg t, hu])

/-- Law 5. The borrowed is not the ground: the whole is not read from the struck reading. -/
theorem the_borrowed_is_not_the_ground : ¬ ReadFrom three struck :=
  the_source_is_not_read_from_the_derived struck three (true, true, true) (true, true, false)
    rfl (by decide)

/-- Law 6. Two readings each read from the other hold exactly the same theses: neither is prior
    in what it holds. Cited: Hegel III, Law 4 (`two_names_for_one_register`), restated. -/
theorem read_both_ways_neither_is_prior {α β : Type} (u : State → α) (src : State → β)
    (h1 : ReadFrom u src) (h2 : ReadFrom src u) (P : State → Bool) : Holds u P ↔ Holds src P :=
  ⟨read_from_the_source_holds_no_more u src h1 P, read_from_the_source_holds_no_more src u h2 P⟩

/-- Law 7. The struck reading loses the kinetics thesis, which the whole holds. Cited: Gift
    Law 5 (`two_loses_the_binder`), its `two` being the struck reading, restated. -/
theorem the_struck_loses_a_thesis : Holds three kinetics ∧ ¬ Holds struck kinetics :=
  ⟨three_holds_every_thesis _,
   fun h => absurd (h (true, true, true) (true, true, false) rfl) (by decide)⟩

/-- Law 8. What he footnoted came first: the struck reading is read from the whole, the whole
    is not read from it, and the whole holds a thesis it does not. -/
theorem what_he_footnoted_came_first :
    ReadFrom struck three ∧ ¬ ReadFrom three struck ∧
    ∃ P : State → Bool, Holds three P ∧ ¬ Holds struck P :=
  ⟨the_struck_is_read_from_the_whole, the_borrowed_is_not_the_ground,
   ⟨kinetics, the_struck_loses_a_thesis⟩⟩

/-- Law 9. Whatever is built on the borrowed, any reading read from the struck reading, does not
    hold the kinetics thesis. -/
theorem what_is_built_on_the_borrowed_loses_the_giver {α : Type} (u : State → α)
    (h : ReadFrom u struck) : ¬ Holds u kinetics := by
  obtain ⟨g, hg⟩ := h
  intro hu
  have e : u (true, true, true) = u (true, true, false) :=
    (hg (true, true, true)).trans (hg (true, true, false)).symm
  exact absurd (hu _ _ e) (by decide)

/-- Law 10. What a reading does not decide is not read from it: a thesis read from a reading is
    held by it. -/
theorem what_it_does_not_decide_it_does_not_ground {α : Type} (u : State → α)
    (P : State → Bool) (h : ¬ Holds u P) : ¬ ReadFrom P u :=
  fun hr => h (by
    obtain ⟨g, hg⟩ := hr
    intro s t e
    rw [hg s, hg t, e])

/-- Law 11. What knows nothing grounds only the trivial: a thesis read from the empty reading
    says the same of every state. -/
theorem what_knows_nothing_grounds_only_the_trivial (P : State → Bool)
    (h : ReadFrom P none) : ∀ s t : State, P s = P t :=
  (emptiness_holds_only_the_trivial P).mp
    (read_from_the_source_holds_no_more P none h P (fun _ _ e => e))

/-! ## III · The tie, and whatever leaves a twin -/

/-- The tie: where the impression is set, the act that binds is set. The life came with the
    breath (Genesis 2:7); the fear came with the voice heard (Genesis 3:10). -/
def tie : State → Bool := fun s => !s.2.1 || s.2.2

/-- Law 12. The struck reading loses the tie, which the whole holds: it registers alike the
    impression with the act that binds and the impression without it. -/
theorem the_struck_loses_the_tie : Holds three tie ∧ ¬ Holds struck tie :=
  ⟨three_holds_every_thesis _,
   fun h => absurd (h (true, true, true) (true, true, false) rfl) (by decide)⟩

/-- Law 13. Whatever leaves a twin came after: a reading that registers alike two distinct
    states is read from the whole, the whole is not read from it, it holds no thesis the whole
    does not hold, and it does not hold any thesis that tells the two apart. -/
theorem what_leaves_a_twin_came_after {α : Type} (u : State → α) (s t : State)
    (hu : u s = u t) (hst : s ≠ t) :
    ReadFrom u three ∧ ¬ ReadFrom three u ∧
    (∀ P : State → Bool, Holds u P → Holds three P) ∧
    ∀ P : State → Bool, P s ≠ P t → ¬ Holds u P :=
  ⟨⟨u, fun _ => rfl⟩, the_source_is_not_read_from_the_derived u three s t hu hst,
   fun P _ => three_holds_every_thesis P, fun _ hP h => hP (h s t hu)⟩

/-! ## IV · The source said again, and what the struck conditions -/

/-- The impression read alone: what the being registers, the address of it as cura. -/
def impression : State → Bool := fun s => s.2.1

/-- Law 14. What keeps every axis is the source said again: a reading from which the imprint,
    the impression and the kinetics are each read is read from the whole, the whole is read
    from it, it registers no two distinct states alike, and it holds exactly the theses the
    whole holds. -/
theorem what_keeps_every_axis_is_the_source_said_again {α : Type} (u : State → α)
    (h1 : ReadFrom one u) (h2 : ReadFrom impression u) (h3 : ReadFrom kinetics u) :
    ReadFrom u three ∧ ReadFrom three u ∧
    (∀ s t : State, u s = u t → s = t) ∧
    ∀ P : State → Bool, Holds u P ↔ Holds three P := by
  obtain ⟨g1, hg1⟩ := h1
  obtain ⟨g2, hg2⟩ := h2
  obtain ⟨g3, hg3⟩ := h3
  have hw : ReadFrom three u :=
    ⟨fun a => (g1 a, g2 a, g3 a), fun s =>
      show ((one s, impression s, kinetics s) : State) = (g1 (u s), g2 (u s), g3 (u s)) by
        rw [hg1 s, hg2 s, hg3 s]⟩
  obtain ⟨g, hg⟩ := hw
  exact ⟨⟨u, fun _ => rfl⟩, ⟨g, hg⟩,
    fun s t e => (hg s).trans ((congrArg g e).trans (hg t).symm),
    fun P => read_both_ways_neither_is_prior u three ⟨u, fun _ => rfl⟩ ⟨g, hg⟩ P⟩

/-- Law 15. The struck reading is first over the address read on the impression alone, and
    prior to it: the address is read from the struck reading, the struck reading is not read
    from it, and the struck reading holds a thesis it does not, the imprint; and the address
    does not hold the kinetics thesis. -/
theorem the_struck_is_first_over_the_address :
    ReadFrom impression struck ∧ ¬ ReadFrom struck impression ∧
    (Holds struck one ∧ ¬ Holds impression one) ∧ ¬ Holds impression kinetics :=
  ⟨⟨fun p => p.2, fun _ => rfl⟩,
   the_source_is_not_read_from_the_derived impression struck (true, false, false)
     (false, false, false) rfl (by decide),
   ⟨fun _ _ e => congrArg (fun p : Bool × Bool => p.1) e,
    fun h => absurd (h (true, false, false) (false, false, false) rfl) (by decide)⟩,
   what_is_built_on_the_borrowed_loses_the_giver impression ⟨fun p => p.2, fun _ => rfl⟩⟩

end HeideggerSources

#print axioms HeideggerSources.deeper_adds_nothing
#print axioms HeideggerSources.three_holds_every_thesis
#print axioms HeideggerSources.monism_cannot_differentiate
#print axioms HeideggerSources.emptiness_holds_only_the_trivial
#print axioms HeideggerSources.it_is_not_nothing
#print axioms HeideggerSources.read_from_the_source_holds_no_more
#print axioms HeideggerSources.the_struck_is_read_from_the_whole
#print axioms HeideggerSources.the_struck_leaves_a_twin
#print axioms HeideggerSources.the_source_is_not_read_from_the_derived
#print axioms HeideggerSources.the_borrowed_is_not_the_ground
#print axioms HeideggerSources.read_both_ways_neither_is_prior
#print axioms HeideggerSources.the_struck_loses_a_thesis
#print axioms HeideggerSources.what_he_footnoted_came_first
#print axioms HeideggerSources.what_is_built_on_the_borrowed_loses_the_giver
#print axioms HeideggerSources.what_it_does_not_decide_it_does_not_ground
#print axioms HeideggerSources.what_knows_nothing_grounds_only_the_trivial
#print axioms HeideggerSources.the_struck_loses_the_tie
#print axioms HeideggerSources.what_leaves_a_twin_came_after
#print axioms HeideggerSources.what_keeps_every_axis_is_the_source_said_again
#print axioms HeideggerSources.the_struck_is_first_over_the_address
