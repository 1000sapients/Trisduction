/-
  Maimonides_Imagery_Kernel.lean
  The kernel of "Maimonides Is Wrong About the Imagery. The Torah Fenced the Form and
  Kept the Voice."
  Core Lean 4.19.0. No import, no axiom, no proof left open.

  The state and its three axes are carried from Reason Is the Gift, whose state is
  Indictment I's: the imprint (L1), what stands and is carried; the impression (L2), what
  the real makes on the one who knows; the kinetics (L3), the act that binds the one to the
  other. That each axis is one bit is Indictment I's premise, carried here.
  A reading sends a state to what it registers; a thesis is a yes-or-no claim on a state;
  a reading holds a thesis when the thesis cannot differ between two states the reading
  registers alike. A reading is read from another when some map takes what the other
  registers to what it registers. One reading is greater than another when it holds every
  thesis the other holds and at least one thesis more.

  The model has no term for Allah ﷻ, and none for a speaker, a hearer, a mountain or a
  fire. Three theses are read off the three axes: the form, a likeness with its figure and
  its place, off the imprint; the address, a speaking to a hearer, a name called, a speaking
  heard as speech, off the impression; the act off the kinetics. The fence of Deut 4:15 and
  4:16 is read as a reading that does not hold the form; the voice heard by Moses (AS), as a
  reading that holds the address and the act and not the form (Law 1); his reading of the bodily words as figures
  of actions, of speech as will or as a work ascribed to its maker, as the reading that keeps the act alone
  (Laws 3 to 6); the many and the one at Sinai, as two readings that hold the address and
  not the form, the one greater than the other by the act held with the address (Laws 9, 10
  and 16); the made image, which holds the form and not the address, as the imprint read
  alone (Law 15). Those readings are the paper's identifications; every law below is a
  theorem about the model.
-/
set_option autoImplicit false
namespace MaimonidesImagery

abbrev State := Bool × Bool × Bool

/-- A reading holds a thesis: equal registration forces an equal verdict. -/
def Holds {α : Type} (r : State → α) (P : State → Bool) : Prop :=
  ∀ s t : State, r s = r t → P s = P t

/-- `r` is read from `u`: some map takes what `u` registers to what `r` registers. -/
def ReadFrom {α β : Type} (r : State → α) (u : State → β) : Prop :=
  ∃ g : β → α, ∀ s, r s = g (u s)

/-- `u` is greater than `r`: it holds every thesis `r` holds, and at least one thesis more. -/
def Greater {α β : Type} (u : State → α) (r : State → β) : Prop :=
  (∀ P : State → Bool, Holds r P → Holds u P) ∧ ∃ P : State → Bool, Holds u P ∧ ¬ Holds r P

/-- The readings of Reason Is the Gift: the whole, the imprint alone, none. -/
def three : State → State := fun s => s
def one : State → Bool := fun s => s.1
def none : State → Unit := fun _ => ()

/-- The imprint read alone, as a thesis. -/
def imprint : State → Bool := fun s => s.1

/-- The three theses: the form, the address, the act. -/
def formT : State → Bool := fun s => s.1
def addressT : State → Bool := fun s => s.2.1
def actT : State → Bool := fun s => s.2.2

/-- The voice: the reading that registers the address and the act, and not the form. -/
def voice : State → Bool × Bool := fun s => (s.2.1, s.2.2)
/-- The address alone: the reading that registers the impression and nothing else. -/
def address : State → Bool := fun s => s.2.1
/-- The act alone. -/
def act : State → Bool := fun s => s.2.2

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

/-! ## II · The fence and the voice -/

/-- What is read from a reading holds no thesis that reading does not hold. -/
theorem what_is_read_from_holds_no_more {α β : Type} (r : State → α) (u : State → β)
    (h : ReadFrom r u) (P : State → Bool) (hr : Holds r P) : Holds u P :=
  match h with
  | ⟨g, hg⟩ => fun s t e => hr s t ((hg s).trans ((congrArg g e).trans (hg t).symm))

/-- Law 1. The voice without the form: one reading does not hold the form and holds the
    address and the act. -/
theorem the_voice_without_the_form :
    ¬ Holds voice formT ∧ Holds voice addressT ∧ Holds voice actT :=
  ⟨fun h => absurd (h (true, false, false) (false, false, false) rfl) (by decide),
   fun _ _ e => congrArg Prod.fst e,
   fun _ _ e => congrArg Prod.snd e⟩

/-- Law 2. A fence on the form is not a fence on the voice: that a reading does not hold the
    form never forces it to lose the address. -/
theorem a_fence_on_the_form_is_not_a_fence_on_the_voice :
    ¬ (∀ (α : Type) (r : State → α), ¬ Holds r formT → ¬ Holds r addressT) :=
  fun h => h (Bool × Bool) voice the_voice_without_the_form.1 the_voice_without_the_form.2.1

/-- Law 3. The act alone keeps the act and loses the address; it does not hold the form. -/
theorem the_act_alone_loses_the_address :
    Holds act actT ∧ ¬ Holds act addressT ∧ ¬ Holds act formT :=
  ⟨fun _ _ e => e,
   fun h => absurd (h (false, true, false) (false, false, false) rfl) (by decide),
   fun h => absurd (h (true, false, false) (false, false, false) rfl) (by decide)⟩

/-- Law 4. Whatever is read from the act alone does not hold the address; and a reading that
    holds the address is not read from the act alone. -/
theorem what_is_read_from_the_act_does_not_hear {α : Type} (r : State → α) :
    (ReadFrom r act → ¬ Holds r addressT) ∧ (Holds r addressT → ¬ ReadFrom r act) :=
  ⟨fun hr ha => the_act_alone_loses_the_address.2.1 (what_is_read_from_holds_no_more r act hr addressT ha),
   fun ha hr => the_act_alone_loses_the_address.2.1 (what_is_read_from_holds_no_more r act hr addressT ha)⟩

/-- Law 5. The act is read from the voice, and the voice is not read from the act: the address
    struck is not recovered from what is left. -/
theorem the_voice_is_not_recovered_from_the_act : ReadFrom act voice ∧ ¬ ReadFrom voice act :=
  ⟨⟨Prod.snd, fun _ => rfl⟩,
   (what_is_read_from_the_act_does_not_hear voice).2 the_voice_without_the_form.2.1⟩

/-- Law 6. Whatever is read from the act alone holds no thesis the act does not hold. -/
theorem figures_of_the_act_hold_no_more_than_the_act {α : Type} (r : State → α)
    (h : ReadFrom r act) (P : State → Bool) (hr : Holds r P) : Holds act P :=
  what_is_read_from_holds_no_more r act h P hr

/-! ## III · The measure of the greater -/

/-- Law 7. Each step down drops at least one thesis: the whole is greater than the voice, the
    voice than the act, the act than none. -/
theorem the_steps_down_to_silence :
    Greater three voice ∧ Greater voice act ∧ Greater act none :=
  ⟨⟨fun P hP => what_is_read_from_holds_no_more voice three ⟨voice, fun _ => rfl⟩ P hP,
     formT, three_holds_every_thesis formT, the_voice_without_the_form.1⟩,
   ⟨fun P hP => what_is_read_from_holds_no_more act voice the_voice_is_not_recovered_from_the_act.1 P hP,
     addressT, the_voice_without_the_form.2.1, the_act_alone_loses_the_address.2.1⟩,
   ⟨fun P hP => what_is_read_from_holds_no_more none act ⟨fun _ => (), fun _ => rfl⟩ P hP,
     actT, the_act_alone_loses_the_address.1,
     fun h => absurd (h (false, false, true) (false, false, false) rfl) (by decide)⟩⟩

/-- Law 8. By the relation greater, the voice is greater than the act alone, and the act alone
    is never greater than the voice. -/
theorem the_lesser_by_its_own_measure : Greater voice act ∧ ¬ Greater act voice :=
  ⟨the_steps_down_to_silence.2.1,
   fun h => match h with
     | ⟨_, P, hP, hn⟩ => hn (what_is_read_from_holds_no_more act voice
         the_voice_is_not_recovered_from_the_act.1 P hP)⟩

/-! ## IV · The many and the one -/

/-- Law 9. Rank, not kind: the address alone and the voice both hold the address and neither
    holds the form, and the voice is greater than the address alone. -/
theorem rank_not_kind :
    Holds address addressT ∧ Holds voice addressT ∧
    ¬ Holds address formT ∧ ¬ Holds voice formT ∧ Greater voice address :=
  ⟨fun _ _ e => e, the_voice_without_the_form.2.1,
   fun h => absurd (h (true, false, false) (false, false, false) rfl) (by decide),
   the_voice_without_the_form.1,
   ⟨fun P hP => what_is_read_from_holds_no_more address voice ⟨Prod.fst, fun _ => rfl⟩ P hP,
    actT, the_voice_without_the_form.2.2,
    fun h => absurd (h (false, false, true) (false, false, false) rfl) (by decide)⟩⟩

/-- Law 10. A greater reading keeps the address the lesser holds: what the many hold, the one
    holds; and a greater reading is not thereby a reading of the form. -/
theorem the_higher_rank_keeps_the_lower {α β : Type} (u : State → α) (r : State → β)
    (h : Greater u r) (hr : Holds r addressT) :
    Holds u addressT ∧ ∃ (v : State → Bool × Bool) (w : State → Bool),
      Greater v w ∧ Holds w addressT ∧ ¬ Holds v formT :=
  ⟨h.1 addressT hr, voice, address, rank_not_kind.2.2.2.2, rank_not_kind.1, rank_not_kind.2.2.2.1⟩

/-- Law 11. Kind divided: if the many's portion is read from the act alone and the one holds
    the address, the two differ in kind: the many's portion does not hold the address the one
    holds, and the one is not read from the many's portion. -/
theorem kind_divided {α β : Type} (many : State → α) (one' : State → β)
    (hm : ReadFrom many act) (ho : Holds one' addressT) :
    ¬ Holds many addressT ∧ ¬ ReadFrom one' many :=
  ⟨(what_is_read_from_the_act_does_not_hear many).1 hm,
   fun h => match h, hm with
     | ⟨g, hg⟩, ⟨k, hk⟩ =>
       (what_is_read_from_the_act_does_not_hear one').2 ho
         ⟨fun x => g (k x), fun s => (hg s).trans (congrArg g (hk s))⟩⟩

/-! ## V · The form fenced and the voice kept -/

/-- Law 12. The form fenced and the voice kept: the whole holds the form; the act alone
    loses the address; the voice holds the address and the act and not the form. -/
theorem the_form_fenced_and_the_voice_kept :
    Holds three formT ∧ ¬ Holds act addressT ∧
    (¬ Holds voice formT ∧ Holds voice addressT ∧ Holds voice actT) :=
  ⟨three_holds_every_thesis formT, the_act_alone_loses_the_address.2.1, the_voice_without_the_form⟩

/-- Law 13. Not holding the form is no merit alone: the act and none hold no form either, and
    none holds no thesis that tells two states apart. -/
theorem refusing_the_form_is_not_enough :
    ¬ Holds act formT ∧ ¬ Holds none formT ∧
    (∀ P : State → Bool, Holds none P → ∀ s t : State, P s = P t) :=
  ⟨the_act_alone_loses_the_address.2.2, none_loses_the_imprint.2,
   fun P h => (emptiness_holds_only_the_trivial P).1 h⟩

/-- Law 14. The imagery read with its form struck and its address kept holds every thesis the
    act alone holds, and it holds the address and not the form (with Law 3, a thesis more); read
    as the act alone it holds nothing the act does not. -/
theorem the_image_kept_and_the_image_reduced {α : Type} (r : State → α) :
    (ReadFrom act r → Holds r addressT → ¬ Holds r formT →
      (∀ P : State → Bool, Holds act P → Holds r P) ∧ Holds r addressT ∧ ¬ Holds r formT) ∧
    (ReadFrom r act → ∀ P : State → Bool, Holds r P → Holds act P) :=
  ⟨fun hra ha hf => ⟨fun P hP => what_is_read_from_holds_no_more act r hra P hP, ha, hf⟩,
   fun h P hP => what_is_read_from_holds_no_more r act h P hP⟩

/-- Law 15. Four readings of the image: the whole holds the form and the address; the imprint
    read alone holds the form and not the address; the voice holds the address and not the
    form; the act alone holds neither. -/
theorem four_readings_of_the_image :
    (Holds three formT ∧ Holds three addressT) ∧ (Holds one formT ∧ ¬ Holds one addressT) ∧
    (¬ Holds voice formT ∧ Holds voice addressT) ∧ (¬ Holds act formT ∧ ¬ Holds act addressT) :=
  ⟨⟨three_holds_every_thesis formT, three_holds_every_thesis addressT⟩,
   ⟨fun _ _ e => e, fun h => absurd (h (false, true, false) (false, false, false) rfl) (by decide)⟩,
   ⟨the_voice_without_the_form.1, the_voice_without_the_form.2.1⟩,
   ⟨the_act_alone_loses_the_address.2.2, the_act_alone_loses_the_address.2.1⟩⟩

/-! ## VI · The rank and the act -/

/-- Law 16. The rank is the act held with the address: the voice holds the act, which the
    address alone does not hold; and the address alone and the act alone are unranked, neither
    greater than the other. -/
theorem the_rank_is_the_act_held_with_the_address :
    Holds voice actT ∧ ¬ Holds address actT ∧ ¬ Greater address act ∧ ¬ Greater act address :=
  ⟨the_voice_without_the_form.2.2,
   fun h => absurd (h (false, false, true) (false, false, false) rfl) (by decide),
   fun h => absurd (h.1 actT the_act_alone_loses_the_address.1 (false, false, true) (false, false, false) rfl) (by decide),
   fun h => the_act_alone_loses_the_address.2.1 (h.1 addressT rank_not_kind.1)⟩

end MaimonidesImagery

#print axioms MaimonidesImagery.deeper_adds_nothing
#print axioms MaimonidesImagery.three_holds_every_thesis
#print axioms MaimonidesImagery.none_loses_the_imprint
#print axioms MaimonidesImagery.emptiness_holds_only_the_trivial
#print axioms MaimonidesImagery.it_is_not_nothing
#print axioms MaimonidesImagery.what_is_read_from_holds_no_more
#print axioms MaimonidesImagery.the_voice_without_the_form
#print axioms MaimonidesImagery.a_fence_on_the_form_is_not_a_fence_on_the_voice
#print axioms MaimonidesImagery.the_act_alone_loses_the_address
#print axioms MaimonidesImagery.what_is_read_from_the_act_does_not_hear
#print axioms MaimonidesImagery.the_voice_is_not_recovered_from_the_act
#print axioms MaimonidesImagery.figures_of_the_act_hold_no_more_than_the_act
#print axioms MaimonidesImagery.the_steps_down_to_silence
#print axioms MaimonidesImagery.the_lesser_by_its_own_measure
#print axioms MaimonidesImagery.rank_not_kind
#print axioms MaimonidesImagery.the_higher_rank_keeps_the_lower
#print axioms MaimonidesImagery.kind_divided
#print axioms MaimonidesImagery.the_form_fenced_and_the_voice_kept
#print axioms MaimonidesImagery.refusing_the_form_is_not_enough
#print axioms MaimonidesImagery.the_image_kept_and_the_image_reduced
#print axioms MaimonidesImagery.four_readings_of_the_image
#print axioms MaimonidesImagery.the_rank_is_the_act_held_with_the_address
