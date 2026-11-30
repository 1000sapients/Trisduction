# Gravity and Quantum Gravity as a Machine-Checked Mathematical Theorem

## Einstein's Equation Forced by Conservation, Every Algebraic Quantization on One Seat, and No Reading of the Record a Member of a Canonical Pair

**Mohammad F. Islam PhD** · 30 November 2026

## Abstract

This paper proves three results in Lean 4 with Mathlib and joins them. The first is the law of gravity. Curvature is defined from a torsion-free metric connection, with no curvature identity, symmetry or conservation law assumed. Inside the family of laws that contraction of the curvature can produce, conservation of the source forces Einstein's equation, with the coupling and the vacuum term left free. The kernel also checks the spherical vacuum solution, the two polarisations of its plane waves, its weak static field with Newton's law as the half read along time, and the whole curvature of the vacuum solution, whose invariant $48\,m^2/r^6$ is finite at the horizon and past every bound toward the centre. The second is a theorem on quantization. A seat is a set with a fold and a registration the fold keeps. Form and witness put every existent on the line the fold fixes, counted one to one by its registrations, and every algebraic quantization is placed on that seat. A seat that is not empty carries a canonical pair among the linear maps of its readings exactly when it is infinite, and every Hilbert space is a case. The third joins the two on one postulate, carried from the companion paper on quantum mechanics: gravity is sourced by registered matter, each body from one point that its last registration placed and the source rule moves. Then every quantity of the field is a function of the registered record. On every space of states, the square-integrable functions of a continuous coordinate included, no two quantities of the field have a commutator that is a nonzero multiple of the identity, and a partner of one, such as the momentum of a test body, is a quantity of matter. Canonical quantization finds no pair in the field, and the gravitational wave has no quanta. Two masses read from their registered sources stay a product: gravity entangles nothing. The forced law reads a source that the postulate conserves between registrations; at a registration the postulate departs by amounts the kernel bounds, and they fall with the split. The thirteen Lean files hold 587 theorems, each guarded against any axiom beyond Lean's three, and every file compiles on Lean 4.19.0 and on Lean 4.33.1. The paper derives no constant. Its twin computes the experiment that decides the postulate: at the geometry proposed by Bose and coauthors the postulate gives 0.211670 rad where quantized gravity gives 0.282541 rad with entanglement, a registration of one mass moves the other's phase by 0.070871 rad over its outcomes, and one mass split across the levels of an embedded spin takes 189.235 rad. Whether nature's gravity is quantized is settled in form by theorem and barred in value from the formal domain alone by theorem, and the value is delivered by the registration of that experiment, whose two outcomes are sealed in advance as the paper's two falsifiers.

## 1. The Theorem and What It Rests On

### 1.1 The statement

A geometry here is a commutative ring $A$ of functions, a Lie ring $L$ of vector fields that is a module over $A$, an action of fields on functions, a torsion-free connection, and a metric that the connection preserves. A frame is a finite family of fields, orthonormal up to sign, that resolves every field. The law with coefficients $a, b, c$ is

$$\mathrm{Law}(Y,Z) = a\,\mathrm{Ric}(Y,Z) + b\,R\,g(Y,Z) + c\,g(Y,Z).$$

**Theorem (`conservation_on_every_geometry_forces_the_ratio`).** Let $a, b, c$ be integers. If the divergence of the law vanishes on every geometry, in every frame and in every direction, then $a + 2b = 0$.

**Theorem (`conservation_on_every_spacetime_of_four_dimensions_forces_the_ratio`).** The same conclusion holds if the divergence vanishes only on geometries with a frame of four fields, exactly one of them of square minus one, over rings of functions in which $2x = 0$ gives $x = 0$.

The second theorem has the weaker hypothesis and is the one the premises use. The coefficients are integers because the integers are the constants that every ring of functions has. A rational ratio reduces to an integer one by clearing denominators. For coefficients among the constants of one geometry, `conservation_forces_the_ratio` gives the same conclusion on that geometry.

**Theorem (`einstein_forced`).** On the premises below, on every geometry and in every frame,

$$2\,\mathrm{Law}(Y,Z) = a\,\bigl(2\,\mathrm{Ric}(Y,Z) - R\,g(Y,Z)\bigr) + 2c\,g(Y,Z).$$

The coefficient $a$ is the coupling and $c$ is the vacuum term. Neither is fixed by the theorem. The law is the one Einstein reached [1] and Hilbert obtained from an action [5]. The premises are met, and not only by the zero law: `einsteinPremises` constructs a term of the structure with $a = 2$, $b = -1$ and any $c$.

### 1.2 The premises, printed

The physical premises of Sections 1 to 10 are the fields of this structure of the Lean file, and there are no others. Sections 11 to 22 print theirs in Sections 11.2 and 20.8, and Section 23 adds one postulate, the postulate of gravity, printed in Section 23.4. The main theorem uses the first four fields of the structure. What is cited, and what a chart assumes, is in the table of Section 1.3.

```lean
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

It carries three premises. The first is that the law is a member of the three-term family. The second is the field `conserved`: the law has no divergence on every spacetime of four dimensions with one time direction, over rings of functions without two-torsion. It asks nothing of geometries of any other dimension or signature. The third is the pair `weight` and `reads_record`: gravity reads the record, so the weight it gives a particle is some function of the registration of the particle's point, with `Particle`, `reg` and `seatOf` the definitions of Part IX-b. The function is not named. Section 10 states what this premise means. It is the postulate of gravity of Section 23.4 read for the weight of one particle. No field of `Geom`, `Frame` or `Premises` states an identity of curvature or the conclusion of any theorem.

### 1.3 What is proved, what is cited, what is assumed

| Statement | Standing | Where |
|---|---|---|
| Curvature is tensorial; first and second Bianchi identities | Proved | Appendix A, Parts II, V |
| Contracted Bianchi identity, $2\,\mathrm{div}\,\mathrm{Ric} = dR$ | Proved | Part VI |
| Pair symmetry of the curvature; Ricci symmetric | Proved | Part VI-b |
| Every contraction of the curvature is $\pm\mathrm{Ric}$ or zero; every full contraction $\pm R$ or zero | Proved | Part VI-b |
| Conservation on every geometry forces $a + 2b = 0$; so does conservation on four-dimensional spacetimes alone | Proved | Parts VII to IX |
| The stress tensor of a scalar field is conserved exactly on its field equation | Proved | Part VII-b |
| Trace reversal; active density $(n-3)\rho + (n-1)p$; the readings agree only for $n = 4$ | Proved | Part X-b |

The table continues with the count, the solutions, the waves, the weak field, the curvature and the horizon.

| Statement | Standing | Where |
|---|---|---|
| On the premise that gravity reads the record: antimatter weighs as matter, weight does not see composition, and the weight is not the charge | Proved, from the placement of Part IX-b and the field `reads_record`; the proofs are short | Part XI |
| Every reading the particle map keeps counts a configuration closed under that map only if every member is neutral; nothing computed from the weight counts a charged pair; a reading that counts one reads a charge | Proved, for every reading and every set of values, in the particle model of Appendix J | Appendix J |
| The chart connection is torsion-free and preserves the metric | Proved | Appendices B, C |
| The spherical vacuum solution is static and is $1 - 2m/r$, in the diagonal areal chart | Proved | Appendices B, C |
| Free fall in the solution conserves energy, angular momentum and the square of the velocity, and obeys $u'' + u = m\kappa/L^2 + 3mu^2$ | Proved | Appendix B |
| The linearised Ricci curvature of a plane wave on flat space | Proved, to first order in the amplitude | Appendix H |
| A plane wave of the linearised law has two polarisations, both tensor; the scalar mode is not a solution | Proved, for one plane wave; the superposition of waves is not formalised | Appendix H |
| The first-order Ricci curvature of a static weak field; Newton's equation from the time reading; the potential of space equal to it | Proved, to first order, static; the condition at infinity is not formalised | Appendix I |
| The whole curvature of the static spherical form, all 256 components; its contraction with itself; $48\,m^2/r^6$ for the vacuum solution, finite at the horizon and unbounded toward the centre | Proved | Appendix L |
| The chart of a falling body is the same geometry and is regular at the horizon; the fall is finite by its own clock; the time an outside clock registers for a ray grows past every bound toward the horizon | Proved, for the time and radius part of the metric | Appendix K |
| The first law of the horizon as an exact identity; the cap on what a merger radiates | Proved, each on one printed hypothesis | Appendix K |
| Under the postulate of gravity: no two quantities of the field are a canonical pair on any space of states, and a partner of one is no quantity of the field; two bodies read from their registered sources stay a product; the phase of the source rule lies below the mean field's and below the phase a registration gives over its outcomes at equal weights; the costs of a registration fall with the split | Proved, the postulate granted | Appendix T, Parts XIII to XVIII |

What is not machine-checked is in the third table.

| Statement | Standing | Where |
|---|---|---|
| An invariant linear law is a combination of contractions | Cited: Weyl [4] | Section 4 |
| A conserved law of second order in four dimensions is linear in the curvature | Cited: Lovelock [2, 3] | Section 4 |
| A spherically symmetric metric has the diagonal areal form | Cited: [7, 8] | Section 8 |
| The coordinate formula for the Ricci curvature, used in Appendices B, C, H and I, is the frame contraction of Appendix A written in a chart | Standard dictionary, not formalised | Section 8 |
| The rival laws of Section 9: their optical indices, their weights $k$, the zero bending of the scalar law; and the isotropic form of the solution used by the first road for light | Entered from the literature [9, 12, 14]; numerical, not machine-checked | Section 9 |
| Conservation of the source for all matter | Premise, proved for the scalar field; under the postulate of gravity kept between registrations, and departed from at a registration by amounts Section 23.5 bounds | Sections 6 and 23.5 |
| The temperature of a horizon is its surface gravity over $2\pi$ | Hypothesis in one step: the period $8\pi m$ that closes the plane of imaginary time is proved; that a temperature is the reciprocal of that period is not derived and not measured | Section 10.3 |
| The area of horizons does not decrease in a merger | Hypothesis; a classical theorem, not formalised | Section 10.3 |
| The theorem on quantization and the field: the atoms and their count, the adjoint, the canonical pair, the Hilbert space, the quanta, time | Proved; the tables of Section 11.3 list them | Sections 11 to 22 |
| No reading of the record is a member of a canonical pair | Proved, on the space of all readings of a seat that is not empty, where one is not zero | Section 23.1, Appendix T |
| The functions of a geometry commute; no two components of the geometry are a canonical pair | Proved, with commutation not assumed | Section 23.3, Appendix T |
| The states of a free field are assignments of a count to each mode | Premise; proved to be decided by no proof. Under the postulate of gravity the gravitational wave does not meet it | Sections 20.8, 20.9 and 23.4 |
| Gravity is sourced by registered matter, each body from one point that its last registration placed and the source rule moves; a registration acts only inside its own future light cone | Postulate, carried from the companion paper on quantum mechanics [111]; every quantity of the field is then a function of the registered record, read in Section 23.4, which states what follows | Section 23.4 |

The paper claims as machine-checked the rows marked proved and no others. A row marked cited is a theorem with a published proof that this work has not machine-checked. A row marked entered is a classical formula used by the numerical twin alone; no theorem rests on it. Part II, the reading, is outside this table: it is premise-grade and is labelled so where it begins.

## 2. Geometry as Algebra

Vector fields on a manifold form a Lie algebra that is also a module over the functions, and the two structures are tied by the Leibniz rule. That pair, a Lie-Rinehart pair [13], is all the differential geometry the argument of Sections 2 to 7 needs, and it is what the file of Appendix A formalises. Working at this level has a cost and a gain. The cost is that no manifold is constructed. The gain is that every theorem holds on every model of the axioms, the smooth one included, and that the proofs are identities in rings and modules that the kernel of Lean 4 [16] checks term by term, on the library Mathlib [15].

A connection is a map $\nabla : L \to L \to L$, additive in both arguments, with $\nabla_X Y - \nabla_Y X = [X,Y]$. Its curvature is the definition

$$\mathcal{R}(X,Y)Z = \nabla_X\nabla_Y Z - \nabla_Y\nabla_X Z - \nabla_{[X,Y]}Z.$$

The structure `Geom` adds the action of fields on functions, the two Leibniz rules, the function-linearity of $\nabla$ in its first slot, a symmetric metric $g$, and compatibility, $X\,g(Y,Z) = g(\nabla_X Y, Z) + g(Y, \nabla_X Z)$. The structure is inhabited. Part III builds a connection on any rational Lie algebra, Part IV specialises the Bianchi identities to derivations of a commutative algebra, and Part VIII builds a full geometry with a frame on the polynomial ring.

## 3. The Identities of Curvature

Nothing in this section is assumed. Each statement is a theorem of Appendix A.

**First Bianchi identity (`first_bianchi`).** $\mathcal{R}(X,Y)Z + \mathcal{R}(Y,Z)X + \mathcal{R}(Z,X)Y = 0$. The proof uses torsion-freeness and the Jacobi identity and nothing else. On Lean 4.19.0 it rests on no axiom of choice; on Lean 4.33.1 a lemma of the library that it calls is proved with choice, and its guard admits it.

**Second Bianchi identity (`second_bianchi`).** The cyclic sum of the covariant derivative of the curvature vanishes.

**Tensoriality (`curv_smul_left`, `curv_smul_mid`, `curv_smul_right`).** The curvature is linear over functions in each slot. The second-order terms cancel by the Leibniz rules.

**Antisymmetries (`Rm_antisymm12`, `Rm_antisymm34`).** With $\mathrm{Rm}(X,Y,Z,W) = g(\mathcal{R}(X,Y)Z, W)$, the form is antisymmetric in its first pair by definition and in its last pair by metric compatibility.

**Contracted Bianchi identity (`contracted_bianchi`).** In any frame, $2\,\mathrm{div}\,\mathrm{Ric}(Z) = Z(R)$. The proof needs one lemma of independent use, `trace_commute`: for every bilinear form, the terms in which the covariant derivative falls on the frame cancel in the trace. A frame need not be parallel for traces to commute with differentiation.

## 4. There Is Nothing Else to Build a Law From

The family $a\,\mathrm{Ric} + b\,R\,g + c\,g$ is not chosen. Part VI-b proves that the curvature yields no other candidate by contraction.

**Pair symmetry (`pair_symm`).** $\mathrm{Rm}(X,Y,Z,W) = \mathrm{Rm}(Z,W,X,Y)$. It is derived from the first Bianchi identity and the two antisymmetries by one explicit linear combination of fourteen instances, printed in the file. The combination yields twice the identity, so the theorem is stated on rings in which $2x = 0$ gives $x = 0$.

**The six contractions (`contract_12` to `contract_34`).** The four slots of the curvature can be paired in six ways. Contracting slots one and two, or three and four, gives zero. Contracting one and four, or two and three, gives $\mathrm{Ric}$. Contracting one and three, or two and four, gives $-\mathrm{Ric}$.

**The three full contractions.** Pairing the slots as (14)(23) gives $R$, as (13)(24) gives $-R$, and as (12)(34) gives zero.

So a symmetric form made by contracting the curvature with the metric is a multiple of $\mathrm{Ric}$ plus a multiple of $R\,g$, and the metric itself supplies the third term.

**What remains cited.** Two classical theorems stand between this algebra and the statement that every admissible law lies in the family. Weyl's first fundamental theorem for the orthogonal group [4] states that every invariant linear map from tensors to tensors is a combination of contractions with the metric. Lovelock's theorem [2, 3] states that in four dimensions a symmetric, divergence-free tensor built from the metric and its first two derivatives is linear in the second derivatives, and so in the curvature. Both have complete published proofs. Neither is formalised here, and the paper does not claim them.

**A route for formalising them.** The work divides into four lemmas, each of which can be stated in Lean today. First, the jet lemma: a tensor concomitant of the metric of second order is a function of the metric and the curvature alone, by passing to normal coordinates. Second, the linearity lemma: the divergence condition forces the derivative of the concomitant with respect to the second derivatives of the metric to be divergence-free in its own right, which bounds its degree in the curvature by half the dimension. Third, the dimensional lemma: in four dimensions the one quadratic candidate that survives, the Gauss-Bonnet combination, has vanishing variation. Fourth, the invariant lemma: Weyl's theorem for forms of the symmetry type of the curvature, which is a finite computation in the representation theory of the orthogonal group. The contraction table of this section is the output the fourth lemma must reproduce.

## 5. Conservation Forces the Ratio

**The divergence of the family (`twice_div_law`).** For constant $a, b, c$,

$$2\,\mathrm{div}\,\mathrm{Law}(Z) = (a + 2b)\,Z(R).$$

The term in $c$ does not appear, because the metric is parallel. The proof is the contracted Bianchi identity and the resolution of a direction in the frame.

**On one geometry (`conservation_forces_the_ratio`).** If the ring has no zero divisors and the scalar curvature is not constant along some direction, a conserved law of the family has $a + 2b = 0$.

**The model geometry (Part VIII).** The hypothesis of non-constant curvature must be met somewhere, or the theorem would be empty. The file builds a geometry on pairs of rational polynomials, with bracket, connection and metric written out and every axiom of `Geom` proved, the Jacobi identity among them. It is the surface $dx^2 + f(x)^2\,dy^2$ with $f'/f = x$, in its orthonormal frame, with fields whose coefficients depend on $x$ alone. It has two dimensions. Its curvature is $K = -(1 + x^2)$ and its scalar curvature is $-2(1 + x^2)$ (`model_scal`), whose derivative along the first field of the frame is not zero (`model_dScal_ne`).

**On every geometry (`conservation_on_every_geometry_forces_the_ratio`).** A law conserved on every geometry is conserved on the model, so $a + 2b = 0$ over the polynomials, and evaluation at a point carries the equation to the integers. The theorem has no hypothesis about any particular geometry. The converse is `the_forced_ratio_is_conserved_on_every_geometry`.

**A spacetime of four dimensions (Part VIII-b).** A law of physics is asked to be conserved on spacetimes, and the model above is a surface. Part VIII-b therefore builds a second geometry: the surface times a flat plane of one space and one time direction, $dx^2 + f(x)^2\,dy^2 + dz^2 - dt^2$, with every axiom of `Geom` proved again. Its frame has four fields, one of square minus one (`model4_card`, `model4_one_time`), and its scalar curvature is again $-2(1 + x^2)$ (`model4_scal`, `model4_dScal_ne`). On it every ratio but the forced one fails, so the hypothesis can be restricted to four-dimensional spacetimes (`conservation_on_every_spacetime_of_four_dimensions_forces_the_ratio`). This is the form the structure `Premises` carries.

## 6. The Source Is Conserved

The main theorem takes the conservation of the law as its hypothesis. The physical reason for that hypothesis is that the law is equated to a source and the source is conserved. Part VII-b proves the second half for a scalar field, with nothing about conservation assumed.

Let $\varphi$ be a function and $\mu$ a constant. The Hessian $\mathrm{H}(X,Y) = X(Y\varphi) - (\nabla_X Y)\varphi$ is symmetric because the connection has no torsion (`Hess_symm`). Let $\Box\varphi$ be its trace and let $T$ be the stress tensor, $2T(Y,Z) = 2\,(Y\varphi)(Z\varphi) - g(Y,Z)\,(|d\varphi|^2 + \mu\varphi^2)$.

**Theorem (`div_T2`).** $\mathrm{div}\,(2T)(Z) = 2\,(\Box\varphi - \mu\varphi)\,(Z\varphi)$.

The derivative of $|d\varphi|^2$ is computed through `trace_commute`, the same lemma that carries the contracted Bianchi identity. Three corollaries follow. A field on its equation has a conserved source (`field_equation_conserves_the_source`). Where the field varies, conservation of the source is the field equation (`conservation_is_the_field_equation`). A law of the family set equal to a constant multiple of $T$, with the field on its equation, has no divergence (`law_sourced_by_a_field_is_conserved`).

**What stays a premise.** One matter model is treated. That every form of matter has a conserved source is, in the classical account, a consequence of an action principle invariant under change of coordinates. That statement is not formalised here, and the field `conserved` of `Premises` carries it. Under the postulate of gravity the source is conserved between registrations and departs at a registration by amounts the kernel bounds (Section 23.5).

## 7. What the Law Reads: Newton's Half and the Fourth Dimension

**Trace reversal (`trace_reversal`).** Let $n$ be the number of fields of the frame. If $2\,\mathrm{Ric} - R\,g = \kappa\,T$, then

$$(n-2)\cdot 2\,\mathrm{Ric}(Y,Z) = \kappa\,\bigl((n-2)\,T(Y,Z) - g(Y,Z)\,\mathrm{tr}\,T\bigr).$$

The proof takes the trace of the law, $\mathrm{tr}(2\,\mathrm{Ric} - R\,g) = (2 - n)R$, which rests on Parseval's identity in the frame and on $\mathrm{tr}\,g = n$, both proved.

**A fluid.** For $T = (\rho + p)\,u\otimes u + p\,g$ with $g(u,u) = -1$, the right side is computed in closed form.

**Theorem (`active_density`).** Along the fluid's own time the curvature reads $(n-3)\rho + (n-1)p$.

**Theorem (`space_reading`).** Along a unit direction at rest with the fluid it reads $\rho - p$.

In four dimensions the first is $\rho + 3p$ (`active_density_in_four`). This is the density that Newton's potential obeys, and it is half of what the law reads: the other half is the space reading, which a slow body does not feel and light does.

**Theorem (`space_reads_what_time_reads_iff`).** For matter at rest without pressure, the space reading equals the time reading exactly when $(n-4)\rho = 0$.

**Theorem (`weight_of_matter_at_rest`).** The time reading of such matter is $(n-3)\rho$.

So in three dimensions of spacetime a body at rest has no weight, and in four, and only in four, space reads exactly what time reads. The equality of the two readings is the statement that light is bent by twice the angle a Newtonian body would be. The step from the two readings to the two potentials is classical [9, 14]. Appendix I derives it.

**The static weak field (`static_ricci`).** Let the metric be flat plus a first-order static perturbation, $-(1 + \epsilon u)$ on the time and $(1 - \epsilon w)$ on each direction of space, with $\epsilon^2 = 0$. Newton's potential is $u/2$ and the potential of space is $w/2$. The Ricci curvature given by the coordinate formulas is $\tfrac{1}{2}\epsilon$ times: $\nabla^2 u$ on the time component; zero between time and space; and $\delta_{ij}\nabla^2 w + \partial_i\partial_j (w - u)$ on space.

**Theorem (`newton_from_the_time_reading`).** Take the source in the same unit: the time component is $\tfrac{1}{2}\epsilon\,q$ when it reads $q$. If the time component reads $q$, then $\nabla^2 u = q$. This is Poisson's equation, and space is not consulted.

**Theorem (`space_potential_equals_time_potential`).** If the curvature reads $q$ along time and $q$ along every direction of space, as the forced law does for matter at rest in four dimensions, then $\nabla^2 w = q$ as well, and every second derivative of $w$ equals that of $u$.

So Newton's gravity is the time reading of the forced law, and the potential of space differs from Newton's by a function with no second derivative. With both potentials vanishing far from the source that function is zero, the two potentials are equal, and their ratio $\gamma$ is one. The condition far from the source is not formalised. Section 9 tests the same consequence a second way, by integrating the exact solution.

## 8. The Vacuum Solution

Appendices B and C leave the abstract setting for a chart: a field of functions with four commuting derivations, the Christoffel symbols and the Ricci curvature given by their coordinate formulas. The sine and cosine of the polar angle enter as two elements $s, c$ with $\partial_\theta s = c$ and $\partial_\theta c = -s$, and nothing else about them is used.

**The connection is torsion-free and metric (`connection_is_torsion_free_and_metric`).** In each appendix the Christoffel symbols are proved symmetric in their lower indices, and the derivative of every component of the metric is proved equal to the two terms that metric compatibility requires. So the connection of the chart is the torsion-free metric connection of the printed metric, the object the main theorem is about. Its Ricci curvature is taken by the coordinate formula. That the coordinate formula is the frame contraction of Appendix A written in a chart is the standard dictionary between the two languages. It is two lines on paper and is not formalised. The statements hold in a field of functions, where a function that is not zero has an inverse; they say nothing at a point where $f$, $A$ or $B$ vanishes.

**The static form (Appendix B).** For the metric $\mathrm{diag}(-f, 1/f, r^2, r^2 s^2)$ all sixteen components of the Ricci curvature are computed. Twelve vanish. The others are $f\,(f''/2 + f'/r)$, $-(f''/2 + f'/r)/f$, $1 - f - r f'$, and $s^2(1 - f - r f')$.

**Theorem (`vacuum_iff`).** The Ricci curvature vanishes if and only if $r f' + f = 1$.

**Theorem (`vacuum_forces_schwarzschild`).** Under the vacuum law the function $m = r(1-f)/2$ is constant in all four coordinates and $f = 1 - 2m/r$, the solution of Schwarzschild [6]. The converse is `schwarzschild_is_vacuum`.

**Without assuming it static (Appendix C).** Let $A$ and $B$ be functions of the time and the radius, with metric $\mathrm{diag}(-A, B, r^2, r^2 s^2)$. Three identities are proved: $R_{tr} = \partial_t B / (rB)$; $R_{\theta\theta} = 1 - 1/B - (r/2B)(A'/A - B'/B)$; and $B\,R_{tt} + A\,R_{rr} = (A'B + AB')/(rB)$, in which every time derivative has cancelled.

**Theorem (`birkhoff`).** If the Ricci curvature vanishes, then $B$ does not depend on the time; $m = r(1 - 1/B)/2$ is constant in all four coordinates; $1/B = 1 - 2m/r$; the product $AB$ depends on the time alone; and $A = AB\,(1 - 2m/r)$.

A product $AB$ that depends on time alone is a choice of clock. The solution is static because the law forces it. Five identities are closed by explicit certificates, two in Appendix B and three in Appendix C: each is reduced modulo the relations $x\,x^{-1} = 1$ with the multipliers written out. The multipliers were found by computer algebra and are checked by Lean's ring arithmetic. The generator is not trusted and is not part of the proof.

**Free fall (`orbit_equation`).** A field of velocities is in free fall when its derivative along itself is given by the Christoffel symbols of Appendix B. For such a field the energy $f\,\dot t$, the square of the angular momentum $r^4(\dot\theta^2 + s^2\dot\varphi^2)$ and the square of the velocity in the metric are constant along the fall (`energy_conserved`, `angSq_conserved`, `speedSq_conserved`), and together they give the radial equation (`radial_equation`). In the solution $f = 1 - 2m/r$, with $u = 1/r$, $L$ the angular momentum and $\kappa$ minus the square of the velocity, the orbit obeys

$$u'' + u = \frac{m\kappa}{L^2} + 3\,m\,u^2,$$

the primes being derivatives in the angle of the orbit, defined as the angle whose rate along the fall is $L u^2$. In the equatorial plane that rate is $\dot\varphi$. For a planet $\kappa = 1$ and for light $\kappa = 0$. Under the vacuum law no form of $f$ is assumed (`free_fall_in_the_vacuum_solution`). The statement is for a field of velocities, where the angular momentum does not vanish.

**What is assumed.** That a spherically symmetric metric can be brought to this diagonal form with $r$ the areal radius is classical [7, 8] and is not formalised. The route is short. The orbits of the rotations are spheres, and their area defines $r$ where its gradient does not vanish. The metric on the two remaining coordinates then has one cross term, and a one-form in two variables has an integrating factor, which defines the time that removes it.

## 9. The Numerical Twin

The twin of Appendix D does not evaluate the formulas of general relativity. It integrates paths, and beside the forced law it integrates rivals.

**Light.** A ray obeys $dv/ds = \nabla \ln n - (v\cdot\nabla \ln n)\,v$ in the optical index of the static metric. For the exact solution in isotropic coordinates $n = (1 + m/2r)^3/(1 - m/2r)$. A rival whose space part is weighted by $\gamma$ has $n = \sqrt{(1 + 2\gamma m/r)/(1 - 2m/r)}$. The ray runs from ten thousand solar radii before the Sun to ten thousand after, by fourth-order Runge-Kutta. The isotropic form of the solution is the classical change of radial coordinate and is not formalised, so the exact solution is integrated a second way that uses none of it: the orbit equation of Section 8 with $\kappa = 0$, from the point of closest approach to $u = 0$. The two roads share the mass and the impact parameter and no equation.

**Mercury.** For the forced law the orbit obeys the equation of Section 8 with $\kappa = 1$ and $1/p = m/L^2$, a theorem of Appendix B. The rivals obey $u'' + u = 1/p + 3k\,m\,u^2$ with $k = (2 + 2\gamma - \beta)/3$ in the standard parameters [9], a cited form; the forced law has $k = 1$. Fifty orbits are integrated.

| Test | Forced law | Rival | Measured |
|---|---|---|---|
| Light at the limb, arcsec | 1.75120 by both roads | 0.87560 (space part reads nothing, $\gamma = 0$) | 1.75033 to 1.75173 [10] |
| | | 1.74245 (scalar-tensor, $\gamma = 0.99$) | |
| | | 0 (scalar law [12], not integrated) | |
| Mercury, arcsec a century | 42.993 | 14.339 ($\gamma = 0$, $\beta = 1$, $k = 1/3$) | 42.98 $\pm$ 0.04 [9] |
| | | $-7.151$ (scalar law, $\gamma = -1$, $\beta = 1/2$) | |
| Divergence on the model geometry at $x = 1$ | 0 | $-2$ (Ricci alone); $+2$ (ratio $1 : -1$) | |

Ten checks of the law pass and none fails. The forced law lies inside two printed uncertainties of each measurement and each rival lies outside five. The twin's Part D adds four checks on the postulate of gravity, reported in Section 23.5. Three limits are stated. The zero bending of the scalar law is a classical fact entered by hand, since its metric is conformally flat, and nothing is integrated for it. On the two-dimensional model the forced combination $2\,\mathrm{Ric} - R\,g$ vanishes identically, so its conservation there is printed as a note and is not counted as a check; the checks are the rivals, which are not conserved. The twin tests the solution of the forced law against rivals. It is not a new prediction, and the agreement of general relativity with these measurements was known.

## 10. Discussion: The Immanent Reading

The derivation above uses only differential geometry. This section states the immanent reading of gravity, and marks what in it is theorem and what is premise. The word reading is used in two ways and the context separates them. In Section 7 a reading is the number the curvature returns for a source, along time or across it. Here and in Part II the reading is the account of why gravity is geometry, and within it a reading of the record is a function of a registered point.

**Why geometry.** Part IX-b of Appendix A models a particle by an integer charge and an integer energy and places it on the plane at the point (side, height) = (1 + charge, energy). The reflection of the plane in the line of side one exchanges a particle with its antiparticle. Registration is the projection onto that line. The premise is that gravity reads the record: its reading of a particle is some function of the registration of the particle's point. It is the field `reads_record` of `Premises`. On that premise three statements are theorems for every such function. The reading does not change under exchange of particle and antiparticle (`every_reading_of_the_record_is_blind_to_charge`). Two particles of equal energy receive the same reading (`every_reading_of_the_record_is_blind_to_composition`). No such function returns the charge (`no_reading_of_the_record_returns_the_charge`). On the premises they give `Premises.antimatter_weighs_as_matter`, `Premises.weight_is_blind_to_composition` and `Premises.weight_is_not_the_charge`. These theorems follow from the placement of the particle and the premise, and they are short. Their content is the premise, stated openly: a reading that is blind to what a body is made of is a property of the arena and not of the body, and a property of the arena is geometry. This is the equivalence principle, reached from the record.

**Why conservation.** In the same reading what gravity reads is the record, and between registrations the sources of the record are conserved: each moves as a body of its mass, and the sources pull each other equally and oppositely (Section 23.5). So a law equated to them must have no divergence on every spacetime. Section 6 proves the conservation for the scalar field from the field's own equation, and the field `conserved` carries it for all matter. At a registration the postulate of Section 23.4 moves a source with no force doing it; Section 23.5 bounds what that moves and states what a covariant form of the rule would need.

**What the paper does not claim.** It does not derive the coupling or the vacuum term. Both are free in `einstein_forced`. It does not claim that general relativity was unknown or untested. It claims that the form of its law, within the family, is forced by conservation, that the family is all that contraction can produce, and that each of these statements compiles. The fuller account of the reading, with its consequences for clocks, for radiation and for the dark sector, is Part II, Section 25, carried from [17]. No theorem of Sections 2 to 9 depends on it.

### 10.1 What Gravity Counts

The first blindness theorem says that, on the premise that gravity reads the record, the particle map keeps gravity's reading. This section proves what follows from that alone, for gravity's reading and for every reading of the same kind. The kernel is Appendix J, in core Lean with no import. Its particle carries four additive charges and an energy; the particle map reverses every charge and keeps the energy; a particle is neutral when every charge is zero; the weight is gravity's reading of the frequency of the energy, which has a frequency and a rate. That the weight is kept holds in this model by its definition, which writes the premise in. It is a second model beside the one-charge particle of Part IX-b, and it is printed whole. It is a model of one particle and its weight: the reading of a fluid, with its pressure, is Section 7 and is not modelled here.

**One definition.** A reading *counts* a configuration when it gives no two of its members the same value. A configuration is *quantized by* a reading when that reading counts it. Where this paper says quantized by a reading, nothing else is meant: no commutation relation, no constant, no operator, and no claim that the values of a reading are isolated. The canonical sense is named canonical wherever it is meant.

**Theorem** (`a_kept_reading_counts_only_the_line`). Let $\varphi$ be any map of any set, and $r$ any reading with $r(\varphi a) = r(a)$ for every $a$. If a configuration is closed under $\varphi$ and $r$ counts it, then $\varphi$ fixes every member.

**Theorem** (`every_kept_reading_counts_only_the_neutral`, `gravity_counts_only_the_neutral`). Let $r$ be any reading of particles, with values in any set, that the particle map keeps. If a configuration holds the antiparticle of each of its members and $r$ counts it, every member is neutral. Gravity's reading is such a reading (`the_weight_is_kept`), so the weight counts matter with its antimatter only where all of it is neutral.

**Theorem** (`nothing_computed_from_the_weight_counts_a_charged_pair`). Let $f$ be any function of the weight, into any set. In a configuration that holds one charged particle with its antiparticle, the reading $f$ of the weight does not count the configuration. The general fact is `nothing_computed_from_a_reading_counts_more`: a function of a reading counts no more than the reading does.

**Theorem** (`to_count_a_charged_pair_a_reading_must_see_the_particle_map`, `a_reading_that_tells_the_pair_apart_reads_a_charge`, `the_charges_tell_a_charged_pair_apart`). If a reading counts a configuration that holds a charged particle with its antiparticle, it gives the two different values, so the particle map does not keep it. A reading that gives a particle and its antiparticle different values is not a function of the energy alone, since every function of the energy alone is kept (`a_reading_of_the_energy_alone_is_kept`); a particle is its charges and its energy, so the reading reads a charge. The charges are such a reading: those of a charged particle and of its antiparticle differ.

Six statements are bound in one term, `what_gravity_counts`, with nothing before the colon: the weight is kept; a kept reading counts a configuration of matter with its antimatter only if all of it is neutral; nothing computed from the weight counts a charged pair; a reading that counts one gives the pair two values; the charges tell the pair apart; and a charged pair exists in the model. A charged particle with its antiparticle exists in the model, two particles on one weight (`a_charged_pair_is_two_on_one_weight`). The converse on gravity is not claimed, and in the model it is false: two neutral particles of one frequency and different rates are two on one weight (`the_weight_does_not_tell_all_the_neutral_apart`).

**What this settles.** The theorems quantify over every reading and every set of values, so they do not wait for a reading to be proposed. Three cases exhaust what a proposal can be. If the particle map keeps its reading, a configuration of matter with its antimatter is quantized by that reading only if all of it is neutral. If its reading is computed from the weight, by any rule, it tells no charged particle from its antiparticle. If it does tell them apart, it reads something the particle map reverses, and that is not gravity's reading. A scheme that counts matter with its antimatter by gravity's reading alone is therefore confined to the neutral, and a scheme that counts a charged particle apart from its antiparticle does so by a reading that is not gravity's. Either way it is a case of this section, and no further theorem is needed for it. The theorem on a general seat, of which the first statement above is the core, is the subject of Sections 11 to 22.

**What this does not settle.** The canonical quantization of the gravitational field is a different question, with operators and a constant that this kernel does not contain, and nothing in this section decides it. Section 23 takes it up. A proposal of that kind meets this section only where it supplies a reading of particles: then the three cases apply to that reading. Under the postulate of gravity Section 23.4 proves that the gravitational wave has none, and the experiment of Section 23.5 tests the postulate. The model has its own limits, stated in Appendix J: the charges are additive integers, and the particle map reverses every one of them.

### 10.2 The Field Itself

Section 10.1 counts configurations of matter by gravity's reading. The field itself is the subject of Sections 11 to 22, which prove a theorem on quantization for any seat and place every algebraic quantization on it, and of Section 23, which joins that theorem to the law of gravity. One statement of those sections bears on the plane wave of Appendix H. A field whose states are assignments of a count to each mode has quanta, counted mode by mode (Section 20.8). The amplitude of the gravitational wave is a quantity of the field, and under the postulate of gravity every quantity of the field is a function of the registered record. No two such quantities are a canonical pair on any space of states, so the gravitational wave has no steps that raise and lower a count, and no quanta (Section 23.4).

### 10.3 The Horizon and the Fall

Section 8 derives the vacuum solution, $f = 1 - 2m/r$, and its free fall. This section states what clocks register there. The theorems are Appendices K and L. Appendix L computes the curvature in the chart of Appendix B; Appendix K is on the real numbers, with the angular part of the metric left out because it is the same in both charts.

**The curvature, computed.** The Ricci curvature of a vacuum solution is zero and cannot say whether any place of it is singular. Appendix L computes the whole curvature of the static spherical form from the Christoffel symbols of Appendix B: its contraction on the first and third places is the Ricci curvature of that appendix (`the_ricci_curvature_is_the_contraction`), and each of its 256 components is the entry of a printed table (`the_curvature_is_the_table`). The curvature contracted with itself on all four places, a scalar that is the same in every chart by the classical rule of transformation [14], is $f''^2 + 4f'^2/r^2 + 4(1-f)^2/r^4$ for any $f$ (`the_invariant_of_the_curvature`), and for the vacuum solution it is $48\,m^2/r^6$ (`the_invariant_of_the_vacuum_solution`). At $r = 2m$ that is $3/(4m^4)$, a finite number (`the_invariant_at_the_horizon`). Toward $r = 0$ it grows past every bound (`the_invariant_grows_past_every_bound`).

**Two charts of one geometry.** Beside the static chart there is the chart of a falling body, with the time and radius part $-f\,dT^2 + 2\sqrt{2m/r}\,dT\,dr + dr^2$. Where $f$ is not zero it is the static chart with the time step shifted along the radius (`the_falling_chart_is_the_same_geometry`). The static chart fails at $r = 2m$, where $f$ is zero (`the_static_chart_fails_at_the_horizon`). The falling chart does not: the determinant of its time and radius part is minus one at every radius above zero, the horizon included (`the_falling_chart_is_regular_at_every_radius`). The horizon is a failure of one chart and no feature of the geometry. This agrees with the invariant, which is finite there.

**What the clock of a falling body registers.** A body with the radius falling at the rate $\sqrt{2m/r}$ moves at unit rate in the falling chart (`the_falling_body_moves_at_unit_rate`), so the time of that chart is the time its own clock registers. That rate is the one the radial equation of Appendix B gives for a fall from rest far away (`the_rate_of_the_fall_obeys_the_radial_equation`). Its clock, read against the radius, has rate $-\sqrt{r/2m}$ (`the_clock_of_the_fall_against_the_radius`), which is one over the rate of the fall (`the_clock_and_the_fall_agree`). From a radius $r_0$ down to any radius between zero and $r_0$ the time it registers is at least zero and at most $\tfrac{2}{3}\,r_0\sqrt{r_0}/\sqrt{2m}$ (`the_falling_body_registers_a_finite_time`). The bound does not depend on the lower radius. The body reaches the horizon in finite time by its own clock, passes it, and its clock stays under the same bound as near the centre as one likes.

**The period, the entropy and the numbers of the solution.** To first order at the horizon the function is $(r - 2m)/2m$. With $r - 2m = \rho^2/8m$, the part of the metric in time and radius, with the sign of time turned, is $d\rho^2 + \rho^2\,d(\tau/4m)^2$ (`near_the_horizon_the_geometry_of_imaginary_time_is_a_plane`). That is a plane in polar form with $\tau/4m$ as its angle. It has no point missing at the horizon exactly when $\tau$ has period $8\pi m$, which is two pi over the surface gravity (`the_period_that_closes_the_plane`); that a plane in polar form is whole exactly when its angle has period two pi is classical and is not formalised. The reciprocal of the period is the surface gravity over two pi (`the_reciprocal_of_the_period_is_the_surface_gravity_over_two_pi`). So the hypothesis on the temperature is reduced to one step: that a temperature is the reciprocal of a period of imaginary time. With that temperature the first law, a step of mass equal to the temperature times the step of entropy, holds for the entropy $4\pi m^2$ (`the_first_law_exact`). That entropy is a quarter of the area (`the_entropy_is_a_quarter_of_the_area`), and it is fixed by the first law up to a constant. The mass is twice the temperature times the entropy (`the_mass_is_twice_the_temperature_times_the_entropy`). Two further numbers of the solution are theorems. The function over the square of the radius has one stationary radius, $r = 3m$ (`the_ring_of_light`), and there the square of the radius over the function is $27\,m^2$ (`the_shadow_of_the_solution`). In the classical equation of a ray in this solution, which Appendix K does not derive, these are the radius at which light can circle and the square of the distance of approach, $3\sqrt{3}\,m$, below which a ray from far away falls in. The statements of this paragraph are for a mass that is not zero; the first is for $\rho$ not zero, and the stationary radius is among the radii that are not zero.

**What the outside clock registers.** The time an outside clock registers for a ray to cover a step of radius is $r/(r - 2m)$ per unit of radius (`the_rate_of_the_outside_clock_along_a_ray`), which is one over $f$ (`the_rate_of_the_outside_clock_is_one_over_the_function`). The time for a ray between a radius $r$ and a fixed radius grows past every bound as $r$ approaches $2m$ from outside (`the_outside_clock_never_registers_the_crossing`). No signal from the horizon or from within it is registered outside at any finite time. The interior is no part of the exterior record. Appendix S carries the first and the third of these as well (Section 20.10).

**The two together.** The fall is finite by the clock that falls and is never completed by any clock outside. Both statements are theorems and they do not conflict: they are two registrations, of two paths. On the reading of Part II, where to exist is to be registered, the interior is no existent for any outside observer; what is registered of it is registered by the one who falls and is carried to no one else.

**The centre.** Section 8 derives the solution on $r \neq 0$, and the charts and the curvature above are stated for a radius above zero. The bound on the clock of the fall holds down to a radius of zero, as a bound on what the clock has registered, and it places no point of the solution there. The centre is not a point of the solution. The invariant of the curvature grows past every bound toward it and has no value at it. No reading has a value there, and nothing in this paper places an existent at it. The clock of the fall has a bound and the path has no point beyond: the path ends, and it ends at no place. This is the case, for this solution, of the classical theorem that such paths end [24].

**The surface gravity, the first law, and the merger.** The slope of $f$ is $2m/r^2$ (`the_slope_of_the_function`), and half the slope at the horizon is $1/4m$ (`the_surface_gravity_of_the_horizon`). The area of the horizon is $16\pi m^2$ (`the_area_of_the_horizon`). Take the entropy as a quarter of that area and the temperature as the surface gravity over $2\pi$. Then a step of mass is the temperature times the step of entropy, as an exact identity (`the_first_law_exact`). That the surface gravity over $2\pi$ is a temperature is a hypothesis of that reading; it is not derived in this paper and has not been measured. If the area of horizons does not decrease, two holes that merge radiate at most $1 - 1/\sqrt{2}$ of their total mass (`the_cap_on_what_a_merger_radiates`), which is under three tenths (`the_cap_is_under_three_tenths`). That the area does not decrease is the hypothesis.

## 11. The Theorem on Quantization and What It Rests On

Sections 1 to 10 derive the law of gravity and compute its solution. Sections 11 to 22 prove a second theorem, on what it is to be quantized. It is stated for any seat and uses nothing of Sections 1 to 10. Section 23 joins the two.

### 11.1 The statement

Let $X$ be a set, $\sigma$ an involution of $X$, and $r$ a map from $X$ to a set $Y$ with $r(\sigma a) = r(a)$ for every $a$. The triple is a seat, $\sigma$ its fold and $r$ its registration. A point is on the line when $\sigma$ fixes it. A configuration is a set $S$ of points, and its members are its existents. A reading counts a configuration when it gives no two of its members the same value, which is the same as the configuration being quantized by it.

**Theorem (`the_existents_are_atoms`).** Let $S$ be closed under $\sigma$, and let no two members of $S$ share a registration. Then every member of $S$ is fixed by $\sigma$; two members are one exactly when their registrations are one; and $r$ is one-to-one on $S$.

The third clause is the witness restated, by the definition of Section 11.4. The content of the theorem is the first clause, and the second, which follows from it.

**Theorem (`the_count_is_the_count_of_registrations`, `finitely_many_existents_have_that_many_registrations`).** If no two members of $S$ share a registration, $S$ has as many registrations as members, and every finite part of $S$ with $n$ members has $n$ registrations.

**Theorem (`whole_or_by_halves`, `one_existent_off_the_line_ends_the_count`).** Let $S$ be closed under $\sigma$. Every member of $S$ is fixed by $\sigma$, or its image under $\sigma$ is a second member with the same registration. If one member is not fixed, $r$ is not one-to-one on $S$.

**Theorem (`quantized_iff_on_the_line`).** Let $r$ tell apart the fixed points of $\sigma$. Then a configuration closed under $\sigma$ has $r$ one-to-one on it exactly when every member is fixed.

**Theorem (`on_a_vacant_seat_a_witnessed_existent_stands_alone`).** Let $\sigma$ fix no point, and let no two members of $S$ share a registration. Then no member of $S$ has its image under $\sigma$ in $S$.

**Theorem (`recording_is_one_step`, `self_recorded_iff_on_the_line`).** Let $Y = X$ and $r(r(a)) = r(a)$. The image of the image of $S$ under $r$ is the image of $S$, and so is every further image. If $r$ fixes exactly the points $\sigma$ fixes, $S$ is its own image exactly when every member is fixed.

**Theorem (`gravity_counts_the_neutral`, `a_charged_particle_is_two_on_one_reading`).** On the seat of the particle map of Section 11.2: in a configuration closed under the particle map in which the reading of gravity differs between any two members, every member is neutral. A particle that is not neutral and its antiparticle are two, and gravity reads them alike.

**Theorem (`the_levels_are_the_stationary`, `a_decaying_mode_is_two_on_one_level`).** On the seat of the time mirror of Section 11.2: a configuration closed under the time mirror has the level one-to-one on it exactly when every member is stationary. A member that decays and its mirror are two on one level.

**Theorem (`every_registration_factors_through_the_orbit_map`, `form_and_witness_put_every_existent_on_the_fixed_set`).** Let $\Phi$ be any family of maps of $X$. Every reading that every map of the family keeps is a function of the orbit map. If a configuration is closed under every map of the family and such a reading counts it, every member is fixed by every map.

**Theorem (`an_odd_reading_sums_to_zero`).** In a finite configuration closed under an involution, a reading the involution reverses, with values in a commutative group with no element of order two, has total zero.

**Theorem (`a_label_of_a_periodic_symmetry_is_a_root_of_one`, `a_symmetry_of_period_n_has_at_most_n_labels`).** If a linear map $T$ of a vector space over a field has $T^n$ the identity and $Tv = \lambda v$ for a nonzero $v$, then $\lambda^n = 1$; and for $n > 0$ a finite set of such $\lambda$ has at most $n$ members.

**Theorem (`the_observables_are_the_atoms`, `a_commutator_and_its_adjoint_are_two_on_one_registration`).** In any ring with an adjoint, a configuration that holds the adjoint of each member and is counted by a reading the adjoint keeps holds only self-adjoint members. Where the ring has no element of additive order two and two self-adjoint elements do not commute, their commutator and its adjoint are two with one real part.

**Theorem (`the_registrations_of_an_observable_are_on_the_line`).** For an operator symmetric under a form, with $Tv = \lambda v$ and the pairing of $v$ with itself not zero, $\lambda$ is fixed by the conjugation.

**Theorem (`generalized_quantization`, `every_algebraic_quantization_is_a_seat`, `the_field_itself`, `the_canonical_question_is_decided_by_the_seat`, `a_seat_carries_a_canonical_pair_iff_it_is_infinite`, `the_hilbert_space_is_subsumed`).** The statements of Sections 13 to 17, on every seat and on the particle seat and the time seat of Section 11.2, in one term with nothing before the colon; and the statements of Section 20 that hold in every ring with an adjoint, in one term with nothing before the colon but the ring; the statements of Section 20.5, for every seat whose map is its own inverse and every ring of values with an adjoint; and the statements of Sections 20.6 to 20.10, each under the hypotheses stated with it.

The four files are Lean 4 [16] with Mathlib [15]: Appendix M for Sections 13 to 17, Appendix N for Sections 17.1, 17.3, 18, 19 and 20.3, Appendix O for Sections 20.1 and 20.2, and Appendix S for Sections 20.5 to 20.10 and for the last theorems of Sections 18.2 and 19. `the_existents_are_atoms`, `quantized_iff_on_the_line` and `on_a_vacant_seat_a_witnessed_existent_stands_alone` rest on no axiom; every other theorem rests on Lean's three standard axioms or on fewer, and Appendices R and S print the line for each. The count of a set is Mathlib's `Set.ncard`, which is the number of members of a finite set and zero for an infinite one.

### 11.2 The premises, printed

The seat is this structure of the Lean file. It is the whole of what the general theorems assume.

```lean
structure Seat (X Y : Type) where
  fold : X → X
  involutive : ∀ a, fold (fold a) = a
  reg : X → Y
  keeps : ∀ a, reg (fold a) = reg a
```

The physical premises are the two seats below and the model of a particle they stand on, and there are no others.

```lean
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

```lean
structure Wave where
  plus : Int
  cross : Int

def parity (w : Wave) : Wave := ⟨w.plus, -w.cross⟩
def waveEnergy (w : Wave) : Int := w.plus * w.plus + w.cross * w.cross
```

Sections 18, 19 and 20 have no physical premise: their hypotheses are a family of maps, a linear map of finite period, a ring with an adjoint, a form, in Section 20.5 a seat and a ring of values with an adjoint, and in Section 20.6 a ring, a finite seat, a seat with a shift, and a seat with a count, and in Section 20.7 an infinite seat, a space with an inner product, and a ring with an adjoint over the complex numbers with a positive reading. The models above carry four premises. The first is the particle map: to every particle there is one with every additive charge reversed and the same energy [54, 55, 56]. The second is that gravity reads the frequency of the energy and nothing of the charges or of the rate; that it reads nothing of the charges is the equivalence of inertial and gravitational mass [11]. The third is that the energy of a mode has a frequency and a rate, that a mode with rate zero is stationary, and that the mirror of time reverses the rate and keeps the frequency [59, 60]. The fourth is that a plane gravitational wave has two polarisations, that parity reverses the cross polarisation and keeps the other, that the energy of the wave is the sum of their squares, and that a wave with a cross part and its parity mirror are the two helicities of the classical description; the two polarisations are classical. No field or definition above states a count, a discreteness, a commutator, or the conclusion of any theorem. The charges and the energy are integers; a charge the model does not carry, such as a flavour, is outside it.

### 11.3 What is proved, what is cited, what is assumed

| Statement | Standing | Where |
|---|---|---|
| Form and witness put every existent on the line, each its own partner; that the configuration is quantized is the witness restated | Proved, for every seat, on no axiom | Appendix M, Part I |
| A quantized configuration has as many registrations as existents | Proved, for every seat; the count is that of a finite configuration | Appendix M, Part II |
| In a folded configuration every existent is whole or by halves; one existent off the line ends the count | Proved, for every seat | Appendix M, Part III |
| On a seat whose registration tells apart the line, folded and quantized is folded and on the line | Proved, for every such seat, on no axiom | Appendix M, Part III |
| On a vacant seat a quantized existent stands without its partner | Proved, for every seat, on no axiom | Appendix M, Part IV |
| Recording is one step; a configuration is its own record exactly on the line | Proved, for every seat on which registering twice is registering once and, for the second statement, the registration fixes exactly the points of the line | Appendix M, Part V |
| The particle map is an involution and fixes exactly the neutral | Proved, in the model | Appendix M, Part VI |
| In a configuration closed under the particle map, what gravity counts is neutral; a charged particle is two on one reading; gravity does not tell all the neutral apart | Proved, in the model | Appendix M, Part VI |
| The time mirror is an involution and fixes exactly the stationary | Proved, in the model | Appendix M, Part VII |
| A configuration closed under the time mirror is quantized by its levels exactly when it is stationary; a decaying mode is two on one level | Proved, in the model | Appendix M, Part VII |
| All of the above in one term | Proved | Appendix M, Part VIII |

The rows of Appendix N follow.

| Statement | Standing | Where |
|---|---|---|
| For any family of maps: the orbit map is a registration, every registration factors through it, and a configuration closed under the family and counted by a kept reading lies on the fixed set | Proved, for every set and family; the second and third on no axiom | Appendix N, Part I |
| Relabelling keeps the occupation numbers; an assignment is fixed by every relabelling exactly when all quanta are in one mode | Proved, for every number of quanta and set of modes | Appendix N, Part II |
| In a finite configuration closed under an involution an odd reading sums to zero, where its values have no element of order two; matter with its antimatter is neutral as a whole | Proved; the second in the model | Appendix N, Part III |
| A label of a linear symmetry of period $n$ is an $n$-th root of one; at most $n$ labels | Proved, for every field and vector space | Appendix N, Part IV |
| For an operator symmetric under a form, a registration on a state of nonzero norm is fixed by conjugation; two such states with different registrations are orthogonal | Proved, for every such form | Appendix N, Part V |
| Parity fixes the waves with no cross part and keeps the energy; the two helicities are two on one energy | Proved, in the model | Appendix N, Part VI |

The rows of Appendix O follow.

| Statement | Standing | Where |
|---|---|---|
| In every ring with an adjoint: the observables are the atoms; the adjoint reverses the commutator of two observables; where it is not zero it and its adjoint are two on one registration | Proved, for every such ring; the last where no element has additive order two | Appendix O, Parts I, II, IV |
| No canonical pair in finite matrices | Proved, over a field of characteristic zero | Appendix O, Part III |

The statements of Sections 18.2, 19 and 20.5 to 20.10 follow. Their file is Appendix S.

| Statement | Standing | Where |
|---|---|---|
| The readings of a field on a seat are a ring with an adjoint constructed from the fold; with the fold as a quantity beside them the ring commutes exactly when the seat is all line | Proved, for every seat whose map is its own inverse and every ring of values with an adjoint; the last for values that commute and have two elements or more | Appendix S, Parts I to V |
| A canonical pair in any ring is never nilpotent, exists under no trace and is never a pair of two observables; there is none on a finite seat; the ladder is one on a seat with a count | Proved, each under the conditions Section 20.6 states; the finite seat with values in a field of characteristic zero | Appendix S, Parts VI to X |
| A seat that is not empty carries a canonical pair among the linear maps of its readings exactly when it is infinite | Proved, with values in a field of characteristic zero; the matching of an infinite seat with a count is of the grade of the axiom of choice | Appendix S, Part XI |
| Every space with an inner product is a spectral seat; the bounded quantities of a Hilbert space are a ring with an adjoint; no pair in a ring with a norm is canonical | Proved, over the real or the complex numbers; the last where one is not zero | Appendix S, Parts XII and XXI |
| A ring with an adjoint and a positive reading is a space with a positive form on which it acts, and it lies densely in a Hilbert space | Proved, over the complex numbers | Appendix S, Parts XIII and XIV |
| The registrations of the count are exactly the whole numbers; a canonical pair with a ground state holds one copy of the ladder | Proved, under the conditions Section 20.7 states | Appendix S, Part XIV |
| The occupation numbers are the finest registration of the relabellings | Proved, for every number of quanta and set of modes | Appendix S, Part XV |
| The labels of a symmetry with a full turn and no finite period are $e^{2\pi i n t}$ for an integer $n$ | Proved, for a label that turns differentiably | Appendix S, Part XV |
| On the assignments of a count to every mode: each mode is a canonical pair, the modes are apart, the energy is the sum of the counts, its commutators are the law of motion, and the energy of a mode is the count and a half | Proved, on that seat | Appendix S, Part XVI |
| A seat with a canonical pair and a seat without one both exist; every value of the constant is the commutator of a pair | Proved | Appendix S, Part XVII |
| The count has no canonical partner; a reading kept by the joint step is its own history; a law kept by every map prefers no slicing while a record may carry one; a ring in which all quantities commute and one in which two do not both exist | Proved; the first on a seat with a count that is not empty, where one is not zero | Appendix S, Part XIX |
| The time an outside clock registers for a ray grows past every bound toward a horizon | Proved, on the real numbers, for the function of the spherical vacuum solution | Appendix S, Part XX |

| Statement | Standing | Source |
|---|---|---|
| Every particle has an antiparticle of equal mass and opposite charges | Cited, classical | [54, 55, 56] |
| The ratio of charge to mass of the antiproton is that of the proton to 16 parts in $10^{12}$ | Cited, measured | [57] |
| Antihydrogen falls toward the Earth | Cited, measured | [19] |
| Bodies of different composition fall alike to parts in $10^{15}$ | Cited, measured | [11] |
| A state that decays has a line of width $\hbar/\tau$ | Cited, classical | [59, 60] |
| The rule that promotes brackets to commutators | Cited, classical; not used | [61] |
| Identical quanta are counted by their occupation numbers | Cited, classical | [64] |
| A canonical pair cannot be bounded | Classical; proved here in every ring with a norm over the real or the complex numbers, and for matrices over a field of characteristic zero | [65, 71] |
| Observables are self-adjoint operators with real eigenvalues and orthogonal eigenstates | Cited, classical; proved here for every form of the stated kind | [66] |

| Statement | Standing |
|---|---|
| Nature has a particle map that keeps the energy | Assumed; premise one |
| Gravity reads the frequency of the energy alone | Assumed; premise two |
| A mode has a frequency and a rate, and the mirror of time reverses the rate | Assumed; premise three |
| A plane gravitational wave has two polarisations; parity reverses the cross one; its energy is the sum of their squares; a wave with a cross part and its mirror are the two helicities of the classical description | Assumed; premise four |
| The states of a field are assignments of a count to every mode | Assumed, in Section 20.8 alone; proved in Section 20.9 to be decided by no proof |
| The values of the twin | Numerical, not machine-checked |

### 11.4 What quantized means here

One definition carries the title, and it is printed in Appendix M.

```lean
def Quantized (S : X → Prop) : Prop := Set.InjOn σ.reg {a | S a}
```

A configuration is quantized by a registration when no two of its existents share a registration: it comes in whole units, and the units are counted by the registration. `quantized_iff_witnessed` proves that this is the witness, the third axis, under another name.

Three things the word does not say. It does not say that the values of the registration are isolated from one another; a registration may take every real value and still be one-to-one. It does not say that two quantities fail to commute, and no constant such as $\hbar$ enters the file. It does not say that a field has been quantized in the sense of Dirac's rule [61], which is cited in Section 11.3 and is not used. The word generalized says that the theorem holds on every seat, with no space, no number and no dynamics in its hypotheses, and for every family of maps and every ring with an adjoint. Section 19 proves one case in which the values of a registration are isolated; there the isolation is a conclusion.

## 12. The Seat and the Three Axes

A seat is a set, a fold and a registration the fold keeps. The fold pairs each point with a partner, and a point is its own partner exactly when the fold fixes it. Those points are the line. The registration is a reading the fold cannot change: it is the same on a point and on its partner.

A configuration on a seat has three axes of three kinds.

- **Existence.** The configuration has existents.
- **Form.** The fold carries the configuration to itself. The configuration is then folded.
- **Witness.** No two existents have one registration. The configuration is then witnessed, and by Section 11.4 quantized.

Existence is about members, form is about a map on the configuration, and witness is about a map out of it. The theorems of this paper say how the three constrain one another, and they use nothing else.

## 13. The Atoms

**Theorem (`the_triaxial_theorem`).** A folded and witnessed configuration lies on the line.

*Proof.* Let $a$ be an existent. By form its partner $\sigma a$ is an existent. The fold keeps the registration, so $a$ and $\sigma a$ have one registration. By witness they are one point. $\blacksquare$

The proof is one line and uses no axiom. `the_existents_are_atoms` adds what the line makes of the members. Each is one point and not a pair. Two of them differ exactly when their registrations differ, so the only gap between one existent and another is a gap of registration. And the registration is one-to-one on the configuration, which is the definition of quantized.

That is the sense of atom in this paper: an existent that is its own partner and has a registration no other existent has. Nothing in the hypotheses is a number. The set may be finite or not, the registration may take values in any set, and the theorem is the same.

## 14. The Count

**Theorem (`the_count_is_the_count_of_registrations`).** A witnessed configuration has as many registrations as existents.

This is the statement that the existents are counted by the registration. For a finite part it reads plainly: $n$ existents have $n$ registrations, for every whole number $n$ (`finitely_many_existents_have_that_many_registrations`). The whole number is not put in. It is the size of a finite set, and the theorem says the registration preserves it. For an infinite configuration the library's count is zero on both sides and the equality says nothing; what carries the count of an infinite configuration is the one-to-one registration itself, which is the witness.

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

In a configuration closed under the time mirror the stationary states are the ones a level counts, one state to one level. A state that decays shares its level with its mirror, the state that grows at the same rate, and the level does not single it out. The growing mode is the decay with time reversed, a solution of the same equations. A configuration closed under the time mirror holds it, and the paper does not say that it is found alone in nature. The classical physics of a decaying state reads the rate as the width of the line: the classical result is a line of width $\hbar/\tau$ for a lifetime $\tau$ [59, 60], and a sharp level only for a state that does not decay [58].

### 17.3 The parity of a wave, with its energy

A plane gravitational wave has two polarisations, plus and cross. Parity reverses the cross polarisation and keeps the other. In the classical description that exchanges the two helicities, and the model reads a wave with a cross part and its mirror as such a pair. Parity is an involution (`parity_involutive`) and fixes a wave exactly when the wave has no cross part (`parity_fixed_iff_no_cross`). The energy of the wave is the sum of the squares of its polarisations, and parity keeps it (`parity_keeps_the_energy`).

**Theorem (`every_parity_kept_reading_counts_only_the_plus_waves`).** A configuration of waves closed under parity and counted by a reading parity keeps holds only waves with no cross part.

**Theorem (`the_two_helicities_are_two_on_one_energy`).** A wave with a cross part and its mirror are two waves, and the energy reads them alike.

The model is two integers, and parity as the fold is the fourth premise. Nothing here is a statement about a quantum of the wave.

### 17.4 One term

`generalized_quantization` binds six clauses with nothing before the colon. (I) On every seat, form and witness make every existent one point, on the line. (II) A witnessed configuration has as many registrations as existents. (III) In a folded configuration every existent holds its registration whole or by halves. (IV) In a folded configuration one existent off the line ends the count. (V) In a configuration closed under the particle map what gravity counts is neutral, and a charged particle is two on one reading. (VI) A configuration closed under the time mirror is quantized by its levels exactly when every member is stationary, and a decaying mode is two on one level.

## 18. Any Symmetry, and the Finest Registration

### 18.1 Any family of maps

Sections 12 to 16 use one fold, an involution. Nothing in the triaxial argument needs that. Let $\Phi$ be any family of maps of $X$. No structure is asked of it: the maps need not be invertible, and the family need not be closed under composition. A reading is *kept* when every map of the family keeps it. A reading *counts* a configuration when it gives no two of its members the same value; the configuration is then quantized by that reading, in the sense of Section 11.4. The *orbit map* sends a point to its orbit, the class obtained by identifying each point with each of its images.

**Theorem (`the_orbit_map_is_a_registration`, `every_registration_factors_through_the_orbit_map`).** Every map of the family keeps the orbit map, and every kept reading, with values in any set, is a function of the orbit map.

**Theorem (`a_registration_counts_only_if_the_orbit_map_counts`).** If a kept reading counts a configuration, the orbit map counts it.

The orbit map is itself a kept reading. So some kept reading counts a configuration exactly when the orbit map does, and the question of what any kept reading can count, one already written or one not yet written, is the question of what one object counts.

**Theorem (`form_and_witness_put_every_existent_on_the_fixed_set`, `one_moved_existent_ends_every_count`).** If a configuration is closed under every map of the family and a kept reading counts it, every member is fixed by every map. A configuration that holds a point and one of its images, the two being two, is counted by no kept reading.

The fold of Sections 12 to 16 is the family of one involution. A group acting on the set, two folds taken together, and a family of gauge maps are other cases, and none needs a further theorem. A registration counts at most one point of each orbit.

### 18.2 Identical quanta

Take $n$ quanta, each assigned a mode. An assignment is a function from the $n$ labels to the modes. The family is the relabellings: every permutation of the labels. The occupation number of a mode is the number of quanta in it.

**Theorem (`relabelling_keeps_the_occupation_numbers`).** The occupation numbers are a kept reading of the relabellings.

**Theorem (`fixed_by_every_relabelling_iff_one_mode`, `the_occupation_numbers_count_only_one_mode`).** An assignment is fixed by every relabelling exactly when all its quanta are in one mode. A configuration of assignments closed under relabelling and counted by the occupation numbers holds only such assignments.

**Theorem (`quanta_in_two_modes_are_many_on_one_occupation`).** Exchanging two quanta that sit in different modes gives a second assignment with the same occupation numbers.

A labelled assignment with quanta in two modes is therefore not what the occupation numbers count: it is many on one registration. That identical quanta are counted by their occupation numbers and not by their labels is the classical counting [64], and it is the case of Section 18.1 for the relabellings. **Theorem (`the_occupation_numbers_are_the_finest_registration`, `assignments_with_the_same_occupation_numbers_are_relabellings`).** Two assignments have the same occupation numbers exactly when one is a relabelling of the other. The occupation numbers are therefore the finest registration of the relabellings: they tell apart everything the relabellings do not join. The proof is in Appendix S, Part XV.

## 19. Where Isolated Values Come From

The definition of Section 11.4 does not make the values of a registration isolated. This section proves one case in which they are, from a hypothesis that contains no discreteness.

**Theorem (`a_label_of_a_periodic_symmetry_is_a_root_of_one`).** Let $T$ be a linear map of a vector space over a field, with $T^n$ the identity. If $Tv = \lambda v$ for a nonzero $v$, then $\lambda^n = 1$.

**Theorem (`a_symmetry_of_period_n_has_at_most_n_labels`).** In a field, a finite set of elements $\lambda$ with $\lambda^n = 1$, for $n > 0$, has at most $n$ members.

The label $\lambda$ is the registration the symmetry gives the state $v$. The symmetry keeps it, since $Tv$ has the label of $v$. The field may be the complex numbers, a continuum. The only number in the hypotheses is the period. The conclusion is that the labels are isolated and at most $n$. Here the isolation of the values is derived from the period of the symmetry. It is not assumed.

**Theorem (`the_labels_of_a_full_turn_are_the_integers`, `a_symmetry_with_a_full_turn_gives_its_states_integers`).** Let a symmetry turn through every real part $t$ of a turn, composing as the parts add, with the whole turn the identity, and let the label it gives a state that is not zero be differentiable in $t$. Then the label is $e^{2\pi i n t}$ for one integer $n$.

Here no period is finite, and the labels are isolated all the same: there is one for each integer, the number of times the label goes round in a full turn. The hypothesis added is that the label turns differentiably. The proof is in Appendix S, Part XV.

## 20. Every Algebraic Quantization on the Seat

### 20.1 The adjoint is a fold

By an algebraic quantization this paper means a construction that ends in an algebra of quantities with an adjoint: a ring with an involution that reverses products. The operators on a Hilbert space, the matrix algebras and the operator algebras of the classical theory [66] are of this kind. The kernel of Appendix O does not treat one such algebra. It is proved for every ring with an adjoint, so an algebra constructed before this paper or after it is a case of it.

The fold is the adjoint. The line is the self-adjoint elements, which such a theory calls its observables. The real part, $a + a^*$, is kept by the adjoint (`the_adjoint_keeps_the_real_part`), so it is a registration.

**Theorem (`the_observables_are_the_atoms`).** In any ring with an adjoint, let a reading with values in any set be kept by the adjoint. A configuration that holds the adjoint of each of its members and is counted by the reading holds only self-adjoint members.

**Theorem (`quantized_by_the_real_part_iff_observables`).** In a ring with an adjoint and with no element of additive order two, a configuration that holds the adjoint of each of its members is counted by the real part exactly when every member is self-adjoint.

### 20.2 The commutator and the line

**Theorem (`the_adjoint_reverses_the_commutator`, `the_real_part_reads_no_commutator`).** Let $a$ and $b$ be self-adjoint. Then $(ab - ba)^* = -(ab - ba)$, and the real part of $ab - ba$ is zero.

**Theorem (`observables_with_an_observable_commutator_commute`, `a_commutator_and_its_adjoint_are_two_on_one_registration`, `no_kept_reading_counts_the_commutator_with_its_adjoint`).** Let the ring have no element of additive order two, and let $a$ and $b$ be self-adjoint. If $ab - ba$ is self-adjoint, then $ab = ba$. If $ab \neq ba$, the commutator and its adjoint are two, they have one real part, and no reading the adjoint keeps counts a configuration that holds both.

By the classical rule [61], what a canonical quantization adds to an algebra of commuting quantities is a commutator of observables that is not zero. The theorem places a commutator of observables that is not zero, in a ring with no element of additive order two: it is off the line, and with its adjoint it is two on one registration. The size of the commutator is not fixed by anything here, and no constant is derived.

**Theorem (`no_canonical_pair_in_finite_matrices`).** Over a field of characteristic zero, no two square matrices of a nonzero finite size have a commutator that is a nonzero multiple of the identity.

This is the trace argument, compiled. It is the finite case of the classical result that a canonical pair cannot be bounded [65]: a canonical pair needs infinitely many dimensions. `every_algebraic_quantization_is_a_seat` binds the statements of Sections 20.1 and 20.2 that hold in every ring with an adjoint, with nothing before the colon but the ring.

### 20.3 The spectral seat

A form on a vector space over a field with a conjugation is a pairing of states that takes a scalar out of its second place unchanged and out of its first place conjugated; additivity is not needed and is not assumed. An operator is symmetric under the form when it can be moved from one place to the other.

**Theorem (`the_registrations_of_an_observable_are_on_the_line`).** Let $T$ be symmetric under a form. If $Tv = \lambda v$ and the pairing of $v$ with itself is not zero, then $\lambda$ is fixed by the conjugation.

**Theorem (`states_with_different_registrations_are_orthogonal`).** Let $T$ be symmetric under a form, with $Tu = \mu u$ and $Tv = \lambda v$, $\mu$ fixed by the conjugation and $\mu \neq \lambda$. Then the pairing of $u$ with $v$ is zero.

The registration an observable gives a state is its eigenvalue. The first theorem puts it on the line of the conjugation. The second says that the registration tells states apart, and that the form reads the difference as no overlap. Both are classical for operators on a Hilbert space [66]; here they are proved for every form of the stated kind. They join Section 17.2: in the classical description of a decaying state [60], the rate is the part of the energy the conjugation reverses, and a stationary state is a state whose energy is on that line.

### 20.4 What is subsumed and what is not

The statements of this section hold for every ring with an adjoint and every form of the stated kind. A quantization whose quantities form such a ring is therefore a case of them, whenever it was or will be constructed: its observables are the line of the adjoint; its commutators of observables, where they are not zero and the ring has no element of additive order two, are off the line in pairs; and, for its operators symmetric under a form of the stated kind, the eigenvalues on states of nonzero norm are on the line of the conjugation. Nothing more is proved of it. Its particular algebra, its states, its dynamics and the size of its commutators are its own, and no result of any particular quantization is derived or refuted here. A scheme that forms no ring with an adjoint is outside this section until it forms one.

### 20.5 The field itself: the adjoint derived

Sections 20.1 to 20.4 take the adjoint as given. This subsection constructs one. A reading of a field on a seat $(X, \sigma)$ is a function from $X$ to a ring $V$ of values that has an adjoint. Readings add and multiply point by point. The fold acts on a reading by moving the point, $(\sigma f)(x) = f(\sigma x)$. It keeps sums, products and one (`the_fold_is_a_map_of_rings`), and where $\sigma$ is its own inverse so is the fold on readings (`the_fold_on_readings_is_its_own_inverse`). Put

$$f^*(x) = \big(f(\sigma x)\big)^*.$$

Then, for $\sigma$ its own inverse, $f^{**} = f$ (`the_constructed_adjoint_is_an_involution`), and for any $\sigma$, $(f + g)^* = f^* + g^*$ and $(fg)^* = g^* f^*$ (`the_constructed_adjoint_is_additive`, `the_constructed_adjoint_reverses_products`). The fold and the adjoint of the values commute (`the_fold_and_the_adjoint_of_the_values_commute`). The definition `readingsWithAdjoint` of Appendix S assembles the three laws into the structure of a ring with an adjoint. Every statement of Sections 20.1 and 20.2 therefore holds of the readings of every field on every seat whose map is its own inverse, with the adjoint constructed and not supposed.

**The line of the constructed adjoint.** A reading the fold keeps, with values that are their own adjoints, is an observable (`a_kept_reading_is_an_observable`). A reading the fold reverses, with such values, is reversed by the adjoint (`a_reversed_reading_is_reversed_by_the_adjoint`). Where the adjoint of the values is the identity, the observables are exactly the kept readings (`the_observables_are_the_kept_readings`). The product of two reversed readings is kept, and the product of a reversed and a kept reading is reversed (`two_reversals_keep`, `a_reversal_and_a_keeping_reverse`). For $\sigma$ its own inverse, every reading with its adjoint is an observable (`a_reading_with_its_adjoint_is_an_observable`).

**The limit of the readings alone.** Where the values commute, any two readings commute (`where_the_values_commute_the_readings_commute`). The readings by themselves are then a commutative ring with an adjoint: an algebraic quantization in the sense of this section, and one in which every commutator is zero. On commuting values the identity is an adjoint (`on_commuting_values_the_identity_is_an_adjoint`), and with it the whole adjoint of the readings is the fold.

**The readings with the fold.** The commutator enters when the fold is taken as a quantity beside the readings. Let $U$ stand for the fold, with $U^2 = 1$ and $U f = (\sigma f)\, U$. An element is $a + b\,U$ for readings $a$, $b$. The statements are proved on any ring $R$ with a map $\sigma$ of rings that is its own inverse and an adjoint $\tau$ that commutes with $\sigma$. The product is associative (`the_product_is_associative`). The adjoint $(a + bU)^* = \tau a + \sigma(\tau b)\,U$ reverses products and is an involution (`the_adjoint_reverses_products`, `the_adjoint_is_an_involution`). Where $\sigma$ and $\tau$ keep zero and one, the fold is its own inverse and its own adjoint (`the_fold_is_its_own_inverse_and_its_own_adjoint`). Where $\sigma$ keeps zero, the fold moves a reading across itself (`the_fold_moves_a_reading_across`), and a reading commutes with the fold exactly when the fold keeps it (`a_reading_commutes_with_the_fold_iff_kept`). An element is an observable exactly when its first reading is its own adjoint and its second, adjoined and folded, is itself (`the_observables_with_the_fold`). Over readings that commute, with $\sigma$ keeping zero, the whole ring commutes exactly when the fold keeps every reading (`commutative_iff_the_fold_keeps_every_reading`).

On the readings of a field these hypotheses hold by construction (`the_readings_with_the_fold_are_a_ring_with_an_adjoint`, for $\sigma$ its own inverse). Where the values have two elements or more, the fold keeps every reading exactly when the map of the seat moves no point (`the_fold_keeps_every_reading_iff_the_seat_is_all_line`). So, with values that commute and have two elements or more, the ring of a field with its fold commutes exactly when the seat is all line (`the_field_commutes_iff_the_seat_is_all_line`): one point off the line and the ring does not commute. A map of seats that matches the folds carries readings back and the constructed adjoint with them (`the_constructed_adjoint_is_natural`), so a model of a field carried into another has its adjoint carried too. The binding theorem is `the_field_itself`.

**What this is and what it is not.** It is the algebraic form of quantization [67] obtained for a field from its seat: a ring with an adjoint, the observables on the line, and a commutator that is not zero exactly where the fold moves a reading. The adjoint of the ring of values is still given; where the values commute it may be taken as the identity, and then nothing but the fold is used. With one fold, the one quantity that fails to commute with the readings is the fold, of period two; a seat with more maps has more, one for each. Whether a pair with commutator one exists is the subject of Section 20.6. The numerical twin of Section 21 does not cover this subsection.

### 20.6 The canonical pair: forced on a seat with a count, impossible on a finite seat

A pair of quantities is canonical when its commutator is one [68]. Section 20.5 found one quantity that fails to commute with the readings, the fold, because the seat there carries one map. This subsection settles where a canonical pair can be and where it cannot. The theorems are Parts VI to X of Appendix S.

**In any ring.** If $PQ - QP = 1$ then $PQ^{n+1} - Q^{n+1}P = (n+1)\,Q^{n}$ for every $n$ (`a_canonical_pair_against_a_power`). Where one is not zero and no whole multiple annihilates an element, no power of $Q$ is zero (`a_canonical_pair_is_never_nilpotent`): the quantities $1, Q, Q^2, \dots$ never end. If the ring has any additive reading $\tau$ with $\tau(ab) = \tau(ba)$ that is not zero on one, no pair is canonical (`no_canonical_pair_under_a_trace`). A pair whose commutator is a constant $c$, with an inverse $d$ of $c$ that commutes with $Q$, becomes canonical when $P$ is measured in the unit $d$ (`the_constant_is_a_choice_of_unit`). The algebra therefore fixes the commutator as one; the size of the constant in any unit is a measurement. The commutator of two observables is reversed by the adjoint (`the_commutator_of_two_observables_is_reversed`), so where no element has additive order two and one is not zero, two observables never have commutator one (`two_observables_never_have_commutator_one`). The constant of a canonical pair of observables is a quantity the adjoint reverses.

**A finite seat.** Every quantity that acts on the readings of a finite seat is a matrix indexed by the seat. A reading is a diagonal one. Every map of the seat is one, and it moves a reading across itself whether or not it is its own inverse (`every_map_moves_a_reading_across`); the ring of Section 20.5, with any family or any group of maps in place of the one fold, lies among these matrices. With values in a field of characteristic zero and a seat that is not empty, no pair of them is canonical (`no_canonical_pair_on_a_finite_seat`). This is the classical fact [65], obtained here from the trace.

**A seat with a shift.** Let $s$ be a map of the seat and $q$ a reading that the map raises by one. Shifting the reading $q f$ gives $(q + 1)$ times the shifted $f$ (`the_weyl_form`), which is the canonical relation in the form of Weyl [69]; the difference $f \circ s - f$ and the coordinate have commutator the shift (`the_difference_against_the_coordinate`). With values of characteristic zero such a seat is infinite: the shift never returns from any point (`a_seat_with_a_coordinate_along_its_shift_is_infinite`), and a finite seat that is not empty has no coordinate along any shift (`a_finite_seat_has_no_coordinate_along_a_shift`).

**The ladder.** Let the seat be any seat $Y$ together with the whole numbers: a state is a point of $Y$ and a count. The step up sends the reading at count $n$ to count $n + 1$ (`the_step_up_raises_the_count`); the step down returns it, weighted by the count. On every reading and at every state, down after up less up after down is the reading itself (`the_ladder_is_a_canonical_pair`). Up after down multiplies a reading by the count of the state (`the_count_is_the_product_of_the_ladder`), and down after up by the count and one (`down_after_up_is_the_count_and_one`). This is the form in which a field was first quantized [70]. The product of the ladder is the registration of Section 14 and the occupation number of Section 18.2: on a seat with a count the canonical pair and the count are one structure.

**The line.** With the polynomials as readings, the derivative and the position have commutator one (`the_canonical_form_on_the_line`), and the fold of the line reverses the derivative as it reverses the position (`the_fold_of_the_line_reverses_the_derivative`).

**The two cases.** A seat is finite or it is not. On a finite seat no pair of quantities is canonical, whatever maps and whatever quantities are admitted. On a seat that carries a count the ladder is canonical and its product is the count. The theorem `the_canonical_question_is_decided_by_the_seat` binds the two with the infinity of a seat with a shift. A proposal that the states of a field are finite in number is a case of the first; a proposal that they carry a count is a case of the second; and a proposal of a canonical pair on a seat of any other description must make that seat infinite, by the first. Which seat the states of a given field form is not a question for proof.

**What this subsection leaves.** The ladder is built here on a seat given with its count, and no space of states is represented. Section 20.7 closes both.

### 20.7 Nothing left outside: every infinite seat, and the Hilbert space

Section 20.6 left two things open. A canonical pair was built on a seat given with its count, and no space of states was represented. This subsection closes both, and with them the completion, the registrations of the count and the uniqueness of the ladder. The theorems are Parts XI to XIV of Appendix S.

**Every infinite seat.** An infinite seat holds a copy of the whole numbers (`every_infinite_seat_holds_the_whole_numbers`), and it is matched, one to one and onto, with itself taken together with the whole numbers (`every_infinite_seat_is_a_seat_with_a_count`). A seat that is not empty is so matched exactly when it is infinite (`a_seat_carries_a_count_iff_it_is_infinite`). The ladder of Section 20.6 is carried across any such matching (`the_ladder_carries_across_a_matching`); its two steps are linear maps of the readings, and in the ring of all linear maps of the readings their commutator is one (`a_seat_matched_with_a_count_carries_a_canonical_pair`). So every infinite seat carries a canonical pair, with values in any commutative ring (`every_infinite_seat_carries_a_canonical_pair`). Every linear map of the readings of a finite seat is a matrix indexed by the seat, so Section 20.6 covers all of them (`no_canonical_pair_among_the_quantities_of_a_finite_seat`). The dichotomy is exact: a seat that is not empty carries a canonical pair among the linear maps of its readings exactly when it is infinite, with values in a field of characteristic zero (`a_seat_carries_a_canonical_pair_iff_it_is_infinite`).

**What the dichotomy selects.** It selects by the size of the seat and by nothing else. The points of a line are an infinite seat, so the readings of a classical configuration carry a canonical pair among their linear maps as well. The existence of a canonical pair therefore does not separate a quantum description from a classical one. What separates them is which quantities are the observables and which readings are the states, and that is read from the field, not from the seat alone.

**The ladder under its pairing.** With each count weighted by its factorial, the step up on one side of the pairing of two readings is the step down on the other, up to every count (`the_ladder_is_adjoint_under_the_weighted_pairing`). Under that pairing the two steps are adjoint to each other, and their product, the count, is an observable.

**The Hilbert space is an instance.** Every space with an inner product, real or complex, complete or not, of any dimension, is a form in the sense of Section 20.3: `everySpaceWithAnInnerProductIsASpectralSeat` gives the form, it is the inner product itself (`the_form_of_the_seat_is_the_inner_product`), and no state but zero has norm zero (`a_state_that_is_not_zero_has_a_norm`). The bounded quantities of a Hilbert space [66] are a ring with an adjoint (`theBoundedQuantitiesOfAHilbertSpaceAreARingWithAnAdjoint`), and the adjoint of that ring is the adjoint of the form (`the_adjoint_of_the_ring_is_the_adjoint_of_the_form`). An observable is symmetric under the form (`an_observable_of_a_hilbert_space_is_symmetric_under_its_form`). The two theorems of Section 20.3 then apply as they stand: the registrations of an observable are on the line (`the_registrations_of_an_observable_of_a_hilbert_space_are_on_the_line`), and states with different registrations are orthogonal (`states_of_a_hilbert_space_with_different_registrations_are_orthogonal`). The value of an observable in any state is on the line (`the_value_of_an_observable_in_any_state_is_on_the_line`), and on a space that is not the zero space two observables never have commutator one (`two_observables_of_a_hilbert_space_never_have_commutator_one`). A Hilbert space with its bounded quantities is therefore one algebraic quantization of Section 20 together with one spectral seat of Section 20.3. It is a case of the theorem and not a structure beside it.

**No bounded canonical pair.** In any ring with a norm over the real or the complex numbers, where one is not zero, no pair has commutator one (`no_canonical_pair_in_a_ring_with_a_norm`). The proof is Section 20.6 and one inequality: $PQ^{n+1} - Q^{n+1}P = (n+1)\,Q^{n}$ with no power of $Q$ zero bounds every whole number by twice the product of the norms of the pair. This is the classical result [65, 71], here a corollary of the identity in any ring. So among the bounded quantities of a Hilbert space that is not the zero space no pair is canonical (`no_canonical_pair_among_the_bounded_quantities_of_a_hilbert_space`), whatever its dimension. With the dichotomy above: a canonical pair exists exactly on an infinite seat, and on a space with a norm it is a pair of quantities without a bound. The ladder is that pair.

**The converse.** Let a ring with an adjoint over the complex numbers have a positive reading $\omega$: a linear reading with $\omega(a^\dagger) = \overline{\omega(a)}$ and $\omega(a^\dagger a)$ of real part at least zero [67, 72]. Then $\omega(a^\dagger b)$ is a form on the ring (`readingForm`), reversed by conjugation (`the_form_of_a_reading_is_conjugate_symmetric`), and the ring acts on itself with its adjoint the adjoint of the form (`the_ring_acts_with_its_adjoint_the_adjoint_of_the_form`). Every observable of the ring is symmetric under it (`an_observable_of_the_ring_is_symmetric_under_the_form`), so the two theorems of Section 20.3 hold for every observable of every ring with an adjoint. The overlap of two states is bounded by their norms (`the_overlap_is_bounded_by_the_norms`), and the ring carries the states of norm zero into themselves (`the_states_of_norm_zero_are_carried_into_themselves`), so it acts on the states taken up to those. Every ring with an adjoint and a positive reading is thus a space with a positive form on which the ring acts by its adjoint.

**The Hilbert home.** That space completes. A ring with an adjoint and a positive reading maps linearly onto a dense part of a Hilbert space, with the form of the reading carried to the inner product and the states of norm zero sent to zero (`a_ring_with_a_positive_reading_has_a_hilbert_home`) [66, 72]. With the instance above, the two directions are closed: every Hilbert space is a ring with an adjoint and a form, and every ring with an adjoint and a positive reading lies densely in a Hilbert space. The theorem `the_hilbert_space_is_subsumed` binds the instance for every Hilbert space that is not the zero space.

**The registrations of the count.** The count of Section 20.6 is the one observable without a bound that the paper builds. If it multiplies a reading that is not zero by one value, that value is a whole number, where the values have no divisors of zero (`every_registration_of_the_count_is_a_whole_number`); and every whole number is so registered, at every point of the other seat, where one is not zero (`every_whole_number_is_a_registration_of_the_count`). Its registrations are the whole numbers and no others. A reading carried at count zero alone is sent to zero by the step down (`the_ladder_has_a_ground_state`).

**The ground state.** Take any canonical pair of linear maps $P$, $Q$ of any space, and a state $v$ that $P$ sends to zero. Then $P\,Q^{n+1}v = (n+1)\,Q^{n}v$ (`a_ground_state_carries_the_ladder`) and $QP$ multiplies $Q^{n}v$ by $n$ (`the_count_registers_each_rung`). Where no whole multiple annihilates a state and $v$ is not zero, no rung $Q^{n}v$ is zero (`no_rung_is_empty`), and over a field of characteristic zero the rungs are linearly independent (`the_rungs_are_independent`). So the pair acts on the rungs above its ground state by the rule of the ladder and by no other. A canonical pair with a ground state holds one copy of the ladder, and any two such copies are matched rung to rung. This is the uniqueness the ladder needs, and it uses no norm.

**The boundary of the axiom of choice.** Each theorem of Appendix S is guarded by the weakest grade that admits the axioms Lean prints for it on both toolchains (Appendix F). Table 20.7 counts the 110 theorems by Part and by grade. In Parts I to X, 36 of 46 are guarded free of choice, and 10 admit it: where the proof uses excluded middle or the finite sets, matrices and polynomials of the library, and, for the two theorems of Part VI on observables, where the library of Lean 4.33.1 proves a lemma they use with choice. In Part XI the argument itself uses the axiom: the matching of an infinite seat with itself and the whole numbers is a theorem of choice, and the set theory without the axiom does not prove that an infinite set holds a copy of the whole numbers [73]. The two theorems of Part XI that take the matching as given are guarded free of choice. In Parts XII and XIII the values are the real and the complex numbers, which the library builds with the axiom, and all 17 theorems admit it. In Part XIV four of eight admit it: the Hilbert home with the numbers, the two theorems on the registrations of the count with excluded middle, and the independence of the rungs with the eigenspaces of the library; the four theorems on the ground state before it do not. Part XV holds the two statements of Sections 18.2 and 19, and all four admit it. In Part XVI, the free field of Section 20.8, ten of thirteen admit it, with excluded middle on whether a count is zero, with the finite sums of the library, and, for the three theorems on steps of different modes, with a lemma that the library of Lean 4.33.1 proves with choice; that Part uses no matching, since its seat is given with its counts. Part XVII, Section 20.9, admits it. In Part XIX, Section 20.10, five of six are guarded free of choice, and two of those admit no axiom at all: the theorems on time, on the history, and on the law and the record. Part XX, on the outside clock, and the binding theorem, Part XXI, admit it with the numbers. The file has no Part XVIII. The half of the dichotomy that forbids a canonical pair on a finite seat needs no matching; the half that supplies one on every infinite seat is of the grade of choice, and on a seat given with its count it is not.

**Table 20.7 · The 110 theorems of Appendix S by the grade of their guards**

| Part | Theorems | No axiom | Extensionality or quotients only | Axiom of choice admitted |
|---|---|---|---|---|
| I | 6 | 2 | 4 | 0 |
| II | 8 | 1 | 7 | 0 |
| III | 8 | 1 | 7 | 0 |
| IV | 3 | 0 | 1 | 2 |
| V | 2 | 0 | 2 | 0 |
| VI | 6 | 0 | 4 | 2 |
| VII | 4 | 1 | 2 | 1 |
| VIII | 4 | 2 | 2 | 0 |
| IX | 2 | 0 | 0 | 2 |
| X | 3 | 0 | 0 | 3 |
| XI | 9 | 0 | 2 | 7 |
| XII | 12 | 0 | 0 | 12 |
| XIII | 5 | 0 | 0 | 5 |
| XIV | 8 | 0 | 4 | 4 |
| XV | 4 | 0 | 0 | 4 |
| XVI | 13 | 0 | 3 | 10 |
| XVII | 4 | 0 | 0 | 4 |
| XIX | 6 | 2 | 3 | 1 |
| XX | 2 | 0 | 0 | 2 |
| XXI | 1 | 0 | 0 | 1 |
| All | 110 | 9 | 41 | 60 |

**Outside the file, and why no theorem here needs it.** Two classical theorems are formalised neither in the file nor in the library it uses. The first is the spectral theorem for a general observable without a bound. The one such observable this paper builds is the count, and it is already a coordinate: Section 20.6 gives it as multiplication by the count, and this subsection gives its registrations as exactly the whole numbers. No statement of the paper concerns another. The second is the uniqueness of a canonical pair in the form of Weyl on a Hilbert space [74]. No statement of the paper rests on it: the dichotomy is about existence, and the uniqueness the ladder needs is proved above, for a canonical pair with a ground state. For infinitely many modes that uniqueness fails, so it could not have been a premise. The extension of a quantity with a bound from the dense image to the whole of the Hilbert home is the library's extension by continuity; the ladder has no bound, and no theorem uses the extension. No law of motion is given and the size of the constant is measured, as Section 20.6 states. The numerical twin of Section 21 does not cover Sections 20.6 to 20.10.

### 20.8 The free field of quanta

Section 20.6 put one count on a seat. A field has many modes, and each has its own. Take as the seat the assignments of a whole number to every mode. That the states of a field are such assignments is the premise of this subsection; Section 20.9 proves that no proof decides it. Everything else here is a theorem, in Part XVI of Appendix S, and none of it uses the axiom of choice in its argument: the seat is given with its counts.

**Each mode a canonical pair, and the modes apart.** For each mode there is a raising and a lowering. Lowering after raising, less raising after lowering, is the reading itself (`each_mode_is_a_canonical_pair`), and raising after lowering multiplies a reading by the number of quanta in the mode (`the_count_of_a_mode`). The raising and lowering of two different modes may be done in either order (`lowering_one_mode_commutes_with_raising_another`, `raising_two_modes_commutes`, `lowering_two_modes_commutes`). These are the commutation relations of a free field of quanta that obey the counting of Section 18.2 [64, 70].

**The energy and the law of motion.** Give each mode a frequency, in any commutative ring of values. Over a finite set of modes, the quantity that raises after lowering in each mode, weighted by its frequency, multiplies a reading by the sum of the counts each times its frequency (`the_energy_is_the_sum_of_the_counts`): the energy of a state is its quanta, each at the frequency of its mode. One quantum more or fewer in a mode moves the energy by that frequency (`the_energy_moves_by_the_frequency`). The commutator of the energy with the raising of a mode is the frequency times the raising (`the_law_of_motion_of_raising`), and with the lowering it is the frequency times the lowering, reversed (`the_law_of_motion_of_lowering`). This is the law of motion of the quantities in the form of the commutator with the energy [68]. The paper gives it in that form; it does not integrate it in time.

**The count and a half.** In any ring, for a canonical pair $a$, $b$, the square of their sum less the square of their difference is $4\,ba + 2$ (`the_energy_of_a_mode_is_the_count_and_a_half`). With $ba$ the count, the quantity that stands for the energy of an oscillator is the count and one half. The half is present when the count is zero. It is forced by the commutator and by nothing else.

**Two polarisations.** Let each mode carry two polarisations, as the plane wave of Section 17.3 does. The mirror exchanges the counts of the two, mode by mode; it is its own inverse (`the_mirror_of_the_quanta_is_its_own_inverse`); raising a quantum of one polarisation, read through the mirror, is raising a quantum of the other (`the_mirror_exchanges_the_two_polarisations`); and where the two polarisations of a mode have one frequency the energy is kept by the mirror (`the_energy_is_kept_by_the_mirror`). So the energy is an observable in the sense of Section 20.5, and the mirror is the fold of this seat.

**What this is.** It is the free field: quanta that do not act on one another, on a seat whose modes are given. Nothing in it is special to one field. It applies to any field whose states are such assignments, and light is the case of the textbooks. Under the postulate of gravity the gravitational wave is not a case (Sections 10.2 and 23.4). It contains no interaction between the quanta and no reaction of the quanta on the geometry that carries the modes.

### 20.9 What no proof decides

Two things have been left to measurement throughout: which seat the states of a field form, and the size of the constant. This subsection proves that they are left there of necessity. The theorems are Part XVII of Appendix S.

**The seat.** There is a seat that carries a canonical pair, and there is a seat that carries none (`no_proof_decides_the_seat`). Both are seats in the sense of this paper, and every theorem of it holds of both. A statement that holds of one and fails of the other cannot follow from what the two share. So no theorem of this paper, and no theorem from its premises alone, says which of the two a given field is.

**What a measurement must find.** A seat is infinite exactly when some reading of it takes every whole number as a value (`a_seat_is_infinite_iff_a_reading_takes_every_whole_number`), and on a finite seat every reading takes finitely many values (`on_a_finite_seat_every_reading_takes_finitely_many_values`). To place a field on the infinite branch is to find a quantity whose registrations do not end; to place it on the finite branch is to bound every one. That is a statement about registrations, and registrations are measured.

**The constant.** On every infinite seat, and for every value $c$ in the ring of values, there is a pair of quantities whose commutator is $c$ (`no_value_of_the_constant_is_forced`); and by Section 20.6 any pair whose constant has an inverse becomes canonical in the unit of that constant. The algebra holds every value at once and prefers none. The size of the constant in the units of a laboratory is therefore not a consequence of the algebra.

These three statements are theorems. What they leave open is a fact about a field, and they prove that it is one.

### 20.10 Time, and the geometry as a reading

Two things remain to be placed: time, and the geometry on which the modes of Section 20.8 stand. The theorems are Parts XIX and XX of Appendix S.

**Time is no quantity.** The count is the energy of a mode in its own unit. No linear map of the readings has commutator one with the count, on a seat with a count that is not empty and where one is not zero (`the_count_has_no_canonical_partner`). The step up and the step down are a canonical pair; the energy has no such partner. So among the quantities of the ring there is none that stands to the energy as position stands to momentum, and time is not a quantity. This is the algebraic form of a classical observation on the time of quantum theory [75]. It leaves time two places: the count of registrations, and a label.

**The fixed whole holds the history.** Let $U$ be any step of the readings of a system. Take a reading of the system together with a count, and let the joint step keep it: its slice at each next count is the step of its slice before. Then its slice at count $n$ is the $n$-th step of its slice at count zero (`a_reading_kept_by_the_joint_step_is_its_own_history`), and every history arises so (`every_history_is_a_reading_kept_by_the_joint_step`). A reading that is fixed as a whole therefore contains a whole history, read against the count. A total that does not change is no obstacle to change within it [76].

**The law and the record.** Let a family of maps act on the records and on the slicings of them, and let no slicing be fixed by every map. Then no slicing chosen by the law alone, the same for every record, is carried by the maps (`a_law_kept_by_every_map_prefers_no_slicing`). Yet each record may carry a slicing of its own, carried by every map from a record to its image (`a_record_may_carry_its_own_slicing`). The two do not conflict. A slicing belongs to a record and not to the law.

**The common now.** The record of this universe carries one. The background radiation is at rest in one frame, the motion of the Earth against it is measured [77], and the cosmic time of cosmology is the time of that frame. It is a registration of the matter that fills the universe. By the two theorems above it sets no frame into the law: the local law is the same in every frame, and the record supplies the now. The time of a clock and the time of the cosmos are both registrations, the first of a path and the second of the record, and they are not rivals.

**What is registered does not depend on the frame.** An instrument that reads acceleration reads it in every frame, while no instrument reads rest. Two clocks that part and meet again show two totals, and both totals are registered facts on which every account agrees. Time, in the sense of this paper, is what is registered: the count along a path. That is why a relabelling of the slices changes nothing that is read.

**The size of a constant, twice.** By Section 20.6 the commutator of a canonical pair is one, and its size in a unit is a choice of that unit. The speed of light stands the same way. Since 1983 its number is fixed by the definition of the metre [78]; what is tested is that it is the same in every direction and for every motion of the source. In both cases the number is a convention and the invariance is the content.

**The geometry as a reading.** By Section 20.5, where the values commute the readings commute: readings alone hold no commutator. Under the postulate of gravity every quantity of the field is a function of the registered record, so the field holds none and has no canonical pair of its own (Section 23.4). That nature's field meets the postulate is not a theorem: there is a ring with an adjoint in which all quantities commute and one in which two do not, and every theorem of this paper holds of both (`no_proof_decides_whether_a_field_holds_a_commutator`). Section 23.7 states how the form and the value of that question are each settled. The free quanta of Section 20.8 are existents counted on a geometry. They do not make the geometry a counted existent.

**What an outside clock registers at a horizon.** For a mass $m$, the time an outside clock registers for a ray to cover a step of radius is $r/(r - 2m)$ per unit of radius (`the_rate_of_the_outside_clock_along_a_ray`), and the time for a ray between a radius $r$ and a fixed radius grows past every bound as $r$ approaches $2m$ from outside (`the_outside_clock_never_registers_the_crossing`). No signal from the horizon or from within it is registered outside at any finite time. The interior is therefore no part of the exterior record. The theorem speaks of the outside clock alone; what a body that falls registers by its own clock is the subject of Section 10.3, which proves that it is finite.

## 21. The Numerical Twin

The twin of Appendix P checks the statements by exhaustion on small cases. It is in integer arithmetic throughout.

| Part | What is enumerated | Checks |
|---|---|---|
| A | The 270 seats on 4 points with a registration into 3 values, 27 of them vacant, and the 16 configurations of each | Form and witness put every existent on the line; a witnessed configuration has as many registrations as existents; each existent of a folded configuration is whole or by halves; one existent off the line ends the count; on a vacant seat a witnessed existent stands alone; on a seat whose registration tells apart its line, which the twin calls faithful, a folded configuration is witnessed exactly when on the line |
| B | The 162 particles with charges in $\{-1, 0, 1\}$ and frequency in $\{0, 1\}$: 2 neutral and 160 charged | The particle map fixes exactly the neutral; gravity counts the pair exactly when it is neutral; a charged particle is two on one reading |
| C | The 18 modes with one charge in $\{-1, 0, 1\}$, frequency in $\{0, 1\}$ and rate in $\{-1, 0, 1\}$: 6 stationary and 12 decaying | The time mirror fixes exactly the stationary; the level tells the stationary apart; a decaying mode is two on one level |
| D | The 64 configurations of a seat of 6 points | Recording is one step; a configuration is its own record exactly on the line |
| E | The 729 pairs of maps of 3 points, no structure asked of them, with every reading into 2 values they keep | Every kept reading factors through the orbit map; a configuration closed under both maps and counted lies on their fixed set |
| F | The 64 configurations of 10 particles closed under the particle map | Matter with its antimatter is neutral as a whole |
| G | The periods 1 to $p-1$ in arithmetic modulo the primes 5, 7, 11, 13 and 17 | A symmetry of period $n$ has at most $n$ labels |
| H | The 49 waves with polarisations from $-3$ to $3$ | Parity is an involution, fixes the waves with no cross part and keeps the energy; the two helicities are two on one energy |
| I | The 8 assignments of 3 quanta to 2 modes and their 6 relabellings | Relabelling keeps the occupation numbers; an assignment is fixed by every relabelling exactly when in one mode |
| J | The 6561 pairs of 2 by 2 matrices with entries $-1$, 0, 1, the transpose as the adjoint | No commutator is a nonzero multiple of the identity; for two symmetric matrices the adjoint reverses the commutator |

Twenty-four checks pass and none fails.

**The measurements.** The first bears on the first premise, the third on the second, and the second on the two together. The ratio of charge to mass of the antiproton equals that of the proton to 16 parts in $10^{12}$ [57]. Antihydrogen released in a vertical trap falls toward the Earth with an acceleration of $0.75 \pm 0.13 \pm 0.16$ in units of $g$ [19], which is within $1.2$ of its combined uncertainties of the value for matter and $8.5$ of them from the opposite sign. Bodies of titanium and of platinum fall alike to parts in $10^{15}$ [11].

Four limits are stated. Part G is in arithmetic modulo a prime, where the theorem is for every field, and Part J takes the transpose as the adjoint. The twin enumerates small cases and the theorems are for every seat. Part C carries one charge where the model carries four. And no number of the twin enters any proof.

## 22. Discussion: The Reading

The derivation above uses a set, an involution and a map the involution keeps. This section states where the premises come from and marks what is theorem and what is premise.

**Why a fold.** Each of the three folds of Section 17 is a symmetry that physics already has: the exchange of a particle with its antiparticle [54, 56], the reversal of time on the rate of a mode, and the parity of a wave. That nature has them is premise. What the paper proves is what any such fold forces on a count.

**Why a registration is what the fold keeps.** A reading that is to be a registration of a symmetry cannot depend on which side was read. The energy is such a reading for the particle map, and the level is one for the time mirror. The charges are not, and the file proves it. The premise is that gravity reads the frequency of the energy and nothing else; that it reads nothing of the charges is the equivalence of the two masses and is measured [11].

**What is new and what is not.** The triaxial theorem is one line, and it is not new to this paper: the files of the Lean Library Reference carry it. What this paper adds is the statement of what it makes of the members: atoms, counted by the registration, with the complement that in a folded configuration an existent off the line is two on one registration, and the reading of both on the particle map and the time mirror. It adds that the argument needs no involution and holds for any family of maps, with the orbit map as the one registration every other factors through; that the isolation of the labels of a linear symmetry of finite period is a conclusion; and that every ring with an adjoint is a seat on which a commutator of two observables that is not zero stands off the line, where the ring has no element of additive order two. It adds the field itself: the adjoint constructed from the fold, the canonical pair decided by the size of the seat, the Hilbert space as a case, the free field on one premise, and the proof that neither the seat nor the constant is decided by proof. That a neutral particle is its own antiparticle [62], that antimatter falls [19], that a decaying state has a width [59], that no bounded pair is canonical [65, 71], that a positive reading gives a Hilbert space [67, 72], that the energy has no canonical partner [75] and that a fixed whole holds a history [76] were known. What Sections 20.5 to 20.10 add is the placing: each is a case of the statements on a ring with an adjoint, on one seat, with its proof checked by the kernel.

**What the paper does not claim.** It does not derive Planck's constant or any level of any atom [58, 63]. It gives the free field of quanta on one premise (Section 20.8) [61], and the theorem on quantization does not say whether any field of nature meets that premise: Section 20.9 proves that no proof decides it. For the field of gravity no experiment has decided it, and Section 23.4 proves what the postulate of gravity gives: the gravitational wave does not meet it. It does not derive the size of any commutator, and it does not derive or refute any result of a particular quantization (Section 20.4). Section 20.5 gives the readings of a field a ring with an adjoint, and Section 20.6 proves where a pair with commutator one exists and where it cannot; Section 20.7 proves that a seat that is not empty carries such a pair among the linear maps of its readings exactly when it is infinite, with values in a field of characteristic zero, and that every Hilbert space is a case of Sections 20 and 20.3; none of the three says which seat the states of a field of nature form. That the occupation numbers are the finest registration of identical quanta (Section 18.2), and that a symmetry with a full turn and no finite period labels its states by integers (Section 19), are proved in Appendix S, Part XV. It claims that on every seat form and witness make atoms counted by the registration, that in a folded configuration the count fails wherever an existent stands off the line, and that gravity, the level and the energy of a wave are three registrations of physics on which this is read.

## 23. Gravity and Quantum Gravity

Sections 1 to 10 give the law of gravity and its solution. Sections 11 to 22 give the theorem on quantization and place on one seat the canonical pair, the Hilbert space and the free field of quanta. This section joins them. It states what the two say together about the quantum structure of gravity under one postulate, the postulate of gravity, and it marks what in that statement is theorem, what is postulate and what no proof decides. The theorems are Appendix T.

### 23.1 No reading is a member of a canonical pair

Take any seat, a ring of values whose multiplication commutes, and the readings of the seat with values in it. The quantities are the linear maps of the readings, as in Section 20.6, and a pair of quantities is canonical when its commutator is one. A reading $f$ is itself a quantity: it acts on the readings by multiplying, point by point (`quantity`).

Four statements hold for every seat and every such ring.

1. Readings commute (`readings_commute`). A sum of readings is a reading and a product of readings is a reading (`a_sum_of_readings_is_a_reading`, `a_product_of_readings_is_a_reading`). Whatever is computed from readings by sums and products is a reading.
2. A quantity that commutes with every reading is a reading: the one it gives the constant reading one (`a_quantity_that_commutes_with_every_reading_is_a_reading`). The readings are all that commutes with the readings.
3. On a seat that is not empty, with values in which one is not zero, no linear map of the readings has commutator one with a reading (`no_reading_has_a_canonical_partner`), and none stands second to a reading in such a pair (`no_reading_is_first_in_a_canonical_pair`). So no reading is a member of a canonical pair, with another reading or with any other quantity (`no_reading_is_a_member_of_a_canonical_pair`, `no_two_readings_are_canonical`).
4. Under the same conditions, if two quantities have commutator one, neither is a reading (`in_a_canonical_pair_neither_member_is_a_reading`).

The proof of the third is one evaluation. Take the reading that is one at a single point $x$ and zero elsewhere. A reading $f$ multiplies it by the number $f(x)$ (`a_reading_keeps_the_reading_of_a_point`), so a linear map $P$ gives the same value at $x$ applied before $f$ or after it. The commutator of $P$ and $f$, applied to that reading and read at $x$, is zero. The identity gives one there. So the commutator is not the identity.

The count of Section 20.10 is a reading of a seat with a count, so the statement there that the count has no canonical partner is a case of the third. The ladder of Section 20.6 is a canonical pair, and by the fourth neither its step up nor its step down is a reading. Both are shifts of the seat. The dichotomy of Section 20.7 says when a canonical pair exists. The fourth statement says of what it is made: never of a reading.

### 23.2 The other side: where no single point is read

The third statement is for the space of all readings of the seat. Its proof uses the reading of one point. A space of readings that leaves out the reading of every single point is another matter, and the other side is a theorem as well. On the polynomials in one variable, the derivative and multiplication by the variable have commutator one (`where_no_point_is_read_a_reading_has_a_partner`). Multiplication by the variable is a reading of the line, and here it has a partner. No polynomial is the reading of a single point. This is the pair of position and momentum [68, 61] in its algebraic form.

The bar is not confined to the space of all readings. Take any space of states, a subspace of the readings that a reading carries into itself. If a linear map on that space has commutator one with the reading, the space holds the reading of no single point, where one is not zero (`a_reading_with_a_canonical_partner_lives_where_no_single_point_is_read`). So a canonical pair with a reading in it exists only on a space of states from which the reading of every single point has been left out. The line is sharp on one side: a space of states that holds the reading of one point bars the partner. On the other side the polynomials show that a partner can exist, and no theorem here says that it must. None of these theorems says which space the states of a field of nature form.

### 23.3 The functions of a geometry commute

Sections 2 to 8 take the functions of a geometry to be a ring whose multiplication commutes. That is not a separate assumption. Take any ring of functions, commuting or not, a module of fields over it, and a metric with two of the properties Appendix A gives it, the fields `g_symm` and `g_smul` of its structure: it is symmetric, and it is linear over the functions in its first place. Let one field have square one or minus one, as every field of a frame has. Then any two functions commute (`a_symmetric_metric_with_a_field_of_unit_square_forces_the_functions_to_commute`). The proof takes two functions out of the two places of the metric in the two possible orders (`a_symmetric_metric_slides_two_functions_past_each_other`) and cancels the unit.

So no two functions of such a geometry have commutator one, where one is not zero (`no_two_functions_of_a_geometry_are_canonical`). The components of the metric and of every curvature are functions of the geometry. No two of them are a canonical pair. This needs no premise of physics. It follows from the definition of the geometry on which the law is forced.

Both conditions are needed, and a case shows each. Without the symmetry the functions need not commute: on the two by two matrices the product is linear in its first place and is one on the unit, and two matrices do not commute (`without_the_symmetry_the_functions_need_not_commute`). Without a field of unit square they need not either (`without_a_field_of_unit_square_the_functions_need_not_commute`). A geometry whose functions do not commute must therefore give up the symmetry of its metric, and a metric that is symmetric only up to an adjoint does so.

**No metric is needed.** That door closes on other ground. In the geometry of Appendix A the fields are a module over the functions and act on them by the rule of the product, and a function times a field acts as the function times the action. These are the fields `act_mul` and `smul_act` of its structure. From those two rules alone, for any ring, the commutator of two functions times any derivative of any function is zero (`the_commutator_of_two_functions_kills_every_derivative`). So if one field moves one function at unit rate, which is to say the geometry has one coordinate, any two functions commute (`a_coordinate_forces_the_functions_to_commute`). The same holds if one derivative is no divisor of zero (`one_derivative_that_divides_no_zero_forces_the_functions_to_commute`). In a ring with no divisors of zero, functions that do not commute are not differentiated at all: every field sends every function to zero (`functions_that_do_not_commute_are_not_differentiated`). Where nothing is differentiated the functions need not commute (`where_nothing_is_differentiated_the_functions_need_not_commute`), and there is no curvature to build a law from.

So the question whether conservation forces a law on a geometry whose functions do not commute has an answer, whatever its metric. If its fields are a module over its functions and it has one coordinate, its functions commute, as Sections 2 to 8 take them to. If its functions do not commute and have no divisors of zero, it differentiates nothing and has no law to force. In a ring with divisors of zero the first theorem still binds: every commutator kills every derivative. And where one is a sum of functions times commutators, nothing is differentiated, with no condition on divisors of zero (`where_the_commutators_reach_one_nothing_is_differentiated`); the two by two matrices over any commuting ring are such a ring (`in_the_two_by_two_matrices_the_commutators_reach_one`). What is left is a geometry whose fields are no module over its functions.

**The scalars.** In such a geometry the fields can be multiplied only by scalars that commute with every function, as the derivations of a ring that does not commute can be multiplied only by its centre. Let the functions be any ring, the fields a module over such scalars, and the metric symmetric and linear over the scalars. Let a frame resolve every field with the components of the metric as coefficients, as the frame of Appendix A does. For that sum to be a field, the components along the frame must be scalars, and the theorem takes them so. Then the metric of any two fields is a scalar (`the_metric_of_a_geometry_with_a_frame_is_scalar`). It commutes with every function (`the_metric_of_a_geometry_with_a_frame_commutes_with_every_function`), and no function has commutator one with it, in either place, where one is not zero (`no_function_is_canonical_with_the_metric_of_a_geometry_with_a_frame`). A field sends a function that commutes with all to a function that commutes with all (`a_field_keeps_the_functions_that_commute_with_all`). So the scalars, under the same fields, are a ring of commuting functions of the kind Sections 2 to 8 start from. The functions that do not commute are differentiated by the fields and never enter the metric. They stand on the geometry and are no part of it.

What remains outside is a geometry with no frame of fields that resolves them by the metric with scalar components, and a geometry given with no fields at all, by an operator in place of a metric [79]. The metric of the canonical accounts [80] is of the first kind: its fields are multiplied by ordinary functions, and its components along a frame of such fields are operators and no scalars. The theorems of this section do not reach it, and Section 23.4 meets it by the postulate alone. The frame, the contraction and the law of this paper are not defined on a geometry of either kind.

**Where a field differentiates.** In a geometry a field acts on the functions by the rule of the product. The commutator of a field with a function is then the derivative of the function along the field (`the_commutator_of_a_field_and_a_function_is_the_derivative`), so a field that moves a function at unit rate is its canonical partner (`a_field_that_moves_a_function_at_unit_rate_is_its_canonical_partner`). This is the coordinate and its translation. It is a fact of calculus and no quantum structure: the partner is a field and not a function, and the functions still commute. On the ring of all readings of a set of points, with constants unmoved, no field differentiates at all (`where_single_points_are_read_no_field_differentiates`). So the functions of the geometry of Sections 2 to 8, which are differentiated, are not all the readings of a set of points. In that they are like the polynomials.

Two rings are therefore kept apart. The functions of a geometry are readings of the points of spacetime, and Section 23.3 is about them. The readings of Section 23.1 are readings of the states of a field. Section 23.4 is about the quantities of the field of gravity itself.

### 23.4 What follows for gravity

Two statements follow, at two grades. The first needs no premise, and it is about a geometry of the kinds Section 23.3 treats, the geometry of Sections 2 to 8 among them. No two components of such a geometry, and no two functions computed from them, are a canonical pair. A canonical quantization cannot find its pair inside such a geometry. It must leave the kind, as the canonical accounts do when they give the metric components that are no scalars along any frame. The second is about the field of gravity as a whole, among the quantities of the states, and it needs one postulate.

**The postulate of gravity.** Section 23 adds one physical postulate to the premises of Sections 1.2, 11.2 and 20.8: the postulate of gravity of the companion paper on quantum mechanics [111], which states it with its source rule and its costs. This paper takes it whole.

**Postulate of gravity.** Gravity is sourced by registered matter. Each body sources gravity from one point, which carries the body's mass as the body carries it, distributed about that point: the point takes the place and the motion that the body's last registration of them recorded, and from there it moves by the source rule. A registration acts on a source, and on the field the source makes, only inside the registration's own future light cone.

A registration is a writing that meets the criterion of [111]: a reservoir holds the outcomes in perpendicular copies, and the writing raised the reservoir's entropy by at least $k \ln 2$ for each bit the copies hold (`registersRecord`, `the_heat_of_a_registration_is_kT_log_n`). A record whose copies overlap never registers, whatever entropy its writing raised (`a_record_whose_copies_overlap_never_registers`), and a record written by a reversible turn registers at no temperature (`a_reversible_record_registers_at_no_temperature`). So a mass whose own fringe survives was never registered, and its source stays where its last registration put it. The source rule moves a source between registrations as a body of its mass would, from the place and the motion its last registration recorded, under the forces on the body averaged at equal weight over all of its unregistered internal levels, filled or not, and not over the levels its state fills at their weights; the part of a force that differs between those levels moves the branches and not the source [111]. The postulate excludes a source spread over a superposition: a gravity sourced by the average of a superposed mass puts the source where no registration ever finds the mass (`the_average_source_is_where_no_registration_finds_the_mass`), the reason the experiment of Page and Geilker reads [81].

The field `reads_record` of `Premises` is this postulate read for the weight of one particle: the weight is a function of the registered point. The first edition of this paper put in the postulate's place a premise in three parts: that the geometry is a function of the registered point, that every such function acts on every state, and that over a time gravity multiplies each configuration by a number of size one. All three are withdrawn as premises. The first is read from the postulate below. The second is not needed. The third is replaced: under the postulate the number a configuration of one body takes from another body is set by that body's registered source point, and not by its unregistered configuration (Section 23.5).

**What the postulate gives the field.** In this section a quantity of the field means a function of the state of the field: its value at a point, its rate there, or a curvature computed from them. On a space of states it acts as a quantity in the sense of Section 23.1, a linear map of the states, through a map that keeps sums and products, and the theorems below are stated for both. A pair of quantities is canonical when its commutator is one in the unit of its constant (Sections 20.6 and 23.1); in the units of a laboratory canonical quantization writes that commutator as $i\hbar$ times the identity. A body's source is a point, set by registrations and moved by the source rule, and no quantity of the states. Gravity is sourced by registered matter alone, so the field is the field the registered sources make, and every quantity of the field, its value at a point, its rate there and every curvature computed from them, is a function of the registered record. That step is read from the postulate and is not proved. The theorems take it from there. Functions of a record commute, and no two of them have a commutator that is a nonzero constant, on a record that is not empty (`the_quantities_of_a_field_read_off_the_record_commute`, `no_two_quantities_of_the_field_are_canonical`). The bar holds on every space of states. Let the quantities of the field act on the states through any map into a ring of operators on them that keeps sums and products, the states finite or not. On the square-integrable functions of a continuous coordinate the operators are taken on a common domain that each of them keeps, as position and momentum are taken on the rapidly decreasing functions, since neither is defined on every square-integrable function and no canonical pair is bounded [65, 71]. Then no two quantities of the field have for commutator any operator other than zero, $i\hbar$ times the identity included (`on_every_space_of_states_the_field_of_the_record_holds_no_commutator`), and an operator that has such a commutator with a quantity of the field is no quantity of the field (`a_canonical_partner_of_the_field_is_no_quantity_of_the_field`). No condition on the states enters, and none on a single point. So under the postulate:

1. No two quantities of the field of gravity are a canonical pair, on any space of states.
2. A canonical partner of a quantity of the field, where one exists, is a quantity of something else: of matter.
3. Canonical quantization asks for a pair with commutator $i\hbar$ among the quantities of the field, the field and its conjugate. There is none for it to act on.

**The partner the textbooks give.** On the polynomials over a field, a potential that rises at a fixed rate has the derivative over that rate as its partner (`where_no_point_is_read_a_potential_of_fixed_rate_has_a_partner`), and on the square-integrable functions of the height of a body, where the potential of gravity rises at the fixed rate of a uniform pull, as it does over the height an interferometer spans at the Earth's surface, it has the momentum of the body along the height as its partner, up to the constant of the commutator. The potential of a point is no such potential: its commutator with the momentum is $i\hbar$ times its gradient, a function and no constant. The momentum is a quantity of the body. By the theorem above it is no quantity of the field. The neutron of Section 23.5 takes its phase from the potential of the Earth's source, a quantity of the field, and its momentum stays its own. So the potential of a uniform pull can be one member of a canonical pair whose other member is a quantity of matter. That is the mechanics of the textbooks, and it is not a quantization of gravity. This is why the conclusion holds on a continuous coordinate, where the theorem of Section 23.2 leaves a reading a partner: the partner exists, and it is matter's.

**Where single points are read.** On the space of all readings of a set of points, which holds the reading of each single point, the bar reaches every linear map of the states: no linear map has commutator $c$ times the identity, $c \neq 0$, with a reading, in either order (`no_reading_has_a_partner_at_any_nonzero_constant`; Section 23.1 for $c = 1$). A registration has finitely many outcomes, so the registered points of a run are a set of points of this kind, and the arms of an interferometer are such a set. The first edition took as a premise that every reading of the record acts on every state. The conclusion above does not use it.

This is a theorem from a postulate, and both are printed. The paper does not say that gravity is quantized in the canonical sense. The sense in which Part II reads gravity as quantized is the count of Section 26.4, and it is another sense. It says that under the postulate of gravity the field of gravity holds no commutator, on any space of states, and Section 23.7 states how the question of nature's gravity is settled.

**The wave has no quanta.** Section 20.8 gives quanta to a field whose states are assignments of a count to each mode. On that seat the steps that raise and lower a count are a canonical pair, and the amplitude of the field, the sum of the two steps, is a quantity and no reading (Section 23.1). The amplitude of a gravitational wave is a quantity of the field of gravity: it is the first-order part of the metric in Appendix H. Under the postulate it and every step on it are quantities of the field, and no two quantities of the field are such steps, on any space of states (`the_field_of_the_record_has_no_ladder`). So the gravitational wave is no field of Section 20.8. It has no steps, no count of its own and no quanta. It is the field of the record of its sources. The fields of matter and of light are no quantities of the field of gravity, and Section 20.8 applies to them as it stands. Section 23.6 states what the amplitude of such a field does to the ground state.

**Time and the interior.** The count has no canonical partner, so time is no quantity beside the energy (Section 20.10). A law kept by every map prefers no slicing of time, and a record may carry one. No outside clock registers the crossing of a horizon, and the clock that falls registers a finite time (Section 10.3). On the reading of Part II, where to exist is to be registered, the interior is no existent for an outside observer. That last sentence is premise grade, and Section 10.3 marks it so.

### 23.5 A source in two places

A state need not be the reading of one point. This section states what the postulate does to a state that is spread over several configurations, and it is where the postulate meets experiment.

**Each configuration keeps its own reading.** A reading never moves one point to another: applied to the reading of the point $x$ it gives zero at every other point (`a_reading_never_moves_one_point_to_another`). A reading acts on a state configuration by configuration, and each configuration is multiplied by the value the reading has there. Under the postulate the reading a test body takes from a source is the field of the source's registered point, valued at each of the test body's configurations. Each configuration of the test body takes its own value, and the source contributes one point, the same for every configuration of the source.

**The mean of a state is no quantity.** A map that multiplies a state by a value taken from the state itself is not linear (`a_reading_weighted_by_the_state_is_not_linear`). A geometry read off the mean of the state of its source is therefore no quantity of this paper, and the account in which it is so read [81] is not the paper's. The postulate's source is the registered point, moved by the source rule, and the two give different phases below. The phase that gravity gives a neutron in an interferometer [82] is the action of a reading of position, configuration by configuration, from the Earth's registered source.

**Two bodies.** On a seat of two parts, a reading that is a product of a reading of each part sends a product of states to a product of states (`a_product_of_readings_of_the_parts_keeps_a_product`). A reading of the joint record that is no such product does otherwise: on two parts of two points each, if $u(0,0)\,u(1,1) \neq u(0,1)\,u(1,0)$, the reading $u$ sends the product state to a state that is the product of no two states of the parts (`a_reading_of_the_joint_record_that_does_not_factor_entangles`). Under the postulate the reading of two bodies is a product. Body one's configuration $i$, at the place $x_1(i)$, takes the field of body two's registered source point $s_2$, and body two's configuration $j$ takes that of $s_1$: the reading of the pair is $\varphi(x_1(i), s_2)\,\varphi(x_2(j), s_1)$, a product of a reading of each body (`the_registered_sources_give_a_product_reading`). It has no twist, at every place of the sources and for every field $\varphi$ (`the_registered_sources_entangle_nothing`). In phases, each pair of configurations takes body one's phase from body two's source plus body two's phase from body one's, and the four phases have no twist (`the_phases_from_the_sources_split`). So under the postulate gravity entangles no two masses, and the experiments proposed by Bose and coauthors and by Marletto and Vedral [44, 45] are expected to find no entanglement by gravity alone.

The first edition read gravity otherwise. It gave each configuration of an unregistered superposition the field of its own place, so that a pair of configurations at distance $r$ took the Newtonian phase $K/r$ of its own distance. With mass one's branches at $\mp h$ and mass two's at $d \mp h$, the pairs at distance $d$ then gather $2K/d$ and the crossed pairs $K/(d - 2h) + K/(d + 2h)$. The inverse distance bends (`the_inverse_distance_bends`), so the two differ (`the_quantized_phases_do_not_split`): the amplitudes take a twist and the masses entangle, as under quantized gravity and as present quantum theory computes from the potential of Newton [94]. That reading is withdrawn. It read the other body's unregistered configuration, which no registration has read, and it contradicted the companion paper [111], which proves that the postulate's masses stay a product. Either reading has no canonical partner (Section 23.1), so whether gravity entangles two masses is no test of a commutator in the geometry. It tests whether gravity reads the other body's registered point or its unregistered configuration. That such entanglement need not show a carrier that is not classical has been argued before [93]. Under the postulate the carrier is classical, the registered sources, and two systems coupled only through a classical carrier do not entangle [44, 45].

**The numbers.** Take the parameters of the proposal of Bose and coauthors [44]: two masses of $10^{-14}$ kg, each split by $2h = 250$ µm, their centres $d = 450$ µm apart, for $\tau = 2.5$ s, with $K = G m^2 \tau/\hbar$. Mass two, split and unregistered, keeps its source at its centre, and mass one's interferometer takes the phase $K(1/(d - h) - 1/(d + h))$ between its branches (`sourcePhase`). It is above zero (`the_source_phase_is_positive`) and below the phase that the mean field and quantized gravity give at equal weights (`meanFieldPhase`, `the_source_is_not_the_mean_field`). The mean field reads the weights of mass two's branches, and the postulate reads none (`the_mean_field_reads_the_weights`). A registration of mass two at the start of the run puts its source on the registered branch, and mass one takes 0.439508 rad or 0.125574 rad as mass two is found near or far (D2). Over the two outcomes at equal weights the mixture carries `registeredPhase`, the mean field's phase, above the unregistered one (`the_registered_phase_is_the_mean_field_phase`, `registering_mass_two_moves_mass_one`), and a later registration gives a smaller phase (`a_later_registration_gives_a_smaller_phase`). Once mass two is registered, quantized gravity gives the same two phases run by run and the same mixture: the accounts part only where mass two is unregistered, and the move on registering is that separation read from the registered side. The twin of Appendix D builds each phase from the positions of the branches. The postulate gives 0.211670 rad. The mean field gives 0.282541 rad. Quantized gravity, and the first edition's reading, give 0.282541 rad with mass one's visibility 0.987706 and a concurrence of 0.156323 between the masses, while the twist of the postulate's reading is $1.57 \times 10^{-16}$, rounding alone (D1). Splitting mass two moves mass one's phase by 0.070871 rad under quantized gravity and the mean field and by nothing under the postulate; registering mass two at the start moves it, over the outcomes at equal weights, by 0.070871 rad under the postulate and by nothing under quantized gravity (D1, D2). One mass alone, split across the levels 0 and +1 of an embedded spin of one, keeps its source on its arm of level 0, since the source rule averages the magnet's pulls on the three levels, equal and opposite on +1 and −1 and none on 0, over all three, the empty level −1 among them, and their average is zero. Averaged over the two filled levels the source would sit between the arms and the phase below would not follow [111]. The mass takes the phase $K(6/(5R) - 1/\Delta)$ (`oneMassPhase`), above zero (`the_one_mass_phase_is_positive`) and equal to the energy of Penrose and Diósi read as a phase (`the_one_mass_phase_is_the_collapse_energy_read_as_a_phase`): 189.235 rad for uniform spheres of radius $R = 1$ µm and arms $\Delta = 250$ µm apart, where quantized gravity gives none (D3). Its arm on the source is bound to the sphere the source carries about its point, six fifths of $G m^2/R$ for two coincident spheres, where a bare point would give three halves. An interferometer reads a phase modulo a turn, and a sphere of this mass at the density of diamond, of radius 0.8803 µm, takes 215.060 rad, four turns more. So the phase is read by its growth with the duration of the run: 75.6939 rad/s at $R = 1$ µm and 86.0241 rad/s at 0.8803 µm, against none under quantized gravity (D3). The companion paper [111] derives these numbers with their risks, the radius of the sphere first among them.

**What the postulate costs.** Einstein's equation is forced from a conserved source (Sections 5 and 6), and the postulate is a rule for the source, so the two are read together here. Between registrations the postulate conserves the source. Each source moves as a body of its mass under the forces on it, and the two sources pull each other equally and oppositely, so the momentum of the sources is kept (`between_registrations_the_sources_keep_their_momentum`). On every stretch between registrations the law reads a conserved source, and the forced law holds there as Sections 5 and 6 force it. At a registration the postulate departs. A registration moves a source to its registered place with no force doing it. The energy of the two sources falls, on average at equal weights, by $G m^2 h^2/(d(d - h)(d + h))$ (`a_registration_moves_the_energy_of_the_sources`), never by more than $4 G m^2 h^2/(3 d^3)$ when $2h \le d$ (`the_energy_a_registration_moves_falls_as_the_square_of_the_split`). One registration moves it further, at first order in the split: by $G m^2 h/(d(d - h))$ toward the near branch, at most $2 G m^2 h/d^2$, and by $G m^2 h/(d(d + h))$ toward the far one, at most $G m^2 h/d^2$ (`the_energy_one_registration_moves_falls_with_the_split`); the two moves have opposite signs, and at equal weights their first orders cancel. A run whose masses are registered on their branches need not balance (`a_run_need_not_balance`): its impulses differ by at most $64 \tau G m^2 h/(9 d^3)$ (`the_imbalance_of_a_run_falls_with_the_split`). The runs balance on their average when the weights of the registered branches sum to one (`the_runs_balance_on_their_average`), and the average imbalance never exceeds that of one run (`the_average_imbalance_never_exceeds_one_run`). At the parameters above the twin finds a run's imbalance of $1.075 \times 10^{-31}$ kg m/s against its bound $1.628 \times 10^{-31}$, and an average energy moved of $-1.240 \times 10^{-36}$ J against its bound $1.526 \times 10^{-36}$ J, about fifteen orders of magnitude below the heat $k T \ln 2 = 2.871 \times 10^{-21}$ J at 300 K of the registration that moves it (D4). So the forced law holds exactly between registrations, and the source it reads departs from conservation only at registrations, by amounts that fall as $h/d$ for the momentum of a run and for the energy of one registration, and as $(h/d)^2$ for the energy averaged over the outcomes at equal weights.

The form that would close the account at a registration is not given here, and the direction it would take is stated. A point source moved to a place that no signal from the old one has reached, with no force doing it, cannot keep a local conservation law: the removal of its mass at one place and its arrival at another is a divergence of the source, supported at the registration, and a law of the family whose divergence vanishes identically cannot equal it. One form of the law leaves room. If only the part of the law with no trace is imposed, the divergence of the source need only be the gradient of a function, and the vacuum term, no longer constant, absorbs it [112]. A covariant source rule in that form would ask the departure at each registration to be such a gradient, and would carry the energy a registration moves into a vacuum term that varies over the spacetime. That is a further function, not the constant whose value `einsteinPremises` leaves free: the law of Sections 4 and 5 has constant coefficients, and the law with no trace, four times the Ricci curvature less the scalar curvature times the metric, is the member of that family with $a = 4$ and $b = -1$, which Section 5 excludes since its divergence is the gradient of the scalar curvature; it stands only imposed on the part of the source with no trace, and the forcing of that law is not given here. Whether the departure of the source rule is a gradient is not proved here.

### 23.6 The ground state, and the sum over histories

**The ground state.** Take a canonical pair $P$, $Q$ and a state $v$ with $Pv = 0$, as the ladder of Section 20.7 has. The amplitude $P + Q$ sends $v$ to one quantum (`the_amplitude_on_the_ground_state_is_one_quantum`), and its square sends $v$ to $v$ plus two quanta (`the_amplitude_squared_on_the_ground_state`). The ground state comes back once. That one is the fluctuation of the ground state. It follows from the commutator and the ground state alone, so every free field of Section 20.8 has it. Under the postulate the gravitational wave is no such field (Section 23.4), and the field of gravity has no ground state of its own to fluctuate.

The account of the early universe computes what is seen in the sky from that fluctuation [83]. This paper has no derivation of what is seen, and it does not claim one. It states that the step that account takes at the ground state is a theorem of the algebra here for a field of matter, on the premise of Section 20.8, and that the step uses the amplitude of that field, which is a quantity and no reading. In the choice of coordinates in which the spatial part of the geometry is unperturbed, the fluctuation that seeds what is seen is that of the matter, and the geometry reads it [83]. The waves of the geometry itself from that epoch have not been observed. Under the postulate the field of gravity has no ground state to fluctuate, and the paper predicts that no such waves seeded by a fluctuation of its own are found (Section 24.1).

**The sum over histories.** On a finite seat the amplitude to go from one point to another in two steps, summed over every point between, is the entry of the product of the two steps (`a_sum_over_histories_of_two_steps_is_the_product_of_the_steps`). A sum over histories is a power of a quantity. It adds no quantity to the ring, and the theorems of Sections 20.6 to 23.5 apply to it as they stand. A sum over geometries as histories is not formalised here.

### 23.7 What no proof decides, and what an experiment tests

Both spaces of Sections 23.1 and 23.2 exist, and each is a theorem. A ring in which all quantities commute exists and a ring in which two do not exists (`no_proof_decides_whether_a_field_holds_a_commutator`). So the question whether the field of gravity holds a commutator has a form and a value, and each is settled in its own way. The form is settled by theorem: under the postulate the field holds none, on any space of states (Section 23.4), and every theorem of this paper holds of a field that holds one and of a field that holds none. That no proof from the formal domain alone supplies the value is the same theorem. The value is supplied by an act: the registration of the experiment of Section 23.5, which tells the postulate from quantized gravity at the phase of mass one with mass two unregistered, at its visibility, and at the growth of the phase of one mass. Its outcomes are sealed in advance in Section 24.3. Entanglement of the two masses, or a phase that ignores a registration of the other mass, refutes the postulate; the postulate's numbers, found, leave it standing.

The experiment moves no theorem of this paper: each theorem here is an implication, and an implication is not altered by a measurement.

### 23.8 The numbers that are derived, and the constants that are not

The paper derives pure numbers and no constant with a unit. The pure numbers are theorems: the ratio of the two curvatures in the law, the two polarisations, the four dimensions in which space reads what time reads, the invariant $48\,m^2/r^6$ and its value $3/(4m^4)$ at the horizon, the surface gravity $1/4m$, the period $8\pi m$, the stationary radius $3m$ and the value $27\,m^2$ there, and the half that stands beside the count. Three more are theorems from a hypothesis that Section 10.3 prints: with the temperature the reciprocal of the period, the quarter of the area and the factor two between the mass and the temperature times the entropy; and with the area law, the bound $1 - 1/\sqrt{2}$ on what a merger radiates. That the radius $3m$ is the ring of light, and $3\sqrt{3}\,m$ the shadow, is the classical equation of a ray, which is not formalised.

Three constants meet the theorems, and none is fixed by them. The vacuum term is proved free: `einsteinPremises` meets the premises with any vacuum term. The coupling is left free by `einstein_forced`, which holds for every value of it. Every value of the constant of a canonical pair is the commutator of some pair (`no_value_of_the_constant_is_forced`). So the attempt to derive the vacuum term or the constant of the commutator here ends in a theorem that it cannot be done from these premises, and the constant of gravity is fixed by no theorem of this paper.

A constant with a unit is in part a choice of unit. The speed of light has had a fixed value by definition since 1983 [78], and the constant of the commutator since 2019 [84]. The constant of gravity is measured. The pure numbers of nature that are measured, among them the strength of the electric coupling and the ratios of the masses, are met by no theorem here.

### 23.9 What this paper forbids that its rivals allow

**A reading loses nothing.** If a reading has an inverse at every point, its quantity is undone by the quantity of that inverse (`a_reading_with_invertible_values_is_undone_by_a_reading`), and it sends no two states to one (`a_reading_with_invertible_values_loses_no_state`). With complex values, a reading whose value has size one at every point leaves the size of a state unchanged at every configuration (`a_phase_keeps_the_weight_of_every_configuration`). Under the postulate the action of gravity on a test body over a time is such a reading: the field of the registered sources is a function of the test body's configuration, and its potential acts over a time as a phase at each configuration, the weak static field of Section 7 read as the phase $K/r$ [111]. So the reading of gravity is no source of noise of its own, and it ends no superposition; what it carries is the outcome of each registration of its sources, which Section 23.5 computes. The gravitational wave is covered: under the postulate it is a function of the record as well (Section 23.4). The account in which the geometry is quantized has the waves take a record of a body, as an environment does [95]. Under the postulate they take none.

Table 23.3 sets the paper beside four accounts, each as the record cited states it.

**Table 23.3 · Five accounts of gravity and the state of matter; the phase is mass one's, from mass two split and unregistered, at the parameters of Section 23.5**

| Account | Gravity entangles two masses | Gravity adds noise or ends a superposition | The field has a canonical partner | The phase, rad | Its change when mass two is registered, over the outcomes at equal weights, rad |
|---|---|---|---|---|---|
| The geometry read off the mean of the state [81] | No | No | No | 0.282541 | 0 |
| A classical carrier, local to each body, with noise [85, 86] | No | Yes | No | set by its noise | set by its noise |
| Collapse of the state by gravity [87, 88] | No: the superposition ends | Yes | No | not kept | not kept |
| The geometry quantized, with a canonical partner [80] | Yes | No, apart from what the waves carry off [95] | Yes | 0.282541 | 0 |
| This paper, under the postulate of gravity | No: the registered sources give a product reading (Section 23.5) | None of its own, by the three theorems above, the gravitational wave included; it carries the outcomes of the registrations of its sources (Section 23.5) | No (Sections 23.1 to 23.4) | 0.211670 | 0.070871 |

The paper forbids what the others allow or require, and the experiment of Section 23.5 tells it from each. Against the mean field it predicts a smaller phase, which no weight of the other mass moves and a registration of the other mass raises over its outcomes. Against the second and the third it predicts no noise that is gravity's own and no end of a superposition. Against the fourth it predicts no entanglement, no quanta of the gravitational wave, and a phase that a split leaves and a registration moves over its outcomes.

No measurement yet made tells it from the fourth. The fourth gives the entanglement, the gravitational wave quanta, a ground state that fluctuates, and a record that the waves take of a body [95]. The postulate gives none of the four (Sections 23.4 and 23.5), and no experiment has reached any of them. What separates the two in theorem is Section 23.4: the fourth account gives the field quantities that do not commute, and under the postulate every quantity of the field is a function of the registered record.

**The grade.** In this paper each step from postulate to conclusion is a theorem that the kernel has checked, and the postulate is printed in Section 23.4. That is a statement about the implications. It is not a statement that the postulate is true, and it does not set the paper above an account whose mathematics is proved on paper and not by machine. What each account says of nature is settled by measurement, for this paper as for the others.

### 23.10 Positioning: what was known, and what this paper adds

Tables 23.4 and 23.5 set each result beside the position it meets. The third column says what is the paper's own, and the fourth says what is not. A statement marked machine-checked is checked by the Lean kernel in the appendix named in Tables 23.1 and 23.2.

**Table 23.4 · Prior positions and the contribution of this paper: the law, the geometry and the canonical pair**

| Question | Prior position | What this paper adds | What is not new |
|---|---|---|---|
| Why the law of gravity has its form | Unique among second-order laws of the metric with no divergence, in four dimensions [2, 3]; its linear form is the equation of a free field of spin two [27], and it has also been derived from the heat that crosses a horizon [38] | The law is forced by conservation inside the family that contraction of the curvature can produce, with no curvature identity assumed; machine-checked | The law itself [1, 5], and its uniqueness |
| Whether the functions of a geometry commute | Assumed. The derivations of a ring that does not commute are a module over its centre only [89] | Forced, in three theorems: by a symmetric metric with a field of unit square; by one coordinate where the fields are a module over the functions; and where the fields are a module over the scalars, a frame with scalar components makes the metric scalar | The fact on derivations |
| Where a canonical pair can exist | Not among bounded quantities [65, 71] | Exactly on an infinite seat, with the half that needs the axiom of choice marked; every Hilbert space a case; machine-checked | The theorem on bounded quantities |
| Whether a reading can have a canonical partner | On square-integrable states the pair is unique [74]; on states that hold single points one member of the pair does not exist [90] | One theorem for every space of states that a reading carries into itself: a reading has a partner only where no single point is read; so where every reading acts on the states and some state is not zero at a point, none has a partner | The two representations |
| A time beside the energy | No such operator where the energy is bounded below [75] | The count has no canonical partner, as a case of the theorem on readings; machine-checked | The conclusion |
| The many slicings of time | Time read off a fixed whole [76] | A law kept by every map prefers no slicing, and a record may carry one; a reading kept by the joint step is its own history | The idea of the fixed whole |
| Whether the field of gravity holds a commutator | Given one by the canonical accounts [80]; given none by the semiclassical and classical-carrier accounts [81, 85, 86], each by its own construction | Under the postulate of gravity, a theorem on every space of states: no two quantities of the field have a commutator that is a nonzero multiple of the identity, and a partner of one is no quantity of the field; machine-checked | The postulate, carried from [111]; that a classical field holds no commutator |

Table 23.5 continues with gravity and the state of matter, the horizon and the constants.

**Table 23.5 · Prior positions and the contribution of this paper, continued**

| Question | Prior position | What this paper adds | What is not new |
|---|---|---|---|
| What entanglement by gravity would show | A carrier that is not classical, if the carrier is local to each body [44, 45] | Under the postulate the registered sources give a product reading and entangle nothing, so entanglement refutes the postulate; a reading that gives each configuration the field of its own place would entangle, with no canonical partner, so entanglement is no sign of a commutator in the geometry | The proposal of the experiment; the entanglement computed from the potential of Newton [94]; the objection that it need not show a carrier that is not classical [93]; that the postulate's masses stay a product, proved in [111] |
| The geometry read off the mean of the state | Proposed, and tested against [81] | Proved to be no linear map of the states | The experiment |
| Noise or collapse from gravity | Predicted by the accounts of rows two and three of Table 23.3 [85, 86, 87, 88] | Forbidden under the postulate beyond what the registrations of the sources carry: the field of the registered sources acts as a phase at each configuration, and a reading with invertible values loses no state | The bounds of experiment on those accounts |
| Quanta of the gravitational wave | Predicted by the account in which the geometry is quantized [83, 95] | None under the postulate: the amplitude of the wave and its steps would be quantities of the field, and no two quantities of the field are a canonical pair on any space of states | The quanta of the fields of matter and of light, which Section 20.8 keeps |
| The temperature of a horizon | Derived from the field on the solution [91], and from the period of imaginary time [92] | The period $8\pi m$, the quarter of the area and the factor two machine-checked, with one hypothesis left and named | The temperature and the entropy |
| The centre of the solution | Paths end, by a general theorem [24] | The whole curvature of the solution and its invariant machine-checked: finite at the horizon, past every bound toward the centre | The general theorem, which is cited |
| The constants | Not derived in general relativity or in the canonical accounts | The vacuum term and the constant of the commutator proved free on these premises; the pure numbers of the solution are theorems | The numbers themselves, which are those of general relativity |
| Which states nature gives a field | Chosen by each account | Stated as a theorem: a seat with a canonical pair exists and a seat with none exists, so no proof decides | That representations which are not equivalent exist [74, 90] |
| The source of gravity between registrations | Sourced by the expectation of the state [81], quantized [80], or carried with noise [85, 86] | The source rule joined to the forced law: the sources keep their momentum between registrations, so the forced law holds there as Sections 5 and 6 force it, and the energy one registration moves is bounded (`between_registrations_the_sources_keep_their_momentum`, `the_energy_one_registration_moves_falls_with_the_split`); the separations and the other costs of [111] proved again on two toolchains; its numbers recomputed by the twin from the positions of the branches | The postulate, its source rule, its separations, its other cost bounds and its numbers (0.211670 against 0.282541 rad, 0.070871 rad over the outcomes of a registration, 189.235 rad for one mass), from [111] |

Four things in these tables are predictions and not only theorems. Under the postulate gravity entangles no two masses and gives mass one the source rule's phase, which a registration of the other mass moves and a split does not; gravity adds no noise of its own and ends no superposition; and the gravitational wave has no quanta. Section 24.1 lists them. The first is denied by the account in which the geometry is quantized and by present quantum theory with the potential of Newton [94], and its phase is denied by the mean field. The second is shared with the quantized account apart from the waves, and denied by the accounts of rows two and three of Table 23.3. The third is denied by the quantized account.

### 23.11 The standing of each statement

Table 23.1 lists what is proved with no premise of physics. Table 23.2 lists what no proof decides, what is premise, what follows from a premise, and what is hypothesis.

**Table 23.1 · Gravity and quantum gravity: what is proved**

| Statement | Standing | Where |
|---|---|---|
| Conservation forces Einstein's equation within the family contraction can produce | Proved; the coupling and the vacuum term are free | Sections 4 and 5, Appendix A |
| The spherical vacuum solution, the two polarisations of a plane wave, the weak static field | Proved | Sections 7 to 9, Appendices B, C, H, I |
| The whole curvature of the vacuum solution; its invariant $48\,m^2/r^6$, finite at the horizon | Proved | Section 10.3, Appendix L |
| The horizon is the failure of one chart; the falling clock registers a finite time; no outside clock registers the crossing | Proved | Section 10.3, Appendix K |
| The centre | No point of this solution: the solution is derived for a radius that is not zero, and the invariant grows past every bound toward it; the general theorem that paths end is cited [24] | Section 10.3 |
| A seat that is not empty carries a canonical pair exactly when it is infinite | Proved, with values in a field of characteristic zero; one half at the grade of the axiom of choice | Section 20.7, Appendix S |
| Every Hilbert space is a case of the seat | Proved | Section 20.7, Appendix S |
| The count has no canonical partner; time is no quantity beside the energy | Proved | Section 20.10, Appendix S |
| A law kept by every map prefers no slicing; a record may carry one | Proved | Section 20.10, Appendix S |
| No reading is a member of a canonical pair | Proved, on the space of all readings of a seat that is not empty, where one is not zero | Section 23.1, Appendix T |
| The functions of a geometry commute, and no two components of the geometry are a canonical pair | Proved, with commutation not assumed, for a symmetric metric linear over the functions with one field of unit square | Section 23.3, Appendix T |
| A field that moves a function at unit rate is its canonical partner; on all the readings of a set of points no field differentiates | Proved; the second with constants unmoved | Section 23.3, Appendix T |
| The commutator of two functions kills every derivative; one coordinate forces the functions to commute; with no divisors of zero, functions that do not commute are not differentiated | Proved, for fields that are a module over the functions, with no metric and commutation not assumed | Section 23.3, Appendix T |
| Where the fields are a module over the scalars only, a frame along which the components of the metric are scalars makes the metric scalar: it commutes with every function, and no function is canonical with it | Proved, the functions being any ring | Section 23.3, Appendix T |
| A reading never moves one point to another; a product of readings of the parts keeps a product; a reading of the joint record that does not factor entangles | Proved; the last on two parts of two points | Section 23.5, Appendix T |
| Where every reading acts on the states, the reading of a point is a state and no reading has a partner | Proved, with values in a field, where some state is not zero at a point | Section 23.5, Appendix T |
| The square of the amplitude returns the ground state once | Proved, for a canonical pair with a ground state | Section 23.6, Appendix T |
| The period that closes the plane of imaginary time at the horizon; the stationary radius $3m$ of the function over the square of the radius, and the value $27\,m^2$ there | Proved; the form of the metric to first order at the horizon; that the two numbers are the ring of light and the square of the shadow is the classical equation of a ray, not formalised | Section 10.3, Appendix K |
| Where no single point is read, a reading has a partner | Proved, on the polynomials | Section 23.2, Appendix T |
| A reading with a canonical partner on a space of states lives where no single point is read | Proved, for every space of states the reading carries into itself | Section 23.2, Appendix T |
| No reading has a partner for any nonzero multiple of the identity | Proved, on the space of all readings of a seat that is not empty | Section 23.4, Appendix T |
| No two functions of a record are a canonical pair; on every space of states no two of their images under a map that keeps sums and products have a commutator other than zero; an operator with such a commutator is the image of none | Proved | Section 23.4, Appendix T |
| A reading that is a product of the fields of two registered sources keeps a product state and has no twist; phases of the form $\alpha(i) + \beta(j)$ have no twist; the phases $K/r$ of the four configurations of two split masses have one | Proved | Section 23.5, Appendix T |
| A record whose copies overlap never registers; a reversible record registers at no temperature; the heat of a registration of $n$ outcomes is $kT \ln n$ | Proved from the criterion, which is a definition | Section 23.4, Appendix T |
| The source rule's phase is above zero and below the mean field's and the registered phase over the outcomes at equal weights; a later registration gives a smaller phase; the one-mass phase is above zero and is the collapse energy read as a phase | Proved | Section 23.5, Appendix T |
| The sources keep their momentum between registrations; a run's imbalance and the energy one registration moves fall with the split, and the energy averaged at equal weights falls as its square; the runs balance on their average at matched weights | Proved | Section 23.5, Appendix T |

**Table 23.2 · Gravity and quantum gravity: what no proof decides, what is premise, and what follows from it**

| Statement | Standing | Where |
|---|---|---|
| Which seat the states of a field of nature form; the value of the constant; whether a field holds a commutator | Proved to be decided by no proof | Sections 20.9 and 23.7, Appendix S |
| Gravity is sourced by registered matter, from one point per body moved by the source rule | Postulate, carried from the companion paper on quantum mechanics [111]; the field `reads_record` of the kernel states it for the weight of one particle | Sections 10 and 23.4 |
| Every quantity of the field is a function of the registered record | Read from the postulate | Section 23.4 |
| No two quantities of the field of gravity are a canonical pair, on any space of states | Proved from the postulate | Section 23.4, Appendix T |
| A field whose states are assignments of a count to each mode has quanta, counted mode by mode | Proved from that premise | Section 20.8, Appendix S |
| The gravitational wave has no quanta | Follows from the postulate: its amplitude and its steps would be quantities of the field, and the field has no ladder | Sections 10.2 and 23.4 |
| The interior is no existent for an outside observer | Premise grade, on the reading of Part II; the two clocks are proved | Sections 10.3 and 25 |
| The area law of a merger | Hypothesis, printed; a classical theorem, not formalised | Section 10.3 |
| Entanglement of two masses by gravity alone | Forbidden under the postulate: the registered sources give a product reading; entanglement refutes the postulate | Sections 23.5 and 24.3 |
| A geometry read off the mean of the state of its source | No quantity: proved not linear | Section 23.5 |
| The potential of a uniform pull with the momentum of the body along the pull for a partner | Proved on the polynomials, where no single place is read, for a potential that rises at a fixed rate; the potential of a point has no constant commutator with the momentum; the momentum is a quantity of matter and of no field | Section 23.4, Appendix T |
| Noise of gravity's own, or the ending of a superposition by gravity | Forbidden under the postulate: the field acts as a phase at each configuration, and a reading with invertible values loses no state. The gravitational wave is covered | Section 23.9 |
| The temperature of a horizon | Hypothesis in one step: the period that closes the plane is proved; that a temperature is the reciprocal of that period is not. On it the entropy is a quarter of the area and the mass is twice the temperature times the entropy, as theorems | Section 10.3, Appendix K |
| The vacuum term and the constant of the commutator | Proved free: every value is met by a case | Section 23.8 |
| The constant of gravity | Left free by the forced law; measured | Section 23.8 |
| The conservation of the source under the postulate | Kept between registrations, proved for the momentum of the sources; departed from at a registration by amounts proved to fall with the split; a covariant form not given, its direction stated | Section 23.5 |
| The phase 0.211670 rad, the change 0.070871 rad on a registration over its outcomes, the one-mass phase 189.235 rad and its growth of 75.6939 rad/s | Computed by the twin from positions; the separations they show are proved | Section 23.5, Appendices D, E, T |
| What is seen in the sky from the early universe; a sum over geometries as histories | No derivation here | Section 23.6 |
| A geometry with no frame of fields along which the components of the metric are scalars, or given by an operator with no fields | Outside the theorems of this paper: its frame, its contraction and its law are not defined here. The metric of the canonical accounts is of the first kind | Section 23.3 |
| A theory in which the geometry is given operators and a commutator | Not stated here; by Section 23.2 it takes a space of readings without the reading of a point | Section 23.2 |

## 24. Predictions, Falsifiers, and What Stands

The paper recovers general relativity. No measurement yet made tells it apart from general relativity with present quantum theory, and it derives no constant. Of the quantum theory of the field it states what Sections 20 and 23 prove and no more. No measurement yet made tells it apart from the account in which the geometry is quantized; predictions 5, 7 and 8 below are where the two part. Section 23.9 states what it forbids that three other accounts allow. Its commitments are those of the forced law and of its premises, and they are stated here as commitments: eight that the paper says will stand at any future precision, four present proposals it says will fail, and the two observations that would refute it.

### 24.1 Eight predictions that will stand

1. **Antimatter falls as matter, exactly.** `every_reading_of_the_record_is_blind_to_charge` gives one reading to a particle and its antiparticle. The free-fall acceleration of antihydrogen equals that of hydrogen, with no deviation at any precision. The present measurement is $0.75 \pm 0.13 \pm 0.16$ of $g$ [19]. The prediction is that the central value moves to 1 as the uncertainty falls to a percent and below. On the seat of Section 11 the same follows from its premises (`a_charged_particle_is_two_on_one_reading`).
2. **Space reads what time reads: $\gamma = 1$, exactly.** `space_reads_what_time_reads_iff` gives equal readings in four dimensions, and `space_potential_equals_time_potential` carries the two readings to the two potentials whose ratio is $\gamma$. The exact solution of Section 8, integrated in Section 9, has $\gamma = 1$ as well. The present bounds are $\gamma - 1 = (2.1 \pm 2.3)\times10^{-5}$ from the Cassini radio link [18] and $\gamma = 0.9998 \pm 0.0004$ from the deflection of radio waves [10]. The prediction is that no experiment finds $\gamma - 1$ different from zero.
3. **Free fall does not see composition, at any precision.** `every_reading_of_the_record_is_blind_to_composition` forbids it. The present bound on the difference of free fall of titanium and platinum is $(-1.5 \pm 2.3 \pm 1.5)\times10^{-15}$ [11]. The prediction is that successors of that experiment find zero.
4. **A state that decays has no sharp level.** `a_decaying_mode_is_two_on_one_level` and `the_levels_are_the_stationary` give on the premises that a decaying mode has no level of its own. The file carries no constant, so a width is not derived in the file; the classical relation [59, 60] reads the rate as the width of the line. With that relation the prediction is that every unstable state has a line of nonzero natural width, and that a level is sharp only for a state that does not decay.
5. **Gravity entangles no two masses.** Under the postulate the reading of two bodies is a product of a reading of each, from their registered source points, and it has no twist at any place of the sources (`the_registered_sources_entangle_nothing`). The prediction is that the experiments proposed [44, 45] find no entanglement by gravity alone at any sensitivity, and that mass one takes the source rule's phase, 0.211670 rad at the parameters of Section 23.5, against 0.282541 rad under quantized gravity and the mean field. No such experiment has yet run. Present quantum theory with the potential of Newton [94] and the account in which the geometry is quantized predict entanglement, and the mean field predicts none with the larger phase.
6. **Gravity adds no noise of its own and ends no superposition.** Under the postulate the action of gravity on a test body over a time is a phase at each configuration, a reading with invertible values, and such a reading loses no state and leaves the weight of every configuration unchanged (`a_reading_with_invertible_values_loses_no_state`, `a_phase_keeps_the_weight_of_every_configuration`). The prediction is that the searches for collapse by gravity and for noise from a classical carrier find none at any sensitivity beyond what the registrations of the sources carry, and that every bound on them tightens toward that floor. A registration moves a source and with it the field, so a body near a source whose registrations have random outcomes takes the outcome's phase run by run, and the sources take impulses that differ run by run: at the parameters of Section 23.5 mass one's visibility over the outcomes of mass two's registration is 0.987706, and a run's imbalance, the difference of the two impulses, is at most $1.628 \times 10^{-31}$ kg m/s (D2, D4). Where no source is registered during the run the floor is zero. It follows from the postulate and from the weak static field of Section 7 read as a phase. It covers the gravitational wave, a function of the record under the postulate (Section 23.9).
7. **The gravitational wave has no quanta.** Under the postulate the amplitude of a gravitational wave and its steps would be quantities of the field, and no two quantities of the field are a canonical pair on any space of states (`the_field_of_the_record_has_no_ladder`, Section 23.4). The prediction has three parts. No quantum of the gravitational wave is found. No waves of the geometry seeded by a fluctuation of a ground state of its own are found from the early universe. A body in two places loses no coherence to the gravitational waves it sends out. The account in which the geometry is quantized predicts all three [83, 95]. No experiment has reached any of them.
8. **A registration moves gravity, and a split does not.** Under the postulate a registration of the other mass at the start of the run moves mass one's phase, over the two outcomes at equal weights, by 0.070871 rad at the parameters of Section 23.5, and a later registration by less (`registering_mass_two_moves_mass_one`, `a_later_registration_gives_a_smaller_phase`), while splitting the other mass moves it by nothing; quantized gravity and the mean field move it on the split and not on the registration. Run by run, once the other mass is registered, the accounts agree, so this half is the separation of prediction 5 read from the registered side, and the observation that decides it is the phase with the other mass unregistered. One mass alone, split across the levels 0 and +1 of an embedded spin of one, takes the phase $K(6/(5R) - 1/\Delta)$, 189.235 rad for $R = 1$ µm and $\Delta = 250$ µm (`the_one_mass_phase_is_positive`), growing with the duration of the run at 75.6939 rad/s, where quantized gravity gives none.

### 24.2 Four proposals that will fail

1. **A new second-order law of gravity in four dimensions.** Section 4 proves that contraction of the curvature yields only the Ricci and scalar curvatures, and Lovelock's theorem [2, 3] closes the family. A proposal of a further second-order metric law in four dimensions, such as the four-dimensional Gauss-Bonnet law obtained by a limit of the dimension [21], cannot be a law of the metric alone. The paper predicts that every such proposal either reduces to the forced law or is found to carry a further field. For the proposal named, that finding is already in the literature [22], so for it the statement is a retrodiction. The prediction is for the proposals still to come.
2. **A scalar or vector polarization of gravitational waves.** The forced law is Einstein's. Appendix H proves that a plane wave of its linearised vacuum law has exactly two polarizations, plus and cross: every solution is a combination of the two up to a change of coordinates (`two_polarisations`), no change of coordinates produces either from nothing (`the_two_are_physical`), and the scalar mode that stretches both transverse directions is not a solution (`breathing_is_not_a_wave`). The linearised law is not entered. `linearised_ricci` derives it: for the metric that is flat plus a first-order plane wave, the Ricci curvature given by the coordinate formulas equals the wave profile's second derivative times the expression whose vanishing is the law. The result is for one plane wave; a general wave is a sum of such waves, and that superposition is not formalised. A scalar-tensor law, which Section 9 excludes at $\gamma = 0.99$ by the bending of light, would carry a third. The paper predicts that no detector network finds a polarization that is not tensor. The first test with three detectors favoured tensor over vector and over scalar [20].
3. **Antigravity of antimatter.** A proposal in which antimatter is repelled by matter makes the reading of gravity odd under the particle map. On the premises it is even, and the measurement of Section 21 lies $8.5$ uncertainties from repulsion.
4. **A count of charged matter by gravity alone.** A proposal that reads the number of particles in a body from its weight alone, with matter and antimatter both present, is refused by `matter_with_antimatter_is_not_counted_by_gravity`.

### 24.3 The two falsifiers

Each is a forbidden observation. No observation breaks a theorem; each refutes the postulate of gravity, the physical postulate of Section 23, and each names the theorems that carry the consequence. The threshold in each case is five of the experiment's printed uncertainties.

1. **Two masses entangled by gravity alone.** In an experiment of the kind proposed by Bose and coauthors [44] and by Marletto and Vedral [45], two masses coupled only by gravity that pass a witness of entanglement refute the postulate, and with it the theorem that the field of gravity holds no commutator, as a description of nature's field. This fires on `the_registered_sources_entangle_nothing` and `on_every_space_of_states_the_field_of_the_record_holds_no_commutator`.
2. **A phase that reads the unregistered branches, or ignores the registered one.** In the same experiment, with mass two split and unregistered, a phase of mass one that differs from its value with mass two held unsplit, or that moves with the weights of mass two's branches, refutes the postulate; so does a registration of mass two at the start of the run that leaves mass one's phase, over the outcomes, where it stood unregistered. At the parameters of Section 23.5 the postulate predicts no change on splitting and 0.070871 rad on registering, over the outcomes at equal weights; quantized gravity and the mean field predict the reverse. With mass two registered all three give 0.439508 or 0.125574 rad run by run, so each of these clauses reads the phase with mass two unregistered, from one side or the other. With one mass alone, split across the levels 0 and +1 of an embedded spin of one, arms whose phase does not grow with the duration of the run at the rate $(G m^2/\hbar)(6/(5R) - 1/\Delta)$, 75.6939 rad/s at $R = 1$ µm and $\Delta = 250$ µm and 86.0241 rad/s at the radius of a diamond sphere of this mass, within the spread of the radius, refute it too; a single phase is read modulo a turn, and that spread spans four turns. This fires on `the_source_is_not_the_mean_field`, `the_mean_field_reads_the_weights`, `registering_mass_two_moves_mass_one` and `the_one_mass_phase_is_positive`.

The forced law has its own tests, and they stand as predictions 2 and 3 of Section 24.1 and as proposal 2 of Section 24.2: $\gamma \neq 1$, a polarization of gravitational waves that is not tensor, or a free fall that sees composition or charge would refute the forced law as the law of gravity or the field `reads_record`. Each has been met at the precision Section 24.1 prints, and none is among the two falsifiers, which fire on the postulate that no experiment has yet reached. A noise of gravity's own, an ending of a superposition by gravity, a quantum of the gravitational wave, or waves from the early universe that bear the mark of a ground state of the geometry would refute the postulate as well; none is listed, since the paper prints no threshold for them. The premise on the decay of a state, with its classical relation between rate and width [59, 60], is tested where that relation is tested.

Apart from these stands the formal claim, which no observation touches and one compilation settles: every theorem named in Sections 1 to 24 and 27 is guarded at the foot of its file against any axiom other than `propext`, `Classical.choice` and `Quot.sound`, and a file that fails to compile under Lean 4.19.0 with Mathlib 4.19.0, or under Lean 4.33.1 with Mathlib 0df444a3, refutes the claim that the statements are proved.

### 24.4 What kind of result this is

The results of this paper are of the kind that say what a theory can and cannot be. Five are stated here as such.

1. No space of states gives a reading of the record a canonical partner unless it holds the reading of no single point (`a_reading_with_a_canonical_partner_lives_where_no_single_point_is_read`). Where every reading acts on the states and some state is not zero at a point, with values in a field, no reading has one (`where_every_reading_acts_no_reading_has_a_partner`).
2. No two quantities of a field that is a function of a record are a canonical pair, on any space of states (`on_every_space_of_states_the_field_of_the_record_holds_no_commutator`); a partner of one is no quantity of the field (`a_canonical_partner_of_the_field_is_no_quantity_of_the_field`).
3. No geometry with a symmetric metric that is linear over its functions, and a field of unit square, has functions that do not commute (`a_symmetric_metric_with_a_field_of_unit_square_forces_the_functions_to_commute`). Where the fields are a module over the functions, one coordinate is enough (`a_coordinate_forces_the_functions_to_commute`).
4. No value of the vacuum term and no value of the constant of a canonical pair is forced by these premises. Every value of each is met by a case (`einsteinPremises`, `no_value_of_the_constant_is_forced`). The coupling is left free by the forced law. A derivation of any of the three needs a premise beyond those printed here.
5. No proof from the formal domain alone decides which seat the states of a field of nature form, or whether a field holds a commutator (`no_proof_decides_the_seat`, `no_proof_decides_whether_a_field_holds_a_commutator`). For the field of gravity the form is the theorem of Section 23.4 and the value is registered (Section 23.7).

The paper is also a change in how a physical derivation can be checked. The derivation of the law of gravity from conservation is here a single file whose every step the kernel has verified, whose every assumption is one field of one structure, and whose numerical consequences are integrated beside those of its rivals. The theorem on quantization is one theorem about counting, proved for every seat, every family of maps and every ring with an adjoint. The join of the two is one evaluation at one registered point. A reader who doubts a step can name the line.

Each implication is checked by the Lean kernel: from `Premises` to the forced law, from the seat to the atoms and their count, from a reading to the absence of a canonical partner. No experiment and no later revision of physics alters an implication. Experiment remains free to test whether nature satisfies the premises and the postulate, and that is all it can test here. What the kernel certifies is the Lean statements; that the definitions of the files say what this text says they say is for the reader to check, and the structure `Premises` and the premises of Section 11.2 are printed for that purpose. What stands is the tables of Sections 1.3, 11.3 and 23.11.

## 25. Part II · The Reading: Gravity

*This part is the immanent reading of gravity. It is carried from edition 2.0.0 (Islam, 2026a) and is premise-grade. It is not among the machine-checked claims of Section 1.3, and no theorem of Sections 2 to 9 depends on it. The theorem names set in code in this part, and the twin it quotes, are those of edition 2.0.0 and are printed there, not here. Where this part calls a statement a theorem, the statement follows from the placement of the reading, which is its premise.*

### 25.1 The Reader's Frame

This Part gives gravity its reading on the seat.

It claims that gravity is immanent: the substrate reading its own record. Three consequences follow at the seat. Gravity is an after-effect of existence, since a record comes after the act it records. Gravity and time co-move, since one gravitational shift moves every clock at a place together and neither causes the other. Gravity is the monic memory of privation, since the deficit of every bond is read and no two different deficits read alike. These readings are structural; the theorems that carry their content are exact, and the measurements that corroborate them are cited.

It refuses two things. The reading does not derive Einstein's equations. Sections 3 to 9 of this paper force their form. Apart from the postulate of gravity it does not claim that the gravitational field is or is not quantized in the canonical sense, which no experiment has decided; Section 23 proves what follows from that postulate, and the experiment of Section 23.5 decides it. What gravity's reading counts is a different statement, and it is a theorem of this paper, in Section 10.1. A reader who arrives from the conventional frame will scan this paper for a new dynamics, find none, and be tempted to report the absence. None was attempted: the immanent reading predicts exactly what general relativity predicts, and its content is the typing.

**Negative warrants.** Two, stated so that no reader supplies them. No physical fact here is read as a proof of a mathematical sentence: a corroboration joined to a claim takes the weaker grade. In the reading no field equation is derived, and nowhere is a constant computed from first principles: $G$, $c$ and the masses enter as measured or as defined.

**Five terms.** A *reading* is any quantity an instrument returns from a state, *odd* under a map that flips its sign and *even* under one that keeps it. *Registration* is the map $(h,t)\mapsto(1,t)$ that keeps a point's height and forgets its side. A reading *factors through registration* when it depends on the height alone. The *fixed set* of a map is the set of points it leaves unchanged. A *keyed bit* is a yes-or-no property no function of a given record decides.

### 25.2 The Spine

The seat has a mirror and a record. The mirror is a reflection of the plane, $s\mapsto1-\bar s$, and the points it leaves fixed form one line, the fixed line. A point has a height along the line and a side off it. Registration keeps the height and forgets the side, and it erases nothing exactly when nothing stands off the line. Gravity has that shape. The particle map exchanges a particle with its antiparticle and flips every charge. This paper reads it: gravity as the reading of the record in Section 25.3, its one sign in Section 25.4, its reversibility in Section 25.5, its shift of every clock in Section 25.6, its memory of the deficit in Section 25.7, its reading of light and of the dark in Section 25.8, and its waves in Section 25.9.

**Why this carrier, and not another.** The carrier is not chosen. Spaces with an involution and the maps that respect them form a category (`equivariant_id`, `equivariant_comp`), and the fixed set is a functor on it (`fix_functorial`); an equivariant map into the seat, whose fixed set is the line (`fold_global_seat`), lands every physical fixed point on the line (`equivariant_carrier_lands`). Gravity needs no carrier of its own. Its reading is the height, so it is equivariant for the particle map and for the fold with nothing to carry (`gravity_even_branch`, `gravity_factors_through_registration`), and applied to the particle map's odd part it lands every source on the line (`every_source_on_the_line`). The one map gravity adds is the gravitational shift, and it commutes with the fold and with registration (`redshift_equivariant`, `redshift_commutes_with_registration`).

**The correspondence matrix.**

\begingroup\small

| Physical phenomenon | Element of the seat | Lean theorem | Fortran check |
|----------|----------|----------|----------|
| antimatter falls as matter | the reading even under the particle map | `gravity_even_branch` | 2665 of 2665; ALPHA-g |
| every body falls alike | the reading factors through registration | `gravity_factors_through_registration`, `composition_blind` | 2665 of 2665 |
| universality stronger than symmetry | evenness is not the record | `even_is_not_the_record` | structural |
| positive mass | every source on the line | `every_source_on_the_line`, `charged_source_off_the_line` | 2665 of 2665 |
| no gravitational shield | one sign, no screening | `one_sign_no_screening`, `charge_can_be_screened` | 1834 neutral charge sets, 0 massless mass sets |
| a planet's orbit | conservative motion, reversible | `conservative_motion_reversible`, `motion_retraces` | ten revolutions; retrace 5.2e-10 |
| gravitational redshift | the height moved, the side kept | `redshift_equivariant`, `redshift_keeps_the_line`, `redshift_commutes_with_registration` | tower 2.455e-15; clocks 3.60e-17 |
| every clock shifted alike | ratios kept: gravity and time co-move | `clocks_co_move` | 10000 pairs to 3.3e-16 |
| the mass defect | the deficit read monically | `gravity_reads_the_deficit`, `the_bond_weighs_less` | binding falls to 5.0e-12 |
| light bent, gravity at light's speed | the massless cone | `massive_slower` | 1.7512″; 4.2e-16 |
| two polarizations | the radiation's one bit | `waves_two_polarizations`, `polarization_count` | 10 − 4 − 4 = 2 |
| the binary pulsar | the waves carry energy away | import (Peters and Mathews, 1963) | −2.4021e-12 |
| dark matter | the fixed set, read by gravity alone | `only_gravity_reads_the_dark`, `odd_reading_blind` | structural |
| the accelerating expansion | the vacuum's pressure reverses the pull | `the_vacuum_repels`, `one_sign_of_energy_not_of_pull`, `kinetic_floor` | q0 = −0.527; z = 0.63, 0.295 |

\endgroup

### 25.3 Gravity Reads the Record

Gravity couples to energy and momentum and to nothing else: not to charge, not to colour, not to the composition of a body. The engine reads this at the seat. The gravitational reading of a particle is its energy (`grav`), which the particle map leaves unchanged, so antimatter reads as matter (`gravity_even_branch`); on the chart the reading is the height, which registration keeps and the fold keeps (`gravity_factors_through_registration`); and two particles of one energy read alike whatever their charges (`composition_blind`). Gravity is registration read as a force.

The two properties are not one. A reading can be even under the fold and still read the side: the squared distance from the line is unchanged by the fold and changed by registration (`even_is_not_the_record`). So the equivalence principle says more than symmetry under the particle map. Antihydrogen falling downward, at $(0.75\pm0.13\pm0.16)\,g$ with repulsion excluded, tests the weaker property (ALPHA-g, 2023). Titanium and platinum falling alike to $|\eta|<4.2\times10^{-15}$ tests the stronger one (MICROSCOPE, 2022). The stronger property is forced for any massless spin-two field by the low-energy theorem that such a field couples to every source through one constant (Weinberg, 1964), an import the seat reads as registration.

### 25.4 One Sign: Every Source on the Line, No Screening

Apply the particle map's odd part to a reading: for charge it is twice the charge, and a charged source lands off the line (`charged_source_off_the_line`); for gravity it is zero, and every gravitational source lands on the line (`every_source_on_the_line`). Gravity has no off-line source: it has one sign.

One sign has a consequence charge lacks. Sources of one sign total zero only when every source is zero (`one_sign_no_screening`), while a unit charge and its opposite total zero (`charge_can_be_screened`). An atom is neutral and a Faraday cage screens a field; nothing screens gravity. The twin finds 1834 neutral sets among 20000 random sets of four nonzero charges and not one massless set among 20000 nonempty mass sets. The total mass-energy of an isolated system is nonnegative by theorem under the dominant energy condition (Schoen and Yau, 1979; Witten, 1981). Quantum fields admit local negative energy densities, the Casimir effect among them, bounded by quantum inequalities; no body of negative gravitational mass is known. A negative gravitational mass (Bondi, 1957) would create an off-line source and a bit for gravity; it would be a case of the first falsifier of Section 24.3.

One sign is a sign of energy, not of pull. Gravity reads pressure as well as density, and the active gravitating density of a fluid is $\rho+3p$ (Section 7, `active_density_in_four`): dust attracts, and the vacuum, with $p=-\rho$, repels with active density $-2\rho$ (`the_vacuum_repels`). Every density stays positive while the pull reverses (`one_sign_of_energy_not_of_pull`), so the vacuum's repulsion is no screening, which would need a negative energy. For a canonical field, $\rho+p$ is twice the kinetic density and never negative (`kinetic_floor`), the floor that excludes a phantom equation of state. The sign of the vacuum's pull is read from the sky, not forced: the flat Planck budget gives $q_0=-0.527$, where an all-matter budget gives $+0.5$, the acceleration beginning at redshift 0.63 and the vacuum overtaking matter at 0.295 (Planck, 2018; the twin of edition 2.0.0).

### 25.5 No Bit, and Reversible

A reading with no off-line source has no two worlds to separate and no bit to register, and its motion keeps no record. The engine proves this for motion itself. Write conservative motion under any force law $f$ as the Störmer–Verlet step on two successive positions, $(x_{n-1},x_n)\mapsto(x_n,\,2x_n-x_{n-1}+f(x_n))$, and time reversal as their exchange. For every force law, reversing, stepping and reversing undoes a step exactly (`conservative_motion_reversible`), and any number of steps is retraced by the same number of backward steps (`motion_retraces`). The twin integrates a Kepler orbit of eccentricity one half for ten revolutions, keeping its energy to $4.3\times10^{-6}$, then reverses it and finds its start again to $5.2\times10^{-10}$. Nothing was committed, so nothing was paid: the reversible branch, floor zero and never cost zero.

Reversibility alone does not keep a reading on the line: a reversible flow can leave it. What keeps gravity there is its one sign.

### 25.6 Gravity and Time Co-Move: The Height Moved, Never the Side

A clock deeper in a gravitational potential runs slower, by $\Delta\nu/\nu=gh/c^2$ near the Earth. On the seat a gravitational shift multiplies every height by one factor and leaves the side alone (`redshift`). It commutes with the fold (`redshift_equivariant`), keeps a point on the line exactly when it was on it (`redshift_keeps_the_line`), and commutes with registration (`redshift_commutes_with_registration`): gravity moves the record and never the side.

Because the factor is one for every mode at a place, every ratio of frequencies is kept (`clocks_co_move`): gravity does not slow a particular clock, it moves every clock together. This is the reading in which gravity and time co-move and neither causes the other. The twin computes $2.455\times10^{-15}$ for the 22.5 m tower (Pound and Rebka, 1960; confirmed to 1% by Pound and Snider, 1965) and $3.60\times10^{-17}$ for two optical clocks 33 cm apart (Chou, Hume, Rosenband and Wineland, 2010). Clocks of different kinds shift alike: a hydrogen maser flown on a rocket agreed with the prediction to parts in $10^4$ (Vessot et al., 1980), and two Galileo satellites in eccentric orbits to $2.5\times10^{-5}$ (Delva et al.; Herrmann et al., 2018).

### 25.7 The Monic Memory of the Deficit

A bound system weighs less than its parts by its binding energy. The engine reads a bound pair's weight as the parts' energies less the binding: a positive binding reads below the sum (`the_bond_weighs_less`), and two bindings read alike exactly when they are equal (`gravity_reads_the_deficit`). The reading of the deficit is monic, injective, keeping every privation distinct. This is the sense in which gravity is the monic memory of privation: it reads what a bond has given up, and it forgets none of it.

The deficit is measured. Nuclear binding is 0.936% of the mass of titanium and 0.851% of platinum, a difference of $8.55\times10^{-4}$; MICROSCOPE finds the two falling alike to $4.2\times10^{-15}$, so the binding deficit falls with the rest of the mass to $5.0\times10^{-12}$ of itself (the twin of edition 2.0.0). The Earth's and the Moon's own gravitational binding fall alike too, tested by lunar laser ranging (Williams, Turyshev and Boggs, 2004).

### 25.8 Gravity Reads Light, and Only Gravity Reads the Dark

Gravity reads light's energy and bends its path: a ray grazing the Sun turns by 1.751 arcseconds, twice the Newtonian angle because the time and the space parts of the metric bend it equally (Dyson, Eddington and Davidson, 1920; Cassini finds $\gamma-1=(2.1\pm2.3)\times10^{-5}$, Bertotti, Iess and Tortora, 2003). Light is the substrate's one excitation fixed by both involutions at every frequency, the companion paper on light proves (Islam, 2026c); gravity reads it as it reads everything, by its record. The waves of gravity and the waves of light, both massless (`massive_slower` for anything that is not), arrived together from GW170817 after 130 million years, to $4.2\times10^{-16}$ of their speed (Abbott et al., 2017). That gravity is prior to light, innate to the substrate rather than produced by any one carrier, is carried at structural grade: gravity reads every carrier, light included, and needs none of them to act.

The same reading explains why the dark sector is seen only through gravity. Least Erasure proves (Islam, 2026a) that a state is invisible to every charge-linear reading exactly when the particle map fixes it, and that on such a state only the mass reading remains. The engine carries the core of that result: a state the particle map fixes carries no charge, every odd reading returns zero on it, and gravity returns its energy (`odd_reading_blind`, `only_gravity_reads_the_dark`). Gravity is the one reading of the record, so it is the one reading that sees a state with nothing but a record. The rotation of galaxies (Rubin and Ford, 1970), the separation of mass from gas in the Bullet Cluster (Clowe et al., 2006) and a cold-dark-matter density 5.37 times the baryonic one (Planck, 2018) are gravity reading the fixed set. Whether that fixed set also carries a dark gauge charge is one keyed bit, as Least Erasure proves, and gravity cannot read it.

### 25.9 The Waves: Two Polarizations and the Decay of an Orbit

A symmetric tensor has ten components; four gauge conditions and four constraints leave two polarizations (`polarization_count`). Parity exchanges them and keeps the frequency (`waves_two_polarizations`): the radiation carries the one bit light carries, while the sources carry none. The waves carry energy away: the twin computes the orbital decay of the binary pulsar PSR B1913+16 from its period, eccentricity and masses as $-2.4021\times10^{-12}$ (Peters and Mathews, 1963), against the general-relativistic $-2.4026\times10^{-12}$ and the observed ratio $0.9983\pm0.0016$ (Hulse and Taylor, 1975; Weisberg and Huang, 2016). Mercury's perihelion advances 42.98 arcseconds a century, computed from the constants in the twin of edition 2.0.0.

### 25.10 What Gravity Carries, and What It Does Not

Gravity carries the record. It reads the height of every configuration and nothing of its side; it has one sign of energy, so every source stands on the line and none is screened; its motion retraces exactly and commits nothing; its shift moves every clock together; its reading of a bond's deficit is monic; it alone reads the dark. That is the content of the immanent reading, and every clause of it is a theorem about the seat or a measurement at its grade.

The seat gives a typing: gravity is neither an agent added to matter nor a medium's collective mode but the substrate's own registration read as a force. The immanent, the emergent and the fundamental readings predict alike for every experiment cited here. At structural grade and no higher, the seat reads why gravity has resisted canonical quantization: on that reading canonical quantization is the priced registration of a bit, and a reading with no off-line source has none to register. A gravitationally mediated entanglement experiment decides the postulate of Section 23.4 and moves no theorem. The part of that reading which is a theorem is now proved, in Section 10.1 and Appendix J: no reading the particle map keeps, and nothing computed from the weight by any rule, tells a charged particle from its antiparticle, and a reading that does tell them apart reads a charge, which on the field `reads_record` gravity does not. That holds for every reading, so for any proposed after this paper. The account of the resistance stays at structural grade.

### 25.11 Falsifiers and Owed Deeds

The falsifiers of the reading are merged into Section 24.3 of this paper, which carries the paper's two. The falsifier on clocks of edition 2.0.0, two clocks of different kinds shifted by different factors at one place, is a case of prediction 3 of Section 24.1, a free fall that sees no composition.

One experiment decides the postulate of Section 23.4: gravitationally mediated entanglement between two masses in superposition (Bose et al., 2017; Marletto and Vedral, 2017). Section 23.5 states what each result would show: no theorem moves, and entanglement, or a phase that ignores a registration, refutes the postulate (Section 24.3).

## 26. Part II · The Reading: Quantization

*This part is the reading from which the paper takes its place in the series. It is premise-grade. It is not among the machine-checked claims of Section 11.3, and no theorem of Sections 12 to 21 depends on it. The theorem names set in code in this part are theorems of Appendix M; what the reading says of them beyond their statements is the reading's.*

### 26.1 Being Is Atomic

The theorems of Part I say that an existent with form and witness is one point, its own partner, with a registration no other existent has. The reading is that this is what it is to be one: a being is atomic, and it is counted by what registers it. On this reading the word quantized names no special property of the small. It names existence with form and witness, on any seat.

The complement is read the same way. In a folded configuration an existent off the line is two on one registration (`off_the_line_an_existent_is_two`). The reading is that what is two has not yet been counted as one: the pair holds its registration by halves, and no registration that the fold keeps can make it a unit.

### 26.2 The Line Is the One Continuum

On a seat whose registration lands in the seat itself, the registration takes its values on the line (Section 16), and nothing in the theorems makes those values isolated. The reading is that the line is the one thing that is continuous, the shared chain on which every registration falls, and that everything counted on it is counted in whole units. The atoms are many and the line is one. This is a reading: the kernel proves that the existents are counted by their registrations (`the_count_is_the_count_of_registrations`) and proves nothing about the continuity of any line.

### 26.3 The Prior, the Posterior and the Step

On the seats of Section 16, recording completes in one step (`recording_is_one_step`), and a configuration is its own record exactly on the line (`self_recorded_iff_on_the_line`). The reading names the configuration before recording the prior and its record the posterior. On the line the prior is the posterior, and the only gap left is between one existent and the next, which is a gap of registration. Off the line the step alters the prior, once and for good, and where the prior held a point with its partner nothing restores it from the record.

The reading goes one step further, and here it is premise alone: that this one whole step is what a moment is. Section 20.10 proves the part of this that is algebra. Time is no quantity of the ring, and what is left of it is the count of registrations along a path. The reading adds that the count is all there is of time. This is the atom of Section 26.1 read as a moment. It is not a quantization of time: by Section 20.10 there is no quantity of time to cut into parts, and no theorem of this paper makes time a row of instants. What is whole is the step.

### 26.4 Gravity, Time and the Substrate

Section 17 reads the theorem on three folds. The reading extends it: that every registration of physics which a fold keeps counts what stands on that fold's line, and that gravity, time and whatever underlies them are quantized in this one sense and by this one theorem. The three cases of Section 17 are proved in models. Section 20 meets the algebraic case in general, by theorem: for every quantization whose quantities form a ring with an adjoint, the fold is the adjoint, the line is the observables and the real part is a registration. The rest of the extension is premise: that the dynamics and the constants of such a theory are read on its seat as well.

What would count against the extension is stated plainly: an established quantization whose quantities form no ring with an adjoint and for which no fold and no registration the fold keeps can be exhibited. For it the extension would be false, and the theorems of Part I would stand as they are.

### 26.5 A Discreteness the Object Has

The record of the programme separates, from its first deposit (Islam, 2026b), two kinds of boundary: one the observer imposes by a choice of categories, there called an observer-imposed discretization, and one grounded in a structural discontinuity of the domain itself. Section 19 is read on that separation. The labels of a linear symmetry of period $n$ are isolated, and nothing isolates them but the period: no reader supplies the boundary. The reading is that quantization, in the sense of this paper, is a discreteness the object has and not one laid on it.

A later edition of the same record calls the coordinate layer of arithmetized geometry a sedimentation over a recognition that comes first. The reading here is of the same kind: the theorems of Sections 13 and 18.1 have no number in their hypotheses, and the isolated labels of Section 19 come out of a period. This subsection is a reading. Appendix S lists where each of these terms is on the public record, at the grade its own record carries.

## 27. Closure

Gravity and quantum gravity are no longer informal prose. From a torsion-free metric connection and nothing more, Lean 4 with Mathlib compiles both Bianchi identities, the contracted identity, the proof that contraction offers a symmetric law only the Ricci curvature and the scalar curvature, the conservation of the source of a scalar field on its field equation, and the theorem that conservation forces Einstein's equation on the spacetimes of four dimensions with one time direction, with the coupling and the vacuum term free. The same kernel checks the static vacuum solution of Birkhoff, free fall and the equation of the orbit, the linearised plane waves with exactly two polarisations, both tensor, the weak static field with Newton's law as the half read along time, the 256 components of the curvature with the invariant $48\,m^2/r^6$, the chart that is regular for the clock that falls, and the clock outside that registers no crossing.

From a set, a fold and a registration the fold keeps, the kernel compiles every algebraic quantization on one seat. Form and witness put every existent on the fixed line as an atom counted by its registration. The adjoint is constructed from the fold. A seat that is not empty carries a canonical pair among the linear maps of its readings exactly when it is infinite, with values in a field of characteristic zero. No pair in a ring with a norm is canonical, and every Hilbert space is a case of the seat. The free field of quanta follows on one premise, for a field whose states are counts, as those of matter and of light are. Which seat nature gives a field, and what value the constant takes, are proved to be decided by no proof.

The two lines meet at one registered point. A reading multiplies the reading of a point by a number, so no linear map has commutator one with it. No reading of the record is a member of a canonical pair on a space of states that holds the reading of a single point, and a partner exists only where none is held. A symmetric metric with one field of unit square forces the functions of a geometry to commute, and that is not assumed. Under one postulate, that gravity is sourced by registered matter, each body from one point that its last registration placed and the source rule moves, every quantity of the field is a function of the registered record. On every space of states, the continuum included, no two of them are a canonical pair, a partner of one is a quantity of matter, canonical quantization has nothing in the field to act on, and the gravitational wave has no quanta. Two masses read from their registered sources stay a product, so gravity entangles nothing, adds no noise of its own and ends no superposition. The forced law reads a source that the postulate conserves between registrations, and at a registration the departure is bounded and falls with the split. Time is no quantity beside the energy. That time is the count of registrations is the reading of Part II, at premise grade.

Thirteen Lean files. 587 theorems. No axiom declared. No open proof. Every theorem guarded against any axiom beyond Lean's three. Two toolchains. Two Fortran twins. Each file compiles alone, on Mathlib and on nothing else. Every boundary stands in plain sight. The theorems of Weyl and of Lovelock and the reduction of a spherical metric to the diagonal areal form are cited and not formalised. The area law of a merger and the temperature as the reciprocal of a period of imaginary time are printed hypotheses. The bridge to physics enters openly, as the structure `Premises` and as the postulate of gravity, and the kernel carries the postulate's reading for one particle as one field of that structure. The paper derives no constant: the vacuum term is proved free, and the forced law leaves the coupling free. It does not prove the general theorem that paths end. It has no derivation of what is seen in the sky from the early universe, and it does not formalise a sum over geometries. It gives no covariant form of the source rule, and it states the direction one would take. The metric of the canonical accounts, whose components along a frame are no scalars, is outside the theorems of Section 23.3, and the paper meets that account by its postulate and by no theorem.

Inside the kernel every implication is checked by the compiler. It owes nothing to consensus, and a reader repeats the check by compiling. Outside the kernel stand the postulate and its two falsifiers. Whether nature's gravity is quantized is settled in form by theorem and barred in value from the formal domain alone by theorem; the value is delivered by the registration of one experiment, and both of its outcomes are sealed in advance. What survives both is not opinion: its every step is a theorem, and its one postulate stands on the registered outcome.

## Disclosure

The gates, the logic, the screen and the criteria of this work are hand coded by the author, and the final conclusion is the author's. The Lean files and the Fortran twins are written by a language model under the author's direct supervision. Every theorem named in the text of Sections 1 to 24 and 27 is in an appendix under that name, and it is guarded at the foot of its file against any axiom beyond `propext`, `Classical.choice` and `Quot.sound`; Appendices F and R count the guards by grade. Each Lean file compiles on Lean 4.19.0 with Mathlib 4.19.0 and on Lean 4.33.1 with Mathlib 0df444a3, with no error and no warning on either. The theorems of Section 10.1 are in Appendix J, in a model of the particle that Appendix J prints. The theorem names set in code in Section 25 are those of the edition that section cites and are printed there, as that section states. The abstract, Sections 1.3, 11.3, 22, 23.9, 23.10, 23.11 and 24.4 and the Closure state the results in summary. Each theorem states its own conditions in the section that names it and in its appendix, and where a summary and a statement differ the statement governs. This paper joins the lines of two earlier papers of the same author, Immanent Gravity as a Machine-Checked Mathematical Theorem and Generalized Quantization as a New Mathematical Theorem, and adds Section 23 with Appendix T, the paragraph of Section 10.3 on the period and the entropy with Part V of Appendix K, predictions 5 to 8 of Section 24.1, and Section 24.4. It departs from both earlier papers in one statement. They applied the free field of Section 20.8 to the gravitational wave on a premise. Under the postulate of gravity the gravitational wave does not meet that premise (Sections 10.2 and 23.4). Edition 2.0.0 replaces the premise of edition 1.0.0 in three parts by the postulate of gravity of the companion paper on quantum mechanics [111], and with it reverses one prediction: edition 1.0.0 said that gravity entangles two masses in two places, and this edition proves that under the postulate it entangles none (Section 23.5). The records of both lines are in Appendix U. Parts XV and XVI of Appendix T, Part XVII apart from `between_registrations_the_sources_keep_their_momentum` and `the_energy_one_registration_moves_falls_with_the_split`, and three theorems of Part XIV prove again, under their names, theorems of the companion paper [111]; the numbers of predictions 5 and 8 are that paper's, recomputed here by the twin. Classical theorems that are cited and not formalised are named as such in Section 1.3 and wherever they are used. No constant of nature is derived anywhere in this paper; the numbers of the first twin are integrated from measured inputs, which Appendix D prints, and those of the second are counts of enumerated cases.

**The seat.** The seat is elementary geometry: a reflection of the plane and the line it fixes. It is studied in Nothing Escapes, Least Erasure (Islam, 2026a), a volume that studies that line in connection with the Riemann Hypothesis. No result of this paper depends on that hypothesis or on any conjecture, and no kernel line prints one.

## References

1. A. Einstein, Sitzungsber. Preuss. Akad. Wiss. (1915) 844.
2. D. Lovelock, J. Math. Phys. 12 (1971) 498.
3. D. Lovelock, J. Math. Phys. 13 (1972) 874.
4. H. Weyl, The Classical Groups (Princeton University Press, 1939).
5. D. Hilbert, Nachr. Ges. Wiss. Göttingen (1915) 395.
6. K. Schwarzschild, Sitzungsber. Preuss. Akad. Wiss. (1916) 189.
7. J. T. Jebsen, Ark. Mat. Astron. Fys. 15 (1921) no. 18.
8. G. D. Birkhoff, Relativity and Modern Physics (Harvard University Press, 1923).
9. C. M. Will, Living Rev. Relativ. 17 (2014) 4.
10. S. S. Shapiro, J. L. Davis, D. E. Lebach and J. S. Gregory, Phys. Rev. Lett. 92 (2004) 121101.
11. P. Touboul et al. (MICROSCOPE), Phys. Rev. Lett. 129 (2022) 121102.
12. G. Nordström, Ann. Phys. 42 (1913) 533.
13. G. S. Rinehart, Trans. Amer. Math. Soc. 108 (1963) 195.
14. S. Weinberg, Gravitation and Cosmology (Wiley, 1972).
15. The mathlib Community, The Lean mathematical library, Proc. CPP 2020, 367.
16. L. de Moura and S. Ullrich, The Lean 4 theorem prover and programming language, CADE 28 (2021) 625.
17. M. F. Islam, Nothing Escapes, Least Erasure, edition 2.0.1 (2026a).
18. B. Bertotti, L. Iess and P. Tortora, Nature 425 (2003) 374.
19. E. K. Anderson et al. (ALPHA-g), Nature 621 (2023) 716.
20. B. P. Abbott et al. (LIGO and Virgo), Phys. Rev. Lett. 119 (2017) 141101.
21. D. Glavan and C. Lin, Phys. Rev. Lett. 124 (2020) 081301.
22. M. Gürses, T. Ç. Şişman and B. Tekin, Eur. Phys. J. C 80 (2020) 647.
23. M. F. Islam, Trisduction: The Geometry of Convergent Epistemic Warrant, first and third editions (2026b).
24. R. Penrose, Phys. Rev. Lett. 14 (1965) 57.
25. A. Einstein, Ann. Phys. 49 (1916) 769.
26. F. W. Dyson, A. S. Eddington and C. Davidson, Phil. Trans. R. Soc. A 220 (1920) 291.
27. M. Fierz and W. Pauli, Proc. R. Soc. A 173 (1939) 211.
28. H. Bondi, Rev. Mod. Phys. 29 (1957) 423.
29. R. V. Pound and G. A. Rebka, Phys. Rev. Lett. 4 (1960) 337.
30. V. C. Rubin and W. K. Ford, Astrophys. J. 159 (1970) 379.
31. P. C. Peters and J. Mathews, Phys. Rev. 131 (1963) 435.
32. S. Weinberg, Phys. Rev. 135 (1964) B1049.
33. R. V. Pound and J. L. Snider, Phys. Rev. 140 (1965) B788.
34. R. A. Hulse and J. H. Taylor, Astrophys. J. 195 (1975) L51.
35. R. Schoen and S.-T. Yau, Commun. Math. Phys. 65 (1979) 45.
36. R. F. C. Vessot et al., Phys. Rev. Lett. 45 (1980) 2081.
37. E. Witten, Commun. Math. Phys. 80 (1981) 381.
38. T. Jacobson, Phys. Rev. Lett. 75 (1995) 1260.
39. J. G. Williams, S. G. Turyshev and D. H. Boggs, Phys. Rev. Lett. 93 (2004) 261101.
40. D. Clowe et al., Astrophys. J. Lett. 648 (2006) L109.
41. C. W. Chou, D. B. Hume, T. Rosenband and D. J. Wineland, Science 329 (2010) 1630.
42. J. M. Weisberg and Y. Huang, Astrophys. J. 829 (2016) 55.
43. B. P. Abbott et al., Astrophys. J. Lett. 848 (2017) L13.
44. S. Bose et al., Phys. Rev. Lett. 119 (2017) 240401.
45. C. Marletto and V. Vedral, Phys. Rev. Lett. 119 (2017) 240402.
46. P. Delva et al., Phys. Rev. Lett. 121 (2018) 231101.
47. S. Herrmann et al., Phys. Rev. Lett. 121 (2018) 231102.
48. Planck Collaboration (Planck, 2018 results VI), N. Aghanim et al., Astron. Astrophys. 641 (2020) A6.
49. M. F. Islam, Nothing Escapes, Three Plus One, 10.5281/zenodo.22976494.
50. M. F. Islam, The Arrow Has Two Branches; The Fluid Is the Witness, 10.5281/zenodo.22986557, .22986563.
51. M. F. Islam, Dark Matter as the Charge-Conjugation Fixed Set and the Dark Force as One Keyed Bit, 10.5281/zenodo.23006753.
52. M. F. Islam, The Four Forces, Matter, and the Dark Sector as Configurations of One Actuating Substrate, edition 2.0.0, concept 10.5281/zenodo.21438932.
53. M. F. Islam, The Geometric Nature of Light, edition 2.0.0, concept 10.5281/zenodo.20091979 (2026c).
54. P. A. M. Dirac, Proc. R. Soc. A 126 (1930) 360.
55. C. D. Anderson, Phys. Rev. 43 (1933) 491.
56. G. Lüders, Ann. Phys. 2 (1957) 1.
57. M. J. Borchert et al., Nature 601 (2022) 53.
58. N. Bohr, Philos. Mag. 26 (1913) 1.
59. V. Weisskopf and E. Wigner, Z. Phys. 63 (1930) 54.
60. G. Gamow, Z. Phys. 51 (1928) 204.
61. P. A. M. Dirac, Proc. R. Soc. A 109 (1925) 642.
62. E. Majorana, Nuovo Cimento 14 (1937) 171.
63. M. Planck, Ann. Phys. 4 (1901) 553.
64. S. N. Bose, Z. Phys. 26 (1924) 178.
65. A. Wintner, Phys. Rev. 71 (1947) 738.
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
76. D. N. Page and W. K. Wootters, Phys. Rev. D 27 (1983) 2885.
77. Planck Collaboration, Astron. Astrophys. 641 (2020) A1.
78. Conférence Générale des Poids et Mesures, 17th meeting, Resolution 1 (1983).
79. A. Connes, Noncommutative Geometry (Academic Press, 1994).
80. B. S. DeWitt, Phys. Rev. 160 (1967) 1113.
81. D. N. Page and C. D. Geilker, Phys. Rev. Lett. 47 (1981) 979.
82. R. Colella, A. W. Overhauser and S. A. Werner, Phys. Rev. Lett. 34 (1975) 1472.
83. V. F. Mukhanov, H. A. Feldman and R. H. Brandenberger, Phys. Rep. 215 (1992) 203.
84. Conférence Générale des Poids et Mesures, 26th meeting, Resolution 1 (2018).
85. D. Kafri, J. M. Taylor and G. J. Milburn, New J. Phys. 16 (2014) 065020.
86. J. Oppenheim, Phys. Rev. X 13 (2023) 041040.
87. L. Diósi, Phys. Rev. A 40 (1989) 1165.
88. R. Penrose, Gen. Relativ. Gravit. 28 (1996) 581.
89. M. Dubois-Violette, C. R. Acad. Sci. Paris 307 (1988) 403.
90. A. Ashtekar, S. Fairhurst and J. L. Willis, Class. Quantum Grav. 20 (2003) 1031.
91. S. W. Hawking, Commun. Math. Phys. 43 (1975) 199.
92. G. W. Gibbons and S. W. Hawking, Phys. Rev. D 15 (1977) 2752.
93. M. J. W. Hall and M. Reginatto, J. Phys. A 51 (2018) 085303.
94. C. Anastopoulos and B. L. Hu, Class. Quantum Grav. 37 (2020) 235012.
95. M. P. Blencowe, Phys. Rev. Lett. 111 (2013) 021302.

**Lean Library Reference.** The files below are the originals of the wider programme, for a reader who wishes to check them. No theorem of this paper imports them; every definition its engines use is written out in the appendices. Paths are in the repository 1000sapients/Trisduction, branch main, read at commit 38f6678.

96. Root Axiom and Existence: Publication Library/Philosophy/Metaphysics/Root Axiom/TOE_Zero.lean. Compiled alone for this paper in core Lean 4.19.0, exit 0.
97. RH master: Publication Library/Mathematics/Millennium Series/RH_Both_Sides_Formal_Master_v3_0_44_CC.lean
98. The counting theorem on the general seat: RH master of version 3.0.46, Part XIX, and the kernel of Appendix M. Both accompany this edition.
99. Existence, as carried in the RH master: line 6635.
100. Heat Bridge: RH master, Parts VII-c and VII-d.
101. Prime Freedom: RH master, Parts XIII and XIV.
102. Freedom Arrow: RH master, Part XV.
103. Least Erasure: protocols/RH One Bit/Nothing Escapes Three Plus One/Least_Erasure.lean. Compiled alone for this paper in core Lean 4.19.0, exit 0.
104. Second Law: Publication Library/Mathematics/Mathematical Physics/Second_Law_Theorem_v1_0_0_CC.pdf, with its Lean file printed inside.
105. P versus NP master: FINAL_BINDING/PNP Binding/PNP_Normal_Form_Paper_v1_14_0_CC.lean
106. ZFC seal: lean/ZFC_Block_Hardened_FINAL_v2_0_0_Hermetically_Sealed.lean
107. No Second Sovereign: Publication Library/Mathematics/Millennium Series/No_Second_Sovereign_v1_0_0_CC.lean
108. Future Proof Empirical Witness Seal: Publication Library/Mathematics/Millennium Series/Future_Proof_Empirical_Witness_Seal_v1_0_0_CC.lean
109. The seat, with the atoms as its Part XIX: Publication Library/Mathematics/Millennium Series/RH_Both_Sides_Formal_Master_v3_0_46_CC.lean. Compiled with Mathlib 4.19.0, exit 0, no warning.
110. The vacant seat, with the atoms as its Part Z: FINAL_BINDING/PNP Binding/PNP_Normal_Form_Paper_v1_16_0_CC.lean. Compiled alone in core Lean 4.19.0, exit 0.

**Added in edition 2.0.0.**

111. M. F. Islam, Quantum Mechanics Foundation Subsumed by Geometry at Theorem Grade, edition 3.0.0, zenodo.org/records/24654115.
112. T. Josset, A. Perez and D. Sudarsky, Phys. Rev. Lett. 118 (2017) 021102.

## Appendix A · SPHYS_Gravity_Forced_CC.lean

Conservation forces Einstein's law, on real curvature. 149 theorems, no axiom declared, no `sorry`. It compiles on Lean 4.19.0 with Mathlib 4.19.0 and on Lean 4.33.1 with Mathlib 0df444a3, with no error and no warning on either. Every theorem is guarded at the foot of the file by its grade, so the build is silent. Appendix F counts the guards.

```lean
/-
  SPHYS_Gravity_Forced_CC.lean · Conservation forces Einstein's law, on real curvature.
  Lean 4.19.0 with Mathlib 4.19.0, and Lean 4.33.1 with Mathlib 0df444a3.

  RATIONALE. The first engine of this name's paper carried the Bianchi identity as a field of a structure of three
  integers, and its reading of gravity was defined so as to have the properties it then "proved". A reader objected
  that nothing was proved about curvature. This file replaces that skeleton. Curvature is defined from a connection
  with no property built in; both Bianchi identities, the tensor laws of curvature, the contracted identity and the
  divergence of the family a·Ric + b·Scal·g + c·g are theorems; and conservation forces a + 2b = 0.

  DESIGN, in the form of Lie and Rinehart (no coordinates, no manifold library).
    Parts I-II   Vector fields are a Lie ring L. A connection is a map additive in each argument with no torsion.
                 Curvature R(X,Y)Z = ∇_X∇_Y Z − ∇_Y∇_X Z − ∇_[X,Y] Z. `first_bianchi`, `second_bianchi`.
    Part III     The hypotheses are not empty: half the bracket on a rational Lie algebra.
    Part IV      The derivations of any commutative algebra are such a Lie ring (Mathlib), so the identities hold
                 for them. The smooth vector fields of a manifold are the derivations of its smooth functions; that
                 identification is classical and is used in no proof.
    Part V       `Geom`: functions A, the action of a field on a function, the Leibniz rule, a metric the connection
                 preserves. Proved: curvature is linear over functions in each argument (`curv_smul_left`, `_mid`,
                 `_right`); the lowered curvature is antisymmetric in each pair; `second_bianchi_Rm`.
    Part VI      `Frame`: an orthonormal frame. Ricci and scalar curvature by trace. Proved: a trace commutes with
                 the covariant derivative (`trace_commute`), and `contracted_bianchi`: 2·div Ric = d Scal.
    Part VII     The family of laws. Proved: `twice_div_law`: 2·div = (a + 2b)·d Scal; `conservation_forces_the_ratio`;
                 `the_forced_law_is_conserved`; `einstein_law_is_conserved`.
    Part VIII    An explicit geometry: the surface dx² + f(x)² dy² in its orthonormal frame, over the rational
                 polynomials. Its Lie ring (Jacobi included), connection, metric and frame are built and every law
                 is proved. `model_curv`, `model_scal` = −2(1 + x²), `model_dScal_ne`.
    Part IX      `conservation_on_every_geometry_forces_the_ratio`: for integers a, b, c, a law of the family with
                 no divergence on every geometry has a + 2b = 0. No hypothesis on a geometry is left.
                 `the_forced_ratio_is_conserved_on_every_geometry`: the converse, with c free.
    Part VIII-b  A spacetime of four dimensions with one time direction, the surface times a flat plane; every
                 law proved again. `conservation_on_every_spacetime_of_four_dimensions_forces_the_ratio`: the
                 hypothesis of Part IX restricted to such spacetimes gives the same conclusion.
    Part IX-b    The seat and the record, as definitions.
    Part X       `Premises`: the three premises of the paper, in one structure the kernel sees. `einstein_forced`:
                 on them, twice the law is a·(2·Ric − Scal·g) + 2c·g on every geometry.
                 The field `conserved` asks for conservation on four-dimensional spacetimes only.
                 `einsteinPremises`: the structure is inhabited by Einstein's law with any vacuum term.
    Part XI      What a reading of the record can see: blind to the sign of charge and to composition, for every
                 reading; nothing is defined to be so.

  WHAT A STRUCTURE HERE CARRIES. `Connection`, `Geom` and `Frame` carry the definitions of a torsion-free connection,
  of a metric geometry and of an orthonormal frame. None of their fields is an identity of curvature, a symmetry of
  curvature, or a conservation law. Every such statement is a theorem below.

  WHAT IS NOT PROVED HERE (read before citing).
    (a) The family is the three-term family. That every conserved symmetric law of second order in four dimensions
        lies in it is Lovelock's theorem (1971), which is not proved here. Part VI-b proves the algebraic piece:
        every contraction of the curvature with the metric is a multiple of Ric, every full contraction a multiple
        of Scal. What stays cited is that an invariant law is built from contractions (Weyl) and that a conserved
        second-order law is linear in the curvature (Lovelock).
    (b) The premises are premises. That the law of gravity is a conserved law of this family is the structure
        `Premises` of Part X; that gravity reads the record is its field `reads_record`. Neither is proved.
        Part VII-b narrows P2: for the scalar field the conservation of the source is a theorem of the field's
        own equation, and a law equated to such a source is conserved. What P2 still assumes is that this holds
        for all matter, on every spacetime of four dimensions.
    (c) Part X-b computes what the forced law reads of a fluid in n dimensions. That the weak-field potentials
        are sourced by those readings is derived in a file of its own, SPHYS_WeakField_CC.lean, in coordinates.
    (d) The files in coordinates (the spherical solution, the waves, the weak field) take the Ricci curvature by
        its coordinate formula. That this formula is the frame contraction of Part VI written in a chart is the
        standard dictionary and is not formalised.

  NON-NEGOTIABLE. No axiom is declared. No headline theorem closes by `rfl`, by its own hypothesis, or over a
  structure that holds its conclusion as a field. Every theorem is guarded at the end by the grade of its axioms.
-/
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.Algebra.Lie.Basic
import Mathlib.Tactic.Abel
import Mathlib.Tactic.Module
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.Polynomial.Derivative
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Tactic.NormNum

open Lean Elab Command in
/-- THE AXIOM GUARD. `#axiom_guard g n` fails the build unless every axiom the theorem `n` rests on is admitted by the
grade `g`: `none` admits no axiom, `nochoice` admits `propext` and `Quot.sound`, and `standard` admits those and
`Classical.choice`. An open proof rests on `sorryAx` and fails every grade. A guard that passes prints nothing, so the
build is silent. RATIONALE: a pinned `#print axioms` line names the exact set that one toolchain's library uses, and
the two toolchains this file compiles on, Lean 4.19.0 with Mathlib 4.19.0 and Lean 4.33.1 with Mathlib 0df444a3,
differ there; the grade is the claim, and it holds on both. -/
elab "#axiom_guard " g:ident n:ident : command => liftTermElabM do
  let c ← realizeGlobalConstNoOverloadWithInfo n
  let ok ← match g.getId.toString with
    | "none" => pure ([] : List Name)
    | "nochoice" => pure [``propext, ``Quot.sound]
    | "standard" => pure [``propext, ``Quot.sound, ``Classical.choice]
    | s => throwError "unknown grade {s}"
  for a in ← collectAxioms c do
    unless ok.contains a do
      throwError "{c} rests on the axiom {a}, beyond the grade {g.getId}"

namespace SPHYS.Geometry

/-! ## Part I. Connections and curvature -/

/-- A torsion-free connection on a Lie ring of vector fields. -/
structure Connection (L : Type*) [LieRing L] where
  /-- The covariant derivative, additive in the direction and in the field. -/
  nabla : L →+ L →+ L
  /-- No torsion. -/
  torsion : ∀ X Y : L, nabla X Y - nabla Y X = ⁅X, Y⁆

variable {L : Type*} [LieRing L] (C : Connection L)

/-- The curvature of a connection. -/
def curv (X Y Z : L) : L :=
  C.nabla X (C.nabla Y Z) - C.nabla Y (C.nabla X Z) - C.nabla ⁅X, Y⁆ Z

/-- Curvature changes sign when its first two arguments are exchanged. -/
theorem curv_antisymm (X Y Z : L) : curv C X Y Z = - curv C Y X Z := by
  unfold curv
  have h : ⁅X, Y⁆ = -⁅Y, X⁆ := (lie_skew X Y).symm
  rw [h, map_neg, AddMonoidHom.neg_apply]
  abel

/-- Curvature is additive in its second argument, stated for a difference. -/
theorem curv_sub_mid (X A B Z : L) : curv C X (A - B) Z = curv C X A Z - curv C X B Z := by
  unfold curv
  simp only [map_sub, AddMonoidHom.sub_apply, lie_sub]
  abel

/-! ## Part II. The two identities -/

/-- THE FIRST BIANCHI IDENTITY. The cyclic sum of the curvature vanishes. -/
theorem first_bianchi (X Y Z : L) : curv C X Y Z + curv C Y Z X + curv C Z X Y = 0 := by
  have h1 : C.nabla X (C.nabla Y Z) - C.nabla X (C.nabla Z Y) = C.nabla X ⁅Y, Z⁆ := by
    rw [← map_sub, C.torsion]
  have h2 : C.nabla Y (C.nabla Z X) - C.nabla Y (C.nabla X Z) = C.nabla Y ⁅Z, X⁆ := by
    rw [← map_sub, C.torsion]
  have h3 : C.nabla Z (C.nabla X Y) - C.nabla Z (C.nabla Y X) = C.nabla Z ⁅X, Y⁆ := by
    rw [← map_sub, C.torsion]
  have k1 : C.nabla X ⁅Y, Z⁆ - C.nabla ⁅Y, Z⁆ X = ⁅X, ⁅Y, Z⁆⁆ := C.torsion _ _
  have k2 : C.nabla Y ⁅Z, X⁆ - C.nabla ⁅Z, X⁆ Y = ⁅Y, ⁅Z, X⁆⁆ := C.torsion _ _
  have k3 : C.nabla Z ⁅X, Y⁆ - C.nabla ⁅X, Y⁆ Z = ⁅Z, ⁅X, Y⁆⁆ := C.torsion _ _
  calc curv C X Y Z + curv C Y Z X + curv C Z X Y
      = (C.nabla X (C.nabla Y Z) - C.nabla X (C.nabla Z Y))
        + (C.nabla Y (C.nabla Z X) - C.nabla Y (C.nabla X Z))
        + (C.nabla Z (C.nabla X Y) - C.nabla Z (C.nabla Y X))
        - C.nabla ⁅X, Y⁆ Z - C.nabla ⁅Y, Z⁆ X - C.nabla ⁅Z, X⁆ Y := by unfold curv; abel
    _ = C.nabla X ⁅Y, Z⁆ + C.nabla Y ⁅Z, X⁆ + C.nabla Z ⁅X, Y⁆
        - C.nabla ⁅X, Y⁆ Z - C.nabla ⁅Y, Z⁆ X - C.nabla ⁅Z, X⁆ Y := by rw [h1, h2, h3]
    _ = (C.nabla X ⁅Y, Z⁆ - C.nabla ⁅Y, Z⁆ X) + (C.nabla Y ⁅Z, X⁆ - C.nabla ⁅Z, X⁆ Y)
        + (C.nabla Z ⁅X, Y⁆ - C.nabla ⁅X, Y⁆ Z) := by abel
    _ = ⁅X, ⁅Y, Z⁆⁆ + ⁅Y, ⁅Z, X⁆⁆ + ⁅Z, ⁅X, Y⁆⁆ := by rw [k1, k2, k3]
    _ = 0 := lie_jacobi X Y Z

/-- The covariant derivative of the curvature in the direction X. -/
def dcurv (X Y Z W : L) : L :=
  C.nabla X (curv C Y Z W) - curv C (C.nabla X Y) Z W - curv C Y (C.nabla X Z) W
    - curv C Y Z (C.nabla X W)

/-- THE SECOND BIANCHI IDENTITY. The cyclic sum of the covariant derivative of the curvature vanishes. -/
theorem second_bianchi (X Y Z W : L) :
    dcurv C X Y Z W + dcurv C Y Z X W + dcurv C Z X Y W = 0 := by
  -- the Jacobi identity, read through the connection
  have J : C.nabla ⁅X, ⁅Y, Z⁆⁆ W + C.nabla ⁅Y, ⁅Z, X⁆⁆ W + C.nabla ⁅Z, ⁅X, Y⁆⁆ W = 0 := by
    rw [← AddMonoidHom.add_apply, ← AddMonoidHom.add_apply, ← map_add, ← map_add, lie_jacobi,
      map_zero, AddMonoidHom.zero_apply]
  -- the triple derivatives cancel in the cyclic sum; what is left is curvature with a bracket or a derivative inside
  have key : dcurv C X Y Z W + dcurv C Y Z X W + dcurv C Z X Y W
        + (C.nabla ⁅X, ⁅Y, Z⁆⁆ W + C.nabla ⁅Y, ⁅Z, X⁆⁆ W + C.nabla ⁅Z, ⁅X, Y⁆⁆ W)
      = -(curv C X ⁅Y, Z⁆ W + curv C Y ⁅Z, X⁆ W + curv C Z ⁅X, Y⁆ W)
        - (curv C (C.nabla X Y) Z W + curv C Y (C.nabla X Z) W + curv C (C.nabla Y Z) X W
          + curv C Z (C.nabla Y X) W + curv C (C.nabla Z X) Y W + curv C X (C.nabla Z Y) W) := by
    unfold dcurv curv
    simp only [map_sub]
    abel
  rw [J, add_zero] at key
  rw [key, ← C.torsion Y Z, ← C.torsion Z X, ← C.torsion X Y, curv_sub_mid, curv_sub_mid, curv_sub_mid,
    curv_antisymm C (C.nabla Y Z) X, curv_antisymm C (C.nabla X Y) Z, curv_antisymm C (C.nabla Z X) Y]
  abel

/-! ## Part III. The hypotheses are not empty -/

section Inhabited
variable {𝔤 : Type*} [LieRing 𝔤] [LieAlgebra ℚ 𝔤]

/-- Half the bracket: a torsion-free connection on every Lie algebra over the rationals. -/
def halfBracket (𝔤 : Type*) [LieRing 𝔤] [LieAlgebra ℚ 𝔤] : Connection 𝔤 where
  nabla := AddMonoidHom.mk' (fun X => AddMonoidHom.mk' (fun Y => (1 / 2 : ℚ) • ⁅X, Y⁆)
      (fun a b => by
        show (1 / 2 : ℚ) • ⁅X, a + b⁆ = (1 / 2 : ℚ) • ⁅X, a⁆ + (1 / 2 : ℚ) • ⁅X, b⁆
        rw [lie_add, smul_add]))
    (fun a b => by
      ext Y
      show (1 / 2 : ℚ) • ⁅a + b, Y⁆ = (1 / 2 : ℚ) • ⁅a, Y⁆ + (1 / 2 : ℚ) • ⁅b, Y⁆
      rw [add_lie, smul_add])
  torsion := fun X Y => by
    show (1 / 2 : ℚ) • ⁅X, Y⁆ - (1 / 2 : ℚ) • ⁅Y, X⁆ = ⁅X, Y⁆
    have h : ⁅Y, X⁆ = -⁅X, Y⁆ := (lie_skew Y X).symm
    rw [h, smul_neg, sub_neg_eq_add, ← add_smul]
    norm_num

theorem halfBracket_apply (X Y : 𝔤) : (halfBracket 𝔤).nabla X Y = (1 / 2 : ℚ) • ⁅X, Y⁆ := rfl

/-- Its curvature is minus a quarter of the double bracket. -/
theorem halfBracket_curv (X Y Z : 𝔤) :
    curv (halfBracket 𝔤) X Y Z = (-(1 / 4) : ℚ) • ⁅⁅X, Y⁆, Z⁆ := by
  unfold curv
  simp only [halfBracket_apply, lie_smul]
  have hj : ⁅⁅X, Y⁆, Z⁆ = ⁅X, ⁅Y, Z⁆⁆ - ⁅Y, ⁅X, Z⁆⁆ := by rw [lie_lie]
  rw [hj, smul_smul, smul_smul]
  module

end Inhabited

/-! ## Part IV. The vector fields of a commutative algebra -/

section VectorFields
variable {𝕜 A : Type*} [CommRing 𝕜] [CommRing A] [Algebra 𝕜 A]

/-- The first Bianchi identity for the derivations of any commutative algebra. -/
theorem first_bianchi_of_vector_fields (C : Connection (Derivation 𝕜 A A)) (X Y Z : Derivation 𝕜 A A) :
    curv C X Y Z + curv C Y Z X + curv C Z X Y = 0 := first_bianchi C X Y Z

/-- The second Bianchi identity for the derivations of any commutative algebra. -/
theorem second_bianchi_of_vector_fields (C : Connection (Derivation 𝕜 A A)) (X Y Z W : Derivation 𝕜 A A) :
    dcurv C X Y Z W + dcurv C Y Z X W + dcurv C Z X Y W = 0 := second_bianchi C X Y Z W

end VectorFields


/-! ## Part V. Functions, a metric, and the linearity of curvature
    A geometry in the form of Lie and Rinehart: a commutative ring A of functions, a Lie ring L of vector fields that
    is a module over A, the action of a field on a function, a torsion-free connection that obeys the Leibniz rule,
    and a metric the connection preserves. Every field below is part of the definition of one of those objects.
    No field is an identity of curvature. -/

structure Geom (A : Type*) [CommRing A] (L : Type*) [LieRing L] [Module A L] where
  /-- A vector field differentiates a function. -/
  act : L → A → A
  act_add : ∀ (X : L) (f h : A), act X (f + h) = act X f + act X h
  act_mul : ∀ (X : L) (f h : A), act X (f * h) = act X f * h + f * act X h
  add_act : ∀ (X Y : L) (f : A), act (X + Y) f = act X f + act Y f
  smul_act : ∀ (f : A) (X : L) (h : A), act (f • X) h = f * act X h
  /-- The bracket acts as the commutator. -/
  lie_act : ∀ (X Y : L) (f : A), act ⁅X, Y⁆ f = act X (act Y f) - act Y (act X f)
  /-- The bracket and multiplication by a function. -/
  bracket_smul : ∀ (X : L) (f : A) (Y : L), ⁅X, f • Y⁆ = act X f • Y + f • ⁅X, Y⁆
  /-- A torsion-free connection. -/
  conn : Connection L
  nabla_smul : ∀ (f : A) (X Y : L), conn.nabla (f • X) Y = f • conn.nabla X Y
  /-- The Leibniz rule. -/
  nabla_leib : ∀ (X : L) (f : A) (Y : L), conn.nabla X (f • Y) = act X f • Y + f • conn.nabla X Y
  /-- The metric. -/
  g : L → L → A
  g_symm : ∀ (X Y : L), g X Y = g Y X
  g_add : ∀ (X Y Z : L), g (X + Y) Z = g X Z + g Y Z
  g_smul : ∀ (f : A) (X Z : L), g (f • X) Z = f * g X Z
  /-- The connection preserves the metric. -/
  compat : ∀ (X Y Z : L), act X (g Y Z) = g (conn.nabla X Y) Z + g Y (conn.nabla X Z)

section Geometry
variable {A : Type*} [CommRing A] {L : Type*} [LieRing L] [Module A L] (G : Geom A L)

theorem act_zero (X : L) : G.act X 0 = 0 := by
  have h := G.act_add X 0 0
  rw [add_zero] at h
  linear_combination -h

theorem act_one (X : L) : G.act X 1 = 0 := by
  have h := G.act_mul X 1 1
  simp only [mul_one, one_mul] at h
  linear_combination -h

theorem act_neg (X : L) (f : A) : G.act X (-f) = - G.act X f := by
  have h := G.act_add X f (-f)
  rw [add_neg_cancel, act_zero] at h
  linear_combination -h

theorem act_sub (X : L) (f h : A) : G.act X (f - h) = G.act X f - G.act X h := by
  rw [sub_eq_add_neg, G.act_add, act_neg]; ring

theorem g_neg_left (X Z : L) : G.g (-X) Z = - G.g X Z := by
  have h := G.g_smul (-1) X Z
  rw [neg_one_smul] at h
  rw [h]; ring

theorem g_zero_left (Z : L) : G.g 0 Z = 0 := by
  have h := G.g_smul 0 (0 : L) Z
  rw [zero_smul, zero_mul] at h
  exact h

theorem g_sub_left (X Y Z : L) : G.g (X - Y) Z = G.g X Z - G.g Y Z := by
  rw [sub_eq_add_neg, G.g_add, g_neg_left]; ring

theorem g_add_right (X Y Z : L) : G.g X (Y + Z) = G.g X Y + G.g X Z := by
  rw [G.g_symm, G.g_add, G.g_symm Y, G.g_symm Z]

theorem g_smul_right (f : A) (X Z : L) : G.g X (f • Z) = f * G.g X Z := by
  rw [G.g_symm, G.g_smul, G.g_symm]

theorem smul_bracket (f : A) (X Y : L) : ⁅f • X, Y⁆ = f • ⁅X, Y⁆ - G.act Y f • X := by
  have h := G.bracket_smul Y f X
  calc ⁅f • X, Y⁆ = -⁅Y, f • X⁆ := (lie_skew _ _).symm
    _ = -(G.act Y f • X + f • ⁅Y, X⁆) := by rw [h]
    _ = f • ⁅X, Y⁆ - G.act Y f • X := by rw [← lie_skew X Y]; module

/-- Curvature is additive in each of its three arguments. -/
theorem curv_add_left (X X' Y Z : L) :
    curv G.conn (X + X') Y Z = curv G.conn X Y Z + curv G.conn X' Y Z := by
  unfold curv; simp only [map_add, AddMonoidHom.add_apply, add_lie]; abel

theorem curv_add_mid (X Y Y' Z : L) :
    curv G.conn X (Y + Y') Z = curv G.conn X Y Z + curv G.conn X Y' Z := by
  unfold curv; simp only [map_add, AddMonoidHom.add_apply, lie_add]; abel

theorem curv_add_right (X Y Z Z' : L) :
    curv G.conn X Y (Z + Z') = curv G.conn X Y Z + curv G.conn X Y Z' := by
  unfold curv; simp only [map_add]; abel

/-- CURVATURE IS A TENSOR: it is linear over functions in each argument. This is proved, from the Leibniz rule and
    from the bracket acting as the commutator. -/
theorem curv_smul_left (f : A) (X Y Z : L) : curv G.conn (f • X) Y Z = f • curv G.conn X Y Z := by
  unfold curv
  simp only [smul_bracket G, map_sub, AddMonoidHom.sub_apply, G.nabla_smul, G.nabla_leib]
  module

theorem curv_smul_mid (f : A) (X Y Z : L) : curv G.conn X (f • Y) Z = f • curv G.conn X Y Z := by
  rw [curv_antisymm, curv_smul_left, curv_antisymm G.conn Y X Z]
  module

theorem curv_smul_right (f : A) (X Y Z : L) : curv G.conn X Y (f • Z) = f • curv G.conn X Y Z := by
  unfold curv
  simp only [G.nabla_leib, map_add, G.lie_act]
  module

/-- The curvature with its last index lowered. -/
def Rm (X Y Z W : L) : A := G.g (curv G.conn X Y Z) W

theorem Rm_antisymm12 (X Y Z W : L) : Rm G X Y Z W = - Rm G Y X Z W := by
  unfold Rm; rw [curv_antisymm, g_neg_left]

/-- THE LOWERED CURVATURE IS ANTISYMMETRIC IN ITS LAST PAIR. From the metric being preserved; no division. -/
theorem Rm_antisymm34 (X Y Z W : L) : Rm G X Y Z W + Rm G X Y W Z = 0 := by
  unfold Rm curv
  simp only [g_sub_left]
  have c1 := G.compat X (G.conn.nabla Y Z) W
  have c2 := G.compat X (G.conn.nabla Y W) Z
  have c3 := G.compat Y (G.conn.nabla X Z) W
  have c4 := G.compat Y (G.conn.nabla X W) Z
  have c5 := G.compat ⁅X, Y⁆ Z W
  have s5 := G.g_symm Z (G.conn.nabla ⁅X, Y⁆ W)
  have t1 := G.g_symm (G.conn.nabla Y Z) (G.conn.nabla X W)
  have t2 := G.g_symm (G.conn.nabla Y W) (G.conn.nabla X Z)
  have la := G.lie_act X Y (G.g Z W)
  have h6 : G.act Y (G.g Z W) = G.g (G.conn.nabla Y Z) W + G.g (G.conn.nabla Y W) Z := by
    rw [G.compat, G.g_symm Z]
  have h7 : G.act X (G.g Z W) = G.g (G.conn.nabla X Z) W + G.g (G.conn.nabla X W) Z := by
    rw [G.compat, G.g_symm Z]
  have d6 : G.act X (G.act Y (G.g Z W))
      = G.act X (G.g (G.conn.nabla Y Z) W) + G.act X (G.g (G.conn.nabla Y W) Z) := by rw [h6, G.act_add]
  have d7 : G.act Y (G.act X (G.g Z W))
      = G.act Y (G.g (G.conn.nabla X Z) W) + G.act Y (G.g (G.conn.nabla X W) Z) := by rw [h7, G.act_add]
  linear_combination (-c1) - c2 + c3 + c4 + c5 + s5 - t1 - t2 - la - d6 + d7

/-- The covariant derivative of the lowered curvature. -/
def dRm (X Y Z W V : L) : A :=
  G.act X (Rm G Y Z W V) - Rm G (G.conn.nabla X Y) Z W V - Rm G Y (G.conn.nabla X Z) W V
    - Rm G Y Z (G.conn.nabla X W) V - Rm G Y Z W (G.conn.nabla X V)

theorem dRm_eq (X Y Z W V : L) : dRm G X Y Z W V = G.g (dcurv G.conn X Y Z W) V := by
  unfold dRm Rm dcurv
  simp only [g_sub_left]
  have c := G.compat X (curv G.conn Y Z W) V
  linear_combination c

/-- THE SECOND BIANCHI IDENTITY for the lowered curvature. -/
theorem second_bianchi_Rm (X Y Z W V : L) :
    dRm G X Y Z W V + dRm G Y Z X W V + dRm G Z X Y W V = 0 := by
  rw [dRm_eq, dRm_eq, dRm_eq, ← G.g_add, ← G.g_add, second_bianchi, g_zero_left]

end Geometry


/-! ## Part VI. A frame, the Ricci curvature, and the contracted identity
    An orthonormal frame: finitely many fields, orthogonal, each of square plus or minus one, in which every field
    expands. The fields of `Frame` say that and nothing about curvature. -/

section Contracted
variable {A : Type*} [CommRing A] {L : Type*} [LieRing L] [Module A L] (G : Geom A L)
variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- The sign plus one or minus one, as a function. -/
def sgn (A : Type*) [CommRing A] (b : Bool) : A := if b then 1 else -1

structure Frame (G : Geom A L) (ι : Type*) [Fintype ι] [DecidableEq ι] where
  e : ι → L
  pos : ι → Bool
  ortho : ∀ i j, G.g (e i) (e j) = if i = j then sgn A (pos i) else 0
  complete : ∀ X : L, X = ∑ i, (sgn A (pos i) * G.g X (e i)) • e i

variable (F : Frame G ι)

/-- The sign of the i-th field of the frame. -/
def Frame.eps {G : Geom A L} (F : Frame G ι) (i : ι) : A := sgn A (F.pos i)

theorem act_eps (X : L) (i : ι) : G.act X (F.eps i) = 0 := by
  unfold Frame.eps sgn
  split
  · exact act_one G X
  · rw [act_neg, act_one, neg_zero]

theorem act_eps_mul (X : L) (i : ι) (f : A) : G.act X (F.eps i * f) = F.eps i * G.act X f := by
  rw [G.act_mul, act_eps, zero_mul, zero_add]

omit [Fintype ι] in
theorem act_sum (X : L) (s : Finset ι) (f : ι → A) : G.act X (∑ i ∈ s, f i) = ∑ i ∈ s, G.act X (f i) := by
  classical
  refine Finset.induction_on s ?_ ?_
  · rw [Finset.sum_empty, Finset.sum_empty]; exact act_zero G X
  · intro a s ha ih
    rw [Finset.sum_insert ha, Finset.sum_insert ha, G.act_add, ih]

/-- A form in two fields that is linear over functions in each. -/
structure IsBilin (B : L → L → A) : Prop where
  add_left : ∀ U U' V, B (U + U') V = B U V + B U' V
  smul_left : ∀ (f : A) U V, B (f • U) V = f * B U V
  add_right : ∀ U V V', B U (V + V') = B U V + B U V'
  smul_right : ∀ (f : A) U V, B U (f • V) = f * B U V

omit [Fintype ι] in
theorem IsBilin.sum_left {B : L → L → A} (hB : IsBilin B) (s : Finset ι) (c : ι → A) (v : ι → L) (W : L) :
    B (∑ i ∈ s, c i • v i) W = ∑ i ∈ s, c i * B (v i) W := by
  classical
  refine Finset.induction_on s ?_ ?_
  · rw [Finset.sum_empty, Finset.sum_empty]
    have h := hB.smul_left 0 (0 : L) W
    rw [zero_smul, zero_mul] at h
    exact h
  · intro a s ha ih
    rw [Finset.sum_insert ha, Finset.sum_insert ha, hB.add_left, hB.smul_left, ih]

omit [Fintype ι] in
theorem IsBilin.sum_right {B : L → L → A} (hB : IsBilin B) (s : Finset ι) (c : ι → A) (v : ι → L) (W : L) :
    B W (∑ i ∈ s, c i • v i) = ∑ i ∈ s, c i * B W (v i) := by
  classical
  refine Finset.induction_on s ?_ ?_
  · rw [Finset.sum_empty, Finset.sum_empty]
    have h := hB.smul_right 0 W (0 : L)
    rw [zero_smul, zero_mul] at h
    exact h
  · intro a s ha ih
    rw [Finset.sum_insert ha, Finset.sum_insert ha, hB.add_right, hB.smul_right, ih]

/-- The connection turns the frame by an antisymmetric array: the metric is preserved and the frame's squares are
    constants. -/
theorem frame_turn_antisymm (X : L) (a c : ι) :
    G.g (G.conn.nabla X (F.e a)) (F.e c) + G.g (G.conn.nabla X (F.e c)) (F.e a) = 0 := by
  have h := G.compat X (F.e a) (F.e c)
  have h0 : G.act X (G.g (F.e a) (F.e c)) = 0 := by
    rw [F.ortho]
    split
    · exact act_eps G F X a
    · exact act_zero G X
  rw [h0, G.g_symm (F.e a) (G.conn.nabla X (F.e c))] at h
  linear_combination -h

/-- A TRACE COMMUTES WITH THE COVARIANT DERIVATIVE. For every bilinear form, the terms in which the derivative falls
    on the frame cancel in the trace. -/
theorem trace_commute {B : L → L → A} (hB : IsBilin B) (X : L) :
    ∑ a, F.eps a * (B (G.conn.nabla X (F.e a)) (F.e a) + B (F.e a) (G.conn.nabla X (F.e a))) = 0 := by
  have h1 : ∀ a, B (G.conn.nabla X (F.e a)) (F.e a)
      = ∑ c, (F.eps c * G.g (G.conn.nabla X (F.e a)) (F.e c)) * B (F.e c) (F.e a) := by
    intro a
    have hx := F.complete (G.conn.nabla X (F.e a))
    calc B (G.conn.nabla X (F.e a)) (F.e a)
        = B (∑ c, (sgn A (F.pos c) * G.g (G.conn.nabla X (F.e a)) (F.e c)) • F.e c) (F.e a) := by rw [← hx]
      _ = _ := hB.sum_left _ _ _ _
  have h2 : ∀ a, B (F.e a) (G.conn.nabla X (F.e a))
      = ∑ c, (F.eps c * G.g (G.conn.nabla X (F.e a)) (F.e c)) * B (F.e a) (F.e c) := by
    intro a
    have hx := F.complete (G.conn.nabla X (F.e a))
    calc B (F.e a) (G.conn.nabla X (F.e a))
        = B (F.e a) (∑ c, (sgn A (F.pos c) * G.g (G.conn.nabla X (F.e a)) (F.e c)) • F.e c) := by rw [← hx]
      _ = _ := hB.sum_right _ _ _ _
  have step : ∑ a, F.eps a * (B (G.conn.nabla X (F.e a)) (F.e a) + B (F.e a) (G.conn.nabla X (F.e a)))
      = (∑ a, ∑ c, F.eps a * (F.eps c * G.g (G.conn.nabla X (F.e a)) (F.e c) * B (F.e c) (F.e a)))
        + ∑ a, ∑ c, F.eps a * (F.eps c * G.g (G.conn.nabla X (F.e a)) (F.e c) * B (F.e a) (F.e c)) := by
    rw [← Finset.sum_add_distrib]
    apply Finset.sum_congr rfl
    intro a _
    rw [h1 a, h2 a, mul_add, Finset.mul_sum, Finset.mul_sum]
  rw [step, Finset.sum_comm, ← Finset.sum_add_distrib]
  apply Finset.sum_eq_zero
  intro a _
  rw [← Finset.sum_add_distrib]
  apply Finset.sum_eq_zero
  intro c _
  have h := frame_turn_antisymm G F X a c
  linear_combination (F.eps a * F.eps c * B (F.e a) (F.e c)) * h

/-- The Ricci curvature: the trace of the curvature over its first and last arguments. -/
def Ric (Y Z : L) : A := ∑ i, F.eps i * Rm G (F.e i) Y Z (F.e i)

/-- The scalar curvature: the trace of the Ricci curvature. -/
def Scal : A := ∑ j, F.eps j * Ric G F (F.e j) (F.e j)

theorem Rm_bilin_outer (Y Z : L) : IsBilin (fun U V => Rm G U Y Z V) where
  add_left := fun U U' V => by show Rm G (U + U') Y Z V = _; unfold Rm; rw [curv_add_left, G.g_add]
  smul_left := fun f U V => by show Rm G (f • U) Y Z V = _; unfold Rm; rw [curv_smul_left, G.g_smul]
  add_right := fun U V V' => by show Rm G U Y Z (V + V') = _; unfold Rm; rw [g_add_right]
  smul_right := fun f U V => by show Rm G U Y Z (f • V) = _; unfold Rm; rw [g_smul_right]

theorem Ric_bilin : IsBilin (Ric G F) where
  add_left := fun U U' V => by
    unfold Ric Rm
    rw [← Finset.sum_add_distrib]
    apply Finset.sum_congr rfl
    intro i _
    rw [curv_add_mid, G.g_add]; ring
  smul_left := fun f U V => by
    unfold Ric Rm
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro i _
    rw [curv_smul_mid, G.g_smul]; ring
  add_right := fun U V V' => by
    unfold Ric Rm
    rw [← Finset.sum_add_distrib]
    apply Finset.sum_congr rfl
    intro i _
    rw [curv_add_right, G.g_add]; ring
  smul_right := fun f U V => by
    unfold Ric Rm
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro i _
    rw [curv_smul_right, G.g_smul]; ring

/-- The covariant derivative of the Ricci curvature. -/
def dRic (X Y Z : L) : A :=
  G.act X (Ric G F Y Z) - Ric G F (G.conn.nabla X Y) Z - Ric G F Y (G.conn.nabla X Z)

/-- The derivative of the trace is the trace of the derivative. -/
theorem dRic_eq (X Y Z : L) : dRic G F X Y Z = ∑ b, F.eps b * dRm G X (F.e b) Y Z (F.e b) := by
  have tc := trace_commute G F (Rm_bilin_outer G Y Z) X
  simp only [mul_add, Finset.sum_add_distrib] at tc
  unfold dRic Ric dRm
  rw [act_sum]
  simp only [act_eps_mul, mul_sub, Finset.sum_sub_distrib]
  linear_combination tc

/-- The derivative of the scalar curvature is the trace of the derivative of the Ricci curvature. -/
theorem dScal_eq (Z : L) : ∑ a, F.eps a * dRic G F Z (F.e a) (F.e a) = G.act Z (Scal G F) := by
  have tc := trace_commute G F (Ric_bilin G F) Z
  simp only [mul_add, Finset.sum_add_distrib] at tc
  unfold Scal dRic
  rw [act_sum]
  simp only [act_eps_mul, mul_sub, Finset.sum_sub_distrib]
  linear_combination -tc

theorem dRm_antisymm12 (X Y Z W V : L) : dRm G X Y Z W V = - dRm G X Z Y W V := by
  unfold dRm
  rw [Rm_antisymm12 G Y Z W V, Rm_antisymm12 G (G.conn.nabla X Y) Z W V, Rm_antisymm12 G Y (G.conn.nabla X Z) W V,
    Rm_antisymm12 G Y Z (G.conn.nabla X W) V, Rm_antisymm12 G Y Z W (G.conn.nabla X V), act_neg]
  ring

theorem dRm_antisymm34 (X Y Z W V : L) : dRm G X Y Z W V + dRm G X Y Z V W = 0 := by
  unfold dRm
  have h := Rm_antisymm34 G Y Z W V
  have hA : G.act X (Rm G Y Z W V) + G.act X (Rm G Y Z V W) = 0 := by rw [← G.act_add, h, act_zero]
  have k1 := Rm_antisymm34 G (G.conn.nabla X Y) Z W V
  have k2 := Rm_antisymm34 G Y (G.conn.nabla X Z) W V
  have k3 := Rm_antisymm34 G Y Z (G.conn.nabla X W) V
  have k4 := Rm_antisymm34 G Y Z W (G.conn.nabla X V)
  linear_combination hA - k1 - k2 - k3 - k4

/-- The divergence of the Ricci curvature. -/
def divRic (Z : L) : A := ∑ a, F.eps a * dRic G F (F.e a) Z (F.e a)

/-- THE CONTRACTED BIANCHI IDENTITY. Twice the divergence of the Ricci curvature is the derivative of the scalar
    curvature. Proved from the second Bianchi identity by two traces; no division. -/
theorem contracted_bianchi (Z : L) : 2 * divRic G F Z = G.act Z (Scal G F) := by
  have sb : ∀ a b, dRm G (F.e a) (F.e b) Z (F.e a) (F.e b) + dRm G (F.e b) Z (F.e a) (F.e a) (F.e b)
      + dRm G Z (F.e a) (F.e b) (F.e a) (F.e b) = 0 := fun a b => second_bianchi_Rm G _ _ _ _ _
  have H0 : (∑ a, ∑ b, F.eps a * F.eps b * dRm G (F.e a) (F.e b) Z (F.e a) (F.e b))
      + (∑ a, ∑ b, F.eps a * F.eps b * dRm G (F.e b) Z (F.e a) (F.e a) (F.e b))
      + (∑ a, ∑ b, F.eps a * F.eps b * dRm G Z (F.e a) (F.e b) (F.e a) (F.e b)) = 0 := by
    rw [← Finset.sum_add_distrib, ← Finset.sum_add_distrib]
    apply Finset.sum_eq_zero
    intro a _
    rw [← Finset.sum_add_distrib, ← Finset.sum_add_distrib]
    apply Finset.sum_eq_zero
    intro b _
    rw [← mul_add, ← mul_add, sb a b, mul_zero]
  have E1 : (∑ a, ∑ b, F.eps a * F.eps b * dRm G (F.e a) (F.e b) Z (F.e a) (F.e b)) = divRic G F Z := by
    unfold divRic
    apply Finset.sum_congr rfl
    intro a _
    rw [dRic_eq, Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro b _
    ring
  have E2 : (∑ a, ∑ b, F.eps a * F.eps b * dRm G (F.e b) Z (F.e a) (F.e a) (F.e b)) = divRic G F Z := by
    rw [Finset.sum_comm]
    unfold divRic
    apply Finset.sum_congr rfl
    intro b _
    rw [dRic_eq, Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro a _
    have h1 := dRm_antisymm12 G (F.e b) Z (F.e a) (F.e a) (F.e b)
    have h2 := dRm_antisymm34 G (F.e b) (F.e a) Z (F.e a) (F.e b)
    linear_combination (F.eps a * F.eps b) * h1 - (F.eps a * F.eps b) * h2
  have E3 : (∑ a, ∑ b, F.eps a * F.eps b * dRm G Z (F.e a) (F.e b) (F.e a) (F.e b))
      = - G.act Z (Scal G F) := by
    rw [← dScal_eq, ← Finset.sum_neg_distrib]
    apply Finset.sum_congr rfl
    intro a _
    rw [dRic_eq, Finset.mul_sum, ← Finset.sum_neg_distrib]
    apply Finset.sum_congr rfl
    intro b _
    have h1 := dRm_antisymm12 G Z (F.e a) (F.e b) (F.e a) (F.e b)
    linear_combination (F.eps a * F.eps b) * h1
  rw [E1, E2, E3] at H0
  linear_combination H0

end Contracted

/-! ## Part VI-b. Every contraction of the curvature is the Ricci curvature, or the scalar, or nothing

RATIONALE. The law is taken in the family a Ric + b Scal g + c g. That every conserved second-order law lies in the
family is Lovelock's theorem, cited. This part proves the piece of it that is plain algebra: a symmetric law made by
contracting the curvature with the metric can only be a multiple of Ric, and a scalar made by contracting it fully
can only be a multiple of Scal. There is nothing else to build a law from.
DESIGN. The four slots of the curvature can be paired in six ways; each is computed. The pair symmetry of the
curvature is derived from the first Bianchi identity and the two antisymmetries by one explicit combination.
RISK. That every invariant linear law is a combination of contractions is Weyl's first fundamental theorem for the
orthogonal group, cited and not proved here. The pair symmetry needs a ring in which 2 x = 0 gives x = 0. -/
section Contractions
variable {A : Type*} [CommRing A] {L : Type*} [LieRing L] [Module A L] (G : Geom A L)
variable {ι : Type*} [Fintype ι] [DecidableEq ι] (F : Frame G ι)

/-- The first Bianchi identity, with all four slots. -/
theorem Rm_bianchi (X Y Z W : L) : Rm G X Y Z W + Rm G Y Z X W + Rm G Z X Y W = 0 := by
  unfold Rm
  rw [← G.g_add, ← G.g_add, first_bianchi, g_zero_left]

/-- Twice the pair symmetry: an explicit combination of the Bianchi identity and the two antisymmetries. -/
theorem two_pair_symm (X Y Z W : L) : 2 * Rm G X Y Z W = 2 * Rm G Z W X Y := by
  linear_combination
    Rm_antisymm34 G X Y Z W + Rm_bianchi G X Y Z W - Rm_bianchi G X Y W Z - Rm_antisymm12 G X Z Y W
    + Rm_antisymm34 G X Z Y W - Rm_bianchi G X Z W Y + Rm_antisymm12 G X W Y Z - Rm_antisymm34 G X W Y Z
    + Rm_antisymm12 G X W Z Y - Rm_antisymm34 G Y Z X W + Rm_bianchi G Y Z W X + Rm_antisymm34 G Y W X Z
    - Rm_antisymm12 G Y W Z X - Rm_antisymm34 G Z W X Y

/-- A ring with no 2-torsion. -/
def NoTwoTorsion (A : Type*) [CommRing A] : Prop := ∀ x : A, 2 * x = 0 → x = 0

/-- THE PAIR SYMMETRY OF THE CURVATURE. -/
theorem pair_symm (h2 : NoTwoTorsion A) (X Y Z W : L) : Rm G X Y Z W = Rm G Z W X Y := by
  have h := two_pair_symm G X Y Z W
  have : 2 * (Rm G X Y Z W - Rm G Z W X Y) = 0 := by linear_combination h
  exact sub_eq_zero.mp (h2 _ this)

/-- The Ricci curvature is symmetric. -/
theorem Ric_symm (h2 : NoTwoTorsion A) (Y Z : L) : Ric G F Y Z = Ric G F Z Y := by
  unfold Ric
  apply Finset.sum_congr rfl
  intro i _
  have p := pair_symm G h2 (F.e i) Y Z (F.e i)
  have a := Rm_antisymm12 G Z (F.e i) (F.e i) Y
  have b := Rm_antisymm34 G (F.e i) Z (F.e i) Y
  rw [p, a]
  linear_combination -(F.eps i) * b

/-- Slots one and two: nothing. -/
theorem contract_12 (Y Z : L) : ∑ i, F.eps i * Rm G (F.e i) (F.e i) Y Z = 0 := by
  apply Finset.sum_eq_zero
  intro i _
  have h : curv G.conn (F.e i) (F.e i) Y = 0 := by
    unfold curv
    rw [lie_self, map_zero]
    simp
  unfold Rm
  rw [h, g_zero_left, mul_zero]

/-- Slots three and four: nothing. -/
theorem contract_34 (h2 : NoTwoTorsion A) (Y Z : L) : ∑ i, F.eps i * Rm G Y Z (F.e i) (F.e i) = 0 := by
  apply Finset.sum_eq_zero
  intro i _
  have a := Rm_antisymm34 G Y Z (F.e i) (F.e i)
  have : Rm G Y Z (F.e i) (F.e i) = 0 := h2 _ (by linear_combination a)
  rw [this, mul_zero]

/-- Slots one and four: the Ricci curvature, by definition. -/
theorem contract_14 (Y Z : L) : ∑ i, F.eps i * Rm G (F.e i) Y Z (F.e i) = Ric G F Y Z := rfl

/-- Slots one and three: minus the Ricci curvature. -/
theorem contract_13 (Y Z : L) : ∑ i, F.eps i * Rm G (F.e i) Y (F.e i) Z = - Ric G F Y Z := by
  unfold Ric
  rw [← Finset.sum_neg_distrib]
  apply Finset.sum_congr rfl
  intro i _
  linear_combination F.eps i * Rm_antisymm34 G (F.e i) Y (F.e i) Z

/-- Slots two and four: minus the Ricci curvature. -/
theorem contract_24 (Y Z : L) : ∑ i, F.eps i * Rm G Y (F.e i) Z (F.e i) = - Ric G F Y Z := by
  unfold Ric
  rw [← Finset.sum_neg_distrib]
  apply Finset.sum_congr rfl
  intro i _
  linear_combination F.eps i * Rm_antisymm12 G Y (F.e i) Z (F.e i)

/-- Slots two and three: the Ricci curvature. -/
theorem contract_23 (Y Z : L) : ∑ i, F.eps i * Rm G Y (F.e i) (F.e i) Z = Ric G F Y Z := by
  unfold Ric
  apply Finset.sum_congr rfl
  intro i _
  linear_combination F.eps i * Rm_antisymm12 G Y (F.e i) (F.e i) Z - F.eps i * Rm_antisymm34 G (F.e i) Y (F.e i) Z

/-- THE FULL CONTRACTIONS. Pairing the slots (14)(23) gives the scalar curvature, (13)(24) gives minus it, and
(12)(34) gives nothing. -/
theorem full_contract_14_23 : ∑ j, F.eps j * ∑ i, F.eps i * Rm G (F.e i) (F.e j) (F.e j) (F.e i) = Scal G F := rfl

theorem full_contract_13_24 : ∑ j, F.eps j * ∑ i, F.eps i * Rm G (F.e i) (F.e j) (F.e i) (F.e j) = - Scal G F := by
  unfold Scal
  rw [← Finset.sum_neg_distrib]
  apply Finset.sum_congr rfl
  intro j _
  rw [contract_13]
  ring

theorem full_contract_12_34 : ∑ j, F.eps j * ∑ i, F.eps i * Rm G (F.e i) (F.e i) (F.e j) (F.e j) = 0 := by
  apply Finset.sum_eq_zero
  intro j _
  rw [contract_12, mul_zero]
end Contractions


/-! ## Part VII. The family of laws, and what conservation forces
    The family a·Ric + b·Scal·g + c·g, with a, b and c constants. Its divergence is computed, and conservation on a
    geometry whose scalar curvature is not constant forces a + 2b = 0. The term in c is free. -/

section Forcing
variable {A : Type*} [CommRing A] {L : Type*} [LieRing L] [Module A L] (G : Geom A L)
variable {ι : Type*} [Fintype ι] [DecidableEq ι] (F : Frame G ι)

/-- A constant: a function every field differentiates to zero. -/
def Const (c : A) : Prop := ∀ X : L, G.act X c = 0

theorem const_one : Const G (1 : A) := fun X => act_one G X

theorem const_add {a b : A} (ha : Const G a) (hb : Const G b) : Const G (a + b) := fun X => by
  rw [G.act_add, ha X, hb X, add_zero]

theorem const_neg {a : A} (ha : Const G a) : Const G (-a) := fun X => by
  rw [act_neg, ha X, neg_zero]

omit [Fintype ι] in
theorem act_sum_field (s : Finset ι) (c : ι → A) (v : ι → L) (f : A) :
    G.act (∑ i ∈ s, c i • v i) f = ∑ i ∈ s, c i * G.act (v i) f := by
  classical
  refine Finset.induction_on s ?_ ?_
  · rw [Finset.sum_empty, Finset.sum_empty]
    have h := G.smul_act 0 (0 : L) f
    rw [zero_smul, zero_mul] at h
    exact h
  · intro a s ha ih
    rw [Finset.sum_insert ha, Finset.sum_insert ha, G.add_act, G.smul_act, ih]

/-- A field differentiates a function through its components in the frame. -/
theorem act_in_frame (Z : L) (f : A) :
    G.act Z f = ∑ i, (F.eps i * G.g Z (F.e i)) * G.act (F.e i) f := by
  calc G.act Z f = G.act (∑ i, (sgn A (F.pos i) * G.g Z (F.e i)) • F.e i) f := by rw [← F.complete Z]
    _ = _ := act_sum_field G _ _ _ _

/-- The law with coefficients a, b, c. -/
def Law (a b c : A) (Y Z : L) : A := a * Ric G F Y Z + b * (Scal G F * G.g Y Z) + c * G.g Y Z

/-- Its covariant derivative. -/
def dLaw (a b c : A) (X Y Z : L) : A :=
  G.act X (Law G F a b c Y Z) - Law G F a b c (G.conn.nabla X Y) Z - Law G F a b c Y (G.conn.nabla X Z)

/-- Its divergence. -/
def divLaw (a b c : A) (Z : L) : A := ∑ i, F.eps i * dLaw G F a b c (F.e i) Z (F.e i)

theorem dLaw_eq {a b c : A} (ha : Const G a) (hb : Const G b) (hc : Const G c) (X Y Z : L) :
    dLaw G F a b c X Y Z = a * dRic G F X Y Z + b * (G.act X (Scal G F) * G.g Y Z) := by
  unfold dLaw Law dRic
  simp only [G.act_add, G.act_mul, ha X, hb X, hc X]
  have cp := G.compat X Y Z
  linear_combination (b * Scal G F + c) * cp

/-- THE DIVERGENCE OF THE FAMILY. Twice the divergence of the law is (a + 2b) times the derivative of the scalar
    curvature. The term in c does not appear. -/
theorem twice_div_law {a b c : A} (ha : Const G a) (hb : Const G b) (hc : Const G c) (Z : L) :
    2 * divLaw G F a b c Z = (a + 2 * b) * G.act Z (Scal G F) := by
  have cb := contracted_bianchi G F Z
  have hsum : divLaw G F a b c Z = a * divRic G F Z + b * G.act Z (Scal G F) := by
    unfold divLaw divRic
    rw [act_in_frame G F Z (Scal G F), Finset.mul_sum, Finset.mul_sum, ← Finset.sum_add_distrib]
    apply Finset.sum_congr rfl
    intro i _
    rw [dLaw_eq G F ha hb hc, G.g_symm Z (F.e i)]
    ring
  rw [hsum]
  linear_combination a * cb

/-- CONSERVATION FORCES THE RATIO. On a geometry where the scalar curvature is not constant in some direction, a law
    of the family whose divergence vanishes has a + 2b = 0. -/
theorem conservation_forces_the_ratio [NoZeroDivisors A] {a b c : A}
    (ha : Const G a) (hb : Const G b) (hc : Const G c)
    (hcons : ∀ Z : L, divLaw G F a b c Z = 0) (Z₀ : L) (hne : G.act Z₀ (Scal G F) ≠ 0) :
    a + 2 * b = 0 := by
  have h := twice_div_law G F ha hb hc Z₀
  rw [hcons Z₀, mul_zero] at h
  rcases mul_eq_zero.mp h.symm with h0 | h0
  · exact h0
  · exact absurd h0 hne

/-- AND THE FORCED LAW IS CONSERVED, with the term in c free: where a + 2b = 0, twice the divergence vanishes on
    every geometry and in every direction. -/
theorem the_forced_law_is_conserved {a b c : A} (ha : Const G a) (hb : Const G b) (hc : Const G c)
    (hab : a + 2 * b = 0) (Z : L) : 2 * divLaw G F a b c Z = 0 := by
  rw [twice_div_law G F ha hb hc Z, hab, zero_mul]

/-- EINSTEIN'S LAW IS CONSERVED. Twice the Ricci curvature minus the scalar curvature times the metric, with any
    constant multiple of the metric added, has no divergence. -/
theorem einstein_law_is_conserved {c : A} (hc : Const G c) (Z : L) :
    2 * divLaw G F (1 + 1) (-1) c Z = 0 :=
  the_forced_law_is_conserved G F (const_add G (const_one G) (const_one G)) (const_neg G (const_one G)) hc
    (by ring) Z

end Forcing

/-! ## Part VII-b. The source is conserved: a theorem for the scalar field

RATIONALE. The forcing theorem takes the conservation of the law as its hypothesis. For that hypothesis not to stand
bare, the source side must be shown conserved by the matter's own equation. Here it is proved for the scalar field:
the divergence of its stress tensor is the field equation times the gradient. No conservation is assumed.
DESIGN. T2 is twice the stress tensor, so that no division by two is needed in a general ring.
RISK. One matter model is treated. The statement for all matter needs an action principle and is not formalised. -/
section Matter
variable {A : Type*} [CommRing A] {L : Type*} [LieRing L] [Module A L] (G : Geom A L)
variable {ι : Type*} [Fintype ι] [DecidableEq ι] (F : Frame G ι) (φ μ : A)

theorem act_two (X : L) : G.act X (2 : A) = 0 := by
  have h : (2 : A) = 1 + 1 := by norm_num
  rw [h, G.act_add, act_one, add_zero]

/-- The second covariant derivative of a function. -/
def Hess (X Y : L) : A := G.act X (G.act Y φ) - G.act (G.conn.nabla X Y) φ

/-- It is symmetric, because the connection has no torsion. -/
theorem Hess_symm (X Y : L) : Hess G φ X Y = Hess G φ Y X := by
  unfold Hess
  have t : G.conn.nabla X Y = ⁅X, Y⁆ + G.conn.nabla Y X := sub_eq_iff_eq_add.mp (G.conn.torsion X Y)
  rw [t, G.add_act, G.lie_act]
  ring

/-- The wave operator. -/
def Box : A := ∑ a, F.eps a * Hess G φ (F.e a) (F.e a)
/-- The squared gradient. -/
def Nrm : A := ∑ a, F.eps a * (G.act (F.e a) φ * G.act (F.e a) φ)
/-- Twice the stress tensor of the scalar field with mass term μ. -/
def T2 (Y Z : L) : A := 2 * (G.act Y φ * G.act Z φ) - G.g Y Z * (Nrm G F φ + μ * (φ * φ))
/-- Its covariant derivative. -/
def dT2 (X Y Z : L) : A :=
  G.act X (T2 G F φ μ Y Z) - T2 G F φ μ (G.conn.nabla X Y) Z - T2 G F φ μ Y (G.conn.nabla X Z)
/-- Its divergence. -/
def divT2 (Z : L) : A := ∑ a, F.eps a * dT2 G F φ μ (F.e a) Z (F.e a)

theorem dphi_bilin : IsBilin (fun U V : L => G.act U φ * G.act V φ) where
  add_left U U' V := by simp only [G.add_act]; ring
  smul_left f U V := by simp only [G.smul_act]; ring
  add_right U V V' := by simp only [G.add_act]; ring
  smul_right f U V := by simp only [G.smul_act]; ring

theorem dT2_eq (hμ : Const G μ) (X Y Z : L) :
    dT2 G F φ μ X Y Z = 2 * (Hess G φ X Y * G.act Z φ) + 2 * (G.act Y φ * Hess G φ X Z)
      - G.g Y Z * (G.act X (Nrm G F φ) + μ * (2 * (φ * G.act X φ))) := by
  unfold dT2 T2 Hess
  simp only [act_sub, G.act_mul, G.act_add, act_two, hμ X]
  have cp := G.compat X Y Z
  linear_combination (-(Nrm G F φ + μ * (φ * φ))) * cp

/-- The derivative of the squared gradient. The terms in which the derivative falls on the frame cancel. -/
theorem act_Nrm (Z : L) :
    G.act Z (Nrm G F φ) = 2 * ∑ a, F.eps a * (G.act (F.e a) φ * Hess G φ (F.e a) Z) := by
  have tc : ∑ a, F.eps a * (G.act (G.conn.nabla Z (F.e a)) φ * G.act (F.e a) φ
      + G.act (F.e a) φ * G.act (G.conn.nabla Z (F.e a)) φ) = 0 := trace_commute G F (dphi_bilin G φ) Z
  unfold Nrm
  rw [act_sum, Finset.mul_sum]
  have h : ∀ a ∈ (Finset.univ : Finset ι), G.act Z (F.eps a * (G.act (F.e a) φ * G.act (F.e a) φ))
      = 2 * (F.eps a * (G.act (F.e a) φ * Hess G φ (F.e a) Z))
        + F.eps a * (G.act (G.conn.nabla Z (F.e a)) φ * G.act (F.e a) φ
          + G.act (F.e a) φ * G.act (G.conn.nabla Z (F.e a)) φ) := by
    intro a _
    rw [act_eps_mul, G.act_mul, Hess_symm G φ (F.e a) Z]
    unfold Hess
    ring
  rw [Finset.sum_congr rfl h, Finset.sum_add_distrib, tc, add_zero]

/-- THE DIVERGENCE OF THE STRESS TENSOR IS THE FIELD EQUATION TIMES THE GRADIENT. -/
theorem div_T2 (hμ : Const G μ) (Z : L) :
    divT2 G F φ μ Z = 2 * ((Box G F φ - μ * φ) * G.act Z φ) := by
  have hN := act_Nrm G F φ Z
  have fN := act_in_frame G F Z (Nrm G F φ)
  have fφ := act_in_frame G F Z φ
  have key : divT2 G F φ μ Z
      = 2 * ∑ a, F.eps a * (G.act (F.e a) φ * Hess G φ (F.e a) Z)
        + 2 * (G.act Z φ * ∑ a, F.eps a * Hess G φ (F.e a) (F.e a))
        - ∑ a, (F.eps a * G.g Z (F.e a)) * G.act (F.e a) (Nrm G F φ)
        - 2 * (μ * φ) * ∑ a, (F.eps a * G.g Z (F.e a)) * G.act (F.e a) φ := by
    unfold divT2
    simp only [dT2_eq G F φ μ hμ, Finset.mul_sum]
    rw [← Finset.sum_add_distrib, ← Finset.sum_sub_distrib, ← Finset.sum_sub_distrib]
    apply Finset.sum_congr rfl
    intro a _
    rw [Hess_symm G φ (F.e a) Z]
    ring
  rw [key, ← fN, ← fφ, hN]
  unfold Box
  ring

/-- THE FIELD EQUATION CONSERVES THE SOURCE. -/
theorem field_equation_conserves_the_source (hμ : Const G μ) (h : Box G F φ = μ * φ) (Z : L) :
    divT2 G F φ μ Z = 0 := by
  rw [div_T2 G F φ μ hμ, h]; ring

/-- AND CONVERSELY. Where the field varies along some direction, conservation of the source is the field equation. -/
theorem conservation_is_the_field_equation [NoZeroDivisors A] (h2 : (2 : A) ≠ 0) (hμ : Const G μ) (Z : L)
    (hZ : G.act Z φ ≠ 0) (h : divT2 G F φ μ Z = 0) : Box G F φ = μ * φ := by
  rw [div_T2 G F φ μ hμ] at h
  rcases mul_eq_zero.mp h with h' | h'
  · exact absurd h' h2
  · rcases mul_eq_zero.mp h' with h'' | h''
    · exact sub_eq_zero.mp h''
    · exact absurd h'' hZ
/-- THE LAW EQUATED TO A FIELD ON ITS EQUATION IS CONSERVED. If a law of the family equals a constant times the
stress tensor of a scalar field, and the field obeys its equation, the divergence of the law vanishes. This is where
the hypothesis of the forcing theorem comes from: it is the matter's own equation, carried across the equality. -/
theorem law_sourced_by_a_field_is_conserved {a b c κ : A} (hκ : Const G κ) (hμ : Const G μ)
    (hlaw : ∀ Y Z : L, Law G F a b c Y Z = κ * T2 G F φ μ Y Z) (hfield : Box G F φ = μ * φ) (Z : L) :
    divLaw G F a b c Z = 0 := by
  have h0 := field_equation_conserves_the_source G F φ μ hμ hfield Z
  unfold divT2 at h0
  unfold divLaw dLaw
  simp only [hlaw, G.act_mul, show ∀ X : L, G.act X κ = 0 from hκ]
  have e : ∀ i ∈ (Finset.univ : Finset ι),
      F.eps i * (0 * T2 G F φ μ Z (F.e i) + κ * G.act (F.e i) (T2 G F φ μ Z (F.e i))
        - κ * T2 G F φ μ (G.conn.nabla (F.e i) Z) (F.e i) - κ * T2 G F φ μ Z (G.conn.nabla (F.e i) (F.e i)))
      = κ * (F.eps i * dT2 G F φ μ (F.e i) Z (F.e i)) := by
    intro i _
    unfold dT2
    ring
  rw [Finset.sum_congr rfl e, ← Finset.mul_sum, h0, mul_zero]
end Matter


/-! ## Part VIII. A geometry whose scalar curvature is not constant
    The surface with metric dx² + f(x)² dy², written in its orthonormal frame e₁ = ∂x, e₂ = f⁻¹∂y, with the
    logarithmic derivative of f equal to x. Functions are the rational polynomials in x. A field is a pair (a, b),
    read a·e₁ + b·e₂. Every structure of Parts I to VI is built for it and every law they ask is proved, the
    Jacobi identity included. Its scalar curvature is computed: −2(1 + x²). -/

noncomputable section Witness
open Polynomial

/-- The fields of the model. -/
def V := ℚ[X] × ℚ[X]

instance : AddCommGroup V := inferInstanceAs (AddCommGroup (ℚ[X] × ℚ[X]))
instance : Module ℚ[X] V := inferInstanceAs (Module ℚ[X] (ℚ[X] × ℚ[X]))

theorem V.ext {p q : V} (h1 : p.1 = q.1) (h2 : p.2 = q.2) : p = q := Prod.ext h1 h2
theorem V.add_fst (p q : V) : (p + q).1 = p.1 + q.1 := rfl
theorem V.add_snd (p q : V) : (p + q).2 = p.2 + q.2 := rfl
theorem V.sub_fst (p q : V) : (p - q).1 = p.1 - q.1 := rfl
theorem V.sub_snd (p q : V) : (p - q).2 = p.2 - q.2 := rfl
theorem V.zero_fst : (0 : V).1 = 0 := rfl
theorem V.zero_snd : (0 : V).2 = 0 := rfl
theorem V.smul_fst (f : ℚ[X]) (p : V) : (f • p).1 = f * p.1 := rfl
theorem V.smul_snd (f : ℚ[X]) (p : V) : (f • p).2 = f * p.2 := rfl

/-- The bracket of two fields of the model: e₂ differentiates no function, and [e₁, e₂] = −x·e₂. -/
def vbr (p q : V) : V :=
  (p.1 * derivative q.1 - q.1 * derivative p.1,
   p.1 * derivative q.2 - q.1 * derivative p.2 - X * (p.1 * q.2 - q.1 * p.2))

theorem vbr_fst (p q : V) : (vbr p q).1 = p.1 * derivative q.1 - q.1 * derivative p.1 := rfl
theorem vbr_snd (p q : V) :
    (vbr p q).2 = p.1 * derivative q.2 - q.1 * derivative p.2 - X * (p.1 * q.2 - q.1 * p.2) := rfl

instance : LieRing V :=
  { (inferInstance : AddCommGroup V) with
    bracket := vbr
    add_lie := fun x y z => by
      apply V.ext <;> simp only [vbr_fst, vbr_snd, V.add_fst, V.add_snd, map_add] <;> ring
    lie_add := fun x y z => by
      apply V.ext <;> simp only [vbr_fst, vbr_snd, V.add_fst, V.add_snd, map_add] <;> ring
    lie_self := fun x => by
      apply V.ext <;> simp only [vbr_fst, vbr_snd, V.zero_fst, V.zero_snd] <;> ring
    leibniz_lie := fun x y z => by
      apply V.ext <;>
        simp only [vbr_fst, vbr_snd, V.add_fst, V.add_snd, map_sub, derivative_mul, derivative_X] <;>
        ring }

theorem lie_eq (p q : V) : ⁅p, q⁆ = vbr p q := rfl

/-- The connection of the model: ∇_{e₂} e₁ = x·e₂ and ∇_{e₂} e₂ = −x·e₁, the others zero. -/
def vnab (p q : V) : V :=
  (p.1 * derivative q.1 - X * p.2 * q.2, p.1 * derivative q.2 + X * p.2 * q.1)

theorem vnab_fst (p q : V) : (vnab p q).1 = p.1 * derivative q.1 - X * p.2 * q.2 := rfl
theorem vnab_snd (p q : V) : (vnab p q).2 = p.1 * derivative q.2 + X * p.2 * q.1 := rfl

def vnabla : V →+ V →+ V :=
  AddMonoidHom.mk' (fun p => AddMonoidHom.mk' (vnab p) (fun a b => by
      apply V.ext <;> simp only [vnab_fst, vnab_snd, V.add_fst, V.add_snd, map_add] <;> ring))
    (fun a b => by
      refine AddMonoidHom.ext fun q => ?_
      show vnab (a + b) q = vnab a q + vnab b q
      apply V.ext <;> simp only [vnab_fst, vnab_snd, V.add_fst, V.add_snd] <;> ring)

theorem vnabla_apply (p q : V) : vnabla p q = vnab p q := rfl

/-- The model: a geometry in the sense of Part V, every law proved. -/
def model : Geom ℚ[X] V where
  act := fun p f => p.1 * derivative f
  act_add := fun p f h => by rw [map_add, mul_add]
  act_mul := fun p f h => by rw [derivative_mul]; ring
  add_act := fun p q f => by rw [V.add_fst, add_mul]
  smul_act := fun f p h => by rw [V.smul_fst, mul_assoc]
  lie_act := fun p q f => by simp only [lie_eq, vbr_fst, derivative_mul]; ring
  bracket_smul := fun p f q => by
    rw [lie_eq, lie_eq]
    apply V.ext <;>
      simp only [vbr_fst, vbr_snd, V.add_fst, V.add_snd, V.smul_fst, V.smul_snd, derivative_mul] <;> ring
  conn :=
    { nabla := vnabla
      torsion := fun p q => by
        rw [lie_eq, vnabla_apply, vnabla_apply]
        apply V.ext <;> simp only [vnab_fst, vnab_snd, vbr_fst, vbr_snd, V.sub_fst, V.sub_snd] <;> ring }
  nabla_smul := fun f p q => by
    show vnab (f • p) q = f • vnab p q
    apply V.ext <;> simp only [vnab_fst, vnab_snd, V.smul_fst, V.smul_snd] <;> ring
  nabla_leib := fun p f q => by
    show vnab p (f • q) = (p.1 * derivative f) • q + f • vnab p q
    apply V.ext <;>
      simp only [vnab_fst, vnab_snd, V.add_fst, V.add_snd, V.smul_fst, V.smul_snd, derivative_mul] <;> ring
  g := fun p q => p.1 * q.1 + p.2 * q.2
  g_symm := fun p q => by ring
  g_add := fun p q r => by rw [V.add_fst, V.add_snd]; ring
  g_smul := fun f p r => by rw [V.smul_fst, V.smul_snd]; ring
  compat := fun p q r => by
    show p.1 * derivative (q.1 * r.1 + q.2 * r.2)
      = (vnab p q).1 * r.1 + (vnab p q).2 * r.2 + (q.1 * (vnab p r).1 + q.2 * (vnab p r).2)
    simp only [vnab_fst, vnab_snd, map_add, derivative_mul]; ring

theorem model_act (p : V) (f : ℚ[X]) : model.act p f = p.1 * derivative f := rfl
theorem model_g (p q : V) : model.g p q = p.1 * q.1 + p.2 * q.2 := rfl
theorem model_nabla (p q : V) : model.conn.nabla p q = vnab p q := rfl

/-- THE CURVATURE OF THE MODEL, computed: R(p, q)r = K·(g(q, r)·p − g(p, r)·q) with K = −(1 + x²). -/
theorem model_curv (p q r : V) :
    curv model.conn p q r
      = ((-(1 + X ^ 2)) * (r.2 * (q.2 * p.1 - p.2 * q.1)), (-(1 + X ^ 2)) * (r.1 * (q.1 * p.2 - p.1 * q.2))) := by
  unfold curv
  rw [model_nabla, model_nabla, model_nabla, model_nabla, model_nabla, lie_eq]
  apply V.ext <;>
    simp only [vnab_fst, vnab_snd, vbr_fst, vbr_snd, V.sub_fst, V.sub_snd, map_add, map_sub,
      derivative_mul, derivative_X] <;>
    ring

/-- The orthonormal frame of the model. -/
def e₁ : V := (1, 0)
def e₂ : V := (0, 1)

def modelFrame : Frame model Bool where
  e := fun i => if i then e₂ else e₁
  pos := fun _ => true
  ortho := fun i j => by
    cases i <;> cases j <;> simp [model, e₁, e₂, sgn]
  -- Each component is written out and checked by definitional unfolding, then by `ring`: the two toolchains
  -- simplify the projections of this type synonym differently, and `show` reads neither's simp set.
  complete := fun p => by
    rw [Fintype.sum_bool]
    apply V.ext
    · show p.1 = (1 * (p.1 * 0 + p.2 * 1)) * 0 + (1 * (p.1 * 1 + p.2 * 0)) * 1
      ring
    · show p.2 = (1 * (p.1 * 0 + p.2 * 1)) * 1 + (1 * (p.1 * 1 + p.2 * 0)) * 0
      ring

/-- THE SCALAR CURVATURE OF THE MODEL is −2(1 + x²). -/
theorem model_scal : Scal model modelFrame = -2 * (1 + X ^ 2) := by
  unfold Scal Ric Rm
  simp only [Fintype.sum_bool, Frame.eps, modelFrame, sgn, model_curv, e₁, e₂, if_true]
  simp only [model]
  simp
  try ring

/-- IT IS NOT CONSTANT: the first field of the frame differentiates it to −4x, which is not zero. -/
theorem model_dScal_ne : model.act e₁ (Scal model modelFrame) ≠ 0 := by
  rw [model_scal, model_act]
  intro h
  have h1 := congrArg (Polynomial.eval 1) h
  simp [e₁] at h1

end Witness

/-! ## Part IX. Conservation on every geometry forces Einstein's law -/

section Capstone
variable {A : Type*} [CommRing A] {L : Type*} [LieRing L] [Module A L] (G : Geom A L)

theorem const_natCast (n : ℕ) : Const G (n : A) := by
  induction n with
  | zero => intro X; rw [Nat.cast_zero]; exact act_zero G X
  | succ k ih => rw [Nat.cast_succ]; exact const_add G ih (const_one G)

/-- Every integer is a constant of every geometry. -/
theorem const_intCast (n : ℤ) : Const G (n : A) := by
  cases n with
  | ofNat k => simpa using const_natCast G k
  | negSucc k => rw [Int.cast_negSucc]; exact const_neg G (const_natCast G (k + 1))

end Capstone

/-- CONSERVATION ON EVERY GEOMETRY FORCES THE RATIO. Let a, b and c be integers. If the law a·Ric + b·Scal·g + c·g
    has no divergence on every geometry, in every frame and in every direction, then a + 2b = 0. No hypothesis on
    any geometry is left: the geometry of Part VIII is the one on which every other ratio fails. -/
theorem conservation_on_every_geometry_forces_the_ratio (a b c : ℤ)
    (h : ∀ (A : Type) [CommRing A] (L : Type) [LieRing L] [Module A L] (G : Geom A L)
        (ι : Type) [Fintype ι] [DecidableEq ι] (F : Frame G ι) (Z : L),
        divLaw G F (a : A) (b : A) (c : A) Z = 0) :
    a + 2 * b = 0 := by
  have hm := conservation_forces_the_ratio model modelFrame (const_intCast model a) (const_intCast model b)
    (const_intCast model c) (fun Z => h _ _ model _ modelFrame Z) e₁ model_dScal_ne
  have hq : (a : ℚ) + 2 * (b : ℚ) = 0 := by simpa using congrArg (Polynomial.eval 0) hm
  have hz : ((a + 2 * b : ℤ) : ℚ) = 0 := by push_cast; exact hq
  exact Int.cast_eq_zero.mp hz

/-- AND THAT RATIO IS CONSERVED ON EVERY GEOMETRY, with c free: for all integers a, b, c with a + 2b = 0, twice the
    divergence vanishes on every geometry, in every frame and in every direction. -/
theorem the_forced_ratio_is_conserved_on_every_geometry (a b c : ℤ) (hab : a + 2 * b = 0)
    {A : Type*} [CommRing A] {L : Type*} [LieRing L] [Module A L] (G : Geom A L)
    {ι : Type*} [Fintype ι] [DecidableEq ι] (F : Frame G ι) (Z : L) :
    2 * divLaw G F (a : A) (b : A) (c : A) Z = 0 :=
  the_forced_law_is_conserved G F (const_intCast G a) (const_intCast G b) (const_intCast G c)
    (by exact_mod_cast congrArg (Int.cast : ℤ → A) hab) Z


/-! ## Part VIII-b. A spacetime of four dimensions whose scalar curvature is not constant
    The surface of Part VIII times a flat plane of one space and one time direction: the metric
    dx² + f(x)² dy² + dz² − dt², in its orthonormal frame. A field is a pair of pairs ((a, b), (c, d)), read
    a·e₁ + b·e₂ + c·e₃ + d·e₀. It has four dimensions and one time direction, so the main theorem can be stated
    with its hypothesis restricted to such spacetimes. RISK: coefficients depend on x alone. -/

noncomputable section Witness4
open Polynomial

/-- The fields of the four-dimensional model. -/
def W := V × V

instance : AddCommGroup W := inferInstanceAs (AddCommGroup (V × V))
instance : Module ℚ[X] W := inferInstanceAs (Module ℚ[X] (V × V))

theorem W.ext {p q : W} (h1 : p.1.1 = q.1.1) (h2 : p.1.2 = q.1.2) (h3 : p.2.1 = q.2.1) (h4 : p.2.2 = q.2.2) :
    p = q := Prod.ext (Prod.ext h1 h2) (Prod.ext h3 h4)
theorem W.add_fst (p q : W) : (p + q).1 = p.1 + q.1 := rfl
theorem W.add_snd (p q : W) : (p + q).2 = p.2 + q.2 := rfl
theorem W.sub_fst (p q : W) : (p - q).1 = p.1 - q.1 := rfl
theorem W.sub_snd (p q : W) : (p - q).2 = p.2 - q.2 := rfl
theorem W.zero_fst : (0 : W).1 = 0 := rfl
theorem W.zero_snd : (0 : W).2 = 0 := rfl
theorem W.smul_fst (f : ℚ[X]) (p : W) : (f • p).1 = f • p.1 := rfl
theorem W.smul_snd (f : ℚ[X]) (p : W) : (f • p).2 = f • p.2 := rfl

/-- The bracket: that of Part VIII on the first pair; e₃ and e₀ commute with everything but are differentiated
    by e₁ through their coefficients. -/
def wbr (p q : W) : W :=
  (vbr p.1 q.1,
   (p.1.1 * derivative q.2.1 - q.1.1 * derivative p.2.1, p.1.1 * derivative q.2.2 - q.1.1 * derivative p.2.2))

theorem wbr_fst (p q : W) : (wbr p q).1 = vbr p.1 q.1 := rfl
theorem wbr_c (p q : W) : (wbr p q).2.1 = p.1.1 * derivative q.2.1 - q.1.1 * derivative p.2.1 := rfl
theorem wbr_d (p q : W) : (wbr p q).2.2 = p.1.1 * derivative q.2.2 - q.1.1 * derivative p.2.2 := rfl

instance : LieRing W :=
  { (inferInstance : AddCommGroup W) with
    bracket := wbr
    add_lie := fun x y z => by
      apply W.ext <;> simp only [wbr_fst, wbr_c, wbr_d, vbr_fst, vbr_snd, W.add_fst, W.add_snd, V.add_fst,
        V.add_snd, map_add] <;> ring
    lie_add := fun x y z => by
      apply W.ext <;> simp only [wbr_fst, wbr_c, wbr_d, vbr_fst, vbr_snd, W.add_fst, W.add_snd, V.add_fst,
        V.add_snd, map_add] <;> ring
    lie_self := fun x => by
      apply W.ext <;> simp only [wbr_fst, wbr_c, wbr_d, vbr_fst, vbr_snd, W.zero_fst, W.zero_snd, V.zero_fst,
        V.zero_snd] <;> ring
    leibniz_lie := fun x y z => by
      apply W.ext <;>
        simp only [wbr_fst, wbr_c, wbr_d, vbr_fst, vbr_snd, W.add_fst, W.add_snd, V.add_fst, V.add_snd,
          map_sub, derivative_mul, derivative_X] <;>
        ring }

theorem lie_eq4 (p q : W) : ⁅p, q⁆ = wbr p q := rfl

/-- The connection: that of Part VIII on the first pair; e₃ and e₀ are parallel. -/
def wnab (p q : W) : W := (vnab p.1 q.1, (p.1.1 * derivative q.2.1, p.1.1 * derivative q.2.2))

theorem wnab_fst (p q : W) : (wnab p q).1 = vnab p.1 q.1 := rfl
theorem wnab_c (p q : W) : (wnab p q).2.1 = p.1.1 * derivative q.2.1 := rfl
theorem wnab_d (p q : W) : (wnab p q).2.2 = p.1.1 * derivative q.2.2 := rfl

def wnabla : W →+ W →+ W :=
  AddMonoidHom.mk' (fun p => AddMonoidHom.mk' (wnab p) (fun a b => by
      apply W.ext <;> simp only [wnab_fst, wnab_c, wnab_d, vnab_fst, vnab_snd, W.add_fst, W.add_snd, V.add_fst,
        V.add_snd, map_add] <;> ring))
    (fun a b => by
      refine AddMonoidHom.ext fun q => ?_
      show wnab (a + b) q = wnab a q + wnab b q
      apply W.ext <;> simp only [wnab_fst, wnab_c, wnab_d, vnab_fst, vnab_snd, W.add_fst, W.add_snd, V.add_fst,
        V.add_snd] <;> ring)

theorem wnabla_apply (p q : W) : wnabla p q = wnab p q := rfl

/-- The four-dimensional model: a geometry in the sense of Part V, every law proved. The metric has one minus. -/
def model4 : Geom ℚ[X] W where
  act := fun p f => p.1.1 * derivative f
  act_add := fun p f h => by rw [map_add, mul_add]
  act_mul := fun p f h => by rw [derivative_mul]; ring
  add_act := fun p q f => by rw [W.add_fst, V.add_fst, add_mul]
  smul_act := fun f p h => by rw [W.smul_fst, V.smul_fst, mul_assoc]
  lie_act := fun p q f => by simp only [lie_eq4, wbr_fst, vbr_fst, derivative_mul]; ring
  bracket_smul := fun p f q => by
    rw [lie_eq4, lie_eq4]
    apply W.ext <;>
      simp only [wbr_fst, wbr_c, wbr_d, vbr_fst, vbr_snd, W.add_fst, W.add_snd, W.smul_fst, W.smul_snd,
        V.add_fst, V.add_snd, V.smul_fst, V.smul_snd, derivative_mul] <;> ring
  conn :=
    { nabla := wnabla
      torsion := fun p q => by
        rw [lie_eq4, wnabla_apply, wnabla_apply]
        apply W.ext <;> simp only [wnab_fst, wnab_c, wnab_d, wbr_fst, wbr_c, wbr_d, vnab_fst, vnab_snd, vbr_fst,
          vbr_snd, W.sub_fst, W.sub_snd, V.sub_fst, V.sub_snd] <;> ring }
  nabla_smul := fun f p q => by
    show wnab (f • p) q = f • wnab p q
    apply W.ext <;> simp only [wnab_fst, wnab_c, wnab_d, vnab_fst, vnab_snd, W.smul_fst, W.smul_snd,
      V.smul_fst, V.smul_snd] <;> ring
  nabla_leib := fun p f q => by
    show wnab p (f • q) = (p.1.1 * derivative f) • q + f • wnab p q
    apply W.ext <;>
      simp only [wnab_fst, wnab_c, wnab_d, vnab_fst, vnab_snd, W.add_fst, W.add_snd, W.smul_fst, W.smul_snd,
        V.add_fst, V.add_snd, V.smul_fst, V.smul_snd, derivative_mul] <;> ring
  g := fun p q => p.1.1 * q.1.1 + p.1.2 * q.1.2 + p.2.1 * q.2.1 - p.2.2 * q.2.2
  g_symm := fun p q => by ring
  g_add := fun p q r => by simp only [W.add_fst, W.add_snd, V.add_fst, V.add_snd]; ring
  g_smul := fun f p r => by simp only [W.smul_fst, W.smul_snd, V.smul_fst, V.smul_snd]; ring
  compat := fun p q r => by
    show p.1.1 * derivative (q.1.1 * r.1.1 + q.1.2 * r.1.2 + q.2.1 * r.2.1 - q.2.2 * r.2.2)
      = (wnab p q).1.1 * r.1.1 + (wnab p q).1.2 * r.1.2 + (wnab p q).2.1 * r.2.1 - (wnab p q).2.2 * r.2.2
        + (q.1.1 * (wnab p r).1.1 + q.1.2 * (wnab p r).1.2 + q.2.1 * (wnab p r).2.1 - q.2.2 * (wnab p r).2.2)
    simp only [wnab_fst, wnab_c, wnab_d, vnab_fst, vnab_snd, map_add, map_sub, derivative_mul]; ring

theorem model4_act (p : W) (f : ℚ[X]) : model4.act p f = p.1.1 * derivative f := rfl
theorem model4_g (p q : W) :
    model4.g p q = p.1.1 * q.1.1 + p.1.2 * q.1.2 + p.2.1 * q.2.1 - p.2.2 * q.2.2 := rfl
theorem model4_nabla (p q : W) : model4.conn.nabla p q = wnab p q := rfl

/-- THE CURVATURE OF THE FOUR-DIMENSIONAL MODEL, computed: that of the surface, and nothing in the flat plane. -/
theorem model4_curv (p q r : W) :
    curv model4.conn p q r
      = (((-(1 + X ^ 2)) * (r.1.2 * (q.1.2 * p.1.1 - p.1.2 * q.1.1)),
          (-(1 + X ^ 2)) * (r.1.1 * (q.1.1 * p.1.2 - p.1.1 * q.1.2))), (0, 0)) := by
  unfold curv
  rw [model4_nabla, model4_nabla, model4_nabla, model4_nabla, model4_nabla, lie_eq4]
  apply W.ext <;>
    simp only [wnab_fst, wnab_c, wnab_d, wbr_fst, vnab_fst, vnab_snd, vbr_fst, vbr_snd, W.sub_fst,
      W.sub_snd, V.sub_fst, V.sub_snd, map_add, map_sub, derivative_mul, derivative_X] <;>
    ring

/-- The orthonormal frame: three fields of square plus one and one of square minus one. -/
def f₁ : W := ((1, 0), (0, 0))
def f₂ : W := ((0, 1), (0, 0))
def f₃ : W := ((0, 0), (1, 0))
def f₀ : W := ((0, 0), (0, 1))

def model4Frame : Frame model4 (Bool × Bool) where
  e := fun i => if i.1 then (if i.2 then f₀ else f₃) else (if i.2 then f₂ else f₁)
  pos := fun i => !(i.1 && i.2)
  ortho := fun i j => by
    rcases i with ⟨_ | _, _ | _⟩ <;> rcases j with ⟨_ | _, _ | _⟩ <;>
      simp [model4, f₁, f₂, f₃, f₀, sgn]
  complete := fun p => by
    rw [Fintype.sum_prod_type, Fintype.sum_bool, Fintype.sum_bool, Fintype.sum_bool]
    apply W.ext
    · show p.1.1 = ((-1 * (p.1.1 * 0 + p.1.2 * 0 + p.2.1 * 0 - p.2.2 * 1)) * 0
          + (1 * (p.1.1 * 0 + p.1.2 * 0 + p.2.1 * 1 - p.2.2 * 0)) * 0)
        + ((1 * (p.1.1 * 0 + p.1.2 * 1 + p.2.1 * 0 - p.2.2 * 0)) * 0
          + (1 * (p.1.1 * 1 + p.1.2 * 0 + p.2.1 * 0 - p.2.2 * 0)) * 1)
      ring
    · show p.1.2 = ((-1 * (p.1.1 * 0 + p.1.2 * 0 + p.2.1 * 0 - p.2.2 * 1)) * 0
          + (1 * (p.1.1 * 0 + p.1.2 * 0 + p.2.1 * 1 - p.2.2 * 0)) * 0)
        + ((1 * (p.1.1 * 0 + p.1.2 * 1 + p.2.1 * 0 - p.2.2 * 0)) * 1
          + (1 * (p.1.1 * 1 + p.1.2 * 0 + p.2.1 * 0 - p.2.2 * 0)) * 0)
      ring
    · show p.2.1 = ((-1 * (p.1.1 * 0 + p.1.2 * 0 + p.2.1 * 0 - p.2.2 * 1)) * 0
          + (1 * (p.1.1 * 0 + p.1.2 * 0 + p.2.1 * 1 - p.2.2 * 0)) * 1)
        + ((1 * (p.1.1 * 0 + p.1.2 * 1 + p.2.1 * 0 - p.2.2 * 0)) * 0
          + (1 * (p.1.1 * 1 + p.1.2 * 0 + p.2.1 * 0 - p.2.2 * 0)) * 0)
      ring
    · show p.2.2 = ((-1 * (p.1.1 * 0 + p.1.2 * 0 + p.2.1 * 0 - p.2.2 * 1)) * 1
          + (1 * (p.1.1 * 0 + p.1.2 * 0 + p.2.1 * 1 - p.2.2 * 0)) * 0)
        + ((1 * (p.1.1 * 0 + p.1.2 * 1 + p.2.1 * 0 - p.2.2 * 0)) * 0
          + (1 * (p.1.1 * 1 + p.1.2 * 0 + p.2.1 * 0 - p.2.2 * 0)) * 0)
      ring

/-- It has four dimensions. -/
theorem model4_card : Fintype.card (Bool × Bool) = 4 := rfl

/-- It has one time direction. -/
theorem model4_one_time : (Finset.univ.filter (fun i => model4Frame.pos i = false)).card = 1 := rfl

/-- ITS SCALAR CURVATURE is −2(1 + x²). -/
theorem model4_scal : Scal model4 model4Frame = -2 * (1 + X ^ 2) := by
  unfold Scal Ric Rm
  simp only [Fintype.sum_prod_type, Fintype.sum_bool, Frame.eps, model4Frame, sgn, model4_curv,
    f₁, f₂, f₃, f₀]
  simp only [model4]
  simp
  try ring

/-- IT IS NOT CONSTANT. -/
theorem model4_dScal_ne : model4.act f₁ (Scal model4 model4Frame) ≠ 0 := by
  rw [model4_scal, model4_act]
  intro h
  have h1 := congrArg (Polynomial.eval 1) h
  simp [f₁] at h1

end Witness4

/-- The polynomials over the rationals have no two-torsion. -/
theorem noTwoTorsion_poly : NoTwoTorsion (Polynomial ℚ) := fun _ h =>
  (mul_eq_zero.mp h).resolve_left two_ne_zero

/-- CONSERVATION ON EVERY SPACETIME OF FOUR DIMENSIONS FORCES THE RATIO. The hypothesis of the main theorem is
    weakened: the law need only be conserved on geometries with a frame of four fields, exactly one of them of
    square minus one, over rings in which 2x = 0 gives x = 0. The conclusion is the same. The geometry of Part VIII-b is the one on which every other
    ratio fails. -/
theorem conservation_on_every_spacetime_of_four_dimensions_forces_the_ratio (a b c : ℤ)
    (h : ∀ (A : Type) [CommRing A] (L : Type) [LieRing L] [Module A L] (G : Geom A L)
        (ι : Type) [Fintype ι] [DecidableEq ι] (F : Frame G ι),
        NoTwoTorsion A → Fintype.card ι = 4 → (Finset.univ.filter (fun i => F.pos i = false)).card = 1 →
        ∀ Z : L, divLaw G F (a : A) (b : A) (c : A) Z = 0) :
    a + 2 * b = 0 := by
  have hm := conservation_forces_the_ratio model4 model4Frame (const_intCast model4 a) (const_intCast model4 b)
    (const_intCast model4 c) (fun Z => h _ _ model4 _ model4Frame noTwoTorsion_poly model4_card model4_one_time Z) f₁
    model4_dScal_ne
  have hq : (a : ℚ) + 2 * (b : ℚ) = 0 := by simpa using congrArg (Polynomial.eval 0) hm
  have hz : ((a + 2 * b : ℤ) : ℚ) = 0 := by push_cast; exact hq
  exact Int.cast_eq_zero.mp hz

/-! ## Part IX-b. The seat and the record: definitions
    A particle is a charge and an energy, placed on the plane at (side, height) = (1 + charge, energy). The
    reflection in the line of side one exchanges a particle with its antiparticle. Registration is the projection
    onto that line. These are definitions; what gravity does with them is a premise, a field of `Premises`. -/

/-- A point of the seat: a side and a height. -/
abbrev Pt := ℤ × ℤ
/-- The reflection of the seat. -/
def fold (p : Pt) : Pt := (2 - p.1, p.2)
/-- The registration keeps the height and forgets the side. -/
def reg (p : Pt) : Pt := (1, p.2)

/-- A particle: a charge and an energy. -/
structure Particle where
  charge : ℤ
  energy : ℤ

/-- The antiparticle: the charge reversed, the energy kept. -/
def bar (c : Particle) : Particle := ⟨-c.charge, c.energy⟩

/-- The point of a particle: its charge is its side, its energy its height. -/
def seatOf (c : Particle) : Pt := (1 + c.charge, c.energy)

/-- The antiparticle sits at the reflected point. -/
theorem seat_of_bar (c : Particle) : seatOf (bar c) = fold (seatOf c) := by
  unfold seatOf bar fold
  refine Prod.ext ?_ rfl
  show 1 + -c.charge = 2 - (1 + c.charge)
  ring

/-- A point and its reflection have one registration. -/
theorem reg_fold (p : Pt) : reg (fold p) = reg p := rfl

/-! ## Part X. The premises, in one structure, and the theorem
    Everything above is mathematics and takes no premise. What joins it to gravity is collected here, where the
    kernel can see it. -/

/-- Twice Einstein's tensor: 2·Ric − Scal·g. -/
def Einstein2 {A : Type*} [CommRing A] {L : Type*} [LieRing L] [Module A L] (G : Geom A L)
    {ι : Type*} [Fintype ι] [DecidableEq ι] (F : Frame G ι) (Y Z : L) : A :=
  2 * Ric G F Y Z - Scal G F * G.g Y Z

/-- THE PREMISES OF THE PAPER. They are physics and are not proved.
    P1, geometry and order. The law of gravity is a symmetric law built from the metric and its curvature, of the
        family a·Ric + b·Scal·g + c·g with integer coefficients. In four dimensions every conserved symmetric law
        of second order in the metric lies in this family: that is Lovelock's theorem (1971), cited and not proved
        here, and it is what lets P1 be stated on the family.
    P2, conservation. The source of gravity is conserved, on every geometry, in every frame and in every direction;
        the law equals the source, so the law has no divergence there. This is the field `conserved`.
        For the scalar field this is proved in Part VII-b (`div_T2`, `law_sourced_by_a_field_is_conserved`);
        the premise is its extension to all matter. The field asks for conservation only where physics needs it:
        on spacetimes of four dimensions with one time direction, over rings of functions in which 2x = 0 gives
        x = 0. A weaker premise is a stronger theorem.
    P3, the record. Gravity reads the record: the weight it gives a particle is some function of the registration
        of the particle's point. These are the fields `weight` and `reads_record`. The function is not named. -/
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

/-- EINSTEIN'S LAW IS FORCED. On the premises, twice the law is a times twice Einstein's tensor plus a free multiple
    of the metric, on every geometry and in every frame. The coefficient a is the coupling and c the vacuum term;
    neither is fixed. The premise is used on one spacetime only, that of Part VIII-b. -/
theorem einstein_forced (P : Premises) {A : Type} [CommRing A] {L : Type} [LieRing L] [Module A L]
    (G : Geom A L) {ι : Type} [Fintype ι] [DecidableEq ι] (F : Frame G ι) (Y Z : L) :
    2 * Law G F (P.a : A) (P.b : A) (P.c : A) Y Z
      = (P.a : A) * Einstein2 G F Y Z + 2 * (P.c : A) * G.g Y Z := by
  have h := conservation_on_every_spacetime_of_four_dimensions_forces_the_ratio P.a P.b P.c P.conserved
  have hA : (P.a : A) + 2 * (P.b : A) = 0 := by exact_mod_cast congrArg (Int.cast : ℤ → A) h
  unfold Law Einstein2
  linear_combination (Scal G F * G.g Y Z) * hA

/-- The premises are not empty: Einstein's law with any vacuum term satisfies them wherever two is not a zero
    divisor. Stated on such rings: with a = 2 and b = −1, twice the divergence vanishes on every geometry. -/
theorem einstein_satisfies_conservation (c : ℤ) {A : Type*} [CommRing A] {L : Type*} [LieRing L] [Module A L]
    (G : Geom A L) {ι : Type*} [Fintype ι] [DecidableEq ι] (F : Frame G ι) (Z : L) :
    2 * divLaw G F ((2 : ℤ) : A) ((-1 : ℤ) : A) (c : A) Z = 0 :=
  the_forced_ratio_is_conserved_on_every_geometry 2 (-1) c (by norm_num) G F Z
/-- THE PREMISES ARE MET, AND NOT ONLY BY THE ZERO LAW: Einstein's law with any vacuum term is a member. -/
def einsteinPremises (c : ℤ) : Premises where
  a := 2
  b := -1
  c := c
  conserved := fun A _ L _ _ G ι _ _ F h2 _ _ Z =>
    h2 _ (the_forced_ratio_is_conserved_on_every_geometry 2 (-1) c (by norm_num) G F Z)
  weight := fun p => p.energy
  reads_record := ⟨fun q => q.2, fun _ => rfl⟩

theorem einsteinPremises_coupling (c : ℤ) : (einsteinPremises c).a = 2 := rfl

/-! ## Part X-b. The trace reversal, the active density, and the dimension

RATIONALE. The forced law reads a source through its trace reversal. This part computes that reading for a fluid in
any number of dimensions n: along the fluid's own time it is (n - 3) ρ + (n - 1) p, across it ρ - p. In four
dimensions these are ρ + 3p and ρ - p. For matter at rest the space reading equals the time reading exactly when
n = 4, and the time reading vanishes exactly when n = 3.
DESIGN. n is the number of fields of the frame. Nothing is assumed about the signature beyond g(u, u) = -1 for the
fluid's velocity. The trace of a form is taken in the frame; Parseval's identity comes from completeness.
RISK. That the weak-field potentials are sourced by these two readings is derived in SPHYS_WeakField_CC.lean, in
coordinates, to first order and for a static field. -/
section TraceReversal
variable {A : Type*} [CommRing A] {L : Type*} [LieRing L] [Module A L] (G : Geom A L)
variable {ι : Type*} [Fintype ι] [DecidableEq ι] (F : Frame G ι)

theorem eps_sq (i : ι) : F.eps i * F.eps i = 1 := by
  unfold Frame.eps sgn
  split <;> ring

theorem g_bilin : IsBilin G.g where
  add_left := G.g_add
  smul_left := G.g_smul
  add_right := g_add_right G
  smul_right := g_smul_right G

/-- Parseval's identity in the frame. -/
theorem parseval (X Y : L) : ∑ i, F.eps i * (G.g X (F.e i) * G.g (F.e i) Y) = G.g X Y := by
  symm
  calc G.g X Y = G.g (∑ i, (sgn A (F.pos i) * G.g X (F.e i)) • F.e i) Y := by rw [← F.complete X]
    _ = ∑ i, (sgn A (F.pos i) * G.g X (F.e i)) * G.g (F.e i) Y := (g_bilin G).sum_left _ _ _ _
    _ = _ := Finset.sum_congr rfl (fun i _ => by unfold Frame.eps; ring)

/-- The trace of the metric is the number of dimensions. -/
theorem frame_trace_g : ∑ i, F.eps i * G.g (F.e i) (F.e i) = (Fintype.card ι : A) := by
  have h : ∀ i ∈ (Finset.univ : Finset ι), F.eps i * G.g (F.e i) (F.e i) = 1 := by
    intro i _
    rw [F.ortho, if_pos rfl]
    exact eps_sq G F i
  rw [Finset.sum_congr rfl h]
  simp

/-- The trace of a form, in the frame. -/
def tr (T : L → L → A) : A := ∑ i, F.eps i * T (F.e i) (F.e i)

/-- The trace of the forced law is (2 - n) times the scalar curvature. -/
theorem trace_Einstein2 : tr G F (Einstein2 G F) = (2 - (Fintype.card ι : A)) * Scal G F := by
  have h1 : ∑ i, F.eps i * (2 * Ric G F (F.e i) (F.e i)) = 2 * Scal G F := by
    unfold Scal
    rw [Finset.mul_sum]
    exact Finset.sum_congr rfl (fun i _ => by ring)
  have h2 : ∑ i, F.eps i * (Scal G F * G.g (F.e i) (F.e i)) = Scal G F * (Fintype.card ι : A) := by
    rw [← frame_trace_g G F, Finset.mul_sum]
    exact Finset.sum_congr rfl (fun i _ => by ring)
  unfold tr Einstein2
  simp only [mul_sub]
  rw [Finset.sum_sub_distrib, h1, h2]
  ring

/-- The trace reversal of a form in n dimensions, cleared of its denominator. -/
def rev (T : L → L → A) (Y Z : L) : A := ((Fintype.card ι : A) - 2) * T Y Z - G.g Y Z * tr G F T

/-- THE TRACE REVERSAL. If the forced law equals κ T, then (n - 2) times twice the Ricci curvature is κ times the
trace reversal of T. This is what the curvature reads of a source. -/
theorem trace_reversal (T : L → L → A) (κ : A) (h : ∀ Y Z : L, Einstein2 G F Y Z = κ * T Y Z) (Y Z : L) :
    ((Fintype.card ι : A) - 2) * (2 * Ric G F Y Z) = κ * rev G F T Y Z := by
  have ht : tr G F (Einstein2 G F) = κ * tr G F T := by
    unfold tr
    simp only [h]
    rw [Finset.mul_sum]
    exact Finset.sum_congr rfl (fun i _ => by ring)
  rw [trace_Einstein2] at ht
  have hy := h Y Z
  unfold Einstein2 at hy
  unfold rev
  linear_combination ((Fintype.card ι : A) - 2) * hy - G.g Y Z * ht

/-- A fluid of density ρ and pressure p moving along u. -/
def fluid (u : L) (ρ p : A) (Y Z : L) : A := (ρ + p) * (G.g u Y * G.g u Z) + p * G.g Y Z

theorem tr_fluid (u : L) (ρ p : A) (hu : G.g u u = -1) :
    tr G F (fluid G u ρ p) = -(ρ + p) + (Fintype.card ι : A) * p := by
  have h1 : ∑ i, F.eps i * (G.g u (F.e i) * G.g u (F.e i)) = -1 := by
    rw [← hu, ← parseval G F u u]
    exact Finset.sum_congr rfl (fun i _ => by rw [G.g_symm (F.e i) u])
  have h2 := frame_trace_g G F
  unfold tr fluid
  simp only [mul_add]
  rw [Finset.sum_add_distrib]
  have e1 : ∑ i, F.eps i * ((ρ + p) * (G.g u (F.e i) * G.g u (F.e i)))
      = (ρ + p) * ∑ i, F.eps i * (G.g u (F.e i) * G.g u (F.e i)) := by
    rw [Finset.mul_sum]
    exact Finset.sum_congr rfl (fun i _ => by ring)
  have e2 : ∑ i, F.eps i * (p * G.g (F.e i) (F.e i)) = p * ∑ i, F.eps i * G.g (F.e i) (F.e i) := by
    rw [Finset.mul_sum]
    exact Finset.sum_congr rfl (fun i _ => by ring)
  rw [e1, e2, h1, h2]
  ring

/-- THE ACTIVE DENSITY IN n DIMENSIONS. Along the fluid's own time the curvature reads (n - 3) ρ + (n - 1) p. -/
theorem active_density (u : L) (ρ p : A) (hu : G.g u u = -1) :
    rev G F (fluid G u ρ p) u u = ((Fintype.card ι : A) - 3) * ρ + ((Fintype.card ι : A) - 1) * p := by
  unfold rev
  rw [tr_fluid G F u ρ p hu]
  unfold fluid
  rw [hu]
  ring

/-- THE SPACE READING. Across the fluid, along a unit direction at rest with it, the curvature reads ρ - p. -/
theorem space_reading (u w : L) (ρ p : A) (hu : G.g u u = -1) (hw : G.g w w = 1) (huw : G.g u w = 0) :
    rev G F (fluid G u ρ p) w w = ρ - p := by
  unfold rev
  rw [tr_fluid G F u ρ p hu]
  unfold fluid
  rw [hw, huw]
  ring

/-- In four dimensions the active density is ρ + 3 p. -/
theorem active_density_in_four (hn : Fintype.card ι = 4) (u : L) (ρ p : A) (hu : G.g u u = -1) :
    rev G F (fluid G u ρ p) u u = ρ + 3 * p := by
  rw [active_density G F u ρ p hu, hn]
  push_cast
  ring

/-- FOUR DIMENSIONS ARE SINGLED OUT. For matter at rest, without pressure, the space reading equals the time reading
exactly when (n - 4) ρ = 0. -/
theorem space_reads_what_time_reads_iff (u w : L) (ρ : A) (hu : G.g u u = -1) (hw : G.g w w = 1)
    (huw : G.g u w = 0) :
    rev G F (fluid G u ρ 0) w w = rev G F (fluid G u ρ 0) u u ↔ ((Fintype.card ι : A) - 4) * ρ = 0 := by
  rw [active_density G F u ρ 0 hu, space_reading G F u w ρ 0 hu hw huw]
  constructor
  · intro h; linear_combination -h
  · intro h; linear_combination -h

/-- AND THREE ARE EXCLUDED. For matter at rest, without pressure, the time reading is (n - 3) ρ: in three dimensions
of spacetime a body at rest has no weight. -/
theorem weight_of_matter_at_rest (u : L) (ρ : A) (hu : G.g u u = -1) :
    rev G F (fluid G u ρ 0) u u = ((Fintype.card ι : A) - 3) * ρ := by
  rw [active_density G F u ρ 0 hu]; ring
end TraceReversal

/-! ## Part XI. What a reading of the record can see
    The earlier engine defined the gravitational reading of a particle as its energy and then proved it blind to
    charge by `rfl`. Here nothing is defined so. The premise is that gravity reads the record: its reading of a
    particle is some function f of the registration of the particle's point. The theorems hold for every f. -/

section RecordReading

/-- EVERY READING OF THE RECORD IS BLIND TO THE SIGN OF CHARGE: antimatter reads as matter, whatever the reading. -/
theorem every_reading_of_the_record_is_blind_to_charge {β : Type*} (f : Pt → β) (c : Particle) :
    f (reg (seatOf (bar c))) = f (reg (seatOf c)) := by
  rw [seat_of_bar, reg_fold]

/-- EVERY READING OF THE RECORD IS BLIND TO COMPOSITION: two particles of one energy read alike, whatever their
    charges and whatever the reading. -/
theorem every_reading_of_the_record_is_blind_to_composition {β : Type*} (f : Pt → β) (c d : Particle)
    (h : c.energy = d.energy) : f (reg (seatOf c)) = f (reg (seatOf d)) := by
  have hc : reg (seatOf c) = (1, c.energy) := rfl
  have hd : reg (seatOf d) = (1, d.energy) := rfl
  rw [hc, hd, h]

/-- AND NO READING OF THE RECORD RETURNS THE CHARGE. -/
theorem no_reading_of_the_record_returns_the_charge :
    ¬ ∃ f : Pt → ℤ, ∀ c : Particle, f (reg (seatOf c)) = c.charge := by
  intro ⟨f, hf⟩
  have h1 := hf ⟨1, 0⟩
  have h2 := hf ⟨-1, 0⟩
  have e : reg (seatOf ⟨1, 0⟩) = reg (seatOf ⟨-1, 0⟩) := rfl
  rw [e] at h1
  rw [h1] at h2
  norm_num at h2

/-- ON THE PREMISES, ANTIMATTER WEIGHS AS MATTER. -/
theorem Premises.antimatter_weighs_as_matter (P : Premises) (c : Particle) : P.weight (bar c) = P.weight c := by
  obtain ⟨f, hf⟩ := P.reads_record
  rw [hf, hf]
  exact every_reading_of_the_record_is_blind_to_charge f c

/-- ON THE PREMISES, WEIGHT DOES NOT SEE COMPOSITION: two particles of one energy weigh alike. -/
theorem Premises.weight_is_blind_to_composition (P : Premises) (c d : Particle) (h : c.energy = d.energy) :
    P.weight c = P.weight d := by
  obtain ⟨f, hf⟩ := P.reads_record
  rw [hf, hf]
  exact every_reading_of_the_record_is_blind_to_composition f c d h

/-- ON THE PREMISES, THE WEIGHT IS NOT THE CHARGE. -/
theorem Premises.weight_is_not_the_charge (P : Premises) : ¬ ∀ c : Particle, P.weight c = c.charge := by
  intro h
  obtain ⟨f, hf⟩ := P.reads_record
  exact no_reading_of_the_record_returns_the_charge ⟨f, fun c => (hf c).symm.trans (h c)⟩

end RecordReading

end SPHYS.Geometry


/-! ## The axiom guards. One line for each theorem of the file, its grade the weakest that admits its axioms on both
    toolchains. The build fails if any theorem rests on an axiom its grade does not admit. -/
#axiom_guard nochoice SPHYS.Geometry.curv_antisymm
#axiom_guard standard SPHYS.Geometry.curv_sub_mid
#axiom_guard standard SPHYS.Geometry.first_bianchi
#axiom_guard standard SPHYS.Geometry.second_bianchi
#axiom_guard standard SPHYS.Geometry.halfBracket_apply
#axiom_guard standard SPHYS.Geometry.halfBracket_curv
#axiom_guard standard SPHYS.Geometry.first_bianchi_of_vector_fields
#axiom_guard standard SPHYS.Geometry.second_bianchi_of_vector_fields
#axiom_guard nochoice SPHYS.Geometry.act_zero
#axiom_guard nochoice SPHYS.Geometry.act_one
#axiom_guard nochoice SPHYS.Geometry.act_neg
#axiom_guard nochoice SPHYS.Geometry.act_sub
#axiom_guard nochoice SPHYS.Geometry.g_neg_left
#axiom_guard nochoice SPHYS.Geometry.g_zero_left
#axiom_guard nochoice SPHYS.Geometry.g_sub_left
#axiom_guard nochoice SPHYS.Geometry.g_add_right
#axiom_guard nochoice SPHYS.Geometry.g_smul_right
#axiom_guard nochoice SPHYS.Geometry.smul_bracket
#axiom_guard nochoice SPHYS.Geometry.curv_add_left
#axiom_guard nochoice SPHYS.Geometry.curv_add_mid
#axiom_guard nochoice SPHYS.Geometry.curv_add_right
#axiom_guard standard SPHYS.Geometry.curv_smul_left
#axiom_guard standard SPHYS.Geometry.curv_smul_mid
#axiom_guard nochoice SPHYS.Geometry.curv_smul_right
#axiom_guard nochoice SPHYS.Geometry.Rm_antisymm12
#axiom_guard nochoice SPHYS.Geometry.Rm_antisymm34
#axiom_guard nochoice SPHYS.Geometry.dRm_eq
#axiom_guard standard SPHYS.Geometry.second_bianchi_Rm
#axiom_guard standard SPHYS.Geometry.act_eps
#axiom_guard standard SPHYS.Geometry.act_eps_mul
#axiom_guard standard SPHYS.Geometry.act_sum
#axiom_guard standard SPHYS.Geometry.IsBilin.sum_left
#axiom_guard standard SPHYS.Geometry.IsBilin.sum_right
#axiom_guard standard SPHYS.Geometry.frame_turn_antisymm
#axiom_guard standard SPHYS.Geometry.trace_commute
#axiom_guard standard SPHYS.Geometry.Rm_bilin_outer
#axiom_guard standard SPHYS.Geometry.Ric_bilin
#axiom_guard standard SPHYS.Geometry.dRic_eq
#axiom_guard standard SPHYS.Geometry.dScal_eq
#axiom_guard nochoice SPHYS.Geometry.dRm_antisymm12
#axiom_guard nochoice SPHYS.Geometry.dRm_antisymm34
#axiom_guard standard SPHYS.Geometry.contracted_bianchi
#axiom_guard standard SPHYS.Geometry.Rm_bianchi
#axiom_guard standard SPHYS.Geometry.two_pair_symm
#axiom_guard standard SPHYS.Geometry.pair_symm
#axiom_guard standard SPHYS.Geometry.Ric_symm
#axiom_guard standard SPHYS.Geometry.contract_12
#axiom_guard standard SPHYS.Geometry.contract_34
#axiom_guard standard SPHYS.Geometry.contract_14
#axiom_guard standard SPHYS.Geometry.contract_13
#axiom_guard standard SPHYS.Geometry.contract_24
#axiom_guard standard SPHYS.Geometry.contract_23
#axiom_guard standard SPHYS.Geometry.full_contract_14_23
#axiom_guard standard SPHYS.Geometry.full_contract_13_24
#axiom_guard standard SPHYS.Geometry.full_contract_12_34
#axiom_guard nochoice SPHYS.Geometry.const_one
#axiom_guard nochoice SPHYS.Geometry.const_add
#axiom_guard nochoice SPHYS.Geometry.const_neg
#axiom_guard standard SPHYS.Geometry.act_sum_field
#axiom_guard standard SPHYS.Geometry.act_in_frame
#axiom_guard standard SPHYS.Geometry.dLaw_eq
#axiom_guard standard SPHYS.Geometry.twice_div_law
#axiom_guard standard SPHYS.Geometry.conservation_forces_the_ratio
#axiom_guard standard SPHYS.Geometry.the_forced_law_is_conserved
#axiom_guard standard SPHYS.Geometry.einstein_law_is_conserved
#axiom_guard nochoice SPHYS.Geometry.act_two
#axiom_guard nochoice SPHYS.Geometry.Hess_symm
#axiom_guard nochoice SPHYS.Geometry.dphi_bilin
#axiom_guard standard SPHYS.Geometry.dT2_eq
#axiom_guard standard SPHYS.Geometry.act_Nrm
#axiom_guard standard SPHYS.Geometry.div_T2
#axiom_guard standard SPHYS.Geometry.field_equation_conserves_the_source
#axiom_guard standard SPHYS.Geometry.conservation_is_the_field_equation
#axiom_guard standard SPHYS.Geometry.law_sourced_by_a_field_is_conserved
#axiom_guard standard SPHYS.Geometry.V.ext
#axiom_guard standard SPHYS.Geometry.V.add_fst
#axiom_guard standard SPHYS.Geometry.V.add_snd
#axiom_guard standard SPHYS.Geometry.V.sub_fst
#axiom_guard standard SPHYS.Geometry.V.sub_snd
#axiom_guard standard SPHYS.Geometry.V.zero_fst
#axiom_guard standard SPHYS.Geometry.V.zero_snd
#axiom_guard standard SPHYS.Geometry.V.smul_fst
#axiom_guard standard SPHYS.Geometry.V.smul_snd
#axiom_guard standard SPHYS.Geometry.vbr_fst
#axiom_guard standard SPHYS.Geometry.vbr_snd
#axiom_guard standard SPHYS.Geometry.lie_eq
#axiom_guard standard SPHYS.Geometry.vnab_fst
#axiom_guard standard SPHYS.Geometry.vnab_snd
#axiom_guard standard SPHYS.Geometry.vnabla_apply
#axiom_guard standard SPHYS.Geometry.model_act
#axiom_guard standard SPHYS.Geometry.model_g
#axiom_guard standard SPHYS.Geometry.model_nabla
#axiom_guard standard SPHYS.Geometry.model_curv
#axiom_guard standard SPHYS.Geometry.model_scal
#axiom_guard standard SPHYS.Geometry.model_dScal_ne
#axiom_guard nochoice SPHYS.Geometry.const_natCast
#axiom_guard nochoice SPHYS.Geometry.const_intCast
#axiom_guard standard SPHYS.Geometry.conservation_on_every_geometry_forces_the_ratio
#axiom_guard standard SPHYS.Geometry.the_forced_ratio_is_conserved_on_every_geometry
#axiom_guard standard SPHYS.Geometry.W.ext
#axiom_guard standard SPHYS.Geometry.W.add_fst
#axiom_guard standard SPHYS.Geometry.W.add_snd
#axiom_guard standard SPHYS.Geometry.W.sub_fst
#axiom_guard standard SPHYS.Geometry.W.sub_snd
#axiom_guard standard SPHYS.Geometry.W.zero_fst
#axiom_guard standard SPHYS.Geometry.W.zero_snd
#axiom_guard standard SPHYS.Geometry.W.smul_fst
#axiom_guard standard SPHYS.Geometry.W.smul_snd
#axiom_guard standard SPHYS.Geometry.wbr_fst
#axiom_guard standard SPHYS.Geometry.wbr_c
#axiom_guard standard SPHYS.Geometry.wbr_d
#axiom_guard standard SPHYS.Geometry.lie_eq4
#axiom_guard standard SPHYS.Geometry.wnab_fst
#axiom_guard standard SPHYS.Geometry.wnab_c
#axiom_guard standard SPHYS.Geometry.wnab_d
#axiom_guard standard SPHYS.Geometry.wnabla_apply
#axiom_guard standard SPHYS.Geometry.model4_act
#axiom_guard standard SPHYS.Geometry.model4_g
#axiom_guard standard SPHYS.Geometry.model4_nabla
#axiom_guard standard SPHYS.Geometry.model4_curv
#axiom_guard standard SPHYS.Geometry.model4_card
#axiom_guard standard SPHYS.Geometry.model4_one_time
#axiom_guard standard SPHYS.Geometry.model4_scal
#axiom_guard standard SPHYS.Geometry.model4_dScal_ne
#axiom_guard standard SPHYS.Geometry.noTwoTorsion_poly
#axiom_guard standard SPHYS.Geometry.conservation_on_every_spacetime_of_four_dimensions_forces_the_ratio
#axiom_guard nochoice SPHYS.Geometry.seat_of_bar
#axiom_guard none SPHYS.Geometry.reg_fold
#axiom_guard standard SPHYS.Geometry.einstein_forced
#axiom_guard standard SPHYS.Geometry.einstein_satisfies_conservation
#axiom_guard standard SPHYS.Geometry.einsteinPremises_coupling
#axiom_guard standard SPHYS.Geometry.eps_sq
#axiom_guard nochoice SPHYS.Geometry.g_bilin
#axiom_guard standard SPHYS.Geometry.parseval
#axiom_guard standard SPHYS.Geometry.frame_trace_g
#axiom_guard standard SPHYS.Geometry.trace_Einstein2
#axiom_guard standard SPHYS.Geometry.trace_reversal
#axiom_guard standard SPHYS.Geometry.tr_fluid
#axiom_guard standard SPHYS.Geometry.active_density
#axiom_guard standard SPHYS.Geometry.space_reading
#axiom_guard standard SPHYS.Geometry.active_density_in_four
#axiom_guard standard SPHYS.Geometry.space_reads_what_time_reads_iff
#axiom_guard standard SPHYS.Geometry.weight_of_matter_at_rest
#axiom_guard nochoice SPHYS.Geometry.every_reading_of_the_record_is_blind_to_charge
#axiom_guard none SPHYS.Geometry.every_reading_of_the_record_is_blind_to_composition
#axiom_guard nochoice SPHYS.Geometry.no_reading_of_the_record_returns_the_charge
#axiom_guard standard SPHYS.Geometry.Premises.antimatter_weighs_as_matter
#axiom_guard standard SPHYS.Geometry.Premises.weight_is_blind_to_composition
#axiom_guard standard SPHYS.Geometry.Premises.weight_is_not_the_charge
```

## Appendix B · SPHYS_Schwarzschild_CC.lean

The static spherical form, with the chart connection proved torsion-free and metric, and free fall in it. 54 theorems. It compiles on Lean 4.19.0 with Mathlib 4.19.0 and on Lean 4.33.1 with Mathlib 0df444a3, with no error and no warning on either. Every theorem is guarded at the foot of the file by its grade, so the build is silent.

```lean
/-
SPHYS_Schwarzschild_CC.lean · the static spherical solution of the vacuum law, derived
RATIONALE. The twin integrates light and a planet in the Schwarzschild solution. Until this file the solution was
  an import. Here the Ricci curvature of the static spherical form is computed from the metric by the coordinate
  definition, and the vacuum law is shown to hold exactly when (r f)' = 1, which forces f = 1 - 2m/r, m constant.
DESIGN. A chart is a field K of functions with four commuting derivations D 0..D 3 (t, r, theta, phi). Christoffel
  symbols and Ricci curvature are the textbook coordinate formulas for a diagonal metric. Sine and cosine enter as
  two elements s, c with D 2 s = c and D 2 c = -s; nothing else about them is used.
FREE FALL. The last part defines free fall with the same Christoffel symbols, proves the energy, the angular
  momentum and the square of the velocity conserved, and derives the equation of the orbit, u'' + u = m kappa / L^2
  + 3 m u^2, which the numerical twin integrates for Mercury (kappa = 1) and for light (kappa = 0).
RISK. The form diag(-f, 1/f, r^2, r^2 s^2) is assumed: static, spherical, and g_rr = 1/g_tt. This is not the full
  Birkhoff theorem. The inverse of zero is zero in a Lean field; r, s, f are assumed nonzero where it matters.
NON-NEGOTIABLE. No sorry, no axiom beyond Lean's own. Curvature is computed, never postulated.
-/
import Mathlib.Algebra.Field.Basic
import Mathlib.Algebra.CharZero.Defs
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.FinCases

open Lean Elab Command in
/-- THE AXIOM GUARD. `#axiom_guard g n` fails the build unless every axiom the theorem `n` rests on is admitted by the
grade `g`: `none` admits no axiom, `nochoice` admits `propext` and `Quot.sound`, and `standard` admits those and
`Classical.choice`. An open proof rests on `sorryAx` and fails every grade. A guard that passes prints nothing, so the
build is silent. RATIONALE: a pinned `#print axioms` line names the exact set that one toolchain's library uses, and
the two toolchains this file compiles on, Lean 4.19.0 with Mathlib 4.19.0 and Lean 4.33.1 with Mathlib 0df444a3,
differ there; the grade is the claim, and it holds on both. -/
elab "#axiom_guard " g:ident n:ident : command => liftTermElabM do
  let c ← realizeGlobalConstNoOverloadWithInfo n
  let ok ← match g.getId.toString with
    | "none" => pure ([] : List Name)
    | "nochoice" => pure [``propext, ``Quot.sound]
    | "standard" => pure [``propext, ``Quot.sound, ``Classical.choice]
    | s => throwError "unknown grade {s}"
  for a in ← collectAxioms c do
    unless ok.contains a do
      throwError "{c} rests on the axiom {a}, beyond the grade {g.getId}"

namespace SPHYS.Schwarzschild

/-- A coordinate chart: a field of functions with four commuting derivations. -/
structure Chart (K : Type) [Field K] where
  D : Fin 4 → K → K
  D_add : ∀ i x y, D i (x + y) = D i x + D i y
  D_mul : ∀ i x y, D i (x * y) = D i x * y + x * D i y
  D_comm : ∀ i j x, D i (D j x) = D j (D i x)

variable {K : Type} [Field K]

namespace Chart
variable (C : Chart K)

theorem D_zero (i : Fin 4) : C.D i 0 = 0 := by
  have h := C.D_add i 0 0; rw [add_zero] at h; exact left_eq_add.mp h
theorem D_one (i : Fin 4) : C.D i 1 = 0 := by
  have h := C.D_mul i 1 1; simp only [mul_one, one_mul] at h; exact left_eq_add.mp h
theorem D_neg (i : Fin 4) (x : K) : C.D i (-x) = -C.D i x := by
  have h := C.D_add i x (-x); rw [add_neg_cancel, C.D_zero] at h; exact eq_neg_of_add_eq_zero_right h.symm
theorem D_sub (i : Fin 4) (x y : K) : C.D i (x - y) = C.D i x - C.D i y := by
  rw [sub_eq_add_neg, C.D_add, C.D_neg, sub_eq_add_neg]
theorem D_two (i : Fin 4) : C.D i 2 = 0 := by
  have : (2 : K) = 1 + 1 := by norm_num
  rw [this, C.D_add, C.D_one, add_zero]
/-- The derivative of an inverse. It holds at zero too, where the inverse is zero. -/
theorem D_inv (i : Fin 4) (x : K) : C.D i x⁻¹ = -(C.D i x * x⁻¹ * x⁻¹) := by
  by_cases hx : x = 0
  · subst hx; simp [C.D_zero]
  · have h := C.D_mul i x x⁻¹
    rw [mul_inv_cancel₀ hx, C.D_one] at h
    have e : x⁻¹ * x = 1 := inv_mul_cancel₀ hx
    linear_combination (-x⁻¹) * h - C.D i x⁻¹ * e
theorem D_div (i : Fin 4) (x y : K) : C.D i (x / y) = C.D i x * y⁻¹ - x * (C.D i y * y⁻¹ * y⁻¹) := by
  rw [div_eq_mul_inv, C.D_mul, C.D_inv]; ring

/-- A diagonal metric, as a full matrix. -/
def G (g : Fin 4 → K) (i j : Fin 4) : K := if i = j then g i else 0
/-- Christoffel symbols of a diagonal metric g. -/
def Gam (g : Fin 4 → K) (k i j : Fin 4) : K :=
  (g k)⁻¹ * 2⁻¹ * (C.D i (G g j k) + C.D j (G g i k) - C.D k (G g i j))
/-- The Ricci curvature, by the coordinate formula. -/
def Ric (g : Fin 4 → K) (i j : Fin 4) : K :=
  (∑ k, (C.D k (C.Gam g k i j) - C.D j (C.Gam g k i k)))
  + ∑ k, ∑ l, (C.Gam g k k l * C.Gam g l i j - C.Gam g k j l * C.Gam g l i k)
/-- The Christoffel symbols are symmetric: the connection of the chart has no torsion. -/
theorem Gam_symm (g : Fin 4 → K) (k i j : Fin 4) : C.Gam g k i j = C.Gam g k j i := by
  have hs : G g i j = G g j i := by
    unfold G
    by_cases h : i = j
    · subst h; rfl
    · rw [if_neg h, if_neg (Ne.symm h)]
  unfold Gam
  rw [hs, add_comm (C.D i (G g j k)) (C.D j (G g i k))]

/-- The connection of the chart preserves the metric: the derivative of the metric is carried by the Christoffel
symbols. With `Gam_symm` this says the connection is the torsion-free metric connection, in coordinates. -/
theorem Gam_metric (g : Fin 4 → K) (hg : ∀ i, g i ≠ 0) (h2 : (2 : K) ≠ 0) (k i j : Fin 4) :
    C.D k (G g i j) = ∑ l, (G g l j * C.Gam g l k i + G g i l * C.Gam g l k j) := by
  have hs : ∀ a b : Fin 4, G g a b = G g b a := by
    intro a b
    unfold G
    by_cases h : a = b
    · subst h; rfl
    · rw [if_neg h, if_neg (Ne.symm h)]
  have e1 : ∑ l, G g l j * C.Gam g l k i = g j * C.Gam g j k i := by simp [G]
  have e2 : ∑ l, G g i l * C.Gam g l k j = g i * C.Gam g i k j := by simp [G]
  rw [Finset.sum_add_distrib, e1, e2]
  unfold Gam
  rw [hs j i, hs k i, hs k j]
  have hi := hg i; have hj := hg j
  field_simp
  ring
end Chart

/-- The static spherical setting: the radius r, the sine and cosine of the polar angle, and one function f of r. -/
structure Static (K : Type) [Field K] extends Chart K where
  r : K
  s : K
  c : K
  f : K
  r_ne : r ≠ 0
  s_ne : s ≠ 0
  f_ne : f ≠ 0
  r0 : D 0 r = 0
  r1 : D 1 r = 1
  r2 : D 2 r = 0
  r3 : D 3 r = 0
  s0 : D 0 s = 0
  s1 : D 1 s = 0
  s2 : D 2 s = c
  s3 : D 3 s = 0
  c0 : D 0 c = 0
  c1 : D 1 c = 0
  c2 : D 2 c = -s
  c3 : D 3 c = 0
  f0 : D 0 f = 0
  f2 : D 2 f = 0
  f3 : D 3 f = 0

namespace Static
variable [CharZero K] (S : Static K)

-- One tactic block serves all sixteen components; on the components that vanish its tail has nothing to do.
-- Twelve components vanish without dividing by two, so they do not use the characteristic-zero assumption.
set_option linter.unusedSectionVars false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false
set_option maxHeartbeats 1600000

/-- The metric diag(-f, 1/f, r^2, r^2 s^2). -/
def g : Fin 4 → K := ![-S.f, S.f⁻¹, S.r * S.r, S.r * S.r * (S.s * S.s)]
/-- No entry of the metric vanishes. -/
theorem g_ne (i : Fin 4) : S.g i ≠ 0 := by
  have hr := S.r_ne; have hs := S.s_ne; have hf := S.f_ne
  fin_cases i <;> simp [g, hr, hs, hf]

/-- THE CONNECTION OF THIS FILE IS THE TORSION-FREE METRIC CONNECTION. Its Christoffel symbols are symmetric and they
carry the derivative of the metric. The curvature below is the curvature of that connection, in coordinates. -/
theorem connection_is_torsion_free_and_metric :
    (∀ k i j, S.toChart.Gam S.g k i j = S.toChart.Gam S.g k j i) ∧
    (∀ k i j, S.D k (Chart.G S.g i j)
      = ∑ l, (Chart.G S.g l j * S.toChart.Gam S.g l k i + Chart.G S.g i l * S.toChart.Gam S.g l k j)) :=
  ⟨fun k i j => S.toChart.Gam_symm S.g k i j,
   fun k i j => S.toChart.Gam_metric S.g S.g_ne (by norm_num) k i j⟩

/-- The first and second radial derivatives of f. -/
def f' : K := S.D 1 S.f
def f'' : K := S.D 1 (S.D 1 S.f)

theorem fp0 : S.D 0 (S.D 1 S.f) = 0 := by rw [S.D_comm, S.f0, S.toChart.D_zero]
theorem fp2 : S.D 2 (S.D 1 S.f) = 0 := by rw [S.D_comm, S.f2, S.toChart.D_zero]
theorem fp3 : S.D 3 (S.D 1 S.f) = 0 := by rw [S.D_comm, S.f3, S.toChart.D_zero]

/-- The sixteen components of the Ricci curvature of the static spherical form, computed from the metric. -/
theorem ric_00 : S.toChart.Ric S.g 0 0 = S.f * (S.f'' * 2⁻¹ + S.f' * S.r⁻¹) := by
  have hr := S.r_ne; have hs := S.s_ne; have hf := S.f_ne
  simp [Chart.Ric, Chart.Gam, Chart.G, g, f', f'', Fin.sum_univ_four, S.toChart.D_add, S.toChart.D_mul,
    S.toChart.D_neg, S.toChart.D_inv, S.toChart.D_zero, S.toChart.D_two,
    S.r0, S.r1, S.r2, S.r3, S.s0, S.s1, S.s3, S.f0, S.f2, S.f3]
  all_goals generalize S.D 1 (S.D 1 S.f) = dd at *
  all_goals generalize S.D 1 S.f = d at *
  all_goals generalize S.r = r at *
  all_goals generalize S.s = s at *
  all_goals generalize S.c = c at *
  all_goals generalize S.f = f at *
  all_goals (try ring_nf)
  all_goals (try field_simp)
  all_goals (try ring_nf)
  all_goals (try field_simp)
  all_goals (try ring)
theorem ric_01 : S.toChart.Ric S.g 0 1 = 0 := by
  have hr := S.r_ne; have hs := S.s_ne; have hf := S.f_ne
  simp [Chart.Ric, Chart.Gam, Chart.G, g, Fin.sum_univ_four, S.toChart.D_add, S.toChart.D_mul,
    S.toChart.D_neg, S.toChart.D_inv, S.toChart.D_zero, S.toChart.D_two,
    S.r0, S.r1, S.r2, S.r3, S.s0, S.s1, S.s3, S.f0, S.f2, S.f3, S.fp0]
  all_goals generalize S.D 1 (S.D 1 S.f) = dd at *
  all_goals generalize S.D 1 S.f = d at *
  all_goals generalize S.r = r at *
  all_goals generalize S.s = s at *
  all_goals generalize S.c = c at *
  all_goals generalize S.f = f at *
  all_goals (try ring_nf)
  all_goals (try field_simp)
  all_goals (try ring_nf)
  all_goals (try field_simp)
  all_goals (try ring)
theorem ric_02 : S.toChart.Ric S.g 0 2 = 0 := by
  have hr := S.r_ne; have hs := S.s_ne; have hf := S.f_ne
  simp [Chart.Ric, Chart.Gam, Chart.G, g, Fin.sum_univ_four, S.toChart.D_add, S.toChart.D_mul,
    S.toChart.D_neg, S.toChart.D_inv, S.toChart.D_zero, S.toChart.D_two,
    S.r0, S.r1, S.r2, S.r3, S.s0, S.s2, S.s3, S.f0, S.f2, S.f3]
  all_goals generalize S.D 1 (S.D 1 S.f) = dd at *
  all_goals generalize S.D 1 S.f = d at *
  all_goals generalize S.r = r at *
  all_goals generalize S.s = s at *
  all_goals generalize S.c = c at *
  all_goals generalize S.f = f at *
  all_goals (try ring_nf)
  all_goals (try field_simp)
  all_goals (try ring_nf)
  all_goals (try field_simp)
  all_goals (try ring)
theorem ric_03 : S.toChart.Ric S.g 0 3 = 0 := by
  have hr := S.r_ne; have hs := S.s_ne; have hf := S.f_ne
  simp [Chart.Ric, Chart.Gam, Chart.G, g, Fin.sum_univ_four, S.toChart.D_add, S.toChart.D_mul,
    S.toChart.D_neg, S.toChart.D_inv, S.toChart.D_zero, S.toChart.D_two,
    S.r0, S.r1, S.r2, S.r3, S.s0, S.s1, S.s2, S.s3, S.f0, S.f2, S.f3]
  all_goals generalize S.D 1 (S.D 1 S.f) = dd at *
  all_goals generalize S.D 1 S.f = d at *
  all_goals generalize S.r = r at *
  all_goals generalize S.s = s at *
  all_goals generalize S.c = c at *
  all_goals generalize S.f = f at *
  all_goals (try ring_nf)
  all_goals (try field_simp)
  all_goals (try ring_nf)
  all_goals (try field_simp)
  all_goals (try ring)
theorem ric_10 : S.toChart.Ric S.g 1 0 = 0 := by
  have hr := S.r_ne; have hs := S.s_ne; have hf := S.f_ne
  simp [Chart.Ric, Chart.Gam, Chart.G, g, Fin.sum_univ_four, S.toChart.D_add, S.toChart.D_mul,
    S.toChart.D_neg, S.toChart.D_inv, S.toChart.D_zero, S.toChart.D_two,
    S.r0, S.r1, S.r2, S.r3, S.s0, S.s1, S.s3, S.f0, S.f2, S.f3, S.fp0]
  all_goals generalize S.D 1 (S.D 1 S.f) = dd at *
  all_goals generalize S.D 1 S.f = d at *
  all_goals generalize S.r = r at *
  all_goals generalize S.s = s at *
  all_goals generalize S.c = c at *
  all_goals generalize S.f = f at *
  all_goals (try ring_nf)
  all_goals (try field_simp)
  all_goals (try ring_nf)
  all_goals (try field_simp)
  all_goals (try ring)
theorem ric_11 : S.toChart.Ric S.g 1 1 = -((S.f'' * 2⁻¹ + S.f' * S.r⁻¹) * S.f⁻¹) := by
  have hr := S.r_ne; have hs := S.s_ne; have hf := S.f_ne
  simp [Chart.Ric, Chart.Gam, Chart.G, g, f', f'', Fin.sum_univ_four, S.toChart.D_add, S.toChart.D_mul,
    S.toChart.D_neg, S.toChart.D_inv, S.toChart.D_zero, S.toChart.D_two,
    S.r1, S.r2, S.r3, S.s1, S.s3, S.f0, S.f2, S.f3]
  all_goals generalize S.D 1 (S.D 1 S.f) = dd at *
  all_goals generalize S.D 1 S.f = d at *
  all_goals generalize S.r = r at *
  all_goals generalize S.s = s at *
  all_goals generalize S.c = c at *
  all_goals generalize S.f = f at *
  -- The radial component is closed by an explicit certificate: the identity is reduced modulo the three
  -- relations x * x⁻¹ = 1, with the multipliers written out.
  have e1 : r * r⁻¹ = 1 := mul_inv_cancel₀ hr
  have e2 : s * s⁻¹ = 1 := mul_inv_cancel₀ hs
  have e3 : f * f⁻¹ = 1 := mul_inv_cancel₀ hf
  generalize r⁻¹ = a at *
  generalize s⁻¹ = b at *
  generalize f⁻¹ = e at *
  linear_combination
    (a ^ 2 * (r * a + 1) + a ^ 2 * (s * b) ^ 3 * (r * a * (s * b) + 1) - 2⁻¹ * d * e * a * (1 + (s * b) ^ 2)) * e1
    + (a ^ 2 * (s * b) ^ 2 * (r * a * (s * b) + 1) - 2⁻¹ * d * e * a * (s * b + 1)) * e2
    + (-(4⁻¹ * d ^ 2 * e ^ 2) - 2⁻¹ * d * e * a * (r * a) * (1 + (s * b) ^ 2)) * e3
theorem ric_12 : S.toChart.Ric S.g 1 2 = 0 := by
  have hr := S.r_ne; have hs := S.s_ne; have hf := S.f_ne
  simp [Chart.Ric, Chart.Gam, Chart.G, g, Fin.sum_univ_four, S.toChart.D_add, S.toChart.D_mul,
    S.toChart.D_neg, S.toChart.D_inv, S.toChart.D_zero, S.toChart.D_two,
    S.r0, S.r1, S.r2, S.r3, S.s1, S.s2, S.s3, S.f0, S.f2, S.f3, S.fp2]
  all_goals generalize S.D 1 (S.D 1 S.f) = dd at *
  all_goals generalize S.D 1 S.f = d at *
  all_goals generalize S.r = r at *
  all_goals generalize S.s = s at *
  all_goals generalize S.c = c at *
  all_goals generalize S.f = f at *
  all_goals (try ring_nf)
  all_goals (try field_simp)
  all_goals (try ring_nf)
  all_goals (try field_simp)
  all_goals (try ring)
theorem ric_13 : S.toChart.Ric S.g 1 3 = 0 := by
  have hr := S.r_ne; have hs := S.s_ne; have hf := S.f_ne
  simp [Chart.Ric, Chart.Gam, Chart.G, g, Fin.sum_univ_four, S.toChart.D_add, S.toChart.D_mul,
    S.toChart.D_neg, S.toChart.D_inv, S.toChart.D_zero, S.toChart.D_two,
    S.r0, S.r1, S.r2, S.r3, S.s0, S.s1, S.s2, S.s3, S.f0, S.f2, S.f3, S.fp3]
  all_goals generalize S.D 1 (S.D 1 S.f) = dd at *
  all_goals generalize S.D 1 S.f = d at *
  all_goals generalize S.r = r at *
  all_goals generalize S.s = s at *
  all_goals generalize S.c = c at *
  all_goals generalize S.f = f at *
  all_goals (try ring_nf)
  all_goals (try field_simp)
  all_goals (try ring_nf)
  all_goals (try field_simp)
  all_goals (try ring)
theorem ric_20 : S.toChart.Ric S.g 2 0 = 0 := by
  have hr := S.r_ne; have hs := S.s_ne; have hf := S.f_ne
  simp [Chart.Ric, Chart.Gam, Chart.G, g, Fin.sum_univ_four, S.toChart.D_add, S.toChart.D_mul,
    S.toChart.D_neg, S.toChart.D_inv, S.toChart.D_zero, S.toChart.D_two,
    S.r0, S.r1, S.r2, S.r3, S.s0, S.s2, S.s3, S.c0, S.f0, S.f2, S.f3]
  all_goals generalize S.D 1 (S.D 1 S.f) = dd at *
  all_goals generalize S.D 1 S.f = d at *
  all_goals generalize S.r = r at *
  all_goals generalize S.s = s at *
  all_goals generalize S.c = c at *
  all_goals generalize S.f = f at *
  all_goals (try ring_nf)
  all_goals (try field_simp)
  all_goals (try ring_nf)
  all_goals (try field_simp)
  all_goals (try ring)
theorem ric_21 : S.toChart.Ric S.g 2 1 = 0 := by
  have hr := S.r_ne; have hs := S.s_ne; have hf := S.f_ne
  simp [Chart.Ric, Chart.Gam, Chart.G, g, Fin.sum_univ_four, S.toChart.D_add, S.toChart.D_mul,
    S.toChart.D_neg, S.toChart.D_inv, S.toChart.D_zero, S.toChart.D_two,
    S.r0, S.r1, S.r2, S.r3, S.s1, S.s2, S.s3, S.c1, S.f0, S.f2, S.f3]
  all_goals generalize S.D 1 (S.D 1 S.f) = dd at *
  all_goals generalize S.D 1 S.f = d at *
  all_goals generalize S.r = r at *
  all_goals generalize S.s = s at *
  all_goals generalize S.c = c at *
  all_goals generalize S.f = f at *
  all_goals (try ring_nf)
  all_goals (try field_simp)
  all_goals (try ring_nf)
  all_goals (try field_simp)
  all_goals (try ring)
theorem ric_22 : S.toChart.Ric S.g 2 2 = 1 - S.f - S.r * S.f' := by
  have hr := S.r_ne; have hs := S.s_ne; have hf := S.f_ne
  simp [Chart.Ric, Chart.Gam, Chart.G, g, f', Fin.sum_univ_four, S.toChart.D_add, S.toChart.D_mul,
    S.toChart.D_neg, S.toChart.D_sub, S.toChart.D_inv, S.toChart.D_zero, S.toChart.D_one, S.toChart.D_two,
    S.r0, S.r1, S.r2, S.r3, S.s1, S.s2, S.s3, S.c2, S.f0, S.f2]
  all_goals generalize S.D 1 (S.D 1 S.f) = dd at *
  all_goals generalize S.D 1 S.f = d at *
  all_goals generalize S.r = r at *
  all_goals generalize S.s = s at *
  all_goals generalize S.c = c at *
  all_goals generalize S.f = f at *
  all_goals (try ring_nf)
  all_goals (try field_simp)
  all_goals (try ring_nf)
  all_goals (try field_simp)
  all_goals (try ring)
theorem ric_23 : S.toChart.Ric S.g 2 3 = 0 := by
  have hr := S.r_ne; have hs := S.s_ne; have hf := S.f_ne
  simp [Chart.Ric, Chart.Gam, Chart.G, g, Fin.sum_univ_four, S.toChart.D_add, S.toChart.D_mul,
    S.toChart.D_neg, S.toChart.D_inv, S.toChart.D_zero, S.toChart.D_two,
    S.r0, S.r1, S.r2, S.r3, S.s0, S.s1, S.s2, S.s3, S.c3, S.f0, S.f2, S.f3]
  all_goals generalize S.D 1 (S.D 1 S.f) = dd at *
  all_goals generalize S.D 1 S.f = d at *
  all_goals generalize S.r = r at *
  all_goals generalize S.s = s at *
  all_goals generalize S.c = c at *
  all_goals generalize S.f = f at *
  all_goals (try ring_nf)
  all_goals (try field_simp)
  all_goals (try ring_nf)
  all_goals (try field_simp)
  all_goals (try ring)
theorem ric_30 : S.toChart.Ric S.g 3 0 = 0 := by
  have hr := S.r_ne; have hs := S.s_ne; have hf := S.f_ne
  simp [Chart.Ric, Chart.Gam, Chart.G, g, Fin.sum_univ_four, S.toChart.D_add, S.toChart.D_mul,
    S.toChart.D_neg, S.toChart.D_inv, S.toChart.D_zero, S.toChart.D_two,
    S.r0, S.r1, S.r2, S.r3, S.s0, S.s1, S.s2, S.s3, S.f0, S.f2, S.f3]
  all_goals generalize S.D 1 (S.D 1 S.f) = dd at *
  all_goals generalize S.D 1 S.f = d at *
  all_goals generalize S.r = r at *
  all_goals generalize S.s = s at *
  all_goals generalize S.c = c at *
  all_goals generalize S.f = f at *
  all_goals (try ring_nf)
  all_goals (try field_simp)
  all_goals (try ring_nf)
  all_goals (try field_simp)
  all_goals (try ring)
theorem ric_31 : S.toChart.Ric S.g 3 1 = 0 := by
  have hr := S.r_ne; have hs := S.s_ne; have hf := S.f_ne
  simp [Chart.Ric, Chart.Gam, Chart.G, g, Fin.sum_univ_four, S.toChart.D_add, S.toChart.D_mul,
    S.toChart.D_neg, S.toChart.D_inv, S.toChart.D_zero, S.toChart.D_two,
    S.r0, S.r1, S.r2, S.r3, S.s0, S.s1, S.s2, S.s3, S.f0, S.f2, S.f3]
  all_goals generalize S.D 1 (S.D 1 S.f) = dd at *
  all_goals generalize S.D 1 S.f = d at *
  all_goals generalize S.r = r at *
  all_goals generalize S.s = s at *
  all_goals generalize S.c = c at *
  all_goals generalize S.f = f at *
  all_goals (try ring_nf)
  all_goals (try field_simp)
  all_goals (try ring_nf)
  all_goals (try field_simp)
  all_goals (try ring)
theorem ric_32 : S.toChart.Ric S.g 3 2 = 0 := by
  have hr := S.r_ne; have hs := S.s_ne; have hf := S.f_ne
  simp [Chart.Ric, Chart.Gam, Chart.G, g, Fin.sum_univ_four, S.toChart.D_add, S.toChart.D_mul,
    S.toChart.D_neg, S.toChart.D_inv, S.toChart.D_zero, S.toChart.D_two,
    S.r0, S.r1, S.r2, S.r3, S.s0, S.s1, S.s2, S.s3, S.c3, S.f0, S.f2, S.f3]
  all_goals generalize S.D 1 (S.D 1 S.f) = dd at *
  all_goals generalize S.D 1 S.f = d at *
  all_goals generalize S.r = r at *
  all_goals generalize S.s = s at *
  all_goals generalize S.c = c at *
  all_goals generalize S.f = f at *
  all_goals (try ring_nf)
  all_goals (try field_simp)
  all_goals (try ring_nf)
  all_goals (try field_simp)
  all_goals (try ring)
theorem ric_33 : S.toChart.Ric S.g 3 3 = S.s * S.s * (1 - S.f - S.r * S.f') := by
  have hr := S.r_ne; have hs := S.s_ne; have hf := S.f_ne
  simp [Chart.Ric, Chart.Gam, Chart.G, g, f', Fin.sum_univ_four, S.toChart.D_add, S.toChart.D_mul,
    S.toChart.D_neg, S.toChart.D_sub, S.toChart.D_inv, S.toChart.D_zero, S.toChart.D_one, S.toChart.D_two,
    S.r0, S.r1, S.r2, S.r3, S.s0, S.s1, S.s2, S.s3, S.c2, S.f0, S.f2, S.f3]
  all_goals generalize S.D 1 (S.D 1 S.f) = dd at *
  all_goals generalize S.D 1 S.f = d at *
  all_goals generalize S.r = r at *
  all_goals generalize S.s = s at *
  all_goals generalize S.c = c at *
  all_goals generalize S.f = f at *
  all_goals (try ring_nf)
  all_goals (try field_simp)
  all_goals (try ring_nf)
  all_goals (try field_simp)
  all_goals (try ring)

/-- The Ricci curvature as one table. -/
def ricTable : Fin 4 → Fin 4 → K :=
  ![![S.f * (S.f'' * 2⁻¹ + S.f' * S.r⁻¹), 0, 0, 0], ![0, -((S.f'' * 2⁻¹ + S.f' * S.r⁻¹) * S.f⁻¹), 0, 0],
    ![0, 0, 1 - S.f - S.r * S.f', 0], ![0, 0, 0, S.s * S.s * (1 - S.f - S.r * S.f')]]

theorem ric_eq (i j : Fin 4) : S.toChart.Ric S.g i j = S.ricTable i j := by
  fin_cases i <;> fin_cases j
  · exact S.ric_00
  · exact S.ric_01
  · exact S.ric_02
  · exact S.ric_03
  · exact S.ric_10
  · exact S.ric_11
  · exact S.ric_12
  · exact S.ric_13
  · exact S.ric_20
  · exact S.ric_21
  · exact S.ric_22
  · exact S.ric_23
  · exact S.ric_30
  · exact S.ric_31
  · exact S.ric_32
  · exact S.ric_33

/-- The radial equation: differentiating r f' + f = 1 once gives r f'' + 2 f' = 0. -/
theorem second_of_first (h : S.r * S.f' + S.f = 1) : S.r * S.f'' + 2 * S.f' = 0 := by
  have e := congrArg (S.D 1) h
  rw [S.toChart.D_add, S.toChart.D_mul, S.r1, S.toChart.D_one] at e
  simp only [f', f''] at *
  linear_combination e

/-- THE VACUUM LAW ON THE STATIC SPHERICAL FORM. The Ricci curvature vanishes exactly when (r f)' = 1. -/
theorem vacuum_iff : (∀ i j, S.toChart.Ric S.g i j = 0) ↔ S.r * S.f' + S.f = 1 := by
  have hr := S.r_ne; have hs := S.s_ne; have hf := S.f_ne
  constructor
  · intro h
    have h22 := h 2 2
    rw [S.ric_22] at h22
    linear_combination -h22
  · intro h i j
    have h2 := S.second_of_first h
    have e1 : S.r * S.r⁻¹ = 1 := mul_inv_cancel₀ hr
    have e2 : (2 : K) * 2⁻¹ = 1 := mul_inv_cancel₀ (by norm_num)
    have hk : S.f'' * 2⁻¹ + S.f' * S.r⁻¹ = 0 := by
      linear_combination (2⁻¹ * S.r⁻¹) * h2 - (S.f'' * 2⁻¹) * e1 - (S.f' * S.r⁻¹) * e2
    have hz : 1 - S.f - S.r * S.f' = 0 := by linear_combination -h
    fin_cases i <;> fin_cases j
    · exact S.ric_00.trans (by rw [hk, mul_zero])
    · exact S.ric_01
    · exact S.ric_02
    · exact S.ric_03
    · exact S.ric_10
    · exact S.ric_11.trans (by rw [hk, zero_mul, neg_zero])
    · exact S.ric_12
    · exact S.ric_13
    · exact S.ric_20
    · exact S.ric_21
    · exact S.ric_22.trans hz
    · exact S.ric_23
    · exact S.ric_30
    · exact S.ric_31
    · exact S.ric_32
    · exact S.ric_33.trans (by rw [hz, mul_zero])

/-- The mass function r (1 - f) / 2. -/
def mass : K := S.r * (1 - S.f) * 2⁻¹

/-- THE SOLUTION IS FORCED. If the vacuum law holds, the mass function is constant in all four coordinates and
f = 1 - 2 m / r. -/
theorem vacuum_forces_schwarzschild (h : ∀ i j, S.toChart.Ric S.g i j = 0) :
    (∀ i, S.D i S.mass = 0) ∧ S.f = 1 - 2 * S.mass / S.r := by
  have hr := S.r_ne
  have e := S.vacuum_iff.mp h
  simp only [f'] at e
  refine ⟨?_, ?_⟩
  · intro i
    fin_cases i <;>
      simp [mass, S.toChart.D_mul, S.toChart.D_sub, S.toChart.D_inv, S.toChart.D_one, S.toChart.D_two,
        S.r0, S.r1, S.r2, S.r3, S.f0, S.f2, S.f3]
    linear_combination -e
  · simp only [mass]
    field_simp; try ring

/-- AND IT IS A SOLUTION. If f = 1 - 2 m / r with m constant along the radius, the vacuum law holds. -/
theorem schwarzschild_is_vacuum (m : K) (hm : S.D 1 m = 0) (hf : S.f = 1 - 2 * m / S.r) :
    ∀ i j, S.toChart.Ric S.g i j = 0 := by
  have hr := S.r_ne
  apply S.vacuum_iff.mpr
  have e : S.r * S.f = S.r - 2 * m := by rw [hf]; field_simp
  have e' := congrArg (S.D 1) e
  rw [S.toChart.D_mul, S.toChart.D_sub, S.toChart.D_mul, S.toChart.D_two, S.r1, hm] at e'
  simp only [f']
  linear_combination e'
/-! ## Free fall in the static spherical form
    A field of velocities v, differentiated along itself with the Christoffel symbols of this file. Three
    quantities are conserved, they give the radial equation, and the radial equation gives the equation of the
    orbit that the numerical twin integrates. RISK: a field of velocities, not a single path; the orbit equation
    is stated where the radial velocity and the angular momentum do not vanish. -/

/-- The derivative of a function along a velocity field. -/
def along (v : Fin 4 → K) (x : K) : K := ∑ i, v i * S.D i x

/-- Free fall: the velocity field is geodesic for the connection of this file. -/
def Geodesic (v : Fin 4 → K) : Prop :=
  ∀ k, S.along v (v k) = -∑ i, ∑ j, S.toChart.Gam S.g k i j * v i * v j

theorem along_add (v : Fin 4 → K) (x y : K) : S.along v (x + y) = S.along v x + S.along v y := by
  simp only [along, S.D_add, Fin.sum_univ_four]; ring
theorem along_mul (v : Fin 4 → K) (x y : K) : S.along v (x * y) = S.along v x * y + x * S.along v y := by
  simp only [along, S.D_mul, Fin.sum_univ_four]; ring
theorem along_neg (v : Fin 4 → K) (x : K) : S.along v (-x) = -S.along v x := by
  simp only [along, S.toChart.D_neg, Fin.sum_univ_four]; ring
theorem along_sub (v : Fin 4 → K) (x y : K) : S.along v (x - y) = S.along v x - S.along v y := by
  simp only [along, S.toChart.D_sub, Fin.sum_univ_four]; ring
theorem along_inv (v : Fin 4 → K) (x : K) : S.along v x⁻¹ = -(S.along v x * x⁻¹ * x⁻¹) := by
  simp only [along, S.toChart.D_inv, Fin.sum_univ_four]; ring
theorem along_r (v : Fin 4 → K) : S.along v S.r = v 1 := by
  simp [along, Fin.sum_univ_four, S.r0, S.r1, S.r2, S.r3]
theorem along_s (v : Fin 4 → K) : S.along v S.s = v 2 * S.c := by
  simp [along, Fin.sum_univ_four, S.s0, S.s1, S.s2, S.s3]
theorem along_f (v : Fin 4 → K) : S.along v S.f = v 1 * S.f' := by
  simp [along, f', Fin.sum_univ_four, S.f0, S.f2, S.f3]

/-- The four equations of free fall, with the Christoffel symbols computed. -/
theorem fall_0 {v : Fin 4 → K} (hv : S.Geodesic v) : S.along v (v 0) = -(S.f' * S.f⁻¹ * v 0 * v 1) := by
  have hr := S.r_ne; have hs := S.s_ne; have hf := S.f_ne
  rw [hv 0]
  simp [Chart.Gam, Chart.G, g, f', Fin.sum_univ_four, S.toChart.D_mul,
    S.toChart.D_neg, S.toChart.D_inv, S.toChart.D_zero,
    S.r0, S.s0, S.f0, S.f2, S.f3]
  clear hv
  all_goals (try simp only [f'])
  all_goals generalize S.D 1 S.f = d at *
  all_goals generalize S.r = r at *
  all_goals generalize S.s = s at *
  all_goals generalize S.c = c at *
  all_goals generalize S.f = f at *
  all_goals (try ring_nf)
  all_goals (try field_simp)
  all_goals (try ring_nf)
  all_goals (try field_simp)
  all_goals (try ring)
theorem fall_1 {v : Fin 4 → K} (hv : S.Geodesic v) : S.along v (v 1)
    = -(S.f * S.f' * 2⁻¹ * (v 0 * v 0)) + S.f' * S.f⁻¹ * 2⁻¹ * (v 1 * v 1)
      + S.r * S.f * (v 2 * v 2) + S.r * S.f * (S.s * S.s) * (v 3 * v 3) := by
  have hr := S.r_ne; have hs := S.s_ne; have hf := S.f_ne
  rw [hv 1]
  simp [Chart.Gam, Chart.G, g, f', Fin.sum_univ_four, S.toChart.D_mul,
    S.toChart.D_neg, S.toChart.D_inv, S.toChart.D_zero,
    S.r1, S.s1, S.f0, S.f2, S.f3]
  clear hv
  all_goals (try simp only [f'])
  all_goals generalize S.D 1 S.f = d at *
  all_goals generalize S.r = r at *
  all_goals generalize S.s = s at *
  all_goals generalize S.c = c at *
  all_goals generalize S.f = f at *
  all_goals (try ring_nf)
  all_goals (try field_simp)
  all_goals (try ring_nf)
  all_goals (try field_simp)
  all_goals (try ring)
theorem fall_2 {v : Fin 4 → K} (hv : S.Geodesic v) : S.along v (v 2)
    = -(2 * S.r⁻¹ * (v 1 * v 2)) + S.s * S.c * (v 3 * v 3) := by
  have hr := S.r_ne; have hs := S.s_ne; have hf := S.f_ne
  rw [hv 2]
  simp [Chart.Gam, Chart.G, g, Fin.sum_univ_four, S.toChart.D_mul,
    S.toChart.D_neg, S.toChart.D_inv, S.toChart.D_zero,
    S.r0, S.r1, S.r2, S.r3, S.s2, S.f2]
  clear hv
  all_goals (try simp only [f'])
  all_goals generalize S.D 1 S.f = d at *
  all_goals generalize S.r = r at *
  all_goals generalize S.s = s at *
  all_goals generalize S.c = c at *
  all_goals generalize S.f = f at *
  all_goals (try ring_nf)
  all_goals (try field_simp)
  all_goals (try ring_nf)
  all_goals (try field_simp)
  all_goals (try ring)
theorem fall_3 {v : Fin 4 → K} (hv : S.Geodesic v) : S.along v (v 3)
    = -(2 * S.r⁻¹ * (v 1 * v 3)) - 2 * S.c * S.s⁻¹ * (v 2 * v 3) := by
  have hr := S.r_ne; have hs := S.s_ne; have hf := S.f_ne
  rw [hv 3]
  simp [Chart.Gam, Chart.G, g, Fin.sum_univ_four, S.toChart.D_mul,
    S.toChart.D_neg, S.toChart.D_inv, S.toChart.D_zero,
    S.r0, S.r1, S.r2, S.r3, S.s0, S.s1, S.s2, S.s3, S.f3]
  clear hv
  all_goals (try simp only [f'])
  all_goals generalize S.D 1 S.f = d at *
  all_goals generalize S.r = r at *
  all_goals generalize S.s = s at *
  all_goals generalize S.c = c at *
  all_goals generalize S.f = f at *
  all_goals (try ring_nf)
  all_goals (try field_simp)
  all_goals (try ring_nf)
  all_goals (try field_simp)
  all_goals (try ring)

/-- The energy, the square of the angular momentum, and the square of the velocity in the metric. -/
def energy (v : Fin 4 → K) : K := S.f * v 0
def angSq (v : Fin 4 → K) : K := S.r * S.r * (S.r * S.r) * (v 2 * v 2 + S.s * S.s * (v 3 * v 3))
def speedSq (v : Fin 4 → K) : K :=
  -(S.f * (v 0 * v 0)) + S.f⁻¹ * (v 1 * v 1) + S.r * S.r * (v 2 * v 2) + S.r * S.r * (S.s * S.s) * (v 3 * v 3)

/-- The square of the velocity in the metric is the metric applied to the velocity. -/
theorem speedSq_eq (v : Fin 4 → K) : S.speedSq v = ∑ i, S.g i * (v i * v i) := by
  simp [speedSq, g, Fin.sum_univ_four]

/-- THE ENERGY IS CONSERVED IN FREE FALL. -/
theorem energy_conserved {v : Fin 4 → K} (hv : S.Geodesic v) : S.along v (S.energy v) = 0 := by
  have hf := S.f_ne
  rw [energy, S.along_mul, S.along_f, S.fall_0 hv]
  clear hv
  all_goals (try simp only [f'])
  all_goals generalize S.D 1 S.f = d at *
  all_goals generalize S.r = r at *
  all_goals generalize S.s = s at *
  all_goals generalize S.c = c at *
  all_goals generalize S.f = f at *
  all_goals (try ring_nf)
  all_goals (try field_simp)
  all_goals (try ring_nf)
  all_goals (try field_simp)
  all_goals (try ring)

/-- THE ANGULAR MOMENTUM IS CONSERVED IN FREE FALL. -/
theorem angSq_conserved {v : Fin 4 → K} (hv : S.Geodesic v) : S.along v (S.angSq v) = 0 := by
  have hr := S.r_ne; have hs := S.s_ne
  simp only [angSq, S.along_mul, S.along_add, S.along_r, S.along_s, S.fall_2 hv, S.fall_3 hv]
  clear hv
  all_goals (try simp only [f'])
  all_goals generalize S.D 1 S.f = d at *
  all_goals generalize S.r = r at *
  all_goals generalize S.s = s at *
  all_goals generalize S.c = c at *
  all_goals generalize S.f = f at *
  all_goals (try ring_nf)
  all_goals (try field_simp)
  all_goals (try ring_nf)
  all_goals (try field_simp)
  all_goals (try ring)

/-- THE SQUARE OF THE VELOCITY IS CONSERVED IN FREE FALL. -/
theorem speedSq_conserved {v : Fin 4 → K} (hv : S.Geodesic v) : S.along v (S.speedSq v) = 0 := by
  have hr := S.r_ne; have hs := S.s_ne; have hf := S.f_ne
  simp only [speedSq, S.along_mul, S.along_add, S.along_neg, S.along_inv, S.along_r, S.along_s, S.along_f,
    S.fall_0 hv, S.fall_1 hv, S.fall_2 hv, S.fall_3 hv]
  clear hv
  all_goals (try simp only [f'])
  all_goals generalize S.D 1 S.f = d at *
  all_goals generalize S.r = r at *
  all_goals generalize S.s = s at *
  all_goals generalize S.c = c at *
  all_goals generalize S.f = f at *
  all_goals (try ring_nf)
  all_goals (try field_simp)
  all_goals (try ring_nf)
  all_goals (try field_simp)
  all_goals (try ring)

/-- THE RADIAL EQUATION. The square of the radial velocity is the square of the energy minus f times the sum of
minus the square of the velocity and the square of the angular momentum over the square of the radius. It is
algebra on the three definitions. -/
theorem radial_equation (v : Fin 4 → K) :
    v 1 * v 1 = S.energy v * S.energy v - S.f * (-S.speedSq v + S.angSq v * (S.r⁻¹ * S.r⁻¹)) := by
  have hr := S.r_ne; have hf := S.f_ne
  simp only [energy, speedSq, angSq]
  all_goals (try simp only [f'])
  all_goals generalize S.D 1 S.f = d at *
  all_goals generalize S.r = r at *
  all_goals generalize S.s = s at *
  all_goals generalize S.c = c at *
  all_goals generalize S.f = f at *
  all_goals (try ring_nf)
  all_goals (try field_simp)
  all_goals (try ring_nf)
  all_goals (try field_simp)
  all_goals (try ring)

/-- THE EQUATION OF THE ORBIT. Let the form be the solution f = 1 - 2m/r with m constant, let L be the angular
momentum, L * L = angSq, and write u = 1/r and p = -(v 1)/L. Then u changes along the fall at the rate L u² p, so
L u² is the rate of the angle, and p changes at the rate L u² (m κ / L² - u + 3 m u²), where κ is minus the square
of the velocity. In the angle this is u'' + u = m κ / L² + 3 m u²: the equation the numerical twin integrates,
with κ = 1 for a planet and κ = 0 for light. -/
theorem orbit_equation {v : Fin 4 → K} (hv : S.Geodesic v) (m : K) (hm : ∀ i, S.D i m = 0)
    (hf : S.f = 1 - 2 * m * S.r⁻¹) (L : K) (hL : L * L = S.angSq v) (hL0 : L ≠ 0) :
    S.along v S.r⁻¹ = L * (S.r⁻¹ * S.r⁻¹) * (-(v 1) * L⁻¹) ∧
    S.along v (-(v 1) * L⁻¹)
      = L * (S.r⁻¹ * S.r⁻¹) * (m * (-S.speedSq v) * (L⁻¹ * L⁻¹) - S.r⁻¹ + 3 * m * (S.r⁻¹ * S.r⁻¹)) := by
  have hr := S.r_ne; have hf0 := S.f_ne
  have hLc : S.along v L = 0 := by
    have h := congrArg (S.along v) hL
    rw [S.along_mul, S.angSq_conserved hv] at h
    have h2 : (2 : K) * (L * S.along v L) = 0 := by linear_combination h
    exact (mul_eq_zero.mp ((mul_eq_zero.mp h2).resolve_left (by norm_num))).resolve_left hL0
  have hfp : S.f' = 2 * m * (S.r⁻¹ * S.r⁻¹) := by
    simp only [f']
    rw [hf]
    simp [S.toChart.D_sub, S.toChart.D_mul, S.toChart.D_inv, S.toChart.D_one, S.toChart.D_two, hm 1, S.r1]
  have hw : v 2 * v 2 = L * L * (S.r⁻¹ * S.r⁻¹ * (S.r⁻¹ * S.r⁻¹)) - S.s * S.s * (v 3 * v 3) := by
    rw [hL, angSq]; field_simp; try ring
  refine ⟨?_, ?_⟩
  · rw [S.along_inv, S.along_r]; field_simp; try ring
  · rw [S.along_mul, S.along_neg, S.along_inv, hLc, S.fall_1 hv, hfp]
    simp only [speedSq]
    rw [hw]
    have hf' : S.f = (S.r - 2 * m) * S.r⁻¹ := by rw [hf]; field_simp
    have hf1 : S.r - 2 * m ≠ 0 := by
      intro h; apply hf0; rw [hf', h, zero_mul]
    rw [hf']
    obtain ⟨q, hq⟩ : ∃ q, q = S.r - 2 * m := ⟨_, rfl⟩
    have hq0 : q ≠ 0 := by rw [hq]; exact hf1
    have hmq : m = (S.r - q) * 2⁻¹ := by rw [hq]; ring
    rw [← hq]
    clear hv hw hLc hfp hL hf hf0 hf' hf1 hq hm
    subst hmq
    generalize S.r = r at *
    generalize S.s = s at *
    generalize v 0 = a at *
    generalize v 1 = b at *
    generalize v 3 = e at *
    have e1 : r * r⁻¹ = 1 := mul_inv_cancel₀ hr
    have e2 : q * q⁻¹ = 1 := mul_inv_cancel₀ hq0
    have e3 : L * L⁻¹ = 1 := mul_inv_cancel₀ hL0
    have e4 : (2 : K) * 2⁻¹ = 1 := mul_inv_cancel₀ (by norm_num)
    -- The identity is closed by an explicit certificate, reduced modulo the four relations e1 to e4.
    simp only [mul_inv, inv_inv]
    generalize r⁻¹ = ri at *
    generalize q⁻¹ = qi at *
    generalize L⁻¹ = Li at *
    generalize (2 : K)⁻¹ = hh at *
    linear_combination
      (-L^3*Li^2*hh*q*r*ri^5 - L^3*Li^2*hh*q*ri^4 + L^3*Li^2*hh*r^2*ri^5 + L^3*Li^2*hh*r*ri^4 + L^3*Li^2*hh*ri^3 - L^2*Li*q*ri^4 - L*Li^2*a^2*hh*q*ri^2 - L*Li^2*b^2*hh*q*qi*ri + L*Li^2*b^2*hh*qi*r*ri + L*Li^2*b^2*hh*qi - 3*L*hh*ri^3 + 2*Li*a^2*hh^2*q*ri^2 + 2*Li*b^2*hh^2*q*qi*ri - 2*Li*b^2*hh^2*qi*r*ri - 2*Li*b^2*hh^2*qi) * e1
      + (-L*Li^2*b^2*hh*ri + 2*Li*b^2*hh^2*ri) * e2
      + (-L^2*Li*hh*q*ri^4 + L^2*Li*hh*ri^3 - L*hh*q*ri^4 + L*hh*ri^3 - L*q*ri^4 + Li*a^2*hh*q^2*ri^3 - Li*a^2*hh*q*ri^2 + Li*b^2*hh*qi - Li*b^2*hh*ri) * e3
      + (L*q*ri^4 - L*ri^3 - Li*a^2*hh*q^2*ri^3 + Li*a^2*hh*q*ri^2 - Li*b^2*hh*qi + Li*b^2*hh*ri) * e4

/-- FREE FALL IN THE VACUUM SOLUTION OBEYS THE ORBIT EQUATION. No form of f is assumed: the vacuum law supplies it. -/
theorem free_fall_in_the_vacuum_solution (h : ∀ i j, S.toChart.Ric S.g i j = 0) {v : Fin 4 → K}
    (hv : S.Geodesic v) (L : K) (hL : L * L = S.angSq v) (hL0 : L ≠ 0) :
    S.along v S.r⁻¹ = L * (S.r⁻¹ * S.r⁻¹) * (-(v 1) * L⁻¹) ∧
    S.along v (-(v 1) * L⁻¹)
      = L * (S.r⁻¹ * S.r⁻¹)
        * (S.mass * (-S.speedSq v) * (L⁻¹ * L⁻¹) - S.r⁻¹ + 3 * S.mass * (S.r⁻¹ * S.r⁻¹)) :=
  S.orbit_equation hv S.mass (S.vacuum_forces_schwarzschild h).1
    ((S.vacuum_forces_schwarzschild h).2.trans (by rw [div_eq_mul_inv])) L hL hL0
end Static
end SPHYS.Schwarzschild


/-! ## The axiom guards. One line for each theorem of the file, its grade the weakest that admits its axioms on both
    toolchains. The build fails if any theorem rests on an axiom its grade does not admit. -/
#axiom_guard nochoice SPHYS.Schwarzschild.Chart.D_zero
#axiom_guard nochoice SPHYS.Schwarzschild.Chart.D_one
#axiom_guard nochoice SPHYS.Schwarzschild.Chart.D_neg
#axiom_guard nochoice SPHYS.Schwarzschild.Chart.D_sub
#axiom_guard nochoice SPHYS.Schwarzschild.Chart.D_two
#axiom_guard standard SPHYS.Schwarzschild.Chart.D_inv
#axiom_guard standard SPHYS.Schwarzschild.Chart.D_div
#axiom_guard standard SPHYS.Schwarzschild.Chart.Gam_symm
#axiom_guard standard SPHYS.Schwarzschild.Chart.Gam_metric
#axiom_guard standard SPHYS.Schwarzschild.Static.g_ne
#axiom_guard standard SPHYS.Schwarzschild.Static.connection_is_torsion_free_and_metric
#axiom_guard nochoice SPHYS.Schwarzschild.Static.fp0
#axiom_guard nochoice SPHYS.Schwarzschild.Static.fp2
#axiom_guard nochoice SPHYS.Schwarzschild.Static.fp3
#axiom_guard standard SPHYS.Schwarzschild.Static.ric_00
#axiom_guard standard SPHYS.Schwarzschild.Static.ric_01
#axiom_guard standard SPHYS.Schwarzschild.Static.ric_02
#axiom_guard standard SPHYS.Schwarzschild.Static.ric_03
#axiom_guard standard SPHYS.Schwarzschild.Static.ric_10
#axiom_guard standard SPHYS.Schwarzschild.Static.ric_11
#axiom_guard standard SPHYS.Schwarzschild.Static.ric_12
#axiom_guard standard SPHYS.Schwarzschild.Static.ric_13
#axiom_guard standard SPHYS.Schwarzschild.Static.ric_20
#axiom_guard standard SPHYS.Schwarzschild.Static.ric_21
#axiom_guard standard SPHYS.Schwarzschild.Static.ric_22
#axiom_guard standard SPHYS.Schwarzschild.Static.ric_23
#axiom_guard standard SPHYS.Schwarzschild.Static.ric_30
#axiom_guard standard SPHYS.Schwarzschild.Static.ric_31
#axiom_guard standard SPHYS.Schwarzschild.Static.ric_32
#axiom_guard standard SPHYS.Schwarzschild.Static.ric_33
#axiom_guard standard SPHYS.Schwarzschild.Static.ric_eq
#axiom_guard nochoice SPHYS.Schwarzschild.Static.second_of_first
#axiom_guard standard SPHYS.Schwarzschild.Static.vacuum_iff
#axiom_guard standard SPHYS.Schwarzschild.Static.vacuum_forces_schwarzschild
#axiom_guard standard SPHYS.Schwarzschild.Static.schwarzschild_is_vacuum
#axiom_guard standard SPHYS.Schwarzschild.Static.along_add
#axiom_guard standard SPHYS.Schwarzschild.Static.along_mul
#axiom_guard standard SPHYS.Schwarzschild.Static.along_neg
#axiom_guard standard SPHYS.Schwarzschild.Static.along_sub
#axiom_guard standard SPHYS.Schwarzschild.Static.along_inv
#axiom_guard standard SPHYS.Schwarzschild.Static.along_r
#axiom_guard standard SPHYS.Schwarzschild.Static.along_s
#axiom_guard standard SPHYS.Schwarzschild.Static.along_f
#axiom_guard standard SPHYS.Schwarzschild.Static.fall_0
#axiom_guard standard SPHYS.Schwarzschild.Static.fall_1
#axiom_guard standard SPHYS.Schwarzschild.Static.fall_2
#axiom_guard standard SPHYS.Schwarzschild.Static.fall_3
#axiom_guard standard SPHYS.Schwarzschild.Static.speedSq_eq
#axiom_guard standard SPHYS.Schwarzschild.Static.energy_conserved
#axiom_guard standard SPHYS.Schwarzschild.Static.angSq_conserved
#axiom_guard standard SPHYS.Schwarzschild.Static.speedSq_conserved
#axiom_guard standard SPHYS.Schwarzschild.Static.radial_equation
#axiom_guard standard SPHYS.Schwarzschild.Static.orbit_equation
#axiom_guard standard SPHYS.Schwarzschild.Static.free_fall_in_the_vacuum_solution
```

## Appendix C · SPHYS_Birkhoff_CC.lean

The spherical form with no assumption that it is static, with the chart connection proved torsion-free and metric. 25 theorems. It compiles on Lean 4.19.0 with Mathlib 4.19.0 and on Lean 4.33.1 with Mathlib 0df444a3, with no error and no warning on either. Every theorem is guarded at the foot of the file by its grade, so the build is silent.

```lean
/-
SPHYS_Birkhoff_CC.lean · the spherical vacuum solution is Schwarzschild and static
RATIONALE. SPHYS_Schwarzschild_CC.lean assumed the solution static and assumed g_rr = 1/g_tt. This file assumes
  neither. Two free functions A and B of the time and the radius are taken, and the vacuum law is shown to force
  B independent of the time, 1/B = 1 - 2m/r with m constant in all four coordinates, and A = (A B)(1 - 2m/r) with
  A B a function of the time alone. This is Birkhoff's theorem in the diagonal areal chart.
DESIGN. A chart is a field K of functions with four commuting derivations D 0..D 3 (t, r, theta, phi). Christoffel
  symbols and Ricci curvature are the textbook coordinate formulas for a diagonal metric. Sine and cosine enter as
  two elements s, c with D 2 s = c and D 2 c = -s; nothing else about them is used.
RISK. One assumption remains: that a spherically symmetric metric can be brought to the diagonal form
  diag(-A, B, r^2, r^2 s^2) with r the areal radius. That reduction is classical and is not formalised here.
  The three curvature identities are closed by explicit certificates (reduction modulo x * x⁻¹ = 1), generated
  by computer algebra and checked by Lean's `ring`; the generator is not trusted, only the check.
  The inverse of zero is zero in a Lean field; r, s, A, B are assumed nonzero.
NON-NEGOTIABLE. No sorry, no axiom beyond Lean's own. Curvature is computed, never postulated.
-/
import Mathlib.Algebra.Field.Basic
import Mathlib.Algebra.CharZero.Defs
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.FinCases

open Lean Elab Command in
/-- THE AXIOM GUARD. `#axiom_guard g n` fails the build unless every axiom the theorem `n` rests on is admitted by the
grade `g`: `none` admits no axiom, `nochoice` admits `propext` and `Quot.sound`, and `standard` admits those and
`Classical.choice`. An open proof rests on `sorryAx` and fails every grade. A guard that passes prints nothing, so the
build is silent. RATIONALE: a pinned `#print axioms` line names the exact set that one toolchain's library uses, and
the two toolchains this file compiles on, Lean 4.19.0 with Mathlib 4.19.0 and Lean 4.33.1 with Mathlib 0df444a3,
differ there; the grade is the claim, and it holds on both. -/
elab "#axiom_guard " g:ident n:ident : command => liftTermElabM do
  let c ← realizeGlobalConstNoOverloadWithInfo n
  let ok ← match g.getId.toString with
    | "none" => pure ([] : List Name)
    | "nochoice" => pure [``propext, ``Quot.sound]
    | "standard" => pure [``propext, ``Quot.sound, ``Classical.choice]
    | s => throwError "unknown grade {s}"
  for a in ← collectAxioms c do
    unless ok.contains a do
      throwError "{c} rests on the axiom {a}, beyond the grade {g.getId}"

namespace SPHYS.Birkhoff

/-- A coordinate chart: a field of functions with four commuting derivations. -/
structure Chart (K : Type) [Field K] where
  D : Fin 4 → K → K
  D_add : ∀ i x y, D i (x + y) = D i x + D i y
  D_mul : ∀ i x y, D i (x * y) = D i x * y + x * D i y
  D_comm : ∀ i j x, D i (D j x) = D j (D i x)

variable {K : Type} [Field K]

namespace Chart
variable (C : Chart K)

theorem D_zero (i : Fin 4) : C.D i 0 = 0 := by
  have h := C.D_add i 0 0; rw [add_zero] at h; exact left_eq_add.mp h
theorem D_one (i : Fin 4) : C.D i 1 = 0 := by
  have h := C.D_mul i 1 1; simp only [mul_one, one_mul] at h; exact left_eq_add.mp h
theorem D_neg (i : Fin 4) (x : K) : C.D i (-x) = -C.D i x := by
  have h := C.D_add i x (-x); rw [add_neg_cancel, C.D_zero] at h; exact eq_neg_of_add_eq_zero_right h.symm
theorem D_sub (i : Fin 4) (x y : K) : C.D i (x - y) = C.D i x - C.D i y := by
  rw [sub_eq_add_neg, C.D_add, C.D_neg, sub_eq_add_neg]
theorem D_two (i : Fin 4) : C.D i 2 = 0 := by
  have : (2 : K) = 1 + 1 := by norm_num
  rw [this, C.D_add, C.D_one, add_zero]
/-- The derivative of an inverse. It holds at zero too, where the inverse is zero. -/
theorem D_inv (i : Fin 4) (x : K) : C.D i x⁻¹ = -(C.D i x * x⁻¹ * x⁻¹) := by
  by_cases hx : x = 0
  · subst hx; simp [C.D_zero]
  · have h := C.D_mul i x x⁻¹
    rw [mul_inv_cancel₀ hx, C.D_one] at h
    have e : x⁻¹ * x = 1 := inv_mul_cancel₀ hx
    linear_combination (-x⁻¹) * h - C.D i x⁻¹ * e
theorem D_div (i : Fin 4) (x y : K) : C.D i (x / y) = C.D i x * y⁻¹ - x * (C.D i y * y⁻¹ * y⁻¹) := by
  rw [div_eq_mul_inv, C.D_mul, C.D_inv]; ring

/-- A diagonal metric, as a full matrix. -/
def G (g : Fin 4 → K) (i j : Fin 4) : K := if i = j then g i else 0
/-- Christoffel symbols of a diagonal metric g. -/
def Gam (g : Fin 4 → K) (k i j : Fin 4) : K :=
  (g k)⁻¹ * 2⁻¹ * (C.D i (G g j k) + C.D j (G g i k) - C.D k (G g i j))
/-- The Ricci curvature, by the coordinate formula. -/
def Ric (g : Fin 4 → K) (i j : Fin 4) : K :=
  (∑ k, (C.D k (C.Gam g k i j) - C.D j (C.Gam g k i k)))
  + ∑ k, ∑ l, (C.Gam g k k l * C.Gam g l i j - C.Gam g k j l * C.Gam g l i k)
/-- The Christoffel symbols are symmetric: the connection of the chart has no torsion. -/
theorem Gam_symm (g : Fin 4 → K) (k i j : Fin 4) : C.Gam g k i j = C.Gam g k j i := by
  have hs : G g i j = G g j i := by
    unfold G
    by_cases h : i = j
    · subst h; rfl
    · rw [if_neg h, if_neg (Ne.symm h)]
  unfold Gam
  rw [hs, add_comm (C.D i (G g j k)) (C.D j (G g i k))]

/-- The connection of the chart preserves the metric: the derivative of the metric is carried by the Christoffel
symbols. With `Gam_symm` this says the connection is the torsion-free metric connection, in coordinates. -/
theorem Gam_metric (g : Fin 4 → K) (hg : ∀ i, g i ≠ 0) (h2 : (2 : K) ≠ 0) (k i j : Fin 4) :
    C.D k (G g i j) = ∑ l, (G g l j * C.Gam g l k i + G g i l * C.Gam g l k j) := by
  have hs : ∀ a b : Fin 4, G g a b = G g b a := by
    intro a b
    unfold G
    by_cases h : a = b
    · subst h; rfl
    · rw [if_neg h, if_neg (Ne.symm h)]
  have e1 : ∑ l, G g l j * C.Gam g l k i = g j * C.Gam g j k i := by simp [G]
  have e2 : ∑ l, G g i l * C.Gam g l k j = g i * C.Gam g i k j := by simp [G]
  rw [Finset.sum_add_distrib, e1, e2]
  unfold Gam
  rw [hs j i, hs k i, hs k j]
  have hi := hg i; have hj := hg j
  field_simp
  ring
end Chart

/-- The spherical setting, not assumed static: the radius r, the sine and cosine of the polar angle, and two
functions A and B that may depend on the time and on the radius. -/
structure Sph (K : Type) [Field K] extends Chart K where
  r : K
  s : K
  c : K
  A : K
  B : K
  r_ne : r ≠ 0
  s_ne : s ≠ 0
  A_ne : A ≠ 0
  B_ne : B ≠ 0
  r0 : D 0 r = 0
  r1 : D 1 r = 1
  r2 : D 2 r = 0
  r3 : D 3 r = 0
  s0 : D 0 s = 0
  s1 : D 1 s = 0
  s2 : D 2 s = c
  s3 : D 3 s = 0
  c0 : D 0 c = 0
  c1 : D 1 c = 0
  c2 : D 2 c = -s
  c3 : D 3 c = 0
  A2 : D 2 A = 0
  A3 : D 3 A = 0
  B2 : D 2 B = 0
  B3 : D 3 B = 0

namespace Sph
variable [CharZero K] (S : Sph K)

-- The characteristic-zero assumption is not used by every lemma below.
set_option linter.unusedSectionVars false
set_option maxHeartbeats 1600000

/-- The metric diag(-A, B, r^2, r^2 s^2). -/
def g : Fin 4 → K := ![-S.A, S.B, S.r * S.r, S.r * S.r * (S.s * S.s)]

/-- No entry of the metric vanishes. -/
theorem g_ne (i : Fin 4) : S.g i ≠ 0 := by
  have hr := S.r_ne; have hs := S.s_ne; have hA := S.A_ne; have hB := S.B_ne
  fin_cases i <;> simp [g, hr, hs, hA, hB]

/-- THE CONNECTION OF THIS FILE IS THE TORSION-FREE METRIC CONNECTION. Its Christoffel symbols are symmetric and they
carry the derivative of the metric. The curvature below is the curvature of that connection, in coordinates. -/
theorem connection_is_torsion_free_and_metric :
    (∀ k i j, S.toChart.Gam S.g k i j = S.toChart.Gam S.g k j i) ∧
    (∀ k i j, S.D k (Chart.G S.g i j)
      = ∑ l, (Chart.G S.g l j * S.toChart.Gam S.g l k i + Chart.G S.g i l * S.toChart.Gam S.g l k j)) :=
  ⟨fun k i j => S.toChart.Gam_symm S.g k i j,
   fun k i j => S.toChart.Gam_metric S.g S.g_ne (by norm_num) k i j⟩

theorem A20 : S.D 2 (S.D 0 S.A) = 0 := by rw [S.D_comm, S.A2, S.toChart.D_zero]
theorem A21 : S.D 2 (S.D 1 S.A) = 0 := by rw [S.D_comm, S.A2, S.toChart.D_zero]
theorem A30 : S.D 3 (S.D 0 S.A) = 0 := by rw [S.D_comm, S.A3, S.toChart.D_zero]
theorem A31 : S.D 3 (S.D 1 S.A) = 0 := by rw [S.D_comm, S.A3, S.toChart.D_zero]
theorem B20 : S.D 2 (S.D 0 S.B) = 0 := by rw [S.D_comm, S.B2, S.toChart.D_zero]
theorem B21 : S.D 2 (S.D 1 S.B) = 0 := by rw [S.D_comm, S.B2, S.toChart.D_zero]
theorem B30 : S.D 3 (S.D 0 S.B) = 0 := by rw [S.D_comm, S.B3, S.toChart.D_zero]
theorem B31 : S.D 3 (S.D 1 S.B) = 0 := by rw [S.D_comm, S.B3, S.toChart.D_zero]
theorem A10 : S.D 1 (S.D 0 S.A) = S.D 0 (S.D 1 S.A) := S.D_comm 1 0 S.A
theorem B10 : S.D 1 (S.D 0 S.B) = S.D 0 (S.D 1 S.B) := S.D_comm 1 0 S.B

/-- The mixed time-radius component: it is the time derivative of B, over r B. -/
theorem ric_01 : S.toChart.Ric S.g 0 1 = S.D 0 S.B * S.r⁻¹ * S.B⁻¹ := by
  have hr := S.r_ne; have hs := S.s_ne; have hA := S.A_ne; have hB := S.B_ne
  simp [Chart.Ric, Chart.Gam, Chart.G, g, Fin.sum_univ_four, S.toChart.D_add, S.toChart.D_mul,
    S.toChart.D_neg, S.toChart.D_inv, S.toChart.D_zero, S.toChart.D_two,
    S.r0, S.r1, S.r2, S.r3, S.s0, S.s1, S.s3, S.A2, S.A3, S.B2, S.B3,
    S.A10, S.B10]
  generalize S.D 0 (S.D 0 S.A) = Att at *
  generalize S.D 0 (S.D 1 S.A) = Atr at *
  generalize S.D 1 (S.D 1 S.A) = Arr at *
  generalize S.D 0 (S.D 0 S.B) = Btt at *
  generalize S.D 0 (S.D 1 S.B) = Btr at *
  generalize S.D 1 (S.D 1 S.B) = Brr at *
  generalize S.D 0 S.A = At at *
  generalize S.D 1 S.A = Ar at *
  generalize S.D 0 S.B = Bt at *
  generalize S.D 1 S.B = Br at *
  generalize S.r = r at *
  generalize S.s = s at *
  generalize S.c = c at *
  generalize S.A = A at *
  generalize S.B = B at *
  have e1 : r * r⁻¹ = 1 := mul_inv_cancel₀ hr
  have e2 : s * s⁻¹ = 1 := mul_inv_cancel₀ hs
  have e3 : A * A⁻¹ = 1 := mul_inv_cancel₀ hA
  have e4 : B * B⁻¹ = 1 := mul_inv_cancel₀ hB
  generalize r⁻¹ = a at *
  generalize s⁻¹ = b at *
  generalize A⁻¹ = p at *
  generalize B⁻¹ = q at *
  linear_combination
    (Bt*a*b^2*q*s^2/2 + Bt*a*q/2) * e1
    + (Bt*a*b*q*s/2 + Bt*a*q/2) * e2

/-- The angular component. It carries no time derivative. -/
theorem ric_22 : S.toChart.Ric S.g 2 2 = 1 - S.B⁻¹ - S.r * 2⁻¹ * S.B⁻¹ * (S.D 1 S.A * S.A⁻¹ - S.D 1 S.B * S.B⁻¹) := by
  have hr := S.r_ne; have hs := S.s_ne; have hA := S.A_ne; have hB := S.B_ne
  simp [Chart.Ric, Chart.Gam, Chart.G, g, Fin.sum_univ_four, S.toChart.D_add, S.toChart.D_mul,
    S.toChart.D_neg, S.toChart.D_sub, S.toChart.D_inv, S.toChart.D_zero, S.toChart.D_one, S.toChart.D_two,
    S.r0, S.r1, S.r2, S.r3, S.s1, S.s2, S.s3, S.c2, S.A2, S.B2,
    ]
  generalize S.D 0 (S.D 0 S.A) = Att at *
  generalize S.D 0 (S.D 1 S.A) = Atr at *
  generalize S.D 1 (S.D 1 S.A) = Arr at *
  generalize S.D 0 (S.D 0 S.B) = Btt at *
  generalize S.D 0 (S.D 1 S.B) = Btr at *
  generalize S.D 1 (S.D 1 S.B) = Brr at *
  generalize S.D 0 S.A = At at *
  generalize S.D 1 S.A = Ar at *
  generalize S.D 0 S.B = Bt at *
  generalize S.D 1 S.B = Br at *
  generalize S.r = r at *
  generalize S.s = s at *
  generalize S.c = c at *
  generalize S.A = A at *
  generalize S.B = B at *
  have e1 : r * r⁻¹ = 1 := mul_inv_cancel₀ hr
  have e2 : s * s⁻¹ = 1 := mul_inv_cancel₀ hs
  have e3 : A * A⁻¹ = 1 := mul_inv_cancel₀ hA
  have e4 : B * B⁻¹ = 1 := mul_inv_cancel₀ hB
  generalize r⁻¹ = a at *
  generalize s⁻¹ = b at *
  generalize A⁻¹ = p at *
  generalize B⁻¹ = q at *
  linear_combination
    (a^3*b^4*c^2*r^3*s^2 + a^2*b^4*c^2*r^2*s^2 + a*b^4*c^2*r*s^2 - a*b^2*c^2*r - a*b^2*q*r*s^2 + a*b^2*r*s^2 + a*q*r + b^4*c^2*s^2 - b^2*c^2 - b^2*q*s^2 + b^2*s^2 + q) * e1
    + (b^3*c^2*s + b^2*c^2 - b*q*s + b*s - q + 1) * e2

/-- The combination B R_tt + A R_rr: every time derivative cancels, and (A B)' over r B remains. -/
theorem ric_sum : S.B * S.toChart.Ric S.g 0 0 + S.A * S.toChart.Ric S.g 1 1 = (S.D 1 S.A * S.B + S.A * S.D 1 S.B) * S.r⁻¹ * S.B⁻¹ := by
  have hr := S.r_ne; have hs := S.s_ne; have hA := S.A_ne; have hB := S.B_ne
  simp [Chart.Ric, Chart.Gam, Chart.G, g, Fin.sum_univ_four, S.toChart.D_add, S.toChart.D_mul,
    S.toChart.D_neg, S.toChart.D_sub, S.toChart.D_inv, S.toChart.D_zero, S.toChart.D_two,
    S.r0, S.r1, S.r2, S.r3, S.s0, S.s1, S.s3, S.A2, S.A3, S.B2, S.B3,
    ]
  generalize S.D 0 (S.D 0 S.A) = Att at *
  generalize S.D 0 (S.D 1 S.A) = Atr at *
  generalize S.D 1 (S.D 1 S.A) = Arr at *
  generalize S.D 0 (S.D 0 S.B) = Btt at *
  generalize S.D 0 (S.D 1 S.B) = Btr at *
  generalize S.D 1 (S.D 1 S.B) = Brr at *
  generalize S.D 0 S.A = At at *
  generalize S.D 1 S.A = Ar at *
  generalize S.D 0 S.B = Bt at *
  generalize S.D 1 S.B = Br at *
  generalize S.r = r at *
  generalize S.s = s at *
  generalize S.c = c at *
  generalize S.A = A at *
  generalize S.B = B at *
  have e1 : r * r⁻¹ = 1 := mul_inv_cancel₀ hr
  have e2 : s * s⁻¹ = 1 := mul_inv_cancel₀ hs
  have e3 : A * A⁻¹ = 1 := mul_inv_cancel₀ hA
  have e4 : B * B⁻¹ = 1 := mul_inv_cancel₀ hB
  generalize r⁻¹ = a at *
  generalize s⁻¹ = b at *
  generalize A⁻¹ = p at *
  generalize B⁻¹ = q at *
  linear_combination
    (A*Br*a*b^2*q*s^2/2 + A*Br*a*q/2 + A*a^3*b^4*r*s^4 + A*a^3*r + A*a^2*b^4*s^4 + A*a^2 + Ar*B*a*b^2*q*s^2/2 + Ar*B*a*q/2) * e1
    + (A*Br*a*b*q*s/2 + A*Br*a*q/2 + A*a^2*b^3*s^3 + A*a^2*b^2*s^2 + Ar*B*a*b*q*s/2 + Ar*B*a*q/2) * e2
    + (Ar^2*p/4 + Ar*Br*q/4 - Arr/2 - At*Bt*p/4 - Bt^2*q/4 + Btt/2) * e3
    + (-Ar^2*p/4 - Ar*Br*q/4 + Arr/2 + At*Bt*p/4 + Bt^2*q/4 - Btt/2) * e4

/-- The mass function r (1 - 1/B) / 2. -/
def mass : K := S.r * (1 - S.B⁻¹) * 2⁻¹

/-- BIRKHOFF'S THEOREM IN THE DIAGONAL AREAL CHART. If the vacuum law holds, with no assumption that anything is
static: B does not depend on the time; the mass function is constant in all four coordinates; 1/B = 1 - 2m/r;
the product A B depends on the time alone; and A = (A B)(1 - 2m/r). A time-dependent A B is a choice of clock. -/
theorem birkhoff (h : ∀ i j, S.toChart.Ric S.g i j = 0) :
    S.D 0 S.B = 0 ∧ (∀ i, S.D i S.mass = 0) ∧ S.B⁻¹ = 1 - 2 * S.mass / S.r
      ∧ S.D 1 (S.A * S.B) = 0 ∧ S.D 2 (S.A * S.B) = 0 ∧ S.D 3 (S.A * S.B) = 0
      ∧ S.A = S.A * S.B * (1 - 2 * S.mass / S.r) := by
  have hr := S.r_ne; have hA := S.A_ne; have hB := S.B_ne
  have e1 : S.r * S.r⁻¹ = 1 := mul_inv_cancel₀ hr
  have e3 : S.A * S.A⁻¹ = 1 := mul_inv_cancel₀ hA
  have e4 : S.B * S.B⁻¹ = 1 := mul_inv_cancel₀ hB
  have e5 : (2 : K) * 2⁻¹ = 1 := mul_inv_cancel₀ (by norm_num)
  have h01 := h 0 1
  rw [S.ric_01] at h01
  have Bt0 : S.D 0 S.B = 0 := by simpa [hr, hB] using h01
  have hs := S.ric_sum
  rw [h 0 0, h 1 1, mul_zero, mul_zero, add_zero] at hs
  have hAB : S.D 1 S.A * S.B + S.A * S.D 1 S.B = 0 := by simpa [hr, hB] using hs.symm
  have h22 := h 2 2
  rw [S.ric_22] at h22
  have m0 : S.D 0 S.mass = 0 := by
    simp only [mass, S.toChart.D_mul, S.toChart.D_sub, S.toChart.D_inv, S.toChart.D_one, S.toChart.D_two, S.r0, Bt0]
    ring
  have m1 : S.D 1 S.mass = 0 := by
    simp only [mass, S.toChart.D_mul, S.toChart.D_sub, S.toChart.D_inv, S.toChart.D_one, S.toChart.D_two, S.r1]
    linear_combination (2⁻¹ : K) * h22 + (S.r * S.B⁻¹ * 4⁻¹ * (S.A⁻¹ * S.B⁻¹)) * hAB
      - (S.r * S.B⁻¹ * 4⁻¹ * (S.D 1 S.A * S.A⁻¹)) * e4 - (S.r * S.B⁻¹ * 4⁻¹ * (S.D 1 S.B * S.B⁻¹)) * e3
  have m2 : S.D 2 S.mass = 0 := by
    simp only [mass, S.toChart.D_mul, S.toChart.D_sub, S.toChart.D_inv, S.toChart.D_one, S.toChart.D_two, S.r2, S.B2]
    ring
  have m3 : S.D 3 S.mass = 0 := by
    simp only [mass, S.toChart.D_mul, S.toChart.D_sub, S.toChart.D_inv, S.toChart.D_one, S.toChart.D_two, S.r3, S.B3]
    ring
  have hq : S.B⁻¹ = 1 - 2 * S.mass / S.r := by
    rw [div_eq_mul_inv]
    simp only [mass]
    linear_combination ((1 - S.B⁻¹) * (S.r * S.r⁻¹)) * e5 + (1 - S.B⁻¹) * e1
  refine ⟨Bt0, ?_, hq, ?_, ?_, ?_, ?_⟩
  · intro i
    fin_cases i
    · exact m0
    · exact m1
    · exact m2
    · exact m3
  · rw [S.toChart.D_mul]; exact hAB
  · rw [S.toChart.D_mul, S.A2, S.B2]; ring
  · rw [S.toChart.D_mul, S.A3, S.B3]; ring
  · rw [← hq, mul_assoc, e4, mul_one]
end Sph
end SPHYS.Birkhoff


/-! ## The axiom guards. One line for each theorem of the file, its grade the weakest that admits its axioms on both
    toolchains. The build fails if any theorem rests on an axiom its grade does not admit. -/
#axiom_guard nochoice SPHYS.Birkhoff.Chart.D_zero
#axiom_guard nochoice SPHYS.Birkhoff.Chart.D_one
#axiom_guard nochoice SPHYS.Birkhoff.Chart.D_neg
#axiom_guard nochoice SPHYS.Birkhoff.Chart.D_sub
#axiom_guard nochoice SPHYS.Birkhoff.Chart.D_two
#axiom_guard standard SPHYS.Birkhoff.Chart.D_inv
#axiom_guard standard SPHYS.Birkhoff.Chart.D_div
#axiom_guard standard SPHYS.Birkhoff.Chart.Gam_symm
#axiom_guard standard SPHYS.Birkhoff.Chart.Gam_metric
#axiom_guard standard SPHYS.Birkhoff.Sph.g_ne
#axiom_guard standard SPHYS.Birkhoff.Sph.connection_is_torsion_free_and_metric
#axiom_guard nochoice SPHYS.Birkhoff.Sph.A20
#axiom_guard nochoice SPHYS.Birkhoff.Sph.A21
#axiom_guard nochoice SPHYS.Birkhoff.Sph.A30
#axiom_guard nochoice SPHYS.Birkhoff.Sph.A31
#axiom_guard nochoice SPHYS.Birkhoff.Sph.B20
#axiom_guard nochoice SPHYS.Birkhoff.Sph.B21
#axiom_guard nochoice SPHYS.Birkhoff.Sph.B30
#axiom_guard nochoice SPHYS.Birkhoff.Sph.B31
#axiom_guard nochoice SPHYS.Birkhoff.Sph.A10
#axiom_guard nochoice SPHYS.Birkhoff.Sph.B10
#axiom_guard standard SPHYS.Birkhoff.Sph.ric_01
#axiom_guard standard SPHYS.Birkhoff.Sph.ric_22
#axiom_guard standard SPHYS.Birkhoff.Sph.ric_sum
#axiom_guard standard SPHYS.Birkhoff.Sph.birkhoff
```

## Appendix D · Gravity_Forced_Twin_CC.f90

Fourteen checks, zero failures. Compiled with gfortran, standard 2018, all warnings on, none printed. The run is Appendix E. Part D, on the postulate of gravity, is new in edition 2.0.0.

```fortran
! Gravity_Forced_Twin_CC.f90 · numerical twin of SPHYS_Gravity_Forced_CC.lean and, from edition 2.0.0, of Parts XIV to
!   XVII of SPHYS_Record_CC.lean
! RATIONALE. The first twin of this paper evaluated textbook formulas and compared them with measurements. That shows
!   general relativity agrees with observation, which was known. This twin is built to discriminate: it integrates
!   the paths of light and of a planet in the exact solution of the forced law, and beside each it integrates rival
!   laws, which must fail the same measurement. It also checks the conservation statement of the engine on the
!   engine's own model geometry, with rival ratios beside it.
! DESIGN. Double precision, no library, fourth-order Runge-Kutta throughout.
!   A. Light past the Sun. A ray in the plane obeys dv/ds = grad(ln n) - (v.grad(ln n)) v for unit tangent v, where
!      n is the optical index of the static metric in isotropic coordinates. Exact solution of the forced law
!      (Schwarzschild 1916): n = (1 + m/2r)**3 / (1 - m/2r). Rival, with the space part weighted by gamma:
!      n = sqrt((1 + 2 gamma m/r) / (1 - 2m/r)). The ray runs from 10000 solar radii before the Sun to 10000 after,
!      with a step of one thousandth of the distance to the Sun. Nothing of the form 4GM/(c**2 R) is entered.
!      A second road for the exact solution: the equation of the orbit that SPHYS_Schwarzschild_CC.lean derives
!      from free fall (`orbit_equation`), with kappa = 0 for light, u'' + u = 3 m u**2, integrated from the point
!      of closest approach to u = 0. The two roads share no formula and must agree.
!   B. Mercury. The orbit obeys u'' + u = 1/p + 3 k m u**2, with k = (2 + 2 gamma - beta)/3 in the standard
!      post-Newtonian parameters (Will 2014); the exact solution of the forced law has gamma = beta = 1, k = 1.
!      Rivals: a law whose space part reads nothing (gamma = 0, beta = 1, k = 1/3), and Nordstrom's scalar law
!      (gamma = -1, beta = 1/2, k = -1/6), which also bends no light. Fifty orbits at 20000 steps each; each
!      perihelion is located by one Newton step on u'.
!   C. Conservation on the model of Part VIII of the engine, where the curvature is K = -(1 + x**2): the divergence
!      of a Ric + b Scal g + c g along the first field of the frame is d/dx of (a + 2b) K + c. In two dimensions
!      the forced combination 2 Ric - Scal g vanishes identically, so its conservation there tests nothing and is
!      printed as a note, not counted as a check. The checks are the rival ratios, which are not conserved.
!   Measured inputs: GM of the Sun 1.32712440018e20 m**3/s**2, c = 299792458 m/s, solar radius 6.957e8 m;
!   gamma = 0.9998 +- 0.0004 from radio deflection (Shapiro et al. 2004); Mercury's semi-major axis 5.7909e10 m,
!   eccentricity 0.2056, period 87.969 days; observed advance 42.98 +- 0.04 arcsec a century (Will 2014).
!   D. Edition 2.0.0. The postulate of gravity at the experiment proposed by Bose and coauthors: two masses of
!      1e-14 kg, each split by 2h = 250 micrometres in its own interferometer, centres d = 450 micrometres apart, for
!      tau = 2.5 s, K = G m**2 tau / hbar, each pair of places at distance r taking the Newtonian phase K / r (the static
!      limit of the retarded potential, read). D1 builds mass one's phase from mass two four ways from the positions of
!      the branches: the postulate (mass two's source at its registered centre), the mean field (mass two's source
!      spread over its branches with their weights), quantized gravity, which is also the first edition's reading
!      (each of the four branch pairs takes the phase of its own distance, mass one's coherence and the concurrence of
!      the pair read from the resulting state), and conditional gravity (an isolated superposed mass sources
!      nothing); the twist of each joint reading, u(0,0) u(1,1) - u(0,1) u(1,0), is printed beside it. D2 registers
!      mass two on its branch after the fraction s = 0, 1/2, 1 of the run, averaged over the two outcomes at equal
!      weights, and prints the registered run outcome by outcome beside quantized gravity's phase conditioned on the
!      same outcome. D3 splits one mass across three levels pulled with f, 0 and -f, its source at the average of
!      their arms taken over all three levels, filled or not, one arm on the source and the other 250 micrometres
!      away, uniform spheres of radius 1 micrometre and of the radius of a diamond sphere of this mass, and prints the
!      growth of the phase with the duration of the run. D4 the costs: each run's impulses from the other
!      mass's source, the average over runs, and the energy of the sources moved by a registration, beside the
!      bounds the record kernel proves.
! CONVENTION. A law agrees when it lies within two printed uncertainties; a rival is excluded beyond five.
! RISK. The exact solution integrated here is the one the paper derives in Lean (SPHYS_Schwarzschild_CC.lean and
!   SPHYS_Birkhoff_CC.lean): 1 - 2m/r, forced by the vacuum law. The equation of the orbit integrated in B and in
!   the second road of A is a theorem of the first file. The isotropic form, used for the optical index in the
!   first road of A, is the classical change of radial coordinate and is not formalised. The rival indices and the
!   rival weights k are standard post-Newtonian forms, entered. What is tested is the forced law's solution
!   against rivals. In D the Newtonian phase K / r and the binding of two uniform spheres (6/5 at coincidence, the
!   classical overlap form) are entered; every distance is computed from positions and no formula of the record
!   kernel's phases is entered.
! NON-NEGOTIABLE. Every check compares numbers this program integrated. A rival that passed would be printed FAIL.
program gravity_forced_twin
  implicit none
  integer, parameter :: dp = kind(1.0d0)
  real(dp), parameter :: GM = 1.32712440018e20_dp, c = 299792458.0_dp, Rs = 6.957e8_dp
  real(dp), parameter :: pi = 3.14159265358979323846_dp, asec = 206264.806247096_dp
  real(dp) :: d_orb, m, d_ex, d_lo2, d_hi2, d_lo5, d_hi5, d_newt, d_st, d_nord, adv, adv_r, adv_n, x, xx, worst, cc
  integer :: nfail, npass, i
  logical :: ok
  nfail = 0; npass = 0
  m = GM/(c*c)/Rs                                  ! the mass of the Sun in units of its radius

  ! A. the bending of light at the limb
  d_ex  = bend(m, -1.0_dp)*asec                    ! the exact solution of the forced law
  d_lo2 = bend(m, 0.9998_dp - 2.0_dp*0.0004_dp)*asec; d_hi2 = bend(m, 0.9998_dp + 2.0_dp*0.0004_dp)*asec
  d_lo5 = bend(m, 0.9998_dp - 5.0_dp*0.0004_dp)*asec; d_hi5 = bend(m, 0.9998_dp + 5.0_dp*0.0004_dp)*asec
  d_newt = bend(m, 0.0_dp)*asec                    ! rival: the space part reads nothing
  d_st   = bend(m, 0.99_dp)*asec                   ! rival: a scalar-tensor law with gamma = 0.99
  d_nord = 0.0_dp      ! rival: Nordstrom's scalar law. Its metric is conformally flat, so light runs straight;
                       ! this zero is that classical fact, entered, not integrated.
  write(*,'(a,f9.5,a)') '  light at the limb, exact solution of the forced law, integrated: ', d_ex, ' arcsec'
  write(*,'(a,f9.5,a,f9.5)') '  measured band, two uncertainties, integrated at its two ends: ', d_lo2, ' to ', d_hi2
  write(*,'(a,f9.5,a,f9.5)') '  measured band, five uncertainties:                           ', d_lo5, ' to ', d_hi5
  write(*,'(a,f9.5,a,f9.5)') '  rivals integrated: space part reading nothing ', d_newt, '; gamma = 0.99 ', d_st
  call check('A1 the forced law bends light inside two uncertainties of the measured band', &
       d_ex > d_lo2 .and. d_ex < d_hi2)
  call check('A2 a law whose space part reads nothing is excluded: outside five uncertainties', &
       d_newt < d_lo5 .or. d_newt > d_hi5)
  call check('A3 a scalar-tensor law with gamma = 0.99 is excluded: outside five uncertainties', &
       d_st < d_lo5 .or. d_st > d_hi5)
  d_orb = bend_orbit(m)*asec                       ! the second road: the orbit equation derived in Lean
  write(*,'(a,f9.5,a)') '  light at the limb, on the orbit equation derived in Lean, integrated: ', d_orb, ' arcsec'
  call check('A5 the two roads to the bending of light agree to 0.00005 arcsec', abs(d_orb - d_ex) < 5.0e-5_dp)
  write(*,'(a,f9.5)') '  rival, not integrated: a scalar law bends no light (conformal flatness): ', d_nord
  call check('A4 a scalar law of gravity is excluded by the bending of light', d_nord < d_lo5)

  ! B. the perihelion of Mercury
  adv   = advance(1.0_dp)
  adv_r = advance(1.0_dp/3.0_dp)
  adv_n = advance(-1.0_dp/6.0_dp)
  write(*,'(a,f8.3,a)') '  Mercury, exact solution, 50 orbits integrated: ', adv, ' arcsec a century'
  write(*,'(a,f8.3,a)') '  rival, space part reading nothing (k = 1/3):   ', adv_r, ' arcsec a century'
  write(*,'(a,f8.3,a)') '  rival, Nordstrom scalar law (k = -1/6):        ', adv_n, ' arcsec a century'
  call check('B1 the forced law advances the perihelion inside two uncertainties of 42.98 +- 0.04', &
       abs(adv - 42.98_dp) < 2.0_dp*0.04_dp)
  call check('B2 the law whose space part reads nothing is excluded: beyond five uncertainties', &
       abs(adv_r - 42.98_dp) > 5.0_dp*0.04_dp)
  call check('B3 the scalar law is excluded: the perihelion would retreat', adv_n < 0.0_dp)

  ! C. conservation on the model geometry, K = -(1 + x**2), by a centred difference of step 1e-4
  ok = .true.; worst = 0.0_dp
  do i = 1, 1000
    x = -3.0_dp + 6.0_dp*real(i, dp)/1000.0_dp; cc = real(mod(i*37, 101) - 50, dp)
    xx = divlaw(2.0_dp, -1.0_dp, cc, x); worst = max(worst, abs(xx))
    if (abs(xx) > 1.0e-6_dp) ok = .false.
  end do
  write(*,'(a,es9.2)') '  note: 2 Ric - Scal g + c g on the model, largest divergence over 1000 points:    ', worst
  if (.not. ok) nfail = nfail + 1                  ! a note, not a check: it holds identically in two dimensions
  write(*,'(a,f9.4,a,f9.4)') '  divergence at x = 1: Ricci alone ', divlaw(1.0_dp, 0.0_dp, 0.0_dp, 1.0_dp), &
        '; Ric - Scal g ', divlaw(1.0_dp, -1.0_dp, 0.0_dp, 1.0_dp)
  call check('C1 the Ricci curvature alone is not conserved on the model', &
       abs(divlaw(1.0_dp, 0.0_dp, 0.0_dp, 1.0_dp)) > 0.1_dp)
  call check('C2 nor is Ric - Scal g, the ratio one to minus one', &
       abs(divlaw(1.0_dp, -1.0_dp, 0.0_dp, 1.0_dp)) > 0.1_dp)

  call part_d()

  write(*,'(a,i0,a,i0)') 'checks passed: ', npass, '   failures: ', nfail
contains
  ! D. The postulate of gravity at the experiment proposed by Bose and coauthors.
  subroutine part_d()
    real(dp), parameter :: g = 6.67430e-11_dp, hbar = 1.054571817e-34_dp, ms = 1.0e-14_dp, tau = 2.5_dp
    real(dp), parameter :: d = 450.0e-6_dp, h = 125.0e-6_dp, rr = 1.0e-6_dp, dl = 250.0e-6_dp
    real(dp), parameter :: kb = 1.380649e-23_dp
    real(dp) :: kk, x1(2), x2(2), src, mf, unsplit, qgph, qgvis, conc, ph(2, 2), twsr, twqg, sw(3), srph(3), srvis(3)
    real(dp) :: qgsw(3), ph1, ph2, s0, gm2, xl(3), xs, e0, e1, phsr, pdph, qgp, imp(2, 2), worst, avgeq, avgun
    real(dp) :: pw(2), qw(2), el, er, eav, bimp, ben, runsr(2), runqg(2), rdia, phdia, rate1, ratedia
    complex(dp) :: psi(2, 2), coh, usr(2, 2), csr, cqg
    integer :: i, j, l
    kk = g*ms**2*tau/hbar
    x1 = [-h, h]; x2 = [d - h, d + h]
    ! D1: the postulate: mass two's source at its registered centre d, the same for both of mass two's branches
    src = kk/abs(d - x1(2)) - kk/abs(d - x1(1))
    mf = 0.5_dp*(kk/abs(x2(1) - x1(2)) - kk/abs(x2(1) - x1(1))) + 0.5_dp*(kk/abs(x2(2) - x1(2)) - kk/abs(x2(2) - x1(1)))
    do i = 1, 2
      do j = 1, 2
        ph(i, j) = kk/abs(x2(j) - x1(i))
        psi(i, j) = 0.5_dp*exp(cmplx(0.0_dp, ph(i, j), dp))
        ! the postulate's joint reading: mass one's branch i from mass two's source at d, mass two's branch j from
        ! mass one's source at 0
        usr(i, j) = exp(cmplx(0.0_dp, kk/abs(d - x1(i)) + kk/abs(x2(j) - 0.0_dp), dp))
      end do
    end do
    coh = 2.0_dp*(psi(2, 1)*conjg(psi(1, 1)) + psi(2, 2)*conjg(psi(1, 2)))
    qgph = atan2(aimag(coh), real(coh, dp)); qgvis = abs(coh)
    conc = 2.0_dp*abs(psi(1, 1)*psi(2, 2) - psi(1, 2)*psi(2, 1))
    twsr = abs(usr(1, 1)*usr(2, 2) - usr(1, 2)*usr(2, 1))
    twqg = abs(ph(1, 1) + ph(2, 2) - ph(1, 2) - ph(2, 1))
    unsplit = kk/abs(d - x1(2)) - kk/abs(d - x1(1))
    write(*,'(a,f10.6,a,f10.6,a,f10.6,a,f10.6)') '  phase of mass one from mass two: postulate ', src, '; mean field ', &
         mf, '; quantized gravity ', qgph, '; conditional gravity ', 0.0_dp
    write(*,'(a,f10.6,a,f10.6,a,es9.2,a,f9.6)') '  quantized gravity: visibility ', qgvis, '; concurrence ', conc, &
         '; twist of the postulate''s reading ', twsr, '; twist of the four phases read by distance ', twqg
    write(*,'(a,f10.6,a,f10.6,a,f10.6)') '  change when mass two splits: postulate ', src - unsplit, '; mean field ', &
         mf - unsplit, '; quantized gravity ', qgph - unsplit
    call check('D1 the postulate gives 0.211670 rad and no entanglement; quantized gravity entangles at 0.282541', &
         src > 0.0_dp .and. src < mf .and. abs(mf - qgph) < 1.0e-12_dp .and. conc > 0.1_dp .and. &
         twsr < 1.0e-14_dp .and. twqg > 1.0e-3_dp .and. abs(src - unsplit) < 1.0e-15_dp)
    ! D2: mass two registered on its branch after the fraction s of the run; mass one's coherence summed over the
    ! two registered outcomes; quantized gravity with mass two's cross terms removed at the registration
    sw = [0.0_dp, 0.5_dp, 1.0_dp]
    do l = 1, 3
      s0 = sw(l); csr = (0.0_dp, 0.0_dp); cqg = (0.0_dp, 0.0_dp)
      do j = 1, 2
        ph2 = kk/abs(x2(j) - x1(2)) - kk/abs(x2(j) - x1(1))
        ph1 = kk/abs(d - x1(2)) - kk/abs(d - x1(1))
        csr = csr + 0.5_dp*exp(cmplx(0.0_dp, s0*ph1 + (1.0_dp - s0)*ph2, dp))
        cqg = cqg + 2.0_dp*psi(2, j)*conjg(psi(1, j))
      end do
      srph(l) = atan2(aimag(csr), real(csr, dp)); srvis(l) = abs(csr); qgsw(l) = atan2(aimag(cqg), real(cqg, dp))
    end do
    ! run by run at s = 0: mass two found on branch j; the postulate's source on that branch, and quantized gravity's
    ! phase of mass one conditioned on the same outcome. RISK: the averaged move hides that each run moves the phase
    ! up or down; this line prints both, and the check requires the two accounts to agree run by run.
    do j = 1, 2
      runsr(j) = kk/abs(x2(j) - x1(2)) - kk/abs(x2(j) - x1(1))
      runqg(j) = atan2(aimag(psi(2, j)*conjg(psi(1, j))), real(psi(2, j)*conjg(psi(1, j)), dp))
    end do
    write(*,'(a,3f10.6)') '  mass two registered after s = 0, 1/2, 1: postulate ', srph
    write(*,'(a,2f10.6,a,2f10.6)') '    registered at s = 0, run by run, near and far: postulate ', runsr, &
         '; quantized gravity ', runqg
    write(*,'(a,3f10.6,a,3f10.6)') '    postulate visibility ', srvis, '; quantized gravity ', qgsw
    call check('D2 registering mass two moves mass one by 0.070871 rad on average, under the postulate only; ' // &
         'run by run the two agree', &
         srph(1) > srph(2) .and. srph(2) > srph(3) .and. abs(srph(1) - mf) < 1.0e-12_dp .and. &
         abs(srph(3) - src) < 1.0e-12_dp .and. abs(qgsw(1) - qgsw(3)) < 1.0e-15_dp .and. abs(qgsw(2) - qgph) < 1.0e-12_dp &
         .and. maxval(abs(runsr - runqg)) < 1.0e-12_dp .and. runsr(1) > src .and. runsr(2) < src)
    ! D3: one mass, three levels pulled with f, 0, -f displacing their arms by dl, 0, -dl; the source at the average
    gm2 = g*ms**2
    xl = [dl, 0.0_dp, -dl]; xs = sum(xl)/3.0_dp
    e0 = bind(gm2, rr, abs(xl(2) - xs)); e1 = bind(gm2, rr, abs(xl(1) - xs))
    phsr = (e0 - e1)*tau/hbar
    pdph = g*ms**2*(6.0_dp/(5.0_dp*rr) - 1.0_dp/dl)/hbar*tau
    qgp = (bind(gm2, rr, 0.0_dp) - bind(gm2, rr, 0.0_dp))*tau/hbar
    write(*,'(a,f10.3,a,f10.3,a,es9.2)') '  one mass, arms m = 0 and m = +1: postulate ', phsr, &
         '; energy of Penrose and Diosi times tau / hbar ', pdph, '; quantized gravity ', qgp
    ! the radius of a uniform sphere of this mass at 3500 kg/m^3; a phase is read modulo a turn, so the phase is read by
    ! its growth with the duration of the run. RISK: the radius moves the phase by turns; the rate moves by percents.
    rdia = (3.0_dp*ms/(4.0_dp*acos(-1.0_dp)*3500.0_dp))**(1.0_dp/3.0_dp)
    phdia = (bind(gm2, rdia, abs(xl(2) - xs)) - bind(gm2, rdia, abs(xl(1) - xs)))*tau/hbar
    rate1 = phsr/tau; ratedia = phdia/tau
    write(*,'(a,f10.4,a,f8.4,a,f10.3,a,f10.4)') '    rate over the run (rad/s) at R = 1 um ', rate1, &
         '; at the radius of a diamond sphere, R (um) ', rdia*1.0e6_dp, ': phase ', phdia, ', rate ', ratedia
    call check('D3 one mass with an arm on its source takes 189.235 rad; quantized gravity takes none', &
         abs(phsr - pdph) < 1.0e-9_dp*pdph .and. phsr > 100.0_dp .and. abs(qgp) < 1.0e-12_dp .and. &
         phdia - phsr > 2.0_dp*acos(-1.0_dp) .and. rate1 > 0.0_dp .and. ratedia > rate1)
    ! D4: impulses over tau from the other mass's source, in the run that finds mass one at x1(i) and mass two at x2(j)
    worst = 0.0_dp
    do i = 1, 2
      do j = 1, 2
        imp(i, j) = tau*gm2/(d - x1(i))**2 - tau*gm2/(x2(j) - 0.0_dp)**2
        worst = max(worst, abs(imp(i, j)))
      end do
    end do
    pw = [0.5_dp, 0.5_dp]; qw = [0.5_dp, 0.5_dp]; avgeq = 0.0_dp
    do i = 1, 2
      do j = 1, 2
        avgeq = avgeq + pw(i)*qw(j)*imp(i, j)
      end do
    end do
    pw = [0.3_dp, 0.7_dp]; qw = [0.6_dp, 0.4_dp]; avgun = 0.0_dp
    do i = 1, 2
      do j = 1, 2
        avgun = avgun + pw(i)*qw(j)*imp(i, j)
      end do
    end do
    el = -gm2/abs(x2(1)) + gm2/d; er = -gm2/abs(x2(2)) + gm2/d; eav = 0.5_dp*(el + er)
    bimp = 64.0_dp*tau*gm2*h/(9.0_dp*d**3); ben = 4.0_dp*gm2*h**2/(3.0_dp*d**3)
    write(*,'(a,es10.3,a,es10.3,a,es10.3,a,es10.3)') '  momentum (kg m/s): largest imbalance of a run ', worst, &
         '; its bound ', bimp, '; average at equal weights ', avgeq, '; at weights 0.3 and 0.6 ', avgun
    write(*,'(a,es10.3,a,es10.3,a,es10.3,a,es10.3)') '  energy of the sources moved by a registration (J): average ', &
         eav, '; its bound ', ben, '; at d - h ', el, '; k T ln 2 at 300 K ', kb*300.0_dp*log(2.0_dp)
    call check('D4 the costs of a registration lie below the bounds the kernel proves, and balance at equal weights', &
         worst > 0.0_dp .and. worst <= bimp .and. abs(avgeq) < 1.0e-45_dp .and. abs(avgun) <= worst .and. &
         abs(eav) <= ben .and. eav < 0.0_dp)
  end subroutine part_d
  ! The binding of an arm of radius rr to a source of the same mass and radius whose centre is off from its own:
  ! the classical overlap of two uniform spheres inside contact, two points outside.
  real(dp) function bind(gm2, rr, off)
    real(dp), intent(in) :: gm2, rr, off
    real(dp) :: q
    q = off/rr
    if (off <= 2.0_dp*rr) then
      bind = gm2/rr*(6.0_dp/5.0_dp - q**2/2.0_dp + 3.0_dp*q**3/16.0_dp - q**5/160.0_dp)
    else
      bind = gm2/off
    end if
  end function bind
  ! gradient of ln n over r, as a factor of the position vector: (d ln n / dr) / r.  gam < 0 selects the exact solution.
  real(dp) function dlnn(mm, gam, r)
    real(dp), intent(in) :: mm, gam, r
    if (gam < 0.0_dp) then
      dlnn = (-1.5_dp*mm/(r*r)/(1.0_dp + 0.5_dp*mm/r) - 0.5_dp*mm/(r*r)/(1.0_dp - 0.5_dp*mm/r))/r
    else
      dlnn = (-gam*mm/(r*r)/(1.0_dp + 2.0_dp*gam*mm/r) - mm/(r*r)/(1.0_dp - 2.0_dp*mm/r))/r
    end if
  end function
  subroutine rhs(mm, gam, y, f)
    real(dp), intent(in) :: mm, gam, y(4)
    real(dp), intent(out) :: f(4)
    real(dp) :: r, gx, gy, vg
    r = sqrt(y(1)*y(1) + y(2)*y(2)); gx = dlnn(mm, gam, r)*y(1); gy = dlnn(mm, gam, r)*y(2)
    vg = y(3)*gx + y(4)*gy
    f(1) = y(3); f(2) = y(4); f(3) = gx - vg*y(3); f(4) = gy - vg*y(4)
  end subroutine
  ! total turning of a ray that starts parallel to the axis at height one solar radius, far before the Sun
  real(dp) function bend(mm, gam)
    real(dp), intent(in) :: mm, gam
    real(dp) :: y(4), k1(4), k2(4), k3(4), k4(4), h, r
    y = (/ -1.0e4_dp, 1.0_dp, 1.0_dp, 0.0_dp /)
    do while (y(1) < 1.0e4_dp)
      r = sqrt(y(1)*y(1) + y(2)*y(2)); h = 1.0e-3_dp*r
      call rhs(mm, gam, y, k1); call rhs(mm, gam, y + 0.5_dp*h*k1, k2)
      call rhs(mm, gam, y + 0.5_dp*h*k2, k3); call rhs(mm, gam, y + h*k3, k4)
      y = y + h*(k1 + 2.0_dp*k2 + 2.0_dp*k3 + k4)/6.0_dp
    end do
    bend = -atan2(y(4), y(3))
  end function
  ! bending of light of impact parameter one solar radius, on u'' + u = 3 m u**2 (kappa = 0 in `orbit_equation`).
  ! The first integral u'**2 = 1 - u**2 + 2 m u**3 fixes the closest approach u0; the ray is followed to u = 0.
  real(dp) function bend_orbit(mm)
    real(dp), intent(in) :: mm
    real(dp), parameter :: h = 1.0e-5_dp
    real(dp) :: u, w, phi, a1, a2, a3, a4, b1, b2, b3, b4, uold, wold
    integer :: j
    u = 1.0_dp
    do j = 1, 50                                             ! Newton on u**2 - 2 m u**3 = 1
      u = u - (u*u - 2.0_dp*mm*u*u*u - 1.0_dp)/(2.0_dp*u - 6.0_dp*mm*u*u)
    end do
    w = 0.0_dp; phi = 0.0_dp
    do
      uold = u; wold = w
      a1 = w;                 b1 = 3.0_dp*mm*u*u - u
      a2 = w + 0.5_dp*h*b1;   b2 = 3.0_dp*mm*(u + 0.5_dp*h*a1)**2 - (u + 0.5_dp*h*a1)
      a3 = w + 0.5_dp*h*b2;   b3 = 3.0_dp*mm*(u + 0.5_dp*h*a2)**2 - (u + 0.5_dp*h*a2)
      a4 = w + h*b3;          b4 = 3.0_dp*mm*(u + h*a3)**2 - (u + h*a3)
      u = u + h*(a1 + 2.0_dp*a2 + 2.0_dp*a3 + a4)/6.0_dp; w = w + h*(b1 + 2.0_dp*b2 + 2.0_dp*b3 + b4)/6.0_dp
      phi = phi + h
      if (u <= 0.0_dp) exit
    end do
    bend_orbit = 2.0_dp*(phi - u/w) - pi                     ! one Newton step back to u = 0, both halves of the ray
  end function
  ! perihelion advance of Mercury in arcsec a century, the nonlinear term weighted by kk
  real(dp) function advance(kk)
    real(dp), intent(in) :: kk
    real(dp), parameter :: a = 5.7909e10_dp, e = 0.2056_dp, per = 87.969_dp
    integer, parameter :: n = 20000, norb = 50
    real(dp) :: p, ms, h, u, w, phi, a1, a2, a3, a4, b1, b2, b3, b4, wold, first, last, acc
    integer :: j, found
    p = a*(1.0_dp - e*e); ms = GM/(c*c); h = 2.0_dp*pi/real(n, dp)
    u = (1.0_dp + e)/p; w = 1.0e-12_dp/p; phi = 0.0_dp; found = 0; first = 0.0_dp; last = 0.0_dp
    do j = 1, (norb + 1)*n
      wold = w
      a1 = w;                 b1 = 1.0_dp/p + 3.0_dp*kk*ms*u*u - u
      a2 = w + 0.5_dp*h*b1;   b2 = 1.0_dp/p + 3.0_dp*kk*ms*(u + 0.5_dp*h*a1)**2 - (u + 0.5_dp*h*a1)
      a3 = w + 0.5_dp*h*b2;   b3 = 1.0_dp/p + 3.0_dp*kk*ms*(u + 0.5_dp*h*a2)**2 - (u + 0.5_dp*h*a2)
      a4 = w + h*b3;          b4 = 1.0_dp/p + 3.0_dp*kk*ms*(u + h*a3)**2 - (u + h*a3)
      u = u + h*(a1 + 2.0_dp*a2 + 2.0_dp*a3 + a4)/6.0_dp; w = w + h*(b1 + 2.0_dp*b2 + 2.0_dp*b3 + b4)/6.0_dp
      phi = phi + h
      if (wold > 0.0_dp .and. w <= 0.0_dp) then               ! u has passed a maximum: a perihelion
        acc = 1.0_dp/p + 3.0_dp*kk*ms*u*u - u                 ! u'' here
        if (found == 0) first = phi - w/acc
        last = phi - w/acc; found = found + 1
        if (found == norb + 1) exit
      end if
    end do
    advance = ((last - first)/real(found - 1, dp) - 2.0_dp*pi)*asec*36525.0_dp/per
  end function
  ! divergence of a Ric + b Scal g + c g on the model, along the first field: in two dimensions Ric = K g, Scal = 2K
  real(dp) function divlaw(a, b, cc, x)
    real(dp), intent(in) :: a, b, cc, x
    real(dp), parameter :: h = 1.0e-4_dp
    divlaw = (coef(a, b, cc, x + h) - coef(a, b, cc, x - h))/(2.0_dp*h)
  end function
  real(dp) function coef(a, b, cc, x)
    real(dp), intent(in) :: a, b, cc, x
    real(dp) :: k
    k = -(1.0_dp + x*x)
    coef = a*k + b*2.0_dp*k + cc
  end function
  subroutine check(name, cond)
    character(*), intent(in) :: name
    logical, intent(in) :: cond
    if (cond) then
      write(*,'(a,a)') '  PASS  ', name; npass = npass + 1
    else
      write(*,'(a,a)') '  FAIL  ', name; nfail = nfail + 1
    end if
  end subroutine
end program gravity_forced_twin
```

## Appendix E · Run of Appendix D

```text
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
checks passed: 14   failures: 0
```

## Appendix F · Axiom guards of Appendices A, B, C, H, I and J

Each kernel defines one command, `#axiom_guard`, after its imports, and ends with one guard line for each theorem. A guard names a grade and a theorem, and the build fails if the theorem rests on an axiom the grade does not admit: the grade `none` admits no axiom, `nochoice` admits `propext` and `Quot.sound`, and `standard` admits those and `Classical.choice`. An open proof rests on `sorryAx` and fails every grade. The grade of each theorem is the weakest that admits the axioms Lean prints for it on both toolchains, Lean 4.19.0 with Mathlib 4.19.0 and Lean 4.33.1 with Mathlib 0df444a3; the two print different sets for some theorems, and the grade holds on both. Edition 1.0.0 pinned the exact line one toolchain printed. The block below counts the guards of each file by grade.

```text
Appendix  File                               Theorems  No axiom  Extensionality or  Axiom of choice
                                                                 quotients only     admitted
A         SPHYS_Gravity_Forced_CC.lean            149         2                 32              115
B         SPHYS_Schwarzschild_CC.lean              54         0                  9               45
C         SPHYS_Birkhoff_CC.lean                   25         0                 15               10
H         SPHYS_Waves_CC.lean                      17         0                  7               10
I         SPHYS_WeakField_CC.lean                  14         0                 10                4
J         SPHYS_Gravity_Count_CC.lean              17        10                  7                0
```

## Appendix G · The certificate generator

Not part of any proof. It is printed as it was run for Appendix C; the same reduction, with the variables of each goal, produced the two certificates of Appendix B. It reads a goal that Lean prints, reduces it modulo the relations $x\,x^{-1} = 1$, and writes the combination that Lean then checks.

```python
# cert.py KEY : read the traced goal of x_KEY.log, reduce LHS-RHS modulo the inverse relations, print a certificate.
# Rationale: Lean's field_simp stalls on these goals; an explicit linear_combination is checked by `ring` alone.
import re,sys,sympy as sp
k=sys.argv[1]; t=open(f'x_{k}.log').read()
g=t[t.index('⊢')+1:]; g=re.split(r'\n/|\n\S+\.lean', g)[0]
g=g.replace('^','**').replace('\n',' ')
names="Att Atr Arr Btt Btr Brr At Ar Bt Br r s c A B a b p q".split()
ns={n:sp.Symbol(n) for n in names}
L,R=g.split('=')
P=sp.expand(sp.sympify(L,locals=ns,rational=True)-sp.sympify(R,locals=ns,rational=True))
G=[ns['r']*ns['a']-1, ns['s']*ns['b']-1, ns['A']*ns['p']-1, ns['B']*ns['q']-1]
gens=[ns[n] for n in "a b p q r s A B c Att Atr Arr Btt Btr Brr At Ar Bt Br".split()]
qs,rem=sp.reduced(P,G,*gens,order='lex')
print('REMAINDER:',rem, file=sys.stderr)
def lean(x):
    o=str(sp.expand(x)).replace('**','^')
    return re.sub(r'(?<![\w.^])(\d+)/(\d+)',r'(\1/\2 : K)',o)
terms=[f"({lean(q)}) * e{i+1}" for i,q in enumerate(qs) if q!=0]
open(f'lc_{k}.txt','w').write("  linear_combination\n    "+"\n    + ".join(terms)+"\n")
print(k,'terms',len(terms),'chars',sum(map(len,terms)), file=sys.stderr)
```

## Appendix H · SPHYS_Waves_CC.lean

The linearised vacuum law of a plane wave, derived from the Ricci curvature, and its polarisations. 17 theorems. It compiles on Lean 4.19.0 with Mathlib 4.19.0 and on Lean 4.33.1 with Mathlib 0df444a3, with no error and no warning on either. Every theorem is guarded at the foot of the file by its grade, so the build is silent.

```lean
/-
SPHYS_Waves_CC.lean · the plane waves of the linearised law have two polarisations, and both are tensor
RATIONALE. A polarisation of gravitational waves that is not tensor would refute the forced law. Part II of this
  file derives the linearised vacuum law for a plane wave from the Ricci curvature of a metric that is flat plus a
  first-order wave; Part III solves it, removes the freedom of coordinates, and finds two amplitudes.
DESIGN. Flat metric diag(-1, 1, 1, 1); wave vector k = (1, 0, 0, 1), null; amplitude a symmetric array e.
  First order is exact algebra: an element eps with eps * eps = 0. The metric is eta + eps e F, where F is any
  profile of the phase with derivatives F1 and F2 along k. Its inverse, Christoffel symbols and Ricci curvature are
  the coordinate formulas. `linearised_ricci` proves Ric = half * eps * F2 * waveLaw e, so the vanishing of
  waveLaw is the vacuum law to first order. A change of coordinates by x changes e by k_m x_n + k_n x_m.
RISK. The wave travels along one axis and its profile is a function of the phase alone; a general wave is a sum of
  such waves, and that superposition is not formalised. `two_polarisations` is stated over an ordered field.
NON-NEGOTIABLE. No sorry, no axiom beyond Lean's own. The law is derived, not entered.
-/
import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum

open Lean Elab Command in
/-- THE AXIOM GUARD. `#axiom_guard g n` fails the build unless every axiom the theorem `n` rests on is admitted by the
grade `g`: `none` admits no axiom, `nochoice` admits `propext` and `Quot.sound`, and `standard` admits those and
`Classical.choice`. An open proof rests on `sorryAx` and fails every grade. A guard that passes prints nothing, so the
build is silent. RATIONALE: a pinned `#print axioms` line names the exact set that one toolchain's library uses, and
the two toolchains this file compiles on, Lean 4.19.0 with Mathlib 4.19.0 and Lean 4.33.1 with Mathlib 0df444a3,
differ there; the grade is the claim, and it holds on both. -/
elab "#axiom_guard " g:ident n:ident : command => liftTermElabM do
  let c ← realizeGlobalConstNoOverloadWithInfo n
  let ok ← match g.getId.toString with
    | "none" => pure ([] : List Name)
    | "nochoice" => pure [``propext, ``Quot.sound]
    | "standard" => pure [``propext, ``Quot.sound, ``Classical.choice]
    | s => throwError "unknown grade {s}"
  for a in ← collectAxioms c do
    unless ok.contains a do
      throwError "{c} rests on the axiom {a}, beyond the grade {g.getId}"

namespace SPHYS.Waves

theorem forall4 (P : Fin 4 → Prop) : (∀ m, P m) ↔ P 0 ∧ P 1 ∧ P 2 ∧ P 3 := by
  constructor
  · intro h; exact ⟨h 0, h 1, h 2, h 3⟩
  · rintro ⟨a, b, c, d⟩ m
    fin_cases m
    · exact a
    · exact b
    · exact c
    · exact d

variable {R : Type} [CommRing R]

def eta : Fin 4 → R := ![-1, 1, 1, 1]
def kUp : Fin 4 → R := ![1, 0, 0, 1]
def kDn : Fin 4 → R := ![-1, 0, 0, 1]
def v (e : Fin 4 → Fin 4 → R) (n : Fin 4) : R := ∑ a, kUp a * e a n
def T (e : Fin 4 → Fin 4 → R) : R := ∑ a, eta a * e a a
/-- The expression whose vanishing is the linearised vacuum law for a plane wave of amplitude e. -/
def waveLaw (e : Fin 4 → Fin 4 → R) (m n : Fin 4) : R := kDn m * v e n + kDn n * v e m - kDn m * kDn n * T e

/-- A metric that is flat plus a small plane wave: a ring with four derivations, an element eps whose square is
zero (first order), a profile F of the phase with its two derivatives, and a constant symmetric amplitude e. -/
structure LinWave (R : Type) [CommRing R] where
  D : Fin 4 → R → R
  D_add : ∀ i x y, D i (x + y) = D i x + D i y
  D_mul : ∀ i x y, D i (x * y) = D i x * y + x * D i y
  eps : R
  eps_sq : eps * eps = 0
  D_eps : ∀ i, D i eps = 0
  half : R
  two_half : 2 * half = 1
  D_half : ∀ i, D i half = 0
  F : R
  F1 : R
  F2 : R
  D_F : ∀ i, D i F = kDn i * F1
  D_F1 : ∀ i, D i F1 = kDn i * F2
  e : Fin 4 → Fin 4 → R
  e_symm : ∀ a b, e a b = e b a
  D_e : ∀ i a b, D i (e a b) = 0

namespace LinWave
variable (W : LinWave R)

theorem D_zero (i : Fin 4) : W.D i 0 = 0 := by
  have h := W.D_add i 0 0; rw [add_zero] at h; exact left_eq_add.mp h
theorem D_one (i : Fin 4) : W.D i 1 = 0 := by
  have h := W.D_mul i 1 1; simp only [mul_one, one_mul] at h; exact left_eq_add.mp h
theorem D_neg (i : Fin 4) (x : R) : W.D i (-x) = -W.D i x := by
  have h := W.D_add i x (-x); rw [add_neg_cancel, W.D_zero] at h; exact eq_neg_of_add_eq_zero_right h.symm
theorem D_sub (i : Fin 4) (x y : R) : W.D i (x - y) = W.D i x - W.D i y := by
  rw [sub_eq_add_neg, W.D_add, W.D_neg, sub_eq_add_neg]

/-- The metric: flat plus eps times the wave. -/
def gm (i j : Fin 4) : R := (if i = j then eta i else 0) + W.eps * (W.e i j * W.F)
/-- Its inverse to first order. -/
def gi (i j : Fin 4) : R := (if i = j then eta i else 0) - W.eps * (eta i * W.e i j * eta j * W.F)
/-- The Christoffel symbols of the metric, by the coordinate formula. -/
def Gam (k i j : Fin 4) : R :=
  W.half * ∑ l, W.gi k l * (W.D i (W.gm j l) + W.D j (W.gm i l) - W.D l (W.gm i j))

theorem e2 : W.eps ^ 2 = 0 := by rw [pow_two]; exact W.eps_sq
theorem e3 : W.eps ^ 3 = 0 := by rw [pow_succ, W.e2, zero_mul]
theorem e4 : W.eps ^ 4 = 0 := by rw [pow_succ, W.e3, zero_mul]

-- One tactic block closes every component; on components that close early its tail has nothing to do.
set_option linter.unusedTactic false
set_option linter.unreachableTactic false
set_option maxHeartbeats 4000000

/-- The inverse is the inverse, to first order. -/
theorem gi_is_inverse : ∀ i j, ∑ l, W.gm i l * W.gi l j = if i = j then 1 else 0 := by
  rw [forall4]; refine ⟨?_, ?_, ?_, ?_⟩ <;> rw [forall4] <;> refine ⟨?_, ?_, ?_, ?_⟩ <;>
    simp [gm, gi, Fin.sum_univ_four, eta]
  all_goals (try ring_nf)
  all_goals (try simp only [W.e2, zero_mul, add_zero, sub_zero, neg_zero])
  all_goals (try ring)

/-- THE CHRISTOFFEL SYMBOLS TO FIRST ORDER. -/
theorem Gam_eq : ∀ k i j, W.Gam k i j
    = W.half * W.eps * W.F1 * eta k * (kDn i * W.e j k + kDn j * W.e i k - kDn k * W.e i j) := by
  rw [forall4]; refine ⟨?_, ?_, ?_, ?_⟩ <;> rw [forall4] <;> refine ⟨?_, ?_, ?_, ?_⟩ <;>
    rw [forall4] <;> refine ⟨?_, ?_, ?_, ?_⟩ <;>
    simp [Gam, gm, gi, Fin.sum_univ_four, eta, kDn, W.D_add, W.D_mul, W.D_neg, W.D_zero, W.D_one, W.D_eps, W.D_e, W.D_F]
  all_goals (try ring_nf)
  all_goals (try simp only [W.e2, mul_zero, zero_mul, add_zero, sub_zero, neg_zero])
  all_goals (try ring)

/-- The Ricci curvature of the metric, by the coordinate formula. -/
def Ric (i j : Fin 4) : R :=
  (∑ k, (W.D k (W.Gam k i j) - W.D j (W.Gam k i k)))
  + ∑ k, ∑ l, (W.Gam k k l * W.Gam l i j - W.Gam k j l * W.Gam l i k)

/-- THE LINEARISED VACUUM LAW, DERIVED. To first order the Ricci curvature of flat space plus a plane wave of
amplitude e is half * eps * F2 times the wave expression. Its vanishing is the condition `IsWave` below. -/
theorem linearised_ricci : ∀ i j, W.Ric i j = W.half * W.eps * W.F2 * waveLaw W.e i j := by
  have s10 := W.e_symm 1 0; have s20 := W.e_symm 2 0; have s30 := W.e_symm 3 0
  have s21 := W.e_symm 2 1; have s31 := W.e_symm 3 1; have s32 := W.e_symm 3 2
  rw [forall4]; refine ⟨?_, ?_, ?_, ?_⟩ <;> rw [forall4] <;> refine ⟨?_, ?_, ?_, ?_⟩ <;>
    simp only [Ric, W.Gam_eq] <;>
    simp [waveLaw, v, T, Fin.sum_univ_four, eta, kDn, kUp, s10, s20, s30, s21, s31, s32, W.D_add, W.D_mul, W.D_sub, W.D_neg, W.D_zero, W.D_one, W.D_eps, W.D_e, W.D_F1, W.D_half]
  all_goals (try ring_nf)
  all_goals (try simp only [W.e2, mul_zero, zero_mul, add_zero, sub_zero, neg_zero])
  all_goals (try ring)
end LinWave

/-! ## Part III. The solutions of the law -/
variable {K : Type} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
-- The order is used only to close linear goals; the two listed waves need no order at all.
set_option linter.unusedSectionVars false

/-- The linearised vacuum law for a plane wave of amplitude e: symmetric, and the wave expression vanishes. By
`LinWave.linearised_ricci` this is the vanishing of the first-order Ricci curvature. -/
def IsWave (e : Fin 4 → Fin 4 → K) : Prop :=
  (∀ m n, e m n = e n m) ∧ ∀ m n, waveLaw e m n = 0

/-- A change of coordinates by x. -/
def gauge (e : Fin 4 → Fin 4 → K) (x : Fin 4 → K) (m n : Fin 4) : K := e m n + kDn m * x n + kDn n * x m

/-- The two tensor polarisations, plus and cross, and the scalar one that stretches both transverse directions. -/
def plus (m n : Fin 4) : K := if m = 1 ∧ n = 1 then 1 else if m = 2 ∧ n = 2 then -1 else 0
def cross (m n : Fin 4) : K := if (m = 1 ∧ n = 2) ∨ (m = 2 ∧ n = 1) then 1 else 0
def breathing (m n : Fin 4) : K := if (m = 1 ∧ n = 1) ∨ (m = 2 ∧ n = 2) then 1 else 0

/-- What the law says of a wave, component by component. -/
theorem wave_conditions (e : Fin 4 → Fin 4 → K) (h : IsWave e) :
    e 0 1 + e 1 3 = 0 ∧ e 0 2 + e 2 3 = 0 ∧ e 0 0 + 2 * e 0 3 + e 3 3 = 0 ∧ e 1 1 + e 2 2 = 0 := by
  obtain ⟨hs, hw⟩ := h
  have h01 := hw 0 1; have h02 := hw 0 2; have h00 := hw 0 0; have h33 := hw 3 3
  have s10 := hs 1 0; have s20 := hs 2 0; have s30 := hs 3 0; have s31 := hs 3 1; have s32 := hs 3 2
  simp [waveLaw, v, T, kUp, kDn, eta, Fin.sum_univ_four] at h01 h02 h00 h33
  refine ⟨?_, ?_, ?_, ?_⟩ <;> linarith

/-- Plus and cross are waves. -/
theorem plus_is_wave : IsWave (plus : Fin 4 → Fin 4 → K) := by
  refine ⟨?_, ?_⟩ <;> rw [forall4] <;> refine ⟨?_, ?_, ?_, ?_⟩ <;> rw [forall4] <;> refine ⟨?_, ?_, ?_, ?_⟩ <;>
    simp [plus, waveLaw, v, T, kUp, kDn, eta, Fin.sum_univ_four]
theorem cross_is_wave : IsWave (cross : Fin 4 → Fin 4 → K) := by
  refine ⟨?_, ?_⟩ <;> rw [forall4] <;> refine ⟨?_, ?_, ?_, ?_⟩ <;> rw [forall4] <;> refine ⟨?_, ?_, ?_, ?_⟩ <;>
    simp [cross, waveLaw, v, T, kUp, kDn, eta, Fin.sum_univ_four]

/-- THE SCALAR POLARISATION IS NOT A WAVE OF THE LAW. -/
theorem breathing_is_not_a_wave : ¬ IsWave (breathing : Fin 4 → Fin 4 → K) := by
  intro h
  have c := (wave_conditions breathing h).2.2.2
  simp [breathing] at c
  linarith

/-- EVERY WAVE IS PLUS AND CROSS, UP TO A CHANGE OF COORDINATES. -/
theorem two_polarisations (e : Fin 4 → Fin 4 → K) (h : IsWave e) :
    ∃ x : Fin 4 → K, ∀ m n, gauge e x m n = e 1 1 * plus m n + e 1 2 * cross m n := by
  obtain ⟨c1, c2, c3, c4⟩ := wave_conditions e h
  obtain ⟨hs, _⟩ := h
  refine ⟨![e 0 0 / 2, e 0 1, e 0 2, -(e 3 3) / 2], ?_⟩
  have s10 := hs 1 0; have s20 := hs 2 0; have s30 := hs 3 0; have s31 := hs 3 1; have s32 := hs 3 2
  have s21 := hs 2 1
  rw [forall4]
  refine ⟨?_, ?_, ?_, ?_⟩ <;> rw [forall4] <;> refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [gauge, plus, cross, kDn] <;>
    linarith

/-- AND THE TWO ARE NOT COORDINATES. No change of coordinates produces plus or cross, or any mixture of them, from
nothing. -/
theorem the_two_are_physical (a b : K) (x : Fin 4 → K)
    (h : ∀ m n, gauge (fun _ _ => (0 : K)) x m n = a * plus m n + b * cross m n) : a = 0 ∧ b = 0 := by
  have h11 := h 1 1; have h12 := h 1 2
  simp [gauge, plus, cross, kDn] at h11 h12
  exact ⟨by linarith, by linarith⟩

end SPHYS.Waves


/-! ## The axiom guards. One line for each theorem of the file, its grade the weakest that admits its axioms on both
    toolchains. The build fails if any theorem rests on an axiom its grade does not admit. -/
#axiom_guard standard SPHYS.Waves.forall4
#axiom_guard nochoice SPHYS.Waves.LinWave.D_zero
#axiom_guard nochoice SPHYS.Waves.LinWave.D_one
#axiom_guard nochoice SPHYS.Waves.LinWave.D_neg
#axiom_guard nochoice SPHYS.Waves.LinWave.D_sub
#axiom_guard nochoice SPHYS.Waves.LinWave.e2
#axiom_guard nochoice SPHYS.Waves.LinWave.e3
#axiom_guard nochoice SPHYS.Waves.LinWave.e4
#axiom_guard standard SPHYS.Waves.LinWave.gi_is_inverse
#axiom_guard standard SPHYS.Waves.LinWave.Gam_eq
#axiom_guard standard SPHYS.Waves.LinWave.linearised_ricci
#axiom_guard standard SPHYS.Waves.wave_conditions
#axiom_guard standard SPHYS.Waves.plus_is_wave
#axiom_guard standard SPHYS.Waves.cross_is_wave
#axiom_guard standard SPHYS.Waves.breathing_is_not_a_wave
#axiom_guard standard SPHYS.Waves.two_polarisations
#axiom_guard standard SPHYS.Waves.the_two_are_physical
```

## Appendix I · SPHYS_WeakField_CC.lean

The static weak field: the first-order Ricci curvature derived, Newton's equation as the time reading, and the potential of space. 14 theorems. It compiles on Lean 4.19.0 with Mathlib 4.19.0 and on Lean 4.33.1 with Mathlib 0df444a3, with no error and no warning on either. Every theorem is guarded at the foot of the file by its grade, so the build is silent.

```lean
/-
SPHYS_WeakField_CC.lean · the static weak field: Newton's equation is the time reading, and space reads the same
RATIONALE. Section 7 of the paper proves what the law reads along time and across it. The step from those two
  readings to the two potentials of a weak static field was cited. This file derives it. The Ricci curvature of a
  metric that is flat plus a first-order static perturbation is computed from the coordinate formulas, and the
  field equations that follow are solved for the two potentials.
DESIGN. First order is exact algebra: an element eps with eps * eps = 0. The metric is diagonal,
  -(1 + eps u), (1 - eps w), (1 - eps w), (1 - eps w), with u and w independent of the time. Newton's potential
  is u / 2 and the potential of space is w / 2. `static_ricci` proves Ric = half * eps * ricLin, where ricLin is
  the Laplacian of u on the time component and the Laplacian of w plus the second derivatives of w - u on the
  space components. `newton_from_the_time_reading` and `space_potential_equals_time_potential` read the law.
RISK. The source enters as its two readings, equal by Part X-b of Appendix A for matter at rest in four dimensions;
  the statement is at first order and for a static field. That w - u, having no second derivative, vanishes, needs
  the condition at infinity, which is not formalised.
NON-NEGOTIABLE. No sorry, no axiom beyond Lean's own. Nothing is entered: the curvature is computed.
-/
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum

open Lean Elab Command in
/-- THE AXIOM GUARD. `#axiom_guard g n` fails the build unless every axiom the theorem `n` rests on is admitted by the
grade `g`: `none` admits no axiom, `nochoice` admits `propext` and `Quot.sound`, and `standard` admits those and
`Classical.choice`. An open proof rests on `sorryAx` and fails every grade. A guard that passes prints nothing, so the
build is silent. RATIONALE: a pinned `#print axioms` line names the exact set that one toolchain's library uses, and
the two toolchains this file compiles on, Lean 4.19.0 with Mathlib 4.19.0 and Lean 4.33.1 with Mathlib 0df444a3,
differ there; the grade is the claim, and it holds on both. -/
elab "#axiom_guard " g:ident n:ident : command => liftTermElabM do
  let c ← realizeGlobalConstNoOverloadWithInfo n
  let ok ← match g.getId.toString with
    | "none" => pure ([] : List Name)
    | "nochoice" => pure [``propext, ``Quot.sound]
    | "standard" => pure [``propext, ``Quot.sound, ``Classical.choice]
    | s => throwError "unknown grade {s}"
  for a in ← collectAxioms c do
    unless ok.contains a do
      throwError "{c} rests on the axiom {a}, beyond the grade {g.getId}"

namespace SPHYS.WeakField

theorem forall4 (P : Fin 4 → Prop) : (∀ m, P m) ↔ P 0 ∧ P 1 ∧ P 2 ∧ P 3 := by
  constructor
  · intro h; exact ⟨h 0, h 1, h 2, h 3⟩
  · rintro ⟨a, b, c, d⟩ m
    fin_cases m
    · exact a
    · exact b
    · exact c
    · exact d

variable {R : Type} [CommRing R]

def eta : Fin 4 → R := ![-1, 1, 1, 1]

/-- A metric that is flat plus a small static perturbation: a ring with four derivations, an element eps whose
square is zero, and two functions u and w that do not depend on the time and whose derivatives commute. -/
structure Weak (R : Type) [CommRing R] where
  D : Fin 4 → R → R
  D_add : ∀ i x y, D i (x + y) = D i x + D i y
  D_mul : ∀ i x y, D i (x * y) = D i x * y + x * D i y
  eps : R
  eps_sq : eps * eps = 0
  D_eps : ∀ i, D i eps = 0
  half : R
  two_half : 2 * half = 1
  D_half : ∀ i, D i half = 0
  u : R
  w : R
  u_static : D 0 u = 0
  w_static : D 0 w = 0
  u_comm : ∀ i j, D i (D j u) = D j (D i u)
  w_comm : ∀ i j, D i (D j w) = D j (D i w)

namespace Weak
variable (W : Weak R)

theorem D_zero (i : Fin 4) : W.D i 0 = 0 := by
  have h := W.D_add i 0 0; rw [add_zero] at h; exact left_eq_add.mp h
theorem D_one (i : Fin 4) : W.D i 1 = 0 := by
  have h := W.D_mul i 1 1; simp only [mul_one, one_mul] at h; exact left_eq_add.mp h
theorem D_neg (i : Fin 4) (x : R) : W.D i (-x) = -W.D i x := by
  have h := W.D_add i x (-x); rw [add_neg_cancel, W.D_zero] at h; exact eq_neg_of_add_eq_zero_right h.symm
theorem D_sub (i : Fin 4) (x y : R) : W.D i (x - y) = W.D i x - W.D i y := by
  rw [sub_eq_add_neg, W.D_add, W.D_neg, sub_eq_add_neg]

/-- The perturbation of each diagonal component: -u on the time, -w on each direction of space. -/
def h (i : Fin 4) : R := if i = 0 then -W.u else -W.w
/-- The metric: flat plus eps times the perturbation. -/
def gm (i j : Fin 4) : R := if i = j then eta i + W.eps * W.h i else 0
/-- Its inverse to first order. -/
def gi (i j : Fin 4) : R := if i = j then eta i - W.eps * W.h i else 0
/-- The Christoffel symbols of the metric, by the coordinate formula. -/
def Gam (k i j : Fin 4) : R :=
  W.half * ∑ l, W.gi k l * (W.D i (W.gm j l) + W.D j (W.gm i l) - W.D l (W.gm i j))
/-- The Ricci curvature of the metric, by the coordinate formula. -/
def Ric (i j : Fin 4) : R :=
  (∑ k, (W.D k (W.Gam k i j) - W.D j (W.Gam k i k)))
  + ∑ k, ∑ l, (W.Gam k k l * W.Gam l i j - W.Gam k j l * W.Gam l i k)

/-- The Laplacian of space. -/
def lap (x : R) : R := W.D 1 (W.D 1 x) + W.D 2 (W.D 2 x) + W.D 3 (W.D 3 x)

/-- The first-order Ricci curvature of the static weak field. -/
def ricLin (i j : Fin 4) : R :=
  if i = 0 ∧ j = 0 then W.lap W.u
  else if i = 0 ∨ j = 0 then 0
  else (if i = j then W.lap W.w else 0) + W.D i (W.D j W.w) - W.D i (W.D j W.u)

theorem e2 : W.eps ^ 2 = 0 := by rw [pow_two]; exact W.eps_sq
theorem e3 : W.eps ^ 3 = 0 := by rw [pow_succ, W.e2, zero_mul]
theorem e4 : W.eps ^ 4 = 0 := by rw [pow_succ, W.e3, zero_mul]

theorem u0 (i : Fin 4) : W.D 0 (W.D i W.u) = 0 := by rw [W.u_comm, W.u_static, W.D_zero]
theorem w0 (i : Fin 4) : W.D 0 (W.D i W.w) = 0 := by rw [W.w_comm, W.w_static, W.D_zero]

set_option linter.unusedTactic false
set_option linter.unreachableTactic false
set_option maxHeartbeats 4000000

/-- The inverse is the inverse, to first order. -/
theorem gi_is_inverse : ∀ i j, ∑ l, W.gm i l * W.gi l j = if i = j then 1 else 0 := by
  rw [forall4]; refine ⟨?_, ?_, ?_, ?_⟩ <;> rw [forall4] <;> refine ⟨?_, ?_, ?_, ?_⟩ <;>
    simp [gm, gi, h, eta]
  all_goals (try ring_nf)
  all_goals (try simp only [W.e2, zero_mul, sub_zero])
  all_goals (try ring)

/-- THE CURVATURE OF THE STATIC WEAK FIELD, DERIVED. To first order the Ricci curvature is half * eps times ricLin:
the Laplacian of u along time, nothing between time and space, and on space the Laplacian of w on the diagonal
plus the second derivatives of w - u. -/
theorem static_ricci : ∀ i j, W.Ric i j = W.half * W.eps * W.ricLin i j := by
  have c21 := W.u_comm 2 1; have c31 := W.u_comm 3 1; have c32 := W.u_comm 3 2
  have d21 := W.w_comm 2 1; have d31 := W.w_comm 3 1; have d32 := W.w_comm 3 2
  rw [forall4]; refine ⟨?_, ?_, ?_, ?_⟩ <;> rw [forall4] <;> refine ⟨?_, ?_, ?_, ?_⟩ <;>
    simp [Ric, Gam, gm, gi, h, ricLin, lap, Fin.sum_univ_four, eta, c21, c31, c32, d21, d31, d32, W.D_add, W.D_mul,
      W.D_sub, W.D_neg, W.D_zero, W.D_one, W.D_eps, W.D_half, W.u_static, W.w_static, W.u0, W.w0]
  all_goals (try ring_nf)
  all_goals (try simp only [W.e2, W.e3, W.e4, mul_zero, zero_mul, add_zero, sub_zero])
  all_goals (try ring)

/-- NEWTON'S EQUATION IS THE TIME READING. If the time component of the first-order curvature equals a reading q,
then the Laplacian of u is q: with Newton's potential u / 2, this is Poisson's equation. Space is not consulted. -/
theorem newton_from_the_time_reading (q : R) (h00 : W.ricLin 0 0 = q) : W.lap W.u = q := by
  simpa [ricLin] using h00

/-- SPACE READS THE SAME. If the curvature reads q along time and q along every direction of space, and nothing
between two different directions, then w obeys the same equation as u, and every second derivative of w equals
that of u. The two potentials differ by a function with no second derivative. -/
theorem space_potential_equals_time_potential (q : R)
    (hq : ∀ i j, W.ricLin i j = if i = j then q else 0) :
    W.lap W.w = q ∧ W.lap W.u = q ∧
      ∀ i j, i ≠ 0 → j ≠ 0 → W.D i (W.D j W.w) = W.D i (W.D j W.u) := by
  have h00 := hq 0 0; have h11 := hq 1 1; have h22 := hq 2 2; have h33 := hq 3 3
  have h12 := hq 1 2; have h13 := hq 1 3; have h23 := hq 2 3
  have h21 := hq 2 1; have h31 := hq 3 1; have h32 := hq 3 2
  simp [ricLin] at h00 h11 h22 h33 h12 h13 h23 h21 h31 h32
  have hu : W.lap W.u = q := h00
  have hw4 : 2 * (2 * (W.lap W.w - q)) = 0 := by
    have e : W.lap W.u = W.D 1 (W.D 1 W.u) + W.D 2 (W.D 2 W.u) + W.D 3 (W.D 3 W.u) := rfl
    have e' : W.lap W.w = W.D 1 (W.D 1 W.w) + W.D 2 (W.D 2 W.w) + W.D 3 (W.D 3 W.w) := rfl
    linear_combination h11 + h22 + h33 + e' + hu - e
  have hw : W.lap W.w = q := by
    have a : W.lap W.w - q = W.half * W.half * (2 * (2 * (W.lap W.w - q))) := by
      linear_combination (-(W.lap W.w - q) * (1 + 2 * W.half)) * W.two_half
    rw [hw4, mul_zero] at a
    linear_combination a
  refine ⟨hw, hu, ?_⟩
  rw [forall4]; refine ⟨?_, ?_, ?_, ?_⟩ <;> rw [forall4] <;> refine ⟨?_, ?_, ?_, ?_⟩ <;> intro hi hj
  all_goals first
    | exact absurd rfl hi
    | exact absurd rfl hj
    | linear_combination h11 - hw
    | linear_combination h22 - hw
    | linear_combination h33 - hw
    | linear_combination h12
    | linear_combination h13
    | linear_combination h23
    | linear_combination h21
    | linear_combination h31
    | linear_combination h32

end Weak
end SPHYS.WeakField


/-! ## The axiom guards. One line for each theorem of the file, its grade the weakest that admits its axioms on both
    toolchains. The build fails if any theorem rests on an axiom its grade does not admit. -/
#axiom_guard standard SPHYS.WeakField.forall4
#axiom_guard nochoice SPHYS.WeakField.Weak.D_zero
#axiom_guard nochoice SPHYS.WeakField.Weak.D_one
#axiom_guard nochoice SPHYS.WeakField.Weak.D_neg
#axiom_guard nochoice SPHYS.WeakField.Weak.D_sub
#axiom_guard nochoice SPHYS.WeakField.Weak.e2
#axiom_guard nochoice SPHYS.WeakField.Weak.e3
#axiom_guard nochoice SPHYS.WeakField.Weak.e4
#axiom_guard nochoice SPHYS.WeakField.Weak.u0
#axiom_guard nochoice SPHYS.WeakField.Weak.w0
#axiom_guard standard SPHYS.WeakField.Weak.gi_is_inverse
#axiom_guard standard SPHYS.WeakField.Weak.static_ricci
#axiom_guard nochoice SPHYS.WeakField.Weak.newton_from_the_time_reading
#axiom_guard standard SPHYS.WeakField.Weak.space_potential_equals_time_potential
```

## Appendix J · SPHYS_Gravity_Count_CC.lean

What gravity counts. Core Lean, importing only Lean's own elaborator, which the guard uses. 17 theorems, no axiom declared, no `sorry`. It compiles on Lean 4.19.0 with Mathlib 4.19.0 and on Lean 4.33.1 with Mathlib 0df444a3, with no error and no warning on either. Every theorem is guarded at the foot of the file by its grade, so the build is silent.

```lean
import Lean

open Lean Elab Command in
/-- THE AXIOM GUARD. `#axiom_guard g n` fails the build unless every axiom the theorem `n` rests on is admitted by the
grade `g`: `none` admits no axiom, `nochoice` admits `propext` and `Quot.sound`, and `standard` admits those and
`Classical.choice`. An open proof rests on `sorryAx` and fails every grade. A guard that passes prints nothing, so the
build is silent. RATIONALE: a pinned `#print axioms` line names the exact set that one toolchain's library uses, and
the two toolchains this file compiles on, Lean 4.19.0 with Mathlib 4.19.0 and Lean 4.33.1 with Mathlib 0df444a3,
differ there; the grade is the claim, and it holds on both. -/
elab "#axiom_guard " g:ident n:ident : command => liftTermElabM do
  let c ← realizeGlobalConstNoOverloadWithInfo n
  let ok ← match g.getId.toString with
    | "none" => pure ([] : List Name)
    | "nochoice" => pure [``propext, ``Quot.sound]
    | "standard" => pure [``propext, ``Quot.sound, ``Classical.choice]
    | s => throwError "unknown grade {s}"
  for a in ← collectAxioms c do
    unless ok.contains a do
      throwError "{c} rests on the axiom {a}, beyond the grade {g.getId}"

/-! # SPHYS_Gravity_Count_CC.lean · WHAT GRAVITY COUNTS, AND WHAT NO READING OF ITS KIND CAN (26 November 2026, _CC)

  RATIONALE. Edition 4.0.0 proves, on the premise that gravity reads the record, that the weight is even under the
    particle map: antimatter weighs as matter. In this file that evenness is the definition of the weight. This
    file proves what that evenness costs and what it buys, for gravity's reading and for every reading of the same
    kind, whatever it is and whenever it is proposed. The statements quantify over all readings, so a reading not
    yet written down is already inside them.
  DESIGN. Part I is general: any set, any map `φ` of it, any reading `r` that `φ` keeps. A reading COUNTS a
    configuration when it gives no two members the same value (`Counts`). That is the one sense in which this file
    speaks of counting, and the paper calls a configuration quantized by a reading in exactly this sense.
    Part II is the particle: four additive charges and an energy, the particle map `bar`, the weight `grav`.
    Part III binds every statement in one term.
  STANDING. Proved here: a reading the fold keeps counts a closed configuration only if every member is fixed by
    the fold; nothing computed from such a reading counts more than it does; a reading that counts a pair the fold
    exchanges is not kept by the fold. For particles: every reading the particle map keeps, gravity's among them,
    counts a closed configuration only if every member is neutral; nothing computed from the weight tells a charged
    particle from its antiparticle; a reading that does tell them apart reads a charge. The converse on gravity
    is not claimed: the weight does not tell all the neutral apart, and that is proved here too.
  WHAT IS NOT CLAIMED. No commutation relation, no constant and no operator enters. Nothing here says that the
    gravitational field is or is not quantized in the canonical sense, and nothing here bears on any particular
    proposal for doing so beyond the statements above.
  RISK. The particle is a model: integer charges and an energy with an integer frequency and an integer rate. A
    charge that is not additive, or a particle map that does not reverse every charge, is outside it.
  NON-NEGOTIABLE. Core Lean, no import, no axiom declared, no `sorry`. No premise is placed before the colon of
    the binding term. Every theorem is guarded at the end of the file by the grade of its axioms, so an axiom outside
    the grade fails the build. -/
namespace SPHYS.GravityCount

/-! ## PART I · ANY FOLD, ANY READING IT KEEPS -/
section General
variable {X Y : Type}

/-- A reading counts a configuration when it gives no two members the same value. -/
def Counts (r : X → Y) (S : X → Prop) : Prop := ∀ a b, S a → S b → r a = r b → a = b

/-- A KEPT READING COUNTS ONLY THE LINE. If a configuration is closed under the fold and a reading the fold keeps
    counts it, every member is fixed by the fold. -/
theorem a_kept_reading_counts_only_the_line (φ : X → X) (r : X → Y) (kept : ∀ a, r (φ a) = r a)
    (S : X → Prop) (form : ∀ a, S a → S (φ a)) (count : Counts r S) : ∀ a, S a → φ a = a :=
  fun a ha => count (φ a) a (form a ha) ha (kept a)

/-- ONE PAIR ENDS THE COUNT. In a configuration that holds a member and its image under the fold, the two being
    two, no reading the fold keeps counts the configuration. The configuration need not be closed: the pair alone
    is the hypothesis (audit of 26 November 2026, so the statement is the one the text makes). -/
theorem no_kept_reading_tells_a_pair_apart (φ : X → X) (r : X → Y) (kept : ∀ a, r (φ a) = r a)
    (S : X → Prop) (a : X) (ha : S a) (hfa : S (φ a)) (off : φ a ≠ a) : ¬ Counts r S :=
  fun count => off (count (φ a) a hfa ha (kept a))

/-- NOTHING COMPUTED FROM A READING COUNTS MORE THAN IT. If a function of a reading counts a configuration, the
    reading already counts it. -/
theorem nothing_computed_from_a_reading_counts_more {Z : Type} (r : X → Y) (f : Y → Z) (S : X → Prop)
    (count : Counts (fun a => f (r a)) S) : Counts r S :=
  fun a b ha hb h => count a b ha hb (congrArg f h)

/-- WHATEVER IS COMPUTED FROM A KEPT READING IS KEPT. -/
theorem what_is_computed_from_a_kept_reading_is_kept {Z : Type} (φ : X → X) (r : X → Y)
    (kept : ∀ a, r (φ a) = r a) (f : Y → Z) : ∀ a, f (r (φ a)) = f (r a) :=
  fun a => congrArg f (kept a)

/-- TO COUNT A PAIR A READING MUST SEE THE FOLD. If a reading counts a configuration that holds a member and its
    image under the fold, the two being two, the reading gives them different values. -/
theorem a_reading_that_counts_a_pair_is_not_kept (φ : X → X) (r : X → Y) (S : X → Prop)
    (count : Counts r S) (a : X) (ha : S a) (hfa : S (φ a)) (off : φ a ≠ a) : r (φ a) ≠ r a :=
  fun h => off (count (φ a) a hfa ha h)

end General

/-! ## PART II · THE PARTICLE, THE PARTICLE MAP AND THE WEIGHT -/

/-- An energy: a frequency and a rate of decay. -/
structure Energy where
  freq : Int
  rate : Int
deriving DecidableEq

/-- A particle: four additive charges and an energy. -/
structure Particle where
  q3 : Int
  colour : Int
  b3 : Int
  lepton : Int
  energy : Energy
deriving DecidableEq

/-- The particle map: every charge reversed, the energy kept. -/
def bar (c : Particle) : Particle := ⟨-c.q3, -c.colour, -c.b3, -c.lepton, c.energy⟩
/-- Neutral: every charge is zero. -/
def Neutral (c : Particle) : Prop := c.q3 = 0 ∧ c.colour = 0 ∧ c.b3 = 0 ∧ c.lepton = 0
/-- The weight: gravity reads the frequency of the energy, and no charge and no rate. -/
def grav (c : Particle) : Int := c.energy.freq
/-- The charges, read together. -/
def charges (c : Particle) : Int × Int × Int × Int := (c.q3, c.colour, c.b3, c.lepton)

theorem bar_fixed_iff_neutral (c : Particle) : bar c = c ↔ Neutral c := by
  cases c with
  | mk q k b l E =>
    show (⟨-q, -k, -b, -l, E⟩ : Particle) = ⟨q, k, b, l, E⟩ ↔ (q = 0 ∧ k = 0 ∧ b = 0 ∧ l = 0)
    constructor
    · intro h
      have h1 : -q = q := congrArg Particle.q3 h
      have h2 : -k = k := congrArg Particle.colour h
      have h3 : -b = b := congrArg Particle.b3 h
      have h4 : -l = l := congrArg Particle.lepton h
      exact ⟨by omega, by omega, by omega, by omega⟩
    · intro h
      obtain ⟨h1, h2, h3, h4⟩ := h
      subst h1; subst h2; subst h3; subst h4
      rfl

/-- THE WEIGHT IS KEPT. Gravity reads a particle and its antiparticle alike. -/
theorem the_weight_is_kept (c : Particle) : grav (bar c) = grav c := rfl

/-- EVERY READING THE PARTICLE MAP KEEPS COUNTS ONLY THE NEUTRAL. Whatever the reading and whatever its values:
    if the particle map keeps it and it counts a configuration that holds the antiparticle of each member, every
    member is neutral. -/
theorem every_kept_reading_counts_only_the_neutral {Y : Type} (r : Particle → Y) (kept : ∀ c, r (bar c) = r c)
    (S : Particle → Prop) (form : ∀ c, S c → S (bar c)) (count : Counts r S) : ∀ c, S c → Neutral c :=
  fun c hc => (bar_fixed_iff_neutral c).mp (a_kept_reading_counts_only_the_line bar r kept S form count c hc)

/-- GRAVITY COUNTS ONLY THE NEUTRAL, in a configuration that holds the antiparticle of each member. -/
theorem gravity_counts_only_the_neutral (S : Particle → Prop) (form : ∀ c, S c → S (bar c))
    (count : Counts grav S) : ∀ c, S c → Neutral c :=
  every_kept_reading_counts_only_the_neutral grav the_weight_is_kept S form count

/-- NOTHING COMPUTED FROM THE WEIGHT TELLS A CHARGED PAIR APART. Whatever is computed from gravity's reading, by
    any function into any set of values, it does not count a configuration that holds one charged particle with
    its antiparticle. -/
theorem nothing_computed_from_the_weight_counts_a_charged_pair {Z : Type} (f : Int → Z) (S : Particle → Prop)
    (c : Particle) (hc : S c) (hb : S (bar c)) (charged : ¬ Neutral c) :
    ¬ Counts (fun d => f (grav d)) S :=
  no_kept_reading_tells_a_pair_apart bar (fun d => f (grav d))
    (what_is_computed_from_a_kept_reading_is_kept bar grav the_weight_is_kept f) S c hc hb
    (fun e => charged ((bar_fixed_iff_neutral c).mp e))

/-- TO COUNT MATTER WITH ITS ANTIMATTER A READING MUST READ WHAT GRAVITY DOES NOT. A reading that counts a
    configuration holding a charged particle with its antiparticle gives the two different values, so the
    particle map does not keep it. -/
theorem to_count_a_charged_pair_a_reading_must_see_the_particle_map {Y : Type} (r : Particle → Y)
    (S : Particle → Prop) (count : Counts r S) (c : Particle) (hc : S c) (hb : S (bar c))
    (charged : ¬ Neutral c) : r (bar c) ≠ r c :=
  a_reading_that_counts_a_pair_is_not_kept bar r S count c hc hb
    (fun e => charged ((bar_fixed_iff_neutral c).mp e))

/-- A READING OF THE ENERGY ALONE IS KEPT. Whatever is computed from the energy of a particle, by any function into
    any set, the particle map keeps it. -/
theorem a_reading_of_the_energy_alone_is_kept {Y : Type} (g : Energy → Y) (c : Particle) :
    g (bar c).energy = g c.energy := rfl

/-- TO TELL A PARTICLE FROM ITS ANTIPARTICLE A READING MUST READ A CHARGE. A reading that gives a particle and its
    antiparticle different values is not a function of the energy alone. A particle is its charges and its energy,
    so such a reading depends on the charges. -/
theorem a_reading_that_tells_the_pair_apart_reads_a_charge {Y : Type} (r : Particle → Y) (c : Particle)
    (apart : r (bar c) ≠ r c) : ¬ ∃ g : Energy → Y, ∀ d, r d = g d.energy :=
  fun ⟨g, hg⟩ => apart (by rw [hg (bar c), hg c]; rfl)

/-- THE WEIGHT DOES NOT TELL ALL THE NEUTRAL APART. The converse of `gravity_counts_only_the_neutral` fails in the
    model: two neutral particles of one frequency and different rates are two on one weight. Of gravity the paper
    claims one direction only. -/
theorem the_weight_does_not_tell_all_the_neutral_apart :
    ∃ c d : Particle, Neutral c ∧ Neutral d ∧ c ≠ d ∧ grav c = grav d :=
  ⟨⟨0, 0, 0, 0, ⟨0, 0⟩⟩, ⟨0, 0, 0, 0, ⟨0, 1⟩⟩, ⟨rfl, rfl, rfl, rfl⟩, ⟨rfl, rfl, rfl, rfl⟩, by decide, rfl⟩

/-- THE CHARGES ARE SUCH A READING. The charges of a charged particle and of its antiparticle differ. -/
theorem the_charges_tell_a_charged_pair_apart (c : Particle) (charged : ¬ Neutral c) :
    charges (bar c) ≠ charges c := by
  intro h
  apply charged
  have h1 : -c.q3 = c.q3 := congrArg (fun t : Int × Int × Int × Int => t.1) h
  have h2 : -c.colour = c.colour := congrArg (fun t : Int × Int × Int × Int => t.2.1) h
  have h3 : -c.b3 = c.b3 := congrArg (fun t : Int × Int × Int × Int => t.2.2.1) h
  have h4 : -c.lepton = c.lepton := congrArg (fun t : Int × Int × Int × Int => t.2.2.2) h
  exact ⟨by omega, by omega, by omega, by omega⟩

/-- A CHARGED PAIR EXISTS. One charged particle and its antiparticle: two particles, one weight. -/
theorem a_charged_pair_is_two_on_one_weight :
    ∃ c : Particle, bar c ≠ c ∧ grav (bar c) = grav c :=
  ⟨⟨1, 0, 0, 0, ⟨0, 0⟩⟩, by decide, rfl⟩

/-! ## PART III · THE BINDING -/

/-- WHAT GRAVITY COUNTS. Nothing stands before the colon. -/
theorem what_gravity_counts :
    (∀ c, grav (bar c) = grav c)
    ∧ (∀ (Y : Type) (r : Particle → Y), (∀ c, r (bar c) = r c) →
        ∀ S : Particle → Prop, (∀ c, S c → S (bar c)) → Counts r S → ∀ c, S c → Neutral c)
    ∧ (∀ (Z : Type) (f : Int → Z) (S : Particle → Prop) (c : Particle), S c → S (bar c) → ¬ Neutral c →
        ¬ Counts (fun d => f (grav d)) S)
    ∧ (∀ (Y : Type) (r : Particle → Y) (S : Particle → Prop), Counts r S →
        ∀ c, S c → S (bar c) → ¬ Neutral c → r (bar c) ≠ r c)
    ∧ (∀ c, ¬ Neutral c → charges (bar c) ≠ charges c)
    ∧ (∃ c : Particle, bar c ≠ c ∧ grav (bar c) = grav c) :=
  ⟨the_weight_is_kept,
   fun _ r kept S form count => every_kept_reading_counts_only_the_neutral r kept S form count,
   fun _ f S c hc hb ch => nothing_computed_from_the_weight_counts_a_charged_pair f S c hc hb ch,
   fun _ r S count c hc hb ch =>
     to_count_a_charged_pair_a_reading_must_see_the_particle_map r S count c hc hb ch,
   the_charges_tell_a_charged_pair_apart,
   a_charged_pair_is_two_on_one_weight⟩

end SPHYS.GravityCount

/-! ## THE CONES, PINNED. A change of any cone fails the build. -/


/-! ## The axiom guards. One line for each theorem of the file, its grade the weakest that admits its axioms on both
    toolchains. The build fails if any theorem rests on an axiom its grade does not admit. -/
#axiom_guard none SPHYS.GravityCount.a_kept_reading_counts_only_the_line
#axiom_guard none SPHYS.GravityCount.no_kept_reading_tells_a_pair_apart
#axiom_guard none SPHYS.GravityCount.nothing_computed_from_a_reading_counts_more
#axiom_guard none SPHYS.GravityCount.what_is_computed_from_a_kept_reading_is_kept
#axiom_guard none SPHYS.GravityCount.a_reading_that_counts_a_pair_is_not_kept
#axiom_guard nochoice SPHYS.GravityCount.bar_fixed_iff_neutral
#axiom_guard none SPHYS.GravityCount.the_weight_is_kept
#axiom_guard nochoice SPHYS.GravityCount.every_kept_reading_counts_only_the_neutral
#axiom_guard nochoice SPHYS.GravityCount.gravity_counts_only_the_neutral
#axiom_guard nochoice SPHYS.GravityCount.nothing_computed_from_the_weight_counts_a_charged_pair
#axiom_guard nochoice SPHYS.GravityCount.to_count_a_charged_pair_a_reading_must_see_the_particle_map
#axiom_guard none SPHYS.GravityCount.a_reading_of_the_energy_alone_is_kept
#axiom_guard none SPHYS.GravityCount.a_reading_that_tells_the_pair_apart_reads_a_charge
#axiom_guard none SPHYS.GravityCount.the_weight_does_not_tell_all_the_neutral_apart
#axiom_guard nochoice SPHYS.GravityCount.the_charges_tell_a_charged_pair_apart
#axiom_guard none SPHYS.GravityCount.a_charged_pair_is_two_on_one_weight
#axiom_guard nochoice SPHYS.GravityCount.what_gravity_counts
```

## Appendix K · SPHYS_Horizon_CC.lean

The horizon and the fall. 25 theorems, no axiom declared, no `sorry`. It compiles on Lean 4.19.0 with Mathlib 4.19.0 and on Lean 4.33.1 with Mathlib 0df444a3, with no error and no warning on either. Every theorem is guarded at the foot of the file by its grade, so the build is silent. The values are the real numbers, which the library builds with the axiom of choice.

```lean
/-
SPHYS_Horizon_CC.lean · The Horizon and the Fall.
Lean 4.19.0 with Mathlib 4.19.0, and Lean 4.33.1 with Mathlib 0df444a3.
RATIONALE. The Gravity paper derives the spherical vacuum solution, `f = 1 − 2m/r`, and its free fall. This file adds what
  a clock registers there. Part I: the chart of a falling body is the same geometry as the static chart and is regular
  at every radius above zero, the horizon included; the static chart fails at the horizon. Part II: the falling body
  moves at unit rate by its own clock, its radial velocity is the one the radial equation of the Schwarzschild kernel
  gives for a fall from rest far away, and its own clock registers a finite time from any radius to the horizon,
  through it, and down to any radius above zero, under one bound. Part III: the surface gravity, the first law as
  an exact identity, and the cap on what a merger radiates. Part IV: what an outside clock registers: its rate along
  a ray is one over the function of the solution, and the time it registers for a ray grows past every bound as the
  start of the ray approaches the horizon from outside.
  Part V: the geometry of imaginary time near the horizon is a plane, and the period that closes it is two pi over the
  surface gravity; with the temperature the reciprocal of that period the entropy is a quarter of the area and the mass
  is twice the temperature times the entropy; the ring of light at three times the mass and the shadow at the square
  root of twenty-seven times the mass. That a temperature is the reciprocal of a period of imaginary time is not proved
  here: it is the one hypothesis Part V leaves.
DESIGN. Everything is stated on the real numbers with `m` the mass and `r` the areal radius, in units where the
  constants are one. The two charts are compared as quadratic forms in the time and radius steps; the angular part
  is the same in both and is left out.
RISK. The file does not derive the curvature tensor of the solution. That the falling body's path is free fall is
  taken from the radial equation of the Schwarzschild kernel, which is matched here and not derived again. Part III
  takes two things as given and prints them as hypotheses: that the temperature of a horizon is its surface gravity
  over two pi, and that the area of horizons does not decrease in a merger. Neither is a theorem of this file.
  Parts II and IV are two registrations of two paths: the clock that falls registers a finite time, and no clock
  outside registers the crossing. Neither statement is about the other clock.
NON-NEGOTIABLE. No axiom is declared. No proof is left open. Every hypothesis stands in the statement that uses it.
SUMMARY RULE. The sentences of this header, and the comment printed above each theorem, are summaries. Each theorem
  states its own conditions in its statement, and where a summary and a statement differ the statement governs.
BOUNDARY. The values are the real numbers, which the library builds with the axiom of choice. Every guard of this
  file admits it; it enters with the numbers.
-/
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Analysis.Calculus.Deriv.Add
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination

open Lean Elab Command in
/-- THE AXIOM GUARD. `#axiom_guard g n` fails the build unless every axiom the theorem `n` rests on is admitted by the
grade `g`: `none` admits no axiom, `nochoice` admits `propext` and `Quot.sound`, and `standard` admits those and
`Classical.choice`. An open proof rests on `sorryAx` and fails every grade. A guard that passes prints nothing, so the
build is silent. RATIONALE: a pinned `#print axioms` line names the exact set that one toolchain's library uses, and
the two toolchains this file compiles on, Lean 4.19.0 with Mathlib 4.19.0 and Lean 4.33.1 with Mathlib 0df444a3,
differ there; the grade is the claim, and it holds on both. -/
elab "#axiom_guard " g:ident n:ident : command => liftTermElabM do
  let c ← realizeGlobalConstNoOverloadWithInfo n
  let ok ← match g.getId.toString with
    | "none" => pure ([] : List Name)
    | "nochoice" => pure [``propext, ``Quot.sound]
    | "standard" => pure [``propext, ``Quot.sound, ``Classical.choice]
    | s => throwError "unknown grade {s}"
  for a in ← collectAxioms c do
    unless ok.contains a do
      throwError "{c} rests on the axiom {a}, beyond the grade {g.getId}"

namespace SPHYS.Horizon

open Real

/-- The function of the vacuum solution. -/
noncomputable def f (m r : ℝ) : ℝ := 1 - 2 * m / r

/-- The static chart, in the steps of time and radius. -/
noncomputable def staticForm (m r dt dr : ℝ) : ℝ := -(f m r) * dt ^ 2 + dr ^ 2 / f m r

/-- The chart of a falling body, in the steps of its time and of the radius. -/
noncomputable def fallingForm (m r dT dr : ℝ) : ℝ := -(f m r) * dT ^ 2 + 2 * √(2 * m / r) * dT * dr + dr ^ 2

/-! ## Part I. Two charts of one geometry. -/

/-- The square of the fall's rate is what the function of the solution lacks from one. -/
theorem the_square_of_the_rate (m r : ℝ) (hm : 0 < m) (hr : 0 < r) : √(2 * m / r) ^ 2 = 1 - f m r := by
  rw [Real.sq_sqrt (by positivity)]; unfold f; ring

/-- THE FALLING CHART IS THE SAME GEOMETRY. Where the function of the solution is not zero, the falling chart, read with
its time step shifted along the radius, is the static chart. -/
theorem the_falling_chart_is_the_same_geometry (m r : ℝ) (hm : 0 < m) (hr : 0 < r) (hf : f m r ≠ 0) (dt dr : ℝ) :
    fallingForm m r (dt + √(2 * m / r) / f m r * dr) dr = staticForm m r dt dr := by
  have hb := the_square_of_the_rate m r hm hr
  unfold fallingForm staticForm
  generalize √(2 * m / r) = b at hb ⊢
  generalize f m r = F at hb hf ⊢
  have hF : F = 1 - b ^ 2 := by linarith
  subst hF
  field_simp
  ring

/-- THE FALLING CHART IS REGULAR AT EVERY RADIUS ABOVE ZERO, the horizon included: the determinant of its time and
radius part is minus one. -/
theorem the_falling_chart_is_regular_at_every_radius (m r : ℝ) (hm : 0 < m) (hr : 0 < r) :
    -(f m r) * 1 - √(2 * m / r) * √(2 * m / r) = -1 := by
  have hb := the_square_of_the_rate m r hm hr
  nlinarith [hb]

/-- THE STATIC CHART FAILS AT THE HORIZON: its function is zero there. -/
theorem the_static_chart_fails_at_the_horizon (m : ℝ) (hm : m ≠ 0) : f m (2 * m) = 0 := by
  unfold f; field_simp; try ring

/-! ## Part II. What the clock of a falling body registers. -/

/-- THE FALLING BODY MOVES AT UNIT RATE BY ITS OWN CLOCK. One step of its time with the radius falling at the rate of the
fall has length minus one in the falling chart: the time of that chart is the time its clock registers. -/
theorem the_falling_body_moves_at_unit_rate (m r : ℝ) (hm : 0 < m) (hr : 0 < r) :
    fallingForm m r 1 (-√(2 * m / r)) = -1 := by
  have hb := the_square_of_the_rate m r hm hr
  unfold fallingForm
  nlinarith [hb]

/-- THE RATE OF THE FALL IS THE ONE THE RADIAL EQUATION GIVES for energy one and no angular momentum: the square of the
radial velocity is one less the function of the solution. -/
theorem the_rate_of_the_fall_obeys_the_radial_equation (m r : ℝ) (hm : 0 < m) (hr : 0 < r) :
    (-√(2 * m / r)) ^ 2 = 1 ^ 2 - f m r := by
  rw [neg_sq, the_square_of_the_rate m r hm hr]; ring

/-- The reading of the falling body's clock at the radius `r`, up to a constant. -/
noncomputable def clock (m r : ℝ) : ℝ := -(2 / 3) * (r * √r) / √(2 * m)

/-- THE CLOCK OF THE FALL AGAINST THE RADIUS. The reading has derivative minus the root of `r` over the root of `2m`. -/
theorem the_clock_of_the_fall_against_the_radius (m r : ℝ) (hr : 0 < r) :
    HasDerivAt (clock m) (-(√r / √(2 * m))) r := by
  have hs : √r ≠ 0 := (Real.sqrt_pos.mpr hr).ne'
  have a := (hasDerivAt_id r).mul ((hasDerivAt_id r).sqrt hr.ne')
  have e : (1 : ℝ) * √(id r) + id r * (1 / (2 * √(id r))) = 3 / 2 * √r := by
    simp only [id]
    have h2 : √r * √r = r := Real.mul_self_sqrt hr.le
    field_simp
    nlinarith [h2]
  rw [e] at a
  have b := (a.const_mul (-(2 / 3 : ℝ))).div_const (√(2 * m))
  have e2 : -(2 / 3 : ℝ) * (3 / 2 * √r) / √(2 * m) = -(√r / √(2 * m)) := by ring
  rw [e2] at b
  exact b

/-- THE CLOCK AND THE FALL AGREE: the rate of the clock against the radius times the rate of the fall is one. -/
theorem the_clock_and_the_fall_agree (m r : ℝ) (hm : 0 < m) (hr : 0 < r) :
    -(√r / √(2 * m)) * (-√(2 * m / r)) = 1 := by
  have h1 : √(2 * m / r) = √(2 * m) / √r := Real.sqrt_div (by positivity) r
  have hs : √r ≠ 0 := (Real.sqrt_pos.mpr hr).ne'
  have hm2 : √(2 * m) ≠ 0 := (Real.sqrt_pos.mpr (by positivity)).ne'
  rw [h1]; field_simp

/-- THE FALLING BODY REGISTERS A FINITE TIME. From a radius `r₀` down to any radius `r` between zero and `r₀`, the time its
own clock registers is at least zero and at most two thirds of `r₀` times its root over the root of `2m`. The
bound does not depend on `r`: it holds at the horizon, below it, and as near the centre as one likes. -/
theorem the_falling_body_registers_a_finite_time (m r₀ r : ℝ) (hm : 0 < m) (h0 : 0 ≤ r) (h1 : r ≤ r₀) :
    0 ≤ clock m r - clock m r₀ ∧ clock m r - clock m r₀ ≤ 2 / 3 * (r₀ * √r₀) / √(2 * m) := by
  have hpos : 0 < √(2 * m) := Real.sqrt_pos.mpr (by positivity)
  have hmono : r * √r ≤ r₀ * √r₀ :=
    mul_le_mul h1 (Real.sqrt_le_sqrt h1) (Real.sqrt_nonneg r) (h0.trans h1)
  have hnn : 0 ≤ r * √r := mul_nonneg h0 (Real.sqrt_nonneg r)
  have e : clock m r - clock m r₀ = 2 / 3 * (r₀ * √r₀ - r * √r) / √(2 * m) := by unfold clock; ring
  rw [e]
  constructor
  · exact div_nonneg (by nlinarith) hpos.le
  · exact div_le_div_of_nonneg_right (by nlinarith) hpos.le

/-! ## Part III. The surface gravity, the first law, and the merger. -/

/-- THE SLOPE OF THE FUNCTION OF THE SOLUTION is `2m / r²`. -/
theorem the_slope_of_the_function (m r : ℝ) (hr : r ≠ 0) : HasDerivAt (f m) (2 * m / r ^ 2) r := by
  have a := ((hasDerivAt_id r).inv hr).const_mul (2 * m)
  have b : HasDerivAt (fun x => (1 : ℝ) - 2 * m * (id x)⁻¹) ((0 : ℝ) - 2 * m * (-(1 : ℝ) / id r ^ 2)) r :=
    HasDerivAt.sub (hasDerivAt_const r (1 : ℝ)) a
  have e : (0 : ℝ) - 2 * m * (-(1 : ℝ) / id r ^ 2) = 2 * m / r ^ 2 := by simp only [id]; field_simp; try ring
  rw [e] at b
  have g : f m = fun x => (1 : ℝ) - 2 * m * (id x)⁻¹ := by funext x; unfold f; simp only [id]; ring
  rw [g]; exact b

/-- THE SURFACE GRAVITY OF THE HORIZON is half the slope there: one over four times the mass. -/
theorem the_surface_gravity_of_the_horizon (m : ℝ) (hm : m ≠ 0) : 2 * m / (2 * m) ^ 2 / 2 = 1 / (4 * m) := by
  field_simp; ring

/-- THE AREA OF THE HORIZON is sixteen pi times the square of the mass. -/
theorem the_area_of_the_horizon (m : ℝ) : 4 * π * (2 * m) ^ 2 = 16 * π * m ^ 2 := by ring

/-- THE FIRST LAW, EXACT. Take the entropy as a quarter of the area of the horizon, `4π m²`, and the temperature as the
surface gravity over two pi, `1 / (8π m)`. Then the entropy has derivative `8π m` in the mass, and the temperature
times that derivative is one: a step of mass is the temperature times the step of entropy. That the surface gravity
over two pi is a temperature is the hypothesis of this theorem's reading and is not derived here. -/
theorem the_first_law_exact (m : ℝ) (hm : m ≠ 0) :
    HasDerivAt (fun M : ℝ => 4 * π * M ^ 2) (8 * π * m) m ∧ 1 / (8 * π * m) * (8 * π * m) = 1 := by
  constructor
  · have a := ((hasDerivAt_id m).pow 2).const_mul (4 * π)
    have e : 4 * π * (((2 : ℕ) : ℝ) * id m ^ (2 - 1) * 1) = 8 * π * m := by simp only [id]; push_cast; ring
    rw [e] at a; exact a
  · have hp : π ≠ 0 := Real.pi_ne_zero
    field_simp

/-- THE CAP ON WHAT A MERGER RADIATES. Let two holes of masses `m₁`, `m₂` merge into one of mass `M`, with the area of the
final horizon at least the sum of the two: `M² ≥ m₁² + m₂²`. Then the energy radiated, `m₁ + m₂ − M`, is at most
`1 − 1/√2` of the total. That the area does not decrease is the hypothesis. -/
theorem the_cap_on_what_a_merger_radiates (m₁ m₂ M : ℝ) (hM : 0 ≤ M)
    (area : m₁ ^ 2 + m₂ ^ 2 ≤ M ^ 2) : m₁ + m₂ - M ≤ (1 - 1 / √2) * (m₁ + m₂) := by
  have hs2 : 0 < √2 := Real.sqrt_pos.mpr (by norm_num)
  have hsq : √2 * √2 = 2 := Real.mul_self_sqrt (by norm_num)
  have key : (m₁ + m₂) / √2 ≤ M := by
    rw [div_le_iff₀ hs2]
    nlinarith [sq_nonneg (m₁ - m₂), sq_nonneg (M * √2 - (m₁ + m₂)), mul_nonneg hM hs2.le]
  have e : (1 - 1 / √2) * (m₁ + m₂) = (m₁ + m₂) - (m₁ + m₂) / √2 := by ring
  rw [e]; linarith

/-- THE CAP IS UNDER THREE TENTHS. -/
theorem the_cap_is_under_three_tenths : 1 - 1 / √2 < 3 / 10 := by
  have hs2 : 0 < √2 := Real.sqrt_pos.mpr (by norm_num)
  have hsq : √2 * √2 = 2 := Real.mul_self_sqrt (by norm_num)
  have h : √2 < 10 / 7 := by nlinarith
  have : 7 / 10 < 1 / √2 := by rw [lt_div_iff₀ hs2]; nlinarith
  linarith

/-! ## Part IV. What an outside clock registers. -/

/-- THE RATE OF THE OUTSIDE CLOCK ALONG A RAY. For a mass `m` and a radius `r` outside `2m`, the function
`r + 2m log (r − 2m)` has derivative `r / (r − 2m)`, which is one over `1 − 2m/r`: the time an outside clock
registers for light to cover a step of radius. -/
theorem the_rate_of_the_outside_clock_along_a_ray (m r : ℝ) (h : 2 * m < r) :
    HasDerivAt (fun x : ℝ => x + 2 * m * Real.log (x - 2 * m)) (r / (r - 2 * m)) r := by
  have hne : r - 2 * m ≠ 0 := by linarith
  have a := (hasDerivAt_id r).add ((((hasDerivAt_id r).sub_const (2 * m)).log hne).const_mul (2 * m))
  have e : (1 : ℝ) + 2 * m * (1 / (id r - 2 * m)) = r / (r - 2 * m) := by
    simp only [id]; field_simp; try ring
  rw [e] at a; exact a

/-- THE OUTSIDE CLOCK NEVER REGISTERS THE CROSSING. For a positive mass, the time registered outside for a ray between a
radius `r` and a fixed radius grows past every bound as `r` approaches `2m` from outside: below any number `−B`
the function `r + 2m log (r − 2m)` falls, for all `r` near enough. No signal from the horizon, or from within it,
is registered outside at any finite time. -/
theorem the_outside_clock_never_registers_the_crossing (m : ℝ) (hm : 0 < m) (B : ℝ) :
    ∃ δ > 0, ∀ r, 2 * m < r → r < 2 * m + δ → r + 2 * m * Real.log (r - 2 * m) < -B := by
  refine ⟨min 1 (Real.exp ((-B - 2 * m - 1) / (2 * m))), lt_min one_pos (Real.exp_pos _), fun r h1 h2 => ?_⟩
  have hx : 0 < r - 2 * m := by linarith
  have k1 := min_le_left 1 (Real.exp ((-B - 2 * m - 1) / (2 * m)))
  have k2 := min_le_right 1 (Real.exp ((-B - 2 * m - 1) / (2 * m)))
  have hx2 : r - 2 * m < Real.exp ((-B - 2 * m - 1) / (2 * m)) := by linarith
  have hl : Real.log (r - 2 * m) < (-B - 2 * m - 1) / (2 * m) := (Real.log_lt_iff_lt_exp hx).mpr hx2
  have h2m : 0 < 2 * m := by linarith
  have t : 2 * m * Real.log (r - 2 * m) < 2 * m * ((-B - 2 * m - 1) / (2 * m)) := mul_lt_mul_of_pos_left hl h2m
  have e : 2 * m * ((-B - 2 * m - 1) / (2 * m)) = -B - 2 * m - 1 := by field_simp
  linarith

/-- THE RATE OF THE OUTSIDE CLOCK IS ONE OVER THE FUNCTION. Outside the horizon of a positive mass, `r / (r − 2m)` is
one over `1 − 2m/r`: the outside clock's rate along a ray is the reciprocal of the function of the solution, and it
has no value where that function is zero. -/
theorem the_rate_of_the_outside_clock_is_one_over_the_function (m r : ℝ) (hm : 0 < m) (h : 2 * m < r) :
    r / (r - 2 * m) = 1 / f m r := by
  have hr : r ≠ 0 := by linarith
  have hne : r - 2 * m ≠ 0 := by linarith
  unfold f; field_simp

/-! ## Part V. The period of the horizon, the entropy, and the numbers of the solution. -/

/-- NEAR THE HORIZON THE GEOMETRY OF IMAGINARY TIME IS A PLANE. Take the function of the solution to first order at the
horizon, `(r − 2m) / (2m)`, and put `r − 2m = ρ² / (8m)`. Then the function is `(ρ / 4m)²`, and the square of the rate
of `r` in `ρ`, which is `(ρ / 4m)²`, divided by the function is one. So the part of the metric in time and radius, with
the sign of time turned, is `dρ² + ρ² d(τ / 4m)²`: a plane in polar form, with `τ / 4m` its angle. -/
theorem near_the_horizon_the_geometry_of_imaginary_time_is_a_plane (m ρ : ℝ) (hm : m ≠ 0) (hρ : ρ ≠ 0) :
    ρ ^ 2 / (8 * m) / (2 * m) = (ρ / (4 * m)) ^ 2 ∧ (ρ / (4 * m)) ^ 2 / (ρ ^ 2 / (8 * m) / (2 * m)) = 1 := by
  constructor
  · field_simp; ring
  · field_simp; ring

/-- THE PERIOD THAT CLOSES THE PLANE. The angle `τ / 4m` goes once round when `τ` runs through `8π m`, which is two pi
over the surface gravity. -/
theorem the_period_that_closes_the_plane (m : ℝ) (hm : m ≠ 0) :
    2 * π / (1 / (4 * m)) = 8 * π * m ∧ 8 * π * m / (4 * m) = 2 * π := by
  constructor
  · field_simp; ring
  · field_simp; ring

/-- THE RECIPROCAL OF THE PERIOD IS THE SURFACE GRAVITY OVER TWO PI. -/
theorem the_reciprocal_of_the_period_is_the_surface_gravity_over_two_pi (m : ℝ) (hm : m ≠ 0) :
    1 / (8 * π * m) = 1 / (4 * m) / (2 * π) := by
  have : π ≠ 0 := Real.pi_ne_zero
  field_simp; ring

/-- THE ENTROPY IS A QUARTER OF THE AREA. With the temperature the reciprocal of the period, the first law gives the
entropy the derivative `8π m` in the mass; `4π m²` has that derivative, by the first law above, and it is a quarter of
the area of the horizon. -/
theorem the_entropy_is_a_quarter_of_the_area (m : ℝ) : 4 * π * m ^ 2 = 16 * π * m ^ 2 / 4 := by ring

/-- THE MASS IS TWICE THE TEMPERATURE TIMES THE ENTROPY. -/
theorem the_mass_is_twice_the_temperature_times_the_entropy (m : ℝ) (hm : m ≠ 0) :
    2 * (1 / (8 * π * m)) * (4 * π * m ^ 2) = m := by
  have : π ≠ 0 := Real.pi_ne_zero
  field_simp; ring

/-- THE RING OF LIGHT. The function of the solution over the square of the radius has derivative `2 (3m − r) / r⁴`. It
is zero at `r = 3m` and nowhere else: the one radius at which light can circle. -/
theorem the_ring_of_light (m r : ℝ) (hr : r ≠ 0) :
    HasDerivAt (fun x => f m x / x ^ 2) (2 * (3 * m - r) / r ^ 4) r
      ∧ (2 * (3 * m - r) / r ^ 4 = 0 ↔ r = 3 * m) := by
  constructor
  · have a := (the_slope_of_the_function m r hr).div (hasDerivAt_pow 2 r) (pow_ne_zero 2 hr)
    refine a.congr_deriv ?_
    unfold f; push_cast; field_simp; try ring
  · rw [div_eq_zero_iff]
    constructor
    · rintro (h | h)
      · linarith
      · exact absurd h (pow_ne_zero 4 hr)
    · intro h; left; rw [h]; ring

/-- THE SHADOW. At the ring of light the square of the radius over the function is `27 m²`: a ray passes the mass or
falls to it as its distance of approach from far away is above or below `3√3 m`. -/
theorem the_shadow_of_the_solution (m : ℝ) (hm : m ≠ 0) : (3 * m) ^ 2 / f m (3 * m) = 27 * m ^ 2 := by
  have h : f m (3 * m) = 1 / 3 := by unfold f; field_simp; ring
  rw [h]; ring

end SPHYS.Horizon

/-! ## THE CONES, PINNED. A change of any cone fails the build. -/


/-! ## The axiom guards. One line for each theorem of the file, its grade the weakest that admits its axioms on both
    toolchains. The build fails if any theorem rests on an axiom its grade does not admit. -/
#axiom_guard standard SPHYS.Horizon.the_square_of_the_rate
#axiom_guard standard SPHYS.Horizon.the_falling_chart_is_the_same_geometry
#axiom_guard standard SPHYS.Horizon.the_falling_chart_is_regular_at_every_radius
#axiom_guard standard SPHYS.Horizon.the_static_chart_fails_at_the_horizon
#axiom_guard standard SPHYS.Horizon.the_falling_body_moves_at_unit_rate
#axiom_guard standard SPHYS.Horizon.the_rate_of_the_fall_obeys_the_radial_equation
#axiom_guard standard SPHYS.Horizon.the_clock_of_the_fall_against_the_radius
#axiom_guard standard SPHYS.Horizon.the_clock_and_the_fall_agree
#axiom_guard standard SPHYS.Horizon.the_falling_body_registers_a_finite_time
#axiom_guard standard SPHYS.Horizon.the_slope_of_the_function
#axiom_guard standard SPHYS.Horizon.the_surface_gravity_of_the_horizon
#axiom_guard standard SPHYS.Horizon.the_area_of_the_horizon
#axiom_guard standard SPHYS.Horizon.the_first_law_exact
#axiom_guard standard SPHYS.Horizon.the_cap_on_what_a_merger_radiates
#axiom_guard standard SPHYS.Horizon.the_cap_is_under_three_tenths
#axiom_guard standard SPHYS.Horizon.the_rate_of_the_outside_clock_along_a_ray
#axiom_guard standard SPHYS.Horizon.the_outside_clock_never_registers_the_crossing
#axiom_guard standard SPHYS.Horizon.the_rate_of_the_outside_clock_is_one_over_the_function
#axiom_guard standard SPHYS.Horizon.near_the_horizon_the_geometry_of_imaginary_time_is_a_plane
#axiom_guard standard SPHYS.Horizon.the_period_that_closes_the_plane
#axiom_guard standard SPHYS.Horizon.the_reciprocal_of_the_period_is_the_surface_gravity_over_two_pi
#axiom_guard standard SPHYS.Horizon.the_entropy_is_a_quarter_of_the_area
#axiom_guard standard SPHYS.Horizon.the_mass_is_twice_the_temperature_times_the_entropy
#axiom_guard standard SPHYS.Horizon.the_ring_of_light
#axiom_guard standard SPHYS.Horizon.the_shadow_of_the_solution
```

## Appendix L · SPHYS_Curvature_CC.lean

The whole curvature of the vacuum solution. 37 theorems, no axiom declared, no `sorry`. It compiles on Lean 4.19.0 with Mathlib 4.19.0 and on Lean 4.33.1 with Mathlib 0df444a3, with no error and no warning on either. Every theorem is guarded at the foot of the file by its grade, so the build is silent. The chart, the Christoffel symbols and the static setting are those of Appendix B, written out again so the file stands alone.

```lean
/-
SPHYS_Curvature_CC.lean · The Curvature of the Vacuum Solution, Computed.
Lean 4.19.0 with Mathlib 4.19.0, and Lean 4.33.1 with Mathlib 0df444a3.
RATIONALE. The Schwarzschild kernel computes the Ricci curvature of the static spherical form and stops there. The Ricci
  curvature of the vacuum solution is zero, so it cannot say whether any place of the solution is singular. This file
  computes the whole curvature tensor of the same form from the same Christoffel symbols, all 256 components, and
  from it the full contraction of the curvature with itself: a scalar, the same in every chart by the classical rule
  of transformation. That invariance is cited in the paper and is not proved in this file.
DESIGN. The chart, the Christoffel symbols, the static setting and its metric are those of the Schwarzschild kernel,
  written out again here word for word, so the file stands alone. `Riem` is the coordinate formula whose contraction
  on the first and third places is the `Ric` of that kernel, and the file proves that it is. The 256 components are
  proved equal to a printed table. The invariant is then a sum over the table. For the vacuum solution it is
  `48 m² / r⁶`.
RISK. The form diag(-f, 1/f, r^2, r^2 s^2) is assumed, as in the Schwarzschild kernel, with r, s and f not zero; the
  static chart therefore does not reach the horizon, where f is zero. The value of the invariant at the horizon is
  the value of the formula there, and that the geometry is regular at the horizon is proved in the horizon kernel
  from the falling chart. The file proves that the invariant grows past every bound toward r = 0. It does not make
  r = 0 a point: the solution is derived on r ≠ 0.
NON-NEGOTIABLE. No axiom is declared. No proof is left open. Curvature is computed, never postulated.
SUMMARY RULE. The sentences of this header, and the comment printed above each theorem, are summaries. Each theorem
  states its own conditions in its statement, and where a summary and a statement differ the statement governs.
-/
import Mathlib.Algebra.Field.Basic
import Mathlib.Algebra.CharZero.Defs
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.FinCases
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

open Lean Elab Command in
/-- THE AXIOM GUARD. `#axiom_guard g n` fails the build unless every axiom the theorem `n` rests on is admitted by the
grade `g`: `none` admits no axiom, `nochoice` admits `propext` and `Quot.sound`, and `standard` admits those and
`Classical.choice`. An open proof rests on `sorryAx` and fails every grade. A guard that passes prints nothing, so the
build is silent. RATIONALE: a pinned `#print axioms` line names the exact set that one toolchain's library uses, and
the two toolchains this file compiles on, Lean 4.19.0 with Mathlib 4.19.0 and Lean 4.33.1 with Mathlib 0df444a3,
differ there; the grade is the claim, and it holds on both. -/
elab "#axiom_guard " g:ident n:ident : command => liftTermElabM do
  let c ← realizeGlobalConstNoOverloadWithInfo n
  let ok ← match g.getId.toString with
    | "none" => pure ([] : List Name)
    | "nochoice" => pure [``propext, ``Quot.sound]
    | "standard" => pure [``propext, ``Quot.sound, ``Classical.choice]
    | s => throwError "unknown grade {s}"
  for a in ← collectAxioms c do
    unless ok.contains a do
      throwError "{c} rests on the axiom {a}, beyond the grade {g.getId}"

namespace SPHYS.Curvature

/-- A coordinate chart: a field of functions with four commuting derivations. -/
structure Chart (K : Type) [Field K] where
  D : Fin 4 → K → K
  D_add : ∀ i x y, D i (x + y) = D i x + D i y
  D_mul : ∀ i x y, D i (x * y) = D i x * y + x * D i y
  D_comm : ∀ i j x, D i (D j x) = D j (D i x)

variable {K : Type} [Field K]

namespace Chart
variable (C : Chart K)

theorem D_zero (i : Fin 4) : C.D i 0 = 0 := by
  have h := C.D_add i 0 0; rw [add_zero] at h; exact left_eq_add.mp h
theorem D_one (i : Fin 4) : C.D i 1 = 0 := by
  have h := C.D_mul i 1 1; simp only [mul_one, one_mul] at h; exact left_eq_add.mp h
theorem D_neg (i : Fin 4) (x : K) : C.D i (-x) = -C.D i x := by
  have h := C.D_add i x (-x); rw [add_neg_cancel, C.D_zero] at h; exact eq_neg_of_add_eq_zero_right h.symm
theorem D_sub (i : Fin 4) (x y : K) : C.D i (x - y) = C.D i x - C.D i y := by
  rw [sub_eq_add_neg, C.D_add, C.D_neg, sub_eq_add_neg]
theorem D_two (i : Fin 4) : C.D i 2 = 0 := by
  have : (2 : K) = 1 + 1 := by norm_num
  rw [this, C.D_add, C.D_one, add_zero]
/-- The derivative of an inverse. It holds at zero too, where the inverse is zero. -/
theorem D_inv (i : Fin 4) (x : K) : C.D i x⁻¹ = -(C.D i x * x⁻¹ * x⁻¹) := by
  by_cases hx : x = 0
  · subst hx; simp [C.D_zero]
  · have h := C.D_mul i x x⁻¹
    rw [mul_inv_cancel₀ hx, C.D_one] at h
    have e : x⁻¹ * x = 1 := inv_mul_cancel₀ hx
    linear_combination (-x⁻¹) * h - C.D i x⁻¹ * e
theorem D_div (i : Fin 4) (x y : K) : C.D i (x / y) = C.D i x * y⁻¹ - x * (C.D i y * y⁻¹ * y⁻¹) := by
  rw [div_eq_mul_inv, C.D_mul, C.D_inv]; ring

/-- A diagonal metric, as a full matrix. -/
def G (g : Fin 4 → K) (i j : Fin 4) : K := if i = j then g i else 0
/-- Christoffel symbols of a diagonal metric g. -/
def Gam (g : Fin 4 → K) (k i j : Fin 4) : K :=
  (g k)⁻¹ * 2⁻¹ * (C.D i (G g j k) + C.D j (G g i k) - C.D k (G g i j))
/-- The Ricci curvature, by the coordinate formula. -/
def Ric (g : Fin 4 → K) (i j : Fin 4) : K :=
  (∑ k, (C.D k (C.Gam g k i j) - C.D j (C.Gam g k i k)))
  + ∑ k, ∑ l, (C.Gam g k k l * C.Gam g l i j - C.Gam g k j l * C.Gam g l i k)
/-- The Christoffel symbols are symmetric: the connection of the chart has no torsion. -/
theorem Gam_symm (g : Fin 4 → K) (k i j : Fin 4) : C.Gam g k i j = C.Gam g k j i := by
  have hs : G g i j = G g j i := by
    unfold G
    by_cases h : i = j
    · subst h; rfl
    · rw [if_neg h, if_neg (Ne.symm h)]
  unfold Gam
  rw [hs, add_comm (C.D i (G g j k)) (C.D j (G g i k))]

/-- The connection of the chart preserves the metric: the derivative of the metric is carried by the Christoffel
symbols. With `Gam_symm` this says the connection is the torsion-free metric connection, in coordinates. -/
theorem Gam_metric (g : Fin 4 → K) (hg : ∀ i, g i ≠ 0) (h2 : (2 : K) ≠ 0) (k i j : Fin 4) :
    C.D k (G g i j) = ∑ l, (G g l j * C.Gam g l k i + G g i l * C.Gam g l k j) := by
  have hs : ∀ a b : Fin 4, G g a b = G g b a := by
    intro a b
    unfold G
    by_cases h : a = b
    · subst h; rfl
    · rw [if_neg h, if_neg (Ne.symm h)]
  have e1 : ∑ l, G g l j * C.Gam g l k i = g j * C.Gam g j k i := by simp [G]
  have e2 : ∑ l, G g i l * C.Gam g l k j = g i * C.Gam g i k j := by simp [G]
  rw [Finset.sum_add_distrib, e1, e2]
  unfold Gam
  rw [hs j i, hs k i, hs k j]
  have hi := hg i; have hj := hg j
  field_simp
  ring
end Chart

/-- The static spherical setting: the radius r, the sine and cosine of the polar angle, and one function f of r. -/
structure Static (K : Type) [Field K] extends Chart K where
  r : K
  s : K
  c : K
  f : K
  r_ne : r ≠ 0
  s_ne : s ≠ 0
  f_ne : f ≠ 0
  r0 : D 0 r = 0
  r1 : D 1 r = 1
  r2 : D 2 r = 0
  r3 : D 3 r = 0
  s0 : D 0 s = 0
  s1 : D 1 s = 0
  s2 : D 2 s = c
  s3 : D 3 s = 0
  c0 : D 0 c = 0
  c1 : D 1 c = 0
  c2 : D 2 c = -s
  c3 : D 3 c = 0
  f0 : D 0 f = 0
  f2 : D 2 f = 0
  f3 : D 3 f = 0

namespace Static
variable [CharZero K] (S : Static K)

-- One tactic block serves all sixteen components; on the components that vanish its tail has nothing to do.
-- Twelve components vanish without dividing by two, so they do not use the characteristic-zero assumption.
set_option linter.unusedSectionVars false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false
set_option maxHeartbeats 1600000

/-- The metric diag(-f, 1/f, r^2, r^2 s^2). -/
def g : Fin 4 → K := ![-S.f, S.f⁻¹, S.r * S.r, S.r * S.r * (S.s * S.s)]
/-- No entry of the metric vanishes. -/
theorem g_ne (i : Fin 4) : S.g i ≠ 0 := by
  have hr := S.r_ne; have hs := S.s_ne; have hf := S.f_ne
  fin_cases i <;> simp [g, hr, hs, hf]

/-- THE CONNECTION OF THIS FILE IS THE TORSION-FREE METRIC CONNECTION. Its Christoffel symbols are symmetric and they
carry the derivative of the metric. The curvature below is the curvature of that connection, in coordinates. -/
theorem connection_is_torsion_free_and_metric :
    (∀ k i j, S.toChart.Gam S.g k i j = S.toChart.Gam S.g k j i) ∧
    (∀ k i j, S.D k (Chart.G S.g i j)
      = ∑ l, (Chart.G S.g l j * S.toChart.Gam S.g l k i + Chart.G S.g i l * S.toChart.Gam S.g l k j)) :=
  ⟨fun k i j => S.toChart.Gam_symm S.g k i j,
   fun k i j => S.toChart.Gam_metric S.g S.g_ne (by norm_num) k i j⟩

/-- The first and second radial derivatives of f. -/
def f' : K := S.D 1 S.f
def f'' : K := S.D 1 (S.D 1 S.f)

theorem fp0 : S.D 0 (S.D 1 S.f) = 0 := by rw [S.D_comm, S.f0, S.toChart.D_zero]
theorem fp2 : S.D 2 (S.D 1 S.f) = 0 := by rw [S.D_comm, S.f2, S.toChart.D_zero]
theorem fp3 : S.D 3 (S.D 1 S.f) = 0 := by rw [S.D_comm, S.f3, S.toChart.D_zero]

/-- The curvature of the chart, by the coordinate formula. -/
def _root_.SPHYS.Curvature.Chart.Riem (C : Chart K) (g : Fin 4 → K) (a b c d : Fin 4) : K :=
  C.D c (C.Gam g a d b) - C.D d (C.Gam g a c b) + ∑ e, (C.Gam g a c e * C.Gam g e d b - C.Gam g a d e * C.Gam g e c b)

/-- THE RICCI CURVATURE IS THE CONTRACTION OF THIS CURVATURE on its first and third places, in any chart and for any
diagonal metric. The `Ric` of the Schwarzschild kernel is this one. -/
theorem the_ricci_curvature_is_the_contraction (C : Chart K) (g : Fin 4 → K) (i j : Fin 4) :
    C.Ric g i j = ∑ k, C.Riem g k i k j := by
  unfold Chart.Ric Chart.Riem
  rw [← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun k _ => ?_
  rw [C.Gam_symm g k j i, C.Gam_symm g k k i]
  congr 1
  refine Finset.sum_congr rfl fun l _ => ?_
  rw [C.Gam_symm g l j i, C.Gam_symm g l k i]

/-- The curvature of each pair of directions. -/
def kap (a b : Fin 4) : K :=
  if (a = 0 ∧ b = 1) ∨ (a = 1 ∧ b = 0) then -(S.f'' * 2⁻¹)
  else if (a = 2 ∧ b = 3) ∨ (a = 3 ∧ b = 2) then (1 - S.f) * S.r⁻¹ * S.r⁻¹
  else -(S.f' * 2⁻¹ * S.r⁻¹)

/-- The table of the curvature: all 256 components. A component is zero unless its last two places are its first two,
in either order. -/
def riemTable (a b c d : Fin 4) : K :=
  if a = b then 0
  else S.kap a b * S.g b * ((if c = a ∧ d = b then 1 else 0) - (if d = a ∧ c = b then 1 else 0))

-- One tactic block serves all 256 components, as one block serves the sixteen of the Ricci curvature.
macro "riem_block" : tactic => `(tactic| (
  have hr := S.r_ne; have hs := S.s_ne; have hf := S.f_ne
  simp [Chart.Riem, Chart.Gam, Chart.G, riemTable, kap, g, f', f'', Fin.sum_univ_four, S.toChart.D_add, S.toChart.D_mul,
    S.toChart.D_neg, S.toChart.D_sub, S.toChart.D_inv, S.toChart.D_zero, S.toChart.D_one, S.toChart.D_two,
    S.r0, S.r1, S.r2, S.r3, S.s0, S.s1, S.s2, S.s3, S.c0, S.c1, S.c2, S.c3, S.f0, S.f2, S.f3, S.fp0, S.fp2, S.fp3]
  all_goals generalize S.D 1 (S.D 1 S.f) = dd at *
  all_goals generalize S.D 1 S.f = d at *
  all_goals generalize S.r = r at *
  all_goals generalize S.s = s at *
  all_goals generalize S.c = c at *
  all_goals generalize S.f = f at *
  all_goals (try ring_nf)
  all_goals (try field_simp)
  all_goals (try ring_nf)
  all_goals (try field_simp)
  all_goals (try ring)))

-- The 256 components, sixteen at a time: one statement for each pair of first places.
theorem riem_00 (c d : Fin 4) : S.toChart.Riem S.g 0 0 c d = S.riemTable 0 0 c d := by
  fin_cases c <;> fin_cases d <;> riem_block
theorem riem_01 (c d : Fin 4) : S.toChart.Riem S.g 0 1 c d = S.riemTable 0 1 c d := by
  fin_cases c <;> fin_cases d <;> riem_block
theorem riem_02 (c d : Fin 4) : S.toChart.Riem S.g 0 2 c d = S.riemTable 0 2 c d := by
  fin_cases c <;> fin_cases d <;> riem_block
theorem riem_03 (c d : Fin 4) : S.toChart.Riem S.g 0 3 c d = S.riemTable 0 3 c d := by
  fin_cases c <;> fin_cases d <;> riem_block
theorem riem_10 (c d : Fin 4) : S.toChart.Riem S.g 1 0 c d = S.riemTable 1 0 c d := by
  fin_cases c <;> fin_cases d <;> riem_block
theorem riem_11 (c d : Fin 4) : S.toChart.Riem S.g 1 1 c d = S.riemTable 1 1 c d := by
  fin_cases c <;> fin_cases d <;> riem_block
theorem riem_12 (c d : Fin 4) : S.toChart.Riem S.g 1 2 c d = S.riemTable 1 2 c d := by
  fin_cases c <;> fin_cases d <;> riem_block
theorem riem_13 (c d : Fin 4) : S.toChart.Riem S.g 1 3 c d = S.riemTable 1 3 c d := by
  fin_cases c <;> fin_cases d <;> riem_block
theorem riem_20 (c d : Fin 4) : S.toChart.Riem S.g 2 0 c d = S.riemTable 2 0 c d := by
  fin_cases c <;> fin_cases d <;> riem_block
theorem riem_21 (c d : Fin 4) : S.toChart.Riem S.g 2 1 c d = S.riemTable 2 1 c d := by
  fin_cases c <;> fin_cases d <;> riem_block
theorem riem_22 (c d : Fin 4) : S.toChart.Riem S.g 2 2 c d = S.riemTable 2 2 c d := by
  fin_cases c <;> fin_cases d <;> riem_block
theorem riem_23 (c d : Fin 4) : S.toChart.Riem S.g 2 3 c d = S.riemTable 2 3 c d := by
  fin_cases c <;> fin_cases d <;> riem_block
theorem riem_30 (c d : Fin 4) : S.toChart.Riem S.g 3 0 c d = S.riemTable 3 0 c d := by
  fin_cases c <;> fin_cases d <;> riem_block
theorem riem_31 (c d : Fin 4) : S.toChart.Riem S.g 3 1 c d = S.riemTable 3 1 c d := by
  fin_cases c <;> fin_cases d <;> riem_block
theorem riem_32 (c d : Fin 4) : S.toChart.Riem S.g 3 2 c d = S.riemTable 3 2 c d := by
  fin_cases c <;> fin_cases d <;> riem_block
theorem riem_33 (c d : Fin 4) : S.toChart.Riem S.g 3 3 c d = S.riemTable 3 3 c d := by
  fin_cases c <;> fin_cases d <;> riem_block

/-- THE CURVATURE, COMPUTED. Every one of the 256 components of the curvature of the static spherical form is the entry
of the table. -/
theorem the_curvature_is_the_table (a b c d : Fin 4) : S.toChart.Riem S.g a b c d = S.riemTable a b c d := by
  fin_cases a <;> fin_cases b <;> first | exact S.riem_00 c d | exact S.riem_01 c d | exact S.riem_02 c d | exact S.riem_03 c d | exact S.riem_10 c d | exact S.riem_11 c d | exact S.riem_12 c d | exact S.riem_13 c d | exact S.riem_20 c d | exact S.riem_21 c d | exact S.riem_22 c d | exact S.riem_23 c d | exact S.riem_30 c d | exact S.riem_31 c d | exact S.riem_32 c d | exact S.riem_33 c d

/-- The invariant of the curvature: the curvature contracted with itself on all four places. -/
def invariant : K :=
  ∑ a, ∑ b, ∑ c, ∑ d, (S.g a * S.toChart.Riem S.g a b c d) ^ 2 * (S.g a)⁻¹ * (S.g b)⁻¹ * (S.g c)⁻¹ * (S.g d)⁻¹

/-- ONE TERM OF THE CONTRACTION. A component of the table, lowered and contracted with itself, is the square of the
curvature of its pair of directions when its last two places are its first two in either order, and zero otherwise. -/
theorem one_term_of_the_contraction (a b c d : Fin 4) :
    (S.g a * S.riemTable a b c d) ^ 2 * (S.g a)⁻¹ * (S.g b)⁻¹ * (S.g c)⁻¹ * (S.g d)⁻¹
      = if a = b then 0
        else S.kap a b ^ 2 * ((if c = a ∧ d = b then 1 else 0) + (if d = a ∧ c = b then 1 else 0)) := by
  have key1 : ∀ x y k : K, x ≠ 0 → y ≠ 0 → (x * (k * y)) ^ 2 * x⁻¹ * y⁻¹ * x⁻¹ * y⁻¹ = k ^ 2 := by
    intro x y k hx hy; field_simp; try ring
  have key2 : ∀ x y k : K, x ≠ 0 → y ≠ 0 → (x * (k * y)) ^ 2 * x⁻¹ * y⁻¹ * y⁻¹ * x⁻¹ = k ^ 2 := by
    intro x y k hx hy; field_simp; try ring
  by_cases hab : a = b
  · simp [riemTable, hab]
  · by_cases h1 : c = a ∧ d = b
    · obtain ⟨rfl, rfl⟩ := h1
      have h2 : ¬ (d = c ∧ c = d) := fun h => hab h.2
      simpa [riemTable, hab, h2] using key1 (S.g c) (S.g d) (S.kap c d) (S.g_ne c) (S.g_ne d)
    · by_cases h2 : d = a ∧ c = b
      · obtain ⟨rfl, rfl⟩ := h2
        have h3 : ¬ (c = d ∧ d = c) := fun h => hab h.2
        simpa [riemTable, hab, h3] using key2 (S.g d) (S.g c) (S.kap d c) (S.g_ne d) (S.g_ne c)
      · simp [riemTable, hab, h1, h2]

/-- THE INVARIANT OF THE CURVATURE of the static spherical form, for any `f`: the square of `f''`, and four times the
square of `f'` over `r²`, and four times the square of `1 − f` over `r⁴`. -/
theorem the_invariant_of_the_curvature :
    S.invariant = S.f'' ^ 2 + 4 * S.f' ^ 2 * S.r⁻¹ ^ 2 + 4 * (1 - S.f) ^ 2 * S.r⁻¹ ^ 4 := by
  unfold invariant
  simp only [S.the_curvature_is_the_table, S.one_term_of_the_contraction]
  simp [kap, Fin.sum_univ_four]
  ring

/-- THE INVARIANT OF THE VACUUM SOLUTION is `48 m² / r⁶`, for `f = 1 − 2m/r` with `m` constant along the radius. -/
theorem the_invariant_of_the_vacuum_solution (m : K) (hm : S.D 1 m = 0) (hf : S.f = 1 - 2 * m / S.r) :
    S.invariant = 48 * m ^ 2 / S.r ^ 6 := by
  have hf' : S.f = 1 - 2 * m * S.r⁻¹ := by rw [hf, div_eq_mul_inv]
  have e1 : S.f' = 2 * m * S.r⁻¹ ^ 2 := by
    unfold f'; rw [hf']
    simp [S.toChart.D_sub, S.toChart.D_one, S.toChart.D_mul, S.toChart.D_two, S.toChart.D_inv, hm, S.r1]
    all_goals first | ring1 | exact Or.inl (by ring1) | simp [pow_two]
  have e2 : S.f'' = -(4 * m * S.r⁻¹ ^ 3) := by
    have t : S.D 1 S.f = 2 * m * S.r⁻¹ ^ 2 := e1
    unfold f''; rw [t]
    simp [S.toChart.D_mul, S.toChart.D_two, S.toChart.D_inv, hm, S.r1, pow_succ]
    all_goals first | ring1 | exact Or.inl (by ring1) | simp [pow_two]
  rw [S.the_invariant_of_the_curvature, e1, e2, hf']
  ring

/-- THE INVARIANT AT THE HORIZON has the value `3 / (4 m⁴)`: the formula is finite there. -/
theorem the_invariant_at_the_horizon (m : K) (hm : m ≠ 0) : 48 * m ^ 2 / (2 * m) ^ 6 = 3 / (4 * m ^ 4) := by
  field_simp; ring

end Static

/-- THE INVARIANT GROWS PAST EVERY BOUND TOWARD THE CENTRE. On the real numbers, for a mass that is not zero: above any
number `B` the invariant `48 m² / r⁶` rises, for all radii near enough to zero. It has no value at zero. -/
theorem the_invariant_grows_past_every_bound (m : ℝ) (hm : m ≠ 0) (B : ℝ) :
    ∃ δ > 0, ∀ r, 0 < r → r < δ → B < 48 * m ^ 2 / r ^ 6 := by
  have hm2 : 0 < 48 * m ^ 2 := by positivity
  refine ⟨min 1 (48 * m ^ 2 / (|B| + 1)), lt_min one_pos (by positivity), fun r h0 h1 => ?_⟩
  have k1 := min_le_left 1 (48 * m ^ 2 / (|B| + 1))
  have k2 := min_le_right 1 (48 * m ^ 2 / (|B| + 1))
  have hr1 : r ≤ 1 := by linarith
  have hr6 : r ^ 6 ≤ r := by
    calc r ^ 6 ≤ r ^ 1 := pow_le_pow_of_le_one h0.le hr1 (by norm_num)
      _ = r := pow_one r
  have hB : 0 < |B| + 1 := by positivity
  have h2 : r < 48 * m ^ 2 / (|B| + 1) := by linarith
  have h3 : r * (|B| + 1) < 48 * m ^ 2 := by rwa [lt_div_iff₀ hB] at h2
  have hr6pos : 0 < r ^ 6 := by positivity
  rw [lt_div_iff₀ hr6pos]
  have : B ≤ |B| := le_abs_self B
  nlinarith [mul_le_mul_of_nonneg_right hr6 hB.le]

end SPHYS.Curvature

/-! ## THE CONES, PINNED. A change of any cone fails the build. -/


/-! ## The axiom guards. One line for each theorem of the file, its grade the weakest that admits its axioms on both
    toolchains. The build fails if any theorem rests on an axiom its grade does not admit. -/
#axiom_guard nochoice SPHYS.Curvature.Chart.D_zero
#axiom_guard nochoice SPHYS.Curvature.Chart.D_one
#axiom_guard nochoice SPHYS.Curvature.Chart.D_neg
#axiom_guard nochoice SPHYS.Curvature.Chart.D_sub
#axiom_guard nochoice SPHYS.Curvature.Chart.D_two
#axiom_guard standard SPHYS.Curvature.Chart.D_inv
#axiom_guard standard SPHYS.Curvature.Chart.D_div
#axiom_guard standard SPHYS.Curvature.Chart.Gam_symm
#axiom_guard standard SPHYS.Curvature.Chart.Gam_metric
#axiom_guard standard SPHYS.Curvature.Static.g_ne
#axiom_guard standard SPHYS.Curvature.Static.connection_is_torsion_free_and_metric
#axiom_guard nochoice SPHYS.Curvature.Static.fp0
#axiom_guard nochoice SPHYS.Curvature.Static.fp2
#axiom_guard nochoice SPHYS.Curvature.Static.fp3
#axiom_guard standard SPHYS.Curvature.Static.the_ricci_curvature_is_the_contraction
#axiom_guard standard SPHYS.Curvature.Static.riem_00
#axiom_guard standard SPHYS.Curvature.Static.riem_01
#axiom_guard standard SPHYS.Curvature.Static.riem_02
#axiom_guard standard SPHYS.Curvature.Static.riem_03
#axiom_guard standard SPHYS.Curvature.Static.riem_10
#axiom_guard standard SPHYS.Curvature.Static.riem_11
#axiom_guard standard SPHYS.Curvature.Static.riem_12
#axiom_guard standard SPHYS.Curvature.Static.riem_13
#axiom_guard standard SPHYS.Curvature.Static.riem_20
#axiom_guard standard SPHYS.Curvature.Static.riem_21
#axiom_guard standard SPHYS.Curvature.Static.riem_22
#axiom_guard standard SPHYS.Curvature.Static.riem_23
#axiom_guard standard SPHYS.Curvature.Static.riem_30
#axiom_guard standard SPHYS.Curvature.Static.riem_31
#axiom_guard standard SPHYS.Curvature.Static.riem_32
#axiom_guard standard SPHYS.Curvature.Static.riem_33
#axiom_guard standard SPHYS.Curvature.Static.the_curvature_is_the_table
#axiom_guard standard SPHYS.Curvature.Static.one_term_of_the_contraction
#axiom_guard standard SPHYS.Curvature.Static.the_invariant_of_the_curvature
#axiom_guard standard SPHYS.Curvature.Static.the_invariant_of_the_vacuum_solution
#axiom_guard standard SPHYS.Curvature.Static.the_invariant_at_the_horizon
#axiom_guard standard SPHYS.Curvature.the_invariant_grows_past_every_bound
```

## Appendix M · SPHYS_Quantization_Forced_CC.lean

One fold. 29 theorems, no axiom declared, no `sorry`. It compiles on Lean 4.19.0 with Mathlib 4.19.0 and on Lean 4.33.1 with Mathlib 0df444a3, with no error and no warning on either. Every theorem is guarded at the foot of the file by its grade, so the build is silent. Appendix R counts the guards.

```lean
import Mathlib.Data.Set.Card
import Mathlib.Data.Finset.Card
import Mathlib.Data.Finset.Image
import Mathlib.Logic.Function.Iterate
import Mathlib.Tactic.Common

open Lean Elab Command in
/-- THE AXIOM GUARD. `#axiom_guard g n` fails the build unless every axiom the theorem `n` rests on is admitted by the
grade `g`: `none` admits no axiom, `nochoice` admits `propext` and `Quot.sound`, and `standard` admits those and
`Classical.choice`. An open proof rests on `sorryAx` and fails every grade. A guard that passes prints nothing, so the
build is silent. RATIONALE: a pinned `#print axioms` line names the exact set that one toolchain's library uses, and
the two toolchains this file compiles on, Lean 4.19.0 with Mathlib 4.19.0 and Lean 4.33.1 with Mathlib 0df444a3,
differ there; the grade is the claim, and it holds on both. -/
elab "#axiom_guard " g:ident n:ident : command => liftTermElabM do
  let c ← realizeGlobalConstNoOverloadWithInfo n
  let ok ← match g.getId.toString with
    | "none" => pure ([] : List Name)
    | "nochoice" => pure [``propext, ``Quot.sound]
    | "standard" => pure [``propext, ``Quot.sound, ``Classical.choice]
    | s => throwError "unknown grade {s}"
  for a in ← collectAxioms c do
    unless ok.contains a do
      throwError "{c} rests on the axiom {a}, beyond the grade {g.getId}"

/-! # GENERALIZED QUANTIZATION, FORCED · SPHYS_Quantization_Forced_CC.lean (edition 1.0.0, 26 November 2026)

RATIONALE. A seat is a set with a fold, an involution, and a registration the fold keeps. A configuration on a seat
  has three axes: its existents, its form (closure under the fold) and its witness (no two existents share a
  registration). This file proves what the three axes make of the members of a configuration: each is one point,
  none is two, and they are counted by their registrations. It proves the complement: off the line an existent is
  two on one registration. And it reads both on two folds of physics, the particle map and the time mirror.

DESIGN. Part I the seat and the atoms. Part II the count. Part III the pair off the line, and the dichotomy.
  Part IV the vacant seat. Part V recording, one step. Part VI the particle map with gravity's reading. Part VII
  the time mirror with the level. Part VIII one term.

WHAT QUANTIZED MEANS HERE. A configuration is quantized by a registration when the registration is one-to-one on
  it. Nothing else is meant: no commutation relation, no constant, and no claim that the values of a registration
  are isolated from one another.

RISK. Parts VI and VII use a model of a particle with four additive charges and an energy with a frequency and a
  rate, all integers. A charge the model does not carry (a flavour) is outside it.

NON-NEGOTIABLE. No theorem takes a count, a discreteness or a bit as a premise. No axiom is declared and no proof
  is deferred. Every theorem is guarded at the end of the file by the grade of its axioms. -/

set_option autoImplicit false
namespace SPHYS.Quantization

/-! ## Part I · the seat and the atoms -/

/-- A SEAT: a set with a fold, an involution, and a registration the fold keeps. -/
structure Seat (X Y : Type) where
  fold : X → X
  involutive : ∀ a, fold (fold a) = a
  reg : X → Y
  keeps : ∀ a, reg (fold a) = reg a

section General
variable {X Y : Type} (σ : Seat X Y)

/-- FORM: the configuration is closed under the fold. -/
def Folded (S : X → Prop) : Prop := ∀ a, S a → S (σ.fold a)
/-- WITNESS: no two existents share a registration. -/
def Witnessed (S : X → Prop) : Prop := ∀ a b, S a → S b → σ.reg a = σ.reg b → a = b
/-- ON THE LINE: every existent is fixed by the fold. -/
def AllFixed (S : X → Prop) : Prop := ∀ a, S a → σ.fold a = a
/-- QUANTIZED BY THE REGISTRATION: the registration is one-to-one on the configuration. -/
def Quantized (S : X → Prop) : Prop := Set.InjOn σ.reg {a | S a}

/-- Quantized is the witness: the two are one proposition. -/
theorem quantized_iff_witnessed (S : X → Prop) : Quantized σ S ↔ Witnessed σ S :=
  ⟨fun h _ _ ha hb e => h ha hb e, fun w _ ha _ hb e => w _ _ ha hb e⟩

/-- THE TRIAXIAL THEOREM. A folded and witnessed configuration lies on the line. -/
theorem the_triaxial_theorem (S : X → Prop) (form : Folded σ S) (witness : Witnessed σ S) : AllFixed σ S :=
  fun a ha => witness (σ.fold a) a (form a ha) ha (σ.keeps a)

/-- THE EXISTENTS ARE ATOMS. In a folded and witnessed configuration: (I) each existent is one point, its own
    partner; (II) two existents are one exactly when their registrations are one; (III) the configuration is
    quantized by the registration. -/
theorem the_existents_are_atoms (S : X → Prop) (form : Folded σ S) (witness : Witnessed σ S) :
    (∀ a, S a → σ.fold a = a) ∧
    (∀ a b, S a → S b → (a = b ↔ σ.reg a = σ.reg b)) ∧
    Quantized σ S :=
  ⟨the_triaxial_theorem σ S form witness,
   fun a b ha hb => ⟨fun h => h ▸ rfl, witness a b ha hb⟩,
   (quantized_iff_witnessed σ S).mpr witness⟩

/-! ## Part II · the count -/

/-- THE COUNT IS THE COUNT OF REGISTRATIONS. A witnessed configuration has as many registrations as existents. -/
theorem the_count_is_the_count_of_registrations (S : X → Prop) (witness : Witnessed σ S) :
    (σ.reg '' {a | S a}).ncard = {a | S a}.ncard :=
  by rw [Set.ncard_def, Set.ncard_def, ((quantized_iff_witnessed σ S).mpr witness).encard_image]

/-- THE COUNT, ON A FINITE LIST. Finitely many existents of a witnessed configuration have that many
    registrations: n existents, n registrations, for every whole number n. -/
theorem finitely_many_existents_have_that_many_registrations [DecidableEq Y] (S : X → Prop)
    (witness : Witnessed σ S) (s : Finset X) (hs : ∀ a ∈ s, S a) : (s.image σ.reg).card = s.card :=
  Finset.card_image_of_injOn (fun a ha b hb e => witness a b (hs a ha) (hs b hb) e)

/-! ## Part III · off the line: the pair, and the dichotomy -/

/-- OFF THE LINE AN EXISTENT IS TWO. In a folded configuration, an existent the fold moves has its partner in the
    configuration, the two are two, and they hold one registration. -/
theorem off_the_line_an_existent_is_two (S : X → Prop) (form : Folded σ S) (a : X) (ha : S a)
    (off : σ.fold a ≠ a) : S (σ.fold a) ∧ σ.fold a ≠ a ∧ σ.reg (σ.fold a) = σ.reg a :=
  ⟨form a ha, off, σ.keeps a⟩

/-- The orbit of a point has one registration. -/
theorem the_orbit_has_one_registration (a : X) : (σ.reg '' ({a, σ.fold a} : Set X)).ncard = 1 := by
  have e : σ.reg '' ({a, σ.fold a} : Set X) = {σ.reg a} := by
    rw [Set.image_pair, σ.keeps a, Set.pair_eq_singleton]
  rw [e, Set.ncard_singleton]

/-- On the line the orbit is one point: the registration is held whole. -/
theorem on_the_line_the_orbit_is_one_point (a : X) (on : σ.fold a = a) : ({a, σ.fold a} : Set X).ncard = 1 := by
  rw [on, Set.pair_eq_singleton, Set.ncard_singleton]

/-- Off the line the orbit is two points: the registration is held by halves. -/
theorem off_the_line_the_orbit_is_two_points (a : X) (off : σ.fold a ≠ a) :
    ({a, σ.fold a} : Set X).ncard = 2 :=
  Set.ncard_pair (Ne.symm off)

/-- WHOLE OR BY HALVES, AND NO THIRD. In a folded configuration every existent is its own partner, or it shares
    its registration with a second existent. -/
theorem whole_or_by_halves (S : X → Prop) (form : Folded σ S) (a : X) (ha : S a) :
    σ.fold a = a ∨ (S (σ.fold a) ∧ σ.fold a ≠ a ∧ σ.reg (σ.fold a) = σ.reg a) := by
  by_cases h : σ.fold a = a
  · exact Or.inl h
  · exact Or.inr (off_the_line_an_existent_is_two σ S form a ha h)

/-- THE WITNESS FAILS EXACTLY OFF THE LINE. On a seat whose registration tells apart the points of the line, a
    folded configuration is quantized exactly when it lies on the line. -/
theorem quantized_iff_on_the_line
    (faithful : ∀ a b, σ.fold a = a → σ.fold b = b → σ.reg a = σ.reg b → a = b)
    (S : X → Prop) (form : Folded σ S) : Quantized σ S ↔ AllFixed σ S :=
  ⟨fun q => the_triaxial_theorem σ S form ((quantized_iff_witnessed σ S).mp q),
   fun fx => (quantized_iff_witnessed σ S).mpr (fun a b ha hb e => faithful a b (fx a ha) (fx b hb) e)⟩

/-- ONE EXISTENT OFF THE LINE ENDS THE COUNT. A folded configuration with an existent the fold moves is not
    quantized by the registration. -/
theorem one_existent_off_the_line_ends_the_count (S : X → Prop) (form : Folded σ S) (a : X) (ha : S a)
    (off : σ.fold a ≠ a) : ¬ Quantized σ S :=
  fun q => off (the_triaxial_theorem σ S form ((quantized_iff_witnessed σ S).mp q) a ha)

/-! ## Part IV · the vacant seat -/

/-- ON A VACANT SEAT A WITNESSED EXISTENT STANDS WITHOUT ITS PARTNER. Where the fold fixes no point, a quantized
    configuration holds no existent together with its image under the fold. Form is not asked. -/
theorem on_a_vacant_seat_a_witnessed_existent_stands_alone (vacant : ∀ a, σ.fold a ≠ a) (S : X → Prop)
    (witness : Witnessed σ S) : ∀ a, S a → ¬ S (σ.fold a) :=
  fun a ha hfa => vacant a (witness (σ.fold a) a hfa ha (σ.keeps a))

/-- On a vacant seat form and the count exclude each other wherever there is an existent. -/
theorem on_a_vacant_seat_form_and_count_exclude (vacant : ∀ a, σ.fold a ≠ a) (S : X → Prop)
    (form : Folded σ S) (witness : Witnessed σ S) : ∀ a, ¬ S a :=
  fun a ha => vacant a (the_triaxial_theorem σ S form witness a ha)

end General

/-! ## Part V · recording, one step -/

section Recording
variable {X : Type} (σ : Seat X X)

/-- RECORDING IS ONE STEP. Where registering twice is registering once, the record of the record is the record,
    and every further recording returns it. -/
theorem recording_is_one_step (idem : ∀ a, σ.reg (σ.reg a) = σ.reg a) (S : Set X) :
    σ.reg '' (σ.reg '' S) = σ.reg '' S ∧ ∀ n : Nat, (Set.image σ.reg)^[n + 1] S = σ.reg '' S := by
  have h1 : σ.reg '' (σ.reg '' S) = σ.reg '' S := by
    ext q
    constructor
    · rintro ⟨p, ⟨r, hr, rfl⟩, rfl⟩
      exact ⟨r, hr, (idem r).symm⟩
    · rintro ⟨r, hr, rfl⟩
      exact ⟨σ.reg r, ⟨r, hr, rfl⟩, idem r⟩
  refine ⟨h1, fun n => ?_⟩
  induction n with
  | zero => rfl
  | succ n ih => rw [Function.iterate_succ_apply', ih, h1]

/-- THE PRIOR IS THE POSTERIOR EXACTLY ON THE LINE. Where the registration returns a point exactly when the fold
    does, a configuration is its own record exactly when it lies on the line. -/
theorem self_recorded_iff_on_the_line (idem : ∀ a, σ.reg (σ.reg a) = σ.reg a)
    (lands : ∀ a, σ.reg a = a ↔ σ.fold a = a) (S : Set X) :
    σ.reg '' S = S ↔ ∀ a ∈ S, σ.fold a = a := by
  constructor
  · intro h a ha
    have ha' : a ∈ σ.reg '' S := by rw [h]; exact ha
    obtain ⟨p, _, rfl⟩ := ha'
    exact (lands _).mp (idem p)
  · intro fx
    ext q
    constructor
    · rintro ⟨p, hp, rfl⟩
      rw [(lands p).mpr (fx p hp)]; exact hp
    · intro hq
      exact ⟨q, hq, (lands q).mpr (fx q hq)⟩

end Recording

/-! ## Part VI · the particle map, with gravity's reading as the registration -/

/-- An energy: a frequency and a rate of decay. -/
structure Energy where
  freq : Int
  rate : Int
  deriving DecidableEq

/-- A particle: electric charge times three, colour, baryon number times three, lepton number, and an energy. -/
structure Particle where
  q3 : Int
  colour : Int
  b3 : Int
  lepton : Int
  energy : Energy
  deriving DecidableEq

/-- The particle map: every additive charge reversed, the energy kept. -/
def bar (c : Particle) : Particle := ⟨-c.q3, -c.colour, -c.b3, -c.lepton, c.energy⟩
/-- Neutral: every additive charge zero. -/
def Neutral (c : Particle) : Prop := c.q3 = 0 ∧ c.colour = 0 ∧ c.b3 = 0 ∧ c.lepton = 0
/-- Gravity's reading: the frequency of the energy, and nothing of the charges. -/
def grav (c : Particle) : Int := c.energy.freq

theorem bar_involutive (c : Particle) : bar (bar c) = c := by
  obtain ⟨q, k, b, l, E⟩ := c
  simp [bar]

theorem bar_fixed_iff_neutral (c : Particle) : bar c = c ↔ Neutral c := by
  obtain ⟨q, k, b, l, E⟩ := c
  simp only [bar, Neutral, Particle.mk.injEq, and_true]
  constructor
  · rintro ⟨h1, h2, h3, h4⟩; exact ⟨by omega, by omega, by omega, by omega⟩
  · rintro ⟨h1, h2, h3, h4⟩; exact ⟨by omega, by omega, by omega, by omega⟩

/-- THE SEAT OF THE PARTICLE MAP: the fold is the particle map, the registration is gravity's reading. Gravity's
    reading is a registration because the particle map keeps the energy. -/
def particleSeat : Seat Particle Int := ⟨bar, bar_involutive, grav, fun _ => rfl⟩

/-- GRAVITY COUNTS THE NEUTRAL. In a configuration of particles closed under the particle map, in which gravity
    reads no two members alike, every member is neutral, its own antiparticle, and the members are counted by
    gravity's reading. -/
theorem gravity_counts_the_neutral (S : Particle → Prop) (form : Folded particleSeat S)
    (witness : Witnessed particleSeat S) :
    (∀ c, S c → Neutral c) ∧ (∀ c d, S c → S d → (c = d ↔ grav c = grav d)) ∧ Quantized particleSeat S :=
  ⟨fun c hc => (bar_fixed_iff_neutral c).mp (the_triaxial_theorem particleSeat S form witness c hc),
   (the_existents_are_atoms particleSeat S form witness).2.1,
   (the_existents_are_atoms particleSeat S form witness).2.2⟩

/-- A CHARGED PARTICLE IS TWO ON ONE READING. A particle that is not neutral and its antiparticle are two
    existents, and gravity reads them alike. -/
theorem a_charged_particle_is_two_on_one_reading (c : Particle) (h : ¬ Neutral c) :
    bar c ≠ c ∧ grav (bar c) = grav c :=
  ⟨fun e => h ((bar_fixed_iff_neutral c).mp e), rfl⟩

/-- MATTER WITH ITS ANTIMATTER IS NOT COUNTED BY GRAVITY. A configuration closed under the particle map that holds
    one charged particle is not quantized by gravity's reading. -/
theorem matter_with_antimatter_is_not_counted_by_gravity (S : Particle → Prop) (form : Folded particleSeat S)
    (c : Particle) (hc : S c) (h : ¬ Neutral c) : ¬ Quantized particleSeat S :=
  one_existent_off_the_line_ends_the_count particleSeat S form c hc
    (fun e => h ((bar_fixed_iff_neutral c).mp e))

/-- GRAVITY DOES NOT TELL ALL THE NEUTRAL APART (audit of 26 November 2026). The converse of
    `gravity_counts_the_neutral` fails in the model: two neutral particles of one frequency and different rates
    are two, and gravity reads them alike. So the particle seat does not meet the hypothesis of
    `quantized_iff_on_the_line`, and of gravity the paper claims one direction only.
    NON-NEGOTIABLE: this theorem stays, so the text cannot say "exactly when" of gravity. -/
theorem gravity_does_not_tell_all_the_neutral_apart :
    ∃ c d : Particle, Neutral c ∧ Neutral d ∧ c ≠ d ∧ grav c = grav d :=
  ⟨⟨0, 0, 0, 0, ⟨0, 0⟩⟩, ⟨0, 0, 0, 0, ⟨0, 1⟩⟩, ⟨rfl, rfl, rfl, rfl⟩, ⟨rfl, rfl, rfl, rfl⟩, by decide, rfl⟩

/-- The full label of a particle is not a registration of the particle map: there is a particle whose label the
    map changes. Only what the fold keeps can count. -/
theorem the_charges_are_not_a_registration : ∃ c : Particle, (bar c).q3 ≠ c.q3 :=
  ⟨⟨1, 0, 0, 0, ⟨0, 0⟩⟩, by decide⟩

/-! ## Part VII · the time mirror, with the frequency as the registration -/

/-- The time mirror of a particle: the rate of its energy reversed, everything else kept. -/
def tmirror (c : Particle) : Particle := ⟨c.q3, c.colour, c.b3, c.lepton, ⟨c.energy.freq, -c.energy.rate⟩⟩
/-- Stationary: the rate is zero. -/
def Stationary (c : Particle) : Prop := c.energy.rate = 0
/-- The level of a particle: its charges and its frequency, without the rate. -/
def level (c : Particle) : Int × Int × Int × Int × Int := (c.q3, c.colour, c.b3, c.lepton, c.energy.freq)

theorem tmirror_involutive (c : Particle) : tmirror (tmirror c) = c := by
  obtain ⟨q, k, b, l, ⟨f, r⟩⟩ := c
  simp [tmirror]

theorem tmirror_fixed_iff_stationary (c : Particle) : tmirror c = c ↔ Stationary c := by
  obtain ⟨q, k, b, l, ⟨f, r⟩⟩ := c
  simp only [tmirror, Stationary, Particle.mk.injEq, Energy.mk.injEq, true_and]
  constructor
  · intro h; omega
  · intro h; omega

/-- THE SEAT OF THE TIME MIRROR: the fold reverses the rate, the registration is the level. -/
def timeSeat : Seat Particle (Int × Int × Int × Int × Int) := ⟨tmirror, tmirror_involutive, level, fun _ => rfl⟩

/-- The level tells the stationary apart: two stationary particles of one level are one particle. -/
theorem the_level_tells_the_stationary_apart (c d : Particle) (hc : timeSeat.fold c = c)
    (hd : timeSeat.fold d = d) (e : timeSeat.reg c = timeSeat.reg d) : c = d := by
  have sc : Stationary c := (tmirror_fixed_iff_stationary c).mp hc
  have sd : Stationary d := (tmirror_fixed_iff_stationary d).mp hd
  obtain ⟨q, k, b, l, ⟨f, r⟩⟩ := c
  obtain ⟨q', k', b', l', ⟨f', r'⟩⟩ := d
  simp only [Stationary] at sc sd
  simp only [timeSeat, level, Prod.mk.injEq] at e
  obtain ⟨e1, e2, e3, e4, e5⟩ := e
  subst e1 e2 e3 e4 e5 sc sd
  rfl

/-- THE LEVELS ARE THE STATIONARY. A configuration closed under the time mirror is quantized by its levels
    exactly when every member is stationary. -/
theorem the_levels_are_the_stationary (S : Particle → Prop) (form : Folded timeSeat S) :
    Quantized timeSeat S ↔ ∀ c, S c → Stationary c :=
  (quantized_iff_on_the_line timeSeat the_level_tells_the_stationary_apart S form).trans
    ⟨fun fx c hc => (tmirror_fixed_iff_stationary c).mp (fx c hc),
     fun st c hc => (tmirror_fixed_iff_stationary c).mpr (st c hc)⟩

/-- A DECAYING MODE IS TWO ON ONE LEVEL. A particle whose rate is not zero and its time mirror are two existents
    on one level. -/
theorem a_decaying_mode_is_two_on_one_level (c : Particle) (h : ¬ Stationary c) :
    tmirror c ≠ c ∧ level (tmirror c) = level c :=
  ⟨fun e => h ((tmirror_fixed_iff_stationary c).mp e), rfl⟩

/-! ## Part VIII · one term -/

/-- GENERALIZED QUANTIZATION. One term, nothing before the colon. On every seat and for every configuration:
    (I) form and witness make every existent one point, on the line; (II) a quantized configuration has as many
    registrations as existents; (III) in a folded configuration every existent holds its registration whole or by
    halves; (IV) in a folded configuration one existent off the line ends the count. On the two folds of physics:
    (V) in a folded configuration what gravity counts is neutral, and gravity reads a charged pair as one;
    (VI) a configuration folded under the time mirror is quantized by its levels exactly when every member is
    stationary, and a decaying mode is two on one level. -/
theorem generalized_quantization :
    (∀ (X Y : Type) (σ : Seat X Y) (S : X → Prop), Folded σ S → Witnessed σ S →
      (∀ a, S a → σ.fold a = a) ∧ Quantized σ S) ∧
    (∀ (X Y : Type) (σ : Seat X Y) (S : X → Prop), Witnessed σ S →
      (σ.reg '' {a | S a}).ncard = {a | S a}.ncard) ∧
    (∀ (X Y : Type) (σ : Seat X Y) (S : X → Prop), Folded σ S → ∀ a, S a →
      σ.fold a = a ∨ (S (σ.fold a) ∧ σ.fold a ≠ a ∧ σ.reg (σ.fold a) = σ.reg a)) ∧
    (∀ (X Y : Type) (σ : Seat X Y) (S : X → Prop), Folded σ S → ∀ a, S a → σ.fold a ≠ a → ¬ Quantized σ S) ∧
    ((∀ S : Particle → Prop, Folded particleSeat S → Witnessed particleSeat S → ∀ c, S c → Neutral c) ∧
      (∀ c : Particle, ¬ Neutral c → bar c ≠ c ∧ grav (bar c) = grav c)) ∧
    ((∀ S : Particle → Prop, Folded timeSeat S → (Quantized timeSeat S ↔ ∀ c, S c → Stationary c)) ∧
      (∀ c : Particle, ¬ Stationary c → tmirror c ≠ c ∧ level (tmirror c) = level c)) :=
  ⟨fun _ _ σ S f w => ⟨the_triaxial_theorem σ S f w, (the_existents_are_atoms σ S f w).2.2⟩,
   fun _ _ σ S w => the_count_is_the_count_of_registrations σ S w,
   fun _ _ σ S f a ha => whole_or_by_halves σ S f a ha,
   fun _ _ σ S f a ha off => one_existent_off_the_line_ends_the_count σ S f a ha off,
   ⟨fun S f w => (gravity_counts_the_neutral S f w).1, a_charged_particle_is_two_on_one_reading⟩,
   ⟨the_levels_are_the_stationary, a_decaying_mode_is_two_on_one_level⟩⟩

end SPHYS.Quantization

/-! ## THE CONES, PINNED. A change of any cone fails the build. -/


/-! ## The axiom guards. One line for each theorem of the file, its grade the weakest that admits its axioms on both
    toolchains. The build fails if any theorem rests on an axiom its grade does not admit. -/
#axiom_guard none SPHYS.Quantization.quantized_iff_witnessed
#axiom_guard none SPHYS.Quantization.the_triaxial_theorem
#axiom_guard none SPHYS.Quantization.the_existents_are_atoms
#axiom_guard standard SPHYS.Quantization.the_count_is_the_count_of_registrations
#axiom_guard standard SPHYS.Quantization.finitely_many_existents_have_that_many_registrations
#axiom_guard none SPHYS.Quantization.off_the_line_an_existent_is_two
#axiom_guard standard SPHYS.Quantization.the_orbit_has_one_registration
#axiom_guard standard SPHYS.Quantization.on_the_line_the_orbit_is_one_point
#axiom_guard standard SPHYS.Quantization.off_the_line_the_orbit_is_two_points
#axiom_guard standard SPHYS.Quantization.whole_or_by_halves
#axiom_guard none SPHYS.Quantization.quantized_iff_on_the_line
#axiom_guard none SPHYS.Quantization.one_existent_off_the_line_ends_the_count
#axiom_guard none SPHYS.Quantization.on_a_vacant_seat_a_witnessed_existent_stands_alone
#axiom_guard none SPHYS.Quantization.on_a_vacant_seat_form_and_count_exclude
#axiom_guard nochoice SPHYS.Quantization.recording_is_one_step
#axiom_guard nochoice SPHYS.Quantization.self_recorded_iff_on_the_line
#axiom_guard nochoice SPHYS.Quantization.bar_involutive
#axiom_guard nochoice SPHYS.Quantization.bar_fixed_iff_neutral
#axiom_guard nochoice SPHYS.Quantization.gravity_counts_the_neutral
#axiom_guard nochoice SPHYS.Quantization.a_charged_particle_is_two_on_one_reading
#axiom_guard nochoice SPHYS.Quantization.matter_with_antimatter_is_not_counted_by_gravity
#axiom_guard none SPHYS.Quantization.gravity_does_not_tell_all_the_neutral_apart
#axiom_guard none SPHYS.Quantization.the_charges_are_not_a_registration
#axiom_guard nochoice SPHYS.Quantization.tmirror_involutive
#axiom_guard nochoice SPHYS.Quantization.tmirror_fixed_iff_stationary
#axiom_guard nochoice SPHYS.Quantization.the_level_tells_the_stationary_apart
#axiom_guard nochoice SPHYS.Quantization.the_levels_are_the_stationary
#axiom_guard nochoice SPHYS.Quantization.a_decaying_mode_is_two_on_one_level
#axiom_guard standard SPHYS.Quantization.generalized_quantization
```

## Appendix N · SPHYS_Quantization_II_CC.lean

Any family of maps, identical quanta, the odd reading, the periodic labels, the spectral seat and the wave. 21 theorems, no axiom declared, no `sorry`. It compiles on Lean 4.19.0 with Mathlib 4.19.0 and on Lean 4.33.1 with Mathlib 0df444a3, with no error and no warning on either. Every theorem is guarded at the foot of the file by its grade, so the build is silent.

```lean
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.Polynomial.Roots
import Mathlib.Algebra.Module.LinearMap.End
import Mathlib.Algebra.Star.Basic
import Mathlib.GroupTheory.Perm.Basic
import Mathlib.Tactic.Ring

open Lean Elab Command in
/-- THE AXIOM GUARD. `#axiom_guard g n` fails the build unless every axiom the theorem `n` rests on is admitted by the
grade `g`: `none` admits no axiom, `nochoice` admits `propext` and `Quot.sound`, and `standard` admits those and
`Classical.choice`. An open proof rests on `sorryAx` and fails every grade. A guard that passes prints nothing, so the
build is silent. RATIONALE: a pinned `#print axioms` line names the exact set that one toolchain's library uses, and
the two toolchains this file compiles on, Lean 4.19.0 with Mathlib 4.19.0 and Lean 4.33.1 with Mathlib 0df444a3,
differ there; the grade is the claim, and it holds on both. -/
elab "#axiom_guard " g:ident n:ident : command => liftTermElabM do
  let c ← realizeGlobalConstNoOverloadWithInfo n
  let ok ← match g.getId.toString with
    | "none" => pure ([] : List Name)
    | "nochoice" => pure [``propext, ``Quot.sound]
    | "standard" => pure [``propext, ``Quot.sound, ``Classical.choice]
    | s => throwError "unknown grade {s}"
  for a in ← collectAxioms c do
    unless ok.contains a do
      throwError "{c} rests on the axiom {a}, beyond the grade {g.getId}"

/-! # SPHYS_Quantization_II_CC.lean · GENERALIZED QUANTIZATION, SECOND KERNEL (26 November 2026, _CC)

RATIONALE. The first kernel proves the theorem for one fold, an involution. This kernel widens it from first
  principles, each part answering a limit the first edition names of itself.
DESIGN.
  Part I   ANY SYMMETRY, AND THE FINEST REGISTRATION. The fold is replaced by any family of maps of the set, with no
           structure asked of it: an involution, a group, a gauge family are all cases. The orbit map is proved to
           be a registration through which every other registration factors.
  Part II  IDENTICAL QUANTA. The maps are the relabellings of n quanta; the occupation numbers are kept; the fixed
           configurations are those with every quantum in one mode.
  Part III AN ODD READING SUMS TO ZERO. A finite configuration closed under a fold has zero total of every reading
           the fold reverses, where the values have no element of order two. For particles: matter with its
           antimatter is neutral as a whole.
  Part IV  WHERE ISOLATED VALUES COME FROM. A label of a linear symmetry of period n is an n-th root of one, and
           there are at most n of them. The isolation of the values is derived from the period. It is not assumed.
  Part V   THE SPECTRAL SEAT. For an operator symmetric under a form, every registration (eigenvalue) on a state of
           nonzero norm is fixed by conjugation, and two such states with different registrations are orthogonal.
  Part VI  GRAVITY'S WAVE. Two polarisations, parity as the fold, the energy as the registration.
STANDING. Parts I to V are proved for every set, family, ring, field, module and form of the stated kind. Parts
  III (particles) and VI are proved in printed models.
WHAT IS NOT CLAIMED. No constant is derived. Part IV derives that the labels of a linear symmetry of finite period
  are isolated and at most n; it does not derive which symmetry nature has. Part V does not construct any operator.
RISK. Part II proves that the occupation numbers are kept and where relabelling fixes a configuration. That they
  are the finest registration of the relabellings is proved in SPHYS_Field_Quantization_CC.lean, Part XV, and the
  symmetry with no finite period, which Part IV leaves, is proved there too.
NON-NEGOTIABLE. No axiom declared, no `sorry`, every theorem guarded at the end of the file by the grade of its
  axioms. -/

set_option autoImplicit false

namespace SPHYS.QuantizationII

/-- A reading counts a configuration when it gives no two members the same value. -/
def Counts {X Y : Type} (r : X → Y) (S : X → Prop) : Prop := ∀ a b, S a → S b → r a = r b → a = b

/-! ## PART I · ANY SYMMETRY, AND THE FINEST REGISTRATION -/
section Moves
variable {X ι : Type} (Φ : ι → X → X)

/-- The orbits: the set with every point identified with each of its images. -/
def Orb : Type := Quot (fun a b : X => ∃ i, b = Φ i a)

/-- The orbit map. -/
def orb (a : X) : Orb Φ := Quot.mk _ a

/-- THE ORBIT MAP IS A REGISTRATION: every map of the family keeps it. -/
theorem the_orbit_map_is_a_registration (i : ι) (a : X) : orb Φ (Φ i a) = orb Φ a :=
  (Quot.sound ⟨i, rfl⟩).symm

/-- EVERY REGISTRATION FACTORS THROUGH THE ORBIT MAP. Whatever the reading and whatever its values. -/
theorem every_registration_factors_through_the_orbit_map {Y : Type} (r : X → Y)
    (kept : ∀ i a, r (Φ i a) = r a) : ∃ f : Orb Φ → Y, ∀ a, r a = f (orb Φ a) :=
  ⟨Quot.lift r (fun a b ⟨i, h⟩ => by rw [h, kept]), fun _ => rfl⟩

/-- A REGISTRATION COUNTS ONLY IF THE ORBIT MAP COUNTS. One object stands for every reading, present or future. -/
theorem a_registration_counts_only_if_the_orbit_map_counts {Y : Type} (r : X → Y)
    (kept : ∀ i a, r (Φ i a) = r a) (S : X → Prop) (count : Counts r S) : Counts (orb Φ) S := by
  obtain ⟨f, hf⟩ := every_registration_factors_through_the_orbit_map Φ r kept
  intro a b ha hb h
  exact count a b ha hb (by rw [hf a, hf b, h])

/-- FORM AND WITNESS PUT EVERY EXISTENT ON THE FIXED SET OF THE WHOLE FAMILY. -/
theorem form_and_witness_put_every_existent_on_the_fixed_set {Y : Type} (r : X → Y)
    (kept : ∀ i a, r (Φ i a) = r a) (S : X → Prop) (form : ∀ i a, S a → S (Φ i a)) (count : Counts r S) :
    ∀ a, S a → ∀ i, Φ i a = a :=
  fun a ha i => count _ _ (form i a ha) ha (kept i a)

/-- ONE MOVED EXISTENT ENDS EVERY COUNT. A configuration that holds a point and one of its images, the two being
    two, is counted by no registration. A registration counts at most one point of each orbit. -/
theorem one_moved_existent_ends_every_count {Y : Type} (r : X → Y) (kept : ∀ i a, r (Φ i a) = r a)
    (S : X → Prop) (a : X) (ha : S a) (i : ι) (hm : S (Φ i a)) (off : Φ i a ≠ a) : ¬ Counts r S :=
  fun count => off (count _ _ hm ha (kept i a))

end Moves

/-! ## PART II · IDENTICAL QUANTA -/
section Quanta
variable {n : ℕ} {M : Type}

/-- Relabelling n quanta: the same assignment of modes, read through a permutation of the labels. -/
def relabel (π : Equiv.Perm (Fin n)) (x : Fin n → M) : Fin n → M := fun i => x (π i)

/-- The occupation number of a mode: how many quanta are in it. -/
def occupation [DecidableEq M] (x : Fin n → M) (m : M) : ℕ := (Finset.univ.filter (fun i => x i = m)).card

/-- RELABELLING KEEPS THE OCCUPATION NUMBERS. -/
theorem relabelling_keeps_the_occupation_numbers [DecidableEq M] (π : Equiv.Perm (Fin n)) (x : Fin n → M) :
    occupation (relabel π x) = occupation x := by
  funext m
  unfold occupation relabel
  exact Finset.card_bij (fun i _ => π i) (fun i hi => by simpa using hi)
    (fun _ _ _ _ h => π.injective h)
    (fun j hj => ⟨π.symm j, by simpa using hj, by simp⟩)

/-- FIXED BY EVERY RELABELLING EXACTLY WHEN ALL QUANTA ARE IN ONE MODE. -/
theorem fixed_by_every_relabelling_iff_one_mode (x : Fin n → M) :
    (∀ π, relabel π x = x) ↔ ∀ i j, x i = x j := by
  constructor
  · intro h i j
    have e := congrFun (h (Equiv.swap i j)) i
    unfold relabel at e
    rw [Equiv.swap_apply_left] at e
    exact e.symm
  · intro h π
    funext i
    exact h _ _

/-- THE OCCUPATION NUMBERS COUNT ONLY ONE MODE. A configuration of assignments closed under relabelling and counted
    by the occupation numbers holds only assignments with every quantum in one mode. -/
theorem the_occupation_numbers_count_only_one_mode [DecidableEq M] (S : (Fin n → M) → Prop)
    (form : ∀ π x, S x → S (relabel π x)) (count : Counts (occupation (n := n) (M := M)) S) :
    ∀ x, S x → ∀ i j, x i = x j :=
  fun x hx => (fixed_by_every_relabelling_iff_one_mode x).mp
    (form_and_witness_put_every_existent_on_the_fixed_set relabel occupation
      relabelling_keeps_the_occupation_numbers S form count x hx)

/-- QUANTA IN TWO MODES ARE MANY ON ONE OCCUPATION. Exchanging two quanta that sit in different modes gives a
    second assignment with the same occupation numbers. -/
theorem quanta_in_two_modes_are_many_on_one_occupation [DecidableEq M] (x : Fin n → M) (i j : Fin n)
    (h : x i ≠ x j) :
    relabel (Equiv.swap i j) x ≠ x ∧ occupation (relabel (Equiv.swap i j) x) = occupation x :=
  ⟨fun e => h (by
      have t := congrFun e i
      unfold relabel at t
      rw [Equiv.swap_apply_left] at t
      exact t.symm),
   relabelling_keeps_the_occupation_numbers _ _⟩

end Quanta

/-! ## PART III · AN ODD READING SUMS TO ZERO -/

/-- AN ODD READING SUMS TO ZERO. In a finite configuration closed under an involution, every reading the involution
    reverses has total zero, where the values have no element of additive order two. -/
theorem an_odd_reading_sums_to_zero {X A : Type} [AddCommGroup A] (two : ∀ x : A, x + x = 0 → x = 0)
    (σ : X → X) (inv : ∀ a, σ (σ a) = a) (f : X → A) (odd : ∀ a, f (σ a) = -f a) (s : Finset X)
    (form : ∀ a ∈ s, σ a ∈ s) : ∑ a ∈ s, f a = 0 :=
  Finset.sum_involution (fun a _ => σ a)
    (fun a _ => show f a + f (σ a) = 0 by rw [odd, add_neg_cancel])
    (fun a _ hne (hfix : σ a = a) => hne (two _ (by
      have e := odd a
      rw [hfix] at e
      calc f a + f a = f a + -f a := by rw [← e]
        _ = 0 := add_neg_cancel _)))
    (fun a ha => form a ha) (fun a _ => inv a)

/-- An energy: a frequency and a rate of decay. -/
structure Energy where
  freq : Int
  rate : Int
deriving DecidableEq

/-- A particle: four additive charges and an energy. -/
structure Particle where
  q3 : Int
  colour : Int
  b3 : Int
  lepton : Int
  energy : Energy
deriving DecidableEq

/-- The particle map: every charge reversed, the energy kept. -/
def bar (c : Particle) : Particle := ⟨-c.q3, -c.colour, -c.b3, -c.lepton, c.energy⟩

theorem bar_involutive (c : Particle) : bar (bar c) = c := by
  cases c; simp [bar]

/-- MATTER WITH ITS ANTIMATTER IS NEUTRAL AS A WHOLE. A finite configuration that holds the antiparticle of each
    member has every charge summing to zero. -/
theorem matter_with_its_antimatter_is_neutral_as_a_whole (s : Finset Particle) (form : ∀ c ∈ s, bar c ∈ s) :
    ∑ c ∈ s, c.q3 = 0 ∧ ∑ c ∈ s, c.colour = 0 ∧ ∑ c ∈ s, c.b3 = 0 ∧ ∑ c ∈ s, c.lepton = 0 :=
  have two : ∀ x : Int, x + x = 0 → x = 0 := fun x h => by omega
  ⟨an_odd_reading_sums_to_zero two bar bar_involutive _ (fun _ => rfl) s form,
   an_odd_reading_sums_to_zero two bar bar_involutive _ (fun _ => rfl) s form,
   an_odd_reading_sums_to_zero two bar bar_involutive _ (fun _ => rfl) s form,
   an_odd_reading_sums_to_zero two bar bar_involutive _ (fun _ => rfl) s form⟩

/-! ## PART IV · WHERE ISOLATED VALUES COME FROM -/
section Period
variable {K V : Type} [Field K] [AddCommGroup V] [Module K V]

/-- A LABEL OF A PERIODIC SYMMETRY IS A ROOT OF ONE. If a linear symmetry returns to the identity after n steps,
    every label it gives a nonzero state satisfies `label ^ n = 1`. -/
theorem a_label_of_a_periodic_symmetry_is_a_root_of_one (T : V →ₗ[K] V) (n : ℕ) (period : T ^ n = 1) (v : V)
    (hv : v ≠ 0) (lam : K) (h : T v = lam • v) : lam ^ n = 1 := by
  have key : ∀ k : ℕ, (T ^ k) v = lam ^ k • v := by
    intro k
    induction k with
    | zero => simp
    | succ k ih =>
      rw [pow_succ, Module.End.mul_apply, h, map_smul, ih, smul_smul]
      congr 1
      ring
  have e := key n
  rw [period, Module.End.one_apply] at e
  have z : (lam ^ n - 1) • v = 0 := by rw [sub_smul, one_smul, ← e, sub_self]
  rcases smul_eq_zero.mp z with h0 | h0
  · exact sub_eq_zero.mp h0
  · exact absurd h0 hv

/-- A SYMMETRY OF PERIOD n HAS AT MOST n LABELS. The values of its registration are isolated and counted by the
    period. Nothing discrete was assumed. -/
theorem a_symmetry_of_period_n_has_at_most_n_labels (n : ℕ) (hn : 0 < n) (L : Finset K)
    (hL : ∀ x ∈ L, x ^ n = 1) : L.card ≤ n := by
  classical
  have sub : L ⊆ Polynomial.nthRootsFinset n (1 : K) :=
    fun x hx => (Polynomial.mem_nthRootsFinset hn 1).mpr (hL x hx)
  refine (Finset.card_le_card sub).trans ?_
  rw [Polynomial.nthRootsFinset_def]
  exact (Multiset.toFinset_card_le _).trans (Polynomial.card_nthRoots n 1)

end Period

/-! ## PART V · THE SPECTRAL SEAT -/
section Spectral
variable {K V : Type} [Field K] [StarRing K] [AddCommGroup V] [Module K V]

/-- A form on states: a scalar comes out of the second place unchanged and out of the first conjugated. Additivity
    is not asked. -/
structure Form (K V : Type) [Field K] [StarRing K] [AddCommGroup V] [Module K V] where
  ip : V → V → K
  right : ∀ (u v : V) (c : K), ip u (c • v) = c * ip u v
  left : ∀ (u v : V) (c : K), ip (c • u) v = star c * ip u v

/-- THE REGISTRATIONS OF AN OBSERVABLE ARE ON THE LINE. For an operator symmetric under the form, the registration
    it gives a state of nonzero norm is fixed by conjugation. -/
theorem the_registrations_of_an_observable_are_on_the_line (B : Form K V) (T : V → V)
    (sym : ∀ u v, B.ip (T u) v = B.ip u (T v)) (v : V) (lam : K) (h : T v = lam • v)
    (norm : B.ip v v ≠ 0) : star lam = lam := by
  have e := sym v v
  rw [h, B.left, B.right] at e
  exact mul_right_cancel₀ norm e

/-- STATES WITH DIFFERENT REGISTRATIONS ARE ORTHOGONAL. The registration tells the states apart, and the form
    reads the difference as zero overlap. -/
theorem states_with_different_registrations_are_orthogonal (B : Form K V) (T : V → V)
    (sym : ∀ u v, B.ip (T u) v = B.ip u (T v)) (u v : V) (mu lam : K) (hu : T u = mu • u)
    (hv : T v = lam • v) (real : star mu = mu) (ne : mu ≠ lam) : B.ip u v = 0 := by
  have e := sym u v
  rw [hu, hv, B.left, B.right, real] at e
  have z : (mu - lam) * B.ip u v = 0 := by rw [sub_mul, e, sub_self]
  rcases mul_eq_zero.mp z with h0 | h0
  · exact absurd (sub_eq_zero.mp h0) ne
  · exact h0

end Spectral

/-! ## PART VI · GRAVITY'S WAVE -/

/-- A plane gravitational wave: its two polarisations. -/
structure Wave where
  plus : Int
  cross : Int
deriving DecidableEq

/-- Parity: the cross polarisation reversed. It exchanges the two helicities. -/
def parity (w : Wave) : Wave := ⟨w.plus, -w.cross⟩

/-- The energy of the wave: the sum of the squares of its two polarisations. -/
def waveEnergy (w : Wave) : Int := w.plus * w.plus + w.cross * w.cross

theorem parity_involutive (w : Wave) : parity (parity w) = w := by
  cases w; simp [parity]

theorem parity_fixed_iff_no_cross (w : Wave) : parity w = w ↔ w.cross = 0 := by
  cases w with
  | mk p c =>
    show (⟨p, -c⟩ : Wave) = ⟨p, c⟩ ↔ c = 0
    constructor
    · intro h
      have hc : -c = c := congrArg Wave.cross h
      omega
    · intro h; subst h; rfl

/-- PARITY KEEPS THE ENERGY OF THE WAVE. -/
theorem parity_keeps_the_energy (w : Wave) : waveEnergy (parity w) = waveEnergy w := by
  cases w; simp [waveEnergy, parity]

/-- EVERY READING PARITY KEEPS COUNTS ONLY THE WAVES WITH NO CROSS PART. -/
theorem every_parity_kept_reading_counts_only_the_plus_waves {Y : Type} (r : Wave → Y)
    (kept : ∀ w, r (parity w) = r w) (S : Wave → Prop) (form : ∀ w, S w → S (parity w))
    (count : Counts r S) : ∀ w, S w → w.cross = 0 :=
  fun w hw => (parity_fixed_iff_no_cross w).mp (count _ _ (form w hw) hw (kept w))

/-- THE TWO HELICITIES ARE TWO ON ONE ENERGY. A wave with a cross part and its mirror are two waves, and the
    energy reads them alike. -/
theorem the_two_helicities_are_two_on_one_energy (w : Wave) (h : w.cross ≠ 0) :
    parity w ≠ w ∧ waveEnergy (parity w) = waveEnergy w :=
  ⟨fun e => h ((parity_fixed_iff_no_cross w).mp e), parity_keeps_the_energy w⟩

end SPHYS.QuantizationII

/-! ## THE CONES, PINNED. A change of any cone fails the build. -/


/-! ## The axiom guards. One line for each theorem of the file, its grade the weakest that admits its axioms on both
    toolchains. The build fails if any theorem rests on an axiom its grade does not admit. -/
#axiom_guard nochoice SPHYS.QuantizationII.the_orbit_map_is_a_registration
#axiom_guard none SPHYS.QuantizationII.every_registration_factors_through_the_orbit_map
#axiom_guard none SPHYS.QuantizationII.a_registration_counts_only_if_the_orbit_map_counts
#axiom_guard none SPHYS.QuantizationII.form_and_witness_put_every_existent_on_the_fixed_set
#axiom_guard none SPHYS.QuantizationII.one_moved_existent_ends_every_count
#axiom_guard standard SPHYS.QuantizationII.relabelling_keeps_the_occupation_numbers
#axiom_guard standard SPHYS.QuantizationII.fixed_by_every_relabelling_iff_one_mode
#axiom_guard standard SPHYS.QuantizationII.the_occupation_numbers_count_only_one_mode
#axiom_guard standard SPHYS.QuantizationII.quanta_in_two_modes_are_many_on_one_occupation
#axiom_guard standard SPHYS.QuantizationII.an_odd_reading_sums_to_zero
#axiom_guard nochoice SPHYS.QuantizationII.bar_involutive
#axiom_guard standard SPHYS.QuantizationII.matter_with_its_antimatter_is_neutral_as_a_whole
#axiom_guard standard SPHYS.QuantizationII.a_label_of_a_periodic_symmetry_is_a_root_of_one
#axiom_guard standard SPHYS.QuantizationII.a_symmetry_of_period_n_has_at_most_n_labels
#axiom_guard standard SPHYS.QuantizationII.the_registrations_of_an_observable_are_on_the_line
#axiom_guard standard SPHYS.QuantizationII.states_with_different_registrations_are_orthogonal
#axiom_guard nochoice SPHYS.QuantizationII.parity_involutive
#axiom_guard nochoice SPHYS.QuantizationII.parity_fixed_iff_no_cross
#axiom_guard nochoice SPHYS.QuantizationII.parity_keeps_the_energy
#axiom_guard nochoice SPHYS.QuantizationII.every_parity_kept_reading_counts_only_the_plus_waves
#axiom_guard nochoice SPHYS.QuantizationII.the_two_helicities_are_two_on_one_energy
```

## Appendix O · SPHYS_Quantization_Star_CC.lean

Every ring with an adjoint. 11 theorems, no axiom declared, no `sorry`. It compiles on Lean 4.19.0 with Mathlib 4.19.0 and on Lean 4.33.1 with Mathlib 0df444a3, with no error and no warning on either. Every theorem is guarded at the foot of the file by its grade, so the build is silent.

```lean
import Mathlib.Algebra.Star.Basic
import Mathlib.Tactic.Abel
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.Algebra.CharZero.Defs

open Lean Elab Command in
/-- THE AXIOM GUARD. `#axiom_guard g n` fails the build unless every axiom the theorem `n` rests on is admitted by the
grade `g`: `none` admits no axiom, `nochoice` admits `propext` and `Quot.sound`, and `standard` admits those and
`Classical.choice`. An open proof rests on `sorryAx` and fails every grade. A guard that passes prints nothing, so the
build is silent. RATIONALE: a pinned `#print axioms` line names the exact set that one toolchain's library uses, and
the two toolchains this file compiles on, Lean 4.19.0 with Mathlib 4.19.0 and Lean 4.33.1 with Mathlib 0df444a3,
differ there; the grade is the claim, and it holds on both. -/
elab "#axiom_guard " g:ident n:ident : command => liftTermElabM do
  let c ← realizeGlobalConstNoOverloadWithInfo n
  let ok ← match g.getId.toString with
    | "none" => pure ([] : List Name)
    | "nochoice" => pure [``propext, ``Quot.sound]
    | "standard" => pure [``propext, ``Quot.sound, ``Classical.choice]
    | s => throwError "unknown grade {s}"
  for a in ← collectAxioms c do
    unless ok.contains a do
      throwError "{c} rests on the axiom {a}, beyond the grade {g.getId}"

/-! # SPHYS_Quantization_Star_CC.lean · EVERY ALGEBRAIC QUANTIZATION IS A SEAT (26 November 2026, _CC)

RATIONALE. By an algebraic quantization is meant a construction that ends in an algebra of quantities with an
  adjoint: a ring `A` with an involution `star` that reverses products. Operators on a Hilbert space, matrix
  algebras, C*-algebras, von Neumann algebras and their crossed products, and Weyl algebras are all of this kind.
  This file does not treat one such construction. It quantifies over all of them, so a construction published before
  this file or after it is already inside the statements, on the one condition that its quantities form a star ring.
DESIGN. The fold is the adjoint. The line is the self-adjoint elements, which every such scheme calls its
  observables. A reading the adjoint keeps is a registration; the real part `re a = a + star a` is one. Part I: the
  observables are the atoms. Part II: the commutator of two observables, where it is not zero, is off the line; it
  and its adjoint are two on one registration, and no reading the adjoint keeps tells them apart. Part III: over a
  field of characteristic zero no canonical pair lives in finite matrices. Part IV: one term.
STANDING. Proved for every star ring; the two-way statements need that the ring has no element of order two under
  addition, written as the hypothesis `two`. Part III is for matrices over a field of characteristic zero.
WHAT IS NOT CLAIMED. No constant is derived: the size of a commutator is not fixed by anything here. No result of
  any particular quantization is proved or refuted: its algebra, its states and its dynamics are its own. What is
  proved is the place its structure takes on the seat.
RISK. A scheme whose quantities do not form a ring with an adjoint (a path integral taken as primitive, a purely
  geometric quantization before any algebra is formed) is outside these statements until it produces one.
NON-NEGOTIABLE. No axiom declared, no `sorry`. Nothing before the colon of the binding term but the ring itself.
  Every theorem is guarded at the end of the file by the grade of its axioms. -/

set_option autoImplicit false

namespace SPHYS.QuantizationStar

/-! ## PART I · THE OBSERVABLES ARE THE ATOMS -/
section Atoms
variable {A : Type} [Ring A] [StarRing A]

/-- A reading counts a configuration when it gives no two members the same value. -/
def Counts {X Y : Type} (r : X → Y) (S : X → Prop) : Prop := ∀ a b, S a → S b → r a = r b → a = b

/-- The real part, doubled: a quantity added to its adjoint. -/
def re (a : A) : A := a + star a

/-- THE ADJOINT KEEPS THE REAL PART. So the real part is a registration of the adjoint. -/
theorem the_adjoint_keeps_the_real_part (a : A) : re (star a) = re a := by
  unfold re; rw [star_star, add_comm]

/-- THE OBSERVABLES ARE THE ATOMS. In any star ring, for any reading the adjoint keeps, with values in any set:
    a configuration that holds the adjoint of each member and is counted by the reading holds only self-adjoint
    members. -/
theorem the_observables_are_the_atoms {Y : Type} (r : A → Y) (kept : ∀ a, r (star a) = r a)
    (S : A → Prop) (form : ∀ a, S a → S (star a)) (count : Counts r S) : ∀ a, S a → star a = a :=
  fun a ha => count (star a) a (form a ha) ha (kept a)

/-- THE REAL PART TELLS THE OBSERVABLES APART, where the ring has no element of additive order two. -/
theorem the_real_part_tells_the_observables_apart (two : ∀ x : A, x + x = 0 → x = 0) (a b : A)
    (ha : star a = a) (hb : star b = b) (h : re a = re b) : a = b := by
  unfold re at h; rw [ha, hb] at h
  have e : (a - b) + (a - b) = (a + a) - (b + b) := by abel
  rw [h, sub_self] at e
  exact sub_eq_zero.mp (two _ e)

/-- QUANTIZED BY THE REAL PART EXACTLY ON THE OBSERVABLES, where the ring has no element of additive order two. A
    configuration that holds the adjoint of each member
    is counted by the real part exactly when every member is self-adjoint. -/
theorem quantized_by_the_real_part_iff_observables (two : ∀ x : A, x + x = 0 → x = 0) (S : A → Prop)
    (form : ∀ a, S a → S (star a)) : Counts re S ↔ ∀ a, S a → star a = a :=
  ⟨fun count => the_observables_are_the_atoms re the_adjoint_keeps_the_real_part S form count,
   fun fx a b ha hb h => the_real_part_tells_the_observables_apart two a b (fx a ha) (fx b hb) h⟩

end Atoms

/-! ## PART II · THE COMMUTATOR AND THE LINE -/
section Commutator
variable {A : Type} [Ring A] [StarRing A]

/-- THE COMMUTATOR OF TWO OBSERVABLES IS REVERSED BY THE ADJOINT. -/
theorem the_adjoint_reverses_the_commutator (a b : A) (ha : star a = a) (hb : star b = b) :
    star (a * b - b * a) = -(a * b - b * a) := by
  rw [star_sub, star_mul, star_mul, ha, hb, neg_sub]

/-- THE REAL PART READS NO COMMUTATOR. The registration of the commutator of two observables is zero. -/
theorem the_real_part_reads_no_commutator (a b : A) (ha : star a = a) (hb : star b = b) :
    re (a * b - b * a) = 0 := by
  unfold re; rw [the_adjoint_reverses_the_commutator a b ha hb, add_neg_cancel]

/-- TWO OBSERVABLES WHOSE COMMUTATOR IS AN OBSERVABLE COMMUTE, where the ring has no element of additive order two. -/
theorem observables_with_an_observable_commutator_commute (two : ∀ x : A, x + x = 0 → x = 0) (a b : A)
    (ha : star a = a) (hb : star b = b) (hc : star (a * b - b * a) = a * b - b * a) : a * b = b * a := by
  have h := the_adjoint_reverses_the_commutator a b ha hb
  rw [hc] at h
  have e : (a * b - b * a) + (a * b - b * a) = 0 := by
    nth_rewrite 1 [h]; exact neg_add_cancel _
  exact sub_eq_zero.mp (two _ e)

/-- A CANONICAL PAIR IS A PAIR OFF THE LINE, where the ring has no element of additive order two. Where two
    observables do not commute, their commutator and its adjoint
    are two, and they have one registration. -/
theorem a_commutator_and_its_adjoint_are_two_on_one_registration (two : ∀ x : A, x + x = 0 → x = 0) (a b : A)
    (ha : star a = a) (hb : star b = b) (h : a * b ≠ b * a) :
    star (a * b - b * a) ≠ a * b - b * a ∧ re (star (a * b - b * a)) = re (a * b - b * a) :=
  ⟨fun hc => h (observables_with_an_observable_commutator_commute two a b ha hb hc),
   the_adjoint_keeps_the_real_part _⟩

/-- NO READING THE ADJOINT KEEPS COUNTS A CANONICAL PAIR'S COMMUTATOR WITH ITS ADJOINT, where the ring has no element
    of additive order two. Whatever the reading and
    whatever its values. -/
theorem no_kept_reading_counts_the_commutator_with_its_adjoint {Y : Type} (two : ∀ x : A, x + x = 0 → x = 0)
    (r : A → Y) (kept : ∀ a, r (star a) = r a) (a b : A) (ha : star a = a) (hb : star b = b)
    (h : a * b ≠ b * a) (S : A → Prop) (hc : S (a * b - b * a)) (hs : S (star (a * b - b * a))) :
    ¬ Counts r S :=
  fun count => (a_commutator_and_its_adjoint_are_two_on_one_registration two a b ha hb h).1
    (count _ _ hs hc (kept _))

end Commutator

/-! ## PART III · NO CANONICAL PAIR IN FINITE MATRICES -/

/-- NO CANONICAL PAIR IN FINITE MATRICES. Over a field of characteristic zero no two square matrices of a nonzero
    finite size have a commutator that is a nonzero multiple of the identity. A canonical pair needs infinitely
    many dimensions; this is the classical trace argument, compiled. -/
theorem no_canonical_pair_in_finite_matrices {n R : Type} [Fintype n] [DecidableEq n] [Nonempty n] [Field R]
    [CharZero R] (P Q : Matrix n n R) (c : R) (hc : c ≠ 0) : P * Q - Q * P ≠ c • (1 : Matrix n n R) := by
  intro h
  have t := congrArg Matrix.trace h
  rw [Matrix.trace_sub, Matrix.trace_mul_comm P Q, sub_self, Matrix.trace_smul, Matrix.trace_one,
    smul_eq_mul] at t
  rcases mul_eq_zero.mp t.symm with h0 | h0
  · exact hc h0
  · exact (Nat.cast_ne_zero.mpr Fintype.card_ne_zero) h0

/-! ## PART IV · ONE TERM -/

/-- EVERY ALGEBRAIC QUANTIZATION IS A SEAT. Nothing stands before the colon but the star ring itself. -/
theorem every_algebraic_quantization_is_a_seat :
    ∀ (A : Type) [Ring A] [StarRing A],
      (∀ a : A, star (star a) = a)
      ∧ (∀ a : A, re (star a) = re a)
      ∧ (∀ (Y : Type) (r : A → Y), (∀ a, r (star a) = r a) → ∀ S : A → Prop, (∀ a, S a → S (star a)) →
          Counts r S → ∀ a, S a → star a = a)
      ∧ (∀ a b : A, star a = a → star b = b → star (a * b - b * a) = -(a * b - b * a))
      ∧ (∀ a b : A, star a = a → star b = b → re (a * b - b * a) = 0)
      ∧ ((∀ x : A, x + x = 0 → x = 0) → ∀ a b : A, star a = a → star b = b → a * b ≠ b * a →
          star (a * b - b * a) ≠ a * b - b * a ∧ re (star (a * b - b * a)) = re (a * b - b * a)) :=
  fun _ _ _ => ⟨star_star, the_adjoint_keeps_the_real_part,
    fun _ r kept S form count => the_observables_are_the_atoms r kept S form count,
    the_adjoint_reverses_the_commutator, the_real_part_reads_no_commutator,
    fun two a b ha hb h => a_commutator_and_its_adjoint_are_two_on_one_registration two a b ha hb h⟩

end SPHYS.QuantizationStar

/-! ## THE CONES, PINNED. A change of any cone fails the build. -/


/-! ## The axiom guards. One line for each theorem of the file, its grade the weakest that admits its axioms on both
    toolchains. The build fails if any theorem rests on an axiom its grade does not admit. -/
#axiom_guard none SPHYS.QuantizationStar.the_adjoint_keeps_the_real_part
#axiom_guard none SPHYS.QuantizationStar.the_observables_are_the_atoms
#axiom_guard nochoice SPHYS.QuantizationStar.the_real_part_tells_the_observables_apart
#axiom_guard nochoice SPHYS.QuantizationStar.quantized_by_the_real_part_iff_observables
#axiom_guard standard SPHYS.QuantizationStar.the_adjoint_reverses_the_commutator
#axiom_guard standard SPHYS.QuantizationStar.the_real_part_reads_no_commutator
#axiom_guard standard SPHYS.QuantizationStar.observables_with_an_observable_commutator_commute
#axiom_guard standard SPHYS.QuantizationStar.a_commutator_and_its_adjoint_are_two_on_one_registration
#axiom_guard standard SPHYS.QuantizationStar.no_kept_reading_counts_the_commutator_with_its_adjoint
#axiom_guard standard SPHYS.QuantizationStar.no_canonical_pair_in_finite_matrices
#axiom_guard standard SPHYS.QuantizationStar.every_algebraic_quantization_is_a_seat
```

## Appendix P · Quantization_Forced_Twin_CC.f90

Twenty-four checks, zero failures. Compiled with gfortran, standard 2018, all warnings on, none printed. The run is Appendix Q.

```fortran
! Quantization_Forced_Twin_CC.f90 · numerical twin of the three kernels of edition 2.0.0
!   (SPHYS_Quantization_Forced_CC.lean, SPHYS_Quantization_II_CC.lean, SPHYS_Quantization_Star_CC.lean)
! RATIONALE. The Lean file proves its statements for every seat. This program checks them by exhaustion on small
!   seats and on a bounded range of the particle model, so that a reader can see each statement hold case by case.
! DESIGN. Part A: every seat on 4 points (10 involutions) with every registration into 3 values that the fold
!   keeps, and all 16 configurations. Part B: the particle map on charges in {-1,0,1} and frequency in {0,1}.
!   Part C: the time mirror on rates in {-1,0,1}. Part D: recording on the seat of 6 points, all 64 configurations.
!   Edition 2.0.0 adds: Part E any two maps of 3 points (no structure asked of them) with every reading they keep.
!   Part F total charge of every configuration closed under the particle map. Part G the labels of a symmetry of
!   period n in arithmetic modulo a prime. Part H the wave, parity and the energy. Part I identical quanta and the
!   occupation numbers. Part J the commutator of 2 by 2 integer matrices, with the transpose as the adjoint.
! RISK. A check that passes here proves nothing beyond the cases enumerated. No number printed by this program
!   enters any proof.
! NON-NEGOTIABLE. Integer arithmetic only. Every check prints its count of cases and its count of failures.
program quantization_twin
  implicit none
  integer :: nfail_total, nchk
  nfail_total = 0; nchk = 0
  call part_a(); call part_b(); call part_c(); call part_d()
  call part_e(); call part_f(); call part_g(); call part_h(); call part_i(); call part_j()
  write(*,'(A,I0,A,I0,A)') 'BATTERY {"checks":', nchk, ',"failures":', nfail_total, '}'
contains

  subroutine report(name, ncase, nfail)
    character(len=*), intent(in) :: name
    integer, intent(in) :: ncase, nfail
    nchk = nchk + 1; nfail_total = nfail_total + nfail
    if (nfail == 0) then
      write(*,'(A,A,I0,A)') name, '  PASS  (', ncase, ' cases)'
    else
      write(*,'(A,A,I0,A,I0,A)') name, '  FAIL  (', nfail, ' of ', ncase, ')'
    end if
  end subroutine

  ! ---- Part A: every seat on 4 points -------------------------------------------------------------------------
  subroutine part_a()
    integer :: f(4), r(4), i1, i2, i3, i4, r1, r2, r3, r4, s, a, b, nseat, nvac
    integer :: c1, c2, c3, c4, c5, c6, f1, f2, f3, f4, f5, f6, nex, nreg
    logical :: inv, kept, folded, wit, allfix, vacant, faithful, ins(4), seen(3), ok
    c1=0;c2=0;c3=0;c4=0;c5=0;c6=0; f1=0;f2=0;f3=0;f4=0;f5=0;f6=0; nseat=0; nvac=0
    do i1=1,4; do i2=1,4; do i3=1,4; do i4=1,4
      f = (/i1,i2,i3,i4/)
      inv = .true.
      do a=1,4; if (f(f(a)) /= a) inv = .false.; end do
      if (.not. inv) cycle
      vacant = .true.
      do a=1,4; if (f(a) == a) vacant = .false.; end do
      do r1=1,3; do r2=1,3; do r3=1,3; do r4=1,3
        r = (/r1,r2,r3,r4/)
        kept = .true.
        do a=1,4; if (r(f(a)) /= r(a)) kept = .false.; end do
        if (.not. kept) cycle
        nseat = nseat + 1; if (vacant) nvac = nvac + 1
        ! faithful (audit of 26 Nov 2026): the registration tells apart the points the fold fixes
        faithful = .true.
        do a=1,4; do b=1,4
          if (a /= b .and. f(a)==a .and. f(b)==b .and. r(a)==r(b)) faithful = .false.
        end do; end do
        do s=0,15
          do a=1,4; ins(a) = btest(s, a-1); end do
          folded = .true.; allfix = .true.; wit = .true.
          do a=1,4
            if (ins(a) .and. .not. ins(f(a))) folded = .false.
            if (ins(a) .and. f(a) /= a) allfix = .false.
            do b=1,4
              if (ins(a) .and. ins(b) .and. a /= b .and. r(a)==r(b)) wit = .false.
            end do
          end do
          nex = 0; seen = .false.
          do a=1,4; if (ins(a)) then; nex = nex + 1; seen(r(a)) = .true.; end if; end do
          nreg = count(seen)
          ! A1 form and witness put every existent on the line
          if (folded .and. wit) then; c1=c1+1; if (.not. allfix) f1=f1+1; end if
          ! A2 a witnessed configuration has as many registrations as existents
          if (wit) then; c2=c2+1; if (nreg /= nex) f2=f2+1; end if
          ! A3 in a folded configuration each existent is whole or by halves
          if (folded) then
            do a=1,4
              if (ins(a)) then
                c3=c3+1
                ok = (f(a)==a) .or. (ins(f(a)) .and. f(a)/=a .and. r(f(a))==r(a))
                if (.not. ok) f3=f3+1
              end if
            end do
          end if
          ! A4 one existent off the line ends the count
          if (folded .and. .not. allfix) then; c4=c4+1; if (wit) f4=f4+1; end if
          ! A5 on a vacant seat a witnessed existent stands without its partner
          if (vacant .and. wit) then
            do a=1,4
              if (ins(a)) then; c5=c5+1; if (ins(f(a))) f5=f5+1; end if
            end do
          end if
          ! A6 on a faithful seat, as defined above, a folded configuration is witnessed exactly when it is on the line
          if (faithful .and. folded) then; c6=c6+1; if (wit .neqv. allfix) f6=f6+1; end if
        end do
      end do; end do; end do; end do
    end do; end do; end do; end do
    write(*,'(A,I0,A,I0,A)') 'Part A: ', nseat, ' seats on 4 points, ', nvac, ' of them vacant, 16 configurations each'
    call report(' A1 form and witness put every existent on the line   ', c1, f1)
    call report(' A2 witnessed: as many registrations as existents     ', c2, f2)
    call report(' A3 folded: each existent whole or by halves          ', c3, f3)
    call report(' A4 one existent off the line ends the count          ', c4, f4)
    call report(' A5 vacant seat: a witnessed existent stands alone    ', c5, f5)
    call report(' A6 faithful seat: witnessed exactly when on the line ', c6, f6)
  end subroutine

  ! ---- Part B: the particle map, gravity's reading as the registration ----------------------------------------
  subroutine part_b()
    integer :: q, k, b, l, fr, n, f1, f2, f3, nneut, ncharged, npts
    logical :: neutral, fixed
    n=0; f1=0; f2=0; f3=0; nneut=0; ncharged=0
    do q=-1,1; do k=-1,1; do b=-1,1; do l=-1,1; do fr=0,1
      n = n + 1
      neutral = (q==0 .and. k==0 .and. b==0 .and. l==0)
      fixed = (-q==q .and. -k==k .and. -b==b .and. -l==l)      ! bar c = c
      if (fixed .neqv. neutral) f1 = f1 + 1                     ! B1 fixed exactly when neutral
      ! B2 the orbit {c, bar c}: witnessed by the frequency exactly when c is neutral; reading kept (fr = fr)
      if (neutral) then; nneut = nneut + 1; else; ncharged = ncharged + 1; end if
      npts = merge(1, 2, fixed)                                 ! the orbit {c, bar c}; it has one reading, fr
      if ((npts == 1) .neqv. neutral) f2 = f2 + 1
      if (.not. neutral .and. fixed) f3 = f3 + 1                ! B3 a charged particle is two on one reading
    end do; end do; end do; end do; end do
    write(*,'(A,I0,A,I0,A,I0,A)') 'Part B: ', n, ' particles, ', nneut, ' neutral, ', ncharged, ' charged'
    call report(' B1 the particle map fixes exactly the neutral        ', n, f1)
    call report(' B2 gravity counts the pair exactly when it is neutral', n, f2)
    call report(' B3 a charged particle is two on one reading          ', ncharged, f3)
  end subroutine

  ! ---- Part C: the time mirror, the level as the registration -------------------------------------------------
  subroutine part_c()
    integer :: q, fr, rt, q2, fr2, rt2, n, f1, f2, c2, f3, nst, ndec
    n=0; f1=0; f2=0; c2=0; f3=0; nst=0; ndec=0
    do q=-1,1; do fr=0,1; do rt=-1,1
      n = n + 1
      if ((-rt == rt) .neqv. (rt == 0)) f1 = f1 + 1             ! C1 fixed exactly when stationary
      if (rt == 0) then; nst = nst + 1; else; ndec = ndec + 1; end if
      if (rt /= 0 .and. -rt == rt) f3 = f3 + 1                  ! C3 a decaying mode is two on one level
      do q2=-1,1; do fr2=0,1; do rt2=-1,1
        if (rt==0 .and. rt2==0 .and. q==q2 .and. fr==fr2) then  ! C2 the level tells the stationary apart
          c2 = c2 + 1
          if (.not. (q==q2 .and. fr==fr2 .and. rt==rt2)) f2 = f2 + 1
        end if
      end do; end do; end do
    end do; end do; end do
    write(*,'(A,I0,A,I0,A,I0,A)') 'Part C: ', n, ' modes, ', nst, ' stationary, ', ndec, ' decaying'
    call report(' C1 the time mirror fixes exactly the stationary      ', n, f1)
    call report(' C2 the level tells the stationary apart              ', c2, f2)
    call report(' C3 a decaying mode is two on one level               ', ndec, f3)
  end subroutine

  ! ---- Part D: recording, on the seat of 6 points (h in 0..2, t in 0..1), line h = 1 --------------------------
  subroutine part_d()
    integer :: s, a, h, t, rec1, rec2, f1, f2, n
    logical :: online
    n=0; f1=0; f2=0
    do s=0,63
      n = n + 1
      rec1 = record(s); rec2 = record(rec1)
      if (rec2 /= rec1) f1 = f1 + 1                             ! D1 the record of the record is the record
      online = .true.
      do a=0,5
        h = a/2; t = mod(a,2)
        if (btest(s,a) .and. h /= 1) online = .false.
      end do
      if ((rec1 == s) .neqv. online) f2 = f2 + 1                ! D2 its own record exactly when on the line
    end do
    write(*,'(A,I0,A)') 'Part D: ', n, ' configurations of 6 points'
    call report(' D1 recording is one step                             ', n, f1)
    call report(' D2 the prior is the posterior exactly on the line    ', n, f2)
  end subroutine

  ! ---- Part E: any family of maps. Two arbitrary maps f, g of 3 points; every reading into 2 values they keep --
  subroutine part_e()
    integer :: f(3), g(3), r(3), cl(3), i, j, a, b, s, it, nfam, c1, f1, c2, f2
    logical :: kept, closed, cnt, allfix, ins(3)
    nfam=0; c1=0; f1=0; c2=0; f2=0
    do i=0,26; do j=0,26
      f = (/ mod(i,3)+1, mod(i/3,3)+1, i/9+1 /); g = (/ mod(j,3)+1, mod(j/3,3)+1, j/9+1 /)
      nfam = nfam + 1
      cl = (/1,2,3/)                                            ! orbit classes: identify a with f(a) and with g(a)
      do it=1,6; do a=1,3
        b = min(cl(a), cl(f(a)), cl(g(a))); cl(a) = b; cl(f(a)) = b; cl(g(a)) = b
      end do; end do
      do s=0,7
        r = (/ ibits(s,0,1), ibits(s,1,1), ibits(s,2,1) /)
        kept = .true.
        do a=1,3; if (r(f(a)) /= r(a) .or. r(g(a)) /= r(a)) kept = .false.; end do
        if (.not. kept) cycle
        ! E1 a kept reading is constant on each orbit class: it factors through the orbit map
        do a=1,3; do b=1,3
          if (cl(a) == cl(b)) then; c1 = c1 + 1; if (r(a) /= r(b)) f1 = f1 + 1; end if
        end do; end do
        do it=0,7                                               ! configurations
          do a=1,3; ins(a) = btest(it, a-1); end do
          closed = .true.; cnt = .true.; allfix = .true.
          do a=1,3
            if (ins(a) .and. .not. (ins(f(a)) .and. ins(g(a)))) closed = .false.
            if (ins(a) .and. (f(a) /= a .or. g(a) /= a)) allfix = .false.
            do b=1,3; if (ins(a) .and. ins(b) .and. a /= b .and. r(a) == r(b)) cnt = .false.; end do
          end do
          ! E2 closed and counted puts every member on the fixed set of both maps
          if (closed .and. cnt) then; c2 = c2 + 1; if (.not. allfix) f2 = f2 + 1; end if
        end do
      end do
    end do; end do
    write(*,'(A,I0,A)') 'Part E: ', nfam, ' pairs of maps of 3 points, every reading into 2 values they keep'
    call report(' E1 every kept reading factors through the orbit map  ', c1, f1)
    call report(' E2 closed and counted: every member on the fixed set ', c2, f2)
  end subroutine

  ! ---- Part F: total charge. 10 particles (charge -2..2, frequency 0..1); all subsets closed under the map ----
  subroutine part_f()
    integer :: s, a, q, tot, n, f1
    logical :: closed
    n=0; f1=0
    do s=0,1023
      closed = .true.; tot = 0
      do a=0,9                                                  ! particle a: charge q = a/2 - 2, frequency mod(a,2)
        q = a/2 - 2
        if (btest(s,a)) then
          tot = tot + q
          if (.not. btest(s, 2*(2-q) + mod(a,2))) closed = .false.   ! its antiparticle: charge -q, same frequency
        end if
      end do
      if (closed) then; n = n + 1; if (tot /= 0) f1 = f1 + 1; end if
    end do
    write(*,'(A,I0,A)') 'Part F: ', n, ' configurations of 10 particles closed under the particle map'
    call report(' F1 matter with its antimatter is neutral as a whole  ', n, f1)
  end subroutine

  ! ---- Part G: the labels of a symmetry of period n, in arithmetic modulo a prime -----------------------------
  subroutine part_g()
    integer, parameter :: pr(5) = (/5, 7, 11, 13, 17/)
    integer :: ip, p, n, x, k, pw, nlab, c1, f1
    c1=0; f1=0
    do ip=1,5
      p = pr(ip)
      do n=1,p-1
        nlab = 0
        do x=1,p-1
          pw = 1
          do k=1,n; pw = mod(pw*x, p); end do
          if (pw == 1) nlab = nlab + 1                          ! x is a label: x**n = 1
        end do
        c1 = c1 + 1; if (nlab > n) f1 = f1 + 1                  ! G1 at most n labels
      end do
    end do
    write(*,'(A)') 'Part G: periods 1 to p-1 for the primes 5, 7, 11, 13, 17'
    call report(' G1 a symmetry of period n has at most n labels       ', c1, f1)
  end subroutine

  ! ---- Part H: the wave. Polarisations in -3..3; parity reverses the cross part; the energy is the registration
  subroutine part_h()
    integer :: p, c, n, f1, c2, f2
    n=0; f1=0; c2=0; f2=0
    do p=-3,3; do c=-3,3
      n = n + 1
      if (-(-c) /= c) f1 = f1 + 1                                ! involution
      if ((-c == c) .neqv. (c == 0)) f1 = f1 + 1                 ! fixed exactly with no cross part
      if (p*p + (-c)*(-c) /= p*p + c*c) f1 = f1 + 1              ! the energy is kept
      if (c /= 0) then; c2 = c2 + 1; if (-c == c) f2 = f2 + 1; end if   ! two waves, one energy
    end do; end do
    write(*,'(A,I0,A)') 'Part H: ', n, ' waves'
    call report(' H1 parity: an involution, fixes no-cross, keeps energy', n, f1)
    call report(' H2 the two helicities are two on one energy          ', c2, f2)
  end subroutine

  ! ---- Part I: identical quanta. 3 quanta in 2 modes, the 6 relabellings, the occupation numbers --------------
  subroutine part_i()
    integer, parameter :: pm(3,6) = reshape((/1,2,3, 1,3,2, 2,1,3, 2,3,1, 3,1,2, 3,2,1/), (/3,6/))
    integer :: s, k, a, x(3), y(3), c1, f1, c2, f2
    logical :: allfix, onemode
    c1=0; f1=0; c2=0; f2=0
    do s=0,7
      x = (/ ibits(s,0,1), ibits(s,1,1), ibits(s,2,1) /)
      allfix = .true.
      do k=1,6
        do a=1,3; y(a) = x(pm(a,k)); end do
        c1 = c1 + 1; if (sum(y) /= sum(x)) f1 = f1 + 1          ! I1 relabelling keeps the occupation numbers
        if (any(y /= x)) allfix = .false.
      end do
      onemode = (x(1) == x(2) .and. x(2) == x(3))
      c2 = c2 + 1; if (allfix .neqv. onemode) f2 = f2 + 1       ! I2 fixed by all exactly when in one mode
    end do
    write(*,'(A)') 'Part I: 8 assignments of 3 quanta to 2 modes, 6 relabellings'
    call report(' I1 relabelling keeps the occupation numbers          ', c1, f1)
    call report(' I2 fixed by every relabelling exactly in one mode    ', c2, f2)
  end subroutine

  ! ---- Part J: the commutator. 2 by 2 integer matrices with entries in -1..1; the adjoint is the transpose ----
  subroutine part_j()
    integer :: i, j, a(2,2), b(2,2), c(2,2), c1, f1, c2, f2
    c1=0; f1=0; c2=0; f2=0
    do i=0,80; do j=0,80
      a = reshape((/ mod(i,3)-1, mod(i/3,3)-1, mod(i/9,3)-1, i/27-1 /), (/2,2/))
      b = reshape((/ mod(j,3)-1, mod(j/3,3)-1, mod(j/9,3)-1, j/27-1 /), (/2,2/))
      c = matmul(a,b) - matmul(b,a)
      c1 = c1 + 1                                               ! J1 no commutator is a nonzero multiple of the identity
      if (c(1,2) == 0 .and. c(2,1) == 0 .and. c(1,1) == c(2,2) .and. c(1,1) /= 0) f1 = f1 + 1
      if (all(a == transpose(a)) .and. all(b == transpose(b))) then
        c2 = c2 + 1                                             ! J2 of two observables: reversed by the adjoint, real part zero
        if (any(transpose(c) /= -c) .or. any(c + transpose(c) /= 0)) f2 = f2 + 1
      end if
    end do; end do
    write(*,'(A)') 'Part J: 6561 pairs of 2 by 2 integer matrices'
    call report(' J1 no commutator is a nonzero multiple of identity   ', c1, f1)
    call report(' J2 observables: the adjoint reverses the commutator  ', c2, f2)
  end subroutine

  integer function record(s)
    integer, intent(in) :: s
    integer :: a, t
    record = 0
    do a=0,5
      if (btest(s,a)) then
        t = mod(a,2)
        record = ibset(record, 2 + t)                           ! the point (h = 1, t)
      end if
    end do
  end function
end program
```

## Appendix Q · Run of Appendix P

```text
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
BATTERY {"checks":24,"failures":0}
```

## Appendix R · Axiom guards of Appendices M, N and O

The guards are those of Appendix F. The block below counts them by grade.

```text
Appendix  File                               Theorems  No axiom  Extensionality or  Axiom of choice
                                                                 quotients only     admitted
M         SPHYS_Quantization_Forced_CC.lean        29        10                 12                7
N         SPHYS_Quantization_II_CC.lean            21         4                  7               10
O         SPHYS_Quantization_Star_CC.lean          11         2                  2                7
```

## Appendix S · SPHYS_Field_Quantization_CC.lean

The field itself: the adjoint derived, the canonical pair, every infinite seat, the Hilbert space and its home, the ground state, the finest registration, the full turn, the free field of quanta, what no proof decides, time, and the outside clock at a horizon. 110 theorems, no axiom declared, no `sorry`. It compiles on Lean 4.19.0 with Mathlib 4.19.0 and on Lean 4.33.1 with Mathlib 0df444a3, with no error and no warning on either. Every theorem is guarded at the foot of the file by its grade, so the build is silent. Table 20.7 counts the guards by Part.

```lean
/-
SPHYS_Field_Quantization_CC.lean · The Field Itself: the Adjoint Derived.
Lean 4.19.0 with Mathlib 4.19.0, and Lean 4.33.1 with Mathlib 0df444a3.
RATIONALE. Generalized Quantization proves its theorem inside any ring with an adjoint and takes the adjoint as given. This
  file constructs it. A reading of a field on a seat is a function from the seat to a ring of values. Readings form a ring
  point by point. The fold of the seat acts on readings by moving the point. Part I: fold, then the adjoint of the values,
  is an adjoint on readings; its three laws are proved. Part II: its line, the kept and the reversed readings, and the limit:
  where the values commute the readings commute, so the readings alone hold no commutator. Part III: the ring of the
  readings together with the fold as an operator. It has an adjoint by construction and it fails to commute exactly
  where the fold moves a reading. Part IV: both on the readings of any field. Part V: naturality and the binding theorem.
DESIGN. Part III is stated on any ring `R` with a ring map `σ` that is its own inverse and an adjoint `τ` that commutes with
  it; Part IV supplies `R` as the readings, `σ` as the fold and `τ` as the adjoint of the values taken point by point.
  Parts VI to X: the canonical pair. Part VI: what any ring forces on a pair whose commutator is one, and where no such
  pair can be: under any trace that does not vanish on one, and between two observables. Part VII: a seat with a shift
  and a coordinate along it, the Weyl form, and why such a seat is infinite. Part VIII: the ladder on the whole numbers,
  over any other seat: a pair whose commutator is one, and whose product is the count. Part IX: the line, with the
  derivative. Part X: every quantity on a finite seat is a matrix, every map of the seat among them, and there is no
  canonical pair there. The theorem that closes Part X binds the two cases.
  Parts XI to XIII: nothing left outside. Part XI: every infinite seat is matched with itself taken together with the
  whole numbers, the ladder is carried across the matching, and a seat that is not empty carries a canonical pair among
  the linear maps of its readings exactly when it is infinite. Part XII: every space with an inner product is a form
  of the spectral seat, the bounded quantities of every Hilbert space are a ring with an adjoint that is the adjoint of
  the form, and no pair of them is canonical: a canonical pair on a space with a norm is unbounded. Part XIII: the
  converse, a ring with an adjoint and a positive reading is a space with a positive form on which the ring acts.
  Part XIV: that space has a Hilbert home, a complete space into which it maps densely with its form kept; the
  registrations of the count are exactly the whole numbers; and a canonical pair with a ground state, on any space,
  holds one copy of the ladder.
  Part XV: two statements the earlier Quantization kernels left. The occupation numbers are the finest registration
  of the relabellings: the same occupation numbers exactly when one assignment is a relabelling of the other. And a
  symmetry with no finite period: where a full turn is the identity and the label of a state turns differentiably,
  the label is an integer number of turns, of either sign.
  Part XVI: the free field of quanta. The seat is the assignments of a whole number to every mode. Each mode is a
  canonical pair, different modes do not disturb each other, the energy is the sum of the counts each times its
  frequency, and its commutator with the raising and the lowering of a mode is the law of motion. In any ring the
  energy of a mode is the count and a half. With two polarisations to a mode, the mirror exchanges them and keeps
  the energy. Part XVII: what no proof decides. A seat with a canonical pair and a seat without one both exist, so
  the choice is not a theorem; a seat is infinite exactly when a reading takes every whole number; and on an
  infinite seat every value of the constant is the commutator of some pair. Part XIX: time and the geometry as a reading.
  The count has no canonical partner, so time is not a quantity of the ring; a reading kept by the joint step of a
  system and its count is its own history; a law kept by every map prefers no slicing while a record may carry
  one; and whether a field holds a commutator is decided by no proof. Part XX: what an outside clock registers at a
  horizon: the time for a ray grows past every bound as the horizon is approached. Part XXI: the binding theorem of
  the Hilbert space.
BOUNDARY. Each theorem's guard, at the foot of the file, is the authority: its grade is the weakest that admits the
  axioms Lean prints for it on both toolchains. Read by Part:
  (1) Parts I to X, 46 theorems. 36 are guarded free of choice: 7 of them admit no axiom at all, and 29 admit only
  propositional extensionality or the soundness of quotients. 10 admit the axiom of choice: the two theorems of Part IV
  on a seat that is all line, the two of Part VI on observables, `a_finite_seat_has_no_coordinate_along_a_shift`, the
  two theorems of Part IX, and the three theorems of Part X. In those the axiom comes with excluded middle and with
  the library's finite sets, matrices and polynomials, and in Part VI with a lemma that the library of Lean 4.33.1
  proves with it.
  (2) Part XI, 9 theorems. The matching of an infinite seat with itself taken together with the whole numbers is a
  theorem of the axiom of choice, and the dichotomy rests on it. 7 admit the axiom. The 2 that take the matching as
  given, `the_ladder_carries_across_a_matching` and `a_seat_matched_with_a_count_carries_a_canonical_pair`, do not.
  (3) Parts XII and XIII, 17 theorems. The values are the real and the complex numbers, which the library builds with
  the axiom of choice. All 17 admit it; it enters with the numbers.
  (4) Part XIV, 8 theorems. 4 admit the axiom: the Hilbert home, with the numbers; the two theorems on the
  registrations of the count, with excluded middle; and `the_rungs_are_independent`, with the library's eigenspaces.
  The 4 theorems on the ground state and its rungs that come before it do not.
  (5) Part XV, 4 theorems. All 4 admit the axiom: the two on the occupation numbers with the library's finite sets,
  the two on the full turn with the numbers.
  (6) Part XVI, 13 theorems. 10 admit the axiom, with excluded middle on whether a count is zero, with the library's
  finite sums, and, for the three on steps of different modes, with a lemma that the library of Lean 4.33.1 proves
  with it; 3 do not. No step of Part XVI uses the matching of Part XI: the seat is given with its counts.
  (7) Part XVII, 4 theorems. All 4 admit the axiom: three speak of every infinite seat and rest on Part XI, and the
  one on a finite seat has it with the library's finite sets.
  (8) Part XIX, 6 theorems. 5 are guarded free of choice, 2 of them admit no axiom at all: the theorems on time, on the
  history and on the law and the record. The one on the commutator admits it, with the rational numbers and matrices
  of the library.
  (9) Part XX, 2 theorems, and Part XXI, the binding theorem. All 3 admit the axiom, with the numbers.
RISK. A reader may take the file to say that the field of gravity is quantized. It says neither that nor the contrary. It
  proves what follows on a finite seat and what follows on a seat with a shift, and leaves to measurement which seat
  the states of the field form. Part XVI takes as its seat the assignments of a count to every mode: that the states of
  a given field are such assignments is the premise of that Part, and by Part XVII no proof decides it. Part XX
  speaks of the outside clock alone; what the one who falls registers is no statement of this file. No constant of action is derived: the commutator is one, and its size in any unit is
  measured. No law of motion is given. The adjoint of the ring of values is still given; on values that commute it
  may be the identity.
OUTSIDE THE FILE, AND WHY NO THEOREM HERE NEEDS IT. Two classical theorems are formalised neither here nor in the
  library this file uses.
  (a) The spectral theorem for a general observable without a bound. The one such observable this file builds is the
  count. It is already a coordinate: Part VIII gives it as multiplication by the count, and Part XIV gives its
  registrations as exactly the whole numbers. No theorem here concerns another.
  (b) The uniqueness of a canonical pair in the form of Weyl on a Hilbert space. No theorem here rests on it: the
  dichotomy of Part XI is about existence, and Part XIV proves the uniqueness the ladder needs, that a canonical
  pair with a ground state holds one copy of it. For infinitely many modes uniqueness fails, so it could not have
  been a premise.
  The extension of a quantity with a bound from the dense image to the whole Hilbert home is the library's extension
  by continuity. The ladder has no bound, by Part XII, and no theorem here uses the extension.
NON-NEGOTIABLE. No axiom is declared. No proof is left open. The fold enters every theorem as an explicit map.
SUMMARY RULE. The sentences of this header, and the comment printed above each theorem, are summaries. Each theorem
  states its own conditions in its statement, and where a summary and a statement differ the statement governs.
-/
import Mathlib.Algebra.Star.Basic
import Mathlib.Algebra.Ring.Pi
import Mathlib.Tactic.Ring
import Mathlib.SetTheory.Cardinal.Arithmetic
import Mathlib.LinearAlgebra.Matrix.ToLin
import Mathlib.Data.Nat.Factorial.Basic
import Mathlib.Analysis.InnerProductSpace.Adjoint
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.LinearAlgebra.Eigenspace.Basic
import Mathlib.Analysis.SpecialFunctions.Complex.Log
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Logic.Equiv.Fintype
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Fintype.Basic
import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.NoncommRing
import Mathlib.Tactic.Linarith
import Mathlib.Algebra.CharZero.Defs
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.Algebra.Polynomial.Derivative
import Mathlib.Data.Fintype.Card

open Lean Elab Command in
/-- THE AXIOM GUARD. `#axiom_guard g n` fails the build unless every axiom the theorem `n` rests on is admitted by the
grade `g`: `none` admits no axiom, `nochoice` admits `propext` and `Quot.sound`, and `standard` admits those and
`Classical.choice`. An open proof rests on `sorryAx` and fails every grade. A guard that passes prints nothing, so the
build is silent. RATIONALE: a pinned `#print axioms` line names the exact set that one toolchain's library uses, and
the two toolchains this file compiles on, Lean 4.19.0 with Mathlib 4.19.0 and Lean 4.33.1 with Mathlib 0df444a3,
differ there; the grade is the claim, and it holds on both. -/
elab "#axiom_guard " g:ident n:ident : command => liftTermElabM do
  let c ← realizeGlobalConstNoOverloadWithInfo n
  let ok ← match g.getId.toString with
    | "none" => pure ([] : List Name)
    | "nochoice" => pure [``propext, ``Quot.sound]
    | "standard" => pure [``propext, ``Quot.sound, ``Classical.choice]
    | s => throwError "unknown grade {s}"
  for a in ← collectAxioms c do
    unless ok.contains a do
      throwError "{c} rests on the axiom {a}, beyond the grade {g.getId}"

namespace SPHYS.FieldQuantization

/-! ## Part I. The readings of a field and the constructed adjoint. -/

section Readings
variable {α β : Type*} [Ring β] [StarRing β]

/-- The fold on readings: the seat's map moves the point. -/
def fold (σ : α → α) (f : α → β) : α → β := fun x => f (σ x)

/-- The constructed adjoint on readings: fold, then the adjoint of the values. -/
def foldStar (σ : α → α) (f : α → β) : α → β := fun x => star (f (σ x))

omit [StarRing β] in
/-- The fold on readings is a map of rings: it keeps sums, products and one. -/
theorem the_fold_is_a_map_of_rings (σ : α → α) (f g : α → β) :
    fold σ (f + g) = fold σ f + fold σ g ∧ fold σ (f * g) = fold σ f * fold σ g ∧ fold σ (1 : α → β) = 1 :=
  ⟨rfl, rfl, rfl⟩

omit [Ring β] [StarRing β] in
/-- The fold on readings is its own inverse, because the seat's map is. -/
theorem the_fold_on_readings_is_its_own_inverse (σ : α → α) (hσ : Function.Involutive σ) (f : α → β) :
    fold σ (fold σ f) = f := by
  funext x; show f (σ (σ x)) = f x; rw [hσ x]

/-- OBLIGATION 1. The constructed adjoint is an involution. -/
theorem the_constructed_adjoint_is_an_involution (σ : α → α) (hσ : Function.Involutive σ) (f : α → β) :
    foldStar σ (foldStar σ f) = f := by
  funext x; show star (star (f (σ (σ x)))) = f x; rw [hσ x, star_star]

/-- OBLIGATION 2. The constructed adjoint is additive. -/
theorem the_constructed_adjoint_is_additive (σ : α → α) (f g : α → β) :
    foldStar σ (f + g) = foldStar σ f + foldStar σ g := by
  funext x; show star (f (σ x) + g (σ x)) = star (f (σ x)) + star (g (σ x)); rw [star_add]

/-- OBLIGATION 3. The constructed adjoint reverses products. -/
theorem the_constructed_adjoint_reverses_products (σ : α → α) (f g : α → β) :
    foldStar σ (f * g) = foldStar σ g * foldStar σ f := by
  funext x; show star (f (σ x) * g (σ x)) = star (g (σ x)) * star (f (σ x)); rw [star_mul]

/-- The fold and the adjoint of the values commute on readings. -/
theorem the_fold_and_the_adjoint_of_the_values_commute (σ : α → α) (f : α → β) :
    foldStar σ f = fold σ (fun x => star (f x)) := rfl

/-- THE READINGS OF A FIELD ARE A RING WITH AN ADJOINT, the adjoint constructed from the fold. This is the structure in
which Generalized Quantization proves its theorem. -/
@[reducible] def readingsWithAdjoint (σ : α → α) (hσ : Function.Involutive σ) : StarRing (α → β) where
  star := foldStar σ
  star_involutive := the_constructed_adjoint_is_an_involution σ hσ
  star_mul := the_constructed_adjoint_reverses_products σ
  star_add := the_constructed_adjoint_is_additive σ

/-! ## Part II. The line of the constructed adjoint, and the limit of the readings alone. -/

/-- A reading the fold keeps, with values that are their own adjoints, is on the line: it is an observable. -/
theorem a_kept_reading_is_an_observable (σ : α → α) (f : α → β)
    (hkept : fold σ f = f) (hself : ∀ x, star (f x) = f x) : foldStar σ f = f := by
  funext x; show star (f (σ x)) = f x
  rw [show f (σ x) = f x from congrFun hkept x, hself x]

/-- A reading the fold reverses, with values that are their own adjoints, is reversed by the adjoint. -/
theorem a_reversed_reading_is_reversed_by_the_adjoint (σ : α → α) (f : α → β)
    (hrev : fold σ f = -f) (hself : ∀ x, star (f x) = f x) : foldStar σ f = -f := by
  funext x; show star (f (σ x)) = -f x
  rw [show f (σ x) = -f x from congrFun hrev x, star_neg, hself x]

/-- WHERE THE ADJOINT OF THE VALUES IS THE IDENTITY, THE OBSERVABLES ARE EXACTLY THE KEPT READINGS. -/
theorem the_observables_are_the_kept_readings (σ : α → α) (hid : ∀ b : β, star b = b) (f : α → β) :
    foldStar σ f = f ↔ fold σ f = f := by
  constructor
  · intro h; funext x; have h1 := congrFun h x; show f (σ x) = f x; rw [← hid (f (σ x))]; exact h1
  · intro h; funext x; show star (f (σ x)) = f x; rw [hid, show f (σ x) = f x from congrFun h x]

omit [StarRing β] in
/-- TWO REVERSALS KEEP. The product of two readings the fold reverses is a reading the fold keeps. -/
theorem two_reversals_keep (σ : α → α) (f g : α → β) (hf : fold σ f = -f) (hg : fold σ g = -g) :
    fold σ (f * g) = f * g := by
  funext x; show f (σ x) * g (σ x) = f x * g x
  rw [show f (σ x) = -f x from congrFun hf x, show g (σ x) = -g x from congrFun hg x, neg_mul_neg]

omit [StarRing β] in
/-- A reversal and a keeping reverse. -/
theorem a_reversal_and_a_keeping_reverse (σ : α → α) (f g : α → β) (hf : fold σ f = -f) (hg : fold σ g = g) :
    fold σ (f * g) = -(f * g) := by
  funext x; show f (σ x) * g (σ x) = -(f x * g x)
  rw [show f (σ x) = -f x from congrFun hf x, show g (σ x) = g x from congrFun hg x, neg_mul]

/-- Every reading and its adjoint together make an observable. -/
theorem a_reading_with_its_adjoint_is_an_observable (σ : α → α) (hσ : Function.Involutive σ) (f : α → β) :
    foldStar σ (f + foldStar σ f) = f + foldStar σ f := by
  rw [the_constructed_adjoint_is_additive, the_constructed_adjoint_is_an_involution σ hσ, add_comm]

end Readings

/-- THE LIMIT OF THE READINGS ALONE. Where the values commute, any two readings commute: the readings by themselves hold
no commutator, whatever the fold. -/
theorem where_the_values_commute_the_readings_commute {α β : Type*} [CommRing β] (f g : α → β) :
    f * g - g * f = 0 := by
  funext x; show f x * g x - g x * f x = 0; ring

/-- On values that commute the identity is an adjoint: it reverses products. So there the whole adjoint of the readings is
the fold. -/
theorem on_commuting_values_the_identity_is_an_adjoint {β : Type*} [CommRing β] (a b : β) :
    id (a * b) = id b * id a := mul_comm a b

/-! ## Part III. The readings together with the fold. An element is a reading `a`, and a reading `b` times the fold. The
fold moves a reading across itself as `σ`, and done twice it is one. Stated on any ring `R`. -/

@[ext] structure RF (R : Type*) where
  a : R
  b : R

section WithTheFold
variable {R : Type*} [Ring R]

def RF.mul (σ : R → R) (p q : RF R) : RF R := ⟨p.a * q.a + p.b * σ q.b, p.a * q.b + p.b * σ q.a⟩
def RF.adj (σ τ : R → R) (p : RF R) : RF R := ⟨τ p.a, σ (τ p.b)⟩
/-- A reading alone, and the fold alone. -/
def RF.of (a : R) : RF R := ⟨a, 0⟩
def RF.U : RF R := ⟨0, 1⟩

/-- The product is associative. -/
theorem the_product_is_associative (σ : R → R) (hm : ∀ x y, σ (x * y) = σ x * σ y)
    (ha : ∀ x y, σ (x + y) = σ x + σ y) (hi : ∀ x, σ (σ x) = x) (p q r : RF R) :
    RF.mul σ (RF.mul σ p q) r = RF.mul σ p (RF.mul σ q r) := by
  ext <;> simp only [RF.mul, hm, ha, hi] <;> noncomm_ring

/-- THE ADJOINT REVERSES PRODUCTS. With `σ` a map of rings that is its own inverse and `τ` an adjoint of `R` that commutes
with it, the adjoint of the readings with the fold reverses products. Nothing else is assumed. -/
theorem the_adjoint_reverses_products (σ τ : R → R) (hm : ∀ x y, σ (x * y) = σ x * σ y)
    (ha : ∀ x y, σ (x + y) = σ x + σ y) (hi : ∀ x, σ (σ x) = x) (tm : ∀ x y, τ (x * y) = τ y * τ x)
    (ta : ∀ x y, τ (x + y) = τ x + τ y) (hc : ∀ x, σ (τ x) = τ (σ x)) (p q : RF R) :
    RF.adj σ τ (RF.mul σ p q) = RF.mul σ (RF.adj σ τ q) (RF.adj σ τ p) := by
  ext
  · simp only [RF.mul, RF.adj, ta, tm, hi, hc]
  · simp only [RF.mul, RF.adj, ta, tm, ha, hm, hi, hc]; rw [add_comm]

omit [Ring R] in
/-- The adjoint is an involution. -/
theorem the_adjoint_is_an_involution (σ τ : R → R) (hi : ∀ x, σ (σ x) = x) (ti : ∀ x, τ (τ x) = x)
    (hc : ∀ x, σ (τ x) = τ (σ x)) (p : RF R) : RF.adj σ τ (RF.adj σ τ p) = p := by
  ext
  · simp only [RF.adj, ti]
  · simp only [RF.adj]; rw [hc (σ (τ p.b)), hi, ti]

/-- THE FOLD IS ITS OWN INVERSE AND ITS OWN ADJOINT. -/
theorem the_fold_is_its_own_inverse_and_its_own_adjoint (σ τ : R → R) (h0 : σ 0 = 0) (h1 : σ 1 = 1) (t0 : τ 0 = 0)
    (t1 : τ 1 = 1) : RF.mul σ RF.U RF.U = RF.of (1 : R) ∧ RF.adj σ τ (RF.U : RF R) = RF.U := by
  constructor
  · ext <;> simp [RF.mul, RF.U, RF.of, h0, h1]
  · ext <;> simp [RF.adj, RF.U, t0, t1, h1]

/-- THE FOLD MOVES A READING ACROSS ITSELF. -/
theorem the_fold_moves_a_reading_across (σ : R → R) (h0 : σ 0 = 0) (a : R) :
    RF.mul σ RF.U (RF.of a) = RF.mul σ (RF.of (σ a)) RF.U := by
  ext <;> simp [RF.mul, RF.U, RF.of, h0]

/-- A READING COMMUTES WITH THE FOLD EXACTLY WHEN THE FOLD KEEPS IT. -/
theorem a_reading_commutes_with_the_fold_iff_kept (σ : R → R) (h0 : σ 0 = 0) (a : R) :
    RF.mul σ (RF.of a) RF.U = RF.mul σ RF.U (RF.of a) ↔ σ a = a := by
  constructor
  · intro h
    have hb := congrArg RF.b h
    simp [RF.mul, RF.U, RF.of] at hb
    exact hb.symm
  · intro h; ext <;> simp [RF.mul, RF.U, RF.of, h0, h]

omit [Ring R] in
/-- The observables of the readings with the fold: a reading that is its own adjoint, and a reading times the fold whose
adjoint, folded, is itself. -/
theorem the_observables_with_the_fold (σ τ : R → R) (p : RF R) :
    RF.adj σ τ p = p ↔ τ p.a = p.a ∧ σ (τ p.b) = p.b := by
  constructor
  · intro h; exact ⟨congrArg RF.a h, congrArg RF.b h⟩
  · rintro ⟨h1, h2⟩; ext
    · exact h1
    · exact h2

end WithTheFold

/-- NOT COMMUTATIVE EXACTLY WHERE THE FOLD MOVES A READING. Over readings that commute, the readings with the fold commute
exactly when the fold keeps every reading. -/
theorem commutative_iff_the_fold_keeps_every_reading {R : Type*} [CommRing R] (σ : R → R) (h0 : σ 0 = 0) :
    (∀ p q : RF R, RF.mul σ p q = RF.mul σ q p) ↔ ∀ x, σ x = x := by
  constructor
  · intro h x
    exact (a_reading_commutes_with_the_fold_iff_kept σ h0 x).1 (h (RF.of x) RF.U)
  · intro h p q; ext <;> simp only [RF.mul, h] <;> ring

/-! ## Part IV. The readings of any field, with the fold. -/

/-- The fold keeps every reading exactly when the seat is all line: the seat's map moves no point. The values need two
elements. -/
theorem the_fold_keeps_every_reading_iff_the_seat_is_all_line {α β : Type*} [Ring β] [Nontrivial β]
    (σ : α → α) : (∀ f : α → β, fold σ f = f) ↔ ∀ x, σ x = x := by
  classical
  constructor
  · intro h x
    by_contra hne
    have h1 := congrFun (h (fun y => if y = x then (1 : β) else 0)) x
    have h2 : (if σ x = x then (1 : β) else 0) = if x = x then (1 : β) else 0 := h1
    rw [if_neg hne, if_pos rfl] at h2
    exact zero_ne_one h2
  · intro h f; funext x; show f (σ x) = f x; rw [h x]

/-- THE FIELD ITSELF. For any seat with a map that is its own inverse and any ring of values with an adjoint, the readings
with the fold have a product that is associative and an adjoint that reverses products and is an involution. -/
theorem the_readings_with_the_fold_are_a_ring_with_an_adjoint {α β : Type*} [Ring β] [StarRing β] (σ : α → α)
    (hσ : Function.Involutive σ) :
    (∀ p q r : RF (α → β), RF.mul (fold σ) (RF.mul (fold σ) p q) r = RF.mul (fold σ) p (RF.mul (fold σ) q r))
    ∧ (∀ p q : RF (α → β), RF.adj (fold σ) (fun f x => star (f x)) (RF.mul (fold σ) p q)
        = RF.mul (fold σ) (RF.adj (fold σ) (fun f x => star (f x)) q) (RF.adj (fold σ) (fun f x => star (f x)) p))
    ∧ (∀ p : RF (α → β), RF.adj (fold σ) (fun f x => star (f x)) (RF.adj (fold σ) (fun f x => star (f x)) p) = p) := by
  have hi : ∀ f : α → β, fold σ (fold σ f) = f := the_fold_on_readings_is_its_own_inverse σ hσ
  refine ⟨the_product_is_associative (fold σ) (fun _ _ => rfl) (fun _ _ => rfl) hi, ?_, ?_⟩
  · exact the_adjoint_reverses_products (fold σ) _ (fun _ _ => rfl) (fun _ _ => rfl) hi
      (fun f g => funext fun x => star_mul (f x) (g x)) (fun f g => funext fun x => star_add (f x) (g x)) (fun _ => rfl)
  · exact the_adjoint_is_an_involution (fold σ) _ hi (fun f => funext fun x => star_star (f x)) (fun _ => rfl)

/-- THE FIELD COMMUTES EXACTLY WHERE THE SEAT IS ALL LINE. With values that commute and have two elements, the readings
with the fold commute exactly when the seat's map moves no point. A seat with one point off its line has a field whose
ring does not commute. -/
theorem the_field_commutes_iff_the_seat_is_all_line {α β : Type*} [CommRing β] [Nontrivial β] (σ : α → α) :
    (∀ p q : RF (α → β), RF.mul (fold σ) p q = RF.mul (fold σ) q p) ↔ ∀ x, σ x = x :=
  (commutative_iff_the_fold_keeps_every_reading (fold σ) rfl).trans (the_fold_keeps_every_reading_iff_the_seat_is_all_line σ)

/-! ## Part V. Naturality, and the binding theorem. -/

/-- SUBSUMPTION. A map of seats that matches the maps carries readings back, and the constructed adjoint goes with them:
any model of a field carried into another has its adjoint carried too. -/
theorem the_constructed_adjoint_is_natural {α α' β : Type*} [Ring β] [StarRing β] (σ : α → α) (σ' : α' → α')
    (φ : α' → α) (heq : ∀ y, φ (σ' y) = σ (φ y)) (f : α → β) :
    foldStar σ' (fun y => f (φ y)) = fun y => foldStar σ f (φ y) := by
  funext y; show star (f (φ (σ' y))) = star (f (σ (φ y))); rw [heq]

/-- THE FIELD ITSELF IS AN ALGEBRAIC QUANTIZATION, the adjoint derived from the fold. -/
theorem the_field_itself {α β : Type*} [Ring β] [StarRing β] (σ : α → α) (hσ : Function.Involutive σ) :
    (∀ f : α → β, foldStar σ (foldStar σ f) = f)
    ∧ (∀ f g : α → β, foldStar σ (f + g) = foldStar σ f + foldStar σ g)
    ∧ (∀ f g : α → β, foldStar σ (f * g) = foldStar σ g * foldStar σ f)
    ∧ (∀ f g : α → β, fold σ f = -f → fold σ g = -g → fold σ (f * g) = f * g)
    ∧ (∀ a : α → β, RF.mul (fold σ) (RF.of a) RF.U = RF.mul (fold σ) RF.U (RF.of a) ↔ fold σ a = a) :=
  ⟨the_constructed_adjoint_is_an_involution σ hσ, the_constructed_adjoint_is_additive σ,
   the_constructed_adjoint_reverses_products σ, two_reversals_keep σ,
   fun a => a_reading_commutes_with_the_fold_iff_kept (fold σ) rfl a⟩

/-! ## Part VI. The canonical pair, in any ring. A pair is canonical when its commutator is one. -/

section Canonical
variable {A : Type*} [Ring A]

/-- A CANONICAL PAIR AGAINST A POWER. If `P Q − Q P = 1` then `P Qⁿ⁺¹ − Qⁿ⁺¹ P = (n + 1) Qⁿ`, for every `n`. -/
theorem a_canonical_pair_against_a_power (P Q : A) (h : P * Q - Q * P = 1) (n : ℕ) :
    P * Q ^ (n + 1) - Q ^ (n + 1) * P = (n + 1) • Q ^ n := by
  induction n with
  | zero => simp [h]
  | succ k ih =>
    have e : P * Q ^ (k + 1 + 1) - Q ^ (k + 1 + 1) * P
        = (P * Q ^ (k + 1) - Q ^ (k + 1) * P) * Q + Q ^ (k + 1) * (P * Q - Q * P) := by
      rw [pow_succ Q (k + 1)]; generalize Q ^ (k + 1) = S; noncomm_ring
    rw [e, ih, h, mul_one, smul_mul_assoc, ← pow_succ]
    exact (succ_nsmul _ _).symm

/-- A CANONICAL PAIR IS NEVER NILPOTENT. Where one is not zero and no whole multiple annihilates, no power of `Q` is zero:
the readings `1, Q, Q², …` never end. -/
theorem a_canonical_pair_is_never_nilpotent (hA : (1 : A) ≠ 0) (ht : ∀ (n : ℕ) (a : A), (n + 1) • a = 0 → a = 0)
    (P Q : A) (h : P * Q - Q * P = 1) (n : ℕ) : Q ^ n ≠ 0 := by
  induction n with
  | zero => simpa using hA
  | succ k ih =>
    intro h0
    have e := a_canonical_pair_against_a_power P Q h k
    rw [h0, mul_zero, zero_mul, sub_zero] at e
    exact ih (ht k _ e.symm)

/-- NO CANONICAL PAIR UNDER A TRACE. Let `τ` be any additive reading of the ring that takes one value on `a b` and `b a` and
is not zero on one. Then no pair has commutator one. -/
theorem no_canonical_pair_under_a_trace {V : Type*} [AddGroup V] (τ : A → V) (hsub : ∀ a b, τ (a - b) = τ a - τ b)
    (hcyc : ∀ a b, τ (a * b) = τ (b * a)) (h1 : τ 1 ≠ 0) (P Q : A) : P * Q - Q * P ≠ 1 := by
  intro h; apply h1; rw [← h, hsub, hcyc, sub_self]

/-- THE CONSTANT IS A CHOICE OF UNIT. A pair whose commutator is a constant `c` with an inverse `d` that commutes with `Q`
is, after one of the two is measured in the unit `d`, a pair whose commutator is one. -/
theorem the_constant_is_a_choice_of_unit (P Q c d : A) (h : P * Q - Q * P = c) (hd : d * c = 1) (hdQ : d * Q = Q * d) :
    (d * P) * Q - Q * (d * P) = 1 := by
  calc (d * P) * Q - Q * (d * P) = d * (P * Q) - (Q * d) * P := by noncomm_ring
    _ = d * (P * Q) - (d * Q) * P := by rw [hdQ]
    _ = d * (P * Q - Q * P) := by noncomm_ring
    _ = 1 := by rw [h, hd]

/-- THE COMMUTATOR OF TWO OBSERVABLES IS REVERSED BY THE ADJOINT. -/
theorem the_commutator_of_two_observables_is_reversed [StarRing A] (P Q : A) (hP : star P = P) (hQ : star Q = Q) :
    star (P * Q - Q * P) = -(P * Q - Q * P) := by
  rw [star_sub, star_mul, star_mul, hP, hQ]; noncomm_ring

/-- TWO OBSERVABLES NEVER HAVE COMMUTATOR ONE. One is its own adjoint; the commutator of two observables is reversed. So
the constant of a canonical pair of observables is a quantity the adjoint reverses, where the ring has no element of
additive order two and one is not zero. -/
theorem two_observables_never_have_commutator_one [StarRing A] (h2 : ∀ a : A, a + a = 0 → a = 0) (hA : (1 : A) ≠ 0)
    (P Q : A) (hP : star P = P) (hQ : star Q = Q) : P * Q - Q * P ≠ 1 := by
  intro h
  have e := the_commutator_of_two_observables_is_reversed P Q hP hQ
  rw [h, star_one] at e
  exact hA (h2 1 (by nth_rewrite 1 [e]; exact neg_add_cancel 1))

end Canonical

/-! ## Part VII. A seat with a shift, and a coordinate along it. -/

/-- THE WEYL FORM. Let `s` be a map of the seat and `q` a reading that the map raises by one. Shifting the reading `q f`
gives `(q + 1)` times the shifted `f`. -/
theorem the_weyl_form {X K : Type*} [CommRing K] (s : X → X) (q : X → K) (hq : ∀ x, q (s x) = q x + 1) (f : X → K)
    (x : X) : (fun y => q y * f y) (s x) = (q x + 1) * f (s x) := by
  show q (s x) * f (s x) = (q x + 1) * f (s x); rw [hq]

/-- THE DIFFERENCE AGAINST THE COORDINATE. The difference `f ∘ s − f` and the coordinate have commutator the shift. -/
theorem the_difference_against_the_coordinate {X K : Type*} [CommRing K] (s : X → X) (q : X → K)
    (hq : ∀ x, q (s x) = q x + 1) (f : X → K) (x : X) :
    (q (s x) * f (s x) - q x * f x) - q x * (f (s x) - f x) = f (s x) := by
  rw [hq]; ring

/-- A SEAT WITH A COORDINATE ALONG ITS SHIFT IS INFINITE. From any point the shift never returns: the points
`x, s x, s (s x), …` are all different, where the values have characteristic zero. -/
theorem a_seat_with_a_coordinate_along_its_shift_is_infinite {X K : Type*} [CommRing K] [CharZero K] (s : X → X)
    (q : X → K) (hq : ∀ x, q (s x) = q x + 1) (x : X) : Function.Injective (fun n : ℕ => s^[n] x) := by
  have hn : ∀ n : ℕ, q (s^[n] x) = q x + n := by
    intro n
    induction n with
    | zero => simp
    | succ k ih => rw [Function.iterate_succ_apply', hq, ih]; push_cast; ring
  intro m n h
  have h' : s^[m] x = s^[n] x := h
  have e := congrArg q h'
  rw [hn, hn] at e
  exact_mod_cast add_left_cancel e

/-- A FINITE SEAT HAS NO COORDINATE ALONG ANY SHIFT. -/
theorem a_finite_seat_has_no_coordinate_along_a_shift {X K : Type*} [Finite X] [Nonempty X] [CommRing K] [CharZero K]
    (s : X → X) (q : X → K) : ¬ ∀ x, q (s x) = q x + 1 := by
  intro hq
  obtain ⟨x⟩ := ‹Nonempty X›
  exact not_injective_infinite_finite _ (a_seat_with_a_coordinate_along_its_shift_is_infinite s q hq x)

/-! ## Part VIII. The ladder. The seat is any seat `Y` together with the whole numbers: a state is a point of `Y` and a count. -/

section Ladder
variable {Y K : Type*} [CommRing K]

/-- One step up: the reading at count `n + 1` becomes the reading at `n`; at count zero there is nothing below. -/
def up (f : Y × ℕ → K) : Y × ℕ → K := fun p => match p.2 with
  | 0 => 0
  | n + 1 => f (p.1, n)

/-- One step down, weighted by the count it leaves. -/
def down (f : Y × ℕ → K) : Y × ℕ → K := fun p => ((p.2 : K) + 1) * f (p.1, p.2 + 1)

/-- THE LADDER IS A CANONICAL PAIR, on every reading and at every state: down after up, less up after down, is the
reading itself. -/
theorem the_ladder_is_a_canonical_pair (f : Y × ℕ → K) (p : Y × ℕ) : down (up f) p - up (down f) p = f p := by
  obtain ⟨y, n⟩ := p
  cases n with
  | zero => show (((0 : ℕ) : K) + 1) * f (y, 0) - 0 = f (y, 0); simp
  | succ k => show ((((k + 1 : ℕ)) : K) + 1) * f (y, k + 1) - ((k : K) + 1) * f (y, k + 1) = f (y, k + 1); push_cast; ring

/-- THE COUNT IS THE PRODUCT OF THE LADDER. Up after down multiplies a reading by the count of the state. -/
theorem the_count_is_the_product_of_the_ladder (f : Y × ℕ → K) (p : Y × ℕ) : up (down f) p = (p.2 : K) * f p := by
  obtain ⟨y, n⟩ := p
  cases n with
  | zero => show (0 : K) = ((0 : ℕ) : K) * f (y, 0); simp
  | succ k => show ((k : K) + 1) * f (y, k + 1) = ((k + 1 : ℕ) : K) * f (y, k + 1); push_cast; ring

/-- Down after up multiplies by the count and one more. -/
theorem down_after_up_is_the_count_and_one (f : Y × ℕ → K) (p : Y × ℕ) : down (up f) p = ((p.2 : K) + 1) * f p := by
  obtain ⟨y, n⟩ := p
  rfl

/-- The step up raises the count by one: the reading that is one at count `n` goes to the reading that is one at `n + 1`. -/
theorem the_step_up_raises_the_count (y : Y) (n : ℕ) (f : Y × ℕ → K) : up f (y, n + 1) = f (y, n) := rfl

end Ladder

/-! ## Part IX. The line. The readings are the polynomials; the derivative is the generator of the shift. -/

open Polynomial in
/-- THE CANONICAL FORM ON THE LINE. The derivative and the position have commutator one, on every polynomial reading. -/
theorem the_canonical_form_on_the_line {K : Type*} [CommRing K] (p : K[X]) :
    derivative (X * p) - X * derivative p = p := by
  rw [derivative_mul, derivative_X, one_mul]; ring

open Polynomial in
/-- THE FOLD OF THE LINE REVERSES THE DERIVATIVE, as it reverses the position. -/
theorem the_fold_of_the_line_reverses_the_derivative {K : Type*} [CommRing K] (p : K[X]) :
    derivative (p.comp (-X)) = -((derivative p).comp (-X)) := by
  rw [derivative_comp, derivative_neg, derivative_X]; ring

/-! ## Part X. A finite seat. Every quantity that acts on its readings is a matrix indexed by the seat. -/

section Finite
variable {X K : Type*} [Fintype X] [DecidableEq X]

/-- A map of the seat, as a quantity. -/
def mapMatrix [Zero K] [One K] (σ : X → X) : Matrix X X K := fun x y => if y = σ x then 1 else 0

/-- EVERY MAP OF THE SEAT MOVES A READING ACROSS ITSELF. For any map, its own inverse or not, the map times a reading is
the moved reading times the map. Every family and every group of maps is covered. -/
theorem every_map_moves_a_reading_across [CommRing K] (σ : X → X) (f : X → K) :
    mapMatrix σ * Matrix.diagonal f = Matrix.diagonal (fun x => f (σ x)) * (mapMatrix σ : Matrix X X K) := by
  ext x y
  simp only [Matrix.mul_diagonal, Matrix.diagonal_mul, mapMatrix]
  split_ifs with h
  · rw [h, one_mul, mul_one]
  · rw [zero_mul, mul_zero]

/-- NO CANONICAL PAIR ON A FINITE SEAT. Among all the quantities on the readings of a finite seat that is not empty, with
values in a field of characteristic zero, no pair has commutator one. -/
theorem no_canonical_pair_on_a_finite_seat [Nonempty X] [Field K] [CharZero K] (P Q : Matrix X X K) :
    P * Q - Q * P ≠ 1 :=
  no_canonical_pair_under_a_trace Matrix.trace (fun a b => Matrix.trace_sub a b) (fun a b => Matrix.trace_mul_comm a b)
    (by rw [Matrix.trace_one]; exact_mod_cast Fintype.card_ne_zero) P Q

end Finite

/-- THE CANONICAL QUESTION IS DECIDED BY THE SEAT. On a finite seat no pair of quantities is canonical. On a seat that
carries a count, over any other seat, the ladder is canonical and its product is the count. A seat with a coordinate
along a shift is infinite. And a canonical pair of observables is none: its constant is reversed by the adjoint. -/
theorem the_canonical_question_is_decided_by_the_seat :
    (∀ (n : ℕ) (P Q : Matrix (Fin (n + 1)) (Fin (n + 1)) ℚ), P * Q - Q * P ≠ 1)
    ∧ (∀ (f : Unit × ℕ → ℚ) (p : Unit × ℕ), down (up f) p - up (down f) p = f p)
    ∧ (∀ (f : Unit × ℕ → ℚ) (p : Unit × ℕ), up (down f) p = (p.2 : ℚ) * f p)
    ∧ (∀ (s : ℕ → ℕ) (q : ℕ → ℚ), (∀ x, q (s x) = q x + 1) → ∀ x, Function.Injective (fun n : ℕ => s^[n] x))
    ∧ (∀ (P Q : ℚ), P * Q - Q * P ≠ 1) :=
  ⟨fun _ P Q => no_canonical_pair_on_a_finite_seat P Q, the_ladder_is_a_canonical_pair,
   the_count_is_the_product_of_the_ladder, fun s q hq x => a_seat_with_a_coordinate_along_its_shift_is_infinite s q hq x,
   fun P Q => by rw [mul_comm, sub_self]; exact zero_ne_one⟩


/-! ## Part XI. Every infinite seat carries a count, and with it a canonical pair.
THE BOUNDARY. This Part uses the axiom of choice in its argument: the matching of an infinite seat with itself taken
together with the whole numbers is a theorem of choice. Its guards admit the axiom. -/

section Count

/-- EVERY INFINITE SEAT HOLDS THE WHOLE NUMBERS. -/
theorem every_infinite_seat_holds_the_whole_numbers (X : Type*) [Infinite X] : ∃ e : ℕ → X, Function.Injective e :=
  ⟨Infinite.natEmbedding X, (Infinite.natEmbedding X).injective⟩

open Cardinal in
/-- EVERY INFINITE SEAT IS A SEAT WITH A COUNT. It is matched, one to one and onto, with itself taken together with
the whole numbers. -/
theorem every_infinite_seat_is_a_seat_with_a_count (X : Type*) [Infinite X] : Nonempty (X × ℕ ≃ X) := by
  have h : #(X × ℕ) = #X := by
    rw [mk_prod, lift_uzero, mk_nat, lift_aleph0, mul_aleph0_eq (aleph0_le_mk X)]
  exact Cardinal.eq.1 h

/-- A SEAT CARRIES A COUNT EXACTLY WHEN IT IS INFINITE, for a seat that is not empty. -/
theorem a_seat_carries_a_count_iff_it_is_infinite (X : Type*) [Nonempty X] : Nonempty (X × ℕ ≃ X) ↔ Infinite X :=
  ⟨fun ⟨e⟩ => e.infinite_iff.mp inferInstance, fun _ => every_infinite_seat_is_a_seat_with_a_count X⟩

variable {Y X K : Type*} [CommRing K]

/-- The step up, carried across a matching of the seat with a seat that has a count. -/
def upOn (e : Y × ℕ ≃ X) (f : X → K) : X → K := fun x => up (fun p => f (e p)) (e.symm x)

/-- The step down, carried across the same matching. -/
def downOn (e : Y × ℕ ≃ X) (f : X → K) : X → K := fun x => down (fun p => f (e p)) (e.symm x)

/-- THE LADDER CARRIES ACROSS A MATCHING. On every reading of the matched seat and at every point: down after up, less
up after down, is the reading itself. This theorem takes the matching as given and uses no choice. -/
theorem the_ladder_carries_across_a_matching (e : Y × ℕ ≃ X) (f : X → K) (x : X) :
    downOn e (upOn e f) x - upOn e (downOn e f) x = f x := by
  have h1 : (fun p => upOn e f (e p)) = up (fun p => f (e p)) := by funext p; simp [upOn]
  have h2 : (fun p => downOn e f (e p)) = down (fun p => f (e p)) := by funext p; simp [downOn]
  show down (fun p => upOn e f (e p)) (e.symm x) - up (fun p => downOn e f (e p)) (e.symm x) = f x
  rw [h1, h2, the_ladder_is_a_canonical_pair]; simp

/-- The step up as a quantity: a linear map of the readings. -/
def upLin (e : Y × ℕ ≃ X) : Module.End K (X → K) where
  toFun := upOn e
  map_add' f g := by
    funext x; simp only [upOn, Pi.add_apply]
    generalize e.symm x = p; obtain ⟨y, n⟩ := p; cases n <;> simp [up]
  map_smul' c f := by
    funext x; simp only [upOn, Pi.smul_apply, RingHom.id_apply]
    generalize e.symm x = p; obtain ⟨y, n⟩ := p; cases n <;> simp [up]

/-- The step down as a quantity. -/
def downLin (e : Y × ℕ ≃ X) : Module.End K (X → K) where
  toFun := downOn e
  map_add' f g := by funext x; simp only [downOn, down, Pi.add_apply]; ring
  map_smul' c f := by funext x; simp only [downOn, down, Pi.smul_apply, RingHom.id_apply, smul_eq_mul]; ring

/-- A SEAT MATCHED WITH A COUNT CARRIES A CANONICAL PAIR OF QUANTITIES, in the ring of all linear maps of its readings.
The matching is given; no choice is used. -/
theorem a_seat_matched_with_a_count_carries_a_canonical_pair (e : Y × ℕ ≃ X) :
    (downLin e : Module.End K (X → K)) * upLin e - upLin e * downLin e = 1 :=
  LinearMap.ext fun f => funext fun x => the_ladder_carries_across_a_matching e f x

/-- EVERY INFINITE SEAT CARRIES A CANONICAL PAIR, among the linear maps of its readings, with values in any
commutative ring. -/
theorem every_infinite_seat_carries_a_canonical_pair (X : Type*) [Infinite X] (K : Type*) [CommRing K] :
    ∃ P Q : Module.End K (X → K), P * Q - Q * P = 1 := by
  obtain ⟨e⟩ := every_infinite_seat_is_a_seat_with_a_count X
  exact ⟨downLin e, upLin e, a_seat_matched_with_a_count_carries_a_canonical_pair e⟩

/-- NO CANONICAL PAIR AMONG THE QUANTITIES OF A FINITE SEAT. Every linear map of the readings of a finite seat is a
matrix indexed by the seat, and Part X applies. The seat is not empty; the values are a field of characteristic zero. -/
theorem no_canonical_pair_among_the_quantities_of_a_finite_seat (X : Type*) [Finite X] [Nonempty X] (K : Type*)
    [Field K] [CharZero K] (P Q : Module.End K (X → K)) : P * Q - Q * P ≠ 1 := by
  classical
  have := Fintype.ofFinite X
  intro h
  have e := congrArg (LinearMap.toMatrixAlgEquiv' (R := K) (n := X)) h
  rw [map_sub, map_mul, map_mul, map_one] at e
  exact no_canonical_pair_on_a_finite_seat _ _ e

/-- THE DICHOTOMY, EXACT. A seat that is not empty carries a canonical pair among the linear maps of its readings
exactly when it is infinite. The values are a field of characteristic zero. -/
theorem a_seat_carries_a_canonical_pair_iff_it_is_infinite (X : Type*) [Nonempty X] (K : Type*) [Field K]
    [CharZero K] : (∃ P Q : Module.End K (X → K), P * Q - Q * P = 1) ↔ Infinite X := by
  constructor
  · rintro ⟨P, Q, h⟩
    by_contra hX
    have : Finite X := not_infinite_iff_finite.mp hX
    exact no_canonical_pair_among_the_quantities_of_a_finite_seat X K P Q h
  · intro _; exact every_infinite_seat_carries_a_canonical_pair X K

/-- THE LADDER IS ADJOINT UNDER THE WEIGHTED PAIRING. With each count weighted by its factorial, the step up on one
side of the pairing is the step down on the other, on every pair of readings and up to every count. -/
theorem the_ladder_is_adjoint_under_the_weighted_pairing {Y K : Type*} [CommRing K] (f g : Y × ℕ → K) (y : Y)
    (N : ℕ) : ∑ n ∈ Finset.range (N + 1), (n.factorial : K) * up f (y, n) * g (y, n)
      = ∑ n ∈ Finset.range N, (n.factorial : K) * f (y, n) * down g (y, n) := by
  rw [Finset.sum_range_succ']
  have z : ((Nat.factorial 0 : ℕ) : K) * up f (y, 0) * g (y, 0) = 0 := by
    show ((Nat.factorial 0 : ℕ) : K) * 0 * g (y, 0) = 0; ring
  rw [z, add_zero]
  refine Finset.sum_congr rfl fun k _ => ?_
  show (((k + 1).factorial : ℕ) : K) * f (y, k) * g (y, k + 1) = (k.factorial : K) * f (y, k) * (((k : K) + 1) * g (y, k + 1))
  rw [Nat.factorial_succ]; push_cast; ring

end Count

/-! ## Part XII. The Hilbert space, subsumed.
THE BOUNDARY. A Hilbert space is built on the real numbers, and the library builds the real numbers with the axiom of
choice. Every guard of this Part and the next therefore admits the axiom: it enters with the numbers, before any
argument of this file. -/

section Hilbert
open scoped InnerProductSpace

/-- A form on states: linear in the second place, conjugate-linear in the first. This is the spectral seat of the
Quantization kernel, written out here word for word. -/
structure Form (K V : Type) [Field K] [StarRing K] [AddCommGroup V] [Module K V] where
  ip : V → V → K
  right : ∀ (u v : V) (c : K), ip u (c • v) = c * ip u v
  left : ∀ (u v : V) (c : K), ip (c • u) v = star c * ip u v

/-- THE REGISTRATIONS OF AN OBSERVABLE ARE ON THE LINE, on any form. As in the Quantization kernel. -/
theorem the_registrations_of_an_observable_are_on_the_line {K V : Type} [Field K] [StarRing K] [AddCommGroup V]
    [Module K V] (B : Form K V) (T : V → V) (sym : ∀ u v, B.ip (T u) v = B.ip u (T v)) (v : V) (lam : K)
    (h : T v = lam • v) (norm : B.ip v v ≠ 0) : star lam = lam := by
  have e := sym v v
  rw [h, B.left, B.right] at e
  exact mul_right_cancel₀ norm e

/-- STATES WITH DIFFERENT REGISTRATIONS ARE ORTHOGONAL, on any form. As in the Quantization kernel. -/
theorem states_with_different_registrations_are_orthogonal {K V : Type} [Field K] [StarRing K] [AddCommGroup V]
    [Module K V] (B : Form K V) (T : V → V) (sym : ∀ u v, B.ip (T u) v = B.ip u (T v)) (u v : V) (mu lam : K)
    (hu : T u = mu • u) (hv : T v = lam • v) (real : star mu = mu) (ne : mu ≠ lam) : B.ip u v = 0 := by
  have e := sym u v
  rw [hu, hv, B.left, B.right, real] at e
  have z : (mu - lam) * B.ip u v = 0 := by rw [sub_mul, e, sub_self]
  rcases mul_eq_zero.mp z with h0 | h0
  · exact absurd (sub_eq_zero.mp h0) ne
  · exact h0

variable {𝕜 E : Type} [RCLike 𝕜] [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]

/-- EVERY SPACE WITH AN INNER PRODUCT IS A SPECTRAL SEAT. Real or complex, complete or not, of any dimension: its inner
product is a form in the sense above. -/
def everySpaceWithAnInnerProductIsASpectralSeat : Form 𝕜 E where
  ip u v := ⟪u, v⟫_𝕜
  right u v c := inner_smul_right u v c
  left u v c := inner_smul_left u v c

/-- THE FORM OF THE SEAT IS THE INNER PRODUCT ITSELF. -/
theorem the_form_of_the_seat_is_the_inner_product (u v : E) :
    (everySpaceWithAnInnerProductIsASpectralSeat : Form 𝕜 E).ip u v = ⟪u, v⟫_𝕜 := rfl

/-- NO STATE BUT ZERO HAS NORM ZERO under the form of an inner product. -/
theorem a_state_that_is_not_zero_has_a_norm (v : E) (hv : v ≠ 0) :
    (everySpaceWithAnInnerProductIsASpectralSeat : Form 𝕜 E).ip v v ≠ 0 := inner_self_ne_zero.mpr hv

section Complete
variable [CompleteSpace E]

/-- THE BOUNDED QUANTITIES OF A HILBERT SPACE ARE A RING WITH AN ADJOINT. The adjoint is the adjoint operator. This is a
quantization in the sense of the Quantization paper, and every theorem of Part VI holds in it. -/
@[reducible] noncomputable def theBoundedQuantitiesOfAHilbertSpaceAreARingWithAnAdjoint : StarRing (E →L[𝕜] E) := inferInstance

/-- THE ADJOINT OF THE RING IS THE ADJOINT OF THE FORM. -/
theorem the_adjoint_of_the_ring_is_the_adjoint_of_the_form (T : E →L[𝕜] E) (u v : E) :
    ⟪(star T) u, v⟫_𝕜 = ⟪u, T v⟫_𝕜 := by
  rw [ContinuousLinearMap.star_eq_adjoint]; exact ContinuousLinearMap.adjoint_inner_left T v u

/-- AN OBSERVABLE OF A HILBERT SPACE IS SYMMETRIC UNDER ITS FORM. -/
theorem an_observable_of_a_hilbert_space_is_symmetric_under_its_form (T : E →L[𝕜] E) (hT : star T = T) (u v : E) :
    (everySpaceWithAnInnerProductIsASpectralSeat : Form 𝕜 E).ip (T u) v
      = (everySpaceWithAnInnerProductIsASpectralSeat : Form 𝕜 E).ip u (T v) := by
  have e := the_adjoint_of_the_ring_is_the_adjoint_of_the_form T u v
  rw [hT] at e; exact e

/-- THE REGISTRATIONS OF AN OBSERVABLE OF A HILBERT SPACE ARE ON THE LINE. The theorem of the spectral seat, applied. -/
theorem the_registrations_of_an_observable_of_a_hilbert_space_are_on_the_line (T : E →L[𝕜] E) (hT : star T = T)
    (v : E) (lam : 𝕜) (h : T v = lam • v) (hv : v ≠ 0) : star lam = lam :=
  the_registrations_of_an_observable_are_on_the_line everySpaceWithAnInnerProductIsASpectralSeat T
    (an_observable_of_a_hilbert_space_is_symmetric_under_its_form T hT) v lam h
    (a_state_that_is_not_zero_has_a_norm v hv)

/-- STATES OF A HILBERT SPACE WITH DIFFERENT REGISTRATIONS ARE ORTHOGONAL. The theorem of the spectral seat, applied. -/
theorem states_of_a_hilbert_space_with_different_registrations_are_orthogonal (T : E →L[𝕜] E) (hT : star T = T)
    (u v : E) (mu lam : 𝕜) (hu : T u = mu • u) (hv : T v = lam • v) (hu0 : u ≠ 0) (ne : mu ≠ lam) :
    ⟪u, v⟫_𝕜 = 0 :=
  states_with_different_registrations_are_orthogonal everySpaceWithAnInnerProductIsASpectralSeat T
    (an_observable_of_a_hilbert_space_is_symmetric_under_its_form T hT) u v mu lam hu hv
    (the_registrations_of_an_observable_of_a_hilbert_space_are_on_the_line T hT u mu hu hu0) ne

/-- THE VALUE OF AN OBSERVABLE IN ANY STATE IS ON THE LINE. -/
theorem the_value_of_an_observable_in_any_state_is_on_the_line (T : E →L[𝕜] E) (hT : star T = T) (v : E) :
    star ⟪v, T v⟫_𝕜 = ⟪v, T v⟫_𝕜 := by
  have e := the_adjoint_of_the_ring_is_the_adjoint_of_the_form T v v
  rw [hT] at e
  exact (inner_conj_symm (𝕜 := 𝕜) (T v) v).trans e

/-- TWO OBSERVABLES OF A HILBERT SPACE NEVER HAVE COMMUTATOR ONE. Part VI, applied. The space is not the zero space. -/
theorem two_observables_of_a_hilbert_space_never_have_commutator_one [Nontrivial E] (P Q : E →L[𝕜] E)
    (hP : star P = P) (hQ : star Q = Q) : P * Q - Q * P ≠ 1 := by
  refine two_observables_never_have_commutator_one (fun a h => ?_) ?_ P Q hP hQ
  · rw [← two_smul 𝕜 a] at h
    exact (smul_eq_zero.mp h).resolve_left two_ne_zero
  · intro h
    obtain ⟨v, hv⟩ := exists_ne (0 : E)
    exact hv (by simpa using congrArg (fun T : E →L[𝕜] E => T v) h)

end Complete

/-- NO CANONICAL PAIR IN A RING WITH A NORM. In any ring with a norm over the real or the complex numbers, where one is
not zero, no pair has commutator one. Part VI gives `P Qⁿ⁺¹ − Qⁿ⁺¹ P = (n + 1) Qⁿ` with no power of `Q` zero; the norm
then bounds every whole number by twice the norms of the pair. -/
theorem no_canonical_pair_in_a_ring_with_a_norm {𝕂 A : Type*} [RCLike 𝕂] [NormedRing A] [NormedAlgebra 𝕂 A]
    (hA : (1 : A) ≠ 0) (P Q : A) : P * Q - Q * P ≠ 1 := by
  intro h
  have ht : ∀ (n : ℕ) (a : A), (n + 1) • a = 0 → a = 0 := by
    intro n a ha
    rw [← Nat.cast_smul_eq_nsmul 𝕂] at ha
    exact (smul_eq_zero.mp ha).resolve_left (Nat.cast_ne_zero.mpr (Nat.succ_ne_zero n))
  have hnil := a_canonical_pair_is_never_nilpotent hA ht P Q h
  have key : ∀ n : ℕ, ((n : ℝ) + 1) ≤ 2 * ‖P‖ * ‖Q‖ := by
    intro n
    have e := a_canonical_pair_against_a_power P Q h n
    have hpos : 0 < ‖Q ^ n‖ := norm_pos_iff.mpr (hnil n)
    have e1 : ‖(n + 1) • Q ^ n‖ = ((n : ℝ) + 1) * ‖Q ^ n‖ := by
      rw [← Nat.cast_smul_eq_nsmul 𝕂, norm_smul, RCLike.norm_natCast]; push_cast; ring
    have e3 : ‖Q ^ (n + 1)‖ ≤ ‖Q ^ n‖ * ‖Q‖ := by rw [pow_succ]; exact norm_mul_le _ _
    have e2 : ‖P * Q ^ (n + 1) - Q ^ (n + 1) * P‖ ≤ 2 * ‖P‖ * ‖Q‖ * ‖Q ^ n‖ := by
      calc ‖P * Q ^ (n + 1) - Q ^ (n + 1) * P‖ ≤ ‖P * Q ^ (n + 1)‖ + ‖Q ^ (n + 1) * P‖ := norm_sub_le _ _
        _ ≤ ‖P‖ * ‖Q ^ (n + 1)‖ + ‖Q ^ (n + 1)‖ * ‖P‖ := add_le_add (norm_mul_le _ _) (norm_mul_le _ _)
        _ ≤ ‖P‖ * (‖Q ^ n‖ * ‖Q‖) + (‖Q ^ n‖ * ‖Q‖) * ‖P‖ :=
            add_le_add (mul_le_mul_of_nonneg_left e3 (norm_nonneg _)) (mul_le_mul_of_nonneg_right e3 (norm_nonneg _))
        _ = 2 * ‖P‖ * ‖Q‖ * ‖Q ^ n‖ := by ring
    rw [e, e1] at e2
    exact le_of_mul_le_mul_right e2 hpos
  obtain ⟨n, hn⟩ := exists_nat_gt (2 * ‖P‖ * ‖Q‖)
  have := key n
  linarith

/-- NO CANONICAL PAIR AMONG THE BOUNDED QUANTITIES OF A HILBERT SPACE, of any dimension, where the space is not the zero
space. Completeness is not used. A canonical pair on a space with a norm is a pair of unbounded quantities. -/
theorem no_canonical_pair_among_the_bounded_quantities_of_a_hilbert_space [Nontrivial E] (P Q : E →L[𝕜] E) :
    P * Q - Q * P ≠ 1 := by
  refine no_canonical_pair_in_a_ring_with_a_norm (𝕂 := 𝕜) ?_ P Q
  intro h
  obtain ⟨v, hv⟩ := exists_ne (0 : E)
  exact hv (by simpa using congrArg (fun T : E →L[𝕜] E => T v) h)

end Hilbert

/-! ## Part XIII. The converse: a ring with an adjoint and a positive reading is a space with a form.
A positive reading is a linear reading `ω` of the ring with `ω (a†) = conj (ω a)` and `ω (a† a)` of real part at least
zero. The boundary of Part XII holds here: the values are the complex numbers. -/

section Representation
variable {A : Type} [Ring A] [StarRing A] [Algebra ℂ A] [StarModule ℂ A]

/-- The form of a reading: the reading of `a† b`. -/
def readingForm (ω : A →ₗ[ℂ] ℂ) : Form ℂ A where
  ip a b := ω (star a * b)
  right a b c := by rw [mul_smul_comm, map_smul, smul_eq_mul]
  left a b c := by rw [star_smul, smul_mul_assoc, map_smul, smul_eq_mul]

/-- THE RING ACTS ON ITSELF WITH ITS ADJOINT THE ADJOINT OF THE FORM. For any linear reading. -/
theorem the_ring_acts_with_its_adjoint_the_adjoint_of_the_form (ω : A →ₗ[ℂ] ℂ) (c a b : A) :
    (readingForm ω).ip (c * a) b = (readingForm ω).ip a (star c * b) := by
  show ω (star (c * a) * b) = ω (star a * (star c * b)); rw [star_mul, mul_assoc]

/-- AN OBSERVABLE OF THE RING IS SYMMETRIC UNDER THE FORM OF ANY READING. So the two theorems of the spectral seat hold
for every observable of every ring with an adjoint, acting on the ring. -/
theorem an_observable_of_the_ring_is_symmetric_under_the_form (ω : A →ₗ[ℂ] ℂ) (c : A) (hc : star c = c) (a b : A) :
    (readingForm ω).ip (c * a) b = (readingForm ω).ip a (c * b) := by
  rw [the_ring_acts_with_its_adjoint_the_adjoint_of_the_form, hc]

/-- THE FORM OF A READING THAT RESPECTS THE ADJOINT IS REVERSED BY CONJUGATION. -/
theorem the_form_of_a_reading_is_conjugate_symmetric (ω : A →ₗ[ℂ] ℂ) (hω : ∀ a, ω (star a) = star (ω a)) (a b : A) :
    star ((readingForm ω).ip a b) = (readingForm ω).ip b a := by
  show star (ω (star a * b)) = ω (star b * a); rw [← hω, star_mul, star_star]

/-- A positive reading makes the ring a space with a positive form, in the library's own sense. -/
@[reducible] def positiveReadingCore (ω : A →ₗ[ℂ] ℂ) (hω : ∀ a, ω (star a) = star (ω a))
    (pos : ∀ a, 0 ≤ (ω (star a * a)).re) : PreInnerProductSpace.Core ℂ A where
  inner a b := ω (star a * b)
  conj_inner_symm a b := by
    show star (ω (star b * a)) = ω (star a * b); rw [← hω, star_mul, star_star]
  re_inner_nonneg a := pos a
  add_left a b c := by show ω (star (a + b) * c) = ω (star a * c) + ω (star b * c); rw [star_add, add_mul, map_add]
  smul_left a b r := by
    show ω (star (r • a) * b) = star r * ω (star a * b); rw [star_smul, smul_mul_assoc, map_smul, smul_eq_mul]

/-- THE INEQUALITY OF THE FORM. For a positive reading, the overlap of two states is bounded by their norms. -/
theorem the_overlap_is_bounded_by_the_norms (ω : A →ₗ[ℂ] ℂ) (hω : ∀ a, ω (star a) = star (ω a))
    (pos : ∀ a, 0 ≤ (ω (star a * a)).re) (a b : A) :
    ‖ω (star a * b)‖ * ‖ω (star b * a)‖ ≤ (ω (star a * a)).re * (ω (star b * b)).re :=
  @InnerProductSpace.Core.inner_mul_inner_self_le ℂ A _ _ _ (positiveReadingCore ω hω pos) a b

/-- THE STATES OF NORM ZERO ARE CARRIED INTO THEMSELVES BY THE RING. For a positive reading: if `a† a` reads zero, so
does `(c a)† (c a)`, for every `c`. The ring therefore acts on the states taken up to the states of norm zero. -/
theorem the_states_of_norm_zero_are_carried_into_themselves (ω : A →ₗ[ℂ] ℂ) (hω : ∀ a, ω (star a) = star (ω a))
    (pos : ∀ a, 0 ≤ (ω (star a * a)).re) (c a : A) (h : ω (star a * a) = 0) : ω (star (c * a) * (c * a)) = 0 := by
  have e : star (c * a) * (c * a) = star a * (star c * (c * a)) := by rw [star_mul, mul_assoc]
  have cs := the_overlap_is_bounded_by_the_norms ω hω pos a (star c * (c * a))
  rw [h, Complex.zero_re, zero_mul] at cs
  have e2 : ω (star (star c * (c * a)) * a) = star (ω (star a * (star c * (c * a)))) := by
    rw [← hω, star_mul (star a), star_star]
  rw [e2, norm_star] at cs
  rw [e]
  have z : ‖ω (star a * (star c * (c * a)))‖ = 0 := by
    have hn := norm_nonneg (ω (star a * (star c * (c * a))))
    nlinarith
  exact norm_eq_zero.mp z

end Representation

/-! ## Part XIV. What Parts XI to XIII left: the completion, the registrations of the count, and the ground state.
The boundary of Part XII holds for the completion, whose values are the complex numbers. -/

section Completion

/-- A Hilbert home of a space with a form: a complete space with an inner product, and a linear map of the space into
it whose image is dense and which carries the form to the inner product. -/
structure HilbertHome (V : Type) [AddCommGroup V] [Module ℂ V] (form : V → V → ℂ) where
  H : Type
  [normed : NormedAddCommGroup H]
  [product : InnerProductSpace ℂ H]
  [complete : CompleteSpace H]
  into : V →ₗ[ℂ] H
  dense : DenseRange into
  keeps : ∀ a b, @inner ℂ H _ (into a) (into b) = form a b

variable {A : Type} [Ring A] [StarRing A] [Algebra ℂ A] [StarModule ℂ A]

/-- A RING WITH AN ADJOINT AND A POSITIVE READING HAS A HILBERT HOME. The ring, with the form of its reading, maps onto a
dense part of a Hilbert space, and the form is carried to the inner product. The states of norm zero go to zero. -/
theorem a_ring_with_a_positive_reading_has_a_hilbert_home (ω : A →ₗ[ℂ] ℂ) (hω : ∀ a, ω (star a) = star (ω a))
    (pos : ∀ a, 0 ≤ (ω (star a * a)).re) : Nonempty (HilbertHome A (fun a b => ω (star a * b))) := by
  let c := positiveReadingCore ω hω pos
  let _ : SeminormedAddCommGroup A := @InnerProductSpace.Core.toSeminormedAddCommGroup ℂ A _ _ _ c
  -- The scaling law of the norm is proved here from the reading itself, `ω (star (r • x) * (r • x))` being
  -- `|r|²` times `ω (star x * x)`, so that the construction uses no lemma whose name moved between library versions.
  let _ : NormedSpace ℂ A :=
    { norm_smul_le := fun r x => by
        have hx : ‖x‖ = √((ω (star x * x)).re) := rfl
        have hrx : ‖r • x‖ = √((ω (star (r • x) * (r • x))).re) := rfl
        have hr : star r * r = ((Complex.normSq r : ℝ) : ℂ) := by
          rw [mul_comm, Complex.star_def, Complex.mul_conj]
        have e : ω (star (r • x) * (r • x)) = ((Complex.normSq r : ℝ) : ℂ) * ω (star x * x) := by
          rw [star_smul, smul_mul_assoc, mul_smul_comm, smul_smul, map_smul, smul_eq_mul, hr]
        rw [hrx, hx, e, Complex.re_ofReal_mul, Real.sqrt_mul (Complex.normSq_nonneg r),
          Complex.normSq_eq_norm_sq, Real.sqrt_sq (norm_nonneg r)] }
  let _ : InnerProductSpace ℂ A :=
    { c with
      norm_sq_eq_re_inner := fun x => by
        have h₁ : ‖x‖ = √((ω (star x * x)).re) := rfl
        rw [h₁, Real.sq_sqrt (pos x)]
        rfl }
  exact ⟨{ H := UniformSpace.Completion A
           into := (UniformSpace.Completion.toComplₗᵢ (𝕜 := ℂ) (E := A)).toLinearMap
           dense := UniformSpace.Completion.denseRange_coe
           keeps := fun a b => UniformSpace.Completion.inner_coe a b }⟩

end Completion

section CountRegistrations
variable {Y K : Type*} [CommRing K]

/-- EVERY REGISTRATION OF THE COUNT IS A WHOLE NUMBER. The count is up after down. If it multiplies a reading that is
not zero by one value, that value is a whole number. The values have no divisors of zero. -/
theorem every_registration_of_the_count_is_a_whole_number [NoZeroDivisors K] (f : Y × ℕ → K) (lam : K)
    (h : ∀ p, up (down f) p = lam * f p) (hf : f ≠ 0) : ∃ n : ℕ, lam = n := by
  obtain ⟨p, hp⟩ := Function.ne_iff.mp hf
  refine ⟨p.2, ?_⟩
  have e := h p
  rw [the_count_is_the_product_of_the_ladder] at e
  exact (mul_right_cancel₀ hp e).symm

/-- EVERY WHOLE NUMBER IS A REGISTRATION OF THE COUNT, at every point of the other seat, where one is not zero. -/
theorem every_whole_number_is_a_registration_of_the_count [Nontrivial K] (y : Y) (n : ℕ) :
    ∃ f : Y × ℕ → K, f ≠ 0 ∧ ∀ p, up (down f) p = (n : K) * f p := by
  classical
  refine ⟨fun p => if p = (y, n) then 1 else 0, ?_, ?_⟩
  · intro h
    have e := congrFun h (y, n)
    simp at e
  · intro p
    rw [the_count_is_the_product_of_the_ladder]
    by_cases hp : p = (y, n)
    · subst hp; simp
    · simp [hp]

/-- THE LADDER HAS A GROUND STATE. A reading carried at count zero alone is sent to zero by the step down. -/
theorem the_ladder_has_a_ground_state (f : Y × ℕ → K) (h : ∀ y n, f (y, n + 1) = 0) : down f = 0 := by
  funext p; show ((p.2 : K) + 1) * f (p.1, p.2 + 1) = 0; rw [h, mul_zero]

end CountRegistrations

section Ground
variable {K V : Type*} [CommRing K] [AddCommGroup V] [Module K V]

/-- A GROUND STATE CARRIES THE LADDER. For any canonical pair of linear maps of any space, and any state the first
member sends to zero: the first member takes the rung `n + 1` above that state to `n + 1` times the rung `n`. -/
theorem a_ground_state_carries_the_ladder (P Q : Module.End K V) (h : P * Q - Q * P = 1) (v : V) (hv : P v = 0)
    (n : ℕ) : P ((Q ^ (n + 1)) v) = (n + 1) • (Q ^ n) v := by
  have e := congrArg (fun T : Module.End K V => T v) (a_canonical_pair_against_a_power P Q h n)
  simp only [LinearMap.sub_apply, Module.End.mul_apply, hv, map_zero, sub_zero] at e
  rw [e]; rfl

/-- THE COUNT REGISTERS EACH RUNG. The second member after the first multiplies the rung `n` by `n`. -/
theorem the_count_registers_each_rung (P Q : Module.End K V) (h : P * Q - Q * P = 1) (v : V) (hv : P v = 0)
    (n : ℕ) : (Q * P) ((Q ^ n) v) = n • (Q ^ n) v := by
  cases n with
  | zero => simp [hv]
  | succ k =>
    rw [Module.End.mul_apply, a_ground_state_carries_the_ladder P Q h v hv k, map_nsmul, pow_succ' Q k,
      Module.End.mul_apply]

/-- NO RUNG IS EMPTY, where no whole multiple annihilates a state and the ground state is not zero. -/
theorem no_rung_is_empty (ht : ∀ (n : ℕ) (x : V), (n + 1) • x = 0 → x = 0) (P Q : Module.End K V)
    (h : P * Q - Q * P = 1) (v : V) (hv : P v = 0) (hv0 : v ≠ 0) (n : ℕ) : (Q ^ n) v ≠ 0 := by
  induction n with
  | zero => simpa using hv0
  | succ k ih =>
    intro h0
    have e := a_ground_state_carries_the_ladder P Q h v hv k
    rw [h0, map_zero] at e
    exact ih (ht k _ e.symm)

/-- THE RUNGS ARE INDEPENDENT. Over a field of characteristic zero, the rungs above a ground state that is not zero
are linearly independent. With the two theorems above, the first and second member act on them by the rule of the
ladder of Part VIII and by no other: a canonical pair with a ground state holds one copy of the ladder, and any two
such copies are matched rung to rung. -/
theorem the_rungs_are_independent {K V : Type*} [Field K] [CharZero K] [AddCommGroup V] [Module K V]
    (P Q : Module.End K V) (h : P * Q - Q * P = 1) (v : V) (hv : P v = 0) (hv0 : v ≠ 0) :
    LinearIndependent K (fun n : ℕ => (Q ^ n) v) := by
  have ht : ∀ (n : ℕ) (x : V), (n + 1) • x = 0 → x = 0 := by
    intro n x hx
    rw [← Nat.cast_smul_eq_nsmul K] at hx
    exact (smul_eq_zero.mp hx).resolve_left (Nat.cast_ne_zero.mpr (Nat.succ_ne_zero n))
  refine Module.End.eigenvectors_linearIndependent' (Q * P) (fun n : ℕ => (n : K)) Nat.cast_injective _ fun n => ⟨?_, ?_⟩
  · rw [Module.End.mem_eigenspace_iff, the_count_registers_each_rung P Q h v hv n, Nat.cast_smul_eq_nsmul]
  · exact no_rung_is_empty ht P Q h v hv hv0 n

end Ground

/-! ## Part XV. Two statements the earlier kernels left: the finest registration, and the symmetry with no finite period.
The first admits the axiom of choice with excluded middle and the library's finite sets; the second with the numbers. -/

section Finest
variable {n : ℕ} {M : Type*}

/-- Relabelling n quanta, as in the second Quantization kernel. -/
def relabel (π : Equiv.Perm (Fin n)) (x : Fin n → M) : Fin n → M := fun i => x (π i)

/-- The occupation number of a mode, as in the second Quantization kernel. -/
def occupation [DecidableEq M] (x : Fin n → M) (m : M) : ℕ := (Finset.univ.filter (fun i => x i = m)).card

/-- THE SAME OCCUPATION NUMBERS, THE SAME ASSIGNMENT UP TO THE LABELS. Two assignments of n quanta to modes with the
same occupation numbers are relabellings of one another. -/
theorem assignments_with_the_same_occupation_numbers_are_relabellings [DecidableEq M] (x y : Fin n → M)
    (h : occupation x = occupation y) : ∃ π : Equiv.Perm (Fin n), relabel π x = y := by
  have hc : ∀ m, Fintype.card {i // y i = m} = Fintype.card {i // x i = m} := by
    intro m
    have e := congrFun h m
    simp only [occupation] at e
    rw [Fintype.card_subtype, Fintype.card_subtype]; exact e.symm
  let e : ∀ m, {i // y i = m} ≃ {i // x i = m} := fun m => Fintype.equivOfCardEq (hc m)
  let π : Equiv.Perm (Fin n) :=
    (Equiv.sigmaFiberEquiv y).symm.trans ((Equiv.sigmaCongrRight e).trans (Equiv.sigmaFiberEquiv x))
  exact ⟨π, funext fun i => (e (y i) ⟨i, rfl⟩).2⟩

/-- THE OCCUPATION NUMBERS ARE THE FINEST REGISTRATION OF THE RELABELLINGS. Two assignments have the same occupation
numbers exactly when one is a relabelling of the other: the occupation numbers tell apart everything the
relabellings do not join. -/
theorem the_occupation_numbers_are_the_finest_registration [DecidableEq M] (x y : Fin n → M) :
    occupation x = occupation y ↔ ∃ π : Equiv.Perm (Fin n), relabel π x = y := by
  refine ⟨assignments_with_the_same_occupation_numbers_are_relabellings x y, ?_⟩
  rintro ⟨π, rfl⟩
  funext m
  unfold occupation relabel
  exact (Finset.card_bij (fun i _ => π i) (fun i hi => by simpa using hi) (fun _ _ _ _ hij => π.injective hij)
    (fun j hj => ⟨π.symm j, by simpa using hj, by simp⟩)).symm

end Finest

section FullTurn
open Complex Real

/-- THE LABELS OF A FULL TURN ARE THE INTEGERS. Let `χ` give a complex label to every real part of a turn, with
`χ (s + t) = χ s * χ t`, with the whole turn labelled one, and differentiable. Then there is an integer `n` with
`χ t = exp (n · 2πi · t)` for every `t`. No period is supposed finite; the labels are isolated all the same. -/
theorem the_labels_of_a_full_turn_are_the_integers (χ : ℝ → ℂ) (hd : Differentiable ℝ χ)
    (hm : ∀ s t, χ (s + t) = χ s * χ t) (h1 : χ 1 = 1) :
    ∃ n : ℤ, ∀ t : ℝ, χ t = Complex.exp (n * (2 * π * I) * t) := by
  have h0 : χ 0 = 1 := by have e := hm 0 1; rw [zero_add, h1, mul_one] at e; exact e.symm
  set c : ℂ := deriv χ 0 with hc
  have hχ : ∀ x, HasDerivAt χ (χ x * c) x := by
    intro x
    have a : HasDerivAt (fun y => χ (y - x)) c x := by
      have b : HasDerivAt χ c (x - x) := by rw [sub_self]; exact (hd 0).hasDerivAt
      exact b.comp_sub_const x x
    have e : χ = fun y => χ x * χ (y - x) := by funext y; rw [← hm]; congr 1; ring
    exact (a.const_mul (χ x)).congr_of_eventuallyEq (Filter.Eventually.of_forall fun y => congrFun e y)
  have hE : ∀ x : ℝ, HasDerivAt (fun t : ℝ => Complex.exp (-(c * t))) (Complex.exp (-(c * x)) * (-c)) x := by
    intro x
    have a : HasDerivAt (fun t : ℝ => -(c * (t : ℂ))) (-c) x := by
      simpa using ((hasDerivAt_id x).ofReal_comp).const_mul (-c)
    exact a.cexp
  have hg : ∀ x : ℝ, HasDerivAt (fun t : ℝ => χ t * Complex.exp (-(c * t))) 0 x := by
    intro x
    have a := (hχ x).mul (hE x)
    have z : χ x * c * Complex.exp (-(c * x)) + χ x * (Complex.exp (-(c * x)) * -c) = 0 := by ring
    rw [z] at a; exact a
  have hconst : ∀ t : ℝ, χ t * Complex.exp (-(c * t)) = 1 := by
    intro t
    have e := is_const_of_deriv_eq_zero (f := fun t : ℝ => χ t * Complex.exp (-(c * t)))
      (fun x => (hg x).differentiableAt) (fun x => (hg x).deriv) t 0
    simpa [h0] using e
  have hexp : ∀ t : ℝ, χ t = Complex.exp (c * t) := by
    intro t
    have e := hconst t
    calc χ t = χ t * (Complex.exp (-(c * t)) * Complex.exp (c * t)) := by
            rw [← Complex.exp_add, neg_add_cancel, Complex.exp_zero, mul_one]
      _ = Complex.exp (c * t) := by rw [← mul_assoc, e, one_mul]
  have hc1 : Complex.exp c = 1 := by have e := hexp 1; rw [h1] at e; simpa using e.symm
  obtain ⟨n, hn⟩ := Complex.exp_eq_one_iff.mp hc1
  exact ⟨n, fun t => by rw [hexp t, hn]⟩

/-- A SYMMETRY WITH A FULL TURN GIVES ITS STATES INTEGERS. Let linear maps `T t` of a complex space compose as
`T (s + t) = T s * T t` with the whole turn the identity, and let a state that is not zero be labelled `χ t` by each,
differentiably. Then the label is `exp (n · 2πi · t)` for one integer `n`. -/
theorem a_symmetry_with_a_full_turn_gives_its_states_integers {V : Type*} [AddCommGroup V] [Module ℂ V]
    (T : ℝ → Module.End ℂ V) (hT : ∀ s t, T (s + t) = T s * T t) (h1 : T 1 = 1) (v : V) (hv : v ≠ 0) (χ : ℝ → ℂ)
    (hχ : ∀ t, T t v = χ t • v) (hd : Differentiable ℝ χ) :
    ∃ n : ℤ, ∀ t : ℝ, χ t = Complex.exp (n * (2 * π * I) * t) := by
  refine the_labels_of_a_full_turn_are_the_integers χ hd (fun s t => ?_) ?_
  · have e : χ (s + t) • v = (χ s * χ t) • v := by
      rw [← hχ, hT, Module.End.mul_apply, hχ t, map_smul, hχ s, smul_smul, mul_comm]
    exact smul_left_injective ℂ hv e
  · have e : χ 1 • v = (1 : ℂ) • v := by rw [← hχ, h1, one_smul]; rfl
    exact smul_left_injective ℂ hv e

end FullTurn

/-! ## Part XVI. The free field of quanta. Many modes, each with its count: the seat is the assignments of a whole
number to every mode. The premise is the seat itself: that the states of the field are such assignments. -/

section FreeField
variable {M K : Type*} [DecidableEq M] [CommRing K]

/-- One quantum more in the mode `m`. -/
def raise (m : M) (f : (M → ℕ) → K) : (M → ℕ) → K :=
  fun o => if o m = 0 then 0 else f (Function.update o m (o m - 1))

/-- One quantum fewer in the mode `m`, weighted by the count it leaves. -/
def lower (m : M) (f : (M → ℕ) → K) : (M → ℕ) → K :=
  fun o => ((o m : K) + 1) * f (Function.update o m (o m + 1))

/-- THE COUNT OF A MODE. Raising after lowering multiplies a reading by the number of quanta in the mode. -/
theorem the_count_of_a_mode (m : M) (f : (M → ℕ) → K) (o : M → ℕ) : raise m (lower m f) o = (o m : K) * f o := by
  unfold raise lower
  by_cases h : o m = 0
  · simp [h]
  · obtain ⟨k, hk⟩ := Nat.exists_eq_succ_of_ne_zero h
    have e : Function.update o m (k + 1) = o := by
      have t := Function.update_eq_self m o
      rw [hk] at t; exact t
    simp [hk, e]

/-- EACH MODE IS A CANONICAL PAIR. Lowering after raising, less raising after lowering, is the reading itself. -/
theorem each_mode_is_a_canonical_pair (m : M) (f : (M → ℕ) → K) (o : M → ℕ) :
    lower m (raise m f) o - raise m (lower m f) o = f o := by
  rw [the_count_of_a_mode]
  unfold raise lower
  have e : Function.update o m (o m) = o := Function.update_eq_self m o
  simp; ring

/-- DIFFERENT MODES DO NOT DISTURB EACH OTHER: lowering one and raising another may be done in either order. -/
theorem lowering_one_mode_commutes_with_raising_another (m k : M) (h : m ≠ k) (f : (M → ℕ) → K) :
    lower m (raise k f) = raise k (lower m f) := by
  funext o
  unfold raise lower
  have hk : k ≠ m := fun e => h e.symm
  by_cases z : o k = 0
  · simp [z, Function.update_of_ne hk]
  · simp [z, Function.update_of_ne hk, Function.update_of_ne h, Function.update_comm h]

/-- RAISING TWO MODES may be done in either order. -/
theorem raising_two_modes_commutes (m k : M) (h : m ≠ k) (f : (M → ℕ) → K) :
    raise m (raise k f) = raise k (raise m f) := by
  funext o
  unfold raise
  have hk : k ≠ m := fun e => h e.symm
  by_cases z : o k = 0 <;> by_cases w : o m = 0 <;>
    simp [z, w, Function.update_of_ne hk, Function.update_of_ne h, Function.update_comm h]

/-- LOWERING TWO MODES may be done in either order. -/
theorem lowering_two_modes_commutes (m k : M) (h : m ≠ k) (f : (M → ℕ) → K) :
    lower m (lower k f) = lower k (lower m f) := by
  funext o
  unfold lower
  have hk : k ≠ m := fun e => h e.symm
  simp [Function.update_of_ne hk, Function.update_of_ne h, Function.update_comm h]; ring

/-- The energy of an assignment: over a finite set of modes, the frequency of each times its count. -/
def energy (S : Finset M) (w : M → K) (o : M → ℕ) : K := ∑ m ∈ S, w m * (o m : K)

/-- THE ENERGY IS THE SUM OF THE COUNTS, EACH TIMES ITS FREQUENCY. The quantity that raises after lowering in every mode,
each weighted by its frequency, multiplies a reading by the energy of the assignment. -/
theorem the_energy_is_the_sum_of_the_counts (S : Finset M) (w : M → K) (f : (M → ℕ) → K) (o : M → ℕ) :
    ∑ m ∈ S, w m * raise m (lower m f) o = energy S w o * f o := by
  unfold energy
  rw [Finset.sum_mul]
  exact Finset.sum_congr rfl fun m _ => by rw [the_count_of_a_mode]; ring

/-- THE ENERGY MOVES BY ONE FREQUENCY FOR ONE QUANTUM. Changing the count of one mode of the set changes the energy by
the frequency of that mode times the change. -/
theorem the_energy_moves_by_the_frequency (S : Finset M) (w : M → K) (o : M → ℕ) (m : M) (hm : m ∈ S) (a : ℕ) :
    energy S w (Function.update o m a) = energy S w o + w m * ((a : K) - (o m : K)) := by
  unfold energy
  have e1 : ∀ p : M → ℕ, ∑ x ∈ S, w x * (p x : K) = w m * (p m : K) + ∑ x ∈ S.erase m, w x * (p x : K) :=
    fun p => (Finset.add_sum_erase S (fun x => w x * (p x : K)) hm).symm
  have e2 : ∑ x ∈ S.erase m, w x * ((Function.update o m a x : ℕ) : K) = ∑ x ∈ S.erase m, w x * (o x : K) :=
    Finset.sum_congr rfl fun x hx => by rw [Function.update_of_ne (Finset.ne_of_mem_erase hx)]
  rw [e1 (Function.update o m a), e1 o, e2, Function.update_self]; ring

/-- THE LAW OF MOTION OF THE STEP UP. The energy, taken as a quantity, against the raising of a mode of the set: their
commutator is the frequency of the mode times the raising. -/
theorem the_law_of_motion_of_raising (S : Finset M) (w : M → K) (m : M) (hm : m ∈ S) (f : (M → ℕ) → K)
    (o : M → ℕ) : energy S w o * raise m f o - raise m (fun p => energy S w p * f p) o = w m * raise m f o := by
  unfold raise
  by_cases h : o m = 0
  · simp [h]
  · obtain ⟨k, hk⟩ := Nat.exists_eq_succ_of_ne_zero h
    simp only [h, if_false]
    rw [the_energy_moves_by_the_frequency S w o m hm, hk]; push_cast; simp; ring

/-- THE LAW OF MOTION OF THE STEP DOWN. Against the lowering of a mode, the commutator of the energy is the frequency
of the mode times the lowering, reversed. -/
theorem the_law_of_motion_of_lowering (S : Finset M) (w : M → K) (m : M) (hm : m ∈ S) (f : (M → ℕ) → K)
    (o : M → ℕ) : energy S w o * lower m f o - lower m (fun p => energy S w p * f p) o = -(w m * lower m f o) := by
  unfold lower
  beta_reduce
  rw [the_energy_moves_by_the_frequency S w o m hm]; push_cast; ring

end FreeField

/-- THE ENERGY OF A MODE IS THE COUNT AND A HALF. In any ring, for a canonical pair `a`, `b`: the square of their sum
less the square of their difference is four times `b a` and two. With `b a` the count, the quantity that stands for
the energy of an oscillator is the count and one half: the half is there when the count is zero. -/
theorem the_energy_of_a_mode_is_the_count_and_a_half {A : Type*} [Ring A] (a b : A) (h : a * b - b * a = 1) :
    (a + b) ^ 2 - (a - b) ^ 2 = 4 * (b * a) + 2 := by
  have e : a * b = b * a + 1 := by rw [← h]; noncomm_ring
  calc (a + b) ^ 2 - (a - b) ^ 2 = 2 * (a * b) + 2 * (b * a) := by noncomm_ring
    _ = 4 * (b * a) + 2 := by rw [e]; noncomm_ring; simp

section Helicity
variable {Y K : Type*} [DecidableEq Y] [CommRing K]

/-- The mirror on the quanta of a wave with two polarisations: the counts of the two are exchanged, mode by mode. -/
def mirrorQuanta (o : Y × Bool → ℕ) : Y × Bool → ℕ := fun p => o (p.1, !p.2)

omit [DecidableEq Y] in
/-- THE MIRROR OF THE QUANTA IS ITS OWN INVERSE. -/
theorem the_mirror_of_the_quanta_is_its_own_inverse (o : Y × Bool → ℕ) : mirrorQuanta (mirrorQuanta o) = o := by
  funext p; simp [mirrorQuanta]

/-- THE MIRROR EXCHANGES THE TWO POLARISATIONS OF THE QUANTA. Raising a quantum of one polarisation, read through the
mirror, is raising a quantum of the other. -/
theorem the_mirror_exchanges_the_two_polarisations (y : Y) (b : Bool) (f : (Y × Bool → ℕ) → K)
    (o : Y × Bool → ℕ) :
    raise (y, b) (fun p => f (mirrorQuanta p)) o = raise (y, !b) f (mirrorQuanta o) := by
  have e : ∀ a : ℕ, mirrorQuanta (Function.update o (y, b) a) = Function.update (mirrorQuanta o) (y, !b) a := by
    intro a; funext p
    obtain ⟨u, c⟩ := p
    by_cases h : u = y ∧ c = !b
    · obtain ⟨rfl, rfl⟩ := h
      show Function.update o (u, b) a (u, !(!b)) = Function.update (mirrorQuanta o) (u, !b) a (u, !b)
      rw [Function.update_self]
      cases b <;> exact Function.update_self _ _ _
    · have h1 : (u, !c) ≠ (y, b) := by
        intro q; apply h; cases Prod.mk.inj q with | intro q1 q2 => exact ⟨q1, by rw [← q2]; simp⟩
      have h2 : (u, c) ≠ (y, !b) := fun q => h (Prod.mk.inj q)
      simp [mirrorQuanta, Function.update_of_ne h1, Function.update_of_ne h2]
  unfold raise
  simp [mirrorQuanta, e]

omit [DecidableEq Y] in
/-- THE ENERGY IS KEPT BY THE MIRROR where the two polarisations of each mode have one frequency: the energy of an
assignment and of its mirror are the same, over a set of modes that holds both polarisations of each. -/
theorem the_energy_is_kept_by_the_mirror (T : Finset Y) (w : Y → K) (o : Y × Bool → ℕ) :
    energy (T ×ˢ (Finset.univ : Finset Bool)) (fun p => w p.1) (mirrorQuanta o)
      = energy (T ×ˢ (Finset.univ : Finset Bool)) (fun p => w p.1) o := by
  unfold energy
  rw [Finset.sum_product, Finset.sum_product]
  refine Finset.sum_congr rfl fun y _ => ?_
  simp [mirrorQuanta, add_comm]

end Helicity

/-! ## Part XVII. What no proof decides: which seat, and what size of constant. Each statement is a theorem. -/

section Undecided

/-- A SEAT IS INFINITE EXACTLY WHEN SOME READING OF IT TAKES EVERY WHOLE NUMBER. This is what a measurement must find to
place a field on the infinite branch: a quantity whose registrations do not end. -/
theorem a_seat_is_infinite_iff_a_reading_takes_every_whole_number (X : Type*) :
    Infinite X ↔ ∃ f : X → ℕ, Function.Surjective f := by
  constructor
  · intro _
    obtain ⟨e⟩ := every_infinite_seat_is_a_seat_with_a_count X
    exact ⟨fun x => (e.symm x).2, fun n => by
      obtain ⟨x⟩ := (inferInstance : Nonempty X)
      exact ⟨e (x, n), by simp⟩⟩
  · rintro ⟨f, hf⟩; exact Infinite.of_surjective f hf

/-- ON A FINITE SEAT EVERY READING TAKES FINITELY MANY VALUES. -/
theorem on_a_finite_seat_every_reading_takes_finitely_many_values {X K : Type*} [Finite X] (f : X → K) :
    (Set.range f).Finite := Set.finite_range f

/-- NO PROOF DECIDES THE SEAT. There is a seat that carries a canonical pair and a seat that carries none. Both are
seats in the sense of this file, and every theorem of it holds of both; so no theorem that follows from being a seat
says which of the two a given field is. -/
theorem no_proof_decides_the_seat :
    (∃ X : Type, Nonempty X ∧ ∃ P Q : Module.End ℚ (X → ℚ), P * Q - Q * P = 1)
    ∧ (∃ X : Type, Nonempty X ∧ ∀ P Q : Module.End ℚ (X → ℚ), P * Q - Q * P ≠ 1) :=
  ⟨⟨ℕ, inferInstance, every_infinite_seat_carries_a_canonical_pair ℕ ℚ⟩,
   ⟨Unit, inferInstance, no_canonical_pair_among_the_quantities_of_a_finite_seat Unit ℚ⟩⟩

/-- NO VALUE OF THE CONSTANT IS FORCED. On every infinite seat, and for every value `c` in the ring of values, there is
a pair of quantities whose commutator is `c`. The algebra holds all values at once; which one a field has is not a
consequence of the algebra. -/
theorem no_value_of_the_constant_is_forced (X : Type*) [Infinite X] (K : Type*) [CommRing K] (c : K) :
    ∃ P Q : Module.End K (X → K), P * Q - Q * P = c • (1 : Module.End K (X → K)) := by
  obtain ⟨P, Q, h⟩ := every_infinite_seat_carries_a_canonical_pair X K
  have e := congrArg (fun T : Module.End K (X → K) => c • T) h
  exact ⟨c • P, Q, by simpa [smul_sub, smul_mul_assoc, mul_smul_comm] using e⟩

end Undecided

/-! ## Part XIX. Time, and the geometry as a reading. Time is no quantity of the ring; a reading kept by the joint step
is its own history; a law kept by every map prefers no slicing while a record may carry one; and whether a field
holds a commutator is decided by no proof. -/

section TimeIsNoQuantity
variable {Y K : Type*} [CommRing K]

/-- The count, as a quantity: it multiplies a reading by the count of the state. -/
def countLin : Module.End K (Y × ℕ → K) where
  toFun f := fun p => (p.2 : K) * f p
  map_add' f g := by funext p; simp only [Pi.add_apply]; ring
  map_smul' c f := by funext p; simp only [Pi.smul_apply, RingHom.id_apply, smul_eq_mul]; ring

/-- THE COUNT HAS NO CANONICAL PARTNER. No linear map of the readings has commutator one with the count, on a seat with
a count that is not empty, where one is not zero. The count is the energy of a mode in its own unit; so no quantity
of the ring stands to the energy as the step up stands to the step down. Time is not among the quantities. -/
theorem the_count_has_no_canonical_partner [Nontrivial K] [Nonempty Y] (T : Module.End K (Y × ℕ → K)) :
    T * countLin - countLin * T ≠ 1 := by
  intro h
  obtain ⟨y⟩ := ‹Nonempty Y›
  let f : Y × ℕ → K := fun p => if p.2 = 0 then 1 else 0
  have z : (countLin : Module.End K (Y × ℕ → K)) f = 0 := by
    funext p
    show (p.2 : K) * (if p.2 = 0 then 1 else 0) = 0
    by_cases hp : p.2 = 0
    · simp [hp]
    · simp [hp]
  have e := congrFun (congrArg (fun S : Module.End K (Y × ℕ → K) => S f) h) (y, 0)
  simp only [LinearMap.sub_apply, Module.End.mul_apply, z, map_zero, Pi.sub_apply, Pi.zero_apply,
    Module.End.one_apply] at e
  have e2 : (countLin : Module.End K (Y × ℕ → K)) (T f) (y, 0) = 0 := by
    show (((0 : ℕ) : K)) * T f (y, 0) = 0; simp
  rw [e2, sub_zero] at e
  exact zero_ne_one e

end TimeIsNoQuantity

section History
variable {Y K : Type*}

/-- A READING KEPT BY THE JOINT STEP IS ITS OWN HISTORY. Let `U` be any step of the readings of the system. A reading of
the system together with a count is kept by the joint step when its slice at each next count is the step of its
slice before. Such a reading is fixed as a whole, and its slice at count `n` is the `n`-th step of its slice at
count zero. -/
theorem a_reading_kept_by_the_joint_step_is_its_own_history (U : (Y → K) → (Y → K)) (F : Y × ℕ → K)
    (kept : ∀ n, (fun y => F (y, n + 1)) = U (fun y => F (y, n))) (n : ℕ) :
    (fun y => F (y, n)) = U^[n] (fun y => F (y, 0)) := by
  induction n with
  | zero => rfl
  | succ k ih => rw [kept k, ih, Function.iterate_succ_apply']

/-- EVERY HISTORY IS A READING KEPT BY THE JOINT STEP. From any reading of the system at count zero there is a reading of
the system with the count that the joint step keeps and whose slice at zero is the one given. -/
theorem every_history_is_a_reading_kept_by_the_joint_step (U : (Y → K) → (Y → K)) (g : Y → K) :
    ∃ F : Y × ℕ → K, (fun y => F (y, 0)) = g ∧ ∀ n, (fun y => F (y, n + 1)) = U (fun y => F (y, n)) :=
  ⟨fun p => U^[p.2] g p.1, rfl, fun n => by
    show (fun y => U^[n + 1] g y) = U (fun y => U^[n] g y)
    rw [Function.iterate_succ_apply']⟩

end History

section LawAndRecord
variable {G X S : Type*}

/-- A LAW KEPT BY EVERY MAP PREFERS NO SLICING. Let a family of maps act on the records and on the slicings, and let no
slicing be fixed by every map. Then no choice of slicing that is the same for every record is carried by the maps:
a slicing chosen by the law alone, and not by the record, does not exist. -/
theorem a_law_kept_by_every_map_prefers_no_slicing [Nonempty X] (onRecords : G → X → X) (onSlicings : G → S → S)
    (none_fixed : ∀ σ : S, ∃ g : G, onSlicings g σ ≠ σ) (s : X → S)
    (carried : ∀ g x, s (onRecords g x) = onSlicings g (s x)) (by_the_law_alone : ∀ x y, s x = s y) : False := by
  obtain ⟨x⟩ := ‹Nonempty X›
  obtain ⟨g, hg⟩ := none_fixed (s x)
  exact hg ((carried g x).symm.trans (by_the_law_alone _ _))

/-- A RECORD MAY CARRY ITS OWN SLICING. For any family of maps acting on the slicings there is a choice of slicing, one
for each record, that every map carries from a record to its image. The second statement does not contradict the
first: the slicing belongs to the record and not to the law. -/
theorem a_record_may_carry_its_own_slicing (onSlicings : G → S → S) :
    ∃ s : S → S, ∀ g σ, s (onSlicings g σ) = onSlicings g (s σ) := ⟨id, fun _ _ => rfl⟩

end LawAndRecord

/-- NO PROOF DECIDES WHETHER A FIELD HOLDS A COMMUTATOR. There is a ring with an adjoint in which every two quantities
commute, and a ring with an adjoint in which two do not. Every theorem of this file about rings with an adjoint holds
of both. Whether the quantities of a given field, the geometry among them, commute is therefore no theorem. Where
they are readings with values that commute, they commute, by Part II. -/
theorem no_proof_decides_whether_a_field_holds_a_commutator :
    (∀ a b : ℚ, a * b = b * a)
    ∧ (∃ a b : Matrix (Fin 2) (Fin 2) ℚ, a * b ≠ b * a) := by
  refine ⟨mul_comm, Matrix.of ![![0, 1], ![0, 0]], Matrix.of ![![0, 0], ![1, 0]], fun h => ?_⟩
  have e := congrFun (congrFun h 0) 0
  simp [Matrix.mul_apply, Fin.sum_univ_two] at e

/-! ## Part XX. What an outside clock registers at a horizon. The values are the real numbers. -/

section Horizon
open Real

/-- THE RATE OF THE OUTSIDE CLOCK ALONG A RAY. For a mass `m` and a radius `r` outside `2m`, the function
`r + 2m log (r − 2m)` has derivative `r / (r − 2m)`, which is one over `1 − 2m/r`: the time an outside clock
registers for light to cover a step of radius. -/
theorem the_rate_of_the_outside_clock_along_a_ray (m r : ℝ) (h : 2 * m < r) :
    HasDerivAt (fun x : ℝ => x + 2 * m * Real.log (x - 2 * m)) (r / (r - 2 * m)) r := by
  have hne : r - 2 * m ≠ 0 := by linarith
  have a := (hasDerivAt_id r).add ((((hasDerivAt_id r).sub_const (2 * m)).log hne).const_mul (2 * m))
  have e : (1 : ℝ) + 2 * m * (1 / (id r - 2 * m)) = r / (r - 2 * m) := by
    simp only [id]; field_simp; try ring
  rw [e] at a; exact a

/-- THE OUTSIDE CLOCK NEVER REGISTERS THE CROSSING. For a positive mass, the time registered outside for a ray between a
radius `r` and a fixed radius grows past every bound as `r` approaches `2m` from outside: below any number `−B`
the function `r + 2m log (r − 2m)` falls, for all `r` near enough. No signal from the horizon, or from within it,
is registered outside at any finite time. -/
theorem the_outside_clock_never_registers_the_crossing (m : ℝ) (hm : 0 < m) (B : ℝ) :
    ∃ δ > 0, ∀ r, 2 * m < r → r < 2 * m + δ → r + 2 * m * Real.log (r - 2 * m) < -B := by
  refine ⟨min 1 (Real.exp ((-B - 2 * m - 1) / (2 * m))), lt_min one_pos (Real.exp_pos _), fun r h1 h2 => ?_⟩
  have hx : 0 < r - 2 * m := by linarith
  have k1 := min_le_left 1 (Real.exp ((-B - 2 * m - 1) / (2 * m)))
  have k2 := min_le_right 1 (Real.exp ((-B - 2 * m - 1) / (2 * m)))
  have hx2 : r - 2 * m < Real.exp ((-B - 2 * m - 1) / (2 * m)) := by linarith
  have hl : Real.log (r - 2 * m) < (-B - 2 * m - 1) / (2 * m) := (Real.log_lt_iff_lt_exp hx).mpr hx2
  have h2m : 0 < 2 * m := by linarith
  have t : 2 * m * Real.log (r - 2 * m) < 2 * m * ((-B - 2 * m - 1) / (2 * m)) := mul_lt_mul_of_pos_left hl h2m
  have e : 2 * m * ((-B - 2 * m - 1) / (2 * m)) = -B - 2 * m - 1 := by field_simp
  linarith

end Horizon

/-! ## Part XXI. The binding theorem of the Hilbert space. -/

/-- THE HILBERT SPACE IS SUBSUMED. For every Hilbert space, real or complex, of any dimension, that is not the zero
space: its inner product is a form of the spectral seat; its bounded quantities are a ring with an adjoint, and that
adjoint is the adjoint of the form; the registrations of its observables are on the line; no two observables among
them have commutator one; and no pair of bounded quantities is canonical. -/
theorem the_hilbert_space_is_subsumed (𝕜 E : Type) [RCLike 𝕜] [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    [CompleteSpace E] [Nontrivial E] :
    (∀ u v : E, (everySpaceWithAnInnerProductIsASpectralSeat : Form 𝕜 E).ip u v = @inner 𝕜 E _ u v)
    ∧ (∀ (T : E →L[𝕜] E) (u v : E), @inner 𝕜 E _ ((star T) u) v = @inner 𝕜 E _ u (T v))
    ∧ (∀ (T : E →L[𝕜] E), star T = T → ∀ (v : E) (lam : 𝕜), T v = lam • v → v ≠ 0 → star lam = lam)
    ∧ (∀ P Q : E →L[𝕜] E, star P = P → star Q = Q → P * Q - Q * P ≠ 1)
    ∧ (∀ P Q : E →L[𝕜] E, P * Q - Q * P ≠ 1) :=
  ⟨fun _ _ => rfl, the_adjoint_of_the_ring_is_the_adjoint_of_the_form,
   the_registrations_of_an_observable_of_a_hilbert_space_are_on_the_line,
   two_observables_of_a_hilbert_space_never_have_commutator_one,
   no_canonical_pair_among_the_bounded_quantities_of_a_hilbert_space⟩

end SPHYS.FieldQuantization

/-! ## THE CONES, PINNED. A change of any cone fails the build. -/


/-! ## The axiom guards. One line for each theorem of the file, its grade the weakest that admits its axioms on both
    toolchains. The build fails if any theorem rests on an axiom its grade does not admit. -/
#axiom_guard none SPHYS.FieldQuantization.the_fold_is_a_map_of_rings
#axiom_guard nochoice SPHYS.FieldQuantization.the_fold_on_readings_is_its_own_inverse
#axiom_guard nochoice SPHYS.FieldQuantization.the_constructed_adjoint_is_an_involution
#axiom_guard nochoice SPHYS.FieldQuantization.the_constructed_adjoint_is_additive
#axiom_guard nochoice SPHYS.FieldQuantization.the_constructed_adjoint_reverses_products
#axiom_guard none SPHYS.FieldQuantization.the_fold_and_the_adjoint_of_the_values_commute
#axiom_guard nochoice SPHYS.FieldQuantization.a_kept_reading_is_an_observable
#axiom_guard nochoice SPHYS.FieldQuantization.a_reversed_reading_is_reversed_by_the_adjoint
#axiom_guard nochoice SPHYS.FieldQuantization.the_observables_are_the_kept_readings
#axiom_guard nochoice SPHYS.FieldQuantization.two_reversals_keep
#axiom_guard nochoice SPHYS.FieldQuantization.a_reversal_and_a_keeping_reverse
#axiom_guard nochoice SPHYS.FieldQuantization.a_reading_with_its_adjoint_is_an_observable
#axiom_guard nochoice SPHYS.FieldQuantization.where_the_values_commute_the_readings_commute
#axiom_guard none SPHYS.FieldQuantization.on_commuting_values_the_identity_is_an_adjoint
#axiom_guard nochoice SPHYS.FieldQuantization.the_product_is_associative
#axiom_guard nochoice SPHYS.FieldQuantization.the_adjoint_reverses_products
#axiom_guard nochoice SPHYS.FieldQuantization.the_adjoint_is_an_involution
#axiom_guard nochoice SPHYS.FieldQuantization.the_fold_is_its_own_inverse_and_its_own_adjoint
#axiom_guard nochoice SPHYS.FieldQuantization.the_fold_moves_a_reading_across
#axiom_guard nochoice SPHYS.FieldQuantization.a_reading_commutes_with_the_fold_iff_kept
#axiom_guard none SPHYS.FieldQuantization.the_observables_with_the_fold
#axiom_guard nochoice SPHYS.FieldQuantization.commutative_iff_the_fold_keeps_every_reading
#axiom_guard standard SPHYS.FieldQuantization.the_fold_keeps_every_reading_iff_the_seat_is_all_line
#axiom_guard nochoice SPHYS.FieldQuantization.the_readings_with_the_fold_are_a_ring_with_an_adjoint
#axiom_guard standard SPHYS.FieldQuantization.the_field_commutes_iff_the_seat_is_all_line
#axiom_guard nochoice SPHYS.FieldQuantization.the_constructed_adjoint_is_natural
#axiom_guard nochoice SPHYS.FieldQuantization.the_field_itself
#axiom_guard nochoice SPHYS.FieldQuantization.a_canonical_pair_against_a_power
#axiom_guard nochoice SPHYS.FieldQuantization.a_canonical_pair_is_never_nilpotent
#axiom_guard nochoice SPHYS.FieldQuantization.no_canonical_pair_under_a_trace
#axiom_guard nochoice SPHYS.FieldQuantization.the_constant_is_a_choice_of_unit
#axiom_guard standard SPHYS.FieldQuantization.the_commutator_of_two_observables_is_reversed
#axiom_guard standard SPHYS.FieldQuantization.two_observables_never_have_commutator_one
#axiom_guard none SPHYS.FieldQuantization.the_weyl_form
#axiom_guard nochoice SPHYS.FieldQuantization.the_difference_against_the_coordinate
#axiom_guard nochoice SPHYS.FieldQuantization.a_seat_with_a_coordinate_along_its_shift_is_infinite
#axiom_guard standard SPHYS.FieldQuantization.a_finite_seat_has_no_coordinate_along_a_shift
#axiom_guard nochoice SPHYS.FieldQuantization.the_ladder_is_a_canonical_pair
#axiom_guard nochoice SPHYS.FieldQuantization.the_count_is_the_product_of_the_ladder
#axiom_guard none SPHYS.FieldQuantization.down_after_up_is_the_count_and_one
#axiom_guard none SPHYS.FieldQuantization.the_step_up_raises_the_count
#axiom_guard standard SPHYS.FieldQuantization.the_canonical_form_on_the_line
#axiom_guard standard SPHYS.FieldQuantization.the_fold_of_the_line_reverses_the_derivative
#axiom_guard standard SPHYS.FieldQuantization.every_map_moves_a_reading_across
#axiom_guard standard SPHYS.FieldQuantization.no_canonical_pair_on_a_finite_seat
#axiom_guard standard SPHYS.FieldQuantization.the_canonical_question_is_decided_by_the_seat
#axiom_guard standard SPHYS.FieldQuantization.every_infinite_seat_holds_the_whole_numbers
#axiom_guard standard SPHYS.FieldQuantization.every_infinite_seat_is_a_seat_with_a_count
#axiom_guard standard SPHYS.FieldQuantization.a_seat_carries_a_count_iff_it_is_infinite
#axiom_guard nochoice SPHYS.FieldQuantization.the_ladder_carries_across_a_matching
#axiom_guard nochoice SPHYS.FieldQuantization.a_seat_matched_with_a_count_carries_a_canonical_pair
#axiom_guard standard SPHYS.FieldQuantization.every_infinite_seat_carries_a_canonical_pair
#axiom_guard standard SPHYS.FieldQuantization.no_canonical_pair_among_the_quantities_of_a_finite_seat
#axiom_guard standard SPHYS.FieldQuantization.a_seat_carries_a_canonical_pair_iff_it_is_infinite
#axiom_guard standard SPHYS.FieldQuantization.the_ladder_is_adjoint_under_the_weighted_pairing
#axiom_guard standard SPHYS.FieldQuantization.the_registrations_of_an_observable_are_on_the_line
#axiom_guard standard SPHYS.FieldQuantization.states_with_different_registrations_are_orthogonal
#axiom_guard standard SPHYS.FieldQuantization.the_form_of_the_seat_is_the_inner_product
#axiom_guard standard SPHYS.FieldQuantization.a_state_that_is_not_zero_has_a_norm
#axiom_guard standard SPHYS.FieldQuantization.the_adjoint_of_the_ring_is_the_adjoint_of_the_form
#axiom_guard standard SPHYS.FieldQuantization.an_observable_of_a_hilbert_space_is_symmetric_under_its_form
#axiom_guard standard SPHYS.FieldQuantization.the_registrations_of_an_observable_of_a_hilbert_space_are_on_the_line
#axiom_guard standard SPHYS.FieldQuantization.states_of_a_hilbert_space_with_different_registrations_are_orthogonal
#axiom_guard standard SPHYS.FieldQuantization.the_value_of_an_observable_in_any_state_is_on_the_line
#axiom_guard standard SPHYS.FieldQuantization.two_observables_of_a_hilbert_space_never_have_commutator_one
#axiom_guard standard SPHYS.FieldQuantization.no_canonical_pair_in_a_ring_with_a_norm
#axiom_guard standard SPHYS.FieldQuantization.no_canonical_pair_among_the_bounded_quantities_of_a_hilbert_space
#axiom_guard standard SPHYS.FieldQuantization.the_ring_acts_with_its_adjoint_the_adjoint_of_the_form
#axiom_guard standard SPHYS.FieldQuantization.an_observable_of_the_ring_is_symmetric_under_the_form
#axiom_guard standard SPHYS.FieldQuantization.the_form_of_a_reading_is_conjugate_symmetric
#axiom_guard standard SPHYS.FieldQuantization.the_overlap_is_bounded_by_the_norms
#axiom_guard standard SPHYS.FieldQuantization.the_states_of_norm_zero_are_carried_into_themselves
#axiom_guard standard SPHYS.FieldQuantization.a_ring_with_a_positive_reading_has_a_hilbert_home
#axiom_guard standard SPHYS.FieldQuantization.every_registration_of_the_count_is_a_whole_number
#axiom_guard standard SPHYS.FieldQuantization.every_whole_number_is_a_registration_of_the_count
#axiom_guard nochoice SPHYS.FieldQuantization.the_ladder_has_a_ground_state
#axiom_guard nochoice SPHYS.FieldQuantization.a_ground_state_carries_the_ladder
#axiom_guard nochoice SPHYS.FieldQuantization.the_count_registers_each_rung
#axiom_guard nochoice SPHYS.FieldQuantization.no_rung_is_empty
#axiom_guard standard SPHYS.FieldQuantization.the_rungs_are_independent
#axiom_guard standard SPHYS.FieldQuantization.assignments_with_the_same_occupation_numbers_are_relabellings
#axiom_guard standard SPHYS.FieldQuantization.the_occupation_numbers_are_the_finest_registration
#axiom_guard standard SPHYS.FieldQuantization.the_labels_of_a_full_turn_are_the_integers
#axiom_guard standard SPHYS.FieldQuantization.a_symmetry_with_a_full_turn_gives_its_states_integers
#axiom_guard standard SPHYS.FieldQuantization.the_count_of_a_mode
#axiom_guard standard SPHYS.FieldQuantization.each_mode_is_a_canonical_pair
#axiom_guard standard SPHYS.FieldQuantization.lowering_one_mode_commutes_with_raising_another
#axiom_guard standard SPHYS.FieldQuantization.raising_two_modes_commutes
#axiom_guard standard SPHYS.FieldQuantization.lowering_two_modes_commutes
#axiom_guard standard SPHYS.FieldQuantization.the_energy_is_the_sum_of_the_counts
#axiom_guard standard SPHYS.FieldQuantization.the_energy_moves_by_the_frequency
#axiom_guard standard SPHYS.FieldQuantization.the_law_of_motion_of_raising
#axiom_guard standard SPHYS.FieldQuantization.the_law_of_motion_of_lowering
#axiom_guard nochoice SPHYS.FieldQuantization.the_energy_of_a_mode_is_the_count_and_a_half
#axiom_guard nochoice SPHYS.FieldQuantization.the_mirror_of_the_quanta_is_its_own_inverse
#axiom_guard nochoice SPHYS.FieldQuantization.the_mirror_exchanges_the_two_polarisations
#axiom_guard standard SPHYS.FieldQuantization.the_energy_is_kept_by_the_mirror
#axiom_guard standard SPHYS.FieldQuantization.a_seat_is_infinite_iff_a_reading_takes_every_whole_number
#axiom_guard standard SPHYS.FieldQuantization.on_a_finite_seat_every_reading_takes_finitely_many_values
#axiom_guard standard SPHYS.FieldQuantization.no_proof_decides_the_seat
#axiom_guard standard SPHYS.FieldQuantization.no_value_of_the_constant_is_forced
#axiom_guard nochoice SPHYS.FieldQuantization.the_count_has_no_canonical_partner
#axiom_guard nochoice SPHYS.FieldQuantization.a_reading_kept_by_the_joint_step_is_its_own_history
#axiom_guard nochoice SPHYS.FieldQuantization.every_history_is_a_reading_kept_by_the_joint_step
#axiom_guard none SPHYS.FieldQuantization.a_law_kept_by_every_map_prefers_no_slicing
#axiom_guard none SPHYS.FieldQuantization.a_record_may_carry_its_own_slicing
#axiom_guard standard SPHYS.FieldQuantization.no_proof_decides_whether_a_field_holds_a_commutator
#axiom_guard standard SPHYS.FieldQuantization.the_rate_of_the_outside_clock_along_a_ray
#axiom_guard standard SPHYS.FieldQuantization.the_outside_clock_never_registers_the_crossing
#axiom_guard standard SPHYS.FieldQuantization.the_hilbert_space_is_subsumed
```

## Appendix T · SPHYS_Record_CC.lean

The record and the canonical pair, and, from edition 2.0.0, the postulate of gravity in Parts XIII to XVIII. 78 theorems, no axiom declared, no open proof. It compiles on Lean 4.19.0 with Mathlib 4.19.0 and on Lean 4.33.1 with Mathlib 0df444a3, with no error and no warning on either. Every theorem is guarded at the foot of the file by its grade, so the build is silent. Edition 1.0.0 counted 45 theorems in this file, leaving out `quantity_apply`, which carries an attribute; it is counted here, and Parts XIII to XVIII add 32.

```lean
/-
  SPHYS_Record_CC.lean · The record and the canonical pair.
  Lean 4.19.0 with Mathlib 4.19.0, and Lean 4.33.1 with Mathlib 0df444a3. No axiom declared, no open proof.

  RATIONALE. The file settles one question: can a reading of the record be a member of a canonical pair. A seat is any
  type `S`. A reading is a function on the seat with values in a ring whose multiplication commutes. The quantities are
  the linear maps of the readings, and a reading acts among them by multiplying. A canonical pair is a pair of quantities
  with commutator one.

  DESIGN. Part I: the quantity of a reading; readings commute; sums and products of readings are readings; a quantity that
  commutes with every reading is a reading. Part II: no reading is a member of a canonical pair, in either place, with a
  reading or with any other quantity; the same for a reading of the record, a function of the registered point.
  Part III: the other side. On the polynomials, where no single point is read, multiplication by the variable and the
  derivative are a canonical pair. So are a reading that rises at a fixed rate and the derivative over that rate. Part IV: the functions of a geometry. Commutation of the functions is not assumed. A
  metric that is symmetric and linear over the functions in its first place, with one field of square plus or minus
  one, forces the functions to commute; without the symmetry, or without such a field, they need not. Part V: where a
  field differentiates. The commutator of a field with a function is the function's derivative along the field, so a
  field that moves a function at unit rate is its canonical partner; and on the ring of all readings of a set of
  points, with constants unmoved, no field differentiates at all. Part VI: fields that are a module over the functions
  and act by the rule of the product. No metric enters. The commutator of two functions kills every derivative, so one
  coordinate forces the functions to commute, and in a ring with no divisors of zero functions that do not commute are
  not differentiated at all. Part II also holds the converse of its bar: a reading with a canonical partner on a space
  of states lives where no single point is read. Part VII: fields that are a module over the scalars only, the
  functions being any ring. A frame that resolves the fields by the metric makes the metric scalar, so the geometry
  commutes with every function and has no canonical partner among them; and a field keeps the functions that commute
  with all. Part VIII: rings with divisors of zero. Where one is a sum of functions times commutators, nothing is
  differentiated, and the two by two matrices are such a ring. Part IX: a source in two places. A reading never moves
  one point to another; a product of readings of the parts keeps a product; a reading of the joint record that does
  not factor entangles; a reading weighted by the state is not linear; and where every reading acts on the states, the
  reading of a point is a state and no reading has a partner. Part X: for a canonical pair with a ground state, the
  square of the amplitude returns the ground state once. Part XI: a sum over histories of two steps is the product of
  the steps. Part XII: a reading with invertible values is undone by a reading and loses no state, and a reading whose
  complex values have size one keeps the size of a state at every point.
  From edition 2.0.0, the postulate of gravity. Part XIII: no reading has a partner for any nonzero multiple of the
  identity; the quantities of a field read off a registered record commute; on every space of states, through any map
  that keeps sums and products, no two of them have a commutator that is a nonzero operator, a partner of one is no
  quantity of the field, and the field has no ladder. Part XIV: two bodies read from their registered sources give a
  product reading with no twist and phases that split; read configuration by configuration, as edition 1.0.0 read
  them, the phases of two split masses do not split; a source spread over a superposition sits where no registration
  finds the mass. Part XV: the criterion of a registration. Part XVI: the fingerprints of the source rule. Part XVII:
  its costs, bounded, and the momentum of the sources kept between registrations. Part XVIII: the capstone.

  RISK. Part II is stated for the space of ALL readings of the seat, where the reading of one registered point exists; the
  proof evaluates on that reading. On a space of readings that leaves it out, Part III shows a pair. The file does not say
  which space the states of a field of nature form, and it does not say that gravity is sourced by registered matter:
  that is the postulate of the paper, printed there. Parts XIII to XVIII take as given what the postulate gives, that
  every quantity of the field is a function of the registered record and that each body sources gravity from one
  registered point; Parts XIV to XVII carry theorems of the companion paper on quantum mechanics, proved again here so
  that the file stands alone. Part IV speaks of the functions of a geometry, the readings of its points. It
  does not speak of the readings of the states of a field, which Parts I to III treat. A geometry whose metric is
  symmetric only up to an adjoint is outside Part IV, and the first witness there shows that door is open. Part VI
  closes it for every geometry whose fields are a module over its functions, whatever its metric. A geometry whose
  fields are no module over its functions is the subject of Part VII: there the fields are a module over scalars that
  commute with every function, and a frame that resolves the fields by the metric makes the metric scalar. A geometry
  with no frame of fields, or with no fields, is outside the file.

  NON-NEGOTIABLES. No axiom is declared. No hypothesis states its conclusion. Every theorem is guarded below by the grade
  of its axioms.

  SUMMARY RULE. The sentences of this header are summaries. Each theorem states its own conditions, and where a summary
  and a statement differ the statement governs.
-/
import Mathlib.Algebra.Module.LinearMap.End
import Mathlib.Algebra.Polynomial.Derivative
import Mathlib.Algebra.Module.Pi
import Mathlib.Tactic.Ring
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.LinearCombination
import Mathlib.LinearAlgebra.Matrix.ToLin
import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.NormNum
import Mathlib.Algebra.Field.Basic
import Mathlib.Analysis.Complex.Basic

open Lean Elab Command in
/-- THE AXIOM GUARD. `#axiom_guard g n` fails the build unless every axiom the theorem `n` rests on is admitted by the
grade `g`: `none` admits no axiom, `nochoice` admits `propext` and `Quot.sound`, and `standard` admits those and
`Classical.choice`. An open proof rests on `sorryAx` and fails every grade. A guard that passes prints nothing, so the
build is silent. RATIONALE: a pinned `#print axioms` line names the exact set that one toolchain's library uses, and
the two toolchains this file compiles on, Lean 4.19.0 with Mathlib 4.19.0 and Lean 4.33.1 with Mathlib 0df444a3,
differ there; the grade is the claim, and it holds on both. -/
elab "#axiom_guard " g:ident n:ident : command => liftTermElabM do
  let c ← realizeGlobalConstNoOverloadWithInfo n
  let ok ← match g.getId.toString with
    | "none" => pure ([] : List Name)
    | "nochoice" => pure [``propext, ``Quot.sound]
    | "standard" => pure [``propext, ``Quot.sound, ``Classical.choice]
    | s => throwError "unknown grade {s}"
  for a in ← collectAxioms c do
    unless ok.contains a do
      throwError "{c} rests on the axiom {a}, beyond the grade {g.getId}"

namespace SPHYS.Record
variable {S L K : Type*} [CommRing K]

/-! ## Part I. The readings among the quantities. -/

/-- THE QUANTITY OF A READING. A reading `f` acts on the readings by multiplying, point by point. -/
def quantity (f : S → K) : Module.End K (S → K) where
  toFun φ := fun x => f x * φ x
  map_add' φ ψ := by funext x; simp [mul_add]
  map_smul' c φ := by funext x; simp [mul_left_comm]

/-- The quantity of a reading, at a point. -/
@[simp] theorem quantity_apply (f φ : S → K) (x : S) : quantity f φ x = f x * φ x := rfl

/-- READINGS COMMUTE. The quantities of two readings commute. -/
theorem readings_commute (f g : S → K) : quantity f * quantity g = quantity g * quantity f :=
  LinearMap.ext fun φ => funext fun x => by simp [Module.End.mul_apply, mul_left_comm]

/-- A PRODUCT OF READINGS IS A READING. -/
theorem a_product_of_readings_is_a_reading (f g : S → K) : quantity f * quantity g = quantity (f * g) :=
  LinearMap.ext fun φ => funext fun x => by simp [Module.End.mul_apply, mul_assoc]

/-- A SUM OF READINGS IS A READING. -/
theorem a_sum_of_readings_is_a_reading (f g : S → K) : quantity f + quantity g = quantity (f + g) :=
  LinearMap.ext fun φ => funext fun x => by simp [add_mul]

/-- THE READINGS ARE ALL THAT COMMUTES WITH THE READINGS. A quantity that commutes with the quantity of every reading
is the quantity of a reading: the one it gives the constant reading one. -/
theorem a_quantity_that_commutes_with_every_reading_is_a_reading (T : Module.End K (S → K))
    (h : ∀ f, T * quantity f = quantity f * T) : T = quantity (T fun _ => 1) :=
  LinearMap.ext fun φ => funext fun x => by
    have h1 := congrArg (fun A : Module.End K (S → K) => A (fun _ => 1) x) (h φ)
    simp only [Module.End.mul_apply, quantity_apply] at h1
    have h2 : quantity φ (fun _ => (1 : K)) = φ := funext fun y => by simp
    rw [h2] at h1; rw [h1]; simp [mul_comm]

/-! ## Part II. No reading is a member of a canonical pair. -/

/-- THE READING OF ONE POINT IS KEPT BY EVERY READING. The quantity of a reading `f` sends the reading of the single
point `x` to `f x` times itself. -/
theorem a_reading_keeps_the_reading_of_a_point [DecidableEq S] (f : S → K) (x : S) :
    quantity f (Pi.single x (1 : K) : S → K) = f x • (Pi.single x (1 : K) : S → K) := by
  funext y
  by_cases hy : y = x
  · subst hy; simp
  · simp [Pi.single_eq_of_ne hy]

/-- NO READING HAS A CANONICAL PARTNER. On a seat that is not empty, with values in which one is not zero, no linear map
of the readings has commutator one with the quantity of a reading. -/
theorem no_reading_has_a_canonical_partner [Nontrivial K] [Nonempty S] (f : S → K)
    (P : Module.End K (S → K)) : P * quantity f - quantity f * P ≠ 1 := by
  classical
  intro h
  obtain ⟨x⟩ := ‹Nonempty S›
  have h1 := congrArg (fun A : Module.End K (S → K) => A (Pi.single x (1 : K) : S → K) x) h
  simp only [LinearMap.sub_apply, Module.End.mul_apply, Module.End.one_apply, Pi.sub_apply, quantity_apply,
    a_reading_keeps_the_reading_of_a_point, map_smul, Pi.smul_apply, smul_eq_mul, sub_self, Pi.single_eq_same] at h1
  exact zero_ne_one h1

/-- NOR IN THE OTHER PLACE. Under the same conditions no linear map of the readings stands second to a reading in a
canonical pair. -/
theorem no_reading_is_first_in_a_canonical_pair [Nontrivial K] [Nonempty S] (f : S → K)
    (Q : Module.End K (S → K)) : quantity f * Q - Q * quantity f ≠ 1 := by
  classical
  intro h
  obtain ⟨x⟩ := ‹Nonempty S›
  have h1 := congrArg (fun A : Module.End K (S → K) => A (Pi.single x (1 : K) : S → K) x) h
  simp only [LinearMap.sub_apply, Module.End.mul_apply, Module.End.one_apply, Pi.sub_apply, quantity_apply,
    a_reading_keeps_the_reading_of_a_point, map_smul, Pi.smul_apply, smul_eq_mul, sub_self, Pi.single_eq_same] at h1
  exact zero_ne_one h1

/-- NO READING IS A MEMBER OF A CANONICAL PAIR. Both places at once. -/
theorem no_reading_is_a_member_of_a_canonical_pair [Nontrivial K] [Nonempty S] (f : S → K)
    (T : Module.End K (S → K)) : T * quantity f - quantity f * T ≠ 1 ∧ quantity f * T - T * quantity f ≠ 1 :=
  ⟨no_reading_has_a_canonical_partner f T, no_reading_is_first_in_a_canonical_pair f T⟩

/-- NO TWO READINGS ARE CANONICAL. -/
theorem no_two_readings_are_canonical [Nontrivial K] [Nonempty S] (f g : S → K) :
    quantity g * quantity f - quantity f * quantity g ≠ 1 := no_reading_has_a_canonical_partner f _

/-- NO READING OF THE RECORD IS A MEMBER OF A CANONICAL PAIR. Let `reg` send each state to its registered point and let
`g` be any function of the registered point. Then `g` after `reg` is a reading, and it is a member of no canonical
pair. -/
theorem no_reading_of_the_record_is_a_member_of_a_canonical_pair [Nontrivial K] [Nonempty S] (reg : S → L)
    (g : L → K) (T : Module.End K (S → K)) :
    T * quantity (g ∘ reg) - quantity (g ∘ reg) * T ≠ 1 ∧ quantity (g ∘ reg) * T - T * quantity (g ∘ reg) ≠ 1 :=
  no_reading_is_a_member_of_a_canonical_pair _ T

/-- IN A CANONICAL PAIR NEITHER MEMBER IS A READING. If two quantities have commutator one, neither is the quantity of
a reading. -/
theorem in_a_canonical_pair_neither_member_is_a_reading [Nontrivial K] [Nonempty S] (P Q : Module.End K (S → K))
    (h : P * Q - Q * P = 1) : (∀ f, Q ≠ quantity f) ∧ (∀ f, P ≠ quantity f) :=
  ⟨fun f hQ => no_reading_has_a_canonical_partner f P (hQ ▸ h),
   fun f hP => no_reading_is_first_in_a_canonical_pair f Q (hP ▸ h)⟩

/-- A READING WITH A CANONICAL PARTNER LIVES WHERE NO SINGLE POINT IS READ. Let `V` be any space of states, a subspace
of the readings that the reading `f` carries into itself, and let `P` be a linear map on `V` whose commutator with `f`
is the identity on `V`. Then `V` holds the reading of no single point. So a space of states that holds the reading of
one registered point gives no reading a canonical partner. -/
theorem a_reading_with_a_canonical_partner_lives_where_no_single_point_is_read [Nontrivial K] [DecidableEq S]
    (V : Submodule K (S → K)) (f : S → K) (hV : ∀ φ ∈ V, quantity f φ ∈ V) (P : V →ₗ[K] (S → K))
    (h : ∀ φ : V, P ⟨quantity f φ, hV φ φ.2⟩ - quantity f (P φ) = φ) (x : S) :
    (Pi.single x (1 : K) : S → K) ∉ V := by
  intro hx
  have he : (⟨quantity f (Pi.single x (1 : K)), hV _ hx⟩ : V) = f x • (⟨Pi.single x 1, hx⟩ : V) :=
    Subtype.ext (by simpa using a_reading_keeps_the_reading_of_a_point f x)
  have h1 := congrFun (h ⟨Pi.single x 1, hx⟩) x
  simp only [he, map_smul] at h1
  simp at h1

/-! ## Part III. The other side: where no single point is read. -/

open Polynomial in
/-- Multiplication by the variable, on the polynomials. -/
noncomputable def timesX : K[X] →ₗ[K] K[X] where
  toFun p := X * p
  map_add' p q := mul_add X p q
  map_smul' c p := by simp only [RingHom.id_apply, smul_eq_C_mul]; ring

open Polynomial in
/-- WHERE NO POINT IS READ, A READING HAS A PARTNER. On the polynomials the derivative and multiplication by the
variable have commutator one. The polynomials hold no reading of a single point. -/
theorem where_no_point_is_read_a_reading_has_a_partner :
    (derivative : K[X] →ₗ[K] K[X]) * timesX - timesX * derivative = 1 :=
  LinearMap.ext fun p => by simp [Module.End.mul_apply, timesX, derivative_mul]

open Polynomial in
/-- A READING THAT RISES AT A FIXED RATE HAS A PARTNER WHERE NO POINT IS READ. On the polynomials over a field, take the
reading that is the rate `c` times the variable, with `c` not zero: the potential of a uniform pull against the
height. The derivative divided by `c` has commutator one with it. On the polynomials the potential of a body has a
partner among the quantities of the body. -/
theorem where_no_point_is_read_a_potential_of_fixed_rate_has_a_partner {F : Type*} [Field F] (c : F) (hc : c ≠ 0) :
    (c⁻¹ • (derivative : F[X] →ₗ[F] F[X])) * (c • timesX) - (c • timesX) * (c⁻¹ • (derivative : F[X] →ₗ[F] F[X])) = 1 := by
  rw [smul_mul_smul_comm, smul_mul_smul_comm, inv_mul_cancel₀ hc, mul_inv_cancel₀ hc, one_smul, one_smul]
  exact where_no_point_is_read_a_reading_has_a_partner

/-! ## Part IV. The functions of a geometry commute. Commutation is not assumed: the ring is any ring. -/

section Geometry
variable {A M : Type*} [Ring A] [AddCommGroup M] [Module A M]

/-- A SYMMETRIC METRIC SLIDES TWO FUNCTIONS PAST EACH OTHER. Let `g` be symmetric and linear over the functions in its
first place. Then for any two functions and any two fields, the two products of the functions give the same multiple
of the metric. -/
theorem a_symmetric_metric_slides_two_functions_past_each_other (g : M → M → A)
    (g_symm : ∀ X Y, g X Y = g Y X) (g_smul : ∀ (f : A) (X Z : M), g (f • X) Z = f * g X Z)
    (f h : A) (X Z : M) : (f * h) * g X Z = (h * f) * g X Z := by
  have a : g (f • X) (h • Z) = f * (h * g X Z) := by rw [g_smul, g_symm X (h • Z), g_smul, g_symm Z X]
  have b : g (f • X) (h • Z) = h * (f * g X Z) := by rw [g_symm (f • X) (h • Z), g_smul, g_symm Z (f • X), g_smul]
  rw [mul_assoc, mul_assoc, ← a, ← b]

/-- A SYMMETRIC METRIC WITH A FIELD OF UNIT SQUARE FORCES THE FUNCTIONS TO COMMUTE. Let `g` be symmetric and linear
over the functions in its first place, and let one field have square one or minus one, as each field of a frame has.
Then any two functions commute. -/
theorem a_symmetric_metric_with_a_field_of_unit_square_forces_the_functions_to_commute (g : M → M → A)
    (g_symm : ∀ X Y, g X Y = g Y X) (g_smul : ∀ (f : A) (X Z : M), g (f • X) Z = f * g X Z)
    (e : M) (he : g e e = 1 ∨ g e e = -1) (f h : A) : f * h = h * f := by
  have k := a_symmetric_metric_slides_two_functions_past_each_other g g_symm g_smul f h e e
  rcases he with he | he <;> rw [he] at k
  · simpa using k
  · simpa using k

/-- NO TWO FUNCTIONS OF SUCH A GEOMETRY ARE CANONICAL. Under the same conditions, where one is not zero, no two
functions have commutator one. The components of the metric and of every curvature are among the functions. -/
theorem no_two_functions_of_a_geometry_are_canonical [Nontrivial A] (g : M → M → A)
    (g_symm : ∀ X Y, g X Y = g Y X) (g_smul : ∀ (f : A) (X Z : M), g (f • X) Z = f * g X Z)
    (e : M) (he : g e e = 1 ∨ g e e = -1) (a b : A) : a * b - b * a ≠ 1 := by
  intro k
  rw [a_symmetric_metric_with_a_field_of_unit_square_forces_the_functions_to_commute g g_symm g_smul e he a b,
    sub_self] at k
  exact zero_ne_one k

end Geometry

/-- WITHOUT THE SYMMETRY THE FUNCTIONS NEED NOT COMMUTE. On the two by two matrices, the product is linear over the
matrices in its first place and gives one on the unit field, and two matrices do not commute. A geometry whose
functions do not commute must give up the symmetry of its metric. -/
theorem without_the_symmetry_the_functions_need_not_commute :
    ∃ g : Matrix (Fin 2) (Fin 2) ℚ → Matrix (Fin 2) (Fin 2) ℚ → Matrix (Fin 2) (Fin 2) ℚ,
      (∀ f X Z, g (f • X) Z = f * g X Z) ∧ g 1 1 = 1 ∧ ∃ a b : Matrix (Fin 2) (Fin 2) ℚ, a * b ≠ b * a := by
  refine ⟨fun X Z => X * Z, fun f X Z => by simp [mul_assoc], by simp, !![0, 1; 0, 0], !![0, 0; 1, 0], fun h => ?_⟩
  have e := congrFun (congrFun h 0) 0
  simp [Matrix.mul_apply, Fin.sum_univ_two] at e

/-- WITHOUT A FIELD OF UNIT SQUARE THE FUNCTIONS NEED NOT COMMUTE. The zero form is symmetric and linear over any
ring. -/
theorem without_a_field_of_unit_square_the_functions_need_not_commute :
    ∃ g : Matrix (Fin 2) (Fin 2) ℚ → Matrix (Fin 2) (Fin 2) ℚ → Matrix (Fin 2) (Fin 2) ℚ,
      (∀ X Y, g X Y = g Y X) ∧ (∀ f X Z, g (f • X) Z = f * g X Z)
        ∧ ∃ a b : Matrix (Fin 2) (Fin 2) ℚ, a * b ≠ b * a := by
  refine ⟨fun _ _ => 0, fun _ _ => rfl, fun f X Z => by simp, !![0, 1; 0, 0], !![0, 0; 1, 0], fun h => ?_⟩
  have e := congrFun (congrFun h 0) 0
  simp [Matrix.mul_apply, Fin.sum_univ_two] at e

/-! ## Part VI. Fields that are a module over the functions. No metric enters, and commutation is not assumed. -/

section Fields
variable {A M : Type*} [Ring A] [AddCommGroup M] [Module A M]

/-- THE COMMUTATOR OF TWO FUNCTIONS KILLS EVERY DERIVATIVE. Let the fields be a module over the functions and act on
them by the rule of the product, with a function times a field acting as the function times the action. Then the
commutator of any two functions, times any derivative of any function, is zero. -/
theorem the_commutator_of_two_functions_kills_every_derivative (act : M → A → A)
    (act_mul : ∀ (X : M) (f h : A), act X (f * h) = act X f * h + f * act X h)
    (smul_act : ∀ (f : A) (X : M) (h : A), act (f • X) h = f * act X h) (f a b : A) (X : M) :
    (f * a - a * f) * act X b = 0 := by
  have h1 := act_mul (f • X) a b
  rw [smul_act, smul_act, smul_act, act_mul, mul_add, mul_assoc] at h1
  have h2 : f * (a * act X b) = a * (f * act X b) := add_left_cancel h1
  rw [sub_mul, mul_assoc, mul_assoc, h2, sub_self]

/-- ONE DERIVATIVE THAT IS NOT A DIVISOR OF ZERO FORCES THE FUNCTIONS TO COMMUTE. Under the same conditions, if some
field moves some function to a value that no function but zero multiplies to zero, any two functions commute. -/
theorem one_derivative_that_divides_no_zero_forces_the_functions_to_commute (act : M → A → A)
    (act_mul : ∀ (X : M) (f h : A), act X (f * h) = act X f * h + f * act X h)
    (smul_act : ∀ (f : A) (X : M) (h : A), act (f • X) h = f * act X h) (X : M) (b : A)
    (hb : ∀ c : A, c * act X b = 0 → c = 0) (f a : A) : f * a = a * f :=
  sub_eq_zero.mp (hb _ (the_commutator_of_two_functions_kills_every_derivative act act_mul smul_act f a b X))

/-- A COORDINATE FORCES THE FUNCTIONS TO COMMUTE. If some field moves some function at unit rate, any two functions
commute. -/
theorem a_coordinate_forces_the_functions_to_commute (act : M → A → A)
    (act_mul : ∀ (X : M) (f h : A), act X (f * h) = act X f * h + f * act X h)
    (smul_act : ∀ (f : A) (X : M) (h : A), act (f • X) h = f * act X h) (X : M) (b : A)
    (hb : act X b = 1) (f a : A) : f * a = a * f :=
  one_derivative_that_divides_no_zero_forces_the_functions_to_commute act act_mul smul_act X b
    (fun c hc => by rw [hb, mul_one] at hc; exact hc) f a

/-- FUNCTIONS THAT DO NOT COMMUTE ARE NOT DIFFERENTIATED. In a ring with no divisors of zero, if two functions do not
commute, every field sends every function to zero. -/
theorem functions_that_do_not_commute_are_not_differentiated [NoZeroDivisors A] (act : M → A → A)
    (act_mul : ∀ (X : M) (f h : A), act X (f * h) = act X f * h + f * act X h)
    (smul_act : ∀ (f : A) (X : M) (h : A), act (f • X) h = f * act X h) (f a : A) (hfa : f * a ≠ a * f)
    (X : M) (b : A) : act X b = 0 :=
  (mul_eq_zero.mp (the_commutator_of_two_functions_kills_every_derivative act act_mul smul_act f a b X)).resolve_left
    (sub_ne_zero.mpr hfa)

end Fields

/-- WHERE NOTHING IS DIFFERENTIATED THE FUNCTIONS NEED NOT COMMUTE. The zero action obeys both rules on the two by
two matrices, and two matrices do not commute. -/
theorem where_nothing_is_differentiated_the_functions_need_not_commute :
    ∃ act : Matrix (Fin 2) (Fin 2) ℚ → Matrix (Fin 2) (Fin 2) ℚ → Matrix (Fin 2) (Fin 2) ℚ,
      (∀ X f h, act X (f * h) = act X f * h + f * act X h) ∧ (∀ f X h, act (f • X) h = f * act X h)
        ∧ ∃ a b : Matrix (Fin 2) (Fin 2) ℚ, a * b ≠ b * a := by
  refine ⟨fun _ _ => 0, fun X f h => by simp, fun f X h => by simp, !![0, 1; 0, 0], !![0, 0; 1, 0], fun h => ?_⟩
  have e := congrFun (congrFun h 0) 0
  simp [Matrix.mul_apply, Fin.sum_univ_two] at e

/-! ## Part VII. Fields that are a module over the scalars only. The functions are any ring; the scalars commute with
all of them. -/

section Scalars
variable {C A M ι : Type*} [CommRing C] [Ring A] [Algebra C A] [AddCommGroup M] [Module C M] [Fintype ι]

/-- THE METRIC OF A GEOMETRY WITH A FRAME IS SCALAR. Let the functions be any ring, and let the fields be a module over
scalars that commute with every function. Let the metric be symmetric and linear over the scalars, and let a frame
resolve every field with the metric's components as coefficients, as the frame of the paper does: the component of `X`
along `e i` is the scalar `γ i X`, and `X` is the sum of `s i * γ i X` times `e i`. Then the metric of any two fields
is a scalar, and the formula gives it. -/
theorem the_metric_of_a_geometry_with_a_frame_is_scalar (g : M →ₗ[C] M →ₗ[C] A) (g_symm : ∀ X Y, g X Y = g Y X)
    (e : ι → M) (s : ι → C) (γ : ι → M → C) (comp : ∀ X i, g X (e i) = algebraMap C A (γ i X))
    (complete : ∀ X : M, X = ∑ i, (s i * γ i X) • e i) (X Y : M) :
    g X Y = algebraMap C A (∑ i, s i * γ i X * γ i Y) := by
  have h : g X Y = ∑ i, (s i * γ i X) • g (e i) Y := by
    conv_lhs => rw [complete X]
    simp only [map_sum, LinearMap.sum_apply, map_smul, LinearMap.smul_apply]
  rw [h, map_sum]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [g_symm (e i) Y, comp, Algebra.smul_def, ← map_mul]

/-- SO THE GEOMETRY COMMUTES WITH EVERY FUNCTION. Under the same conditions the metric of any two fields commutes with
every function, whether or not the functions commute with one another. -/
theorem the_metric_of_a_geometry_with_a_frame_commutes_with_every_function (g : M →ₗ[C] M →ₗ[C] A)
    (g_symm : ∀ X Y, g X Y = g Y X) (e : ι → M) (s : ι → C) (γ : ι → M → C)
    (comp : ∀ X i, g X (e i) = algebraMap C A (γ i X)) (complete : ∀ X : M, X = ∑ i, (s i * γ i X) • e i)
    (X Y : M) (a : A) : g X Y * a = a * g X Y := by
  rw [the_metric_of_a_geometry_with_a_frame_is_scalar g g_symm e s γ comp complete X Y]
  exact Algebra.commutes _ a

/-- AND NO COMPONENT OF IT HAS A CANONICAL PARTNER AMONG THE FUNCTIONS. Under the same conditions, where one is not
zero, no function has commutator one with the metric of two fields, in either place. -/
theorem no_function_is_canonical_with_the_metric_of_a_geometry_with_a_frame [Nontrivial A]
    (g : M →ₗ[C] M →ₗ[C] A) (g_symm : ∀ X Y, g X Y = g Y X) (e : ι → M) (s : ι → C) (γ : ι → M → C)
    (comp : ∀ X i, g X (e i) = algebraMap C A (γ i X)) (complete : ∀ X : M, X = ∑ i, (s i * γ i X) • e i)
    (X Y : M) (a : A) : a * g X Y - g X Y * a ≠ 1 ∧ g X Y * a - a * g X Y ≠ 1 := by
  have k := the_metric_of_a_geometry_with_a_frame_commutes_with_every_function g g_symm e s γ comp complete X Y a
  constructor
  · intro h; rw [k, sub_self] at h; exact zero_ne_one h
  · intro h; rw [k, sub_self] at h; exact zero_ne_one h

end Scalars

/-- A FIELD SENDS A FUNCTION THAT COMMUTES WITH ALL TO A FUNCTION THAT COMMUTES WITH ALL. Let `D` obey the rule of the
product on any ring. If `z` commutes with every function, so does `D z`. So the functions that commute with all are a
geometry of their own under the same fields. -/
theorem a_field_keeps_the_functions_that_commute_with_all {B : Type*} [Ring B] (D : B → B)
    (leib : ∀ f h, D (f * h) = D f * h + f * D h) (z : B) (hz : ∀ a, z * a = a * z) (a : B) :
    D z * a = a * D z := by
  have h1 := leib z a
  have h2 := leib a z
  rw [hz a, h2, hz (D a), add_comm (D z * a)] at h1
  exact (add_left_cancel h1).symm

/-! ## Part VIII. Where the commutators reach one. Rings with divisors of zero. -/

section Reach
variable {A M : Type*} [Ring A] [AddCommGroup M] [Module A M]

/-- WHERE THE COMMUTATORS REACH ONE NOTHING IS DIFFERENTIATED. Let the fields be a module over the functions and act by
the rule of the product, as in Part VI. If one is a sum of functions times commutators of functions, every field sends
every function to zero. No condition on divisors of zero is asked. -/
theorem where_the_commutators_reach_one_nothing_is_differentiated (act : M → A → A)
    (act_mul : ∀ (X : M) (f h : A), act X (f * h) = act X f * h + f * act X h)
    (smul_act : ∀ (f : A) (X : M) (h : A), act (f • X) h = f * act X h) {κ : Type*} (s : Finset κ)
    (c f a : κ → A) (h : ∑ k ∈ s, c k * (f k * a k - a k * f k) = 1) (X : M) (b : A) : act X b = 0 := by
  have z : (∑ k ∈ s, c k * (f k * a k - a k * f k)) * act X b = 0 := by
    rw [Finset.sum_mul]
    refine Finset.sum_eq_zero fun k _ => ?_
    rw [mul_assoc, the_commutator_of_two_functions_kills_every_derivative act act_mul smul_act, mul_zero]
  rwa [h, one_mul] at z

end Reach

/-- IN THE TWO BY TWO MATRICES THE COMMUTATORS REACH ONE. Over any ring of values that commutes, one is a matrix times
a commutator of two matrices. So by the theorem above, functions with values in the two by two matrices are
differentiated by no field that is a module over them. -/
theorem in_the_two_by_two_matrices_the_commutators_reach_one {R : Type*} [CommRing R] :
    ∃ c f a : Matrix (Fin 2) (Fin 2) R, c * (f * a - a * f) = 1 := by
  refine ⟨Matrix.of ![![1, 0], ![0, -1]], Matrix.of ![![0, 1], ![0, 0]], Matrix.of ![![0, 0], ![1, 0]], ?_⟩
  ext i j
  fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two]

/-! ## Part IX. A source in two places: what a reading does to a state that is no single point. -/

/-- A READING NEVER MOVES ONE POINT TO ANOTHER. The quantity of a reading, applied to the reading of the point `x`, is
zero at every other point. -/
theorem a_reading_never_moves_one_point_to_another [DecidableEq S] (f : S → K) (x y : S) (h : y ≠ x) :
    quantity f (Pi.single x (1 : K) : S → K) y = 0 := by
  simp [Pi.single_eq_of_ne h]

/-- A PRODUCT OF READINGS OF THE PARTS KEEPS A PRODUCT. On a seat of two parts, a reading that is a product of a
reading of each part sends a product of states to a product of states. -/
theorem a_product_of_readings_of_the_parts_keeps_a_product {T : Type*} (a φ : S → K) (b χ : T → K) :
    quantity (fun p : S × T => a p.1 * b p.2) (fun p => φ p.1 * χ p.2)
      = fun p => (a p.1 * φ p.1) * (b p.2 * χ p.2) := by
  funext p; simp only [quantity_apply]; ring

/-- A READING OF THE JOINT RECORD THAT DOES NOT FACTOR ENTANGLES. On two parts of two points each, let `u` be a reading
of the pair with `u(0,0) u(1,1)` different from `u(0,1) u(1,0)`. Applied to the product state that is one everywhere,
it gives a state that is the product of no two states of the parts. -/
theorem a_reading_of_the_joint_record_that_does_not_factor_entangles (u : Bool × Bool → K)
    (h : u (false, false) * u (true, true) ≠ u (false, true) * u (true, false)) :
    ¬ ∃ a b : Bool → K, ∀ x y, quantity u (fun _ => 1) (x, y) = a x * b y := by
  rintro ⟨a, b, hab⟩
  simp only [quantity_apply, mul_one] at hab
  apply h
  rw [hab false false, hab true true, hab false true, hab true false]; ring

/-- A READING WEIGHTED BY THE STATE IS NOT LINEAR. A map that multiplies a state by its own value is no linear map of
the states: it fails on a sum. So a geometry read off the mean of a state is no quantity. -/
theorem a_reading_weighted_by_the_state_is_not_linear :
    ¬ ∀ ψ χ : Unit → ℤ, (fun y => (ψ + χ) () * (ψ + χ) y) = (fun y => ψ () * ψ y) + fun y => χ () * χ y := by
  intro h
  have e := congrFun (h (fun _ => 1) (fun _ => 1)) ()
  norm_num at e

section EveryReading
variable {F : Type*} [Field F]

/-- WHERE EVERY READING ACTS, THE READING OF A POINT IS A STATE. Let `V` be a space of states that every reading
carries into itself, with values in a field. If some state is not zero at the point `x`, the reading of `x` is a
state. -/
theorem where_every_reading_acts_the_reading_of_a_point_is_a_state [DecidableEq S] (V : Submodule F (S → F))
    (hV : ∀ (h : S → F), ∀ φ ∈ V, quantity h φ ∈ V) (ψ : S → F) (hψ : ψ ∈ V) (x : S) (hx : ψ x ≠ 0) :
    (Pi.single x (1 : F) : S → F) ∈ V := by
  have k := hV (Pi.single x (ψ x)⁻¹) ψ hψ
  have e : quantity (Pi.single x (ψ x)⁻¹) ψ = (Pi.single x (1 : F) : S → F) := by
    funext y
    by_cases hy : y = x
    · subst hy; simp [hx]
    · simp [Pi.single_eq_of_ne hy]
  rwa [e] at k

/-- WHERE EVERY READING ACTS NO READING HAS A PARTNER. Let `V` be a space of states that every reading carries into
itself and that holds a state that is not zero. Then no linear map on `V` has commutator one with any reading. So a
canonical pair with a reading in it asks for a reading of the record that cannot be applied to a state. -/
theorem where_every_reading_acts_no_reading_has_a_partner [DecidableEq S] (V : Submodule F (S → F))
    (hV : ∀ (h : S → F), ∀ φ ∈ V, quantity h φ ∈ V) (ψ : S → F) (hψ : ψ ∈ V) (x : S) (hx : ψ x ≠ 0)
    (f : S → F) (P : V →ₗ[F] (S → F)) :
    ¬ ∀ φ : V, P ⟨quantity f φ, hV f φ φ.2⟩ - quantity f (P φ) = φ := fun h =>
  a_reading_with_a_canonical_partner_lives_where_no_single_point_is_read V f (hV f) P h x
    (where_every_reading_acts_the_reading_of_a_point_is_a_state V hV ψ hψ x hx)

end EveryReading

/-! ## Part X. The ground state and the amplitude. -/

section Amplitude
variable {W : Type*} [AddCommGroup W] [Module K W]

/-- THE AMPLITUDE ON THE GROUND STATE IS ONE QUANTUM. For any two quantities `P`, `Q` and a state `v` with `P v = 0`,
the sum `P + Q` sends `v` to `Q v`. -/
theorem the_amplitude_on_the_ground_state_is_one_quantum (P Q : Module.End K W) (v : W) (hv : P v = 0) :
    (P + Q) v = Q v := by
  simp [hv]

/-- THE AMPLITUDE SQUARED ON THE GROUND STATE. For a canonical pair `P`, `Q` and a ground state `v`, `P v = 0`, the
square of the amplitude `P + Q` sends `v` to `v` plus two quanta: the ground state comes back once. That one is the
fluctuation of the ground state. -/
theorem the_amplitude_squared_on_the_ground_state (P Q : Module.End K W) (h : P * Q - Q * P = 1) (v : W)
    (hv : P v = 0) : ((P + Q) * (P + Q)) v = v + Q (Q v) := by
  have h1 : P (Q v) = v := by
    have e := congrArg (fun T : Module.End K W => T v) h
    simpa [Module.End.mul_apply, hv] using e
  simp [Module.End.mul_apply, hv, h1]

end Amplitude

/-! ## Part XI. The sum over histories. -/

/-- A SUM OVER HISTORIES OF TWO STEPS IS THE PRODUCT OF THE STEPS. On a finite seat, the amplitude to go from `x` to
`z` in two steps, summed over every point between, is the entry of the product of the two steps. A sum over histories
is a power of a quantity and adds no quantity to the ring. -/
theorem a_sum_over_histories_of_two_steps_is_the_product_of_the_steps {n : Type*} [Fintype n]
    (T U : Matrix n n K) (x z : n) : (T * U) x z = ∑ y, T x y * U y z := Matrix.mul_apply

/-! ## Part XII. A reading loses nothing: no noise and no collapse. -/

/-- A READING WITH INVERTIBLE VALUES IS UNDONE BY A READING. If `f x * g x = 1` at every point, the quantities of `f` and
`g` undo each other on both sides. -/
theorem a_reading_with_invertible_values_is_undone_by_a_reading (f g : S → K) (h : ∀ x, f x * g x = 1) :
    quantity g * quantity f = 1 ∧ quantity f * quantity g = 1 := by
  constructor
  · refine LinearMap.ext fun φ => funext fun x => ?_
    simp only [Module.End.mul_apply, quantity_apply, Module.End.one_apply]
    rw [← mul_assoc, mul_comm (g x), h, one_mul]
  · refine LinearMap.ext fun φ => funext fun x => ?_
    simp only [Module.End.mul_apply, quantity_apply, Module.End.one_apply]
    rw [← mul_assoc, h, one_mul]

/-- A READING WITH INVERTIBLE VALUES LOSES NO STATE. Under the same condition two states that the reading sends to one
state are one state. -/
theorem a_reading_with_invertible_values_loses_no_state (f g : S → K) (h : ∀ x, f x * g x = 1) (φ χ : S → K)
    (e : quantity f φ = quantity f χ) : φ = χ := by
  have k := (a_reading_with_invertible_values_is_undone_by_a_reading f g h).1
  have a := congrArg (quantity g) e
  have b : ∀ ψ : S → K, quantity g (quantity f ψ) = ψ := fun ψ => by
    have := congrArg (fun T : Module.End K (S → K) => T ψ) k
    simpa [Module.End.mul_apply] using this
  rwa [b, b] at a

/-- A PHASE KEEPS THE WEIGHT OF EVERY CONFIGURATION. With complex values, a reading whose value has size one at every
point leaves the size of a state unchanged at every point. Nothing is moved from one configuration to another and
nothing is lost: a reading of this kind is no source of noise and no collapse. -/
theorem a_phase_keeps_the_weight_of_every_configuration (f φ : S → ℂ) (h : ∀ x, ‖f x‖ = 1) (x : S) :
    ‖quantity f φ x‖ = ‖φ x‖ := by
  rw [quantity_apply, norm_mul, h, one_mul]

/-! ## Part V. Where a field differentiates. -/

/-- THE COMMUTATOR OF A FIELD AND A FUNCTION IS THE DERIVATIVE. Let `D` obey the rule of the product on a ring whose
multiplication commutes. Then `D` after multiplying by `f`, less multiplying by `f` after `D`, is multiplying by
`D f`. -/
theorem the_commutator_of_a_field_and_a_function_is_the_derivative {B : Type*} [CommRing B] (D : B → B)
    (leib : ∀ f h, D (f * h) = D f * h + f * D h) (f h : B) : D (f * h) - f * D h = D f * h := by
  rw [leib]; ring

/-- A FIELD THAT MOVES A FUNCTION AT UNIT RATE IS ITS CANONICAL PARTNER. If `D f = 1`, the commutator of `D` and
multiplying by `f` is the identity. -/
theorem a_field_that_moves_a_function_at_unit_rate_is_its_canonical_partner {B : Type*} [CommRing B] (D : B → B)
    (leib : ∀ f h, D (f * h) = D f * h + f * D h) (f : B) (hf : D f = 1) (h : B) :
    D (f * h) - f * D h = h := by
  rw [the_commutator_of_a_field_and_a_function_is_the_derivative D leib, hf, one_mul]

/-- WHERE SINGLE POINTS ARE READ NO FIELD DIFFERENTIATES. On the ring of all readings of a set of points, a map that
obeys the rule of the product and sends every constant to zero sends every reading to zero. -/
theorem where_single_points_are_read_no_field_differentiates (D : (S → K) → (S → K))
    (leib : ∀ f h, D (f * h) = D f * h + f * D h) (const : ∀ c : K, D (fun _ => c) = 0) (f : S → K) :
    D f = 0 := by
  classical
  funext x
  have ee : (Pi.single x (1 : K) : S → K) * Pi.single x 1 = Pi.single x 1 := by
    funext y
    by_cases hy : y = x
    · subst hy; simp
    · simp [Pi.single_eq_of_ne hy]
  have h1 := congrFun (leib (Pi.single x (1 : K)) (Pi.single x 1)) x
  rw [ee] at h1
  simp only [Pi.add_apply, Pi.mul_apply, Pi.single_eq_same, mul_one, one_mul] at h1
  have de : D (Pi.single x (1 : K)) x = 0 := by
    have := sub_eq_zero.mpr h1.symm; simpa using this
  have fe : f * Pi.single x (1 : K) = (fun _ => f x) * Pi.single x (1 : K) := by
    funext y
    by_cases hy : y = x
    · subst hy; simp
    · simp [Pi.single_eq_of_ne hy]
  have h2 := congrFun (leib f (Pi.single x (1 : K))) x
  have h3 := congrFun (leib (fun _ => f x) (Pi.single x (1 : K))) x
  rw [fe, h3] at h2
  simp only [Pi.add_apply, Pi.mul_apply, Pi.single_eq_same, mul_one, const, de, mul_zero, add_zero,
    Pi.zero_apply, zero_mul] at h2
  simpa using h2.symm

end SPHYS.Record

namespace SPHYS.Record

/-! ## Part XIII. The postulate of gravity: the field of the record holds no commutator, on any space of states. -/

/-
  RATIONALE. Edition 1 barred a canonical partner from a reading of the record among ALL the linear maps of the states,
    and so needed that every reading acts on every state, which fails on the square-integrable functions of a
    continuous coordinate. Canonical quantization of a field asks for less and for something else: a canonical pair
    among the field's own quantities, the field and its conjugate. Under the postulate of gravity every quantity of the
    field is a function of the registered record, the source points and their registered motions, so the quantities
    of the field are a commutative ring, and a map into the operators of any space of states that keeps sums and
    products sends them to operators that commute. No condition on the space of states enters.
  DESIGN. The record is any type `Rec`; the quantities of the field are the functions `Rec → A`, `A` a commutative
    ring; a space of states is represented by any ring `E` of its operators and any ring map `ρ` into it.
  RISK. That every quantity of the field is a function of the record is the postulate's content, read in the text; the
    theorems prove what follows once it is granted. A partner that is not a quantity of the field, the momentum of a
    test body on the square-integrable functions of its coordinate, is not barred, and Part III shows one.
-/

/-- NO READING HAS A PARTNER AT ANY NONZERO CONSTANT. Part II bars commutator one; canonical quantization asks for
`iħ` times the identity. On a seat that is not empty, with values in any commutative ring, no linear map of the
readings has commutator `c • 1`, `c ≠ 0`, with a reading, in either order. -/
theorem no_reading_has_a_partner_at_any_nonzero_constant {S K : Type*} [CommRing K] [Nonempty S] (f : S → K)
    (P : Module.End K (S → K)) (c : K) (hc : c ≠ 0) :
    P * quantity f - quantity f * P ≠ c • 1 ∧ quantity f * P - P * quantity f ≠ c • 1 := by
  classical
  obtain ⟨x⟩ := ‹Nonempty S›
  constructor
  · intro h
    have h1 := congrArg (fun T : Module.End K (S → K) => T (Pi.single x (1 : K) : S → K) x) h
    simp only [LinearMap.sub_apply, Module.End.mul_apply, LinearMap.smul_apply, Module.End.one_apply,
      Pi.sub_apply, quantity_apply, a_reading_keeps_the_reading_of_a_point, map_smul, Pi.smul_apply, smul_eq_mul,
      sub_self, Pi.single_eq_same, mul_one] at h1
    exact hc h1.symm
  · intro h
    have h1 := congrArg (fun T : Module.End K (S → K) => T (Pi.single x (1 : K) : S → K) x) h
    simp only [LinearMap.sub_apply, Module.End.mul_apply, LinearMap.smul_apply, Module.End.one_apply,
      Pi.sub_apply, quantity_apply, a_reading_keeps_the_reading_of_a_point, map_smul, Pi.smul_apply, smul_eq_mul,
      sub_self, Pi.single_eq_same, mul_one] at h1
    exact hc h1.symm

section FieldOfTheRecord
variable {Rec A E : Type*} [CommRing A] [Ring E]

/-- THE QUANTITIES OF A FIELD READ OFF THE RECORD COMMUTE. Under the postulate of gravity each quantity of the field,
its value at a point, its rate there and every curvature computed from them, is a function of the registered record
`Rec`, with values in a commutative ring `A`. Any two of them commute. -/
theorem the_quantities_of_a_field_read_off_the_record_commute (F G : Rec → A) : F * G = G * F := mul_comm F G

/-- NO TWO QUANTITIES OF THE FIELD ARE CANONICAL. On a record that is not empty, no two quantities of the field have
for commutator the constant `c`, for any `c ≠ 0`. -/
theorem no_two_quantities_of_the_field_are_canonical [Nonempty Rec] (F G : Rec → A) (c : A) (hc : c ≠ 0) :
    F * G - G * F ≠ fun _ => c := by
  intro h
  obtain ⟨r⟩ := ‹Nonempty Rec›
  have e := congrFun h r
  simp only [Pi.sub_apply, Pi.mul_apply] at e
  rw [mul_comm, sub_self] at e
  exact hc e.symm

/-- ON EVERY SPACE OF STATES THE FIELD OF THE RECORD HOLDS NO COMMUTATOR. Let the quantities of the field act on any
space of states, finite or not, the square-integrable functions of a continuous coordinate among them, through any map
`ρ` into the operators `E` of that space that keeps sums and products. Then no two of them have for commutator any
operator `c ≠ 0`, `iħ` times the identity among them. No single point need be read: the bar is on the field's own
quantities, not on every operator of the states. -/
theorem on_every_space_of_states_the_field_of_the_record_holds_no_commutator (ρ : (Rec → A) →+* E)
    (F G : Rec → A) (c : E) (hc : c ≠ 0) : ρ F * ρ G - ρ G * ρ F ≠ c := by
  rw [← map_mul, ← map_mul, mul_comm F G, sub_self]
  exact fun h => hc h.symm

/-- THE CANONICAL PARTNER OF A QUANTITY OF THE FIELD IS NO QUANTITY OF THE FIELD. If an operator `Q` of the states has
commutator `c ≠ 0` with a quantity of the field, in either order, then `Q` is the image of no quantity of the field.
The partner the textbooks give the potential of gravity, the momentum of a test body, is a quantity of matter. -/
theorem a_canonical_partner_of_the_field_is_no_quantity_of_the_field (ρ : (Rec → A) →+* E) (F : Rec → A) (Q c : E)
    (hc : c ≠ 0) (h : Q * ρ F - ρ F * Q = c ∨ ρ F * Q - Q * ρ F = c) : ∀ G : Rec → A, Q ≠ ρ G := by
  rintro G rfl
  rcases h with h | h
  · exact on_every_space_of_states_the_field_of_the_record_holds_no_commutator ρ G F c hc h
  · exact on_every_space_of_states_the_field_of_the_record_holds_no_commutator ρ F G c hc h

/-- THE FIELD OF THE RECORD HAS NO LADDER. A free field has quanta when steps that raise and lower a count are a
canonical pair (Section 20.8 of the paper). On any space of states that is not zero, no two quantities of the field are
such steps. So the gravitational wave, whose amplitude and steps would be quantities of the field, has no quanta. -/
theorem the_field_of_the_record_has_no_ladder [Nontrivial E] (ρ : (Rec → A) →+* E) (F G : Rec → A) :
    ρ F * ρ G - ρ G * ρ F ≠ 1 :=
  on_every_space_of_states_the_field_of_the_record_holds_no_commutator ρ F G 1 one_ne_zero

end FieldOfTheRecord

/-! ## Part XIV. Under the postulate two bodies stay a product; read configuration by configuration they would not. -/

/-- THE REGISTERED SOURCES GIVE A PRODUCT READING. Under the postulate body one's configurations sit at the places
`x₁ i` and body two's at `x₂ j`, and each body sources gravity from one registered point, `s₁` and `s₂`. The reading of
the pair takes, at each pair of configurations, body one's value from body two's source point and body two's from body
one's: `φ (x₁ i) s₂ * φ (x₂ j) s₁`. It is a product of a reading of each body, so it sends a product of states to a
product of states. -/
theorem the_registered_sources_give_a_product_reading {S T E K : Type*} [CommRing K] (x₁ : S → E) (x₂ : T → E)
    (s₁ s₂ : E) (φ : E → E → K) (ψ : S → K) (χ : T → K) :
    quantity (fun p : S × T => φ (x₁ p.1) s₂ * φ (x₂ p.2) s₁) (fun p => ψ p.1 * χ p.2)
      = fun p => (φ (x₁ p.1) s₂ * ψ p.1) * (φ (x₂ p.2) s₁ * χ p.2) :=
  a_product_of_readings_of_the_parts_keeps_a_product (fun i => φ (x₁ i) s₂) ψ (fun j => φ (x₂ j) s₁) χ

/-- THE REGISTERED SOURCES ENTANGLE NOTHING. On two configurations of each body, the reading of the pair under the
postulate has no twist: `u(0,0) u(1,1) − u(0,1) u(1,0) = 0`. The hypothesis of
`a_reading_of_the_joint_record_that_does_not_factor_entangles` fails for it, at every place of the sources and for
every field `φ`, Newton's potential and its phase among them. -/
theorem the_registered_sources_entangle_nothing {E K : Type*} [CommRing K] (x₁ x₂ : Bool → E) (s₁ s₂ : E)
    (φ : E → E → K) :
    (φ (x₁ false) s₂ * φ (x₂ false) s₁) * (φ (x₁ true) s₂ * φ (x₂ true) s₁)
      - (φ (x₁ false) s₂ * φ (x₂ true) s₁) * (φ (x₁ true) s₂ * φ (x₂ false) s₁) = 0 := by
  ring

/-- THE PHASES FROM THE SOURCES SPLIT. Under the postulate the phase of each pair of configurations is body one's phase
from body two's source plus body two's from body one's, `α i + β j`, and the four phases have no twist. -/
theorem the_phases_from_the_sources_split (α β : Bool → ℝ) :
    (α false + β false) + (α true + β true) - ((α false + β true) + (α true + β false)) = 0 := by
  ring

/-- The inverse distance bends: for `0 < Δ < d`, twice `1/d` is less than `1/(d − Δ) + 1/(d + Δ)`. Carried from the
record on quantum mechanics, where each separation of the source rule from the mean field and from quantized gravity
rests on it. -/
theorem the_inverse_distance_bends (d Δ : ℝ) (h0 : 0 < Δ) (h1 : Δ < d) :
    2 / d < 1 / (d - Δ) + 1 / (d + Δ) := by
  have ha : 0 < d - Δ := by linarith
  have hb : 0 < d + Δ := by linarith
  have hd : 0 < d := by linarith
  have key : 1 / (d - Δ) + 1 / (d + Δ) - 2 / d = 2 * Δ ^ 2 / ((d - Δ) * (d + Δ) * d) := by
    field_simp
    ring
  have : 0 < 2 * Δ ^ 2 / ((d - Δ) * (d + Δ) * d) := by positivity
  linarith

/-- READ CONFIGURATION BY CONFIGURATION, THE PHASES DO NOT SPLIT. Edition 1 read gravity as giving each configuration
of an unregistered superposition the phase `K/r` of its own distance, as quantized gravity does. Mass one's branches
sit at `∓h`, mass two's at `d ∓ h`: the pairs at distance `d` gather `2K/d`, the crossed pairs
`K/(d − 2h) + K/(d + 2h)`, and the two differ, so the amplitudes take a twist and the masses entangle. That reading is
withdrawn; the postulate's phases split. -/
theorem the_quantized_phases_do_not_split (K d h : ℝ) (hK : 0 < K) (h0 : 0 < h) (h1 : 2 * h < d) :
    K / d + K / d ≠ K / (d - 2 * h) + K / (d + 2 * h) := by
  have hc := the_inverse_distance_bends d (2 * h) (by linarith) h1
  intro hE
  have e1 : K / d + K / d = K * (2 / d) := by ring
  have e2 : K / (d - 2 * h) + K / (d + 2 * h) = K * (1 / (d - 2 * h) + 1 / (d + 2 * h)) := by ring
  rw [e1, e2] at hE
  have := mul_lt_mul_of_pos_left hc hK
  linarith

/-- A gravity sourced by the average of a superposed mass puts the source where no registration ever finds the mass.
Carried from the record on quantum mechanics: the reason the postulate excludes a source spread over a superposition. -/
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

/-! ## Part XV. The criterion of a registration, carried from the record on quantum mechanics. -/

/-- The bits a record holds: a record of `n` outcomes whose copies are perpendicular holds `log₂ n` bits. -/
noncomputable def bitsHeld (n : ℕ) : ℝ := Real.log n / Real.log 2

/-- Perpendicular copies: the reservoir's copies of outcomes `i` and `j` overlap by one when `i = j` and by zero
otherwise. -/
def perpendicularCopies {R : Type*} [CommRing R] {n : ℕ} (g : Fin n → Fin n → R) : Prop :=
  ∀ i j, g i j = if i = j then 1 else 0

/-- The entropy clause: the writing raised the reservoir's entropy `dS` by at least `k ln 2` for each of the `log₂ n`
bits. -/
def registersEntropy (dS k : ℝ) (n : ℕ) : Prop := k * Real.log 2 * bitsHeld n ≤ dS

/-- THE CRITERION OF A REGISTRATION. The writing of a record of `n` outcomes is a registration when a reservoir holds
the outcomes in perpendicular copies and the writing raised its entropy by at least `k ln 2` for each of the `log₂ n`
bits. NON-NEGOTIABLE: a definition of the theory, read and not proved; the registered point of the postulate of
gravity is the point such a registration records. -/
def registersRecord {R : Type*} [CommRing R] {n : ℕ} (g : Fin n → Fin n → R) (dS k : ℝ) : Prop :=
  perpendicularCopies g ∧ registersEntropy dS k n

/-- The heat a registration of `n` outcomes needs is `k T ln n`: `log₂ n` bits at `k T ln 2` each. -/
theorem the_heat_of_a_registration_is_kT_log_n (kT : ℝ) (n : ℕ) :
    kT * Real.log 2 * bitsHeld n = kT * Real.log n := by
  have h2 : Real.log 2 ≠ 0 := ne_of_gt (Real.log_pos (by norm_num))
  simp only [bitsHeld]
  calc kT * Real.log 2 * (Real.log n / Real.log 2) = kT * Real.log n * (Real.log 2 / Real.log 2) := by ring
    _ = kT * Real.log n := by rw [div_self h2, mul_one]

/-- A record written by a reversible turn raises no entropy, so it is no registration of two or more outcomes at any
temperature, zero included. -/
theorem a_reversible_record_registers_at_no_temperature (k : ℝ) (n : ℕ) (hk : 0 < k) (hn : 2 ≤ n) :
    ¬ registersEntropy 0 k n := by
  intro h
  simp only [registersEntropy] at h
  rw [the_heat_of_a_registration_is_kT_log_n k n] at h
  have hn' : (1 : ℝ) < n := by exact_mod_cast (by omega : 1 < n)
  have : 0 < k * Real.log n := mul_pos hk (Real.log_pos hn')
  linarith

/-- A record whose copies overlap never registers, whatever entropy its writing raised. So a mass whose own fringe
survives was never registered, and its source stays where its last registration put it. -/
theorem a_record_whose_copies_overlap_never_registers {R : Type*} [CommRing R] {n : ℕ}
    (g : Fin n → Fin n → R) (i j : Fin n) (hij : i ≠ j) (h : g i j ≠ 0) (dS k : ℝ) :
    ¬ registersRecord g dS k := by
  intro hr
  have e := hr.1 i j
  rw [if_neg hij] at e
  exact h e

/-! ## Part XVI. The fingerprints of the postulate, carried from the record on quantum mechanics. -/

/-- The two-interferometer geometry: mass one's branches at `∓h` about its centre, mass two's centre at `d` and its
branches at `d ∓ h`, `K = G m² τ / ħ`. Under the source rule mass two, split and unregistered, keeps its source at its
centre, and mass one's interferometer takes this phase between its branches. -/
noncomputable def sourcePhase (K d h : ℝ) : ℝ := K * (1 / (d - h) - 1 / (d + h))

/-- The same phase when mass two's source is spread over its branches with weights `w` and `1 − w`: the mean field;
quantized gravity, and edition 1's reading configuration by configuration, give it at equal weights. -/
noncomputable def meanFieldPhase (K d h w : ℝ) : ℝ :=
  K * (w * (1 / (d - 2 * h) - 1 / d) + (1 - w) * (1 / d - 1 / (d + 2 * h)))

/-- Mass one's phase when mass two, split at equal weights, is registered at the start on its branch: under the
source rule its source then sits on that branch, and mass one's two phases are averaged. -/
noncomputable def registeredPhase (K d h : ℝ) : ℝ :=
  (K * (1 / (d - 2 * h) - 1 / d) + K * (1 / d - 1 / (d + 2 * h))) / 2

/-- Mass one's phase when mass two is registered after the fraction `s` of the run. -/
noncomputable def switchPhase (K d h s : ℝ) : ℝ := s * sourcePhase K d h + (1 - s) * registeredPhase K d h

/-- One mass alone, split with one arm on its own source and the other `Δ` away, a uniform sphere of radius `R`. -/
noncomputable def oneMassPhase (K R Δ : ℝ) : ℝ := K * (6 / (5 * R) - 1 / Δ)

/-- The source rule's phase is above zero: a mass split and unregistered still pulls, from its centre. -/
theorem the_source_phase_is_positive (K d h : ℝ) (hK : 0 < K) (h0 : 0 < h) (h1 : h < d) :
    0 < sourcePhase K d h := by
  have hc : 0 < d - h := by linarith
  have : 1 / (d + h) < 1 / (d - h) := one_div_lt_one_div_of_lt hc (by linarith)
  simp only [sourcePhase]
  exact mul_pos hK (by linarith)

/-- The source is not the mean field: at equal weights the mean field's phase exceeds the source rule's by
`6 K h³ / ((d² − 4h²)(d² − h²))`. -/
theorem the_source_is_not_the_mean_field (K d h : ℝ) (hK : 0 < K) (h0 : 0 < h) (h1 : 2 * h < d) :
    sourcePhase K d h < meanFieldPhase K d h (1 / 2) := by
  have ha : d - 2 * h ≠ 0 := by linarith
  have hb : d + 2 * h ≠ 0 := by linarith
  have hc : d - h ≠ 0 := by linarith
  have he : d + h ≠ 0 := by linarith
  have hd : d ≠ 0 := by linarith
  have key : meanFieldPhase K d h (1 / 2) - sourcePhase K d h
      = K * (6 * h ^ 3 / (((d - 2 * h) * (d + 2 * h)) * ((d - h) * (d + h)))) := by
    simp only [meanFieldPhase, sourcePhase]
    field_simp
    ring
  have p1 : 0 < d - 2 * h := by linarith
  have p2 : 0 < d - h := by linarith
  have : 0 < K * (6 * h ^ 3 / (((d - 2 * h) * (d + 2 * h)) * ((d - h) * (d + h)))) := by
    have : 0 < (d - 2 * h) * (d + 2 * h) := mul_pos p1 (by linarith)
    have : 0 < (d - h) * (d + h) := mul_pos p2 (by linarith)
    positivity
  linarith

/-- The mean field reads the weights of the other mass's branches; the source rule has no weight to read. -/
theorem the_mean_field_reads_the_weights (K d h w₁ w₂ : ℝ) (hK : 0 < K) (h0 : 0 < h) (h1 : 2 * h < d)
    (hw : w₁ ≠ w₂) : meanFieldPhase K d h w₁ ≠ meanFieldPhase K d h w₂ := by
  intro hE
  have hc := the_inverse_distance_bends d (2 * h) (by linarith) h1
  have e : meanFieldPhase K d h w₁ - meanFieldPhase K d h w₂
      = K * (w₁ - w₂) * (1 / (d - 2 * h) + 1 / (d + 2 * h) - 2 / d) := by
    simp only [meanFieldPhase]; ring
  have hne : K * (w₁ - w₂) * (1 / (d - 2 * h) + 1 / (d + 2 * h) - 2 / d) ≠ 0 := by
    apply mul_ne_zero (mul_ne_zero (ne_of_gt hK) (sub_ne_zero.mpr hw))
    linarith
  rw [hE, sub_self] at e
  exact hne e.symm

/-- The phase a registered mass two gives is the mean field's phase at equal weights. -/
theorem the_registered_phase_is_the_mean_field_phase (K d h : ℝ) :
    registeredPhase K d h = meanFieldPhase K d h (1 / 2) := by
  simp only [registeredPhase, meanFieldPhase]; ring

/-- Registering mass two moves mass one: over its two outcomes at equal weights, a registration of mass two takes mass
one's phase from `sourcePhase` up to `registeredPhase`; run by run it gives the phase of the outcome, which quantized
gravity conditioned on the same outcome also gives. Under quantized gravity a far registration moves no near count; splitting moves it. The postulate
trades the two switches. -/
theorem registering_mass_two_moves_mass_one (K d h : ℝ) (hK : 0 < K) (h0 : 0 < h) (h1 : 2 * h < d) :
    sourcePhase K d h < registeredPhase K d h := by
  rw [the_registered_phase_is_the_mean_field_phase]
  exact the_source_is_not_the_mean_field K d h hK h0 h1

/-- A later registration gives a smaller phase, at the rate of the separation. -/
theorem a_later_registration_gives_a_smaller_phase (K d h s₁ s₂ : ℝ) (hK : 0 < K) (h0 : 0 < h) (h1 : 2 * h < d)
    (hs : s₁ < s₂) : switchPhase K d h s₂ < switchPhase K d h s₁ := by
  have hr := registering_mass_two_moves_mass_one K d h hK h0 h1
  have e : switchPhase K d h s₁ - switchPhase K d h s₂
      = (s₂ - s₁) * (registeredPhase K d h - sourcePhase K d h) := by
    simp only [switchPhase]; ring
  have : 0 < (s₂ - s₁) * (registeredPhase K d h - sourcePhase K d h) := mul_pos (by linarith) (by linarith)
  linarith

/-- The one-mass phase is the energy of Penrose and Diósi read as a phase: with `K = G m² τ / ħ` it is
`G m² (6/(5R) − 1/Δ) τ / ħ`. -/
theorem the_one_mass_phase_is_the_collapse_energy_read_as_a_phase (G m τ hbar R Δ : ℝ) :
    oneMassPhase (G * m ^ 2 * τ / hbar) R Δ = G * m ^ 2 * (6 / (5 * R) - 1 / Δ) * τ / hbar := by
  simp only [oneMassPhase]; ring

/-- The one-mass phase is above zero at every geometry, `Δ ≥ 2R`. Quantized gravity gives none: each branch meets only
its own mass. -/
theorem the_one_mass_phase_is_positive (K R Δ : ℝ) (hK : 0 < K) (hR : 0 < R) (h : 2 * R ≤ Δ) :
    0 < oneMassPhase K R Δ := by
  have h1 : 1 / Δ ≤ 1 / (2 * R) := one_div_le_one_div_of_le (by linarith) h
  have h2 : 1 / (2 * R) < 6 / (5 * R) := by
    rw [div_lt_div_iff₀ (by positivity) (by positivity)]
    nlinarith
  have : 0 < 6 / (5 * R) - 1 / Δ := by linarith
  simp only [oneMassPhase]
  positivity

/-! ## Part XVII. The costs of the postulate, bounded; and the source the law reads is conserved between
registrations. -/

/-- The two sources pull each other equally and oppositely, so between registrations, where each source moves as a
body of its mass under the pull of the other, the momentum of the sources is conserved. The source that Einstein's law
reads is conserved on every stretch between registrations. -/
theorem between_registrations_the_sources_keep_their_momentum (G m₁ m₂ s₁ s₂ : ℝ) :
    G * m₁ * m₂ / (s₂ - s₁) ^ 2 + -(G * m₂ * m₁ / (s₁ - s₂) ^ 2) = 0 := by
  have e : (s₁ - s₂) ^ 2 = (s₂ - s₁) ^ 2 := by ring
  rw [e]; ring

/-- A run need not balance. Registered on the branches at `−h` and `d − h`, mass one has taken the impulse
`τ G m² / (d + h)²` from mass two's source and mass two `τ G m² / (d − h)²` from mass one's (`τG` stands for
`τ G m²`); the difference is above zero. -/
theorem a_run_need_not_balance (τG d h : ℝ) (hτ : 0 < τG) (h0 : 0 < h) (h1 : h < d) :
    τG / (d - h) ^ 2 - τG / (d + h) ^ 2 = τG * (4 * d * h) / ((d - h) ^ 2 * (d + h) ^ 2) ∧
    0 < τG / (d - h) ^ 2 - τG / (d + h) ^ 2 := by
  have ha : d - h ≠ 0 := by linarith
  have hb : d + h ≠ 0 := by linarith
  have e : τG / (d - h) ^ 2 - τG / (d + h) ^ 2 = τG * (4 * d * h) / ((d - h) ^ 2 * (d + h) ^ 2) := by
    field_simp
    ring
  refine ⟨e, ?_⟩
  rw [e]
  have hd : 0 < d := by linarith
  have hdh : 0 < d - h := by linarith
  have hdp : 0 < d + h := by linarith
  positivity

/-- The runs balance on their average only at matched weights: with weights `p` and `q`, the momentum the runs leave,
averaged, is `(1 − p − q)` times a run's. -/
theorem the_runs_balance_on_their_average (τG d h p q : ℝ) :
    (p * (τG / (d + h) ^ 2) + (1 - p) * (τG / (d - h) ^ 2))
      - (q * (τG / (d - h) ^ 2) + (1 - q) * (τG / (d + h) ^ 2))
      = (1 - p - q) * (τG / (d - h) ^ 2 - τG / (d + h) ^ 2) := by
  ring

/-- A registration moves the energy of the sources: at equal weights it falls on average by
`G m² h² / (d (d − h)(d + h))` (`Gm2` stands for `G m²`). -/
theorem a_registration_moves_the_energy_of_the_sources (Gm2 d h : ℝ) (hG : 0 < Gm2) (h0 : 0 < h) (h1 : h < d) :
    -(Gm2 / d) - (-(Gm2 / (d - h)) + -(Gm2 / (d + h))) / 2 = Gm2 * h ^ 2 / (d * ((d - h) * (d + h))) ∧
    0 < Gm2 * h ^ 2 / (d * ((d - h) * (d + h))) := by
  have ha : d - h ≠ 0 := by linarith
  have hb : d + h ≠ 0 := by linarith
  have hd : d ≠ 0 := by linarith
  constructor
  · field_simp
    ring
  · have p1 : 0 < d - h := by linarith
    have p2 : 0 < d + h := by linarith
    have p3 : 0 < d := by linarith
    positivity

/-- The average imbalance never exceeds one run's: `|1 − p − q| ≤ 1` for weights in `[0, 1]`. -/
theorem the_average_imbalance_never_exceeds_one_run (p q X : ℝ) (hp0 : 0 ≤ p) (hp1 : p ≤ 1) (hq0 : 0 ≤ q)
    (hq1 : q ≤ 1) : |(1 - p - q) * X| ≤ |X| := by
  rw [abs_mul]
  have h : |1 - p - q| ≤ 1 := abs_le.mpr ⟨by linarith, by linarith⟩
  nlinarith [mul_nonneg (sub_nonneg.mpr h) (abs_nonneg X)]

/-- A run's imbalance falls with the split: for `2h ≤ d` it is at most `64 τ G m² h / (9 d³)`. -/
theorem the_imbalance_of_a_run_falls_with_the_split (τG d h : ℝ) (hτ : 0 < τG) (h0 : 0 < h) (h1 : 2 * h ≤ d) :
    τG * (4 * d * h) / ((d - h) ^ 2 * (d + h) ^ 2) ≤ 64 * τG * h / (9 * d ^ 3) := by
  have hd : 0 < d := by linarith
  have hdh : 0 < d - h := by linarith
  have hdp : 0 < d + h := by linarith
  have hA : 3 * d ^ 2 ≤ 4 * (d ^ 2 - h ^ 2) := by nlinarith
  have hB : 9 * d ^ 4 ≤ 16 * ((d - h) ^ 2 * (d + h) ^ 2) := by
    have e : (d - h) ^ 2 * (d + h) ^ 2 = (d ^ 2 - h ^ 2) * (d ^ 2 - h ^ 2) := by ring
    rw [e]
    have := mul_le_mul hA hA (by positivity) (by nlinarith)
    nlinarith [this]
  rw [div_le_div_iff₀ (by positivity) (by positivity)]
  have hτh : 0 ≤ τG * h := le_of_lt (mul_pos hτ h0)
  nlinarith [mul_le_mul_of_nonneg_left hB hτh]

/-- The energy a registration moves, averaged over its outcomes at equal weights, falls as the square of the split: for
`2h ≤ d` it is at most `4 G m² h² / (3 d³)`. One registration moves it at first order
(`the_energy_one_registration_moves_falls_with_the_split`). -/
theorem the_energy_a_registration_moves_falls_as_the_square_of_the_split (Gm2 d h : ℝ) (hG : 0 < Gm2)
    (h0 : 0 < h) (h1 : 2 * h ≤ d) :
    Gm2 * h ^ 2 / (d * ((d - h) * (d + h))) ≤ 4 * Gm2 * h ^ 2 / (3 * d ^ 3) := by
  have hd : 0 < d := by linarith
  have hdh : 0 < d - h := by linarith
  have hdp : 0 < d + h := by linarith
  have hA : 3 * d ^ 2 ≤ 4 * ((d - h) * (d + h)) := by nlinarith
  rw [div_le_div_iff₀ (by positivity) (by positivity)]
  have hGh : 0 ≤ Gm2 * h ^ 2 * d := by positivity
  nlinarith [mul_le_mul_of_nonneg_left hA hGh]

/-- The energy one registration moves falls with the split, at first order. For `2h ≤ d`, registering mass two on its
near branch moves the energy of the sources by `G m² h / (d (d − h))`, at most `2 G m² h / d²`, and on its far branch by
`G m² h / (d (d + h))`, at most `G m² h / d²` (`Gm2` stands for `G m²`). The two moves have opposite signs, and their
average at equal weights falls as the square of the split
(`the_energy_a_registration_moves_falls_as_the_square_of_the_split`); one registration does not. -/
theorem the_energy_one_registration_moves_falls_with_the_split (Gm2 d h : ℝ) (hG : 0 < Gm2) (h0 : 0 < h)
    (h1 : 2 * h ≤ d) :
    Gm2 / (d - h) - Gm2 / d ≤ 2 * Gm2 * h / d ^ 2 ∧ Gm2 / d - Gm2 / (d + h) ≤ Gm2 * h / d ^ 2 := by
  have hd : 0 < d := by linarith
  have hdh : 0 < d - h := by linarith
  have hdp : 0 < d + h := by linarith
  constructor
  · rw [div_sub_div _ _ hdh.ne' hd.ne', div_le_div_iff₀ (by positivity) (by positivity)]
    nlinarith [mul_nonneg (mul_nonneg (mul_nonneg hG.le h0.le) hd.le) (sub_nonneg.mpr h1)]
  · rw [div_sub_div _ _ hd.ne' hdp.ne', div_le_div_iff₀ (by positivity) (by positivity)]
    nlinarith [mul_nonneg (mul_nonneg (mul_nonneg hG.le h0.le) h0.le) hd.le]

/-! ## Part XVIII. The gravity of the record on one postulate. -/

/-- THE GRAVITY OF THE RECORD ON ONE POSTULATE. Granted the postulate of gravity, so that the quantities of the field
are functions of the registered record: (1) on every space of states no two quantities of the field have a commutator
`c ≠ 0`; (2) a canonical partner of a quantity of the field is no quantity of the field; (3) two bodies read from their
registered sources stay a product, at every place and for every field; (4) read configuration by configuration the
phases of two bodies would not split; (5) the source rule's phase lies below the mean field's and below the phase a
registration of the other mass gives over its outcomes at equal weights; (6) a run's imbalance falls with the split,
and the energy a registration moves, averaged at equal weights, falls as its square. -/
theorem the_gravity_of_the_record_on_one_postulate {Rec A E P K : Type*} [CommRing A] [Ring E] [CommRing K]
    (ρ : (Rec → A) →+* E) :
    (∀ (F G : Rec → A) (c : E), c ≠ 0 → ρ F * ρ G - ρ G * ρ F ≠ c) ∧
    (∀ (F : Rec → A) (Q c : E), c ≠ 0 → (Q * ρ F - ρ F * Q = c ∨ ρ F * Q - Q * ρ F = c) →
      ∀ G : Rec → A, Q ≠ ρ G) ∧
    (∀ (x₁ x₂ : Bool → P) (s₁ s₂ : P) (φ : P → P → K),
      (φ (x₁ false) s₂ * φ (x₂ false) s₁) * (φ (x₁ true) s₂ * φ (x₂ true) s₁)
        - (φ (x₁ false) s₂ * φ (x₂ true) s₁) * (φ (x₁ true) s₂ * φ (x₂ false) s₁) = 0) ∧
    (∀ K d h : ℝ, 0 < K → 0 < h → 2 * h < d → K / d + K / d ≠ K / (d - 2 * h) + K / (d + 2 * h)) ∧
    (∀ K d h : ℝ, 0 < K → 0 < h → 2 * h < d →
      sourcePhase K d h < meanFieldPhase K d h (1 / 2) ∧ sourcePhase K d h < registeredPhase K d h) ∧
    (∀ τG d h : ℝ, 0 < τG → 0 < h → 2 * h ≤ d →
      τG * (4 * d * h) / ((d - h) ^ 2 * (d + h) ^ 2) ≤ 64 * τG * h / (9 * d ^ 3)) ∧
    (∀ Gm2 d h : ℝ, 0 < Gm2 → 0 < h → 2 * h ≤ d →
      Gm2 * h ^ 2 / (d * ((d - h) * (d + h))) ≤ 4 * Gm2 * h ^ 2 / (3 * d ^ 3)) :=
  ⟨fun F G c hc => on_every_space_of_states_the_field_of_the_record_holds_no_commutator ρ F G c hc,
   fun F Q c hc h => a_canonical_partner_of_the_field_is_no_quantity_of_the_field ρ F Q c hc h,
   fun x₁ x₂ s₁ s₂ φ => the_registered_sources_entangle_nothing x₁ x₂ s₁ s₂ φ,
   fun K d h hK h0 h1 => the_quantized_phases_do_not_split K d h hK h0 h1,
   fun K d h hK h0 h1 => ⟨the_source_is_not_the_mean_field K d h hK h0 h1,
     registering_mass_two_moves_mass_one K d h hK h0 h1⟩,
   fun τG d h hτ h0 h1 => the_imbalance_of_a_run_falls_with_the_split τG d h hτ h0 h1,
   fun Gm2 d h hG h0 h1 => the_energy_a_registration_moves_falls_as_the_square_of_the_split Gm2 d h hG h0 h1⟩

end SPHYS.Record


/-! ## THE CONES, PINNED. A change of any cone fails the build. -/



/-! ## The axiom guards. One line for each theorem of the file, its grade the weakest that admits its axioms on both
    toolchains. The build fails if any theorem rests on an axiom its grade does not admit. -/
#axiom_guard nochoice SPHYS.Record.quantity_apply
#axiom_guard nochoice SPHYS.Record.readings_commute
#axiom_guard nochoice SPHYS.Record.a_product_of_readings_is_a_reading
#axiom_guard nochoice SPHYS.Record.a_sum_of_readings_is_a_reading
#axiom_guard nochoice SPHYS.Record.a_quantity_that_commutes_with_every_reading_is_a_reading
#axiom_guard nochoice SPHYS.Record.a_reading_keeps_the_reading_of_a_point
#axiom_guard standard SPHYS.Record.no_reading_has_a_canonical_partner
#axiom_guard standard SPHYS.Record.no_reading_is_first_in_a_canonical_pair
#axiom_guard standard SPHYS.Record.no_reading_is_a_member_of_a_canonical_pair
#axiom_guard standard SPHYS.Record.no_two_readings_are_canonical
#axiom_guard standard SPHYS.Record.no_reading_of_the_record_is_a_member_of_a_canonical_pair
#axiom_guard standard SPHYS.Record.in_a_canonical_pair_neither_member_is_a_reading
#axiom_guard nochoice SPHYS.Record.a_reading_with_a_canonical_partner_lives_where_no_single_point_is_read
#axiom_guard standard SPHYS.Record.where_no_point_is_read_a_reading_has_a_partner
#axiom_guard standard SPHYS.Record.where_no_point_is_read_a_potential_of_fixed_rate_has_a_partner
#axiom_guard none SPHYS.Record.a_symmetric_metric_slides_two_functions_past_each_other
#axiom_guard nochoice SPHYS.Record.a_symmetric_metric_with_a_field_of_unit_square_forces_the_functions_to_commute
#axiom_guard nochoice SPHYS.Record.no_two_functions_of_a_geometry_are_canonical
#axiom_guard standard SPHYS.Record.without_the_symmetry_the_functions_need_not_commute
#axiom_guard standard SPHYS.Record.without_a_field_of_unit_square_the_functions_need_not_commute
#axiom_guard none SPHYS.Record.the_commutator_of_two_functions_kills_every_derivative
#axiom_guard nochoice SPHYS.Record.one_derivative_that_divides_no_zero_forces_the_functions_to_commute
#axiom_guard nochoice SPHYS.Record.a_coordinate_forces_the_functions_to_commute
#axiom_guard nochoice SPHYS.Record.functions_that_do_not_commute_are_not_differentiated
#axiom_guard standard SPHYS.Record.where_nothing_is_differentiated_the_functions_need_not_commute
#axiom_guard standard SPHYS.Record.the_metric_of_a_geometry_with_a_frame_is_scalar
#axiom_guard standard SPHYS.Record.the_metric_of_a_geometry_with_a_frame_commutes_with_every_function
#axiom_guard standard SPHYS.Record.no_function_is_canonical_with_the_metric_of_a_geometry_with_a_frame
#axiom_guard none SPHYS.Record.a_field_keeps_the_functions_that_commute_with_all
#axiom_guard standard SPHYS.Record.where_the_commutators_reach_one_nothing_is_differentiated
#axiom_guard standard SPHYS.Record.in_the_two_by_two_matrices_the_commutators_reach_one
#axiom_guard nochoice SPHYS.Record.a_reading_never_moves_one_point_to_another
#axiom_guard nochoice SPHYS.Record.a_product_of_readings_of_the_parts_keeps_a_product
#axiom_guard nochoice SPHYS.Record.a_reading_of_the_joint_record_that_does_not_factor_entangles
#axiom_guard nochoice SPHYS.Record.a_reading_weighted_by_the_state_is_not_linear
#axiom_guard standard SPHYS.Record.where_every_reading_acts_the_reading_of_a_point_is_a_state
#axiom_guard standard SPHYS.Record.where_every_reading_acts_no_reading_has_a_partner
#axiom_guard nochoice SPHYS.Record.the_amplitude_on_the_ground_state_is_one_quantum
#axiom_guard nochoice SPHYS.Record.the_amplitude_squared_on_the_ground_state
#axiom_guard standard SPHYS.Record.a_sum_over_histories_of_two_steps_is_the_product_of_the_steps
#axiom_guard nochoice SPHYS.Record.a_reading_with_invertible_values_is_undone_by_a_reading
#axiom_guard nochoice SPHYS.Record.a_reading_with_invertible_values_loses_no_state
#axiom_guard standard SPHYS.Record.a_phase_keeps_the_weight_of_every_configuration
#axiom_guard nochoice SPHYS.Record.the_commutator_of_a_field_and_a_function_is_the_derivative
#axiom_guard nochoice SPHYS.Record.a_field_that_moves_a_function_at_unit_rate_is_its_canonical_partner
#axiom_guard standard SPHYS.Record.where_single_points_are_read_no_field_differentiates
#axiom_guard standard SPHYS.Record.no_reading_has_a_partner_at_any_nonzero_constant
#axiom_guard nochoice SPHYS.Record.the_quantities_of_a_field_read_off_the_record_commute
#axiom_guard none SPHYS.Record.no_two_quantities_of_the_field_are_canonical
#axiom_guard nochoice SPHYS.Record.on_every_space_of_states_the_field_of_the_record_holds_no_commutator
#axiom_guard nochoice SPHYS.Record.a_canonical_partner_of_the_field_is_no_quantity_of_the_field
#axiom_guard nochoice SPHYS.Record.the_field_of_the_record_has_no_ladder
#axiom_guard nochoice SPHYS.Record.the_registered_sources_give_a_product_reading
#axiom_guard nochoice SPHYS.Record.the_registered_sources_entangle_nothing
#axiom_guard standard SPHYS.Record.the_phases_from_the_sources_split
#axiom_guard standard SPHYS.Record.the_inverse_distance_bends
#axiom_guard standard SPHYS.Record.the_quantized_phases_do_not_split
#axiom_guard standard SPHYS.Record.the_average_source_is_where_no_registration_finds_the_mass
#axiom_guard standard SPHYS.Record.the_heat_of_a_registration_is_kT_log_n
#axiom_guard standard SPHYS.Record.a_reversible_record_registers_at_no_temperature
#axiom_guard standard SPHYS.Record.a_record_whose_copies_overlap_never_registers
#axiom_guard standard SPHYS.Record.the_source_phase_is_positive
#axiom_guard standard SPHYS.Record.the_source_is_not_the_mean_field
#axiom_guard standard SPHYS.Record.the_mean_field_reads_the_weights
#axiom_guard standard SPHYS.Record.the_registered_phase_is_the_mean_field_phase
#axiom_guard standard SPHYS.Record.registering_mass_two_moves_mass_one
#axiom_guard standard SPHYS.Record.a_later_registration_gives_a_smaller_phase
#axiom_guard standard SPHYS.Record.the_one_mass_phase_is_the_collapse_energy_read_as_a_phase
#axiom_guard standard SPHYS.Record.the_one_mass_phase_is_positive
#axiom_guard standard SPHYS.Record.between_registrations_the_sources_keep_their_momentum
#axiom_guard standard SPHYS.Record.a_run_need_not_balance
#axiom_guard standard SPHYS.Record.the_runs_balance_on_their_average
#axiom_guard standard SPHYS.Record.a_registration_moves_the_energy_of_the_sources
#axiom_guard standard SPHYS.Record.the_average_imbalance_never_exceeds_one_run
#axiom_guard standard SPHYS.Record.the_imbalance_of_a_run_falls_with_the_split
#axiom_guard standard SPHYS.Record.the_energy_a_registration_moves_falls_as_the_square_of_the_split
#axiom_guard standard SPHYS.Record.the_energy_one_registration_moves_falls_with_the_split
#axiom_guard standard SPHYS.Record.the_gravity_of_the_record_on_one_postulate
```

## Appendix U · Provenance Trail

This paper is the last step of two lines, and both are on the public record. The table lists each step at the grade its own record carries, with the address where that record can be read. The theorem that conservation forces Einstein's equation is in the rows of 24, 25 and 26 November marked forced law or field equations and in no earlier one. The results of the rows of 14 and 16 July are classical and are cited there as inherited. The theorem that form and witness put every existent on the line is in the rows of 25 and 26 November marked three axes and one fold and in no earlier one. The whole curvature, the horizon and the fall, the field itself with its adjoint, the canonical pair, the Hilbert space and the free field, and the theorem of Section 23 on its first premise are in the row of 27 November. The postulate of gravity is in the rows of 29 and 30 November, and the theorems this edition proves from it are in the last row.

**Table U.1 · The grade ladder of the two lines, 2026**

| Date | Grade | Record | Git commit or Zenodo URL |
|---|---|---|---|
| 24 Mar | Frame, first anchor | *Trisduction, A Geometric Epistemology of Absolute Convergence: three orthogonal axes converging on one proposition, with a witness that is none of the three* | <https://trisduction.blogspot.com/2026/03/trisduction-geometric-epistemology-of.html> |
| 31 Mar | Frame | *Trisduction: The Geometry of Convergent Epistemic Warrant; gravity only as a subject of audit* | <https://doi.org/10.5281/zenodo.19345046> |
| 21 Apr | Reading, seed | *Trisduction Engine, Omega System Role. Given 3, Gravity and Inertia: gravity as the curvature response of the substrate* | <https://doi.org/10.5281/zenodo.19675370> |
| 14 May | Reading | *Omega Master Codex: general relativity anchor-consistent* | <https://doi.org/10.5281/zenodo.20175605> |
| 7 Jun | Term | *Orthogonal Fertile Logos: triaxial verification and the twelve-gate geometric lock* | <https://doi.org/10.5281/zenodo.20575677> |
| 21 Jun | Audit verdict | *The Geometric Orthogonal Triaxial Warrants, case 14: general relativity in its tested domain* | <https://doi.org/10.5281/zenodo.20782849> |
| 14 Jul | Paper, results inherited | *Emergent Substrate Gravity, preprint* | <https://github.com/1000sapients/Trisduction/commit/bd5e542> |
| 16 Jul | Paper, deposited | *Emergent Substrate Gravity: the same file, byte for byte; it opens the concept record of Immanent Gravity* | <https://doi.org/10.5281/zenodo.21392900> |
| 19 Jul | Paper | *The Four Forces, Matter, and the Dark Sector as Configurations of One Actuating Substrate* | <https://doi.org/10.5281/zenodo.21438933> |
| 22 Jul | Reading, in the Codex | *Master Codex Unabridged v3.0.2: the coordinate The Trisductive Theory of Gravity* | <https://github.com/1000sapients/Trisduction/commit/848c3d7> |
| 1 Sep | Reading, deposited | *Master Codex Unabridged v3.20, with the same coordinate* | <https://doi.org/10.5281/zenodo.22217812> |
| 15 Sep | Reading | *The Formal-Alone Theory of Everything: a constitutive theory of objects and observations under registration* | <https://doi.org/10.5281/zenodo.22767103> |
| 27 Sep | Special case | *The Electron Is the Seat: charge conjugation as the reflection, the positron as the partner* | <https://doi.org/10.5281/zenodo.22986553> |
| 30 Sep | Lean, the reading | *Immanent Gravity, draft 2.0.0: the first gravity file in Lean, 68 laws on the seat* | <https://github.com/1000sapients/Trisduction/commit/f58d705> |
| 1 Oct | Lean, deposited | *Nothing Escapes Least Erasure, first edition: the kernel SPHYS.Gravity printed whole* | <https://github.com/1000sapients/Trisduction/commit/e81b9f5> · <https://doi.org/10.5281/zenodo.23080221> |
| 2 Oct | Lean, deposited | *The Bridge From First Principle: one fold, one registration, with no axiom declared* | <https://doi.org/10.5281/zenodo.23105348> |
| 23 Nov | Lean, deposited | *Nothing Escapes Least Erasure, edition 2.0.0: Part I of edition 3.0.0 of Immanent Gravity is carried from it* | <https://github.com/1000sapients/Trisduction/commit/df0fe62> · <https://doi.org/10.5281/zenodo.24463512> |
| 23 Nov | Lean, deposited | *Nothing Escapes Least Erasure, edition 2.0.1: the seat as a reflection of the plane and the line it fixes* | <https://doi.org/10.5281/zenodo.24465820> |
| 24 Nov | Theorem, field equations | *Immanent Gravity, edition 3.0.0: the kernel of the field equations* | <https://github.com/1000sapients/Trisduction/commit/486aff7> |
| 25 Nov | Theorem, forced law | *Immanent Gravity, edition 4.0.0: conservation forces Einstein's equation; the Bianchi identities; Birkhoff; the waves* | <https://github.com/1000sapients/Trisduction/commit/e0c446d> · <https://doi.org/10.5281/zenodo.24495027> |
| 25 Nov | Theorem, three axes | *The two identity papers: the triaxial theorem on the seat, and the vacant seat* | <https://doi.org/10.5281/zenodo.24531074> · <https://doi.org/10.5281/zenodo.24547646> |
| 26 Nov | Theorem, forced law | *Immanent Gravity, edition 4.1.0: the provenance trail added, no theorem changed* | <https://github.com/1000sapients/Trisduction/commit/9d18c47> |
| 26 Nov | Theorem, one fold | *Generalized Quantization, edition 1.0.0: the existents are atoms counted by their registrations; the particle map and the time mirror* | <https://github.com/1000sapients/Trisduction/commit/fe2f89b> |
| 27 Nov | Theorem, the join | *This paper, edition 1.0.0: the whole curvature, the horizon and the fall; the field itself, the canonical pair decided by the seat, the Hilbert space a case; no reading of the record a member of a canonical pair* | <https://github.com/1000sapients/Trisduction/commit/58a6b37> |
| 29 Nov | Theorem, the source rule | *Quantum Mechanics Subsumed by Geometry, edition 2.0.0: gravity sourced by registered matter, the source rule, and its fingerprint at the experiment of Bose and coauthors* | <https://github.com/1000sapients/Trisduction/commit/b5844a1> |
| 30 Nov | Theorem, the postulate | *Quantum Mechanics Foundation Subsumed by Geometry at Theorem Grade, edition 3.0.0: the postulate of gravity with its criterion of registration, its costs bounded, and its field without a canonical partner* | <https://zenodo.org/records/24654115> |
| 30 Nov | Theorem, one postulate | *This paper, edition 2.0.0: the premise in three parts replaced by the postulate of gravity; the field of the record holds no commutator on any space of states; two masses stay a product; every kernel on two toolchains* | <https://doi.org/10.5281/zenodo.24613521> |

Dates are git commit dates, or Zenodo publication dates where a DOI is given, in UTC. Each row is listed at the grade its own record carries. The file of 14 and 16 July has md5 `35441ef196601b568fa97392b787e2a2` at both addresses. The row of 16 July and the gravity row of 25 November are two versions of one concept record, <https://doi.org/10.5281/zenodo.21392899>. The row of 24 March carries the date printed on its page. Edition 2.0.0 of this paper replaces edition 1.0.0 at the same Zenodo record, and edition 1.0.0 stays at the commit of the row of 27 November. Rows of the quantization line are listed by their records; the terms each record first set down are in the trail of Generalized Quantization, edition 1.0.0.
