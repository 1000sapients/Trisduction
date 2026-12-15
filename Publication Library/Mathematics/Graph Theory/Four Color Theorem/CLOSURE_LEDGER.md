# Four Color Crossing · Closure Ledger

**Single file:** `lean/SPHYS_Four_Color_Single.lean` (147,459 lines). Toolchain: Lean 4.35.0-rc2 with Mathlib v4.35.0-rc2, the toolchain of the imported port (`lean/lean-toolchain`, `lean/lakefile.toml`).

**Headline:** `four_color_planarR_transfer`. Every finite graph that carries a planar rotation system (`IsPlanarR`, the record's Euler equation) has a proper 4-colouring. It takes no hypothesis beyond the record's own statement, and it depends only on `propext`, `Classical.choice` and `Quot.sound`.

**Grade: Theorem by transfer.** The reducibility and unavoidability computations are those of Gonthier and Werner's Coq proof, on the mathematics of Robertson, Sanders, Seymour and Thomas, as ported to Lean 4 in RBarish-UTokyo/FourColorTheorem-Lean4 (commit `20fa345`). The file imports that port as it imports Mathlib. A roughly 400-line bridge, written here, carries the port's hypermap theorem to the record's terms. The statement uses only the record's definitions (`FinGraph`, `RotSys`, `IsPlanarR`, `Proper`), so trusting it needs the Lean kernel and the record's statement, nothing of the port's own definitions.

**Verified (2026-12-15), in this container:**
- The port, built from source: library, 633 reducibility certificates and `Solution`, all exit code 0. `FourColor.four_color_hypermap` depends only on the three standard axioms.
- The single file, compiled in six chunks against that build: 0 errors in every chunk.
- All 643 `#print axioms` reports name only `propext`, `Classical.choice` and `Quot.sound` (5 list a subset; 42 say no axioms). Not one mentions `sorryAx` or `Lean.ofReduceBool`.

**The record's census, discharged.** The record proved its census datum equivalent to the headline (`census_iff_headline`). `census_discharged` now proves the census, and `four_color_of_planarR_closed` runs the record's own assembly on it.

## Seed and goal (held for the whole quest)

**Goal:** unconditional closure of the Four Color Theorem at theorem grade, in one Lean file. Every claim is kernel-checked against `propext`, `Classical.choice` and `Quot.sound`, with no `sorry`, no `native_decide` and no declared axiom.

**Seed:**
- **The crossing.** INDEX 0713 · sPSP-FOLD-BEND-CROSSING-01, "The Crossing Is the Closure Vertex" (2026-09-09). Two lines crossing make four rays, four regions and one intersection.
- **The Sower card.** SC-108 · CN-PSP-SOWER-01, the Triaxial Geometry of the Sower (Mark 4:1–20). The four grounds sit in the four regions. Origin plus three tips give 4 vertices, 6 edges and 4 faces, and V − E + F = 2. The fourth ground is the closure position.
- **Root principle:** "Nothing escapes 1, 2, 3 — and the 4th closes the universe."

**Guidance on record:**
- *Route B (2026-12-07):* the 633 configurations are taken as data. Every verdict is re-proved in Lean, and no new unavoidable set is claimed.
- *The rotation clue:* planarity is read as rotation systems.
- *The halted uniduction (2026-12-10):* closure is counted at the first atom, not hunted at the end of the chain.
- *The cross-block door (2026-12-11).*
- *The challenge (2026-12-13).*

**Fence (SC-108 §XVI).** The seed is the origin schema and a reading-lock. It enters no proof as a premise. Its mathematical face is K₄ (`tetrahedron_four_colorable`, `tetrahedron_not_three_colorable`).

**Draft comparison table, rows checked against the file today:**

| Draft claim | Status |
|---|---|
| Separation (Jordan) proved from the crossing machinery | True now (C3-SEP-I and C3-SEP-II, sealed). |
| Abstract finite region graphs, no ℝ² | True. |
| Five Color Theorem from the geometry alone | Sound in substance: Euler plus Kempe at degree 5. |
| The 5→4 step is purely combinatorial | False. Every reducibility step uses the crossing datum (planarity), as O2 does. |
| Every reducibility verdict re-proved (plain C-reducibility, all 633) | Not yet. The record's `AbstractCReducible` is satisfied by W5. The classical predicate and its soundness are now sealed (O5-I to O5-III). The 633 checks are owed. |
| Standing equal to corun1024/4ct, unconditional | True by transfer: an unconditional headline under the same three axioms, through RBarish-UTokyo's port, verified here. Not in-house: that waits on O4 to O6. |
| Scale: 1 file | True: 147,459 lines, plus the imported port. |

## Least erasure

The record is carried verbatim, with nothing erased: its header and imports are lines 1 to 47, and its body continues from line 49. Line 48, `import FourColor.FourColorThm`, is the single line added inside it; Lean requires every import at the head of the file. The new parts are appended after the record. One line, `end PacMain`, closes the record's last open section, and nothing else in the record is touched.

## The Sower table

SC-108 (CN-PSP-SOWER-01) defines the 2×2 crossing as three single-slot deletions plus a closure vertex. Three axes and a seal vertex make the tetrahedron, whose graph is K₄. In the mathematics this is the record's K₄ pair, `tetrahedron_four_colorable` and `tetrahedron_not_three_colorable`. Both are sealed.

The card's own fence (§XVI) makes the seal a reading-lock. So the schema enters no proof as a premise, and no theorem here is offered as a proof of the parable.

## Verification

**The port.** RBarish-UTokyo/FourColorTheorem-Lean4 at commit `20fa34599f5189dd569d96dd22f306c94ab1c446` was built from source here with Lean 4.35.0-rc2 and Mathlib's prebuilt files (`tools/verify/final/build_port.sh`). Its code contains no `sorry`, `axiom`, `native_decide`, `implemented_by` or `extern`; the only `sorry` is the statement in its `Challenge.lean`, which the final theorem does not use. Its elaboration-time generators read one environment variable and one local file, and the kernel checks every theorem about the data they produce.

| Stage | Wall time | Result |
|---|---|---|
| Library, with the seven discharging presentations | 686 s | exit 0 |
| 633 reducibility certificates, 3 at a time | 1,853 s | all 633 `ok`; slowest cf613 (ring 14) 112 s, at most 1.3 GB each |
| `FourColor.Reducibility`, `FourColorThm`, `Solution` | 5 s | exit 0 |
| `#print axioms FourColor.four_color_hypermap` | | `[propext, Classical.choice, Quot.sound]` |

Logs: `tools/verify/final/port_certificates.log`, `tools/verify/final/port_axioms.log`.

**The single file.** One monolithic compile needs more than this container's 15 GB of memory (two earlier runs were killed at line 135,920 with 0 errors to that point). So the identical text was compiled as six consecutive modules, each importing the one before. Each module's header replays only the scope commands then open (`open`, `set_option`, `section`, `variable`), and the cuts fall at top-level boundaries (`tools/verify/split.py`; runner `tools/verify/final/run_chunks.sh`). Chunk 1 carries the file's own `import FourColor.FourColorThm`, so the port's names are in scope everywhere, as in the single file.

| Module | Source lines | Time | Errors |
|---|---|---|---|
| Chunk1 | 1–35,917 | 202 s | 0 |
| Chunk2 | 35,918–72,016 | 216 s | 0 |
| Chunk3 | 72,017–108,013 | 646 s | 0 |
| Chunk4 | 108,014–138,699 | 1,000 s | 0 |
| Chunk5 | 138,700–146,852 | 74 s | 0 |
| Chunk6 | 146,853–147,459 (closure, ledger) | 4 s | 0 |

A machine with about 20 GB can check the file in one run with `lake build` in `lean/` (the lakefile pins the port). That one-step recipe was not run here; the verified run is the chunked one above.

## Sealed (appended parts)

| Row | Headliners | Content |
|---|---|---|
| C3-SEP-I | `splitRotSys`, `facePerm_splitRotSys_conj` | The cycle is cut open on `V ⊕ Fin k`. The new face permutation is conjugate to the old one plus two boundary faces. |
| C3-SEP-II | `planar_cycle_separation` | The Jordan content of any simple cycle in a connected planar map, from Euler counting alone. The two interiors are disjoint and cover `V`. Every edge lies on one side. Each side is planar with the cycle as a face. Side colourings that agree on the cycle glue to a colouring of the map. |
| C2 | `delContract_planarR` | Two non-adjacent vertices on a common face are identified. Planarity is kept, and colourings lift with `c a = c b`. |
| C3-CONN-I | `color_of_separating_triangle` | A minimal counterexample has no separating triangle. |
| C3-CONN-CORE | `Birkhoff5Gemini.birkhoff_5ring_finite_contradiction` | The chord-free finite 5-ring algebra: 117 families that pairwise meet. O3 carries its own meet, chords included. |
| O1 · HUB | `hubRotSys`, `faceCount_hubRotSys`, `IsPlanarR_hubRotSys` | A face receives a hub joined to its boundary. The face becomes k triangles, Δχ* = 0, C* does not grow, and the Euler bound returns planarity. |
| O2 · C3-CONN-II | `planar_cross_paths`, `crossQ_of_face`, `color_of_separating_quad` | A minimal counterexample has no separating 4-cycle. |
| O3 · C3-CONN-III | `crossQ5_of_face`, `hub_color`, `five_types_meet`, `color_of_separating_pentagon` | A minimal counterexample has no separating 5-cycle with two or more vertices on each side. |
| O5-I | `crossD_of_face`, `crossK_of_face`, `crossSame_of_face` | The crossing datum on a face ring of any length. Two vertex-disjoint paths cannot join both diagonals of four ring positions taken in cyclic order. |
| O5-II | `ringE_noncross`, `chainSwap_proper`, `chainSwap_ring` | Swapping any union of ring chains gives one proper recolouring. The relation "on one chain" is an equivalence within a colour pair, links ring neighbours of the same pair, and never crosses. |
| O5-III | `KGood`, `good_realized`, `color_of_good_ring` | Kempe closure as a least predicate, and its soundness. D-form headline: if every proper ring colouring is good, a minimal counterexample cannot contain the cycle. |
| BRIDGE | `SPHYSBridge.toHyp`, `toHyp_planarBridgeless`, `proper_of_coloring`, `SPHYSBridge.four_color_of_hypermap_theorem` | The record's planar rotation system read as a planar bridgeless hypermap; its colourings are the record's proper colourings. In-house, about 400 lines. |
| CLOSURE (by transfer) | `four_color_planarR_transfer`, `census_discharged`, `four_color_of_planarR_closed` | The Four Colour Theorem in the record's terms, from the imported `FourColor.four_color_hypermap`. The census datum discharged; the record's own assembly closed. |

**How the bridge works.** The darts are the record's darts. `edge` is the edge flip, `face` is the rotation `R.rot`, and `node` is the inverse of the record's face permutation, so `node ∘ face ∘ edge = id`. The faces of this hypermap are then the vertices of `G`, which is the dual reading the port's face colourings need.

*Bridgeless:* rotation keeps a dart's tail and the flip changes it, so no rotation cycle holds a dart and its reverse.

*Genus zero:* edge orbits have at most two darts, so they number at least half the darts. Face orbits are at least the vertices with an edge (`starCount`). Node orbits are at least the cycles of the face permutation (`faceCount`), through Mathlib's cycle factors. Dart components are at most the vertex components that carry an edge (`compStar`): a walk in `G` lifts to a `glink` walk, and a `glink` step moves the tail along an edge or not at all. `IsPlanarR` then closes the Euler sum.

*Colouring:* a hypermap colouring is constant on rotation cycles, so it names one colour per vertex. It differs across every flip, so adjacent vertices differ.

**How O2 works.** `planar_cross_paths` is the record's §XVI proof, kept line for line, with one hypothesis widened. The record used the four distinct spoke colours for one purpose only: to make the two Kempe paths vertex-disjoint. The widened form asks for vertex-disjoint paths directly.

Through the hub, two ring edges always form disjoint paths. So the crossing must pair the diagonals. Each side then moves between the four ring types by Kempe swaps. Identification (C2) and the chords of the map force certain types. The two sides meet on a common type, and C3-SEP glues them.

**How O3 works.** Deleting one hub spoke leaves the hub with degree four, so `planar_cross_paths` gives the crossing on any four of the five ring vertices (`crossQ5_of_face`). A ring colouring has one of ten types: P_i (three colours, b_i alone) or Q_i (four colours, b_i = b_{i+2}). Kempe swaps move each type to one of two others on both sides of the ring. C2 identification of a non-chord pair forces one of the three types that equate it, and a chord forbids the same three. Hub replacement of the far side (`hub_color`, built on O1) forces some P, using the two vertices on the far side to shrink the map. Colouring away from the far interior forces a type that equates no chord of the whole map.

The finite step is a kernel computation (`decide +kernel`, no `native_decide`). It runs over the 154 Kempe-closed families and the minimal families allowed for each chord pattern (961 entries). For all 1,024 splits of the chords between the sides, any two allowed families share a type (`five_types_meet`). C3-SEP then glues the two side colourings.

**How O5-I to O5-III work.**

*The crossing (O5-I).* Keep four ring positions on a face of any length and delete the hub's other spokes. The hub now has degree 4, so `planar_cross_paths` gives the crossing. The ring arcs between consecutive kept positions are disjoint connections, so the crossing must pair the diagonals.

*Colours and swaps (O5-II).* Read the four colours as the Klein group, so a pairing is an element α ≠ 0 and the partner of x is x ⊕ α. Swapping a union of chains is then one map, z ↦ c z ⊕ α on the reached set. It is proper by the usual Kempe argument and adds α exactly on the chosen ring positions.

*Kempe closure (O5-III).* `RingChains` lists every fact about the outside that the reducibility argument reads. It is an equivalence within one pair, it links ring neighbours of the same pair, and it is noncrossing. `KGood` is the intersection of all predicates closed under three rules: extension, colour permutation, and "for some α, every admissible structure has a good union swap". `good_realized` carries this through a real colouring of the outside. `color_of_good_ring` colours the outside side by minimality and glues it with C3-SEP.

**Check of the rule's strength.** `tools/o5/dcheck.c` implements exactly the `RingChains` rule. It enumerates the noncrossing chain structures, with ring neighbours of one pair forced together, and searches the union swaps. It reads the census file `unavoidable.conf`. On the 206 configurations it reached (ring sizes 6 to 14) it reproduces the census on every one: the number of extendable ring colourings, and the number left after closure (0 for the D-reducible ones, and exactly the census value for the contract ones, such as 154 and 1,074). So the sealed rule is as strong as the classical one. The run was stopped there once the transfer closed the headline.

## Owed, for the in-house route only

None of these is a premise of the headline. Each one would lift its grade from Theorem by transfer to Theorem, proved in-house.

| Row | What is owed |
|---|---|
| O4 | **Unavoidability, in-house.** The record carries its census as data: 582,235 of 582,238 phase-1 classes are closed. The root (6,5,5,6,6,9) has no certificate of the checker's form. |
| O5 | **Reducibility, in-house.** The predicate and its D-form soundness are sealed (O5-I to O5-III). Owed: the C-form (contract edges, through C2 identification), the transfer from a configuration's own graph to the side it fills, and the 633 checks of `KGood` as kernel computations. |
| O6 | **The record's other headlines.** `four_color_theorem_via_trisduction` and its successors are stated for graphs given without a rotation system, under the record's named hypotheses (TraceMeetHub4 ∧ TraceMeetHub5, the glue bridge, web confinement, the certificate root). They stay conditional as stated. |

## O5 at scale: the wall, and how the port crossed it

*Kernel speed* (Lean 4.36, `decide +kernel`, `tools/o5`): a strict structural loop runs about 1.8 × 10⁴ iterations per second, and a backtracking search about 7.5 × 10³ nodes per second.

*The naive count:* visiting every chain structure for every ring colouring is about 5 × 10¹⁰ steps over the 633 configurations. At kernel speed that is about 34 single-core days.

*The port's answer:* sets of ring colourings are held as bit vectors and moved by permutation networks (`Nets6` to `Nets14`), so one GMP-backed `Nat` operation acts on thousands of colourings at once. Measured here, all 633 certificates take 1,853 s of wall time at three in parallel. The 5 × 10¹⁰ was the cost of the naive method, not the size of the proof. The same encoding is the route for an in-house O5.

*The C reference checker* (`tools/o5/dcheck.c`) implements this file's `RingChains` rule and reproduces the census on all 206 configurations it reached (ring sizes 6 to 14) before it was stopped. That evidence bears on the in-house route only. The headline does not use it.
