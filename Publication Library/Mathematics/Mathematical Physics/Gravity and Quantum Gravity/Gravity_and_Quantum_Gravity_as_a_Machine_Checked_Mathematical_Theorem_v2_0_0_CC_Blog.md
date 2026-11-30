# Gravity and Quantum Gravity as a Machine-Checked Mathematical Theorem

## Einstein’s Equation Forced by Conservation, Every Algebraic Quantization on One Seat, and No Reading of the Record a Member of a Canonical Pair

**Mohammad F. Islam PhD** · 30 November 2026

*Blog edition of the master, edition 2.0.0 of 30 November 2026. It renders the whole text. The printed files of the appendices stand in the master and in the Journal edition, and are listed at the end; the provenance trail follows them.*

## Abstract

This paper proves three results in Lean 4 with Mathlib and joins them. The first is the law of gravity. Curvature is defined from a torsion-free metric connection, with no curvature identity, symmetry or conservation law assumed. Inside the family of laws that contraction of the curvature can produce, conservation of the source forces Einstein’s equation, with the coupling and the vacuum term left free. The kernel also checks the spherical vacuum solution, the two polarisations of its plane waves, its weak static field with Newton’s law as the half read along time, and the whole curvature of the vacuum solution, whose invariant 48*m*²/*r*⁶ is finite at the horizon and past every bound toward the centre. The second is a theorem on quantization. A seat is a set with a fold and a registration the fold keeps. Form and witness put every existent on the line the fold fixes, counted one to one by its registrations, and every algebraic quantization is placed on that seat. A seat that is not empty carries a canonical pair among the linear maps of its readings exactly when it is infinite, and every Hilbert space is a case. The third joins the two on one postulate, carried from the companion paper on quantum mechanics: gravity is sourced by registered matter, each body from one point that its last registration placed and the source rule moves. Then every quantity of the field is a function of the registered record. On every space of states, the square-integrable functions of a continuous coordinate included, no two quantities of the field have a commutator that is a nonzero multiple of the identity, and a partner of one, such as the momentum of a test body, is a quantity of matter. Canonical quantization finds no pair in the field, and the gravitational wave has no quanta. Two masses read from their registered sources stay a product: gravity entangles nothing. The forced law reads a source that the postulate conserves between registrations; at a registration the postulate departs by amounts the kernel bounds, and they fall with the split. The thirteen Lean files hold 587 theorems, each guarded against any axiom beyond Lean’s three, and every file compiles on Lean 4.19.0 and on Lean 4.33.1. The paper derives no constant. Its twin computes the experiment that decides the postulate: at the geometry proposed by Bose and coauthors the postulate gives 0.211670 rad where quantized gravity gives 0.282541 rad with entanglement, a registration of one mass moves the other’s phase by 0.070871 rad over its outcomes, and one mass split across the levels of an embedded spin takes 189.235 rad. Whether nature’s gravity is quantized is settled in form by theorem and barred in value from the formal domain alone by theorem, and the value is delivered by the registration of that experiment, whose two outcomes are sealed in advance as the paper’s two falsifiers.

## 1. The Theorem and What It Rests On

### 1.1 The statement

A geometry here is a commutative ring *A* of functions, a Lie ring *L* of vector fields that is a module over *A*, an action of fields on functions, a torsion-free connection, and a metric that the connection preserves. A frame is a finite family of fields, orthonormal up to sign, that resolves every field. The law with coefficients *a*, *b*, *c* is

Law(*Y*,*Z*) = *a*Ric(*Y*,*Z*) + *b**R**g*(*Y*,*Z*) + *c**g*(*Y*,*Z*).

**Theorem (`conservation_on_every_geometry_forces_the_ratio`).** Let *a*, *b*, *c* be integers. If the divergence of the law vanishes on every geometry, in every frame and in every direction, then *a* + 2*b* = 0.

**Theorem (`conservation_on_every_spacetime_of_four_dimensions_forces_the_ratio`).** The same conclusion holds if the divergence vanishes only on geometries with a frame of four fields, exactly one of them of square minus one, over rings of functions in which 2*x* = 0 gives *x* = 0.

The second theorem has the weaker hypothesis and is the one the premises use. The coefficients are integers because the integers are the constants that every ring of functions has. A rational ratio reduces to an integer one by clearing denominators. For coefficients among the constants of one geometry, `conservation_forces_the_ratio` gives the same conclusion on that geometry.

**Theorem (`einstein_forced`).** On the premises below, on every geometry and in every frame,

2Law(*Y*,*Z*) = *a*(2Ric(*Y*,*Z*) − *R**g*(*Y*,*Z*)) + 2*c**g*(*Y*,*Z*).

The coefficient *a* is the coupling and *c* is the vacuum term. Neither is fixed by the theorem. The law is the one Einstein reached \[1\] and Hilbert obtained from an action \[5\]. The premises are met, and not only by the zero law: `einsteinPremises` constructs a term of the structure with *a* = 2, *b* =  − 1 and any *c*.

### 1.2 The premises, printed

The physical premises of Sections 1 to 10 are the fields of this structure of the Lean file, and there are no others. Sections 11 to 22 print theirs in Sections 11.2 and 20.8, and Section 23 adds one postulate, the postulate of gravity, printed in Section 23.4. The main theorem uses the first four fields of the structure. What is cited, and what a chart assumes, is in the table of Section 1.3.

``` lean
structure Premises where
  a : ℤ
  b : ℤ
  c : ℤ
  conserved : ∀ (A : Type) [CommRing A] (L : Type) [LieRing L] [Module A L] (G : Geom A L)
      (ι : Type) [Fintype ι] [DecidableEq ι] (F : Frame G ι),
      NoTwoTorsion A → Fintype.card ι = 4 → (Finset.univ.filter (fun i => F.pos i = false)).card = 1 →
      ∀ Z : L, divLaw G F (a : A) (b : A) (c : A) Z = 0
  weight : Particle → ℤ
  reads_record : ∃ f : Pt → ℤ, ∀ p : Particle, weight p = f (reg (seatOf p))
```

It carries three premises. The first is that the law is a member of the three-term family. The second is the field `conserved`: the law has no divergence on every spacetime of four dimensions with one time direction, over rings of functions without two-torsion. It asks nothing of geometries of any other dimension or signature. The third is the pair `weight` and `reads_record`: gravity reads the record, so the weight it gives a particle is some function of the registration of the particle’s point, with `Particle`, `reg` and `seatOf` the definitions of Part IX-b. The function is not named. Section 10 states what this premise means. It is the postulate of gravity of Section 23.4 read for the weight of one particle. No field of `Geom`, `Frame` or `Premises` states an identity of curvature or the conclusion of any theorem.

### 1.3 What is proved, what is cited, what is assumed

- **Curvature is tensorial; first and second Bianchi identities** · Standing: Proved; Where: Appendix A, Parts II, V
- **Contracted Bianchi identity, 2divRic = *d**R** · Standing: Proved; Where: Part VI
- **Pair symmetry of the curvature; Ricci symmetric** · Standing: Proved; Where: Part VI-b
- **Every contraction of the curvature is  ± Ric or zero; every full contraction  ± *R* or zero** · Standing: Proved; Where: Part VI-b
- **Conservation on every geometry forces *a* + 2*b* = 0; so does conservation on four-dimensional spacetimes alone** · Standing: Proved; Where: Parts VII to IX
- **The stress tensor of a scalar field is conserved exactly on its field equation** · Standing: Proved; Where: Part VII-b
- **Trace reversal; active density (*n*−3)*ρ* + (*n*−1)*p*; the readings agree only for *n* = 4** · Standing: Proved; Where: Part X-b

The table continues with the count, the solutions, the waves, the weak field, the curvature and the horizon.

- **On the premise that gravity reads the record: antimatter weighs as matter, weight does not see composition, and the weight is not the charge** · Standing: Proved, from the placement of Part IX-b and the field `reads_record`; the proofs are short; Where: Part XI
- **Every reading the particle map keeps counts a configuration closed under that map only if every member is neutral; nothing computed from the weight counts a charged pair; a reading that counts one reads a charge** · Standing: Proved, for every reading and every set of values, in the particle model of Appendix J; Where: Appendix J
- **The chart connection is torsion-free and preserves the metric** · Standing: Proved; Where: Appendices B, C
- **The spherical vacuum solution is static and is 1 − 2*m*/*r*, in the diagonal areal chart** · Standing: Proved; Where: Appendices B, C
- **Free fall in the solution conserves energy, angular momentum and the square of the velocity, and obeys *u*″ + *u* = *m**κ*/*L*² + 3*m**u*²** · Standing: Proved; Where: Appendix B
- **The linearised Ricci curvature of a plane wave on flat space** · Standing: Proved, to first order in the amplitude; Where: Appendix H
- **A plane wave of the linearised law has two polarisations, both tensor; the scalar mode is not a solution** · Standing: Proved, for one plane wave; the superposition of waves is not formalised; Where: Appendix H
- **The first-order Ricci curvature of a static weak field; Newton’s equation from the time reading; the potential of space equal to it** · Standing: Proved, to first order, static; the condition at infinity is not formalised; Where: Appendix I
- **The whole curvature of the static spherical form, all 256 components; its contraction with itself; 48*m*²/*r*⁶ for the vacuum solution, finite at the horizon and unbounded toward the centre** · Standing: Proved; Where: Appendix L
- **The chart of a falling body is the same geometry and is regular at the horizon; the fall is finite by its own clock; the time an outside clock registers for a ray grows past every bound toward the horizon** · Standing: Proved, for the time and radius part of the metric; Where: Appendix K
- **The first law of the horizon as an exact identity; the cap on what a merger radiates** · Standing: Proved, each on one printed hypothesis; Where: Appendix K
- **Under the postulate of gravity: no two quantities of the field are a canonical pair on any space of states, and a partner of one is no quantity of the field; two bodies read from their registered sources stay a product; the phase of the source rule lies below the mean field’s and below the phase a registration gives over its outcomes at equal weights; the costs of a registration fall with the split** · Standing: Proved, the postulate granted; Where: Appendix T, Parts XIII to XVIII

What is not machine-checked is in the third table.

- **An invariant linear law is a combination of contractions** · Standing: Cited: Weyl \[4\]; Where: Section 4
- **A conserved law of second order in four dimensions is linear in the curvature** · Standing: Cited: Lovelock \[2, 3\]; Where: Section 4
- **A spherically symmetric metric has the diagonal areal form** · Standing: Cited: \[7, 8\]; Where: Section 8
- **The coordinate formula for the Ricci curvature, used in Appendices B, C, H and I, is the frame contraction of Appendix A written in a chart** · Standing: Standard dictionary, not formalised; Where: Section 8
- **The rival laws of Section 9: their optical indices, their weights *k*, the zero bending of the scalar law; and the isotropic form of the solution used by the first road for light** · Standing: Entered from the literature \[9, 12, 14\]; numerical, not machine-checked; Where: Section 9
- **Conservation of the source for all matter** · Standing: Premise, proved for the scalar field; under the postulate of gravity kept between registrations, and departed from at a registration by amounts Section 23.5 bounds; Where: Sections 6 and 23.5
- **The temperature of a horizon is its surface gravity over 2*π** · Standing: Hypothesis in one step: the period 8*π**m* that closes the plane of imaginary time is proved; that a temperature is the reciprocal of that period is not derived and not measured; Where: Section 10.3
- **The area of horizons does not decrease in a merger** · Standing: Hypothesis; a classical theorem, not formalised; Where: Section 10.3
- **The theorem on quantization and the field: the atoms and their count, the adjoint, the canonical pair, the Hilbert space, the quanta, time** · Standing: Proved; the tables of Section 11.3 list them; Where: Sections 11 to 22
- **No reading of the record is a member of a canonical pair** · Standing: Proved, on the space of all readings of a seat that is not empty, where one is not zero; Where: Section 23.1, Appendix T
- **The functions of a geometry commute; no two components of the geometry are a canonical pair** · Standing: Proved, with commutation not assumed; Where: Section 23.3, Appendix T
- **The states of a free field are assignments of a count to each mode** · Standing: Premise; proved to be decided by no proof. Under the postulate of gravity the gravitational wave does not meet it; Where: Sections 20.8, 20.9 and 23.4
- **Gravity is sourced by registered matter, each body from one point that its last registration placed and the source rule moves; a registration acts only inside its own future light cone** · Standing: Postulate, carried from the companion paper on quantum mechanics \[111\]; every quantity of the field is then a function of the registered record, read in Section 23.4, which states what follows; Where: Section 23.4

The paper claims as machine-checked the rows marked proved and no others. A row marked cited is a theorem with a published proof that this work has not machine-checked. A row marked entered is a classical formula used by the numerical twin alone; no theorem rests on it. Part II, the reading, is outside this table: it is premise-grade and is labelled so where it begins.

## 2. Geometry as Algebra

Vector fields on a manifold form a Lie algebra that is also a module over the functions, and the two structures are tied by the Leibniz rule. That pair, a Lie-Rinehart pair \[13\], is all the differential geometry the argument of Sections 2 to 7 needs, and it is what the file of Appendix A formalises. Working at this level has a cost and a gain. The cost is that no manifold is constructed. The gain is that every theorem holds on every model of the axioms, the smooth one included, and that the proofs are identities in rings and modules that the kernel of Lean 4 \[16\] checks term by term, on the library Mathlib \[15\].

A connection is a map ∇ : *L* → *L* → *L*, additive in both arguments, with ∇_X*Y* − ∇_Y*X* = \[*X*,*Y*\]. Its curvature is the definition

ℛ(*X*,*Y*)*Z* = ∇_X∇_Y*Z* − ∇_Y∇_X*Z* − ∇_(\[X,Y\])*Z*.

The structure `Geom` adds the action of fields on functions, the two Leibniz rules, the function-linearity of ∇ in its first slot, a symmetric metric *g*, and compatibility, *X**g*(*Y*,*Z*) = *g*(∇_X*Y*,*Z*) + *g*(*Y*,∇_X*Z*). The structure is inhabited. Part III builds a connection on any rational Lie algebra, Part IV specialises the Bianchi identities to derivations of a commutative algebra, and Part VIII builds a full geometry with a frame on the polynomial ring.

## 3. The Identities of Curvature

Nothing in this section is assumed. Each statement is a theorem of Appendix A.

**First Bianchi identity (`first_bianchi`).** ℛ(*X*,*Y*)*Z* + ℛ(*Y*,*Z*)*X* + ℛ(*Z*,*X*)*Y* = 0. The proof uses torsion-freeness and the Jacobi identity and nothing else. On Lean 4.19.0 it rests on no axiom of choice; on Lean 4.33.1 a lemma of the library that it calls is proved with choice, and its guard admits it.

**Second Bianchi identity (`second_bianchi`).** The cyclic sum of the covariant derivative of the curvature vanishes.

**Tensoriality (`curv_smul_left`, `curv_smul_mid`, `curv_smul_right`).** The curvature is linear over functions in each slot. The second-order terms cancel by the Leibniz rules.

**Antisymmetries (`Rm_antisymm12`, `Rm_antisymm34`).** With Rm(*X*,*Y*,*Z*,*W*) = *g*(ℛ(*X*,*Y*)*Z*,*W*), the form is antisymmetric in its first pair by definition and in its last pair by metric compatibility.

**Contracted Bianchi identity (`contracted_bianchi`).** In any frame, 2divRic(*Z*) = *Z*(*R*). The proof needs one lemma of independent use, `trace_commute`: for every bilinear form, the terms in which the covariant derivative falls on the frame cancel in the trace. A frame need not be parallel for traces to commute with differentiation.

## 4. There Is Nothing Else to Build a Law From

The family *a*Ric + *b**R**g* + *c**g* is not chosen. Part VI-b proves that the curvature yields no other candidate by contraction.

**Pair symmetry (`pair_symm`).** Rm(*X*,*Y*,*Z*,*W*) = Rm(*Z*,*W*,*X*,*Y*). It is derived from the first Bianchi identity and the two antisymmetries by one explicit linear combination of fourteen instances, printed in the file. The combination yields twice the identity, so the theorem is stated on rings in which 2*x* = 0 gives *x* = 0.

**The six contractions (`contract_12` to `contract_34`).** The four slots of the curvature can be paired in six ways. Contracting slots one and two, or three and four, gives zero. Contracting one and four, or two and three, gives Ric. Contracting one and three, or two and four, gives  − Ric.

**The three full contractions.** Pairing the slots as (14)(23) gives *R*, as (13)(24) gives  − *R*, and as (12)(34) gives zero.

So a symmetric form made by contracting the curvature with the metric is a multiple of Ric plus a multiple of *R**g*, and the metric itself supplies the third term.

**What remains cited.** Two classical theorems stand between this algebra and the statement that every admissible law lies in the family. Weyl’s first fundamental theorem for the orthogonal group \[4\] states that every invariant linear map from tensors to tensors is a combination of contractions with the metric. Lovelock’s theorem \[2, 3\] states that in four dimensions a symmetric, divergence-free tensor built from the metric and its first two derivatives is linear in the second derivatives, and so in the curvature. Both have complete published proofs. Neither is formalised here, and the paper does not claim them.

**A route for formalising them.** The work divides into four lemmas, each of which can be stated in Lean today. First, the jet lemma: a tensor concomitant of the metric of second order is a function of the metric and the curvature alone, by passing to normal coordinates. Second, the linearity lemma: the divergence condition forces the derivative of the concomitant with respect to the second derivatives of the metric to be divergence-free in its own right, which bounds its degree in the curvature by half the dimension. Third, the dimensional lemma: in four dimensions the one quadratic candidate that survives, the Gauss-Bonnet combination, has vanishing variation. Fourth, the invariant lemma: Weyl’s theorem for forms of the symmetry type of the curvature, which is a finite computation in the representation theory of the orthogonal group. The contraction table of this section is the output the fourth lemma must reproduce.

## 5. Conservation Forces the Ratio

**The divergence of the family (`twice_div_law`).** For constant *a*, *b*, *c*,

2divLaw(*Z*) = (*a*+2*b*)*Z*(*R*).

The term in *c* does not appear, because the metric is parallel. The proof is the contracted Bianchi identity and the resolution of a direction in the frame.

**On one geometry (`conservation_forces_the_ratio`).** If the ring has no zero divisors and the scalar curvature is not constant along some direction, a conserved law of the family has *a* + 2*b* = 0.

**The model geometry (Part VIII).** The hypothesis of non-constant curvature must be met somewhere, or the theorem would be empty. The file builds a geometry on pairs of rational polynomials, with bracket, connection and metric written out and every axiom of `Geom` proved, the Jacobi identity among them. It is the surface *d**x*² + *f*(*x*)²*d**y*² with *f*′/*f* = *x*, in its orthonormal frame, with fields whose coefficients depend on *x* alone. It has two dimensions. Its curvature is *K* =  − (1+*x*²) and its scalar curvature is  − 2(1+*x*²) (`model_scal`), whose derivative along the first field of the frame is not zero (`model_dScal_ne`).

**On every geometry (`conservation_on_every_geometry_forces_the_ratio`).** A law conserved on every geometry is conserved on the model, so *a* + 2*b* = 0 over the polynomials, and evaluation at a point carries the equation to the integers. The theorem has no hypothesis about any particular geometry. The converse is `the_forced_ratio_is_conserved_on_every_geometry`.

**A spacetime of four dimensions (Part VIII-b).** A law of physics is asked to be conserved on spacetimes, and the model above is a surface. Part VIII-b therefore builds a second geometry: the surface times a flat plane of one space and one time direction, *d**x*² + *f*(*x*)²*d**y*² + *d**z*² − *d**t*², with every axiom of `Geom` proved again. Its frame has four fields, one of square minus one (`model4_card`, `model4_one_time`), and its scalar curvature is again  − 2(1+*x*²) (`model4_scal`, `model4_dScal_ne`). On it every ratio but the forced one fails, so the hypothesis can be restricted to four-dimensional spacetimes (`conservation_on_every_spacetime_of_four_dimensions_forces_the_ratio`). This is the form the structure `Premises` carries.

## 6. The Source Is Conserved

The main theorem takes the conservation of the law as its hypothesis. The physical reason for that hypothesis is that the law is equated to a source and the source is conserved. Part VII-b proves the second half for a scalar field, with nothing about conservation assumed.

Let *φ* be a function and *μ* a constant. The Hessian H(*X*,*Y*) = *X*(*Y**φ*) − (∇_X*Y*)*φ* is symmetric because the connection has no torsion (`Hess_symm`). Let □*φ* be its trace and let *T* be the stress tensor, 2*T*(*Y*,*Z*) = 2(*Y**φ*)(*Z**φ*) − *g*(*Y*,*Z*)(\|*d**φ*\|²+*μ**φ*²).

**Theorem (`div_T2`).** div(2*T*)(*Z*) = 2(□*φ*−*μ**φ*)(*Z**φ*).

The derivative of \|*d**φ*\|² is computed through `trace_commute`, the same lemma that carries the contracted Bianchi identity. Three corollaries follow. A field on its equation has a conserved source (`field_equation_conserves_the_source`). Where the field varies, conservation of the source is the field equation (`conservation_is_the_field_equation`). A law of the family set equal to a constant multiple of *T*, with the field on its equation, has no divergence (`law_sourced_by_a_field_is_conserved`).

**What stays a premise.** One matter model is treated. That every form of matter has a conserved source is, in the classical account, a consequence of an action principle invariant under change of coordinates. That statement is not formalised here, and the field `conserved` of `Premises` carries it. Under the postulate of gravity the source is conserved between registrations and departs at a registration by amounts the kernel bounds (Section 23.5).

## 7. What the Law Reads: Newton’s Half and the Fourth Dimension

**Trace reversal (`trace_reversal`).** Let *n* be the number of fields of the frame. If 2Ric − *R**g* = *κ**T*, then

(*n*−2) ⋅ 2Ric(*Y*,*Z*) = *κ*((*n*−2)*T*(*Y*,*Z*) − *g*(*Y*,*Z*)tr*T*).

The proof takes the trace of the law, tr(2Ric−*R**g*) = (2−*n*)*R*, which rests on Parseval’s identity in the frame and on tr*g* = *n*, both proved.

**A fluid.** For *T* = (*ρ*+*p*)*u* ⊗ *u* + *p**g* with *g*(*u*,*u*) =  − 1, the right side is computed in closed form.

**Theorem (`active_density`).** Along the fluid’s own time the curvature reads (*n*−3)*ρ* + (*n*−1)*p*.

**Theorem (`space_reading`).** Along a unit direction at rest with the fluid it reads *ρ* − *p*.

In four dimensions the first is *ρ* + 3*p* (`active_density_in_four`). This is the density that Newton’s potential obeys, and it is half of what the law reads: the other half is the space reading, which a slow body does not feel and light does.

**Theorem (`space_reads_what_time_reads_iff`).** For matter at rest without pressure, the space reading equals the time reading exactly when (*n*−4)*ρ* = 0.

**Theorem (`weight_of_matter_at_rest`).** The time reading of such matter is (*n*−3)*ρ*.

So in three dimensions of spacetime a body at rest has no weight, and in four, and only in four, space reads exactly what time reads. The equality of the two readings is the statement that light is bent by twice the angle a Newtonian body would be. The step from the two readings to the two potentials is classical \[9, 14\]. Appendix I derives it.

**The static weak field (`static_ricci`).** Let the metric be flat plus a first-order static perturbation,  − (1+*ϵ**u*) on the time and (1−*ϵ**w*) on each direction of space, with *ϵ*² = 0. Newton’s potential is *u*/2 and the potential of space is *w*/2. The Ricci curvature given by the coordinate formulas is ½*ϵ* times: ∇²*u* on the time component; zero between time and space; and *δ*ᵢⱼ∇²*w* + ∂ᵢ∂ⱼ(*w*−*u*) on space.

**Theorem (`newton_from_the_time_reading`).** Take the source in the same unit: the time component is ½*ϵ**q* when it reads *q*. If the time component reads *q*, then ∇²*u* = *q*. This is Poisson’s equation, and space is not consulted.

**Theorem (`space_potential_equals_time_potential`).** If the curvature reads *q* along time and *q* along every direction of space, as the forced law does for matter at rest in four dimensions, then ∇²*w* = *q* as well, and every second derivative of *w* equals that of *u*.

So Newton’s gravity is the time reading of the forced law, and the potential of space differs from Newton’s by a function with no second derivative. With both potentials vanishing far from the source that function is zero, the two potentials are equal, and their ratio *γ* is one. The condition far from the source is not formalised. Section 9 tests the same consequence a second way, by integrating the exact solution.

## 8. The Vacuum Solution

Appendices B and C leave the abstract setting for a chart: a field of functions with four commuting derivations, the Christoffel symbols and the Ricci curvature given by their coordinate formulas. The sine and cosine of the polar angle enter as two elements *s*, *c* with ∂_(θ)*s* = *c* and ∂_(θ)*c* =  − *s*, and nothing else about them is used.

**The connection is torsion-free and metric (`connection_is_torsion_free_and_metric`).** In each appendix the Christoffel symbols are proved symmetric in their lower indices, and the derivative of every component of the metric is proved equal to the two terms that metric compatibility requires. So the connection of the chart is the torsion-free metric connection of the printed metric, the object the main theorem is about. Its Ricci curvature is taken by the coordinate formula. That the coordinate formula is the frame contraction of Appendix A written in a chart is the standard dictionary between the two languages. It is two lines on paper and is not formalised. The statements hold in a field of functions, where a function that is not zero has an inverse; they say nothing at a point where *f*, *A* or *B* vanishes.

**The static form (Appendix B).** For the metric diag(−*f*,1/*f*,*r*²,*r*²*s*²) all sixteen components of the Ricci curvature are computed. Twelve vanish. The others are *f*(*f*″/2+*f*′/*r*),  − (*f*″/2+*f*′/*r*)/*f*, 1 − *f* − *r**f*′, and *s*²(1−*f*−*r**f*′).

**Theorem (`vacuum_iff`).** The Ricci curvature vanishes if and only if *r**f*′ + *f* = 1.

**Theorem (`vacuum_forces_schwarzschild`).** Under the vacuum law the function *m* = *r*(1−*f*)/2 is constant in all four coordinates and *f* = 1 − 2*m*/*r*, the solution of Schwarzschild \[6\]. The converse is `schwarzschild_is_vacuum`.

**Without assuming it static (Appendix C).** Let *A* and *B* be functions of the time and the radius, with metric diag(−*A*,*B*,*r*²,*r*²*s*²). Three identities are proved: *R*_tr = ∂ₜ*B*/(*r**B*); *R*_(θθ) = 1 − 1/*B* − (*r*/2*B*)(*A*′/*A*−*B*′/*B*); and *B**R*ₜₜ + *A**R*_rr = (*A*′*B*+*A**B*′)/(*r**B*), in which every time derivative has cancelled.

**Theorem (`birkhoff`).** If the Ricci curvature vanishes, then *B* does not depend on the time; *m* = *r*(1−1/*B*)/2 is constant in all four coordinates; 1/*B* = 1 − 2*m*/*r*; the product *A**B* depends on the time alone; and *A* = *A**B*(1−2*m*/*r*).

A product *A**B* that depends on time alone is a choice of clock. The solution is static because the law forces it. Five identities are closed by explicit certificates, two in Appendix B and three in Appendix C: each is reduced modulo the relations *x**x*⁻¹ = 1 with the multipliers written out. The multipliers were found by computer algebra and are checked by Lean’s ring arithmetic. The generator is not trusted and is not part of the proof.

**Free fall (`orbit_equation`).** A field of velocities is in free fall when its derivative along itself is given by the Christoffel symbols of Appendix B. For such a field the energy *f**ṫ*, the square of the angular momentum *r*⁴(*θ̇*²+*s*²*φ̇*²) and the square of the velocity in the metric are constant along the fall (`energy_conserved`, `angSq_conserved`, `speedSq_conserved`), and together they give the radial equation (`radial_equation`). In the solution *f* = 1 − 2*m*/*r*, with *u* = 1/*r*, *L* the angular momentum and *κ* minus the square of the velocity, the orbit obeys

*u*″ + *u* = *m**κ*/*L*² + 3*m**u*²,

the primes being derivatives in the angle of the orbit, defined as the angle whose rate along the fall is *L**u*². In the equatorial plane that rate is *φ̇*. For a planet *κ* = 1 and for light *κ* = 0. Under the vacuum law no form of *f* is assumed (`free_fall_in_the_vacuum_solution`). The statement is for a field of velocities, where the angular momentum does not vanish.

**What is assumed.** That a spherically symmetric metric can be brought to this diagonal form with *r* the areal radius is classical \[7, 8\] and is not formalised. The route is short. The orbits of the rotations are spheres, and their area defines *r* where its gradient does not vanish. The metric on the two remaining coordinates then has one cross term, and a one-form in two variables has an integrating factor, which defines the time that removes it.

## 9. The Numerical Twin

The twin of Appendix D does not evaluate the formulas of general relativity. It integrates paths, and beside the forced law it integrates rivals.

**Light.** A ray obeys *d**v*/*d**s* = ∇ln *n* − (*v*⋅∇ln*n*)*v* in the optical index of the static metric. For the exact solution in isotropic coordinates *n* = (1+*m*/2*r*)³/(1−*m*/2*r*). A rival whose space part is weighted by *γ* has *n* = √((1+2*γ**m*/*r*)/(1−2*m*/*r*)). The ray runs from ten thousand solar radii before the Sun to ten thousand after, by fourth-order Runge-Kutta. The isotropic form of the solution is the classical change of radial coordinate and is not formalised, so the exact solution is integrated a second way that uses none of it: the orbit equation of Section 8 with *κ* = 0, from the point of closest approach to *u* = 0. The two roads share the mass and the impact parameter and no equation.

**Mercury.** For the forced law the orbit obeys the equation of Section 8 with *κ* = 1 and 1/*p* = *m*/*L*², a theorem of Appendix B. The rivals obey *u*″ + *u* = 1/*p* + 3*k**m**u*² with *k* = (2+2*γ*−*β*)/3 in the standard parameters \[9\], a cited form; the forced law has *k* = 1. Fifty orbits are integrated.

- **Light at the limb, arcsec** · Forced law: 1.75120 by both roads; Rival: 0.87560 (space part reads nothing, *γ* = 0); Measured: 1.75033 to 1.75173 \[10\]
- Rival: 1.74245 (scalar-tensor, *γ* = 0.99)
- Rival: 0 (scalar law \[12\], not integrated)
- **Mercury, arcsec a century** · Forced law: 42.993; Rival: 14.339 (*γ* = 0, *β* = 1, *k* = 1/3); Measured: 42.98 ± 0.04 \[9\]
- Rival: − 7.151 (scalar law, *γ* =  − 1, *β* = 1/2)
- **Divergence on the model geometry at *x* = 1** · Forced law: 0; Rival: − 2 (Ricci alone);  + 2 (ratio 1 :  − 1)

Ten checks of the law pass and none fails. The forced law lies inside two printed uncertainties of each measurement and each rival lies outside five. The twin’s Part D adds four checks on the postulate of gravity, reported in Section 23.5. Three limits are stated. The zero bending of the scalar law is a classical fact entered by hand, since its metric is conformally flat, and nothing is integrated for it. On the two-dimensional model the forced combination 2Ric − *R**g* vanishes identically, so its conservation there is printed as a note and is not counted as a check; the checks are the rivals, which are not conserved. The twin tests the solution of the forced law against rivals. It is not a new prediction, and the agreement of general relativity with these measurements was known.

## 10. Discussion: The Immanent Reading

The derivation above uses only differential geometry. This section states the immanent reading of gravity, and marks what in it is theorem and what is premise. The word reading is used in two ways and the context separates them. In Section 7 a reading is the number the curvature returns for a source, along time or across it. Here and in Part II the reading is the account of why gravity is geometry, and within it a reading of the record is a function of a registered point.

**Why geometry.** Part IX-b of Appendix A models a particle by an integer charge and an integer energy and places it on the plane at the point (side, height) = (1 + charge, energy). The reflection of the plane in the line of side one exchanges a particle with its antiparticle. Registration is the projection onto that line. The premise is that gravity reads the record: its reading of a particle is some function of the registration of the particle’s point. It is the field `reads_record` of `Premises`. On that premise three statements are theorems for every such function. The reading does not change under exchange of particle and antiparticle (`every_reading_of_the_record_is_blind_to_charge`). Two particles of equal energy receive the same reading (`every_reading_of_the_record_is_blind_to_composition`). No such function returns the charge (`no_reading_of_the_record_returns_the_charge`). On the premises they give `Premises.antimatter_weighs_as_matter`, `Premises.weight_is_blind_to_composition` and `Premises.weight_is_not_the_charge`. These theorems follow from the placement of the particle and the premise, and they are short. Their content is the premise, stated openly: a reading that is blind to what a body is made of is a property of the arena and not of the body, and a property of the arena is geometry. This is the equivalence principle, reached from the record.

**Why conservation.** In the same reading what gravity reads is the record, and between registrations the sources of the record are conserved: each moves as a body of its mass, and the sources pull each other equally and oppositely (Section 23.5). So a law equated to them must have no divergence on every spacetime. Section 6 proves the conservation for the scalar field from the field’s own equation, and the field `conserved` carries it for all matter. At a registration the postulate of Section 23.4 moves a source with no force doing it; Section 23.5 bounds what that moves and states what a covariant form of the rule would need.

**What the paper does not claim.** It does not derive the coupling or the vacuum term. Both are free in `einstein_forced`. It does not claim that general relativity was unknown or untested. It claims that the form of its law, within the family, is forced by conservation, that the family is all that contraction can produce, and that each of these statements compiles. The fuller account of the reading, with its consequences for clocks, for radiation and for the dark sector, is Part II, Section 25, carried from \[17\]. No theorem of Sections 2 to 9 depends on it.

### 10.1 What Gravity Counts

The first blindness theorem says that, on the premise that gravity reads the record, the particle map keeps gravity’s reading. This section proves what follows from that alone, for gravity’s reading and for every reading of the same kind. The kernel is Appendix J, in core Lean with no import. Its particle carries four additive charges and an energy; the particle map reverses every charge and keeps the energy; a particle is neutral when every charge is zero; the weight is gravity’s reading of the frequency of the energy, which has a frequency and a rate. That the weight is kept holds in this model by its definition, which writes the premise in. It is a second model beside the one-charge particle of Part IX-b, and it is printed whole. It is a model of one particle and its weight: the reading of a fluid, with its pressure, is Section 7 and is not modelled here.

**One definition.** A reading *counts* a configuration when it gives no two of its members the same value. A configuration is *quantized by* a reading when that reading counts it. Where this paper says quantized by a reading, nothing else is meant: no commutation relation, no constant, no operator, and no claim that the values of a reading are isolated. The canonical sense is named canonical wherever it is meant.

**Theorem** (`a_kept_reading_counts_only_the_line`). Let *φ* be any map of any set, and *r* any reading with *r*(*φ**a*) = *r*(*a*) for every *a*. If a configuration is closed under *φ* and *r* counts it, then *φ* fixes every member.

**Theorem** (`every_kept_reading_counts_only_the_neutral`, `gravity_counts_only_the_neutral`). Let *r* be any reading of particles, with values in any set, that the particle map keeps. If a configuration holds the antiparticle of each of its members and *r* counts it, every member is neutral. Gravity’s reading is such a reading (`the_weight_is_kept`), so the weight counts matter with its antimatter only where all of it is neutral.

**Theorem** (`nothing_computed_from_the_weight_counts_a_charged_pair`). Let *f* be any function of the weight, into any set. In a configuration that holds one charged particle with its antiparticle, the reading *f* of the weight does not count the configuration. The general fact is `nothing_computed_from_a_reading_counts_more`: a function of a reading counts no more than the reading does.

**Theorem** (`to_count_a_charged_pair_a_reading_must_see_the_particle_map`, `a_reading_that_tells_the_pair_apart_reads_a_charge`, `the_charges_tell_a_charged_pair_apart`). If a reading counts a configuration that holds a charged particle with its antiparticle, it gives the two different values, so the particle map does not keep it. A reading that gives a particle and its antiparticle different values is not a function of the energy alone, since every function of the energy alone is kept (`a_reading_of_the_energy_alone_is_kept`); a particle is its charges and its energy, so the reading reads a charge. The charges are such a reading: those of a charged particle and of its antiparticle differ.

Six statements are bound in one term, `what_gravity_counts`, with nothing before the colon: the weight is kept; a kept reading counts a configuration of matter with its antimatter only if all of it is neutral; nothing computed from the weight counts a charged pair; a reading that counts one gives the pair two values; the charges tell the pair apart; and a charged pair exists in the model. A charged particle with its antiparticle exists in the model, two particles on one weight (`a_charged_pair_is_two_on_one_weight`). The converse on gravity is not claimed, and in the model it is false: two neutral particles of one frequency and different rates are two on one weight (`the_weight_does_not_tell_all_the_neutral_apart`).

**What this settles.** The theorems quantify over every reading and every set of values, so they do not wait for a reading to be proposed. Three cases exhaust what a proposal can be. If the particle map keeps its reading, a configuration of matter with its antimatter is quantized by that reading only if all of it is neutral. If its reading is computed from the weight, by any rule, it tells no charged particle from its antiparticle. If it does tell them apart, it reads something the particle map reverses, and that is not gravity’s reading. A scheme that counts matter with its antimatter by gravity’s reading alone is therefore confined to the neutral, and a scheme that counts a charged particle apart from its antiparticle does so by a reading that is not gravity’s. Either way it is a case of this section, and no further theorem is needed for it. The theorem on a general seat, of which the first statement above is the core, is the subject of Sections 11 to 22.

**What this does not settle.** The canonical quantization of the gravitational field is a different question, with operators and a constant that this kernel does not contain, and nothing in this section decides it. Section 23 takes it up. A proposal of that kind meets this section only where it supplies a reading of particles: then the three cases apply to that reading. Under the postulate of gravity Section 23.4 proves that the gravitational wave has none, and the experiment of Section 23.5 tests the postulate. The model has its own limits, stated in Appendix J: the charges are additive integers, and the particle map reverses every one of them.

### 10.2 The Field Itself

Section 10.1 counts configurations of matter by gravity’s reading. The field itself is the subject of Sections 11 to 22, which prove a theorem on quantization for any seat and place every algebraic quantization on it, and of Section 23, which joins that theorem to the law of gravity. One statement of those sections bears on the plane wave of Appendix H. A field whose states are assignments of a count to each mode has quanta, counted mode by mode (Section 20.8). The amplitude of the gravitational wave is a quantity of the field, and under the postulate of gravity every quantity of the field is a function of the registered record. No two such quantities are a canonical pair on any space of states, so the gravitational wave has no steps that raise and lower a count, and no quanta (Section 23.4).

### 10.3 The Horizon and the Fall

Section 8 derives the vacuum solution, *f* = 1 − 2*m*/*r*, and its free fall. This section states what clocks register there. The theorems are Appendices K and L. Appendix L computes the curvature in the chart of Appendix B; Appendix K is on the real numbers, with the angular part of the metric left out because it is the same in both charts.

**The curvature, computed.** The Ricci curvature of a vacuum solution is zero and cannot say whether any place of it is singular. Appendix L computes the whole curvature of the static spherical form from the Christoffel symbols of Appendix B: its contraction on the first and third places is the Ricci curvature of that appendix (`the_ricci_curvature_is_the_contraction`), and each of its 256 components is the entry of a printed table (`the_curvature_is_the_table`). The curvature contracted with itself on all four places, a scalar that is the same in every chart by the classical rule of transformation \[14\], is *f*″² + 4*f*′²/*r*² + 4(1−*f*)²/*r*⁴ for any *f* (`the_invariant_of_the_curvature`), and for the vacuum solution it is 48*m*²/*r*⁶ (`the_invariant_of_the_vacuum_solution`). At *r* = 2*m* that is 3/(4*m*⁴), a finite number (`the_invariant_at_the_horizon`). Toward *r* = 0 it grows past every bound (`the_invariant_grows_past_every_bound`).

**Two charts of one geometry.** Beside the static chart there is the chart of a falling body, with the time and radius part  − *f**d**T*² + 2√(2*m*/*r*)*d**T**d**r* + *d**r*². Where *f* is not zero it is the static chart with the time step shifted along the radius (`the_falling_chart_is_the_same_geometry`). The static chart fails at *r* = 2*m*, where *f* is zero (`the_static_chart_fails_at_the_horizon`). The falling chart does not: the determinant of its time and radius part is minus one at every radius above zero, the horizon included (`the_falling_chart_is_regular_at_every_radius`). The horizon is a failure of one chart and no feature of the geometry. This agrees with the invariant, which is finite there.

**What the clock of a falling body registers.** A body with the radius falling at the rate √(2*m*/*r*) moves at unit rate in the falling chart (`the_falling_body_moves_at_unit_rate`), so the time of that chart is the time its own clock registers. That rate is the one the radial equation of Appendix B gives for a fall from rest far away (`the_rate_of_the_fall_obeys_the_radial_equation`). Its clock, read against the radius, has rate  − √(*r*/2*m*) (`the_clock_of_the_fall_against_the_radius`), which is one over the rate of the fall (`the_clock_and_the_fall_agree`). From a radius *r*₀ down to any radius between zero and *r*₀ the time it registers is at least zero and at most ⅔*r*₀√(*r*₀)/√(2*m*) (`the_falling_body_registers_a_finite_time`). The bound does not depend on the lower radius. The body reaches the horizon in finite time by its own clock, passes it, and its clock stays under the same bound as near the centre as one likes.

**The period, the entropy and the numbers of the solution.** To first order at the horizon the function is (*r*−2*m*)/2*m*. With *r* − 2*m* = *ρ*²/8*m*, the part of the metric in time and radius, with the sign of time turned, is *d**ρ*² + *ρ*²*d*(*τ*/4*m*)² (`near_the_horizon_the_geometry_of_imaginary_time_is_a_plane`). That is a plane in polar form with *τ*/4*m* as its angle. It has no point missing at the horizon exactly when *τ* has period 8*π**m*, which is two pi over the surface gravity (`the_period_that_closes_the_plane`); that a plane in polar form is whole exactly when its angle has period two pi is classical and is not formalised. The reciprocal of the period is the surface gravity over two pi (`the_reciprocal_of_the_period_is_the_surface_gravity_over_two_pi`). So the hypothesis on the temperature is reduced to one step: that a temperature is the reciprocal of a period of imaginary time. With that temperature the first law, a step of mass equal to the temperature times the step of entropy, holds for the entropy 4*π**m*² (`the_first_law_exact`). That entropy is a quarter of the area (`the_entropy_is_a_quarter_of_the_area`), and it is fixed by the first law up to a constant. The mass is twice the temperature times the entropy (`the_mass_is_twice_the_temperature_times_the_entropy`). Two further numbers of the solution are theorems. The function over the square of the radius has one stationary radius, *r* = 3*m* (`the_ring_of_light`), and there the square of the radius over the function is 27*m*² (`the_shadow_of_the_solution`). In the classical equation of a ray in this solution, which Appendix K does not derive, these are the radius at which light can circle and the square of the distance of approach, 3√3*m*, below which a ray from far away falls in. The statements of this paragraph are for a mass that is not zero; the first is for *ρ* not zero, and the stationary radius is among the radii that are not zero.

**What the outside clock registers.** The time an outside clock registers for a ray to cover a step of radius is *r*/(*r*−2*m*) per unit of radius (`the_rate_of_the_outside_clock_along_a_ray`), which is one over *f* (`the_rate_of_the_outside_clock_is_one_over_the_function`). The time for a ray between a radius *r* and a fixed radius grows past every bound as *r* approaches 2*m* from outside (`the_outside_clock_never_registers_the_crossing`). No signal from the horizon or from within it is registered outside at any finite time. The interior is no part of the exterior record. Appendix S carries the first and the third of these as well (Section 20.10).

**The two together.** The fall is finite by the clock that falls and is never completed by any clock outside. Both statements are theorems and they do not conflict: they are two registrations, of two paths. On the reading of Part II, where to exist is to be registered, the interior is no existent for any outside observer; what is registered of it is registered by the one who falls and is carried to no one else.

**The centre.** Section 8 derives the solution on *r* ≠ 0, and the charts and the curvature above are stated for a radius above zero. The bound on the clock of the fall holds down to a radius of zero, as a bound on what the clock has registered, and it places no point of the solution there. The centre is not a point of the solution. The invariant of the curvature grows past every bound toward it and has no value at it. No reading has a value there, and nothing in this paper places an existent at it. The clock of the fall has a bound and the path has no point beyond: the path ends, and it ends at no place. This is the case, for this solution, of the classical theorem that such paths end \[24\].

**The surface gravity, the first law, and the merger.** The slope of *f* is 2*m*/*r*² (`the_slope_of_the_function`), and half the slope at the horizon is 1/4*m* (`the_surface_gravity_of_the_horizon`). The area of the horizon is 16*π**m*² (`the_area_of_the_horizon`). Take the entropy as a quarter of that area and the temperature as the surface gravity over 2*π*. Then a step of mass is the temperature times the step of entropy, as an exact identity (`the_first_law_exact`). That the surface gravity over 2*π* is a temperature is a hypothesis of that reading; it is not derived in this paper and has not been measured. If the area of horizons does not decrease, two holes that merge radiate at most 1 − 1/√2 of their total mass (`the_cap_on_what_a_merger_radiates`), which is under three tenths (`the_cap_is_under_three_tenths`). That the area does not decrease is the hypothesis.

## 11. The Theorem on Quantization and What It Rests On

Sections 1 to 10 derive the law of gravity and compute its solution. Sections 11 to 22 prove a second theorem, on what it is to be quantized. It is stated for any seat and uses nothing of Sections 1 to 10. Section 23 joins the two.

### 11.1 The statement

Let *X* be a set, *σ* an involution of *X*, and *r* a map from *X* to a set *Y* with *r*(*σ**a*) = *r*(*a*) for every *a*. The triple is a seat, *σ* its fold and *r* its registration. A point is on the line when *σ* fixes it. A configuration is a set *S* of points, and its members are its existents. A reading counts a configuration when it gives no two of its members the same value, which is the same as the configuration being quantized by it.

**Theorem (`the_existents_are_atoms`).** Let *S* be closed under *σ*, and let no two members of *S* share a registration. Then every member of *S* is fixed by *σ*; two members are one exactly when their registrations are one; and *r* is one-to-one on *S*.

The third clause is the witness restated, by the definition of Section 11.4. The content of the theorem is the first clause, and the second, which follows from it.

**Theorem (`the_count_is_the_count_of_registrations`, `finitely_many_existents_have_that_many_registrations`).** If no two members of *S* share a registration, *S* has as many registrations as members, and every finite part of *S* with *n* members has *n* registrations.

**Theorem (`whole_or_by_halves`, `one_existent_off_the_line_ends_the_count`).** Let *S* be closed under *σ*. Every member of *S* is fixed by *σ*, or its image under *σ* is a second member with the same registration. If one member is not fixed, *r* is not one-to-one on *S*.

**Theorem (`quantized_iff_on_the_line`).** Let *r* tell apart the fixed points of *σ*. Then a configuration closed under *σ* has *r* one-to-one on it exactly when every member is fixed.

**Theorem (`on_a_vacant_seat_a_witnessed_existent_stands_alone`).** Let *σ* fix no point, and let no two members of *S* share a registration. Then no member of *S* has its image under *σ* in *S*.

**Theorem (`recording_is_one_step`, `self_recorded_iff_on_the_line`).** Let *Y* = *X* and *r*(*r*(*a*)) = *r*(*a*). The image of the image of *S* under *r* is the image of *S*, and so is every further image. If *r* fixes exactly the points *σ* fixes, *S* is its own image exactly when every member is fixed.

**Theorem (`gravity_counts_the_neutral`, `a_charged_particle_is_two_on_one_reading`).** On the seat of the particle map of Section 11.2: in a configuration closed under the particle map in which the reading of gravity differs between any two members, every member is neutral. A particle that is not neutral and its antiparticle are two, and gravity reads them alike.

**Theorem (`the_levels_are_the_stationary`, `a_decaying_mode_is_two_on_one_level`).** On the seat of the time mirror of Section 11.2: a configuration closed under the time mirror has the level one-to-one on it exactly when every member is stationary. A member that decays and its mirror are two on one level.

**Theorem (`every_registration_factors_through_the_orbit_map`, `form_and_witness_put_every_existent_on_the_fixed_set`).** Let *Φ* be any family of maps of *X*. Every reading that every map of the family keeps is a function of the orbit map. If a configuration is closed under every map of the family and such a reading counts it, every member is fixed by every map.

**Theorem (`an_odd_reading_sums_to_zero`).** In a finite configuration closed under an involution, a reading the involution reverses, with values in a commutative group with no element of order two, has total zero.

**Theorem (`a_label_of_a_periodic_symmetry_is_a_root_of_one`, `a_symmetry_of_period_n_has_at_most_n_labels`).** If a linear map *T* of a vector space over a field has *T*ⁿ the identity and *T**v* = *λ**v* for a nonzero *v*, then *λ*ⁿ = 1; and for *n* &gt; 0 a finite set of such *λ* has at most *n* members.

**Theorem (`the_observables_are_the_atoms`, `a_commutator_and_its_adjoint_are_two_on_one_registration`).** In any ring with an adjoint, a configuration that holds the adjoint of each member and is counted by a reading the adjoint keeps holds only self-adjoint members. Where the ring has no element of additive order two and two self-adjoint elements do not commute, their commutator and its adjoint are two with one real part.

**Theorem (`the_registrations_of_an_observable_are_on_the_line`).** For an operator symmetric under a form, with *T**v* = *λ**v* and the pairing of *v* with itself not zero, *λ* is fixed by the conjugation.

**Theorem (`generalized_quantization`, `every_algebraic_quantization_is_a_seat`, `the_field_itself`, `the_canonical_question_is_decided_by_the_seat`, `a_seat_carries_a_canonical_pair_iff_it_is_infinite`, `the_hilbert_space_is_subsumed`).** The statements of Sections 13 to 17, on every seat and on the particle seat and the time seat of Section 11.2, in one term with nothing before the colon; and the statements of Section 20 that hold in every ring with an adjoint, in one term with nothing before the colon but the ring; the statements of Section 20.5, for every seat whose map is its own inverse and every ring of values with an adjoint; and the statements of Sections 20.6 to 20.10, each under the hypotheses stated with it.

The four files are Lean 4 \[16\] with Mathlib \[15\]: Appendix M for Sections 13 to 17, Appendix N for Sections 17.1, 17.3, 18, 19 and 20.3, Appendix O for Sections 20.1 and 20.2, and Appendix S for Sections 20.5 to 20.10 and for the last theorems of Sections 18.2 and 19. `the_existents_are_atoms`, `quantized_iff_on_the_line` and `on_a_vacant_seat_a_witnessed_existent_stands_alone` rest on no axiom; every other theorem rests on Lean’s three standard axioms or on fewer, and Appendices R and S print the line for each. The count of a set is Mathlib’s `Set.ncard`, which is the number of members of a finite set and zero for an infinite one.

### 11.2 The premises, printed

The seat is this structure of the Lean file. It is the whole of what the general theorems assume.

``` lean
structure Seat (X Y : Type) where
  fold : X → X
  involutive : ∀ a, fold (fold a) = a
  reg : X → Y
  keeps : ∀ a, reg (fold a) = reg a
```

The physical premises are the two seats below and the model of a particle they stand on, and there are no others.

``` lean
structure Energy where
  freq : Int
  rate : Int

structure Particle where
  q3 : Int
  colour : Int
  b3 : Int
  lepton : Int
  energy : Energy

def bar (c : Particle) : Particle := ⟨-c.q3, -c.colour, -c.b3, -c.lepton, c.energy⟩
def grav (c : Particle) : Int := c.energy.freq
def particleSeat : Seat Particle Int := ⟨bar, bar_involutive, grav, fun _ => rfl⟩

def tmirror (c : Particle) : Particle :=
  ⟨c.q3, c.colour, c.b3, c.lepton, ⟨c.energy.freq, -c.energy.rate⟩⟩
def level (c : Particle) : Int × Int × Int × Int × Int :=
  (c.q3, c.colour, c.b3, c.lepton, c.energy.freq)
def timeSeat : Seat Particle (Int × Int × Int × Int × Int) :=
  ⟨tmirror, tmirror_involutive, level, fun _ => rfl⟩
```

The third fold of physics is the parity of a wave, on this model of Appendix N.

``` lean
structure Wave where
  plus : Int
  cross : Int

def parity (w : Wave) : Wave := ⟨w.plus, -w.cross⟩
def waveEnergy (w : Wave) : Int := w.plus * w.plus + w.cross * w.cross
```

Sections 18, 19 and 20 have no physical premise: their hypotheses are a family of maps, a linear map of finite period, a ring with an adjoint, a form, in Section 20.5 a seat and a ring of values with an adjoint, and in Section 20.6 a ring, a finite seat, a seat with a shift, and a seat with a count, and in Section 20.7 an infinite seat, a space with an inner product, and a ring with an adjoint over the complex numbers with a positive reading. The models above carry four premises. The first is the particle map: to every particle there is one with every additive charge reversed and the same energy \[54, 55, 56\]. The second is that gravity reads the frequency of the energy and nothing of the charges or of the rate; that it reads nothing of the charges is the equivalence of inertial and gravitational mass \[11\]. The third is that the energy of a mode has a frequency and a rate, that a mode with rate zero is stationary, and that the mirror of time reverses the rate and keeps the frequency \[59, 60\]. The fourth is that a plane gravitational wave has two polarisations, that parity reverses the cross polarisation and keeps the other, that the energy of the wave is the sum of their squares, and that a wave with a cross part and its parity mirror are the two helicities of the classical description; the two polarisations are classical. No field or definition above states a count, a discreteness, a commutator, or the conclusion of any theorem. The charges and the energy are integers; a charge the model does not carry, such as a flavour, is outside it.

### 11.3 What is proved, what is cited, what is assumed

- **Form and witness put every existent on the line, each its own partner; that the configuration is quantized is the witness restated** · Standing: Proved, for every seat, on no axiom; Where: Appendix M, Part I
- **A quantized configuration has as many registrations as existents** · Standing: Proved, for every seat; the count is that of a finite configuration; Where: Appendix M, Part II
- **In a folded configuration every existent is whole or by halves; one existent off the line ends the count** · Standing: Proved, for every seat; Where: Appendix M, Part III
- **On a seat whose registration tells apart the line, folded and quantized is folded and on the line** · Standing: Proved, for every such seat, on no axiom; Where: Appendix M, Part III
- **On a vacant seat a quantized existent stands without its partner** · Standing: Proved, for every seat, on no axiom; Where: Appendix M, Part IV
- **Recording is one step; a configuration is its own record exactly on the line** · Standing: Proved, for every seat on which registering twice is registering once and, for the second statement, the registration fixes exactly the points of the line; Where: Appendix M, Part V
- **The particle map is an involution and fixes exactly the neutral** · Standing: Proved, in the model; Where: Appendix M, Part VI
- **In a configuration closed under the particle map, what gravity counts is neutral; a charged particle is two on one reading; gravity does not tell all the neutral apart** · Standing: Proved, in the model; Where: Appendix M, Part VI
- **The time mirror is an involution and fixes exactly the stationary** · Standing: Proved, in the model; Where: Appendix M, Part VII
- **A configuration closed under the time mirror is quantized by its levels exactly when it is stationary; a decaying mode is two on one level** · Standing: Proved, in the model; Where: Appendix M, Part VII
- **All of the above in one term** · Standing: Proved; Where: Appendix M, Part VIII

The rows of Appendix N follow.

- **For any family of maps: the orbit map is a registration, every registration factors through it, and a configuration closed under the family and counted by a kept reading lies on the fixed set** · Standing: Proved, for every set and family; the second and third on no axiom; Where: Appendix N, Part I
- **Relabelling keeps the occupation numbers; an assignment is fixed by every relabelling exactly when all quanta are in one mode** · Standing: Proved, for every number of quanta and set of modes; Where: Appendix N, Part II
- **In a finite configuration closed under an involution an odd reading sums to zero, where its values have no element of order two; matter with its antimatter is neutral as a whole** · Standing: Proved; the second in the model; Where: Appendix N, Part III
- **A label of a linear symmetry of period *n* is an *n*-th root of one; at most *n* labels** · Standing: Proved, for every field and vector space; Where: Appendix N, Part IV
- **For an operator symmetric under a form, a registration on a state of nonzero norm is fixed by conjugation; two such states with different registrations are orthogonal** · Standing: Proved, for every such form; Where: Appendix N, Part V
- **Parity fixes the waves with no cross part and keeps the energy; the two helicities are two on one energy** · Standing: Proved, in the model; Where: Appendix N, Part VI

The rows of Appendix O follow.

- **In every ring with an adjoint: the observables are the atoms; the adjoint reverses the commutator of two observables; where it is not zero it and its adjoint are two on one registration** · Standing: Proved, for every such ring; the last where no element has additive order two; Where: Appendix O, Parts I, II, IV
- **No canonical pair in finite matrices** · Standing: Proved, over a field of characteristic zero; Where: Appendix O, Part III

The statements of Sections 18.2, 19 and 20.5 to 20.10 follow. Their file is Appendix S.

- **The readings of a field on a seat are a ring with an adjoint constructed from the fold; with the fold as a quantity beside them the ring commutes exactly when the seat is all line** · Standing: Proved, for every seat whose map is its own inverse and every ring of values with an adjoint; the last for values that commute and have two elements or more; Where: Appendix S, Parts I to V
- **A canonical pair in any ring is never nilpotent, exists under no trace and is never a pair of two observables; there is none on a finite seat; the ladder is one on a seat with a count** · Standing: Proved, each under the conditions Section 20.6 states; the finite seat with values in a field of characteristic zero; Where: Appendix S, Parts VI to X
- **A seat that is not empty carries a canonical pair among the linear maps of its readings exactly when it is infinite** · Standing: Proved, with values in a field of characteristic zero; the matching of an infinite seat with a count is of the grade of the axiom of choice; Where: Appendix S, Part XI
- **Every space with an inner product is a spectral seat; the bounded quantities of a Hilbert space are a ring with an adjoint; no pair in a ring with a norm is canonical** · Standing: Proved, over the real or the complex numbers; the last where one is not zero; Where: Appendix S, Parts XII and XXI
- **A ring with an adjoint and a positive reading is a space with a positive form on which it acts, and it lies densely in a Hilbert space** · Standing: Proved, over the complex numbers; Where: Appendix S, Parts XIII and XIV
- **The registrations of the count are exactly the whole numbers; a canonical pair with a ground state holds one copy of the ladder** · Standing: Proved, under the conditions Section 20.7 states; Where: Appendix S, Part XIV
- **The occupation numbers are the finest registration of the relabellings** · Standing: Proved, for every number of quanta and set of modes; Where: Appendix S, Part XV
- **The labels of a symmetry with a full turn and no finite period are *e*^(2πint) for an integer *n** · Standing: Proved, for a label that turns differentiably; Where: Appendix S, Part XV
- **On the assignments of a count to every mode: each mode is a canonical pair, the modes are apart, the energy is the sum of the counts, its commutators are the law of motion, and the energy of a mode is the count and a half** · Standing: Proved, on that seat; Where: Appendix S, Part XVI
- **A seat with a canonical pair and a seat without one both exist; every value of the constant is the commutator of a pair** · Standing: Proved; Where: Appendix S, Part XVII
- **The count has no canonical partner; a reading kept by the joint step is its own history; a law kept by every map prefers no slicing while a record may carry one; a ring in which all quantities commute and one in which two do not both exist** · Standing: Proved; the first on a seat with a count that is not empty, where one is not zero; Where: Appendix S, Part XIX
- **The time an outside clock registers for a ray grows past every bound toward a horizon** · Standing: Proved, on the real numbers, for the function of the spherical vacuum solution; Where: Appendix S, Part XX

- **Every particle has an antiparticle of equal mass and opposite charges** · Standing: Cited, classical; Source: \[54, 55, 56\]
- **The ratio of charge to mass of the antiproton is that of the proton to 16 parts in 10¹²** · Standing: Cited, measured; Source: \[57\]
- **Antihydrogen falls toward the Earth** · Standing: Cited, measured; Source: \[19\]
- **Bodies of different composition fall alike to parts in 10¹⁵** · Standing: Cited, measured; Source: \[11\]
- **A state that decays has a line of width ℏ/*τ** · Standing: Cited, classical; Source: \[59, 60\]
- **The rule that promotes brackets to commutators** · Standing: Cited, classical; not used; Source: \[61\]
- **Identical quanta are counted by their occupation numbers** · Standing: Cited, classical; Source: \[64\]
- **A canonical pair cannot be bounded** · Standing: Classical; proved here in every ring with a norm over the real or the complex numbers, and for matrices over a field of characteristic zero; Source: \[65, 71\]
- **Observables are self-adjoint operators with real eigenvalues and orthogonal eigenstates** · Standing: Cited, classical; proved here for every form of the stated kind; Source: \[66\]

- **Nature has a particle map that keeps the energy** · Standing: Assumed; premise one
- **Gravity reads the frequency of the energy alone** · Standing: Assumed; premise two
- **A mode has a frequency and a rate, and the mirror of time reverses the rate** · Standing: Assumed; premise three
- **A plane gravitational wave has two polarisations; parity reverses the cross one; its energy is the sum of their squares; a wave with a cross part and its mirror are the two helicities of the classical description** · Standing: Assumed; premise four
- **The states of a field are assignments of a count to every mode** · Standing: Assumed, in Section 20.8 alone; proved in Section 20.9 to be decided by no proof
- **The values of the twin** · Standing: Numerical, not machine-checked

### 11.4 What quantized means here

One definition carries the title, and it is printed in Appendix M.

``` lean
def Quantized (S : X → Prop) : Prop := Set.InjOn σ.reg {a | S a}
```

A configuration is quantized by a registration when no two of its existents share a registration: it comes in whole units, and the units are counted by the registration. `quantized_iff_witnessed` proves that this is the witness, the third axis, under another name.

Three things the word does not say. It does not say that the values of the registration are isolated from one another; a registration may take every real value and still be one-to-one. It does not say that two quantities fail to commute, and no constant such as ℏ enters the file. It does not say that a field has been quantized in the sense of Dirac’s rule \[61\], which is cited in Section 11.3 and is not used. The word generalized says that the theorem holds on every seat, with no space, no number and no dynamics in its hypotheses, and for every family of maps and every ring with an adjoint. Section 19 proves one case in which the values of a registration are isolated; there the isolation is a conclusion.

## 12. The Seat and the Three Axes

A seat is a set, a fold and a registration the fold keeps. The fold pairs each point with a partner, and a point is its own partner exactly when the fold fixes it. Those points are the line. The registration is a reading the fold cannot change: it is the same on a point and on its partner.

A configuration on a seat has three axes of three kinds.

-   **Existence.** The configuration has existents.
-   **Form.** The fold carries the configuration to itself. The configuration is then folded.
-   **Witness.** No two existents have one registration. The configuration is then witnessed, and by Section 11.4 quantized.

Existence is about members, form is about a map on the configuration, and witness is about a map out of it. The theorems of this paper say how the three constrain one another, and they use nothing else.

## 13. The Atoms

**Theorem (`the_triaxial_theorem`).** A folded and witnessed configuration lies on the line.

*Proof.* Let *a* be an existent. By form its partner *σ**a* is an existent. The fold keeps the registration, so *a* and *σ**a* have one registration. By witness they are one point. ◼

The proof is one line and uses no axiom. `the_existents_are_atoms` adds what the line makes of the members. Each is one point and not a pair. Two of them differ exactly when their registrations differ, so the only gap between one existent and another is a gap of registration. And the registration is one-to-one on the configuration, which is the definition of quantized.

That is the sense of atom in this paper: an existent that is its own partner and has a registration no other existent has. Nothing in the hypotheses is a number. The set may be finite or not, the registration may take values in any set, and the theorem is the same.

## 14. The Count

**Theorem (`the_count_is_the_count_of_registrations`).** A witnessed configuration has as many registrations as existents.

This is the statement that the existents are counted by the registration. For a finite part it reads plainly: *n* existents have *n* registrations, for every whole number *n* (`finitely_many_existents_have_that_many_registrations`). The whole number is not put in. It is the size of a finite set, and the theorem says the registration preserves it. For an infinite configuration the library’s count is zero on both sides and the equality says nothing; what carries the count of an infinite configuration is the one-to-one registration itself, which is the witness.

Form is not used here. Witness alone gives the count. Form is what puts the counted existents on the line.

## 15. Off the Line: Whole or by Halves

**Theorem (`off_the_line_an_existent_is_two`).** In a folded configuration, an existent the fold moves has its partner in the configuration; the two are two; and they hold one registration.

**Theorem (`whole_or_by_halves`).** In a folded configuration every existent is its own partner, or it shares its registration with a second existent.

There is no third case. The orbit of a point is the point with its partner. On the line the orbit of a point is one point and holds its registration whole (`on_the_line_the_orbit_is_one_point`). Off the line the orbit is two points on one registration (`off_the_line_the_orbit_is_two_points`, `the_orbit_has_one_registration`), and each holds half.

**Theorem (`one_existent_off_the_line_ends_the_count`).** A folded configuration with one existent off the line is not quantized.

**Theorem (`quantized_iff_on_the_line`).** On a seat whose registration tells apart the points of the line, a folded configuration is quantized exactly when it lies on the line.

So on such a seat, for a folded configuration, the count and the line are one condition. On every seat, what a registration counts in a folded configuration the fold fixes, and what the fold moves is counted two to one.

## 16. The Vacant Seat, and Recording

A seat is vacant when its fold fixes no point. Then the line is empty, and form and witness cannot hold together where there is an existent (`on_a_vacant_seat_form_and_count_exclude`).

**Theorem (`on_a_vacant_seat_a_witnessed_existent_stands_alone`).** On a vacant seat, a witnessed configuration holds no existent together with its partner.

On such a seat a configuration with an existent can be quantized, but only by giving up form: each counted existent stands without the other half of its orbit.

Recording is the registration applied to a configuration, on a seat whose registration lands in the seat itself.

**Theorem (`recording_is_one_step`).** Where registering twice is registering once, the record of the record is the record, and every further recording returns it.

**Theorem (`self_recorded_iff_on_the_line`).** Where the registration fixes exactly the points the fold fixes, a configuration is its own record exactly when it lies on the line.

On a seat that meets both conditions a configuration has at most two states under recording, itself and its record, and the second is final. On the line the two are one: recording alters nothing. Off the line recording alters the configuration. Where the configuration holds a point with its partner, no map restores it from the record, since the two have one record and a map sends one point to one point.

## 17. Three Folds of Physics

### 17.1 The particle map, with the reading of gravity

The particle map reverses every additive charge of a particle and keeps its energy. It is an involution (`bar_involutive`), and it fixes a particle exactly when the particle is neutral, every charge zero (`bar_fixed_iff_neutral`). The reading of gravity is the frequency of the energy. The particle map keeps it, so it is a registration of the particle map, and the two form the seat `particleSeat`.

**Theorem (`gravity_counts_the_neutral`).** In a configuration of particles closed under the particle map, in which gravity reads no two members alike, every member is neutral, its own antiparticle, and the members are counted by the reading of gravity.

**Theorem (`a_charged_particle_is_two_on_one_reading`).** A particle that is not neutral and its antiparticle are two existents, and gravity reads them alike.

**Theorem (`matter_with_antimatter_is_not_counted_by_gravity`).** A configuration closed under the particle map that holds one charged particle is not quantized by the reading of gravity.

Gravity counts, and in a configuration that holds the antiparticle of each member what it counts stands on the line of the particle map. The converse is not claimed, and in the model it is false: two neutral particles of one frequency and different rates are two, and gravity reads them alike (`gravity_does_not_tell_all_the_neutral_apart`). The particle seat does not meet the hypothesis of `quantized_iff_on_the_line`; the time seat of Section 17.2 does. A photon is its own antiparticle and is on the line of the particle map. An electron is not: with its positron it is two existents on one gravitational reading. That gravity cannot tell the two apart is the two premises together: the particle map keeps the energy, and gravity reads its frequency and nothing else.

**Theorem (`matter_with_its_antimatter_is_neutral_as_a_whole`).** In a finite configuration that holds the antiparticle of each member, each of the four charges sums to zero.

It is the case, for the particle map, of `an_odd_reading_sums_to_zero`: in a finite configuration closed under an involution, a reading the involution reverses has total zero, where its values have no element of order two, as the integers have none. What the particle map reverses cancels over matter with its antimatter, and what it keeps, the reading of gravity among it, is what remains to be read.

The charges themselves are not a registration of the particle map, since the map changes them (`the_charges_are_not_a_registration`). Only what a fold keeps is a registration of its seat.

### 17.2 The time mirror, with the level

The energy of a mode has a frequency and a rate. A mode whose rate is zero is stationary. The time mirror reverses the rate and keeps everything else. It is an involution (`tmirror_involutive`) and fixes a particle exactly when it is stationary (`tmirror_fixed_iff_stationary`). The level of a particle is its charges and its frequency, without the rate. The time mirror keeps the level, and the two form the seat `timeSeat`.

The level tells the stationary apart: two stationary particles of one level are one particle (`the_level_tells_the_stationary_apart`). So this seat meets the hypothesis of `quantized_iff_on_the_line`.

**Theorem (`the_levels_are_the_stationary`).** A configuration closed under the time mirror is quantized by its levels exactly when every member is stationary.

**Theorem (`a_decaying_mode_is_two_on_one_level`).** A particle whose rate is not zero and its time mirror are two existents on one level.

In a configuration closed under the time mirror the stationary states are the ones a level counts, one state to one level. A state that decays shares its level with its mirror, the state that grows at the same rate, and the level does not single it out. The growing mode is the decay with time reversed, a solution of the same equations. A configuration closed under the time mirror holds it, and the paper does not say that it is found alone in nature. The classical physics of a decaying state reads the rate as the width of the line: the classical result is a line of width ℏ/*τ* for a lifetime *τ* \[59, 60\], and a sharp level only for a state that does not decay \[58\].

### 17.3 The parity of a wave, with its energy

A plane gravitational wave has two polarisations, plus and cross. Parity reverses the cross polarisation and keeps the other. In the classical description that exchanges the two helicities, and the model reads a wave with a cross part and its mirror as such a pair. Parity is an involution (`parity_involutive`) and fixes a wave exactly when the wave has no cross part (`parity_fixed_iff_no_cross`). The energy of the wave is the sum of the squares of its polarisations, and parity keeps it (`parity_keeps_the_energy`).

**Theorem (`every_parity_kept_reading_counts_only_the_plus_waves`).** A configuration of waves closed under parity and counted by a reading parity keeps holds only waves with no cross part.

**Theorem (`the_two_helicities_are_two_on_one_energy`).** A wave with a cross part and its mirror are two waves, and the energy reads them alike.

The model is two integers, and parity as the fold is the fourth premise. Nothing here is a statement about a quantum of the wave.

### 17.4 One term

`generalized_quantization` binds six clauses with nothing before the colon. (I) On every seat, form and witness make every existent one point, on the line. (II) A witnessed configuration has as many registrations as existents. (III) In a folded configuration every existent holds its registration whole or by halves. (IV) In a folded configuration one existent off the line ends the count. (V) In a configuration closed under the particle map what gravity counts is neutral, and a charged particle is two on one reading. (VI) A configuration closed under the time mirror is quantized by its levels exactly when every member is stationary, and a decaying mode is two on one level.

## 18. Any Symmetry, and the Finest Registration

### 18.1 Any family of maps

Sections 12 to 16 use one fold, an involution. Nothing in the triaxial argument needs that. Let *Φ* be any family of maps of *X*. No structure is asked of it: the maps need not be invertible, and the family need not be closed under composition. A reading is *kept* when every map of the family keeps it. A reading *counts* a configuration when it gives no two of its members the same value; the configuration is then quantized by that reading, in the sense of Section 11.4. The *orbit map* sends a point to its orbit, the class obtained by identifying each point with each of its images.

**Theorem (`the_orbit_map_is_a_registration`, `every_registration_factors_through_the_orbit_map`).** Every map of the family keeps the orbit map, and every kept reading, with values in any set, is a function of the orbit map.

**Theorem (`a_registration_counts_only_if_the_orbit_map_counts`).** If a kept reading counts a configuration, the orbit map counts it.

The orbit map is itself a kept reading. So some kept reading counts a configuration exactly when the orbit map does, and the question of what any kept reading can count, one already written or one not yet written, is the question of what one object counts.

**Theorem (`form_and_witness_put_every_existent_on_the_fixed_set`, `one_moved_existent_ends_every_count`).** If a configuration is closed under every map of the family and a kept reading counts it, every member is fixed by every map. A configuration that holds a point and one of its images, the two being two, is counted by no kept reading.

The fold of Sections 12 to 16 is the family of one involution. A group acting on the set, two folds taken together, and a family of gauge maps are other cases, and none needs a further theorem. A registration counts at most one point of each orbit.

### 18.2 Identical quanta

Take *n* quanta, each assigned a mode. An assignment is a function from the *n* labels to the modes. The family is the relabellings: every permutation of the labels. The occupation number of a mode is the number of quanta in it.

**Theorem (`relabelling_keeps_the_occupation_numbers`).** The occupation numbers are a kept reading of the relabellings.

**Theorem (`fixed_by_every_relabelling_iff_one_mode`, `the_occupation_numbers_count_only_one_mode`).** An assignment is fixed by every relabelling exactly when all its quanta are in one mode. A configuration of assignments closed under relabelling and counted by the occupation numbers holds only such assignments.

**Theorem (`quanta_in_two_modes_are_many_on_one_occupation`).** Exchanging two quanta that sit in different modes gives a second assignment with the same occupation numbers.

A labelled assignment with quanta in two modes is therefore not what the occupation numbers count: it is many on one registration. That identical quanta are counted by their occupation numbers and not by their labels is the classical counting \[64\], and it is the case of Section 18.1 for the relabellings. **Theorem (`the_occupation_numbers_are_the_finest_registration`, `assignments_with_the_same_occupation_numbers_are_relabellings`).** Two assignments have the same occupation numbers exactly when one is a relabelling of the other. The occupation numbers are therefore the finest registration of the relabellings: they tell apart everything the relabellings do not join. The proof is in Appendix S, Part XV.

## 19. Where Isolated Values Come From

The definition of Section 11.4 does not make the values of a registration isolated. This section proves one case in which they are, from a hypothesis that contains no discreteness.

**Theorem (`a_label_of_a_periodic_symmetry_is_a_root_of_one`).** Let *T* be a linear map of a vector space over a field, with *T*ⁿ the identity. If *T**v* = *λ**v* for a nonzero *v*, then *λ*ⁿ = 1.

**Theorem (`a_symmetry_of_period_n_has_at_most_n_labels`).** In a field, a finite set of elements *λ* with *λ*ⁿ = 1, for *n* &gt; 0, has at most *n* members.

The label *λ* is the registration the symmetry gives the state *v*. The symmetry keeps it, since *T**v* has the label of *v*. The field may be the complex numbers, a continuum. The only number in the hypotheses is the period. The conclusion is that the labels are isolated and at most *n*. Here the isolation of the values is derived from the period of the symmetry. It is not assumed.

**Theorem (`the_labels_of_a_full_turn_are_the_integers`, `a_symmetry_with_a_full_turn_gives_its_states_integers`).** Let a symmetry turn through every real part *t* of a turn, composing as the parts add, with the whole turn the identity, and let the label it gives a state that is not zero be differentiable in *t*. Then the label is *e*^(2πint) for one integer *n*.

Here no period is finite, and the labels are isolated all the same: there is one for each integer, the number of times the label goes round in a full turn. The hypothesis added is that the label turns differentiably. The proof is in Appendix S, Part XV.

## 20. Every Algebraic Quantization on the Seat

### 20.1 The adjoint is a fold

By an algebraic quantization this paper means a construction that ends in an algebra of quantities with an adjoint: a ring with an involution that reverses products. The operators on a Hilbert space, the matrix algebras and the operator algebras of the classical theory \[66\] are of this kind. The kernel of Appendix O does not treat one such algebra. It is proved for every ring with an adjoint, so an algebra constructed before this paper or after it is a case of it.

The fold is the adjoint. The line is the self-adjoint elements, which such a theory calls its observables. The real part, *a* + *a*^(\), is kept by the adjoint (`the_adjoint_keeps_the_real_part`), so it is a registration.

**Theorem (`the_observables_are_the_atoms`).** In any ring with an adjoint, let a reading with values in any set be kept by the adjoint. A configuration that holds the adjoint of each of its members and is counted by the reading holds only self-adjoint members.

**Theorem (`quantized_by_the_real_part_iff_observables`).** In a ring with an adjoint and with no element of additive order two, a configuration that holds the adjoint of each of its members is counted by the real part exactly when every member is self-adjoint.

### 20.2 The commutator and the line

**Theorem (`the_adjoint_reverses_the_commutator`, `the_real_part_reads_no_commutator`).** Let *a* and *b* be self-adjoint. Then (*a**b*−*b**a*)^(\) =  − (*a**b*−*b**a*), and the real part of *a**b* − *b**a* is zero.

**Theorem (`observables_with_an_observable_commutator_commute`, `a_commutator_and_its_adjoint_are_two_on_one_registration`, `no_kept_reading_counts_the_commutator_with_its_adjoint`).** Let the ring have no element of additive order two, and let *a* and *b* be self-adjoint. If *a**b* − *b**a* is self-adjoint, then *a**b* = *b**a*. If *a**b* ≠ *b**a*, the commutator and its adjoint are two, they have one real part, and no reading the adjoint keeps counts a configuration that holds both.

By the classical rule \[61\], what a canonical quantization adds to an algebra of commuting quantities is a commutator of observables that is not zero. The theorem places a commutator of observables that is not zero, in a ring with no element of additive order two: it is off the line, and with its adjoint it is two on one registration. The size of the commutator is not fixed by anything here, and no constant is derived.

**Theorem (`no_canonical_pair_in_finite_matrices`).** Over a field of characteristic zero, no two square matrices of a nonzero finite size have a commutator that is a nonzero multiple of the identity.

This is the trace argument, compiled. It is the finite case of the classical result that a canonical pair cannot be bounded \[65\]: a canonical pair needs infinitely many dimensions. `every_algebraic_quantization_is_a_seat` binds the statements of Sections 20.1 and 20.2 that hold in every ring with an adjoint, with nothing before the colon but the ring.

### 20.3 The spectral seat

A form on a vector space over a field with a conjugation is a pairing of states that takes a scalar out of its second place unchanged and out of its first place conjugated; additivity is not needed and is not assumed. An operator is symmetric under the form when it can be moved from one place to the other.

**Theorem (`the_registrations_of_an_observable_are_on_the_line`).** Let *T* be symmetric under a form. If *T**v* = *λ**v* and the pairing of *v* with itself is not zero, then *λ* is fixed by the conjugation.

**Theorem (`states_with_different_registrations_are_orthogonal`).** Let *T* be symmetric under a form, with *T**u* = *μ**u* and *T**v* = *λ**v*, *μ* fixed by the conjugation and *μ* ≠ *λ*. Then the pairing of *u* with *v* is zero.

The registration an observable gives a state is its eigenvalue. The first theorem puts it on the line of the conjugation. The second says that the registration tells states apart, and that the form reads the difference as no overlap. Both are classical for operators on a Hilbert space \[66\]; here they are proved for every form of the stated kind. They join Section 17.2: in the classical description of a decaying state \[60\], the rate is the part of the energy the conjugation reverses, and a stationary state is a state whose energy is on that line.

### 20.4 What is subsumed and what is not

The statements of this section hold for every ring with an adjoint and every form of the stated kind. A quantization whose quantities form such a ring is therefore a case of them, whenever it was or will be constructed: its observables are the line of the adjoint; its commutators of observables, where they are not zero and the ring has no element of additive order two, are off the line in pairs; and, for its operators symmetric under a form of the stated kind, the eigenvalues on states of nonzero norm are on the line of the conjugation. Nothing more is proved of it. Its particular algebra, its states, its dynamics and the size of its commutators are its own, and no result of any particular quantization is derived or refuted here. A scheme that forms no ring with an adjoint is outside this section until it forms one.

### 20.5 The field itself: the adjoint derived

Sections 20.1 to 20.4 take the adjoint as given. This subsection constructs one. A reading of a field on a seat (*X*,*σ*) is a function from *X* to a ring *V* of values that has an adjoint. Readings add and multiply point by point. The fold acts on a reading by moving the point, (*σ**f*)(*x*) = *f*(*σ**x*). It keeps sums, products and one (`the_fold_is_a_map_of_rings`), and where *σ* is its own inverse so is the fold on readings (`the_fold_on_readings_is_its_own_inverse`). Put

*f*^(\)(*x*) = (*f*(*σ**x*))^(\).

Then, for *σ* its own inverse, *f*^(\\) = *f* (`the_constructed_adjoint_is_an_involution`), and for any *σ*, (*f*+*g*)^(\) = *f*^(\) + *g*^(\) and (*f**g*)^(\) = *g*^(\)*f*^(\) (`the_constructed_adjoint_is_additive`, `the_constructed_adjoint_reverses_products`). The fold and the adjoint of the values commute (`the_fold_and_the_adjoint_of_the_values_commute`). The definition `readingsWithAdjoint` of Appendix S assembles the three laws into the structure of a ring with an adjoint. Every statement of Sections 20.1 and 20.2 therefore holds of the readings of every field on every seat whose map is its own inverse, with the adjoint constructed and not supposed.

**The line of the constructed adjoint.** A reading the fold keeps, with values that are their own adjoints, is an observable (`a_kept_reading_is_an_observable`). A reading the fold reverses, with such values, is reversed by the adjoint (`a_reversed_reading_is_reversed_by_the_adjoint`). Where the adjoint of the values is the identity, the observables are exactly the kept readings (`the_observables_are_the_kept_readings`). The product of two reversed readings is kept, and the product of a reversed and a kept reading is reversed (`two_reversals_keep`, `a_reversal_and_a_keeping_reverse`). For *σ* its own inverse, every reading with its adjoint is an observable (`a_reading_with_its_adjoint_is_an_observable`).

**The limit of the readings alone.** Where the values commute, any two readings commute (`where_the_values_commute_the_readings_commute`). The readings by themselves are then a commutative ring with an adjoint: an algebraic quantization in the sense of this section, and one in which every commutator is zero. On commuting values the identity is an adjoint (`on_commuting_values_the_identity_is_an_adjoint`), and with it the whole adjoint of the readings is the fold.

**The readings with the fold.** The commutator enters when the fold is taken as a quantity beside the readings. Let *U* stand for the fold, with *U*² = 1 and *U**f* = (*σ**f*)*U*. An element is *a* + *b**U* for readings *a*, *b*. The statements are proved on any ring *R* with a map *σ* of rings that is its own inverse and an adjoint *τ* that commutes with *σ*. The product is associative (`the_product_is_associative`). The adjoint (*a*+*b**U*)^(\) = *τ**a* + *σ*(*τ**b*)*U* reverses products and is an involution (`the_adjoint_reverses_products`, `the_adjoint_is_an_involution`). Where *σ* and *τ* keep zero and one, the fold is its own inverse and its own adjoint (`the_fold_is_its_own_inverse_and_its_own_adjoint`). Where *σ* keeps zero, the fold moves a reading across itself (`the_fold_moves_a_reading_across`), and a reading commutes with the fold exactly when the fold keeps it (`a_reading_commutes_with_the_fold_iff_kept`). An element is an observable exactly when its first reading is its own adjoint and its second, adjoined and folded, is itself (`the_observables_with_the_fold`). Over readings that commute, with *σ* keeping zero, the whole ring commutes exactly when the fold keeps every reading (`commutative_iff_the_fold_keeps_every_reading`).

On the readings of a field these hypotheses hold by construction (`the_readings_with_the_fold_are_a_ring_with_an_adjoint`, for *σ* its own inverse). Where the values have two elements or more, the fold keeps every reading exactly when the map of the seat moves no point (`the_fold_keeps_every_reading_iff_the_seat_is_all_line`). So, with values that commute and have two elements or more, the ring of a field with its fold commutes exactly when the seat is all line (`the_field_commutes_iff_the_seat_is_all_line`): one point off the line and the ring does not commute. A map of seats that matches the folds carries readings back and the constructed adjoint with them (`the_constructed_adjoint_is_natural`), so a model of a field carried into another has its adjoint carried too. The binding theorem is `the_field_itself`.

**What this is and what it is not.** It is the algebraic form of quantization \[67\] obtained for a field from its seat: a ring with an adjoint, the observables on the line, and a commutator that is not zero exactly where the fold moves a reading. The adjoint of the ring of values is still given; where the values commute it may be taken as the identity, and then nothing but the fold is used. With one fold, the one quantity that fails to commute with the readings is the fold, of period two; a seat with more maps has more, one for each. Whether a pair with commutator one exists is the subject of Section 20.6. The numerical twin of Section 21 does not cover this subsection.

### 20.6 The canonical pair: forced on a seat with a count, impossible on a finite seat

A pair of quantities is canonical when its commutator is one \[68\]. Section 20.5 found one quantity that fails to commute with the readings, the fold, because the seat there carries one map. This subsection settles where a canonical pair can be and where it cannot. The theorems are Parts VI to X of Appendix S.

**In any ring.** If *P**Q* − *Q**P* = 1 then *P**Q*^(n + 1) − *Q*^(n + 1)*P* = (*n*+1)*Q*ⁿ for every *n* (`a_canonical_pair_against_a_power`). Where one is not zero and no whole multiple annihilates an element, no power of *Q* is zero (`a_canonical_pair_is_never_nilpotent`): the quantities 1, *Q*, *Q*², … never end. If the ring has any additive reading *τ* with *τ*(*a**b*) = *τ*(*b**a*) that is not zero on one, no pair is canonical (`no_canonical_pair_under_a_trace`). A pair whose commutator is a constant *c*, with an inverse *d* of *c* that commutes with *Q*, becomes canonical when *P* is measured in the unit *d* (`the_constant_is_a_choice_of_unit`). The algebra therefore fixes the commutator as one; the size of the constant in any unit is a measurement. The commutator of two observables is reversed by the adjoint (`the_commutator_of_two_observables_is_reversed`), so where no element has additive order two and one is not zero, two observables never have commutator one (`two_observables_never_have_commutator_one`). The constant of a canonical pair of observables is a quantity the adjoint reverses.

**A finite seat.** Every quantity that acts on the readings of a finite seat is a matrix indexed by the seat. A reading is a diagonal one. Every map of the seat is one, and it moves a reading across itself whether or not it is its own inverse (`every_map_moves_a_reading_across`); the ring of Section 20.5, with any family or any group of maps in place of the one fold, lies among these matrices. With values in a field of characteristic zero and a seat that is not empty, no pair of them is canonical (`no_canonical_pair_on_a_finite_seat`). This is the classical fact \[65\], obtained here from the trace.

**A seat with a shift.** Let *s* be a map of the seat and *q* a reading that the map raises by one. Shifting the reading *q**f* gives (*q*+1) times the shifted *f* (`the_weyl_form`), which is the canonical relation in the form of Weyl \[69\]; the difference *f* ∘ *s* − *f* and the coordinate have commutator the shift (`the_difference_against_the_coordinate`). With values of characteristic zero such a seat is infinite: the shift never returns from any point (`a_seat_with_a_coordinate_along_its_shift_is_infinite`), and a finite seat that is not empty has no coordinate along any shift (`a_finite_seat_has_no_coordinate_along_a_shift`).

**The ladder.** Let the seat be any seat *Y* together with the whole numbers: a state is a point of *Y* and a count. The step up sends the reading at count *n* to count *n* + 1 (`the_step_up_raises_the_count`); the step down returns it, weighted by the count. On every reading and at every state, down after up less up after down is the reading itself (`the_ladder_is_a_canonical_pair`). Up after down multiplies a reading by the count of the state (`the_count_is_the_product_of_the_ladder`), and down after up by the count and one (`down_after_up_is_the_count_and_one`). This is the form in which a field was first quantized \[70\]. The product of the ladder is the registration of Section 14 and the occupation number of Section 18.2: on a seat with a count the canonical pair and the count are one structure.

**The line.** With the polynomials as readings, the derivative and the position have commutator one (`the_canonical_form_on_the_line`), and the fold of the line reverses the derivative as it reverses the position (`the_fold_of_the_line_reverses_the_derivative`).

**The two cases.** A seat is finite or it is not. On a finite seat no pair of quantities is canonical, whatever maps and whatever quantities are admitted. On a seat that carries a count the ladder is canonical and its product is the count. The theorem `the_canonical_question_is_decided_by_the_seat` binds the two with the infinity of a seat with a shift. A proposal that the states of a field are finite in number is a case of the first; a proposal that they carry a count is a case of the second; and a proposal of a canonical pair on a seat of any other description must make that seat infinite, by the first. Which seat the states of a given field form is not a question for proof.

**What this subsection leaves.** The ladder is built here on a seat given with its count, and no space of states is represented. Section 20.7 closes both.

### 20.7 Nothing left outside: every infinite seat, and the Hilbert space

Section 20.6 left two things open. A canonical pair was built on a seat given with its count, and no space of states was represented. This subsection closes both, and with them the completion, the registrations of the count and the uniqueness of the ladder. The theorems are Parts XI to XIV of Appendix S.

**Every infinite seat.** An infinite seat holds a copy of the whole numbers (`every_infinite_seat_holds_the_whole_numbers`), and it is matched, one to one and onto, with itself taken together with the whole numbers (`every_infinite_seat_is_a_seat_with_a_count`). A seat that is not empty is so matched exactly when it is infinite (`a_seat_carries_a_count_iff_it_is_infinite`). The ladder of Section 20.6 is carried across any such matching (`the_ladder_carries_across_a_matching`); its two steps are linear maps of the readings, and in the ring of all linear maps of the readings their commutator is one (`a_seat_matched_with_a_count_carries_a_canonical_pair`). So every infinite seat carries a canonical pair, with values in any commutative ring (`every_infinite_seat_carries_a_canonical_pair`). Every linear map of the readings of a finite seat is a matrix indexed by the seat, so Section 20.6 covers all of them (`no_canonical_pair_among_the_quantities_of_a_finite_seat`). The dichotomy is exact: a seat that is not empty carries a canonical pair among the linear maps of its readings exactly when it is infinite, with values in a field of characteristic zero (`a_seat_carries_a_canonical_pair_iff_it_is_infinite`).

**What the dichotomy selects.** It selects by the size of the seat and by nothing else. The points of a line are an infinite seat, so the readings of a classical configuration carry a canonical pair among their linear maps as well. The existence of a canonical pair therefore does not separate a quantum description from a classical one. What separates them is which quantities are the observables and which readings are the states, and that is read from the field, not from the seat alone.

**The ladder under its pairing.** With each count weighted by its factorial, the step up on one side of the pairing of two readings is the step down on the other, up to every count (`the_ladder_is_adjoint_under_the_weighted_pairing`). Under that pairing the two steps are adjoint to each other, and their product, the count, is an observable.

**The Hilbert space is an instance.** Every space with an inner product, real or complex, complete or not, of any dimension, is a form in the sense of Section 20.3: `everySpaceWithAnInnerProductIsASpectralSeat` gives the form, it is the inner product itself (`the_form_of_the_seat_is_the_inner_product`), and no state but zero has norm zero (`a_state_that_is_not_zero_has_a_norm`). The bounded quantities of a Hilbert space \[66\] are a ring with an adjoint (`theBoundedQuantitiesOfAHilbertSpaceAreARingWithAnAdjoint`), and the adjoint of that ring is the adjoint of the form (`the_adjoint_of_the_ring_is_the_adjoint_of_the_form`). An observable is symmetric under the form (`an_observable_of_a_hilbert_space_is_symmetric_under_its_form`). The two theorems of Section 20.3 then apply as they stand: the registrations of an observable are on the line (`the_registrations_of_an_observable_of_a_hilbert_space_are_on_the_line`), and states with different registrations are orthogonal (`states_of_a_hilbert_space_with_different_registrations_are_orthogonal`). The value of an observable in any state is on the line (`the_value_of_an_observable_in_any_state_is_on_the_line`), and on a space that is not the zero space two observables never have commutator one (`two_observables_of_a_hilbert_space_never_have_commutator_one`). A Hilbert space with its bounded quantities is therefore one algebraic quantization of Section 20 together with one spectral seat of Section 20.3. It is a case of the theorem and not a structure beside it.

**No bounded canonical pair.** In any ring with a norm over the real or the complex numbers, where one is not zero, no pair has commutator one (`no_canonical_pair_in_a_ring_with_a_norm`). The proof is Section 20.6 and one inequality: *P**Q*^(n + 1) − *Q*^(n + 1)*P* = (*n*+1)*Q*ⁿ with no power of *Q* zero bounds every whole number by twice the product of the norms of the pair. This is the classical result \[65, 71\], here a corollary of the identity in any ring. So among the bounded quantities of a Hilbert space that is not the zero space no pair is canonical (`no_canonical_pair_among_the_bounded_quantities_of_a_hilbert_space`), whatever its dimension. With the dichotomy above: a canonical pair exists exactly on an infinite seat, and on a space with a norm it is a pair of quantities without a bound. The ladder is that pair.

**The converse.** Let a ring with an adjoint over the complex numbers have a positive reading *ω*: a linear reading with *ω*(*a*^(†)) = ω̅(̅a̅)̅ and *ω*(*a*^(†)*a*) of real part at least zero \[67, 72\]. Then *ω*(*a*^(†)*b*) is a form on the ring (`readingForm`), reversed by conjugation (`the_form_of_a_reading_is_conjugate_symmetric`), and the ring acts on itself with its adjoint the adjoint of the form (`the_ring_acts_with_its_adjoint_the_adjoint_of_the_form`). Every observable of the ring is symmetric under it (`an_observable_of_the_ring_is_symmetric_under_the_form`), so the two theorems of Section 20.3 hold for every observable of every ring with an adjoint. The overlap of two states is bounded by their norms (`the_overlap_is_bounded_by_the_norms`), and the ring carries the states of norm zero into themselves (`the_states_of_norm_zero_are_carried_into_themselves`), so it acts on the states taken up to those. Every ring with an adjoint and a positive reading is thus a space with a positive form on which the ring acts by its adjoint.

**The Hilbert home.** That space completes. A ring with an adjoint and a positive reading maps linearly onto a dense part of a Hilbert space, with the form of the reading carried to the inner product and the states of norm zero sent to zero (`a_ring_with_a_positive_reading_has_a_hilbert_home`) \[66, 72\]. With the instance above, the two directions are closed: every Hilbert space is a ring with an adjoint and a form, and every ring with an adjoint and a positive reading lies densely in a Hilbert space. The theorem `the_hilbert_space_is_subsumed` binds the instance for every Hilbert space that is not the zero space.

**The registrations of the count.** The count of Section 20.6 is the one observable without a bound that the paper builds. If it multiplies a reading that is not zero by one value, that value is a whole number, where the values have no divisors of zero (`every_registration_of_the_count_is_a_whole_number`); and every whole number is so registered, at every point of the other seat, where one is not zero (`every_whole_number_is_a_registration_of_the_count`). Its registrations are the whole numbers and no others. A reading carried at count zero alone is sent to zero by the step down (`the_ladder_has_a_ground_state`).

**The ground state.** Take any canonical pair of linear maps *P*, *Q* of any space, and a state *v* that *P* sends to zero. Then *P**Q*^(n + 1)*v* = (*n*+1)*Q*ⁿ*v* (`a_ground_state_carries_the_ladder`) and *Q**P* multiplies *Q*ⁿ*v* by *n* (`the_count_registers_each_rung`). Where no whole multiple annihilates a state and *v* is not zero, no rung *Q*ⁿ*v* is zero (`no_rung_is_empty`), and over a field of characteristic zero the rungs are linearly independent (`the_rungs_are_independent`). So the pair acts on the rungs above its ground state by the rule of the ladder and by no other. A canonical pair with a ground state holds one copy of the ladder, and any two such copies are matched rung to rung. This is the uniqueness the ladder needs, and it uses no norm.

**The boundary of the axiom of choice.** Each theorem of Appendix S is guarded by the weakest grade that admits the axioms Lean prints for it on both toolchains (Appendix F). Table 20.7 counts the 110 theorems by Part and by grade. In Parts I to X, 36 of 46 are guarded free of choice, and 10 admit it: where the proof uses excluded middle or the finite sets, matrices and polynomials of the library, and, for the two theorems of Part VI on observables, where the library of Lean 4.33.1 proves a lemma they use with choice. In Part XI the argument itself uses the axiom: the matching of an infinite seat with itself and the whole numbers is a theorem of choice, and the set theory without the axiom does not prove that an infinite set holds a copy of the whole numbers \[73\]. The two theorems of Part XI that take the matching as given are guarded free of choice. In Parts XII and XIII the values are the real and the complex numbers, which the library builds with the axiom, and all 17 theorems admit it. In Part XIV four of eight admit it: the Hilbert home with the numbers, the two theorems on the registrations of the count with excluded middle, and the independence of the rungs with the eigenspaces of the library; the four theorems on the ground state before it do not. Part XV holds the two statements of Sections 18.2 and 19, and all four admit it. In Part XVI, the free field of Section 20.8, ten of thirteen admit it, with excluded middle on whether a count is zero, with the finite sums of the library, and, for the three theorems on steps of different modes, with a lemma that the library of Lean 4.33.1 proves with choice; that Part uses no matching, since its seat is given with its counts. Part XVII, Section 20.9, admits it. In Part XIX, Section 20.10, five of six are guarded free of choice, and two of those admit no axiom at all: the theorems on time, on the history, and on the law and the record. Part XX, on the outside clock, and the binding theorem, Part XXI, admit it with the numbers. The file has no Part XVIII. The half of the dichotomy that forbids a canonical pair on a finite seat needs no matching; the half that supplies one on every infinite seat is of the grade of choice, and on a seat given with its count it is not.

**Table 20.7 · The 110 theorems of Appendix S by the grade of their guards**

- **I** · Theorems: 6; No axiom: 2; Extensionality or quotients only: 4; Axiom of choice admitted: 0
- **II** · Theorems: 8; No axiom: 1; Extensionality or quotients only: 7; Axiom of choice admitted: 0
- **III** · Theorems: 8; No axiom: 1; Extensionality or quotients only: 7; Axiom of choice admitted: 0
- **IV** · Theorems: 3; No axiom: 0; Extensionality or quotients only: 1; Axiom of choice admitted: 2
- **V** · Theorems: 2; No axiom: 0; Extensionality or quotients only: 2; Axiom of choice admitted: 0
- **VI** · Theorems: 6; No axiom: 0; Extensionality or quotients only: 4; Axiom of choice admitted: 2
- **VII** · Theorems: 4; No axiom: 1; Extensionality or quotients only: 2; Axiom of choice admitted: 1
- **VIII** · Theorems: 4; No axiom: 2; Extensionality or quotients only: 2; Axiom of choice admitted: 0
- **IX** · Theorems: 2; No axiom: 0; Extensionality or quotients only: 0; Axiom of choice admitted: 2
- **X** · Theorems: 3; No axiom: 0; Extensionality or quotients only: 0; Axiom of choice admitted: 3
- **XI** · Theorems: 9; No axiom: 0; Extensionality or quotients only: 2; Axiom of choice admitted: 7
- **XII** · Theorems: 12; No axiom: 0; Extensionality or quotients only: 0; Axiom of choice admitted: 12
- **XIII** · Theorems: 5; No axiom: 0; Extensionality or quotients only: 0; Axiom of choice admitted: 5
- **XIV** · Theorems: 8; No axiom: 0; Extensionality or quotients only: 4; Axiom of choice admitted: 4
- **XV** · Theorems: 4; No axiom: 0; Extensionality or quotients only: 0; Axiom of choice admitted: 4
- **XVI** · Theorems: 13; No axiom: 0; Extensionality or quotients only: 3; Axiom of choice admitted: 10
- **XVII** · Theorems: 4; No axiom: 0; Extensionality or quotients only: 0; Axiom of choice admitted: 4
- **XIX** · Theorems: 6; No axiom: 2; Extensionality or quotients only: 3; Axiom of choice admitted: 1
- **XX** · Theorems: 2; No axiom: 0; Extensionality or quotients only: 0; Axiom of choice admitted: 2
- **XXI** · Theorems: 1; No axiom: 0; Extensionality or quotients only: 0; Axiom of choice admitted: 1
- **All** · Theorems: 110; No axiom: 9; Extensionality or quotients only: 41; Axiom of choice admitted: 60

**Outside the file, and why no theorem here needs it.** Two classical theorems are formalised neither in the file nor in the library it uses. The first is the spectral theorem for a general observable without a bound. The one such observable this paper builds is the count, and it is already a coordinate: Section 20.6 gives it as multiplication by the count, and this subsection gives its registrations as exactly the whole numbers. No statement of the paper concerns another. The second is the uniqueness of a canonical pair in the form of Weyl on a Hilbert space \[74\]. No statement of the paper rests on it: the dichotomy is about existence, and the uniqueness the ladder needs is proved above, for a canonical pair with a ground state. For infinitely many modes that uniqueness fails, so it could not have been a premise. The extension of a quantity with a bound from the dense image to the whole of the Hilbert home is the library’s extension by continuity; the ladder has no bound, and no theorem uses the extension. No law of motion is given and the size of the constant is measured, as Section 20.6 states. The numerical twin of Section 21 does not cover Sections 20.6 to 20.10.

### 20.8 The free field of quanta

Section 20.6 put one count on a seat. A field has many modes, and each has its own. Take as the seat the assignments of a whole number to every mode. That the states of a field are such assignments is the premise of this subsection; Section 20.9 proves that no proof decides it. Everything else here is a theorem, in Part XVI of Appendix S, and none of it uses the axiom of choice in its argument: the seat is given with its counts.

**Each mode a canonical pair, and the modes apart.** For each mode there is a raising and a lowering. Lowering after raising, less raising after lowering, is the reading itself (`each_mode_is_a_canonical_pair`), and raising after lowering multiplies a reading by the number of quanta in the mode (`the_count_of_a_mode`). The raising and lowering of two different modes may be done in either order (`lowering_one_mode_commutes_with_raising_another`, `raising_two_modes_commutes`, `lowering_two_modes_commutes`). These are the commutation relations of a free field of quanta that obey the counting of Section 18.2 \[64, 70\].

**The energy and the law of motion.** Give each mode a frequency, in any commutative ring of values. Over a finite set of modes, the quantity that raises after lowering in each mode, weighted by its frequency, multiplies a reading by the sum of the counts each times its frequency (`the_energy_is_the_sum_of_the_counts`): the energy of a state is its quanta, each at the frequency of its mode. One quantum more or fewer in a mode moves the energy by that frequency (`the_energy_moves_by_the_frequency`). The commutator of the energy with the raising of a mode is the frequency times the raising (`the_law_of_motion_of_raising`), and with the lowering it is the frequency times the lowering, reversed (`the_law_of_motion_of_lowering`). This is the law of motion of the quantities in the form of the commutator with the energy \[68\]. The paper gives it in that form; it does not integrate it in time.

**The count and a half.** In any ring, for a canonical pair *a*, *b*, the square of their sum less the square of their difference is 4*b**a* + 2 (`the_energy_of_a_mode_is_the_count_and_a_half`). With *b**a* the count, the quantity that stands for the energy of an oscillator is the count and one half. The half is present when the count is zero. It is forced by the commutator and by nothing else.

**Two polarisations.** Let each mode carry two polarisations, as the plane wave of Section 17.3 does. The mirror exchanges the counts of the two, mode by mode; it is its own inverse (`the_mirror_of_the_quanta_is_its_own_inverse`); raising a quantum of one polarisation, read through the mirror, is raising a quantum of the other (`the_mirror_exchanges_the_two_polarisations`); and where the two polarisations of a mode have one frequency the energy is kept by the mirror (`the_energy_is_kept_by_the_mirror`). So the energy is an observable in the sense of Section 20.5, and the mirror is the fold of this seat.

**What this is.** It is the free field: quanta that do not act on one another, on a seat whose modes are given. Nothing in it is special to one field. It applies to any field whose states are such assignments, and light is the case of the textbooks. Under the postulate of gravity the gravitational wave is not a case (Sections 10.2 and 23.4). It contains no interaction between the quanta and no reaction of the quanta on the geometry that carries the modes.

### 20.9 What no proof decides

Two things have been left to measurement throughout: which seat the states of a field form, and the size of the constant. This subsection proves that they are left there of necessity. The theorems are Part XVII of Appendix S.

**The seat.** There is a seat that carries a canonical pair, and there is a seat that carries none (`no_proof_decides_the_seat`). Both are seats in the sense of this paper, and every theorem of it holds of both. A statement that holds of one and fails of the other cannot follow from what the two share. So no theorem of this paper, and no theorem from its premises alone, says which of the two a given field is.

**What a measurement must find.** A seat is infinite exactly when some reading of it takes every whole number as a value (`a_seat_is_infinite_iff_a_reading_takes_every_whole_number`), and on a finite seat every reading takes finitely many values (`on_a_finite_seat_every_reading_takes_finitely_many_values`). To place a field on the infinite branch is to find a quantity whose registrations do not end; to place it on the finite branch is to bound every one. That is a statement about registrations, and registrations are measured.

**The constant.** On every infinite seat, and for every value *c* in the ring of values, there is a pair of quantities whose commutator is *c* (`no_value_of_the_constant_is_forced`); and by Section 20.6 any pair whose constant has an inverse becomes canonical in the unit of that constant. The algebra holds every value at once and prefers none. The size of the constant in the units of a laboratory is therefore not a consequence of the algebra.

These three statements are theorems. What they leave open is a fact about a field, and they prove that it is one.

### 20.10 Time, and the geometry as a reading

Two things remain to be placed: time, and the geometry on which the modes of Section 20.8 stand. The theorems are Parts XIX and XX of Appendix S.

**Time is no quantity.** The count is the energy of a mode in its own unit. No linear map of the readings has commutator one with the count, on a seat with a count that is not empty and where one is not zero (`the_count_has_no_canonical_partner`). The step up and the step down are a canonical pair; the energy has no such partner. So among the quantities of the ring there is none that stands to the energy as position stands to momentum, and time is not a quantity. This is the algebraic form of a classical observation on the time of quantum theory \[75\]. It leaves time two places: the count of registrations, and a label.

**The fixed whole holds the history.** Let *U* be any step of the readings of a system. Take a reading of the system together with a count, and let the joint step keep it: its slice at each next count is the step of its slice before. Then its slice at count *n* is the *n*-th step of its slice at count zero (`a_reading_kept_by_the_joint_step_is_its_own_history`), and every history arises so (`every_history_is_a_reading_kept_by_the_joint_step`). A reading that is fixed as a whole therefore contains a whole history, read against the count. A total that does not change is no obstacle to change within it \[76\].

**The law and the record.** Let a family of maps act on the records and on the slicings of them, and let no slicing be fixed by every map. Then no slicing chosen by the law alone, the same for every record, is carried by the maps (`a_law_kept_by_every_map_prefers_no_slicing`). Yet each record may carry a slicing of its own, carried by every map from a record to its image (`a_record_may_carry_its_own_slicing`). The two do not conflict. A slicing belongs to a record and not to the law.

**The common now.** The record of this universe carries one. The background radiation is at rest in one frame, the motion of the Earth against it is measured \[77\], and the cosmic time of cosmology is the time of that frame. It is a registration of the matter that fills the universe. By the two theorems above it sets no frame into the law: the local law is the same in every frame, and the record supplies the now. The time of a clock and the time of the cosmos are both registrations, the first of a path and the second of the record, and they are not rivals.

**What is registered does not depend on the frame.** An instrument that reads acceleration reads it in every frame, while no instrument reads rest. Two clocks that part and meet again show two totals, and both totals are registered facts on which every account agrees. Time, in the sense of this paper, is what is registered: the count along a path. That is why a relabelling of the slices changes nothing that is read.

**The size of a constant, twice.** By Section 20.6 the commutator of a canonical pair is one, and its size in a unit is a choice of that unit. The speed of light stands the same way. Since 1983 its number is fixed by the definition of the metre \[78\]; what is tested is that it is the same in every direction and for every motion of the source. In both cases the number is a convention and the invariance is the content.

**The geometry as a reading.** By Section 20.5, where the values commute the readings commute: readings alone hold no commutator. Under the postulate of gravity every quantity of the field is a function of the registered record, so the field holds none and has no canonical pair of its own (Section 23.4). That nature’s field meets the postulate is not a theorem: there is a ring with an adjoint in which all quantities commute and one in which two do not, and every theorem of this paper holds of both (`no_proof_decides_whether_a_field_holds_a_commutator`). Section 23.7 states how the form and the value of that question are each settled. The free quanta of Section 20.8 are existents counted on a geometry. They do not make the geometry a counted existent.

**What an outside clock registers at a horizon.** For a mass *m*, the time an outside clock registers for a ray to cover a step of radius is *r*/(*r*−2*m*) per unit of radius (`the_rate_of_the_outside_clock_along_a_ray`), and the time for a ray between a radius *r* and a fixed radius grows past every bound as *r* approaches 2*m* from outside (`the_outside_clock_never_registers_the_crossing`). No signal from the horizon or from within it is registered outside at any finite time. The interior is therefore no part of the exterior record. The theorem speaks of the outside clock alone; what a body that falls registers by its own clock is the subject of Section 10.3, which proves that it is finite.

## 21. The Numerical Twin

The twin of Appendix P checks the statements by exhaustion on small cases. It is in integer arithmetic throughout.

- **A** · What is enumerated: The 270 seats on 4 points with a registration into 3 values, 27 of them vacant, and the 16 configurations of each; Checks: Form and witness put every existent on the line; a witnessed configuration has as many registrations as existents; each existent of a folded configuration is whole or by halves; one existent off the line ends the count; on a vacant seat a witnessed existent stands alone; on a seat whose registration tells apart its line, which the twin calls faithful, a folded configuration is witnessed exactly when on the line
- **B** · What is enumerated: The 162 particles with charges in { − 1, 0, 1} and frequency in {0, 1}: 2 neutral and 160 charged; Checks: The particle map fixes exactly the neutral; gravity counts the pair exactly when it is neutral; a charged particle is two on one reading
- **C** · What is enumerated: The 18 modes with one charge in { − 1, 0, 1}, frequency in {0, 1} and rate in { − 1, 0, 1}: 6 stationary and 12 decaying; Checks: The time mirror fixes exactly the stationary; the level tells the stationary apart; a decaying mode is two on one level
- **D** · What is enumerated: The 64 configurations of a seat of 6 points; Checks: Recording is one step; a configuration is its own record exactly on the line
- **E** · What is enumerated: The 729 pairs of maps of 3 points, no structure asked of them, with every reading into 2 values they keep; Checks: Every kept reading factors through the orbit map; a configuration closed under both maps and counted lies on their fixed set
- **F** · What is enumerated: The 64 configurations of 10 particles closed under the particle map; Checks: Matter with its antimatter is neutral as a whole
- **G** · What is enumerated: The periods 1 to *p* − 1 in arithmetic modulo the primes 5, 7, 11, 13 and 17; Checks: A symmetry of period *n* has at most *n* labels
- **H** · What is enumerated: The 49 waves with polarisations from  − 3 to 3; Checks: Parity is an involution, fixes the waves with no cross part and keeps the energy; the two helicities are two on one energy
- **I** · What is enumerated: The 8 assignments of 3 quanta to 2 modes and their 6 relabellings; Checks: Relabelling keeps the occupation numbers; an assignment is fixed by every relabelling exactly when in one mode
- **J** · What is enumerated: The 6561 pairs of 2 by 2 matrices with entries  − 1, 0, 1, the transpose as the adjoint; Checks: No commutator is a nonzero multiple of the identity; for two symmetric matrices the adjoint reverses the commutator

Twenty-four checks pass and none fails.

**The measurements.** The first bears on the first premise, the third on the second, and the second on the two together. The ratio of charge to mass of the antiproton equals that of the proton to 16 parts in 10¹² \[57\]. Antihydrogen released in a vertical trap falls toward the Earth with an acceleration of 0.75 ± 0.13 ± 0.16 in units of *g* \[19\], which is within 1.2 of its combined uncertainties of the value for matter and 8.5 of them from the opposite sign. Bodies of titanium and of platinum fall alike to parts in 10¹⁵ \[11\].

Four limits are stated. Part G is in arithmetic modulo a prime, where the theorem is for every field, and Part J takes the transpose as the adjoint. The twin enumerates small cases and the theorems are for every seat. Part C carries one charge where the model carries four. And no number of the twin enters any proof.

## 22. Discussion: The Reading

The derivation above uses a set, an involution and a map the involution keeps. This section states where the premises come from and marks what is theorem and what is premise.

**Why a fold.** Each of the three folds of Section 17 is a symmetry that physics already has: the exchange of a particle with its antiparticle \[54, 56\], the reversal of time on the rate of a mode, and the parity of a wave. That nature has them is premise. What the paper proves is what any such fold forces on a count.

**Why a registration is what the fold keeps.** A reading that is to be a registration of a symmetry cannot depend on which side was read. The energy is such a reading for the particle map, and the level is one for the time mirror. The charges are not, and the file proves it. The premise is that gravity reads the frequency of the energy and nothing else; that it reads nothing of the charges is the equivalence of the two masses and is measured \[11\].

**What is new and what is not.** The triaxial theorem is one line, and it is not new to this paper: the files of the Lean Library Reference carry it. What this paper adds is the statement of what it makes of the members: atoms, counted by the registration, with the complement that in a folded configuration an existent off the line is two on one registration, and the reading of both on the particle map and the time mirror. It adds that the argument needs no involution and holds for any family of maps, with the orbit map as the one registration every other factors through; that the isolation of the labels of a linear symmetry of finite period is a conclusion; and that every ring with an adjoint is a seat on which a commutator of two observables that is not zero stands off the line, where the ring has no element of additive order two. It adds the field itself: the adjoint constructed from the fold, the canonical pair decided by the size of the seat, the Hilbert space as a case, the free field on one premise, and the proof that neither the seat nor the constant is decided by proof. That a neutral particle is its own antiparticle \[62\], that antimatter falls \[19\], that a decaying state has a width \[59\], that no bounded pair is canonical \[65, 71\], that a positive reading gives a Hilbert space \[67, 72\], that the energy has no canonical partner \[75\] and that a fixed whole holds a history \[76\] were known. What Sections 20.5 to 20.10 add is the placing: each is a case of the statements on a ring with an adjoint, on one seat, with its proof checked by the kernel.

**What the paper does not claim.** It does not derive Planck’s constant or any level of any atom \[58, 63\]. It gives the free field of quanta on one premise (Section 20.8) \[61\], and the theorem on quantization does not say whether any field of nature meets that premise: Section 20.9 proves that no proof decides it. For the field of gravity no experiment has decided it, and Section 23.4 proves what the postulate of gravity gives: the gravitational wave does not meet it. It does not derive the size of any commutator, and it does not derive or refute any result of a particular quantization (Section 20.4). Section 20.5 gives the readings of a field a ring with an adjoint, and Section 20.6 proves where a pair with commutator one exists and where it cannot; Section 20.7 proves that a seat that is not empty carries such a pair among the linear maps of its readings exactly when it is infinite, with values in a field of characteristic zero, and that every Hilbert space is a case of Sections 20 and 20.3; none of the three says which seat the states of a field of nature form. That the occupation numbers are the finest registration of identical quanta (Section 18.2), and that a symmetry with a full turn and no finite period labels its states by integers (Section 19), are proved in Appendix S, Part XV. It claims that on every seat form and witness make atoms counted by the registration, that in a folded configuration the count fails wherever an existent stands off the line, and that gravity, the level and the energy of a wave are three registrations of physics on which this is read.

## 23. Gravity and Quantum Gravity

Sections 1 to 10 give the law of gravity and its solution. Sections 11 to 22 give the theorem on quantization and place on one seat the canonical pair, the Hilbert space and the free field of quanta. This section joins them. It states what the two say together about the quantum structure of gravity under one postulate, the postulate of gravity, and it marks what in that statement is theorem, what is postulate and what no proof decides. The theorems are Appendix T.

### 23.1 No reading is a member of a canonical pair

Take any seat, a ring of values whose multiplication commutes, and the readings of the seat with values in it. The quantities are the linear maps of the readings, as in Section 20.6, and a pair of quantities is canonical when its commutator is one. A reading *f* is itself a quantity: it acts on the readings by multiplying, point by point (`quantity`).

Four statements hold for every seat and every such ring.

1.  Readings commute (`readings_commute`). A sum of readings is a reading and a product of readings is a reading (`a_sum_of_readings_is_a_reading`, `a_product_of_readings_is_a_reading`). Whatever is computed from readings by sums and products is a reading.
2.  A quantity that commutes with every reading is a reading: the one it gives the constant reading one (`a_quantity_that_commutes_with_every_reading_is_a_reading`). The readings are all that commutes with the readings.
3.  On a seat that is not empty, with values in which one is not zero, no linear map of the readings has commutator one with a reading (`no_reading_has_a_canonical_partner`), and none stands second to a reading in such a pair (`no_reading_is_first_in_a_canonical_pair`). So no reading is a member of a canonical pair, with another reading or with any other quantity (`no_reading_is_a_member_of_a_canonical_pair`, `no_two_readings_are_canonical`).
4.  Under the same conditions, if two quantities have commutator one, neither is a reading (`in_a_canonical_pair_neither_member_is_a_reading`).

The proof of the third is one evaluation. Take the reading that is one at a single point *x* and zero elsewhere. A reading *f* multiplies it by the number *f*(*x*) (`a_reading_keeps_the_reading_of_a_point`), so a linear map *P* gives the same value at *x* applied before *f* or after it. The commutator of *P* and *f*, applied to that reading and read at *x*, is zero. The identity gives one there. So the commutator is not the identity.

The count of Section 20.10 is a reading of a seat with a count, so the statement there that the count has no canonical partner is a case of the third. The ladder of Section 20.6 is a canonical pair, and by the fourth neither its step up nor its step down is a reading. Both are shifts of the seat. The dichotomy of Section 20.7 says when a canonical pair exists. The fourth statement says of what it is made: never of a reading.

### 23.2 The other side: where no single point is read

The third statement is for the space of all readings of the seat. Its proof uses the reading of one point. A space of readings that leaves out the reading of every single point is another matter, and the other side is a theorem as well. On the polynomials in one variable, the derivative and multiplication by the variable have commutator one (`where_no_point_is_read_a_reading_has_a_partner`). Multiplication by the variable is a reading of the line, and here it has a partner. No polynomial is the reading of a single point. This is the pair of position and momentum \[68, 61\] in its algebraic form.

The bar is not confined to the space of all readings. Take any space of states, a subspace of the readings that a reading carries into itself. If a linear map on that space has commutator one with the reading, the space holds the reading of no single point, where one is not zero (`a_reading_with_a_canonical_partner_lives_where_no_single_point_is_read`). So a canonical pair with a reading in it exists only on a space of states from which the reading of every single point has been left out. The line is sharp on one side: a space of states that holds the reading of one point bars the partner. On the other side the polynomials show that a partner can exist, and no theorem here says that it must. None of these theorems says which space the states of a field of nature form.

### 23.3 The functions of a geometry commute

Sections 2 to 8 take the functions of a geometry to be a ring whose multiplication commutes. That is not a separate assumption. Take any ring of functions, commuting or not, a module of fields over it, and a metric with two of the properties Appendix A gives it, the fields `g_symm` and `g_smul` of its structure: it is symmetric, and it is linear over the functions in its first place. Let one field have square one or minus one, as every field of a frame has. Then any two functions commute (`a_symmetric_metric_with_a_field_of_unit_square_forces_the_functions_to_commute`). The proof takes two functions out of the two places of the metric in the two possible orders (`a_symmetric_metric_slides_two_functions_past_each_other`) and cancels the unit.

So no two functions of such a geometry have commutator one, where one is not zero (`no_two_functions_of_a_geometry_are_canonical`). The components of the metric and of every curvature are functions of the geometry. No two of them are a canonical pair. This needs no premise of physics. It follows from the definition of the geometry on which the law is forced.

Both conditions are needed, and a case shows each. Without the symmetry the functions need not commute: on the two by two matrices the product is linear in its first place and is one on the unit, and two matrices do not commute (`without_the_symmetry_the_functions_need_not_commute`). Without a field of unit square they need not either (`without_a_field_of_unit_square_the_functions_need_not_commute`). A geometry whose functions do not commute must therefore give up the symmetry of its metric, and a metric that is symmetric only up to an adjoint does so.

**No metric is needed.** That door closes on other ground. In the geometry of Appendix A the fields are a module over the functions and act on them by the rule of the product, and a function times a field acts as the function times the action. These are the fields `act_mul` and `smul_act` of its structure. From those two rules alone, for any ring, the commutator of two functions times any derivative of any function is zero (`the_commutator_of_two_functions_kills_every_derivative`). So if one field moves one function at unit rate, which is to say the geometry has one coordinate, any two functions commute (`a_coordinate_forces_the_functions_to_commute`). The same holds if one derivative is no divisor of zero (`one_derivative_that_divides_no_zero_forces_the_functions_to_commute`). In a ring with no divisors of zero, functions that do not commute are not differentiated at all: every field sends every function to zero (`functions_that_do_not_commute_are_not_differentiated`). Where nothing is differentiated the functions need not commute (`where_nothing_is_differentiated_the_functions_need_not_commute`), and there is no curvature to build a law from.

So the question whether conservation forces a law on a geometry whose functions do not commute has an answer, whatever its metric. If its fields are a module over its functions and it has one coordinate, its functions commute, as Sections 2 to 8 take them to. If its functions do not commute and have no divisors of zero, it differentiates nothing and has no law to force. In a ring with divisors of zero the first theorem still binds: every commutator kills every derivative. And where one is a sum of functions times commutators, nothing is differentiated, with no condition on divisors of zero (`where_the_commutators_reach_one_nothing_is_differentiated`); the two by two matrices over any commuting ring are such a ring (`in_the_two_by_two_matrices_the_commutators_reach_one`). What is left is a geometry whose fields are no module over its functions.

**The scalars.** In such a geometry the fields can be multiplied only by scalars that commute with every function, as the derivations of a ring that does not commute can be multiplied only by its centre. Let the functions be any ring, the fields a module over such scalars, and the metric symmetric and linear over the scalars. Let a frame resolve every field with the components of the metric as coefficients, as the frame of Appendix A does. For that sum to be a field, the components along the frame must be scalars, and the theorem takes them so. Then the metric of any two fields is a scalar (`the_metric_of_a_geometry_with_a_frame_is_scalar`). It commutes with every function (`the_metric_of_a_geometry_with_a_frame_commutes_with_every_function`), and no function has commutator one with it, in either place, where one is not zero (`no_function_is_canonical_with_the_metric_of_a_geometry_with_a_frame`). A field sends a function that commutes with all to a function that commutes with all (`a_field_keeps_the_functions_that_commute_with_all`). So the scalars, under the same fields, are a ring of commuting functions of the kind Sections 2 to 8 start from. The functions that do not commute are differentiated by the fields and never enter the metric. They stand on the geometry and are no part of it.

What remains outside is a geometry with no frame of fields that resolves them by the metric with scalar components, and a geometry given with no fields at all, by an operator in place of a metric \[79\]. The metric of the canonical accounts \[80\] is of the first kind: its fields are multiplied by ordinary functions, and its components along a frame of such fields are operators and no scalars. The theorems of this section do not reach it, and Section 23.4 meets it by the postulate alone. The frame, the contraction and the law of this paper are not defined on a geometry of either kind.

**Where a field differentiates.** In a geometry a field acts on the functions by the rule of the product. The commutator of a field with a function is then the derivative of the function along the field (`the_commutator_of_a_field_and_a_function_is_the_derivative`), so a field that moves a function at unit rate is its canonical partner (`a_field_that_moves_a_function_at_unit_rate_is_its_canonical_partner`). This is the coordinate and its translation. It is a fact of calculus and no quantum structure: the partner is a field and not a function, and the functions still commute. On the ring of all readings of a set of points, with constants unmoved, no field differentiates at all (`where_single_points_are_read_no_field_differentiates`). So the functions of the geometry of Sections 2 to 8, which are differentiated, are not all the readings of a set of points. In that they are like the polynomials.

Two rings are therefore kept apart. The functions of a geometry are readings of the points of spacetime, and Section 23.3 is about them. The readings of Section 23.1 are readings of the states of a field. Section 23.4 is about the quantities of the field of gravity itself.

### 23.4 What follows for gravity

Two statements follow, at two grades. The first needs no premise, and it is about a geometry of the kinds Section 23.3 treats, the geometry of Sections 2 to 8 among them. No two components of such a geometry, and no two functions computed from them, are a canonical pair. A canonical quantization cannot find its pair inside such a geometry. It must leave the kind, as the canonical accounts do when they give the metric components that are no scalars along any frame. The second is about the field of gravity as a whole, among the quantities of the states, and it needs one postulate.

**The postulate of gravity.** Section 23 adds one physical postulate to the premises of Sections 1.2, 11.2 and 20.8: the postulate of gravity of the companion paper on quantum mechanics \[111\], which states it with its source rule and its costs. This paper takes it whole.

**Postulate of gravity.** Gravity is sourced by registered matter. Each body sources gravity from one point, which carries the body’s mass as the body carries it, distributed about that point: the point takes the place and the motion that the body’s last registration of them recorded, and from there it moves by the source rule. A registration acts on a source, and on the field the source makes, only inside the registration’s own future light cone.

A registration is a writing that meets the criterion of \[111\]: a reservoir holds the outcomes in perpendicular copies, and the writing raised the reservoir’s entropy by at least *k*ln 2 for each bit the copies hold (`registersRecord`, `the_heat_of_a_registration_is_kT_log_n`). A record whose copies overlap never registers, whatever entropy its writing raised (`a_record_whose_copies_overlap_never_registers`), and a record written by a reversible turn registers at no temperature (`a_reversible_record_registers_at_no_temperature`). So a mass whose own fringe survives was never registered, and its source stays where its last registration put it. The source rule moves a source between registrations as a body of its mass would, from the place and the motion its last registration recorded, under the forces on the body averaged at equal weight over all of its unregistered internal levels, filled or not, and not over the levels its state fills at their weights; the part of a force that differs between those levels moves the branches and not the source \[111\]. The postulate excludes a source spread over a superposition: a gravity sourced by the average of a superposed mass puts the source where no registration ever finds the mass (`the_average_source_is_where_no_registration_finds_the_mass`), the reason the experiment of Page and Geilker reads \[81\].

The field `reads_record` of `Premises` is this postulate read for the weight of one particle: the weight is a function of the registered point. The first edition of this paper put in the postulate’s place a premise in three parts: that the geometry is a function of the registered point, that every such function acts on every state, and that over a time gravity multiplies each configuration by a number of size one. All three are withdrawn as premises. The first is read from the postulate below. The second is not needed. The third is replaced: under the postulate the number a configuration of one body takes from another body is set by that body’s registered source point, and not by its unregistered configuration (Section 23.5).

**What the postulate gives the field.** In this section a quantity of the field means a function of the state of the field: its value at a point, its rate there, or a curvature computed from them. On a space of states it acts as a quantity in the sense of Section 23.1, a linear map of the states, through a map that keeps sums and products, and the theorems below are stated for both. A pair of quantities is canonical when its commutator is one in the unit of its constant (Sections 20.6 and 23.1); in the units of a laboratory canonical quantization writes that commutator as *i*ℏ times the identity. A body’s source is a point, set by registrations and moved by the source rule, and no quantity of the states. Gravity is sourced by registered matter alone, so the field is the field the registered sources make, and every quantity of the field, its value at a point, its rate there and every curvature computed from them, is a function of the registered record. That step is read from the postulate and is not proved. The theorems take it from there. Functions of a record commute, and no two of them have a commutator that is a nonzero constant, on a record that is not empty (`the_quantities_of_a_field_read_off_the_record_commute`, `no_two_quantities_of_the_field_are_canonical`). The bar holds on every space of states. Let the quantities of the field act on the states through any map into a ring of operators on them that keeps sums and products, the states finite or not. On the square-integrable functions of a continuous coordinate the operators are taken on a common domain that each of them keeps, as position and momentum are taken on the rapidly decreasing functions, since neither is defined on every square-integrable function and no canonical pair is bounded \[65, 71\]. Then no two quantities of the field have for commutator any operator other than zero, *i*ℏ times the identity included (`on_every_space_of_states_the_field_of_the_record_holds_no_commutator`), and an operator that has such a commutator with a quantity of the field is no quantity of the field (`a_canonical_partner_of_the_field_is_no_quantity_of_the_field`). No condition on the states enters, and none on a single point. So under the postulate:

1.  No two quantities of the field of gravity are a canonical pair, on any space of states.
2.  A canonical partner of a quantity of the field, where one exists, is a quantity of something else: of matter.
3.  Canonical quantization asks for a pair with commutator *i*ℏ among the quantities of the field, the field and its conjugate. There is none for it to act on.

**The partner the textbooks give.** On the polynomials over a field, a potential that rises at a fixed rate has the derivative over that rate as its partner (`where_no_point_is_read_a_potential_of_fixed_rate_has_a_partner`), and on the square-integrable functions of the height of a body, where the potential of gravity rises at the fixed rate of a uniform pull, as it does over the height an interferometer spans at the Earth’s surface, it has the momentum of the body along the height as its partner, up to the constant of the commutator. The potential of a point is no such potential: its commutator with the momentum is *i*ℏ times its gradient, a function and no constant. The momentum is a quantity of the body. By the theorem above it is no quantity of the field. The neutron of Section 23.5 takes its phase from the potential of the Earth’s source, a quantity of the field, and its momentum stays its own. So the potential of a uniform pull can be one member of a canonical pair whose other member is a quantity of matter. That is the mechanics of the textbooks, and it is not a quantization of gravity. This is why the conclusion holds on a continuous coordinate, where the theorem of Section 23.2 leaves a reading a partner: the partner exists, and it is matter’s.

**Where single points are read.** On the space of all readings of a set of points, which holds the reading of each single point, the bar reaches every linear map of the states: no linear map has commutator *c* times the identity, *c* ≠ 0, with a reading, in either order (`no_reading_has_a_partner_at_any_nonzero_constant`; Section 23.1 for *c* = 1). A registration has finitely many outcomes, so the registered points of a run are a set of points of this kind, and the arms of an interferometer are such a set. The first edition took as a premise that every reading of the record acts on every state. The conclusion above does not use it.

This is a theorem from a postulate, and both are printed. The paper does not say that gravity is quantized in the canonical sense. The sense in which Part II reads gravity as quantized is the count of Section 26.4, and it is another sense. It says that under the postulate of gravity the field of gravity holds no commutator, on any space of states, and Section 23.7 states how the question of nature’s gravity is settled.

**The wave has no quanta.** Section 20.8 gives quanta to a field whose states are assignments of a count to each mode. On that seat the steps that raise and lower a count are a canonical pair, and the amplitude of the field, the sum of the two steps, is a quantity and no reading (Section 23.1). The amplitude of a gravitational wave is a quantity of the field of gravity: it is the first-order part of the metric in Appendix H. Under the postulate it and every step on it are quantities of the field, and no two quantities of the field are such steps, on any space of states (`the_field_of_the_record_has_no_ladder`). So the gravitational wave is no field of Section 20.8. It has no steps, no count of its own and no quanta. It is the field of the record of its sources. The fields of matter and of light are no quantities of the field of gravity, and Section 20.8 applies to them as it stands. Section 23.6 states what the amplitude of such a field does to the ground state.

**Time and the interior.** The count has no canonical partner, so time is no quantity beside the energy (Section 20.10). A law kept by every map prefers no slicing of time, and a record may carry one. No outside clock registers the crossing of a horizon, and the clock that falls registers a finite time (Section 10.3). On the reading of Part II, where to exist is to be registered, the interior is no existent for an outside observer. That last sentence is premise grade, and Section 10.3 marks it so.

### 23.5 A source in two places

A state need not be the reading of one point. This section states what the postulate does to a state that is spread over several configurations, and it is where the postulate meets experiment.

**Each configuration keeps its own reading.** A reading never moves one point to another: applied to the reading of the point *x* it gives zero at every other point (`a_reading_never_moves_one_point_to_another`). A reading acts on a state configuration by configuration, and each configuration is multiplied by the value the reading has there. Under the postulate the reading a test body takes from a source is the field of the source’s registered point, valued at each of the test body’s configurations. Each configuration of the test body takes its own value, and the source contributes one point, the same for every configuration of the source.

**The mean of a state is no quantity.** A map that multiplies a state by a value taken from the state itself is not linear (`a_reading_weighted_by_the_state_is_not_linear`). A geometry read off the mean of the state of its source is therefore no quantity of this paper, and the account in which it is so read \[81\] is not the paper’s. The postulate’s source is the registered point, moved by the source rule, and the two give different phases below. The phase that gravity gives a neutron in an interferometer \[82\] is the action of a reading of position, configuration by configuration, from the Earth’s registered source.

**Two bodies.** On a seat of two parts, a reading that is a product of a reading of each part sends a product of states to a product of states (`a_product_of_readings_of_the_parts_keeps_a_product`). A reading of the joint record that is no such product does otherwise: on two parts of two points each, if *u*(0,0)*u*(1,1) ≠ *u*(0,1)*u*(1,0), the reading *u* sends the product state to a state that is the product of no two states of the parts (`a_reading_of_the_joint_record_that_does_not_factor_entangles`). Under the postulate the reading of two bodies is a product. Body one’s configuration *i*, at the place *x*₁(*i*), takes the field of body two’s registered source point *s*₂, and body two’s configuration *j* takes that of *s*₁: the reading of the pair is *φ*(*x*₁(*i*),*s*₂)*φ*(*x*₂(*j*),*s*₁), a product of a reading of each body (`the_registered_sources_give_a_product_reading`). It has no twist, at every place of the sources and for every field *φ* (`the_registered_sources_entangle_nothing`). In phases, each pair of configurations takes body one’s phase from body two’s source plus body two’s phase from body one’s, and the four phases have no twist (`the_phases_from_the_sources_split`). So under the postulate gravity entangles no two masses, and the experiments proposed by Bose and coauthors and by Marletto and Vedral \[44, 45\] are expected to find no entanglement by gravity alone.

The first edition read gravity otherwise. It gave each configuration of an unregistered superposition the field of its own place, so that a pair of configurations at distance *r* took the Newtonian phase *K*/*r* of its own distance. With mass one’s branches at  ∓ *h* and mass two’s at *d* ∓ *h*, the pairs at distance *d* then gather 2*K*/*d* and the crossed pairs *K*/(*d*−2*h*) + *K*/(*d*+2*h*). The inverse distance bends (`the_inverse_distance_bends`), so the two differ (`the_quantized_phases_do_not_split`): the amplitudes take a twist and the masses entangle, as under quantized gravity and as present quantum theory computes from the potential of Newton \[94\]. That reading is withdrawn. It read the other body’s unregistered configuration, which no registration has read, and it contradicted the companion paper \[111\], which proves that the postulate’s masses stay a product. Either reading has no canonical partner (Section 23.1), so whether gravity entangles two masses is no test of a commutator in the geometry. It tests whether gravity reads the other body’s registered point or its unregistered configuration. That such entanglement need not show a carrier that is not classical has been argued before \[93\]. Under the postulate the carrier is classical, the registered sources, and two systems coupled only through a classical carrier do not entangle \[44, 45\].

**The numbers.** Take the parameters of the proposal of Bose and coauthors \[44\]: two masses of 10⁻¹⁴ kg, each split by 2*h* = 250 µm, their centres *d* = 450 µm apart, for *τ* = 2.5 s, with *K* = *G**m*²*τ*/ℏ. Mass two, split and unregistered, keeps its source at its centre, and mass one’s interferometer takes the phase *K*(1/(*d*−*h*)−1/(*d*+*h*)) between its branches (`sourcePhase`). It is above zero (`the_source_phase_is_positive`) and below the phase that the mean field and quantized gravity give at equal weights (`meanFieldPhase`, `the_source_is_not_the_mean_field`). The mean field reads the weights of mass two’s branches, and the postulate reads none (`the_mean_field_reads_the_weights`). A registration of mass two at the start of the run puts its source on the registered branch, and mass one takes 0.439508 rad or 0.125574 rad as mass two is found near or far (D2). Over the two outcomes at equal weights the mixture carries `registeredPhase`, the mean field’s phase, above the unregistered one (`the_registered_phase_is_the_mean_field_phase`, `registering_mass_two_moves_mass_one`), and a later registration gives a smaller phase (`a_later_registration_gives_a_smaller_phase`). Once mass two is registered, quantized gravity gives the same two phases run by run and the same mixture: the accounts part only where mass two is unregistered, and the move on registering is that separation read from the registered side. The twin of Appendix D builds each phase from the positions of the branches. The postulate gives 0.211670 rad. The mean field gives 0.282541 rad. Quantized gravity, and the first edition’s reading, give 0.282541 rad with mass one’s visibility 0.987706 and a concurrence of 0.156323 between the masses, while the twist of the postulate’s reading is 1.57 × 10⁻¹⁶, rounding alone (D1). Splitting mass two moves mass one’s phase by 0.070871 rad under quantized gravity and the mean field and by nothing under the postulate; registering mass two at the start moves it, over the outcomes at equal weights, by 0.070871 rad under the postulate and by nothing under quantized gravity (D1, D2). One mass alone, split across the levels 0 and +1 of an embedded spin of one, keeps its source on its arm of level 0, since the source rule averages the magnet’s pulls on the three levels, equal and opposite on +1 and −1 and none on 0, over all three, the empty level −1 among them, and their average is zero. Averaged over the two filled levels the source would sit between the arms and the phase below would not follow \[111\]. The mass takes the phase *K*(6/(5*R*)−1/*Δ*) (`oneMassPhase`), above zero (`the_one_mass_phase_is_positive`) and equal to the energy of Penrose and Diósi read as a phase (`the_one_mass_phase_is_the_collapse_energy_read_as_a_phase`): 189.235 rad for uniform spheres of radius *R* = 1 µm and arms *Δ* = 250 µm apart, where quantized gravity gives none (D3). Its arm on the source is bound to the sphere the source carries about its point, six fifths of *G**m*²/*R* for two coincident spheres, where a bare point would give three halves. An interferometer reads a phase modulo a turn, and a sphere of this mass at the density of diamond, of radius 0.8803 µm, takes 215.060 rad, four turns more. So the phase is read by its growth with the duration of the run: 75.6939 rad/s at *R* = 1 µm and 86.0241 rad/s at 0.8803 µm, against none under quantized gravity (D3). The companion paper \[111\] derives these numbers with their risks, the radius of the sphere first among them.

**What the postulate costs.** Einstein’s equation is forced from a conserved source (Sections 5 and 6), and the postulate is a rule for the source, so the two are read together here. Between registrations the postulate conserves the source. Each source moves as a body of its mass under the forces on it, and the two sources pull each other equally and oppositely, so the momentum of the sources is kept (`between_registrations_the_sources_keep_their_momentum`). On every stretch between registrations the law reads a conserved source, and the forced law holds there as Sections 5 and 6 force it. At a registration the postulate departs. A registration moves a source to its registered place with no force doing it. The energy of the two sources falls, on average at equal weights, by *G**m*²*h*²/(*d*(*d*−*h*)(*d*+*h*)) (`a_registration_moves_the_energy_of_the_sources`), never by more than 4*G**m*²*h*²/(3*d*³) when 2*h* ≤ *d* (`the_energy_a_registration_moves_falls_as_the_square_of_the_split`). One registration moves it further, at first order in the split: by *G**m*²*h*/(*d*(*d*−*h*)) toward the near branch, at most 2*G**m*²*h*/*d*², and by *G**m*²*h*/(*d*(*d*+*h*)) toward the far one, at most *G**m*²*h*/*d*² (`the_energy_one_registration_moves_falls_with_the_split`); the two moves have opposite signs, and at equal weights their first orders cancel. A run whose masses are registered on their branches need not balance (`a_run_need_not_balance`): its impulses differ by at most 64*τ**G**m*²*h*/(9*d*³) (`the_imbalance_of_a_run_falls_with_the_split`). The runs balance on their average when the weights of the registered branches sum to one (`the_runs_balance_on_their_average`), and the average imbalance never exceeds that of one run (`the_average_imbalance_never_exceeds_one_run`). At the parameters above the twin finds a run’s imbalance of 1.075 × 10⁻³¹ kg m/s against its bound 1.628 × 10⁻³¹, and an average energy moved of  − 1.240 × 10⁻³⁶ J against its bound 1.526 × 10⁻³⁶ J, about fifteen orders of magnitude below the heat *k**T*ln 2 = 2.871 × 10⁻²¹ J at 300 K of the registration that moves it (D4). So the forced law holds exactly between registrations, and the source it reads departs from conservation only at registrations, by amounts that fall as *h*/*d* for the momentum of a run and for the energy of one registration, and as (*h*/*d*)² for the energy averaged over the outcomes at equal weights.

The form that would close the account at a registration is not given here, and the direction it would take is stated. A point source moved to a place that no signal from the old one has reached, with no force doing it, cannot keep a local conservation law: the removal of its mass at one place and its arrival at another is a divergence of the source, supported at the registration, and a law of the family whose divergence vanishes identically cannot equal it. One form of the law leaves room. If only the part of the law with no trace is imposed, the divergence of the source need only be the gradient of a function, and the vacuum term, no longer constant, absorbs it \[112\]. A covariant source rule in that form would ask the departure at each registration to be such a gradient, and would carry the energy a registration moves into a vacuum term that varies over the spacetime. That is a further function, not the constant whose value `einsteinPremises` leaves free: the law of Sections 4 and 5 has constant coefficients, and the law with no trace, four times the Ricci curvature less the scalar curvature times the metric, is the member of that family with *a* = 4 and *b* =  − 1, which Section 5 excludes since its divergence is the gradient of the scalar curvature; it stands only imposed on the part of the source with no trace, and the forcing of that law is not given here. Whether the departure of the source rule is a gradient is not proved here.

### 23.6 The ground state, and the sum over histories

**The ground state.** Take a canonical pair *P*, *Q* and a state *v* with *P**v* = 0, as the ladder of Section 20.7 has. The amplitude *P* + *Q* sends *v* to one quantum (`the_amplitude_on_the_ground_state_is_one_quantum`), and its square sends *v* to *v* plus two quanta (`the_amplitude_squared_on_the_ground_state`). The ground state comes back once. That one is the fluctuation of the ground state. It follows from the commutator and the ground state alone, so every free field of Section 20.8 has it. Under the postulate the gravitational wave is no such field (Section 23.4), and the field of gravity has no ground state of its own to fluctuate.

The account of the early universe computes what is seen in the sky from that fluctuation \[83\]. This paper has no derivation of what is seen, and it does not claim one. It states that the step that account takes at the ground state is a theorem of the algebra here for a field of matter, on the premise of Section 20.8, and that the step uses the amplitude of that field, which is a quantity and no reading. In the choice of coordinates in which the spatial part of the geometry is unperturbed, the fluctuation that seeds what is seen is that of the matter, and the geometry reads it \[83\]. The waves of the geometry itself from that epoch have not been observed. Under the postulate the field of gravity has no ground state to fluctuate, and the paper predicts that no such waves seeded by a fluctuation of its own are found (Section 24.1).

**The sum over histories.** On a finite seat the amplitude to go from one point to another in two steps, summed over every point between, is the entry of the product of the two steps (`a_sum_over_histories_of_two_steps_is_the_product_of_the_steps`). A sum over histories is a power of a quantity. It adds no quantity to the ring, and the theorems of Sections 20.6 to 23.5 apply to it as they stand. A sum over geometries as histories is not formalised here.

### 23.7 What no proof decides, and what an experiment tests

Both spaces of Sections 23.1 and 23.2 exist, and each is a theorem. A ring in which all quantities commute exists and a ring in which two do not exists (`no_proof_decides_whether_a_field_holds_a_commutator`). So the question whether the field of gravity holds a commutator has a form and a value, and each is settled in its own way. The form is settled by theorem: under the postulate the field holds none, on any space of states (Section 23.4), and every theorem of this paper holds of a field that holds one and of a field that holds none. That no proof from the formal domain alone supplies the value is the same theorem. The value is supplied by an act: the registration of the experiment of Section 23.5, which tells the postulate from quantized gravity at the phase of mass one with mass two unregistered, at its visibility, and at the growth of the phase of one mass. Its outcomes are sealed in advance in Section 24.3. Entanglement of the two masses, or a phase that ignores a registration of the other mass, refutes the postulate; the postulate’s numbers, found, leave it standing.

The experiment moves no theorem of this paper: each theorem here is an implication, and an implication is not altered by a measurement.

### 23.8 The numbers that are derived, and the constants that are not

The paper derives pure numbers and no constant with a unit. The pure numbers are theorems: the ratio of the two curvatures in the law, the two polarisations, the four dimensions in which space reads what time reads, the invariant 48*m*²/*r*⁶ and its value 3/(4*m*⁴) at the horizon, the surface gravity 1/4*m*, the period 8*π**m*, the stationary radius 3*m* and the value 27*m*² there, and the half that stands beside the count. Three more are theorems from a hypothesis that Section 10.3 prints: with the temperature the reciprocal of the period, the quarter of the area and the factor two between the mass and the temperature times the entropy; and with the area law, the bound 1 − 1/√2 on what a merger radiates. That the radius 3*m* is the ring of light, and 3√3*m* the shadow, is the classical equation of a ray, which is not formalised.

Three constants meet the theorems, and none is fixed by them. The vacuum term is proved free: `einsteinPremises` meets the premises with any vacuum term. The coupling is left free by `einstein_forced`, which holds for every value of it. Every value of the constant of a canonical pair is the commutator of some pair (`no_value_of_the_constant_is_forced`). So the attempt to derive the vacuum term or the constant of the commutator here ends in a theorem that it cannot be done from these premises, and the constant of gravity is fixed by no theorem of this paper.

A constant with a unit is in part a choice of unit. The speed of light has had a fixed value by definition since 1983 \[78\], and the constant of the commutator since 2019 \[84\]. The constant of gravity is measured. The pure numbers of nature that are measured, among them the strength of the electric coupling and the ratios of the masses, are met by no theorem here.

### 23.9 What this paper forbids that its rivals allow

**A reading loses nothing.** If a reading has an inverse at every point, its quantity is undone by the quantity of that inverse (`a_reading_with_invertible_values_is_undone_by_a_reading`), and it sends no two states to one (`a_reading_with_invertible_values_loses_no_state`). With complex values, a reading whose value has size one at every point leaves the size of a state unchanged at every configuration (`a_phase_keeps_the_weight_of_every_configuration`). Under the postulate the action of gravity on a test body over a time is such a reading: the field of the registered sources is a function of the test body’s configuration, and its potential acts over a time as a phase at each configuration, the weak static field of Section 7 read as the phase *K*/*r* \[111\]. So the reading of gravity is no source of noise of its own, and it ends no superposition; what it carries is the outcome of each registration of its sources, which Section 23.5 computes. The gravitational wave is covered: under the postulate it is a function of the record as well (Section 23.4). The account in which the geometry is quantized has the waves take a record of a body, as an environment does \[95\]. Under the postulate they take none.

Table 23.3 sets the paper beside four accounts, each as the record cited states it.

**Table 23.3 · Five accounts of gravity and the state of matter; the phase is mass one’s, from mass two split and unregistered, at the parameters of Section 23.5**

- **The geometry read off the mean of the state \[81\]** · Gravity entangles two masses: No; Gravity adds noise or ends a superposition: No; The field has a canonical partner: No; The phase, rad: 0.282541; Its change when mass two is registered, over the outcomes at equal weights, rad: 0
- **A classical carrier, local to each body, with noise \[85, 86\]** · Gravity entangles two masses: No; Gravity adds noise or ends a superposition: Yes; The field has a canonical partner: No; The phase, rad: set by its noise; Its change when mass two is registered, over the outcomes at equal weights, rad: set by its noise
- **Collapse of the state by gravity \[87, 88\]** · Gravity entangles two masses: No: the superposition ends; Gravity adds noise or ends a superposition: Yes; The field has a canonical partner: No; The phase, rad: not kept; Its change when mass two is registered, over the outcomes at equal weights, rad: not kept
- **The geometry quantized, with a canonical partner \[80\]** · Gravity entangles two masses: Yes; Gravity adds noise or ends a superposition: No, apart from what the waves carry off \[95\]; The field has a canonical partner: Yes; The phase, rad: 0.282541; Its change when mass two is registered, over the outcomes at equal weights, rad: 0
- **This paper, under the postulate of gravity** · Gravity entangles two masses: No: the registered sources give a product reading (Section 23.5); Gravity adds noise or ends a superposition: None of its own, by the three theorems above, the gravitational wave included; it carries the outcomes of the registrations of its sources (Section 23.5); The field has a canonical partner: No (Sections 23.1 to 23.4); The phase, rad: 0.211670; Its change when mass two is registered, over the outcomes at equal weights, rad: 0.070871

The paper forbids what the others allow or require, and the experiment of Section 23.5 tells it from each. Against the mean field it predicts a smaller phase, which no weight of the other mass moves and a registration of the other mass raises over its outcomes. Against the second and the third it predicts no noise that is gravity’s own and no end of a superposition. Against the fourth it predicts no entanglement, no quanta of the gravitational wave, and a phase that a split leaves and a registration moves over its outcomes.

No measurement yet made tells it from the fourth. The fourth gives the entanglement, the gravitational wave quanta, a ground state that fluctuates, and a record that the waves take of a body \[95\]. The postulate gives none of the four (Sections 23.4 and 23.5), and no experiment has reached any of them. What separates the two in theorem is Section 23.4: the fourth account gives the field quantities that do not commute, and under the postulate every quantity of the field is a function of the registered record.

**The grade.** In this paper each step from postulate to conclusion is a theorem that the kernel has checked, and the postulate is printed in Section 23.4. That is a statement about the implications. It is not a statement that the postulate is true, and it does not set the paper above an account whose mathematics is proved on paper and not by machine. What each account says of nature is settled by measurement, for this paper as for the others.

### 23.10 Positioning: what was known, and what this paper adds

Tables 23.4 and 23.5 set each result beside the position it meets. The third column says what is the paper’s own, and the fourth says what is not. A statement marked machine-checked is checked by the Lean kernel in the appendix named in Tables 23.1 and 23.2.

**Table 23.4 · Prior positions and the contribution of this paper: the law, the geometry and the canonical pair**

- **Why the law of gravity has its form** · Prior position: Unique among second-order laws of the metric with no divergence, in four dimensions \[2, 3\]; its linear form is the equation of a free field of spin two \[27\], and it has also been derived from the heat that crosses a horizon \[38\]; What this paper adds: The law is forced by conservation inside the family that contraction of the curvature can produce, with no curvature identity assumed; machine-checked; What is not new: The law itself \[1, 5\], and its uniqueness
- **Whether the functions of a geometry commute** · Prior position: Assumed. The derivations of a ring that does not commute are a module over its centre only \[89\]; What this paper adds: Forced, in three theorems: by a symmetric metric with a field of unit square; by one coordinate where the fields are a module over the functions; and where the fields are a module over the scalars, a frame with scalar components makes the metric scalar; What is not new: The fact on derivations
- **Where a canonical pair can exist** · Prior position: Not among bounded quantities \[65, 71\]; What this paper adds: Exactly on an infinite seat, with the half that needs the axiom of choice marked; every Hilbert space a case; machine-checked; What is not new: The theorem on bounded quantities
- **Whether a reading can have a canonical partner** · Prior position: On square-integrable states the pair is unique \[74\]; on states that hold single points one member of the pair does not exist \[90\]; What this paper adds: One theorem for every space of states that a reading carries into itself: a reading has a partner only where no single point is read; so where every reading acts on the states and some state is not zero at a point, none has a partner; What is not new: The two representations
- **A time beside the energy** · Prior position: No such operator where the energy is bounded below \[75\]; What this paper adds: The count has no canonical partner, as a case of the theorem on readings; machine-checked; What is not new: The conclusion
- **The many slicings of time** · Prior position: Time read off a fixed whole \[76\]; What this paper adds: A law kept by every map prefers no slicing, and a record may carry one; a reading kept by the joint step is its own history; What is not new: The idea of the fixed whole
- **Whether the field of gravity holds a commutator** · Prior position: Given one by the canonical accounts \[80\]; given none by the semiclassical and classical-carrier accounts \[81, 85, 86\], each by its own construction; What this paper adds: Under the postulate of gravity, a theorem on every space of states: no two quantities of the field have a commutator that is a nonzero multiple of the identity, and a partner of one is no quantity of the field; machine-checked; What is not new: The postulate, carried from \[111\]; that a classical field holds no commutator

Table 23.5 continues with gravity and the state of matter, the horizon and the constants.

**Table 23.5 · Prior positions and the contribution of this paper, continued**

- **What entanglement by gravity would show** · Prior position: A carrier that is not classical, if the carrier is local to each body \[44, 45\]; What this paper adds: Under the postulate the registered sources give a product reading and entangle nothing, so entanglement refutes the postulate; a reading that gives each configuration the field of its own place would entangle, with no canonical partner, so entanglement is no sign of a commutator in the geometry; What is not new: The proposal of the experiment; the entanglement computed from the potential of Newton \[94\]; the objection that it need not show a carrier that is not classical \[93\]; that the postulate’s masses stay a product, proved in \[111\]
- **The geometry read off the mean of the state** · Prior position: Proposed, and tested against \[81\]; What this paper adds: Proved to be no linear map of the states; What is not new: The experiment
- **Noise or collapse from gravity** · Prior position: Predicted by the accounts of rows two and three of Table 23.3 \[85, 86, 87, 88\]; What this paper adds: Forbidden under the postulate beyond what the registrations of the sources carry: the field of the registered sources acts as a phase at each configuration, and a reading with invertible values loses no state; What is not new: The bounds of experiment on those accounts
- **Quanta of the gravitational wave** · Prior position: Predicted by the account in which the geometry is quantized \[83, 95\]; What this paper adds: None under the postulate: the amplitude of the wave and its steps would be quantities of the field, and no two quantities of the field are a canonical pair on any space of states; What is not new: The quanta of the fields of matter and of light, which Section 20.8 keeps
- **The temperature of a horizon** · Prior position: Derived from the field on the solution \[91\], and from the period of imaginary time \[92\]; What this paper adds: The period 8*π**m*, the quarter of the area and the factor two machine-checked, with one hypothesis left and named; What is not new: The temperature and the entropy
- **The centre of the solution** · Prior position: Paths end, by a general theorem \[24\]; What this paper adds: The whole curvature of the solution and its invariant machine-checked: finite at the horizon, past every bound toward the centre; What is not new: The general theorem, which is cited
- **The constants** · Prior position: Not derived in general relativity or in the canonical accounts; What this paper adds: The vacuum term and the constant of the commutator proved free on these premises; the pure numbers of the solution are theorems; What is not new: The numbers themselves, which are those of general relativity
- **Which states nature gives a field** · Prior position: Chosen by each account; What this paper adds: Stated as a theorem: a seat with a canonical pair exists and a seat with none exists, so no proof decides; What is not new: That representations which are not equivalent exist \[74, 90\]
- **The source of gravity between registrations** · Prior position: Sourced by the expectation of the state \[81\], quantized \[80\], or carried with noise \[85, 86\]; What this paper adds: The source rule joined to the forced law: the sources keep their momentum between registrations, so the forced law holds there as Sections 5 and 6 force it, and the energy one registration moves is bounded (`between_registrations_the_sources_keep_their_momentum`, `the_energy_one_registration_moves_falls_with_the_split`); the separations and the other costs of \[111\] proved again on two toolchains; its numbers recomputed by the twin from the positions of the branches; What is not new: The postulate, its source rule, its separations, its other cost bounds and its numbers (0.211670 against 0.282541 rad, 0.070871 rad over the outcomes of a registration, 189.235 rad for one mass), from \[111\]

Four things in these tables are predictions and not only theorems. Under the postulate gravity entangles no two masses and gives mass one the source rule’s phase, which a registration of the other mass moves and a split does not; gravity adds no noise of its own and ends no superposition; and the gravitational wave has no quanta. Section 24.1 lists them. The first is denied by the account in which the geometry is quantized and by present quantum theory with the potential of Newton \[94\], and its phase is denied by the mean field. The second is shared with the quantized account apart from the waves, and denied by the accounts of rows two and three of Table 23.3. The third is denied by the quantized account.

### 23.11 The standing of each statement

Table 23.1 lists what is proved with no premise of physics. Table 23.2 lists what no proof decides, what is premise, what follows from a premise, and what is hypothesis.

**Table 23.1 · Gravity and quantum gravity: what is proved**

- **Conservation forces Einstein’s equation within the family contraction can produce** · Standing: Proved; the coupling and the vacuum term are free; Where: Sections 4 and 5, Appendix A
- **The spherical vacuum solution, the two polarisations of a plane wave, the weak static field** · Standing: Proved; Where: Sections 7 to 9, Appendices B, C, H, I
- **The whole curvature of the vacuum solution; its invariant 48*m*²/*r*⁶, finite at the horizon** · Standing: Proved; Where: Section 10.3, Appendix L
- **The horizon is the failure of one chart; the falling clock registers a finite time; no outside clock registers the crossing** · Standing: Proved; Where: Section 10.3, Appendix K
- **The centre** · Standing: No point of this solution: the solution is derived for a radius that is not zero, and the invariant grows past every bound toward it; the general theorem that paths end is cited \[24\]; Where: Section 10.3
- **A seat that is not empty carries a canonical pair exactly when it is infinite** · Standing: Proved, with values in a field of characteristic zero; one half at the grade of the axiom of choice; Where: Section 20.7, Appendix S
- **Every Hilbert space is a case of the seat** · Standing: Proved; Where: Section 20.7, Appendix S
- **The count has no canonical partner; time is no quantity beside the energy** · Standing: Proved; Where: Section 20.10, Appendix S
- **A law kept by every map prefers no slicing; a record may carry one** · Standing: Proved; Where: Section 20.10, Appendix S
- **No reading is a member of a canonical pair** · Standing: Proved, on the space of all readings of a seat that is not empty, where one is not zero; Where: Section 23.1, Appendix T
- **The functions of a geometry commute, and no two components of the geometry are a canonical pair** · Standing: Proved, with commutation not assumed, for a symmetric metric linear over the functions with one field of unit square; Where: Section 23.3, Appendix T
- **A field that moves a function at unit rate is its canonical partner; on all the readings of a set of points no field differentiates** · Standing: Proved; the second with constants unmoved; Where: Section 23.3, Appendix T
- **The commutator of two functions kills every derivative; one coordinate forces the functions to commute; with no divisors of zero, functions that do not commute are not differentiated** · Standing: Proved, for fields that are a module over the functions, with no metric and commutation not assumed; Where: Section 23.3, Appendix T
- **Where the fields are a module over the scalars only, a frame along which the components of the metric are scalars makes the metric scalar: it commutes with every function, and no function is canonical with it** · Standing: Proved, the functions being any ring; Where: Section 23.3, Appendix T
- **A reading never moves one point to another; a product of readings of the parts keeps a product; a reading of the joint record that does not factor entangles** · Standing: Proved; the last on two parts of two points; Where: Section 23.5, Appendix T
- **Where every reading acts on the states, the reading of a point is a state and no reading has a partner** · Standing: Proved, with values in a field, where some state is not zero at a point; Where: Section 23.5, Appendix T
- **The square of the amplitude returns the ground state once** · Standing: Proved, for a canonical pair with a ground state; Where: Section 23.6, Appendix T
- **The period that closes the plane of imaginary time at the horizon; the stationary radius 3*m* of the function over the square of the radius, and the value 27*m*² there** · Standing: Proved; the form of the metric to first order at the horizon; that the two numbers are the ring of light and the square of the shadow is the classical equation of a ray, not formalised; Where: Section 10.3, Appendix K
- **Where no single point is read, a reading has a partner** · Standing: Proved, on the polynomials; Where: Section 23.2, Appendix T
- **A reading with a canonical partner on a space of states lives where no single point is read** · Standing: Proved, for every space of states the reading carries into itself; Where: Section 23.2, Appendix T
- **No reading has a partner for any nonzero multiple of the identity** · Standing: Proved, on the space of all readings of a seat that is not empty; Where: Section 23.4, Appendix T
- **No two functions of a record are a canonical pair; on every space of states no two of their images under a map that keeps sums and products have a commutator other than zero; an operator with such a commutator is the image of none** · Standing: Proved; Where: Section 23.4, Appendix T
- **A reading that is a product of the fields of two registered sources keeps a product state and has no twist; phases of the form *α*(*i*) + *β*(*j*) have no twist; the phases *K*/*r* of the four configurations of two split masses have one** · Standing: Proved; Where: Section 23.5, Appendix T
- **A record whose copies overlap never registers; a reversible record registers at no temperature; the heat of a registration of *n* outcomes is *k**T*ln *n** · Standing: Proved from the criterion, which is a definition; Where: Section 23.4, Appendix T
- **The source rule’s phase is above zero and below the mean field’s and the registered phase over the outcomes at equal weights; a later registration gives a smaller phase; the one-mass phase is above zero and is the collapse energy read as a phase** · Standing: Proved; Where: Section 23.5, Appendix T
- **The sources keep their momentum between registrations; a run’s imbalance and the energy one registration moves fall with the split, and the energy averaged at equal weights falls as its square; the runs balance on their average at matched weights** · Standing: Proved; Where: Section 23.5, Appendix T

**Table 23.2 · Gravity and quantum gravity: what no proof decides, what is premise, and what follows from it**

- **Which seat the states of a field of nature form; the value of the constant; whether a field holds a commutator** · Standing: Proved to be decided by no proof; Where: Sections 20.9 and 23.7, Appendix S
- **Gravity is sourced by registered matter, from one point per body moved by the source rule** · Standing: Postulate, carried from the companion paper on quantum mechanics \[111\]; the field `reads_record` of the kernel states it for the weight of one particle; Where: Sections 10 and 23.4
- **Every quantity of the field is a function of the registered record** · Standing: Read from the postulate; Where: Section 23.4
- **No two quantities of the field of gravity are a canonical pair, on any space of states** · Standing: Proved from the postulate; Where: Section 23.4, Appendix T
- **A field whose states are assignments of a count to each mode has quanta, counted mode by mode** · Standing: Proved from that premise; Where: Section 20.8, Appendix S
- **The gravitational wave has no quanta** · Standing: Follows from the postulate: its amplitude and its steps would be quantities of the field, and the field has no ladder; Where: Sections 10.2 and 23.4
- **The interior is no existent for an outside observer** · Standing: Premise grade, on the reading of Part II; the two clocks are proved; Where: Sections 10.3 and 25
- **The area law of a merger** · Standing: Hypothesis, printed; a classical theorem, not formalised; Where: Section 10.3
- **Entanglement of two masses by gravity alone** · Standing: Forbidden under the postulate: the registered sources give a product reading; entanglement refutes the postulate; Where: Sections 23.5 and 24.3
- **A geometry read off the mean of the state of its source** · Standing: No quantity: proved not linear; Where: Section 23.5
- **The potential of a uniform pull with the momentum of the body along the pull for a partner** · Standing: Proved on the polynomials, where no single place is read, for a potential that rises at a fixed rate; the potential of a point has no constant commutator with the momentum; the momentum is a quantity of matter and of no field; Where: Section 23.4, Appendix T
- **Noise of gravity’s own, or the ending of a superposition by gravity** · Standing: Forbidden under the postulate: the field acts as a phase at each configuration, and a reading with invertible values loses no state. The gravitational wave is covered; Where: Section 23.9
- **The temperature of a horizon** · Standing: Hypothesis in one step: the period that closes the plane is proved; that a temperature is the reciprocal of that period is not. On it the entropy is a quarter of the area and the mass is twice the temperature times the entropy, as theorems; Where: Section 10.3, Appendix K
- **The vacuum term and the constant of the commutator** · Standing: Proved free: every value is met by a case; Where: Section 23.8
- **The constant of gravity** · Standing: Left free by the forced law; measured; Where: Section 23.8
- **The conservation of the source under the postulate** · Standing: Kept between registrations, proved for the momentum of the sources; departed from at a registration by amounts proved to fall with the split; a covariant form not given, its direction stated; Where: Section 23.5
- **The phase 0.211670 rad, the change 0.070871 rad on a registration over its outcomes, the one-mass phase 189.235 rad and its growth of 75.6939 rad/s** · Standing: Computed by the twin from positions; the separations they show are proved; Where: Section 23.5, Appendices D, E, T
- **What is seen in the sky from the early universe; a sum over geometries as histories** · Standing: No derivation here; Where: Section 23.6
- **A geometry with no frame of fields along which the components of the metric are scalars, or given by an operator with no fields** · Standing: Outside the theorems of this paper: its frame, its contraction and its law are not defined here. The metric of the canonical accounts is of the first kind; Where: Section 23.3
- **A theory in which the geometry is given operators and a commutator** · Standing: Not stated here; by Section 23.2 it takes a space of readings without the reading of a point; Where: Section 23.2

## 24. Predictions, Falsifiers, and What Stands

The paper recovers general relativity. No measurement yet made tells it apart from general relativity with present quantum theory, and it derives no constant. Of the quantum theory of the field it states what Sections 20 and 23 prove and no more. No measurement yet made tells it apart from the account in which the geometry is quantized; predictions 5, 7 and 8 below are where the two part. Section 23.9 states what it forbids that three other accounts allow. Its commitments are those of the forced law and of its premises, and they are stated here as commitments: eight that the paper says will stand at any future precision, four present proposals it says will fail, and the two observations that would refute it.

### 24.1 Eight predictions that will stand

1.  **Antimatter falls as matter, exactly.** `every_reading_of_the_record_is_blind_to_charge` gives one reading to a particle and its antiparticle. The free-fall acceleration of antihydrogen equals that of hydrogen, with no deviation at any precision. The present measurement is 0.75 ± 0.13 ± 0.16 of *g* \[19\]. The prediction is that the central value moves to 1 as the uncertainty falls to a percent and below. On the seat of Section 11 the same follows from its premises (`a_charged_particle_is_two_on_one_reading`).
2.  **Space reads what time reads: *γ* = 1, exactly.** `space_reads_what_time_reads_iff` gives equal readings in four dimensions, and `space_potential_equals_time_potential` carries the two readings to the two potentials whose ratio is *γ*. The exact solution of Section 8, integrated in Section 9, has *γ* = 1 as well. The present bounds are *γ* − 1 = (2.1±2.3) × 10⁻⁵ from the Cassini radio link \[18\] and *γ* = 0.9998 ± 0.0004 from the deflection of radio waves \[10\]. The prediction is that no experiment finds *γ* − 1 different from zero.
3.  **Free fall does not see composition, at any precision.** `every_reading_of_the_record_is_blind_to_composition` forbids it. The present bound on the difference of free fall of titanium and platinum is (−1.5±2.3±1.5) × 10⁻¹⁵ \[11\]. The prediction is that successors of that experiment find zero.
4.  **A state that decays has no sharp level.** `a_decaying_mode_is_two_on_one_level` and `the_levels_are_the_stationary` give on the premises that a decaying mode has no level of its own. The file carries no constant, so a width is not derived in the file; the classical relation \[59, 60\] reads the rate as the width of the line. With that relation the prediction is that every unstable state has a line of nonzero natural width, and that a level is sharp only for a state that does not decay.
5.  **Gravity entangles no two masses.** Under the postulate the reading of two bodies is a product of a reading of each, from their registered source points, and it has no twist at any place of the sources (`the_registered_sources_entangle_nothing`). The prediction is that the experiments proposed \[44, 45\] find no entanglement by gravity alone at any sensitivity, and that mass one takes the source rule’s phase, 0.211670 rad at the parameters of Section 23.5, against 0.282541 rad under quantized gravity and the mean field. No such experiment has yet run. Present quantum theory with the potential of Newton \[94\] and the account in which the geometry is quantized predict entanglement, and the mean field predicts none with the larger phase.
6.  **Gravity adds no noise of its own and ends no superposition.** Under the postulate the action of gravity on a test body over a time is a phase at each configuration, a reading with invertible values, and such a reading loses no state and leaves the weight of every configuration unchanged (`a_reading_with_invertible_values_loses_no_state`, `a_phase_keeps_the_weight_of_every_configuration`). The prediction is that the searches for collapse by gravity and for noise from a classical carrier find none at any sensitivity beyond what the registrations of the sources carry, and that every bound on them tightens toward that floor. A registration moves a source and with it the field, so a body near a source whose registrations have random outcomes takes the outcome’s phase run by run, and the sources take impulses that differ run by run: at the parameters of Section 23.5 mass one’s visibility over the outcomes of mass two’s registration is 0.987706, and a run’s imbalance, the difference of the two impulses, is at most 1.628 × 10⁻³¹ kg m/s (D2, D4). Where no source is registered during the run the floor is zero. It follows from the postulate and from the weak static field of Section 7 read as a phase. It covers the gravitational wave, a function of the record under the postulate (Section 23.9).
7.  **The gravitational wave has no quanta.** Under the postulate the amplitude of a gravitational wave and its steps would be quantities of the field, and no two quantities of the field are a canonical pair on any space of states (`the_field_of_the_record_has_no_ladder`, Section 23.4). The prediction has three parts. No quantum of the gravitational wave is found. No waves of the geometry seeded by a fluctuation of a ground state of its own are found from the early universe. A body in two places loses no coherence to the gravitational waves it sends out. The account in which the geometry is quantized predicts all three \[83, 95\]. No experiment has reached any of them.
8.  **A registration moves gravity, and a split does not.** Under the postulate a registration of the other mass at the start of the run moves mass one’s phase, over the two outcomes at equal weights, by 0.070871 rad at the parameters of Section 23.5, and a later registration by less (`registering_mass_two_moves_mass_one`, `a_later_registration_gives_a_smaller_phase`), while splitting the other mass moves it by nothing; quantized gravity and the mean field move it on the split and not on the registration. Run by run, once the other mass is registered, the accounts agree, so this half is the separation of prediction 5 read from the registered side, and the observation that decides it is the phase with the other mass unregistered. One mass alone, split across the levels 0 and +1 of an embedded spin of one, takes the phase *K*(6/(5*R*)−1/*Δ*), 189.235 rad for *R* = 1 µm and *Δ* = 250 µm (`the_one_mass_phase_is_positive`), growing with the duration of the run at 75.6939 rad/s, where quantized gravity gives none.

### 24.2 Four proposals that will fail

1.  **A new second-order law of gravity in four dimensions.** Section 4 proves that contraction of the curvature yields only the Ricci and scalar curvatures, and Lovelock’s theorem \[2, 3\] closes the family. A proposal of a further second-order metric law in four dimensions, such as the four-dimensional Gauss-Bonnet law obtained by a limit of the dimension \[21\], cannot be a law of the metric alone. The paper predicts that every such proposal either reduces to the forced law or is found to carry a further field. For the proposal named, that finding is already in the literature \[22\], so for it the statement is a retrodiction. The prediction is for the proposals still to come.
2.  **A scalar or vector polarization of gravitational waves.** The forced law is Einstein’s. Appendix H proves that a plane wave of its linearised vacuum law has exactly two polarizations, plus and cross: every solution is a combination of the two up to a change of coordinates (`two_polarisations`), no change of coordinates produces either from nothing (`the_two_are_physical`), and the scalar mode that stretches both transverse directions is not a solution (`breathing_is_not_a_wave`). The linearised law is not entered. `linearised_ricci` derives it: for the metric that is flat plus a first-order plane wave, the Ricci curvature given by the coordinate formulas equals the wave profile’s second derivative times the expression whose vanishing is the law. The result is for one plane wave; a general wave is a sum of such waves, and that superposition is not formalised. A scalar-tensor law, which Section 9 excludes at *γ* = 0.99 by the bending of light, would carry a third. The paper predicts that no detector network finds a polarization that is not tensor. The first test with three detectors favoured tensor over vector and over scalar \[20\].
3.  **Antigravity of antimatter.** A proposal in which antimatter is repelled by matter makes the reading of gravity odd under the particle map. On the premises it is even, and the measurement of Section 21 lies 8.5 uncertainties from repulsion.
4.  **A count of charged matter by gravity alone.** A proposal that reads the number of particles in a body from its weight alone, with matter and antimatter both present, is refused by `matter_with_antimatter_is_not_counted_by_gravity`.

### 24.3 The two falsifiers

Each is a forbidden observation. No observation breaks a theorem; each refutes the postulate of gravity, the physical postulate of Section 23, and each names the theorems that carry the consequence. The threshold in each case is five of the experiment’s printed uncertainties.

1.  **Two masses entangled by gravity alone.** In an experiment of the kind proposed by Bose and coauthors \[44\] and by Marletto and Vedral \[45\], two masses coupled only by gravity that pass a witness of entanglement refute the postulate, and with it the theorem that the field of gravity holds no commutator, as a description of nature’s field. This fires on `the_registered_sources_entangle_nothing` and `on_every_space_of_states_the_field_of_the_record_holds_no_commutator`.
2.  **A phase that reads the unregistered branches, or ignores the registered one.** In the same experiment, with mass two split and unregistered, a phase of mass one that differs from its value with mass two held unsplit, or that moves with the weights of mass two’s branches, refutes the postulate; so does a registration of mass two at the start of the run that leaves mass one’s phase, over the outcomes, where it stood unregistered. At the parameters of Section 23.5 the postulate predicts no change on splitting and 0.070871 rad on registering, over the outcomes at equal weights; quantized gravity and the mean field predict the reverse. With mass two registered all three give 0.439508 or 0.125574 rad run by run, so each of these clauses reads the phase with mass two unregistered, from one side or the other. With one mass alone, split across the levels 0 and +1 of an embedded spin of one, arms whose phase does not grow with the duration of the run at the rate (*G**m*²/ℏ)(6/(5*R*)−1/*Δ*), 75.6939 rad/s at *R* = 1 µm and *Δ* = 250 µm and 86.0241 rad/s at the radius of a diamond sphere of this mass, within the spread of the radius, refute it too; a single phase is read modulo a turn, and that spread spans four turns. This fires on `the_source_is_not_the_mean_field`, `the_mean_field_reads_the_weights`, `registering_mass_two_moves_mass_one` and `the_one_mass_phase_is_positive`.

The forced law has its own tests, and they stand as predictions 2 and 3 of Section 24.1 and as proposal 2 of Section 24.2: *γ* ≠ 1, a polarization of gravitational waves that is not tensor, or a free fall that sees composition or charge would refute the forced law as the law of gravity or the field `reads_record`. Each has been met at the precision Section 24.1 prints, and none is among the two falsifiers, which fire on the postulate that no experiment has yet reached. A noise of gravity’s own, an ending of a superposition by gravity, a quantum of the gravitational wave, or waves from the early universe that bear the mark of a ground state of the geometry would refute the postulate as well; none is listed, since the paper prints no threshold for them. The premise on the decay of a state, with its classical relation between rate and width \[59, 60\], is tested where that relation is tested.

Apart from these stands the formal claim, which no observation touches and one compilation settles: every theorem named in Sections 1 to 24 and 27 is guarded at the foot of its file against any axiom other than `propext`, `Classical.choice` and `Quot.sound`, and a file that fails to compile under Lean 4.19.0 with Mathlib 4.19.0, or under Lean 4.33.1 with Mathlib 0df444a3, refutes the claim that the statements are proved.

### 24.4 What kind of result this is

The results of this paper are of the kind that say what a theory can and cannot be. Five are stated here as such.

1.  No space of states gives a reading of the record a canonical partner unless it holds the reading of no single point (`a_reading_with_a_canonical_partner_lives_where_no_single_point_is_read`). Where every reading acts on the states and some state is not zero at a point, with values in a field, no reading has one (`where_every_reading_acts_no_reading_has_a_partner`).
2.  No two quantities of a field that is a function of a record are a canonical pair, on any space of states (`on_every_space_of_states_the_field_of_the_record_holds_no_commutator`); a partner of one is no quantity of the field (`a_canonical_partner_of_the_field_is_no_quantity_of_the_field`).
3.  No geometry with a symmetric metric that is linear over its functions, and a field of unit square, has functions that do not commute (`a_symmetric_metric_with_a_field_of_unit_square_forces_the_functions_to_commute`). Where the fields are a module over the functions, one coordinate is enough (`a_coordinate_forces_the_functions_to_commute`).
4.  No value of the vacuum term and no value of the constant of a canonical pair is forced by these premises. Every value of each is met by a case (`einsteinPremises`, `no_value_of_the_constant_is_forced`). The coupling is left free by the forced law. A derivation of any of the three needs a premise beyond those printed here.
5.  No proof from the formal domain alone decides which seat the states of a field of nature form, or whether a field holds a commutator (`no_proof_decides_the_seat`, `no_proof_decides_whether_a_field_holds_a_commutator`). For the field of gravity the form is the theorem of Section 23.4 and the value is registered (Section 23.7).

The paper is also a change in how a physical derivation can be checked. The derivation of the law of gravity from conservation is here a single file whose every step the kernel has verified, whose every assumption is one field of one structure, and whose numerical consequences are integrated beside those of its rivals. The theorem on quantization is one theorem about counting, proved for every seat, every family of maps and every ring with an adjoint. The join of the two is one evaluation at one registered point. A reader who doubts a step can name the line.

Each implication is checked by the Lean kernel: from `Premises` to the forced law, from the seat to the atoms and their count, from a reading to the absence of a canonical partner. No experiment and no later revision of physics alters an implication. Experiment remains free to test whether nature satisfies the premises and the postulate, and that is all it can test here. What the kernel certifies is the Lean statements; that the definitions of the files say what this text says they say is for the reader to check, and the structure `Premises` and the premises of Section 11.2 are printed for that purpose. What stands is the tables of Sections 1.3, 11.3 and 23.11.

## 25. Part II · The Reading: Gravity

*This part is the immanent reading of gravity. It is carried from edition 2.0.0 (Islam, 2026a) and is premise-grade. It is not among the machine-checked claims of Section 1.3, and no theorem of Sections 2 to 9 depends on it. The theorem names set in code in this part, and the twin it quotes, are those of edition 2.0.0 and are printed there, not here. Where this part calls a statement a theorem, the statement follows from the placement of the reading, which is its premise.*

### 25.1 The Reader’s Frame

This Part gives gravity its reading on the seat.

It claims that gravity is immanent: the substrate reading its own record. Three consequences follow at the seat. Gravity is an after-effect of existence, since a record comes after the act it records. Gravity and time co-move, since one gravitational shift moves every clock at a place together and neither causes the other. Gravity is the monic memory of privation, since the deficit of every bond is read and no two different deficits read alike. These readings are structural; the theorems that carry their content are exact, and the measurements that corroborate them are cited.

It refuses two things. The reading does not derive Einstein’s equations. Sections 3 to 9 of this paper force their form. Apart from the postulate of gravity it does not claim that the gravitational field is or is not quantized in the canonical sense, which no experiment has decided; Section 23 proves what follows from that postulate, and the experiment of Section 23.5 decides it. What gravity’s reading counts is a different statement, and it is a theorem of this paper, in Section 10.1. A reader who arrives from the conventional frame will scan this paper for a new dynamics, find none, and be tempted to report the absence. None was attempted: the immanent reading predicts exactly what general relativity predicts, and its content is the typing.

**Negative warrants.** Two, stated so that no reader supplies them. No physical fact here is read as a proof of a mathematical sentence: a corroboration joined to a claim takes the weaker grade. In the reading no field equation is derived, and nowhere is a constant computed from first principles: *G*, *c* and the masses enter as measured or as defined.

**Five terms.** A *reading* is any quantity an instrument returns from a state, *odd* under a map that flips its sign and *even* under one that keeps it. *Registration* is the map (*h*,*t*) ↦ (1,*t*) that keeps a point’s height and forgets its side. A reading *factors through registration* when it depends on the height alone. The *fixed set* of a map is the set of points it leaves unchanged. A *keyed bit* is a yes-or-no property no function of a given record decides.

### 25.2 The Spine

The seat has a mirror and a record. The mirror is a reflection of the plane, *s* ↦ 1 − *s̄*, and the points it leaves fixed form one line, the fixed line. A point has a height along the line and a side off it. Registration keeps the height and forgets the side, and it erases nothing exactly when nothing stands off the line. Gravity has that shape. The particle map exchanges a particle with its antiparticle and flips every charge. This paper reads it: gravity as the reading of the record in Section 25.3, its one sign in Section 25.4, its reversibility in Section 25.5, its shift of every clock in Section 25.6, its memory of the deficit in Section 25.7, its reading of light and of the dark in Section 25.8, and its waves in Section 25.9.

**Why this carrier, and not another.** The carrier is not chosen. Spaces with an involution and the maps that respect them form a category (`equivariant_id`, `equivariant_comp`), and the fixed set is a functor on it (`fix_functorial`); an equivariant map into the seat, whose fixed set is the line (`fold_global_seat`), lands every physical fixed point on the line (`equivariant_carrier_lands`). Gravity needs no carrier of its own. Its reading is the height, so it is equivariant for the particle map and for the fold with nothing to carry (`gravity_even_branch`, `gravity_factors_through_registration`), and applied to the particle map’s odd part it lands every source on the line (`every_source_on_the_line`). The one map gravity adds is the gravitational shift, and it commutes with the fold and with registration (`redshift_equivariant`, `redshift_commutes_with_registration`).

**The correspondence matrix.**

- **antimatter falls as matter** · Element of the seat: the reading even under the particle map; Lean theorem: `gravity_even_branch`; Fortran check: 2665 of 2665; ALPHA-g
- **every body falls alike** · Element of the seat: the reading factors through registration; Lean theorem: `gravity_factors_through_registration`, `composition_blind`; Fortran check: 2665 of 2665
- **universality stronger than symmetry** · Element of the seat: evenness is not the record; Lean theorem: `even_is_not_the_record`; Fortran check: structural
- **positive mass** · Element of the seat: every source on the line; Lean theorem: `every_source_on_the_line`, `charged_source_off_the_line`; Fortran check: 2665 of 2665
- **no gravitational shield** · Element of the seat: one sign, no screening; Lean theorem: `one_sign_no_screening`, `charge_can_be_screened`; Fortran check: 1834 neutral charge sets, 0 massless mass sets
- **a planet’s orbit** · Element of the seat: conservative motion, reversible; Lean theorem: `conservative_motion_reversible`, `motion_retraces`; Fortran check: ten revolutions; retrace 5.2e-10
- **gravitational redshift** · Element of the seat: the height moved, the side kept; Lean theorem: `redshift_equivariant`, `redshift_keeps_the_line`, `redshift_commutes_with_registration`; Fortran check: tower 2.455e-15; clocks 3.60e-17
- **every clock shifted alike** · Element of the seat: ratios kept: gravity and time co-move; Lean theorem: `clocks_co_move`; Fortran check: 10000 pairs to 3.3e-16
- **the mass defect** · Element of the seat: the deficit read monically; Lean theorem: `gravity_reads_the_deficit`, `the_bond_weighs_less`; Fortran check: binding falls to 5.0e-12
- **light bent, gravity at light’s speed** · Element of the seat: the massless cone; Lean theorem: `massive_slower`; Fortran check: 1.7512″; 4.2e-16
- **two polarizations** · Element of the seat: the radiation’s one bit; Lean theorem: `waves_two_polarizations`, `polarization_count`; Fortran check: 10 − 4 − 4 = 2
- **the binary pulsar** · Element of the seat: the waves carry energy away; Lean theorem: import (Peters and Mathews, 1963); Fortran check: −2.4021e-12
- **dark matter** · Element of the seat: the fixed set, read by gravity alone; Lean theorem: `only_gravity_reads_the_dark`, `odd_reading_blind`; Fortran check: structural
- **the accelerating expansion** · Element of the seat: the vacuum’s pressure reverses the pull; Lean theorem: `the_vacuum_repels`, `one_sign_of_energy_not_of_pull`, `kinetic_floor`; Fortran check: q0 = −0.527; z = 0.63, 0.295

### 25.3 Gravity Reads the Record

Gravity couples to energy and momentum and to nothing else: not to charge, not to colour, not to the composition of a body. The engine reads this at the seat. The gravitational reading of a particle is its energy (`grav`), which the particle map leaves unchanged, so antimatter reads as matter (`gravity_even_branch`); on the chart the reading is the height, which registration keeps and the fold keeps (`gravity_factors_through_registration`); and two particles of one energy read alike whatever their charges (`composition_blind`). Gravity is registration read as a force.

The two properties are not one. A reading can be even under the fold and still read the side: the squared distance from the line is unchanged by the fold and changed by registration (`even_is_not_the_record`). So the equivalence principle says more than symmetry under the particle map. Antihydrogen falling downward, at (0.75±0.13±0.16)*g* with repulsion excluded, tests the weaker property (ALPHA-g, 2023). Titanium and platinum falling alike to \|*η*\| &lt; 4.2 × 10⁻¹⁵ tests the stronger one (MICROSCOPE, 2022). The stronger property is forced for any massless spin-two field by the low-energy theorem that such a field couples to every source through one constant (Weinberg, 1964), an import the seat reads as registration.

### 25.4 One Sign: Every Source on the Line, No Screening

Apply the particle map’s odd part to a reading: for charge it is twice the charge, and a charged source lands off the line (`charged_source_off_the_line`); for gravity it is zero, and every gravitational source lands on the line (`every_source_on_the_line`). Gravity has no off-line source: it has one sign.

One sign has a consequence charge lacks. Sources of one sign total zero only when every source is zero (`one_sign_no_screening`), while a unit charge and its opposite total zero (`charge_can_be_screened`). An atom is neutral and a Faraday cage screens a field; nothing screens gravity. The twin finds 1834 neutral sets among 20000 random sets of four nonzero charges and not one massless set among 20000 nonempty mass sets. The total mass-energy of an isolated system is nonnegative by theorem under the dominant energy condition (Schoen and Yau, 1979; Witten, 1981). Quantum fields admit local negative energy densities, the Casimir effect among them, bounded by quantum inequalities; no body of negative gravitational mass is known. A negative gravitational mass (Bondi, 1957) would create an off-line source and a bit for gravity; it would be a case of the first falsifier of Section 24.3.

One sign is a sign of energy, not of pull. Gravity reads pressure as well as density, and the active gravitating density of a fluid is *ρ* + 3*p* (Section 7, `active_density_in_four`): dust attracts, and the vacuum, with *p* =  − *ρ*, repels with active density  − 2*ρ* (`the_vacuum_repels`). Every density stays positive while the pull reverses (`one_sign_of_energy_not_of_pull`), so the vacuum’s repulsion is no screening, which would need a negative energy. For a canonical field, *ρ* + *p* is twice the kinetic density and never negative (`kinetic_floor`), the floor that excludes a phantom equation of state. The sign of the vacuum’s pull is read from the sky, not forced: the flat Planck budget gives *q*₀ =  − 0.527, where an all-matter budget gives  + 0.5, the acceleration beginning at redshift 0.63 and the vacuum overtaking matter at 0.295 (Planck, 2018; the twin of edition 2.0.0).

### 25.5 No Bit, and Reversible

A reading with no off-line source has no two worlds to separate and no bit to register, and its motion keeps no record. The engine proves this for motion itself. Write conservative motion under any force law *f* as the Störmer–Verlet step on two successive positions, (*x*_(n − 1),*x*ₙ) ↦ (*x*ₙ,2*x*ₙ−*x*_(n − 1)+*f*(*x*ₙ)), and time reversal as their exchange. For every force law, reversing, stepping and reversing undoes a step exactly (`conservative_motion_reversible`), and any number of steps is retraced by the same number of backward steps (`motion_retraces`). The twin integrates a Kepler orbit of eccentricity one half for ten revolutions, keeping its energy to 4.3 × 10⁻⁶, then reverses it and finds its start again to 5.2 × 10⁻¹⁰. Nothing was committed, so nothing was paid: the reversible branch, floor zero and never cost zero.

Reversibility alone does not keep a reading on the line: a reversible flow can leave it. What keeps gravity there is its one sign.

### 25.6 Gravity and Time Co-Move: The Height Moved, Never the Side

A clock deeper in a gravitational potential runs slower, by *Δ**ν*/*ν* = *g**h*/*c*² near the Earth. On the seat a gravitational shift multiplies every height by one factor and leaves the side alone (`redshift`). It commutes with the fold (`redshift_equivariant`), keeps a point on the line exactly when it was on it (`redshift_keeps_the_line`), and commutes with registration (`redshift_commutes_with_registration`): gravity moves the record and never the side.

Because the factor is one for every mode at a place, every ratio of frequencies is kept (`clocks_co_move`): gravity does not slow a particular clock, it moves every clock together. This is the reading in which gravity and time co-move and neither causes the other. The twin computes 2.455 × 10⁻¹⁵ for the 22.5 m tower (Pound and Rebka, 1960; confirmed to 1% by Pound and Snider, 1965) and 3.60 × 10⁻¹⁷ for two optical clocks 33 cm apart (Chou, Hume, Rosenband and Wineland, 2010). Clocks of different kinds shift alike: a hydrogen maser flown on a rocket agreed with the prediction to parts in 10⁴ (Vessot et al., 1980), and two Galileo satellites in eccentric orbits to 2.5 × 10⁻⁵ (Delva et al.; Herrmann et al., 2018).

### 25.7 The Monic Memory of the Deficit

A bound system weighs less than its parts by its binding energy. The engine reads a bound pair’s weight as the parts’ energies less the binding: a positive binding reads below the sum (`the_bond_weighs_less`), and two bindings read alike exactly when they are equal (`gravity_reads_the_deficit`). The reading of the deficit is monic, injective, keeping every privation distinct. This is the sense in which gravity is the monic memory of privation: it reads what a bond has given up, and it forgets none of it.

The deficit is measured. Nuclear binding is 0.936% of the mass of titanium and 0.851% of platinum, a difference of 8.55 × 10⁻⁴; MICROSCOPE finds the two falling alike to 4.2 × 10⁻¹⁵, so the binding deficit falls with the rest of the mass to 5.0 × 10⁻¹² of itself (the twin of edition 2.0.0). The Earth’s and the Moon’s own gravitational binding fall alike too, tested by lunar laser ranging (Williams, Turyshev and Boggs, 2004).

### 25.8 Gravity Reads Light, and Only Gravity Reads the Dark

Gravity reads light’s energy and bends its path: a ray grazing the Sun turns by 1.751 arcseconds, twice the Newtonian angle because the time and the space parts of the metric bend it equally (Dyson, Eddington and Davidson, 1920; Cassini finds *γ* − 1 = (2.1±2.3) × 10⁻⁵, Bertotti, Iess and Tortora, 2003). Light is the substrate’s one excitation fixed by both involutions at every frequency, the companion paper on light proves (Islam, 2026c); gravity reads it as it reads everything, by its record. The waves of gravity and the waves of light, both massless (`massive_slower` for anything that is not), arrived together from GW170817 after 130 million years, to 4.2 × 10⁻¹⁶ of their speed (Abbott et al., 2017). That gravity is prior to light, innate to the substrate rather than produced by any one carrier, is carried at structural grade: gravity reads every carrier, light included, and needs none of them to act.

The same reading explains why the dark sector is seen only through gravity. Least Erasure proves (Islam, 2026a) that a state is invisible to every charge-linear reading exactly when the particle map fixes it, and that on such a state only the mass reading remains. The engine carries the core of that result: a state the particle map fixes carries no charge, every odd reading returns zero on it, and gravity returns its energy (`odd_reading_blind`, `only_gravity_reads_the_dark`). Gravity is the one reading of the record, so it is the one reading that sees a state with nothing but a record. The rotation of galaxies (Rubin and Ford, 1970), the separation of mass from gas in the Bullet Cluster (Clowe et al., 2006) and a cold-dark-matter density 5.37 times the baryonic one (Planck, 2018) are gravity reading the fixed set. Whether that fixed set also carries a dark gauge charge is one keyed bit, as Least Erasure proves, and gravity cannot read it.

### 25.9 The Waves: Two Polarizations and the Decay of an Orbit

A symmetric tensor has ten components; four gauge conditions and four constraints leave two polarizations (`polarization_count`). Parity exchanges them and keeps the frequency (`waves_two_polarizations`): the radiation carries the one bit light carries, while the sources carry none. The waves carry energy away: the twin computes the orbital decay of the binary pulsar PSR B1913+16 from its period, eccentricity and masses as  − 2.4021 × 10⁻¹² (Peters and Mathews, 1963), against the general-relativistic  − 2.4026 × 10⁻¹² and the observed ratio 0.9983 ± 0.0016 (Hulse and Taylor, 1975; Weisberg and Huang, 2016). Mercury’s perihelion advances 42.98 arcseconds a century, computed from the constants in the twin of edition 2.0.0.

### 25.10 What Gravity Carries, and What It Does Not

Gravity carries the record. It reads the height of every configuration and nothing of its side; it has one sign of energy, so every source stands on the line and none is screened; its motion retraces exactly and commits nothing; its shift moves every clock together; its reading of a bond’s deficit is monic; it alone reads the dark. That is the content of the immanent reading, and every clause of it is a theorem about the seat or a measurement at its grade.

The seat gives a typing: gravity is neither an agent added to matter nor a medium’s collective mode but the substrate’s own registration read as a force. The immanent, the emergent and the fundamental readings predict alike for every experiment cited here. At structural grade and no higher, the seat reads why gravity has resisted canonical quantization: on that reading canonical quantization is the priced registration of a bit, and a reading with no off-line source has none to register. A gravitationally mediated entanglement experiment decides the postulate of Section 23.4 and moves no theorem. The part of that reading which is a theorem is now proved, in Section 10.1 and Appendix J: no reading the particle map keeps, and nothing computed from the weight by any rule, tells a charged particle from its antiparticle, and a reading that does tell them apart reads a charge, which on the field `reads_record` gravity does not. That holds for every reading, so for any proposed after this paper. The account of the resistance stays at structural grade.

### 25.11 Falsifiers and Owed Deeds

The falsifiers of the reading are merged into Section 24.3 of this paper, which carries the paper’s two. The falsifier on clocks of edition 2.0.0, two clocks of different kinds shifted by different factors at one place, is a case of prediction 3 of Section 24.1, a free fall that sees no composition.

One experiment decides the postulate of Section 23.4: gravitationally mediated entanglement between two masses in superposition (Bose et al., 2017; Marletto and Vedral, 2017). Section 23.5 states what each result would show: no theorem moves, and entanglement, or a phase that ignores a registration, refutes the postulate (Section 24.3).

## 26. Part II · The Reading: Quantization

*This part is the reading from which the paper takes its place in the series. It is premise-grade. It is not among the machine-checked claims of Section 11.3, and no theorem of Sections 12 to 21 depends on it. The theorem names set in code in this part are theorems of Appendix M; what the reading says of them beyond their statements is the reading’s.*

### 26.1 Being Is Atomic

The theorems of Part I say that an existent with form and witness is one point, its own partner, with a registration no other existent has. The reading is that this is what it is to be one: a being is atomic, and it is counted by what registers it. On this reading the word quantized names no special property of the small. It names existence with form and witness, on any seat.

The complement is read the same way. In a folded configuration an existent off the line is two on one registration (`off_the_line_an_existent_is_two`). The reading is that what is two has not yet been counted as one: the pair holds its registration by halves, and no registration that the fold keeps can make it a unit.

### 26.2 The Line Is the One Continuum

On a seat whose registration lands in the seat itself, the registration takes its values on the line (Section 16), and nothing in the theorems makes those values isolated. The reading is that the line is the one thing that is continuous, the shared chain on which every registration falls, and that everything counted on it is counted in whole units. The atoms are many and the line is one. This is a reading: the kernel proves that the existents are counted by their registrations (`the_count_is_the_count_of_registrations`) and proves nothing about the continuity of any line.

### 26.3 The Prior, the Posterior and the Step

On the seats of Section 16, recording completes in one step (`recording_is_one_step`), and a configuration is its own record exactly on the line (`self_recorded_iff_on_the_line`). The reading names the configuration before recording the prior and its record the posterior. On the line the prior is the posterior, and the only gap left is between one existent and the next, which is a gap of registration. Off the line the step alters the prior, once and for good, and where the prior held a point with its partner nothing restores it from the record.

The reading goes one step further, and here it is premise alone: that this one whole step is what a moment is. Section 20.10 proves the part of this that is algebra. Time is no quantity of the ring, and what is left of it is the count of registrations along a path. The reading adds that the count is all there is of time. This is the atom of Section 26.1 read as a moment. It is not a quantization of time: by Section 20.10 there is no quantity of time to cut into parts, and no theorem of this paper makes time a row of instants. What is whole is the step.

### 26.4 Gravity, Time and the Substrate

Section 17 reads the theorem on three folds. The reading extends it: that every registration of physics which a fold keeps counts what stands on that fold’s line, and that gravity, time and whatever underlies them are quantized in this one sense and by this one theorem. The three cases of Section 17 are proved in models. Section 20 meets the algebraic case in general, by theorem: for every quantization whose quantities form a ring with an adjoint, the fold is the adjoint, the line is the observables and the real part is a registration. The rest of the extension is premise: that the dynamics and the constants of such a theory are read on its seat as well.

What would count against the extension is stated plainly: an established quantization whose quantities form no ring with an adjoint and for which no fold and no registration the fold keeps can be exhibited. For it the extension would be false, and the theorems of Part I would stand as they are.

### 26.5 A Discreteness the Object Has

The record of the programme separates, from its first deposit (Islam, 2026b), two kinds of boundary: one the observer imposes by a choice of categories, there called an observer-imposed discretization, and one grounded in a structural discontinuity of the domain itself. Section 19 is read on that separation. The labels of a linear symmetry of period *n* are isolated, and nothing isolates them but the period: no reader supplies the boundary. The reading is that quantization, in the sense of this paper, is a discreteness the object has and not one laid on it.

A later edition of the same record calls the coordinate layer of arithmetized geometry a sedimentation over a recognition that comes first. The reading here is of the same kind: the theorems of Sections 13 and 18.1 have no number in their hypotheses, and the isolated labels of Section 19 come out of a period. This subsection is a reading. Appendix S lists where each of these terms is on the public record, at the grade its own record carries.

## 27. Closure

Gravity and quantum gravity are no longer informal prose. From a torsion-free metric connection and nothing more, Lean 4 with Mathlib compiles both Bianchi identities, the contracted identity, the proof that contraction offers a symmetric law only the Ricci curvature and the scalar curvature, the conservation of the source of a scalar field on its field equation, and the theorem that conservation forces Einstein’s equation on the spacetimes of four dimensions with one time direction, with the coupling and the vacuum term free. The same kernel checks the static vacuum solution of Birkhoff, free fall and the equation of the orbit, the linearised plane waves with exactly two polarisations, both tensor, the weak static field with Newton’s law as the half read along time, the 256 components of the curvature with the invariant 48*m*²/*r*⁶, the chart that is regular for the clock that falls, and the clock outside that registers no crossing.

From a set, a fold and a registration the fold keeps, the kernel compiles every algebraic quantization on one seat. Form and witness put every existent on the fixed line as an atom counted by its registration. The adjoint is constructed from the fold. A seat that is not empty carries a canonical pair among the linear maps of its readings exactly when it is infinite, with values in a field of characteristic zero. No pair in a ring with a norm is canonical, and every Hilbert space is a case of the seat. The free field of quanta follows on one premise, for a field whose states are counts, as those of matter and of light are. Which seat nature gives a field, and what value the constant takes, are proved to be decided by no proof.

The two lines meet at one registered point. A reading multiplies the reading of a point by a number, so no linear map has commutator one with it. No reading of the record is a member of a canonical pair on a space of states that holds the reading of a single point, and a partner exists only where none is held. A symmetric metric with one field of unit square forces the functions of a geometry to commute, and that is not assumed. Under one postulate, that gravity is sourced by registered matter, each body from one point that its last registration placed and the source rule moves, every quantity of the field is a function of the registered record. On every space of states, the continuum included, no two of them are a canonical pair, a partner of one is a quantity of matter, canonical quantization has nothing in the field to act on, and the gravitational wave has no quanta. Two masses read from their registered sources stay a product, so gravity entangles nothing, adds no noise of its own and ends no superposition. The forced law reads a source that the postulate conserves between registrations, and at a registration the departure is bounded and falls with the split. Time is no quantity beside the energy. That time is the count of registrations is the reading of Part II, at premise grade.

Thirteen Lean files. 587 theorems. No axiom declared. No open proof. Every theorem guarded against any axiom beyond Lean’s three. Two toolchains. Two Fortran twins. Each file compiles alone, on Mathlib and on nothing else. Every boundary stands in plain sight. The theorems of Weyl and of Lovelock and the reduction of a spherical metric to the diagonal areal form are cited and not formalised. The area law of a merger and the temperature as the reciprocal of a period of imaginary time are printed hypotheses. The bridge to physics enters openly, as the structure `Premises` and as the postulate of gravity, and the kernel carries the postulate’s reading for one particle as one field of that structure. The paper derives no constant: the vacuum term is proved free, and the forced law leaves the coupling free. It does not prove the general theorem that paths end. It has no derivation of what is seen in the sky from the early universe, and it does not formalise a sum over geometries. It gives no covariant form of the source rule, and it states the direction one would take. The metric of the canonical accounts, whose components along a frame are no scalars, is outside the theorems of Section 23.3, and the paper meets that account by its postulate and by no theorem.

Inside the kernel every implication is checked by the compiler. It owes nothing to consensus, and a reader repeats the check by compiling. Outside the kernel stand the postulate and its two falsifiers. Whether nature’s gravity is quantized is settled in form by theorem and barred in value from the formal domain alone by theorem; the value is delivered by the registration of one experiment, and both of its outcomes are sealed in advance. What survives both is not opinion: its every step is a theorem, and its one postulate stands on the registered outcome.

## Disclosure

The gates, the logic, the screen and the criteria of this work are hand coded by the author, and the final conclusion is the author’s. The Lean files and the Fortran twins are written by a language model under the author’s direct supervision. Every theorem named in the text of Sections 1 to 24 and 27 is in an appendix under that name, and it is guarded at the foot of its file against any axiom beyond `propext`, `Classical.choice` and `Quot.sound`; Appendices F and R count the guards by grade. Each Lean file compiles on Lean 4.19.0 with Mathlib 4.19.0 and on Lean 4.33.1 with Mathlib 0df444a3, with no error and no warning on either. The theorems of Section 10.1 are in Appendix J, in a model of the particle that Appendix J prints. The theorem names set in code in Section 25 are those of the edition that section cites and are printed there, as that section states. The abstract, Sections 1.3, 11.3, 22, 23.9, 23.10, 23.11 and 24.4 and the Closure state the results in summary. Each theorem states its own conditions in the section that names it and in its appendix, and where a summary and a statement differ the statement governs. This paper joins the lines of two earlier papers of the same author, Immanent Gravity as a Machine-Checked Mathematical Theorem and Generalized Quantization as a New Mathematical Theorem, and adds Section 23 with Appendix T, the paragraph of Section 10.3 on the period and the entropy with Part V of Appendix K, predictions 5 to 8 of Section 24.1, and Section 24.4. It departs from both earlier papers in one statement. They applied the free field of Section 20.8 to the gravitational wave on a premise. Under the postulate of gravity the gravitational wave does not meet that premise (Sections 10.2 and 23.4). Edition 2.0.0 replaces the premise of edition 1.0.0 in three parts by the postulate of gravity of the companion paper on quantum mechanics \[111\], and with it reverses one prediction: edition 1.0.0 said that gravity entangles two masses in two places, and this edition proves that under the postulate it entangles none (Section 23.5). The records of both lines are in Appendix U. Parts XV and XVI of Appendix T, Part XVII apart from `between_registrations_the_sources_keep_their_momentum` and `the_energy_one_registration_moves_falls_with_the_split`, and three theorems of Part XIV prove again, under their names, theorems of the companion paper \[111\]; the numbers of predictions 5 and 8 are that paper’s, recomputed here by the twin. Classical theorems that are cited and not formalised are named as such in Section 1.3 and wherever they are used. No constant of nature is derived anywhere in this paper; the numbers of the first twin are integrated from measured inputs, which Appendix D prints, and those of the second are counts of enumerated cases.

**The seat.** The seat is elementary geometry: a reflection of the plane and the line it fixes. It is studied in Nothing Escapes, Least Erasure (Islam, 2026a), a volume that studies that line in connection with the Riemann Hypothesis. No result of this paper depends on that hypothesis or on any conjecture, and no kernel line prints one.

## References

1.  A. Einstein, Sitzungsber. Preuss. Akad. Wiss. (1915) 844.
2.  D. Lovelock, J. Math. Phys. 12 (1971) 498.
3.  D. Lovelock, J. Math. Phys. 13 (1972) 874.
4.  H. Weyl, The Classical Groups (Princeton University Press, 1939).
5.  D. Hilbert, Nachr. Ges. Wiss. Göttingen (1915) 395.
6.  K. Schwarzschild, Sitzungsber. Preuss. Akad. Wiss. (1916) 189.
7.  J. T. Jebsen, Ark. Mat. Astron. Fys. 15 (1921) no. 18.
8.  G. D. Birkhoff, Relativity and Modern Physics (Harvard University Press, 1923).
9.  C. M. Will, Living Rev. Relativ. 17 (2014) 4.
10. S. S. Shapiro, J. L. Davis, D. E. Lebach and J. S. Gregory, Phys. Rev. Lett. 92 (2004) 121101.
11. P. Touboul et al. (MICROSCOPE), Phys. Rev. Lett. 129 (2022) 121102.
12. G. Nordström, Ann. Phys. 42 (1913) 533.
13. G. S. Rinehart, Trans. Amer. Math. Soc. 108 (1963) 195.
14. S. Weinberg, Gravitation and Cosmology (Wiley, 1972).
15. The mathlib Community, The Lean mathematical library, Proc. CPP 2020, 367.
16. L. de Moura and S. Ullrich, The Lean 4 theorem prover and programming language, CADE 28 (2021) 625.
17. M. F. Islam, Nothing Escapes, Least Erasure, edition 2.0.1 (2026a).
18. B. Bertotti, L. Iess and P. Tortora, Nature 425 (2003) 374.
19. E. K. Anderson et al. (ALPHA-g), Nature 621 (2023) 716.
20. B. P. Abbott et al. (LIGO and Virgo), Phys. Rev. Lett. 119 (2017) 141101.
21. D. Glavan and C. Lin, Phys. Rev. Lett. 124 (2020) 081301.
22. M. Gürses, T. Ç. Şişman and B. Tekin, Eur. Phys. J. C 80 (2020) 647.
23. M. F. Islam, Trisduction: The Geometry of Convergent Epistemic Warrant, first and third editions (2026b).
24. R. Penrose, Phys. Rev. Lett. 14 (1965) 57.
25. A. Einstein, Ann. Phys. 49 (1916) 769.
26. F. W. Dyson, A. S. Eddington and C. Davidson, Phil. Trans. R. Soc. A 220 (1920) 291.
27. M. Fierz and W. Pauli, Proc. R. Soc. A 173 (1939) 211.
28. H. Bondi, Rev. Mod. Phys. 29 (1957) 423.
29. R. V. Pound and G. A. Rebka, Phys. Rev. Lett. 4 (1960) 337.
30. V. C. Rubin and W. K. Ford, Astrophys. J. 159 (1970) 379.
31. P. C. Peters and J. Mathews, Phys. Rev. 131 (1963) 435.
32. S. Weinberg, Phys. Rev. 135 (1964) B1049.
33. R. V. Pound and J. L. Snider, Phys. Rev. 140 (1965) B788.
34. R. A. Hulse and J. H. Taylor, Astrophys. J. 195 (1975) L51.
35. R. Schoen and S.-T. Yau, Commun. Math. Phys. 65 (1979) 45.
36. R. F. C. Vessot et al., Phys. Rev. Lett. 45 (1980) 2081.
37. E. Witten, Commun. Math. Phys. 80 (1981) 381.
38. T. Jacobson, Phys. Rev. Lett. 75 (1995) 1260.
39. J. G. Williams, S. G. Turyshev and D. H. Boggs, Phys. Rev. Lett. 93 (2004) 261101.
40. D. Clowe et al., Astrophys. J. Lett. 648 (2006) L109.
41. C. W. Chou, D. B. Hume, T. Rosenband and D. J. Wineland, Science 329 (2010) 1630.
42. J. M. Weisberg and Y. Huang, Astrophys. J. 829 (2016) 55.
43. B. P. Abbott et al., Astrophys. J. Lett. 848 (2017) L13.
44. S. Bose et al., Phys. Rev. Lett. 119 (2017) 240401.
45. C. Marletto and V. Vedral, Phys. Rev. Lett. 119 (2017) 240402.
46. P. Delva et al., Phys. Rev. Lett. 121 (2018) 231101.
47. S. Herrmann et al., Phys. Rev. Lett. 121 (2018) 231102.
48. Planck Collaboration (Planck, 2018 results VI), N. Aghanim et al., Astron. Astrophys. 641 (2020) A6.
49. M. F. Islam, Nothing Escapes, Three Plus One, 10.5281/zenodo.22976494.
50. M. F. Islam, The Arrow Has Two Branches; The Fluid Is the Witness, 10.5281/zenodo.22986557, .22986563.
51. M. F. Islam, Dark Matter as the Charge-Conjugation Fixed Set and the Dark Force as One Keyed Bit, 10.5281/zenodo.23006753.
52. M. F. Islam, The Four Forces, Matter, and the Dark Sector as Configurations of One Actuating Substrate, edition 2.0.0, concept 10.5281/zenodo.21438932.
53. M. F. Islam, The Geometric Nature of Light, edition 2.0.0, concept 10.5281/zenodo.20091979 (2026c).
54. P. A. M. Dirac, Proc. R. Soc. A 126 (1930) 360.
55. C. D. Anderson, Phys. Rev. 43 (1933) 491.
56. G. Lüders, Ann. Phys. 2 (1957) 1.
57. M. J. Borchert et al., Nature 601 (2022) 53.
58. N. Bohr, Philos. Mag. 26 (1913) 1.
59. V. Weisskopf and E. Wigner, Z. Phys. 63 (1930) 54.
60. G. Gamow, Z. Phys. 51 (1928) 204.
61. P. A. M. Dirac, Proc. R. Soc. A 109 (1925) 642.
62. E. Majorana, Nuovo Cimento 14 (1937) 171.
63. M. Planck, Ann. Phys. 4 (1901) 553.
64. S. N. Bose, Z. Phys. 26 (1924) 178.
65. A. Wintner, Phys. Rev. 71 (1947) 738.
66. J. von Neumann, Mathematische Grundlagen der Quantenmechanik (Springer, 1932).
67. I. E. Segal, Ann. Math. 48 (1947) 930.
68. M. Born and P. Jordan, Z. Phys. 34 (1925) 858.
69. H. Weyl, Z. Phys. 46 (1927) 1.
70. P. A. M. Dirac, Proc. R. Soc. A 114 (1927) 243.
71. H. Wielandt, Math. Ann. 121 (1949) 21.
72. I. Gelfand and M. Neumark, Mat. Sbornik 12 (1943) 197.
73. T. J. Jech, The Axiom of Choice (North-Holland, 1973).
74. J. von Neumann, Math. Ann. 104 (1931) 570.
75. W. Pauli, Die allgemeinen Prinzipien der Wellenmechanik, Handbuch der Physik 24/1 (Springer, 1933).
76. D. N. Page and W. K. Wootters, Phys. Rev. D 27 (1983) 2885.
77. Planck Collaboration, Astron. Astrophys. 641 (2020) A1.
78. Conférence Générale des Poids et Mesures, 17th meeting, Resolution 1 (1983).
79. A. Connes, Noncommutative Geometry (Academic Press, 1994).
80. B. S. DeWitt, Phys. Rev. 160 (1967) 1113.
81. D. N. Page and C. D. Geilker, Phys. Rev. Lett. 47 (1981) 979.
82. R. Colella, A. W. Overhauser and S. A. Werner, Phys. Rev. Lett. 34 (1975) 1472.
83. V. F. Mukhanov, H. A. Feldman and R. H. Brandenberger, Phys. Rep. 215 (1992) 203.
84. Conférence Générale des Poids et Mesures, 26th meeting, Resolution 1 (2018).
85. D. Kafri, J. M. Taylor and G. J. Milburn, New J. Phys. 16 (2014) 065020.
86. J. Oppenheim, Phys. Rev. X 13 (2023) 041040.
87. L. Diósi, Phys. Rev. A 40 (1989) 1165.
88. R. Penrose, Gen. Relativ. Gravit. 28 (1996) 581.
89. M. Dubois-Violette, C. R. Acad. Sci. Paris 307 (1988) 403.
90. A. Ashtekar, S. Fairhurst and J. L. Willis, Class. Quantum Grav. 20 (2003) 1031.
91. S. W. Hawking, Commun. Math. Phys. 43 (1975) 199.
92. G. W. Gibbons and S. W. Hawking, Phys. Rev. D 15 (1977) 2752.
93. M. J. W. Hall and M. Reginatto, J. Phys. A 51 (2018) 085303.
94. C. Anastopoulos and B. L. Hu, Class. Quantum Grav. 37 (2020) 235012.
95. M. P. Blencowe, Phys. Rev. Lett. 111 (2013) 021302.

**Lean Library Reference.** The files below are the originals of the wider programme, for a reader who wishes to check them. No theorem of this paper imports them; every definition its engines use is written out in the appendices. Paths are in the repository 1000sapients/Trisduction, branch main, read at commit 38f6678.

1.  Root Axiom and Existence: Publication Library/Philosophy/Metaphysics/Root Axiom/TOE\_Zero.lean. Compiled alone for this paper in core Lean 4.19.0, exit 0.
2.  RH master: Publication Library/Mathematics/Millennium Series/RH\_Both\_Sides\_Formal\_Master\_v3\_0\_44\_CC.lean
3.  The counting theorem on the general seat: RH master of version 3.0.46, Part XIX, and the kernel of Appendix M. Both accompany this edition.
4.  Existence, as carried in the RH master: line 6635.
5.  Heat Bridge: RH master, Parts VII-c and VII-d.
6.  Prime Freedom: RH master, Parts XIII and XIV.
7.  Freedom Arrow: RH master, Part XV.
8.  Least Erasure: protocols/RH One Bit/Nothing Escapes Three Plus One/Least\_Erasure.lean. Compiled alone for this paper in core Lean 4.19.0, exit 0.
9.  Second Law: Publication Library/Mathematics/Mathematical Physics/Second\_Law\_Theorem\_v1\_0\_0\_CC.pdf, with its Lean file printed inside.
10. P versus NP master: FINAL\_BINDING/PNP Binding/PNP\_Normal\_Form\_Paper\_v1\_14\_0\_CC.lean
11. ZFC seal: lean/ZFC\_Block\_Hardened\_FINAL\_v2\_0\_0\_Hermetically\_Sealed.lean
12. No Second Sovereign: Publication Library/Mathematics/Millennium Series/No\_Second\_Sovereign\_v1\_0\_0\_CC.lean
13. Future Proof Empirical Witness Seal: Publication Library/Mathematics/Millennium Series/Future\_Proof\_Empirical\_Witness\_Seal\_v1\_0\_0\_CC.lean
14. The seat, with the atoms as its Part XIX: Publication Library/Mathematics/Millennium Series/RH\_Both\_Sides\_Formal\_Master\_v3\_0\_46\_CC.lean. Compiled with Mathlib 4.19.0, exit 0, no warning.
15. The vacant seat, with the atoms as its Part Z: FINAL\_BINDING/PNP Binding/PNP\_Normal\_Form\_Paper\_v1\_16\_0\_CC.lean. Compiled alone in core Lean 4.19.0, exit 0.

**Added in edition 2.0.0.**

1.  M. F. Islam, Quantum Mechanics Foundation Subsumed by Geometry at Theorem Grade, edition 3.0.0, zenodo.org/records/24654115.
2.  T. Josset, A. Perez and D. Sudarsky, Phys. Rev. Lett. 118 (2017) 021102.

## Appendices

**Appendix A · SPHYS_Gravity_Forced_CC.lean.** Conservation forces Einstein's law, on real curvature. 149 theorems, no axiom declared, no `sorry`. It compiles on Lean 4.19.0 with Mathlib 4.19.0 and on Lean 4.33.1 with Mathlib 0df444a3, with no error and no warning on either. Every theorem is guarded at the foot of the file by its grade, so the build is silent. Appendix F counts the guards. *[a printed file, 1800 lines, in the master and in the Journal edition]*

**Appendix B · SPHYS_Schwarzschild_CC.lean.** The static spherical form, with the chart connection proved torsion-free and metric, and free fall in it. 54 theorems. It compiles on Lean 4.19.0 with Mathlib 4.19.0 and on Lean 4.33.1 with Mathlib 0df444a3, with no error and no warning on either. Every theorem is guarded at the foot of the file by its grade, so the build is silent. *[a printed file, 850 lines, in the master and in the Journal edition]*

**Appendix C · SPHYS_Birkhoff_CC.lean.** The spherical form with no assumption that it is static, with the chart connection proved torsion-free and metric. 25 theorems. It compiles on Lean 4.19.0 with Mathlib 4.19.0 and on Lean 4.33.1 with Mathlib 0df444a3, with no error and no warning on either. Every theorem is guarded at the foot of the file by its grade, so the build is silent. *[a printed file, 368 lines, in the master and in the Journal edition]*

**Appendix D · Gravity_Forced_Twin_CC.f90.** Fourteen checks, zero failures. Compiled with gfortran, standard 2018, all warnings on, none printed. The run is Appendix E. Part D, on the postulate of gravity, is new in edition 2.0.0. *[a printed file, 354 lines, in the master and in the Journal edition]*

**Appendix E · Run of Appendix D.** ```text
  light at the limb, exact solution of the forced law, integrated:   1.75120 arcsec
  measured band, two uncertainties, integrated at its two ends:   1.75033 to   1.75173
  measured band, five uncertainties:                             1.74928 to   1.75278
  rivals integrated: space part reading nothing   0.87560; gamma = 0.99   1.74245
  PASS  A1 the forced law bends light inside two uncertainties of the measured band
  PASS  A2 a law whose space part reads nothing is excluded: outside five uncertainties
  PASS  A3 a scalar-tensor law with gamma = 0.99 is excluded: outside five uncertainties
  light at the limb, on the orbit equation derived in Lean, integrated:   1.75120 arcsec
  PASS  A5 the two roads to the bending of light agree to 0.00005 arcsec
  rival, not integrated: a scalar law bends no light (conformal flatness):   0.00000
  PASS  A4 a scalar law of gravity is excluded by the bending of light
  Mercury, exact solution, 50 orbits integrated:   42.993 arcsec a century
  rival, space part reading nothing (k = 1/3):     14.339 arcsec a century
  rival, Nordstrom scalar law (k = -1/6):          -7.151 arcsec a century
  PASS  B1 the forced law advances the perihelion inside two uncertainties of 42.98 +- 0.04
  PASS  B2 the law whose space part reads nothing is excluded: beyond five uncertainties
  PASS  B3 the scalar law is excluded: the perihelion would retreat
  note: 2 Ric - Scal g + c g on the model, largest divergence over 1000 points:     0.00E+00
  divergence at x = 1: Ricci alone   -2.0000; Ric - Scal g    2.0000
  PASS  C1 the Ricci curvature alone is not conserved on the model
  PASS  C2 nor is Ric - Scal g, the ratio one to minus one
  phase of mass one from mass two: postulate   0.211670; mean field   0.282541; quantized gravity   0.282541; conditional gravity   0.000000
  quantized gravity: visibility   0.987706; concurrence   0.156323; twist of the postulate's reading  1.57E-16; twist of the four phases read by distance  0.313934
  change when mass two splits: postulate   0.000000; mean field   0.070871; quantized gravity   0.070871
  PASS  D1 the postulate gives 0.211670 rad and no entanglement; quantized gravity entangles at 0.282541
  mass two registered after s = 0, 1/2, 1: postulate   0.282541  0.247105  0.211670
    registered at s = 0, run by run, near and far: postulate   0.439508  0.125574; quantized gravity   0.439508  0.125574
    postulate visibility   0.987706  0.996922  1.000000; quantized gravity   0.282541  0.282541  0.282541
  PASS  D2 registering mass two moves mass one by 0.070871 rad on average, under the postulate only; run by run the two agree
  one mass, arms m = 0 and m = +1: postulate    189.235; energy of Penrose and Diosi times tau / hbar    189.235; quantized gravity  0.00E+00
    rate over the run (rad/s) at R = 1 um    75.6939; at the radius of a diamond sphere, R (um)   0.8803: phase    215.060, rate    86.0241
  PASS  D3 one mass with an arm on its source takes 189.235 rad; quantized gravity takes none
  momentum (kg m/s): largest imbalance of a run  1.075E-31; its bound  1.628E-31; average at equal weights  0.000E+00; at weights 0.3 and 0.6  1.075E-32
  energy of the sources moved by a registration (J): average -1.240E-36; its bound  1.526E-36; at d - h -5.705E-36; k T ln 2 at 300 K  2.871E-21
  PASS  D4 the costs of a registration lie below the bounds the kernel proves, and balance at equal weights
checks passed: 14   failures: 0 *[a printed file, 36 lines, in the master and in the Journal edition]*

**Appendix F · Axiom guards of Appendices A, B, C, H, I and J.** Each kernel defines one command, `#axiom_guard`, after its imports, and ends with one guard line for each theorem. A guard names a grade and a theorem, and the build fails if the theorem rests on an axiom the grade does not admit: the grade `none` admits no axiom, `nochoice` admits `propext` and `Quot.sound`, and `standard` admits those and `Classical.choice`. An open proof rests on `sorryAx` and fails every grade. The grade of each theorem is the weakest that admits the axioms Lean prints for it on both toolchains, Lean 4.19.0 with Mathlib 4.19.0 and Lean 4.33.1 with Mathlib 0df444a3; the two print different sets for some theorems, and the grade holds on both. Edition 1.0.0 pinned the exact line one toolchain printed. The block below counts the guards of each file by grade. *[a printed file, 8 lines, in the master and in the Journal edition]*

**Appendix G · The certificate generator.** Not part of any proof. It is printed as it was run for Appendix C; the same reduction, with the variables of each goal, produced the two certificates of Appendix B. It reads a goal that Lean prints, reduces it modulo the relations $x\,x^{-1} = 1$, and writes the combination that Lean then checks. *[a printed file, 20 lines, in the master and in the Journal edition]*

**Appendix H · SPHYS_Waves_CC.lean.** The linearised vacuum law of a plane wave, derived from the Ricci curvature, and its polarisations. 17 theorems. It compiles on Lean 4.19.0 with Mathlib 4.19.0 and on Lean 4.33.1 with Mathlib 0df444a3, with no error and no warning on either. Every theorem is guarded at the foot of the file by its grade, so the build is silent. *[a printed file, 233 lines, in the master and in the Journal edition]*

**Appendix I · SPHYS_WeakField_CC.lean.** The static weak field: the first-order Ricci curvature derived, Newton's equation as the time reading, and the potential of space. 14 theorems. It compiles on Lean 4.19.0 with Mathlib 4.19.0 and on Lean 4.33.1 with Mathlib 0df444a3, with no error and no warning on either. Every theorem is guarded at the foot of the file by its grade, so the build is silent. *[a printed file, 203 lines, in the master and in the Journal edition]*

**Appendix J · SPHYS_Gravity_Count_CC.lean.** What gravity counts. Core Lean, importing only Lean's own elaborator, which the guard uses. 17 theorems, no axiom declared, no `sorry`. It compiles on Lean 4.19.0 with Mathlib 4.19.0 and on Lean 4.33.1 with Mathlib 0df444a3, with no error and no warning on either. Every theorem is guarded at the foot of the file by its grade, so the build is silent. *[a printed file, 243 lines, in the master and in the Journal edition]*

**Appendix K · SPHYS_Horizon_CC.lean.** The horizon and the fall. 25 theorems, no axiom declared, no `sorry`. It compiles on Lean 4.19.0 with Mathlib 4.19.0 and on Lean 4.33.1 with Mathlib 0df444a3, with no error and no warning on either. Every theorem is guarded at the foot of the file by its grade, so the build is silent. The values are the real numbers, which the library builds with the axiom of choice. *[a printed file, 344 lines, in the master and in the Journal edition]*

**Appendix L · SPHYS_Curvature_CC.lean.** The whole curvature of the vacuum solution. 37 theorems, no axiom declared, no `sorry`. It compiles on Lean 4.19.0 with Mathlib 4.19.0 and on Lean 4.33.1 with Mathlib 0df444a3, with no error and no warning on either. Every theorem is guarded at the foot of the file by its grade, so the build is silent. The chart, the Christoffel symbols and the static setting are those of Appendix B, written out again so the file stands alone. *[a printed file, 392 lines, in the master and in the Journal edition]*

**Appendix M · SPHYS_Quantization_Forced_CC.lean.** One fold. 29 theorems, no axiom declared, no `sorry`. It compiles on Lean 4.19.0 with Mathlib 4.19.0 and on Lean 4.33.1 with Mathlib 0df444a3, with no error and no warning on either. Every theorem is guarded at the foot of the file by its grade, so the build is silent. Appendix R counts the guards. *[a printed file, 393 lines, in the master and in the Journal edition]*

**Appendix N · SPHYS_Quantization_II_CC.lean.** Any family of maps, identical quanta, the odd reading, the periodic labels, the spectral seat and the wave. 21 theorems, no axiom declared, no `sorry`. It compiles on Lean 4.19.0 with Mathlib 4.19.0 and on Lean 4.33.1 with Mathlib 0df444a3, with no error and no warning on either. Every theorem is guarded at the foot of the file by its grade, so the build is silent. *[a printed file, 343 lines, in the master and in the Journal edition]*

**Appendix O · SPHYS_Quantization_Star_CC.lean.** Every ring with an adjoint. 11 theorems, no axiom declared, no `sorry`. It compiles on Lean 4.19.0 with Mathlib 4.19.0 and on Lean 4.33.1 with Mathlib 0df444a3, with no error and no warning on either. Every theorem is guarded at the foot of the file by its grade, so the build is silent. *[a printed file, 183 lines, in the master and in the Journal edition]*

**Appendix P · Quantization_Forced_Twin_CC.f90.** Twenty-four checks, zero failures. Compiled with gfortran, standard 2018, all warnings on, none printed. The run is Appendix Q. *[a printed file, 322 lines, in the master and in the Journal edition]*

**Appendix Q · Run of Appendix P.** ```text
Part A: 270 seats on 4 points, 27 of them vacant, 16 configurations each
 A1 form and witness put every existent on the line     PASS  (1422 cases)
 A2 witnessed: as many registrations as existents       PASS  (2430 cases)
 A3 folded: each existent whole or by halves            PASS  (5400 cases)
 A4 one existent off the line ends the count            PASS  (729 cases)
 A5 vacant seat: a witnessed existent stands alone      PASS  (252 cases)
 A6 faithful seat: witnessed exactly when on the line   PASS  (972 cases)
Part B: 162 particles, 2 neutral, 160 charged
 B1 the particle map fixes exactly the neutral          PASS  (162 cases)
 B2 gravity counts the pair exactly when it is neutral  PASS  (162 cases)
 B3 a charged particle is two on one reading            PASS  (160 cases)
Part C: 18 modes, 6 stationary, 12 decaying
 C1 the time mirror fixes exactly the stationary        PASS  (18 cases)
 C2 the level tells the stationary apart                PASS  (6 cases)
 C3 a decaying mode is two on one level                 PASS  (12 cases)
Part D: 64 configurations of 6 points
 D1 recording is one step                               PASS  (64 cases)
 D2 the prior is the posterior exactly on the line      PASS  (64 cases)
Part E: 729 pairs of maps of 3 points, every reading into 2 values they keep
 E1 every kept reading factors through the orbit map    PASS  (13218 cases)
 E2 closed and counted: every member on the fixed set   PASS  (2232 cases)
Part F: 64 configurations of 10 particles closed under the particle map
 F1 matter with its antimatter is neutral as a whole    PASS  (64 cases)
Part G: periods 1 to p-1 for the primes 5, 7, 11, 13, 17
 G1 a symmetry of period n has at most n labels         PASS  (48 cases)
Part H: 49 waves
 H1 parity: an involution, fixes no-cross, keeps energy  PASS  (49 cases)
 H2 the two helicities are two on one energy            PASS  (42 cases)
Part I: 8 assignments of 3 quanta to 2 modes, 6 relabellings
 I1 relabelling keeps the occupation numbers            PASS  (48 cases)
 I2 fixed by every relabelling exactly in one mode      PASS  (8 cases)
Part J: 6561 pairs of 2 by 2 integer matrices
 J1 no commutator is a nonzero multiple of identity     PASS  (6561 cases)
 J2 observables: the adjoint reverses the commutator    PASS  (729 cases)
BATTERY {"checks":24,"failures":0} *[a printed file, 35 lines, in the master and in the Journal edition]*

**Appendix R · Axiom guards of Appendices M, N and O.** The guards are those of Appendix F. The block below counts them by grade. *[a printed file, 5 lines, in the master and in the Journal edition]*

**Appendix S · SPHYS_Field_Quantization_CC.lean.** The field itself: the adjoint derived, the canonical pair, every infinite seat, the Hilbert space and its home, the ground state, the finest registration, the full turn, the free field of quanta, what no proof decides, time, and the outside clock at a horizon. 110 theorems, no axiom declared, no `sorry`. It compiles on Lean 4.19.0 with Mathlib 4.19.0 and on Lean 4.33.1 with Mathlib 0df444a3, with no error and no warning on either. Every theorem is guarded at the foot of the file by its grade, so the build is silent. Table 20.7 counts the guards by Part. *[a printed file, 1572 lines, in the master and in the Journal edition]*

**Appendix T · SPHYS_Record_CC.lean.** The record and the canonical pair, and, from edition 2.0.0, the postulate of gravity in Parts XIII to XVIII. 78 theorems, no axiom declared, no open proof. It compiles on Lean 4.19.0 with Mathlib 4.19.0 and on Lean 4.33.1 with Mathlib 0df444a3, with no error and no warning on either. Every theorem is guarded at the foot of the file by its grade, so the build is silent. Edition 1.0.0 counted 45 theorems in this file, leaving out `quantity_apply`, which carries an attribute; it is counted here, and Parts XIII to XVIII add 32. *[a printed file, 1153 lines, in the master and in the Journal edition]*

## Appendix U · Provenance Trail

This paper is the last step of two lines, and both are on the public record. The table lists each step at the grade its own record carries, with the address where that record can be read. The theorem that conservation forces Einstein’s equation is in the rows of 24, 25 and 26 November marked forced law or field equations and in no earlier one. The results of the rows of 14 and 16 July are classical and are cited there as inherited. The theorem that form and witness put every existent on the line is in the rows of 25 and 26 November marked three axes and one fold and in no earlier one. The whole curvature, the horizon and the fall, the field itself with its adjoint, the canonical pair, the Hilbert space and the free field, and the theorem of Section 23 on its first premise are in the row of 27 November. The postulate of gravity is in the rows of 29 and 30 November, and the theorems this edition proves from it are in the last row.

**Table U.1 · The grade ladder of the two lines, 2026**

- **24 Mar** · Grade: Frame, first anchor; Record: *Trisduction, A Geometric Epistemology of Absolute Convergence: three orthogonal axes converging on one proposition, with a witness that is none of the three*; Git commit or Zenodo URL: <https://trisduction.blogspot.com/2026/03/trisduction-geometric-epistemology-of.html>
- **31 Mar** · Grade: Frame; Record: *Trisduction: The Geometry of Convergent Epistemic Warrant; gravity only as a subject of audit*; Git commit or Zenodo URL: <https://doi.org/10.5281/zenodo.19345046>
- **21 Apr** · Grade: Reading, seed; Record: *Trisduction Engine, Omega System Role. Given 3, Gravity and Inertia: gravity as the curvature response of the substrate*; Git commit or Zenodo URL: <https://doi.org/10.5281/zenodo.19675370>
- **14 May** · Grade: Reading; Record: *Omega Master Codex: general relativity anchor-consistent*; Git commit or Zenodo URL: <https://doi.org/10.5281/zenodo.20175605>
- **7 Jun** · Grade: Term; Record: *Orthogonal Fertile Logos: triaxial verification and the twelve-gate geometric lock*; Git commit or Zenodo URL: <https://doi.org/10.5281/zenodo.20575677>
- **21 Jun** · Grade: Audit verdict; Record: *The Geometric Orthogonal Triaxial Warrants, case 14: general relativity in its tested domain*; Git commit or Zenodo URL: <https://doi.org/10.5281/zenodo.20782849>
- **14 Jul** · Grade: Paper, results inherited; Record: *Emergent Substrate Gravity, preprint*; Git commit or Zenodo URL: <https://github.com/1000sapients/Trisduction/commit/bd5e542>
- **16 Jul** · Grade: Paper, deposited; Record: *Emergent Substrate Gravity: the same file, byte for byte; it opens the concept record of Immanent Gravity*; Git commit or Zenodo URL: <https://doi.org/10.5281/zenodo.21392900>
- **19 Jul** · Grade: Paper; Record: *The Four Forces, Matter, and the Dark Sector as Configurations of One Actuating Substrate*; Git commit or Zenodo URL: <https://doi.org/10.5281/zenodo.21438933>
- **22 Jul** · Grade: Reading, in the Codex; Record: *Master Codex Unabridged v3.0.2: the coordinate The Trisductive Theory of Gravity*; Git commit or Zenodo URL: <https://github.com/1000sapients/Trisduction/commit/848c3d7>
- **1 Sep** · Grade: Reading, deposited; Record: *Master Codex Unabridged v3.20, with the same coordinate*; Git commit or Zenodo URL: <https://doi.org/10.5281/zenodo.22217812>
- **15 Sep** · Grade: Reading; Record: *The Formal-Alone Theory of Everything: a constitutive theory of objects and observations under registration*; Git commit or Zenodo URL: <https://doi.org/10.5281/zenodo.22767103>
- **27 Sep** · Grade: Special case; Record: *The Electron Is the Seat: charge conjugation as the reflection, the positron as the partner*; Git commit or Zenodo URL: <https://doi.org/10.5281/zenodo.22986553>
- **30 Sep** · Grade: Lean, the reading; Record: *Immanent Gravity, draft 2.0.0: the first gravity file in Lean, 68 laws on the seat*; Git commit or Zenodo URL: <https://github.com/1000sapients/Trisduction/commit/f58d705>
- **1 Oct** · Grade: Lean, deposited; Record: *Nothing Escapes Least Erasure, first edition: the kernel SPHYS.Gravity printed whole*; Git commit or Zenodo URL: <https://github.com/1000sapients/Trisduction/commit/e81b9f5> · <https://doi.org/10.5281/zenodo.23080221>
- **2 Oct** · Grade: Lean, deposited; Record: *The Bridge From First Principle: one fold, one registration, with no axiom declared*; Git commit or Zenodo URL: <https://doi.org/10.5281/zenodo.23105348>
- **23 Nov** · Grade: Lean, deposited; Record: *Nothing Escapes Least Erasure, edition 2.0.0: Part I of edition 3.0.0 of Immanent Gravity is carried from it*; Git commit or Zenodo URL: <https://github.com/1000sapients/Trisduction/commit/df0fe62> · <https://doi.org/10.5281/zenodo.24463512>
- **23 Nov** · Grade: Lean, deposited; Record: *Nothing Escapes Least Erasure, edition 2.0.1: the seat as a reflection of the plane and the line it fixes*; Git commit or Zenodo URL: <https://doi.org/10.5281/zenodo.24465820>
- **24 Nov** · Grade: Theorem, field equations; Record: *Immanent Gravity, edition 3.0.0: the kernel of the field equations*; Git commit or Zenodo URL: <https://github.com/1000sapients/Trisduction/commit/486aff7>
- **25 Nov** · Grade: Theorem, forced law; Record: *Immanent Gravity, edition 4.0.0: conservation forces Einstein’s equation; the Bianchi identities; Birkhoff; the waves*; Git commit or Zenodo URL: <https://github.com/1000sapients/Trisduction/commit/e0c446d> · <https://doi.org/10.5281/zenodo.24495027>
- **25 Nov** · Grade: Theorem, three axes; Record: *The two identity papers: the triaxial theorem on the seat, and the vacant seat*; Git commit or Zenodo URL: <https://doi.org/10.5281/zenodo.24531074> · <https://doi.org/10.5281/zenodo.24547646>
- **26 Nov** · Grade: Theorem, forced law; Record: *Immanent Gravity, edition 4.1.0: the provenance trail added, no theorem changed*; Git commit or Zenodo URL: <https://github.com/1000sapients/Trisduction/commit/9d18c47>
- **26 Nov** · Grade: Theorem, one fold; Record: *Generalized Quantization, edition 1.0.0: the existents are atoms counted by their registrations; the particle map and the time mirror*; Git commit or Zenodo URL: <https://github.com/1000sapients/Trisduction/commit/fe2f89b>
- **27 Nov** · Grade: Theorem, the join; Record: *This paper, edition 1.0.0: the whole curvature, the horizon and the fall; the field itself, the canonical pair decided by the seat, the Hilbert space a case; no reading of the record a member of a canonical pair*; Git commit or Zenodo URL: <https://github.com/1000sapients/Trisduction/commit/58a6b37>
- **29 Nov** · Grade: Theorem, the source rule; Record: *Quantum Mechanics Subsumed by Geometry, edition 2.0.0: gravity sourced by registered matter, the source rule, and its fingerprint at the experiment of Bose and coauthors*; Git commit or Zenodo URL: <https://github.com/1000sapients/Trisduction/commit/b5844a1>
- **30 Nov** · Grade: Theorem, the postulate; Record: *Quantum Mechanics Foundation Subsumed by Geometry at Theorem Grade, edition 3.0.0: the postulate of gravity with its criterion of registration, its costs bounded, and its field without a canonical partner*; Git commit or Zenodo URL: <https://zenodo.org/records/24654115>
- **30 Nov** · Grade: Theorem, one postulate; Record: *This paper, edition 2.0.0: the premise in three parts replaced by the postulate of gravity; the field of the record holds no commutator on any space of states; two masses stay a product; every kernel on two toolchains*; Git commit or Zenodo URL: <https://doi.org/10.5281/zenodo.24613521>

Dates are git commit dates, or Zenodo publication dates where a DOI is given, in UTC. Each row is listed at the grade its own record carries. The file of 14 and 16 July has md5 `35441ef196601b568fa97392b787e2a2` at both addresses. The row of 16 July and the gravity row of 25 November are two versions of one concept record, <https://doi.org/10.5281/zenodo.21392899>. The row of 24 March carries the date printed on its page. Edition 2.0.0 of this paper replaces edition 1.0.0 at the same Zenodo record, and edition 1.0.0 stays at the commit of the row of 27 November. Rows of the quantization line are listed by their records; the terms each record first set down are in the trail of Generalized Quantization, edition 1.0.0.
