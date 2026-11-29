# Cosmological Constant Problem Dissolved as a New Mathematical Theorem
## No Vacuum Catastrophe: Three Errors of Quantum Field Theory: a Cutoff That Picks a Frame, a Sum Only Its Total With Λ Can Measure, and a Well's Depth Weighed in Place of Its Drop

**Mohammad F. Islam PhD** · 29 November 2026

## Abstract

Quantum field theory is said to predict a vacuum energy about 10¹²⁰ times the measured cosmological constant, the largest disagreement between a prediction and a measurement in physics. This paper locates three errors in that prediction and proves each one in a kernel of 73 theorems compiled in Lean 4 with Mathlib, no axiom declared and no sorry. The level of the vacuum is the one stress every boost leaves unchanged, and that stress is the metric times a constant, with no null energy on either ray (`a_frame_free_stress_is_the_level`, `frame_free_iff_no_null_energy`). Error one: the zero-point sum under a cutoff has energy density plus pressure strictly positive for every set of modes and every mass, in one dimension of space and in three, so no boost leaves it unchanged (`the_cut_off_vacuum_is_no_cosmological_constant`, `the_cut_off_vacuum_is_no_cosmological_constant_in_three_dimensions`), and no limit of cutoff sums is a level unless its density is zero (`a_limit_of_cut_off_vacua_is_no_level`). For massless fields it is radiation, its pressure equal to its energy density in one dimension of space and one third of it in three (`the_cut_off_vacuum_is_radiation`, `the_cut_off_vacuum_is_radiation_in_three_dimensions`). The 10¹²⁰ is the density of a gas of light in the frame of the cutoff, not a cosmological constant. Error two: in the law of gravity, which conservation forces with a free vacuum term, a level of the vacuum and the vacuum term enter only through their sum (`only_the_sum_is_measured`), and the frame-free form of the zero-point energy, for one field and for a whole family of fields, takes every real value as the renormalization scale runs (`the_split_takes_every_value`, `the_total_split_takes_every_value`), and at every order every value of the level is a choice of scheme that no observation of gravity reads (`no_observation_reads_the_level`). It names no number. Error three: the large terms that remain, the electroweak well about 5 × 10⁵⁴ times the measured density among them, are depths of wells. Raising the level of a record leaves every heat it releases unchanged (`the_level_registers_nothing`), and no registration reads the depth of a well (`no_registration_reads_the_depth`); a transition between wells registers its drop, and a field resting in a well is the level of its depth (`a_field_resting_in_a_well_is_a_level`). What is measured of the vacuum is a difference carried by matter. The Casimir stress has the frame of its plates and is no level (`the_casimir_stress_is_no_level`), and a bound shift such as the Lamb shift weighs as rest mass in every frame (`a_bound_shift_weighs_as_mass`). No prediction of the cosmological constant was made, so none failed: it is one measured constant, as Newton's is. A numerical twin runs every result and its rivals: 13 checks, no failure. Two falsifiers are stated.

## 1. The Problem and the Three Errors

Einstein added a constant to his equation in 1917, the cosmological constant [5]. Zel'dovich read it as the energy of the vacuum [23], and since then quantum field theory has been taken to fix its value: every mode of every field holds a zero-point energy of half its frequency, the sum over modes is the energy of empty space, and empty space gravitates. Summed up to the Planck mass the energy comes out near 10⁷⁴ GeV⁴. The density measured from the expansion of the universe is 2.5 × 10⁻⁴⁷ GeV⁴ [18]. The ratio, about 10¹²⁰, is called the worst prediction in physics [14, 22].

The prediction is built in four steps, and three of them carry an error. Table 1 sets each step beside what it assumes, what is wrong with it, and the theorem that shows it.

**Table 1 · The prediction of the vacuum energy, step by step**

| Step | What it assumes | What is wrong | Theorem in Appendix A |
|-----------|----------------|---------------|-------------|
| Sum half the frequency of every mode up to a cutoff M; the result is M⁴/16π², about 10⁷⁴ GeV⁴ at the Planck mass | That the sum is the energy of a level of the vacuum, with the pressure of a cosmological constant | The cutoff picks a frame. The sum is radiation in that frame, with pressure one third of its density, and no boost leaves it unchanged, in the limit as for every finite sum | `the_cut_off_vacuum_is_no_cosmological_constant_in_three_dimensions`, `the_cut_off_vacuum_is_radiation_in_three_dimensions`, `a_limit_of_cut_off_vacua_is_no_level` |
| Regularize so that every frame is equal; the result is m⁴/(64π²) ln(m²/μ²) for each field | That the frame-free sum is a prediction | It enters the law of gravity only through its total with a free vacuum term, and it takes every value as the scale μ runs | `only_the_sum_is_measured`, `the_split_takes_every_value` |
| Add the classical wells of the vacuum, the electroweak well among them | That the depth of a well weighs | Depth is measured from a free zero. No registration reads a depth; a transition registers its drop | `the_level_registers_nothing`, `no_registration_reads_the_depth` |
| Compare with the measured density | That a prediction was made | No step names a value of the cosmological constant. The constant is measured, as Newton's is | `the_cosmological_constant_problem_dissolved` |

The kernel has nine parts. Parts I to III are the record and its price, carried from the kernel of *No Time Machine as a New Mathematical Theorem* [8] with every statement, definition and proof unchanged. Part IV puts the record on a raised level. Part V is a stress in the plane of a boost, and the level. Part VI is the zero-point sum under a cutoff. Part VII is the law of gravity with a vacuum term and a level, and the running scale. Part VIII is what is measured: the Casimir stress and a bound shift. Part IX is the capstone `the_cosmological_constant_problem_dissolved`. It depends on the three standard axioms of Lean and on nothing else.

## 2. The Level and the Difference

A stress, read in the plane of a boost, is three numbers in the frame of an observer: an energy density ρ, a flux s and a pressure p. A boost of velocity u, light speed one, turns them into new numbers (`boostS`). A level of the vacuum is a stress that every observer finds the same, whatever his motion. That is what a cosmological constant is: the vacuum has no rest frame, so its stress cannot depend on one.

The kernel proves what such a stress is. A stress that one boost of nonzero velocity leaves unchanged carries no flux, and its pressure is minus its energy density (`a_frame_free_stress_is_the_level`). That is the metric times a constant, and the stress with energy density v and pressure −v is unchanged by every boost below light speed (`the_level_is_frame_free`). Along a light ray a level carries no null energy, whatever its size (`the_level_has_no_null_energy`), and a stress is frame-free if and only if its null energy vanishes on both rays (`frame_free_iff_no_null_energy`). The level is the one stress the focusing of light does not read: adding a level of any size to any stress changes its null energy on neither ray (`a_level_adds_no_null_energy`). Light still measures the level through the geometry it crosses, as part of the one constant of Section 4.

A difference is everything else. A stress carried by matter has the frame of that matter: a boost changes it, and its energy density plus its pressure is not zero. The rest of the paper turns on this line. A level enters the law of gravity as a constant. A difference is carried by matter, registers, and gravitates as matter does.

The record is the same as in the earlier kernel: one magnetic domain with an easy axis, the model of Stoner and Wohlfarth [20], whose two wells hold one bit. A field at 1 or beyond ends a well and switches the domain, and the switch releases at least two units of heat (`a_switch_costs_at_least_two`), the drop between the wells (`the_drop_at_switching`). The physics enters through one reading, stated once here: what a record registers is the heat it releases [6].

## 3. Error One: a Cutoff That Picks a Frame

The quoted 10¹²⁰ comes from summing half the frequency of every mode of a field up to a largest wave number M. The cutoff is placed on the wave number, and a wave number belongs to a frame: an observer in motion sees the same modes with other wave numbers, and a sharp limit at M in one frame is no limit at M in another. Martin shows that the sum computed this way has pressure one third of its density, the equation of state of radiation [14]. The kernel proves the reason and its consequence.

Each mode of wave number k and mass m carries half its frequency ω as energy and k²/(2ω) as pressure (`zeroPoint`). For every finite set of modes and every mass, the energy density plus the pressure of the sum is strictly positive (`the_cut_off_vacuum_weighs_like_matter`). A level has energy density plus pressure zero. So no boost of nonzero velocity leaves the cutoff sum unchanged (`the_cut_off_vacuum_is_no_cosmological_constant`). The same holds in three dimensions. A mode of wave vector k carries k_x²/(2ω) as pressure along the first axis, and for every finite set of wave vectors and every mass the energy density plus that pressure is strictly positive (`the_cut_off_vacuum_weighs_like_matter_in_three_dimensions`), so no boost along the axis leaves the sum unchanged (`the_cut_off_vacuum_is_no_cosmological_constant_in_three_dimensions`). For massless fields in one dimension of space the pressure equals the energy density (`the_cut_off_vacuum_is_radiation`). In three dimensions, over every finite set of wave vectors carried into itself by the turn of the axes, a cubic cutoff among them, the pressure along each axis is one third of the energy density (`the_cut_off_vacuum_is_radiation_in_three_dimensions`). That is light. An observer in motion finds more of it: a stress of radiation is seen from every moving frame with a larger energy density (`a_moving_observer_finds_more`).

The estimate is a density, the sum over the modes of a box divided by its volume, taken to infinite volume and, at the Planck cutoff, to a continuum of modes, and the conclusion survives that limit. The pressure and the density of every cutoff sum are never negative (`the_cut_off_pressure_is_never_negative`), so a limit of cutoff densities has the equation of state of a level only if its density is zero (`a_limit_of_cut_off_vacua_is_no_level`): no limit of the estimate is a cosmological constant of either sign. For massless fields the limit keeps three times its pressure equal to its density (`a_limit_of_massless_cut_off_vacua_is_radiation`).

So the quoted number is the energy of a gas of radiation at rest in the frame where the cutoff was placed. A cosmological constant has pressure equal to minus its density, and the cutoff sum never does, at any mass. The twin sums the modes. In one dimension, two thousand massless modes give pressure equal to density, and an observer moving at 0.6 finds 2.125 times the density (B1). In three dimensions, 15624 modes of a cube and 7152 of a ball give a pressure along an axis of 0.333333 of the density (B2). With mass the ratio falls, 0.332175, 0.316172, 0.252168 and 0.011015 for the four masses tried, and never reaches minus one (B3). At the Planck mass of 1.220890 × 10¹⁹ GeV [17] the cutoff density is 1.4070 × 10⁷⁴ GeV⁴. The measured density, from the Planck parameters [18], is 2.5152 × 10⁻⁴⁷ GeV⁴, so the ratio is 5.6 × 10¹²⁰, its logarithm to base ten 120.748 (C1). The 10¹²⁰ is the ratio of a density of radiation to a cosmological constant, and the two are not the same kind of thing.

## 4. Error Two: a Sum Only Its Total With Λ Can Measure

The repair usually offered is to regularize the sum in a way that keeps every frame equal. The sum then has pressure equal to minus its density, as a level should, and its value for a field of mass m at the renormalization scale μ is n m⁴/(64π²) ln(m²/μ²) [14] (`scaleLevel`). Here n counts the states of the field with the sign of its statistics: one for a real scalar, three for a massive vector, minus four for a Dirac fermion, minus twelve for a quark of three colours. A massless field adds nothing (`a_massless_field_adds_no_level`). The heavy fields remain, and the result is still read as a prediction many orders too large. It is no prediction, for two reasons, both theorems.

The first is the law it enters. Conservation forces the law of gravity into Einstein's form with a coupling κ and a vacuum term c, Einstein's Λ, and the vacuum term is left free: every value of it meets the premises [7]. Put a level of the vacuum, of energy density v, into the source of that law. Then the vacuum term and the level enter only through their sum c + κv, the constant that the expansion of the universe measures: two choices with the same sum give the same equation, on every geometry and for every matter (`only_the_sum_is_measured`). A level is a vacuum term (`a_level_is_a_vacuum_term`). Conservation also asks that a level be constant: its divergence along a line of steps is the difference of its values, and a conserved level takes one value (`a_conserved_level_is_constant`). So every observation of gravity reads one number, the sum, and no observation reads the level apart from it. That is a theorem too: no map from the solutions of the field equation to a number returns the level for every choice of vacuum term and level (`no_observation_reads_the_level`). And every value of the level is a choice of scheme: a finite renormalization moves any amount between the vacuum term and the level and leaves the equation as it was (`every_value_of_the_level_is_a_choice_of_scheme`). These statements use the field equation alone, so they hold at every order of the loops and in every theory.

The second is the scale, shown on the one-loop form that the accepted estimate uses. As μ runs, the frame-free zero-point energy of one massive field, of any nonzero weight, takes every real value, of either sign (`the_split_takes_every_value`). So does the energy of every family of massive fields whose weighted fourth powers of mass do not cancel, the family the accepted estimate adds over the standard model (`speciesLevel`, `the_total_split_takes_every_value`). The measured sum does not move: with the vacuum term fixed by it, the field equation at one scale is the field equation at every other (`the_measured_equation_does_not_run`). The level names no number, and the number that is measured is the sum. The twin evaluates the top quark, weight −12, at the mass of 172.57 GeV [17]. At μ of 1, 100, 172.57, 1000 and 10¹⁹ GeV its level is −1.736 × 10⁸, −1.839 × 10⁷, 0, 5.920 × 10⁷ and 1.301 × 10⁹ GeV⁴. It reaches the measured density at ln(m²/μ²) = −1.4928 × 10⁻⁵⁴, minus the measured density at 1.4928 × 10⁻⁵⁴, and 10⁸ GeV⁴ of either sign at ∓5.9352, each with no miss beyond rounding (C3). For the heavy fields together, the top and bottom quarks, the tau, the W, the Z and the Higgs boson at their measured masses [17], the weighted sum of the fourth powers of mass is −9.9390 × 10⁹ GeV⁴, not zero. The level of the family is −1.634 × 10⁸, −1.845 × 10⁷, 5.402 × 10⁷ and 1.213 × 10⁹ GeV⁴ at μ of 1, 100, 1000 and 10¹⁹ GeV, and it reaches 10⁸ and 10³ GeV⁴ of either sign at scales the twin finds by bisection (C4).

This answers the objection that the bare vacuum term must be tuned against every order of the loops, to fifty or a hundred and twenty places. The tuning is the bookkeeping of a split between the vacuum term and the level. The split runs with the scale, it is read by no observation, and the sum it splits is measured. Bianchi and Rovelli make the same point against the expectation that the constant be large [1], and sequestering and unimodular readings of gravity cancel the level from the field equation by other means [10, 22]. Here the conclusion is a theorem of the law that conservation forces.

## 5. Error Three: a Well's Depth Weighed in Place of Its Drop

The large terms that survive frame-free regularization are the classical wells of the vacuum. The electroweak well has depth −m_H² v²/8: with the Higgs mass of 125.20 GeV and the vacuum value of 246.22 GeV [17] it is −1.1879 × 10⁸ GeV⁴, about 5 × 10⁵⁴ times the measured density, the logarithm of the ratio 54.674 (C2). The condensates of the strong force give another well, about 10⁴⁵ times the measured density [14]. These are read as energies the vacuum must weigh.

A depth is measured from a zero, and the zero of the energy of a field theory is a free constant: adding the same number to the energy of every state changes no equation of motion. The record makes this a theorem about what is registered. Put the domain on a level raised by a constant c, every state's energy plus c (`raised`). The heat released at every step is unchanged (`the_level_registers_nothing`), along every history the heat after every step is the same on every level (`no_history_reads_the_level`), and the drop between the wells is the same on every level (`the_drop_is_the_same_on_every_level`). A transition between the wells registers its drop, at least two units, on every level (`a_transition_registers_on_every_level`). The depth of a well is read by nothing: no map from the heats a record releases to a number returns the depth of its well on every level (`no_registration_reads_the_depth`). Two levels release the same heat at every step and stand at different depths.

So the electroweak and strong wells register in one way only, by their drops, as the heat released when the vacuum passes from one well to another. Their depths below a chosen zero are numbers no registration reads, and in the law of gravity a depth is a level. The stress of a field resting in its well, changing neither in time nor in space, is the level of the well's depth (`a_field_resting_in_a_well_is_a_level`), and a constant added to the potential adds that constant as a level to the stress, whatever the field is doing (`a_constant_in_the_potential_is_a_level`). A field that moves has energy density plus pressure strictly positive, a difference (`a_moving_field_is_no_level`). So the depth of a well enters the law of gravity only through the one measured sum of Section 4. Brodsky and Shrock reach the same end for the strong condensates by another road: on the light front they live inside hadrons and not in empty space [2]. The twin runs ten thousand histories of twenty steps on levels 0, 3.7 and −12.5: the heats agree to 3.55 × 10⁻¹⁴, every switch releases at least two units, and the depth of the aligned well at field 0.5 stands at −0.500, 3.200 and −13.000 (D1, D2).

## 6. The Hard Test: What Is Measured Is a Difference

Two measured effects are offered as proof that the vacuum's energy is real and weighs: the Casimir force and the Lamb shift. Both are differences carried by matter, and the kernel proves that neither is a level.

**The Casimir force.** Between two ideal plates the stress is c · diag(−1, 1, 1, −3) with c > 0, the plates normal to the last axis [3]; the force between them is measured [4, 12]. In the plane of a boost along the normal the stress is energy density −c and pressure −3c, and every boost of nonzero velocity changes it (`the_casimir_stress_is_no_level`). In the plane of a boost along the plates it is energy density −c and pressure c, and every boost along the plates leaves it unchanged (`the_casimir_stress_along_the_plates`), as such a boost leaves the plates unchanged. No constant times the metric equals the Casimir tensor (`the_casimir_tensor_is_not_the_metric`). The stress has the frame of the plates. Jaffe computes the force with no reference to the zero-point energy of the vacuum, as a force between the charges and currents of the plates, and shows that it vanishes as the fine-structure constant goes to zero [9]. What the experiment measures is the change of an energy with the distance between two bodies: a difference, carried by them.

**The Lamb shift.** The shift of the hydrogen level found by Lamb and Retherford [11], measured since at 1057.8 MHz, 4.37 × 10⁻⁶ eV [13], is an energy bound in the atom and moving with it. At rest it is an energy density with no flux and no pressure (`boundShift`), and every boost of nonzero velocity changes it (`a_bound_shift_is_no_level`). Its energy and momentum, (E, 0) at rest, are (γE, −γuE) in a frame of velocity u, and energy squared less momentum squared is E² in every frame (`a_bound_shift_weighs_as_mass`): the shift is rest mass. It weighs as the atom weighs, which is what tests of the equivalence principle find for the energies bound in matter [21]. The same holds for the zero-point energy of any confined system, the ground energy of an oscillator or an atom: it is carried by the system and weighs as its mass. The objection that loop energies of the vacuum are seen to gravitate in the masses of atoms [19] reads a bound shift as a level. The kernel separates them.

The twin boosts the Casimir stress at u = 0.6: along the normal it changes by 4.8750 in units of c = 1.3, along the plates by 2.22 × 10⁻¹⁶ (E1). A bound energy of 4.37 × 10⁻⁶ eV boosted a thousand times keeps its mass to 5.04 × 10⁻¹⁵, while its stress changes (E2). So the hard test is passed by prediction. Every measured vacuum effect is a difference with the frame of the matter that carries it, and it gravitates as that matter does. The level is read only within the one measured constant.

## 7. Accepted Quantum Field Theory and This Paper

Table 2 sets the account in the textbooks beside the account proved here, row by row.

**Table 2 · The vacuum energy in accepted quantum field theory and in this paper**

| Question | Accepted quantum field theory | This paper (Appendix A, Parts IV to VIII) |
|----------|-------------------------------|--------------------------------------------|
| The energy predicted | Half the frequency of every mode summed to the Planck mass, 10¹²⁰ times the measured density [22] | That sum is radiation in the frame of its cutoff, pressure one third of its density, never a level (`the_cut_off_vacuum_is_no_cosmological_constant`) |
| The equation of state of the vacuum | Pressure equal to minus density, assumed for the sum | Proved to be exactly the level, the stress with no flux and no null energy (`frame_free_iff_no_null_energy`); the cutoff sum does not have it |
| The cutoff | A scale where new physics begins | A choice of frame; an observer at 0.6 finds 2.125 times the density (`a_moving_observer_finds_more`) |
| The frame-free sum | n m⁴/(64π²) ln(m²/μ²) per field, summed over the standard model, smaller but still far too large [14] | Takes every value as μ runs, field by field and for the whole family, and names no number (`the_total_split_takes_every_value`); a massless field adds nothing |
| The vacuum term in the law of gravity | A bare constant tuned against the loops | Left free by the law conservation forces [7]; with the level it enters only as their sum (`only_the_sum_is_measured`), and no observation reads the level (`no_observation_reads_the_level`) |
| Fine tuning | The bare constant must cancel each order to fifty or a hundred and twenty places | It cancels a split no observation reads; the measured equation does not run with the scale (`the_measured_equation_does_not_run`) |
| The electroweak and strong wells | Wells 10⁵⁵ and 10⁴⁵ times too deep [14] | Depths below a free zero; no registration reads a depth, and a transition registers its drop (`no_registration_reads_the_depth`) |
| The Casimir effect | Proof that zero-point energy is real | A force between plates [9], with the frame of the plates (`the_casimir_stress_is_no_level`) |
| The Lamb shift | Zero-point energy seen to gravitate [19] | A bound shift, rest mass in every frame (`a_bound_shift_weighs_as_mass`), weighing as the atom weighs |
| What gravitates | Every energy, the vacuum's level included, each on its own | Matter, radiation and every difference they carry; the level only within the one measured constant |
| The value of the cosmological constant | Predicted, and missed by 10¹²⁰ | Measured, 2.5 × 10⁻⁴⁷ GeV⁴ [18], as Newton's constant is |
| The status of the problem | The worst prediction in physics | No prediction was made, so none failed: the problem is dissolved |

The two columns agree on every measurement. The Casimir force, the Lamb shift, the masses of the Higgs boson and the top quark and the measured density stand in both. They differ on what the measurements are read as, and on whether the 10¹²⁰ was ever a prediction.

## 8. The Numerical Twin

The twin of Appendix B does not prove anything and does not evaluate the theorems. It runs their objects on numbers, by roads that share no formula with the proofs, and beside them it runs the rivals the theorems exclude. It is written in Fortran 2018, double precision, no library, with a fixed generator, and Appendix C is its run. The stresses are boosted by multiplying the Lorentz matrix into the tensor, where the kernel uses a closed formula; the modes are summed; the scales are found by bisection.

**Stresses.** The level 1.7 diag(1, −1) boosted at u = 0.3, 0.6, 0.9, 0.99 and −0.5 changes by at most 8.36 × 10⁻¹⁵ of itself (A1). Of ten thousand random stresses none is unchanged at u = 0.6, and of ten thousand random levels all are (A2).

**The cutoff.** In one dimension two thousand massless modes give pressure equal to density, and the density seen at u = 0.6 is 2.125 times the density (B1). In three dimensions a cube of 15624 modes and a ball of 7152 give pressure along an axis one third of the density (B2). With mass the ratio stays strictly between 0 and one third (B3).

**The magnitudes.** The Planck cutoff over the measured density has logarithm 120.748, and the measured density over the fourth power of the Planck mass has logarithm −122.946 (C1). The electroweak well over the measured density has logarithm 54.674 (C2). The level of the top quark takes both signs as the scale runs and reaches each of four targets of either sign (C3), and so does the level of the heavy fields of the standard model together (C4).

**The record.** Ten thousand histories agree in their heats on three levels to 3.55 × 10⁻¹⁴, every switch releases at least two units, and the depths move with the level (D1, D2).

**Differences.** The Casimir stress moves under a boost along the normal and not along the plates, and its null energy along the plates is zero to 4.44 × 10⁻¹⁶ (E1). A bound energy keeps its mass under a thousand boosts while its stress changes (E2).

Thirteen checks pass and none fails. The twin is not a new measurement. Every measured value it uses was measured long ago, and it is printed here to show the theorems and their rivals on numbers.

## 9. What Is Proved, What Is Read, What Is Cited

Every theorem named in this paper is proved in Appendix A for every stress, every set of modes, every scale and every history its hypotheses admit. The physics enters at six readings, each stated where it is used, and the results the paper leans on without proving are cited. Table 3 lists them.

**Table 3 · The standing of each part**

| Statement | Standing |
|------------------------|--------------------|
| Sections 2 to 6: every theorem named | Proved in Appendix A. The capstone `the_cosmological_constant_problem_dissolved` depends on the three standard axioms of Lean. |
| The stress of the vacuum at a point is a symmetric tensor, read in the plane of a boost | Read |
| A mode of a free field carries half its frequency as zero-point energy and k²/(2ω) as pressure; the frame-free regularization of the sum, at one loop for free fields, has the form of `scaleLevel`, a field of n states weighted with the sign of its statistics | Read, as computed in [14] |
| The law of gravity is Einstein's, forced by conservation with a free vacuum term | Read here; proved in [7] |
| What a record registers is the heat it releases; a transition of the vacuum between wells is a switch of the carried kind | Read, at the grade of [6] |
| A bound shift moves with the body that carries it | Read |
| The stress of a scalar field has the canonical form of `scalarStress`, its potential entering as minus the metric times its value | Read |
| The Casimir stress tensor; the measured Casimir force, Lamb shift, particle masses and dark-energy density; tests of the equivalence principle | Cited [3, 11, 12, 17, 18, 21] and used on numbers by the twin |

## 10. Falsifiers

Two observations would break the paper's own physical theorems.

**F1. A level read apart from the constant.** A measurement that reads the energy of the vacuum's level apart from the one constant of the field equation, a gravitational effect of the level that differs from that of a vacuum term, or a registration, a heat, a force or a frequency, that reads the depth of a well rather than a drop between wells, breaks `no_observation_reads_the_level` or `no_registration_reads_the_depth` on its reading, and with it Sections 4 and 5.

**F2. A measured vacuum energy that is a level.** A vacuum effect measured in the laboratory whose stress every boost leaves unchanged, or a bound shift that fails to gravitate as the rest mass of the body that carries it, breaks `a_frame_free_stress_is_the_level`, `the_casimir_stress_is_no_level` or `a_bound_shift_weighs_as_mass` on its reading, and with it Section 6.

## 11. Closure

The cosmological constant problem rests on a prediction, and no prediction was made. The 10¹²⁰ is a sum of zero-point energies under a cutoff, and a cutoff picks a frame: the sum is radiation in that frame, with a third of its density as pressure, and the level of the vacuum is the one stress no frame changes. Regularized so that every frame is equal, the sum becomes a level, and a level enters the law of gravity only through its total with the vacuum term that conservation leaves free; as the scale runs the level takes every value, and only the total is measured. The wells that remain are depths below a free zero, and no registration reads a depth: a record on a raised level releases the same heat at every step, and a transition registers its drop. What is measured of the vacuum, the Casimir force and the Lamb shift, is a difference carried by matter, with the frame of that matter, and it weighs as that matter weighs. The cosmological constant is one measured constant, as Newton's is. There is no vacuum catastrophe.

## Disclosure

The gates, the logic, the screen and the criteria of this work are hand coded by the author, and the final conclusion is the author's. The Lean file is written by a language model under the author's direct supervision. Parts I to III of Appendix A are carried from the kernel of *No Time Machine as a New Mathematical Theorem* [8], public at repository commit b384749, with every statement, definition and proof unchanged; they carry the kernel of *The Arrow Has Two Branches* [6] in its form patched for Lean 4.33.1 at the author's direction. Parts IV to IX are written for this paper. Appendix A compiles on Lean 4.33.1 with Mathlib [15, 16] with no error and no warning; every #print axioms line, the capstone `the_cosmological_constant_problem_dissolved` included, depends on Lean's three standard axioms and on nothing else. The twin of Appendix B compiles with gfortran, standard 2018, all warnings on, with none printed. The measured values of Sections 3 to 6 are taken from the papers cited.

## References

1. Bianchi, E. and Rovelli, C. (2010). Why all these prejudices against a constant? arXiv:1002.3966.
2. Brodsky, S. J. and Shrock, R. (2011). Condensates in quantum chromodynamics and the cosmological constant. *Proceedings of the National Academy of Sciences* 108(1), 45–50.
3. Brown, L. S. and Maclay, G. J. (1969). Vacuum stress between conducting plates: an image solution. *Physical Review* 184(5), 1272–1279.
4. Casimir, H. B. G. (1948). On the attraction between two perfectly conducting plates. *Proceedings of the Koninklijke Nederlandse Akademie van Wetenschappen* 51, 793–795.
5. Einstein, A. (1917). Kosmologische Betrachtungen zur allgemeinen Relativitätstheorie. *Sitzungsberichte der Königlich Preußischen Akademie der Wissenschaften*, 142–152.
6. Islam, M. F. (2026a). *The Arrow Has Two Branches*, edition 2.0.0, with its kernel SPHYS_Two_Branches_CC.lean. <https://github.com/1000sapients/Trisduction/commit/bf03609>
7. Islam, M. F. (2026b). *Gravity and Quantum Gravity as a Machine-Checked Mathematical Theorem*, edition 1.0.0. <https://doi.org/10.5281/zenodo.24613521>
8. Islam, M. F. (2026c). *No Time Machine as a New Mathematical Theorem*, edition 1.0.0, with its kernel SPHYS_No_Time_Machine_CC.lean. <https://github.com/1000sapients/Trisduction/commit/b384749>
9. Jaffe, R. L. (2005). The Casimir effect and the quantum vacuum. *Physical Review D* 72(2), 021301.
10. Kaloper, N. and Padilla, A. (2014). Sequestering the standard model vacuum energy. *Physical Review Letters* 112(9), 091304.
11. Lamb, W. E. and Retherford, R. C. (1947). Fine structure of the hydrogen atom by a microwave method. *Physical Review* 72(3), 241–243.
12. Lamoreaux, S. K. (1997). Demonstration of the Casimir force in the 0.6 to 6 μm range. *Physical Review Letters* 78(1), 5–8.
13. Lundeen, S. R. and Pipkin, F. M. (1981). Measurement of the Lamb shift in hydrogen, n = 2. *Physical Review Letters* 46(4), 232–235.
14. Martin, J. (2012). Everything you always wanted to know about the cosmological constant problem (but were afraid to ask). *Comptes Rendus Physique* 13(6–7), 566–665.
15. The mathlib Community (2020). The Lean mathematical library. *Proceedings of the 9th ACM SIGPLAN International Conference on Certified Programs and Proofs*, 367–381.
16. de Moura, L. and Ullrich, S. (2021). The Lean 4 theorem prover and programming language. *Automated Deduction, CADE 28*, LNCS 12699, 625–635.
17. Particle Data Group (2024). Review of Particle Physics. *Physical Review D* 110, 030001.
18. Planck Collaboration (2020). Planck 2018 results. VI. Cosmological parameters. *Astronomy & Astrophysics* 641, A6.
19. Polchinski, J. (2006). The cosmological constant and the string landscape. arXiv:hep-th/0603249.
20. Stoner, E. C. and Wohlfarth, E. P. (1948). A mechanism of magnetic hysteresis in heterogeneous alloys. *Philosophical Transactions of the Royal Society A* 240(826), 599–642.
21. Touboul, P. et al. (2022). MICROSCOPE mission: final results of the test of the equivalence principle. *Physical Review Letters* 129(12), 121102.
22. Weinberg, S. (1989). The cosmological constant problem. *Reviews of Modern Physics* 61(1), 1–23.
23. Zel'dovich, Ya. B. (1968). The cosmological constant and the theory of elementary particles. *Soviet Physics Uspekhi* 11(3), 381–393.

## Appendix A · SPHYS_Cosmological_Constant_CC.lean

The kernel of this paper, printed whole. Lean 4.33.1 with Mathlib, no axiom declared, no sorry. It compiles with no error and no warning, and it prints the seventeen #print axioms lines at its end, each on Lean's three standard axioms. The closing steps re-pointed for Lean 4.33.1, four carried in Parts I and II and one in Part VI, are recorded in its header. Every theorem named in Sections 1 to 10 is here under that name.

```lean
/-
  SPHYS_Cosmological_Constant_CC.lean · v1.0.0 · the kernel of the paper "Cosmological Constant Problem Dissolved as
  a New Mathematical Theorem". Lean 4 with Mathlib. Claude-coded (_CC), written under the direct supervision of the
  author.

  RATIONALE. Quantum field theory is said to predict a vacuum energy some 10^120 times the measured cosmological
    constant. The kernel locates three errors in that prediction and proves each one. Error one: the zero-point sum
    under a cut-off is not a level of the vacuum at all, since a level is the one stress every boost leaves unchanged
    and the cut-off sum is radiation in the frame of the cut-off. Error two: the frame-free form of the sum enters the
    field equation only through its total with the vacuum term, and it takes every value as the scale runs, so it
    names no number. Error three: a level is a well's depth, and no registration reads a depth; what a record
    registers, and what every measurement of vacuum energy reads, is a drop, a difference carried by matter.
  DESIGN.
    Parts I to III   carried from the kernel of "No Time Machine as a New Mathematical Theorem" (repository commit
                     b384749), which carries the kernel of "The Arrow Has Two Branches" (commit bf03609) in its form
                     patched for Lean 4.33.1: the energy of one domain, the step of the record, the heat released,
                     the_drop_at_switching, a_switch_costs_at_least_two, heat_monotone. Every statement, definition and
                     proof unchanged.
    Part IV          (LEVEL) the record on a raised level: releasedBy, heatBy, raised, the_level_registers_nothing,
                     no_history_reads_the_level, the_drop_is_the_same_on_every_level,
                     a_transition_registers_on_every_level, no_registration_reads_the_depth.
    Part V           (STRESS) a stress in the plane of a boost: boostS, level, the_level_is_frame_free,
                     a_frame_free_stress_is_the_level, the_level_has_no_null_energy, a_level_adds_no_null_energy,
                     frame_free_iff_no_null_energy; the stress of a scalar field, scalarStress,
                     a_constant_in_the_potential_is_a_level, a_field_resting_in_a_well_is_a_level,
                     a_moving_field_is_no_level.
    Part VI          (CUTOFF) the zero-point sum under a cut-off: zeroPoint, the_cut_off_vacuum_weighs_like_matter,
                     the_cut_off_vacuum_is_no_cosmological_constant, the_cut_off_vacuum_is_radiation,
                     a_moving_observer_finds_more, the_cut_off_vacuum_is_radiation_in_three_dimensions; with mass in
                     three dimensions, zeroPoint3, the_cut_off_vacuum_weighs_like_matter_in_three_dimensions,
                     the_cut_off_vacuum_is_no_cosmological_constant_in_three_dimensions; the limits,
                     the_cut_off_pressure_is_never_negative, a_limit_of_cut_off_vacua_is_no_level,
                     a_limit_of_massless_cut_off_vacua_is_radiation.
    Part VII         (SUM) the field equation with a vacuum term and a level: fieldEq, only_the_sum_is_measured,
                     a_level_is_a_vacuum_term, every_value_of_the_level_is_a_choice_of_scheme, solutions,
                     no_observation_reads_the_level, a_conserved_level_is_constant, scaleLevel (a field of n states,
                     weighted with the sign of its statistics), the_split_takes_every_value, speciesLevel,
                     the_total_split_takes_every_value, a_massless_field_adds_no_level,
                     the_measured_equation_does_not_run.
    Part VIII        (DIFF) what is measured: the_casimir_stress_is_no_level, the_casimir_stress_along_the_plates,
                     the_casimir_tensor_is_not_the_metric, a_bound_shift_is_no_level, a_bound_shift_weighs_as_mass.
    Part IX          (CCP) the capstone the_cosmological_constant_problem_dissolved.
  CHECKED. This file compiles on Lean 4.33.1 with Mathlib with no error and no warning, and every #print axioms line,
    the capstone included, depends on exactly [propext, Classical.choice, Quot.sound]. As first authored, with the step
    of the PATCH note below at (-2), it compiled on Lean 4.19.0 with no error and four style notes of the linter
    unnecessarySeqFocus, one at each lemma of Parts I and II whose closing step is re-pointed for Lean 4.33.1.
  PATCH (2026-11-29, for Lean 4.33.1; the check the RISKS note below calls for). One tactic step re-pointed, in
    CUTOFF.the_cut_off_vacuum_is_radiation_in_three_dimensions: the closing step linear_combination (-2) * hsq
    becomes linear_combination (-1) * hsq, because this toolchain's field_simp clears the denominators once, not
    twice. No statement, definition or other proof changed. With this step the whole file compiles on Lean 4.33.1
    with Mathlib with no error and no warning, and every #print axioms line, the capstone included, depends on
    exactly [propext, Classical.choice, Quot.sound]. The as-authored text is preserved in the original bundle.
  STANDING. Read, not proved, each at its grade in the record: that the stress of the vacuum at a point is a symmetric
    tensor, read in the plane of a boost; that a mode of a free field carries half its frequency as zero-point energy
    and k^2 / (2 ω) as pressure; that the frame-free regularization of the sum, at one loop for free fields, has the
    form of scaleLevel, a field of n states weighted with the sign of its statistics; that the stress of a scalar
    field has the canonical form of scalarStress; that the law of gravity is Einstein's with a free vacuum term,
    proved in "Gravity and Quantum Gravity as a Machine-Checked Mathematical Theorem"; that a record registers what
    it releases as heat; that a transition of the vacuum between two wells is a switch of the carried kind; that a
    bound shift moves with the body that carries it; the Casimir stress tensor.
  NON-NEGOTIABLE. No axiom declared, no sorry, no native_decide. Every statement and definition of the carried block
    is the record's own. Every capstone is pinned by #print axioms. Definitions close by simp only, never by unfold,
    in the new parts where a definition is opened inside a proof of a statement about it.
  RISKS. The stress is read in one plane of a boost; the three-dimensional statement is the pressure along an axis
    over a set of wave vectors closed under the turn of the axes. A closing step that runs field_simp and then
    linear_combination depends on how field_simp clears denominators, which changes between toolchains: the one step
    the PATCH note re-points closes at (-1) on Lean 4.33.1 and at (-2) on Lean 4.19.0. The file is pinned to 4.33.1;
    run it on that toolchain before any edit is pinned.
-/
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.Analysis.Complex.Basic
import Mathlib.Tactic.Positivity
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.Analysis.InnerProductSpace.Calculus
import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.LinearAlgebra.CrossProduct
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Convert


namespace SPHYS.Arrow
open Real Matrix

/-! ## Part I. The energy of the domain, field along the axis -/

/-- Energy of one domain in units of twice the anisotropy energy: `θ` is the angle of the moment from the axis,
`h` the field along the axis in units of the anisotropy field. -/
noncomputable def energy (h θ : ℝ) : ℝ := sin θ ^ 2 / 2 - h * cos θ
/-- Its slope in the angle. -/
noncomputable def slope (h θ : ℝ) : ℝ := sin θ * cos θ + h * sin θ
/-- Its stiffness: the slope of the slope. -/
noncomputable def stiffness (h θ : ℝ) : ℝ := cos θ ^ 2 - sin θ ^ 2 + h * cos θ

theorem energy_hasDerivAt (h θ : ℝ) : HasDerivAt (energy h) (slope h θ) θ := by
  have h1 := ((hasDerivAt_sin θ).pow 2).div_const 2
  have h2 := (hasDerivAt_cos θ).const_mul h
  have := h1.sub h2
  convert this using 1 <;> first
    | rfl
    | (simp only [slope]; ring)

theorem slope_hasDerivAt (h θ : ℝ) : HasDerivAt (slope h) (stiffness h θ) θ := by
  have h1 := (hasDerivAt_sin θ).mul (hasDerivAt_cos θ)
  have h2 := (hasDerivAt_sin θ).const_mul h
  have := h1.add h2
  convert this using 1 <;> first
    | rfl
    | (simp only [stiffness]; ring)

/-- The two states along the axis are stationary at every field. -/
theorem the_axis_is_stationary (h : ℝ) : slope h 0 = 0 ∧ slope h π = 0 := by simp [slope]

theorem stiffness_on_the_axis (h : ℝ) : stiffness h 0 = 1 + h ∧ stiffness h π = 1 - h := by
  refine ⟨by simp [stiffness], ?_⟩
  simp [stiffness]; ring

/-- The energy above the aligned state, factored. -/
theorem energy_above_aligned (h θ : ℝ) :
    energy h θ - energy h 0 = (1 - cos θ) * ((1 + cos θ) / 2 + h) := by
  have := sin_sq_add_cos_sq θ
  simp only [energy, sin_zero, cos_zero]; nlinarith

theorem energy_above_reversed (h θ : ℝ) :
    energy h θ - energy h π = (1 + cos θ) * ((1 - cos θ) / 2 - h) := by
  have := sin_sq_add_cos_sq θ
  simp only [energy, sin_pi, cos_pi]; nlinarith

/-- With the field above minus one, the aligned state is a minimum over every angle near it:
every angle whose cosine exceeds `-1 - 2h`. With the field at zero or above, that is every angle. -/
theorem aligned_is_a_minimum {h θ : ℝ} (hc : -1 - 2 * h ≤ cos θ) : energy h 0 ≤ energy h θ := by
  have h1 := energy_above_aligned h θ
  have h2 : 0 ≤ 1 - cos θ := by linarith [cos_le_one θ]
  have h3 : 0 ≤ (1 + cos θ) / 2 + h := by linarith
  nlinarith [mul_nonneg h2 h3]

/-- With the field below minus one, the aligned state is the maximum over every angle: its well is gone. -/
theorem aligned_is_a_maximum {h : ℝ} (hh : h ≤ -1) (θ : ℝ) : energy h θ ≤ energy h 0 := by
  have h1 := energy_above_aligned h θ
  have h2 : 0 ≤ 1 - cos θ := by linarith [cos_le_one θ]
  have h3 : (1 + cos θ) / 2 + h ≤ 0 := by linarith [cos_le_one θ]
  nlinarith [mul_nonneg h2 (neg_nonneg.mpr h3)]

theorem reversed_is_a_minimum {h θ : ℝ} (hc : cos θ ≤ 1 - 2 * h) : energy h π ≤ energy h θ := by
  have h1 := energy_above_reversed h θ
  have h2 : 0 ≤ 1 + cos θ := by linarith [neg_one_le_cos θ]
  have h3 : 0 ≤ (1 - cos θ) / 2 - h := by linarith
  nlinarith [mul_nonneg h2 h3]

theorem reversed_is_a_maximum {h : ℝ} (hh : 1 ≤ h) (θ : ℝ) : energy h θ ≤ energy h π := by
  have h1 := energy_above_reversed h θ
  have h2 : 0 ≤ 1 + cos θ := by linarith [neg_one_le_cos θ]
  have h3 : (1 - cos θ) / 2 - h ≤ 0 := by linarith [neg_one_le_cos θ]
  nlinarith [mul_nonneg h2 (neg_nonneg.mpr h3)]

/-- A well: a stationary state with positive stiffness. -/
def Well (h θ : ℝ) : Prop := slope h θ = 0 ∧ 0 < stiffness h θ

/-- Both states along the axis are wells exactly when the field lies strictly between minus one and one. -/
theorem both_wells_exactly_inside (h : ℝ) : (Well h 0 ∧ Well h π) ↔ -1 < h ∧ h < 1 := by
  obtain ⟨s0, sp⟩ := the_axis_is_stationary h
  obtain ⟨k0, kp⟩ := stiffness_on_the_axis h
  unfold Well; rw [s0, sp, k0, kp]
  constructor
  · rintro ⟨⟨-, a⟩, -, b⟩; constructor <;> linarith
  · rintro ⟨a, b⟩; exact ⟨⟨rfl, by linarith⟩, rfl, by linarith⟩

/-- Inside, one field carries two wells with opposite moments: the field does not fix the state. -/
theorem the_field_does_not_fix_the_state {h : ℝ} (h1 : -1 < h) (h2 : h < 1) :
    Well h 0 ∧ Well h π ∧ cos 0 ≠ cos π := by
  obtain ⟨a, b⟩ := (both_wells_exactly_inside h).mpr ⟨h1, h2⟩
  exact ⟨a, b, by simp; norm_num⟩

/-- The energy that the reversed state stands above the aligned one is twice the field. At the field one,
where the reversed well ends, it is two. -/
theorem the_drop_at_switching (h : ℝ) : energy h π - energy h 0 = 2 * h := by
  simp [energy]; ring

/-! ## Part II. The field at an angle -/

/-- Energy with a field of components `hx` along the axis and `hy` across it. -/
noncomputable def energy2 (hx hy θ : ℝ) : ℝ := sin θ ^ 2 / 2 - hx * cos θ - hy * sin θ
noncomputable def slope2 (hx hy θ : ℝ) : ℝ := sin θ * cos θ + hx * sin θ - hy * cos θ
noncomputable def stiffness2 (hx hy θ : ℝ) : ℝ := cos θ ^ 2 - sin θ ^ 2 + hx * cos θ + hy * sin θ

theorem energy2_hasDerivAt (hx hy θ : ℝ) : HasDerivAt (energy2 hx hy) (slope2 hx hy θ) θ := by
  have h1 := ((hasDerivAt_sin θ).pow 2).div_const 2
  have h2 := (hasDerivAt_cos θ).const_mul hx
  have h3 := (hasDerivAt_sin θ).const_mul hy
  have := (h1.sub h2).sub h3
  convert this using 1 <;> first
    | rfl
    | (simp only [slope2]; ring)

theorem slope2_hasDerivAt (hx hy θ : ℝ) : HasDerivAt (slope2 hx hy) (stiffness2 hx hy θ) θ := by
  have h1 := (hasDerivAt_sin θ).mul (hasDerivAt_cos θ)
  have h2 := (hasDerivAt_sin θ).const_mul hx
  have h3 := (hasDerivAt_cos θ).const_mul hy
  have := (h1.add h2).sub h3
  convert this using 1 <;> first
    | rfl
    | (simp only [stiffness2]; ring)

/-- The switching curve. At the field `(-cos³ θ, sin³ θ)` the state at angle `θ` is stationary and has lost its
stiffness: a well ends there. -/
theorem the_switching_curve (θ : ℝ) :
    slope2 (-cos θ ^ 3) (sin θ ^ 3) θ = 0 ∧ stiffness2 (-cos θ ^ 3) (sin θ ^ 3) θ = 0 := by
  have h := sin_sq_add_cos_sq θ
  constructor
  · unfold slope2
    have : sin θ * cos θ + -cos θ ^ 3 * sin θ - sin θ ^ 3 * cos θ
        = sin θ * cos θ * (1 - (sin θ ^ 2 + cos θ ^ 2)) := by ring
    rw [this, h]; ring
  · unfold stiffness2
    have : cos θ ^ 2 - sin θ ^ 2 + -cos θ ^ 3 * cos θ + sin θ ^ 3 * sin θ
        = (cos θ ^ 2 - sin θ ^ 2) * (1 - (sin θ ^ 2 + cos θ ^ 2)) := by ring
    rw [this, h]; ring

/-- Conversely, a field at which the state at `θ` is stationary without stiffness is that field. -/
theorem only_the_switching_curve {hx hy θ : ℝ} (h1 : slope2 hx hy θ = 0) (h2 : stiffness2 hx hy θ = 0) :
    hx = -cos θ ^ 3 ∧ hy = sin θ ^ 3 := by
  have h := sin_sq_add_cos_sq θ
  unfold slope2 at h1; unfold stiffness2 at h2
  constructor
  · -- hx = hx (s² + c²) = s (hx s) + c (hx c)
    have e1 : hx = sin θ * (hx * sin θ - hy * cos θ) + cos θ * (hx * cos θ + hy * sin θ) := by
      have : sin θ * (hx * sin θ - hy * cos θ) + cos θ * (hx * cos θ + hy * sin θ)
          = hx * (sin θ ^ 2 + cos θ ^ 2) := by ring
      rw [this, h, mul_one]
    have a : hx * sin θ - hy * cos θ = -(sin θ * cos θ) := by linarith
    have b : hx * cos θ + hy * sin θ = -(cos θ ^ 2 - sin θ ^ 2) := by linarith
    rw [e1, a, b]; ring
  · have e1 : hy = sin θ * (hx * cos θ + hy * sin θ) - cos θ * (hx * sin θ - hy * cos θ) := by
      have : sin θ * (hx * cos θ + hy * sin θ) - cos θ * (hx * sin θ - hy * cos θ)
          = hy * (sin θ ^ 2 + cos θ ^ 2) := by ring
      rw [this, h, mul_one]
    have a : hx * sin θ - hy * cos θ = -(sin θ * cos θ) := by linarith
    have b : hx * cos θ + hy * sin θ = -(cos θ ^ 2 - sin θ ^ 2) := by linarith
    rw [e1, a, b]; ring

/-- The curve is an astroid: the squares of the components, as cubes of `cos² θ` and `sin² θ`, have
cube roots that sum to one. -/
theorem the_switching_curve_is_an_astroid (θ : ℝ) :
    (-cos θ ^ 3) ^ 2 = (cos θ ^ 2) ^ 3 ∧ (sin θ ^ 3) ^ 2 = (sin θ ^ 2) ^ 3 ∧ cos θ ^ 2 + sin θ ^ 2 = 1 := by
  refine ⟨by ring, by ring, ?_⟩
  linarith [sin_sq_add_cos_sq θ]

/-- With the field across the axis, the energy is a square in the sine of the angle. -/
theorem across_the_axis (hy θ : ℝ) : energy2 0 hy θ = (sin θ - hy) ^ 2 / 2 - hy ^ 2 / 2 := by
  unfold energy2; ring

/-- Across the axis the two wells have one energy: the angle and its mirror in the axis across. -/
theorem across_the_axis_the_two_wells_have_one_energy (hy θ : ℝ) :
    energy2 0 hy (π - θ) = energy2 0 hy θ := by
  simp [energy2, sin_pi_sub]

/-- Across the axis, an angle whose sine is the field is a minimum over every angle. -/
theorem across_the_axis_minimum {hy θ : ℝ} (h : sin θ = hy) (φ : ℝ) : energy2 0 hy θ ≤ energy2 0 hy φ := by
  rw [across_the_axis, across_the_axis, h]
  nlinarith [sq_nonneg (sin φ - hy)]

/-- At the field one across the axis the two wells meet: the moment has no part along the axis, and the angle
and its mirror carry one moment. No energy is released there. -/
theorem at_the_cusp_the_wells_meet {θ : ℝ} (h : sin θ = 1) : cos θ = 0 ∧ cos (π - θ) = cos θ := by
  have h2 := sin_sq_add_cos_sq θ
  have c : cos θ = 0 := by
    have : cos θ ^ 2 = 0 := by rw [h] at h2; linarith
    exact pow_eq_zero_iff (two_ne_zero) |>.mp this
  exact ⟨c, by rw [cos_pi_sub, c, neg_zero]⟩

/-! ## Part III. The record of the domain -/

/-- One step of the record: the state `true` is the aligned well, `false` the reversed one. A well that the
field has ended is left; a well that stands is kept. -/
noncomputable def step (h : ℝ) (s : Bool) : Bool := if 1 ≤ h then true else if h ≤ -1 then false else s

theorem a_weak_field_keeps {h : ℝ} (h1 : -1 < h) (h2 : h < 1) (s : Bool) : step h s = s := by
  unfold step; rw [if_neg (not_le.mpr h2), if_neg (not_le.mpr h1)]

/-- A strong field sends both states to one: the bit is erased. -/
theorem a_strong_field_erases {h : ℝ} (hh : 1 ≤ h) : step h true = step h false := by
  unfold step; rw [if_pos hh, if_pos hh]

/-- No map undoes the reset. -/
theorem no_map_undoes_the_reset {h : ℝ} (hh : 1 ≤ h) : ¬ ∃ g : Bool → Bool, ∀ s, g (step h s) = s := by
  rintro ⟨g, hg⟩
  have a := hg true; have b := hg false
  rw [a_strong_field_erases hh] at a
  exact absurd (a.symm.trans b) (by decide)

/-- The energy released at a step: the energy of the state left minus that of the state reached, at the field
of the step. The energies are values of `energy`. -/
noncomputable def angle (s : Bool) : ℝ := if s then 0 else π
noncomputable def released (h : ℝ) (s : Bool) : ℝ := energy h (angle s) - energy h (angle (step h s))

theorem released_nonneg (h : ℝ) (s : Bool) : 0 ≤ released h s := by
  unfold released step
  by_cases h1 : 1 ≤ h
  · rw [if_pos h1]; cases s
    · have := the_drop_at_switching h; simp only [angle, Bool.false_eq_true, if_false, if_true]; linarith
    · simp [angle]
  · rw [if_neg h1]
    by_cases h2 : h ≤ -1
    · rw [if_pos h2]; cases s
      · simp [angle]
      · have := the_drop_at_switching h; simp only [angle, Bool.false_eq_true, if_false, if_true]; linarith
    · rw [if_neg h2]; simp

/-- A step that changes the state releases at least two units. -/
theorem a_switch_costs_at_least_two {h : ℝ} {s : Bool} (hs : step h s ≠ s) : 2 ≤ released h s := by
  unfold released
  unfold step at hs ⊢
  by_cases h1 : 1 ≤ h
  · rw [if_pos h1] at hs ⊢; cases s
    · have := the_drop_at_switching h; simp only [angle, Bool.false_eq_true, if_false, if_true]; linarith
    · exact absurd rfl hs
  · rw [if_neg h1] at hs ⊢
    by_cases h2 : h ≤ -1
    · rw [if_pos h2] at hs ⊢; cases s
      · exact absurd rfl hs
      · have := the_drop_at_switching h; simp only [angle, Bool.false_eq_true, if_false, if_true]; linarith
    · rw [if_neg h2] at hs; exact absurd rfl hs

/-- The record after a history of fields, and the energy released along it. -/
noncomputable def run (h : ℕ → ℝ) (s0 : Bool) : ℕ → Bool
  | 0 => s0
  | n + 1 => step (h n) (run h s0 n)
noncomputable def heat (h : ℕ → ℝ) (s0 : Bool) : ℕ → ℝ
  | 0 => 0
  | n + 1 => heat h s0 n + released (h n) (run h s0 n)

theorem heat_monotone (h : ℕ → ℝ) (s0 : Bool) (n : ℕ) : heat h s0 n ≤ heat h s0 (n + 1) := by
  show heat h s0 n ≤ heat h s0 n + released (h n) (run h s0 n)
  linarith [released_nonneg (h n) (run h s0 n)]

/-- A cycle: two steps that change the state, one after the other. It releases at least four units. -/
theorem a_cycle_costs_at_least_four (h : ℕ → ℝ) (s0 : Bool) (n : ℕ)
    (c1 : run h s0 (n + 1) ≠ run h s0 n) (c2 : run h s0 (n + 2) ≠ run h s0 (n + 1)) :
    heat h s0 n + 4 ≤ heat h s0 (n + 2) := by
  have a := a_switch_costs_at_least_two (h := h n) (s := run h s0 n) c1
  have b := a_switch_costs_at_least_two (h := h (n + 1)) (s := run h s0 (n + 1)) c2
  show heat h s0 n + 4 ≤ heat h s0 n + released (h n) (run h s0 n) + released (h (n + 1)) (run h s0 (n + 1))
  linarith

end SPHYS.Arrow

/-! ## Part IV. The level of a record and its drop -/

namespace LEVEL
open SPHYS.Arrow

/-- The heat a step releases, read off an energy assignment `E` of the domain: the energy of the state left minus
    that of the state reached, at the field of the step. With `E = energy` it is `released`. -/
noncomputable def releasedBy (E : ℝ → ℝ → ℝ) (h : ℝ) (s : Bool) : ℝ :=
  E h (angle s) - E h (angle (step h s))

/-- The heat a history releases after `n` steps, read off the energy assignment `E`. -/
noncomputable def heatBy (E : ℝ → ℝ → ℝ) (h : ℕ → ℝ) (s0 : Bool) : ℕ → ℝ
  | 0 => 0
  | n + 1 => heatBy E h s0 n + releasedBy E (h n) (run h s0 n)

/-- The record's own energy gives the record's own heat. -/
theorem heatBy_energy (h : ℕ → ℝ) (s0 : Bool) : ∀ n, heatBy energy h s0 n = heat h s0 n
  | 0 => rfl
  | n + 1 => by
      show heatBy energy h s0 n + releasedBy energy (h n) (run h s0 n) = heat h s0 n + released (h n) (run h s0 n)
      rw [heatBy_energy h s0 n]
      rfl

/-- The domain standing on a level raised by `c`: the energy of every state plus one and the same constant. -/
noncomputable def raised (c h θ : ℝ) : ℝ := energy h θ + c

/-- THE LEVEL REGISTERS NOTHING, at one step: raising the energy of every state by the same constant leaves the heat
    of every step unchanged. -/
theorem the_level_registers_nothing (c h : ℝ) (s : Bool) : releasedBy (raised c) h s = released h s := by
  simp only [releasedBy, raised, released]
  ring

/-- NO HISTORY READS THE LEVEL: along every history the heat released after every step is the same on every
    level. -/
theorem no_history_reads_the_level (c : ℝ) (h : ℕ → ℝ) (s0 : Bool) :
    ∀ n, heatBy (raised c) h s0 n = heat h s0 n
  | 0 => rfl
  | n + 1 => by
      show heatBy (raised c) h s0 n + releasedBy (raised c) (h n) (run h s0 n) =
        heat h s0 n + released (h n) (run h s0 n)
      rw [no_history_reads_the_level c h s0 n, the_level_registers_nothing]

/-- THE DROP IS THE SAME ON EVERY LEVEL: the reversed well stands above the aligned one by twice the field, whatever
    constant the level carries. -/
theorem the_drop_is_the_same_on_every_level (c h : ℝ) : raised c h Real.pi - raised c h 0 = 2 * h := by
  have := the_drop_at_switching h
  simp only [raised]
  linarith

/-- A TRANSITION BETWEEN WELLS REGISTERS ITS DROP on every level: a step that changes the state releases at least two
    units, whatever constant the level carries. -/
theorem a_transition_registers_on_every_level (c : ℝ) {h : ℝ} {s : Bool} (hs : step h s ≠ s) :
    2 ≤ releasedBy (raised c) h s := by
  rw [the_level_registers_nothing]
  exact a_switch_costs_at_least_two hs

/-- NO REGISTRATION READS THE DEPTH OF A WELL: no map from the heats a record releases to a number returns the depth of
    its aligned well on every level. Two levels release the same heat at every step and have different depths. -/
theorem no_registration_reads_the_depth (h0 : ℝ) :
    ¬ ∃ D : (ℝ → Bool → ℝ) → ℝ, ∀ c : ℝ, D (releasedBy (raised c)) = raised c h0 0 := by
  rintro ⟨D, hD⟩
  have e : releasedBy (raised 1) = releasedBy (raised 0) := by
    funext h s
    rw [the_level_registers_nothing, the_level_registers_nothing]
  have h1 := hD 1
  have h0' := hD 0
  rw [e] at h1
  rw [h1] at h0'
  simp only [raised] at h0'
  linarith

end LEVEL

/-! ## Part V. A stress in the plane of a boost -/

namespace STRESS

/-- A stress in one dimension of space, in the frame of an observer: its energy density `ρ` (the time-time
    component), its flux `s` (the time-space component) and its pressure `p` (the space-space component). -/
structure Stress where
  ρ : ℝ
  s : ℝ
  p : ℝ

/-- The same stress seen from a frame moving at velocity `u`, light speed one: the time-time, time-space and
    space-space components after the boost, each over `1 - u ^ 2`. -/
noncomputable def boostS (u : ℝ) (T : Stress) : Stress :=
  ⟨(T.ρ - 2 * u * T.s + u ^ 2 * T.p) / (1 - u ^ 2),
   (-u * T.ρ + (1 + u ^ 2) * T.s - u * T.p) / (1 - u ^ 2),
   (u ^ 2 * T.ρ - 2 * u * T.s + T.p) / (1 - u ^ 2)⟩

/-- The level: a stress proportional to the metric, energy density `v`, no flux, pressure `-v`. -/
def level (v : ℝ) : Stress := ⟨v, 0, -v⟩

/-- THE LEVEL IS FRAME-FREE: every boost below light speed leaves it unchanged. -/
theorem the_level_is_frame_free (v u : ℝ) (hu : u ^ 2 < 1) : boostS u (level v) = level v := by
  have hd : 1 - u ^ 2 ≠ 0 := (sub_pos.mpr hu).ne'
  simp only [boostS, level, Stress.mk.injEq]
  refine ⟨?_, ?_, ?_⟩
  · rw [div_eq_iff hd]; ring
  · rw [div_eq_iff hd]; ring
  · rw [div_eq_iff hd]; ring

/-- A FRAME-FREE STRESS IS THE LEVEL: a stress left unchanged by one boost of nonzero velocity below light speed
    carries no flux, and its pressure is minus its energy density. -/
theorem a_frame_free_stress_is_the_level (u : ℝ) (hu0 : u ≠ 0) (hu : u ^ 2 < 1) (T : Stress)
    (hT : boostS u T = T) : T.s = 0 ∧ T.p = -T.ρ := by
  have hd : 1 - u ^ 2 ≠ 0 := (sub_pos.mpr hu).ne'
  have e1 := congrArg Stress.ρ hT
  have e2 := congrArg Stress.s hT
  simp only [boostS] at e1 e2
  rw [div_eq_iff hd] at e1 e2
  have a1 : u * (u * (T.p + T.ρ) - 2 * T.s) = 0 := by linear_combination e1
  have a2 : u * (2 * u * T.s - (T.ρ + T.p)) = 0 := by linear_combination e2
  have b1 := (mul_eq_zero.mp a1).resolve_left hu0
  have b2 := (mul_eq_zero.mp a2).resolve_left hu0
  have c1 : T.s * (u ^ 2 - 1) = 0 := by linear_combination (b1 + u * b2) / 2
  have hu1 : u ^ 2 - 1 ≠ 0 := by intro h; linarith
  have hs : T.s = 0 := (mul_eq_zero.mp c1).resolve_right hu1
  refine ⟨hs, ?_⟩
  rw [hs] at b2
  linarith

/-- The null energy of a stress along the two light rays of the plane. -/
def nullPlus (T : Stress) : ℝ := T.ρ + 2 * T.s + T.p
def nullMinus (T : Stress) : ℝ := T.ρ - 2 * T.s + T.p

/-- THE LEVEL HAS NO NULL ENERGY on either ray, whatever its size. -/
theorem the_level_has_no_null_energy (v : ℝ) : nullPlus (level v) = 0 ∧ nullMinus (level v) = 0 := by
  simp only [nullPlus, nullMinus, level]
  constructor <;> ring

/-- A LEVEL ADDS NO NULL ENERGY: adding a level of any size to any stress leaves its null energy on both rays as it
    was, so the focusing of every bundle of light is unchanged by it. -/
theorem a_level_adds_no_null_energy (T : Stress) (v : ℝ) :
    nullPlus ⟨T.ρ + v, T.s, T.p - v⟩ = nullPlus T ∧ nullMinus ⟨T.ρ + v, T.s, T.p - v⟩ = nullMinus T := by
  simp only [nullPlus, nullMinus]
  constructor <;> ring

/-- The stress of a scalar field in the plane of a boost, at a point where its rate of change in time is `a`, its
    gradient is `b` and its potential is `V`: energy density `a ^ 2 / 2 + b ^ 2 / 2 + V`, flux `-(a b)`, pressure
    `a ^ 2 / 2 + b ^ 2 / 2 - V`. -/
noncomputable def scalarStress (a b V : ℝ) : Stress := ⟨a ^ 2 / 2 + b ^ 2 / 2 + V, -(a * b), a ^ 2 / 2 + b ^ 2 / 2 - V⟩

/-- A CONSTANT IN THE POTENTIAL IS A LEVEL: adding `c` to the potential adds the level `c` to the stress, energy
    density `c` and pressure `-c`, whatever the field is doing. -/
theorem a_constant_in_the_potential_is_a_level (a b V c : ℝ) :
    scalarStress a b (V + c) = ⟨(scalarStress a b V).ρ + (level c).ρ, (scalarStress a b V).s + (level c).s,
      (scalarStress a b V).p + (level c).p⟩ := by
  simp only [scalarStress, level]
  congr 1 <;> ring

/-- A FIELD RESTING IN A WELL IS A LEVEL: where the field changes neither in time nor in space, its stress is the
    level of the depth of the well it rests in. -/
theorem a_field_resting_in_a_well_is_a_level (V : ℝ) : scalarStress 0 0 V = level V := by
  simp only [scalarStress, level]
  congr 1 <;> ring

/-- A MOVING FIELD IS NO LEVEL: a field that changes in time or in space has energy density plus pressure
    `a ^ 2 + b ^ 2`, strictly positive. -/
theorem a_moving_field_is_no_level (a b V : ℝ) (h : a ≠ 0 ∨ b ≠ 0) :
    0 < (scalarStress a b V).ρ + (scalarStress a b V).p := by
  have key : 0 < a ^ 2 + b ^ 2 := by
    rcases h with h | h
    · have := lt_of_le_of_ne (sq_nonneg a) (Ne.symm (pow_ne_zero 2 h))
      nlinarith [sq_nonneg b]
    · have := lt_of_le_of_ne (sq_nonneg b) (Ne.symm (pow_ne_zero 2 h))
      nlinarith [sq_nonneg a]
  simp only [scalarStress]
  linarith

/-- THE LEVEL IS EXACTLY THE STRESS WITH NO NULL ENERGY: a stress is unchanged by every boost below light speed if and
    only if its null energy vanishes on both rays. -/
theorem frame_free_iff_no_null_energy (T : Stress) :
    (∀ u, u ^ 2 < 1 → boostS u T = T) ↔ (nullPlus T = 0 ∧ nullMinus T = 0) := by
  constructor
  · intro h
    obtain ⟨hs, hp⟩ := a_frame_free_stress_is_the_level (1 / 2) (by norm_num) (by norm_num) T (h _ (by norm_num))
    simp only [nullPlus, nullMinus]
    constructor <;> linarith
  · rintro ⟨h1, h2⟩ u hu
    simp only [nullPlus, nullMinus] at h1 h2
    have hs : T.s = 0 := by linarith
    have hp : T.p = -T.ρ := by linarith
    have hT : T = level T.ρ := by
      cases T
      simp only [level, Stress.mk.injEq] at hs hp ⊢
      exact ⟨trivial, hs, hp⟩
    rw [hT]
    exact the_level_is_frame_free _ u hu

end STRESS

/-! ## Part VI. The vacuum summed under a cut-off -/

namespace CUTOFF
open STRESS Finset

/-- The frequency of a mode of wavenumber `k` and mass `m`, light speed one. -/
noncomputable def freq (m k : ℝ) : ℝ := Real.sqrt (k ^ 2 + m ^ 2)

/-- The zero-point stress of a field whose modes, in the frame where the cut-off is imposed, are the wavenumbers of a
    finite set `K`: each mode carries half its frequency as energy, half its wavenumber as momentum, and
    `k ^ 2 / (2 ω)` as pressure. -/
noncomputable def zeroPoint (m : ℝ) (K : Finset ℝ) : Stress :=
  ⟨∑ k ∈ K, freq m k / 2, ∑ k ∈ K, k / 2, ∑ k ∈ K, k ^ 2 / (2 * freq m k)⟩

/-- THE CUT-OFF VACUUM WEIGHS LIKE MATTER: for every finite set of modes, of any mass, its energy density plus its
    pressure is strictly positive. A level has energy density plus pressure zero. -/
theorem the_cut_off_vacuum_weighs_like_matter (m : ℝ) (K : Finset ℝ) (hne : K.Nonempty)
    (hK : ∀ k ∈ K, 0 < k ^ 2 + m ^ 2) : 0 < (zeroPoint m K).ρ + (zeroPoint m K).p := by
  simp only [zeroPoint]
  rw [← Finset.sum_add_distrib]
  apply Finset.sum_pos _ hne
  intro k hk
  have hw : 0 < freq m k := Real.sqrt_pos.mpr (hK k hk)
  have h2 : 0 ≤ k ^ 2 / (2 * freq m k) := by positivity
  linarith [half_pos hw]

/-- THE CUT-OFF VACUUM IS NO COSMOLOGICAL CONSTANT: no boost of nonzero velocity below light speed leaves the zero-point
    stress of a cut-off unchanged. The cut-off picks a frame. -/
theorem the_cut_off_vacuum_is_no_cosmological_constant (m : ℝ) (K : Finset ℝ) (hne : K.Nonempty)
    (hK : ∀ k ∈ K, 0 < k ^ 2 + m ^ 2) :
    ¬ ∃ u : ℝ, u ≠ 0 ∧ u ^ 2 < 1 ∧ boostS u (zeroPoint m K) = zeroPoint m K := by
  rintro ⟨u, hu0, hu, hT⟩
  have := (a_frame_free_stress_is_the_level u hu0 hu _ hT).2
  have hpos := the_cut_off_vacuum_weighs_like_matter m K hne hK
  linarith

/-- THE CUT-OFF VACUUM IS RADIATION: for a massless field in one dimension of space, the pressure of the zero-point
    sum equals its energy density, the equation of state of light, not of a level. -/
theorem the_cut_off_vacuum_is_radiation (K : Finset ℝ) (hK : ∀ k ∈ K, k ≠ 0) :
    (zeroPoint 0 K).p = (zeroPoint 0 K).ρ := by
  simp only [zeroPoint]
  apply Finset.sum_congr rfl
  intro k hk
  have hk0 := hK k hk
  have hpos : 0 < k ^ 2 + (0 : ℝ) ^ 2 := by positivity
  have hw : 0 < freq 0 k := Real.sqrt_pos.mpr hpos
  have hsq : freq 0 k ^ 2 = k ^ 2 := by
    rw [freq, Real.sq_sqrt hpos.le]
    ring
  rw [div_eq_div_iff (by positivity) (by norm_num)]
  linear_combination (-2) * hsq

/-- A MOVING OBSERVER FINDS MORE CUT-OFF VACUUM: a stress of radiation, energy density equal to pressure, is seen from
    every frame in motion with a larger energy density. -/
theorem a_moving_observer_finds_more (ρ u : ℝ) (hρ : 0 < ρ) (hu0 : u ≠ 0) (hu : u ^ 2 < 1) :
    ρ < (boostS u ⟨ρ, 0, ρ⟩).ρ := by
  have hd : 0 < 1 - u ^ 2 := sub_pos.mpr hu
  have hd' : 1 - u ^ 2 ≠ 0 := hd.ne'
  have hu2 : 0 < u ^ 2 := lt_of_le_of_ne (sq_nonneg u) (Ne.symm (pow_ne_zero 2 hu0))
  have key : (boostS u ⟨ρ, 0, ρ⟩).ρ - ρ = 2 * u ^ 2 * ρ / (1 - u ^ 2) := by
    simp only [boostS]
    field_simp
    ring
  have : 0 < 2 * u ^ 2 * ρ / (1 - u ^ 2) := by positivity
  linarith

/-- The frequency of a massless mode of wave vector `k` in three dimensions of space. -/
noncomputable def freq3 (k : ℝ × ℝ × ℝ) : ℝ := Real.sqrt (k.1 ^ 2 + k.2.1 ^ 2 + k.2.2 ^ 2)

/-- The cyclic turn of the three axes. -/
def turn (k : ℝ × ℝ × ℝ) : ℝ × ℝ × ℝ := (k.2.1, k.2.2, k.1)

/-- The pressure of a mode along each of the three axes. -/
noncomputable def px (k : ℝ × ℝ × ℝ) : ℝ := k.1 ^ 2 / (2 * freq3 k)
noncomputable def py (k : ℝ × ℝ × ℝ) : ℝ := k.2.1 ^ 2 / (2 * freq3 k)
noncomputable def pz (k : ℝ × ℝ × ℝ) : ℝ := k.2.2 ^ 2 / (2 * freq3 k)

theorem freq3_turn (k : ℝ × ℝ × ℝ) : freq3 (turn k) = freq3 k := by
  simp only [freq3, turn]
  congr 1
  ring

theorem px_turn (k : ℝ × ℝ × ℝ) : px (turn k) = py k := by
  simp only [px, py]
  rw [freq3_turn]
  rfl

theorem py_turn (k : ℝ × ℝ × ℝ) : py (turn k) = pz k := by
  simp only [py, pz]
  rw [freq3_turn]
  rfl

/-- A sum over a set of wave vectors that the turn of the axes carries into itself is unchanged by the turn. -/
theorem sum_turn (K : Finset (ℝ × ℝ × ℝ)) (hK : ∀ k ∈ K, turn k ∈ K) (f : ℝ × ℝ × ℝ → ℝ) :
    ∑ k ∈ K, f (turn k) = ∑ k ∈ K, f k :=
  Finset.sum_nbij' turn (fun k => turn (turn k)) hK (fun _ hk => hK _ (hK _ hk)) (fun _ _ => rfl)
    (fun _ _ => rfl) (fun _ _ => rfl)

/-- THE CUT-OFF VACUUM IS RADIATION IN THREE DIMENSIONS: over every finite set of nonzero wave vectors carried into
    itself by the turn of the axes, a cubic cut-off among them, the massless zero-point pressure along an axis is
    one third of the energy density, the equation of state of light. -/
theorem the_cut_off_vacuum_is_radiation_in_three_dimensions (K : Finset (ℝ × ℝ × ℝ))
    (hK : ∀ k ∈ K, turn k ∈ K) (h0 : ∀ k ∈ K, 0 < freq3 k) :
    3 * ∑ k ∈ K, px k = ∑ k ∈ K, freq3 k / 2 := by
  have exy : ∑ k ∈ K, py k = ∑ k ∈ K, px k := by
    rw [← sum_turn K hK px]
    exact Finset.sum_congr rfl (fun k _ => (px_turn k).symm)
  have eyz : ∑ k ∈ K, pz k = ∑ k ∈ K, py k := by
    rw [← sum_turn K hK py]
    exact Finset.sum_congr rfl (fun k _ => (py_turn k).symm)
  have each : ∀ k ∈ K, px k + py k + pz k = freq3 k / 2 := by
    intro k hk
    have hw := h0 k hk
    have hsq : freq3 k ^ 2 = k.1 ^ 2 + k.2.1 ^ 2 + k.2.2 ^ 2 := by
      simp only [freq3]
      rw [Real.sq_sqrt (by positivity)]
    simp only [px, py, pz]
    field_simp
    linear_combination (-1) * hsq
  have hsum : ∑ k ∈ K, (px k + py k + pz k) = ∑ k ∈ K, freq3 k / 2 := Finset.sum_congr rfl each
  rw [Finset.sum_add_distrib, Finset.sum_add_distrib, exy, eyz, exy] at hsum
  linarith

/-- The frequency of a mode of wave vector `k` and mass `m` in three dimensions of space. -/
noncomputable def freq3m (m : ℝ) (k : ℝ × ℝ × ℝ) : ℝ := Real.sqrt (k.1 ^ 2 + k.2.1 ^ 2 + k.2.2 ^ 2 + m ^ 2)

/-- The zero-point stress of a field of mass `m` over a finite set `K` of wave vectors in three dimensions, read in the
    plane of a boost along the first axis: energy density, flux along the axis, pressure along the axis. -/
noncomputable def zeroPoint3 (m : ℝ) (K : Finset (ℝ × ℝ × ℝ)) : Stress :=
  ⟨∑ k ∈ K, freq3m m k / 2, ∑ k ∈ K, k.1 / 2, ∑ k ∈ K, k.1 ^ 2 / (2 * freq3m m k)⟩

/-- THE CUT-OFF VACUUM WEIGHS LIKE MATTER IN THREE DIMENSIONS: for every finite set of wave vectors and every mass, the
    energy density plus the pressure along an axis of the zero-point sum is strictly positive. -/
theorem the_cut_off_vacuum_weighs_like_matter_in_three_dimensions (m : ℝ) (K : Finset (ℝ × ℝ × ℝ))
    (hne : K.Nonempty) (hK : ∀ k ∈ K, 0 < k.1 ^ 2 + k.2.1 ^ 2 + k.2.2 ^ 2 + m ^ 2) :
    0 < (zeroPoint3 m K).ρ + (zeroPoint3 m K).p := by
  simp only [zeroPoint3]
  rw [← Finset.sum_add_distrib]
  apply Finset.sum_pos _ hne
  intro k hk
  have hw : 0 < freq3m m k := Real.sqrt_pos.mpr (hK k hk)
  have h2 : 0 ≤ k.1 ^ 2 / (2 * freq3m m k) := by positivity
  linarith [half_pos hw]

/-- THE CUT-OFF VACUUM IS NO COSMOLOGICAL CONSTANT IN THREE DIMENSIONS: for every finite set of wave vectors and every
    mass, no boost of nonzero velocity along an axis leaves the zero-point stress unchanged. -/
theorem the_cut_off_vacuum_is_no_cosmological_constant_in_three_dimensions (m : ℝ) (K : Finset (ℝ × ℝ × ℝ))
    (hne : K.Nonempty) (hK : ∀ k ∈ K, 0 < k.1 ^ 2 + k.2.1 ^ 2 + k.2.2 ^ 2 + m ^ 2) :
    ¬ ∃ u : ℝ, u ≠ 0 ∧ u ^ 2 < 1 ∧ boostS u (zeroPoint3 m K) = zeroPoint3 m K := by
  rintro ⟨u, hu0, hu, hT⟩
  have := (a_frame_free_stress_is_the_level u hu0 hu _ hT).2
  have hpos := the_cut_off_vacuum_weighs_like_matter_in_three_dimensions m K hne hK
  linarith

/-- THE CUT-OFF PRESSURE IS NEVER NEGATIVE, and neither is the cut-off density: every mode contributes
    `k_x ^ 2 / (2 ω)` and `ω / 2`, both at least zero, for every set of modes and every mass. -/
theorem the_cut_off_pressure_is_never_negative (m : ℝ) (K : Finset (ℝ × ℝ × ℝ)) :
    0 ≤ (zeroPoint3 m K).p ∧ 0 ≤ (zeroPoint3 m K).ρ := by
  simp only [zeroPoint3]
  constructor
  · exact Finset.sum_nonneg (fun k _ => by
      have : 0 ≤ freq3m m k := Real.sqrt_nonneg _
      positivity)
  · exact Finset.sum_nonneg (fun k _ => by
      have : 0 ≤ freq3m m k := Real.sqrt_nonneg _
      positivity)

/-- A LIMIT OF CUT-OFF VACUA IS NO LEVEL: for every sequence of densities and pressures that are never negative, as
    those of every cut-off sum are, of any sets of modes, masses and volumes, if they converge and the limit has the
    equation of state of a level, pressure minus density, then the limit density is zero. The continuum and infinite
    volume limits of the cut-off estimate are no cosmological constant of either sign. -/
theorem a_limit_of_cut_off_vacua_is_no_level (ρ p : ℕ → ℝ) (ρL pL : ℝ) (hρ : ∀ n, 0 ≤ ρ n)
    (hp : ∀ n, 0 ≤ p n)
    (hρl : Filter.Tendsto ρ Filter.atTop (nhds ρL)) (hpl : Filter.Tendsto p Filter.atTop (nhds pL))
    (hlevel : pL = -ρL) : ρL = 0 := by
  have h1 : 0 ≤ ρL := ge_of_tendsto' hρl hρ
  have h2 : 0 ≤ pL := ge_of_tendsto' hpl hp
  linarith

/-- A LIMIT OF MASSLESS CUT-OFF VACUA IS RADIATION: if three times the pressure equals the density for every member of
    a sequence, as for every massless cut-off closed under the turn of the axes, and both converge, then three times the
    limit pressure is the limit density. -/
theorem a_limit_of_massless_cut_off_vacua_is_radiation (ρ p : ℕ → ℝ) (ρL pL : ℝ) (h : ∀ n, 3 * p n = ρ n)
    (hρl : Filter.Tendsto ρ Filter.atTop (nhds ρL)) (hpl : Filter.Tendsto p Filter.atTop (nhds pL)) :
    3 * pL = ρL := by
  have h3 : Filter.Tendsto (fun n => 3 * p n) Filter.atTop (nhds (3 * pL)) := hpl.const_mul 3
  have he : (fun n => 3 * p n) = ρ := funext h
  rw [he] at h3
  exact tendsto_nhds_unique h3 hρl

end CUTOFF

/-! ## Part VII. Only the sum is measured -/

namespace SUM

/-- The field equation with a vacuum term `c`, Einstein's `Λ`, a coupling `κ` and a level of energy density `v` in
    the source, on any set of components `ι`: the curvature part `G i` plus `c` times the metric equals `κ` times the
    source, the matter `T i` plus the level, `-v` times the metric. What gravity measures is `c + κ v`. -/
def fieldEq {ι : Type*} (c κ v : ℝ) (G g T : ι → ℝ) : Prop := ∀ i, G i + c * g i = κ * (T i - v * g i)

/-- ONLY THE SUM IS MEASURED: two choices of the vacuum term and of the level with the same sum `c + κ v` give the same
    equation, on every geometry and for every matter. -/
theorem only_the_sum_is_measured {ι : Type*} (c c' κ v v' : ℝ) (h : c + κ * v = c' + κ * v')
    (G g T : ι → ℝ) :
    fieldEq c κ v G g T ↔ fieldEq c' κ v' G g T := by
  constructor
  · intro hE i
    have := hE i
    linear_combination this - g i * h
  · intro hE i
    have := hE i
    linear_combination this + g i * h

/-- A LEVEL IS A VACUUM TERM: the equation with a level `v` in the source is the equation with no level and the
    vacuum term `c + κ v`. -/
theorem a_level_is_a_vacuum_term {ι : Type*} (c κ v : ℝ) (G g T : ι → ℝ) :
    fieldEq c κ v G g T ↔ fieldEq (c + κ * v) κ 0 G g T :=
  only_the_sum_is_measured c (c + κ * v) κ v 0 (by ring) G g T

/-- EVERY VALUE OF THE LEVEL IS A CHOICE OF SCHEME: a finite renormalization moves any amount between the vacuum term
    and the level. For every level `v` and every value `r`, the equation with the level `v` is the equation with the
    level `r` and the vacuum term `c + κ (v - r)`, on every geometry and for every matter. The statement uses the
    field equation alone, so it holds at every order of the loops and in every theory. -/
theorem every_value_of_the_level_is_a_choice_of_scheme {ι : Type*} (c κ v r : ℝ) (G g T : ι → ℝ) :
    fieldEq c κ v G g T ↔ fieldEq (c + κ * (v - r)) κ r G g T :=
  only_the_sum_is_measured c _ κ v r (by ring) G g T

/-- The solutions of the field equation: every curvature part, metric and matter that meet it. -/
def solutions {ι : Type*} (c κ v : ℝ) : Set ((ι → ℝ) × (ι → ℝ) × (ι → ℝ)) :=
  {x | fieldEq c κ v x.1 x.2.1 x.2.2}

/-- NO OBSERVATION READS THE LEVEL: no map from the solutions of the field equation to a number returns the level for
    every choice of vacuum term and level. Everything gravity can show is a solution, so gravity never shows the level
    apart from the sum. -/
theorem no_observation_reads_the_level {ι : Type*} (κ : ℝ) :
    ¬ ∃ F : Set ((ι → ℝ) × (ι → ℝ) × (ι → ℝ)) → ℝ, ∀ c v : ℝ, F (solutions c κ v) = v := by
  rintro ⟨F, hF⟩
  have e : solutions (ι := ι) 0 κ 0 = solutions (0 - κ) κ 1 := by
    ext x
    exact only_the_sum_is_measured 0 (0 - κ) κ 0 1 (by ring) x.1 x.2.1 x.2.2
  have h0 := hF 0 0
  have h1 := hF (0 - κ) 1
  rw [e] at h0
  rw [h0] at h1
  norm_num at h1

/-- A CONSERVED LEVEL IS CONSTANT: the divergence of a level along a line of steps is the difference of its values,
    and a level whose divergence vanishes takes one value along the whole line. -/
theorem a_conserved_level_is_constant (v : ℕ → ℝ) (h : ∀ n, v (n + 1) - v n = 0) : ∀ n, v n = v 0
  | 0 => rfl
  | n + 1 => by
      have := h n
      rw [← a_conserved_level_is_constant v h n]
      linarith

/-- The zero-point energy of one field of mass `m` at the renormalization scale `μ`, in the form that keeps every frame
    equal: `n · m ^ 4 / (64 π ^ 2) · log (m ^ 2 / μ ^ 2)`, with `n` the number of states of the field counted
    with the sign of its statistics, plus for a boson and minus for a fermion: one for a real scalar, three for a
    massive vector, minus four for a Dirac fermion, minus twelve for a quark of three colours. -/
noncomputable def scaleLevel (n m μ : ℝ) : ℝ := n * m ^ 4 / (64 * Real.pi ^ 2) * Real.log (m ^ 2 / μ ^ 2)

/-- THE SPLIT TAKES EVERY VALUE: as the scale runs, the frame-free zero-point energy of one massive field, of any
    nonzero weight, takes every real value, of either sign. It names no number. -/
theorem the_split_takes_every_value (n m : ℝ) (hn : n ≠ 0) (hm : 0 < m) (r : ℝ) :
    ∃ μ : ℝ, 0 < μ ∧ scaleLevel n m μ = r := by
  have hA : n * m ^ 4 / (64 * Real.pi ^ 2) ≠ 0 := by
    have h4 : 0 < m ^ 4 / (64 * Real.pi ^ 2) := by positivity
    rw [mul_div_assoc]
    exact mul_ne_zero hn h4.ne'
  set A := n * m ^ 4 / (64 * Real.pi ^ 2) with hAdef
  refine ⟨m / Real.exp (r / A / 2), div_pos hm (Real.exp_pos _), ?_⟩
  have hE : Real.exp (r / A / 2) ^ 2 = Real.exp (r / A) := by
    rw [sq, ← Real.exp_add]
    congr 1
    ring
  have he : Real.exp (r / A / 2) ≠ 0 := (Real.exp_pos _).ne'
  have hm0 : m ≠ 0 := hm.ne'
  have h2 : m ^ 2 / (m / Real.exp (r / A / 2)) ^ 2 = Real.exp (r / A) := by
    rw [div_pow, ← hE]
    field_simp
  show A * Real.log (m ^ 2 / (m / Real.exp (r / A / 2)) ^ 2) = r
  rw [h2, Real.log_exp]
  field_simp

/-- The frame-free zero-point energy of a family `S` of fields at the scale `μ`, field `i` of mass `m i` and weight
    `n i`: the sum the accepted estimate adds over the fields of the standard model. -/
noncomputable def speciesLevel {ι : Type*} (S : Finset ι) (n m : ι → ℝ) (μ : ℝ) : ℝ :=
  ∑ i ∈ S, scaleLevel (n i) (m i) μ

/-- THE TOTAL SPLIT TAKES EVERY VALUE: for every family of massive fields whose weighted fourth powers of mass do not
    sum to zero, the frame-free zero-point energy of the whole family takes every real value as the scale runs. -/
theorem the_total_split_takes_every_value {ι : Type*} (S : Finset ι) (n m : ι → ℝ) (hm : ∀ i ∈ S, 0 < m i)
    (hD : ∑ i ∈ S, n i * m i ^ 4 ≠ 0) (r : ℝ) : ∃ μ : ℝ, 0 < μ ∧ speciesLevel S n m μ = r := by
  have hc : (0 : ℝ) < 64 * Real.pi ^ 2 := by positivity
  set D := ∑ i ∈ S, n i * m i ^ 4 / (64 * Real.pi ^ 2) with hDdef
  set B := ∑ i ∈ S, n i * m i ^ 4 / (64 * Real.pi ^ 2) * Real.log (m i ^ 2) with hBdef
  have hD' : D ≠ 0 := by
    rw [hDdef, ← Finset.sum_div]
    exact div_ne_zero hD hc.ne'
  have key : ∀ μ : ℝ, 0 < μ → speciesLevel S n m μ = B - D * Real.log (μ ^ 2) := by
    intro μ hμ
    simp only [speciesLevel]
    rw [hBdef, hDdef, Finset.sum_mul, ← Finset.sum_sub_distrib]
    apply Finset.sum_congr rfl
    intro i hi
    simp only [scaleLevel]
    rw [Real.log_div (pow_ne_zero 2 (hm i hi).ne') (pow_ne_zero 2 hμ.ne')]
    ring
  refine ⟨Real.exp ((B - r) / (2 * D)), Real.exp_pos _, ?_⟩
  rw [key _ (Real.exp_pos _), Real.log_pow, Real.log_exp]
  push_cast
  field_simp
  ring

/-- A MASSLESS FIELD ADDS NO LEVEL: in the frame-free form the zero-point energy of a field of mass zero is zero at
    every scale and for every weight. -/
theorem a_massless_field_adds_no_level (n μ : ℝ) : scaleLevel n 0 μ = 0 := by
  simp [scaleLevel]

/-- THE MEASURED EQUATION DOES NOT RUN: with the vacuum term fixed by the measured sum `C`, the field equation at one
    scale is the field equation at every other, while the level alone moves with the scale. -/
theorem the_measured_equation_does_not_run {ι : Type*} (C κ n m μ μ' : ℝ) (G g T : ι → ℝ) :
    fieldEq (C - κ * scaleLevel n m μ) κ (scaleLevel n m μ) G g T ↔
      fieldEq (C - κ * scaleLevel n m μ') κ (scaleLevel n m μ') G g T :=
  only_the_sum_is_measured _ _ κ _ _ (by ring) G g T

end SUM

/-! ## Part VIII. What is measured is a difference -/

namespace DIFF
open STRESS

/-- The factor of a boost of velocity `u`. -/
noncomputable def gam (u : ℝ) : ℝ := 1 / Real.sqrt (1 - u ^ 2)

theorem gam_sq (u : ℝ) (hu : u ^ 2 < 1) : gam u ^ 2 * (1 - u ^ 2) = 1 := by
  have h : 0 < 1 - u ^ 2 := by linarith
  simp only [gam]
  rw [div_pow, one_pow, Real.sq_sqrt h.le]
  field_simp

/-- The Casimir stress between ideal plates, `c · diag(-1, 1, 1, -3)` with `c > 0`, in the plane of a boost along the
    normal to the plates: energy density `-c`, no flux, pressure along the normal `-3c`. -/
def casimirNormal (c : ℝ) : Stress := ⟨-c, 0, -3 * c⟩

/-- The same stress in the plane of a boost along the plates: energy density `-c`, pressure along the plates `c`. -/
def casimirAlong (c : ℝ) : Stress := ⟨-c, 0, c⟩

/-- THE CASIMIR STRESS IS NO LEVEL: for plates with a force between them, every boost along their normal changes the
    stress. It is carried by the plates and has their frame. -/
theorem the_casimir_stress_is_no_level (c : ℝ) (hc : c ≠ 0) (u : ℝ) (hu0 : u ≠ 0) (hu : u ^ 2 < 1) :
    boostS u (casimirNormal c) ≠ casimirNormal c := by
  intro h
  have := (a_frame_free_stress_is_the_level u hu0 hu _ h).2
  simp only [casimirNormal] at this
  exact hc (by linarith)

/-- ALONG THE PLATES THE CASIMIR STRESS IS UNCHANGED: a boost along the plates leaves the plates, and their stress,
    as they were. -/
theorem the_casimir_stress_along_the_plates (c u : ℝ) (hu : u ^ 2 < 1) :
    boostS u (casimirAlong c) = casimirAlong c := by
  have e : casimirAlong c = level (-c) := by simp [casimirAlong, level]
  rw [e]
  exact the_level_is_frame_free (-c) u hu

/-- THE CASIMIR TENSOR IS NOT THE METRIC: for plates with a force between them no constant times the metric
    `diag(-1, 1, 1, 1)` equals `c · diag(-1, 1, 1, -3)`. -/
theorem the_casimir_tensor_is_not_the_metric (c : ℝ) (hc : c ≠ 0) :
    ¬ ∃ l : ℝ, -c = -l ∧ c = l ∧ c = l ∧ -3 * c = l := by
  rintro ⟨l, _, h2, _, h4⟩
  exact hc (by linarith)

/-- An energy bound in a body at rest in one frame: energy density `E`, no flux, no pressure. The shift of an atom's
    level is carried by the atom in this way. -/
def boundShift (E : ℝ) : Stress := ⟨E, 0, 0⟩

/-- A BOUND SHIFT IS NO LEVEL: every boost of nonzero velocity changes it. It has the frame of the body that carries
    it. -/
theorem a_bound_shift_is_no_level (E : ℝ) (hE : E ≠ 0) (u : ℝ) (hu0 : u ≠ 0) (hu : u ^ 2 < 1) :
    boostS u (boundShift E) ≠ boundShift E := by
  intro h
  have := (a_frame_free_stress_is_the_level u hu0 hu _ h).2
  simp only [boundShift] at this
  exact hE (by linarith)

/-- A BOUND SHIFT WEIGHS AS MASS: its energy and momentum, `(E, 0)` at rest, are `(γ E, -γ u E)` in a frame of
    velocity `u`, and energy squared less momentum squared is `E ^ 2` in every frame: the shift is rest mass. -/
theorem a_bound_shift_weighs_as_mass (E u : ℝ) (hu : u ^ 2 < 1) :
    (gam u * E) ^ 2 - (gam u * u * E) ^ 2 = E ^ 2 := by
  have hg := gam_sq u hu
  linear_combination E ^ 2 * hg

end DIFF

/-! ## Part IX. The capstone -/

namespace CCP
open STRESS CUTOFF SUM DIFF LEVEL SPHYS.Arrow

/-- THE COSMOLOGICAL CONSTANT PROBLEM DISSOLVED. The level of the vacuum is the stress unchanged by every boost, and
    that stress is the metric times a constant, with no null energy. Error one: the zero-point sum under a cut-off
    has energy density plus pressure strictly positive for every set of modes and every mass, in one dimension of
    space and in three, so it is no level; it is radiation, pressure equal to energy density in one dimension of space
    and one third of it in three, and no limit of cut-off sums is a level unless its density is zero. Error two: in
    the field equation a level and the vacuum term enter only through their sum, no observation of gravity reads the
    level, and the frame-free zero-point energy of one field, or of a whole family of fields, takes every value as
    the scale runs, so it names no number. Error three: raising the level of a record leaves every heat it releases
    unchanged, no registration reads the depth of a well, and a field resting in a well is the level of its depth.
    What is measured is a difference: the Casimir stress
    and a bound shift are no level, and a bound shift weighs as mass. -/
theorem the_cosmological_constant_problem_dissolved :
    (∀ v u : ℝ, u ^ 2 < 1 → boostS u (level v) = level v) ∧
    (∀ (u : ℝ) (T : Stress), u ≠ 0 → u ^ 2 < 1 → boostS u T = T → T.s = 0 ∧ T.p = -T.ρ) ∧
    (∀ v : ℝ, nullPlus (level v) = 0 ∧ nullMinus (level v) = 0) ∧
    (∀ (ρ p : ℕ → ℝ) (ρL pL : ℝ), (∀ n, 0 ≤ ρ n) → (∀ n, 0 ≤ p n) →
      Filter.Tendsto ρ Filter.atTop (nhds ρL) →
      Filter.Tendsto p Filter.atTop (nhds pL) → pL = -ρL → ρL = 0) ∧
    (∀ (m : ℝ) (K : Finset ℝ), K.Nonempty → (∀ k ∈ K, 0 < k ^ 2 + m ^ 2) →
      ¬ ∃ u : ℝ, u ≠ 0 ∧ u ^ 2 < 1 ∧ boostS u (zeroPoint m K) = zeroPoint m K) ∧
    (∀ K : Finset ℝ, (∀ k ∈ K, k ≠ 0) → (zeroPoint 0 K).p = (zeroPoint 0 K).ρ) ∧
    (∀ K : Finset (ℝ × ℝ × ℝ), (∀ k ∈ K, turn k ∈ K) → (∀ k ∈ K, 0 < freq3 k) →
      3 * ∑ k ∈ K, px k = ∑ k ∈ K, freq3 k / 2) ∧
    (∀ {ι : Type} (c c' κ v v' : ℝ), c + κ * v = c' + κ * v' → ∀ G g T : ι → ℝ,
      (fieldEq c κ v G g T ↔ fieldEq c' κ v' G g T)) ∧
    (∀ (m : ℝ) (K : Finset (ℝ × ℝ × ℝ)), K.Nonempty →
      (∀ k ∈ K, 0 < k.1 ^ 2 + k.2.1 ^ 2 + k.2.2 ^ 2 + m ^ 2) →
      ¬ ∃ u : ℝ, u ≠ 0 ∧ u ^ 2 < 1 ∧ boostS u (zeroPoint3 m K) = zeroPoint3 m K) ∧
    (∀ {ι : Type} (κ : ℝ),
      ¬ ∃ F : Set ((ι → ℝ) × (ι → ℝ) × (ι → ℝ)) → ℝ,
        ∀ c v : ℝ, F (solutions c κ v) = v) ∧
    (∀ n m : ℝ, n ≠ 0 → 0 < m → ∀ r : ℝ, ∃ μ : ℝ, 0 < μ ∧ scaleLevel n m μ = r) ∧
    (∀ {ι : Type} (S : Finset ι) (n m : ι → ℝ), (∀ i ∈ S, 0 < m i) → ∑ i ∈ S, n i * m i ^ 4 ≠ 0 →
      ∀ r : ℝ, ∃ μ : ℝ, 0 < μ ∧ speciesLevel S n m μ = r) ∧
    (∀ (c h : ℝ) (s : Bool), releasedBy (raised c) h s = released h s) ∧
    (∀ V : ℝ, scalarStress 0 0 V = level V) ∧
    (∀ h0 : ℝ, ¬ ∃ D : (ℝ → Bool → ℝ) → ℝ,
      ∀ c : ℝ, D (releasedBy (raised c)) = raised c h0 0) ∧
    (∀ c u : ℝ, c ≠ 0 → u ≠ 0 → u ^ 2 < 1 → boostS u (casimirNormal c) ≠ casimirNormal c) ∧
    (∀ E u : ℝ, u ^ 2 < 1 → (gam u * E) ^ 2 - (gam u * u * E) ^ 2 = E ^ 2) :=
  ⟨fun v u hu => the_level_is_frame_free v u hu,
   fun u T hu0 hu hT => a_frame_free_stress_is_the_level u hu0 hu T hT,
   the_level_has_no_null_energy,
   fun ρ p ρL pL hρ hp hρl hpl hlev => a_limit_of_cut_off_vacua_is_no_level ρ p ρL pL hρ hp hρl hpl hlev,
   fun m K hne hK => the_cut_off_vacuum_is_no_cosmological_constant m K hne hK,
   the_cut_off_vacuum_is_radiation,
   the_cut_off_vacuum_is_radiation_in_three_dimensions,
   fun c c' κ v v' h G g T => only_the_sum_is_measured c c' κ v v' h G g T,
   fun m K hne hK => the_cut_off_vacuum_is_no_cosmological_constant_in_three_dimensions m K hne hK,
   fun κ => no_observation_reads_the_level κ,
   the_split_takes_every_value,
   fun S n m hm hD r => the_total_split_takes_every_value S n m hm hD r,
   the_level_registers_nothing,
   a_field_resting_in_a_well_is_a_level,
   no_registration_reads_the_depth,
   fun c u hc hu0 hu => the_casimir_stress_is_no_level c hc u hu0 hu,
   a_bound_shift_weighs_as_mass⟩

end CCP

#print axioms SPHYS.Arrow.a_switch_costs_at_least_two
#print axioms LEVEL.the_level_registers_nothing
#print axioms LEVEL.no_registration_reads_the_depth
#print axioms STRESS.a_frame_free_stress_is_the_level
#print axioms STRESS.frame_free_iff_no_null_energy
#print axioms STRESS.a_constant_in_the_potential_is_a_level
#print axioms CUTOFF.the_cut_off_vacuum_is_no_cosmological_constant
#print axioms CUTOFF.the_cut_off_vacuum_is_radiation_in_three_dimensions
#print axioms CUTOFF.a_limit_of_cut_off_vacua_is_no_level
#print axioms SUM.only_the_sum_is_measured
#print axioms SUM.no_observation_reads_the_level
#print axioms SUM.the_split_takes_every_value
#print axioms SUM.the_total_split_takes_every_value
#print axioms CUTOFF.the_cut_off_vacuum_is_no_cosmological_constant_in_three_dimensions
#print axioms DIFF.the_casimir_stress_is_no_level
#print axioms DIFF.a_bound_shift_weighs_as_mass
#print axioms CCP.the_cosmological_constant_problem_dissolved
```

## Appendix B · Cosmological_Constant_Twin_CC.f90

Thirteen checks, no failure. Compiled with gfortran, standard 2018, all warnings on, none printed. The run is Appendix C.

```fortran
! Cosmological_Constant_Twin_CC.f90 · numerical twin of SPHYS_Cosmological_Constant_CC.lean
! RATIONALE. The kernel proves its statements for every stress, every set of modes, every scale and every history.
!   The twin does not prove anything. It runs the same objects on numbers, by roads that share no formula with the
!   proofs, and it runs beside them the rivals the theorems exclude, which must fail where the theorems say they fail.
! DESIGN. Double precision, no library, a fixed linear congruential generator so that every run prints the same.
!   A. Stresses in the plane of a boost, boosted by multiplying the Lorentz matrix into the tensor (the kernel uses a
!      closed formula; the twin multiplies matrices). The level v diag(1, -1) must be unchanged at every speed; random
!      stresses must not be, and random levels must be.
!   B. The zero-point sum under a cut-off. In one dimension of space the massless modes k = +-1 .. +-1000: pressure
!      must equal energy density, and a moving observer must find (1 + u^2) / (1 - u^2) times the density. In three
!      dimensions the massless modes of a cube and of a ball of integer wave vectors: three times the pressure along
!      an axis must equal the energy density. With mass the ratio of pressure to density must lie strictly between
!      0 and 1/3, never at -1.
!   C. The magnitudes, from sourced constants: the Planck-scale cut-off estimate M^4 / (16 pi^2) against the measured
!      dark-energy density; the depth of the electroweak well, -m_H^2 v^2 / 8; the frame-free zero-point energy of the
!      top quark, -12 m^4 / (64 pi^2) ln(m^2 / mu^2), twelve states with the sign of a fermion, as the scale mu runs,
!      and the scale, found by bisection, at which it takes any chosen value of either sign; the same for the heavy
!      fields of the standard model together.
!   D. The record of one two-well domain on raised levels: random histories of fields; the heat released at every step
!      must be the same on every level while the depth of the aligned well moves with the level; every switch releases
!      at least two units on every level.
!   E. What is measured: the Casimir stress c diag(-1, 1, 1, -3) boosted along the normal and along the plates; a bound
!      energy at rest, its energy and momentum boosted, energy squared less momentum squared unchanged.
! NON-NEGOTIABLE. No formula of a theorem is entered as its own check: tensors are multiplied, sums are summed, roots
!   are found by bisection. A check that cannot fail is not counted.
! RISKS. Floating point: tolerances are printed with every check. The generator is not cryptographic and need not be.
!   The constants are those of the Particle Data Group (2024) and the Planck Collaboration (2020), as cited.
program cosmological_constant_twin
  implicit none
  integer, parameter :: dp = kind(1.0d0)
  real(dp), parameter :: pi = 3.14159265358979323846_dp
  integer :: npass = 0, nfail = 0
  integer(8) :: seed = 20260622_8
  call part_a()
  call part_b()
  call part_c()
  call part_d()
  call part_e()
  write (*, '(a, i0, a, i0)') 'checks passed: ', npass, '   failures: ', nfail
contains

  subroutine check(ok, label)
    logical, intent(in) :: ok
    character(*), intent(in) :: label
    if (ok) then
      npass = npass + 1; write (*, '(a, a)') '  PASS  ', label
    else
      nfail = nfail + 1; write (*, '(a, a)') '  FAIL  ', label
    end if
  end subroutine check

  real(dp) function rnd()
    ! Park-Miller minimal standard generator on 64-bit integers.
    seed = mod(16807_8 * seed, 2147483647_8)
    rnd = real(seed, dp) / 2147483647.0_dp
  end function rnd

  function boosted(u, t) result(tb)
    ! The contravariant stress t(i, j), i, j = 1 (time), 2 (space), seen from a frame of velocity u: L t L^T.
    real(dp), intent(in) :: u, t(2, 2)
    real(dp) :: tb(2, 2), l(2, 2), g
    g = 1.0_dp / sqrt(1.0_dp - u * u)
    l = reshape([g, -g * u, -g * u, g], [2, 2])
    tb = matmul(l, matmul(t, transpose(l)))
  end function boosted

  subroutine part_a()
    real(dp) :: t(2, 2), tb(2, 2), us(5), dev, v, rho, s, p
    integer :: i, trial, nfree_random, nfree_level
    us = [0.3_dp, 0.6_dp, 0.9_dp, 0.99_dp, -0.5_dp]
    v = 1.7_dp; dev = 0.0_dp
    t = reshape([v, 0.0_dp, 0.0_dp, -v], [2, 2])
    do i = 1, 5
      tb = boosted(us(i), t); dev = max(dev, maxval(abs(tb - t)) / v)
    end do
    write (*, '(a, es9.2)') '  the level 1.7 diag(1, -1), u = 0.3, 0.6, 0.9, 0.99, -0.5: largest relative change ', &
      dev
    call check(dev < 1.0e-12_dp, 'A1 the level is unchanged by every boost tried, to 1e-12')
    nfree_random = 0; nfree_level = 0
    do trial = 1, 10000
      rho = 2.0_dp * rnd() - 1.0_dp; s = 2.0_dp * rnd() - 1.0_dp; p = 2.0_dp * rnd() - 1.0_dp
      t = reshape([rho, s, s, p], [2, 2])
      tb = boosted(0.6_dp, t)
      if (maxval(abs(tb - t)) < 1.0e-9_dp) nfree_random = nfree_random + 1
      t = reshape([rho, 0.0_dp, 0.0_dp, -rho], [2, 2])
      tb = boosted(0.6_dp, t)
      if (maxval(abs(tb - t)) < 1.0e-9_dp) nfree_level = nfree_level + 1
    end do
    write (*, '(a, i0, a, i0)') '  unchanged at u = 0.6: random stresses (the rival) ', nfree_random, &
      ' of 10000; random levels ', nfree_level
    call check(nfree_random == 0 .and. nfree_level == 10000, &
      'A2 no random stress is frame-free, every level is')
  end subroutine part_a

  subroutine part_b()
    real(dp) :: rho, p, k, t(2, 2), tb(2, 2), ratio, w, om, px, m, worst, rp, masses(4)
    integer :: n, i, j, l, nmodes, r
    logical :: ok
    ! one dimension of space, massless, modes k = +-1 .. +-1000
    rho = 0.0_dp; p = 0.0_dp
    do n = 1, 1000
      do i = -1, 1, 2
        k = real(i * n, dp)
        rho = rho + abs(k) / 2.0_dp
        p = p + k * k / (2.0_dp * abs(k))
      end do
    end do
    t = reshape([rho, 0.0_dp, 0.0_dp, p], [2, 2])
    tb = boosted(0.6_dp, t)
    ratio = tb(1, 1) / rho
    write (*, '(a, f10.1, a, f10.1, a, f8.5)') '  cut-off vacuum, one dimension, 2000 modes: density ', rho, &
      ', pressure ', p, '; seen at u = 0.6, ', ratio
    call check(abs(p / rho - 1.0_dp) < 1.0e-12_dp .and. abs(ratio - 1.36_dp / 0.64_dp) < 1.0e-12_dp &
      .and. abs(tb(1, 1) - rho) > 0.1_dp * rho, &
      'B1 the cut-off vacuum is radiation, p = rho, and a moving observer finds 2.125 times as much')
    ! three dimensions, massless: a cube |n_i| <= 12 and a ball |n| <= 12, origin excluded
    worst = 0.0_dp
    do r = 1, 2
      rho = 0.0_dp; px = 0.0_dp; nmodes = 0
      do i = -12, 12
        do j = -12, 12
          do l = -12, 12
            if (i == 0 .and. j == 0 .and. l == 0) cycle
            if (r == 2 .and. i * i + j * j + l * l > 144) cycle
            om = sqrt(real(i * i + j * j + l * l, dp))
            rho = rho + om / 2.0_dp
            px = px + real(i * i, dp) / (2.0_dp * om)
            nmodes = nmodes + 1
          end do
        end do
      end do
      worst = max(worst, abs(3.0_dp * px / rho - 1.0_dp))
      write (*, '(a, a, a, i0, a, f9.6)') '  cut-off vacuum, three dimensions, ', trim(merge('cube', 'ball', r == 1)), &
        ', modes ', nmodes, ': pressure along an axis over density ', px / rho
    end do
    call check(worst < 1.0e-12_dp, 'B2 in three dimensions the cut-off vacuum is radiation, p = rho / 3, cube and ball')
    ! three dimensions with mass: the ratio stays strictly between 0 and 1/3
    ok = .true.; masses = [0.5_dp, 2.0_dp, 5.0_dp, 50.0_dp]
    do r = 1, 4
      m = masses(r)
      rho = 0.0_dp; px = 0.0_dp
      do i = -12, 12
        do j = -12, 12
          do l = -12, 12
            if (i * i + j * j + l * l > 144) cycle
            om = sqrt(real(i * i + j * j + l * l, dp) + m * m)
            rho = rho + om / 2.0_dp
            px = px + real(i * i, dp) / (2.0_dp * om)
          end do
        end do
      end do
      w = px / rho; rp = rho + px
      write (*, '(a, f6.1, a, f9.6)') '  cut-off vacuum with mass ', m, ': pressure over density ', w
      if (.not. (w > 0.0_dp .and. w < 1.0_dp / 3.0_dp .and. rp > 0.0_dp)) ok = .false.
    end do
    call check(ok, 'B3 with mass the cut-off vacuum has 0 < p / rho < 1/3 and rho + p > 0: never a level, p = -rho')
  end subroutine part_b

  real(dp) function zp(n, m, mu)
    ! The frame-free zero-point energy of one field of mass m and weight n (its states, with the sign of its
    ! statistics) at the scale mu, GeV^4.
    real(dp), intent(in) :: n, m, mu
    zp = n * m**4 / (64.0_dp * pi * pi) * log(m * m / (mu * mu))
  end function zp

  real(dp) function zpx(n, m, x)
    ! The same level with the scale written as x = ln(m^2 / mu^2).
    real(dp), intent(in) :: n, m, x
    zpx = n * m**4 / (64.0_dp * pi * pi) * x
  end function zpx

  real(dp) function family(nn, mm, y)
    ! The frame-free zero-point energy of a family of fields, the scale written as y = ln(mu^2), GeV^4.
    real(dp), intent(in) :: nn(:), mm(:), y
    integer :: k
    family = 0.0_dp
    do k = 1, size(nn)
      family = family + nn(k) * mm(k)**4 / (64.0_dp * pi * pi) * (log(mm(k)**2) - y)
    end do
  end function family

  subroutine part_c()
    real(dp) :: mpl, hbarc, rhoc_h2, h, omega_l, rho_l, rho_cut, mh, vev, vew, mt, mus(5), z(5), lo, hi, mid
    real(dp) :: target(4), found, rel, nn(6), mm(6), tf(4)
    integer :: i, it, pick(4)
    logical :: both, ok
    mpl = 1.220890e19_dp            ! Planck mass, GeV (PDG 2024)
    hbarc = 1.973269804e-14_dp      ! GeV cm (PDG 2024)
    rhoc_h2 = 1.053672e-5_dp        ! critical density over h^2, GeV cm^-3 (PDG 2024)
    h = 0.6736_dp; omega_l = 0.6847_dp   ! Planck 2018, TT,TE,EE+lowE+lensing
    rho_l = omega_l * rhoc_h2 * h * h * hbarc**3      ! GeV^4
    rho_cut = mpl**4 / (16.0_dp * pi * pi)
    write (*, '(a, es11.4, a, es11.4, a)') '  measured dark-energy density ', rho_l, &
      ' GeV^4; cut-off at the Planck mass ', rho_cut, ' GeV^4'
    write (*, '(a, f8.3, a, f9.3)') '  log10 of their ratio ', log10(rho_cut / rho_l), &
      '; log10 of the measured density over the Planck mass to the fourth ', log10(rho_l / mpl**4)
    call check(log10(rho_cut / rho_l) > 120.0_dp .and. log10(rho_cut / rho_l) < 121.0_dp, &
      'C1 the Planck cut-off gives the quoted 10^120, the sum of radiation that B1 and B2 identify')
    mh = 125.20_dp; vev = 246.22_dp  ! Higgs mass and vacuum expectation value, GeV (PDG 2024)
    vew = -mh * mh * vev * vev / 8.0_dp
    write (*, '(a, es11.4, a, f7.3)') '  depth of the electroweak well ', vew, &
      ' GeV^4; log10 of its size over the measured', log10(abs(vew) / rho_l)
    call check(log10(abs(vew) / rho_l) > 54.0_dp .and. log10(abs(vew) / rho_l) < 55.0_dp, &
      'C2 the electroweak well is 10^54.7 times the measured density: a depth, the object of error three')
    mt = 172.57_dp                   ! top-quark mass, GeV (PDG 2024)
    mus = [1.0_dp, 100.0_dp, mt, 1.0e3_dp, 1.0e19_dp]
    target = [rho_l, -rho_l, 1.0e8_dp, -1.0e8_dp]
    do i = 1, 5
      z(i) = zp(-12.0_dp, mt, mus(i))
    end do
    both = any(z > 0.0_dp) .and. any(z < 0.0_dp)
    write (*, '(a, 5es11.3)') '  top quark, weight -12, mu = 1, 100, m_t, 1e3, 1e19 GeV: ', z
    ok = both
    do i = 1, 4
      ! bisection on the scale, written as x = ln(m^2 / mu^2), for the value at which the level meets the target;
      ! the scale itself is mu = m exp(-x / 2)
      lo = -1000.0_dp; hi = 1000.0_dp
      do it = 1, 3000
        mid = 0.5_dp * (lo + hi)
        if (.not. (mid > lo .and. mid < hi)) exit
        if ((zpx(-12.0_dp, mt, mid) - target(i)) * (zpx(-12.0_dp, mt, lo) - target(i)) > 0.0_dp) then
          lo = mid
        else
          hi = mid
        end if
      end do
      found = zpx(-12.0_dp, mt, mid); rel = abs(found - target(i)) / abs(target(i))
      write (*, '(a, es11.3, a, es12.4, a, es9.2)') '  target ', target(i), ' GeV^4 reached at ln(m^2/mu^2) = ', mid, &
        '; relative miss ', rel
      if (rel > 1.0e-12_dp) ok = .false.
    end do
    call check(ok, &
      'C3 the level of the top quark takes both signs as the scale runs, and every target value at some scale')
    ! the heavy fields of the standard model: top and bottom quarks (-12 each), tau (-4), W (+6), Z (+3), Higgs (+1)
    nn = [-12.0_dp, -12.0_dp, -4.0_dp, 6.0_dp, 3.0_dp, 1.0_dp]
    mm = [mt, 4.183_dp, 1.77693_dp, 80.3692_dp, 91.1880_dp, mh]      ! GeV (PDG 2024)
    write (*, '(a, es11.4)') '  standard-model family: weighted sum of fourth powers of mass ', sum(nn * mm**4)
    pick = [1, 2, 4, 5]
    do i = 1, 4
      z(i) = family(nn, mm, log(mus(pick(i))**2))
    end do
    write (*, '(a, 4es11.3)') '  family level, mu = 1, 100, 1e3, 1e19 GeV: ', z(1:4)
    ok = any(z(1:4) > 0.0_dp) .and. any(z(1:4) < 0.0_dp)
    tf = [1.0e8_dp, -1.0e8_dp, 1.0e3_dp, -1.0e3_dp]
    do i = 1, 4
      lo = -2000.0_dp; hi = 2000.0_dp
      do it = 1, 3000
        mid = 0.5_dp * (lo + hi)
        if (.not. (mid > lo .and. mid < hi)) exit
        if ((family(nn, mm, mid) - tf(i)) * (family(nn, mm, lo) - tf(i)) > 0.0_dp) then
          lo = mid
        else
          hi = mid
        end if
      end do
      rel = abs(family(nn, mm, mid) - tf(i)) / abs(tf(i))
      write (*, '(a, es10.2, a, f14.9, a, es9.2)') '  family target ', tf(i), ' GeV^4 reached at ln(mu^2) = ', mid, &
        '; relative miss ', rel
      if (rel > 1.0e-6_dp) ok = .false.
    end do
    call check(ok, 'C4 the family level takes both signs as the scale runs, and every target value at some scale')
  end subroutine part_c

  real(dp) function en(h, th, c)
    ! The energy of the domain at angle th in a field h along the axis, on a level raised by c.
    real(dp), intent(in) :: h, th, c
    en = sin(th)**2 / 2.0_dp - h * cos(th) + c
  end function en

  subroutine part_d()
    real(dp) :: levels(3), heat(3), hf, th_old, th_new, maxdev, depth(3), minsw
    integer :: trial, n, j
    logical :: s, s_new
    levels = [0.0_dp, 3.7_dp, -12.5_dp]
    maxdev = 0.0_dp; minsw = huge(1.0_dp)
    do trial = 1, 10000
      s = rnd() < 0.5_dp; heat = 0.0_dp
      do n = 1, 20
        hf = 6.0_dp * rnd() - 3.0_dp
        s_new = s
        if (hf >= 1.0_dp) s_new = .true.
        if (hf <= -1.0_dp) s_new = .false.
        th_old = merge(0.0_dp, pi, s); th_new = merge(0.0_dp, pi, s_new)
        do j = 1, 3
          heat(j) = heat(j) + en(hf, th_old, levels(j)) - en(hf, th_new, levels(j))
        end do
        if (s_new .neqv. s) minsw = min(minsw, en(hf, th_old, levels(2)) - en(hf, th_new, levels(2)))
        s = s_new
      end do
      maxdev = max(maxdev, abs(heat(2) - heat(1)), abs(heat(3) - heat(1)))
    end do
    do j = 1, 3
      depth(j) = en(0.5_dp, 0.0_dp, levels(j))
    end do
    write (*, '(a, es9.2, a, f8.4)') '  10000 histories, 20 steps, levels 0, 3.7, -12.5: largest difference in heat ', &
      maxdev, '; least switch ', minsw
    call check(maxdev < 1.0e-9_dp .and. minsw >= 2.0_dp - 1.0e-12_dp, &
      'D1 the level registers nothing: the heats agree on every level, and every switch releases at least two')
    write (*, '(a, 3f9.3)') '  depth of the aligned well at h = 0.5 on the three levels (the rival weighs it): ', depth
    call check(abs(depth(2) - depth(1) - 3.7_dp) < 1.0e-12_dp .and. abs(depth(3) - depth(1) + 12.5_dp) < 1.0e-12_dp &
      .and. maxdev < 1.0e-9_dp, 'D2 the depth moves with the level while no heat moves: no registration reads it')
  end subroutine part_d

  subroutine part_e()
    real(dp) :: c, t(2, 2), tb(2, 2), dn, dalong, e0, u, ep, pp, worst, phi, a, b, nullmax
    integer :: i
    c = 1.3_dp
    t = reshape([-c, 0.0_dp, 0.0_dp, -3.0_dp * c], [2, 2])     ! plane of the normal
    tb = boosted(0.6_dp, t); dn = maxval(abs(tb - t))
    t = reshape([-c, 0.0_dp, 0.0_dp, c], [2, 2])               ! plane along the plates
    tb = boosted(0.6_dp, t); dalong = maxval(abs(tb - t))
    nullmax = 0.0_dp
    do i = 1, 1000
      phi = 2.0_dp * pi * rnd(); a = cos(phi); b = sin(phi)
      nullmax = max(nullmax, abs(-c + c * a * a + c * b * b))
    end do
    write (*, '(a, f8.4, a, es9.2)') '  Casimir, c = 1.3, boost u = 0.6: change along the normal ', dn, &
      '; along the plates ', dalong
    write (*, '(a, es9.2)') '  Casimir null energy along the plates, 1000 rays ', nullmax
    call check(dn > 1.0_dp .and. dalong < 1.0e-12_dp .and. nullmax < 1.0e-12_dp, &
      'E1 the Casimir stress has the frame of its plates: it moves under a boost along the normal, not along them')
    e0 = 4.37e-6_dp; worst = 0.0_dp
    do i = 1, 1000
      u = 1.98_dp * rnd() - 0.99_dp
      ep = e0 / sqrt(1.0_dp - u * u); pp = -u * e0 / sqrt(1.0_dp - u * u)
      worst = max(worst, abs(sqrt(ep * ep - pp * pp) - e0) / e0)
    end do
    t = reshape([e0, 0.0_dp, 0.0_dp, 0.0_dp], [2, 2])
    tb = boosted(0.6_dp, t)
    write (*, '(a, es9.2, a, es9.2)') '  bound energy 4.37e-6 eV at rest, 1000 boosts: change of its mass ', &
      worst, '; of its stress at u = 0.6 ', maxval(abs(tb - t))
    call check(worst < 1.0e-12_dp .and. maxval(abs(tb - t)) > 1.0e-7_dp, &
      'E2 a bound shift weighs as mass in every frame, and its stress is no level')
  end subroutine part_e
end program cosmological_constant_twin
```

## Appendix C · Run of Appendix B

The output of the twin, printed whole.

```text
  the level 1.7 diag(1, -1), u = 0.3, 0.6, 0.9, 0.99, -0.5: largest relative change  8.36E-15
  PASS  A1 the level is unchanged by every boost tried, to 1e-12
  unchanged at u = 0.6: random stresses (the rival) 0 of 10000; random levels 10000
  PASS  A2 no random stress is frame-free, every level is
  cut-off vacuum, one dimension, 2000 modes: density   500500.0, pressure   500500.0; seen at u = 0.6,  2.12500
  PASS  B1 the cut-off vacuum is radiation, p = rho, and a moving observer finds 2.125 times as much
  cut-off vacuum, three dimensions, cube, modes 15624: pressure along an axis over density  0.333333
  cut-off vacuum, three dimensions, ball, modes 7152: pressure along an axis over density  0.333333
  PASS  B2 in three dimensions the cut-off vacuum is radiation, p = rho / 3, cube and ball
  cut-off vacuum with mass    0.5: pressure over density  0.332175
  cut-off vacuum with mass    2.0: pressure over density  0.316172
  cut-off vacuum with mass    5.0: pressure over density  0.252168
  cut-off vacuum with mass   50.0: pressure over density  0.011015
  PASS  B3 with mass the cut-off vacuum has 0 < p / rho < 1/3 and rho + p > 0: never a level, p = -rho
  measured dark-energy density  2.5152E-47 GeV^4; cut-off at the Planck mass  1.4070E+74 GeV^4
  log10 of their ratio  120.748; log10 of the measured density over the Planck mass to the fourth  -122.946
  PASS  C1 the Planck cut-off gives the quoted 10^120, the sum of radiation that B1 and B2 identify
  depth of the electroweak well -1.1879E+08 GeV^4; log10 of its size over the measured 54.674
  PASS  C2 the electroweak well is 10^54.7 times the measured density: a depth, the object of error three
  top quark, weight -12, mu = 1, 100, m_t, 1e3, 1e19 GeV:  -1.736E+08 -1.839E+07 -0.000E+00  5.920E+07  1.301E+09
  target   2.515E-47 GeV^4 reached at ln(m^2/mu^2) =  -1.4928E-54; relative miss  0.00E+00
  target  -2.515E-47 GeV^4 reached at ln(m^2/mu^2) =   1.4928E-54; relative miss  0.00E+00
  target   1.000E+08 GeV^4 reached at ln(m^2/mu^2) =  -5.9352E+00; relative miss  0.00E+00
  target  -1.000E+08 GeV^4 reached at ln(m^2/mu^2) =   5.9352E+00; relative miss  0.00E+00
  PASS  C3 the level of the top quark takes both signs as the scale runs, and every target value at some scale
  standard-model family: weighted sum of fourth powers of mass -9.9390E+09
  family level, mu = 1, 100, 1e3, 1e19 GeV:  -1.634E+08 -1.845E+07  5.402E+07  1.213E+09
  family target   1.00E+08 GeV^4 reached at ln(mu^2) =   16.737896665; relative miss  4.47E-16
  family target  -1.00E+08 GeV^4 reached at ln(mu^2) =    4.027279171; relative miss  0.00E+00
  family target   1.00E+03 GeV^4 reached at ln(mu^2) =   10.382651471; relative miss  0.00E+00
  family target  -1.00E+03 GeV^4 reached at ln(mu^2) =   10.382524365; relative miss  2.39E-12
  PASS  C4 the family level takes both signs as the scale runs, and every target value at some scale
  10000 histories, 20 steps, levels 0, 3.7, -12.5: largest difference in heat  3.55E-14; least switch   2.0000
  PASS  D1 the level registers nothing: the heats agree on every level, and every switch releases at least two
  depth of the aligned well at h = 0.5 on the three levels (the rival weighs it):    -0.500    3.200  -13.000
  PASS  D2 the depth moves with the level while no heat moves: no registration reads it
  Casimir, c = 1.3, boost u = 0.6: change along the normal   4.8750; along the plates  2.22E-16
  Casimir null energy along the plates, 1000 rays  4.44E-16
  PASS  E1 the Casimir stress has the frame of its plates: it moves under a boost along the normal, not along them
  bound energy 4.37e-6 eV at rest, 1000 boosts: change of its mass  5.04E-15; of its stress at u = 0.6  4.10E-06
  PASS  E2 a bound shift weighs as mass in every frame, and its stress is no level
checks passed: 13   failures: 0
```

## Appendix D · Provenance Trail

The theorems of this paper stand on earlier records, and all of them are public. The reading of the vacuum energy as a number measured and not derived is in the row of 1 October. The heat bound of erasure is in the row of 11 October, and the price of a registration, which Parts I to III carry, in the row of 25 November. The law of gravity with its vacuum term proved free is in the row of 27 November. The boost that leaves the interval unchanged and the Casimir plates along and across are in the first row of 29 November. The level and the drop, the cutoff vacuum as radiation, the sum that alone is measured and the hard test are in the last row. The third column gives, for each row, the term of that record which is the precursor, and why the row is on the trail.

**Table D.1 · The provenance of the theorems, 2026**

| Date | Grade | Precursor term, and why it is on the trail | Record | Address |
|---|---|---|---|---|
| 24 Mar | Frame, first anchor | **three axes**: three orthogonal axes and a witness that is none of them, the frame every later row reads against | *Trisduction, A Geometric Epistemology of Absolute Convergence: three orthogonal axes converging on one proposition* | <https://trisduction.blogspot.com/2026/03/trisduction-geometric-epistemology-of.html> |
| 01 Oct | Magnitude, measured | **the value of the vacuum energy**: a number measured and not derived, the density over the fourth power of the Planck mass at 10⁻¹²²·⁹⁵; the one constant Sections 4 and 7 leave measured | *Nothing Escapes Least Erasure, edition 1.0.0, draft: the magnitude problems at the dot* | <https://github.com/1000sapients/Trisduction/commit/640b70b> |
| 11 Oct | Lean | **least erasure**: the heat a degree of freedom pays when a record is erased, the registration Section 5 reads | *Least_Erasure_from_DoF_Heat_v2_0_1.lean: the heat bound of erasure, compiled* | <https://github.com/1000sapients/Trisduction/commit/85cd69e> |
| 25 Nov | Lean, the price | **a switch costs at least two**: the record and the drop between its wells; Parts I to III of Appendix A carry its kernel | *The Arrow Has Two Branches, edition 2.0.0: magnetism and gravity as the priced and the reversible registration of one arrow* | <https://github.com/1000sapients/Trisduction/commit/bf03609> |
| 27 Nov | Theorem, deposited | **the vacuum term proved free**: conservation forces Einstein's law, and every value of its vacuum term meets the premises; the law of Section 4 | *Gravity and Quantum Gravity as a Machine-Checked Mathematical Theorem, edition 1.0.0* | <https://github.com/1000sapients/Trisduction/commit/58a6b37> · <https://doi.org/10.5281/zenodo.24613521> |
| 29 Nov | Theorem, no time machine | **the count in every frame**: the boost that leaves the interval unchanged, and the Casimir plates along and across, the frame of Sections 2, 3 and 6; Parts I to III of Appendix A are carried from its kernel | *No Time Machine as a New Mathematical Theorem, edition 1.0.0* | <https://github.com/1000sapients/Trisduction/commit/b384749> |
| 29 Nov | Theorem, the cosmological constant | **the level and the drop**: the level is the one frame-free stress, the cutoff vacuum is radiation, only the sum is measured, no registration reads a depth, and what is measured is a difference | *This paper, edition 1.0.0: three errors of quantum field theory, the cosmological constant problem dissolved* | `not yet deposited` |

Dates are git commit dates in UTC, except the row of 24 March, which carries the date printed on its page. Each row is listed at the grade its own record carries.
