/-
  Schopenhauer_Will_Kernel.lean
  The kernel of "The Will Is Not Blind", the second of three papers on Arthur
  Schopenhauer.
  Core Lean 4.19.0. No import, no axiom, no proof left open.

  The state and its three axes are carried from Reason Is the Gift, whose state is
  Indictment I's: the imprint (L1), what stands; the impression (L2), what the real
  makes on the one who knows, the axis on which the paper reads the knowing, of what is
  willed and of its end; the kinetics (L3), the act that binds the one to the other, the
  axis on which the paper reads the will. That each axis is one bit is Indictment I's
  premise, carried here.
  A reading sends a state to what it registers; a thesis is a yes-or-no verdict on a
  state; a reading holds a thesis when the thesis cannot differ between two states the
  reading registers alike. A reading determines when it tells every two states apart,
  and it is constant when it registers every state alike. A reading is read from
  another when some map takes what the other registers to what it registers. One
  reading is greater than another when it holds every thesis the other holds and one
  more; one is purer than another when it refuses every thesis the other refuses and
  one more.

  The model has no term for Allah ﷻ, and none for a will, a word, a maker, a person or
  a consciousness; the paper's identifications read no making as read from, and set no
  verse that speaks of Him on it. The paper sets his sentences, the persons the books name and a later
  idealism's claim on the model by fourteen identifications, listed in its Section 3.
  Among them: his will in itself, «erkenntnißlos und nur ein blinder, unaufhaltsamer
  Drang», «bewußtlos», with «Abwesenheit alles Ziels», as the reading `drive`, which
  holds the act and neither the knowing nor the imprint (Laws 4, 6 to 9 and 11); the
  willing that knows what it wills, as his own page prints it in the deliberate action
  of man, as the reading `counsel`, which holds the knowing and the act and refuses the
  imprint (Laws 5 to 8 and 12); his «Objektität», «Sichtbarkeit» and «Spiegel», and the
  knowing he makes sprung from the will for its service, as readings read from his will
  (Laws 1, 10 and 11); his kernel «eben so des Ganzen» as the whole read from his will
  (Laws 2, 3 and 9); the inquirer and the one will, by his «der er selbst ist», and each
  being and the pupil, by his «dies bist du», as two readings each read from the other
  (Laws 13 to 15); the formula spoken over every being as a verdict said alike of every
  state (Law 16); by extension, a later idealism's one unbounded consciousness, nature's
  sole primitive, as a reading the whole is read from (Laws 17 and 21), and a part, as
  its thesis says it, as a reading read from its one (Law 18); and his primacy of the
  will over the intellect, where his pages say it by privatives, as the measure that
  ranks by refusals (Laws 8 and 23). Those are the paper's identifications; every law is a
  theorem about the model.
  Laws 1 to 13 and 16 to 21 state, whole or in part, what earlier kernels of the corpus
  proved, and each docstring names the law it restates: Gift for Reason Is the Gift,
  Heidegger I for the paper on the Nothing, Maimonides I and II and Spinoza V and VI for
  the papers of that series. Each is restated so that the file compiles alone, and the
  paper cites each in its Section 2. The earlier kernels set their laws on readings of
  their own; those readings are theirs, and this kernel carries the statements only.
  Laws 19, 20 and 22 are the model's witnesses only, set for no sentence of his and no
  verse.
-/
set_option autoImplicit false
namespace SchopenhauerWill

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

/-- The readings of Reason Is the Gift: the whole, the imprint alone, none. -/
def three : State → State := fun s => s
def one : State → Bool := fun s => s.1
def none : State → Unit := fun _ => ()

/-- The three axes read as theses: the imprint, the knowing, the act. -/
def imprint : State → Bool := fun s => s.1
def knowing : State → Bool := fun s => s.2.1
def act : State → Bool := fun s => s.2.2

/-- The act alone, without the knowing and without the imprint: the reading `drive`. -/
def drive : State → Bool := fun s => s.2.2

/-- The knowing and the act, without the imprint: the reading `counsel`. -/
def counsel : State → Bool × Bool := fun s => (s.2.1, s.2.2)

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

/-! ## II · What is read from a reading -/

/-- Law 1. What is read from a reading holds no thesis that reading does not hold: Gift
    Law 1, said of a reading read from another, with the map quantified; cited. (The
    statement of Maimonides II, Law 5, and of Spinoza V, Law 1.) -/
theorem what_is_read_from_holds_no_more {α β : Type} (r : State → α) (u : State → β)
    (P : State → Bool) (h : ReadFrom r u) (hr : Holds r P) : Holds u P :=
  match h with
  | ⟨g, hg⟩ => fun s t e => hr s t ((hg s).trans ((congrArg g e).trans (hg t).symm))

/-- Law 2. The whole is read from no reading that leaves two states untold apart.
    (Gift Law 17, its equation read the other way; the statement of Spinoza V, Law 9, and
    of Heidegger I, Law 11.) -/
theorem the_whole_is_read_from_no_part {α : Type} (r : State → α) (h : ReadFrom three r) :
    Determines r :=
  match h with
  | ⟨g, hg⟩ => fun s t e => (hg s).trans ((congrArg g e).trans (hg t).symm)

/-- Law 3. Whatever the whole is read from holds every thesis, as the whole does.
    (The statement of Heidegger I, Law 14.) -/
theorem what_the_whole_is_read_from_holds_every_thesis {γ : Type} (w : State → γ)
    (h : ReadFrom three w) (P : State → Bool) : Holds w P :=
  fun s t e => congrArg P (the_whole_is_read_from_no_part w h s t e)

/-! ## III · The blind will and the counsel -/

/-- Law 4. `drive` holds the act, and holds neither the knowing nor the imprint. (The
    statement of Maimonides I, Law 3, and Maimonides II, Law 9; with its last two parts in
    the other order, of Spinoza VI, Law 1.) -/
theorem the_blind_will_keeps_the_act_not_the_knowing :
    Holds drive act ∧ ¬ Holds drive knowing ∧ ¬ Holds drive imprint :=
  ⟨fun _ _ e => e,
   fun h => absurd (h (false, true, false) (false, false, false) rfl) (by decide),
   fun h => absurd (h (true, false, false) (false, false, false) rfl) (by decide)⟩

/-- Law 5. `counsel` holds the knowing and the act, and refuses the imprint, the figure.
    (The statement of Maimonides I, Law 1, Maimonides II, Law 1, and Spinoza V, Law 14,
    its parts in another order.) -/
theorem the_counsel_holds_the_knowing_and_the_act_not_the_figure :
    Holds counsel knowing ∧ Holds counsel act ∧ ¬ Holds counsel imprint :=
  ⟨fun s t e =>
     have h : (counsel s).1 = (counsel t).1 := congrArg (fun p : Bool × Bool => p.1) e
     h,
   fun s t e =>
     have h : (counsel s).2 = (counsel t).2 := congrArg (fun p : Bool × Bool => p.2) e
     h,
   fun h => absurd (h (true, false, false) (false, false, false) rfl) (by decide)⟩

/-- Law 6. `drive` is read from `counsel`, and `counsel` is not read from `drive`: the
    reading that holds the knowing with the act is not read from the reading of the act
    alone. (The statement of Maimonides I, Law 5.) -/
theorem the_blind_will_is_read_from_the_counsel :
    ReadFrom drive counsel ∧ ¬ ReadFrom counsel drive :=
  ⟨⟨fun p : Bool × Bool => p.2, fun _ => rfl⟩,
   fun h => the_blind_will_keeps_the_act_not_the_knowing.2.1
     (what_is_read_from_holds_no_more counsel drive knowing h
       the_counsel_holds_the_knowing_and_the_act_not_the_figure.1)⟩

/-- Law 7. `counsel` is greater than `drive`: it holds every thesis `drive` holds, and the
    knowing; and `drive` is not greater than `counsel`. (The statement of Maimonides I,
    Law 8.) -/
theorem the_will_joined_to_knowing_is_greater :
    Greater counsel drive ∧ ¬ Greater drive counsel :=
  ⟨⟨fun P hd => what_is_read_from_holds_no_more drive counsel P
       the_blind_will_is_read_from_the_counsel.1 hd,
    ⟨knowing, the_counsel_holds_the_knowing_and_the_act_not_the_figure.1,
     the_blind_will_keeps_the_act_not_the_knowing.2.1⟩⟩,
   fun ⟨_, ⟨P, hd, hc⟩⟩ => hc (what_is_read_from_holds_no_more drive counsel P
       the_blind_will_is_read_from_the_counsel.1 hd)⟩

/-- Law 8. A measure that ranks by refusals ranks `drive` above `counsel`, and `counsel` is
    the greater: the lesser stands first by the measure of what it is without. (Its shape
    is Spinoza V, Law 6. Of its first part, that `drive` is purer than `counsel` follows
    from Law 7 by Maimonides II, Law 15, and Spinoza VI, Law 6, and that `counsel` is not
    purer than `drive` follows from Law 6 by Law 1; its second part is Law 7.) -/
theorem the_measure_of_groundlessness_ranks_the_lesser :
    (Purer drive counsel ∧ ¬ Purer counsel drive) ∧
    (Greater counsel drive ∧ ¬ Greater drive counsel) :=
  ⟨⟨⟨fun P hc hd => hc (what_is_read_from_holds_no_more drive counsel P
        the_blind_will_is_read_from_the_counsel.1 hd),
     ⟨knowing, the_blind_will_keeps_the_act_not_the_knowing.2.1,
      the_counsel_holds_the_knowing_and_the_act_not_the_figure.1⟩⟩,
    fun ⟨_, ⟨P, hc, hd⟩⟩ => hc (what_is_read_from_holds_no_more drive counsel P
        the_blind_will_is_read_from_the_counsel.1 hd)⟩,
   the_will_joined_to_knowing_is_greater⟩

/-- Law 9. The whole is greater than `drive`; `drive` leaves two states untold apart, and the
    whole is not read from it. (Its third part is the third part of Spinoza VI, Law 19,
    said of `drive`, which that kernel names the stone.) -/
theorem the_whole_is_not_read_from_the_blind_will :
    Greater three drive ∧ ¬ Determines drive ∧ ¬ ReadFrom three drive :=
  ⟨⟨fun P _ => three_holds_every_thesis P,
    ⟨knowing, three_holds_every_thesis knowing,
     the_blind_will_keeps_the_act_not_the_knowing.2.1⟩⟩,
   fun h => absurd (h (true, false, false) (false, false, false) rfl) (fun e => by cases e),
   fun h => the_blind_will_keeps_the_act_not_the_knowing.2.1
     (what_the_whole_is_read_from_holds_every_thesis drive h knowing)⟩

/-! ## IV · Knowing argued from making -/

/-- Law 10. What a knower is read from holds the knowing: the knower, the source it is read
    from, and a source without the knowing cannot stand together. (Maimonides II, Law 5,
    said of the knowing.) -/
theorem the_source_of_a_knower_holds_the_knowing {α β : Type} (p : State → α)
    (w : State → β) (h : ReadFrom p w) (hp : Holds p knowing) : Holds w knowing :=
  what_is_read_from_holds_no_more p w knowing h hp

/-- Law 11. Whatever is read from `drive` holds neither the knowing nor the imprint: what is
    read from the blind will knows nothing and stands in no figure. (Its first part is the
    statement of Spinoza VI, Law 3.) -/
theorem what_is_read_from_the_blind_will_holds_neither_figure_nor_knowing {α : Type}
    (r : State → α) (h : ReadFrom r drive) : ¬ Holds r knowing ∧ ¬ Holds r imprint :=
  ⟨fun hr => the_blind_will_keeps_the_act_not_the_knowing.2.1
     (the_source_of_a_knower_holds_the_knowing r drive h hr),
   fun hr => the_blind_will_keeps_the_act_not_the_knowing.2.2
     (what_is_read_from_holds_no_more r drive imprint h hr)⟩

/-- Law 12. To refuse the figure does not force refusing the knowing. (The statement of
    Maimonides II, Law 2, and Spinoza V, Law 15.) -/
theorem unlikeness_does_not_strike_the_knowing :
    ¬ (∀ r : State → Bool × Bool, ¬ Holds r imprint → ¬ Holds r knowing) :=
  fun h => h counsel the_counsel_holds_the_knowing_and_the_act_not_the_figure.2.2
    the_counsel_holds_the_knowing_and_the_act_not_the_figure.1

/-! ## V · The one will in all -/

/-- Law 13. Two readings, each read from the other, hold exactly the same theses: one name.
    (The statement of Spinoza V, Law 2.) -/
theorem one_name_holds_alike {α β : Type} (g : State → α) (n : State → β)
    (h1 : ReadFrom g n) (h2 : ReadFrom n g) (P : State → Bool) : Holds g P ↔ Holds n P :=
  ⟨fun hg => what_is_read_from_holds_no_more g n P h1 hg,
   fun hn => what_is_read_from_holds_no_more n g P h2 hn⟩

/-- Law 14. Two readings that are each one name with one reading are one name with each
    other, and hold exactly the same theses. -/
theorem one_name_with_the_one_is_one_name_with_each {α β γ : Type} (a : State → α)
    (b : State → β) (w : State → γ) (ha : ReadFrom a w) (hwa : ReadFrom w a)
    (hb : ReadFrom b w) (hwb : ReadFrom w b) :
    (ReadFrom a b ∧ ReadFrom b a) ∧ ∀ P : State → Bool, (Holds a P ↔ Holds b P) :=
  have hab : ReadFrom a b :=
    match ha, hwb with
    | ⟨g, hg⟩, ⟨k, hk⟩ => ⟨fun y => g (k y), fun s => (hg s).trans (congrArg g (hk s))⟩
  have hba : ReadFrom b a :=
    match hb, hwa with
    | ⟨g, hg⟩, ⟨k, hk⟩ => ⟨fun y => g (k y), fun s => (hg s).trans (congrArg g (hk s))⟩
  ⟨⟨hab, hba⟩, fun P => one_name_holds_alike a b hab hba P⟩

/-- Law 15. Of two readings, if the one is not read from the other, no reading is one name
    with both; and the model has two such readings: the imprint alone and `drive`, neither
    read from the other. -/
theorem two_who_cross_are_not_one_name_with_one :
    (∀ {α β γ : Type} (a : State → α) (b : State → β) (w : State → γ),
      ¬ ReadFrom a b → ¬ (ReadFrom a w ∧ ReadFrom w a ∧ ReadFrom b w ∧ ReadFrom w b)) ∧
    ¬ ReadFrom one drive ∧ ¬ ReadFrom drive one :=
  ⟨fun a b w hab ⟨ha, hwa, hb, hwb⟩ =>
     hab (one_name_with_the_one_is_one_name_with_each a b w ha hwa hb hwb).1.1,
   fun h => the_blind_will_keeps_the_act_not_the_knowing.2.2
     (what_is_read_from_holds_no_more one drive imprint h (fun _ _ e => e)),
   fun h => absurd (what_is_read_from_holds_no_more drive one act h
       the_blind_will_keeps_the_act_not_the_knowing.1 (false, false, true) (false, false, false)
       rfl) (by decide)⟩

/-- Law 16. A verdict said alike of every state is held by every reading, the empty one
    included; the empty reading is constant and tells no two states apart, and the whole
    tells every two apart. (The first half of its first part is Gift Law 11 read one way;
    its third part is Heidegger I, Law 2, said of the empty reading; its fourth is the
    first part of Heidegger I, Law 9.) -/
theorem a_verdict_said_over_every_being_names_no_one :
    (∀ V : State → Bool, Constant V →
      Holds none V ∧ ∀ {α : Type} (r : State → α), Holds r V) ∧
    Constant none ∧ ¬ Determines none ∧ Determines three :=
  ⟨fun V hV => ⟨fun s t _ => hV s t, fun _ s t _ => hV s t⟩,
   fun _ _ => rfl,
   fun h => absurd (h (true, true, true) (false, false, false) rfl) (fun e => by cases e),
   fun _ _ e => e⟩

/-! ## VI · The part and the one -/

/-- Law 17. A reading the whole is read from holds the knowing; and if a reading does not
    hold the knowing, nothing read from it holds the knowing. (Its first part is Law 3
    said of the knowing, the statement of Heidegger I, Law 14; its second is Law 10
    turned, Maimonides II, Law 5, said of the knowing.) -/
theorem the_one_denied_the_knowing_of_its_parts {β : Type} (w : State → β) :
    (ReadFrom three w → Holds w knowing) ∧
    (¬ Holds w knowing → ∀ {α : Type} (p : State → α), ReadFrom p w → ¬ Holds p knowing) :=
  ⟨fun h => what_the_whole_is_read_from_holds_every_thesis w h knowing,
   fun hw => fun p h hp => hw (the_source_of_a_knower_holds_the_knowing p w h hp)⟩

/-- Law 18. A reading read from another holds no thesis the other does not hold, and
    whatever is read from it is read from the other: what a later idealism's thesis says
    of a part, and no more. (Its first part is Law 1; its second is the first part of
    Spinoza VI, Law 11.) -/
theorem a_part_is_no_second {α β : Type} (p : State → α) (w : State → β) (h : ReadFrom p w) :
    (∀ P : State → Bool, Holds p P → Holds w P) ∧
    (∀ {γ : Type} (q : State → γ), ReadFrom q p → ReadFrom q w) :=
  ⟨fun P hp => what_is_read_from_holds_no_more p w P h hp,
   fun _ hq =>
     match hq, h with
     | ⟨g, hg⟩, ⟨k, hk⟩ => ⟨fun y => g (k y), fun s => (hg s).trans (congrArg g (hk s))⟩⟩

/-! ## VII · The law of things and the knowing -/

/-- Law 19. `counsel` and `drive` are each read from the whole; `counsel` holds the knowing
    and `drive` does not: to be read from the whole, and fixed by it, is not by itself to be
    blind. The model's witness only, set for no sentence and no verse. (The statement of
    Spinoza VI, Law 15.) -/
theorem to_be_read_from_the_whole_is_not_to_be_blind :
    (ReadFrom counsel three ∧ Holds counsel knowing) ∧
    (ReadFrom drive three ∧ ¬ Holds drive knowing) :=
  ⟨⟨⟨counsel, fun _ => rfl⟩, the_counsel_holds_the_knowing_and_the_act_not_the_figure.1⟩,
   ⟨⟨drive, fun _ => rfl⟩, the_blind_will_keeps_the_act_not_the_knowing.2.1⟩⟩

/-! ## VIII · The knowing argued from the making -/

/-- Law 20. The knowing read alone is read from `counsel`, holds the knowing and refuses the
    imprint; and `counsel`, what it is read from, holds the knowing and refuses the imprint:
    the reading and its source refuse the imprint alike. Law 10 carries the holding of the
    knowing from the reading to its source; the refusal of the imprint is Law 5's, said of
    `counsel`, and no law carries it from the reading (Law 22). The model's witness only,
    set for no sentence and no verse. (Its first part is the first part of Spinoza V,
    Law 13.) -/
theorem the_knowing_argued_from_the_making_bears_no_figure :
    ReadFrom knowing counsel ∧ Holds knowing knowing ∧ ¬ Holds knowing imprint ∧
    Holds counsel knowing ∧ ¬ Holds counsel imprint :=
  have h : ReadFrom knowing counsel := ⟨fun p : Bool × Bool => p.1, fun _ => rfl⟩
  have hk : Holds knowing knowing := fun _ _ e => e
  ⟨h, hk,
   fun hi => absurd (hi (true, false, false) (false, false, false) rfl) (by decide),
   the_source_of_a_knower_holds_the_knowing knowing counsel h hk,
   the_counsel_holds_the_knowing_and_the_act_not_the_figure.2.2⟩

/-! ## IX · Read from the whole -/

/-- Law 21. Every reading is read from the whole, by its own map; and a reading the whole is
    read from is read from the whole, one name with it, and every reading is read from it:
    read from does not tell a part from another. (Its first part is the statement of
    Spinoza VI, Law 7; its second follows by Law 18.) -/
theorem every_reading_is_read_from_the_whole {β : Type} (w : State → β) :
    (∀ {α : Type} (r : State → α), ReadFrom r three) ∧
    (ReadFrom three w → ReadFrom w three ∧ ∀ {α : Type} (r : State → α), ReadFrom r w) :=
  ⟨fun r => ⟨r, fun _ => rfl⟩,
   fun h => ⟨⟨w, fun _ => rfl⟩,
     fun r => (a_part_is_no_second three w h).2 r ⟨r, fun _ => rfl⟩⟩⟩

/-! ## X · A refusal is not carried -/

/-- Law 22. A refusal is not carried from what is read to its source: the knowing read alone
    is read from the whole and refuses the imprint, which the whole holds; and it is read
    from `counsel` and refuses the act, which `counsel` holds. Laws 1 and 10 carry a holding
    from what is read to its source; a refusal they do not carry. The model's witness only,
    set for no sentence and no verse. -/
theorem a_refusal_is_not_carried_to_the_source :
    (ReadFrom knowing three ∧ ¬ Holds knowing imprint ∧ Holds three imprint) ∧
    (ReadFrom knowing counsel ∧ ¬ Holds knowing act ∧ Holds counsel act) :=
  ⟨⟨⟨knowing, fun _ => rfl⟩,
    fun hi => absurd (hi (true, false, false) (false, false, false) rfl) (by decide),
    three_holds_every_thesis imprint⟩,
   ⟨⟨fun p : Bool × Bool => p.1, fun _ => rfl⟩,
    fun ha => absurd (ha (false, false, true) (false, false, false) rfl) (by decide),
    the_counsel_holds_the_knowing_and_the_act_not_the_figure.2.1⟩⟩

/-! ## XI · The measure of refusals and the knowing read alone -/

/-- Law 23. The measure by refusals ranks neither `drive` above the knowing read alone nor the
    knowing read alone above `drive`: each refuses a thesis the other holds, the knowing read
    alone the act and `drive` the knowing. -/
theorem the_measure_of_refusals_ranks_neither_the_will_nor_the_knowing :
    ¬ Purer drive knowing ∧ ¬ Purer knowing drive :=
  ⟨fun ⟨h, _⟩ => h act
      (fun hk => absurd (hk (false, false, true) (false, false, false) rfl) (by decide))
      the_blind_will_keeps_the_act_not_the_knowing.1,
   fun ⟨h, _⟩ => h knowing the_blind_will_keeps_the_act_not_the_knowing.2.1
      (fun _ _ e => e)⟩

end SchopenhauerWill

#print axioms SchopenhauerWill.deeper_adds_nothing
#print axioms SchopenhauerWill.three_holds_every_thesis
#print axioms SchopenhauerWill.none_loses_the_imprint
#print axioms SchopenhauerWill.emptiness_holds_only_the_trivial
#print axioms SchopenhauerWill.it_is_not_nothing
#print axioms SchopenhauerWill.what_is_read_from_holds_no_more
#print axioms SchopenhauerWill.the_whole_is_read_from_no_part
#print axioms SchopenhauerWill.what_the_whole_is_read_from_holds_every_thesis
#print axioms SchopenhauerWill.the_blind_will_keeps_the_act_not_the_knowing
#print axioms SchopenhauerWill.the_counsel_holds_the_knowing_and_the_act_not_the_figure
#print axioms SchopenhauerWill.the_blind_will_is_read_from_the_counsel
#print axioms SchopenhauerWill.the_will_joined_to_knowing_is_greater
#print axioms SchopenhauerWill.the_measure_of_groundlessness_ranks_the_lesser
#print axioms SchopenhauerWill.the_whole_is_not_read_from_the_blind_will
#print axioms SchopenhauerWill.the_source_of_a_knower_holds_the_knowing
#print axioms SchopenhauerWill.what_is_read_from_the_blind_will_holds_neither_figure_nor_knowing
#print axioms SchopenhauerWill.unlikeness_does_not_strike_the_knowing
#print axioms SchopenhauerWill.one_name_holds_alike
#print axioms SchopenhauerWill.one_name_with_the_one_is_one_name_with_each
#print axioms SchopenhauerWill.two_who_cross_are_not_one_name_with_one
#print axioms SchopenhauerWill.a_verdict_said_over_every_being_names_no_one
#print axioms SchopenhauerWill.the_one_denied_the_knowing_of_its_parts
#print axioms SchopenhauerWill.a_part_is_no_second
#print axioms SchopenhauerWill.to_be_read_from_the_whole_is_not_to_be_blind
#print axioms SchopenhauerWill.the_knowing_argued_from_the_making_bears_no_figure
#print axioms SchopenhauerWill.every_reading_is_read_from_the_whole
#print axioms SchopenhauerWill.a_refusal_is_not_carried_to_the_source
#print axioms SchopenhauerWill.the_measure_of_refusals_ranks_neither_the_will_nor_the_knowing
