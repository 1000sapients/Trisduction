/-
  The_Gift_Kernel.lean
  The kernel of "Reason Is the Gift, and It Is Not Nothing."
  Core Lean 4.19.0. No import, no axiom, no proof left open.

  The state is Indictment I's, glossed here: the imprint (L1), what stands; the impression
  (L2), what the real makes on the one who knows; the kinetics (L3), the act that binds the
  one to the other. That each axis is one bit is Indictment I's premise, carried here.
  A reading sends a state to what it registers. A thesis is a yes-or-no claim on a state.
  A reading holds a thesis when the thesis cannot differ between two states the reading
  registers alike: what the reading keeps is enough to settle it.

  The readings: three axes, reason whole, where the descent starts; and the three stations
  beneath it: two, the pair with the binder dropped; one, the imprint alone, the fetter;
  none, the empty reading. The fourth station, the will, is no reading: a will at a reading
  is a verdict that reading does not hold, and at the floor every verdict that distinguishes
  is one. Reading the stations as duality, oneness, emptiness and the will is the paper's
  identification; every law below is a theorem about the model.
-/
set_option autoImplicit false
namespace TheGift

abbrev State := Bool × Bool × Bool

/-- A reading holds a thesis: equal registration forces an equal verdict. -/
def Holds {α : Type} (r : State → α) (P : State → Bool) : Prop :=
  ∀ s t : State, r s = r t → P s = P t

/-! ## I · The stations -/

/-- Three axes: reason whole. -/
def three : State → State := fun s => s
/-- Two axes: the pair, the binder dropped (Indictment I's pair). -/
def two : State → Bool × Bool := fun s => (s.1, s.2.1)
/-- One axis: the imprint alone (Indictment I's fetter). -/
def one : State → Bool := fun s => s.1
/-- No axis: the empty reading. -/
def none : State → Unit := fun _ => ()

/-- The three theses the stations lose, one per axis. -/
def imprint    : State → Bool := fun s => s.1
def impression : State → Bool := fun s => s.2.1
def kinetics   : State → Bool := fun s => s.2.2

/-! ## II · The descent adds nothing -/

/-- Law 1. A reading read through a further map holds nothing the first did not. -/
theorem deeper_adds_nothing {α β : Type} (r : State → α) (g : α → β) (P : State → Bool)
    (h : Holds (fun s => g (r s)) P) : Holds r P :=
  fun s t e => h s t (congrArg g e)

/-- Law 2. Each station is read from the one above it. -/
theorem the_ladder_is_a_descent :
    (∀ s, two s = (fun x : State => (x.1, x.2.1)) (three s)) ∧
    (∀ s, one s = (two s).1) ∧
    (∀ s, none s = (fun _ : Bool => ()) (one s)) :=
  ⟨fun _ => rfl, fun _ => rfl, fun _ => rfl⟩

/-- Law 3. So whatever a lower station holds, the station above it holds. -/
theorem the_descent_only_loses (P : State → Bool) :
    (Holds two P → Holds three P) ∧ (Holds one P → Holds two P) ∧
    (Holds none P → Holds one P) :=
  ⟨fun h => deeper_adds_nothing three (fun x : State => (x.1, x.2.1)) P h,
   fun h => deeper_adds_nothing two (fun p : Bool × Bool => p.1) P h,
   fun h => deeper_adds_nothing one (fun _ : Bool => ()) P h⟩

/-! ## III · Each step down loses a thesis -/

/-- Law 4. The whole holds every thesis. -/
theorem three_holds_every_thesis (P : State → Bool) : Holds three P :=
  fun _ _ e => congrArg P e

/-- Law 5. The pair loses the binder. -/
theorem two_loses_the_binder : Holds three kinetics ∧ ¬ Holds two kinetics :=
  ⟨three_holds_every_thesis kinetics,
   fun h => nomatch h (false, false, false) (false, false, true) rfl⟩

/-- Law 6. The imprint alone loses the impression. -/
theorem one_loses_the_impression : Holds two impression ∧ ¬ Holds one impression :=
  ⟨fun _ _ e => congrArg Prod.snd e,
   fun h => nomatch h (false, false, false) (false, true, false) rfl⟩

/-- Law 7. The empty reading loses the imprint itself. -/
theorem none_loses_the_imprint : Holds one imprint ∧ ¬ Holds none imprint :=
  ⟨fun _ _ e => e,
   fun h => nomatch h (false, false, false) (true, false, false) rfl⟩

/-! ## IV · The stations, each at its own fault -/

/-- Law 8. Duality: beneath every reading of the pair both bindings lie, and the pair
    cannot choose between them. -/
theorem duality_cannot_bind :
    ∀ p : Bool × Bool, ∃ s t : State, two s = p ∧ two t = p ∧ s.2.2 ≠ t.2.2 :=
  fun ⟨a, b⟩ => ⟨(a, b, false), (a, b, true), rfl, rfl, fun h => by cases h⟩

/-- Law 9. Monism: under the imprint alone, distinct states read as one. -/
theorem monism_cannot_differentiate :
    ∃ s t : State, s ≠ t ∧ one s = one t :=
  ⟨(true, false, false), (true, true, true), (fun h => by cases h), rfl⟩

/-- Law 10. Read the one axis as all being or as a mere name: every thesis it holds is a
    thesis of the fetter, the imprint with the other two axes tied down. -/
theorem the_rung_holds_only_the_fetter (P : State → Bool) (h : Holds one P) :
    ∀ s, P s = P (s.1, false, false) :=
  fun s => h s (s.1, false, false) rfl

/-- Law 11. Emptiness: the empty reading holds a thesis exactly when the thesis says the
    same of every state. It holds nothing that distinguishes. -/
theorem emptiness_holds_only_the_trivial (P : State → Bool) :
    Holds none P ↔ ∀ s t : State, P s = P t :=
  ⟨fun h s t => h s t rfl, fun h s t _ => h s t⟩

/-- Standing alone: an imprint with no impression and no kinetics. -/
def standsAlone : State → Bool := fun s => s.1 && !s.2.1 && !s.2.2

/-- Law 12. Where emptiness lands it cannot hold the distinction its refutation was drawn
    on: whether a state is an imprint standing alone is not settled by the empty reading. -/
theorem emptiness_cannot_hold_its_own_refutation : ¬ Holds none standsAlone :=
  fun h => nomatch h (true, false, false) (false, false, false) rfl

/-- Law 13. The fourth corner is empty: no claim on a state is neither true nor false. -/
theorem neither_has_no_state (P : State → Bool) (s : State) :
    ¬ (P s ≠ true ∧ P s ≠ false) :=
  match P s with
  | true  => fun h => h.1 rfl
  | false => fun h => h.2 rfl

/-- Law 14. Two truths, both below the whole: the designation that keeps only the imprint
    and the ultimate that keeps nothing each leave states unseparated, and the second is
    read from the first. -/
theorem the_two_truths_lie_below_the_whole :
    (∃ s t : State, s ≠ t ∧ one s = one t) ∧
    (∃ s t : State, s ≠ t ∧ none s = none t) ∧
    (∀ s, none s = (fun _ : Bool => ()) (one s)) :=
  ⟨monism_cannot_differentiate,
   ⟨(false, false, false), (true, true, true), (fun h => by cases h), rfl⟩,
   fun _ => rfl⟩

/-! ## V · Off the lattice: the will -/

/-- A will at a reading: a verdict that reading does not hold, so what the reading registers
    does not fix it. -/
def Will {α : Type} (r : State → α) (v : State → Bool) : Prop := ¬ Holds r v

/-- Law 15. At the whole no verdict is a will: every verdict is the state's own. -/
theorem no_will_at_the_whole (v : State → Bool) : ¬ Will three v :=
  fun h => h (three_holds_every_thesis v)

/-- Law 16. At the empty reading every verdict that distinguishes is a will, and so is its
    contrary. Wills stand at every reading below the whole; the floor's mark is that every
    verdict that distinguishes is one, and nothing registered ranks one above another. -/
theorem at_the_floor_only_wills (v : State → Bool) (s t : State) (hv : v s ≠ v t) :
    Will none v ∧ Will none (fun x => !v x) := by
  refine ⟨fun h => hv (h s t rfl), fun h => hv ?_⟩
  have e : (!v s) = (!v t) := h s t rfl
  cases hs : v s <;> cases ht : v t <;> rw [hs, ht] at e <;> first | rfl | exact nomatch e

/-! ## VI · The gift in hand -/

/-- Law 17. Nothing beneath the whole gives it back: a reading the state can be recovered
    from tells every two states apart. -/
theorem recovery_needs_the_whole {α : Type} (r : State → α)
    (h : ∃ g : α → State, ∀ s, g (r s) = s) : ∀ s t, r s = r t → s = t :=
  match h with
  | ⟨g, hg⟩ => fun s t e => (hg s).symm.trans ((congrArg g e).trans (hg t))

/-- Law 18. No station below rebuilds it. -/
theorem no_station_below_rebuilds_it :
    (¬ ∃ g : Bool × Bool → State, ∀ s, g (two s) = s) ∧
    (¬ ∃ g : Bool → State, ∀ s, g (one s) = s) ∧
    (¬ ∃ g : Unit → State, ∀ s, g (none s) = s) :=
  ⟨(fun h => nomatch recovery_needs_the_whole two h (false, false, false) (false, false, true) rfl),
   (fun h => nomatch recovery_needs_the_whole one h (false, false, false) (false, true, false) rfl),
   (fun h => nomatch recovery_needs_the_whole none h (false, false, false) (true, false, false) rfl)⟩

/-- Law 19. It is all you need: whatever any reading holds, the whole holds. -/
theorem all_you_need {α : Type} (r : State → α) (P : State → Bool) (_ : Holds r P) :
    Holds three P :=
  three_holds_every_thesis P

/-- Law 20. And it is not nothing: the whole tells states apart. -/
theorem it_is_not_nothing : three (true, true, true) ≠ three (false, false, false) :=
  fun h => by cases h

/-! ## VII · The exact solution: what they sought, located -/

/-- Law 21. The cure of duality: the third settles the pair. For every reading of the pair
    and every binding there is one state, and only one, that carries both. -/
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

/-- Law 22. Own-being, located. A reading that needs no other, one that holds every
    thesis, tells every two states apart, as the whole does and no part does. -/
theorem own_being_is_the_whole {α : Type} (r : State → α) (h : ∀ P, Holds r P) :
    ∀ s t : State, r s = r t → s = t := by
  intro s t e
  have h1 := h imprint s t e
  have h2 := h impression s t e
  have h3 := h kinetics s t e
  obtain ⟨a, b, c⟩ := s
  obtain ⟨a', b', c'⟩ := t
  have e1 : a = a' := h1
  have e2 : b = b' := h2
  have e3 : c = c' := h3
  cases e1
  cases e2
  cases e3
  rfl

/-- Law 23. The middle way, exactly: every part depends, since each axis alone loses a
    thesis, and the whole stands, since it holds them all. -/
theorem the_middle_way_exactly :
    (¬ Holds one impression) ∧
    (¬ Holds (fun s : State => s.2.1) imprint) ∧
    (¬ Holds (fun s : State => s.2.2) imprint) ∧
    (∀ P, Holds three P) :=
  ⟨one_loses_the_impression.2,
   (fun h => nomatch h (false, false, false) (true, false, false) rfl),
   (fun h => nomatch h (false, false, false) (true, false, false) rfl),
   three_holds_every_thesis⟩

/-- Law 24. The two clauses of his definition, read as properties of a reading, are met by
    the whole. Unmade: no station beneath it makes it. Dependent on no other: every reading is
    held within it, and any reading that needs no other tells every state apart. -/
theorem own_being_as_defined_is_the_whole :
    (¬ ∃ g : Bool × Bool → State, ∀ s, g (two s) = s) ∧
    (¬ ∃ g : Bool → State, ∀ s, g (one s) = s) ∧
    (¬ ∃ g : Unit → State, ∀ s, g (none s) = s) ∧
    (∀ {α : Type} (r : State → α) (P : State → Bool), Holds r P → Holds three P) ∧
    (∀ {α : Type} (r : State → α), (∀ P, Holds r P) → ∀ s t, r s = r t → s = t) :=
  ⟨no_station_below_rebuilds_it.1, no_station_below_rebuilds_it.2.1,
   no_station_below_rebuilds_it.2.2, fun r P h => all_you_need r P h,
   fun r h => own_being_is_the_whole r h⟩

/-- Law 25. The gift. The whole holds every thesis and is not nothing; the third settles
    the pair; what needs no other tells every state apart; a part depends and the whole
    stands; no verdict at the whole is a will; and the floor holds only what distinguishes
    nothing. -/
theorem the_gift :
    (∀ P, Holds three P) ∧
    three (true, true, true) ≠ three (false, false, false) ∧
    (∀ (p : Bool × Bool) (k : Bool), ∃ s : State, two s = p ∧ s.2.2 = k ∧
        ∀ t : State, two t = p → t.2.2 = k → t = s) ∧
    (∀ {α : Type} (r : State → α), (∀ P, Holds r P) → ∀ s t, r s = r t → s = t) ∧
    (¬ Holds one impression ∧ ∀ P, Holds three P) ∧
    (∀ v, ¬ Will three v) ∧
    (∀ P, Holds none P ↔ ∀ s t : State, P s = P t) :=
  ⟨three_holds_every_thesis, it_is_not_nothing, the_third_settles_the_pair,
   fun r h => own_being_is_the_whole r h,
   ⟨the_middle_way_exactly.1, the_middle_way_exactly.2.2.2⟩,
   no_will_at_the_whole, emptiness_holds_only_the_trivial⟩

end TheGift

#print axioms TheGift.deeper_adds_nothing
#print axioms TheGift.the_ladder_is_a_descent
#print axioms TheGift.the_descent_only_loses
#print axioms TheGift.three_holds_every_thesis
#print axioms TheGift.two_loses_the_binder
#print axioms TheGift.one_loses_the_impression
#print axioms TheGift.none_loses_the_imprint
#print axioms TheGift.duality_cannot_bind
#print axioms TheGift.monism_cannot_differentiate
#print axioms TheGift.the_rung_holds_only_the_fetter
#print axioms TheGift.emptiness_holds_only_the_trivial
#print axioms TheGift.emptiness_cannot_hold_its_own_refutation
#print axioms TheGift.neither_has_no_state
#print axioms TheGift.the_two_truths_lie_below_the_whole
#print axioms TheGift.no_will_at_the_whole
#print axioms TheGift.at_the_floor_only_wills
#print axioms TheGift.recovery_needs_the_whole
#print axioms TheGift.no_station_below_rebuilds_it
#print axioms TheGift.all_you_need
#print axioms TheGift.it_is_not_nothing
#print axioms TheGift.the_third_settles_the_pair
#print axioms TheGift.own_being_is_the_whole
#print axioms TheGift.the_middle_way_exactly
#print axioms TheGift.own_being_as_defined_is_the_whole
#print axioms TheGift.the_gift
