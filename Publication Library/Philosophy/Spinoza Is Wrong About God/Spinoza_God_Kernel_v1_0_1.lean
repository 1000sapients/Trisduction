/-
  Spinoza_God_Kernel.lean
  The kernel of "Deus sive Natura Is Not the Maker", the fifth of six papers on
  Maimonides and Spinoza.
  Core Lean 4.19.0. No import, no axiom, no proof left open.

  The state and its three axes are carried from Reason Is the Gift, whose state is
  Indictment I's: the imprint (L1), what stands; the impression (L2), what the real
  makes on the one who knows, the axis on which the paper reads an address; the
  kinetics (L3), the act that binds the one to the other. That each axis is one bit
  is Indictment I's premise, carried here.
  A reading sends a state to what it registers; a thesis is a yes-or-no verdict on
  a state; a reading holds a thesis when the thesis cannot differ between two states the
  reading registers alike. A reading determines when it tells every two states apart. A
  reading is read from another when some map takes what the other registers to what it
  registers. One reading is greater than another when it holds every thesis the other
  holds and one more; one is purer than another when it refuses every thesis the other
  refuses and one more. A reading agrees with another in name only when every thesis
  both hold says the same of every state.

  The model has no term for Allah ﷻ, and none for a maker, a mode, an end or a love.
  The paper sets his sentences and the Book's on the model by twelve identifications,
  listed in its Section 3. Among them: his «Deus, seu Natura» and «Dei, sive Naturæ»,
  and his «unum, & idem», as two readings each read from the other (Laws 2 and 3); the
  Deus of his p. 162, Deus or Nature that acts for no end, with no intellect or will,
  as the reading `nature`, which holds the imprint and the act and not the address
  (Laws 4 to 7); his absolutely infinite, which involves no negation, as the whole
  (Laws 5 and 6); his modes as readings read from his Deus (Laws 1 and 7); an end as a
  thesis on the address (Laws 8 to 10), and to lack, said of the readings his dilemma
  and his definition give, as not to hold a thesis (Law 8); the norm of truth his
  Mathesis showed, Mathesis treating figures and not ends, as the imprint read alone,
  and Mathesis itself on no reading (Laws 11 and 12); the love
  given and the love returned as `voice` and `turned` (Law 13); a likeness as the
  imprint said of Him (Laws 14 to 16); his intellect of Deus and ours, in two parts,
  as readings that agree in name only (Laws 17 and 18) and ours, which it causes, as
  read from his (Law 18); and to hold the address, said of an intellect, as to hear.
  Those are the paper's identifications; every law is a theorem about the model.
  His I P29 is credited in part, at TEXT. Its relation, «ex necessitate divinæ naturæ
  determinata», is read on the model through the fourth identification, as his p. 27
  defines Nature as made: what is read from `nature` holds no address (Law 7). The
  paper charges that source, his Deus read as Nature, and not the relation: to be
  determined from the whole is not by itself to lose the address, for the whole, read
  from itself, holds it (Law 20). The whole there is the model's witness, set for no
  sentence of his and no verse; not every reading read from the whole holds the
  address: `nature`, read from the whole, does not hold it (Law 4). Law 19 is a law of
  the model only.
  Law 1 states what Gift Law 1 proved, said of a reading read from another, and Law 9
  states what Gift Law 17 proved; each is restated so that the file compiles alone, and
  the paper cites both. Two of the three conjuncts of Law 11 are conjuncts of Gift Laws
  7 and 6.
-/
set_option autoImplicit false
namespace SpinozaGod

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

/-- `u` is greater than `r`: it holds every thesis `r` holds, and one more. -/
def Greater {α β : Type} (u : State → α) (r : State → β) : Prop :=
  (∀ P : State → Bool, Holds r P → Holds u P) ∧ ∃ P : State → Bool, Holds u P ∧ ¬ Holds r P

/-- `u` is purer than `r`: it refuses every thesis `r` refuses, and one more. -/
def Purer {α β : Type} (u : State → α) (r : State → β) : Prop :=
  (∀ P : State → Bool, ¬ Holds r P → ¬ Holds u P) ∧ ∃ P : State → Bool, ¬ Holds u P ∧ Holds r P

/-- `a` agrees with `b` in name only: every thesis both hold says the same of every state. -/
def NameOnly {α β : Type} (a : State → α) (b : State → β) : Prop :=
  ∀ P : State → Bool, Holds a P → Holds b P → ∀ s t : State, P s = P t

/-- The readings of Reason Is the Gift: the whole, the imprint alone, none. -/
def three : State → State := fun s => s
def one : State → Bool := fun s => s.1
def none : State → Unit := fun _ => ()

/-- The three axes read as theses: the imprint, the address, the act. -/
def imprint : State → Bool := fun s => s.1
def address : State → Bool := fun s => s.2.1
def act : State → Bool := fun s => s.2.2

/-- The imprint and the act, without the address: the reading the paper calls `nature`. -/
def nature : State → Bool × Bool := fun s => (s.1, s.2.2)

/-- The address and the act, without the imprint. -/
def voice : State → Bool × Bool := fun s => (s.2.1, s.2.2)

/-- The address alone: the made turned to their end. -/
def turned : State → Bool := fun s => s.2.1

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

/-! ## II · One name -/

/-- Law 1. What is read from a reading holds no thesis that reading does not hold: Gift
    Law 1, said of a reading read from another, with the map quantified; cited. -/
theorem what_is_read_from_holds_no_more {α β : Type} (r : State → α) (u : State → β)
    (P : State → Bool) (h : ReadFrom r u) (hr : Holds r P) : Holds u P :=
  match h with
  | ⟨g, hg⟩ => fun s t e => hr s t ((hg s).trans ((congrArg g e).trans (hg t).symm))

/-- Law 2. Two readings, each read from the other, hold exactly the same theses: one name,
    and no thesis is held by the one and not by the other. -/
theorem one_name_holds_alike {α β : Type} (g : State → α) (n : State → β)
    (h1 : ReadFrom g n) (h2 : ReadFrom n g) (P : State → Bool) : Holds g P ↔ Holds n P :=
  ⟨fun hg => what_is_read_from_holds_no_more g n P h1 hg,
   fun hn => what_is_read_from_holds_no_more n g P h2 hn⟩

/-- Law 3. Of two readings each read from the other, neither is greater; with Law 2,
    each is the other's equal. -/
theorem one_name_neither_is_greater {α β : Type} (g : State → α) (n : State → β)
    (h1 : ReadFrom g n) (h2 : ReadFrom n g) : ¬ Greater g n ∧ ¬ Greater n g :=
  ⟨fun ⟨_, ⟨P, hg, hn⟩⟩ => hn (what_is_read_from_holds_no_more g n P h1 hg),
   fun ⟨_, ⟨P, hn, hg⟩⟩ => hg (what_is_read_from_holds_no_more n g P h2 hn)⟩

/-! ## III · The address struck -/

/-- Law 4. `nature` holds the imprint and the act, and does not hold the address. -/
theorem nature_keeps_the_imprint_and_the_act_not_the_address :
    Holds nature imprint ∧ Holds nature act ∧ ¬ Holds nature address :=
  ⟨fun s t e =>
     have h : (nature s).1 = (nature t).1 := congrArg (fun p : Bool × Bool => p.1) e
     h,
   fun s t e =>
     have h : (nature s).2 = (nature t).2 := congrArg (fun p : Bool × Bool => p.2) e
     h,
   fun h => absurd (h (false, true, false) (false, false, false) rfl) (by decide)⟩

/-- Law 5. The whole is greater than `nature`: it holds every thesis `nature` holds, and
    the address. -/
theorem the_whole_is_greater_than_nature : Greater three nature :=
  ⟨fun P _ => three_holds_every_thesis P,
   ⟨address, three_holds_every_thesis address,
    nature_keeps_the_imprint_and_the_act_not_the_address.2.2⟩⟩

/-- Law 6. A measure that ranks by refusals ranks `nature` above the whole, and the whole
    is the greater: the lesser stands first by the measure of negations. -/
theorem the_measure_of_refusals_ranks_the_lesser :
    (Purer nature three ∧ ¬ Purer three nature) ∧
    (Greater three nature ∧ ¬ Greater nature three) :=
  ⟨⟨⟨fun P h3 => absurd (three_holds_every_thesis P) h3,
     ⟨address, nature_keeps_the_imprint_and_the_act_not_the_address.2.2,
      three_holds_every_thesis address⟩⟩,
    fun ⟨_, ⟨P, h3, _⟩⟩ => h3 (three_holds_every_thesis P)⟩,
   ⟨the_whole_is_greater_than_nature,
    fun ⟨_, ⟨P, _, h3⟩⟩ => h3 (three_holds_every_thesis P)⟩⟩

/-- Law 7. Whatever is read from `nature`, and so whatever is one name with it, does not
    hold the address. -/
theorem what_is_read_from_nature_does_not_hold_the_address {α : Type} (g : State → α)
    (h : ReadFrom g nature) : ¬ Holds g address :=
  fun hg => nature_keeps_the_imprint_and_the_act_not_the_address.2.2
    (what_is_read_from_holds_no_more g nature address h hg)

/-! ## IV · The end and the lack -/

/-- Law 8. To hold the address does not force a lack: the reading that holds it may refuse
    no thesis at all. -/
theorem an_end_does_not_force_a_lack :
    ¬ (∀ r : State → State, Holds r address → ∃ P : State → Bool, ¬ Holds r P) :=
  fun h => match h three (three_holds_every_thesis address) with
    | ⟨P, hP⟩ => hP (three_holds_every_thesis P)

/-- Law 9. The whole is read from no reading that leaves two states untold apart.
    (The statement of Gift Law 17.) -/
theorem the_whole_is_read_from_no_part {α : Type} (r : State → α) (h : ReadFrom three r) :
    Determines r :=
  match h with
  | ⟨g, hg⟩ => fun s t e => (hg s).trans ((congrArg g e).trans (hg t).symm)

/-- Law 10. The made turned to their end hold the address and not the act, leave two states
    untold apart, and give the whole nothing: the whole is not read from them. -/
theorem the_end_set_in_the_made_gives_the_whole_nothing :
    Holds turned address ∧ ¬ Holds turned act ∧ ¬ Determines turned ∧
    ¬ ReadFrom three turned :=
  ⟨fun _ _ e => e,
   fun h => absurd (h (false, false, true) (false, false, false) rfl) (by decide),
   fun h => absurd (h (true, false, false) (false, false, false) rfl) (by decide),
   fun h => absurd (the_whole_is_read_from_no_part turned h (true, false, false)
     (false, false, false) rfl) (by decide)⟩

/-- Law 11. The imprint read alone, the reading the paper sets on the norm of truth
    Mathesis showed, holds the imprint and neither the address nor the act. Its first
    conjunct is the first conjunct of Gift Law 7, and its second the second conjunct of
    Gift Law 6; the third is this paper's. -/
theorem the_norm_of_figures_reads_no_end :
    Holds one imprint ∧ ¬ Holds one address ∧ ¬ Holds one act :=
  ⟨fun _ _ e => e,
   fun h => absurd (h (false, true, false) (false, false, false) rfl) (by decide),
   fun h => absurd (h (false, false, true) (false, false, false) rfl) (by decide)⟩

/-- Law 12. Whatever is read through the imprint alone does not hold the address: a norm
    that reads figures finds no end, whatever stands in the state. -/
theorem what_is_read_through_the_figures_reads_no_end {α : Type} (r : State → α)
    (h : ReadFrom r one) : ¬ Holds r address :=
  fun hr => the_norm_of_figures_reads_no_end.2.1
    (what_is_read_from_holds_no_more r one address h hr)

/-! ## V · Two loves -/

/-- Law 13. The love returned, the address alone, is read from the love given, which holds
    the address and the act; the love given holds the act, which the love returned does not
    hold, and is not read from it. -/
theorem the_love_returned_is_read_from_the_love_given :
    ReadFrom turned voice ∧ Holds voice act ∧ ¬ Holds turned act ∧ ¬ ReadFrom voice turned :=
  have hva : Holds voice act := fun s t e =>
    have h : (voice s).2 = (voice t).2 := congrArg (fun p : Bool × Bool => p.2) e
    h
  ⟨⟨fun p : Bool × Bool => p.1, fun _ => rfl⟩, hva,
   the_end_set_in_the_made_gives_the_whole_nothing.2.1,
   fun h => the_end_set_in_the_made_gives_the_whole_nothing.2.1
     (what_is_read_from_holds_no_more voice turned act h hva)⟩

/-! ## VI · The hearing -/

/-- Law 14. One reading refuses the imprint, the figure, and holds the address and the act. -/
theorem the_hearing_without_the_figure :
    ¬ Holds voice imprint ∧ Holds voice address ∧ Holds voice act :=
  ⟨fun h => absurd (h (true, false, false) (false, false, false) rfl) (by decide),
   fun s t e =>
     have h : (voice s).1 = (voice t).1 := congrArg (fun p : Bool × Bool => p.1) e
     h,
   the_love_returned_is_read_from_the_love_given.2.1⟩

/-- Law 15. To refuse the figure does not force refusing the address. -/
theorem unlikeness_does_not_strike_the_address :
    ¬ (∀ r : State → Bool × Bool, ¬ Holds r imprint → ¬ Holds r address) :=
  fun h => h voice the_hearing_without_the_figure.1 the_hearing_without_the_figure.2.1

/-- Law 16. `nature` holds the figure and refuses the address; `voice` refuses the figure
    and holds the address; neither is read from the other. -/
theorem his_deus_and_the_verse_cross :
    (Holds nature imprint ∧ ¬ Holds nature address) ∧
    (¬ Holds voice imprint ∧ Holds voice address) ∧
    ¬ ReadFrom nature voice ∧ ¬ ReadFrom voice nature :=
  ⟨⟨nature_keeps_the_imprint_and_the_act_not_the_address.1,
    nature_keeps_the_imprint_and_the_act_not_the_address.2.2⟩,
   ⟨the_hearing_without_the_figure.1, the_hearing_without_the_figure.2.1⟩,
   fun h => the_hearing_without_the_figure.1
     (what_is_read_from_holds_no_more nature voice imprint h
       nature_keeps_the_imprint_and_the_act_not_the_address.1),
   fun h => nature_keeps_the_imprint_and_the_act_not_the_address.2.2
     (what_is_read_from_holds_no_more voice nature address h
       the_hearing_without_the_figure.2.1)⟩

/-- Law 17. What agrees in name only with a reading that holds the address does not hold
    the address. -/
theorem what_agrees_in_name_only_does_not_hear {α β : Type} (a : State → α) (b : State → β)
    (h : NameOnly a b) (hb : Holds b address) : ¬ Holds a address :=
  fun ha => absurd (h address ha hb (false, true, false) (false, false, false)) (by decide)

/-- Law 18. What is read from a reading and agrees with it in name only holds nothing the
    name alone does not hold, and does not hold the address. -/
theorem what_is_caused_and_agrees_in_name_only_is_the_name_alone {α β : Type}
    (a : State → α) (d : State → β) (h : ReadFrom a d) (hn : NameOnly d a) :
    (∀ P : State → Bool, Holds a P → Holds none P) ∧ ¬ Holds a address :=
  ⟨fun P ha s t _ => hn P (what_is_read_from_holds_no_more a d P h ha) ha s t,
   fun ha => absurd (hn address (what_is_read_from_holds_no_more a d address h ha) ha
     (false, true, false) (false, false, false)) (by decide)⟩

/-! ## VII · Determination and the address -/

/-- Law 19. The whole determines, telling every two states apart, and holds the imprint,
    the address and the act: a reading that determines, the whole, holds every axis.
    A law of the model only; the paper reads no sentence of his on it. -/
theorem the_whole_determines_and_holds_every_axis :
    Determines three ∧ Holds three imprint ∧ Holds three address ∧ Holds three act :=
  ⟨fun _ _ e => e, three_holds_every_thesis imprint, three_holds_every_thesis address,
   three_holds_every_thesis act⟩

/-- Law 20. The whole is read from the whole, and it holds the address: to be determined
    from the whole is not by itself to lose the address. The model's witness only, set for
    no sentence and no verse; not every reading read from the whole holds the address:
    `nature`, read from the whole, does not hold it (Law 4). -/
theorem the_whole_is_read_from_the_whole_and_holds_the_address :
    ReadFrom three three ∧ Holds three address :=
  ⟨⟨fun s => s, fun _ => rfl⟩, three_holds_every_thesis address⟩

end SpinozaGod

#print axioms SpinozaGod.deeper_adds_nothing
#print axioms SpinozaGod.three_holds_every_thesis
#print axioms SpinozaGod.none_loses_the_imprint
#print axioms SpinozaGod.emptiness_holds_only_the_trivial
#print axioms SpinozaGod.it_is_not_nothing
#print axioms SpinozaGod.what_is_read_from_holds_no_more
#print axioms SpinozaGod.one_name_holds_alike
#print axioms SpinozaGod.one_name_neither_is_greater
#print axioms SpinozaGod.nature_keeps_the_imprint_and_the_act_not_the_address
#print axioms SpinozaGod.the_whole_is_greater_than_nature
#print axioms SpinozaGod.the_measure_of_refusals_ranks_the_lesser
#print axioms SpinozaGod.what_is_read_from_nature_does_not_hold_the_address
#print axioms SpinozaGod.an_end_does_not_force_a_lack
#print axioms SpinozaGod.the_whole_is_read_from_no_part
#print axioms SpinozaGod.the_end_set_in_the_made_gives_the_whole_nothing
#print axioms SpinozaGod.the_norm_of_figures_reads_no_end
#print axioms SpinozaGod.what_is_read_through_the_figures_reads_no_end
#print axioms SpinozaGod.the_love_returned_is_read_from_the_love_given
#print axioms SpinozaGod.the_hearing_without_the_figure
#print axioms SpinozaGod.unlikeness_does_not_strike_the_address
#print axioms SpinozaGod.his_deus_and_the_verse_cross
#print axioms SpinozaGod.what_agrees_in_name_only_does_not_hear
#print axioms SpinozaGod.what_is_caused_and_agrees_in_name_only_is_the_name_alone
#print axioms SpinozaGod.the_whole_determines_and_holds_every_axis
#print axioms SpinozaGod.the_whole_is_read_from_the_whole_and_holds_the_address
