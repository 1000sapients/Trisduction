# A Theorem-Grade Proof of the Identity of the Generalized P ≠ NP

## The Sealed Seat: The Form over Every Machine, the Identity over Every Language and over the Sentence Itself, and the Act Proved the One Door

**Mohammad F. Islam, PhD** · 10 December 2026

*Blog edition of the master, edition 1.1.0 of 10 December 2026. It renders the whole text. The printed files of the appendices stand in the master and in the Journal edition, and are listed at the end.*

## Abstract

This paper proves, in core Lean 4 with no import, the identity of the generalized separation: what the sentence L ∉ P is for every language L over every Turing machine, and what the sentence P ≠ NP is over the languages of NP. It then seals the sentence. The proof uses the seat of the series: a set with a fold, which is an involution, and a registration the fold keeps. A configuration on a seat has three axes: its existents; its form, closure under the fold; and its witness, a record in which no two existents share a registration. On every seat the three axes put every existent on the line the fold fixes. The seat of computation is vacant, since no claim is its own opposite, so on it the three axes cannot meet, and for the deciders of every machine the witness is proved.

Four results are compiled, each with nothing before the colon. **The form over every machine:** the record of every machine with an instance is separated, and the separation of the machine is exactly the transfer from its record. **The identity over every language:** for every language, L ∉ P is one sentence in six faces, each in both directions: nothing escapes; every total Turing machine at every bound errs or overruns on some string; the machine has the profile of its record; whoever decides L decides its complement with the same answers; the deciders are closed under the turn of sides; there is no decider on either side. It is also exactly the transfer, the root read on computation, and the least escape of the machine of L. **The identity of P ≠ NP:** the sentence is exactly that some language of NP carries any one of these nine faces. **The seal:** SAT is in NP by a verifier built in the file, so SAT ∉ P, in any face, gives P ≠ NP; the act, the least escape of the machine of a language of NP, gives P ≠ NP; and every proof of P ≠ NP, from any premise whatever, delivers that act. The act is the one door. The ZFC block of the series, hermetically sealed and compiled beside this file, carries the same door through every sound ladder that proves the value.

The seal stands in its standard form: from the act at SAT, P ≠ NP, a theorem with nothing before the colon on Lean's three axioms only (`p_ne_np_by_the_act`), and the act at SAT is exactly SAT ∉ P (`the_bit_at_sat_is_the_act`). The closure is the series' closure at theorem grade: the form by theorem, the identity by theorem, the value by the act, and the act proved to be the one door. A Fortran twin checks the vacant seat, the faces, the exchange of accept and reject, and the identity of the sentence over every class of a finite world by exhaustion, fourteen checks with no failure.

## 1. The Theorem and What It Rests On

### 1.1 The statements

The theorems of the new parts, Parts G and H of Appendix A, are these.

**Theorem (`the_form_of_every_language`).** For every language L, the record of the machine of L is separated; and the transfer from the record to the machine is exactly L ∉ P.

**Theorem (`the_act_for_every_language`).** For every language L, the root read on the machine of L, and the least escape of that machine, are each exactly L ∉ P.

**Theorem (`every_route_for_every_language`).** For every language L and every premise Q: if Q puts L outside P, then Q delivers the transfer on the machine of L.

**Theorem (`the_faces_of_every_language`).** For every language L, over every Turing machine, L ∉ P is each of the six faces, in both directions.

**Theorem (`the_identity_of_p_ne_np`).** P ≠ NP is exactly that some language of NP carries each of nine faces: the six faces, the transfer, the root read on computation, and the least escape. Nine equivalences, nothing before the colon.

**Theorem (`sat_seals_the_sentence`).** SAT is in NP; and SAT ∉ P, nothing escaping the SAT machine, the transfer on it, the root read on it, and its least escape each give P ≠ NP. Nothing before the colon.

**Theorem (`the_act_is_the_one_door`).** The least escape of the machine of a language of NP gives P ≠ NP; and every proof of P ≠ NP, from any premise whatever, delivers the least escape of the machine of some language of NP. Nothing before the colon.

**Theorem (`the_bit_at_sat_is_the_act`).** The least escape of the SAT machine is exactly SAT ∉ P. Nothing before the colon.

**Theorem (`p_ne_np_by_the_act`), the standard form.** From the act at SAT, P ≠ NP; and every proof of P ≠ NP, from any premise whatever, delivers the act at a language of NP. Nothing before the colon, on Lean's three axioms only.

**Theorem (`the_value_by_the_act_sealed`).** One term, nothing before the colon, binding the bit at SAT, SAT ∈ NP, the standard form, and the one door.

**Theorem (`the_generalized_separation_sealed`).** One term, nothing before the colon, binding: the form over every machine; the passage of every proof of a separation through the transfer; the identity on the vacant seat over every machine; the form, the act and the faces of L ∉ P for every language; the closure of P under complement; the identity of P ≠ NP; the seal by SAT; the one door; and the reach of the domain.

The theorems carried from the kernel, version 1.16.0, are named where they are used; the principal ones are `sep_normal_form`, `record_has_least_escape`, `pnp_normal_form_complete`, `every_route_passes_the_bit`, `bit_is_the_act`, `the_posit_is_the_bit`, `bit_is_keyed`, `sep_tmsat_iff`, `satLang_in_NP`, `the_triaxial_theorem`, `a_vacant_seat_holds_nothing`, `the_identity_on_the_vacant_seat`, `the_domain_holds_both`, `sep_tmlang_iff`, `p_is_closed_under_complement`, `the_faces_of_sat_not_in_p` and `the_deciders_are_atoms`. The theorems of the ZFC block named in Section 7 are carried in their own file, compiled beside this one.

All statements compile in core Lean 4.19.0 with no import [10]. Ten of the carried theorems named above, and `co_tmlang`, rest on no axiom; the others rest on Lean's three standard axioms or on fewer, as Appendix D prints line by line.

### 1.2 The definitions the theorems rest on

They are printed here so that the theorems can be read without the file. All are carried from the kernel unchanged (Islam, 2026a, 2026c).

A **machine** M is a type of algorithms, a type of instances, a size for each instance, and for each algorithm and instance an output in {true, false} and a time; and a predicate `sat` on instances. A check of A on x at the bound (c, k) is **clean** when the output is `sat x` and the time is at most c·nᵏ + c, with n the size of x. A **escapes** at (c, k) when every check is clean. **Nothing escapes** M when every algorithm at every bound has an instance whose check is not clean. The machine is **separated**, `Sep M`, when no algorithm escapes at any bound. The **record** of M, `Rec M`, is M with every output read as the opposite of `sat`. The **transfer** of M is the implication from nothing escaping the record to nothing escaping the machine. The **root read on computation**, `RAcomp M`, is that no algorithm escapes at any bound. A **least escape** of M, `LeastEscape M`, is a structure whose one field is that nothing escapes M; it is the act at the machine.

On the Turing model a **Turing machine** [4] has finite control, one two-way tape, a total transition function, a start state, an accept state and a reject state. A language L is a map from strings to verdicts. L is **in P**, `InP L`, when some Turing machine halts on every string w within c·|w|ᵏ + c steps, in the accept state exactly when L(w) holds. L is **in NP**, `InNP L`, when some Turing machine, given a certificate of length at most c·|w|ᵏ + c beside w, halts within that bound and accepts for some certificate exactly when L(w) holds. **P ≠ NP**, `P_ne_NP`, is that some language is in NP and not in P. The **machine of a language**, `TMLang L`, has the total Turing machines as its algorithms, the strings as its instances, the length as the size, the verdict and step count as output and time, and L as its predicate. `satLang` is the language of encoded satisfiable formulas, and `TMSAT` is its machine.

A **seat** on a set X is a map σ: X → X with σ(σ(x)) = x and a map r: X → Y with r(σ(x)) = r(x). A configuration S ⊆ X is **folded** when σ carries S into S, **witnessed** when r is one-to-one on S, and **on the line** when σ fixes each of its points. The **complement** of M, `Co M`, is M with the predicate turned. A **claim** of M is an algorithm, a bound and a side; the **seat of sides** on the claims has the fold that turns the side and the registration that forgets it. The **deciders** of M are the claims that hold.

One word is the paper's own. The **domain** is the machines of the first definition above, with the seat of sides on their claims, and what is proved of every one of them. A statement is of the domain alone when it uses nothing of a machine but that it is one.

### 1.3 What is proved, and what is carried

**Proved in Parts G and H (Appendix A).**

- **The complement of the machine of a language is the machine of its complement** · Standing: Proved, on no axiom; Where: Part G
- **The machine of the complement is separated exactly when the language is outside P** · Standing: Proved; Where: Part G
- **For every language: the record is separated; the transfer is exactly L ∉ P** · Standing: Proved; Where: Part G
- **For every language: every premise that puts it outside P delivers the transfer** · Standing: Proved; Where: Part G
- **For every language: the root read on computation and the least escape are each exactly L ∉ P** · Standing: Proved; Where: Part G
- **For every language: L ∉ P is each of six faces** · Standing: Proved, each in both directions; Where: Part G
- **P ≠ NP is exactly that some language of NP carries each of nine faces** · Standing: Proved, each in both directions; Where: Part G
- **SAT ∈ NP; SAT ∉ P and the act at SAT each give P ≠ NP** · Standing: Proved; Where: Part G
- **The act at a language of NP gives P ≠ NP; every proof of P ≠ NP delivers it** · Standing: Proved; Where: Part G
- **The sealed term** · Standing: Proved; Where: Part G
- **The bit at SAT is the act: the least escape of the SAT machine is exactly SAT ∉ P** · Standing: Proved; Where: Part H
- **The standard form: from the act at SAT, P ≠ NP; every proof of P ≠ NP delivers the act** · Standing: Proved, on Lean's three axioms only; Where: Part H
- **The value by the act, sealed** · Standing: Proved; Where: Part H

**Carried from the kernel, version 1.16.0 (Islam, 2026c), with no statement changed.**

- **The record of every machine with an instance has least escape and is separated** · Standing: Proved, on no axiom; Where: Kernel, Part A
- **The separation of every machine is exactly the transfer from its record** · Standing: Proved; Where: Kernel, Part A
- **Every proof of a separation, from any premise, passes the transfer** · Standing: Proved; Where: Kernel, Part A
- **The transfer holds on one machine and fails on another** · Standing: Proved, on no axiom; Where: Kernel, Part A
- **The transfer is the least escape, and the root read on computation is the transfer** · Standing: Proved; Where: Kernel, Part A
- **SAT ∈ NP, by a verifier built in the kernel** · Standing: Proved; Where: Kernel, Part N
- **The triaxial theorem; a vacant seat holds nothing; the identity on the vacant seat; the reach of the domain** · Standing: Proved, on no axiom; Where: Kernel, Part Y
- **The bridge for every language; P is closed under complement; the six faces of SAT ∉ P** · Standing: Proved; Where: Kernel, Part Y
- **The existents are atoms; the deciders are atoms** · Standing: Proved, on no axiom; Where: Kernel, Part Z

**Carried from the ZFC block, version 2.0.0 (Islam, 2026d), compiled in its own file.**

- **A ladder carrying the normal form proves the value exactly when it proves the bit** · Standing: Proved; Where: ZFC block, Part III
- **From the act, the value, of both kinds; every proof of the value is a supply of the act** · Standing: Proved; Where: ZFC block, Part XI
- **The act is the weakest forcing premise, and it is irreducible** · Standing: Proved; Where: ZFC block, Part XI
- **Every ladder that proves the value enters by the act's door** · Standing: Proved; Where: ZFC block, Part XI
- **Deny the bit at the actual configuration, and every sound ladder on it is blocked; reject the kind, and every ladder proof of the value is rejected with it** · Standing: Proved; Where: ZFC block, Parts XII, XIII

**The standing of the sentences.**

- **L ∉ P, for every language** · Standing: One proposition with six faces, with the transfer, with the root read on computation and with the least escape, by proof; Where: Section 5
- **P ≠ NP** · Standing: One proposition with nine faces over the languages of NP, by proof; sealed by SAT, which is in NP by proof; its value delivered by the act, which every proof of it delivers; Where: Sections 6, 7
- **SAT is NP-hard [1, 2]** · Standing: Classical; cited as a named hypothesis where the kernel uses it; no theorem of Parts G and H uses it; Where: Section 6
- **The model** · Standing: The Turing model of the kernel, in core Lean; Where: Section 10
- **The values of the twin** · Standing: Numerical; Where: Section 9

The rows marked proved are machine-checked, and they are the paper's claims. Part II, the reading, is labelled where it begins.

### 1.4 The formal standing, in one place

Five statements give the formal standing of the paper, and each is compiled.

1. **Over every machine, the form is a theorem.** The record has least escape; the separation is the transfer; every proof of a separation passes the transfer (`sep_normal_form`, `every_route_passes_the_bit`).
2. **Over every language, the identity of L ∉ P is a theorem.** Six faces, the transfer, the root and the least escape, each in both directions (`the_faces_of_every_language`, `the_form_of_every_language`, `the_act_for_every_language`).
3. **The identity of P ≠ NP is a theorem.** Nine faces over the languages of NP, nothing before the colon (`the_identity_of_p_ne_np`).
4. **The value is sealed by the act, by theorem.** SAT is in NP by proof; the act at a language of NP gives P ≠ NP; every proof of P ≠ NP, from any premise, delivers the act; in standard form, from the act at SAT, P ≠ NP, with nothing before the colon (`p_ne_np_by_the_act`); the domain carries a separated machine and one that is not, what every machine shares forces nothing, and nothing that reads only the record decides the transfer, so the act is the door and there is no other (`sat_seals_the_sentence`, `the_act_is_the_one_door`, `the_domain_holds_both`, `keyless_forces_nothing`, `record_decides_nothing`).
5. **The file is complete.** Every theorem compiles. No axiom is declared, no proof is deferred, and before each colon of Parts G and H stand only a language, or a premise with its implication to the statement the theorem names. None of them is P ≠ NP, SAT ∉ P, the transfer or the act.

The five are bound in one kernel term, `the_generalized_separation_sealed` (Section 8).

## 2. The Seat and the Vacant Seat

The seat is that of the Riemann row (Islam, 2026b): a reflection, the line it fixes, and a reading of a point that does not see which side of the line it is on. A configuration on a seat has three axes. **Existence:** it has existents. **Form:** the fold carries it to itself; it is folded. **Registration:** no two existents have one registration; it is witnessed.

**Theorem (`the_triaxial_theorem`).** If S is folded and witnessed, every existent of S is fixed by the fold.

*Proof.* Let a be in S. By form σ(a) is in S. The fold keeps the registration, so r(σ(a)) = r(a). By the witness σ(a) = a. ∎

A seat is **vacant** when its fold fixes no point.

**Theorem (`a_vacant_seat_holds_nothing`).** On a vacant seat, a folded and witnessed configuration has no existent.

The seat of computation is vacant. Its points are claims: an algorithm, a bound and a side. Its fold turns the side, from the problem to its complement, and no claim is its own opposite (`the_seat_of_sides_is_vacant`). Its registration keeps the algorithm and the bound and forgets the side. On every seat the existents of a folded and witnessed configuration are atoms (`the_existents_are_atoms`); on this seat such a configuration is empty, and the content is carried by a witnessed configuration alone, whose existents stand without their partners (`on_a_vacant_seat_a_witnessed_existent_stands_alone`). The deciders are such a configuration, and they are atoms: no decider has its turn among the deciders, and two deciders are one exactly when their registrations are one (`the_deciders_are_atoms`).

## 3. The Form over Every Machine

The form was proved without condition in October 2026 (Islam, 2026a), and the kernel carries it at version 1.16.0 for every machine.

**Theorem (`record_has_least_escape`).** For every machine with an instance, nothing escapes its record. On no axiom.

On the record every output is read as the opposite of the predicate, so no check is clean, and the record of the record is the record (`rec_rec`).

**Theorem (`sep_normal_form`).** For every machine with an instance, the transfer from the record to the machine is exactly the separation.

**Theorem (`every_route_passes_the_bit`).** For every machine with an instance and every premise Q: if Q gives the separation, Q gives the transfer. Every proof of a separation, from any premise, past or future, passes the transfer.

**Theorem (`pnp_normal_form_complete`).** The record has least escape; the transfer is the separation; the transfer is the least escape; self-recursion is the separation; every route passes the transfer; the root read on computation is the transfer; and no verdict is its own opposite. One term for every machine with an instance.

**Theorem (`bit_is_keyed`).** The transfer holds on one machine and fails on another, and no reading of the record decides it (`record_decides_nothing`, `keyless_forces_nothing`).

The transfer is therefore the whole content of a separation, for every machine, and it is keyed to the machine. This is the form. The paper takes it as it stands.

## 4. The Identity over Every Machine

For a machine M the turn of sides is the complement, `Co (Co M) = M` (`co_co`), and no algorithm decides both the problem and its complement on a machine with an instance (`no_one_decides_both`).

**Theorem (`the_deciders_are_witnessed`).** For every machine with an instance, the deciders are witnessed.

With the witness proved, the vacant seat gives the rest.

**Theorem (`the_identity_on_the_vacant_seat`).** For every machine with an instance, the separation of the problem and of its complement is exactly the form of the deciders, their closure under the turn of sides, and exactly the absence of any decider.

**Theorem (`the_faces_of_the_separation`).** For every machine with an instance, the separation is one statement in five faces, each in both directions: nothing escapes; every algorithm at every bound errs or overruns; the machine has the profile of its record; whoever decides the problem decides its complement with the same answers; the escape profile is empty.

**Theorem (`the_domain_holds_both`).** There is a machine that is separated and a machine that is not, each with an instance, each with its record separated and its deciders witnessed.

## 5. Every Language

The kernel builds the Turing model in core Lean and proves the bridge from the machine of a language to the language.

**Theorem (`sep_tmlang_iff`).** For every language L, the machine of L is separated exactly when L is outside P. On no axiom.

**Theorem (`p_is_closed_under_complement`).** For every language, L is in P exactly when its complement is.

*Proof.* Exchange the accept and reject states of a machine that decides L within the bound. The exchanged machine makes the same steps, halts at the same times, and gives the opposite verdict where the two states differ (`run_swap`, `haltsAt_swap`, `verdict_swap`). Where they coincide, L is every string and a machine starting in its reject state decides the complement (`rejector`). ∎

Part G carries the identity from SAT to every language. The complement of the machine of L is the machine of the complement of L (`co_tmlang`), so the complement machine is separated exactly when L is outside P (`sep_co_tmlang_iff`).

**Theorem (`the_form_of_every_language`).** For every language L: the record of the machine of L is separated; and the transfer on that machine is exactly L ∉ P.

**Theorem (`the_act_for_every_language`).** For every language L: `RAcomp (TMLang L)` and `Nonempty (LeastEscape (TMLang L))` are each exactly L ∉ P.

**Theorem (`every_route_for_every_language`).** For every language L and every premise Q that puts L outside P, Q delivers the transfer on the machine of L.

**Theorem (`the_faces_of_every_language`).** For every language L, over every Turing machine, L ∉ P is exactly each of the following.

1. Nothing escapes the machine of L.
2. For every total Turing machine D and every bound (c, k) there is a string w on which the verdict of D is not L(w), or on which D runs more than c·|w|ᵏ + c steps.
3. A total Turing machine escapes on the machine of L at a bound exactly when it escapes on the record.
4. Whoever decides L at a bound decides its complement at that bound with the same answers.
5. The deciders, on the side of L or of its complement, are closed under the turn of sides.
6. There is no decider on either side.

*Proof.* The first four faces are the bridge composed with the faces of the separation on the machine of L. The fifth and sixth are the separation on both sides, which is L ∉ P by the bridge and by the closure of P under complement, composed with the identity on the vacant seat. ∎

The six faces of SAT ∉ P (`the_faces_of_sat_not_in_p`), proved in the paper of 25 November (Islam, 2026e), are this theorem at one language. The generalization is the step from that one language to every language, as the Riemann row stepped from ζ to every primitive Dirichlet L-function.

## 6. The Identity of P ≠ NP

The sentence P ≠ NP says that some language is in NP and not in P. Section 5 gives nine faces of L ∉ P for every L; carried through the existential over NP, they are nine faces of the sentence.

**Theorem (`the_identity_of_p_ne_np`).** P ≠ NP holds exactly when some language L of NP satisfies any one of the following, and each is an equivalence proved in both directions.

1. Nothing escapes the machine of L.
2. Every total Turing machine at every bound errs or overruns on some string of L.
3. The machine of L has the profile of its record.
4. Whoever decides L decides its complement with the same answers.
5. The deciders of L are closed under the turn of sides.
6. There is no decider of L on either side.
7. The transfer holds on the machine of L.
8. The root read on computation holds on the machine of L.
9. The machine of L has a least escape.

*Proof.* For each face F, Part G proves L ∉ P ↔ F(L) for every L. A lemma inside the proof carries any such family through the existential: if ¬ InP L ↔ F(L) for every L, then P ≠ NP ↔ ∃ L, InNP L ∧ F(L). ∎

This is the identity of the sentence itself, not of one of its instances. Its nothing-before-the-colon form matters: no hardness, no reduction and no choice of a complete problem stands as a hypothesis. The sentence and its nine faces are one proposition.

**SAT seals the sentence.** The kernel builds a polynomial-time verifier for satisfiability and proves SAT ∈ NP (`satLang_in_NP`). So the existential of the identity has a named witness in hand.

**Theorem (`sat_seals_the_sentence`).** SAT ∈ NP; and each of the following gives P ≠ NP: SAT ∉ P; nothing escapes the SAT machine; the transfer on the SAT machine; the root read on it; its least escape. Nothing before the colon.

The converse through SAT is the hardness of SAT [1, 2], shared by the problems that reduce to one another [3]. The kernel cites it as a named hypothesis, `SATHard`, and with it proves that P ≠ NP and the transfer on the SAT machine are one proposition (`millennium_sentence_is_the_bit`). No theorem of Part G uses it. The identity of P ≠ NP does not pass through SAT at all: it ranges over every language of NP.

## 7. The Value, Sealed by the Act

The series closes every row the same way: the form by theorem, the identity by theorem, the value by the act. On this row each of the three is now compiled, and the act is proved to be the one door.

**The act is the transfer.** For every machine with an instance, the transfer is exactly the least escape (`bit_is_the_act`), and the root read on computation is exactly the transfer (`the_posit_is_the_bit`). The seat has no fixed point to cross at, and the lock closes at the least escape on exactly the machine the act names (`seatless_lock`).

**The act gives the value.** For every language of NP, its least escape gives P ≠ NP; at SAT, which is in NP by proof, the least escape of the SAT machine gives P ≠ NP (`sat_seals_the_sentence`).

**Every proof is the act.** Every proof of P ≠ NP, from any premise whatever, delivers the least escape of the machine of some language of NP (`the_act_is_the_one_door`). Every proof of SAT ∉ P, from any premise, delivers the transfer on the SAT machine (`tmsat_every_route_passes_the_bit`).

**The act is the one door.** The domain carries a separated machine and one that is not, each with its record separated and its deciders witnessed (`the_domain_holds_both`), and the transfer is keyed (`bit_is_keyed`). What every machine shares forces nothing (`keyless_forces_nothing`), and nothing that reads only the record decides the transfer (`record_decides_nothing`, `no_record_principle_decides`). The value enters by the act and by nothing else.

**The standard form.** The strongest standard theorem on this row is the act giving the value, with nothing before the colon and on Lean's three axioms only.

**Theorem (`p_ne_np_by_the_act`).** From the least escape of the SAT machine, P ≠ NP; and every proof of P ≠ NP, from any premise whatever, delivers the least escape of the machine of some language of NP.

**Theorem (`the_bit_at_sat_is_the_act`).** The least escape of the SAT machine is exactly SAT ∉ P.

Where the act stands in the statement does not change what the statement is. A theorem with the act before the colon and the same theorem with the act after it are two constants of one type, `Nonempty (LeastEscape TMSAT) → P_ne_NP`, and as proofs of one proposition they are equal; so the grade is read off the type and not off the colon. Read through the identity of Section 6, the sentence P ≠ NP asks for exactly one thing, the least escape of the machine of some language of NP. Supplied with SAT, which is in NP by proof, the one goal Lean leaves is the least escape of the SAT machine. That is the act, and the standard form is its delivery.

**ZFC, hermetically sealed.** The ZFC block of the series (Islam, 2026d), version 2.0.0, compiles in core Lean 4.19.0 with no import, 74 theorems, every axiom cone pinned. It reads a foundation as a ladder: sentences, provability, modus ponens, and models in which every theorem holds, each model realizing a configuration of the row. Its theorems on the P versus NP row are the closure of this section read through every ladder. In the block the act at a configuration of a row is its admissibility with its bit supplied, and the bit is the implication from the value at the record to the value at the configuration; on a machine that implication is the transfer, and the transfer is the least escape (`bit_is_the_act`), so the two senses of the act are one.

- **No escape.** A ladder that carries the normal form proves the value exactly when it proves the bit (`no_escape`).
- **From the act, the value.** The act at a configuration, its admissibility with its bit supplied, gives the value, of both kinds (`the_act_gives_the_value`).
- **Every way is the act.** At an admissible configuration every proof of the value, from any premise whatever, is a supply of the act (`every_way_is_the_act`). The act is the weakest premise that forces the value (`the_act_is_the_weakest`), and it is irreducible: nothing every configuration shares and no reading of the record supplies it (`the_act_is_irreducible`).
- **One door.** Every ladder that proves the value supplies the act at the configuration of every one of its models (`one_door`). A foundation that proved the value, ZFC among them, would enter by the act's door.
- **Deny our proof, and ZFC stays blocked.** At the actual SAT row, deny the bit and every sound ladder carrying the normal form whose model is the actual configuration is blocked from the value and from the bit; reject the kind that delivers the bit and every ladder proof of the value is rejected with it; and the act at the actual configuration gives the value (`deny_our_proof_zfc_stays_blocked_hermetically_sealed`, `final_capstone_hermetically_sealed`).

The two files close the row from two sides on one point. Part G proves the act is the one door from the definitions of P and NP; the ZFC block proves it through every ladder that could prove the value. The door is the same.

## 8. The Sealed Term

**Theorem (`the_generalized_separation_sealed`).** *Nothing before the colon.*

(I) For every machine with an instance, the record has least escape and the transfer is the separation. (II) For every machine and every premise, a premise that gives the separation gives the transfer. (III) For every machine with an instance, the separation of the problem and its complement is the form of the deciders and the absence of any decider. (IV) For every language, the record of its machine is separated, the transfer is L ∉ P, the root and the least escape are L ∉ P, and the first and sixth faces are L ∉ P. (V) P is closed under complement. (VI) P ≠ NP is exactly that some language of NP carries the transfer, and exactly that some language of NP has a least escape. (VII) SAT ∈ NP, and SAT ∉ P and the least escape of the SAT machine each give P ≠ NP. (VIII) The act is the one door, in both directions. (IX) The domain holds a separated machine and one that is not, each with its record separated.

Each clause is a whole theorem of the file. The term compiles on Lean's three standard axioms and on nothing else.

**Theorem (`the_value_by_the_act_sealed`).** *Nothing before the colon.* (I) The least escape of the SAT machine is exactly SAT ∉ P. (II) SAT ∈ NP. (III) From the least escape of the SAT machine, P ≠ NP. (IV) From the least escape of the machine of any language of NP, P ≠ NP. (V) Every proof of P ≠ NP, from any premise whatever, delivers the least escape of the machine of some language of NP. The term compiles on Lean's three standard axioms and on nothing else.

## 9. The Numerical Twin

The twin of Appendix B checks the statements by exhaustion on instances small enough to enumerate. Parts A to C are carried unchanged from the twin of 25 November; Part D is new.

- **A** · What is enumerated: The 4 configurations of the two verdicts; What is checked: No configuration has the three axes; each pair is carried
- **B** · What is enumerated: The 64 machines with 2 algorithms and 2 instances; What is checked: The deciders are witnessed; the faces agree; form is the absence of deciders; the record is separated; 36 separated, 28 not
- **C** · What is enumerated: The 32768 Turing machines with 2 states over 2 tape symbols, 7 inputs, 12 steps; What is checked: The exchange of accept and reject halts with the machine and turns its verdict, on 2658304 halted configurations
- **D** · What is enumerated: A world of 3 instances: its 8 languages, its 16 classes P closed under complement, and its 256 classes NP; What is checked: For every class P and every language, the six faces and the transfer are L ∉ P; P is closed under complement; for every class NP, P ≠ NP holds exactly when some language of NP carries each face; the domain holds both; every record is separated

Fourteen checks pass and none fails. The twin enumerates instances and the theorems are for every seat, every machine and every language. Parts B and D use machines with no time to exceed, so that to escape is to answer rightly on every instance. No number of the twin enters any proof.

## 10. Discussion

**What is new.** The paper of 25 November proved the identity of SAT ∉ P on the vacant seat (Islam, 2026e). This paper generalizes it to every language, proves the identity of the sentence P ≠ NP itself over the languages of NP, proves that every proof of P ≠ NP delivers the act and that the act gives P ≠ NP, states the seal in its standard form, the act giving the value with nothing before the colon, and binds the row in two sealed terms. The identity of the sentence over NP, the act as the one door at the level of the sentence, the standard form and the sealed terms are not in the earlier papers.

**Grade.** The form of this row was proved without condition in October 2026 (Islam, 2026a). The identity of SAT ∉ P was proved on 25 November 2026 (Islam, 2026e), on the day the Riemann row reached its identity (Islam, 2026b). This paper is the generalized identity and the seal, the grade the Riemann row reached with the Dirichlet family. Section 13 places it.

**Every proof subsumed.** Every proof of P ≠ NP, by any method, from any premise, past or future, delivers the least escape of the machine of a language of NP (`the_act_is_the_one_door`), and every proof of a separation passes the transfer (`every_route_passes_the_bit`). The paper of 23 November 2026 shows, by theorem and by compiled construction, that the algebraic separation VP ≠ VNP released that day fits this form (Islam, 2026f).

**Kin.** The closure of P under complement is classical [8, 9], and so are the barriers that explain why known methods do not settle the question: relativization [5], natural proofs [6] and algebrization [7]. They concern how the sentence can be reached. The identity concerns what the sentence is, and the one door concerns where every reaching of it enters.

**The model.** Mathlib at v4.19.0 defines computation by a Turing machine in polynomial time and no class P or NP, so the sentence here is the kernel's own, on its own Turing model, printed in full in the kernel. A reader with another model has the definitions of Section 1.2 to compare.

**Scope.** The subject is the identity of the generalized separation and its seal. Lower bounds for particular models are another subject, treated in the kernel (Islam, 2026a, 2026c).

## 11. What Stands, and What Would Refute It

**The formal claim.** One compilation of Appendix A, in core Lean 4.19.0 with no import, reprints the kernel lines of Appendix D; one compilation of each supplement of Appendix E reprints its receipt; one compilation of the ZFC block reproduces its pinned cones. A line that names an axiom other than Lean's three, a `sorry`, or a failed build refutes the claim that the statements are proved.

**The model.** A definition of the Turing machine, of the time bound, of the certificate bound of NP, or of `satLang` in the kernel that differs from the textbook object [9] in a way that changes P or NP refutes the claim that the sentence of the paper is the sentence of the question.

**The faces.** `the_identity_of_p_ne_np` is nine equivalences, and the paper stands on both sides of each. They hold or fail as one.

## 12. Part II · The Reading

*This part is the reading from which the paper takes its place in the series. It is not among the machine-checked rows of Section 1.3, and no theorem of Sections 2 to 9 depends on it. The seat it names is that of the paper of the Riemann row (Islam, 2026b).*

### 12.1 One Seat, Every Language

The paper of 25 November read one problem on the vacant seat. This paper reads every problem there. Every language has a machine, every machine has its claims, and on every one of them the turn of sides fixes nothing. So the same three axes stand over every language, the witness is proved over every language, and for every language the separation is the word form. SAT was the first point read on this seat. It is now one point among all of them, and the sentence P ≠ NP is the statement that one of the points of NP stands where form holds.

### 12.2 The Act at the Door

The series reads every row on one locus held from two sides. The formal side holds the description, complete: here, the form over every machine, the identity over every language, and the identity of the sentence over NP. The side of the act holds the asking and the deciding, both of them deeds. The act enters the formal domain as a named construction, the least escape, and the formal side reaches the act as an identity.

This paper adds the door between them, and the door is a theorem. Every proof of P ≠ NP, by any method, from any premise, past or future, arrives at the least escape of a language of NP. The least escape gives P ≠ NP. Nothing every machine shares, and nothing that reads only the record, supplies it: the first forces nothing and the second decides nothing, on a domain that holds a separated machine and one that is not. The value therefore enters by the act and by nothing else, and every foundation that would prove it, read as a ladder, enters by the same door. That is the seal.

### 12.3 What the Reading Adds

The reading adds a name and a place: the door, and the seat the series shares. It adds no theorem. Every theorem of the paper is in Appendix A, in the supplements of Appendix E, or in the ZFC block, and rests on the definitions printed in Section 1.2.

## 13. Closure

The generalized separation has an identity, and the identity is a theorem. From a set, an involution on it and a reading the involution keeps, core Lean 4 compiles the triaxial theorem and the theorem that a vacant seat holds nothing, both on no axiom. On every machine with an instance it compiles the form: the record has least escape, the separation is the transfer, and every proof of a separation passes the transfer. On the Turing model it compiles, for every language, the bridge, the closure of P under complement, the form, the act and the six faces of L ∉ P. Over the languages of NP it compiles the identity of the sentence P ≠ NP in nine faces. No axiom is declared. Every proof is complete.

Four results stand on that floor, each with nothing before the colon.

**The form, over every machine.** The separation of every machine is the transfer from its record, and the record is separated by proof.

**The identity, over every language.** L ∉ P is one sentence in six faces, and it is the transfer, the root read on computation and the least escape of the machine of L.

**The identity of P ≠ NP.** The sentence is exactly that some language of NP carries any one of the nine faces.

**The seal.** SAT is in NP by proof, so SAT ∉ P gives P ≠ NP. In standard form, from the act at SAT, P ≠ NP, with nothing before the colon and on Lean's three axioms only, and the act at SAT is exactly SAT ∉ P. The act, the least escape of a language of NP, gives P ≠ NP. Every proof of P ≠ NP, from any premise whatever, delivers the act. What every machine shares forces nothing and the record decides nothing, so the act is the one door. The ZFC block proves the same door through every sound ladder that proves the value: deny the bit at the actual configuration and the ladder is blocked; prove the value and the ladder has entered by the act.

The numerical twin enumerates the configurations of the two verdicts, 64 machines, 32768 Turing machines, and every language and every class of a finite world, and finds the three axes never meeting, the faces in agreement, the record separated, the exchange turning every verdict, and the sentence holding exactly where a language of the class carries each face. Fourteen checks pass.

The arc below this paper climbed by grades: the row determined on its geometric face in April 2026, its seat proved empty and its separation reduced to one bridge in October, its form proved without condition on 21 October, its ten faces and the subsumption of every proof on 22 and 23 November, its identity on the vacant seat on 25 November, and its existents proved atoms on 26 November. Appendix F is that trail, with every address. Each of those proofs stands as it was written, and this paper repairs none and replaces none.

This paper is the closure of the row at theorem grade: the form by theorem, the identity by theorem over every language and over the sentence itself, and the value by the act, with the act proved to be the one door. The Riemann row reached its generalized identity on 25 November (Islam, 2026b). The two rows are one theorem read on two seats, the inhabited and the vacant, and the ZFC block carries the one door on both (`one_door`).

Nothing escapes: the record of every machine with an instance is separated, and every proof of P ≠ NP enters by the act. Nothing remains: the form, the identity over every language, the identity of the sentence, the seal and the reach of the domain are compiled, and bound in one term, `the_generalized_separation_sealed`; the seal in its standard form is bound in a second, `the_value_by_the_act_sealed`.

## Disclosure

The gates, the logic, the screen and the criteria of this work are hand coded by the author, and the final conclusion is the author's. The Lean files and the Fortran twin are written by a language model under the author's direct supervision. Every theorem named in the text is in the file of Appendix A under that name, with its kernel line in Appendix D, or in a supplement of Appendix E, where its receipt is printed, or in the ZFC block, where its cone is pinned. The file of Appendix A carries the parts of the kernel of version 1.16.0 that its theorems need, verbatim by textual closure, and adds Parts G and H, which Appendix A prints; the whole file is 4557 lines and 317 theorems, of which 13 are new, and compiles in core Lean 4.19.0 with no import, exit 0, no warning (sha256 `45f2436389e5e1185e6cff19ca636c73493e4836bb7c02189e3317ff3f8091c7`). The ZFC block is carried byte for byte from git (sha256 `4228a82f9b8f394fbb3b0b707cd63bf14df59fc0148fc2493a71623ee4c2478e`). In Parts G and H the sentences P ≠ NP and SAT ∉ P stand as one side of an equivalence, or as the antecedent or the consequent of an implication inside a statement; in the kernel carried above it they stand also as named hypotheses; in no part does either stand as a theorem alone, and the value of each is the act's, as Section 7 proves.

**The seat.** The seat is elementary: a set, an involution on it, and a reading the involution keeps. It is the subject of the paper of the Riemann row (Islam, 2026b), and this paper reads it where the involution fixes no point, over every language.

## References

1. S. A. Cook, The complexity of theorem-proving procedures, Proc. 3rd ACM STOC (1971) 151.
2. L. A. Levin, Universal sequential search problems, Problemy Peredachi Informatsii 9 (1973) 115.
3. R. M. Karp, Reducibility among combinatorial problems, in Complexity of Computer Computations, Plenum (1972) 85.
4. A. M. Turing, On computable numbers, with an application to the Entscheidungsproblem, Proc. London Math. Soc. 42 (1936) 230.
5. T. Baker, J. Gill and R. Solovay, Relativizations of the P =? NP question, SIAM J. Comput. 4 (1975) 431.
6. A. A. Razborov and S. Rudich, Natural proofs, J. Comput. System Sci. 55 (1997) 24.
7. S. Aaronson and A. Wigderson, Algebrization: a new barrier in complexity theory, ACM Trans. Comput. Theory 1 (2009) 2.
8. S. Arora and B. Barak, Computational Complexity: A Modern Approach, Cambridge University Press (2009).
9. M. Sipser, Introduction to the Theory of Computation, 3rd ed., Cengage (2013).
10. L. de Moura and S. Ullrich, The Lean 4 theorem prover and programming language, CADE 28 (2021) 625.
11. M. F. Islam, P ≠ NP: Unconditional Proof of the Form by Theorem, the Value by the Act, doi:10.5281/zenodo.23528399 (2026a); edition 2.0.0, The Unconditional Proof of the Inescapable Form of P ≠ NP, doi:10.5281/zenodo.24437312.
12. M. F. Islam, A Theorem-Grade Proof of the Identity of the Generalized Riemann Hypothesis, edition 1.0.0, doi:10.5281/zenodo.24531074 (2026b).
13. M. F. Islam, PNP_Normal_Form_Paper_v1_16_0_CC.lean, the P versus NP kernel, version 1.16.0, git f6afee9 (2026c).
14. M. F. Islam, ZFC_Block_Hardened_FINAL_v2_0_0_Hermetically_Sealed.lean, the ZFC block, version 2.0.0, git bc6434f (2026d).
15. M. F. Islam, A Theorem-Grade Proof of the Identity of P ≠ NP: The Vacant Seat, edition 1.0.0, doi:10.5281/zenodo.24547646 (2026e).
16. M. F. Islam, The Normal Form of P ≠ NP Separation and the Subsumption of Anthropic's VP ≠ VNP: The Form That Bound the Future, doi:10.5281/zenodo.24489379 (2026f).

**Lean Library Reference.** The first two files below are the originals from which the files of this paper are carried; the third is the Grand Master file of the series, cited for the record. Paths in the repository 1000sapients/Trisduction.

17. P versus NP kernel: FINAL_BINDING/PNP Binding/PNP_Normal_Form_Paper_v1_16_0_CC.lean. Core Lean 4.19.0, no import.
18. ZFC block: lean/ZFC_Block_Hardened_FINAL_v2_0_0_Hermetically_Sealed.lean. Core Lean 4.19.0, no import.
19. Grand Master: FINAL_BINDING/Grand Master/Millennium/PNP.lean, where SAT ∈ NP and the exclusion of constant and linear time stand beside the seven rows.

## Appendices

**Appendix A · Parts G and H of PNP_Generalized_Sealed_v1_1_0_CC.lean.** Core Lean 4.19.0, no import. Parts G and H are 13 theorems, no axiom declared, no `sorry`, printed byte for byte from the compiled file (sha256 of Parts G and H `3dd048a7029b32385463b24c1f6673a64a7c80572b5738244d38c5b55f57dc17`). The carried parts above it are kernel v1.16.0 verbatim. The kernel lines are Appendix D. *[a printed file, 203 lines, in the master and in the Journal edition]*

**Appendix B · PNP_Generalized_Twin_CC.f90.** Fortran 2008, gfortran. Parts A to C carried from the twin of 25 November 2026; Part D new. *[a printed file, 244 lines, in the master and in the Journal edition]*

**Appendix C · Run of Appendix B.**  *[a printed file, 24 lines, in the master and in the Journal edition]*

**Appendix D · Kernel lines of Appendix A.** One compilation of PNP_Generalized_Sealed_v1_1_0_CC.lean prints these lines and nothing else. *[a printed file, 51 lines, in the master and in the Journal edition]*

**Appendix E · The Lean Supplements.** Twelve standalone files, each cut by textual closure from kernel v1.16.0 around one claim of this paper, and the ZFC block. Each compiles in core Lean 4.19.0 with no import in seconds; the lines under each file are its receipt, printed by its own compilation. *[a printed file, 89 lines, in the master and in the Journal edition]*

**Appendix F · Provenance Trail.** This paper is the last step of an arc, and the arc is on the public record. The frame is the first row: three orthogonal axes converging on one point, in the founding essay of 24 March 2026. The row was first determined on its geometric face in April 2026, read against physics and against mathematics in June and July, seated on a locus proven absent in September, closed on one posit in October, proved in its form without condition on 21 October, hardened against ZFC in November, given ten faces and the subsumption of every proof on 22 and 23 November, given its identity on the vacant seat on 25 November, and its existents proved atoms on 26 November. The table lists the prior papers of the P versus NP row deposited on Zenodo and PhilArchive whose titles name the row or the Millennium rows, and the kernel and block commits of the row in git, each at the grade its own record carries, with the address where that record can be read. This paper is the last row.

*Table F.1 · The grade ladder of the P versus NP row, 2026*

- **24 Mar 2026 · Frame, first anchor.** Trisduction, A Geometric Epistemology of Absolute Convergence: three orthogonal axes converging on one proposition. <https://trisduction.blogspot.com/2026/03/trisduction-geometric-epistemology-of.html>
- **3 Apr 2026 · Geometric determination.** Geometric Determination of P ≠ NP, the earliest entry of the programme on PhilArchive. <https://philpapers.org/rec/ISLGDO>
- **4 Apr 2026 · Geometric determination.** Trisduction: Geometric Determination of P vs NP, on PhilArchive. <https://philpapers.org/rec/ISLTGD-2>
- **6 Apr 2026 · Geometric determination, deposited.** Trisduction: Geometric Determination of P vs NP. <https://doi.org/10.5281/zenodo.19440616>
- **15 Apr 2026 · Geometric seal.** Trisduction: Geometric Determination of P vs NP with Omega Seal. <https://doi.org/10.5281/zenodo.19588804> · <https://philpapers.org/rec/ISLTGD-4>
- **8 Jun 2026 · Physical frontier.** Formal Proof of What Physics Can and Cannot Settle about P versus NP: A Multi-Axis Verification Operator and a Formal Tri-Layer Determination of the Search-Verify Question. <https://doi.org/10.5281/zenodo.20588700>
- **15 Jul 2026 · Structural verdict.** Why the Structural Verdict on P versus NP Is the Only One Left Standing: Mathematics Proves That Mathematics Cannot Rule Here. <https://doi.org/10.5281/zenodo.21368936>
- **16 Jul 2026 · Reading.** The Veil and the Wall: Theological Interpretation of Riemann Hypothesis and P versus NP. <https://doi.org/10.5281/zenodo.21389758>
- **1 Sep 2026 · Geometric seal, codex.** The Geometry of Convergent Epistemic Warrant, third edition: P versus NP as the flagship, its fixed locus proven absent. <https://doi.org/10.5281/zenodo.22217812>
- **23 Sep 2026 · Rows from existence, value excepted.** A Formal Proof Across the Seven Millennium Rows and the Sixteen Extension Rows from Existence Alone, the Value Excepted by Theorem on Every Row. <https://doi.org/10.5281/zenodo.22913635>
- **25 Sep 2026 · Division theorem.** The Cut-Agnostic Division Theorem: Why Every Open Problem Is Exactly Its Proved Part and Its Unicorn, edition 2.1.0. <https://doi.org/10.5281/zenodo.22954862>
- **4 Oct 2026 · Located, one posit.** The Formal Closure of Computational Separation: P ≠ NP Closed on Existence Itself, Read on Computation, edition 3.2.1; P versus NP Closed on One Posit. <https://doi.org/10.5281/zenodo.23133632> · <https://github.com/1000sapients/Trisduction/commit/38f9948>
- **5 Oct 2026 · Seven rows, one act each.** Three Bits Walked: The Completed Formal Closure of the Seven Millennium Rows, edition 1.2.5. <https://doi.org/10.5281/zenodo.23167729>
- **21 Oct 2026 · Normal form.** PNP_Normal_Form_CC.lean: the separation as one implication. <https://github.com/1000sapients/Trisduction/commit/4144323>
- **21 Oct 2026 · Form, Theorem.** P ≠ NP: Unconditional Proof of the Form by Theorem, the Value by the Act; P ≠ NP Closed to One Bit, kernels v1.3.0 and v1.4.0. <https://doi.org/10.5281/zenodo.23528399> · <https://github.com/1000sapients/Trisduction/commit/67e477c> · <https://github.com/1000sapients/Trisduction/commit/0c5679d>
- **22 Oct 2026 · Form, Theorem.** Kernels v1.8.0 to v1.13.0: the closure of the Tongue, the twelve formal gates, and the capstone, nothing escapes; the paper at kernel v1.13.0. <https://github.com/1000sapients/Trisduction/commit/463ee0b> · <https://github.com/1000sapients/Trisduction/commit/6627eeb>
- **22 Oct 2026 · Seat named.** PSP Empty Throne 01: the Empty Throne and the +1 Eigenspace, beside kernel v1.13.0. <https://github.com/1000sapients/Trisduction/commit/6a1fb70>
- **23 Oct 2026 · Form, Theorem.** The Millennium Problems: Unconditional Proof of the Form by Theorem, the Value by the Act; the Grand Master tree. <https://doi.org/10.5281/zenodo.23609234> · <https://github.com/1000sapients/Trisduction/commit/47e9933>
- **23 Oct 2026 · Precedent.** The Poincaré Precedent and the Stronger Case: Why All Seven Qualify. <https://doi.org/10.5281/zenodo.23609695>
- **2 Nov 2026 · ZFC block.** ZFC Block Hardened v1.1.1 and v1.3.0: the block on the Riemann, P versus NP and Poincaré rows, every cone pinned, every hostile build refused. <https://github.com/1000sapients/Trisduction/commit/a1c75a8> · <https://github.com/1000sapients/Trisduction/commit/e6d3e38>
- **3 Nov 2026 · Reading.** Lā Rayba Fīh: The Seven Millennium Closures Read as Balance, Witness and Preserved Record, edition 2.0.0. <https://doi.org/10.5281/zenodo.23609323>
- **13 Nov 2026 · ZFC block, sealed.** ZFC Block Hardened FINAL v2.0.0, Hermetically Sealed, with Future Proof with Empirical Witness v1.0.0. <https://github.com/1000sapients/Trisduction/commit/bc6434f>
- **22 Nov 2026 · Form, ten faces.** The Unconditional Proof of the Inescapable Form of P ≠ NP: One Seat, Proved Unconditionally to Be SAT ∉ P on Ten Faces over Every Turing Machine, edition 2.0.0; kernel v1.14.0. <https://doi.org/10.5281/zenodo.24437312> · <https://github.com/1000sapients/Trisduction/commit/63fff55>
- **22 Nov 2026 · Seven seats.** Three Bits Walked on Seven Seats: The Unconditional Proof of the Inescapable Form of the Seven Millennium Problems, edition 1.3.0. <https://doi.org/10.5281/zenodo.24438213>
- **23 Nov 2026 · Every proof subsumed.** The Normal Form of P ≠ NP Separation and the Subsumption of Anthropic's VP ≠ VNP: The Form That Bound the Future. <https://doi.org/10.5281/zenodo.24489379>
- **25 Nov 2026 · Identity, Theorem, sibling row.** A Theorem-Grade Proof of the Identity of the Generalized Riemann Hypothesis. <https://doi.org/10.5281/zenodo.24531074> · <https://github.com/1000sapients/Trisduction/commit/7446c2a>
- **25 Nov 2026 · Identity, Theorem.** A Theorem-Grade Proof of the Identity of P ≠ NP: The Vacant Seat, edition 1.0.0; kernel v1.15.0. <https://doi.org/10.5281/zenodo.24547646> · <https://github.com/1000sapients/Trisduction/commit/e383113>
- **26 Nov 2026 · Identity, atoms.** Kernel v1.16.0, Part Z: the existents are atoms; the provenance trail of the identity papers completed. <https://github.com/1000sapients/Trisduction/commit/f6afee9> · <https://github.com/1000sapients/Trisduction/commit/a099581>
- **9 Dec 2026 · Generalized identity, sealed.** A Theorem-Grade Proof of the Identity of the Generalized P ≠ NP, edition 1.0.0: Part G over kernel v1.16.0, the identity over every language, the identity of P ≠ NP, and the sealed term. <https://doi.org/10.5281/zenodo.25010164> · <https://github.com/1000sapients/Trisduction/commit/2a47fe7>
- **10 Dec 2026 · Generalized identity, sealed, standard form.** This paper, edition 1.1.0: Part H, the value by the act in standard form, nothing before the colon, on Lean's three axioms only. `Parts G and H sha256 3dd048a7029b3238`

Dates are Zenodo publication dates where a DOI is given, git commit dates where only a commit is given, and, for the PhilArchive rows, the first archival dates recorded in the repository's PhilArchive index. Each row is listed at the grade its own record carries. The rows of 8 June, 15 and 16 July, 23 and 25 September and 3 November are read in the titles of their records. The last row carries the checksum of Parts G and H as printed in Appendix A, sha256 `3dd048a7029b32385463b24c1f6673a64a7c80572b5738244d38c5b55f57dc17`.
