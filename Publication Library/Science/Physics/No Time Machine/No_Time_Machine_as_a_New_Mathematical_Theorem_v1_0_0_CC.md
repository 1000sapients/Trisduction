# No Time Machine as a New Mathematical Theorem
## Einstein's Loops Exist and Carry Nothing, Every Event Pays Its Heat, the Twins Settle by Count, and Wormholes and Warp Drives Need the Negative Energy No Field of Quanta Has

**Mohammad F. Islam PhD** · 29 November 2026

## Abstract

Einstein's equation has solutions with closed timelike curves, and from them a literature of time machines has grown: loops that lead into the past, a twin paradox said to make age a matter of frame, wormholes and warp drives said to outrun light. This paper answers all of it with one kernel of 112 theorems compiled in Lean 4 with Mathlib, no axiom declared and no sorry. The loops are granted: they exist as geometry (`closed_loops_exist`). On a record whose every change is the switch of a two-well domain, every event releases at least two units of heat (`every_event_registers`), heat never falls, and so no history of one event or more returns the world to its own state, for one record (`no_closed_timelike_curve`) and for a world of any number of records (`no_closed_history_of_the_world`). The only closed history is one in which nothing happens. At a positive temperature the bath can lend heat, and a closed history then registers nothing: every switch in it repays at par a loan taken the step before, with no surplus (`a_closed_history_registers_nothing`, `a_closed_history_repays_exactly`), and when the bath lends nothing every step of it is zero (`the_zero_temperature_limit`). An append-only record keeps every registration, so no history unwrites one, which closes the grandfather case. Each twin's age is the count its own clock registers along its own path; at the rate of the flat metric the twin who stayed registers most, and a twin who moved at any instant registers strictly less (`no_twin_paradox`). The count takes one value in every frame (`the_path_count_is_frame_free`), and between two events the straight path registers most, a path that turns strictly less (`the_turning_path_registers_less`): the verdict compares two numbers and no frame enters it. For the free field of quanta on a null circle, the null energy summed over a full period is N times the null momentum, a sum of momenta times counts, never negative, though negative at a point; the complete null line is its long-period reading. A converging bundle of light obeying the Raychaudhuri equation through that field converges at the exit, and under the weak-field law across the rays no ray arrives early; any reopening, or any early ray, needs negative energy on average. For every field whose null energy along a ray obeys the loan rule, the discrete shape of the quantum inequalities, no negative total lasts and no bundle reopens past a settled exit (`no_traversable_passage_under_the_loan_rule`); in its matched form, each loan paid by its own neighbour after it or before it, the rule is blind to the direction of time and no bundle reopens under it (`matched_reverse`, `no_traversable_passage_under_matched_loans`). Along the Casimir plates the null energy is exactly zero. A numerical twin runs every result and its rivals: 19 checks, no failure. Two falsifiers are stated.

## 1. The Question and the Answer

The time machine is claimed in three forms. Einstein's equation admits loops in time, so a road to the past exists. The twins of special relativity show that time is relative, so which twin is younger depends on who is asked. Wormholes and warp drives let a traveller beat light, and a signal that beats light can be arranged to arrive before it left.

Each form is a statement about histories and about energy, and each is answered here by a theorem a machine has checked. The answer has one shape throughout. The geometry Einstein's equation allows is not denied: the loops are solutions and they stay solutions. What is proved is that nothing travels them. Every event pays heat, so a history carrying an event cannot close. Every clock carries its own count, so the twins compare two numbers. The free field of quanta carries a nonnegative null momentum on average, and every field that borrows negative energy repays the loan, so no passage opens and no ray arrives early. Table 1 sets each claim beside the theorem that answers it.

**Table 1 · The time machine in circulation and the theorems that answer it**

| Claim | Theorem in Appendix A | What the theorem proves |
|-----------|----------------|---------------|
| Einstein's equation allows loops in time, so a road to the past exists | `closed_loops_exist`, `no_closed_timelike_curve`, `no_closed_history_of_the_world` | A loop exists as geometry. No history of one event or more returns one record, or a world of any number of records, to its own state. |
| A traveller could go back and change what happened | `no_history_unwrites_a_registration` | Every registration made stays in every later record. |
| The twin paradox makes the younger twin a matter of frame | `no_twin_paradox`, `the_path_count_is_frame_free`, `the_turning_path_registers_less` | The twin who stayed is never the younger. A twin who moved at any instant is strictly the younger. Each count takes one value in every frame. |
| A wormhole can be held open by quantum energy | `no_traversable_passage_for_the_field_of_quanta`, `no_traversable_passage_under_the_loan_rule`, `no_traversable_passage_under_matched_loans` | A bundle of light converging at the entrance of a passage through the field converges at its exit, and so it does for every field whose null energy obeys the loan rule, read forward or backward in time. |
| A warp drive can outrun light | `no_ray_arrives_early_through_the_field_of_quanta`, `an_early_ray_needs_negative_energy` | Under the weak-field law across the rays no ray through the field arrives early. An early ray needs negative summed energy on some ray. |
| The Casimir effect supplies the negative energy | `the_density_can_be_negative`, `averaged_null_energy_condition`, `casimir_null_energy_along_the_plates`, `no_sustained_negative` | The field's energy is negative at a point and never negative on average. Along the plates it is zero. Under the loan rule no negative total lasts two steps. |

The kernel has sixteen parts. Parts I to III are the record and its price, carried from the kernel of *The Arrow Has Two Branches* [20] with every statement and definition unchanged. Parts IV and V are chronology and the twins. Parts VI to X are the field of quanta, focusing, the ray's own term of the delay and the Casimir plates. Part XI is a world of many records, Part XII the count in every frame and the straight path, Part XIII the delay across the rays. Part XIV is the averaged condition, the loan rule for negative energy, and Part XV puts it to work at a positive temperature and for every field that obeys it, in either direction of time. Part XVI is the capstone `no_time_machine`, the conjunction of the two part capstones `chronology_protection` and `no_shortcut_through_spacetime` with the theorems of Parts XI to XV. It depends on the three standard axioms of Lean and on nothing else.

## 2. The Record and Its Price

A record here is one magnetic domain with an easy axis, the model of Stoner and Wohlfarth [35]. Its energy at angle θ from the axis, in a field h along the axis, is `energy` h θ = sin²θ/2 − h cos θ, in units of twice the anisotropy energy. For every field strictly between −1 and 1 both states along the axis are wells (`both_wells_exactly_inside`), so the field does not fix the state and the domain holds one bit. A field at 1 or beyond ends one well and sends both states to one: that is the `step` of the record. The reversed state stands above the aligned one by twice the field (`the_drop_at_switching`). From these the kernel proves the price of a change. A step that changes the state releases at least two units (`a_switch_costs_at_least_two`). The heat released along a history never falls (`heat_monotone`). No map undoes the reset (`no_map_undoes_the_reset`). Two changes in a row release at least four units (`a_cycle_costs_at_least_four`). The model is at zero temperature: a switch happens only where the field ends a well, and elsewhere the wells hold the bit, which is what makes the domain a record. Section 3 lifts the temperature.

An event of the world is one field step that changes the record, its heat released into the bath. The kernel writes it `eventStep` on states made of the bit and the heat so far. That every event pays its heat is not assumed. It is a theorem: each event raises the heat by at least two units (`every_event_registers`). Along the record, every change is a registration (`every_change_is_a_registration`), and the heat counts the registrations: after any history it is at least twice their number (`the_heat_counts_the_registrations`). Heat never falls (`heat_never_falls`).

The physics enters through one reading, and it is stated once here. A physical history is read on a record whose changes are switches of this kind, and the time of a history is the count of registrations along it [20, 21]. Every step from that reading to the theorems of Sections 3 to 5 is proved. The reading is not hidden inside a definition: `eventStep` is the switch of the carried domain and nothing else.

## 3. Einstein's Loops Exist and Carry Nothing

Gödel found a solution of Einstein's equation, a rotating universe of dust, with a closed timelike curve through every point [15]. A rotating cylinder carries such curves near it [34, 36], and a wormhole whose mouths move relative to each other can be made into one [27]. These are solutions. The paper does not dispute them and the kernel grants them in the plainest form: a loop under a step relation that pays nothing exists (`closed_loops_exist`). The geometry stays.

What the kernel denies is a history that carries an event around such a loop and comes back. Along any history of events the heat grows by at least two units per event (`the_count_grows`). So no history of one event or more returns the record and its heat to the state they began in (`no_closed_timelike_curve`). On the record itself the same holds in its strongest form. If the record and its heat stand at a later step exactly where they stood at an earlier one, then no step between them changed the record (`the_only_closed_history_is_one_where_nothing_happens`). Once anything happens, the record never returns (`the_universe_never_returns_once_anything_happens`).

The world is many records and not one, and the theorem holds for the world. Part XI takes a world of any number of records, each a two-well domain, all releasing their heat into one bath, and an event of the world as one pattern of fields that changes at least one record. Whichever records an event changes, the world's heat rises by at least two units (`every_world_event_registers`), so no history of one event or more returns the world, every record and the bath, to where it began (`no_closed_history_of_the_world`).

At a positive temperature the bath can lend the record heat: a thermal hop climbs out of a well on energy the bath supplies, and the fall that follows pays it back. Part XV keeps the heat of a history on a ledger whose steps may be negative, the loans, under the loan rule of Part XIV: no loan exceeds a fixed bound, and a loan is repaid at the next step, with interest or without (`LoanRule`). If such a history begins and ends settled and its total is back at zero, every step of it that repays no loan released less than the price of a registration (`a_closed_history_registers_nothing`): every switch in a closed history is the repayment of a loan taken the step before. The repayment carries no surplus. In a closed history every loan is repaid exactly, at par and at zero interest, and every step that repays no loan is a loan or nothing (`a_closed_history_repays_exactly`), so no registration hides inside a repayment. Two limits close the case. When the bath lends nothing, the bound on loans zero, every step of a closed history is zero, the zero-temperature theorem again (`the_zero_temperature_limit`). When every loan is repaid with interest, a closed history borrows nothing, and again every step is zero (`at_positive_interest_nothing_happens`). Thermal flips show the case exactly. The bath lends two units, a flip repays them, and again, and the history closes (`thermal_flips_close`). It closes because it registers nothing: a flip the next flip undoes fixes no bit. A registration is a switch that repays no loan, and at zero temperature every switch is one. No closed history contains a registration, at any temperature.

The bit alone may return. Two switches bring it back where it was, and the kernel proves that the heat has risen by at least four units on the way (`the_record_may_return_the_heat_may_not`). A clock carried around Gödel's loop comes back to the place and the bit it left, but not to the event it left: it carries more heat and a larger count. That is what it means for a loop to carry nothing. The loop is a path in the geometry. A history is a path of events, and no path of events closes.

Hawking's chronology protection conjecture asks whether the geometry can form such a loop at all, and answers by the growth of the quantum stress tensor near its onset [19]. The theorem here asks a different question and answers it without a conjecture. It grants every loop the geometry allows and proves that no history carrying an event closes on one.

## 4. The Grandfather

The grandfather case asks for a history that reaches back and removes an event that led to it. The consistency principle of Novikov and his coauthors answers it by assumption: only self-consistent histories occur [13]. No such assumption is made here. A registration appends one event to the record (`Append`), and along every history of appends every event already in the record is still there (`the_past_is_kept`). So no history unwrites a registration (`no_history_unwrites_a_registration`). On the heat count the same holds from the other side: a history that starts where another ended never arrives back at the start of the first (`no_history_revisits_its_past`). The grandfather is never reached, because no history arrives where it was.

## 5. The Twins Settle by Count

Einstein showed in 1905 that a clock carried around a closed path and brought back lags a clock that stayed [8]. Langevin turned this into the story of a traveller who returns younger than the one who stayed home [24]. The paradox comes from the reciprocity of the theory. In inertial motion each twin finds the other's clock running slow by the factor √(1 − v²), light speed one, so each seems entitled to call the other the younger. The textbook resolutions break the symmetry: the traveller turns around, changes frame, and the plane of simultaneity jumps.

The kernel does not compare rates across frames. It assigns each twin one number, the count its own clock registers along its own path. A clock moving at speed v against the clock of the twin who stayed registers at the rate √(1 − v²) of that clock, the rate of the flat metric, and over T units of that clock it registers `registeredTime` v T, the integral of √(1 − v(t)²) from 0 to T. The rate is read from the flat metric and taken as given; it is not derived from the count. On it the kernel proves four theorems for every speed profile continuous on the trip. The twin who stayed registers the whole time (`the_twin_at_rest_registers_the_whole_time`). No clock registers more (`the_inertial_twin_registers_most`). A clock that moved at any instant registers strictly less (`the_travelling_twin_registers_less`). Together these are `no_twin_paradox`: the twin who stayed is never the younger, and a twin who moved at any instant is strictly the younger.

Acceleration appears nowhere in these hypotheses. The speed profile is any continuous function, smooth or with a sharp turn, and the strict inequality needs only one instant of motion. The question of whose clock runs slow cannot be asked of two counts, because a count is not a rate. The two counts are computed in the chart of the twin who stayed, and that each takes the same value in every frame is a theorem here. A boost below light speed leaves the interval between two events unchanged (`interval_is_frame_free`), so the count a clock registers along any path of events takes one value in every frame (`the_path_count_is_frame_free`). The comparison itself needs no frame and no speed at all. Between two events, a clock that goes by way of a third event, along two legs inside the light cone, registers no more than the clock that goes straight (`the_straight_path_registers_most`), and strictly less when its two legs are not along one line (`the_turning_path_registers_less`). The twins of the example register 10 and 8 in every frame (`the_twins_in_every_frame`).

The reciprocal readings of the paradox are still there, and the twin prints them. A traveller goes out at 0.6 and back at 0.6 over ten units of the home clock and registers 8. In the outbound frame, the home clock read up to the event simultaneous there with the turnaround shows 3.2, while the traveller shows 4: each reads the other slow. The inbound frame gives 3.2 again for the second leg. The two readings sum to 6.4 against a home count of 10. Special relativity accounts for the missing 3.6 as the jump of simultaneity at the turnaround. In the count there is nothing to account for: the readings are slices of frames, and neither is a count either clock carries. Table 2 sets the two accounts side by side.

**Table 2 · The twins in special relativity and in this paper**

| Question | Special relativity (Einstein 1905, Langevin 1911) | This paper (Appendix A, Parts V and XII) |
|----------|--------------------------|--------------------------|
| What time is | A coordinate of a frame. Each inertial frame has its own time, and proper time along a worldline is the invariant interval. | The count of registrations a clock carries along its own path. One number per path. |
| What a clock does | Ticks at its proper rate. Clocks far apart are compared by a convention of simultaneity. | Registers. Each registration pays at least two units of heat (`every_event_registers`). No convention enters a count. |
| Moving clocks | Each inertial observer finds the other's clock slow by √(1 − v²). The slowing is reciprocal. | Rates are not compared across frames. Only the totals of two paths between the same two meetings are compared. |
| The paradox | Reciprocity seems to let each twin call the other the younger. | Cannot be posed. The verdict is one comparison of two numbers, `registeredTime` v T against T, or the count of a turning path against the straight one (`the_turning_path_registers_less`). |
| How it is resolved | The traveller changes frame: acceleration, a jump of simultaneity at the turnaround, a Doppler count, or the pseudo-gravity of the accelerated frame, by textbook. | Nothing to resolve. `no_twin_paradox` holds for every continuous speed profile, and acceleration is in none of its hypotheses. |
| Who is younger | The twin whose worldline is not inertial. | The twin who moved at any instant, strictly (`the_travelling_twin_registers_less`). Never the twin who stayed (`the_inertial_twin_registers_most`). |
| By how much | The difference of proper times, the integral of 1 − √(1 − v²). | The same number, T minus `registeredTime` v T. The theorem fixes its sign. The twin computes it: 8 of 10 at speed 0.6, 8.1255 of 10 for a smooth trip of peak 0.8. |
| Mid-flight readings | Real in each frame, reconciled by the jump of simultaneity: 3.6 units in the example. | Slices of frames summing to 6.4 against a count of 10. No clock carries them (check A4). |
| The role of frames | Needed to state the effect. | None. Each count takes one value in every frame (`the_path_count_is_frame_free`); the example registers 10 and 8 in every frame (`the_twins_in_every_frame`). |
| Direction of time | None. The equations are symmetric in time. | Every registration pays heat, so each count only rises (`the_count_grows`). |
| Measured tests | Clocks flown east and west: −59 ± 10 ns and +273 ± 7 ns measured against −40 ± 23 ns and +275 ± 21 ns predicted, gravity included [16, 17]. Muons in a ring at γ = 29.33: 64.419 ± 0.058 μs [4]. | The same numbers, since the rate of the flat metric is taken as given. The twin reproduces the ring at 64.438 μs from the rest lifetime [30]. No measurement separates the two accounts of the number. They differ in what is compared. |
| Status of the paradox | Resolved in the literature, and re-argued in every generation of textbooks. | Absent. A theorem whose statement holds no frame. |

The last two rows are the whole difference. Special relativity and this paper print the same ages. Special relativity reaches them by comparing rates across frames and repairing the comparison at the turnaround. This paper reaches them by comparing two counts, and has nothing to repair.

## 6. Wormholes and Warp Drives Need Negative Energy

A traversable wormhole needs matter whose null energy is negative at its throat [26, 27, 37]. A warp drive needs negative energy in the wall of its bubble [2, 31]. Any signal that beats light through a region needs negative energy along its path [29]. The general results are these. If the null energy averaged along every complete null line is nonnegative, no traversable topology forms: this is topological censorship [12]. Under the pointwise null energy condition, gravity delays light and never advances it [14]. The question is therefore whether any field supplies a negative average.

A pointwise condition would not do, because quantum fields violate it. The energy density of a quantum field is negative at points [9], and between Casimir plates it is negative in a measured configuration [6, 7, 23]. So the theorem is stated for the average. The kernel takes the free field of quanta on a null circle of N points. A state has counts of modes with whole momenta, and waves with wavenumbers that are not multiples of N. Its null energy at a point is its `density`: the null `momentum`, the sum of each mode's momentum times its count, plus the waves. Over a full period the powers of a root of unity other than one sum to zero (`a_wave_averages_to_zero`), so the waves vanish and the summed density is N times the null momentum (`averaged_null_energy_is_the_momentum`). The momentum is a sum of whole numbers times whole numbers (`the_null_momentum_is_a_count`), so the average is never negative (`averaged_null_energy_condition`). The density at a point can still be negative. The kernel exhibits it: one quantum of momentum one and one wave of weight three on a circle of two points give −2 at the second point and an average of one (`the_density_can_be_negative`). This is the content of the averaged condition for free fields [22], proved here in full on the circle; the complete line is its long-period reading. The circle is null. On a null circle a quantum's null momentum is a whole number, never negative, and the free vacuum carries none [5], so normal ordering subtracts nothing of either sign, and the negative vacuum energy of a spacelike circle does not arise. A mode of null momentum zero, the zero mode of the circle, enters Part VI and adds nothing to the null momentum, whatever its count (`a_zero_mode_adds_nothing`); the vacuum structure such a mode can carry in interacting theories is outside the free field of Part VI.

The free field is one field. For any field, the averaged statement can be put as a rule on the energy along a ray: a negative energy is a loan, bounded in size and repaid with interest by positive energy beside it. Ford and Roman prove it, with the repayment after the loan, for the massless scalar field in two and four dimensions, and show that the quantum inequalities imply it [11]; Pretorius proves it for free scalar fields in four dimensions with the repayment before the loan or after it [32]. Part XIV states the rule on a ledger of steps: no step borrows more than a bound M, and a negative step is repaid at the next step with interest at a rate r (`LoanRule`). From that local rule alone the debt stays bounded (`debt_bounded`), a history that ends settled has a nonnegative total (`settled_total_nonneg`), and no negative total lasts two steps (`no_sustained_negative`), while the rule admits a genuine dip (`casimir_flux_obeys`, `casimir_dips`). Part XV puts the rule to work. For every field whose null energy along the ray obeys it, a bundle obeying the focusing law that converges at the entrance converges past a settled exit (`no_traversable_passage_under_the_loan_rule`), and rays that leave the region settled are all delayed under the law across the rays (`no_ray_arrives_early_under_the_loan_rule`). A throat held open, or a warp bubble kept moving, needs a negative total that lasts, which the rule forbids.

The rule of Part XIV repays after the loan, and so it fixes a direction of time that the quantum inequalities do not fix. Part XV removes it. Under matched loans every negative step of a window has a payer of its own, its neighbour after it or its neighbour before it, paying at least 1 + r times the loan, and no two loans share a payer (`Matched`). The rule that repays after, with a settled end, is a case of it (`the_loan_rule_is_matched`), and the matched rule is blind to the direction of time: read the window backward and its loans are still matched (`matched_reverse`), with the same total (`reverse_total`). The Casimir-shaped dip read backward breaks the rule that repays after, at every rate, and keeps the matched one (`the_reversed_dip`). Under matched loans the window never sums below zero (`matched_total_nonneg`), so no bundle reopens and no ray arrives early in either direction of time (`no_traversable_passage_under_matched_loans`, `no_ray_arrives_early_under_matched_loans`). The matching is what the bar needs: in the history −2, 2, −2, 0 each loan stands beside a step that pays it in full, both lean on the same step, and the total is −2 (`a_shared_payer_breaks_the_bound`).

Focusing turns the average into geometry. In step form the Raychaudhuri equation lowers the expansion θ of a bundle of light by θ²/2, by the square of its shear and by the null energy it crosses [33], so each step lowers θ by at least the null energy (`raychaudhuri_focuses`), and after N steps θ is at most its entrance value minus the summed energy (`expansion_bound`). A bundle that converges at the entrance of a passage whose summed energy is nonnegative still converges at its exit (`no_traversable_passage`). A throat is a place where a converging bundle comes out diverging, so a throat needs a negative sum: a reopening needs negative energy on average (`a_reopening_needs_negative_average`). Through the field of quanta the sum is N times the momentum, and so no converging bundle reopens (`no_traversable_passage_for_the_field_of_quanta`).

The delay of a ray is not set by the energy along that ray alone. In the weak field the delay is the integral of the null-null part of the metric along the ray, and across the rays it obeys a Poisson equation in the transverse directions whose source is the null energy summed along each ray [1]. Part XIII takes the rays on one transverse axis, the delay d i of the ray at site i measured against the straight chord through two reference rays outside the region, and the law d (i−1) − 2 d i + d (i+1) = −κ ρ i, with ρ i the null energy summed along the ray at site i. If every ray carries nonnegative summed energy, every ray is delayed and none arrives early (`the_delay_is_nonneg_on_every_ray`): were some delay negative, then at the first site where the delay reaches its lowest value the law could not hold, since the left neighbour stands strictly higher and the right neighbour no lower. An early ray needs negative summed energy on some ray (`an_early_ray_needs_negative_energy`), and through the field of quanta, each ray carrying its own state over a full period, none arrives early (`no_ray_arrives_early_through_the_field_of_quanta`). The ray's own term of the law, κ times its summed energy, is `delay`, never negative through the field (`no_shortcut_for_the_field_of_quanta`). A warp bubble that outruns light is an early arrival against light outside it, so it falls under the same theorem.

The Casimir plates are the case always offered, and the kernel computes it exactly. The stress between ideal plates is c · diag(−1, 1, 1, −3) with c > 0 and the plates normal to the last axis [6]. On every null ray parallel to the plates its null energy is zero (`casimir_null_energy_along_the_plates`): no average along the plates is negative. On the ray normal to the plates the null energy between them is negative (`casimir_null_energy_across_the_plates`). That ray passes through the plates, and the average along the complete ray includes their matter. This paper does not compute that sum. No theorem here averages over that ray, so the measured force is no counterexample to any of them.

## 7. Einstein's Solutions and the Myths of Time Travel

Table 3 reads each familiar road to the past against what Einstein's equation allows and what the kernel proves. In every row the solution stands and the journey fails.

**Table 3 · Einstein's solutions, the myths built on them, and the theorems**

| The myth | What Einstein's equation allows | What this paper proves |
|----------|-------------------|-----------------------|
| Gödel's universe lets a traveller visit the past | A rotating dust universe with a closed timelike curve through every point [15] | The loop exists (`closed_loops_exist`). No history carrying an event closes, for one record or for the world (`no_closed_timelike_curve`, `no_closed_history_of_the_world`). |
| A rotating cylinder is a time machine | Closed timelike curves near an infinite rotating cylinder [34, 36] | The same two theorems. The geometry is granted and the journey is not. |
| A clock taken around a loop comes home at the moment it left | A closed curve returns to its starting point in spacetime | The bit may return, the heat may not: two switches raise it by at least four units (`the_record_may_return_the_heat_may_not`). |
| The grandfather can be stopped | Nothing in the field equation forbids it; consistency is assumed [13] | No history unwrites a registration (`no_history_unwrites_a_registration`). No assumption of consistency is made. |
| A wormhole with moving mouths is a time machine | A traversable throat, if matter with negative null energy holds it open [26, 27] | No converging bundle reopens through the field of quanta (`no_traversable_passage_for_the_field_of_quanta`), nor through any field obeying the loan rule (`no_traversable_passage_under_the_loan_rule`). |
| A warp drive outruns light | A bubble moving faster than light, with negative energy in its wall [2, 31] | No ray through the field of quanta arrives early (`no_ray_arrives_early_through_the_field_of_quanta`). An early ray needs negative summed energy on some ray (`an_early_ray_needs_negative_energy`). |
| The Casimir effect is the exotic matter | Negative energy density between plates, measured [7, 23] | Negative at a point, never negative on average (`averaged_null_energy_condition`). Zero along the plates (`casimir_null_energy_along_the_plates`). A dip obeying the loan rule is repaid, and no negative total lasts (`casimir_flux_obeys`, `no_sustained_negative`). |
| Speed lets a traveller jump into the future and back | Proper time along a fast worldline is short | The jump forward is real: the traveller registers less (`the_travelling_twin_registers_less`). There is no road back (`no_closed_timelike_curve`). |
| The arrow of time is an illusion of the equations | Einstein's equation is symmetric in time | Every event pays heat and heat never falls (`every_event_registers`, `heat_never_falls`). |
| Chronology protection is a conjecture | Whether a loop can form is open [19] | No history carrying an event closes on any loop, formed or not (`chronology_protection`). |

## 8. The Numerical Twin

The twin of Appendix B does not prove anything and does not evaluate the theorems. It runs their objects on numbers, by roads that share no formula with the proofs, and beside them it runs the rivals the theorems exclude. It is written in Fortran 2018, double precision, no library, with a fixed generator, and Appendix C is its run.

**The twins.** Worldlines are lists of events and the count along a worldline is the sum of √(Δt² − Δx²) over its segments. The count of each twin is computed in the frame of the twin who stayed and in three moving frames, by Lorentz boosts of the events: 10 and 8 in every frame (A1), the numbers of `the_twins_in_every_frame`. A smooth trip of peak speed 0.8 is integrated by Simpson's rule and by 64-point Gauss-Legendre: both give 8.1254961028 (A2). Ten thousand random trips each register less than the twin who stayed (A3). The reciprocal readings of Section 5 are computed as slices of the home clock up to the event simultaneous with the turnaround: 3.2 and 3.2, summing to 6.4 against 10 (A4).

**Muons in a ring.** A muon at γ = 29.33 registers its rest lifetime of 2.1969811 μs [30] along its own orbit. The ring's clock counts 64.438 μs over the same span, inside two uncertainties of the measured 64.419 ± 0.058 μs [4] (B1). A rival in which a moving clock registers at the rest rate is excluded by more than a hundred uncertainties (B2).

**The field, focusing and the delay.** Two thousand random states of the field on a circle of 64 points: the summed density equals 64 times the null momentum to 1.6 × 10⁻¹¹ (C1); the sum is never negative, though 975 of the states are negative at a point, the lowest at −20.258 (C2); the kernel's example prints −2 and 2 (C3). Through every state, a bundle converging at the entrance converges at the exit (D1). A rival of exotic matter, the same waves on a mean of either sign, reopens 1368 bundles, and every one of them has negative summed density (D2). Across eight rays, each carrying its own random state, the transverse law is solved by the Thomas algorithm to a residual of 2.4 × 10⁻¹²: in a thousand configurations no ray is early, the lowest delay 433.778 (E1). The rival on the rays makes 29 configurations early, and every one of them carries negative summed energy on some ray (E2).

**The loan rule.** A hundred thousand random heat ledgers of eight steps, with loans of up to two units repaid at the next step with interest at a rate up to one half and registrations of two units and more: every one that ends settled stands at or above zero and at or above each step that repays no loan (G1). The thermal flips −2, 2, −2, 2 at zero interest close; a rival that repays short breaks the bound in 35046 of a hundred thousand histories (G2).

**Closed histories and the direction of time.** Every ledger of six steps with steps from −2 to 3 is enumerated in exact integers. Of those that obey the rule at zero interest, end settled and close, 43 in all and 42 with loans, every one repays each loan at par and does nothing else; at the rate one half no closed ledger borrows (H1). A hundred thousand ledgers built of loans paid by their own neighbour, after or before, never sum below zero, the least total 1.0688. Of 6418 ledgers paid after and read backward, every one keeps its total, and 6383 break the rule that repays after (H2). A rival in which one step pays the loans on both its sides breaks the bound in 41068 of a hundred thousand (H3).

**Casimir.** Over 1000 rays along the plates the null energy is zero to 3.3 × 10⁻¹⁶ (F1). Across the plates it is −4c, printed and not counted, since it is the arithmetic of the given tensor.

Nineteen checks pass and none fails. As a note, the velocity part of the rate of a clock in a circular orbit of the radius of the navigation satellites is −7.213 μs a day, the figure of about 7 μs a day given for the satellite clocks [3]; the gravitational part is outside this kernel. The twin is not a new prediction. The ageing it prints was measured long ago, and it is printed here to show the counts and their rivals on numbers.

## 9. What Is Proved, What Is Read, What Is Cited

Every theorem named in this paper is proved in Appendix A for every history, every path and every state its hypotheses admit. The physics enters at six readings, each stated where it is used, and the results the paper leans on without proving are cited. Table 4 lists them.

**Table 4 · The standing of each part**

| Statement | Standing |
|------------------------|--------------------|
| Sections 2 to 7: every theorem named | Proved in Appendix A. The capstone `no_time_machine` depends on the three standard axioms of Lean, and `no_history_unwrites_a_registration` on none. |
| A physical history is read on a record whose changes are switches of the carried kind, and its time is the count of its registrations | Read, at the grade of [20, 21] |
| A moving clock registers at the rate √(1 − v²) of the flat metric | Read from the flat metric |
| The free field's null energy on a null line has the form of `density`, and a full period of the null circle reads the complete line | Read, as the normal-ordered free field, the free light-front vacuum carrying no null momentum [5, 22] |
| At a positive temperature the record's heat is kept on a ledger whose loans obey the loan rule | Read |
| The null energy of a field along a ray obeys the loan rule, or its matched form in either direction of time | Read, as the quantum interest proved for the massless scalar field in two and four dimensions and implied by the quantum inequalities [11], and for free scalar fields in four dimensions with the repayment before or after [32] |
| A bundle focuses by the Raychaudhuri equation in step form, and the weak-field delay obeys the transverse Poisson law along one transverse axis | Read, with Einstein's coupling in units [1, 14, 33] |
| Topological censorship; the time-delay theorem under the pointwise condition; the averaged condition for interacting fields in flat spacetime | Cited, not formalised [10, 12, 14, 18] |
| The invariance of the interval under every boost below light speed | Proved in Appendix A (`interval_is_frame_free`), and checked on numbers by the twin |
| The Casimir stress tensor | Cited [6] and checked on numbers by the twin |

## 10. Falsifiers

Two observations would break the paper's own physical theorems.

**F1. A switch without its heat.** A record of the carried kind, a two-well domain switched by a field, that changes state while releasing less than the switching price the kernel computes, two units in the kernel's units, or a clock that comes back from any loop registering no more than when it left after registering on the way, or a history at any temperature that returns to where it began after a switch that repaid no loan or repaid more than its loan, breaks `every_event_registers`, `a_closed_history_registers_nothing` or `a_closed_history_repays_exactly` on its reading, and with it Sections 3 to 5.

**F2. A negative average.** A state of a free quantum field whose null energy, averaged along a complete null line, is negative, or a signal through ordinary matter and radiation that arrives before light through empty space between the same two points, breaks `averaged_null_energy_condition` on its reading, and with it Sections 6 and 7.

## 11. Closure

Einstein's loops exist and carry nothing. The equation allows a closed curve through spacetime, and the kernel grants it. What travels a curve is a history, and a history is made of events, and every event pays its heat. Heat never falls, so a history that carries one event never closes, and the only closed history is one in which nothing happens. At a positive temperature what closes is a loan repaid at par, never a registration. No history unwrites a registration, so the grandfather is never reached. The twins carry two counts, and two counts settle by comparison: the twin who stayed is never the younger and the twin who moved is. Wormholes and warp drives ask for an average of negative energy, and the field of quanta has none: its averaged null energy is its momentum, a count. No passage opens through it and no ray arrives early. Where a field borrows, the loan rule makes it repay, before or after, so no negative total lasts and no throat stays open. There is no time machine.

## Disclosure

The gates, the logic, the screen and the criteria of this work are hand coded by the author, and the final conclusion is the author's. The Lean file is written by a language model under the author's direct supervision. Parts I to V of Appendix A are the Chronology Protection Seed v0.3 in its form patched for Lean 4.33.1, public at repository commit 6116fd3, carried with every statement, definition and proof unchanged and its headings and docstrings set to this paper's numbering. Its Parts I to III carry the kernel of *The Arrow Has Two Branches* [20] with every statement and definition unchanged, the closing step of four derivative lemmas re-pointed for Lean 4.33.1, a patch of 29 November 2026 made at the author's direction. Part XIV is the Averaged Condition Seed v0.1, public at repository commit 961d9ad, carried with every statement, definition and proof unchanged and its docstrings re-punctuated. Parts VI to XIII, XV and XVI are written for this paper. Appendix A compiles on Lean 4.19.0 with Mathlib [25, 28], the toolchain the repository pins, with no error; its capstone `no_time_machine` depends on Lean's three standard axioms. The twin of Appendix B compiles with gfortran, standard 2018, all warnings on, with none printed. The measured values of Sections 5 and 8 are taken from the papers cited.

## References

1. Aichelburg, P. C. and Sexl, R. U. (1971). On the gravitational field of a massless particle. *General Relativity and Gravitation* 2(4), 303–312.
2. Alcubierre, M. (1994). The warp drive: hyper-fast travel within general relativity. *Classical and Quantum Gravity* 11(5), L73–L77.
3. Ashby, N. (2003). Relativity in the Global Positioning System. *Living Reviews in Relativity* 6, 1.
4. Bailey, J., Borer, K., Combley, F., Drumm, H., Farley, F. J. M., Field, J. H., Flegel, W., Hattersley, P. M., Krienen, F., Lange, F., Picasso, E. and von Rüden, W. (1977). Measurements of relativistic time dilatation for positive and negative muons in a circular orbit. *Nature* 268, 301–305.
5. Brodsky, S. J., Pauli, H.-C. and Pinsky, S. S. (1998). Quantum chromodynamics and other field theories on the light cone. *Physics Reports* 301(4–6), 299–486.
6. Brown, L. S. and Maclay, G. J. (1969). Vacuum stress between conducting plates: an image solution. *Physical Review* 184(5), 1272–1279.
7. Casimir, H. B. G. (1948). On the attraction between two perfectly conducting plates. *Proceedings of the Koninklijke Nederlandse Akademie van Wetenschappen* 51, 793–795.
8. Einstein, A. (1905). Zur Elektrodynamik bewegter Körper. *Annalen der Physik* 17, 891–921.
9. Epstein, H., Glaser, V. and Jaffe, A. (1965). Nonpositivity of the energy density in quantized field theories. *Il Nuovo Cimento* 36, 1016–1022.
10. Faulkner, T., Leigh, R. G., Parrikar, O. and Wang, H. (2016). Modular Hamiltonians for deformed half-spaces and the averaged null energy condition. *Journal of High Energy Physics* 2016(9), 038.
11. Ford, L. H. and Roman, T. A. (1999). The quantum interest conjecture. *Physical Review D* 60(10), 104018.
12. Friedman, J. L., Schleich, K. and Witt, D. M. (1993). Topological censorship. *Physical Review Letters* 71(10), 1486–1489.
13. Friedman, J., Morris, M. S., Novikov, I. D., Echeverria, F., Klinkhammer, G., Thorne, K. S. and Yurtsever, U. (1990). Cauchy problem in spacetimes with closed timelike curves. *Physical Review D* 42(6), 1915–1930.
14. Gao, S. and Wald, R. M. (2000). Theorems on gravitational time delay and related issues. *Classical and Quantum Gravity* 17(24), 4999–5008.
15. Gödel, K. (1949). An example of a new type of cosmological solutions of Einstein's field equations of gravitation. *Reviews of Modern Physics* 21(3), 447–450.
16. Hafele, J. C. and Keating, R. E. (1972a). Around-the-world atomic clocks: predicted relativistic time gains. *Science* 177(4044), 166–168.
17. Hafele, J. C. and Keating, R. E. (1972b). Around-the-world atomic clocks: observed relativistic time gains. *Science* 177(4044), 168–170.
18. Hartman, T., Kundu, S. and Tajdini, A. (2017). Averaged null energy condition from causality. *Journal of High Energy Physics* 2017(7), 066.
19. Hawking, S. W. (1992). Chronology protection conjecture. *Physical Review D* 46(2), 603–611.
20. Islam, M. F. (2026a). *The Arrow Has Two Branches*, edition 2.0.0, with its kernel SPHYS_Two_Branches_CC.lean. <https://github.com/1000sapients/Trisduction/commit/bf03609>
21. Islam, M. F. (2026b). *Gravity and Quantum Gravity as a Machine-Checked Mathematical Theorem*, edition 1.0.0. <https://doi.org/10.5281/zenodo.24613521>
22. Klinkhammer, G. (1991). Averaged energy conditions for free scalar fields in flat spacetime. *Physical Review D* 43(8), 2542–2548.
23. Lamoreaux, S. K. (1997). Demonstration of the Casimir force in the 0.6 to 6 μm range. *Physical Review Letters* 78(1), 5–8.
24. Langevin, P. (1911). L'évolution de l'espace et du temps. *Scientia* 10, 31–54.
25. The mathlib Community (2020). The Lean mathematical library. *Proceedings of the 9th ACM SIGPLAN International Conference on Certified Programs and Proofs*, 367–381.
26. Morris, M. S. and Thorne, K. S. (1988). Wormholes in spacetime and their use for interstellar travel: a tool for teaching general relativity. *American Journal of Physics* 56(5), 395–412.
27. Morris, M. S., Thorne, K. S. and Yurtsever, U. (1988). Wormholes, time machines, and the weak energy condition. *Physical Review Letters* 61(13), 1446–1449.
28. de Moura, L. and Ullrich, S. (2021). The Lean 4 theorem prover and programming language. *Automated Deduction, CADE 28*, LNCS 12699, 625–635.
29. Olum, K. D. (1998). Superluminal travel requires negative energies. *Physical Review Letters* 81(17), 3567–3570.
30. Particle Data Group (2024). Review of Particle Physics. *Physical Review D* 110, 030001.
31. Pfenning, M. J. and Ford, L. H. (1997). The unphysical nature of "warp drive". *Classical and Quantum Gravity* 14(7), 1743–1751.
32. Pretorius, F. (2000). Quantum interest for scalar fields in Minkowski spacetime. *Physical Review D* 61(6), 064005.
33. Raychaudhuri, A. (1955). Relativistic cosmology. I. *Physical Review* 98(4), 1123–1126.
34. van Stockum, W. J. (1937). The gravitational field of a distribution of particles rotating about an axis of symmetry. *Proceedings of the Royal Society of Edinburgh* 57, 135–154.
35. Stoner, E. C. and Wohlfarth, E. P. (1948). A mechanism of magnetic hysteresis in heterogeneous alloys. *Philosophical Transactions of the Royal Society A* 240(826), 599–642.
36. Tipler, F. J. (1974). Rotating cylinders and the possibility of global causality violation. *Physical Review D* 9(8), 2203–2206.
37. Visser, M. (1995). *Lorentzian Wormholes: From Einstein to Hawking*. AIP Press, Woodbury NY.

## Appendix A · SPHYS_No_Time_Machine_CC.lean

The kernel of this paper, printed whole. Lean 4.19.0 with Mathlib, no axiom declared, no sorry. It compiles with no error. It prints the nineteen #print axioms lines at its end and four style notes of the linter, one at each of the four carried lemmas whose closing step is re-pointed for Lean 4.33.1, as its header records. Parts I to V and Part XIV are the seeds the author's 4.33.1 check passed; Parts VI to XIII, XV and XVI are compiled on 4.19.0. Every theorem named in Sections 1 to 10 is here under that name.

```lean
/-
  SPHYS_No_Time_Machine_CC.lean · v1.0.0 · the kernel of the paper "No Time Machine as a New Mathematical Theorem".
  Lean 4 with Mathlib. Claude-coded (_CC), written under the direct supervision of the author.

  RATIONALE. Two questions, one kernel. Can a history close on itself, and can spacetime be cut short? The first is
    answered on the record's own arrow: every event pays heat, so the only closed history is one where nothing
    happens, no history unwrites a registration, and the twins settle by the count each clock carries along its own
    path. The second is answered on the field of quanta: its null energy averaged along a null line is its null
    momentum, a sum of momenta times counts, never negative; so a converging bundle of light obeying the
    Raychaudhuri equation never reopens and no ray arrives early. Wormholes and warp drives need the negative
    average no field of quanta has.
  DESIGN.
    Parts I to III   carried from SPHYS_Two_Branches_CC.lean (The Arrow Has Two Branches): the energy of one
                     domain, the step of the record, the heat released, a_switch_costs_at_least_two,
                     heat_monotone, a_cycle_costs_at_least_four. Every statement and definition unchanged.
                     Parts I to V are the Chronology Protection Seed v0.3 in its 4.33.1-patched form (repository
                     commit 6116fd3), carried with every statement, definition and proof unchanged.
    Part IV          (CHRONO) every_change_is_a_registration, the_heat_counts_the_registrations,
                     every_event_registers, the_only_closed_history_is_one_where_nothing_happens,
                     the_record_may_return_the_heat_may_not, no_closed_timelike_curve, no_history_revisits_its_past,
                     closed_loops_exist, no_history_unwrites_a_registration.
    Part V           (CHRONO) the twins: registeredTime, the_twin_at_rest_registers_the_whole_time,
                     the_inertial_twin_registers_most, the_travelling_twin_registers_less, no_twin_paradox;
                     the part capstone chronology_protection.
    Parts VI to X    (SHORTCUT) averaged_null_energy_is_the_momentum, the_null_momentum_is_a_count,
                     a_zero_mode_adds_nothing,
                     averaged_null_energy_condition, the_density_can_be_negative, raychaudhuri_focuses,
                     no_traversable_passage_for_the_field_of_quanta, no_shortcut_for_the_field_of_quanta,
                     a_reopening_needs_negative_average, a_shortcut_needs_negative_average,
                     casimir_null_energy_along_the_plates, casimir_null_energy_across_the_plates;
                     the part capstone no_shortcut_through_spacetime.
    Part XI          (WORLD) a world of any number of records: every_world_event_registers,
                     no_closed_history_of_the_world.
    Part XII         (FRAME) the count in every frame: interval_is_frame_free, the_count_is_frame_free,
                     the_path_count_is_frame_free; the straight path: the_straight_path_registers_most,
                     the_turning_path_registers_less; the_twins_in_every_frame.
    Part XIII        (TRANSVERSE) the weak-field delay across the rays: the_delay_is_nonneg_on_every_ray,
                     an_early_ray_needs_negative_energy, no_ray_arrives_early_through_the_field_of_quanta.
    Part XIV         (AVG) carried from the Averaged Condition Seed v0.1 (repository commit 961d9ad): ledger,
                     LoanRule, invariant, debt_bounded, settled_total_nonneg, dip_repaid_with_interest,
                     no_sustained_negative, casimirFlux, casimir_flux_obeys, averaged_condition. Statements,
                     definitions and proofs unchanged; docstrings re-punctuated.
    Part XV          (LOAN) the loan rule at work: ledger_eq_sum, settled_bound,
                     a_closed_history_registers_nothing, thermal_flips_close,
                     no_traversable_passage_under_the_loan_rule, no_ray_arrives_early_under_the_loan_rule;
                     loan_rule_shift, ledger_add, a_closed_history_repays_exactly, the_zero_temperature_limit,
                     at_positive_interest_nothing_happens; the matched rule, blind to the direction of time:
                     Matched, matched_total_nonneg, the_loan_rule_is_matched, matched_reverse, reverse_total,
                     the_reversed_dip, a_shared_payer_breaks_the_bound, no_traversable_passage_under_matched_loans,
                     no_ray_arrives_early_under_matched_loans.
    Part XVI         (NTM) the capstone no_time_machine, the conjunction of the part capstones and of the
                     theorems of Parts XI to XV.
  PATCH (29 Nov 2026, at the author's direction). The closing steps of the four carried derivative lemmas
    (energy_hasDerivAt, slope_hasDerivAt, energy2_hasDerivAt, slope2_hasDerivAt) are re-pointed for Lean 4.33.1:
    where the record read `convert this using 1` then `unfold ...; ring`, they now close every congruence goal by
    `first | rfl | (simp only [...]; ring)`. Lean 4.33's `convert` also leaves an instance-equality goal (closed by
    `rfl`) ahead of the derivative goal, and its `unfold` no longer reaches the definition there. No statement or
    definition changed. In the same move, the new parts close definitions by `simp only [...]`, never by `unfold`.
  CHECKED. This file compiles on Lean 4.19.0 with Mathlib (the toolchain the repository pins) with no error. It prints
    the #print axioms lines and four style notes of the linter unnecessarySeqFocus, one at each patched lemma: on
    4.19.0 `convert` leaves one goal there, so `<;>` reads as unneeded; on 4.33.1 it leaves two and is needed. The
    patch is kept verbatim. Parts I to V carry the patch the author's 4.33.1 check passed.
  STANDING. Read, not proved, each at its grade in the record: that a physical history is read on a record whose
    changes are switches of the carried kind; that a moving clock registers at the rate of the flat metric; that
    the field's density has the form of Part VI (normal-ordered free field on a null line); the Raychaudhuri
    equation in step form with Einstein's coupling in units; topological censorship (Friedman, Schleich and Witt
    1993); the weak-field delay as the transverse Poisson law along one transverse axis; the Casimir stress tensor;
    that at a positive temperature the record's heat is kept on a ledger whose loans obey the loan rule; that the null
    energy of a field along a ray obeys the loan rule, the discrete shape of the quantum inequalities.
  NON-NEGOTIABLE. No axiom declared, no sorry, no native_decide. Every statement and definition of the carried block
    is the record's own. No hypothesis is pointwise in the energy. Every capstone is pinned by #print axioms.
  RISKS. The carried model of Parts I to V is one domain at zero temperature; Part XI lifts it to any number
    of domains and Part XV to a positive temperature, the bath's loans kept under the loan rule of Part XIV.
    The field part is a full period of a null circle, the complete line its long-period reading. Each reading
    is stated in the paper where its theorem is used.
    Parts VI to XIII, XV and XVI have not yet been compiled on Lean 4.33.1 (Part XIV passed the author's check);
    the cache of that toolchain was out of reach of the build machine. Run that check before the kernel is pinned
    to 4.33.1.
-/
import Mathlib.Algebra.GeomSum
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

/-! ## Part IV. Chronology on the record -/

namespace CHRONO
open SPHYS.Arrow

/-- THE GENERIC LAW: a count that never falls and rises by at least c > 0 at every change of the state forbids a
    closed history in which anything changes. -/
theorem no_closed_history_with_a_change {S : Type*} (x : ℕ → S) (q : ℕ → ℝ) (c : ℝ) (hc : 0 < c)
    (mono : ∀ n, q n ≤ q (n + 1)) (pays : ∀ n, x (n + 1) ≠ x n → q n + c ≤ q (n + 1))
    {m n k : ℕ} (hk1 : m ≤ k) (hk2 : k < n) (hch : x (k + 1) ≠ x k) : (x n, q n) ≠ (x m, q m) := by
  have M : Monotone q := monotone_nat_of_le_succ mono
  have a := M hk1
  have b := pays k hch
  have d := M (Nat.succ_le_of_lt hk2)
  intro e
  have : q n = q m := congrArg Prod.snd e
  linarith

/-- HEAT NEVER FALLS along a history of the record. -/
theorem heat_never_falls (h : ℕ → ℝ) (s0 : Bool) : Monotone (heat h s0) :=
  monotone_nat_of_le_succ (heat_monotone h s0)

/-- EVERY CHANGE IS A REGISTRATION: a step that changes the record releases at least two units of heat. -/
theorem every_change_is_a_registration (h : ℕ → ℝ) (s0 : Bool) (n : ℕ)
    (hc : run h s0 (n + 1) ≠ run h s0 n) : heat h s0 n + 2 ≤ heat h s0 (n + 1) := by
  have a := a_switch_costs_at_least_two (h := h n) (s := run h s0 n) hc
  show heat h s0 n + 2 ≤ heat h s0 n + released (h n) (run h s0 n)
  linarith

/-- The count of registrations along a history: the number of steps that changed the record. -/
noncomputable def registrations (h : ℕ → ℝ) (s0 : Bool) : ℕ → ℕ
  | 0 => 0
  | n + 1 => registrations h s0 n + (if run h s0 (n + 1) = run h s0 n then 0 else 1)

/-- THE HEAT COUNTS THE REGISTRATIONS: the heat released is at least two units per registration. -/
theorem the_heat_counts_the_registrations (h : ℕ → ℝ) (s0 : Bool) :
    ∀ n, 2 * (registrations h s0 n : ℝ) ≤ heat h s0 n := by
  intro n
  induction n with
  | zero => simp [registrations, heat]
  | succ k ih =>
    by_cases e : run h s0 (k + 1) = run h s0 k
    · have := heat_monotone h s0 k
      simp only [registrations, e, if_true, Nat.add_zero]; linarith
    · have := every_change_is_a_registration h s0 k e
      simp only [registrations, e, if_false]; push_cast; linarith

/-- THE UNIVERSE NEVER RETURNS ONCE ANYTHING HAPPENS: the record together with its heat never comes back to an
    earlier state across a step that changed the record. -/
theorem the_universe_never_returns_once_anything_happens (h : ℕ → ℝ) (s0 : Bool) {m n k : ℕ}
    (hk1 : m ≤ k) (hk2 : k < n) (hch : run h s0 (k + 1) ≠ run h s0 k) :
    (run h s0 n, heat h s0 n) ≠ (run h s0 m, heat h s0 m) :=
  no_closed_history_with_a_change (run h s0) (heat h s0) 2 (by norm_num) (heat_monotone h s0)
    (every_change_is_a_registration h s0) hk1 hk2 hch

/-- THE ONLY CLOSED HISTORY IS ONE WHERE NOTHING HAPPENS. -/
theorem the_only_closed_history_is_one_where_nothing_happens (h : ℕ → ℝ) (s0 : Bool) {m n : ℕ}
    (hclosed : (run h s0 n, heat h s0 n) = (run h s0 m, heat h s0 m)) :
    ∀ k, m ≤ k → k < n → run h s0 (k + 1) = run h s0 k := by
  intro k hk1 hk2
  by_contra hne
  exact the_universe_never_returns_once_anything_happens h s0 hk1 hk2 hne hclosed

theorem bool_two_changes (a b c : Bool) (h1 : b ≠ a) (h2 : c ≠ b) : c = a := by
  cases a <;> cases b <;> cases c <;> simp_all

/-- THE RECORD MAY RETURN, THE HEAT MAY NOT: two changes bring the bit back and release at least four units. -/
theorem the_record_may_return_the_heat_may_not (h : ℕ → ℝ) (s0 : Bool) (n : ℕ)
    (c1 : run h s0 (n + 1) ≠ run h s0 n) (c2 : run h s0 (n + 2) ≠ run h s0 (n + 1)) :
    run h s0 (n + 2) = run h s0 n ∧ heat h s0 n + 4 ≤ heat h s0 (n + 2) :=
  ⟨bool_two_changes _ _ _ c1 c2, a_cycle_costs_at_least_four h s0 n c1 c2⟩

/-- A history of n steps from a to c under a step relation. -/
inductive Path {S : Type*} (step : S → S → Prop) : S → S → ℕ → Prop
  | here (a : S) : Path step a a 0
  | next {a b c : S} {n : ℕ} : step a b → Path step b c n → Path step a c (n + 1)

/-- An event of the universe: one field step that changes the record, its heat released into the bath. -/
def eventStep (u v : Bool × ℝ) : Prop :=
  ∃ f : ℝ, step f u.1 ≠ u.1 ∧ v = (step f u.1, u.2 + released f u.1)

/-- EVERY EVENT REGISTERS: each event raises the heat count by at least two units. A theorem of the carried record,
    not an assumption. -/
theorem every_event_registers : ∀ u v, eventStep u v → u.2 + 2 ≤ v.2 := by
  rintro u v ⟨f, hf, rfl⟩
  have := a_switch_costs_at_least_two hf
  show u.2 + 2 ≤ u.2 + released f u.1
  linarith

theorem the_count_grows : ∀ {a c : Bool × ℝ} {n : ℕ}, Path eventStep a c n → a.2 + 2 * n ≤ c.2 := by
  intro a c n p
  induction p with
  | here _ => simp
  | next hab _ ih => have := every_event_registers _ _ hab; push_cast; linarith

/-- NO CLOSED TIMELIKE CURVE: no history of one event or more returns the universe to where it began. -/
theorem no_closed_timelike_curve (a : Bool × ℝ) (n : ℕ) (hn : 0 < n) : ¬ Path eventStep a a n := by
  intro p
  have := the_count_grows p
  have : (0 : ℝ) < n := by exact_mod_cast hn
  linarith

/-- NO HISTORY REVISITS ITS PAST. -/
theorem no_history_revisits_its_past {a b c : Bool × ℝ} {n m : ℕ} (p : Path eventStep a b n)
    (q : Path eventStep b c m) (hm : 0 < m) : c ≠ a := by
  intro e
  have h1 := the_count_grows p
  have h2 := the_count_grows q
  have : (0 : ℝ) < m := by exact_mod_cast hm
  have hn : (0 : ℝ) ≤ n := by exact_mod_cast Nat.zero_le n
  rw [e] at h2; linarith

/-- CLOSED LOOPS EXIST AS GEOMETRY: a loop under a step relation that pays nothing. The geometry stays; what it
    lacks is an event. -/
theorem closed_loops_exist : Path (fun (_ _ : Unit) => True) () () 1 :=
  Path.next trivial (Path.here ())

/-- Append-only records: a registration appends one event. -/
def Append {E : Type*} (r r' : List E) : Prop := ∃ e, r' = r ++ [e]

theorem the_past_is_kept {E : Type*} : ∀ {r r' : List E} {n : ℕ}, Path Append r r' n → ∀ e, e ∈ r → e ∈ r' := by
  intro r r' n p
  induction p with
  | here _ => exact fun _ h => h
  | next hab _ ih =>
    intro e he; obtain ⟨x, hx⟩ := hab
    exact ih e (by rw [hx]; exact List.mem_append_left _ he)

/-- NO HISTORY UNWRITES A REGISTRATION: the grandfather case. -/
theorem no_history_unwrites_a_registration {E : Type*} {r r' : List E} {n : ℕ} (e : E) (he : e ∈ r)
    (p : Path Append r r' n) : e ∈ r' :=
  the_past_is_kept p e he

/-! ## Part V. The twins

Each twin's time is the count its own clock registers along its own path. A clock moving at speed v against the
rest clock registers at the rate sqrt (1 - v ^ 2) of the rest clock (light speed one), the rate of the flat metric.
The comparison of the two twins is one comparison of two numbers, each carried by its own path; no frame enters it,
so no question of whose clock runs slow can be asked. -/

/-- The time a clock registers along a path of speed v over T units of the rest clock. -/
noncomputable def registeredTime (v : ℝ → ℝ) (T : ℝ) : ℝ := ∫ t in (0 : ℝ)..T, Real.sqrt (1 - v t ^ 2)

/-- THE TWIN AT REST REGISTERS THE WHOLE TIME. -/
theorem the_twin_at_rest_registers_the_whole_time (T : ℝ) : registeredTime (fun _ => 0) T = T := by
  simp [registeredTime]

theorem rate_le_one (x : ℝ) : Real.sqrt (1 - x ^ 2) ≤ 1 := by
  rw [Real.sqrt_le_one]; nlinarith [sq_nonneg x]

theorem rate_continuousOn (v : ℝ → ℝ) (T : ℝ) (hv : ContinuousOn v (Set.Icc 0 T)) :
    ContinuousOn (fun t => Real.sqrt (1 - v t ^ 2)) (Set.Icc 0 T) :=
  (continuousOn_const.sub (hv.pow 2)).sqrt

/-- THE INERTIAL TWIN REGISTERS MOST: along any path, a clock registers at most the time of the twin at rest. -/
theorem the_inertial_twin_registers_most (v : ℝ → ℝ) (T : ℝ) (hT : 0 ≤ T) (hv : ContinuousOn v (Set.Icc 0 T)) :
    registeredTime v T ≤ T := by
  have hi : IntervalIntegrable (fun t => Real.sqrt (1 - v t ^ 2)) MeasureTheory.volume 0 T := by
    apply ContinuousOn.intervalIntegrable; rw [Set.uIcc_of_le hT]; exact rate_continuousOn v T hv
  have := intervalIntegral.integral_mono_on hT hi intervalIntegrable_const (fun t _ => rate_le_one (v t))
  simpa [registeredTime] using this

/-- THE TRAVELLING TWIN REGISTERS LESS: if the path moves at any instant, its clock registers strictly less than
    the twin at rest. -/
theorem the_travelling_twin_registers_less (v : ℝ → ℝ) (T : ℝ) (hT : 0 < T) (hv : ContinuousOn v (Set.Icc 0 T))
    (c : ℝ) (hc : c ∈ Set.Icc 0 T) (hmove : v c ≠ 0) : registeredTime v T < T := by
  have hlt : Real.sqrt (1 - v c ^ 2) < 1 := by
    rw [Real.sqrt_lt' one_pos]
    have : 0 < v c ^ 2 := lt_of_le_of_ne (sq_nonneg _) (Ne.symm (pow_ne_zero 2 hmove))
    linarith
  have := intervalIntegral.integral_lt_integral_of_continuousOn_of_le_of_exists_lt hT
    (rate_continuousOn v T hv) continuousOn_const (fun t _ => rate_le_one (v t)) ⟨c, hc, hlt⟩
  simpa [registeredTime] using this

/-- NO TWIN PARADOX: the twin at rest is never the younger, and a twin who moved at any instant is strictly the
    younger. The verdict is one comparison of two registered counts; no frame enters it. -/
theorem no_twin_paradox (v : ℝ → ℝ) (T : ℝ) (hT : 0 < T) (hv : ContinuousOn v (Set.Icc 0 T)) :
    registeredTime v T ≤ registeredTime (fun _ => 0) T ∧
    ((∃ c ∈ Set.Icc 0 T, v c ≠ 0) → registeredTime v T < registeredTime (fun _ => 0) T) := by
  rw [the_twin_at_rest_registers_the_whole_time]
  exact ⟨the_inertial_twin_registers_most v T hT.le hv,
    fun ⟨c, hc, hm⟩ => the_travelling_twin_registers_less v T hT hv c hc hm⟩

/-- CHRONOLOGY PROTECTION. On the record's own arrow: every event registers and pays heat; no closed history of
    the universe contains an event; the bit may return but its heat may not; closed loops exist as geometry and
    carry no event; no history unwrites a registration. -/
theorem chronology_protection :
    (∀ u v, eventStep u v → u.2 + 2 ≤ v.2) ∧
    (∀ (a : Bool × ℝ) (n : ℕ), 0 < n → ¬ Path eventStep a a n) ∧
    (∀ (h : ℕ → ℝ) (s0 : Bool) {m n : ℕ}, (run h s0 n, heat h s0 n) = (run h s0 m, heat h s0 m) →
      ∀ k, m ≤ k → k < n → run h s0 (k + 1) = run h s0 k) ∧
    (∀ (h : ℕ → ℝ) (s0 : Bool) (n : ℕ), 2 * (registrations h s0 n : ℝ) ≤ heat h s0 n) ∧
    Path (fun (_ _ : Unit) => True) () () 1 ∧
    (∀ {E : Type} {r r' : List E} {n : ℕ} (e : E), e ∈ r → Path Append r r' n → e ∈ r') ∧
    (∀ (v : ℝ → ℝ) (T : ℝ), 0 < T → ContinuousOn v (Set.Icc 0 T) →
      registeredTime v T ≤ registeredTime (fun _ => 0) T ∧
      ((∃ c ∈ Set.Icc 0 T, v c ≠ 0) → registeredTime v T < registeredTime (fun _ => 0) T)) :=
  ⟨every_event_registers, no_closed_timelike_curve,
   fun h s0 _ _ hc => the_only_closed_history_is_one_where_nothing_happens h s0 hc,
   fun h s0 n => the_heat_counts_the_registrations h s0 n,
   closed_loops_exist,
   fun e he p => no_history_unwrites_a_registration e he p,
   no_twin_paradox⟩

end CHRONO

namespace SHORTCUT
open Finset

/-! ## Part VI. The averaged null energy of the field of quanta -/

/-- A WAVE AVERAGES TO ZERO: over a full period, the powers of a root of unity other than one sum to zero. -/
theorem a_wave_averages_to_zero (ζ : ℂ) (N m : ℕ) (hN : ζ ^ N = 1) (hm : ζ ^ m ≠ 1) :
    ∑ x ∈ range N, (ζ ^ m) ^ x = 0 := by
  rw [geom_sum_eq hm, ← pow_mul, mul_comm, pow_mul, hN, one_pow, sub_self, zero_div]

/-- The null momentum of the field: each mode's momentum times its count. -/
def momentum {M : ℕ} (p n : Fin M → ℕ) : ℝ := ∑ k, (p k : ℝ) * (n k : ℝ)

/-- THE NULL MOMENTUM IS A COUNT: momenta and counts are whole numbers, so it is never negative. -/
theorem the_null_momentum_is_a_count {M : ℕ} (p n : Fin M → ℕ) : 0 ≤ momentum p n :=
  Finset.sum_nonneg (fun _ _ => by positivity)

/-- A ZERO MODE ADDS NOTHING: a mode of null momentum zero, the zero mode of the circle, leaves the null momentum,
    and so the null energy summed over a period, unchanged whatever its count. -/
theorem a_zero_mode_adds_nothing {M : ℕ} (p n : Fin M → ℕ) (k : Fin M) (hk : p k = 0) (c : ℕ) :
    momentum p (Function.update n k c) = momentum p n := by
  unfold momentum
  apply Finset.sum_congr rfl
  intro i _
  by_cases h : i = k
  · subst h; simp [hk]
  · simp [Function.update_apply, h]

/-- The null energy density at the point x: the momentum of the field plus waves with wavenumbers m j. -/
noncomputable def density {M J : ℕ} (ζ : ℂ) (p n : Fin M → ℕ) (w : Fin J → ℂ) (m : Fin J → ℕ) (x : ℕ) : ℝ :=
  momentum p n + (∑ j, w j * (ζ ^ m j) ^ x).re

/-- THE AVERAGED NULL ENERGY IS THE MOMENTUM: over a full period the waves vanish and the density sums to N times
    the null momentum. -/
theorem averaged_null_energy_is_the_momentum {M J : ℕ} (ζ : ℂ) (N : ℕ) (hN : ζ ^ N = 1) (p n : Fin M → ℕ)
    (w : Fin J → ℂ) (m : Fin J → ℕ) (hm : ∀ j, ζ ^ m j ≠ 1) :
    ∑ x ∈ range N, density ζ p n w m x = N * momentum p n := by
  simp only [density]
  rw [Finset.sum_add_distrib, Finset.sum_const, Finset.card_range, nsmul_eq_mul]
  have hw : ∑ x ∈ range N, (∑ j, w j * (ζ ^ m j) ^ x).re = 0 := by
    rw [← Complex.re_sum, Finset.sum_comm]
    have : ∀ j, ∑ x ∈ range N, w j * (ζ ^ m j) ^ x = 0 := fun j => by
      rw [← Finset.mul_sum, a_wave_averages_to_zero ζ N (m j) hN (hm j), mul_zero]
    simp [this]
  rw [hw, add_zero]

/-- THE AVERAGED NULL ENERGY CONDITION for the field of quanta: over a full period the density never sums
    below zero. -/
theorem averaged_null_energy_condition {M J : ℕ} (ζ : ℂ) (N : ℕ) (hN : ζ ^ N = 1) (p n : Fin M → ℕ)
    (w : Fin J → ℂ) (m : Fin J → ℕ) (hm : ∀ j, ζ ^ m j ≠ 1) :
    0 ≤ ∑ x ∈ range N, density ζ p n w m x := by
  rw [averaged_null_energy_is_the_momentum ζ N hN p n w m hm]
  exact mul_nonneg (Nat.cast_nonneg N) (the_null_momentum_is_a_count p n)

/-- THE DENSITY CAN BE NEGATIVE AT A POINT: one quantum of momentum one, one wave of weight three, period two.
    The density at the second point is minus two; its sum over the period is two, its average one. -/
theorem the_density_can_be_negative :
    density (-1 : ℂ) (fun _ : Fin 1 => 1) (fun _ => 1) (fun _ : Fin 1 => (3 : ℂ)) (fun _ => 1) 1 = -2 ∧
    0 ≤ ∑ x ∈ range 2, density (-1 : ℂ) (fun _ : Fin 1 => 1) (fun _ => 1) (fun _ : Fin 1 => (3 : ℂ)) (fun _ => 1) x ∧
    ∑ x ∈ range 2, density (-1 : ℂ) (fun _ : Fin 1 => 1) (fun _ => 1) (fun _ : Fin 1 => (3 : ℂ)) (fun _ => 1) x = 2 := by
  refine ⟨?_, averaged_null_energy_condition (-1) 2 (by norm_num) _ _ _ _ (fun _ => by norm_num), ?_⟩
  · simp [density, momentum]; norm_num
  · rw [averaged_null_energy_is_the_momentum (-1) 2 (by norm_num) _ _ _ _ (fun _ => by norm_num)]
    simp [momentum]

/-! ## Part VII. Focusing -/

/-- THE RAYCHAUDHURI EQUATION FOCUSES: in steps, the expansion loses its square, the shear's square and the null
    energy, so it drops by at least the null energy. -/
theorem raychaudhuri_focuses (θ σ ρ : ℕ → ℝ) (hR : ∀ i, θ (i + 1) = θ i - θ i ^ 2 / 2 - σ i ^ 2 - ρ i) :
    ∀ i, θ (i + 1) ≤ θ i - ρ i := by
  intro i; rw [hR i]; nlinarith [sq_nonneg (θ i), sq_nonneg (σ i)]

/-- THE EXPANSION IS BOUNDED BY THE AVERAGED ENERGY. -/
theorem expansion_bound (θ ρ : ℕ → ℝ) (h : ∀ i, θ (i + 1) ≤ θ i - ρ i) :
    ∀ n, θ n ≤ θ 0 - ∑ i ∈ range n, ρ i := by
  intro n
  induction n with
  | zero => simp
  | succ k ih => rw [Finset.sum_range_succ]; have := h k; linarith

/-- NO TRAVERSABLE PASSAGE: a bundle that converges at the entrance, through a passage whose averaged null energy
    is nonnegative, still converges at the exit. -/
theorem no_traversable_passage (θ ρ : ℕ → ℝ) (h : ∀ i, θ (i + 1) ≤ θ i - ρ i) (h0 : θ 0 < 0) (N : ℕ)
    (hN : 0 ≤ ∑ i ∈ range N, ρ i) : θ N < 0 := by
  have := expansion_bound θ ρ h N; linarith

/-- A REOPENING NEEDS NEGATIVE ENERGY ON AVERAGE. -/
theorem a_reopening_needs_negative_average (θ ρ : ℕ → ℝ) (h : ∀ i, θ (i + 1) ≤ θ i - ρ i) (h0 : θ 0 < 0)
    (N : ℕ) (hN : 0 ≤ θ N) : ∑ i ∈ range N, ρ i < 0 := by
  have := expansion_bound θ ρ h N; linarith

/-! ## Part VIII. The field of quanta in the passage -/

/-- NO TRAVERSABLE PASSAGE FOR THE FIELD OF QUANTA: a bundle obeying the Raychaudhuri equation through a full period
    of the field's null energy, converging at the entrance, converges at the exit. -/
theorem no_traversable_passage_for_the_field_of_quanta {M J : ℕ} (ζ : ℂ) (N : ℕ) (hN : ζ ^ N = 1)
    (p n : Fin M → ℕ) (w : Fin J → ℂ) (m : Fin J → ℕ) (hm : ∀ j, ζ ^ m j ≠ 1) (θ σ : ℕ → ℝ)
    (hR : ∀ i, θ (i + 1) = θ i - θ i ^ 2 / 2 - σ i ^ 2 - density ζ p n w m i) (h0 : θ 0 < 0) : θ N < 0 :=
  no_traversable_passage θ (density ζ p n w m) (raychaudhuri_focuses θ σ _ hR) h0 N
    (averaged_null_energy_condition ζ N hN p n w m hm)

/-! ## Part IX. The delay -/

/-- The ray's own term of the delay: κ times the null energy summed along the ray. It is the source term of the
    weak-field law at that ray; the whole delay of a ray also depends on the energy along its neighbours, and
    Part XIII carries the law across the rays. -/
def delay (κ : ℝ) (ρ : ℕ → ℝ) (N : ℕ) : ℝ := κ * ∑ i ∈ range N, ρ i

/-- THE OWN TERM IS NEVER NEGATIVE when the null energy summed along the ray is not. -/
theorem no_shortcut (κ : ℝ) (hκ : 0 < κ) (ρ : ℕ → ℝ) (N : ℕ) (hN : 0 ≤ ∑ i ∈ range N, ρ i) : 0 ≤ delay κ ρ N :=
  mul_nonneg hκ.le hN

/-- A NEGATIVE OWN TERM NEEDS NEGATIVE ENERGY ON AVERAGE along the ray. -/
theorem a_shortcut_needs_negative_average (κ : ℝ) (hκ : 0 < κ) (ρ : ℕ → ℝ) (N : ℕ) (h : delay κ ρ N < 0) :
    ∑ i ∈ range N, ρ i < 0 := by
  by_contra hc; exact absurd (no_shortcut κ hκ ρ N (not_lt.mp hc)) (not_le.mpr h)

/-- THE OWN TERM THROUGH THE FIELD OF QUANTA is never negative over a full period. -/
theorem no_shortcut_for_the_field_of_quanta {M J : ℕ} (κ : ℝ) (hκ : 0 < κ) (ζ : ℂ) (N : ℕ) (hN : ζ ^ N = 1)
    (p n : Fin M → ℕ) (w : Fin J → ℂ) (m : Fin J → ℕ) (hm : ∀ j, ζ ^ m j ≠ 1) :
    0 ≤ delay κ (density ζ p n w m) N :=
  no_shortcut κ hκ _ N (averaged_null_energy_condition ζ N hN p n w m hm)

/-! ## Part X. The Casimir plates -/

/-- The null energy of the Casimir stress tensor c · diag(-1, 1, 1, -3), plates normal to the last axis, along the
    null direction (1, a, b, d). -/
def casimirNull (c a b d : ℝ) : ℝ := c * (-1) + c * a ^ 2 + c * b ^ 2 + c * (-3) * d ^ 2

/-- CASIMIR, ALONG THE PLATES: on every null ray parallel to the plates the null energy is exactly zero. -/
theorem casimir_null_energy_along_the_plates (c a b : ℝ) (h : a ^ 2 + b ^ 2 = 1) : casimirNull c a b 0 = 0 := by
  simp only [casimirNull]; linear_combination c * h

/-- CASIMIR, ACROSS THE PLATES: on the ray normal to the plates the null energy between them is negative; that ray
    crosses the plates' own matter, which the averaged condition counts. -/
theorem casimir_null_energy_across_the_plates (c : ℝ) (hc : 0 < c) : casimirNull c 0 0 1 < 0 := by
  simp only [casimirNull]; nlinarith

/-- NO SHORTCUT THROUGH SPACETIME. For the field of quanta: its null energy averaged over a full period is its null
    momentum and never negative, though negative at a point; a bundle obeying the Raychaudhuri equation that
    converges at the entrance converges at the exit; no ray arrives early; any opening or shortcut needs negative
    energy on average; along the Casimir plates the null energy is exactly zero. -/
theorem no_shortcut_through_spacetime :
    (∀ {M J : ℕ} (ζ : ℂ) (N : ℕ), ζ ^ N = 1 → ∀ (p n : Fin M → ℕ) (w : Fin J → ℂ) (m : Fin J → ℕ),
      (∀ j, ζ ^ m j ≠ 1) → ∑ x ∈ range N, density ζ p n w m x = N * momentum p n) ∧
    (∀ {M J : ℕ} (ζ : ℂ) (N : ℕ), ζ ^ N = 1 → ∀ (p n : Fin M → ℕ) (w : Fin J → ℂ) (m : Fin J → ℕ),
      (∀ j, ζ ^ m j ≠ 1) → ∀ θ σ : ℕ → ℝ,
      (∀ i, θ (i + 1) = θ i - θ i ^ 2 / 2 - σ i ^ 2 - density ζ p n w m i) → θ 0 < 0 → θ N < 0) ∧
    (∀ {M J : ℕ} (κ : ℝ), 0 < κ → ∀ (ζ : ℂ) (N : ℕ), ζ ^ N = 1 → ∀ (p n : Fin M → ℕ) (w : Fin J → ℂ)
      (m : Fin J → ℕ), (∀ j, ζ ^ m j ≠ 1) → 0 ≤ delay κ (density ζ p n w m) N) ∧
    (∀ (θ ρ : ℕ → ℝ), (∀ i, θ (i + 1) ≤ θ i - ρ i) → θ 0 < 0 → ∀ N, 0 ≤ θ N → ∑ i ∈ range N, ρ i < 0) ∧
    (∀ (κ : ℝ), 0 < κ → ∀ (ρ : ℕ → ℝ) (N : ℕ), delay κ ρ N < 0 → ∑ i ∈ range N, ρ i < 0) ∧
    (∀ c a b : ℝ, a ^ 2 + b ^ 2 = 1 → casimirNull c a b 0 = 0) :=
  ⟨fun ζ N hN p n w m hm => averaged_null_energy_is_the_momentum ζ N hN p n w m hm,
   fun ζ N hN p n w m hm θ σ hR h0 => no_traversable_passage_for_the_field_of_quanta ζ N hN p n w m hm θ σ hR h0,
   fun κ hκ ζ N hN p n w m hm => no_shortcut_for_the_field_of_quanta κ hκ ζ N hN p n w m hm,
   fun θ ρ h h0 N hN => a_reopening_needs_negative_average θ ρ h h0 N hN,
   a_shortcut_needs_negative_average,
   casimir_null_energy_along_the_plates⟩

end SHORTCUT

/-! ## Part XI. A world of many records -/

namespace WORLD
open SPHYS.Arrow Finset

/-- A world of K records, each a two-well domain, under one pattern of fields f. -/
noncomputable def worldStep {K : ℕ} (f : Fin K → ℝ) (s : Fin K → Bool) : Fin K → Bool := fun k => step (f k) (s k)

/-- The heat the world releases into its bath at that step: the sum over its records. -/
noncomputable def worldReleased {K : ℕ} (f : Fin K → ℝ) (s : Fin K → Bool) : ℝ := ∑ k, released (f k) (s k)

/-- An event of the world: one pattern of fields that changes at least one record, its heat released. -/
def worldEvent {K : ℕ} (u v : (Fin K → Bool) × ℝ) : Prop :=
  ∃ f : Fin K → ℝ, worldStep f u.1 ≠ u.1 ∧ v = (worldStep f u.1, u.2 + worldReleased f u.1)

theorem world_released_nonneg {K : ℕ} (f : Fin K → ℝ) (s : Fin K → Bool) : 0 ≤ worldReleased f s :=
  sum_nonneg (fun k _ => released_nonneg (f k) (s k))

/-- EVERY EVENT OF THE WORLD REGISTERS: whichever records change, the world's heat rises by at least two units. -/
theorem every_world_event_registers {K : ℕ} :
    ∀ u v : (Fin K → Bool) × ℝ, worldEvent u v → u.2 + 2 ≤ v.2 := by
  rintro u v ⟨f, hf, rfl⟩
  obtain ⟨k, hk⟩ : ∃ k, worldStep f u.1 k ≠ u.1 k := by
    by_contra h
    push_neg at h
    exact hf (funext h)
  have hk' : step (f k) (u.1 k) ≠ u.1 k := hk
  have h2 := a_switch_costs_at_least_two hk'
  have hle : released (f k) (u.1 k) ≤ worldReleased f u.1 :=
    single_le_sum (f := fun j => released (f j) (u.1 j)) (fun j _ => released_nonneg (f j) (u.1 j)) (mem_univ k)
  show u.2 + 2 ≤ u.2 + worldReleased f u.1
  linarith

theorem the_world_count_grows {K : ℕ} :
    ∀ {a c : (Fin K → Bool) × ℝ} {n : ℕ}, CHRONO.Path worldEvent a c n → a.2 + 2 * n ≤ c.2 := by
  intro a c n p
  induction p with
  | here _ => simp
  | next hab _ ih => have := every_world_event_registers _ _ hab; push_cast; linarith

/-- NO CLOSED HISTORY OF THE WORLD: for any number of records, no history of one event or more returns the world,
    every record and the bath, to where it began. -/
theorem no_closed_history_of_the_world {K : ℕ} (a : (Fin K → Bool) × ℝ) (n : ℕ) (hn : 0 < n) :
    ¬ CHRONO.Path worldEvent a a n := by
  intro p
  have := the_world_count_grows p
  have : (0 : ℝ) < n := by exact_mod_cast hn
  linarith

end WORLD

/-! ## Part XII. The count in every frame, and the straight path -/

namespace FRAME

/-- An event in one dimension of space: its time and its place, light speed one. -/
abbrev Ev := ℝ × ℝ

/-- The factor of a boost of velocity u. -/
noncomputable def gam (u : ℝ) : ℝ := 1 / Real.sqrt (1 - u ^ 2)

/-- The Lorentz boost of velocity u. -/
noncomputable def boost (u : ℝ) (p : Ev) : Ev := (gam u * (p.1 - u * p.2), gam u * (p.2 - u * p.1))

/-- The square of the interval between two events. -/
def interval2 (p q : Ev) : ℝ := (q.1 - p.1) ^ 2 - (q.2 - p.2) ^ 2

/-- The count a clock registers along the straight segment from p to q. -/
noncomputable def segCount (p q : Ev) : ℝ := Real.sqrt (interval2 p q)

/-- The count a clock registers along a path through a list of events. -/
noncomputable def pathCount : List Ev → ℝ
  | [] => 0
  | [_] => 0
  | p :: q :: rest => segCount p q + pathCount (q :: rest)

theorem gam_sq (u : ℝ) (hu : u ^ 2 < 1) : gam u ^ 2 * (1 - u ^ 2) = 1 := by
  have h : 0 < 1 - u ^ 2 := by linarith
  unfold gam
  rw [div_pow, one_pow, Real.sq_sqrt h.le]
  field_simp

/-- THE INTERVAL IS FRAME-FREE: every boost below light speed leaves the interval between two events unchanged. -/
theorem interval_is_frame_free (u : ℝ) (hu : u ^ 2 < 1) (p q : Ev) :
    interval2 (boost u p) (boost u q) = interval2 p q := by
  have hg := gam_sq u hu
  simp only [interval2, boost]
  linear_combination ((q.1 - p.1) ^ 2 - (q.2 - p.2) ^ 2) * hg

/-- THE COUNT IS FRAME-FREE along a segment. -/
theorem the_count_is_frame_free (u : ℝ) (hu : u ^ 2 < 1) (p q : Ev) :
    segCount (boost u p) (boost u q) = segCount p q := by
  unfold segCount
  rw [interval_is_frame_free u hu p q]

/-- AND ALONG EVERY PATH: the count a clock registers along a path takes one value in every frame. -/
theorem the_path_count_is_frame_free (u : ℝ) (hu : u ^ 2 < 1) :
    ∀ l : List Ev, pathCount (l.map (boost u)) = pathCount l
  | [] => rfl
  | [_] => rfl
  | p :: q :: rest => by
    have ih := the_path_count_is_frame_free u hu (q :: rest)
    simp only [List.map_cons] at ih ⊢
    simp only [pathCount]
    rw [the_count_is_frame_free u hu p q, ih]

/-- THE STRAIGHT PATH REGISTERS MOST: between two events, a clock that goes by way of a third event, along two
    segments each within the light cone, registers no more than the clock that goes straight. -/
theorem the_straight_path_registers_most (p q r : Ev) (h1 : |q.2 - p.2| ≤ q.1 - p.1)
    (h2 : |r.2 - q.2| ≤ r.1 - q.1) : segCount p q + segCount q r ≤ segCount p r := by
  obtain ⟨a1l, a1r⟩ := abs_le.mp h1
  obtain ⟨b1l, b1r⟩ := abs_le.mp h2
  set a0 := q.1 - p.1; set a1 := q.2 - p.2; set b0 := r.1 - q.1; set b1 := r.2 - q.2
  have hA : 0 ≤ a0 ^ 2 - a1 ^ 2 := by nlinarith
  have hB : 0 ≤ b0 ^ 2 - b1 ^ 2 := by nlinarith
  have hcross : 0 ≤ a0 * b0 - a1 * b1 := by
    nlinarith [mul_nonneg (by linarith : (0:ℝ) ≤ a0 - a1) (by linarith : (0:ℝ) ≤ b0 + b1),
      mul_nonneg (by linarith : (0:ℝ) ≤ a0 + a1) (by linarith : (0:ℝ) ≤ b0 - b1)]
  have hprod : Real.sqrt (a0 ^ 2 - a1 ^ 2) * Real.sqrt (b0 ^ 2 - b1 ^ 2) ≤ a0 * b0 - a1 * b1 := by
    rw [← Real.sqrt_mul hA]
    calc Real.sqrt ((a0 ^ 2 - a1 ^ 2) * (b0 ^ 2 - b1 ^ 2))
        ≤ Real.sqrt ((a0 * b0 - a1 * b1) ^ 2) := Real.sqrt_le_sqrt (by nlinarith [sq_nonneg (a0 * b1 - a1 * b0)])
      _ = a0 * b0 - a1 * b1 := Real.sqrt_sq hcross
  have hpr : r.1 - p.1 = a0 + b0 := by simp only [a0, b0]; ring
  have hpr2 : r.2 - p.2 = a1 + b1 := by simp only [a1, b1]; ring
  have hsq : (Real.sqrt (a0 ^ 2 - a1 ^ 2) + Real.sqrt (b0 ^ 2 - b1 ^ 2)) ^ 2 ≤ (a0 + b0) ^ 2 - (a1 + b1) ^ 2 := by
    have e1 := Real.sq_sqrt hA
    have e2 := Real.sq_sqrt hB
    nlinarith
  unfold segCount interval2
  rw [hpr, hpr2]
  rw [← Real.sqrt_sq (add_nonneg (Real.sqrt_nonneg (a0 ^ 2 - a1 ^ 2)) (Real.sqrt_nonneg (b0 ^ 2 - b1 ^ 2)))]
  exact Real.sqrt_le_sqrt hsq

/-- THE PATH THAT TURNS REGISTERS STRICTLY LESS: if the two segments are not along one line, the clock that went by
    way of the third event registers strictly less than the clock that went straight. -/
theorem the_turning_path_registers_less (p q r : Ev) (h1 : |q.2 - p.2| ≤ q.1 - p.1)
    (h2 : |r.2 - q.2| ≤ r.1 - q.1)
    (hturn : (q.1 - p.1) * (r.2 - q.2) - (q.2 - p.2) * (r.1 - q.1) ≠ 0) :
    segCount p q + segCount q r < segCount p r := by
  obtain ⟨a1l, a1r⟩ := abs_le.mp h1
  obtain ⟨b1l, b1r⟩ := abs_le.mp h2
  set a0 := q.1 - p.1; set a1 := q.2 - p.2; set b0 := r.1 - q.1; set b1 := r.2 - q.2
  have hA : 0 ≤ a0 ^ 2 - a1 ^ 2 := by nlinarith
  have hB : 0 ≤ b0 ^ 2 - b1 ^ 2 := by nlinarith
  have hcross : 0 ≤ a0 * b0 - a1 * b1 := by
    nlinarith [mul_nonneg (by linarith : (0:ℝ) ≤ a0 - a1) (by linarith : (0:ℝ) ≤ b0 + b1),
      mul_nonneg (by linarith : (0:ℝ) ≤ a0 + a1) (by linarith : (0:ℝ) ≤ b0 - b1)]
  have hpos : 0 < (a0 * b1 - a1 * b0) ^ 2 := by positivity
  have hprod : Real.sqrt (a0 ^ 2 - a1 ^ 2) * Real.sqrt (b0 ^ 2 - b1 ^ 2) < a0 * b0 - a1 * b1 := by
    rw [← Real.sqrt_mul hA]
    calc Real.sqrt ((a0 ^ 2 - a1 ^ 2) * (b0 ^ 2 - b1 ^ 2))
        < Real.sqrt ((a0 * b0 - a1 * b1) ^ 2) := Real.sqrt_lt_sqrt (mul_nonneg hA hB) (by nlinarith)
      _ = a0 * b0 - a1 * b1 := Real.sqrt_sq hcross
  have hpr : r.1 - p.1 = a0 + b0 := by simp only [a0, b0]; ring
  have hpr2 : r.2 - p.2 = a1 + b1 := by simp only [a1, b1]; ring
  have hsq : (Real.sqrt (a0 ^ 2 - a1 ^ 2) + Real.sqrt (b0 ^ 2 - b1 ^ 2)) ^ 2 < (a0 + b0) ^ 2 - (a1 + b1) ^ 2 := by
    have e1 := Real.sq_sqrt hA
    have e2 := Real.sq_sqrt hB
    nlinarith
  unfold segCount interval2
  rw [hpr, hpr2]
  rw [← Real.sqrt_sq (add_nonneg (Real.sqrt_nonneg (a0 ^ 2 - a1 ^ 2)) (Real.sqrt_nonneg (b0 ^ 2 - b1 ^ 2)))]
  exact Real.sqrt_lt_sqrt (sq_nonneg _) hsq

/-- The twin who stays: from the parting at (0, 0) to the meeting at (10, 0). -/
def home : List Ev := [(0, 0), (10, 0)]
/-- The twin who travels: out at 0.6 to (5, 3) and back to the meeting. -/
def trip : List Ev := [(0, 0), (5, 3), (10, 0)]

/-- THE TWINS IN EVERY FRAME: in every frame below light speed the twin who stayed registers 10 and the traveller 8.
    No frame is preferred, and no frame changes either count. -/
theorem the_twins_in_every_frame (u : ℝ) (hu : u ^ 2 < 1) :
    pathCount (home.map (boost u)) = 10 ∧ pathCount (trip.map (boost u)) = 8 := by
  rw [the_path_count_is_frame_free u hu, the_path_count_is_frame_free u hu]
  have h100 : Real.sqrt 100 = 10 := by
    rw [show (100 : ℝ) = 10 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
  have h16 : Real.sqrt 16 = 4 := by
    rw [show (16 : ℝ) = 4 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
  constructor
  · simp only [home, pathCount, segCount, interval2]; norm_num [h100]
  · simp only [trip, pathCount, segCount, interval2]; norm_num [h16]

end FRAME

/-! ## Part XIII. The delay across the rays -/

namespace TRANSVERSE
open Finset

/-- THE DELAY IS NONNEGATIVE ON EVERY RAY. Rays at transverse sites 0, ..., n+1 of one transverse axis; d i the delay of
    the ray at site i against the straight chord through the two reference rays outside the region, d 0 = d (n+1) = 0;
    ρ i the null energy summed along the ray at site i. The weak-field law is the transverse Poisson equation
    d (i-1) - 2 d i + d (i+1) = - κ ρ i at the interior sites. If every ray carries nonnegative summed null energy,
    every ray is delayed and none arrives early. -/
theorem the_delay_is_nonneg_on_every_ray (n : ℕ) (κ : ℝ) (hκ : 0 ≤ κ) (d ρ : ℕ → ℝ)
    (h0 : d 0 = 0) (hn : d (n + 1) = 0)
    (hlaw : ∀ i, 1 ≤ i → i ≤ n → d (i - 1) - 2 * d i + d (i + 1) = -(κ * ρ i))
    (hρ : ∀ i, 1 ≤ i → i ≤ n → 0 ≤ ρ i) : ∀ i, i ≤ n + 1 → 0 ≤ d i := by
  classical
  by_contra hneg
  push_neg at hneg
  obtain ⟨i1, hi1, hdi1⟩ := hneg
  obtain ⟨j, hj, hjmin⟩ := exists_min_image (range (n + 2)) d ⟨0, by simp⟩
  have hdj : d j < 0 := lt_of_le_of_lt (hjmin i1 (mem_range.mpr (by omega))) hdi1
  have hex : ∃ k, d k = d j := ⟨j, rfl⟩
  have hk : d (Nat.find hex) = d j := Nat.find_spec hex
  have hkle : Nat.find hex ≤ j := Nat.find_min' hex rfl
  have hjr : j ≤ n + 1 := by have := mem_range.mp hj; omega
  have hk0 : Nat.find hex ≠ 0 := by
    intro h; rw [h, h0] at hk; linarith
  have hkn : Nat.find hex ≠ n + 1 := by
    intro h; rw [h, hn] at hk; linarith
  have hk1 : 1 ≤ Nat.find hex := Nat.pos_of_ne_zero hk0
  have hkn' : Nat.find hex ≤ n := by omega
  have hleft : d (Nat.find hex) < d (Nat.find hex - 1) := by
    have hlt : Nat.find hex - 1 < Nat.find hex := by omega
    have hnot : ¬ d (Nat.find hex - 1) = d j := Nat.find_min hex hlt
    have hge : d j ≤ d (Nat.find hex - 1) := hjmin _ (mem_range.mpr (by omega))
    rw [hk]
    exact lt_of_le_of_ne hge (Ne.symm hnot)
  have hright : d (Nat.find hex) ≤ d (Nat.find hex + 1) := by
    rw [hk]; exact hjmin _ (mem_range.mpr (by omega))
  have hl := hlaw (Nat.find hex) hk1 hkn'
  have hkr := mul_nonneg hκ (hρ (Nat.find hex) hk1 hkn')
  linarith

/-- AN EARLY RAY NEEDS NEGATIVE ENERGY ON SOME RAY. -/
theorem an_early_ray_needs_negative_energy (n : ℕ) (κ : ℝ) (hκ : 0 ≤ κ) (d ρ : ℕ → ℝ)
    (h0 : d 0 = 0) (hn : d (n + 1) = 0)
    (hlaw : ∀ i, 1 ≤ i → i ≤ n → d (i - 1) - 2 * d i + d (i + 1) = -(κ * ρ i))
    (hearly : ∃ i, i ≤ n + 1 ∧ d i < 0) : ∃ i, 1 ≤ i ∧ i ≤ n ∧ ρ i < 0 := by
  by_contra h
  push_neg at h
  obtain ⟨i, hi, hdi⟩ := hearly
  have := the_delay_is_nonneg_on_every_ray n κ hκ d ρ h0 hn hlaw h i hi
  linarith

/-- NO RAY ARRIVES EARLY THROUGH THE FIELD OF QUANTA: each ray carries the field in some state over a full period of its
    null circle, so its summed null energy is N times a null momentum, and every ray is delayed. -/
theorem no_ray_arrives_early_through_the_field_of_quanta {M J : ℕ} (n N : ℕ) (κ : ℝ) (hκ : 0 ≤ κ) (ζ : ℂ)
    (hN : ζ ^ N = 1) (p cnt : ℕ → Fin M → ℕ) (w : ℕ → Fin J → ℂ) (m : ℕ → Fin J → ℕ)
    (hm : ∀ i j, ζ ^ m i j ≠ 1) (d : ℕ → ℝ) (h0 : d 0 = 0) (hn : d (n + 1) = 0)
    (hlaw : ∀ i, 1 ≤ i → i ≤ n →
      d (i - 1) - 2 * d i + d (i + 1) = -(κ * ∑ x ∈ range N, SHORTCUT.density ζ (p i) (cnt i) (w i) (m i) x)) :
    ∀ i, i ≤ n + 1 → 0 ≤ d i :=
  the_delay_is_nonneg_on_every_ray n κ hκ d (fun i => ∑ x ∈ range N, SHORTCUT.density ζ (p i) (cnt i) (w i) (m i) x)
    h0 hn hlaw (fun i _ _ => SHORTCUT.averaged_null_energy_condition ζ N hN (p i) (cnt i) (w i) (m i) (hm i))

end TRANSVERSE

/-! ## Part XIV. The averaged condition, carried from the Averaged Condition Seed v0.1 -/

namespace AVG

variable (M r : ℝ) (e : ℕ → ℝ)

/-- The record's own ledger is nonnegative: heat is an accumulated sum of released energies,
each nonnegative. The energy ledger below is kept in exactly this accumulated shape. -/
theorem registration_ledger_nonneg (h : ℕ → ℝ) (s0 : Bool) (n : ℕ) :
    0 ≤ SPHYS.Arrow.heat h s0 n := by
  induction n with
  | zero => exact le_refl 0
  | succ n ih =>
    show 0 ≤ SPHYS.Arrow.heat h s0 n + SPHYS.Arrow.released (h n) (SPHYS.Arrow.run h s0 n)
    linarith [ih, SPHYS.Arrow.released_nonneg (h n) (SPHYS.Arrow.run h s0 n)]

/-- The signed energy ledger of a history `e`: the accumulated total after each step. Step `k`
contributes `e k`, which may be negative: a Casimir-type dip is a negative step. The ledger is
an accumulated sum along the history, never a pointwise density: this is the averaged object. -/
def ledger (e : ℕ → ℝ) : ℕ → ℝ
  | 0 => 0
  | n + 1 => ledger e n + e n

/-- The local loan rule, the discrete shape of the quantum inequalities. Two local clauses:
no step borrows more than `M` (`-M ≤ e k` at every step), and a negative step is repaid at the
very next step with interest (`e (k+1) ≥ -(1 + r) * e k`, the repayment exceeding the dip by the
factor `1 + r`). Each clause speaks of one step, or of two neighbours. Nothing global is assumed. -/
def LoanRule (M r : ℝ) (e : ℕ → ℝ) : Prop :=
  (∀ k, -M ≤ e k) ∧ (∀ k, e k < 0 → -(1 + r) * e k ≤ e (k + 1))

/-- The invariant. After every step, the ledger stands at or above the worse of zero and the
step just taken: a negative ledger is always exactly one fresh dip deep, never deeper. -/
theorem invariant (hr : 0 ≤ r) (hrule : LoanRule M r e) :
    ∀ n, min 0 (e n) ≤ ledger e (n + 1) := by
  intro n
  induction n with
  | zero =>
    show min 0 (e 0) ≤ 0 + e 0
    rw [zero_add]
    exact min_le_right 0 (e 0)
  | succ n ih =>
    show min 0 (e (n + 1)) ≤ ledger e (n + 1) + e (n + 1)
    by_cases hpos : 0 ≤ e (n + 1)
    · rw [min_eq_left hpos]
      by_cases hn : 0 ≤ e n
      · rw [min_eq_left hn] at ih
        linarith
      · have hn' : e n < 0 := lt_of_not_ge hn
        have hrep := hrule.2 n hn'
        rw [min_eq_right hn'.le] at ih
        have hkey : e n + (-(1 + r) * e n) = -r * e n := by ring
        have hnn : 0 ≤ -r * e n := by
          rw [neg_mul]
          exact neg_nonneg.mpr (mul_nonpos_of_nonneg_of_nonpos hr hn'.le)
        linarith
    · have hneg : e (n + 1) < 0 := lt_of_not_ge hpos
      rw [min_eq_right hneg.le]
      suffices h : 0 ≤ ledger e (n + 1) by linarith
      by_cases hn : 0 ≤ e n
      · rw [min_eq_left hn] at ih
        exact ih
      · have hn' : e n < 0 := lt_of_not_ge hn
        have hrep := hrule.2 n hn'
        have hpos' : 0 < -(1 + r) * e n := by
          have h1 : (0 : ℝ) < 1 + r := by linarith
          have h2 : (0 : ℝ) < -e n := by linarith
          have h3 : -(1 + r) * e n = (1 + r) * (-e n) := by ring
          rw [h3]
          exact mul_pos h1 h2
        linarith

/-- The debt is bounded: at no point does the ledger fall below a single step's bound. -/
theorem debt_bounded (hM : 0 ≤ M) (hr : 0 ≤ r) (hrule : LoanRule M r e) (n : ℕ) :
    -M ≤ ledger e n := by
  cases n with
  | zero =>
    show -M ≤ (0 : ℝ)
    linarith
  | succ n =>
    have hinv := invariant M r e hr hrule n
    have hmin : -M ≤ min 0 (e n) := le_min (by linarith) (hrule.1 n)
    linarith

/-- The averaged bar for a complete history: a history that ends on a settled (nonnegative)
step has nonnegative total. Local negative energy is untouched by this statement; the
accumulated total is what is barred from going negative. -/
theorem settled_total_nonneg (hr : 0 ≤ r) (hrule : LoanRule M r e) (n : ℕ) (hn : 0 ≤ e n) :
    0 ≤ ledger e (n + 1) := by
  have hinv := invariant M r e hr hrule n
  rw [min_eq_left hn] at hinv
  exact hinv

/-- A dip is repaid with interest: two steps after a negative step, the ledger stands at or
above the interest earned on the dip, `-r * e n ≥ 0`. -/
theorem dip_repaid_with_interest (hr : 0 ≤ r) (hrule : LoanRule M r e) (n : ℕ)
    (hn : e n < 0) : -r * e n ≤ ledger e (n + 2) := by
  have hinv := invariant M r e hr hrule n
  rw [min_eq_right hn.le] at hinv
  have hrep := hrule.2 n hn
  have hkey : e n + (-(1 + r) * e n) = -r * e n := by ring
  show -r * e n ≤ ledger e (n + 1) + e (n + 1)
  linarith

/-- No sustained negative total: the ledger is never negative two steps running. An enduring
exotic configuration, a warp bubble held open or a wormhole throat kept patent, needs exactly
what this forbids: a negative accumulated total that persists. -/
theorem no_sustained_negative (hr : 0 ≤ r) (hrule : LoanRule M r e) (n : ℕ) :
    ¬ (ledger e (n + 1) < 0 ∧ ledger e (n + 2) < 0) := by
  rintro ⟨h1, h2⟩
  have hinv := invariant M r e hr hrule n
  have hn : e n < 0 := by
    by_contra hcon
    rw [min_eq_left (not_lt.mp hcon)] at hinv
    linarith
  have hrep := dip_repaid_with_interest M r e hr hrule n hn
  have hnn : 0 ≤ -r * e n := by
    rw [neg_mul]
    exact neg_nonneg.mpr (mul_nonpos_of_nonneg_of_nonpos hr hn.le)
  linarith

/-- A Casimir-shaped history: a genuine negative step at 0, repaid with interest at 1, rest
after. It is the standing witness that the loan rule admits local negative energy. -/
def casimirFlux : ℕ → ℝ
  | 0 => -1
  | 1 => 3
  | _ + 2 => 0

/-- The Casimir-shaped history obeys the loan rule (bound `M = 1`, interest rate `r = 2`). -/
theorem casimir_flux_obeys : LoanRule 1 2 casimirFlux := by
  constructor
  · intro k
    rcases k with _ | _ | k
    · show (-1 : ℝ) ≤ -1
      exact le_refl _
    · show (-1 : ℝ) ≤ 3
      norm_num
    · show (-1 : ℝ) ≤ 0
      norm_num
  · intro k hk
    rcases k with _ | _ | k
    · show (-(1 + 2 : ℝ)) * (-1) ≤ 3
      norm_num
    · have h1 : casimirFlux 1 = 3 := rfl
      rw [h1] at hk
      norm_num at hk
    · have h2 : casimirFlux (k + 2) = 0 := rfl
      rw [h2] at hk
      exact (lt_irrefl 0 hk).elim

/-- The witness really dips: its first step is negative. Local negative energy exists in the
model, exactly as between Casimir plates. -/
theorem casimir_dips : casimirFlux 0 < 0 := by
  show (-1 : ℝ) < 0
  norm_num

/-- And its accumulated total is nonnegative: the dip was a loan, and the ledger collected
with interest (total after two steps is exactly the interest, `2`). -/
theorem casimir_total_nonneg : 0 ≤ ledger casimirFlux 2 := by
  show (0 : ℝ) ≤ (0 + -1) + 3
  norm_num

/-- Capstone. From the local loan rule alone, the averaged bar: bounded debt, nonnegative
total for every settled history, every dip repaid with interest, and no negative total ever
sustained, while a Casimir-shaped history with a genuine negative step obeys the rule.
Pointwise negative energy is admitted; the averaged total is what cannot go negative and stay. -/
theorem averaged_condition (hM : 0 ≤ M) (hr : 0 ≤ r) (hrule : LoanRule M r e) :
    (∀ n, -M ≤ ledger e n) ∧
    (∀ n, 0 ≤ e n → 0 ≤ ledger e (n + 1)) ∧
    (∀ n, e n < 0 → -r * e n ≤ ledger e (n + 2)) ∧
    (∀ n, ¬ (ledger e (n + 1) < 0 ∧ ledger e (n + 2) < 0)) ∧
    LoanRule 1 2 casimirFlux ∧ casimirFlux 0 < 0 ∧ 0 ≤ ledger casimirFlux 2 :=
  ⟨debt_bounded M r e hM hr hrule,
   settled_total_nonneg M r e hr hrule,
   dip_repaid_with_interest M r e hr hrule,
   no_sustained_negative M r e hr hrule,
   casimir_flux_obeys, casimir_dips, casimir_total_nonneg⟩

end AVG

/-! ## Part XV. The loan rule at work: the record at a positive temperature, every field obeying the rule, and the rule in either direction of time -/

namespace LOAN
open AVG Finset

/-- The ledger is the running sum of the steps. -/
theorem ledger_eq_sum (e : ℕ → ℝ) : ∀ n, ledger e n = ∑ i ∈ range n, e i
  | 0 => by simp [ledger]
  | n + 1 => by
    rw [Finset.sum_range_succ, ← ledger_eq_sum e n]
    simp only [ledger]

/-- THE SETTLED BOUND. Under the loan rule, with interest or without, a history that ends on a settled step stands at or
    above zero, and at or above every step of it that repays no loan. -/
theorem settled_bound (M r : ℝ) (e : ℕ → ℝ) (hr : 0 ≤ r) (hrule : LoanRule M r e) :
    ∀ n, 0 ≤ e n → 0 ≤ ledger e (n + 1) ∧
      ∀ k, k ≤ n → (k = 0 ∨ 0 ≤ e (k - 1)) → e k ≤ ledger e (n + 1) := by
  intro n
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    intro hn
    rcases Nat.eq_zero_or_pos n with h0 | hpos
    · subst h0
      have hl : ledger e (0 + 1) = e 0 := by simp [ledger]
      refine ⟨by rw [hl]; exact hn, fun k hk _ => ?_⟩
      have hk0 : k = 0 := by omega
      subst hk0
      rw [hl]
    · obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
      have hl : ledger e (m + 1 + 1) = ledger e (m + 1) + e (m + 1) := by simp only [ledger]
      by_cases hprev : 0 ≤ e m
      · obtain ⟨ih1, ih2⟩ := ih m (by omega) hprev
        refine ⟨by rw [hl]; linarith, fun k hk hkc => ?_⟩
        rw [hl]
        rcases Nat.lt_or_ge k (m + 1) with hk' | hk'
        · have := ih2 k (by omega) hkc
          linarith
        · have hkm : k = m + 1 := by omega
          subst hkm
          linarith
      · have hneg : e m < 0 := lt_of_not_ge hprev
        have hrep := hrule.2 m hneg
        have hint : 0 ≤ -r * e m := by nlinarith
        have hpair : 0 ≤ e m + e (m + 1) := by nlinarith
        rcases Nat.eq_zero_or_pos m with hm0 | hmpos
        · subst hm0
          have hl0 : ledger e (0 + 1 + 1) = e 0 + e 1 := by simp [ledger]
          refine ⟨by rw [hl0]; linarith, fun k hk hkc => ?_⟩
          rw [hl0]
          interval_cases k
          · linarith
          · rcases hkc with h | h
            · exact absurd h (by norm_num)
            · exact absurd h (by simpa using hprev)
        · obtain ⟨j, rfl⟩ : ∃ j, m = j + 1 := ⟨m - 1, by omega⟩
          have hj : 0 ≤ e j := by
            by_contra hjn
            have hjneg : e j < 0 := lt_of_not_ge hjn
            have := hrule.2 j hjneg
            nlinarith
          obtain ⟨ih1, ih2⟩ := ih j (by omega) hj
          have hl2 : ledger e (j + 1 + 1 + 1) = ledger e (j + 1) + e (j + 1) + e (j + 1 + 1) := by
            simp only [ledger]
          refine ⟨by rw [hl2]; linarith, fun k hk hkc => ?_⟩
          rw [hl2]
          rcases Nat.lt_or_ge k (j + 1) with hk' | hk'
          · have := ih2 k (by omega) hkc
            linarith
          · rcases Nat.lt_or_ge k (j + 2) with hk2 | hk2
            · have hkj : k = j + 1 := by omega
              subst hkj
              linarith
            · have hkj : k = j + 2 := by omega
              subst hkj
              rcases hkc with h | h
              · omega
              · exact absurd h (by simpa using hprev)

/-- A CLOSED HISTORY REGISTERS NOTHING, at any temperature. The heat of the record is kept on a ledger whose loans, heat
    the bath lends, obey the loan rule, repaid at the next step with interest or without. If the history ends settled
    and its total is back at zero, then every step of it that repays no loan released less than the price c of a
    registration: every switch in a closed history is the repayment of a loan taken the step before. -/
theorem a_closed_history_registers_nothing (M r : ℝ) (e : ℕ → ℝ) (hr : 0 ≤ r) (hrule : LoanRule M r e)
    (c : ℝ) (hc : 0 < c) (n : ℕ) (hn : 0 ≤ e n) (hclosed : ledger e (n + 1) = 0) :
    ∀ k, k ≤ n → (k = 0 ∨ 0 ≤ e (k - 1)) → e k < c := by
  intro k hk hkc
  have := (settled_bound M r e hr hrule n hn).2 k hk hkc
  linarith

/-- Thermal flips: the bath lends two units, a flip repays them, and again. -/
def flips : ℕ → ℝ
  | 0 => -2
  | 1 => 2
  | 2 => -2
  | 3 => 2
  | _ + 4 => 0

/-- THERMAL FLIPS CLOSE AND REGISTER NOTHING. Loans repaid without interest obey the rule; the history ends settled
    with its total back at zero; and each of its two positive steps repays the loan of the step before. What a positive
    temperature can close is a history of loans repaid, never a registration. -/
theorem thermal_flips_close :
    LoanRule 2 0 flips ∧ 0 ≤ flips 3 ∧ ledger flips 4 = 0 ∧ flips 1 = 2 ∧ flips 3 = 2 ∧ flips 0 < 0 ∧ flips 2 < 0 := by
  refine ⟨⟨fun k => ?_, fun k hk => ?_⟩, by norm_num [flips], by norm_num [ledger, flips], rfl, rfl,
    by norm_num [flips], by norm_num [flips]⟩
  · rcases k with _ | _ | _ | _ | k <;> norm_num [flips]
  · rcases k with _ | _ | _ | _ | k
    · norm_num [flips]
    · norm_num [flips] at hk
    · norm_num [flips]
    · norm_num [flips] at hk
    · norm_num [flips] at hk

/-- NO PASSAGE UNDER THE LOAN RULE: for any field whose null energy along the ray obeys the loan rule, a bundle obeying
    the step-form focusing law that converges at the entrance converges past a settled exit. -/
theorem no_traversable_passage_under_the_loan_rule (M r : ℝ) (hr : 0 ≤ r) (ρ : ℕ → ℝ) (hrule : LoanRule M r ρ)
    (θ σ : ℕ → ℝ) (hR : ∀ i, θ (i + 1) = θ i - θ i ^ 2 / 2 - σ i ^ 2 - ρ i) (h0 : θ 0 < 0) (n : ℕ)
    (hn : 0 ≤ ρ n) : θ (n + 1) < 0 :=
  SHORTCUT.no_traversable_passage θ ρ (SHORTCUT.raychaudhuri_focuses θ σ ρ hR) h0 (n + 1)
    (by rw [← ledger_eq_sum]; exact settled_total_nonneg M r ρ hr hrule n hn)

/-- NO EARLY RAY UNDER THE LOAN RULE: rays whose null energy obeys the loan rule and that leave the region settled are
    all delayed under the weak-field law across the rays. -/
theorem no_ray_arrives_early_under_the_loan_rule (n N : ℕ) (κ : ℝ) (hκ : 0 ≤ κ) (M r : ℝ) (hr : 0 ≤ r)
    (E : ℕ → ℕ → ℝ) (hrule : ∀ i, LoanRule M r (E i)) (hexit : ∀ i, 0 ≤ E i N) (d : ℕ → ℝ)
    (h0 : d 0 = 0) (hn : d (n + 1) = 0)
    (hlaw : ∀ i, 1 ≤ i → i ≤ n → d (i - 1) - 2 * d i + d (i + 1) = -(κ * ledger (E i) (N + 1))) :
    ∀ i, i ≤ n + 1 → 0 ≤ d i :=
  TRANSVERSE.the_delay_is_nonneg_on_every_ray n κ hκ d (fun i => ledger (E i) (N + 1)) h0 hn hlaw
    (fun i _ _ => settled_total_nonneg M r (E i) hr (hrule i) N (hexit i))

/-- EVERY TAIL OBEYS THE RULE. The loan rule speaks of one step or of two neighbours, so it holds of the history read
    from any step on. -/
theorem loan_rule_shift (M r : ℝ) (e : ℕ → ℝ) (hrule : LoanRule M r e) (m : ℕ) :
    LoanRule M r (fun i => e (m + i)) := by
  refine ⟨fun k => hrule.1 (m + k), fun k hk => ?_⟩
  simp only at hk ⊢
  rw [← Nat.add_assoc]
  exact hrule.2 (m + k) hk

/-- The ledger of a history is the ledger of its first a steps plus the ledger of the history read from step a. -/
theorem ledger_add (e : ℕ → ℝ) (a : ℕ) : ∀ b, ledger e (a + b) = ledger e a + ledger (fun i => e (a + i)) b
  | 0 => by simp [ledger]
  | b + 1 => by
      show ledger e (a + b + 1) = ledger e a + ledger (fun i => e (a + i)) (b + 1)
      simp only [ledger]
      rw [ledger_add e a b]
      ring

/-- A CLOSED HISTORY REPAYS AT PAR. Under the loan rule, with interest or without, let a history end settled with its
    total back at zero. Then every step of it that repays no loan is a loan or nothing, and every loan in it is repaid
    exactly, the repayment carrying no surplus and the rate of interest zero. No registration hides inside a
    repayment. -/
theorem a_closed_history_repays_exactly (M r : ℝ) (e : ℕ → ℝ) (hr : 0 ≤ r) (hrule : LoanRule M r e) (n : ℕ)
    (hn : 0 ≤ e n) (hclosed : ledger e (n + 1) = 0) :
    (∀ k, k ≤ n → (k = 0 ∨ 0 ≤ e (k - 1)) → e k ≤ 0) ∧
    (∀ k, k ≤ n → e k < 0 → e k + e (k + 1) = 0 ∧ r = 0) := by
  refine ⟨fun k hk hkc => ?_, fun k hk hneg => ?_⟩
  · by_contra h
    push_neg at h
    exact lt_irrefl _ (a_closed_history_registers_nothing M r e hr hrule (e k) h n hn hclosed k hk hkc)
  · have hkn : k < n := by
      rcases Nat.lt_or_ge k n with h | h
      · exact h
      · have hk' : k = n := by omega
        rw [hk'] at hneg
        linarith
    have hprev : 0 ≤ ledger e k := by
      rcases Nat.eq_zero_or_pos k with h0 | hpos
      · rw [h0]; simp [ledger]
      · obtain ⟨j, rfl⟩ : ∃ j, k = j + 1 := ⟨k - 1, by omega⟩
        apply settled_total_nonneg M r e hr hrule j
        by_contra hc
        push_neg at hc
        have hrep := hrule.2 j hc
        nlinarith
    have htail : 0 ≤ ledger (fun i => e (k + 1 + 1 + i)) (n - k - 1) := by
      rcases Nat.eq_zero_or_pos (n - k - 1) with h0 | hpos
      · rw [h0]; simp [ledger]
      · obtain ⟨q, hq⟩ : ∃ q, n - k - 1 = q + 1 := ⟨n - k - 2, by omega⟩
        rw [hq]
        have hs : 0 ≤ e (k + 1 + 1 + q) := by
          have hidx : k + 1 + 1 + q = n := by omega
          rw [hidx]; exact hn
        exact settled_total_nonneg M r (fun i => e (k + 1 + 1 + i)) hr (loan_rule_shift M r e hrule (k + 1 + 1)) q hs
    have hsplit := ledger_add e (k + 1 + 1) (n - k - 1)
    have hidx : k + 1 + 1 + (n - k - 1) = n + 1 := by omega
    rw [hidx] at hsplit
    have hpair : ledger e (k + 1 + 1) = ledger e k + e k + e (k + 1) := by simp only [ledger]
    rw [hsplit, hpair] at hclosed
    have hrep := hrule.2 k hneg
    have hint : 0 ≤ -r * e k := by nlinarith [mul_nonneg hr (le_of_lt (neg_pos.mpr hneg))]
    have hsum : e k + e (k + 1) = 0 := by nlinarith
    refine ⟨hsum, ?_⟩
    have hre : r * e k = 0 := by nlinarith
    exact (mul_eq_zero.mp hre).resolve_right (ne_of_lt hneg)

/-- THE ZERO-TEMPERATURE LIMIT. When the bath lends nothing, the bound on loans zero, a closed settled history is a
    history in which nothing happens: every step of it is zero. The positive-temperature theorem returns the
    zero-temperature one. -/
theorem the_zero_temperature_limit (r : ℝ) (e : ℕ → ℝ) (hr : 0 ≤ r) (hrule : LoanRule 0 r e) (n : ℕ)
    (hn : 0 ≤ e n) (hclosed : ledger e (n + 1) = 0) : ∀ k, k ≤ n → e k = 0 := by
  intro k hk
  have hnn : ∀ j, 0 ≤ e j := fun j => by have := hrule.1 j; linarith
  have hk0 := (a_closed_history_repays_exactly 0 r e hr hrule n hn hclosed).1 k hk
    (by rcases Nat.eq_zero_or_pos k with h | h
        · exact Or.inl h
        · exact Or.inr (hnn (k - 1)))
  exact le_antisymm hk0 (hnn k)

/-- AT POSITIVE INTEREST NOTHING HAPPENS. If every loan is repaid with interest, a closed settled history borrows
    nothing, and every step of it is zero. -/
theorem at_positive_interest_nothing_happens (M r : ℝ) (e : ℕ → ℝ) (hr : 0 < r) (hrule : LoanRule M r e) (n : ℕ)
    (hn : 0 ≤ e n) (hclosed : ledger e (n + 1) = 0) : ∀ k, k ≤ n → e k = 0 := by
  have hx := a_closed_history_repays_exactly M r e (le_of_lt hr) hrule n hn hclosed
  have hnn : ∀ k, k ≤ n → 0 ≤ e k := by
    intro k hk
    by_contra hc
    push_neg at hc
    have := (hx.2 k hk hc).2
    linarith
  intro k hk
  have hk0 := hx.1 k hk
    (by rcases Nat.eq_zero_or_pos k with h | h
        · exact Or.inl h
        · exact Or.inr (hnn (k - 1) (by omega)))
  exact le_antisymm hk0 (hnn k hk)

/-- MATCHED LOANS on the window of steps 0 to n, the loan rule with no direction of time. Every negative step of the
    window has a payer of its own: its neighbour after it or its neighbour before it, inside the window, paying at
    least 1 + r times the loan; no two loans share a payer. -/
def Matched (r : ℝ) (n : ℕ) (e : ℕ → ℝ) : Prop :=
  ∃ p : ℕ → ℕ, (∀ k, k ≤ n → e k < 0 → (p k = k + 1 ∨ p k + 1 = k) ∧ p k ≤ n ∧ -(1 + r) * e k ≤ e (p k)) ∧
    (∀ j k, j ≤ n → k ≤ n → e j < 0 → e k < 0 → p j = p k → j = k)

/-- UNDER MATCHED LOANS THE TOTAL IS NONNEGATIVE. Every loan of the window is outweighed by its own payer, and the
    payers are distinct nonnegative steps, so the window sums to zero or more. -/
theorem matched_total_nonneg (r : ℝ) (n : ℕ) (e : ℕ → ℝ) (hr : 0 ≤ r) (h : Matched r n e) :
    0 ≤ ∑ i ∈ range (n + 1), e i := by
  obtain ⟨p, hp, hinj⟩ := h
  have hsplit := Finset.sum_filter_add_sum_filter_not (range (n + 1)) (fun i => e i < 0) e
  have hmemN : ∀ k ∈ (range (n + 1)).filter (fun i => e i < 0), k ≤ n ∧ e k < 0 := by
    intro k hk
    rw [Finset.mem_filter, Finset.mem_range] at hk
    exact ⟨by omega, hk.2⟩
  have hpay : ∀ k ∈ (range (n + 1)).filter (fun i => e i < 0), 0 ≤ e (p k) := by
    intro k hk
    obtain ⟨hkn, hkneg⟩ := hmemN k hk
    have hb := (hp k hkn hkneg).2.2
    nlinarith
  have hsub : ((range (n + 1)).filter (fun i => e i < 0)).image p ⊆ (range (n + 1)).filter (fun i => ¬ e i < 0) := by
    intro x hx
    rw [Finset.mem_image] at hx
    obtain ⟨k, hk, rfl⟩ := hx
    obtain ⟨hkn, hkneg⟩ := hmemN k hk
    have hpn := (hp k hkn hkneg).2.1
    rw [Finset.mem_filter, Finset.mem_range]
    exact ⟨by omega, not_lt.mpr (hpay k hk)⟩
  have himg : ∑ x ∈ ((range (n + 1)).filter (fun i => e i < 0)).image p, e x =
      ∑ k ∈ (range (n + 1)).filter (fun i => e i < 0), e (p k) := by
    apply Finset.sum_image
    intro a ha b hb hab
    obtain ⟨han, haneg⟩ := hmemN a ha
    obtain ⟨hbn, hbneg⟩ := hmemN b hb
    exact hinj a b han hbn haneg hbneg hab
  have hle : ∑ x ∈ ((range (n + 1)).filter (fun i => e i < 0)).image p, e x ≤
      ∑ x ∈ (range (n + 1)).filter (fun i => ¬ e i < 0), e x := by
    apply Finset.sum_le_sum_of_subset_of_nonneg hsub
    intro i hi _
    rw [Finset.mem_filter] at hi
    exact not_lt.mp hi.2
  have hpairs : 0 ≤ ∑ k ∈ (range (n + 1)).filter (fun i => e i < 0), (e k + e (p k)) := by
    apply Finset.sum_nonneg
    intro k hk
    obtain ⟨hkn, hkneg⟩ := hmemN k hk
    have hb := (hp k hkn hkneg).2.2
    nlinarith
  rw [Finset.sum_add_distrib] at hpairs
  linarith

/-- THE FORWARD RULE IS MATCHED. A history obeying the loan rule that ends settled has matched loans on its window:
    each loan is paid by the step after it. -/
theorem the_loan_rule_is_matched (M r : ℝ) (e : ℕ → ℝ) (hrule : LoanRule M r e) (n : ℕ) (hn : 0 ≤ e n) :
    Matched r n e := by
  refine ⟨fun k => k + 1, fun k hk hneg => ?_, fun j k _ _ _ _ h => by simpa using h⟩
  have hkn : k < n := by
    rcases Nat.lt_or_ge k n with h | h
    · exact h
    · have hk' : k = n := by omega
      rw [hk'] at hneg
      linarith
  refine ⟨Or.inl rfl, ?_, hrule.2 k hneg⟩
  show k + 1 ≤ n
  omega

/-- MATCHED LOANS ARE BLIND TO THE DIRECTION OF TIME. Read the window backward, step i of the reversed history being
    step n − i of the original, and the loans are still matched: a payer after becomes a payer before, and the
    reverse. -/
theorem matched_reverse (r : ℝ) (n : ℕ) (e : ℕ → ℝ) (h : Matched r n e) : Matched r n (fun i => e (n - i)) := by
  obtain ⟨p, hp, hinj⟩ := h
  refine ⟨fun i => n - p (n - i), fun i hi hneg => ?_, fun i j hi hj hin hjn hij => ?_⟩
  · have hneg' : e (n - i) < 0 := hneg
    obtain ⟨hdir, hpn, hpay⟩ := hp (n - i) (by omega) hneg'
    have hpp : n - (n - p (n - i)) = p (n - i) := by omega
    show (n - p (n - i) = i + 1 ∨ n - p (n - i) + 1 = i) ∧ n - p (n - i) ≤ n ∧
      -(1 + r) * e (n - i) ≤ e (n - (n - p (n - i)))
    refine ⟨?_, by omega, by rw [hpp]; exact hpay⟩
    rcases hdir with hd | hd
    · right; omega
    · left; omega
  · have hin' : e (n - i) < 0 := hin
    have hjn' : e (n - j) < 0 := hjn
    have hij' : n - p (n - i) = n - p (n - j) := hij
    have hpi := (hp (n - i) (by omega) hin').2.1
    have hpj := (hp (n - j) (by omega) hjn').2.1
    have hq : p (n - i) = p (n - j) := by omega
    have := hinj (n - i) (n - j) (by omega) (by omega) hin' hjn' hq
    omega

/-- The reversed window carries the same total. -/
theorem reverse_total (n : ℕ) (e : ℕ → ℝ) : ∑ i ∈ range (n + 1), e (n - i) = ∑ i ∈ range (n + 1), e i := by
  have := Finset.sum_range_reflect e (n + 1)
  simpa using this

/-- The Casimir-shaped dip read backward in time: paid before it falls, then nothing. -/
def reversedFlux : ℕ → ℝ
  | 0 => 0
  | 1 => 3
  | 2 => -1
  | _ + 3 => 0

/-- THE REVERSED DIP BREAKS THE FORWARD RULE AND KEEPS THE MATCHED ONE. Its negative step is followed by nothing, so
    the rule that repays after fails at every rate; its payer stands before it, so its loans are matched at rate 2,
    and its total is 2, the total of the forward dip. -/
theorem the_reversed_dip (M r : ℝ) (hr : 0 ≤ r) :
    ¬ LoanRule M r reversedFlux ∧ Matched 2 3 reversedFlux ∧ ∑ i ∈ range 4, reversedFlux i = 2 := by
  refine ⟨fun h => ?_, ⟨fun k => if k = 2 then 1 else k + 1, fun k hk hneg => ?_, fun j k hj hk hjn hkn _ => ?_⟩, ?_⟩
  · have := h.2 2 (by norm_num [reversedFlux, (rfl : reversedFlux 3 = 0)])
    norm_num [reversedFlux, (rfl : reversedFlux 3 = 0)] at this
    linarith
  · interval_cases k <;> norm_num [reversedFlux, (rfl : reversedFlux 3 = 0)] at hneg ⊢
  · interval_cases j <;> interval_cases k <;> norm_num [reversedFlux, (rfl : reversedFlux 3 = 0)] at hjn hkn ⊢
  · norm_num [Finset.sum_range_succ, reversedFlux, (rfl : reversedFlux 3 = 0)]

/-- A SHARED PAYER BREAKS THE BOUND. In the history −2, 2, −2, 0 each loan stands beside a step that pays it in full,
    but both lean on the same step, and the total is −2. The matching is what the averaged bar needs. -/
def sharedPayer : ℕ → ℝ
  | 0 => -2
  | 1 => 2
  | 2 => -2
  | _ + 3 => 0

theorem a_shared_payer_breaks_the_bound :
    -sharedPayer 0 ≤ sharedPayer 1 ∧ -sharedPayer 2 ≤ sharedPayer 1 ∧ 0 ≤ sharedPayer 3 ∧
    ∑ i ∈ range 4, sharedPayer i = -2 := by
  norm_num [Finset.sum_range_succ, sharedPayer, (rfl : sharedPayer 3 = 0)]

/-- NO PASSAGE UNDER MATCHED LOANS: for any field whose null energy along the ray has matched loans on the window, a
    bundle obeying the step-form focusing law that converges at the entrance converges at the exit, in either
    direction of time. -/
theorem no_traversable_passage_under_matched_loans (r : ℝ) (hr : 0 ≤ r) (n : ℕ) (ρ : ℕ → ℝ) (hm : Matched r n ρ)
    (θ σ : ℕ → ℝ) (hR : ∀ i, θ (i + 1) = θ i - θ i ^ 2 / 2 - σ i ^ 2 - ρ i) (h0 : θ 0 < 0) : θ (n + 1) < 0 :=
  SHORTCUT.no_traversable_passage θ ρ (SHORTCUT.raychaudhuri_focuses θ σ ρ hR) h0 (n + 1)
    (matched_total_nonneg r n ρ hr hm)

/-- NO EARLY RAY UNDER MATCHED LOANS: rays whose null energy has matched loans on the window are all delayed under
    the weak-field law across the rays. -/
theorem no_ray_arrives_early_under_matched_loans (n N : ℕ) (κ : ℝ) (hκ : 0 ≤ κ) (r : ℝ) (hr : 0 ≤ r)
    (E : ℕ → ℕ → ℝ) (hm : ∀ i, Matched r N (E i)) (d : ℕ → ℝ) (h0 : d 0 = 0) (hn : d (n + 1) = 0)
    (hlaw : ∀ i, 1 ≤ i → i ≤ n → d (i - 1) - 2 * d i + d (i + 1) = -(κ * ∑ j ∈ range (N + 1), E i j)) :
    ∀ i, i ≤ n + 1 → 0 ≤ d i :=
  TRANSVERSE.the_delay_is_nonneg_on_every_ray n κ hκ d (fun i => ∑ j ∈ range (N + 1), E i j) h0 hn hlaw
    (fun i _ _ => matched_total_nonneg r N (E i) hr (hm i))

end LOAN

/-! ## Part XVI. The capstone -/

namespace NTM
open SPHYS.Arrow CHRONO SHORTCUT Finset

/-- NO TIME MACHINE. Einstein's loops exist and carry nothing: every event registers and pays heat, the only closed
    history is one where nothing happens, for one record and for a world of any number of records; no history
    unwrites a registration; the twins settle by the count each clock registers, a count that takes one value in
    every frame, the straight path registering most. Wormholes and warp drives need the negative energy no field of
    quanta has: its averaged null energy is its momentum, no converging bundle reopens, no ray arrives early under the
    weak-field law across the rays, and along the Casimir plates the null energy is exactly zero. At a positive
    temperature a closed history registers nothing, every loan in it repaid at par, and when the bath lends nothing
    every step of it is zero; for every field whose null energy obeys the loan rule no bundle reopens past a settled
    exit and no negative total is sustained, while the rule admits a genuine dip; the matched form of the rule is
    blind to the direction of time, and no bundle reopens under it. -/
theorem no_time_machine :
    ((∀ u v, eventStep u v → u.2 + 2 ≤ v.2) ∧
    (∀ (a : Bool × ℝ) (n : ℕ), 0 < n → ¬ Path eventStep a a n) ∧
    (∀ (h : ℕ → ℝ) (s0 : Bool) {m n : ℕ}, (run h s0 n, heat h s0 n) = (run h s0 m, heat h s0 m) →
      ∀ k, m ≤ k → k < n → run h s0 (k + 1) = run h s0 k) ∧
    (∀ (h : ℕ → ℝ) (s0 : Bool) (n : ℕ), 2 * (registrations h s0 n : ℝ) ≤ heat h s0 n) ∧
    Path (fun (_ _ : Unit) => True) () () 1 ∧
    (∀ {E : Type} {r r' : List E} {n : ℕ} (e : E), e ∈ r → Path Append r r' n → e ∈ r') ∧
    (∀ (v : ℝ → ℝ) (T : ℝ), 0 < T → ContinuousOn v (Set.Icc 0 T) →
      registeredTime v T ≤ registeredTime (fun _ => 0) T ∧
      ((∃ c ∈ Set.Icc 0 T, v c ≠ 0) → registeredTime v T < registeredTime (fun _ => 0) T))) ∧
    ((∀ {M J : ℕ} (ζ : ℂ) (N : ℕ), ζ ^ N = 1 → ∀ (p n : Fin M → ℕ) (w : Fin J → ℂ) (m : Fin J → ℕ),
      (∀ j, ζ ^ m j ≠ 1) → ∑ x ∈ range N, density ζ p n w m x = N * momentum p n) ∧
    (∀ {M J : ℕ} (ζ : ℂ) (N : ℕ), ζ ^ N = 1 → ∀ (p n : Fin M → ℕ) (w : Fin J → ℂ) (m : Fin J → ℕ),
      (∀ j, ζ ^ m j ≠ 1) → ∀ θ σ : ℕ → ℝ,
      (∀ i, θ (i + 1) = θ i - θ i ^ 2 / 2 - σ i ^ 2 - density ζ p n w m i) → θ 0 < 0 → θ N < 0) ∧
    (∀ {M J : ℕ} (κ : ℝ), 0 < κ → ∀ (ζ : ℂ) (N : ℕ), ζ ^ N = 1 → ∀ (p n : Fin M → ℕ) (w : Fin J → ℂ)
      (m : Fin J → ℕ), (∀ j, ζ ^ m j ≠ 1) → 0 ≤ delay κ (density ζ p n w m) N) ∧
    (∀ (θ ρ : ℕ → ℝ), (∀ i, θ (i + 1) ≤ θ i - ρ i) → θ 0 < 0 → ∀ N, 0 ≤ θ N → ∑ i ∈ range N, ρ i < 0) ∧
    (∀ (κ : ℝ), 0 < κ → ∀ (ρ : ℕ → ℝ) (N : ℕ), delay κ ρ N < 0 → ∑ i ∈ range N, ρ i < 0) ∧
    (∀ c a b : ℝ, a ^ 2 + b ^ 2 = 1 → casimirNull c a b 0 = 0)) ∧
    (∀ (K : ℕ) (a : (Fin K → Bool) × ℝ) (n : ℕ), 0 < n → ¬ Path WORLD.worldEvent a a n) ∧
    (∀ (u : ℝ), u ^ 2 < 1 → ∀ l : List FRAME.Ev, FRAME.pathCount (l.map (FRAME.boost u)) = FRAME.pathCount l) ∧
    (∀ p q r : FRAME.Ev, |q.2 - p.2| ≤ q.1 - p.1 → |r.2 - q.2| ≤ r.1 - q.1 →
      FRAME.segCount p q + FRAME.segCount q r ≤ FRAME.segCount p r) ∧
    (∀ (n : ℕ) (κ : ℝ), 0 ≤ κ → ∀ d ρ : ℕ → ℝ, d 0 = 0 → d (n + 1) = 0 →
      (∀ i, 1 ≤ i → i ≤ n → d (i - 1) - 2 * d i + d (i + 1) = -(κ * ρ i)) →
      (∀ i, 1 ≤ i → i ≤ n → 0 ≤ ρ i) → ∀ i, i ≤ n + 1 → 0 ≤ d i) ∧
    (∀ (M r : ℝ) (e : ℕ → ℝ), 0 ≤ r → AVG.LoanRule M r e → ∀ c : ℝ, 0 < c → ∀ n : ℕ, 0 ≤ e n →
      AVG.ledger e (n + 1) = 0 → ∀ k, k ≤ n → (k = 0 ∨ 0 ≤ e (k - 1)) → e k < c) ∧
    (∀ (M r : ℝ) (ρ : ℕ → ℝ), 0 ≤ r → AVG.LoanRule M r ρ → ∀ θ σ : ℕ → ℝ,
      (∀ i, θ (i + 1) = θ i - θ i ^ 2 / 2 - σ i ^ 2 - ρ i) → θ 0 < 0 → ∀ n, 0 ≤ ρ n → θ (n + 1) < 0) ∧
    (∀ (M r : ℝ) (e : ℕ → ℝ), 0 ≤ r → AVG.LoanRule M r e → ∀ n,
      ¬ (AVG.ledger e (n + 1) < 0 ∧ AVG.ledger e (n + 2) < 0)) ∧
    AVG.LoanRule 2 0 LOAN.flips ∧ AVG.casimirFlux 0 < 0 ∧
    (∀ (M r : ℝ) (e : ℕ → ℝ), 0 ≤ r → AVG.LoanRule M r e → ∀ n : ℕ, 0 ≤ e n → AVG.ledger e (n + 1) = 0 →
      ∀ k, k ≤ n → e k < 0 → e k + e (k + 1) = 0 ∧ r = 0) ∧
    (∀ (r : ℝ) (e : ℕ → ℝ), 0 ≤ r → AVG.LoanRule 0 r e → ∀ n : ℕ, 0 ≤ e n → AVG.ledger e (n + 1) = 0 →
      ∀ k, k ≤ n → e k = 0) ∧
    (∀ (r : ℝ) (n : ℕ) (e : ℕ → ℝ), LOAN.Matched r n e → LOAN.Matched r n (fun i => e (n - i))) ∧
    (∀ (r : ℝ), 0 ≤ r → ∀ (n : ℕ) (ρ : ℕ → ℝ), LOAN.Matched r n ρ → ∀ θ σ : ℕ → ℝ,
      (∀ i, θ (i + 1) = θ i - θ i ^ 2 / 2 - σ i ^ 2 - ρ i) → θ 0 < 0 → θ (n + 1) < 0) :=
  ⟨CHRONO.chronology_protection, SHORTCUT.no_shortcut_through_spacetime,
   fun _ a n hn => WORLD.no_closed_history_of_the_world a n hn,
   fun u hu => FRAME.the_path_count_is_frame_free u hu,
   FRAME.the_straight_path_registers_most,
   TRANSVERSE.the_delay_is_nonneg_on_every_ray,
   fun M r e hr hrule c hc n hn hcl => LOAN.a_closed_history_registers_nothing M r e hr hrule c hc n hn hcl,
   fun M r ρ hr hrule θ σ hR h0 n hn => LOAN.no_traversable_passage_under_the_loan_rule M r hr ρ hrule θ σ hR h0 n hn,
   fun M r e hr hrule n => AVG.no_sustained_negative M r e hr hrule n,
   LOAN.thermal_flips_close.1, AVG.casimir_dips,
   fun M r e hr hrule n hn hcl => (LOAN.a_closed_history_repays_exactly M r e hr hrule n hn hcl).2,
   fun r e hr hrule n hn hcl => LOAN.the_zero_temperature_limit r e hr hrule n hn hcl,
   fun r n e h => LOAN.matched_reverse r n e h,
   fun r hr n ρ hm θ σ hR h0 => LOAN.no_traversable_passage_under_matched_loans r hr n ρ hm θ σ hR h0⟩

end NTM

#print axioms CHRONO.every_event_registers
#print axioms CHRONO.the_only_closed_history_is_one_where_nothing_happens
#print axioms CHRONO.no_history_unwrites_a_registration
#print axioms CHRONO.no_twin_paradox
#print axioms SHORTCUT.averaged_null_energy_condition
#print axioms SHORTCUT.no_traversable_passage_for_the_field_of_quanta
#print axioms SHORTCUT.no_shortcut_for_the_field_of_quanta
#print axioms SHORTCUT.casimir_null_energy_along_the_plates
#print axioms WORLD.no_closed_history_of_the_world
#print axioms FRAME.the_twins_in_every_frame
#print axioms TRANSVERSE.no_ray_arrives_early_through_the_field_of_quanta
#print axioms AVG.averaged_condition
#print axioms LOAN.a_closed_history_registers_nothing
#print axioms LOAN.no_ray_arrives_early_under_the_loan_rule
#print axioms LOAN.a_closed_history_repays_exactly
#print axioms LOAN.matched_total_nonneg
#print axioms LOAN.no_ray_arrives_early_under_matched_loans
#print axioms SHORTCUT.a_zero_mode_adds_nothing
#print axioms NTM.no_time_machine
```

## Appendix B · No_Time_Machine_Twin_CC.f90

Nineteen checks, no failure. Compiled with gfortran, standard 2018, all warnings on, none printed. The run is Appendix C.

```fortran
! No_Time_Machine_Twin_CC.f90 · numerical twin of SPHYS_No_Time_Machine_CC.lean
! RATIONALE. The kernel proves its statements for every history, every path and every state of the field. The twin
!   does not prove anything. It runs the same objects on numbers, by roads that share no formula with the proofs, and
!   it runs beside them the rivals the theorems exclude, which must fail where the theorems say they fail.
! DESIGN. Double precision, no library, a fixed linear congruential generator so that every run prints the same.
!   A. The twins. Worldlines are lists of events (t, x), light speed one. The count a clock registers along a
!      worldline is the sum of sqrt(dt**2 - dx**2) over its segments. The count is computed in the frame of the
!      twin at rest and again in three moving frames, by Lorentz boosts of the events: the two counts must not move
!      with the frame. A smooth trip v(t) = vmax sin(pi t / T) is integrated by Simpson's rule and by 64-point
!      Gauss-Legendre: the two roads must agree. Ten thousand random trips must each register less than the rest twin.
!   B. Muons in a ring. A muon at gamma = 29.33 (Bailey et al. 1977) registers its rest lifetime 2.1969811 us
!      (Particle Data Group) along its own orbit; the ring's clock counts the same span by integrating
!      1 / sqrt(1 - v**2) along the orbit. The ring count must lie inside two printed uncertainties of the
!      measured 64.419 +- 0.058 us.
!   C. The field on a null circle of N points. A state is counts n_k of modes with momenta p_k, and waves w_j with
!      wavenumbers m_j not divisible by N. The density at x is sum p_k n_k + Re sum w_j zeta**(m_j x), zeta the first
!      N-th root of unity. Its sum over the circle must equal N times the null momentum, and stay nonnegative, though
!      the density is negative at points. The kernel's example (N = 2) must print -2 and 2.
!   D. Focusing. theta(i+1) = theta(i) - theta(i)**2/2 - sigma(i)**2 - rho(i). With rho the field of C and
!      theta(0) < 0, theta must stay negative to the exit; with a rival exotic rho of negative average, the bundle
!      of either sign, the bundle can reopen, and every reopening run must have negative summed rho.
!   E. The delay across the rays: eight rays on one transverse axis, each carrying its own random state of the field,
!      the delay solving the transverse Poisson law 2 d(i) - d(i-1) - d(i+1) = kappa rho(i) with the reference rays
!      outside set to zero, by the Thomas algorithm. No ray may be early. The rival, exotic matter on some rays, makes
!      rays early, and every early configuration must carry negative summed energy on some ray.
!   G. The loan rule. Random heat ledgers of eight steps at a positive temperature: a loan of up to two units, repaid
!      at the next step with interest at a rate up to one half, registrations of two units and more. Every history
!      that ends settled must stand at or above zero and at or above each step that repays no loan, the settled
!      bound. The thermal flips -2, +2, -2, +2 at zero interest must close. A rival that repays short must break
!      the bound in some history.
!   F. The Casimir tensor c diag(-1, 1, 1, -3): null energy zero on every ray along the plates; -4c across is printed.
!   H. Closed histories and the direction of time, run after F so that the numbers of A to G are unchanged.
!      Every ledger of six steps with steps in {-2, -1, 0, 1, 2, 3}, in exact integers, is enumerated: among those
!      that obey the loan rule at zero interest, end settled and close, every repayment must equal its loan and every
!      other step must be zero; at the rate one half no closed ledger may borrow. Random ledgers built of loans paid
!      by their own neighbour, after or before, must never sum below zero, and the time reverse of a ledger paid
!      after must keep its total while the rule that repays after fails for it. A rival in which one step pays the
!      loans on both its sides must break the bound.
!   The reciprocal readings of A4: frame slices of the rest clock up to the event simultaneous with the turnaround.
!   Velocity part of a GPS clock (circular orbit of radius 26561.75 km, GM of the Earth 3.986004418e14): printed as
!   a note, not counted, since only the rate of the flat metric is in the kernel.
! NON-NEGOTIABLE. No formula of a theorem is entered as its own check: counts are summed or integrated, sums are
!   summed. A check that cannot fail is not counted.
! RISKS. Floating point: tolerances are printed with every check. The generator is not cryptographic and need not be.
program no_time_machine_twin
  implicit none
  integer, parameter :: dp = kind(1.0d0)
  real(dp), parameter :: pi = 3.14159265358979323846_dp
  integer :: npass = 0, nfail = 0
  integer(8) :: seed = 20260622_8
  call part_a()
  call part_b()
  call part_c_to_d()
  call part_e()
  call part_g()
  call part_f()
  call part_h()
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

  real(dp) function count_along(t, x, n, u)
    ! The count a clock registers along the worldline (t(i), x(i)), computed in the frame of velocity u.
    integer, intent(in) :: n
    real(dp), intent(in) :: t(n), x(n), u
    real(dp) :: g, tp(n), xp(n)
    integer :: i
    g = 1.0_dp / sqrt(1.0_dp - u * u)
    tp = g * (t - u * x); xp = g * (x - u * t)
    count_along = 0.0_dp
    do i = 1, n - 1
      count_along = count_along + sqrt((tp(i + 1) - tp(i))**2 - (xp(i + 1) - xp(i))**2)
    end do
  end function count_along

  real(dp) function rate(v)
    real(dp), intent(in) :: v
    rate = sqrt(1.0_dp - v * v)
  end function rate

  subroutine part_a()
    real(dp) :: tr(2), xr(2), tt(3), xt(3), u(4), cr, ct, dr, dtv, s, g, h, vmax, tt2, a, b
    real(dp) :: xg(64), wg(64), p0, p1, pp, z, z1
    integer :: i, k, j, nless
    ! Rest twin and travelling twin, 0.6 out and 0.6 back over ten units of the rest clock.
    tr = [0.0_dp, 10.0_dp]; xr = [0.0_dp, 0.0_dp]
    tt = [0.0_dp, 5.0_dp, 10.0_dp]; xt = [0.0_dp, 3.0_dp, 0.0_dp]
    u = [0.0_dp, 0.6_dp, -0.6_dp, 0.3_dp]
    dr = 0.0_dp; dtv = 0.0_dp
    do i = 1, 4
      cr = count_along(tr, xr, 2, u(i)); ct = count_along(tt, xt, 3, u(i))
      write (*, '(a, f5.2, a, f12.9, a, f12.9)') '  frame u = ', u(i), ':  rest twin ', cr, '   travelling twin ', ct
      dr = max(dr, abs(cr - 10.0_dp)); dtv = max(dtv, abs(ct - 8.0_dp))
    end do
    call check(dr < 1.0e-12_dp .and. dtv < 1.0e-12_dp, &
      'A1 each twin''s count is the same in all four frames: 10 and 8 to 1e-12; no frame enters the verdict')
    ! The smooth trip by two roads.
    vmax = 0.8_dp; tt2 = 10.0_dp
    s = 0.0_dp; k = 20000; h = tt2 / k
    do i = 0, k
      g = rate(vmax * sin(pi * i * h / tt2))
      if (i == 0 .or. i == k) then
        s = s + g
      else if (mod(i, 2) == 1) then
        s = s + 4.0_dp * g
      else
        s = s + 2.0_dp * g
      end if
    end do
    s = s * h / 3.0_dp
    ! Gauss-Legendre nodes by Newton on the Legendre polynomial.
    do i = 1, 64
      z = cos(pi * (i - 0.25_dp) / 64.5_dp)
      do
        p0 = 1.0_dp; p1 = z
        do j = 2, 64
          pp = ((2 * j - 1) * z * p1 - (j - 1) * p0) / j; p0 = p1; p1 = pp
        end do
        pp = 64 * (z * p1 - p0) / (z * z - 1.0_dp)
        z1 = z; z = z1 - p1 / pp
        if (abs(z - z1) < 1.0e-15_dp) exit
      end do
      xg(i) = z; wg(i) = 2.0_dp / ((1.0_dp - z * z) * pp * pp)
    end do
    a = 0.0_dp; b = tt2; g = 0.0_dp
    do i = 1, 64
      g = g + wg(i) * rate(vmax * sin(pi * (0.5_dp * (b - a) * xg(i) + 0.5_dp * (b + a)) / tt2))
    end do
    g = g * 0.5_dp * (b - a)
    write (*, '(a, f14.10, a, f14.10)') '  smooth trip, vmax 0.8: Simpson ', s, '   Gauss-Legendre ', g
    call check(abs(s - g) < 1.0e-9_dp .and. s < tt2, &
      'A2 the smooth trip registers less than the rest twin, and the two roads agree to 1e-9')
    ! Ten thousand random trips: three random harmonics, speeds kept below 0.99.
    nless = 0
    do k = 1, 10000
      a = 0.99_dp * rnd(); b = rnd(); h = rnd()
      s = 0.0_dp
      do i = 0, 400
        g = rate(a * (b * sin(pi * i / 400.0_dp) + (1.0_dp - b) * sin(3 * pi * i / 400.0_dp) * h))
        if (i == 0 .or. i == 400) then
          s = s + g
        else if (mod(i, 2) == 1) then
          s = s + 4.0_dp * g
        else
          s = s + 2.0_dp * g
        end if
      end do
      s = s * (10.0_dp / 400.0_dp) / 3.0_dp
      if (s < 10.0_dp) nless = nless + 1
    end do
    write (*, '(a, i0, a)') '  random trips registering less than the rest twin: ', nless, ' of 10000'
    call check(nless == 10000, 'A3 every one of 10000 random trips that moves registers less than the rest twin')
    ! The paradox's own numbers. In the outbound frame the rest twin's clock, read up to the event simultaneous there
    ! with the turnaround, shows 3.2 while the traveller shows 4: each reads the other slow. The inbound frame gives
    ! 3.2 again for the second leg. The two readings sum to 6.4, not 10: they are slices of frames, and neither is a
    ! count either clock carries. The counts are 10 and 8 in every frame (A1).
    a = tt(2) - 0.6_dp * xt(2); b = tt(2) + 0.6_dp * xt(2)
    cr = count_along([0.0_dp, a], [0.0_dp, 0.0_dp], 2, 0.6_dp)
    dr = count_along([b, 10.0_dp], [0.0_dp, 0.0_dp], 2, -0.6_dp)
    ct = count_along(tt(1:2), xt(1:2), 2, 0.6_dp)
    write (*, '(a, f6.3, a, f6.3, a, f6.3, a, f6.3)') '  frame readings: rest clock on leg one ', cr, ', on leg two ', dr, &
      ', their sum ', cr + dr, '; traveller on leg one ', ct
    call check(abs(cr - 3.2_dp) < 1.0e-12_dp .and. abs(dr - 3.2_dp) < 1.0e-12_dp .and. abs(cr + dr - 10.0_dp) > 3.0_dp, &
      'A4 the reciprocal readings are frame slices that sum to 6.4; the rest twin''s count is 10 in every frame')
  end subroutine part_a

  subroutine part_b()
    ! The muon's own count is its rest lifetime; the ring clock counts 1/rate per unit of the muon's count.
    real(dp), parameter :: gam = 29.33_dp, tau0 = 2.1969811_dp, meas = 64.419_dp, sig = 0.058_dp
    real(dp) :: v, own, ring, dt
    integer :: i, n
    v = sqrt(1.0_dp - 1.0_dp / gam**2)
    n = 1000000; dt = 70.0_dp / n; own = 0.0_dp; ring = 0.0_dp
    do i = 1, n
      if (own >= tau0) exit
      own = own + rate(v) * dt; ring = ring + dt
    end do
    write (*, '(a, f9.3, a, f7.3, a, f6.3, a)') '  muon at gamma 29.33: ring clock at the muon''s rest lifetime ', ring, &
      ' us; measured ', meas, ' +- ', sig, ' us'
    call check(abs(ring - meas) < 2.0_dp * sig, 'B1 the ring count lies inside two uncertainties of the measured lifetime')
    call check(abs(tau0 - meas) > 100.0_dp * sig, 'B2 a rival in which the moving clock registers at the rest rate is excluded')
  end subroutine part_b

  subroutine part_c_to_d()
    integer, parameter :: np = 64
    complex(dp) :: zeta, w(5), acc
    integer :: pk(4), nk(4), mj(5), trial, i, j, k, nneg, nopen, nopen_neg
    real(dp) :: mom, rho(np), sumrho, dev, theta, sigma, dmin, rhox(np), sx, shift
    logical :: avg_ok, focus_ok
    zeta = exp(cmplx(0.0_dp, 2.0_dp * pi / np, dp))
    dev = 0.0_dp; avg_ok = .true.; nneg = 0; focus_ok = .true.
    nopen = 0; nopen_neg = 0; dmin = huge(1.0_dp)
    do trial = 1, 2000
      mom = 0.0_dp
      do k = 1, 4
        pk(k) = int(5 * rnd()); nk(k) = int(4 * rnd()); mom = mom + real(pk(k) * nk(k), dp)
      end do
      do j = 1, 5
        mj(j) = 1 + int((np - 1) * rnd())
        w(j) = cmplx(8.0_dp * (rnd() - 0.5_dp), 8.0_dp * (rnd() - 0.5_dp), dp)
      end do
      do i = 0, np - 1
        acc = (0.0_dp, 0.0_dp)
        do j = 1, 5
          acc = acc + w(j) * zeta**(mj(j) * i)
        end do
        rho(i + 1) = mom + real(acc, dp)
      end do
      sumrho = sum(rho)
      dev = max(dev, abs(sumrho - np * mom))
      if (sumrho < -1.0e-9_dp) avg_ok = .false.
      if (minval(rho) < 0.0_dp) nneg = nneg + 1
      dmin = min(dmin, minval(rho))
      ! Focusing through the field, entrance converging. Scaled so that steps stay small.
      theta = -0.01_dp * (1.0_dp + rnd())
      do i = 1, np
        sigma = 0.001_dp * rnd()
        theta = theta - theta**2 / 2.0_dp - sigma**2 - 0.001_dp * rho(i)
      end do
      if (theta >= 0.0_dp) focus_ok = .false.
      ! Rival: exotic matter, the same waves on a negative mean.
      shift = 4.0_dp * rnd() - 1.0_dp
      rhox = rho - mom - shift
      theta = -0.01_dp
      do i = 1, np
        theta = theta - theta**2 / 2.0_dp - 0.001_dp * rhox(i)
      end do
      sx = sum(rhox)
      if (theta >= 0.0_dp) then
        nopen = nopen + 1
        if (sx < 0.0_dp) nopen_neg = nopen_neg + 1
      end if
    end do
    write (*, '(a, es9.2)') '  field on a null circle of 64 points, 2000 states: largest |sum - N momentum| ', dev
    write (*, '(a, i0, a, f9.3)') '  states negative at a point ', nneg, '; lowest density ', dmin
    call check(dev < 1.0e-9_dp, 'C1 the density summed over the circle is N times the null momentum, to 1e-9')
    call check(avg_ok .and. nneg > 0, 'C2 the summed density is never negative, though the density is negative at a point')
    ! The kernel's example: N = 2, one quantum of momentum one, one wave of weight three on wavenumber one.
    rho(1) = 1.0_dp + 3.0_dp * real((-1.0_dp, 0.0_dp)**0, dp); rho(2) = 1.0_dp + 3.0_dp * real((-1.0_dp, 0.0_dp)**1, dp)
    write (*, '(a, f6.2, a, f6.2)') '  the example of the kernel: density at the second point ', rho(2), '; sum ', rho(1) + rho(2)
    call check(abs(rho(2) + 2.0_dp) < 1.0e-12_dp .and. abs(rho(1) + rho(2) - 2.0_dp) < 1.0e-12_dp, &
      'C3 the example prints -2 at the second point and 2 for the sum, as the_density_can_be_negative states')
    write (*, '(a, i0)') '  rival exotic matter, 2000 states of either sign: bundles reopened ', nopen
    write (*, '(a, i0)') '  reopened bundles whose summed density is negative: ', nopen_neg
    call check(focus_ok, 'D1 through the field of quanta no converging bundle reopens: 2000 of 2000')
    call check(nopen > 0 .and. nopen == nopen_neg, 'D2 the rival reopens bundles, and every reopening has negative summed density')
  end subroutine part_c_to_d

  real(dp) function field_sum(np, shift, quanta)
    ! The null energy of one random state summed over a full period of the circle of np points. With quanta true it is
    ! the field: momenta times counts plus waves. With quanta false it is the rival: the same waves on a constant shift
    ! per point of either sign, and no quanta.
    integer, intent(in) :: np
    real(dp), intent(in) :: shift
    logical, intent(in) :: quanta
    complex(dp) :: zeta, w(5), acc
    integer :: mj(5), i, j, k, pk, nk
    real(dp) :: mom
    zeta = exp(cmplx(0.0_dp, 2.0_dp * pi / np, dp)); mom = 0.0_dp
    do k = 1, 4
      pk = int(5 * rnd()); nk = int(4 * rnd()); mom = mom + real(pk * nk, dp)
    end do
    if (.not. quanta) mom = 0.0_dp
    do j = 1, 5
      mj(j) = 1 + int((np - 1) * rnd()); w(j) = cmplx(8.0_dp * (rnd() - 0.5_dp), 8.0_dp * (rnd() - 0.5_dp), dp)
    end do
    field_sum = 0.0_dp
    do i = 0, np - 1
      acc = (0.0_dp, 0.0_dp)
      do j = 1, 5
        acc = acc + w(j) * zeta**(mj(j) * i)
      end do
      field_sum = field_sum + mom + real(acc, dp) + shift
    end do
  end function field_sum

  subroutine thomas(n, kappa, rho, d)
    ! Solve 2 d(i) - d(i-1) - d(i+1) = kappa rho(i), i = 1..n, with d(0) = d(n+1) = 0.
    integer, intent(in) :: n
    real(dp), intent(in) :: kappa, rho(n)
    real(dp), intent(out) :: d(n)
    real(dp) :: c(n), r(n), m
    integer :: i
    c(1) = -0.5_dp; r(1) = kappa * rho(1) / 2.0_dp
    do i = 2, n
      m = 2.0_dp + c(i - 1)
      c(i) = -1.0_dp / m; r(i) = (kappa * rho(i) + r(i - 1)) / m
    end do
    d(n) = r(n)
    do i = n - 1, 1, -1
      d(i) = r(i) - c(i) * d(i + 1)
    end do
  end subroutine thomas

  subroutine part_e()
    integer, parameter :: nr = 8
    real(dp) :: rho(nr), d(nr), dd(0:nr + 1), res, worst_res, dlow    ! dd(0) = dd(nr+1) = 0: the reference rays outside
    integer :: trial, i, nearly, nearly_neg
    logical :: none_early
    none_early = .true.; worst_res = 0.0_dp; dlow = huge(1.0_dp)
    do trial = 1, 1000
      do i = 1, nr
        rho(i) = field_sum(64, 0.0_dp, .true.)
      end do
      call thomas(nr, 0.5_dp, rho, d)
      dd = 0.0_dp; dd(1:nr) = d
      do i = 1, nr
        res = 2.0_dp * dd(i) - dd(i - 1) - dd(i + 1) - 0.5_dp * rho(i)
        worst_res = max(worst_res, abs(res))
      end do
      dlow = min(dlow, minval(d))
      if (minval(d) < -1.0e-9_dp) none_early = .false.
    end do
    nearly = 0; nearly_neg = 0
    do trial = 1, 1000
      do i = 1, nr
        rho(i) = field_sum(64, 4.0_dp * rnd() - 1.0_dp, .false.)
      end do
      call thomas(nr, 0.5_dp, rho, d)
      if (minval(d) < 0.0_dp) then
        nearly = nearly + 1
        if (minval(rho) < 0.0_dp) nearly_neg = nearly_neg + 1
      end if
    end do
    write (*, '(a, es9.2, a, f9.3)') '  delay across eight rays, 1000 field configurations: largest residual of the law ', &
      worst_res, '; lowest delay ', dlow
    write (*, '(a, i0, a, i0)') '  rival exotic matter on the rays, 1000 configurations: early ', nearly, &
      '; of them with negative summed energy on some ray ', nearly_neg
    call check(none_early .and. worst_res < 1.0e-8_dp, 'E1 through the field of quanta no ray is early, the law solved to 1e-8')
    call check(nearly > 0 .and. nearly == nearly_neg, 'E2 the rival makes rays early, each with negative energy on some ray')
  end subroutine part_e

  subroutine part_g()
    real(dp) :: e(0:8), led(0:8), rr, worst    ! e(0) = 0: the history starts settled
    integer :: trial, k, nviol, nrival
    logical :: rival, broke
    worst = huge(1.0_dp); nviol = 0; nrival = 0
    do trial = 1, 200000
      rival = trial > 100000
      rr = 0.5_dp * rnd(); e(0) = 0.0_dp
      do k = 1, 8
        if (e(k - 1) < 0.0_dp) then
          if (rival) then
            e(k) = -0.5_dp * e(k - 1) * rnd()          ! repays less than the loan
          else
            e(k) = -(1.0_dp + rr) * e(k - 1) + rnd()   ! repays with interest, and maybe more
          end if
        else
          select case (int(4 * rnd()))
          case (0)
            e(k) = -2.0_dp * rnd()                     ! a loan from the bath
          case (1)
            e(k) = 0.0_dp
          case (2)
            e(k) = 2.0_dp + 2.0_dp * rnd()             ! a registration
          case default
            e(k) = rnd()
          end select
        end if
      end do
      if (e(8) < 0.0_dp) e(8) = -(1.0_dp + rr) * e(7)   ! end settled
      if (e(8) < 0.0_dp) e(8) = 0.0_dp
      led(0) = 0.0_dp
      do k = 1, 8
        led(k) = led(k - 1) + e(k)
      end do
      broke = led(8) < -1.0e-12_dp
      do k = 1, 8
        if (e(k - 1) >= 0.0_dp) then
          if (.not. rival) worst = min(worst, led(8) - e(k))
          if (led(8) < e(k) - 1.0e-12_dp) broke = .true.
        end if
      end do
      if (broke .and. rival) nrival = nrival + 1
      if (broke .and. .not. rival) nviol = nviol + 1
    end do
    write (*, '(a, i0, a, f9.4)') '  loan rule, 100000 heat ledgers: violations of the settled bound ', nviol, &
      '; least margin ', worst
    call check(nviol == 0, 'G1 every settled ledger stands at or above zero and above each step that repays no loan')
    e(1:4) = [-2.0_dp, 2.0_dp, -2.0_dp, 2.0_dp]
    write (*, '(a, f6.2, a, i0)') '  thermal flips at zero interest: total ', sum(e(1:4)), &
      '; rival repaying short, histories breaking the bound: ', nrival
    call check(abs(sum(e(1:4))) < 1.0e-15_dp .and. nrival > 0, &
      'G2 the flips close and register nothing; a rival that repays short breaks the bound')
  end subroutine part_g

  subroutine part_f()
    real(dp) :: c, a, b, worst, phi, gm, r, vgps
    integer :: i
    c = 1.3_dp; worst = 0.0_dp
    do i = 1, 1000
      phi = 2.0_dp * pi * rnd(); a = cos(phi); b = sin(phi)
      worst = max(worst, abs(-c + c * a * a + c * b * b - 3.0_dp * c * 0.0_dp))
    end do
    write (*, '(a, es9.2, a, f8.4)') '  Casimir, c = 1.3: largest null energy along the plates over 1000 rays ', worst, &
      '; across the plates ', -c - 3.0_dp * c
    call check(worst < 1.0e-12_dp, 'F1 along the plates the null energy is zero on every ray')
    gm = 3.986004418e14_dp; r = 2.656175e7_dp; vgps = sqrt(gm / r) / 299792458.0_dp
    write (*, '(a, f6.3, a)') '  note: velocity part of a GPS clock, circular orbit: ', &
      -(1.0_dp - rate(vgps)) * 86400.0e6_dp, ' us a day (the gravitational part is not in this kernel)'
  end subroutine part_f
  subroutine part_h()
    integer :: c(0:7), idx, j, k, tot, nclosed, nloan, nbad, nbad2, nrate
    integer :: trial, n, m, nmatch, nrev, nrevfail, nrevmis, nshared
    real(dp) :: e(-1:11), a, b, tf, tr, worst
    logical :: ok, rule0, rule5, fwd
    nclosed = 0; nloan = 0; nbad = 0; nbad2 = 0; nrate = 0; c(0) = 0; c(7) = 0
    do idx = 0, 6**6 - 1
      m = idx
      do j = 1, 6
        c(j) = mod(m, 6) - 2; m = m / 6
      end do
      if (c(6) < 0) cycle
      rule0 = .true.; rule5 = .true.
      do j = 1, 5
        if (c(j) < 0) then
          if (c(j + 1) < -c(j)) rule0 = .false.
          if (2 * c(j + 1) < -3 * c(j)) rule5 = .false.
        end if
      end do
      tot = sum(c(1:6))
      if (rule0 .and. tot == 0) then
        nclosed = nclosed + 1
        if (any(c(1:6) < 0)) nloan = nloan + 1
        do j = 1, 6
          if (c(j) < 0) then
            if (c(j) + c(j + 1) /= 0) nbad = nbad + 1
          else if (j == 1) then
            if (c(j) /= 0) nbad2 = nbad2 + 1
          else if (c(j - 1) >= 0 .and. c(j) /= 0) then
            nbad2 = nbad2 + 1
          end if
        end do
      end if
      if (rule5 .and. tot == 0 .and. any(c(1:6) < 0)) nrate = nrate + 1
    end do
    write (*, '(a, i0, a, i0, a, i0, a, i0)') '  closed settled ledgers of six steps at zero interest: ', nclosed, &
      ', with loans ', nloan, '; repayments off par ', nbad, '; other steps not zero ', nbad2
    call check(nclosed > 0 .and. nloan > 0 .and. nbad == 0 .and. nbad2 == 0 .and. nrate == 0, &
      'H1 every closed settled ledger repays each loan at par and does nothing else; at rate one half none borrows')
    nmatch = 0; nrev = 0; nrevfail = 0; nrevmis = 0; worst = huge(1.0_dp); e(-1) = 0.0_dp
    do trial = 1, 100000
      n = 0; fwd = .true.
      do while (n < 10)
        a = 2.0_dp * rnd(); b = 1.5_dp * a + rnd()
        select case (int(3 * rnd()))
        case (0)
          e(n) = -a; e(n + 1) = b; n = n + 2       ! a loan paid by the step after it
        case (1)
          e(n) = b; e(n + 1) = -a; n = n + 2; fwd = .false.   ! a loan paid by the step before it
        case default
          e(n) = rnd(); n = n + 1
        end select
      end do
      tf = sum(e(0:n - 1)); worst = min(worst, tf)
      if (tf < -1.0e-12_dp) nmatch = nmatch + 1
      if (fwd .and. any(e(0:n - 1) < 0.0_dp)) then
        tr = 0.0_dp; ok = .true.
        do k = n - 1, 0, -1
          tr = tr + e(k)
          if (k > 0) then
            if (e(k) < 0.0_dp .and. e(k - 1) < -1.5_dp * e(k)) ok = .false.
          end if
        end do
        if (e(0) < 0.0_dp) ok = .false.
        nrev = nrev + 1
        if (.not. ok) nrevfail = nrevfail + 1
        if (abs(tr - tf) > 1.0e-12_dp) nrevmis = nrevmis + 1
      end if
    end do
    write (*, '(a, i0, a, f9.4)') '  matched loans in either direction, 100000 ledgers: below zero ', &
      nmatch, '; least total ', worst
    write (*, '(a, i0, a, i0, a, i0)') '  forward ledgers read backward: ', nrev, '; total changed ', nrevmis, &
      '; the rule that repays after failing for ', nrevfail
    call check(nmatch == 0 .and. worst >= 0.0_dp .and. nrev > 0 .and. nrevmis == 0 .and. nrevfail > 0, &
      'H2 matched loans never sum below zero; read backward a ledger keeps its total, and the forward rule can fail')
    nshared = 0
    do trial = 1, 100000
      n = 0
      do while (n < 10)
        a = 2.0_dp * rnd()
        if (rnd() < 0.5_dp) then
          b = a + 0.5_dp * rnd(); e(n) = -a; e(n + 1) = b; e(n + 2) = -min(b, 2.0_dp) * rnd(); n = n + 3
        else
          e(n) = rnd(); n = n + 1
        end if
      end do
      if (sum(e(0:n - 1)) < -1.0e-12_dp) nshared = nshared + 1
    end do
    write (*, '(a, i0, a)') '  rival, one step paying the loans on both its sides: ', nshared, &
      ' of 100000 ledgers below zero'
    call check(nshared > 0, 'H3 a rival in which one step pays two loans breaks the bound')
  end subroutine part_h
end program no_time_machine_twin
```

## Appendix C · Run of Appendix B

The output of the twin, printed whole.

```text
  frame u =  0.00:  rest twin 10.000000000   travelling twin  8.000000000
  frame u =  0.60:  rest twin 10.000000000   travelling twin  8.000000000
  frame u = -0.60:  rest twin 10.000000000   travelling twin  8.000000000
  frame u =  0.30:  rest twin 10.000000000   travelling twin  8.000000000
  PASS  A1 each twin's count is the same in all four frames: 10 and 8 to 1e-12; no frame enters the verdict
  smooth trip, vmax 0.8: Simpson   8.1254961028   Gauss-Legendre   8.1254961028
  PASS  A2 the smooth trip registers less than the rest twin, and the two roads agree to 1e-9
  random trips registering less than the rest twin: 10000 of 10000
  PASS  A3 every one of 10000 random trips that moves registers less than the rest twin
  frame readings: rest clock on leg one  3.200, on leg two  3.200, their sum  6.400; traveller on leg one  4.000
  PASS  A4 the reciprocal readings are frame slices that sum to 6.4; the rest twin's count is 10 in every frame
  muon at gamma 29.33: ring clock at the muon's rest lifetime    64.438 us; measured  64.419 +-  0.058 us
  PASS  B1 the ring count lies inside two uncertainties of the measured lifetime
  PASS  B2 a rival in which the moving clock registers at the rest rate is excluded
  field on a null circle of 64 points, 2000 states: largest |sum - N momentum|  1.59E-11
  states negative at a point 975; lowest density   -20.258
  PASS  C1 the density summed over the circle is N times the null momentum, to 1e-9
  PASS  C2 the summed density is never negative, though the density is negative at a point
  the example of the kernel: density at the second point  -2.00; sum   2.00
  PASS  C3 the example prints -2 at the second point and 2 for the sum, as the_density_can_be_negative states
  rival exotic matter, 2000 states of either sign: bundles reopened 1368
  reopened bundles whose summed density is negative: 1368
  PASS  D1 through the field of quanta no converging bundle reopens: 2000 of 2000
  PASS  D2 the rival reopens bundles, and every reopening has negative summed density
  delay across eight rays, 1000 field configurations: largest residual of the law  2.39E-12; lowest delay   433.778
  rival exotic matter on the rays, 1000 configurations: early 29; of them with negative summed energy on some ray 29
  PASS  E1 through the field of quanta no ray is early, the law solved to 1e-8
  PASS  E2 the rival makes rays early, each with negative energy on some ray
  loan rule, 100000 heat ledgers: violations of the settled bound 0; least margin    0.0000
  PASS  G1 every settled ledger stands at or above zero and above each step that repays no loan
  thermal flips at zero interest: total   0.00; rival repaying short, histories breaking the bound: 35046
  PASS  G2 the flips close and register nothing; a rival that repays short breaks the bound
  Casimir, c = 1.3: largest null energy along the plates over 1000 rays  3.33E-16; across the plates  -5.2000
  PASS  F1 along the plates the null energy is zero on every ray
  note: velocity part of a GPS clock, circular orbit: -7.213 us a day (the gravitational part is not in this kernel)
  closed settled ledgers of six steps at zero interest: 43, with loans 42; repayments off par 0; other steps not zero 0
  PASS  H1 every closed settled ledger repays each loan at par and does nothing else; at rate one half none borrows
  matched loans in either direction, 100000 ledgers: below zero 0; least total    1.0688
  forward ledgers read backward: 6418; total changed 0; the rule that repays after failing for 6383
  PASS  H2 matched loans never sum below zero; read backward a ledger keeps its total, and the forward rule can fail
  rival, one step paying the loans on both its sides: 41068 of 100000 ledgers below zero
  PASS  H3 a rival in which one step pays two loans breaks the bound
checks passed: 19   failures: 0
```

## Appendix D · Provenance Trail

The theorems of this paper stand on earlier records, and all of them are public. The price of a registration, which Parts I to III carry, is in the row of 25 November and in no earlier one. The reading of time as the count of registrations along a path is in the row of 27 November. Every event registering, the closed history in which nothing happens, the grandfather and the twins by count are in the first row of 29 November, and the loan rule for negative energy in the second. The world of many records, the count in every frame, the averaged null energy of the field of quanta, focusing, the delay across the rays, the Casimir plates, the record at a positive temperature and every field under the loan rule, in either direction of time, are in the last row. The third column gives, for each row, the term of that record which is the precursor, and why the row is on the trail.

**Table D.1 · The provenance of the theorems, 2026**

| Date | Grade | Precursor term, and why it is on the trail | Record | Address |
|---|---|---|---|---|
| 24 Mar | Frame, first anchor | **three axes**: three orthogonal axes and a witness that is none of them, the frame every later row reads against | *Trisduction, A Geometric Epistemology of Absolute Convergence: three orthogonal axes converging on one proposition* | <https://trisduction.blogspot.com/2026/03/trisduction-geometric-epistemology-of.html> |
| 28 Mar | Audit verdict | **the twin paradox**: the first record to audit the twins of special relativity, the question Section 5 settles by count | *Trisductive Audit of SR and Twin Paradox -- TRUE POWER* | <https://tractatus-veritatis-trisductivus.blogspot.com/2026/03/trisductive-audit-of-sr-and-twin-paradox.html> |
| 11 Oct | Lean | **least erasure**: the heat a degree of freedom pays when a record is erased, the price Section 2 makes exact on one domain | *Least_Erasure_from_DoF_Heat_v2_0_1.lean: the heat bound of erasure, compiled* | <https://github.com/1000sapients/Trisduction/commit/85cd69e> |
| 25 Nov | Lean, the price | **a switch costs at least two**: the record and its price; Parts I to III of Appendix A are carried from its kernel | *The Arrow Has Two Branches, edition 2.0.0: magnetism and gravity as the priced and the reversible registration of one arrow* | <https://github.com/1000sapients/Trisduction/commit/bf03609> |
| 27 Nov | Theorem, deposited | **the count of registrations**: what is left of time is the count of registrations along a path, the reading Sections 2 to 5 use | *Gravity and Quantum Gravity as a Machine-Checked Mathematical Theorem, edition 1.0.0* | <https://github.com/1000sapients/Trisduction/commit/58a6b37> · <https://doi.org/10.5281/zenodo.24613521> |
| 29 Nov | Lean, seed | **every event registers**: the price made a theorem of every event, and with it chronology, the grandfather and the twins by count; Parts I to V of Appendix A | *Chronology_Protection_Seed_CC.lean, seed v0.3, patched for Lean 4.33.1: every event is a registration, no closed timelike curve carries an event* | <https://github.com/1000sapients/Trisduction/commit/6116fd3> |
| 29 Nov | Lean, seed | **the loan rule**: negative energy as a loan, bounded and repaid with interest, the bar stated on the average and never at a point; Part XIV of Appendix A | *Averaged_Condition_Seed_CC.lean, seed v0.1: the exotic-matter bar stated averaged, never pointwise* | <https://github.com/1000sapients/Trisduction/commit/961d9ad> |
| 29 Nov | Theorem, no time machine | **no closed history**: chronology for the world, the twins in every frame, no passage and no early ray through the field of quanta and under the loan rule in either direction of time, nothing registered by a closed history at any temperature | *This paper, edition 1.0.0: no closed history carries an event, no history unwrites a registration, the twins by count, no passage and no shortcut through the field of quanta* | `not yet deposited` |

Dates are git commit dates in UTC, except the rows of 24 and 28 March, which carry the date printed on their page. Each row is listed at the grade its own record carries.
