# Why two Lean versions of the P ≠ NP proof are carried

Two Lean files in this folder state the same result in two forms. Both are
kept, on purpose.

**Form 1 — the implication (theorem grade).**
`PNP_Generalized_Sealed_v1_1_0_CC.lean`, with the normal-form paper file,
carries the passage as a theorem: from the act (triaxial existence at SAT)
to the value (P ≠ NP). Its closing theorems depend only on Lean's standard
axioms — propext, Classical.choice, Quot.sound. Nothing is declared; the act
stands before the colon, as the theorem's hypothesis.

**Form 2 — the standalone sentence (the closure).**
`PNP_Arc_Closed_On_The_Reading_CC.lean` states the sentence alone: P ≠ NP,
with nothing before the colon. It declares exactly one posit,
`the_reading_at_sat`, and proves the posit is exactly the value
(`the_reading_is_the_value`: the reading holds if and only if SAT ∉ P), so
the posit carries no content beyond the value it names. This file also
contains Form 1's standard-axioms receipt (namespace `PNP.GENERAL`) before
the posit is declared — one file, two doors.

**Why both — the author's ruling.** Carry both. If a reader says the work is
only posit or premise grade, Form 1 is the answer, in the same record: the
passage from the act to the value is kernel-proved, theorem grade, in a
different vocabulary. If a reader wants the sentence standing alone, Form 2
gives it, with its one posit named in the open and measured to the value.
Neither form replaces the other.

**Deposits.** Git: Form 2 added in commit 3fad1f6f, on base 0e2568b.
Zenodo record 25055157 (DOI 10.5281/zenodo.25055157) carries both files in
one set; Form 2 was added in place on 11 December 2026, after a full
Lean 4.19.0 compile of its exact bytes passed clean (zero errors, zero
sorryAx).
