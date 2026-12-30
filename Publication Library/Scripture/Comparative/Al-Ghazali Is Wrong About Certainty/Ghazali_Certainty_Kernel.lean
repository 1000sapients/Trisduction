/-
  Ghazali_Certainty_Kernel.lean
  The kernel of "Al-Ghazālī Is Wrong About Certainty. There Is No Judge Behind Reason."
  Core Lean 4.19.0. No import, no axiom, no proof left open.

  The state is Indictment I's: the imprint (L1), what stands; the impression (L2), what the
  real makes on the one who knows; the kinetics (L3), the act that binds the one to the other.
  That each axis is one bit is Indictment I's premise, carried here. A reading sends a state
  to what it registers; a thesis is a yes-or-no claim on a state; a reading holds a thesis
  when the thesis cannot differ between two states the reading registers alike. A judge is
  any map from states to verdicts. A reading is read from another when some map takes what
  the other registers to what it registers; it is below the other when it is read from the
  other and the other is not read from it. Reading the reason of the Munqidh as the whole, a
  judge behind reason as a further judge, his king as a reading other than hearing and sight
  that knows by their reports, and the hearing, sight and heart the Book gives as three axes
  of shape only, is the paper's identification; that the state is three, with no fourth axis,
  is this paper's own premise, which the paper supports by the wall in the kernel of the
  author's Epistemic Completion paper, cited and not compiled here; every law below is a
  theorem about the model, and Laws 10 and 11 hold at any count of axes.

  Carried, restated so the file compiles alone: from Reason Is the Gift, Laws 1, 4 and 17
  (deeper_adds_nothing, three_holds_every_thesis, recovery_needs_the_whole); from
  Indictment I, the fourth axis and no_beyond_whole4, and keepAxes with
  fewer_than_all_axes_leave_a_twin; and from the kernel of the author's Epistemic Completion
  paper, Trisductive_Completion_Seal_CC.lean (git blob 8ed6dcd31c27f7624f206fba07acf5b8b1bee75c,
  sha256 aade6b907371afce6f749a64e03abf53d1cabb89212c18f9e045a18dcee48c27), namespace
  Furqan.Armed: SelfGrounding, denial_reenacts_root and external_proof_adds_nothing,
  verbatim, which need no import.
-/
set_option autoImplicit false
namespace GhazaliCertainty

abbrev State := Bool × Bool × Bool

/-- A reading holds a thesis: equal registration forces an equal verdict. -/
def Holds {α : Type} (r : State → α) (P : State → Bool) : Prop :=
  ∀ s t : State, r s = r t → P s = P t

/-- The whole: reason, on three axes. -/
def three : State → State := fun s => s
/-- The pair, the binder dropped. -/
def two : State → Bool × Bool := fun s => (s.1, s.2.1)
/-- One axis read alone. -/
def one : State → Bool := fun s => s.1

def imprint    : State → Bool := fun s => s.1
def impression : State → Bool := fun s => s.2.1
def kinetics   : State → Bool := fun s => s.2.2

/-- A reading is read from another: some map takes what the other registers to what it
    registers. -/
def ReadFrom {σ α β : Type} (r' : σ → α) (r : σ → β) : Prop :=
  ∃ f : β → α, ∀ s, r' s = f (r s)

/-- A reading is below another: it is read from the other, and the other is not read from it. -/
def Below {σ α β : Type} (r' : σ → α) (r : σ → β) : Prop :=
  ReadFrom r' r ∧ ¬ ReadFrom r r'

/-! ## I · Carried from Reason Is the Gift -/

/-- Reason Is the Gift's Law 1. A reading read through a further map holds nothing the first did not. -/
theorem deeper_adds_nothing {α β : Type} (r : State → α) (g : α → β) (P : State → Bool)
    (h : Holds (fun s => g (r s)) P) : Holds r P :=
  fun s t e => h s t (congrArg g e)

/-- Reason Is the Gift's Law 4. The whole holds every thesis. -/
theorem three_holds_every_thesis (P : State → Bool) : Holds three P :=
  fun _ _ e => congrArg P e

/-- Reason Is the Gift's Law 17. A reading the state can be recovered from tells every two states apart. -/
theorem recovery_needs_the_whole {α : Type} (r : State → α)
    (h : ∃ g : α → State, ∀ s, g (r s) = s) : ∀ s t, r s = r t → s = t :=
  match h with
  | ⟨g, hg⟩ => fun s t e => (hg s).symm.trans ((congrArg g e).trans (hg t))

/-! ## II · The judge behind reason -/

/-- Law 1. Every judge reads through the whole: whatever it rules, the whole already settles. -/
theorem every_judge_reads_through_the_whole {α : Type} (J : State → α) :
    ∀ s t : State, three s = three t → J s = J t :=
  fun _ _ e => congrArg J e

/-- Law 2. No judge overturns the whole: none, whatever its verdicts, rules two ways on what
    the whole reads as one. -/
theorem no_judge_overturns_the_whole {α : Type} :
    ¬ ∃ (J : State → α) (s t : State), three s = three t ∧ J s ≠ J t :=
  fun ⟨J, _, _, e, hne⟩ => hne (congrArg J e)

/-- Law 3. Below the whole his step works. A judge overturns the one axis, and the pair; every
    reading that reads two distinct states as one fails to hold some yes-or-no thesis, and is
    below the whole: read from it, and the whole not read from it; and so the one axis, the
    pair and each axis alone are below the whole. -/
theorem a_judge_overturns_what_is_below :
    (∃ (J : State → Bool) (s t : State), one s = one t ∧ J s ≠ J t) ∧
    (∃ (J : State → Bool) (s t : State), two s = two t ∧ J s ≠ J t) ∧
    (∀ {α : Type} (r : State → α) (s t : State), r s = r t → s ≠ t →
        ∃ J : State → Bool, ¬ Holds r J) ∧
    (∀ {α : Type} (r : State → α) (s t : State), r s = r t → s ≠ t → Below r three) ∧
    (Below one three ∧ Below two three ∧ Below imprint three ∧ Below impression three ∧
     Below kinetics three) := by
  have h4 : ∀ {α : Type} (r : State → α) (s t : State), r s = r t → s ≠ t → Below r three :=
    fun r s t e hne => ⟨⟨r, fun _ => rfl⟩,
      fun ⟨g, hg⟩ => hne ((hg s).trans ((congrArg g e).trans (hg t).symm))⟩
  exact ⟨⟨impression, (false, false, false), (false, true, false), rfl, fun h => by cases h⟩,
   ⟨kinetics, (false, false, false), (false, false, true), rfl, fun h => by cases h⟩,
   fun _ s t e hne => ⟨fun x => decide (x = s),
     fun h => hne (of_decide_eq_true ((h s t e).symm.trans (decide_eq_true rfl))).symm⟩,
   h4,
   ⟨h4 one (false, false, false) (false, true, false) rfl (fun h => by cases h),
    h4 two (false, false, false) (false, false, true) rfl (fun h => by cases h),
    h4 imprint (false, false, false) (false, true, false) rfl (fun h => by cases h),
    h4 impression (false, false, false) (true, false, false) rfl (fun h => by cases h),
    h4 kinetics (false, false, false) (true, false, false) rfl (fun h => by cases h)⟩⟩

/-- Law 4. No reading is above the whole. A reading the whole is read from tells apart exactly
    what the whole tells apart: Reason Is the Gift's Law 17, stated together with congruence,
    that one state is read alike. And a reading that reads no two distinct states as one holds
    every thesis, as the whole does. (That every reading is read from the whole is Law 10.) -/
theorem above_the_whole_is_the_whole :
    (∀ {α : Type} (r : State → α), ¬ Below three r) ∧
    (∀ {α : Type} (r : State → α), ReadFrom three r → ∀ s t, r s = r t ↔ s = t) ∧
    (∀ {α : Type} (r : State → α), (∀ s t, r s = r t → s = t) → ∀ P, Holds r P) :=
  ⟨fun r ⟨_, hn⟩ => hn ⟨r, fun _ => rfl⟩,
   fun r ⟨g, hg⟩ s t =>
     ⟨fun e => (hg s).trans ((congrArg g e).trans (hg t).symm), fun e => congrArg r e⟩,
   fun _ hinj P s t e => congrArg P (hinj s t e)⟩

/-! ## III · A stage beyond: a fourth axis -/

/-- Four axes: the three, and one more. -/
abbrev State4 := State × Bool

/-- The whole of four. -/
abbrev whole4 : State4 → State4 := fun p => p

/-- A beyond of a reading: a verdict that differs on two states the reading reads alike. -/
def Beyond4 (R : State4 → State4) (u : State4 → Bool) : Prop :=
  ∃ p₁ p₂ : State4, R p₁ = R p₂ ∧ u p₁ ≠ u p₂

/-- Law 5. If the stage beyond is a fourth axis, the three were a part of four: reading the
    three alone leaves a twin, two states of four read as one; a judge on the fourth axis
    overturns the three; the three, and the fourth axis alone, are each below the whole of
    four; and the whole of four, the reading that adds the axis and merges no two states,
    reads no two distinct states of four as one. -/
theorem the_three_of_four_leave_a_twin :
    (∃ p q : State4, p.1 = q.1 ∧ p ≠ q) ∧
    (∃ (J : State4 → Bool) (p q : State4), p.1 = q.1 ∧ J p ≠ J q) ∧
    Below (fun p : State4 => p.1) whole4 ∧ Below (fun p : State4 => p.2) whole4 ∧
    (∀ p q : State4, whole4 p = whole4 q → p = q) :=
  ⟨⟨((false, false, false), false), ((false, false, false), true), rfl, fun h => by cases h⟩,
   ⟨fun p => p.2, ((false, false, false), false), ((false, false, false), true), rfl,
    fun h => by cases h⟩,
   ⟨⟨fun p => p.1, fun _ => rfl⟩, fun ⟨g, hg⟩ => absurd
      ((hg ((false, false, false), false)).trans (hg ((false, false, false), true)).symm)
      (fun h => by cases h)⟩,
   ⟨⟨fun p => p.2, fun _ => rfl⟩, fun ⟨g, hg⟩ => absurd
      ((hg ((false, false, false), false)).trans (hg ((true, false, false), false)).symm)
      (fun h => by cases h)⟩,
   fun _ _ h => h⟩

/-- Law 6 (Indictment I's no_beyond_whole4). And the whole of four has no beyond either. -/
theorem no_beyond_whole4 (u : State4 → Bool) : ¬ Beyond4 whole4 u := by
  rintro ⟨p₁, p₂, h, hu⟩
  have h' : p₁ = p₂ := h
  exact hu (by rw [h'])

/-! ## IV · The knower: three, and no king -/

/-- Law 7. No faculty is king. None of the three is read from the other two, and none from any
    one other. The whole is read from no two of the three; so a reading read from two of them,
    one that knows by their reports, is below the whole. -/
theorem no_faculty_is_king :
    ((∀ f : Bool → Bool → Bool, ∃ s : State, s.2.2 ≠ f s.1 s.2.1) ∧
     (∀ f : Bool → Bool → Bool, ∃ s : State, s.1 ≠ f s.2.1 s.2.2) ∧
     (∀ f : Bool → Bool → Bool, ∃ s : State, s.2.1 ≠ f s.1 s.2.2)) ∧
    (¬ ReadFrom imprint impression ∧ ¬ ReadFrom imprint kinetics ∧
     ¬ ReadFrom impression imprint ∧ ¬ ReadFrom impression kinetics ∧
     ¬ ReadFrom kinetics imprint ∧ ¬ ReadFrom kinetics impression) ∧
    (¬ ReadFrom three two ∧ ¬ ReadFrom three (fun s : State => (s.1, s.2.2)) ∧
     ¬ ReadFrom three (fun s : State => (s.2.1, s.2.2))) ∧
    ((∀ {α : Type} (K : State → α), ReadFrom K two → Below K three) ∧
     (∀ {α : Type} (K : State → α), ReadFrom K (fun s : State => (s.1, s.2.2)) → Below K three) ∧
     (∀ {α : Type} (K : State → α), ReadFrom K (fun s : State => (s.2.1, s.2.2)) →
        Below K three)) :=
  ⟨⟨fun f => ⟨(false, false, !f false false), by cases f false false <;> decide⟩,
    fun f => ⟨(!f false false, false, false), by cases f false false <;> decide⟩,
    fun f => ⟨(false, !f false false, false), by cases f false false <;> decide⟩⟩,
   ⟨fun ⟨_, h⟩ => (nomatch (h (false, false, false)).trans (h (true, false, false)).symm),
    fun ⟨_, h⟩ => (nomatch (h (false, false, false)).trans (h (true, false, false)).symm),
    fun ⟨_, h⟩ => (nomatch (h (false, false, false)).trans (h (false, true, false)).symm),
    fun ⟨_, h⟩ => (nomatch (h (false, false, false)).trans (h (false, true, false)).symm),
    fun ⟨_, h⟩ => (nomatch (h (false, false, false)).trans (h (false, false, true)).symm),
    fun ⟨_, h⟩ => (nomatch (h (false, false, false)).trans (h (false, false, true)).symm)⟩,
   ⟨fun ⟨_, h⟩ => absurd ((h (false, false, false)).trans (h (false, false, true)).symm)
      (fun e => by cases e),
    fun ⟨_, h⟩ => absurd ((h (false, false, false)).trans (h (false, true, false)).symm)
      (fun e => by cases e),
    fun ⟨_, h⟩ => absurd ((h (false, false, false)).trans (h (true, false, false)).symm)
      (fun e => by cases e)⟩,
   ⟨fun K ⟨_, hf⟩ => a_judge_overturns_what_is_below.2.2.2.1 K (false, false, false)
      (false, false, true) ((hf (false, false, false)).trans (hf (false, false, true)).symm)
      (fun e => by cases e),
    fun K ⟨_, hf⟩ => a_judge_overturns_what_is_below.2.2.2.1 K (false, false, false)
      (false, true, false) ((hf (false, false, false)).trans (hf (false, true, false)).symm)
      (fun e => by cases e),
    fun K ⟨_, hf⟩ => a_judge_overturns_what_is_below.2.2.2.1 K (false, false, false)
      (true, false, false) ((hf (false, false, false)).trans (hf (true, false, false)).symm)
      (fun e => by cases e)⟩⟩

/-- Law 8. Each answers for itself: the other two never hold the third's thesis. -/
theorem each_answers_for_itself :
    ¬ Holds (fun s : State => (s.2.1, s.2.2)) imprint ∧
    ¬ Holds (fun s : State => (s.1, s.2.2)) impression ∧
    ¬ Holds two kinetics :=
  ⟨(fun h => nomatch h (false, false, false) (true, false, false) rfl),
   (fun h => nomatch h (false, false, false) (false, true, false) rfl),
   (fun h => nomatch h (false, false, false) (false, false, true) rfl)⟩

/-- Law 9. One kept and two closed: whichever axis is kept alone, it holds neither of the
    other two theses. -/
theorem one_kept_loses_two :
    (¬ Holds (fun s : State => s.1) impression ∧ ¬ Holds (fun s : State => s.1) kinetics) ∧
    (¬ Holds (fun s : State => s.2.1) imprint ∧ ¬ Holds (fun s : State => s.2.1) kinetics) ∧
    (¬ Holds (fun s : State => s.2.2) imprint ∧ ¬ Holds (fun s : State => s.2.2) impression) :=
  ⟨⟨(fun h => nomatch h (false, false, false) (false, true, false) rfl),
    (fun h => nomatch h (false, false, false) (false, false, true) rfl)⟩,
   ⟨(fun h => nomatch h (false, false, false) (true, false, false) rfl),
    (fun h => nomatch h (false, false, false) (false, false, true) rfl)⟩,
   ⟨(fun h => nomatch h (false, false, false) (true, false, false) rfl),
    (fun h => nomatch h (false, false, false) (false, true, false) rfl)⟩⟩

/-! ## V · Any count -/

/-- Law 10. The whole at every count. On a state of any type, of three axes, of four, of any
    number or of none counted, the reading that registers the state itself holds every thesis,
    every reading is read from it, no reading is above it, no judge overturns it, and every
    reading that reads two distinct states as one is below it. -/
theorem the_whole_at_every_count {σ : Type} :
    (∀ (P : σ → Bool) (s t : σ), (fun x : σ => x) s = (fun x : σ => x) t → P s = P t) ∧
    (∀ {α : Type} (r : σ → α), ReadFrom r (fun x : σ => x)) ∧
    (∀ {α : Type} (r : σ → α), ¬ Below (fun x : σ => x) r) ∧
    (∀ {α : Type},
      ¬ ∃ (J : σ → α) (s t : σ), (fun x : σ => x) s = (fun x : σ => x) t ∧ J s ≠ J t) ∧
    (∀ {α : Type} (r : σ → α) (s t : σ), r s = r t → s ≠ t → Below r (fun x : σ => x)) :=
  ⟨fun P _ _ e => congrArg P e, fun r => ⟨r, fun _ => rfl⟩,
   fun r ⟨_, hn⟩ => hn ⟨r, fun _ => rfl⟩, fun ⟨J, _, _, e, hne⟩ => hne (congrArg J e),
   fun r s t e hne => ⟨⟨r, fun _ => rfl⟩,
     fun ⟨f, hf⟩ => hne ((hf s).trans ((congrArg f e).trans (hf t).symm))⟩⟩

/-- A reading of a state of `n` axes that keeps the axes `keep` marks and ties the rest down
    (Indictment I's). -/
def keepAxes {n : Nat} (keep : Fin n → Bool) (s : Fin n → Bool) : Fin n → Bool :=
  fun i => keep i && s i

/-- Law 11 (Indictment I's fewer_than_all_axes_leave_a_twin). For any count of axes, a reading
    that keeps some axes and ties the rest down (keepAxes), and drops one axis, leaves a twin,
    and the dropped axis tells the twins apart. It speaks of readings of that form only. -/
theorem fewer_than_all_axes_leave_a_twin {n : Nat} (keep : Fin n → Bool) (j : Fin n)
    (hj : keep j = false) :
    ∃ a b : Fin n → Bool, (∀ i, keepAxes keep a i = keepAxes keep b i) ∧ a j ≠ b j := by
  refine ⟨fun _ => false, fun i => decide (i = j), ?_, ?_⟩
  · intro i
    show (keep i && false) = (keep i && decide (i = j))
    by_cases h : i = j
    · rw [h, hj]
      rfl
    · rw [decide_eq_false h]
  · show false ≠ decide (j = j)
    rw [decide_eq_true rfl]
    exact Bool.noConfusion

/-! ## VI · The whole, kept -/

/-- Law 12. Certainty, located: Laws 1 to 11 in one statement. Its first four parts and its
    seventh to ninth are read with reason as the whole of the state, on the premise that the
    state is three; its fifth and sixth parts are the case off that premise, where the three
    are a part of four; its tenth and eleventh hold at any count. Every judge reads through
    the whole and none overturns it; below the whole a judge overturns the one axis and the
    pair, every reading that reads two distinct states as one fails a thesis and is below the
    whole, and so are the one axis, the pair and each axis; no reading is above the whole, a
    reading the whole is read from tells apart exactly what it tells apart, and a reading that
    merges no two states holds every thesis; a fourth axis leaves the three a twin, a judge on
    the fourth axis overturns the three, the three and the fourth alone are below the whole of
    four, the whole of four merges no two states, and it has no beyond; no axis is read from the other two or from any
    one, the whole is read from no two, and a reading read from two is below the whole; the
    other two never hold the third's thesis; whichever is kept alone holds neither of the
    others; at any count the whole holds every thesis, every reading is read from it, none is
    above it, no judge overturns it, and a reading that merges two states is below it; and at any count a reading of keepAxes form that drops
    an axis leaves a twin. -/
theorem there_is_no_judge_behind_reason :
    (∀ {α : Type} (J : State → α) (s t : State), three s = three t → J s = J t) ∧
    (∀ {α : Type}, ¬ ∃ (J : State → α) (s t : State), three s = three t ∧ J s ≠ J t) ∧
    ((∃ (J : State → Bool) (s t : State), one s = one t ∧ J s ≠ J t) ∧
     (∃ (J : State → Bool) (s t : State), two s = two t ∧ J s ≠ J t) ∧
     (∀ {α : Type} (r : State → α) (s t : State), r s = r t → s ≠ t →
        ∃ J : State → Bool, ¬ Holds r J) ∧
     (∀ {α : Type} (r : State → α) (s t : State), r s = r t → s ≠ t → Below r three) ∧
     (Below one three ∧ Below two three ∧ Below imprint three ∧ Below impression three ∧
      Below kinetics three)) ∧
    ((∀ {α : Type} (r : State → α), ¬ Below three r) ∧
     (∀ {α : Type} (r : State → α), ReadFrom three r → ∀ s t, r s = r t ↔ s = t) ∧
     (∀ {α : Type} (r : State → α), (∀ s t, r s = r t → s = t) → ∀ P, Holds r P)) ∧
    ((∃ p q : State4, p.1 = q.1 ∧ p ≠ q) ∧
     (∃ (J : State4 → Bool) (p q : State4), p.1 = q.1 ∧ J p ≠ J q) ∧
     Below (fun p : State4 => p.1) whole4 ∧ Below (fun p : State4 => p.2) whole4 ∧
     (∀ p q : State4, whole4 p = whole4 q → p = q)) ∧
    (∀ u : State4 → Bool, ¬ Beyond4 whole4 u) ∧
    (((∀ f : Bool → Bool → Bool, ∃ s : State, s.2.2 ≠ f s.1 s.2.1) ∧
      (∀ f : Bool → Bool → Bool, ∃ s : State, s.1 ≠ f s.2.1 s.2.2) ∧
      (∀ f : Bool → Bool → Bool, ∃ s : State, s.2.1 ≠ f s.1 s.2.2)) ∧
     (¬ ReadFrom imprint impression ∧ ¬ ReadFrom imprint kinetics ∧
      ¬ ReadFrom impression imprint ∧ ¬ ReadFrom impression kinetics ∧
      ¬ ReadFrom kinetics imprint ∧ ¬ ReadFrom kinetics impression) ∧
     (¬ ReadFrom three two ∧ ¬ ReadFrom three (fun s : State => (s.1, s.2.2)) ∧
      ¬ ReadFrom three (fun s : State => (s.2.1, s.2.2))) ∧
     ((∀ {α : Type} (K : State → α), ReadFrom K two → Below K three) ∧
      (∀ {α : Type} (K : State → α), ReadFrom K (fun s : State => (s.1, s.2.2)) → Below K three) ∧
      (∀ {α : Type} (K : State → α), ReadFrom K (fun s : State => (s.2.1, s.2.2)) →
         Below K three))) ∧
    (¬ Holds (fun s : State => (s.2.1, s.2.2)) imprint ∧
     ¬ Holds (fun s : State => (s.1, s.2.2)) impression ∧
     ¬ Holds two kinetics) ∧
    ((¬ Holds (fun s : State => s.1) impression ∧ ¬ Holds (fun s : State => s.1) kinetics) ∧
     (¬ Holds (fun s : State => s.2.1) imprint ∧ ¬ Holds (fun s : State => s.2.1) kinetics) ∧
     (¬ Holds (fun s : State => s.2.2) imprint ∧ ¬ Holds (fun s : State => s.2.2) impression)) ∧
    (∀ {σ : Type},
      (∀ (P : σ → Bool) (s t : σ), (fun x : σ => x) s = (fun x : σ => x) t → P s = P t) ∧
      (∀ {α : Type} (r : σ → α), ReadFrom r (fun x : σ => x)) ∧
      (∀ {α : Type} (r : σ → α), ¬ Below (fun x : σ => x) r) ∧
      (∀ {α : Type},
        ¬ ∃ (J : σ → α) (s t : σ), (fun x : σ => x) s = (fun x : σ => x) t ∧ J s ≠ J t) ∧
      (∀ {α : Type} (r : σ → α) (s t : σ), r s = r t → s ≠ t →
        Below r (fun x : σ => x))) ∧
    (∀ {n : Nat} (keep : Fin n → Bool) (j : Fin n), keep j = false →
      ∃ a b : Fin n → Bool, (∀ i, keepAxes keep a i = keepAxes keep b i) ∧ a j ≠ b j) :=
  ⟨fun J => every_judge_reads_through_the_whole J, no_judge_overturns_the_whole,
   a_judge_overturns_what_is_below, above_the_whole_is_the_whole,
   the_three_of_four_leave_a_twin, no_beyond_whole4, no_faculty_is_king,
   each_answers_for_itself, one_kept_loses_two, the_whole_at_every_count,
   fun keep j hj => fewer_than_all_axes_leave_a_twin keep j hj⟩

/-! ## VII · Carried from the Epistemic Completion kernel: the root is an act -/

namespace Armed

/-- A self-grounding root: acts occur, and every act instances the root. -/
structure SelfGrounding (R : Prop) where
  Act       : Type
  anAct     : Act
  instances : Act → R

/-- A denial of the root is an act, and re-enacts it. -/
theorem denial_reenacts_root {R : Prop} (G : SelfGrounding R) (denial : G.Act) : R :=
  G.instances denial

/-- An external proof of a self-grounding root adds nothing to it. -/
theorem external_proof_adds_nothing {R : Prop} (G : SelfGrounding R) (Q : Prop) : (Q → R) ↔ R :=
  ⟨fun _ => G.instances G.anAct, fun r _ => r⟩

end Armed

end GhazaliCertainty

#print axioms GhazaliCertainty.deeper_adds_nothing
#print axioms GhazaliCertainty.three_holds_every_thesis
#print axioms GhazaliCertainty.recovery_needs_the_whole
#print axioms GhazaliCertainty.every_judge_reads_through_the_whole
#print axioms GhazaliCertainty.no_judge_overturns_the_whole
#print axioms GhazaliCertainty.a_judge_overturns_what_is_below
#print axioms GhazaliCertainty.above_the_whole_is_the_whole
#print axioms GhazaliCertainty.the_three_of_four_leave_a_twin
#print axioms GhazaliCertainty.no_beyond_whole4
#print axioms GhazaliCertainty.no_faculty_is_king
#print axioms GhazaliCertainty.each_answers_for_itself
#print axioms GhazaliCertainty.one_kept_loses_two
#print axioms GhazaliCertainty.the_whole_at_every_count
#print axioms GhazaliCertainty.fewer_than_all_axes_leave_a_twin
#print axioms GhazaliCertainty.there_is_no_judge_behind_reason
#print axioms GhazaliCertainty.Armed.SelfGrounding
#print axioms GhazaliCertainty.Armed.denial_reenacts_root
#print axioms GhazaliCertainty.Armed.external_proof_adds_nothing
