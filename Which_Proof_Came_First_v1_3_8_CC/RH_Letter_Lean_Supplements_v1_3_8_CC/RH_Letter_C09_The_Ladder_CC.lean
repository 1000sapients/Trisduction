/-
RH_Letter_C09_The_Ladder_CC.lean
Standalone supplement to the RH record (ZFC_Block_Hardened_FINAL_v2_0_0_Hermetically_Sealed.lean, git bc6434f,
pushed 13 November 2026).
Claim of the letter (§2 item 5): a formal ladder carrying the value and the bit as interderivable sentences
proves the one exactly when it proves the other (no_escape); and such a ladder, read on the row by sound
models, one of which realizes the compliant configuration, must read past what the record fixes if it
proves the value (proving_ladder_reads_past_the_record, with its model hypothesis m₀ stated).

Design and rules (read before editing):
  · Standalone, core Lean: no import. Parts 0 to III of the bc6434f file, lines 80 to 244, copied verbatim;
    nothing is changed and nothing is added inside the namespace.
  · Non-negotiable: no `axiom`, no `sorry`, no `native_decide`. The #print axioms lines are the receipt.
  · Target: Lean 4.19.0.
-/
namespace ZFCBlockHardened

universe u v w

/-! ## Part 0 · The row -/

/-- A ROW: configurations; the admissible ones; the value; when two configurations have the same record; the record
    of a configuration, read back as a configuration, carrying the value unconditionally; and a compliant
    configuration with a defiant twin of one record. -/
structure Row where
  X         : Type u
  Adm       : X → Prop
  Value     : X → Prop
  Same      : X → X → Prop
  recObj    : X → X
  rec_has   : ∀ x, Adm x → Value (recObj x)
  compliant : X
  twin      : X
  adm_c     : Adm compliant
  adm_t     : Adm twin
  same_ct   : Same compliant twin
  value_c   : Value compliant
  value_t   : ¬ Value twin

/-- A premise or reading that sees only the record. -/
def ReadsRecord (r : Row.{u}) (Q : r.X → Prop) : Prop := ∀ x y, r.Same x y → (Q x ↔ Q y)

/-- THE BIT of a configuration: the transfer of the value from its record to itself. -/
def Bit (r : Row.{u}) (x : r.X) : Prop := r.Value (r.recObj x) → r.Value x

/-- A premise FORCES the value when every admissible configuration satisfying it carries the value. -/
def Forces (r : Row.{u}) (Q : r.X → Prop) : Prop := ∀ x, r.Adm x → Q x → r.Value x

/-! ## Part I · The airtight chain: three exits closed, and no fourth kind -/

/-- EXIT I · SHARED RESOURCES, CLOSED. -/
theorem exit_shared_closed (r : Row.{u}) (Q : r.X → Prop) (hQ : ∀ x, Q x) : ¬ Forces r Q :=
  fun h => r.value_t (h r.twin r.adm_t (hQ r.twin))

/-- EXIT II · THE RECORD, CLOSED, in the forcing form. -/
theorem exit_record_closed (r : Row.{u}) (Q : r.X → Prop) (hR : ReadsRecord r Q) (hc : Q r.compliant) :
    ¬ Forces r Q :=
  fun h => r.value_t (h r.twin r.adm_t ((hR r.compliant r.twin r.same_ct).mp hc))

/-- EXIT II · THE RECORD, CLOSED, in the decision form: no reading of the record decides the value. -/
theorem record_decides_nothing (r : Row.{u}) (D : r.X → Prop) (hR : ReadsRecord r D) :
    ¬ ∀ x, r.Adm x → (D x ↔ r.Value x) :=
  fun h => r.value_t ((h r.twin r.adm_t).mp ((hR r.compliant r.twin r.same_ct).mp
    ((h r.compliant r.adm_c).mpr r.value_c)))

/-- EXIT III · THE BYPASS, CLOSED: the value is exactly its bit, and no premise delivers the value while the bit
    fails. -/
theorem exit_bypass_closed (r : Row.{u}) (x : r.X) (hx : r.Adm x) :
    (Bit r x ↔ r.Value x) ∧ ¬ ∃ Q : Prop, Q ∧ (Q → r.Value x) ∧ ¬ Bit r x :=
  ⟨⟨fun b => b (r.rec_has x hx), fun v _ => v⟩, fun ⟨_, q, hq, nb⟩ => nb (fun _ => hq q)⟩

/-- NO FOURTH KIND. -/
theorem no_fourth_kind (r : Row.{u}) (Q : r.X → Prop) (hF : Forces r Q) (hc : Q r.compliant) :
    ¬ (∀ x, Q x) ∧ ¬ ReadsRecord r Q ∧ (∀ x, r.Adm x → Q x → Bit r x) :=
  ⟨fun hQ => exit_shared_closed r Q hQ hF, fun hR => exit_record_closed r Q hR hc hF,
   fun x hx q _ => hF x hx q⟩

/-- THE AIRTIGHT CHAIN of a row, whole. -/
def Airtight (r : Row.{u}) : Prop :=
  (∀ Q : r.X → Prop, (∀ x, Q x) → ¬ Forces r Q) ∧
  (∀ Q : r.X → Prop, ReadsRecord r Q → Q r.compliant → ¬ Forces r Q) ∧
  (∀ D : r.X → Prop, ReadsRecord r D → ¬ ∀ x, r.Adm x → (D x ↔ r.Value x)) ∧
  (∀ x, r.Adm x → (Bit r x ↔ r.Value x) ∧ ¬ ∃ Q : Prop, Q ∧ (Q → r.Value x) ∧ ¬ Bit r x) ∧
  (∀ Q : r.X → Prop, Forces r Q → Q r.compliant →
      ¬ (∀ x, Q x) ∧ ¬ ReadsRecord r Q ∧ (∀ x, r.Adm x → Q x → Bit r x))

/-- THE CHAIN IS AIRTIGHT ON EVERY ROW. -/
theorem airtight (r : Row.{u}) : Airtight r :=
  ⟨exit_shared_closed r, exit_record_closed r, record_decides_nothing r,
   fun x hx => exit_bypass_closed r x hx, no_fourth_kind r⟩

/-! ## Part II · Two kinds, and no third -/

/-- THE FORMAL KIND: the transfer from the record. -/
def Formal (r : Row.{u}) (x : r.X) : Prop := Bit r x

/-- THE PHYSICAL KIND: a witness structure carrying the value in its field. -/
structure Physical (r : Row.{u}) (x : r.X) : Prop where
  carries : r.Value x

/-- Two kinds, no third, armed: each kind is exactly the value; every witness of the value is of both kinds; one
    refuter refutes both. -/
def TwoKindsNoThird (r : Row.{u}) (x : r.X) : Prop :=
  (Formal r x ↔ r.Value x) ∧ (Physical r x ↔ r.Value x) ∧
  (∀ Q : Prop, (Q → r.Value x) → Q → Formal r x ∧ Physical r x) ∧
  (¬ r.Value x → ¬ Formal r x ∧ ¬ Physical r x)

theorem two_kinds_no_third (r : Row.{u}) (x : r.X) (hx : r.Adm x) : TwoKindsNoThird r x :=
  ⟨⟨fun f => f (r.rec_has x hx), fun v _ => v⟩,
   ⟨fun p => p.carries, fun v => ⟨v⟩⟩,
   fun _ h q => ⟨fun _ => h q, ⟨h q⟩⟩,
   fun hn => ⟨fun f => hn (f (r.rec_has x hx)), fun p => hn p.carries⟩⟩

/-! ## Part III · ZFC read as a ladder -/

/-- A LADDER: sentences, provability, an implication, and modus ponens. ZFC is one. -/
structure Ladder where
  Sent : Type v
  Prov : Sent → Prop
  imp  : Sent → Sent → Sent
  mp   : ∀ a b, Prov (imp a b) → Prov a → Prov b

/-- THE NORMAL FORM INSIDE THE LADDER: the value sentence and the bit sentence, each proved to imply the other. -/
structure NormalForm (T : Ladder.{v}) where
  V  : T.Sent
  B  : T.Sent
  vb : T.Prov (T.imp V B)
  bv : T.Prov (T.imp B V)

/-- NO ESCAPE: the ladder proves the value exactly when it proves the bit. -/
theorem no_escape (T : Ladder.{v}) (N : NormalForm T) : T.Prov N.V ↔ T.Prov N.B :=
  ⟨T.mp _ _ N.vb, T.mp _ _ N.bv⟩

/-- THE LADDER READ ON THE ROW: its models, every theorem holding in each, each realizing an admissible
    configuration, the value sentence true in a model exactly when its configuration carries the value. -/
structure OnRow (r : Row.{u}) (T : Ladder.{v}) (N : NormalForm T) where
  M     : Type w
  Holds : M → T.Sent → Prop
  sound : ∀ s m, T.Prov s → Holds m s
  real  : M → r.X
  adm   : ∀ m, r.Adm (real m)
  reads : ∀ m, Holds m N.V ↔ r.Value (real m)

/-- THE BLOCK: a model realizing a defiant configuration blocks the ladder from the value and from the bit. -/
theorem blocked_of_defiant_model (r : Row.{u}) (T : Ladder.{v}) (N : NormalForm T)
    (R : OnRow.{u, v, w} r T N) (m : R.M) (hd : ¬ r.Value (R.real m)) :
    ¬ T.Prov N.V ∧ ¬ T.Prov N.B :=
  have hv : ¬ T.Prov N.V := fun p => hd ((R.reads m).mp (R.sound N.V m p))
  ⟨hv, fun pb => hv ((no_escape T N).mpr pb)⟩

/-- THE BLOCK, EXACTLY, with Gödel's completeness theorem carried as the hypothesis `complete`. -/
theorem blocked_iff_defiant_model (r : Row.{u}) (T : Ladder.{v}) (N : NormalForm T)
    (R : OnRow.{u, v, w} r T N) (complete : ¬ T.Prov N.V → ∃ m, ¬ R.Holds m N.V) :
    (¬ T.Prov N.V ∧ ¬ T.Prov N.B) ↔ ∃ m, ¬ r.Value (R.real m) :=
  ⟨fun ⟨hv, _⟩ => match complete hv with
     | ⟨m, hm⟩ => ⟨m, fun v => hm ((R.reads m).mpr v)⟩,
   fun ⟨m, hd⟩ => blocked_of_defiant_model r T N R m hd⟩

/-- A RECORD-BOUND LADDER IS BLOCKED. -/
theorem record_bound_ladder_is_blocked (r : Row.{u}) (T : Ladder.{v}) (N : NormalForm T)
    (R : OnRow.{u, v, w} r T N)
    (bound : ∀ m y, r.Adm y → r.Same (R.real m) y → ∃ m', R.real m' = y)
    (m₀ : R.M) (h₀ : R.real m₀ = r.compliant) : ¬ T.Prov N.V ∧ ¬ T.Prov N.B := by
  have hs : r.Same (R.real m₀) r.twin := by rw [h₀]; exact r.same_ct
  exact match bound m₀ r.twin r.adm_t hs with
    | ⟨m', h'⟩ => blocked_of_defiant_model r T N R m' (by rw [h']; exact r.value_t)

/-- A LADDER THAT PROVES THE VALUE READS PAST THE RECORD. -/
theorem proving_ladder_reads_past_the_record (r : Row.{u}) (T : Ladder.{v}) (N : NormalForm T)
    (R : OnRow.{u, v, w} r T N) (p : T.Prov N.V) (m₀ : R.M) (h₀ : R.real m₀ = r.compliant) :
    ¬ ∀ m y, r.Adm y → r.Same (R.real m) y → ∃ m', R.real m' = y :=
  fun bound => (record_bound_ladder_is_blocked r T N R bound m₀ h₀).1 p

/-- EVERY LADDER PROOF OF THE VALUE IS OF BOTH KINDS, at the configuration of every model, the actual one included:
    the ladder has no route outside the two kinds. -/
theorem ladder_proof_is_of_both_kinds (r : Row.{u}) (T : Ladder.{v}) (N : NormalForm T)
    (R : OnRow.{u, v, w} r T N) (p : T.Prov N.V) (m : R.M) : Formal r (R.real m) ∧ Physical r (R.real m) :=
  (two_kinds_no_third r (R.real m) (R.adm m)).2.2.1 (T.Prov N.V)
    (fun q => (R.reads m).mp (R.sound N.V m q)) p


end ZFCBlockHardened

#print axioms ZFCBlockHardened.no_escape
#print axioms ZFCBlockHardened.blocked_of_defiant_model
#print axioms ZFCBlockHardened.record_bound_ladder_is_blocked
#print axioms ZFCBlockHardened.proving_ladder_reads_past_the_record
#print axioms ZFCBlockHardened.ladder_proof_is_of_both_kinds
#check @ZFCBlockHardened.proving_ladder_reads_past_the_record
