# Quantum Mechanics Subsumed by Geometry at Theorem Grade. No Wave, No Duality, No Collapse
## Five Errors of the Quantum Foundation: a State Read as a Wave in Space, One Circle Read as Two Natures, a Collapse Given an Order No Record Shows, a Sorting Read as a Rewritten Past, and a Law That Leaves Out Its Record

**Mohammad F. Islam PhD** · 29 November 2026

## Abstract

The predictions of quantum mechanics hold to a part in a trillion. Its foundation, the readings of what its mathematics is about, does not hold, and this paper locates where. The foundation is read here geometry first: the state is a direction, the law is a rotation, a registration is an event that ends in one outcome along one of a set of perpendicular directions, and a number enters only at the registration, as the squared cosine of an angle (`the_frequency_is_the_squared_cosine_of_the_angle`). The quantum is the count of registrations. Read this way, five readings of the accepted foundation fail, and each failure is proved in a kernel of 66 theorems compiled in Lean 4 with Mathlib, no axiom declared and no sorry. Error one, the state read as a wave in space: the state of an entangled pair is not one wave for each particle (`the_pair_state_is_not_two_waves`), the state of n particles on d sites, two or more, needs dⁿ numbers where waves in space supply n d (`the_state_never_fits_in_space`), and no registration reads the overall phase (`no_registration_reads_the_phase`). Error two, one circle read as two natures: for a pure which-path record, distinguishability squared plus visibility squared is one (`duality_is_one_circle`), every depth between is reached (`every_depth_between_is_reached`), and a record made by a reversible turn, releasing nothing, takes the fringe (`a_turned_record_dims_the_fringe`). Error three, a collapse given an order: two registrations apart in space are ordered both ways by frames (`spacelike_pairs_are_ordered_both_ways`), and both collapse orders give one joint table (`both_collapse_orders_give_one_table`). Error four, a sorting read as a rewritten past: a later registration sorts the counts into subsets whose sum is the count unsorted, whatever is chosen (`a_later_registration_sorts_and_moves_nothing`), for markers and later directions with complex components as for real ones (`a_later_registration_sorts_complex_markers_and_moves_nothing`). Error five, a law that leaves out its record: a reversible law that writes each path into its own record yields no single outcome (`the_law_yields_no_single_outcome`). One quantum registers once while every classical wave fires both detectors at least as often as chance (`every_classical_wave_fires_both_detectors`), the sum of four correlations of an entangled pair, the last with its sign reversed, reaches 2√2 and no setting takes it further (`no_setting_takes_the_pair_past_two_root_two`), no state of any system at any four registrations of two outcomes takes that sum past 2√2 (`every_state_keeps_four_registrations_within_two_root_two`), and a gravity sourced by the average of a superposed mass puts the source where no registration finds the mass (`the_average_source_is_where_no_registration_finds_the_mass`). A numerical twin runs every result and its rivals: 28 checks, no failure. Two falsifiers are stated.

## 1. The Foundation and the Five Errors

Quantum mechanics predicts the magnetic moment of the electron to about a part in a trillion [18], and its predictions have passed every test made of them so far. What has stood unresolved for a century is not a number but a reading: what the state is, why there are two pictures of one object, what a measurement does, and when. The theorems of this paper change no prediction of quantum mechanics; the one prediction the paper carries is that of the unquantized gravity of Section 9, a premise from an earlier record, and Section 9 names the experiment that tests it. The paper locates five readings of the foundation that the mathematics of the theory does not support, and replaces each with a theorem. Here the foundation means those readings, of the state, of wave and particle, of collapse, of the past and of measurement, and not the calculus, which is kept whole.

Two words are kept apart throughout. A record is a mark one system carries of another: the law writes it, it can be undone, and it can tell two paths apart while nothing is released; a marker turned by the path it took is a record. A registration is an event that ends in one outcome and is counted: it is made along one of a set of perpendicular directions, its frequency is the squared length of the projection of the state on that direction, and the quantum is its count. The law writes records. It does not make registrations, and that is Error Five.

The replacement rests on one order, geometry before number. Shape was marked before number was kept. The oldest surviving marks made with intent are geometric: a zigzag engraved on a freshwater shell at Trinil on Java, 430,000 to 540,000 years old [34], and a crosshatched drawing on a stone flake at Blombos Cave, about 73,000 years old [25]. The oldest bones whose notches are read as possible counts, at Les Pradelles and at Border Cave, are about 60,000 and 44,000 years old [10, 11]. Ratio, length and angle were then handled as magnitudes for millennia with no coordinate attached to a figure, and the coordinate layer that turns every figure into numbers was laid on in 1637 [12]. Husserl called such a later layer a sedimentation, a deposit that comes to be read as the ground beneath it [28]. In quantum mechanics the sediment was read as the ground. The amplitudes are coordinates of a direction in a space of states, numbers of a chart, and they were read as a wave travelling in space. The geometry of the theory is continuous to the end: a state is a unit vector, the law turns it, and nothing in the law is discrete. The number enters at one place only, the registration, as the squared length of a projection, and the quantum is a count of registrations. Section 2 proves that order. Sections 3 to 7 take the five errors in turn. Table 1 sets each beside where it entered and the theorem that replaces it.

**Table 1 · Five readings of the quantum foundation, and the theorems that replace them**

| Reading | Where it entered | What is wrong | Theorem in Appendix A |
|-----------|----------------|---------------|-------------|
| The state is a wave travelling in space | de Broglie's matter waves and Schrödinger's equation [7, 46] | The state of a pair is not two waves, the state of three or more particles on two or more sites outgrows space, and the overall phase is read by no registration | `the_pair_state_is_not_two_waves`, `the_state_never_fits_in_space`, `no_registration_reads_the_phase` |
| Wave and particle are two natures of one object | Bohr's complementarity of two pictures [4] | Distinguishability and visibility are two coordinates of one circle, and every point between is reached | `duality_is_one_circle`, `every_depth_between_is_reached` |
| A collapse runs through space at an instant | The projection of von Neumann's process one [47] | Apart in space, frames order the two registrations either way, and both orders give one table | `spacelike_pairs_are_ordered_both_ways`, `both_collapse_orders_give_one_table` |
| A choice made later rewrites the past | The popular telling of the delayed-choice experiments [32, 35]; Wheeler's own reading was that the past is what is recorded [48] | A later registration sorts the counts; the subsets sum to a total that does not move | `a_later_registration_sorts_and_moves_nothing`, `a_later_registration_sorts_complex_markers_and_moves_nothing`, `an_orthogonal_record_leaves_a_flat_total` |
| The law of motion contains the measurement | The two processes of von Neumann, the law and the projection [5, 47] | A reversible law writes both records and yields neither outcome; the outcome is supplied by the registration | `the_law_yields_no_single_outcome`, `the_decohered_record_keeps_both_outcomes` |

The kernel has nine parts. Part I is geometry before number. Parts II to VI are the five errors, one part each. Part VII is the count, one quantum against a classical wave. Part VIII is the joint table of an entangled pair and the source of gravity. Part IX is the capstone `quantum_mechanics_subsumed`. Outside the two theorems on the twist in space, stated over every commutative ring, and the two on four registrations, stated over every space with a real inner product, every space of complex amplitudes carried as real pairs among them, so that all four hold for complex amplitudes as they stand, every complex amplitude is carried as a pair of real numbers, and no statement rests on the complex numbers of the library. No printed dependency goes beyond Lean's three standard axioms.

The physics enters through readings, stated once here and listed again in Table 3. The frequency of a registration is the squared length of the projection of the state on the registered direction, Born's rule [5], which Gleason's theorem forces, in three or more dimensions, from any assignment of frequencies that adds to one over every set of perpendicular directions and gives each direction the same frequency in every set it belongs to [19]. A which-path record is a unit vector of a marker carried by each path. The count of one quantum is one registration. A classical wave is an intensity, random from run to run, that a beam splitter divides in the ratio of its transmission. The law of gravity is unquantized, its geometry a reading with no partner, a premise carried from an earlier record where it is derived from that record's own premises [30]. The correlation of the entangled pair is not among the readings: Section 5 derives it from the state of Section 3 and the rule of Section 2.

## 2. Geometry Before Number

A registration in the plane ends in one of two outcomes, along one of two perpendicular directions. A state at angle α, registered along the direction at angle θ, is counted with the frequency of the squared projection, and that is the squared cosine of the angle between them (`the_frequency_is_the_squared_cosine_of_the_angle`). The frequencies of the two outcomes sum to one because the two projections of a unit vector on perpendicular axes are the two legs of a right triangle whose hypotenuse is one (`the_frequencies_of_one_registration_sum_to_one`). That the probabilities of quantum mechanics are normalized is Pythagoras' theorem. It is not a rule laid on the state from outside.

The overall phase of a state is a turn of every amplitude through one angle. A registration in any direction reads the squared length of an amplitude, and a turn does not change a length. So no registration, in any direction, reads the overall phase (`no_registration_reads_the_phase`). The twin applies random phases to 100,000 random states and reads them with random registrations; no frequency changes by more than 6.66 × 10⁻¹⁶ (A1). Over 100,000 random registrations in the plane the two frequencies sum to one within 5.55 × 10⁻¹⁶ and equal the squared cosine of the angle within 6.66 × 10⁻¹⁶ (A2).

The same order settles uncertainty. A registration of two outcomes, scored plus one and minus one and made with frequencies (1 + x)/2 and (1 − x)/2, has mean x and spread 1 − x² (`the_spread_of_a_registration_is_set_by_its_frequencies`). The spread is set by the frequencies of the preparation, and nothing in it is a disturbance. The states of a system of two outcomes are the points of the unit ball, and for every point the product of the spreads of two registrations along perpendicular axes of the ball is at least the square of the third coordinate (`uncertainty_is_the_ball`), which is Robertson's relation for this system [45]. Heisenberg read the relation as the disturbance a measurement makes [22]. That reading is a different inequality, and it is violated: Ozawa derived a relation of error and disturbance that replaces it [42], and experiments have measured error and disturbance below Heisenberg's product [17]. The relation of the ball is a property of the preparation. Over the random states of the ball the twin finds the product of the spreads never below y², the least margin 1.27 × 10⁻⁴ (A3).

## 3. Error One: a State Read as a Wave in Space

De Broglie gave matter a wave [7], and Schrödinger wrote the equation the wave obeys [46]. The reading that the wave travels in space, as sound travels in air, fails at the second particle. Schrödinger saw this himself: for more than one particle his function lives on the space of configurations, three coordinates for each particle, and not on space.

The kernel makes the point exact. Take two particles, each on two sites, and write the state as a table of four amplitudes ψ₀₀, ψ₀₁, ψ₁₀, ψ₁₁. If each particle carried a wave of its own, the table would be a product, ψᵢⱼ = aᵢbⱼ, and every product has no twist: ψ₀₀ψ₁₁ − ψ₀₁ψ₁₀ = 0 (`one_wave_per_site_has_no_twist`). The entangled pair, ψ₀₀ = ψ₁₁ and ψ₀₁ = ψ₁₀ = 0, has a twist (`the_bell_pair_has_a_twist`), so its state is not one wave for each particle (`the_pair_state_is_not_two_waves`). The twin draws 200,000 random products of one wave per site: none has a twist larger than 8.33 × 10⁻¹⁷, and the best of them has squared overlap 0.5000000 with the pair, an overlap of 1/√2, and no more (B1).

On finitely many sites the count of numbers says the same. One wave for each of n particles on d sites needs n d numbers. The state needs dⁿ. On two or more sites, from three particles on, the state outgrows every assignment of one wave per particle (`the_state_outgrows_space`, `the_state_never_fits_in_space`). Three particles on two sites need 8 numbers where waves in space supply 6; ten particles on three sites need 59049 where waves supply 30 (B2). In continuous space the count is infinite on both sides and decides nothing, but the twist carries over whole: a wave f on the first particle's space and a wave g on the second's give the state f(x)g(y), which has no twist at any four points (`waves_in_space_have_no_twist_anywhere`), so a state with a twist at any four points is not a pair of waves in space, however fine the space (`a_twist_anywhere_is_no_pair_of_waves`). Both theorems hold in every commutative ring, so they cover real and complex amplitudes alike. The twin draws waves on a continuous coordinate, each a sum of five cosines, and at 100,000 random quadruples of points finds the largest twist of a product 2.66 × 10⁻¹⁵, while a sum of two products, the rival, reaches 20.0265 (B3). The state is not a thing in space. It is a direction in a space of registrations, and it tells what each registration will count.

This is the reading the paper takes, and it is a reading of records alone. The theorem of Pusey, Barrett and Rudolph proves that if a system has an underlying physical state, and separate preparations have independent underlying states, then distinct quantum states correspond to distinct underlying states, so the quantum state is a property of the underlying state [44]. The paper takes no underlying state. It assumes no hidden thing that the state describes, and so it does not meet the premise on which that theorem rests. The direct measurement of a wave function by Lundeen and coauthors rebuilds the amplitudes from many registered records [37]; it is a reconstruction of the table of counts, not a sighting of a wave. What is continuous is the field and its geometry. What is discrete is what a registration makes of it, and the particle is that discretization, not an object travelling inside the wave; from field theory itself Hobson argues that there are no particles, only fields [26].

## 4. Error Two: One Circle Read as Two Natures

Bohr held that an electron or a photon shows two natures, wave and particle, in experiments that exclude each other [4], and duality has been taught that way since. The kernel proves that the two are the two ends of one curve.

Let a particle take two paths with weights w₁ and w₂, w₁ + w₂ = 1, and let each path leave a mark in a marker: the unit vectors (1, 0) and (c, s), c² + s² = 1, whose overlap is c. Behind the screen a count is read as a rate: the registrations at a point of the screen per particle sent, in units of their mean over the relative phase. At relative phase φ the count is w₁ + w₂ + 2√(w₁w₂) c cos φ, and its visibility V, the contrast (max − min)/(max + min) of the count over the phase, is 2√(w₁w₂)|c|: every count lies between 1 − V and 1 + V, and both are reached, at the phases zero and π in the order the sign of c sets (`the_visibility_is_the_contrast_of_the_count`, `the_fringe_depth_is_the_overlap`). Registered on the paths themselves, the frequencies are w₁ and w₂ at every relative phase (`the_path_registration_does_not_read_the_relative_phase`); over 100,000 random phases the twin finds them moved by at most 3.33 × 10⁻¹⁶ (C6), so the relative phase is read only by a count that mixes the paths (`a_relative_phase_moves_the_count`). How well the marker tells the paths apart is the distinguishability D, the size of the record operator w₁P₁ − w₂P₂. Its trace is w₁ − w₂ and its determinant −w₁w₂s², never positive (`the_record_operator_has_opposite_eigenvalues`), so it has two real eigenvalues of opposite sign (`the_record_operator_has_two_real_eigenvalues`), and the squared sum of their sizes is the squared trace less four times the determinant (`trace_norm_sq_of_opposite_eigenvalues`). That gives D² = (w₁ − w₂)² + 4w₁w₂s² (`the_distinguishability_of_the_record`). This size is the best a registration of the marker can do in guessing the path: no registration of the marker guesses it with a margin larger than D (`no_registration_of_the_marker_beats_the_trace_norm`), and the best one reaches D, as Helstrom showed [23]. Over 100,000 random symmetric operators and registrations the twin finds the squared margin never above the squared trace less four times the determinant, the largest difference −7.39 × 10⁻¹⁰, and over 200 of them the best registration found by a scan falls short of that bound by at most 2.43 × 10⁻¹⁰ of it (C4). With V² = 4w₁w₂c² (`the_visibility_squared`), the sum is

D² + V² = 1 (`duality_is_one_circle`).

With equal weights, V is |c| and D is |s|: a point of the unit circle. A whole fringe and no record is the point (1, 0); a perfect record and no fringe is (0, 1); every record between sits on the arc between, and every depth of fringe is reached by some record (`every_depth_between_is_reached`). A marker whose overlap carries a phase, c = cᵣ + icᵢ, moves the fringe and keeps its depth: the count is w₁ + w₂ + 2√(w₁w₂)(cᵣ cos φ − cᵢ sin φ), and the cross term never exceeds the size of the overlap (`a_complex_overlap_moves_the_fringe_and_keeps_its_depth`). Its record operator has the trace and determinant of the real case with |c|² in place of c² (`the_record_operator_of_a_complex_marker`), so the circle holds with |c| in place of c (`the_circle_holds_for_a_complex_overlap`). For 60 markers whose overlap carries a phase, with D found by scanning the registrations of the marker over every complex direction and V read from the counts, the twin finds D² + V² off one by at most 1.53 × 10⁻⁹ (C5). Knowing the path in advance shares the same circle: the predictability P = |w₁ − w₂|, how well the weights alone tell the path, satisfies P² + V² ≤ 1 (`predictability_and_fringe_within_the_circle`). This is the inequality of Englert [16] and the quantitative complementarity of Wootters and Zurek [49], read as geometry. There are not two natures. There is one circle, and the record says where on it a setup stands.

The record need not release anything. A marker turned through an angle θ is a record of the path, and the turn is reversible: the fringe falls to |cos θ| (`a_turned_record_dims_the_fringe`), and turning back restores the whole fringe (`turning_back_restores_the_fringe`). Dürr, Nonn and Rempe marked the path of atoms in their internal state, with a kick to their motion too small to wash out the fringe, and the fringe went [15]. What takes the fringe is a record that tells the paths apart, not heat and not a push. Heat enters when a record is erased, not when it is written [3, 36]. The twin draws 400 random records, finds D by scanning every registration of the marker for the best guess of the path, and reads V from the counts behind the screen: D² + V² differs from one by at most 1.11 × 10⁻¹⁵, the contrast of the counts equals 2√(w₁w₂)|c| within 2.22 × 10⁻¹⁶, and 246 of 400 records sit strictly between the two ends (C1). Over the same records the largest P² + V² is 1.0000000 to the printed digits, never above one (C2). A turned marker gives V = |cos θ| within 2.22 × 10⁻¹⁶, and turned back, V = 1.0000000 (C3).

## 5. Error Three: a Collapse Given an Order No Record Shows

Von Neumann's measurement has two processes: the law, which turns the state, and the projection, which replaces it by the state of the outcome [47]. Read as an event, the projection happens at an instant and everywhere at once, and for an entangled pair it raises a question with no answer: which side collapsed first.

Two registrations apart in space by more than light covers in the time between them have no order that every observer shares. In the frame at rest the first comes first; in the frame moving at speed (t + x)/(2x) it comes second (`spacelike_pairs_are_ordered_both_ways`). The twin draws 10,000 pairs of events: 4955 of 4965 pairs apart in space are reversed by some frame on its grid of speeds, the other 10 each needing a speed above 0.9985005, the largest on the grid, and 0 of 5035 pairs apart in time are reversed (D1).

The pair of Section 3, registered on the near side along the direction at angle α and on the far side at angle β, gives each pair of outcomes a and b the squared amplitude of those two directions in its state, and the table that results is (1 + ab cos(x − y))/4 at the settings x = 2α and y = 2β (`the_pair_registered_gives_the_joint_table`). Its correlation, the sum of ab over the table, is cos(x − y), so at equal settings the two outcomes always agree (`the_joint_table_has_the_correlation_of_the_pair`). The table is derived from the state and the rule of Section 2, not read. A collapse first at the near side, a half for each near outcome and then the far outcome given it, gives this table. A collapse first at the far side gives the same table (`both_collapse_orders_give_one_table`). The same holds of every joint table, of any state and any outcomes: a collapse first at one side multiplies that side's marginal by the other side's conditional, and both orders return the table cell by cell (`every_joint_table_has_both_collapse_orders`). No record distinguishes the two orders, and a frame can always be found to put either first. The far setting moves no near count: the near frequencies are one half each, whatever is chosen far away (`the_far_setting_moves_no_near_count`). The twin samples 1,000,000 pairs in each order: both tables match the joint table within 5.07 × 10⁻⁴, under five standard errors, 2.50 × 10⁻³, and the near marginal is off one half by 4.76 × 10⁻⁴ (D2). For a random table of three near outcomes and four far outcomes, its near marginals from 0.2349 to 0.4200, both orders drawn 1,000,000 times each match the table within 1.06 × 10⁻³, under the same five standard errors (D3). Registering the pair at 1000 random angles, each cell built from the amplitudes of the state, the twin finds the table off (1 + ab cos(x − y))/4 by at most 3.33 × 10⁻¹⁶ and the correlation off cos(x − y) by at most 9.99 × 10⁻¹⁶, while the table of the opposite sign, the rival, is off by 0.49999 (D4). The correlation is not a signal sent from one side to the other. It is a property of the joint table, and it has no order because both orders return the same table.

## 6. Error Four: a Sorting Read as a Rewritten Past

Wheeler proposed that the choice of how to register a photon could be made after it had passed the slits [48]. The experiments were done: the delayed-choice quantum eraser of Kim and coauthors [35] and the delayed choice of Jacques and coauthors [32]. Their outcome is commonly told as a photon whose past changes to suit a later choice. The kernel shows what the counts do.

Let each path carry a marker, and let the marker be registered later along a pair of perpendicular directions at any angle θ. Each outcome of that later registration picks out a subset of the counts behind the screen. The count of a subset is the squared length of the amplitude √w₁x₁ + exp(iφ)√w₂x₂, where x₁ and x₂ are the projections of the two markers on the registered direction (`the_subset_count`). The two subsets sum to the count with no later choice at all, for every angle (`a_later_registration_sorts_and_moves_nothing`); for unit markers that sum is the count at the overlap of the markers (`the_total_is_the_unsorted_count`). The same holds when the markers and the later directions have complex components. Every unit direction perpendicular to a direction u = (u₀, u₁) is its partner (−ū₁, ū₀) turned by one complex number (`every_perpendicular_direction_is_a_turn_of_the_partner`), and summed over the two outcomes of a later registration along any such pair, the subset counts of markers m and n give w₁‖m‖² + w₂‖n‖² + 2√(w₁w₂) Re(exp(iφ)⟨m, n⟩), the count of Section 4 at the complex overlap of the markers, whatever pair is chosen (`a_later_registration_sorts_complex_markers_and_moves_nothing`). With perpendicular markers the total is flat at every phase (`an_orthogonal_record_leaves_a_flat_total`), and a later registration along the diagonals sorts it into two subsets that carry fringes of opposite sign (`the_erased_subsets_carry_opposite_fringes`), each of contrast 2√(w₁w₂) over the phase, whole at equal weights (`the_erased_subsets_have_the_contrast_of_the_weights`). The diagonals are not the only choice: registered later along the direction whose squared tangent is w₁/w₂, the first subset carries a whole fringe at any two weights neither of which is zero, its count falling to zero at the phase π and its contrast one (`a_later_registration_can_make_a_whole_fringe`); with one weight zero there is one path, and no fringe to sort. How deep a subset's fringe is depends on how the later registration sorts, and on nothing the past must change.

So nothing was rewritten. The fringe was never in the total, and it is not in the total after the later choice. It is in the subsets, and the subsets are made by sorting the earlier counts by the outcomes of the later registration. Over 2000 random records and later registrations at random angles, the twin finds the sorted sum equal to the count unsorted within 1.78 × 10⁻¹⁵ (E1). With perpendicular markers at equal weights the total is flat within 4.44 × 10⁻¹⁶, and the two diagonal subsets have visibility 1.00000 each, at the phase zero counting 1.00000 and 0.00000 (E2). At 200 unequal weights the contrast of each subset is 2√(w₁w₂) within 2.22 × 10⁻¹⁶, the least of them 0.44013, so no diagonal subset is whole there (E3). Registered instead at the angle whose squared tangent is w₁/w₂, at 200 random unequal weights, the first subset's contrast is never below 1.0000000000, and the total stays flat within 6.66 × 10⁻¹⁶ (E4). With complex markers registered later along complex directions, the partner built from a second random direction, over 2000 random records the sorted sum equals the count unsorted within 7.55 × 10⁻¹⁵, while a second direction not perpendicular to the first, the rival, is off by 1.83978 (E5). The present sorts the records of the past. It does not reach back and change them, and if it did the total would move, which is the second falsifier of Section 11.

## 7. Error Five: a Law That Leaves Out Its Record

The law of quantum mechanics is reversible and linear. A measurement is not: it ends in one outcome. Von Neumann kept both by giving the theory two processes [47], and the measurement problem is the gap between them. The kernel proves why the gap cannot be closed from inside the law.

Let a reversible law carry the first path to its record f₀ and the second to its record f₁, two records that tell the paths apart. Then it carries the sum of the paths to f₀ + f₁, and to no multiple of either record alone (`the_law_yields_no_single_outcome`). The law writes both records at once. It yields no single outcome, and no reversible, linear law can, because linearity carries a sum to a sum. The twin builds such a law as a matrix on four states, checks that it is reversible, the largest entry of UᵀU − 1 being 0, and applies it to the sum of the paths: the result has squared overlap 0.50000 with each record and 1 with neither (F1).

Decoherence does not close the gap either. When the records are perpendicular the count is flat and the two outcomes remain, each with its own frequency (`the_decohered_record_keeps_both_outcomes`); the twin finds them at 0.50000 and 0.50000 (F2). Decoherence explains why the fringe goes, by copying the record into the surroundings [50]. It does not say which outcome is registered [1]. The outcome is supplied by the registration. The law leaves the registration out, and the projection was the place where the theory put it back by hand.

## 8. The Count and the Field

If the quantum is a count of registrations, one quantum registers once. One quantum divided between two detectors fires one or the other and never both (`one_quantum_registers_once`). A classical wave cannot do this. Let its intensity vary from run to run over finitely many values with any frequencies, and let a beam splitter divide it in the ratio t : 1 − t. Then the mean square of the intensity is at least the square of its mean (`the_mean_square_bounds_the_square_mean`), and so the two detectors fire together at least as often as they would if they fired independently (`a_classical_wave_fires_both_detectors`). No limit is needed to pass to every classical wave: for every distribution of intensity with a finite mean square, discrete or continuous, bounded or not, the integral of the squared departure from the mean is not negative, so the same bound holds (`every_distribution_has_mean_square_at_least_square_mean`), and every such wave fires both detectors at least as often as chance (`every_classical_wave_fires_both_detectors`). Grangier, Roger and Aspect sent single photons to a beam splitter and found the joint rate below the product of the single rates [20], which no classical wave allows; the dip of Hong, Ou and Mandel shows the same for two photons [27]. The twin finds that one quantum fires both detectors with probability 0 and two quanta, the rival, with 0.50000, and that over 1000 classical waves of random intensity the least ratio of the joint rate to the product is 1.000004 (G1). For thermal light, whose intensity has no bound, the twin integrates the distribution and finds the ratio 2.000000000, twice what chance gives, with one quantum, the rival, at 0 (G2). The field is no classical wave, and the quantum is no chunk of a field. It is a count.

The field itself has not been built as a mathematical object. No interacting quantum field in four dimensions has been constructed to the axioms, as the statement of the open problem of its existence records [33], Haag proved that the picture in which its calculations are done cannot exist for interacting fields [21], and Dyson argued that the series of quantum electrodynamics diverges [14]. The predictions come from that series and from constants fixed by measurement, and the bare constants of the series are registered by nothing; only their sums with the terms that cancel them are measured, as the record on the vacuum energy derives for its level from its own premises [29]. The theory predicts from geometry and counts, and it never needed a quantized field as a thing.

## 9. The Joint Table, and Gravity

Every table of local answers, a and a′ on the near side and b and b′ on the far side, each plus one or minus one, keeps the sum S = ab + ab′ + a′b − a′b′, the four products with the last sign reversed, within two in size (`every_local_table_stays_within_two`): the bound of Bell and of Clauser, Horne, Shimony and Holt [2, 9]. With the correlations of the joint table of the pair of Section 5, cos(x − y), in place of the products, S reaches 2√2 (`the_entangled_pair_reaches_two_root_two`), which exceeds two (`two_root_two_exceeds_two`), and no choice of settings takes it further (`no_setting_takes_the_pair_past_two_root_two`). The ceiling is geometry: four unit directions in the plane, their inner products in place of the products, keep S within the diagonal of a square of side two (`the_square_has_its_diagonal`), and the same diagonal bounds S for four unit vectors of a space of any dimension with a real inner product, a space of complex amplitudes carried as real pairs among them (`four_unit_vectors_stay_within_two_root_two`). So no state of any system, registered on each side along either of two registrations of two outcomes, complex directions included, takes S, formed from its four correlations, past 2√2 (`every_state_keeps_four_registrations_within_two_root_two`). That is the bound of Tsirelson [8], and the pair of Section 5 reaches it. The twin finds the largest local |S| 2.0, the pair at the stated settings 2.828427125, and the best of 1,000,000 random settings 2.827713053 (H1). Over 200,000 random states of two systems with complex amplitudes, each registered along four random complex directions, the largest S is 2.733998468, past the local two and within 2√2, and over 100,000 random quadruples of unit vectors in six dimensions it is 2.567652841 (H3). Loophole-free tests exceed two [24]. That Bell's bound is the whole reach of local tables, and that the joint table signals nothing, is proved in an earlier record [31]. The excess over two is not an influence. It is the geometry of the joint table.

Gravity is read here as unquantized, its geometry a reading with no conjugate partner. This is a premise carried from an earlier record, where it is derived from that record's own premises and the gravitational wave has no quanta [30]. No graviton has been registered, and Dyson argued that one may never be [13]. An unquantized gravity must still be sourced by something, and Page and Geilker showed that it is not sourced by the average of a superposition [43]. The kernel gives the reason in the terms of this paper: a gravity sourced by the average of a mass superposed at two places puts the source where no registration ever finds the mass (`the_average_source_is_where_no_registration_finds_the_mass`). The twin registers 100,000 times a mass superposed at −1 and +1: the average source sits at 0.00, and 0 of 100000 registrations fall within 0.5 of it, the nearest at 1.00 (H2). Gravity reads the registered matter, not the state. A gravity that reads only registered matter passes classical information between two masses, and two systems coupled only through classical information do not become entangled, so on this reading two masses coupled by gravity alone never entangle; the proposals to entangle them test exactly that [6, 38], and a theory of classical gravity coupled to quantum matter has been built with its own test [41].

## 10. Accepted Quantum Mechanics and This Paper

Table 2 sets the accepted reading of each part of the foundation beside what this paper proves. The predictions in the left column are not disputed. The readings are.

**Table 2 · The accepted reading and this paper, part by part**

| Part of the foundation | Accepted reading | This paper |
|---|---|---|
| The state | A wave, or a wave function, of the system | A direction in a space of registrations, telling what each will count; the pair is not two waves, and the overall phase is read by none |
| Probability | Born's rule, a postulate | The squared cosine of an angle; normalization is Pythagoras; forced by Gleason's theorem in three or more dimensions |
| Uncertainty | The disturbance of measurement | The unit ball of states; a property of the preparation |
| Wave and particle | Two natures, shown in exclusive experiments | One circle, D² + V² = 1, every point between reached |
| Which-path information | Destroys interference by disturbing the particle | A record, even one made by a reversible turn, takes the fringe; heat enters at erasure |
| Collapse | A physical event at an instant, everywhere | No order is registered; frames order the two sides either way; both orders give one table |
| Delayed choice | The present can change the past | The later registration sorts; the total does not move |
| Measurement | A second process beside the law | The law writes both records and yields no outcome; the registration supplies it |
| Decoherence | The solution of the measurement problem | Removes the fringe; chooses no outcome |
| The quantum | A packet of a quantized field | A count of registrations; one quantum registers once; no classical wave does |
| The field | A quantized operator field | Never constructed in four dimensions with interaction; predictions come from a series and measured constants |
| Entanglement | Nonlocal influence | A joint table of registrations: 2√2 is the diagonal of the square; no signal |
| Gravity | To be quantized | Unquantized, reading the registered matter, not the average of the state |

## 11. Falsifiers

Two observations would break the physical theorem of this paper, and with it the calculus the paper keeps whole. What they test is the theorem about records. The readings the paper replaces are separated from it by theorem and not by a further experiment, since the predictions are shared, with two exceptions. A reading under which a later choice changes the past needs the total of F2 to move. And the unquantized gravity carried in Section 9 predicts that two masses coupled by gravity alone never entangle, which the proposals named there test; that premise belongs to the earlier record that carries it, and a gravitational entanglement would break that record and not the theorem of this paper.

F1 · A fringe deeper than its record allows. Let an interferometer carry a which-path marker whose overlap c is measured on the marker itself, with path weights w₁ and w₂. If the visibility behind the screen exceeds 2√(w₁w₂)|c| beyond experimental error, so that D² + V² > 1, the theorem that the fringe lives in the record is false. This fires on `duality_is_one_circle` and `the_fringe_depth_is_the_overlap`.

F2 · A total that moves with a later choice. In a delayed-choice eraser, if the count at the first detector, summed over every outcome of the later registration, changes with the direction chosen later for the marker, beyond experimental error, then a later choice has reached into the past and the theorem that it only sorts is false. This fires on `a_later_registration_sorts_and_moves_nothing` and, for markers and later directions with complex components, on `a_later_registration_sorts_complex_markers_and_moves_nothing`.

## 12. What Stands

**Table 3 · What is proved, what is read, and what is cited**

| Kind | Items |
|---|---|
| Proved in Appendix A | Every theorem named in Sections 2 to 9; the capstone `quantum_mechanics_subsumed` depends on the three standard axioms of Lean |
| Run in Appendix B | Twenty-eight checks pass and none fails; every figure quoted in Sections 2 to 9 is printed in Appendix C |
| Read, not proved | Born's rule as the squared projection; a which-path record as a unit vector of a marker; one quantum as one registration; a classical wave as a random intensity divided by the beam splitter |
| Carried from earlier records | Gravity unquantized, its wave without quanta [30]; Bell's bound as the whole reach of local tables, and no signal [31]; only the sum of a bare constant and its counterterm measured [29] |
| Cited, not proved here | Gleason's theorem; Haag's theorem; the divergence of the series of quantum electrodynamics; the experiments of Sections 4, 6, 8 and 9 |

## Disclosure

The gates, the logic, the screen and the criteria of this work are hand coded by the author, and the final conclusion is the author's. The Lean file is written by a language model under the author's direct supervision. Appendix A compiles on Lean 4.19.0 with Mathlib v4.19.0 and on Lean 4.33.1 with Mathlib 0df444a3 [39, 40], with no error and no warning on either; every #print axioms line, the capstone `quantum_mechanics_subsumed` included, depends on no axiom beyond Lean's three standard ones. The twin of Appendix B compiles with gfortran, standard 2018, all warnings on, with none printed. The measured values of Sections 1 to 9 are taken from the papers cited.

## References

1. Adler, S. L. (2003). Why decoherence has not solved the measurement problem: a response to P. W. Anderson. *Studies in History and Philosophy of Modern Physics* 34, 135–142.
2. Bell, J. S. (1964). On the Einstein Podolsky Rosen paradox. *Physics Physique Fizika* 1, 195–200.
3. Bennett, C. H. (1982). The thermodynamics of computation, a review. *International Journal of Theoretical Physics* 21, 905–940.
4. Bohr, N. (1928). The quantum postulate and the recent development of atomic theory. *Nature* 121, 580–590.
5. Born, M. (1926). Zur Quantenmechanik der Stoßvorgänge. *Zeitschrift für Physik* 37, 863–867.
6. Bose, S., Mazumdar, A., Morley, G. W., Ulbricht, H., Toroš, M., Paternostro, M., Geraci, A. A., Barker, P. F., Kim, M. S. and Milburn, G. (2017). Spin entanglement witness for quantum gravity. *Physical Review Letters* 119, 240401.
7. de Broglie, L. (1925). Recherches sur la théorie des quanta. *Annales de Physique* 10 (3), 22–128.
8. Cirel'son, B. S. (1980). Quantum generalizations of Bell's inequality. *Letters in Mathematical Physics* 4, 93–100.
9. Clauser, J. F., Horne, M. A., Shimony, A. and Holt, R. A. (1969). Proposed experiment to test local hidden-variable theories. *Physical Review Letters* 23, 880–884.
10. d'Errico, F., Backwell, L., Villa, P., Degano, I., Lucejko, J. J., Bamford, M. K., Higham, T. F. G., Colombini, M. P. and Beaumont, P. B. (2012). Early evidence of San material culture represented by organic artifacts from Border Cave, South Africa. *Proceedings of the National Academy of Sciences* 109, 13214–13219.
11. d'Errico, F., Doyon, L., Colagé, I., Queffelec, A., Le Vraux, E., Giacobini, G., Vandermeersch, B. and Maureille, B. (2018). From number sense to number symbols: an archaeological perspective. *Philosophical Transactions of the Royal Society B* 373, 20160518.
12. Descartes, R. (1637). La Géométrie. Appendix to *Discours de la méthode*. Leiden: Jan Maire.
13. Dyson, F. (2013). Is a graviton detectable? *International Journal of Modern Physics A* 28, 1330041.
14. Dyson, F. J. (1952). Divergence of perturbation theory in quantum electrodynamics. *Physical Review* 85, 631–632.
15. Dürr, S., Nonn, T. and Rempe, G. (1998). Origin of quantum-mechanical complementarity probed by a "which-way" experiment in an atom interferometer. *Nature* 395, 33–37.
16. Englert, B.-G. (1996). Fringe visibility and which-way information: an inequality. *Physical Review Letters* 77, 2154–2157.
17. Erhart, J., Sponar, S., Sulyok, G., Badurek, G., Ozawa, M. and Hasegawa, Y. (2012). Experimental demonstration of a universally valid error-disturbance uncertainty relation in spin measurements. *Nature Physics* 8, 185–189.
18. Fan, X., Myers, T. G., Sukra, B. A. D. and Gabrielse, G. (2023). Measurement of the electron magnetic moment. *Physical Review Letters* 130, 071801.
19. Gleason, A. M. (1957). Measures on the closed subspaces of a Hilbert space. *Journal of Mathematics and Mechanics* 6, 885–893.
20. Grangier, P., Roger, G. and Aspect, A. (1986). Experimental evidence for a photon anticorrelation effect on a beam splitter: a new light on single-photon interferences. *Europhysics Letters* 1, 173–179.
21. Haag, R. (1955). On quantum field theories. *Det Kongelige Danske Videnskabernes Selskab, Matematisk-fysiske Meddelelser* 29 (12), 1–37.
22. Heisenberg, W. (1927). Über den anschaulichen Inhalt der quantentheoretischen Kinematik und Mechanik. *Zeitschrift für Physik* 43, 172–198.
23. Helstrom, C. W. (1976). *Quantum Detection and Estimation Theory*. New York: Academic Press.
24. Hensen, B. et al. (2015). Loophole-free Bell inequality violation using electron spins separated by 1.3 kilometres. *Nature* 526, 682–686.
25. Henshilwood, C. S., d'Errico, F., van Niekerk, K. L., Dayet, L., Queffelec, A. and Pollarolo, L. (2018). An abstract drawing from the 73,000-year-old levels at Blombos Cave, South Africa. *Nature* 562, 115–118.
26. Hobson, A. (2013). There are no particles, there are only fields. *American Journal of Physics* 81, 211–223.
27. Hong, C. K., Ou, Z. Y. and Mandel, L. (1987). Measurement of subpicosecond time intervals between two photons by interference. *Physical Review Letters* 59, 2044–2046.
28. Husserl, E. (1939). Die Frage nach dem Ursprung der Geometrie als intentional-historisches Problem. *Revue internationale de philosophie* 1, 203–225.
29. Islam, M. F. (2026a). *Cosmological Constant Problem Dissolved as a New Mathematical Theorem*, edition 1.0.0, with its kernel SPHYS_Cosmological_Constant_CC.lean. <https://github.com/1000sapients/Trisduction/commit/a2ebf41>
30. Islam, M. F. (2026b). *Gravity and Quantum Gravity as a Machine-Checked Mathematical Theorem*, edition 1.0.0. <https://doi.org/10.5281/zenodo.24613521>
31. Islam, M. F. (2026c). *Quantum Correlation as a New Mathematical Theorem*, edition 2.0.0, with its kernels SPHYS_Correlation_Forced_CC.lean and SPHYS_Entanglement.lean. <https://github.com/1000sapients/Trisduction/commit/bedf57d>
32. Jacques, V., Wu, E., Grosshans, F., Treussart, F., Grangier, P., Aspect, A. and Roch, J.-F. (2007). Experimental realization of Wheeler's delayed-choice gedanken experiment. *Science* 315, 966–968.
33. Jaffe, A. and Witten, E. (2006). Quantum Yang-Mills theory. In J. Carlson, A. Jaffe and A. Wiles (eds.), *The Millennium Prize Problems*, 129–152. Providence: American Mathematical Society.
34. Joordens, J. C. A. et al. (2015). Homo erectus at Trinil on Java used shells for tool production and engraving. *Nature* 518, 228–231.
35. Kim, Y.-H., Yu, R., Kulik, S. P., Shih, Y. and Scully, M. O. (2000). Delayed "choice" quantum eraser. *Physical Review Letters* 84, 1–5.
36. Landauer, R. (1961). Irreversibility and heat generation in the computing process. *IBM Journal of Research and Development* 5, 183–191.
37. Lundeen, J. S., Sutherland, B., Patel, A., Stewart, C. and Bamber, C. (2011). Direct measurement of the quantum wavefunction. *Nature* 474, 188–191.
38. Marletto, C. and Vedral, V. (2017). Gravitationally induced entanglement between two massive particles is sufficient evidence of quantum effects in gravity. *Physical Review Letters* 119, 240402.
39. The mathlib Community (2020). The Lean mathematical library. *Proceedings of the 9th ACM SIGPLAN International Conference on Certified Programs and Proofs*, 367–381.
40. de Moura, L. and Ullrich, S. (2021). The Lean 4 theorem prover and programming language. *Automated Deduction, CADE 28*, LNCS 12699, 625–635.
41. Oppenheim, J. (2023). A postquantum theory of classical gravity? *Physical Review X* 13, 041040.
42. Ozawa, M. (2003). Universally valid reformulation of the Heisenberg uncertainty principle on noise and disturbance in measurement. *Physical Review A* 67, 042105.
43. Page, D. N. and Geilker, C. D. (1981). Indirect evidence for quantum gravity. *Physical Review Letters* 47, 979–982.
44. Pusey, M. F., Barrett, J. and Rudolph, T. (2012). On the reality of the quantum state. *Nature Physics* 8, 475–478.
45. Robertson, H. P. (1929). The uncertainty principle. *Physical Review* 34, 163–164.
46. Schrödinger, E. (1926). Quantisierung als Eigenwertproblem (Vierte Mitteilung). *Annalen der Physik* 81, 109–139.
47. von Neumann, J. (1932). *Mathematische Grundlagen der Quantenmechanik*. Berlin: Springer.
48. Wheeler, J. A. (1978). The "past" and the "delayed-choice" double-slit experiment. In A. R. Marlow (ed.), *Mathematical Foundations of Quantum Theory*, 9–48. New York: Academic Press.
49. Wootters, W. K. and Zurek, W. H. (1979). Complementarity in the double-slit experiment: quantum nonseparability and a quantitative statement of Bohr's principle. *Physical Review D* 19, 473–484.
50. Zurek, W. H. (2003). Decoherence, einselection, and the quantum origins of the classical. *Reviews of Modern Physics* 75, 715–775.

## Appendix A · SPHYS_Quantum_Mechanics_CC.lean

The kernel of this paper, printed whole. Lean 4 with Mathlib, no axiom declared, no sorry. It compiles with no error and no warning, and it prints the twenty-seven #print axioms lines at its end, each on no axiom beyond Lean's three standard ones. Every theorem named in Sections 1 to 12 is here under that name.

```lean
/-
SPHYS_Quantum_Mechanics_CC.lean · the kernel of "Quantum Mechanics Subsumed by Geometry at Theorem Grade. No Wave, No Duality, No Collapse"
  RATIONALE. Quantum mechanics is read here geometry first. The state is a direction, the law is a rotation, and a
    number enters only where a registration is made: the frequency of a registration is the squared length of a
    projection, and the quantum is the count. Each of five readings of the accepted foundation is located and replaced
    by a theorem: the state read as a wave in space, one circle read as two natures, a collapse given an order no
    record shows, a sorting read as a rewritten past, and a law that leaves out its record.
  DESIGN. Nine parts.
    Part I     (GEOM) geometry before number: no_registration_reads_the_phase,
               the_frequency_is_the_squared_cosine_of_the_angle, the_frequencies_of_one_registration_sum_to_one,
               the_spread_of_a_registration_is_set_by_its_frequencies,
               uncertainty_is_the_ball.
    Part II    (SPACE) error one, the state read as a wave in space: one_wave_per_site_has_no_twist,
               the_bell_pair_has_a_twist, the_pair_state_is_not_two_waves, waves_in_space_have_no_twist_anywhere,
               a_twist_anywhere_is_no_pair_of_waves, the_state_outgrows_space,
               the_state_never_fits_in_space.
    Part III   (CIRCLE) error two, one circle read as two natures: trace_norm_sq_of_opposite_eigenvalues,
               the_record_operator_has_opposite_eigenvalues, the_record_operator_has_two_real_eigenvalues,
               the_distinguishability_of_the_record, no_registration_of_the_marker_beats_the_trace_norm,
               the_record_operator_of_a_complex_marker, the_circle_holds_for_a_complex_overlap,
               a_complex_overlap_moves_the_fringe_and_keeps_its_depth, the_visibility_squared, duality_is_one_circle,
               predictability_and_fringe_within_the_circle, the_fringe_depth_is_the_overlap,
               the_visibility_is_the_contrast_of_the_count,
               a_relative_phase_moves_the_count, the_path_registration_does_not_read_the_relative_phase,
               a_turned_record_dims_the_fringe, turning_back_restores_the_fringe,
               every_depth_between_is_reached.
    Part IV    (ORDER) error three, a collapse given an order no record shows: spacelike_pairs_are_ordered_both_ways,
               the_pair_registered_gives_the_joint_table, the_joint_table_has_the_correlation_of_the_pair,
               both_collapse_orders_give_one_table, every_joint_table_has_both_collapse_orders,
               the_far_setting_moves_no_near_count.
    Part V     (SORT) error four, a sorting read as a rewritten past: the_subset_count,
               a_later_registration_sorts_and_moves_nothing, the_total_is_the_unsorted_count,
               the_erased_subsets_carry_opposite_fringes, the_erased_subsets_have_the_contrast_of_the_weights,
               a_later_registration_can_make_a_whole_fringe,
               an_orthogonal_record_leaves_a_flat_total, every_perpendicular_direction_is_a_turn_of_the_partner,
               a_later_registration_sorts_complex_markers_and_moves_nothing.
    Part VI    (LAW) error five, a law that leaves out its record: the_law_yields_no_single_outcome,
               the_decohered_record_keeps_both_outcomes.
    Part VII   (COUNT) the quantum is a count: one_quantum_registers_once, the_mean_square_bounds_the_square_mean,
               a_classical_wave_fires_both_detectors, every_distribution_has_mean_square_at_least_square_mean,
               every_classical_wave_fires_both_detectors.
    Part VIII  (BOUND) the joint table and gravity: every_local_table_stays_within_two,
               the_entangled_pair_reaches_two_root_two, two_root_two_exceeds_two, two_squares_within_eight, le_two_root_two,
               the_square_has_its_diagonal,
               no_setting_takes_the_pair_past_two_root_two, four_unit_vectors_stay_within_two_root_two,
               every_state_keeps_four_registrations_within_two_root_two,
               the_average_source_is_where_no_registration_finds_the_mass.
    Part IX    (QM) the capstone quantum_mechanics_subsumed.
  CHECKED. This file compiles on Lean 4.19.0 with Mathlib v4.19.0 and on Lean 4.33.1 with Mathlib 0df444a3, with no
    error and no warning on either, and no #print axioms line
    depends on an axiom beyond [propext, Classical.choice, Quot.sound]; a_twist_anywhere_is_no_pair_of_waves, a
    statement of ring algebra alone, uses only propext and Quot.sound on 4.19.0, and propext alone on 4.33.1.
  STANDING. Read, not proved, each at its grade in the record: that the frequency of a registration is the squared
    length of the projection of the state on the registered direction (Born's rule, forced by Gleason's theorem in
    three or more dimensions); that a which-path record is a unit vector of a marker carried by each path; that the
    count of one quantum is one registration; that a classical wave is a random intensity split by the beam splitter
    in the ratio of its transmission; that the law of gravity is unquantized, its geometry a reading with no partner,
    a premise carried from an earlier record where it is derived from that record's own premises. The correlation of
    the entangled pair is not read: Part IV derives it from the pair of Part II and the frequency of a registration.
  NON-NEGOTIABLE. No axiom declared, no sorry, no native_decide. Complex amplitudes are carried as real pairs, or as
    elements of an arbitrary commutative ring in the two twist theorems, or as vectors of an arbitrary real inner
    product space in the two theorems on four registrations, so no statement depends on the Complex API. Definitions close by simp only, never by unfold.
  RISKS. Toolchains change their tactics. No closing step here runs field_simp before linear_combination, the
    pattern that breaks across toolchains; the one field_simp closes a cancellation on its own; each linear_combination states its coefficients against ring alone, and
    each division is cleared by div_self or a named lemma. Trigonometric.Basic is imported by name, since on 4.33.1
    Trigonometric.Deriv no longer brings π and cos_pi with it. The integrals of Part VII use only integral_nonneg,
    integral_add, integral_sub, integral_const_mul and integral_const, whose statements agree on both toolchains.
-/
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.MeasureTheory.Integral.Bochner.Basic
import Mathlib.Analysis.InnerProductSpace.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity

open Real

namespace QM

/-! ## Part I · GEOM · geometry before number -/
/-- The frequency a registration reads from a complex amplitude `a + i b`: its squared length. -/
def freq (a b : ℝ) : ℝ := a ^ 2 + b ^ 2

/-- The real part of the amplitude of registering the direction `u` on the state `z`, two components, each complex
number carried as a real pair: `conj u₀ z₀ + conj u₁ z₁`. -/
def regRe (ur0 ui0 ur1 ui1 zr0 zi0 zr1 zi1 : ℝ) : ℝ := ur0 * zr0 + ui0 * zi0 + ur1 * zr1 + ui1 * zi1

/-- The imaginary part of the same amplitude. -/
def regIm (ur0 ui0 ur1 ui1 zr0 zi0 zr1 zi1 : ℝ) : ℝ := ur0 * zi0 - ui0 * zr0 + ur1 * zi1 - ui1 * zr1

theorem regRe_turned (θ ur0 ui0 ur1 ui1 zr0 zi0 zr1 zi1 : ℝ) :
    regRe ur0 ui0 ur1 ui1 (zr0 * cos θ - zi0 * sin θ) (zr0 * sin θ + zi0 * cos θ)
      (zr1 * cos θ - zi1 * sin θ) (zr1 * sin θ + zi1 * cos θ)
      = cos θ * regRe ur0 ui0 ur1 ui1 zr0 zi0 zr1 zi1 - sin θ * regIm ur0 ui0 ur1 ui1 zr0 zi0 zr1 zi1 := by
  simp only [regRe, regIm]; ring

theorem regIm_turned (θ ur0 ui0 ur1 ui1 zr0 zi0 zr1 zi1 : ℝ) :
    regIm ur0 ui0 ur1 ui1 (zr0 * cos θ - zi0 * sin θ) (zr0 * sin θ + zi0 * cos θ)
      (zr1 * cos θ - zi1 * sin θ) (zr1 * sin θ + zi1 * cos θ)
      = sin θ * regRe ur0 ui0 ur1 ui1 zr0 zi0 zr1 zi1 + cos θ * regIm ur0 ui0 ur1 ui1 zr0 zi0 zr1 zi1 := by
  simp only [regRe, regIm]; ring

/-- The overall phase is a turn of every amplitude by one angle. No registration, in any direction, reads it. -/
theorem no_registration_reads_the_phase (θ ur0 ui0 ur1 ui1 zr0 zi0 zr1 zi1 : ℝ) :
    freq (regRe ur0 ui0 ur1 ui1 (zr0 * cos θ - zi0 * sin θ) (zr0 * sin θ + zi0 * cos θ)
            (zr1 * cos θ - zi1 * sin θ) (zr1 * sin θ + zi1 * cos θ))
         (regIm ur0 ui0 ur1 ui1 (zr0 * cos θ - zi0 * sin θ) (zr0 * sin θ + zi0 * cos θ)
            (zr1 * cos θ - zi1 * sin θ) (zr1 * sin θ + zi1 * cos θ))
      = freq (regRe ur0 ui0 ur1 ui1 zr0 zi0 zr1 zi1) (regIm ur0 ui0 ur1 ui1 zr0 zi0 zr1 zi1) := by
  rw [regRe_turned, regIm_turned]
  simp only [freq]
  linear_combination (regRe ur0 ui0 ur1 ui1 zr0 zi0 zr1 zi1 ^ 2 + regIm ur0 ui0 ur1 ui1 zr0 zi0 zr1 zi1 ^ 2)
    * sin_sq_add_cos_sq θ

/-- The frequency of registering the direction at angle `θ` on a state at angle `α` is the squared cosine of the angle
between them. Here the continuous enters the number, and only here. -/
theorem the_frequency_is_the_squared_cosine_of_the_angle (θ α : ℝ) :
    (cos θ * cos α + sin θ * sin α) ^ 2 = cos (θ - α) ^ 2 := by
  rw [cos_sub]

/-- A registration in the plane ends in one of two outcomes, along one of two perpendicular directions. The
frequencies of the two outcomes are the squared projections of a unit state on them, and they sum to one: Pythagoras,
not a rule laid on from outside. -/
theorem the_frequencies_of_one_registration_sum_to_one (x y θ : ℝ) (h : x ^ 2 + y ^ 2 = 1) :
    (cos θ * x + sin θ * y) ^ 2 + (-(sin θ) * x + cos θ * y) ^ 2 = 1 := by
  linear_combination (x ^ 2 + y ^ 2) * sin_sq_add_cos_sq θ + h

/-- A registration of two outcomes, scored `+1` and `-1` and made with frequencies `(1 + x)/2` and `(1 - x)/2`, has
mean `x` and spread `1 - x²`. The spread is set by the frequencies of the preparation; no disturbance enters it. -/
theorem the_spread_of_a_registration_is_set_by_its_frequencies (x : ℝ) :
    (1 + x) / 2 * (1 - x) ^ 2 + (1 - x) / 2 * (-1 - x) ^ 2 = 1 - x ^ 2 ∧
    (1 + x) / 2 * 1 + (1 - x) / 2 * (-1) = x := by
  constructor <;> ring

/-- The state of a two-outcome system is a point of the unit ball. The product of the spreads of two registrations
along perpendicular axes of the ball is at least the square of the third coordinate: the uncertainty relation is the
ball. -/
theorem uncertainty_is_the_ball (x y z : ℝ) (h : x ^ 2 + y ^ 2 + z ^ 2 ≤ 1) :
    y ^ 2 ≤ (1 - x ^ 2) * (1 - z ^ 2) := by
  nlinarith [mul_nonneg (sq_nonneg x) (sq_nonneg z)]

/-! ## Part II · SPACE · error one, the state read as a wave in space -/
/-- The twist of a two-site table of amplitudes `ψ₀₀, ψ₀₁, ψ₁₀, ψ₁₁`. -/
def twist (a b c d : ℝ) : ℝ := a * d - b * c

/-- One wave on each site, `ψᵢⱼ = aᵢ bⱼ`, has no twist. -/
theorem one_wave_per_site_has_no_twist (a₀ a₁ b₀ b₁ : ℝ) :
    twist (a₀ * b₀) (a₀ * b₁) (a₁ * b₀) (a₁ * b₁) = 0 := by
  simp only [twist]; ring

/-- The entangled pair, `ψ₀₀ = ψ₁₁ = r`, `ψ₀₁ = ψ₁₀ = 0`, has a twist. -/
theorem the_bell_pair_has_a_twist (r : ℝ) (hr : r ≠ 0) : twist r 0 0 r ≠ 0 := by
  simp only [twist]
  intro h
  apply hr
  nlinarith [sq_nonneg r]

/-- The state of the entangled pair is not one wave for each particle. -/
theorem the_pair_state_is_not_two_waves (r : ℝ) (hr : r ≠ 0) :
    ¬ ∃ a₀ a₁ b₀ b₁ : ℝ, a₀ * b₀ = r ∧ a₀ * b₁ = 0 ∧ a₁ * b₀ = 0 ∧ a₁ * b₁ = r := by
  rintro ⟨a₀, a₁, b₀, b₁, h₁, h₂, h₃, h₄⟩
  have h := one_wave_per_site_has_no_twist a₀ a₁ b₀ b₁
  rw [h₁, h₂, h₃, h₄] at h
  exact the_bell_pair_has_a_twist r hr h

/-- Space of any kind, discrete or continuous, and amplitudes in any commutative ring, the real or the complex numbers
alike: one wave on each coordinate gives the state `f x * g y`, which has no twist at any four points. The twist is
written out, `ψ x₀ y₀ * ψ x₁ y₁ - ψ x₀ y₁ * ψ x₁ y₀`, so that it reads in every ring. -/
theorem waves_in_space_have_no_twist_anywhere {R α β : Type*} [CommRing R] (f : α → R) (g : β → R)
    (x₀ x₁ : α) (y₀ y₁ : β) :
    f x₀ * g y₀ * (f x₁ * g y₁) - f x₀ * g y₁ * (f x₁ * g y₀) = 0 := by
  ring

/-- A state with a twist at any four points, however fine the space and whatever the ring of its amplitudes, is not a
pair of waves in space. -/
theorem a_twist_anywhere_is_no_pair_of_waves {R α β : Type*} [CommRing R] (ψ : α → β → R) (x₀ x₁ : α) (y₀ y₁ : β)
    (h : ψ x₀ y₀ * ψ x₁ y₁ - ψ x₀ y₁ * ψ x₁ y₀ ≠ 0) :
    ¬ ∃ (f : α → R) (g : β → R), ∀ x y, ψ x y = f x * g y := by
  rintro ⟨f, g, hfg⟩
  apply h
  rw [hfg x₀ y₀, hfg x₀ y₁, hfg x₁ y₀, hfg x₁ y₁]
  exact waves_in_space_have_no_twist_anywhere f g x₀ x₁ y₀ y₁

/-- `n` particles on `d` sites: one wave each needs `n d` numbers; the state needs `d ^ n`. From three particles on,
the state outgrows every assignment of one wave per particle. -/
theorem the_state_outgrows_space (d k : ℕ) (hd : 2 ≤ d) : (k + 3) * d < d ^ (k + 3) := by
  induction k with
  | zero =>
    have e : d ^ (0 + 3) = d * d * d := by ring
    rw [e]
    nlinarith
  | succ k ih =>
    have e : d ^ (k + 1 + 3) = d ^ (k + 3) * d := by ring
    rw [e]
    have h1 : d ≤ (k + 3) * d := by nlinarith
    have h2 : 2 * d ^ (k + 3) ≤ d ^ (k + 3) * d := by nlinarith
    nlinarith

/-- The same statement as a sentence about space: no assignment of one wave per particle has room for the state. -/
theorem the_state_never_fits_in_space (d n : ℕ) (hd : 2 ≤ d) (hn : 3 ≤ n) : n * d < d ^ n := by
  obtain ⟨k, rfl⟩ : ∃ k, n = k + 3 := ⟨n - 3, by omega⟩
  exact the_state_outgrows_space d k hd

/-! ## Part III · CIRCLE · error two, one circle read as two natures -/
/-- Two eigenvalues of opposite sign: the squared sum of their sizes is the squared trace less four times the
determinant. -/
theorem trace_norm_sq_of_opposite_eigenvalues (l₁ l₂ : ℝ) (h : l₁ * l₂ ≤ 0) :
    (|l₁| + |l₂|) ^ 2 = (l₁ + l₂) ^ 2 - 4 * (l₁ * l₂) := by
  have key : |l₁| * |l₂| = -(l₁ * l₂) := by rw [← abs_mul, abs_of_nonpos h]
  linear_combination sq_abs l₁ + sq_abs l₂ + 2 * key

/-- The record operator `w₁ P₁ − w₂ P₂` of the unit markers `(1, 0)` and `(c, s)` has entries
`w₁ − w₂ c²`, `−w₂ c s` and `−w₂ s²`: its trace is `w₁ − w₂` and its determinant `−w₁ w₂ s²`, never positive. -/
theorem the_record_operator_has_opposite_eigenvalues (w₁ w₂ c s : ℝ) (h₁ : 0 ≤ w₁) (h₂ : 0 ≤ w₂)
    (hcs : c ^ 2 + s ^ 2 = 1) :
    (w₁ - w₂ * c ^ 2) + (-(w₂ * s ^ 2)) = w₁ - w₂ ∧
    (w₁ - w₂ * c ^ 2) * (-(w₂ * s ^ 2)) - (-(w₂ * c * s)) ^ 2 = -(w₁ * w₂ * s ^ 2) ∧
    -(w₁ * w₂ * s ^ 2) ≤ 0 := by
  refine ⟨by linear_combination (-w₂) * hcs, by ring, ?_⟩
  have := mul_nonneg (mul_nonneg h₁ h₂) (sq_nonneg s)
  linarith

/-- A real symmetric operator of trace `t` and determinant `δ ≤ 0` has two real eigenvalues. -/
theorem the_record_operator_has_two_real_eigenvalues (t δ : ℝ) (hδ : δ ≤ 0) :
    ∃ l₁ l₂ : ℝ, l₁ + l₂ = t ∧ l₁ * l₂ = δ := by
  have hpos : 0 ≤ t ^ 2 - 4 * δ := by nlinarith [sq_nonneg t]
  refine ⟨(t + Real.sqrt (t ^ 2 - 4 * δ)) / 2, (t - Real.sqrt (t ^ 2 - 4 * δ)) / 2, by ring, ?_⟩
  have hs := Real.sq_sqrt hpos
  linear_combination (-1 / 4 : ℝ) * hs

/-- The distinguishability of the record, the trace norm of `w₁ P₁ − w₂ P₂`, squared: `(w₁ − w₂)² + 4 w₁ w₂ s²`. -/
theorem the_distinguishability_of_the_record (w₁ w₂ s l₁ l₂ : ℝ) (h₁ : 0 ≤ w₁) (h₂ : 0 ≤ w₂)
    (hsum : l₁ + l₂ = w₁ - w₂) (hprod : l₁ * l₂ = -(w₁ * w₂ * s ^ 2)) :
    (|l₁| + |l₂|) ^ 2 = (w₁ - w₂) ^ 2 + 4 * w₁ * w₂ * s ^ 2 := by
  have hneg : l₁ * l₂ ≤ 0 := by
    rw [hprod]; have := mul_nonneg (mul_nonneg h₁ h₂) (sq_nonneg s); linarith
  rw [trace_norm_sq_of_opposite_eigenvalues l₁ l₂ hneg, hsum, hprod]
  ring

/-- No registration of the marker guesses the path with a margin larger than the trace norm. For the symmetric
operator with entries `a, b, d` and a registration along the unit direction `(c, s)`, the margin of guessing is
`2 (a c² + 2 b c s + d s²) − (a + d)`, and its square never exceeds the squared trace less four times the determinant,
which is the squared trace norm when the eigenvalues have opposite signs. -/
theorem no_registration_of_the_marker_beats_the_trace_norm (a b d c s : ℝ) (hcs : c ^ 2 + s ^ 2 = 1) :
    (2 * (a * c ^ 2 + 2 * b * c * s + d * s ^ 2) - (a + d)) ^ 2 ≤ (a + d) ^ 2 - 4 * (a * d - b ^ 2) := by
  have e : 2 * (a * c ^ 2 + 2 * b * c * s + d * s ^ 2) - (a + d)
      = (a - d) * (c ^ 2 - s ^ 2) + 2 * b * (2 * c * s) := by
    linear_combination (a + d) * hcs
  have hu : (c ^ 2 - s ^ 2) ^ 2 + (2 * c * s) ^ 2 = 1 := by
    linear_combination (c ^ 2 + s ^ 2 + 1) * hcs
  have lag : ((a - d) * (c ^ 2 - s ^ 2) + 2 * b * (2 * c * s)) ^ 2
      + ((a - d) * (2 * c * s) - 2 * b * (c ^ 2 - s ^ 2)) ^ 2
      = ((a - d) ^ 2 + 4 * b ^ 2) * ((c ^ 2 - s ^ 2) ^ 2 + (2 * c * s) ^ 2) := by ring
  rw [e]
  rw [hu, mul_one] at lag
  nlinarith [sq_nonneg ((a - d) * (2 * c * s) - 2 * b * (c ^ 2 - s ^ 2))]

/-- A marker whose overlap carries a phase, `c = cᵣ + i cᵢ`, with second component `s`: the record operator has
diagonal entries `w₁ − w₂ |c|²` and `−w₂ s²` and an off-diagonal pair of squared size `w₂² |c|² s²`. Its trace and
determinant are those of the real case with `|c|²` in place of `c²`. -/
theorem the_record_operator_of_a_complex_marker (w₁ w₂ cr ci s : ℝ) (hcs : cr ^ 2 + ci ^ 2 + s ^ 2 = 1) :
    (w₁ - w₂ * (cr ^ 2 + ci ^ 2)) + (-(w₂ * s ^ 2)) = w₁ - w₂ ∧
    (w₁ - w₂ * (cr ^ 2 + ci ^ 2)) * (-(w₂ * s ^ 2)) - w₂ ^ 2 * (cr ^ 2 + ci ^ 2) * s ^ 2
      = -(w₁ * w₂ * s ^ 2) := by
  constructor
  · linear_combination (-w₂) * hcs
  · ring

/-- The circle holds for an overlap with a phase: distinguishability squared plus `4 w₁ w₂ |c|²`, the visibility
squared, is one. -/
theorem the_circle_holds_for_a_complex_overlap (w₁ w₂ cr ci s l₁ l₂ : ℝ) (h₁ : 0 ≤ w₁) (h₂ : 0 ≤ w₂)
    (hw : w₁ + w₂ = 1) (hcs : cr ^ 2 + ci ^ 2 + s ^ 2 = 1) (hsum : l₁ + l₂ = w₁ - w₂)
    (hprod : l₁ * l₂ = -(w₁ * w₂ * s ^ 2)) :
    (|l₁| + |l₂|) ^ 2 + 4 * w₁ * w₂ * (cr ^ 2 + ci ^ 2) = 1 := by
  rw [the_distinguishability_of_the_record w₁ w₂ s l₁ l₂ h₁ h₂ hsum hprod]
  have hw2 : (w₁ + w₂) ^ 2 = 1 := by rw [hw]; norm_num
  linear_combination (4 * w₁ * w₂) * hcs + hw2

/-- The phase of the overlap moves the fringe and keeps its depth: the cross term `cᵣ cos φ − cᵢ sin φ` never exceeds
the size of the overlap, `cᵣ² + cᵢ²` when squared. -/
theorem a_complex_overlap_moves_the_fringe_and_keeps_its_depth (cr ci φ : ℝ) :
    (cr * cos φ - ci * sin φ) ^ 2 ≤ cr ^ 2 + ci ^ 2 := by
  nlinarith [sq_nonneg (cr * sin φ + ci * cos φ), sin_sq_add_cos_sq φ]

/-- The fringe visibility of a two-path count with weights `w₁, w₂` and record overlap `c`. -/
noncomputable def visibility (w₁ w₂ c : ℝ) : ℝ := 2 * Real.sqrt (w₁ * w₂) * |c|

theorem the_visibility_squared (w₁ w₂ c : ℝ) (h₁ : 0 ≤ w₁) (h₂ : 0 ≤ w₂) :
    visibility w₁ w₂ c ^ 2 = 4 * w₁ * w₂ * c ^ 2 := by
  simp only [visibility]
  have hs := Real.sq_sqrt (mul_nonneg h₁ h₂)
  have ha := sq_abs c
  calc (2 * Real.sqrt (w₁ * w₂) * |c|) ^ 2 = 4 * (Real.sqrt (w₁ * w₂)) ^ 2 * |c| ^ 2 := by ring
    _ = 4 * w₁ * w₂ * c ^ 2 := by rw [hs, ha]; ring

/-- Duality is one circle. For a pure record, distinguishability squared plus visibility squared is one: wave and
particle are two ends of one curve, not two natures. -/
theorem duality_is_one_circle (w₁ w₂ c s l₁ l₂ : ℝ) (h₁ : 0 ≤ w₁) (h₂ : 0 ≤ w₂) (hw : w₁ + w₂ = 1)
    (hcs : c ^ 2 + s ^ 2 = 1) (hsum : l₁ + l₂ = w₁ - w₂) (hprod : l₁ * l₂ = -(w₁ * w₂ * s ^ 2)) :
    (|l₁| + |l₂|) ^ 2 + visibility w₁ w₂ c ^ 2 = 1 := by
  rw [the_distinguishability_of_the_record w₁ w₂ s l₁ l₂ h₁ h₂ hsum hprod,
    the_visibility_squared w₁ w₂ c h₁ h₂]
  have hw2 : (w₁ + w₂) ^ 2 = 1 := by rw [hw]; norm_num
  linear_combination (4 * w₁ * w₂) * hcs + hw2

/-- Knowing the path in advance and seeing the fringe share the same circle: predictability squared plus visibility
squared is at most one. -/
theorem predictability_and_fringe_within_the_circle (w₁ w₂ c : ℝ) (h₁ : 0 ≤ w₁) (h₂ : 0 ≤ w₂)
    (hw : w₁ + w₂ = 1) (hc : c ^ 2 ≤ 1) :
    (w₁ - w₂) ^ 2 + visibility w₁ w₂ c ^ 2 ≤ 1 := by
  rw [the_visibility_squared w₁ w₂ c h₁ h₂]
  have hw2 : (w₁ - w₂) ^ 2 + 4 * w₁ * w₂ = 1 := by
    have : (w₁ - w₂) ^ 2 + 4 * w₁ * w₂ = (w₁ + w₂) ^ 2 := by ring
    rw [this, hw]; norm_num
  have := mul_nonneg (mul_nonneg h₁ h₂) (sub_nonneg.mpr hc)
  nlinarith

/-- The count behind the screen at relative phase `φ`, read as a rate: the registrations at a point of the screen per
particle sent, in units of their mean over the phase, which is `w₁ + w₂`. -/
noncomputable def count (w₁ w₂ c φ : ℝ) : ℝ := w₁ + w₂ + 2 * Real.sqrt (w₁ * w₂) * c * cos φ

/-- The depth of the fringe is the overlap of the record: the count never strays from its mean by more than the
visibility, and it reaches that bound at the phases zero and `π`. -/
theorem the_fringe_depth_is_the_overlap (w₁ w₂ c φ : ℝ) :
    |count w₁ w₂ c φ - (w₁ + w₂)| ≤ visibility w₁ w₂ c ∧
    count w₁ w₂ c 0 - (w₁ + w₂) = 2 * Real.sqrt (w₁ * w₂) * c ∧
    count w₁ w₂ c π - (w₁ + w₂) = -(2 * Real.sqrt (w₁ * w₂) * c) := by
  refine ⟨?_, ?_, ?_⟩
  · simp only [count, visibility]
    have e : w₁ + w₂ + 2 * Real.sqrt (w₁ * w₂) * c * cos φ - (w₁ + w₂)
        = (2 * Real.sqrt (w₁ * w₂)) * (c * cos φ) := by ring
    rw [e, abs_mul, abs_mul c]
    have h0 : |2 * Real.sqrt (w₁ * w₂)| = 2 * Real.sqrt (w₁ * w₂) :=
      abs_of_nonneg (by positivity)
    rw [h0]
    have hc := abs_cos_le_one φ
    have hca := abs_nonneg c
    have hs : 0 ≤ 2 * Real.sqrt (w₁ * w₂) := by positivity
    nlinarith [mul_le_mul_of_nonneg_left hc hca]
  · simp only [count]; rw [cos_zero]; ring
  · simp only [count]; rw [cos_pi]; ring

/-- The visibility is the contrast of the count over the phase, `(max − min)/(max + min)`: for a count of mean one,
every count lies between `1 − V` and `1 + V`, both are reached (at the phases zero and `π`, in the order the sign of
`c` sets), and their contrast is `V = 2 √(w₁ w₂) |c|`. -/
theorem the_visibility_is_the_contrast_of_the_count (w₁ w₂ c : ℝ) (hw : w₁ + w₂ = 1) :
    (∀ φ, 1 - visibility w₁ w₂ c ≤ count w₁ w₂ c φ ∧ count w₁ w₂ c φ ≤ 1 + visibility w₁ w₂ c) ∧
    (∃ φ, count w₁ w₂ c φ = 1 + visibility w₁ w₂ c) ∧
    (∃ φ, count w₁ w₂ c φ = 1 - visibility w₁ w₂ c) ∧
    ((1 + visibility w₁ w₂ c) - (1 - visibility w₁ w₂ c)) /
      ((1 + visibility w₁ w₂ c) + (1 - visibility w₁ w₂ c)) = visibility w₁ w₂ c := by
  refine ⟨fun φ => ?_, ?_, ?_, by ring⟩
  · have h := (the_fringe_depth_is_the_overlap w₁ w₂ c φ).1
    rw [hw] at h
    have h' := abs_le.mp h
    constructor <;> linarith [h'.1, h'.2]
  · by_cases hc : 0 ≤ c
    · refine ⟨0, ?_⟩
      have h := (the_fringe_depth_is_the_overlap w₁ w₂ c 0).2.1
      simp only [visibility]; rw [abs_of_nonneg hc]; linarith
    · refine ⟨π, ?_⟩
      have h := (the_fringe_depth_is_the_overlap w₁ w₂ c 0).2.2
      simp only [visibility]; rw [abs_of_neg (not_le.mp hc)]; linarith
  · by_cases hc : 0 ≤ c
    · refine ⟨π, ?_⟩
      have h := (the_fringe_depth_is_the_overlap w₁ w₂ c 0).2.2
      simp only [visibility]; rw [abs_of_nonneg hc]; linarith
    · refine ⟨0, ?_⟩
      have h := (the_fringe_depth_is_the_overlap w₁ w₂ c 0).2.1
      simp only [visibility]; rw [abs_of_neg (not_le.mp hc)]; linarith

/-- The relative phase is read only by a count that mixes the paths: the same weights at phases zero and `π` give
counts that differ by twice the depth. -/
theorem a_relative_phase_moves_the_count (w₁ w₂ : ℝ) (h₁ : 0 < w₁) (h₂ : 0 < w₂) :
    count w₁ w₂ 1 0 - count w₁ w₂ 1 π = 4 * Real.sqrt (w₁ * w₂) ∧ 0 < 4 * Real.sqrt (w₁ * w₂) := by
  refine ⟨?_, by have := Real.sqrt_pos.mpr (mul_pos h₁ h₂); linarith⟩
  simp only [count]; rw [cos_zero, cos_pi]; ring

/-- Registered on the paths themselves, the second path is counted with frequency `w₂` at every relative phase: the
phase turns its amplitude and a turn changes no length. A path registration does not read the relative phase. -/
theorem the_path_registration_does_not_read_the_relative_phase (w₂ φ : ℝ) (h₂ : 0 ≤ w₂) :
    (Real.sqrt w₂ * cos φ) ^ 2 + (Real.sqrt w₂ * sin φ) ^ 2 = w₂ := by
  linear_combination (Real.sqrt w₂) ^ 2 * sin_sq_add_cos_sq φ + Real.sq_sqrt h₂

theorem sqrt_quarter : Real.sqrt (1 / 2 * (1 / 2)) = 1 / 2 := by
  rw [show (1 : ℝ) / 2 * (1 / 2) = (1 / 2) ^ 2 by ring]
  exact Real.sqrt_sq (by norm_num)

/-- A which-path record made by turning a marker through the angle `θ` dims the fringe to `|cos θ|`. A turn is
reversible and releases nothing: the record, not heat, takes the fringe. -/
theorem a_turned_record_dims_the_fringe (θ : ℝ) : visibility (1 / 2) (1 / 2) (cos θ) = |cos θ| := by
  simp only [visibility]; rw [sqrt_quarter]; ring

/-- Turning the marker back restores the whole fringe. -/
theorem turning_back_restores_the_fringe : visibility (1 / 2) (1 / 2) (cos 0) = 1 := by
  rw [a_turned_record_dims_the_fringe, cos_zero, abs_one]

/-- Every depth of fringe between none and all is reached by some record: there are not two natures but one
continuum. -/
theorem every_depth_between_is_reached (v : ℝ) (h0 : 0 ≤ v) (h1 : v ≤ 1) :
    ∃ c : ℝ, c ^ 2 ≤ 1 ∧ visibility (1 / 2) (1 / 2) c = v := by
  refine ⟨v, by nlinarith, ?_⟩
  simp only [visibility]; rw [sqrt_quarter, abs_of_nonneg h0]; ring

/-! ## Part IV · ORDER · error three, a collapse given an order no record shows -/
/-- The time of an event in the frame moving at speed `u`, light speed one. -/
noncomputable def boostTime (u t x : ℝ) : ℝ := (t - u * x) / Real.sqrt (1 - u ^ 2)

/-- Two registrations apart in space by more than light covers: one frame puts the first first, another frame puts it
second. -/
theorem spacelike_pairs_are_ordered_both_ways (t x : ℝ) (ht : 0 < t) (hx : t < x) :
    0 < boostTime 0 t x ∧ ∃ u : ℝ, 0 < u ∧ u < 1 ∧ boostTime u t x < 0 := by
  have hx0 : 0 < x := by linarith
  have hxne : x ≠ 0 := ne_of_gt hx0
  refine ⟨?_, (t + x) / (2 * x), ?_, ?_, ?_⟩
  · simp only [boostTime]
    rw [show (1 : ℝ) - 0 ^ 2 = 1 by norm_num, Real.sqrt_one]
    linarith
  · positivity
  · rw [div_lt_one (by positivity)]; linarith
  · have hux : (t + x) / (2 * x) * x = (t + x) / 2 := by
      calc (t + x) / (2 * x) * x = (t + x) / 2 * (x / x) := by ring
        _ = (t + x) / 2 := by rw [div_self hxne, mul_one]
    have hu1 : (t + x) / (2 * x) < 1 := by rw [div_lt_one (by positivity)]; linarith
    have hu0 : 0 < (t + x) / (2 * x) := by positivity
    have hden : 0 < Real.sqrt (1 - ((t + x) / (2 * x)) ^ 2) := by
      apply Real.sqrt_pos.mpr; nlinarith
    simp only [boostTime]
    apply div_neg_of_neg_of_pos _ hden
    rw [hux]; linarith

/-- The joint table of the entangled pair: the frequency of the outcomes `a, b ∈ {1, −1}` at settings `x, y`. -/
noncomputable def joint (a b x y : ℝ) : ℝ := (1 + a * b * cos (x - y)) / 4

/-- The correlation of the entangled pair at settings `x, y`. -/
noncomputable def corr (x y : ℝ) : ℝ := cos (x - y)

/-- The pair of Part II, `ψ₀₀ = ψ₁₁ = 1/√2`, registered on the near side along the direction at angle `α` (outcome
`+1`, and `−1` along its perpendicular) and on the far side at angle `β`: the amplitude of each pair of outcomes is
`(u₀ v₀ + u₁ v₁)/√2`, and its square is the joint table at the settings `2α, 2β`. The table is derived from the state
and the frequency of a registration; it is not read. -/
theorem the_pair_registered_gives_the_joint_table (α β : ℝ) :
    (cos α * cos β + sin α * sin β) ^ 2 / 2 = joint 1 1 (2 * α) (2 * β) ∧
    (cos α * -sin β + sin α * cos β) ^ 2 / 2 = joint 1 (-1) (2 * α) (2 * β) ∧
    (-sin α * cos β + cos α * sin β) ^ 2 / 2 = joint (-1) 1 (2 * α) (2 * β) ∧
    (-sin α * -sin β + cos α * cos β) ^ 2 / 2 = joint (-1) (-1) (2 * α) (2 * β) := by
  have hc : cos (2 * α - 2 * β) = 2 * (cos α * cos β + sin α * sin β) ^ 2 - 1 := by
    rw [show 2 * α - 2 * β = 2 * (α - β) by ring, cos_two_mul, cos_sub]
  have hα := sin_sq_add_cos_sq α
  have hβ := sin_sq_add_cos_sq β
  simp only [joint]
  rw [hc]
  refine ⟨by ring, ?_, ?_, by ring⟩
  · linear_combination ((sin β ^ 2 + cos β ^ 2) / 2) * hα + (1 / 2) * hβ
  · linear_combination ((sin β ^ 2 + cos β ^ 2) / 2) * hα + (1 / 2) * hβ

/-- The correlation of the joint table, the sum of `a b P(a, b)` over the four pairs of outcomes, is `corr x y`: at
equal settings the two outcomes always agree. -/
theorem the_joint_table_has_the_correlation_of_the_pair (x y : ℝ) :
    joint 1 1 x y - joint 1 (-1) x y - joint (-1) 1 x y + joint (-1) (-1) x y = corr x y := by
  simp only [joint, corr]; ring

/-- Collapse first at the near side, or first at the far side: both orders give one and the same joint table, so no
record shows which came first. -/
theorem both_collapse_orders_give_one_table (a b x y : ℝ) :
    1 / 2 * ((1 + a * b * cos (x - y)) / 2) = joint a b x y ∧
    1 / 2 * ((1 + b * a * cos (y - x)) / 2) = joint a b x y := by
  have e : cos (y - x) = cos (x - y) := by rw [← neg_sub, cos_neg]
  simp only [joint]
  constructor
  · ring
  · rw [e]; ring

/-- Any joint table, of any state and any outcomes: a collapse first at the near side multiplies the near marginal by
the far conditional, a collapse first at the far side the reverse, and both return the table cell by cell. -/
theorem every_joint_table_has_both_collapse_orders (p pa pb : ℝ) (ha : pa ≠ 0) (hb : pb ≠ 0) :
    pa * (p / pa) = p ∧ pb * (p / pb) = p := by
  constructor <;> field_simp

/-- The far setting moves no near count. -/
theorem the_far_setting_moves_no_near_count (a x y : ℝ) : joint a 1 x y + joint a (-1) x y = 1 / 2 := by
  simp only [joint]; ring

/-! ## Part V · SORT · error four, a sorting read as a rewritten past -/
/-- The count of the subset whose marker registers along a direction with projections `x₁, x₂` of the two markers, a rate
in the units of `count`. -/
noncomputable def subCount (w₁ w₂ x₁ x₂ φ : ℝ) : ℝ :=
  w₁ * x₁ ^ 2 + w₂ * x₂ ^ 2 + 2 * Real.sqrt (w₁ * w₂) * cos φ * x₁ * x₂

/-- The subset count is the squared length of the amplitude `√w₁ x₁ + e^{iφ} √w₂ x₂`. -/
theorem the_subset_count (w₁ w₂ x₁ x₂ φ : ℝ) (h₁ : 0 ≤ w₁) (h₂ : 0 ≤ w₂) :
    (Real.sqrt w₁ * x₁ + Real.sqrt w₂ * cos φ * x₂) ^ 2 + (Real.sqrt w₂ * sin φ * x₂) ^ 2
      = subCount w₁ w₂ x₁ x₂ φ := by
  simp only [subCount]
  rw [Real.sqrt_mul h₁]
  linear_combination x₁ ^ 2 * Real.sq_sqrt h₁ + x₂ ^ 2 * Real.sq_sqrt h₂
    + x₂ ^ 2 * (Real.sqrt w₂) ^ 2 * sin_sq_add_cos_sq φ

/-- A later registration on the markers, along any pair of perpendicular directions, sorts the counts into two
subsets whose sum is the count unsorted. Whatever is chosen later, the total does not move. -/
theorem a_later_registration_sorts_and_moves_nothing (w₁ w₂ φ θ p₁ q₁ p₂ q₂ : ℝ) :
    subCount w₁ w₂ (cos θ * p₁ + sin θ * q₁) (cos θ * p₂ + sin θ * q₂) φ
      + subCount w₁ w₂ (-(sin θ) * p₁ + cos θ * q₁) (-(sin θ) * p₂ + cos θ * q₂) φ
      = w₁ * (p₁ ^ 2 + q₁ ^ 2) + w₂ * (p₂ ^ 2 + q₂ ^ 2)
        + 2 * Real.sqrt (w₁ * w₂) * cos φ * (p₁ * p₂ + q₁ * q₂) := by
  simp only [subCount]
  linear_combination (w₁ * (p₁ ^ 2 + q₁ ^ 2) + w₂ * (p₂ ^ 2 + q₂ ^ 2)
    + 2 * Real.sqrt (w₁ * w₂) * cos φ * (p₁ * p₂ + q₁ * q₂)) * sin_sq_add_cos_sq θ

/-- For unit markers the sorted total is the count at the overlap of the markers, the count with no later choice. -/
theorem the_total_is_the_unsorted_count (w₁ w₂ φ θ p₁ q₁ p₂ q₂ : ℝ)
    (hm₁ : p₁ ^ 2 + q₁ ^ 2 = 1) (hm₂ : p₂ ^ 2 + q₂ ^ 2 = 1) :
    subCount w₁ w₂ (cos θ * p₁ + sin θ * q₁) (cos θ * p₂ + sin θ * q₂) φ
      + subCount w₁ w₂ (-(sin θ) * p₁ + cos θ * q₁) (-(sin θ) * p₂ + cos θ * q₂) φ
      = count w₁ w₂ (p₁ * p₂ + q₁ * q₂) φ := by
  rw [a_later_registration_sorts_and_moves_nothing]
  simp only [count]
  rw [hm₁, hm₂]
  ring

/-- The count of the subset whose marker registers along a complex direction: the projections of the two markers on
that direction, `x₁ = x₁r + i x₁i` and `x₂ = x₂r + i x₂i`, carried as real pairs, enter the amplitude
`√w₁ x₁ + e^{iφ} √w₂ x₂`, and the count is its squared size. With `x₁i = x₂i = 0` this is `subCount`. -/
noncomputable def subCountC (w₁ w₂ φ x₁r x₁i x₂r x₂i : ℝ) : ℝ :=
  freq (Real.sqrt w₁ * x₁r + Real.sqrt w₂ * (cos φ * x₂r - sin φ * x₂i))
    (Real.sqrt w₁ * x₁i + Real.sqrt w₂ * (sin φ * x₂r + cos φ * x₂i))

/-- Every unit direction `v` perpendicular to a unit direction `u = (u₀, u₁)` of two complex components is the partner
`(−ū₁, ū₀)` turned by one complex number `μ`: `v = μ (−ū₁, ū₀)`, with `μ = ⟨(−ū₁, ū₀), v⟩`. RATIONALE: this is what
lets the complex eraser be stated for every pair of perpendicular directions and not only for one chosen partner.
DESIGN: each of the four real components is a linear combination of the unit condition and the two real equations of
perpendicularity, with coefficients found by division and checked by ring. RISK: none beyond ring. -/
theorem every_perpendicular_direction_is_a_turn_of_the_partner (ur0 ui0 ur1 ui1 vr0 vi0 vr1 vi1 : ℝ)
    (hu : ur0 ^ 2 + ui0 ^ 2 + ur1 ^ 2 + ui1 ^ 2 = 1)
    (hor : regRe ur0 ui0 ur1 ui1 vr0 vi0 vr1 vi1 = 0) (hoi : regIm ur0 ui0 ur1 ui1 vr0 vi0 vr1 vi1 = 0) :
    ∃ μr μi : ℝ, vr0 = -(μr * ur1 + μi * ui1) ∧ vi0 = μr * ui1 - μi * ur1 ∧
      vr1 = μr * ur0 + μi * ui0 ∧ vi1 = μi * ur0 - μr * ui0 := by
  simp only [regRe, regIm] at hor hoi
  exact ⟨-ur1 * vr0 + ui1 * vi0 + ur0 * vr1 - ui0 * vi1, -ur1 * vi0 - ui1 * vr0 + ur0 * vi1 + ui0 * vr1,
    by linear_combination (-vr0) * hu + ur0 * hor - ui0 * hoi,
    by linear_combination (-vi0) * hu + ui0 * hor + ur0 * hoi,
    by linear_combination (-vr1) * hu + ur1 * hor - ui1 * hoi,
    by linear_combination (-vi1) * hu + ui1 * hor + ur1 * hoi⟩

/-- The eraser with complex markers and a complex later registration. Let the markers `m = (m₀, m₁)` and `n = (n₀, n₁)`
of the two paths have complex components, and let the later registration be along any pair of perpendicular unit
directions `u, v` of two complex components. The two subset counts sum to `w₁ ‖m‖² + w₂ ‖n‖² + 2 √(w₁ w₂) Re(e^{iφ}
⟨m, n⟩)`, the count with no later choice at the complex overlap `⟨m, n⟩`, whatever `u` and `v` are. RATIONALE: the
second falsifier ranges over every later direction, so the theorem it fires on must cover every later direction.
DESIGN: `v` is the partner of `u` turned by `μ` (`every_perpendicular_direction_is_a_turn_of_the_partner`), `|μ| = 1`
from the unit length of `v`, and the sum is then one ring identity: the counts along `u` and along the partner add to
`‖u‖²` times the squared size of the amplitude vector, the completeness of the pair. RISK: the ring identity is large;
it is stated once with the square roots as free variables `s₁, s₂` so that ring sees a polynomial. NON-NEGOTIABLE: no
complex number of the library; every component is a real. -/
theorem a_later_registration_sorts_complex_markers_and_moves_nothing
    (w₁ w₂ φ ur0 ui0 ur1 ui1 vr0 vi0 vr1 vi1 mr0 mi0 mr1 mi1 nr0 ni0 nr1 ni1 : ℝ)
    (h₁ : 0 ≤ w₁) (h₂ : 0 ≤ w₂)
    (hu : ur0 ^ 2 + ui0 ^ 2 + ur1 ^ 2 + ui1 ^ 2 = 1) (hv : vr0 ^ 2 + vi0 ^ 2 + vr1 ^ 2 + vi1 ^ 2 = 1)
    (hor : regRe ur0 ui0 ur1 ui1 vr0 vi0 vr1 vi1 = 0) (hoi : regIm ur0 ui0 ur1 ui1 vr0 vi0 vr1 vi1 = 0) :
    subCountC w₁ w₂ φ (regRe ur0 ui0 ur1 ui1 mr0 mi0 mr1 mi1) (regIm ur0 ui0 ur1 ui1 mr0 mi0 mr1 mi1)
        (regRe ur0 ui0 ur1 ui1 nr0 ni0 nr1 ni1) (regIm ur0 ui0 ur1 ui1 nr0 ni0 nr1 ni1)
      + subCountC w₁ w₂ φ (regRe vr0 vi0 vr1 vi1 mr0 mi0 mr1 mi1) (regIm vr0 vi0 vr1 vi1 mr0 mi0 mr1 mi1)
        (regRe vr0 vi0 vr1 vi1 nr0 ni0 nr1 ni1) (regIm vr0 vi0 vr1 vi1 nr0 ni0 nr1 ni1)
      = w₁ * (mr0 ^ 2 + mi0 ^ 2 + mr1 ^ 2 + mi1 ^ 2) + w₂ * (nr0 ^ 2 + ni0 ^ 2 + nr1 ^ 2 + ni1 ^ 2)
        + 2 * Real.sqrt (w₁ * w₂) * (cos φ * regRe mr0 mi0 mr1 mi1 nr0 ni0 nr1 ni1
          - sin φ * regIm mr0 mi0 mr1 mi1 nr0 ni0 nr1 ni1) := by
  obtain ⟨μr, μi, e0r, e0i, e1r, e1i⟩ :=
    every_perpendicular_direction_is_a_turn_of_the_partner ur0 ui0 ur1 ui1 vr0 vi0 vr1 vi1 hu hor hoi
  subst e0r e0i e1r e1i
  have hμ : μr ^ 2 + μi ^ 2 = 1 := by
    have h : (μr ^ 2 + μi ^ 2) * (ur0 ^ 2 + ui0 ^ 2 + ur1 ^ 2 + ui1 ^ 2) = 1 := by rw [← hv]; ring
    rw [hu, mul_one] at h; exact h
  have key : ∀ s₁ s₂ c s : ℝ,
      freq (s₁ * regRe ur0 ui0 ur1 ui1 mr0 mi0 mr1 mi1
          + s₂ * (c * regRe ur0 ui0 ur1 ui1 nr0 ni0 nr1 ni1 - s * regIm ur0 ui0 ur1 ui1 nr0 ni0 nr1 ni1))
        (s₁ * regIm ur0 ui0 ur1 ui1 mr0 mi0 mr1 mi1
          + s₂ * (s * regRe ur0 ui0 ur1 ui1 nr0 ni0 nr1 ni1 + c * regIm ur0 ui0 ur1 ui1 nr0 ni0 nr1 ni1))
      + freq (s₁ * regRe (-(μr * ur1 + μi * ui1)) (μr * ui1 - μi * ur1) (μr * ur0 + μi * ui0)
            (μi * ur0 - μr * ui0) mr0 mi0 mr1 mi1
          + s₂ * (c * regRe (-(μr * ur1 + μi * ui1)) (μr * ui1 - μi * ur1) (μr * ur0 + μi * ui0)
            (μi * ur0 - μr * ui0) nr0 ni0 nr1 ni1
            - s * regIm (-(μr * ur1 + μi * ui1)) (μr * ui1 - μi * ur1) (μr * ur0 + μi * ui0)
            (μi * ur0 - μr * ui0) nr0 ni0 nr1 ni1))
        (s₁ * regIm (-(μr * ur1 + μi * ui1)) (μr * ui1 - μi * ur1) (μr * ur0 + μi * ui0)
            (μi * ur0 - μr * ui0) mr0 mi0 mr1 mi1
          + s₂ * (s * regRe (-(μr * ur1 + μi * ui1)) (μr * ui1 - μi * ur1) (μr * ur0 + μi * ui0)
            (μi * ur0 - μr * ui0) nr0 ni0 nr1 ni1
            + c * regIm (-(μr * ur1 + μi * ui1)) (μr * ui1 - μi * ur1) (μr * ur0 + μi * ui0)
            (μi * ur0 - μr * ui0) nr0 ni0 nr1 ni1))
      = (ur0 ^ 2 + ui0 ^ 2 + ur1 ^ 2 + ui1 ^ 2) * (s₁ ^ 2 * (mr0 ^ 2 + mi0 ^ 2 + mr1 ^ 2 + mi1 ^ 2)
          + s₂ ^ 2 * (c ^ 2 + s ^ 2) * (nr0 ^ 2 + ni0 ^ 2 + nr1 ^ 2 + ni1 ^ 2)
          + 2 * s₁ * s₂ * (c * regRe mr0 mi0 mr1 mi1 nr0 ni0 nr1 ni1 - s * regIm mr0 mi0 mr1 mi1 nr0 ni0 nr1 ni1))
        + (μr ^ 2 + μi ^ 2 - 1) * freq (s₁ * regRe (-ur1) ui1 ur0 (-ui0) mr0 mi0 mr1 mi1
            + s₂ * (c * regRe (-ur1) ui1 ur0 (-ui0) nr0 ni0 nr1 ni1 - s * regIm (-ur1) ui1 ur0 (-ui0) nr0 ni0 nr1 ni1))
          (s₁ * regIm (-ur1) ui1 ur0 (-ui0) mr0 mi0 mr1 mi1
            + s₂ * (s * regRe (-ur1) ui1 ur0 (-ui0) nr0 ni0 nr1 ni1 + c * regIm (-ur1) ui1 ur0 (-ui0) nr0 ni0 nr1 ni1)) := by
    intro s₁ s₂ c s
    simp only [freq, regRe, regIm]; ring
  simp only [subCountC]
  rw [key, hu, hμ, sub_self, zero_mul, add_zero, one_mul, Real.sq_sqrt h₁, Real.sq_sqrt h₂, cos_sq_add_sin_sq,
    mul_one, Real.sqrt_mul h₁]
  ring

/-- Perpendicular markers, registered later along the diagonals: the two subsets carry fringes of opposite sign. -/
theorem the_erased_subsets_carry_opposite_fringes (w₁ w₂ φ s : ℝ) (hs : s ^ 2 = 1 / 2) :
    subCount w₁ w₂ s s φ = (w₁ + w₂) / 2 + Real.sqrt (w₁ * w₂) * cos φ ∧
    subCount w₁ w₂ (-s) s φ = (w₁ + w₂) / 2 - Real.sqrt (w₁ * w₂) * cos φ := by
  simp only [subCount]
  constructor
  · linear_combination (w₁ + w₂ + 2 * Real.sqrt (w₁ * w₂) * cos φ) * hs
  · linear_combination (w₁ + w₂ - 2 * Real.sqrt (w₁ * w₂) * cos φ) * hs

/-- The contrast of each erased subset over the phase is `2 √(w₁ w₂)`: every count of the subset lies between
`1/2 − √(w₁ w₂)` and `1/2 + √(w₁ w₂)`, both are reached, and the fringe is whole at equal weights. -/
theorem the_erased_subsets_have_the_contrast_of_the_weights (w₁ w₂ s : ℝ) (hs : s ^ 2 = 1 / 2)
    (hw : w₁ + w₂ = 1) :
    (∀ φ, 1 / 2 - Real.sqrt (w₁ * w₂) ≤ subCount w₁ w₂ s s φ ∧
      subCount w₁ w₂ s s φ ≤ 1 / 2 + Real.sqrt (w₁ * w₂) ∧
      1 / 2 - Real.sqrt (w₁ * w₂) ≤ subCount w₁ w₂ (-s) s φ ∧
      subCount w₁ w₂ (-s) s φ ≤ 1 / 2 + Real.sqrt (w₁ * w₂)) ∧
    subCount w₁ w₂ s s 0 = 1 / 2 + Real.sqrt (w₁ * w₂) ∧ subCount w₁ w₂ s s π = 1 / 2 - Real.sqrt (w₁ * w₂) ∧
    subCount w₁ w₂ (-s) s π = 1 / 2 + Real.sqrt (w₁ * w₂) ∧
    subCount w₁ w₂ (-s) s 0 = 1 / 2 - Real.sqrt (w₁ * w₂) ∧
    ((1 / 2 + Real.sqrt (w₁ * w₂)) - (1 / 2 - Real.sqrt (w₁ * w₂))) /
      ((1 / 2 + Real.sqrt (w₁ * w₂)) + (1 / 2 - Real.sqrt (w₁ * w₂))) = 2 * Real.sqrt (w₁ * w₂) := by
  have hq : 0 ≤ Real.sqrt (w₁ * w₂) := Real.sqrt_nonneg _
  refine ⟨fun φ => ?_, ?_, ?_, ?_, ?_, by ring⟩
  · obtain ⟨e₁, e₂⟩ := the_erased_subsets_carry_opposite_fringes w₁ w₂ φ s hs
    rw [e₁, e₂, hw]
    have k₁ := mul_le_mul_of_nonneg_left (neg_one_le_cos φ) hq
    have k₂ := mul_le_mul_of_nonneg_left (cos_le_one φ) hq
    refine ⟨?_, ?_, ?_, ?_⟩ <;> linarith
  · rw [(the_erased_subsets_carry_opposite_fringes w₁ w₂ 0 s hs).1, cos_zero, hw]; ring
  · rw [(the_erased_subsets_carry_opposite_fringes w₁ w₂ π s hs).1, cos_pi, hw]; ring
  · rw [(the_erased_subsets_carry_opposite_fringes w₁ w₂ π s hs).2, cos_pi, hw]; ring
  · rw [(the_erased_subsets_carry_opposite_fringes w₁ w₂ 0 s hs).2, cos_zero, hw]; ring

/-- A later registration can make a whole fringe at any two weights, neither zero: along a direction whose projections
give `w₁ x₁² = w₂ x₂²`, the subset count runs from `4 w₁ x₁²` at the phase zero down to zero at `π`, and when that count
is not zero its contrast is one. For perpendicular markers this is the direction at angle `θ` with `tan² θ = w₁ / w₂`.
With one weight zero there is one path, the subset count is zero, and there is no fringe to sort. -/
theorem a_later_registration_can_make_a_whole_fringe (w₁ w₂ x₁ x₂ : ℝ) (h₁ : 0 ≤ w₁) (h₂ : 0 ≤ w₂)
    (hx : 0 ≤ x₁ * x₂) (he : w₁ * x₁ ^ 2 = w₂ * x₂ ^ 2) :
    (∀ φ, 0 ≤ subCount w₁ w₂ x₁ x₂ φ ∧ subCount w₁ w₂ x₁ x₂ φ ≤ 4 * (w₁ * x₁ ^ 2)) ∧
    subCount w₁ w₂ x₁ x₂ 0 = 4 * (w₁ * x₁ ^ 2) ∧ subCount w₁ w₂ x₁ x₂ π = 0 ∧
    (0 < w₁ * x₁ ^ 2 → (subCount w₁ w₂ x₁ x₂ 0 - subCount w₁ w₂ x₁ x₂ π) /
      (subCount w₁ w₂ x₁ x₂ 0 + subCount w₁ w₂ x₁ x₂ π) = 1) := by
  have hA : 0 ≤ Real.sqrt (w₁ * w₂) * (x₁ * x₂) := mul_nonneg (Real.sqrt_nonneg _) hx
  have hB : 0 ≤ w₁ * x₁ ^ 2 := mul_nonneg h₁ (sq_nonneg _)
  have hsq : (Real.sqrt (w₁ * w₂) * (x₁ * x₂)) ^ 2 = (w₁ * x₁ ^ 2) ^ 2 := by
    rw [mul_pow, Real.sq_sqrt (mul_nonneg h₁ h₂)]
    linear_combination (-(w₁ * x₁ ^ 2)) * he
  have hk : Real.sqrt (w₁ * w₂) * (x₁ * x₂) = w₁ * x₁ ^ 2 := by
    calc Real.sqrt (w₁ * w₂) * (x₁ * x₂) = Real.sqrt ((Real.sqrt (w₁ * w₂) * (x₁ * x₂)) ^ 2) :=
          (Real.sqrt_sq hA).symm
      _ = Real.sqrt ((w₁ * x₁ ^ 2) ^ 2) := by rw [hsq]
      _ = w₁ * x₁ ^ 2 := Real.sqrt_sq hB
  have hf : ∀ φ, subCount w₁ w₂ x₁ x₂ φ = 2 * (w₁ * x₁ ^ 2) + 2 * (w₁ * x₁ ^ 2) * cos φ := by
    intro φ
    simp only [subCount]
    have e : 2 * Real.sqrt (w₁ * w₂) * cos φ * x₁ * x₂ = 2 * cos φ * (Real.sqrt (w₁ * w₂) * (x₁ * x₂)) := by
      ring
    rw [e, hk, ← he]; ring
  have h0 : subCount w₁ w₂ x₁ x₂ 0 = 4 * (w₁ * x₁ ^ 2) := by rw [hf 0, cos_zero]; ring
  have hπ : subCount w₁ w₂ x₁ x₂ π = 0 := by rw [hf π, cos_pi]; ring
  refine ⟨fun φ => ?_, h0, hπ, fun hpos => ?_⟩
  · rw [hf φ]
    have k₁ := mul_le_mul_of_nonneg_left (neg_one_le_cos φ) hB
    have k₂ := mul_le_mul_of_nonneg_left (cos_le_one φ) hB
    constructor <;> linarith
  · rw [h0, hπ, sub_zero, add_zero]
    exact div_self (mul_pos (by norm_num) hpos).ne'

/-- With perpendicular markers the total is flat at every phase: no fringe was ever in the total, so none was erased
from the past. -/
theorem an_orthogonal_record_leaves_a_flat_total (w₁ w₂ φ : ℝ) : count w₁ w₂ 0 φ = w₁ + w₂ := by
  simp only [count]; ring

/-! ## Part VI · LAW · error five, a law that leaves out its record -/
/-- A reversible law that carries each path to its own record carries their sum to the sum of the records, and to
neither record alone. The law yields no single outcome; the outcome is supplied by the registration. -/
theorem the_law_yields_no_single_outcome {V W : Type*} [AddCommGroup V] [Module ℝ V] [AddCommGroup W]
    [Module ℝ W] (L : V →ₗ[ℝ] W) (e₀ e₁ : V) (f₀ f₁ : W) (h₀ : L e₀ = f₀) (h₁ : L e₁ = f₁)
    (hind : ∀ s t : ℝ, s • f₀ + t • f₁ = 0 → s = 0 ∧ t = 0) (k : ℝ) :
    L (e₀ + e₁) ≠ k • f₀ ∧ L (e₀ + e₁) ≠ k • f₁ := by
  rw [map_add, h₀, h₁]
  constructor
  · intro h
    have h' : (1 - k) • f₀ + (1 : ℝ) • f₁ = 0 := by
      rw [sub_smul, one_smul, one_smul, ← h]; abel
    exact one_ne_zero (hind _ _ h').2
  · intro h
    have h' : (1 : ℝ) • f₀ + (1 - k) • f₁ = 0 := by
      rw [sub_smul, one_smul, one_smul, ← h]; abel
    exact one_ne_zero (hind _ _ h').1

/-- Decoherence, a record whose markers are perpendicular, flattens the count and leaves both outcomes registered
with their own frequencies. It chooses none of them. -/
theorem the_decohered_record_keeps_both_outcomes (w₁ w₂ : ℝ) (h₁ : 0 < w₁) (h₂ : 0 < w₂) :
    (∀ φ : ℝ, count w₁ w₂ 0 φ = w₁ + w₂) ∧ 0 < w₁ ∧ 0 < w₂ :=
  ⟨fun φ => an_orthogonal_record_leaves_a_flat_total w₁ w₂ φ, h₁, h₂⟩

/-! ## Part VII · COUNT · the quantum is a count -/
/-- One quantum split between two detectors registers once: never at both. -/
theorem one_quantum_registers_once (n₁ n₂ : ℕ) (h : n₁ + n₂ = 1) : n₁ * n₂ = 0 := by
  rcases (show n₁ = 0 ∨ n₁ = 1 by omega) with h₁ | h₁
  · subst h₁; omega
  · subst h₁; omega

/-- For any distribution over finitely many intensities, the mean square is at least the square of the mean. -/
theorem the_mean_square_bounds_the_square_mean {n : ℕ} (p I : Fin n → ℝ) (hp : ∀ i, 0 ≤ p i)
    (hsum : ∑ i, p i = 1) : (∑ i, p i * I i) ^ 2 ≤ ∑ i, p i * I i ^ 2 := by
  have hnn : 0 ≤ ∑ i, p i * (I i - ∑ j, p j * I j) ^ 2 :=
    Finset.sum_nonneg (fun i _ => mul_nonneg (hp i) (sq_nonneg _))
  have key : ∀ m : ℝ, ∑ i, p i * (I i - m) ^ 2
      = ∑ i, p i * I i ^ 2 - 2 * m * ∑ i, p i * I i + m ^ 2 * ∑ i, p i := by
    intro m
    rw [Finset.mul_sum, Finset.mul_sum, ← Finset.sum_sub_distrib, ← Finset.sum_add_distrib]
    exact Finset.sum_congr rfl (fun i _ => by ring)
  rw [key, hsum] at hnn
  nlinarith [hnn]

/-- A classical wave of random intensity, split in the ratio `t : 1 − t`, fires both detectors at least as often as
independent firing would: the joint rate is at least the product of the single rates. -/
theorem a_classical_wave_fires_both_detectors {n : ℕ} (p I : Fin n → ℝ) (hp : ∀ i, 0 ≤ p i)
    (hsum : ∑ i, p i = 1) (t : ℝ) (ht₀ : 0 ≤ t) (ht₁ : t ≤ 1) :
    (t * ∑ i, p i * I i) * ((1 - t) * ∑ i, p i * I i) ≤ t * (1 - t) * ∑ i, p i * I i ^ 2 := by
  have hv := the_mean_square_bounds_the_square_mean p I hp hsum
  have hm : 0 ≤ t * (1 - t) := mul_nonneg ht₀ (by linarith)
  calc (t * ∑ i, p i * I i) * ((1 - t) * ∑ i, p i * I i)
        = t * (1 - t) * (∑ i, p i * I i) ^ 2 := by ring
    _ ≤ t * (1 - t) * ∑ i, p i * I i ^ 2 := mul_le_mul_of_nonneg_left hv hm

/-- For every distribution of intensity with a finite mean square, discrete or continuous, bounded or not, the mean
square is at least the square of the mean: the integral of `(I − m)²` is not negative. No limit is taken. -/
theorem every_distribution_has_mean_square_at_least_square_mean {Ω : Type*} [MeasurableSpace Ω]
    (μ : MeasureTheory.Measure Ω) [MeasureTheory.IsProbabilityMeasure μ] (I : Ω → ℝ)
    (hI : MeasureTheory.Integrable I μ) (hI2 : MeasureTheory.Integrable (fun ω => I ω ^ 2) μ) :
    (∫ ω, I ω ∂μ) ^ 2 ≤ ∫ ω, I ω ^ 2 ∂μ := by
  set m := ∫ ω, I ω ∂μ with hm
  have h0 : 0 ≤ ∫ ω, (I ω - m) ^ 2 ∂μ := MeasureTheory.integral_nonneg (fun ω => sq_nonneg _)
  have hexp : (fun ω => (I ω - m) ^ 2) = fun ω => (I ω ^ 2 - 2 * m * I ω) + m ^ 2 := by
    funext ω; ring
  have h1 : MeasureTheory.Integrable (fun ω => 2 * m * I ω) μ := hI.const_mul (2 * m)
  have h2 : MeasureTheory.Integrable (fun ω => I ω ^ 2 - 2 * m * I ω) μ := hI2.sub h1
  rw [hexp, MeasureTheory.integral_add h2 (MeasureTheory.integrable_const _),
    MeasureTheory.integral_sub hI2 h1, MeasureTheory.integral_const_mul, MeasureTheory.integral_const] at h0
  simp only [MeasureTheory.Measure.real, MeasureTheory.measure_univ, ENNReal.toReal_one, one_smul] at h0
  nlinarith [h0]

/-- Every classical wave, its intensity of any distribution with a finite mean square (thermal light, unbounded,
among them), split in the ratio `t : 1 − t`, fires both detectors at least as often as independent firing would. -/
theorem every_classical_wave_fires_both_detectors {Ω : Type*} [MeasurableSpace Ω]
    (μ : MeasureTheory.Measure Ω) [MeasureTheory.IsProbabilityMeasure μ] (I : Ω → ℝ)
    (hI : MeasureTheory.Integrable I μ) (hI2 : MeasureTheory.Integrable (fun ω => I ω ^ 2) μ)
    (t : ℝ) (ht₀ : 0 ≤ t) (ht₁ : t ≤ 1) :
    t * (∫ ω, I ω ∂μ) * ((1 - t) * ∫ ω, I ω ∂μ) ≤ t * (1 - t) * ∫ ω, I ω ^ 2 ∂μ := by
  have h := every_distribution_has_mean_square_at_least_square_mean μ I hI hI2
  have ht : 0 ≤ t * (1 - t) := mul_nonneg ht₀ (by linarith)
  nlinarith [mul_le_mul_of_nonneg_left h ht]

/-! ## Part VIII · BOUND · the joint table, and gravity -/
/-- Every table of local answers, each `+1` or `−1`, keeps the four-setting sum `S = a b + a b′ + a′ b − a′ b′`, the
four products with the last sign reversed, within two in size. The plain sum of the four products is not bounded so:
at `a = a′ = b = b′ = 1` it is four. -/
theorem every_local_table_stays_within_two (a a' b b' : ℝ) (ha : a = 1 ∨ a = -1) (ha' : a' = 1 ∨ a' = -1)
    (hb : b = 1 ∨ b = -1) (hb' : b' = 1 ∨ b' = -1) :
    |a * b + a * b' + a' * b - a' * b'| ≤ 2 := by
  rcases ha with rfl | rfl <;> rcases ha' with rfl | rfl <;> rcases hb with rfl | rfl <;>
    rcases hb' with rfl | rfl <;> (rw [abs_le]; constructor <;> norm_num)

/-- With the correlations of the joint table of the entangled pair in place of the products, the four-setting sum `S`
reaches `2 √2`, the diagonal of the square of side two. -/
theorem the_entangled_pair_reaches_two_root_two :
    corr 0 (π / 4) + corr 0 (-(π / 4)) + corr (π / 2) (π / 4) - corr (π / 2) (-(π / 4))
      = 2 * Real.sqrt 2 := by
  have e₁ : (0 : ℝ) - π / 4 = -(π / 4) := by ring
  have e₂ : (0 : ℝ) - -(π / 4) = π / 4 := by ring
  have e₃ : π / 2 - π / 4 = π / 4 := by ring
  have e₄ : π / 2 - -(π / 4) = π - π / 4 := by ring
  simp only [corr]
  rw [e₁, e₂, e₃, e₄, cos_neg, cos_pi_sub, cos_pi_div_four]
  ring

theorem two_root_two_exceeds_two : 2 < 2 * Real.sqrt 2 := by
  have h := Real.sq_sqrt (show (0 : ℝ) ≤ 2 by norm_num)
  have h0 := Real.sqrt_nonneg 2
  nlinarith

theorem two_squares_within_eight (X Y A B : ℝ) (hX : X ^ 2 ≤ A) (hY : Y ^ 2 ≤ B) (h : A + B = 4) :
    (X + Y) ^ 2 ≤ 8 := by
  nlinarith [sq_nonneg (X - Y)]

theorem le_two_root_two (S : ℝ) (h : S ^ 2 ≤ 8) : S ≤ 2 * Real.sqrt 2 := by
  nlinarith [Real.sq_sqrt (show (0 : ℝ) ≤ 2 by norm_num), Real.sqrt_nonneg 2]

/-- The core of the ceiling: unit directions `(ca, sa), (ca', sa')` and `(cb, sb), (cb', sb')` keep the four-setting sum
`S` of their inner products, the last with its sign reversed, within `2 √2`. -/
theorem the_square_has_its_diagonal (ca sa ca' sa' cb sb cb' sb' : ℝ) (ha : sa ^ 2 + ca ^ 2 = 1)
    (ha' : sa' ^ 2 + ca' ^ 2 = 1) (hb : sb ^ 2 + cb ^ 2 = 1) (hb' : sb' ^ 2 + cb' ^ 2 = 1) :
    (ca * cb + sa * sb) + (ca * cb' + sa * sb') + (ca' * cb + sa' * sb) - (ca' * cb' + sa' * sb')
      ≤ 2 * Real.sqrt 2 := by
  have e₁ : (ca * (cb + cb') + sa * (sb + sb')) ^ 2
      = ((cb + cb') ^ 2 + (sb + sb') ^ 2) - (ca * (sb + sb') - sa * (cb + cb')) ^ 2 := by
    linear_combination ((cb + cb') ^ 2 + (sb + sb') ^ 2) * ha
  have e₂ : (ca' * (cb - cb') + sa' * (sb - sb')) ^ 2
      = ((cb - cb') ^ 2 + (sb - sb') ^ 2) - (ca' * (sb - sb') - sa' * (cb - cb')) ^ 2 := by
    linear_combination ((cb - cb') ^ 2 + (sb - sb') ^ 2) * ha'
  have hsum : (cb + cb') ^ 2 + (sb + sb') ^ 2 + ((cb - cb') ^ 2 + (sb - sb') ^ 2) = 4 := by
    linear_combination 2 * hb + 2 * hb'
  have e : (ca * cb + sa * sb) + (ca * cb' + sa * sb') + (ca' * cb + sa' * sb) - (ca' * cb' + sa' * sb')
      = (ca * (cb + cb') + sa * (sb + sb')) + (ca' * (cb - cb') + sa' * (sb - sb')) := by ring
  have hX : (ca * (cb + cb') + sa * (sb + sb')) ^ 2 ≤ (cb + cb') ^ 2 + (sb + sb') ^ 2 := by
    rw [e₁]; linarith [sq_nonneg (ca * (sb + sb') - sa * (cb + cb'))]
  have hY : (ca' * (cb - cb') + sa' * (sb - sb')) ^ 2 ≤ (cb - cb') ^ 2 + (sb - sb') ^ 2 := by
    rw [e₂]; linarith [sq_nonneg (ca' * (sb - sb') - sa' * (cb - cb'))]
  rw [e]
  exact le_two_root_two _ (two_squares_within_eight _ _ _ _ hX hY hsum)

/-- No choice of the four settings takes the four-setting sum `S` of the correlations of the entangled pair past
`2 √2`: the diagonal is the ceiling, as two is the ceiling of local tables. -/
theorem no_setting_takes_the_pair_past_two_root_two (a a' b b' : ℝ) :
    corr a b + corr a b' + corr a' b - corr a' b' ≤ 2 * Real.sqrt 2 := by
  simp only [corr]
  rw [cos_sub, cos_sub, cos_sub, cos_sub]
  exact the_square_has_its_diagonal (cos a) (sin a) (cos a') (sin a') (cos b) (sin b) (cos b') (sin b')
    (sin_sq_add_cos_sq a) (sin_sq_add_cos_sq a') (sin_sq_add_cos_sq b) (sin_sq_add_cos_sq b')

open RealInnerProductSpace in
/-- Four unit vectors of any real inner product space, of any dimension, keep the four-setting sum
`⟪u, v⟫ + ⟪u, v′⟫ + ⟪u′, v⟫ − ⟪u′, v′⟫`, the last inner product with its sign reversed, within `2√2`. RATIONALE: `the_square_has_its_diagonal` is this statement for four unit directions of the plane; the
proof is the same diagonal in every dimension: `‖v + v′‖² + ‖v − v′‖² = 4`, so the two lengths are the legs of a right
triangle whose hypotenuse is two, and their sum is at most the diagonal of the square of side two. A space of complex
amplitudes carried as real pairs is a real inner product space, its inner product the real part of the complex one,
so the bound covers complex amplitudes as it stands. RISK: the inner-product notation differs between toolchains; it
is used here only through the scoped notation and four lemmas whose statements agree on both. -/
theorem four_unit_vectors_stay_within_two_root_two {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    (u u' v v' : E) (hu : ‖u‖ = 1) (hu' : ‖u'‖ = 1) (hv : ‖v‖ = 1) (hv' : ‖v'‖ = 1) :
    ⟪u, v⟫ + ⟪u, v'⟫ + ⟪u', v⟫ - ⟪u', v'⟫ ≤ 2 * Real.sqrt 2 := by
  have h1 : ⟪u, v⟫ + ⟪u, v'⟫ = ⟪u, v + v'⟫ := (inner_add_right u v v').symm
  have h2 : ⟪u', v⟫ - ⟪u', v'⟫ = ⟪u', v - v'⟫ := (inner_sub_right u' v v').symm
  have b1 : ⟪u, v + v'⟫ ≤ ‖v + v'‖ := by
    have h := real_inner_le_norm u (v + v'); rw [hu, one_mul] at h; exact h
  have b2 : ⟪u', v - v'⟫ ≤ ‖v - v'‖ := by
    have h := real_inner_le_norm u' (v - v'); rw [hu', one_mul] at h; exact h
  have hp : ‖v + v'‖ ^ 2 + ‖v - v'‖ ^ 2 = 4 := by
    rw [norm_add_sq_real, norm_sub_sq_real, hv, hv']; ring
  have hs : Real.sqrt 2 ^ 2 = 2 := Real.sq_sqrt (by norm_num)
  have hq : ‖v + v'‖ + ‖v - v'‖ ≤ 2 * Real.sqrt 2 := by
    nlinarith [norm_nonneg (v + v'), norm_nonneg (v - v'), Real.sqrt_nonneg 2, sq_nonneg (‖v + v'‖ - ‖v - v'‖)]
  linarith

open RealInnerProductSpace in
/-- Tsirelson's bound for every state of every system. Let `ψ` be a unit state of any real inner product space, which
includes every space of complex amplitudes carried as real pairs, and let `A, A′` (near) and `B, B′` (far) be any four
registrations of two outcomes scored `±1`: maps that are symmetric for the inner product and square to the identity.
The four correlations keep the four-setting sum `⟪ψ, A (B ψ)⟫ + ⟪ψ, A (B′ ψ)⟫ + ⟪ψ, A′ (B ψ)⟫ − ⟪ψ, A′ (B′ ψ)⟫` within
`2√2`, in any dimension and at any registrations, complex directions included. When the near and far registrations commute, as registrations on two separate systems do, each
correlation is the real expectation of the joint registration. RATIONALE: the bound of Tsirelson is a statement about
every state and every registration; this is that statement, and the pair of Part II at its four planar settings
reaches it. DESIGN: by symmetry `⟪ψ, A (B ψ)⟫ = ⟪A ψ, B ψ⟫`, and `A ψ, B ψ` are unit vectors because each map squares
to the identity, so `four_unit_vectors_stay_within_two_root_two` closes it. NON-NEGOTIABLE: the maps need not be
linear; symmetry and squaring to the identity are all the proof uses. -/
theorem every_state_keeps_four_registrations_within_two_root_two {E : Type*} [NormedAddCommGroup E]
    [InnerProductSpace ℝ E] (ψ : E) (hψ : ‖ψ‖ = 1) (A A' B B' : E → E)
    (hA : ∀ x y, ⟪A x, y⟫ = ⟪x, A y⟫) (hA' : ∀ x y, ⟪A' x, y⟫ = ⟪x, A' y⟫)
    (hB : ∀ x y, ⟪B x, y⟫ = ⟪x, B y⟫) (hB' : ∀ x y, ⟪B' x, y⟫ = ⟪x, B' y⟫)
    (hA2 : ∀ x, A (A x) = x) (hA'2 : ∀ x, A' (A' x) = x) (hB2 : ∀ x, B (B x) = x) (hB'2 : ∀ x, B' (B' x) = x) :
    ⟪ψ, A (B ψ)⟫ + ⟪ψ, A (B' ψ)⟫ + ⟪ψ, A' (B ψ)⟫ - ⟪ψ, A' (B' ψ)⟫ ≤ 2 * Real.sqrt 2 := by
  have unit : ∀ T : E → E, (∀ x y, ⟪T x, y⟫ = ⟪x, T y⟫) → (∀ x, T (T x) = x) → ‖T ψ‖ = 1 := by
    intro T hT hT2
    have h : ‖T ψ‖ ^ 2 = 1 := by
      rw [← real_inner_self_eq_norm_sq, hT, hT2, real_inner_self_eq_norm_sq, hψ]; norm_num
    rw [← Real.sqrt_sq (norm_nonneg (T ψ)), h, Real.sqrt_one]
  rw [← hA ψ (B ψ), ← hA ψ (B' ψ), ← hA' ψ (B ψ), ← hA' ψ (B' ψ)]
  exact four_unit_vectors_stay_within_two_root_two (A ψ) (A' ψ) (B ψ) (B' ψ) (unit A hA hA2) (unit A' hA' hA'2)
    (unit B hB hB2) (unit B' hB' hB'2)

/-- A gravity sourced by the average of a superposed mass puts the source where no registration ever finds the mass. -/
theorem the_average_source_is_where_no_registration_finds_the_mass (w₁ w₂ x₁ x₂ : ℝ) (h₁ : 0 < w₁)
    (h₂ : 0 < w₂) (hw : w₁ + w₂ = 1) (hx : x₁ ≠ x₂) :
    w₁ * x₁ + w₂ * x₂ ≠ x₁ ∧ w₁ * x₁ + w₂ * x₂ ≠ x₂ := by
  constructor
  · intro h
    have e : w₂ * (x₂ - x₁) = 0 := by linear_combination h - x₁ * hw
    rcases mul_eq_zero.mp e with e' | e'
    · linarith
    · exact hx (by linarith)
  · intro h
    have e : w₁ * (x₁ - x₂) = 0 := by linear_combination h - x₂ * hw
    rcases mul_eq_zero.mp e with e' | e'
    · linarith
    · exact hx (by linarith)

/-! ## Part IX · QM · the capstone -/
open RealInnerProductSpace in
/-- Quantum mechanics subsumed: no registration reads the phase; the state of a pair is not two waves; duality is
one circle; no record shows a collapse order; a later registration moves no total, for real and for complex markers
and directions; the law yields no single outcome; one quantum registers once while a classical wave fires both
detectors; the joint table exceeds every local table, and no state of any system, at any four registrations, exceeds
`2√2`; and a gravity sourced by the average puts the mass where no registration finds it. -/
theorem quantum_mechanics_subsumed :
    (∀ θ ur0 ui0 ur1 ui1 zr0 zi0 zr1 zi1 : ℝ,
      freq (regRe ur0 ui0 ur1 ui1 (zr0 * cos θ - zi0 * sin θ) (zr0 * sin θ + zi0 * cos θ)
              (zr1 * cos θ - zi1 * sin θ) (zr1 * sin θ + zi1 * cos θ))
           (regIm ur0 ui0 ur1 ui1 (zr0 * cos θ - zi0 * sin θ) (zr0 * sin θ + zi0 * cos θ)
              (zr1 * cos θ - zi1 * sin θ) (zr1 * sin θ + zi1 * cos θ))
        = freq (regRe ur0 ui0 ur1 ui1 zr0 zi0 zr1 zi1) (regIm ur0 ui0 ur1 ui1 zr0 zi0 zr1 zi1)) ∧
    (∀ r : ℝ, r ≠ 0 → ¬ ∃ a₀ a₁ b₀ b₁ : ℝ, a₀ * b₀ = r ∧ a₀ * b₁ = 0 ∧ a₁ * b₀ = 0 ∧ a₁ * b₁ = r) ∧
    (∀ d n : ℕ, 2 ≤ d → 3 ≤ n → n * d < d ^ n) ∧
    (∀ w₁ w₂ c s l₁ l₂ : ℝ, 0 ≤ w₁ → 0 ≤ w₂ → w₁ + w₂ = 1 → c ^ 2 + s ^ 2 = 1 → l₁ + l₂ = w₁ - w₂ →
      l₁ * l₂ = -(w₁ * w₂ * s ^ 2) → (|l₁| + |l₂|) ^ 2 + visibility w₁ w₂ c ^ 2 = 1) ∧
    (∀ θ : ℝ, visibility (1 / 2) (1 / 2) (cos θ) = |cos θ|) ∧
    (∀ t x : ℝ, 0 < t → t < x → 0 < boostTime 0 t x ∧ ∃ u : ℝ, 0 < u ∧ u < 1 ∧ boostTime u t x < 0) ∧
    (∀ a b x y : ℝ, 1 / 2 * ((1 + a * b * cos (x - y)) / 2) = joint a b x y ∧
      1 / 2 * ((1 + b * a * cos (y - x)) / 2) = joint a b x y) ∧
    (∀ w₁ w₂ φ θ p₁ q₁ p₂ q₂ : ℝ, p₁ ^ 2 + q₁ ^ 2 = 1 → p₂ ^ 2 + q₂ ^ 2 = 1 →
      subCount w₁ w₂ (cos θ * p₁ + sin θ * q₁) (cos θ * p₂ + sin θ * q₂) φ
        + subCount w₁ w₂ (-(sin θ) * p₁ + cos θ * q₁) (-(sin θ) * p₂ + cos θ * q₂) φ
        = count w₁ w₂ (p₁ * p₂ + q₁ * q₂) φ) ∧
    (∀ (L : (ℝ × ℝ) →ₗ[ℝ] (ℝ × ℝ)) (e₀ e₁ f₀ f₁ : ℝ × ℝ), L e₀ = f₀ → L e₁ = f₁ →
      (∀ s t : ℝ, s • f₀ + t • f₁ = 0 → s = 0 ∧ t = 0) → ∀ k : ℝ,
      L (e₀ + e₁) ≠ k • f₀ ∧ L (e₀ + e₁) ≠ k • f₁) ∧
    (∀ n₁ n₂ : ℕ, n₁ + n₂ = 1 → n₁ * n₂ = 0) ∧
    (∀ (n : ℕ) (p I : Fin n → ℝ), (∀ i, 0 ≤ p i) → ∑ i, p i = 1 → ∀ t : ℝ, 0 ≤ t → t ≤ 1 →
      (t * ∑ i, p i * I i) * ((1 - t) * ∑ i, p i * I i) ≤ t * (1 - t) * ∑ i, p i * I i ^ 2) ∧
    (corr 0 (π / 4) + corr 0 (-(π / 4)) + corr (π / 2) (π / 4) - corr (π / 2) (-(π / 4))
      = 2 * Real.sqrt 2 ∧ 2 < 2 * Real.sqrt 2 ∧
      ∀ a a' b b' : ℝ, corr a b + corr a b' + corr a' b - corr a' b' ≤ 2 * Real.sqrt 2) ∧
    (∀ w₁ w₂ x₁ x₂ : ℝ, 0 < w₁ → 0 < w₂ → w₁ + w₂ = 1 → x₁ ≠ x₂ →
      w₁ * x₁ + w₂ * x₂ ≠ x₁ ∧ w₁ * x₁ + w₂ * x₂ ≠ x₂) ∧
    (∀ w₁ w₂ φ ur0 ui0 ur1 ui1 vr0 vi0 vr1 vi1 mr0 mi0 mr1 mi1 nr0 ni0 nr1 ni1 : ℝ, 0 ≤ w₁ → 0 ≤ w₂ →
      ur0 ^ 2 + ui0 ^ 2 + ur1 ^ 2 + ui1 ^ 2 = 1 → vr0 ^ 2 + vi0 ^ 2 + vr1 ^ 2 + vi1 ^ 2 = 1 →
      regRe ur0 ui0 ur1 ui1 vr0 vi0 vr1 vi1 = 0 → regIm ur0 ui0 ur1 ui1 vr0 vi0 vr1 vi1 = 0 →
      subCountC w₁ w₂ φ (regRe ur0 ui0 ur1 ui1 mr0 mi0 mr1 mi1) (regIm ur0 ui0 ur1 ui1 mr0 mi0 mr1 mi1)
          (regRe ur0 ui0 ur1 ui1 nr0 ni0 nr1 ni1) (regIm ur0 ui0 ur1 ui1 nr0 ni0 nr1 ni1)
        + subCountC w₁ w₂ φ (regRe vr0 vi0 vr1 vi1 mr0 mi0 mr1 mi1) (regIm vr0 vi0 vr1 vi1 mr0 mi0 mr1 mi1)
          (regRe vr0 vi0 vr1 vi1 nr0 ni0 nr1 ni1) (regIm vr0 vi0 vr1 vi1 nr0 ni0 nr1 ni1)
        = w₁ * (mr0 ^ 2 + mi0 ^ 2 + mr1 ^ 2 + mi1 ^ 2) + w₂ * (nr0 ^ 2 + ni0 ^ 2 + nr1 ^ 2 + ni1 ^ 2)
          + 2 * Real.sqrt (w₁ * w₂) * (cos φ * regRe mr0 mi0 mr1 mi1 nr0 ni0 nr1 ni1
            - sin φ * regIm mr0 mi0 mr1 mi1 nr0 ni0 nr1 ni1)) ∧
    (∀ (E : Type) [NormedAddCommGroup E] [InnerProductSpace ℝ E] (ψ : E), ‖ψ‖ = 1 → ∀ A A' B B' : E → E,
      (∀ x y, ⟪A x, y⟫ = ⟪x, A y⟫) → (∀ x y, ⟪A' x, y⟫ = ⟪x, A' y⟫) →
      (∀ x y, ⟪B x, y⟫ = ⟪x, B y⟫) → (∀ x y, ⟪B' x, y⟫ = ⟪x, B' y⟫) →
      (∀ x, A (A x) = x) → (∀ x, A' (A' x) = x) → (∀ x, B (B x) = x) → (∀ x, B' (B' x) = x) →
      ⟪ψ, A (B ψ)⟫ + ⟪ψ, A (B' ψ)⟫ + ⟪ψ, A' (B ψ)⟫ - ⟪ψ, A' (B' ψ)⟫ ≤ 2 * Real.sqrt 2) :=
  ⟨no_registration_reads_the_phase,
   the_pair_state_is_not_two_waves,
   the_state_never_fits_in_space,
   duality_is_one_circle,
   a_turned_record_dims_the_fringe,
   spacelike_pairs_are_ordered_both_ways,
   both_collapse_orders_give_one_table,
   the_total_is_the_unsorted_count,
   fun L e₀ e₁ f₀ f₁ h₀ h₁ hind k => the_law_yields_no_single_outcome L e₀ e₁ f₀ f₁ h₀ h₁ hind k,
   one_quantum_registers_once,
   fun _ p I hp hsum t ht₀ ht₁ => a_classical_wave_fires_both_detectors p I hp hsum t ht₀ ht₁,
   ⟨the_entangled_pair_reaches_two_root_two, two_root_two_exceeds_two, no_setting_takes_the_pair_past_two_root_two⟩,
   the_average_source_is_where_no_registration_finds_the_mass,
   a_later_registration_sorts_complex_markers_and_moves_nothing,
   fun _ _ _ ψ hψ A A' B B' hA hA' hB hB' hA2 hA'2 hB2 hB'2 =>
     every_state_keeps_four_registrations_within_two_root_two ψ hψ A A' B B' hA hA' hB hB' hA2 hA'2 hB2 hB'2⟩

end QM

#print axioms QM.no_registration_reads_the_phase
#print axioms QM.the_pair_state_is_not_two_waves
#print axioms QM.a_twist_anywhere_is_no_pair_of_waves
#print axioms QM.the_state_never_fits_in_space
#print axioms QM.duality_is_one_circle
#print axioms QM.the_circle_holds_for_a_complex_overlap
#print axioms QM.no_registration_of_the_marker_beats_the_trace_norm
#print axioms QM.the_fringe_depth_is_the_overlap
#print axioms QM.a_turned_record_dims_the_fringe
#print axioms QM.spacelike_pairs_are_ordered_both_ways
#print axioms QM.both_collapse_orders_give_one_table
#print axioms QM.every_joint_table_has_both_collapse_orders
#print axioms QM.the_total_is_the_unsorted_count
#print axioms QM.the_erased_subsets_carry_opposite_fringes
#print axioms QM.a_later_registration_can_make_a_whole_fringe
#print axioms QM.the_law_yields_no_single_outcome
#print axioms QM.a_classical_wave_fires_both_detectors
#print axioms QM.the_entangled_pair_reaches_two_root_two
#print axioms QM.the_pair_registered_gives_the_joint_table
#print axioms QM.the_visibility_is_the_contrast_of_the_count
#print axioms QM.every_classical_wave_fires_both_detectors
#print axioms QM.no_setting_takes_the_pair_past_two_root_two
#print axioms QM.a_later_registration_sorts_complex_markers_and_moves_nothing
#print axioms QM.every_state_keeps_four_registrations_within_two_root_two
#print axioms QM.the_frequency_is_the_squared_cosine_of_the_angle
#print axioms QM.the_average_source_is_where_no_registration_finds_the_mass
#print axioms QM.quantum_mechanics_subsumed
```

## Appendix B · Quantum_Mechanics_Twin_CC.f90

Twenty-eight checks, no failure. Compiled with gfortran, standard 2018, all warnings on, none printed. The run is Appendix C.

```fortran
! Quantum_Mechanics_Twin_CC.f90 · numerical twin of SPHYS_Quantum_Mechanics_CC.lean
! RATIONALE. The kernel proves its statements for every state, every record, every setting and every distribution.
!   The twin proves nothing. It runs the same objects on numbers, by roads that share no formula with the proofs, and
!   it runs beside them the rivals the theorems exclude, which must fail where the theorems say they fail.
! DESIGN. Double precision and complex arithmetic, no library, a fixed linear congruential generator so that every
!   run prints the same.
!   A. Geometry before number: an overall phase applied to random states, read by random registrations; the two
!      frequencies of a registration in the plane against the squared cosine of the angle; the unit ball of states
!      against the product of the spreads of two registrations along perpendicular axes of the ball.
!   B. The state is not a wave in space: random products of one wave per site against the entangled pair, by their
!      largest overlap; the count of numbers a state needs against the count one wave per particle supplies; waves on
!      a continuous coordinate, product against sum of products, by the twist at random quadruples of points.
!   C. One circle: random weights and records; the distinguishability found as the best registration on the marker,
!      by a scan of directions; the visibility read from the counts behind the screen; a record made by a turn; every
!      marker registration against the trace norm; markers whose overlap carries a phase, scanned over the sphere of
!      complex directions; a registration on the paths themselves at random phases.
!   D. No collapse order: random pairs of events, apart in space or in time, and the frames that order them; the joint
!      table drawn by sampling, collapse first at one side and first at the other, for the pair and for a random table
!      of three by four outcomes with unequal marginals; the pair of B registered at random angles, its table built
!      from the amplitudes of the state, against the table of the pair and against the table of the opposite sign.
!   E. The eraser: random records and later registrations on the markers, the subsets summed against the count
!      unsorted; perpendicular markers registered along the diagonals, at equal and at unequal weights, and along the
!      angle whose squared tangent is the ratio of the weights; complex markers registered later along complex
!      directions, the partner built by Gram-Schmidt.
!   F. The law: a reversible law that writes each path into its own record, applied to their sum.
!   G. The count: one quantum at a beam splitter, sampled; classical waves of random intensity, split; thermal light,
!      its intensity of unbounded range, by quadrature of its distribution.
!   H. The joint table and gravity: every local table; the entangled pair at random settings; a superposed mass
!      registered, against the place a gravity sourced by the average would put it; random complex states of two
!      systems at random complex registrations, and unit vectors in six dimensions, against 2 sqrt 2.
! NON-NEGOTIABLE. No formula of a theorem is entered as its own check: amplitudes are added as complex numbers and
!   squared, maxima are found by scanning, tables are drawn by sampling. A check that cannot fail is not counted.
! RISKS. Floating point and sampling: tolerances are printed with every check. The generator is not cryptographic and
!   need not be.
program quantum_mechanics_twin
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
  call part_f()
  call part_g()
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

  complex(dp) function crnd()
    crnd = cmplx(2.0_dp * rnd() - 1.0_dp, 2.0_dp * rnd() - 1.0_dp, dp)
  end function crnd

  subroutine fringe(w1, w2, m1, m2, vis)
    ! The count behind the screen, |sqrt(w1) m1 + exp(i phi) sqrt(w2) m2|^2 summed over the marker, on a grid of
    ! phases; the visibility is (max - min) / (max + min).
    real(dp), intent(in) :: w1, w2, m1(2), m2(2)
    real(dp), intent(out) :: vis
    integer :: k
    real(dp) :: phi, cmax, cmin, cnt
    complex(dp) :: amp(2)
    cmax = -1.0_dp; cmin = 1.0e30_dp
    do k = 0, 7200
      phi = 2.0_dp * pi * real(k, dp) / 7200.0_dp
      amp = sqrt(w1) * m1 + exp(cmplx(0.0_dp, phi, dp)) * sqrt(w2) * m2
      cnt = sum(abs(amp) ** 2)
      cmax = max(cmax, cnt); cmin = min(cmin, cnt)
    end do
    vis = (cmax - cmin) / (cmax + cmin)
  end subroutine fringe

  real(dp) function best_guess(w1, w2, m1, m2)
    ! The distinguishability of the record: the best registration on the marker, a direction e, scores
    ! P(path 1 and e) + P(path 2 and not e) - P(path 1 and not e) - P(path 2 and e). Found by a scan and a refinement.
    real(dp), intent(in) :: w1, w2, m1(2), m2(2)
    integer :: k, pass
    real(dp) :: a, best, abest, lo, hi, sc, wd
    best = -1.0e30_dp; abest = 0.0_dp; lo = 0.0_dp; hi = pi
    do pass = 1, 4
      do k = 0, 20000
        a = lo + (hi - lo) * real(k, dp) / 20000.0_dp
        sc = guess_score(w1, w2, m1, m2, a)
        if (sc > best) then
          best = sc; abest = a
        end if
      end do
      wd = (hi - lo) / 10000.0_dp; lo = abest - wd; hi = abest + wd
    end do
    best_guess = best
  end function best_guess

  real(dp) function guess_score(w1, w2, m1, m2, ang)
    ! Register the marker along e = (cos ang, sin ang) and guess path one on e, path two otherwise.
    real(dp), intent(in) :: w1, w2, m1(2), m2(2), ang
    real(dp) :: e(2), p1e, p2e
    e = [cos(ang), sin(ang)]
    p1e = w1 * dot_product(e, m1) ** 2; p2e = w2 * dot_product(e, m2) ** 2
    guess_score = p1e + (w2 - p2e) - (w1 - p1e) - p2e
  end function guess_score

  subroutine part_a()
    integer :: i
    real(dp) :: th, worst, x, y, al, f1, f2, sworst, cworst, bx, by, bz, r, minball
    complex(dp) :: z(2), u(2), ph, a0, a1
    worst = 0.0_dp
    do i = 1, 100000
      z = [crnd(), crnd()]; z = z / sqrt(sum(abs(z) ** 2))
      u = [crnd(), crnd()]; u = u / sqrt(sum(abs(u) ** 2))
      th = 2.0_dp * pi * rnd(); ph = exp(cmplx(0.0_dp, th, dp))
      a0 = sum(conjg(u) * z); a1 = sum(conjg(u) * (ph * z))
      worst = max(worst, abs(abs(a1) ** 2 - abs(a0) ** 2))
    end do
    write (*, '(a, es9.2)') '  overall phase, 100000 random states and registrations: largest change of a frequency ', worst
    call check(worst < 1.0e-14_dp, 'A1 no registration reads the overall phase')
    sworst = 0.0_dp; cworst = 0.0_dp
    do i = 1, 100000
      al = 2.0_dp * pi * rnd(); x = cos(al); y = sin(al); th = 2.0_dp * pi * rnd()
      f1 = (cos(th) * x + sin(th) * y) ** 2; f2 = (-sin(th) * x + cos(th) * y) ** 2
      sworst = max(sworst, abs(f1 + f2 - 1.0_dp)); cworst = max(cworst, abs(f1 - cos(th - al) ** 2))
    end do
    write (*, '(a, es9.2, a, es9.2)') '  registrations in the plane: largest |f1 + f2 - 1| ', sworst, &
      '; largest |f1 - cos^2(angle)| ', cworst
    call check(sworst < 1.0e-14_dp .and. cworst < 1.0e-14_dp, &
      'A2 the frequencies are squared cosines of angles and sum to one')
    minball = 1.0e30_dp
    do i = 1, 100000
      bx = 2.0_dp * rnd() - 1.0_dp; by = 2.0_dp * rnd() - 1.0_dp; bz = 2.0_dp * rnd() - 1.0_dp
      r = bx * bx + by * by + bz * bz
      if (r > 1.0_dp) cycle
      minball = min(minball, (1.0_dp - bx * bx) * (1.0_dp - bz * bz) - by * by)
    end do
    write (*, '(a, es10.2)') '  states in the unit ball: least (1 - x^2)(1 - z^2) - y^2 ', minball
    call check(minball >= -1.0e-15_dp, 'A3 the product of the spreads is at least y^2: the uncertainty is the ball')
  end subroutine part_a

  subroutine part_b()
    integer :: i, n, d
    real(dp) :: a(2), b(2), best, ov, tw, twmax
    logical :: ok
    best = 0.0_dp; twmax = 0.0_dp
    do i = 1, 200000
      a = [2.0_dp * rnd() - 1.0_dp, 2.0_dp * rnd() - 1.0_dp]; a = a / sqrt(sum(a * a))
      b = [2.0_dp * rnd() - 1.0_dp, 2.0_dp * rnd() - 1.0_dp]; b = b / sqrt(sum(b * b))
      ov = ((a(1) * b(1) + a(2) * b(2)) / sqrt(2.0_dp)) ** 2
      best = max(best, ov)
      tw = (a(1) * b(1)) * (a(2) * b(2)) - (a(1) * b(2)) * (a(2) * b(1))
      twmax = max(twmax, abs(tw))
    end do
    write (*, '(a, f10.7, a, es9.2, a, f5.2)') '  200000 products of one wave per site: best squared overlap with the pair ', &
      best, '; largest twist ', twmax, '; twist of the pair ', 0.5_dp
    call check(best <= 0.5_dp + 1.0e-12_dp .and. best > 0.4999_dp .and. twmax < 1.0e-15_dp, &
      'B1 no pair of single waves is the entangled pair: the best reaches one half and no more')
    ok = .true.
    write (*, '(a)') '  numbers needed, n particles on d sites: state d^n against one wave each n d'
    do d = 2, 3
      do n = 1, 10
        if (n >= 3 .and. .not. (d ** n > n * d)) ok = .false.
      end do
      write (*, '(a, i0, a, i0, a, i0, a, i0, a, i0, a, i0)') '    d = ', d, ': n = 3: ', d ** 3, ' against ', 3 * d, &
        '; n = 10: ', d ** 10, ' against ', 10 * d
    end do
    call check(ok, 'B2 from three particles on, the state outgrows every assignment of one wave per particle')
    call part_b3()
  end subroutine part_b

  subroutine part_b3()
    ! Waves on a continuous coordinate: f, g, f2, g2 random sums of five cosines on [0, 1]. The product f(x) g(y) is
    ! sampled at 100000 random quadruples of points; the sum f(x) g(y) + f2(x) g2(y), the rival, at the same points.
    integer :: i
    real(dp) :: cf(5, 4), pf(5, 4), x0, x1, y0, y1, tp, te, tpmax, temax
    do i = 1, 5
      cf(i, :) = [2.0_dp * rnd() - 1.0_dp, 2.0_dp * rnd() - 1.0_dp, 2.0_dp * rnd() - 1.0_dp, 2.0_dp * rnd() - 1.0_dp]
      pf(i, :) = [2.0_dp * pi * rnd(), 2.0_dp * pi * rnd(), 2.0_dp * pi * rnd(), 2.0_dp * pi * rnd()]
    end do
    tpmax = 0.0_dp; temax = 0.0_dp
    do i = 1, 100000
      x0 = rnd(); x1 = rnd(); y0 = rnd(); y1 = rnd()
      tp = wave5(cf, pf, 1, x0) * wave5(cf, pf, 2, y0) * (wave5(cf, pf, 1, x1) * wave5(cf, pf, 2, y1)) &
        - wave5(cf, pf, 1, x0) * wave5(cf, pf, 2, y1) * (wave5(cf, pf, 1, x1) * wave5(cf, pf, 2, y0))
      te = pair5(cf, pf, x0, y0) * pair5(cf, pf, x1, y1) - pair5(cf, pf, x0, y1) * pair5(cf, pf, x1, y0)
      tpmax = max(tpmax, abs(tp)); temax = max(temax, abs(te))
    end do
    write (*, '(a, es9.2, a, f9.4)') '  waves on a continuous coordinate, 100000 quadruples of points: ' // &
      'largest twist of a product ', tpmax, '; of a sum of two products (the rival) ', temax
    call check(tpmax < 1.0e-13_dp .and. temax > 0.1_dp, &
      'B3 in continuous space a pair of waves has no twist at any four points; an entangled state has one')
  end subroutine part_b3

  real(dp) function wave5(cf, pf, j, x)
    ! A wave on [0, 1]: the sum of five cosines with coefficients cf(:, j) and phases pf(:, j).
    real(dp), intent(in) :: cf(5, 4), pf(5, 4), x
    integer, intent(in) :: j
    integer :: k
    wave5 = 0.0_dp
    do k = 1, 5
      wave5 = wave5 + cf(k, j) * cos(real(k, dp) * 2.0_dp * pi * x + pf(k, j))
    end do
  end function wave5

  real(dp) function pair5(cf, pf, x, y)
    ! The rival: a sum of two products of waves, an entangled state on two continuous coordinates.
    real(dp), intent(in) :: cf(5, 4), pf(5, 4), x, y
    pair5 = wave5(cf, pf, 1, x) * wave5(cf, pf, 2, y) + wave5(cf, pf, 3, x) * wave5(cf, pf, 4, y)
  end function pair5

  subroutine part_c()
    integer :: i, ninter
    real(dp) :: w1, w2, th, m1(2), m2(2), v, dd, worst, pv, pworst, vt, vback, turnworst, cworst
    worst = 0.0_dp; pworst = -1.0_dp; ninter = 0; cworst = 0.0_dp
    do i = 1, 400
      w1 = rnd(); w2 = 1.0_dp - w1; th = pi * rnd()
      m1 = [1.0_dp, 0.0_dp]; m2 = [cos(th), sin(th)]
      call fringe(w1, w2, m1, m2, v)
      dd = best_guess(w1, w2, m1, m2)
      worst = max(worst, abs(dd * dd + v * v - 1.0_dp))
      cworst = max(cworst, abs(v - 2.0_dp * sqrt(w1 * w2) * abs(cos(th))))
      pv = (w1 - w2) ** 2 + v * v; pworst = max(pworst, pv)
      if (v > 0.05_dp .and. v < 0.95_dp .and. dd > 0.05_dp .and. dd < 0.95_dp) ninter = ninter + 1
    end do
    write (*, '(a, es9.2, a, i0, a)') '  400 random records: largest |D^2 + V^2 - 1| ', worst, '; ', ninter, &
      ' of 400 strictly between wave and particle'
    write (*, '(a, es9.2)') '  the same records: largest |contrast of the counts - 2 sqrt(w1 w2) |c|| ', cworst
    call check(worst < 1.0e-9_dp .and. ninter > 100 .and. cworst < 1.0e-9_dp, &
      'C1 duality is one circle: D^2 + V^2 = 1, and most records sit between the two ends')
    write (*, '(a, f10.7)') '  largest P^2 + V^2 over the same records ', pworst
    call check(pworst <= 1.0_dp + 1.0e-9_dp, 'C2 predictability and fringe share the circle: P^2 + V^2 <= 1')
    turnworst = 0.0_dp
    do i = 0, 90
      th = pi / 2.0_dp * real(i, dp) / 90.0_dp
      call fringe(0.5_dp, 0.5_dp, [1.0_dp, 0.0_dp], [cos(th), sin(th)], vt)
      turnworst = max(turnworst, abs(vt - abs(cos(th))))
    end do
    call fringe(0.5_dp, 0.5_dp, [1.0_dp, 0.0_dp], [1.0_dp, 0.0_dp], vback)
    write (*, '(a, es9.2, a, f10.7)') '  a record made by turning the marker: largest |V - |cos th|| ', turnworst, &
      '; turned back, V = ', vback
    call check(turnworst < 1.0e-6_dp .and. abs(vback - 1.0_dp) < 1.0e-12_dp, &
      'C3 a turn of the marker, reversible and releasing nothing, dims the fringe; turning back restores it')
    call part_c456()
  end subroutine part_c

  subroutine part_c456()
    integer :: i, k
    real(dp) :: a, b, d, ang, cc, ss, mg, bound, worst, best, gap, w1, w2, phi, cr, ci, sv, v, dd, cworst, pworst
    complex(dp) :: m1(2), m2(2), amp(2)
    real(dp) :: cmax, cmin, cnt
    ! C4: margins of guessing by a registration along (cos ang, sin ang), against tr^2 - 4 det; and the best of a scan.
    worst = -1.0e30_dp; gap = 0.0_dp
    do i = 1, 100000
      a = 2.0_dp * rnd() - 1.0_dp; b = 2.0_dp * rnd() - 1.0_dp; d = 2.0_dp * rnd() - 1.0_dp
      ang = 2.0_dp * pi * rnd(); cc = cos(ang); ss = sin(ang)
      mg = 2.0_dp * (a * cc * cc + 2.0_dp * b * cc * ss + d * ss * ss) - (a + d)
      bound = (a + d) ** 2 - 4.0_dp * (a * d - b * b)
      worst = max(worst, mg * mg - bound)
      if (i <= 200) then
        best = 0.0_dp
        do k = 0, 200000
          ang = pi * real(k, dp) / 200000.0_dp; cc = cos(ang); ss = sin(ang)
          mg = 2.0_dp * (a * cc * cc + 2.0_dp * b * cc * ss + d * ss * ss) - (a + d)
          best = max(best, mg * mg)
        end do
        gap = max(gap, (bound - best) / max(bound, 1.0e-12_dp))
      end if
    end do
    write (*, '(a, es10.2, a, es9.2)') '  marker registrations, 100000 random: largest margin^2 - (tr^2 - 4 det) ', worst, &
      '; best of a scan short of the bound by at most ', gap
    call check(worst <= 1.0e-12_dp .and. gap < 1.0e-8_dp, &
      'C4 no registration of the marker guesses the path better than the trace norm, and the best reaches it')
    ! C5: markers whose overlap carries a phase. V from the counts with complex amplitudes; D by scanning registrations
    ! of the marker over the whole sphere of complex directions. Tolerance 1e-8: the 72000-step phase grid reads the
    ! fringe's extremes to V (2 pi / 72000)^2 / 8, about 1e-9, and D^2 + V^2 carries it twice.
    cworst = 0.0_dp
    do i = 1, 60
      w1 = rnd(); w2 = 1.0_dp - w1
      cr = 2.0_dp * rnd() - 1.0_dp; ci = 2.0_dp * rnd() - 1.0_dp; sv = rnd()
      cc = sqrt(cr * cr + ci * ci + sv * sv); cr = cr / cc; ci = ci / cc; sv = sv / cc
      m1 = [(1.0_dp, 0.0_dp), (0.0_dp, 0.0_dp)]; m2 = [cmplx(cr, ci, dp), cmplx(sv, 0.0_dp, dp)]
      cmax = -1.0_dp; cmin = 1.0e30_dp
      do k = 0, 72000
        phi = 2.0_dp * pi * real(k, dp) / 72000.0_dp
        amp = sqrt(w1) * m1 + exp(cmplx(0.0_dp, phi, dp)) * sqrt(w2) * m2
        cnt = sum(abs(amp) ** 2); cmax = max(cmax, cnt); cmin = min(cmin, cnt)
      end do
      v = (cmax - cmin) / (cmax + cmin)
      dd = guess_complex(w1, w2, m1, m2)
      cworst = max(cworst, abs(dd * dd + v * v - 1.0_dp))
    end do
    write (*, '(a, es9.2)') '  60 markers with a phase on the overlap: largest |D^2 + V^2 - 1| ', cworst
    call check(cworst < 1.0e-8_dp, 'C5 the circle holds when the overlap carries a phase')
    ! C6: the path registration against the relative phase.
    pworst = 0.0_dp
    do i = 1, 100000
      w2 = rnd(); phi = 2.0_dp * pi * rnd()
      pworst = max(pworst, abs(abs(sqrt(w2) * exp(cmplx(0.0_dp, phi, dp))) ** 2 - w2))
    end do
    write (*, '(a, es9.2)') '  path registration at 100000 random phases: largest change of its frequency ', pworst
    call check(pworst < 1.0e-14_dp, 'C6 a registration on the paths themselves does not read the relative phase')
  end subroutine part_c456

  real(dp) function guess_complex(w1, w2, m1, m2)
    ! Best margin of guessing the path from a registration of the marker along e = cos t b1 + exp(i u) sin t b2,
    ! scanned and refined over the sphere of complex directions in two charts: b = the standard pair, and b = the
    ! diagonal pair. Each chart is singular at its own poles, where u is not read; no direction is a pole of both, so
    ! the larger of the two refined maxima is never lost to a coordinate singularity.
    real(dp), intent(in) :: w1, w2
    complex(dp), intent(in) :: m1(2), m2(2)
    integer :: j, k, pass, chart
    real(dp) :: t, u, sc, best, cbest, tb, ub, tlo, thi, ulo, uhi, wt, wu, r2
    complex(dp) :: b1(2), b2(2)
    r2 = 1.0_dp / sqrt(2.0_dp); best = -1.0e30_dp
    do chart = 1, 2
      if (chart == 1) then
        b1 = [(1.0_dp, 0.0_dp), (0.0_dp, 0.0_dp)]; b2 = [(0.0_dp, 0.0_dp), (1.0_dp, 0.0_dp)]
      else
        b1 = [cmplx(r2, 0.0_dp, dp), cmplx(r2, 0.0_dp, dp)]; b2 = [cmplx(r2, 0.0_dp, dp), cmplx(-r2, 0.0_dp, dp)]
      end if
      cbest = -1.0e30_dp; tb = 0.0_dp; ub = 0.0_dp
      tlo = 0.0_dp; thi = pi / 2.0_dp; ulo = 0.0_dp; uhi = 2.0_dp * pi
      do pass = 1, 5
        do j = 0, 300
          t = tlo + (thi - tlo) * real(j, dp) / 300.0_dp
          do k = 0, 300
            u = ulo + (uhi - ulo) * real(k, dp) / 300.0_dp
            sc = score_cplx(w1, w2, m1, m2, cos(t) * b1 + exp(cmplx(0.0_dp, u, dp)) * sin(t) * b2)
            if (sc > cbest) then
              cbest = sc; tb = t; ub = u
            end if
          end do
        end do
        wt = (thi - tlo) / 30.0_dp; wu = (uhi - ulo) / 30.0_dp
        tlo = tb - wt; thi = tb + wt; ulo = ub - wu; uhi = ub + wu
      end do
      best = max(best, cbest)
    end do
    guess_complex = best
  end function guess_complex

  real(dp) function score_cplx(w1, w2, m1, m2, e)
    ! Margin of guessing path 1 on e and path 2 on the perpendicular outcome: P(1, e) + P(2, not e) - P(1, not e)
    ! - P(2, e), each P read as a weight times the squared modulus of a complex overlap.
    real(dp), intent(in) :: w1, w2
    complex(dp), intent(in) :: m1(2), m2(2), e(2)
    real(dp) :: p1e, p2e
    p1e = w1 * abs(dot_product(e, m1)) ** 2; p2e = w2 * abs(dot_product(e, m2)) ** 2
    score_cplx = p1e + (w2 - p2e) - (w1 - p1e) - p2e
  end function score_cplx

  subroutine part_d()
    integer :: i, k, nflip, nspace, ntime, ntflip, na, nb, nfast
    real(dp) :: t, x, u, tb, x1, y1, cxy, pa, pab, fa(2, 2), fb(2, 2), ex(2, 2), dev, sig, marg, umax, need
    integer :: a, b, n
    ! A pair apart in space is reversed by any frame faster than t/|x| toward it. The grid of speeds ends at umax, so a
    ! pair whose reversal speed is above umax is counted apart: it needs a faster frame, not a different law.
    nflip = 0; nspace = 0; ntime = 0; ntflip = 0; nfast = 0
    umax = -0.9995_dp + 1.999_dp * 1999.0_dp / 2000.0_dp
    do i = 1, 10000
      t = rnd(); x = 2.0_dp * rnd() - 1.0_dp
      if (abs(x) > t) then
        nspace = nspace + 1
        need = t / abs(x)
        if (need >= umax) nfast = nfast + 1
        do k = 1, 1999
          u = -0.9995_dp + 1.999_dp * real(k, dp) / 2000.0_dp
          tb = (t - u * x) / sqrt(1.0_dp - u * u)
          if (tb < 0.0_dp) then
            nflip = nflip + 1; exit
          end if
        end do
      else
        ntime = ntime + 1
        do k = 1, 1999
          u = -0.9995_dp + 1.999_dp * real(k, dp) / 2000.0_dp
          tb = (t - u * x) / sqrt(1.0_dp - u * u)
          if (tb < 0.0_dp) then
            ntflip = ntflip + 1; exit
          end if
        end do
      end if
    end do
    write (*, '(a, i0, a, i0, a, i0, a, i0)') '  pairs apart in space: ', nflip, ' of ', nspace, &
      ' reversed by some frame; pairs apart in time: ', ntflip, ' of ', ntime
    write (*, '(a, i0, a, f10.7)') '  pairs apart in space not reversed on the grid, each needing a speed above its largest: ', &
      nfast, '; largest speed on the grid ', umax
    call check(nflip + nfast == nspace .and. ntflip == 0, &
      'D1 every frame orders a time-like pair one way; a space-like pair is ordered both ways')
    x1 = 0.3_dp; y1 = 1.1_dp; cxy = cos(x1 - y1); n = 1000000
    fa = 0.0_dp; fb = 0.0_dp
    do i = 1, n
      ! collapse first at the near side
      if (rnd() < 0.5_dp) then
        a = 1
      else
        a = -1
      end if
      pab = (1.0_dp + real(a, dp) * cxy) / 2.0_dp
      if (rnd() < pab) then
        b = 1
      else
        b = -1
      end if
      na = (3 - a) / 2; nb = (3 - b) / 2; fa(na, nb) = fa(na, nb) + 1.0_dp
      ! collapse first at the far side
      if (rnd() < 0.5_dp) then
        b = 1
      else
        b = -1
      end if
      pa = (1.0_dp + real(b, dp) * cxy) / 2.0_dp
      if (rnd() < pa) then
        a = 1
      else
        a = -1
      end if
      na = (3 - a) / 2; nb = (3 - b) / 2; fb(na, nb) = fb(na, nb) + 1.0_dp
    end do
    fa = fa / real(n, dp); fb = fb / real(n, dp)
    do a = 1, 2
      do b = 1, 2
        ex(a, b) = (1.0_dp + real(3 - 2 * a, dp) * real(3 - 2 * b, dp) * cxy) / 4.0_dp
      end do
    end do
    dev = max(maxval(abs(fa - ex)), maxval(abs(fb - ex))); sig = 5.0_dp * sqrt(0.25_dp / real(n, dp))
    marg = max(abs(fa(1, 1) + fa(1, 2) - 0.5_dp), abs(fb(1, 1) + fb(1, 2) - 0.5_dp))
    write (*, '(a, es9.2, a, es9.2, a, es9.2)') '  joint table, 1000000 pairs, either collapse order: largest deviation ', &
      dev, ' (five sigma ', sig, '); near marginal off one half by ', marg
    call check(dev < sig .and. marg < sig, &
      'D2 both collapse orders draw one table, and the near count does not see the far setting')
    call part_d3()
    call part_d4()
  end subroutine part_d

  subroutine part_d3()
    ! A random joint table of three near outcomes and four far outcomes, unequal marginals. 1000000 pairs drawn near side
    ! first (marginal, then conditional) and as many far side first; both frequency tables against the table.
    integer :: i, ia, ib, n
    real(dp) :: tab(3, 4), pa(3), pb(4), fa(3, 4), fb(3, 4), dev, sig, s
    s = 0.0_dp
    do ia = 1, 3
      do ib = 1, 4
        tab(ia, ib) = rnd() ** 2 + 0.01_dp; s = s + tab(ia, ib)
      end do
    end do
    tab = tab / s; pa = sum(tab, dim=2); pb = sum(tab, dim=1); n = 1000000; fa = 0.0_dp; fb = 0.0_dp
    do i = 1, n
      ia = draw_index(pa); ib = draw_index(tab(ia, :) / pa(ia)); fa(ia, ib) = fa(ia, ib) + 1.0_dp
      ib = draw_index(pb); ia = draw_index(tab(:, ib) / pb(ib)); fb(ia, ib) = fb(ia, ib) + 1.0_dp
    end do
    fa = fa / real(n, dp); fb = fb / real(n, dp)
    dev = max(maxval(abs(fa - tab)), maxval(abs(fb - tab))); sig = 5.0_dp * sqrt(0.25_dp / real(n, dp))
    write (*, '(a, f7.4, a, f7.4, a, es9.2, a, es9.2, a)') '  a 3 by 4 joint table, marginals from ', minval(pa), ' to ', &
      maxval(pa), ': both collapse orders within ', dev, ' of it (five sigma ', sig, ')'
    call check(dev < sig .and. abs(maxval(pa) - minval(pa)) > 0.01_dp, &
      'D3 every joint table, unequal marginals included, is drawn the same by both collapse orders')
  end subroutine part_d3

  subroutine part_d4()
    ! The pair of B, psi_00 = psi_11 = 1/sqrt 2, registered near along the direction at angle al (outcome +1, and -1
    ! along its perpendicular) and far at angle be, for 1000 random angles. Each cell is the squared amplitude of the
    ! pair of directions in the state, summed over the four components; it is set against (1 + ab cos(x - y))/4 at the
    ! settings x = 2 al, y = 2 be, and against the rival of the opposite sign, (1 - ab cos(x - y))/4.
    integer :: i, ia, ib, j, k
    real(dp) :: al, be, psi(2, 2), u(2, 2), v(2, 2), amp, pr, dev, rdev, cdev, cr, sa, sb
    psi = 0.0_dp; psi(1, 1) = 1.0_dp / sqrt(2.0_dp); psi(2, 2) = 1.0_dp / sqrt(2.0_dp)
    dev = 0.0_dp; rdev = 0.0_dp; cdev = 0.0_dp
    do i = 1, 1000
      al = 2.0_dp * pi * rnd(); be = 2.0_dp * pi * rnd()
      u(:, 1) = [cos(al), sin(al)]; u(:, 2) = [-sin(al), cos(al)]
      v(:, 1) = [cos(be), sin(be)]; v(:, 2) = [-sin(be), cos(be)]
      cr = 0.0_dp
      do ia = 1, 2
        do ib = 1, 2
          amp = 0.0_dp
          do j = 1, 2
            do k = 1, 2
              amp = amp + u(j, ia) * v(k, ib) * psi(j, k)
            end do
          end do
          pr = amp ** 2; sa = real(3 - 2 * ia, dp); sb = real(3 - 2 * ib, dp)
          dev = max(dev, abs(pr - (1.0_dp + sa * sb * cos(2.0_dp * al - 2.0_dp * be)) / 4.0_dp))
          rdev = max(rdev, abs(pr - (1.0_dp - sa * sb * cos(2.0_dp * al - 2.0_dp * be)) / 4.0_dp))
          cr = cr + sa * sb * pr
        end do
      end do
      cdev = max(cdev, abs(cr - cos(2.0_dp * al - 2.0_dp * be)))
    end do
    write (*, '(a, es9.2, a, es9.2, a, f8.5)') '  the pair registered at 1000 random angles: table off (1 + ab cos)/4 by ', &
      dev, '; correlation off cos(x - y) by ', cdev, '; the opposite sign (the rival) off by ', rdev
    call check(dev < 1.0e-15_dp .and. cdev < 1.0e-14_dp .and. rdev > 0.4_dp, &
      'D4 the pair, registered, draws the joint table with correlation cos(x - y); the opposite sign fails')
  end subroutine part_d4

  integer function draw_index(pr)
    ! One draw from a finite distribution pr by its running sum.
    real(dp), intent(in) :: pr(:)
    real(dp) :: r, acc
    integer :: j
    r = rnd(); acc = 0.0_dp; draw_index = size(pr)
    do j = 1, size(pr)
      acc = acc + pr(j)
      if (r < acc) then
        draw_index = j; return
      end if
    end do
  end function draw_index

  subroutine part_e()
    integer :: i, k
    real(dp) :: w1, w2, a1, a2, th, phi, m1(2), m2(2), uu(2), vv(2), worst, s1, s2, tot, sumsub, flat, vsub, &
      smax, smin, cmax, cmin, c
    complex(dp) :: ph
    worst = 0.0_dp
    do i = 1, 2000
      w1 = rnd(); w2 = 1.0_dp - w1; a1 = 2.0_dp * pi * rnd(); a2 = 2.0_dp * pi * rnd(); th = 2.0_dp * pi * rnd()
      m1 = [cos(a1), sin(a1)]; m2 = [cos(a2), sin(a2)]
      uu = [cos(th), sin(th)]; vv = [-sin(th), cos(th)]
      do k = 0, 36
        phi = 2.0_dp * pi * real(k, dp) / 36.0_dp; ph = exp(cmplx(0.0_dp, phi, dp))
        s1 = abs(sqrt(w1) * dot_product(uu, m1) + ph * sqrt(w2) * dot_product(uu, m2)) ** 2
        s2 = abs(sqrt(w1) * dot_product(vv, m1) + ph * sqrt(w2) * dot_product(vv, m2)) ** 2
        tot = sum(abs(sqrt(w1) * m1 + ph * sqrt(w2) * m2) ** 2)
        worst = max(worst, abs(s1 + s2 - tot))
      end do
    end do
    write (*, '(a, es9.2)') '  2000 records, later registrations at random angles: largest |sorted sum - unsorted| ', worst
    call check(worst < 1.0e-14_dp, 'E1 a later registration sorts the counts and moves no total')
    m1 = [1.0_dp, 0.0_dp]; m2 = [0.0_dp, 1.0_dp]; c = 1.0_dp / sqrt(2.0_dp)
    uu = [c, c]; vv = [-c, c]
    smax = -1.0_dp; smin = 1.0e30_dp; cmax = -1.0_dp; cmin = 1.0e30_dp; flat = 0.0_dp; sumsub = 0.0_dp
    do k = 0, 3600
      phi = 2.0_dp * pi * real(k, dp) / 3600.0_dp; ph = exp(cmplx(0.0_dp, phi, dp))
      s1 = abs(sqrt(0.5_dp) * dot_product(uu, m1) + ph * sqrt(0.5_dp) * dot_product(uu, m2)) ** 2
      s2 = abs(sqrt(0.5_dp) * dot_product(vv, m1) + ph * sqrt(0.5_dp) * dot_product(vv, m2)) ** 2
      tot = sum(abs(sqrt(0.5_dp) * m1 + ph * sqrt(0.5_dp) * m2) ** 2)
      flat = max(flat, abs(tot - 1.0_dp)); smax = max(smax, s1); smin = min(smin, s1)
      cmax = max(cmax, s2); cmin = min(cmin, s2); sumsub = max(sumsub, abs(s1 + s2 - tot))
      if (k == 0) write (*, '(a, f8.5, a, f8.5)') '    at phase 0 the subsets count ', s1, ' and ', s2
    end do
    vsub = (smax - smin) / (smax + smin)
    write (*, '(a, es9.2, a, f8.5, a, f8.5)') '  perpendicular markers: total off flat by ', flat, &
      '; diagonal subset visibility ', vsub, ' and ', (cmax - cmin) / (cmax + cmin)
    call check(flat < 1.0e-14_dp .and. abs(vsub - 1.0_dp) < 1.0e-9_dp .and. sumsub < 1.0e-14_dp, &
      'E2 the total is flat; the erased subsets carry whole fringes of opposite sign that sum to it')
    call part_e3()
  end subroutine part_e

  subroutine part_e3()
    ! Perpendicular markers at 200 random unequal weights, registered later along the diagonals: the contrast of each
    ! subset, (max - min)/(max + min) over 3600 phases, against 2 sqrt(w1 w2); the rival is a whole fringe, contrast 1.
    integer :: i, k
    real(dp) :: w1, w2, phi, s1, s2, smax, smin, cmax, cmin, dev, least, c
    complex(dp) :: ph
    c = 1.0_dp / sqrt(2.0_dp); dev = 0.0_dp; least = 1.0_dp
    do i = 1, 200
      w1 = 0.05_dp + 0.9_dp * rnd(); w2 = 1.0_dp - w1
      smax = -1.0_dp; smin = 1.0e30_dp; cmax = -1.0_dp; cmin = 1.0e30_dp
      do k = 0, 3600
        phi = 2.0_dp * pi * real(k, dp) / 3600.0_dp; ph = exp(cmplx(0.0_dp, phi, dp))
        s1 = abs(sqrt(w1) * c + ph * sqrt(w2) * c) ** 2
        s2 = abs(sqrt(w1) * (-c) + ph * sqrt(w2) * c) ** 2
        smax = max(smax, s1); smin = min(smin, s1); cmax = max(cmax, s2); cmin = min(cmin, s2)
      end do
      dev = max(dev, abs((smax - smin) / (smax + smin) - 2.0_dp * sqrt(w1 * w2)), &
        abs((cmax - cmin) / (cmax + cmin) - 2.0_dp * sqrt(w1 * w2)))
      least = min(least, (smax - smin) / (smax + smin))
    end do
    write (*, '(a, es9.2, a, f8.5)') '  200 unequal weights, erased subsets: contrast off 2 sqrt(w1 w2) by ', dev, &
      '; least contrast ', least
    call check(dev < 1.0e-12_dp .and. least < 0.9_dp, &
      'E3 each erased subset has the contrast of the weights, whole only at equal weights')
    call part_e4()
  end subroutine part_e3

  subroutine part_e4()
    ! 200 random unequal weights, perpendicular markers registered later along the direction at angle th with
    ! tan^2 th = w1/w2 instead of the diagonals: the first subset's contrast over 3600 phases, against one, a whole
    ! fringe; the total, summed over both subsets, against the flat count.
    integer :: i, k
    real(dp) :: w1, w2, th, phi, s1, s2, smax, smin, least, flat, x1, x2, y1, y2
    complex(dp) :: ph
    least = 2.0_dp; flat = 0.0_dp
    do i = 1, 200
      w1 = 0.05_dp + 0.9_dp * rnd(); w2 = 1.0_dp - w1; th = atan(sqrt(w1 / w2))
      x1 = cos(th); x2 = sin(th); y1 = -sin(th); y2 = cos(th)
      smax = -1.0_dp; smin = 1.0e30_dp
      do k = 0, 3600
        phi = 2.0_dp * pi * real(k, dp) / 3600.0_dp; ph = exp(cmplx(0.0_dp, phi, dp))
        s1 = abs(sqrt(w1) * x1 + ph * sqrt(w2) * x2) ** 2
        s2 = abs(sqrt(w1) * y1 + ph * sqrt(w2) * y2) ** 2
        smax = max(smax, s1); smin = min(smin, s1); flat = max(flat, abs(s1 + s2 - 1.0_dp))
      end do
      least = min(least, (smax - smin) / (smax + smin))
    end do
    write (*, '(a, f13.10, a, es9.2)') '  200 unequal weights, registered at tan^2 th = w1/w2: ' // &
      'least contrast of the first subset ', least, '; total off flat by ', flat
    call check(least > 1.0_dp - 1.0e-12_dp .and. flat < 1.0e-14_dp, &
      'E4 a later registration at the right angle makes a whole fringe at any weights, and the total stays flat')
    call part_e5()
  end subroutine part_e4

  subroutine part_e5()
    ! Complex markers and a complex later registration. 2000 records: random weights, markers m and n with random
    ! complex components, a later direction u with random complex components, and its partner v built by removing
    ! from a second random complex vector its projection on u (Gram-Schmidt, not the partner formula of the kernel).
    ! The two subset counts, each the squared size of sqrt(w1) <u,m> + e^{i phi} sqrt(w2) <u,n>, summed, against the
    ! unsorted count, the squared length of sqrt(w1) m + e^{i phi} sqrt(w2) n. The rival is a second direction that is
    ! not perpendicular to u: its sum moves. RISK: an independent stream of the generator, saved and restored, so that
    ! every figure printed after this check is the figure printed before it was added.
    integer :: i, k
    integer(8) :: keep
    real(dp) :: w1, w2, phi, s1, s2, sr, tot, worst, rival
    complex(dp) :: m(2), n(2), u(2), v(2), r(2), ph
    keep = seed; seed = 20261129_8; worst = 0.0_dp; rival = 0.0_dp
    do i = 1, 2000
      w1 = rnd(); w2 = 1.0_dp - w1
      m = [crnd(), crnd()]; m = m / sqrt(sum(abs(m) ** 2))
      n = [crnd(), crnd()]; n = n / sqrt(sum(abs(n) ** 2))
      u = [crnd(), crnd()]; u = u / sqrt(sum(abs(u) ** 2))
      r = [crnd(), crnd()]; v = r - dot_product(u, r) * u; v = v / sqrt(sum(abs(v) ** 2))
      r = r / sqrt(sum(abs(r) ** 2))
      do k = 0, 36
        phi = 2.0_dp * pi * real(k, dp) / 36.0_dp; ph = exp(cmplx(0.0_dp, phi, dp))
        s1 = abs(sqrt(w1) * dot_product(u, m) + ph * sqrt(w2) * dot_product(u, n)) ** 2
        s2 = abs(sqrt(w1) * dot_product(v, m) + ph * sqrt(w2) * dot_product(v, n)) ** 2
        sr = abs(sqrt(w1) * dot_product(r, m) + ph * sqrt(w2) * dot_product(r, n)) ** 2
        tot = sum(abs(sqrt(w1) * m + ph * sqrt(w2) * n) ** 2)
        worst = max(worst, abs(s1 + s2 - tot)); rival = max(rival, abs(s1 + sr - tot))
      end do
    end do
    seed = keep
    write (*, '(a, es9.2, a, f8.5)') '  2000 complex records, complex later registrations: largest |sorted sum - ' // &
      'unsorted| ', worst, '; rival, a direction not perpendicular, off by ', rival
    call check(worst < 1.0e-14_dp .and. rival > 0.1_dp, &
      'E5 a later registration along complex directions sorts complex markers and moves no total')
  end subroutine part_e5

  subroutine part_f()
    real(dp) :: e0(4), e1(4), f0(4), f1(4), psi(4), out(4), ov0, ov1, uu(4, 4)
    integer :: i, j
    ! basis |path, marker>: 1 = |0,r>, 2 = |0,r'>, 3 = |1,r>, 4 = |1,r'>; the law copies the path into the marker
    uu = 0.0_dp; uu(1, 1) = 1.0_dp; uu(2, 2) = 1.0_dp; uu(4, 3) = 1.0_dp; uu(3, 4) = 1.0_dp
    e0 = [1.0_dp, 0.0_dp, 0.0_dp, 0.0_dp]; e1 = [0.0_dp, 0.0_dp, 1.0_dp, 0.0_dp]
    f0 = matmul(uu, e0); f1 = matmul(uu, e1)
    psi = (e0 + e1) / sqrt(2.0_dp); out = matmul(uu, psi)
    ov0 = dot_product(f0, out) ** 2; ov1 = dot_product(f1, out) ** 2
    write (*, '(a, f8.5, a, f8.5, a, es9.2)') '  the law on the sum of the paths: squared overlap with record one ', ov0, &
      ', with record two ', ov1, '; reversible, |U^T U - 1| ', &
      maxval(abs(matmul(transpose(uu), uu) - reshape([((merge(1.0_dp, 0.0_dp, i == j), i = 1, 4), j = 1, 4)], [4, 4])))
    call check(abs(ov0 - 0.5_dp) < 1.0e-15_dp .and. abs(ov1 - 0.5_dp) < 1.0e-15_dp, &
      'F1 the law writes both records at once and yields neither outcome alone')
    write (*, '(a, f8.5, a, f8.5)') '  after the record, the two outcomes keep the frequencies ', &
      out(1) ** 2 + out(2) ** 2, ' and ', out(3) ** 2 + out(4) ** 2
    call check(abs(out(1) ** 2 + out(2) ** 2 - 0.5_dp) < 1.0e-15_dp .and. abs(out(3) ** 2 + out(4) ** 2 - 0.5_dp) &
      < 1.0e-15_dp, 'F2 decoherence chooses no outcome: both remain at their own frequency')
  end subroutine part_f

  subroutine part_g()
    integer :: j, k, m
    real(dp) :: p(20), inten(20), tr, p1, p2, p12, alpha, amin, s, pb1, pb2
    ! n quanta enter one port of a beam splitter of transmission t^2 = 1/2: the creation operator becomes
    ! t a1+ + r a2+, so the state is (t a1+ + r a2+)^n |0> / sqrt(n!); expanded binomially, the amplitude of
    ! k quanta at detector one and n - k at detector two is C(n, k) t^k r^(n-k) sqrt(k! (n-k)!) / sqrt(n!).
    ! Both detectors fire with probability one less the two ways all quanta go one way.
    pb1 = both_fire(1); pb2 = both_fire(2)
    write (*, '(a, es9.2, a, f8.5)') '  one quantum at a beam splitter: both detectors fire with probability ', pb1, &
      '; two quanta (the rival): ', pb2
    amin = 1.0e30_dp
    do j = 1, 1000
      m = 2 + int(18.0_dp * rnd()); s = 0.0_dp
      do k = 1, m
        p(k) = rnd(); inten(k) = 5.0_dp * rnd() ** 3; s = s + p(k)
      end do
      p(1:m) = p(1:m) / s; tr = rnd()
      p1 = tr * sum(p(1:m) * inten(1:m)); p2 = (1.0_dp - tr) * sum(p(1:m) * inten(1:m))
      p12 = tr * (1.0_dp - tr) * sum(p(1:m) * inten(1:m) ** 2)
      alpha = p12 / (p1 * p2); amin = min(amin, alpha)
    end do
    write (*, '(a, f10.6)') '  1000 classical waves of random intensity: least anticorrelation parameter ', amin
    call check(pb1 < 1.0e-15_dp .and. abs(pb2 - 0.5_dp) < 1.0e-12_dp .and. amin >= 1.0_dp - 1.0e-12_dp, &
      'G1 one quantum registers once; every classical wave fires both detectors at least as often as chance')
    call part_g2()
  end subroutine part_g

  subroutine part_g2()
    ! Thermal light: intensity of exponential distribution, density exp(-I) on [0, infinity), no bound. Its mean and mean
    ! square by Simpson's rule on [0, 80] with 800000 intervals (the tail beyond 80 weighs below 1e-30); the parameter
    ! alpha = <I^2>/<I>^2 against two, its value, and against one, the least a classical wave allows. The rival is one
    ! quantum, whose joint firing is zero.
    integer :: k, nq
    real(dp) :: h, x, wq, m0, m1, m2, alpha
    nq = 800000; h = 80.0_dp / real(nq, dp); m0 = 0.0_dp; m1 = 0.0_dp; m2 = 0.0_dp
    do k = 0, nq
      x = h * real(k, dp)
      if (k == 0 .or. k == nq) then
        wq = 1.0_dp
      else if (mod(k, 2) == 1) then
        wq = 4.0_dp
      else
        wq = 2.0_dp
      end if
      m0 = m0 + wq * exp(-x); m1 = m1 + wq * x * exp(-x); m2 = m2 + wq * x * x * exp(-x)
    end do
    m0 = m0 * h / 3.0_dp; m1 = m1 * h / 3.0_dp; m2 = m2 * h / 3.0_dp; alpha = m2 / m1 ** 2
    write (*, '(a, f12.9, a, f12.9, a, es9.2)') '  thermal light, intensity unbounded: total weight ', m0, &
      '; anticorrelation parameter ', alpha, '; one quantum (the rival) ', both_fire(1)
    call check(abs(m0 - 1.0_dp) < 1.0e-12_dp .and. abs(alpha - 2.0_dp) < 1.0e-9_dp .and. alpha >= 1.0_dp .and. &
      both_fire(1) < 1.0e-15_dp, 'G2 a classical wave of unbounded intensity fires both detectors, twice as often as chance')
  end subroutine part_g2

  real(dp) function both_fire(n)
    ! The probability that both detectors fire when n quanta enter, from the binomial expansion of the state.
    integer, intent(in) :: n
    integer :: k
    real(dp) :: t, r, amp, total, ends
    t = sqrt(0.5_dp); r = sqrt(0.5_dp); total = 0.0_dp; ends = 0.0_dp
    do k = 0, n
      amp = binom(n, k) * t ** k * r ** (n - k) * sqrt(fact(k) * fact(n - k) / fact(n))
      total = total + amp ** 2
      if (k == 0 .or. k == n) ends = ends + amp ** 2
    end do
    both_fire = abs(total - ends)
  end function both_fire

  real(dp) function fact(k)
    integer, intent(in) :: k
    integer :: j
    fact = 1.0_dp
    do j = 2, k
      fact = fact * real(j, dp)
    end do
  end function fact

  real(dp) function binom(n, k)
    integer, intent(in) :: n, k
    binom = fact(n) / (fact(k) * fact(n - k))
  end function binom

  subroutine part_h()
    integer :: a, ap, b, bp, i, n, nmid
    real(dp) :: s, smax, x, xp, y, yp, best, w1, x1, x2, xr, mean, dmin
    smax = 0.0_dp
    do a = -1, 1, 2
      do ap = -1, 1, 2
        do b = -1, 1, 2
          do bp = -1, 1, 2
            s = real(a * b + a * bp + ap * b - ap * bp, dp); smax = max(smax, abs(s))
          end do
        end do
      end do
    end do
    best = -1.0e30_dp
    do i = 1, 1000000
      x = 2.0_dp * pi * rnd(); xp = 2.0_dp * pi * rnd(); y = 2.0_dp * pi * rnd(); yp = 2.0_dp * pi * rnd()
      best = max(best, cos(x - y) + cos(x - yp) + cos(xp - y) - cos(xp - yp))
    end do
    s = cos(0.0_dp - pi / 4.0_dp) + cos(0.0_dp + pi / 4.0_dp) + cos(pi / 2.0_dp - pi / 4.0_dp) - &
      cos(pi / 2.0_dp + pi / 4.0_dp)
    write (*, '(a, f4.1, a, f12.9, a, f12.9)') '  local tables: largest |S| ', smax, &
      '; the entangled pair at the stated settings ', s, '; best of 1000000 random settings ', best
    call check(abs(smax - 2.0_dp) < 1.0e-15_dp .and. abs(s - 2.0_dp * sqrt(2.0_dp)) < 1.0e-14_dp .and. &
      best <= 2.0_dp * sqrt(2.0_dp) + 1.0e-12_dp .and. best > 2.82_dp, &
      'H1 local tables stop at 2; the pair reaches 2 sqrt 2 and no setting passes it')
    w1 = 0.5_dp; x1 = -1.0_dp; x2 = 1.0_dp; mean = w1 * x1 + (1.0_dp - w1) * x2; n = 100000; nmid = 0; dmin = 1.0e30_dp
    do i = 1, n
      if (rnd() < w1) then
        xr = x1
      else
        xr = x2
      end if
      dmin = min(dmin, abs(xr - mean))
      if (abs(xr - mean) < 0.5_dp) nmid = nmid + 1
    end do
    write (*, '(a, f5.2, a, i0, a, i0, a, f5.2)') '  a mass superposed at -1 and +1: the average source sits at ', mean, &
      '; registrations within 0.5 of it: ', nmid, ' of ', n, '; nearest ', dmin
    call check(nmid == 0 .and. dmin > 0.99_dp, &
      'H2 a gravity sourced by the average puts the mass where no registration finds it')
    call part_h3()
  end subroutine part_h

  subroutine part_h3()
    ! Tsirelson for every state. 200000 random states of two systems of two outcomes each, with complex amplitudes,
    ! each registered on the near side along two random directions of the sphere of complex directions and on the far
    ! side along two more: each registration is the matrix n . sigma, scored plus and minus one; the four correlations
    ! are the real expectations of the joint registrations, computed from the four amplitudes; their four-setting sum
    ! S = E(a,b) + E(a,b') + E(a',b) - E(a',b'), the last with its sign reversed, against 2 sqrt 2,
    ! and against 2, the local bound, which entangled states pass. Then 100000 random quadruples of unit vectors in six
    ! real dimensions against the same bound. RISK: an independent stream of the generator, saved and restored.
    integer :: i, j
    integer(8) :: keep
    real(dp) :: big, bigv, sv, uv(6, 4), nv(3)
    complex(dp) :: psi(0:3), op(2, 2, 4), e(4)
    keep = seed; seed = 20261130_8; big = -1.0e30_dp; bigv = -1.0e30_dp
    do i = 1, 200000
      psi = [crnd(), crnd(), crnd(), crnd()]; psi = psi / sqrt(sum(abs(psi) ** 2))
      do j = 1, 4
        nv = [2.0_dp * rnd() - 1.0_dp, 2.0_dp * rnd() - 1.0_dp, 2.0_dp * rnd() - 1.0_dp]
        nv = nv / sqrt(sum(nv ** 2))
        op(:, :, j) = reshape([cmplx(nv(3), 0.0_dp, dp), cmplx(nv(1), nv(2), dp), &
          cmplx(nv(1), -nv(2), dp), cmplx(-nv(3), 0.0_dp, dp)], [2, 2])
      end do
      e(1) = corr2(psi, op(:, :, 1), op(:, :, 3)); e(2) = corr2(psi, op(:, :, 1), op(:, :, 4))
      e(3) = corr2(psi, op(:, :, 2), op(:, :, 3)); e(4) = corr2(psi, op(:, :, 2), op(:, :, 4))
      big = max(big, real(e(1) + e(2) + e(3) - e(4), dp))
    end do
    do i = 1, 100000
      do j = 1, 4
        call random_unit6(uv(:, j))
      end do
      sv = dot_product(uv(:, 1), uv(:, 3)) + dot_product(uv(:, 1), uv(:, 4)) + dot_product(uv(:, 2), uv(:, 3)) &
        - dot_product(uv(:, 2), uv(:, 4))
      bigv = max(bigv, sv)
    end do
    seed = keep
    write (*, '(a, f12.9, a, f12.9)') '  200000 random complex states at random complex registrations: largest S ', &
      big, '; 100000 quadruples of unit vectors in six dimensions: largest S ', bigv
    call check(big <= 2.0_dp * sqrt(2.0_dp) + 1.0e-12_dp .and. big > 2.0_dp .and. &
      bigv <= 2.0_dp * sqrt(2.0_dp) + 1.0e-12_dp, &
      'H3 no state, at any registrations, passes 2 sqrt 2, and entangled states pass the local bound')
  end subroutine part_h3
  complex(dp) function corr2(psi, a, b)
    ! The expectation <psi| a (x) b |psi> of a joint registration, a on the near system, b on the far, the amplitude
    ! of near outcome i and far outcome j stored at 2 i + j.
    complex(dp), intent(in) :: psi(0:3), a(2, 2), b(2, 2)
    complex(dp) :: phi(0:3)
    integer :: i, j, k, l
    phi = (0.0_dp, 0.0_dp)
    do i = 0, 1
      do j = 0, 1
        do k = 0, 1
          do l = 0, 1
            phi(2 * i + j) = phi(2 * i + j) + a(i + 1, k + 1) * b(j + 1, l + 1) * psi(2 * k + l)
          end do
        end do
      end do
    end do
    corr2 = dot_product(psi, phi)
  end function corr2

  subroutine random_unit6(x)
    real(dp), intent(out) :: x(6)
    integer :: k
    do k = 1, 6
      x(k) = 2.0_dp * rnd() - 1.0_dp
    end do
    x = x / sqrt(sum(x ** 2))
  end subroutine random_unit6
end program quantum_mechanics_twin
```

## Appendix C · Run of Appendix B

The output of the twin, printed whole.

```text
  overall phase, 100000 random states and registrations: largest change of a frequency  6.66E-16
  PASS  A1 no registration reads the overall phase
  registrations in the plane: largest |f1 + f2 - 1|  5.55E-16; largest |f1 - cos^2(angle)|  6.66E-16
  PASS  A2 the frequencies are squared cosines of angles and sum to one
  states in the unit ball: least (1 - x^2)(1 - z^2) - y^2   1.27E-04
  PASS  A3 the product of the spreads is at least y^2: the uncertainty is the ball
  200000 products of one wave per site: best squared overlap with the pair  0.5000000; largest twist  8.33E-17; twist of the pair  0.50
  PASS  B1 no pair of single waves is the entangled pair: the best reaches one half and no more
  numbers needed, n particles on d sites: state d^n against one wave each n d
    d = 2: n = 3: 8 against 6; n = 10: 1024 against 20
    d = 3: n = 3: 27 against 9; n = 10: 59049 against 30
  PASS  B2 from three particles on, the state outgrows every assignment of one wave per particle
  waves on a continuous coordinate, 100000 quadruples of points: largest twist of a product  2.66E-15; of a sum of two products (the rival)   20.0265
  PASS  B3 in continuous space a pair of waves has no twist at any four points; an entangled state has one
  400 random records: largest |D^2 + V^2 - 1|  1.11E-15; 246 of 400 strictly between wave and particle
  the same records: largest |contrast of the counts - 2 sqrt(w1 w2) |c||  2.22E-16
  PASS  C1 duality is one circle: D^2 + V^2 = 1, and most records sit between the two ends
  largest P^2 + V^2 over the same records  1.0000000
  PASS  C2 predictability and fringe share the circle: P^2 + V^2 <= 1
  a record made by turning the marker: largest |V - |cos th||  2.22E-16; turned back, V =  1.0000000
  PASS  C3 a turn of the marker, reversible and releasing nothing, dims the fringe; turning back restores it
  marker registrations, 100000 random: largest margin^2 - (tr^2 - 4 det)  -7.39E-10; best of a scan short of the bound by at most  2.43E-10
  PASS  C4 no registration of the marker guesses the path better than the trace norm, and the best reaches it
  60 markers with a phase on the overlap: largest |D^2 + V^2 - 1|  1.53E-09
  PASS  C5 the circle holds when the overlap carries a phase
  path registration at 100000 random phases: largest change of its frequency  3.33E-16
  PASS  C6 a registration on the paths themselves does not read the relative phase
  pairs apart in space: 4955 of 4965 reversed by some frame; pairs apart in time: 0 of 5035
  pairs apart in space not reversed on the grid, each needing a speed above its largest: 10; largest speed on the grid  0.9985005
  PASS  D1 every frame orders a time-like pair one way; a space-like pair is ordered both ways
  joint table, 1000000 pairs, either collapse order: largest deviation  5.07E-04 (five sigma  2.50E-03); near marginal off one half by  4.76E-04
  PASS  D2 both collapse orders draw one table, and the near count does not see the far setting
  a 3 by 4 joint table, marginals from  0.2349 to  0.4200: both collapse orders within  1.06E-03 of it (five sigma  2.50E-03)
  PASS  D3 every joint table, unequal marginals included, is drawn the same by both collapse orders
  the pair registered at 1000 random angles: table off (1 + ab cos)/4 by  3.33E-16; correlation off cos(x - y) by  9.99E-16; the opposite sign (the rival) off by  0.49999
  PASS  D4 the pair, registered, draws the joint table with correlation cos(x - y); the opposite sign fails
  2000 records, later registrations at random angles: largest |sorted sum - unsorted|  1.78E-15
  PASS  E1 a later registration sorts the counts and moves no total
    at phase 0 the subsets count  1.00000 and  0.00000
  perpendicular markers: total off flat by  4.44E-16; diagonal subset visibility  1.00000 and  1.00000
  PASS  E2 the total is flat; the erased subsets carry whole fringes of opposite sign that sum to it
  200 unequal weights, erased subsets: contrast off 2 sqrt(w1 w2) by  2.22E-16; least contrast  0.44013
  PASS  E3 each erased subset has the contrast of the weights, whole only at equal weights
  200 unequal weights, registered at tan^2 th = w1/w2: least contrast of the first subset  1.0000000000; total off flat by  6.66E-16
  PASS  E4 a later registration at the right angle makes a whole fringe at any weights, and the total stays flat
  2000 complex records, complex later registrations: largest |sorted sum - unsorted|  7.55E-15; rival, a direction not perpendicular, off by  1.83978
  PASS  E5 a later registration along complex directions sorts complex markers and moves no total
  the law on the sum of the paths: squared overlap with record one  0.50000, with record two  0.50000; reversible, |U^T U - 1|  0.00E+00
  PASS  F1 the law writes both records at once and yields neither outcome alone
  after the record, the two outcomes keep the frequencies  0.50000 and  0.50000
  PASS  F2 decoherence chooses no outcome: both remain at their own frequency
  one quantum at a beam splitter: both detectors fire with probability  0.00E+00; two quanta (the rival):  0.50000
  1000 classical waves of random intensity: least anticorrelation parameter   1.000004
  PASS  G1 one quantum registers once; every classical wave fires both detectors at least as often as chance
  thermal light, intensity unbounded: total weight  1.000000000; anticorrelation parameter  2.000000000; one quantum (the rival)  0.00E+00
  PASS  G2 a classical wave of unbounded intensity fires both detectors, twice as often as chance
  local tables: largest |S|  2.0; the entangled pair at the stated settings  2.828427125; best of 1000000 random settings  2.827713053
  PASS  H1 local tables stop at 2; the pair reaches 2 sqrt 2 and no setting passes it
  a mass superposed at -1 and +1: the average source sits at  0.00; registrations within 0.5 of it: 0 of 100000; nearest  1.00
  PASS  H2 a gravity sourced by the average puts the mass where no registration finds it
  200000 random complex states at random complex registrations: largest S  2.733998468; 100000 quadruples of unit vectors in six dimensions: largest S  2.567652841
  PASS  H3 no state, at any registrations, passes 2 sqrt 2, and entangled states pass the local bound
checks passed: 28   failures: 0
```

## Appendix D · Provenance Trail

The theorems of this paper stand on earlier records, and all of them are public. The order of geometry before number is in the rows of 23 June and 13 July: the foundational root read geometrically, the field continuous, a particle the discretization a registration imposes on it, and the coordinate layer of 1637 laid on later. The reading of a measurement as a registration, and of a correlation as a joint registration, is in the two rows of 1 October. The heat paid when a record is erased is in the row of 11 October. Bell's bound as the whole reach of local records is in the row of 25 November, the unquantized geometry of gravity in the row of 27 November, and the bare constant that no registration reads in the first row of 29 November. The third column gives, for each row, the term of that record which is the precursor, and why the row is on the trail.

**Table D.1 · The provenance of the theorems, 2026**

| Date | Grade | Precursor term, and why it is on the trail | Record | Address |
|---|---|---|---|---|
| 24 Mar | Frame, first anchor | **three axes**: three orthogonal axes and a witness that is none of them, the frame every later row reads against | *Trisduction, A Geometric Epistemology of Absolute Convergence: three orthogonal axes converging on one proposition* | <https://trisduction.blogspot.com/2026/03/trisduction-geometric-epistemology-of.html> |
| 23 Jun | Foundation, geometry first | **the geometric mother**: the foundational root is geometric and number is read from it later; the order of Section 2 | *Geometric Mother of Mathematical Foundational Root: From Existence to the Reflective Ground* | <https://doi.org/10.5281/zenodo.20805971> |
| 13 Jul | Structural, codex | **observer-imposed discretization**: the universe one continuous field and a particle the discretization a registration imposes on it; **geometry before arithmetic**: magnitude handled as geometry long before number, the coordinate layer of 1637 laid on later; the reading of Sections 1 and 3 | *The Master Codex, edition 1.8.1: the continuous field, the discretization a registration imposes, and geometry before arithmetic* | <https://github.com/1000sapients/Trisduction/commit/5651712> |
| 01 Oct | Draft, the measurement | **the measurement is the registration**: decoherence keeps the populations and loses the phase, and complementarity is the positivity of the state; the forerunner of Sections 4 and 7 | *The Measurement Is the Registration, edition 1.0.0, draft* | <https://github.com/1000sapients/Trisduction/commit/3d4325e> |
| 01 Oct | Draft, the correlation | **the joint registration**: the correlation lives in the joint table of the two sides and in neither alone; the forerunner of Sections 5 and 9 | *The Correlation Lives in the Joint Registration, edition 1.0.0, draft* | <https://github.com/1000sapients/Trisduction/commit/b2ac312> |
| 11 Oct | Lean | **least erasure**: the heat a degree of freedom pays when a record is erased; the heat of Section 4, paid at erasure and not at writing | *Least_Erasure_from_DoF_Heat_v2_0_1.lean: the heat bound of erasure, compiled* | <https://github.com/1000sapients/Trisduction/commit/85cd69e> |
| 25 Nov | Theorem, the correlation | **the whole reach of local records**: Bell's bound reached by local tables and by nothing more, no signal, and the outcome one keyed bit; carried in Section 9 | *Quantum Correlation as a New Mathematical Theorem, edition 2.0.0* | <https://github.com/1000sapients/Trisduction/commit/bedf57d> |
| 27 Nov | Theorem, deposited | **no quanta of gravity's wave**: the geometry a reading with no partner, so the wave of gravity has no quanta; the gravity of Section 9 | *Gravity and Quantum Gravity as a Machine-Checked Mathematical Theorem, edition 1.0.0* | <https://github.com/1000sapients/Trisduction/commit/58a6b37> · <https://doi.org/10.5281/zenodo.24613521> |
| 29 Nov | Theorem, the cosmological constant | **only the sum is measured**: a constant of the series enters the measured law only through its sum with what cancels it; the bare constants of Section 8 | *Cosmological Constant Problem Dissolved as a New Mathematical Theorem, edition 1.0.0* | <https://github.com/1000sapients/Trisduction/commit/a2ebf41> |
| 29 Nov | Theorem, the quantum foundation | **geometry before number**: the state a direction, the law a turn, the number the squared cosine at the registration and the quantum a count; five readings of the foundation replaced by theorems | *This paper, edition 1.0.0: five errors of the quantum foundation, quantum mechanics subsumed by geometry* | `not yet deposited` |

Dates are git commit dates in UTC, except the rows of 24 March and 23 June, which carry the dates printed on their records. Each row is listed at the grade its own record carries.
