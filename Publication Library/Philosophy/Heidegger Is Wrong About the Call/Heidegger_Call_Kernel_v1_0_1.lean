/-
  Heidegger_Call_Kernel.lean
  The kernel of "Heidegger Is Wrong About the Call. The Call Has a Caller."
  Core Lean 4.19.0. No import, no axiom, no proof left open.

  The state and its three axes are carried from Reason Is the Gift: the imprint (L1), what
  stands and is carried; the impression (L2), what the real makes on the one who knows; the
  kinetics (L3), the act that binds the one to the other. That each axis is one bit is
  Indictment I's premise, carried here; its second premise, that every state exists, is a
  condition on a fold in its kernel, and this kernel has no fold.
  A reading sends a state to what it registers; a thesis is a yes-or-no claim on a state; a
  reading holds a thesis when the thesis cannot differ between two states the reading
  registers alike. A reading is constant when it registers every state alike. A reading is
  read from another when some map takes what the other registers to what it registers.

  The called, "mich" (Sein und Zeit, p. 275), is read as a reading `me`; the call as a
  reading `c`; "aus mir" as `c` read from the reading "mir" names, which p. 278 fixes as the
  being I myself am; "über mich" as `c` holding a thesis that `me` does not hold. The being
  I myself am is read as a reading that registers two distinct states alike, and so does
  not hold every thesis (Law 17): its "Unbestimmtheit seines Wann" (p. 258) and its "von
  Grund auf nie mächtig" (p. 284) are read so. On the model it is `two`, the pair of Reason
  Is the Gift, the imprint and the impression without the kinetics; its everyday self is
  `one`, the imprint alone. The called of the finding, "eben dieses Dasein" (p. 277), is
  read as the being I am, with the condition p. 287 states before its "Dann", that the
  call is directed solely at this being. Its rival, the called as the falling
  they-self (p. 287), is his split (p. 277), the caller Dasein anxious in its thrownness
  over the called fallen into the they, read as `two` over `one` (Law 8). A call over the
  being I am exists (Law 15). The call that says "Streng genommen – nichts" (p. 273) is
  read in two senses: as a constant reading (Law 1), or as a reading read from the called
  (Law 2). The caller "‹weltlich› durch nichts bestimmbar", "das nackte ‹Daß› im Nichts der Welt"
  (pp. 276–277) is read in two senses: as a constant reading (Laws 10, 11), or as a reading
  that is not constant, his own answer, the being I am (Laws 2, 12). The power his page
  sets aside (pp. 275, 278) is read as a caller not read from the being I am (Law 12).
  Caller and called "zumal" (p. 275) is read as the echo, one reading set beside itself
  (Law 5). A debt is the joint reading of debtor and creditor, and the creditor's claim a
  thesis the creditor holds (Laws 6, 13, 18). "Grundsein einer Nichtigkeit" (p. 283) is read
  by his definition of p. 284: the ground is the being I am, and its nullity is that it
  does not hold every thesis; the reading of the nullity as a ground that registers every
  state alike, which p. 284 refuses, is the one Law 7 bears on. Death certain with its
  hour unknown (p. 258) is a thesis true at every state beside a thesis the called does
  not hold (Law 14). To hold a thesis is to decide it, not to make it true. The model has
  no term for Allah ﷻ, and names no caller. Those readings are the paper's identifications; every law
  below is a theorem about the model. Laws 1, 2, 3, 4, 5, 7, 9, 13 and 17 restate laws of
  the author's three kernels on Hegel, named in the paper.
-/
set_option autoImplicit false
namespace HeideggerCall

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

/-- The readings of Reason Is the Gift, carried: the whole, the imprint alone, none. -/
def three : State → State := fun s => s
def one : State → Bool := fun s => s.1
def none : State → Unit := fun _ => ()

/-- Carried from Reason Is the Gift, its pair: the imprint and the impression without the
    kinetics. Read here as the being I myself am, a reading that does not hold every
    thesis. -/
def two : State → Bool × Bool := fun s => (s.1, s.2.1)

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

/-! ## II · The call and the called -/

/-- Law 1. A call that is the same for every state holds only the theses that say the same of
    every state. -/
theorem a_call_that_says_nothing_tells_nothing {α : Type} (c : State → α) (hc : Constant c)
    (P : State → Bool) : Holds c P ↔ ∀ s t : State, P s = P t :=
  ⟨fun h s t => h s t (hc s t), fun h s t _ => h s t⟩

/-- Law 2. A call read from the called holds no thesis the called does not hold. -/
theorem a_call_from_me_holds_nothing_over_me {α β : Type} (c : State → α) (me : State → β)
    (h : ReadFrom c me) (P : State → Bool) (hP : Holds c P) : Holds me P := by
  obtain ⟨g, hg⟩ := h
  intro s t e
  exact hP s t (by rw [hg s, hg t, e])

/-- Law 3. From me and yet over me cannot both hold. -/
theorem from_me_and_over_me_cannot_both_hold {α β : Type} (c : State → α) (me : State → β) :
    ReadFrom c me → ¬ ∃ P : State → Bool, Holds c P ∧ ¬ Holds me P :=
  fun h ⟨P, hc, hm⟩ => hm (a_call_from_me_holds_nothing_over_me c me h P hc)

/-- Law 4. A call over me is not from me: if it holds a thesis the called does not, it is not
    read from the called. -/
theorem a_call_over_me_comes_from_another {α β : Type} (c : State → α) (me : State → β) :
    (∃ P : State → Bool, Holds c P ∧ ¬ Holds me P) → ¬ ReadFrom c me :=
  fun hx h => from_me_and_over_me_cannot_both_hold c me h hx

/-- Law 5. The caller and the called as one reading: the echo adds nothing. -/
theorem caller_and_called_one_adds_nothing {α : Type} (r : State → α) (P : State → Bool) :
    Holds (fun s => (r s, r s)) P ↔ Holds r P :=
  ⟨fun h s t e => h s t (congrArg (fun x => (x, x)) e),
   fun h s t e => h s t (congrArg Prod.fst e)⟩

/-- Law 6. A debt owed to a creditor who registers every state alike holds exactly what the
    debtor holds alone. -/
theorem a_debt_owed_to_no_one {α β : Type} (me : State → α) (cr : State → β) (hc : Constant cr)
    (P : State → Bool) : Holds (fun s => (me s, cr s)) P ↔ Holds me P :=
  ⟨fun h s t e => h s t ((congrArg (fun x => (x, cr s)) e).trans
      (congrArg (fun y => (me t, y)) (hc s t))),
   fun h s t e => h s t (congrArg Prod.fst e)⟩

/-- Law 7. Whatever is read from a reading that registers every state alike registers every
    state alike. -/
theorem grounded_on_a_nullity {α β : Type} (r : State → α) (n : State → β) (hn : Constant n)
    (h : ReadFrom r n) : Constant r := by
  obtain ⟨g, hg⟩ := h
  intro s t
  rw [hg s, hg t, hn s t]

/-- Law 8. A call over the everyday self exists: the imprint and the impression hold a thesis
    the imprint alone does not, so they are not read from the imprint. Its first part is
    Gift Law 6, its thesis left open. -/
theorem a_call_over_the_everyday_self_exists :
    (∃ P : State → Bool, Holds two P ∧ ¬ Holds one P) ∧ ¬ ReadFrom two one :=
  have hx : ∃ P : State → Bool, Holds two P ∧ ¬ Holds one P :=
    ⟨fun s => s.2.1, fun _ _ e => congrArg Prod.snd e,
     fun h => absurd (h (true, false, false) (true, true, false) rfl) (by decide)⟩
  ⟨hx, a_call_over_me_comes_from_another two one hx⟩

/-! ## III · The caller -/

/-- Law 9. A call that is the same for every state is read from any reading at all: it names
    no caller. -/
theorem a_call_that_says_nothing_is_read_from_anyone {α β : Type} (c : State → α)
    (u : State → β) (hc : Constant c) : ReadFrom c u :=
  ⟨fun _ => c (false, false, false), fun s => hc s (false, false, false)⟩

/-- Law 10. A call read from a caller that registers every state alike holds nothing over
    anyone: whatever thesis it holds, every reading holds. -/
theorem a_call_from_the_nothing_holds_nothing_over_anyone {α β γ : Type} (c : State → α)
    (n : State → β) (me : State → γ) (hn : Constant n) (h : ReadFrom c n)
    (P : State → Bool) (hP : Holds c P) : Holds me P :=
  fun s t _ =>
    (a_call_that_says_nothing_tells_nothing c (grounded_on_a_nullity c n hn h) P).1 hP s t

/-- Law 11. A call that tells two states apart is not read from a reading that registers every
    state alike. -/
theorem a_call_that_singles_out_is_not_from_the_nothing {α β : Type} (c : State → α)
    (n : State → β) (hc : ∃ s t : State, c s ≠ c t) (hn : Constant n) : ¬ ReadFrom c n :=
  fun h => match hc with
    | ⟨s, t, hst⟩ => hst (grounded_on_a_nullity c n hn h s t)

/-- Law 12. Whatever a call holds over the called, its caller holds; that caller is not a
    reading that registers every state alike, and it is not read from the called. -/
theorem the_caller_holds_what_the_call_holds_over_me {α β γ : Type} (c : State → α)
    (u : State → β) (me : State → γ) (h : ReadFrom c u) (P : State → Bool)
    (hP : Holds c P) (hm : ¬ Holds me P) : Holds u P ∧ ¬ Constant u ∧ ¬ ReadFrom u me :=
  ⟨a_call_from_me_holds_nothing_over_me c u h P hP,
   fun hu => hm (a_call_from_the_nothing_holds_nothing_over_anyone c u me hu h P hP),
   fun hum => hm (a_call_from_me_holds_nothing_over_me u me hum P
     (a_call_from_me_holds_nothing_over_me c u h P hP))⟩

/-! ## IV · The debt and the end -/

/-- Law 13. A debt owed to a creditor who tells apart two states the debtor registers alike
    holds the creditor's claim, which the debtor alone does not hold. -/
theorem a_debt_owed_to_another_holds_more {α : Type} (me : State → α) (cr : State → Bool)
    (s t : State) (hm : me s = me t) (hc : cr s ≠ cr t) :
    Holds (fun x => (me x, cr x)) cr ∧ ¬ Holds me cr :=
  ⟨fun _ _ e => congrArg Prod.snd e, fun h => hc (h s t hm)⟩

/-- Law 14. Certain, and unknown when: a thesis true at every state is held by every reading,
    the empty one and the called among them; and a thesis the called does not hold is held by
    the whole and by no reading read from the called. -/
theorem certain_that_unknown_when {β : Type} (me : State → β) (P Q : State → Bool)
    (hP : ∀ s : State, P s = true) :
    (∀ (α : Type) (r : State → α), Holds r P) ∧
    (¬ Holds me Q → Holds three Q ∧ ∀ (α : Type) (u : State → α), ReadFrom u me → ¬ Holds u Q) :=
  ⟨fun _ _ s t _ => (hP s).trans (hP t).symm,
   fun hQ => ⟨three_holds_every_thesis Q,
     fun _ u h hu => hQ (a_call_from_me_holds_nothing_over_me u me h Q hu)⟩⟩

/-! ## V · The call has a caller -/

/-- Law 15. A call over the being I am exists: over every reading that does not hold some
    thesis, the whole holds a thesis that reading does not, and is not read from it; and the
    imprint and the impression do not hold the kinetics, the second part of Gift Law 5. -/
theorem a_call_over_the_being_i_am_exists :
    (∀ (β : Type) (me : State → β) (Q : State → Bool), ¬ Holds me Q →
      (∃ P : State → Bool, Holds three P ∧ ¬ Holds me P) ∧ ¬ ReadFrom three me) ∧
    ¬ Holds two (fun s => s.2.2) :=
  ⟨fun _ me Q hQ =>
     ⟨⟨Q, three_holds_every_thesis Q, hQ⟩,
      a_call_over_me_comes_from_another three me ⟨Q, three_holds_every_thesis Q, hQ⟩⟩,
   fun h => absurd (h (true, true, false) (true, true, true) rfl) (by decide)⟩

/-- Law 16. The call has a caller. A call that holds over the called a thesis the called does
    not hold is not read from the called; it has a caller that holds that thesis, is not a
    reading that registers every state alike, and is not read from the called, the proof
    giving the whole; and every reading it is read from is such a caller. A call read from
    the called holds nothing over it. And over a called that does not hold every thesis, a
    call exists. -/
theorem the_call_has_a_caller {α β : Type} (c : State → α) (me : State → β) :
    (∀ P : State → Bool, Holds c P → ¬ Holds me P →
      ¬ ReadFrom c me ∧
      (∃ (γ : Type) (u : State → γ),
        ReadFrom c u ∧ Holds u P ∧ ¬ Constant u ∧ ¬ ReadFrom u me) ∧
      ∀ (γ : Type) (u : State → γ), ReadFrom c u →
        Holds u P ∧ ¬ Constant u ∧ ¬ ReadFrom u me) ∧
    (ReadFrom c me → ∀ P : State → Bool, Holds c P → Holds me P) ∧
    ((∃ Q : State → Bool, ¬ Holds me Q) → ∃ P : State → Bool, Holds three P ∧ ¬ Holds me P) :=
  ⟨fun P hP hm =>
     ⟨a_call_over_me_comes_from_another c me ⟨P, hP, hm⟩,
      ⟨State, three, ⟨c, fun _ => rfl⟩,
       the_caller_holds_what_the_call_holds_over_me c three me ⟨c, fun _ => rfl⟩ P hP hm⟩,
      fun _ u h => the_caller_holds_what_the_call_holds_over_me c u me h P hP hm⟩,
   fun h P hP => a_call_from_me_holds_nothing_over_me c me h P hP,
   fun ⟨Q, hQ⟩ => (a_call_over_the_being_i_am_exists.1 β me Q hQ).1⟩

/-! ## VI · A twin, and the creditor's claim -/

/-- Law 17. A reading that registers two distinct states alike loses a thesis: it does not hold
    the thesis that says of a state whether it is the first of the two. Law 14 of the second
    paper on Hegel, restated. -/
theorem a_twin_loses_a_thesis {α : Type} (r : State → α) (s t : State)
    (e : r s = r t) (hne : s ≠ t) : ¬ Holds r (fun x => decide (x = s)) :=
  fun h =>
    have h1 : decide (t = s) = true := (h s t e).symm.trans (decide_eq_true rfl)
    hne (of_decide_eq_true h1).symm

/-- Law 18. A debt holds every claim its creditor holds that tells apart two states the debtor
    registers alike, and the debtor alone does not hold that claim: Law 13 for a creditor of
    any kind. -/
theorem a_debt_holds_the_creditors_claim {α β : Type} (me : State → α) (cr : State → β)
    (Q : State → Bool) (hQ : Holds cr Q) (s t : State) (hm : me s = me t) (hq : Q s ≠ Q t) :
    Holds (fun x => (me x, cr x)) Q ∧ ¬ Holds me Q :=
  ⟨fun a b e => hQ a b (congrArg Prod.snd e), fun h => hq (h s t hm)⟩

end HeideggerCall

#print axioms HeideggerCall.deeper_adds_nothing
#print axioms HeideggerCall.three_holds_every_thesis
#print axioms HeideggerCall.monism_cannot_differentiate
#print axioms HeideggerCall.emptiness_holds_only_the_trivial
#print axioms HeideggerCall.it_is_not_nothing
#print axioms HeideggerCall.a_call_that_says_nothing_tells_nothing
#print axioms HeideggerCall.a_call_from_me_holds_nothing_over_me
#print axioms HeideggerCall.from_me_and_over_me_cannot_both_hold
#print axioms HeideggerCall.a_call_over_me_comes_from_another
#print axioms HeideggerCall.caller_and_called_one_adds_nothing
#print axioms HeideggerCall.a_debt_owed_to_no_one
#print axioms HeideggerCall.grounded_on_a_nullity
#print axioms HeideggerCall.a_call_over_the_everyday_self_exists
#print axioms HeideggerCall.a_call_that_says_nothing_is_read_from_anyone
#print axioms HeideggerCall.a_call_from_the_nothing_holds_nothing_over_anyone
#print axioms HeideggerCall.a_call_that_singles_out_is_not_from_the_nothing
#print axioms HeideggerCall.the_caller_holds_what_the_call_holds_over_me
#print axioms HeideggerCall.a_debt_owed_to_another_holds_more
#print axioms HeideggerCall.certain_that_unknown_when
#print axioms HeideggerCall.a_call_over_the_being_i_am_exists
#print axioms HeideggerCall.the_call_has_a_caller
#print axioms HeideggerCall.a_twin_loses_a_thesis
#print axioms HeideggerCall.a_debt_holds_the_creditors_claim
