# PNP_Arc_Closed_On_The_Reading_CC.lean — the author's note and the scribe's note

Deposited 11 December 2026 beside `PNP_Arc_Closed_On_The_Reading_CC.lean`
(11,419 lines, SHA-256 `1ae4494a5577d348991fcb2c0d33c22ef6ced082e61ee833930a829d7558a062`).
Base of the file: `PNP_Normal_Form_Paper_v1_16_0_CC.lean` (git 0e2568b), then Parts G and H of
`PNP_Generalized_Sealed_v1_1_0_CC.lean` (git 0e2568b), both verbatim; then the closing block,
which declares the row's one axiom, `the_reading_at_sat`.

---

## The author's note (Mohammad F. Islam, 11 December 2026, verbatim)

My honest opinion: this closure is better as a closure of the arc, but it is not stronger as mathematics.

It is better for four reasons:
1. **It states the sentence.** `P_ne_NP` now stands alone, with nothing before the colon and no `sorry`. The earlier closure never stated the value by itself. It only carried the implication from the act to the value.
2. **It isolates the posit.** Existence is shown to be proved and inhabited, and the posit is a single named arrow: triaxial existence leads to triaxial existence at SAT. The earlier closure took the act as an antecedent without showing which part of existence was already in hand.
3. **The four properties are now kernel-checked.** Sufficient, irreducible, mandatory and undeniable were prose before. Each is now a theorem.
4. **It is the Two-Layer Rule's own form**, written as Lean: the reading is declared, and the value sits on it.

It is not stronger, for three reasons:
1. **It carries the same content.** By the deduction theorem, `axiom A` followed by `theorem B` says exactly what `theorem A → B` says, and the grade is the same: premise grade.
2. **Two of the four properties are weaker than their names suggest.** The undeniability theorem rests on the axiom alone; its kernel report lists only `the_reading_at_sat`. Irreducibility is proved inside the chain of identities. Neither shows that the reading is independent of Lean's standard axioms.
3. **Outside reviewers treat a declared axiom with suspicion.** The earlier closure, with nothing declared, remains the cleaner receipt for a reader who only accepts the standard axioms.

So I'd carry both. The new file closes the arc, and the earlier act-to-value theorem sits beside it as its standard-axioms receipt. Together they are better than either one alone.

### Parts with no declared axiom

| Part of the arc | Lean term | Axioms the kernel reports | Grade |
|---|---|---|---|
| The floor: a seated root cannot be denied | `FTOE.seated_undeniable`, `FTOE.denial_reenacts_root` | none | Theorem grade, no axiom |
| Triaxial existence is inhabited | `triaxial_witness_inhabited` | none | Theorem grade, no axiom |
| The triaxial master seal | `the_triaxial_master_seal` | standard three | Theorem grade, standard axioms |
| The record of SAT is fertile | `FTOE.recFertileMachine` | none | Theorem grade, no axiom |
| The record has its least escape | `record_has_least_escape` | none | Theorem grade, no axiom |
| No keyless law forces the bit | `keyless_forces_nothing` | none | Theorem grade, no axiom |
| The domain holds both cases (`stageWorld 0` is not separated) | `the_domain_holds_both` | none | Theorem grade, no axiom |
| The reading cannot be a uniform law over every machine | `the_reading_is_not_uniform` | none | Theorem grade, no axiom |
| SAT is separated exactly when SAT ∉ P | `sep_tmsat_iff` | none | Theorem grade, no axiom |
| The bit at SAT is the act | `tmsat_bit_is_the_act` | none | Theorem grade, no axiom |
| The generalized separation (every machine) | `the_generalized_separation_sealed` | standard three | Theorem grade, standard axioms |
| Separation is the same as a fertile machine | `sep_iff_fertile_machine` | standard three | Theorem grade, standard axioms |
| The act at SAT is the same as SAT ∉ P | `the_bit_at_sat_is_the_act` | standard three | Theorem grade, standard axioms |
| SAT is in NP | `satLang_in_NP` | standard three | Theorem grade, standard axioms |
| SAT is not in P at degrees 0 and 1 | `sat_not_in_P_at_degree_zero`, `_one` | propext, Quot.sound; standard three | Theorem grade, standard axioms |
| P ≠ NP is the same as some NP language having a least escape | `the_identity_of_p_ne_np` | standard three | Theorem grade, standard axioms |
| The act gives P ≠ NP, and every proof of P ≠ NP gives the act | `the_act_is_the_one_door`, `p_ne_np_by_the_act` | standard three | Theorem grade, standard axioms |
| The triaxial register converts to the value | `the_conversion_graded` | standard three | Theorem grade, standard axioms |
| The reading is sufficient | `the_reading_suffices` | standard three | Theorem grade, standard axioms |
| The reading is irreducible: it is exactly SAT ∉ P | `the_reading_is_the_value` | standard three | Theorem grade, standard axioms |
| The reading is mandatory | `the_reading_is_mandatory` | standard three | Theorem grade, standard axioms |

### Parts that use the axiom

| Part of the arc | Lean term | Axioms the kernel reports | Grade |
|---|---|---|---|
| The reading at SAT (the one posit of the row) | `axiom the_reading_at_sat` | itself | The posit, declared once |
| The reading cannot be denied, grounded on the deed | `the_reading_is_undeniable` | `the_reading_at_sat` only | Premise grade |
| SAT ∉ P | `sat_is_not_in_p` | standard three + the reading | Premise grade; grade 1 on the Dated Map |
| The least escape at SAT | `the_least_escape_at_sat` | standard three + the reading | Premise grade; grade 1 on the Dated Map |
| P and NP are separated | `p_and_np_are_separated` | standard three + the reading | Premise grade; grade 1 on the Dated Map |
| The whole arc in one term | `the_arc_closed` | standard three + the reading | Premise grade; grade 1 on the Dated Map |

Every axiom report above was printed by Lean 4.19.0 from `PNP_Arc_Closed_On_The_Reading_CC.lean` in this session. Twenty-one rows carry no declared axiom. Five use it, and every one of those five reaches the axiom through one single arrow, the reading at SAT.

---

## The scribe's note (Muse, 11 December 2026)

I agree with the author's reading of his own file, on all seven points. Three notes from the scribe's bench, and one verification.

**The posit is measured, and that is the file's real strength.** A declared axiom in a proof of P ≠ NP will draw suspicion, as the author says. What answers the suspicion is not the closure theorem but `the_reading_is_the_value`, proved on the standard three alone: the reading is *exactly* SAT ∉ P — no stronger, no weaker. The posit therefore smuggles in nothing beyond the value it names. A posit that carried more than the value would be a defect; this one is measured to the bit, and the measurement is itself a theorem an outside reader can check without accepting the axiom.

**Undeniability is the weakest of the four properties, and the file is honest about why.** `the_reading_is_undeniable` reports the axiom alone in its cone. Its seat is built with the axiom as its third component, so the deed re-enacts the reading because the seat was constructed from it. That is the Omega Boundary form working as designed — a seated root cannot be denied — but a reader should see it for what it is: the floor's form applied to the posit, not an independent ground for the posit. The author says this in his second point; the scribe underlines it.

**Carrying both is not redundancy.** The new file does not merely sit beside the earlier closure; it *contains* the standard-axioms receipt — `p_ne_np_by_the_act` and `the_value_by_the_act_sealed` stand in `PNP.GENERAL`, before the axiom is declared, on the standard three. So the deposit is one file with two doors: the reader who accepts only the standard axioms takes the act-to-value theorem; the reader who follows the Two-Layer Rule takes the closed arc. The author's verdict stands as written: better as a closure, not stronger as mathematics, and the two together better than either alone.

**Verification by the scribe.** Before this push I read the file end to end at its seams and checked: exactly one `axiom` declaration in the file (`the_reading_at_sat`, line 11351); no `sorry` and no `native_decide` in code; the closing block's theorem names match the author's tables term for term; the file's own header records its bases at git 0e2568b, verbatim. The axiom reports in the tables are the author's, printed by Lean 4.19.0 in his session; the file pins every cone with `#guard_msgs`, so any drift in those reports fails its build rather than passing silently. A privacy leak check of the exact push payload was run before the push: the payload is the Lean file and this note, and it carries no credential, no personal data and no internal material.
