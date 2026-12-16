/-
  SPHYS · THE FOUR COLOR THEOREM VIA TRISDUCTION · SHORT FORM v1.0.0 CC

  The companion Lean file to "The Fourth Ground: The Parable of the Sower
  and the Four Color Theorem" (The Sower Series, 16 December 2026).

  WHAT THIS FILE IS. The short form of the full record,
  SPHYS_Four_Color_Single.lean (147,459 lines, md5
  603373f73fb13ef27f3307aa9e3ccc7a), in the public repository
  1000sapients/Trisduction at commit 5cf1b4618b0bb2327e3f38b6803d970a0a9e3d0c,
  under Publication Library/Mathematics/Graph Theory/Four Color Theorem.
  The full file stays the record. This file keeps exactly the declarations
  the theorems below depend on, and nothing else, and Lean chose them: the
  closure of their statements and proofs over the full file's own
  declarations, with the few names their proof scripts mention that the
  finished proof terms do not. Every line after this header and before the
  axiom report at the foot is carried verbatim from the full file, in the
  same order. Nothing is restated, reproved or added.

  THE CORE. The 2×2 table: two crossing lines, four quarters, the four
  grounds of the Sower (Mark 4) in them. Closed, the crossing is the
  tetrahedron K₄, four regions that all touch.

  THE THEOREMS, IN THE ORDER OF THE ARGUMENT          line here  full file
    Objects    FinGraph                                 92       56
               Proper                                  101       62
               Colorable                               105       66
               IsPlanarR                              5299     5469
    Floor      tetrahedron_not_three_colorable         124       87
               tetrahedron_four_colorable              135       98
    Ceiling    no_five_pairwise_adjacent_regions       170      128
               no_planar_K5                            825      841
    Assembly   four_color_assembly                     467      455
    Escape     planar_escape_of_planarR               7262     7488
    Crossing   planar_cross                           5778     5993
               planar_cross5                          7586     7846
               planar_cross_paths                    12718   143047
    Five       five_color_theorem_of_planarR          9170     9430
    Measure    census_iff_headline                    7320     7563
    Barrier    planar_cycle_separation               11102   140436
               color_of_separating_triangle          12675   142100
    Headline   four_color_planarR_transfer           14338   147272
    Closure    census_discharged                     14344   147278
               four_color_of_planarR_closed          14353   147287

  THE PLANE. A plane map is a graph G with a rotation system R satisfying
  IsPlanarR R, the Euler count χ* = 2C*: every component has genus zero,
  and a connected map has V - E + F = 2. This is the definition of a plane
  map, not a premise. The crossing (planar_cross) is proved from it by
  heredity: a piece of a plane map is a plane map.

  THE BRIDGE. The finite census, unavoidability and reducibility of the 633
  configurations, is discharged by standard mathematics: the theorem
  FourColor.four_color_hypermap of RBarish-UTokyo/FourColorTheorem-Lean4 at
  commit 20fa34599f5189dd569d96dd22f306c94ab1c446, the Lean 4 port of the
  proof of Gonthier and Werner, on the mathematics of Robertson, Sanders,
  Seymour and Thomas. SPHYSBridge reads a planar rotation system as a planar
  bridgeless hypermap of genus zero and carries the colouring back. The
  headline is stated in this file's own definitions and nothing else.

  GRADE. Theorem by transfer. No sorry, no declared axiom, no native_decide.
  The axiom report at the foot names propext, Classical.choice and
  Quot.sound and nothing else. Open in house, and kept named in the full
  file's closure ledger: O4, unavoidability (582,235 of 582,238 first-phase
  classes closed, the root (6,5,5,6,6,9) open); O5, reducibility as kernel
  computations of KGood; O6, the other headlines for graphs given without a
  rotation system. None is a premise of the headline.

  LEFT OUT, AND KEPT IN THE FULL FILE. Everything the closure does not
  reach: the road into the census past the separating triangle (hub
  insertion, the separating 4- and 5-cycles, the Klein ring colourings and
  KGood), the Birkhoff ring work, and every #print and example.

  BUILD. Lean 4.35.0-rc2 and Mathlib v4.35.0-rc2, with the port pinned in
  lakefile.toml. One pass, no chunks.
-/

import Mathlib.Data.Fintype.Card
import Mathlib.Data.Finset.Card
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.GroupTheory.Perm.Basic
import Mathlib.GroupTheory.Perm.Cycle.Type
import Mathlib.GroupTheory.Perm.Support
import FourColor.FourColorThm

open Finset

/-- A finite graph, carried by its adjacency relation. House manner: the
    object is defined here, not imported, so the file stands alone. -/

structure FinGraph (V : Type*) where

  Adj : V → V → Prop

  symm : ∀ u v, Adj u v → Adj v u

  irrefl : ∀ v, ¬ Adj v v

/-- A proper colouring with colours from `Fin n`: adjacent regions differ. -/
def Proper {V : Type*} (G : FinGraph V) (n : ℕ) (c : V → Fin n) : Prop :=
  ∀ u v, G.Adj u v → c u ≠ c v

/-- A graph is `n`-colourable when a proper colouring exists. -/
def Colorable {V : Type*} (G : FinGraph V) (n : ℕ) : Prop :=
  ∃ c, Proper G n c

/-- The complete graph: every two distinct vertices adjacent. On four
    vertices this is the GOL tetrahedron — the four regions of the
    crossing, every pair sharing an edge once the crossing closes. -/
def completeGraph (V : Type*) : FinGraph V where
  Adj u v := u ≠ v
  symm := fun _ _ h => fun a => h a.symm
  irrefl := fun _ h => h rfl

/-- THE TETRAHEDRON: K₄, the closed crossing. -/
def tetrahedron : FinGraph (Fin 4) := completeGraph (Fin 4)

/-- THE FLOOR. The tetrahedron admits no proper 3-colouring: a proper
    colouring of K₄ is injective (every two regions are adjacent, so no
    two share a colour), and four regions cannot inject into three
    colours. Three grounds can be discharged in order; the fourth is
    forced. -/
theorem tetrahedron_not_three_colorable : ¬ Colorable tetrahedron 3 := by
  rintro ⟨c, hc⟩
  have hinj : Function.Injective c := by
    intro u v huv
    by_contra hne
    exact hc u v hne huv
  have hcard := Fintype.card_le_of_injective c hinj
  simp [Fintype.card_fin] at hcard

/-- The tetrahedron itself is 4-colourable — the identity colouring, one
    colour per region. The floor is sharp: the number is exactly four. -/
theorem tetrahedron_four_colorable : Colorable tetrahedron 4 :=
  ⟨fun v => v, fun _ _ h => h⟩

/-- THE EULER DATUM, the plane's own law carried as data: the counts of a
    planar triangulation, `V + F = E + 2` (Euler) with every face a
    triangle and every edge in two faces (`3F = 2E`). -/

structure EulerDatum where

  V : ℕ

  E : ℕ

  F : ℕ

  pos : 3 ≤ V

  euler : V + F = E + 2

  tri : 3 * F = 2 * E

/-- From the datum, the edge bound: a triangulation on V regions has
    `3V - 6` edges — carried in addition form (`E + 6 = 3V`) so the
    arithmetic is exact over ℕ. Pure arithmetic on the plane's law. -/
theorem euler_edge_bound (d : EulerDatum) : d.E + 6 = 3 * d.V := by
  have h1 : d.V + d.F = d.E + 2 := d.euler
  have h2 : 3 * d.F = 2 * d.E := d.tri
  have h3 : 3 ≤ d.V := d.pos
  omega

/-- THE CEILING. No Euler datum realizes five vertices with ten edges —
    and ten is exactly K₅'s edge count (5·4/2). Five pairwise-adjacent
    regions would be a K₅; the plane's own count forbids it (10 > 3·5−6
    = 9). The 4th exhausts the plane's adjacency: a fifth mutually
    adjacent region cannot be seated flat. -/
theorem no_five_pairwise_adjacent_regions :
    ¬ ∃ d : EulerDatum, d.V = 5 ∧ d.E = 10 := by
  rintro ⟨d, hv, he⟩
  have hb := euler_edge_bound d
  omega

/-- Properness relative to a finset of regions still in play. The
    discharge works region by region, so colourings are carried on the
    set that remains. -/
def ProperOn {V : Type*} (G : FinGraph V) (c : V → Fin 4) (S : Finset V) : Prop :=
  ∀ u ∈ S, ∀ w ∈ S, G.Adj u w → c u ≠ c w
open Classical in

noncomputable def neighborsIn {V : Type*} (G : FinGraph V) (S : Finset V) (v : V) : Finset V :=
  S.filter (fun u => G.Adj v u)

theorem mem_neighborsIn {V : Type*} (G : FinGraph V) {S : Finset V} {v u : V} :
    u ∈ neighborsIn G S v ↔ u ∈ S ∧ G.Adj v u := by
  simp [neighborsIn, Finset.mem_filter]

/-- THE EXTENSION STEP. If every neighbour of `v` in `S` avoids the
    colour `k`, then colouring `v` with `k` extends a colouring of
    `S \ {v}` to all of `S`, changing nothing else. -/
theorem extend_at_vertex_on {V : Type*} [DecidableEq V] (G : FinGraph V) {S : Finset V}
    (v : V) (hv : v ∈ S) (c : V → Fin 4) (hproper : ProperOn G c (S \ {v}))
    (k : Fin 4) (hfree : ∀ u ∈ neighborsIn G S v, c u ≠ k) :
    ∃ c', ProperOn G c' S ∧ ∀ u, u ≠ v → c' u = c u := by
  refine ⟨Function.update c v k, ?_, fun u hu => Function.update_of_ne hu k c⟩
  intro x hx y hy hxy
  by_cases hxv : x = v <;> by_cases hyv : y = v
  · subst hxv; subst hyv; exact absurd hxy (G.irrefl _)
  · subst hxv
    rw [Function.update_self, Function.update_of_ne hyv k c]
    exact (hfree y ((mem_neighborsIn G).mpr ⟨hy, hxy⟩)).symm
  · subst hyv
    rw [Function.update_of_ne hxv k c, Function.update_self]
    exact hfree x ((mem_neighborsIn G).mpr ⟨hx, G.symm _ _ hxy⟩)
  · rw [Function.update_of_ne hxv k c, Function.update_of_ne hyv k c]
    exact hproper x (Finset.mem_sdiff.mpr ⟨hx, by simp [hxv]⟩)
      y (Finset.mem_sdiff.mpr ⟨hy, by simp [hyv]⟩) hxy

/-- A finset of at most three colours in `Fin 4` leaves a colour free. -/
theorem exists_free_color (s : Finset (Fin 4)) (hs : s.card ≤ 3) : ∃ k, k ∉ s := by
  have hlt : s.card < (Finset.univ : Finset (Fin 4)).card := by
    rw [Finset.card_univ, Fintype.card_fin]; omega
  obtain ⟨k, -, hk⟩ := Finset.exists_mem_notMem_of_card_lt_card hlt
  exact ⟨k, hk⟩

/-- DISCHARGE, FIRST KIND. If the neighbours of `v` use at most three
    colours between them, `v` takes the fourth and the colouring closes
    over `S`. This discharges every region of degree at most three, and
    any higher-degree region whose neighbours happen to repeat a colour. -/
theorem discharge_small {V : Type*} [DecidableEq V] (G : FinGraph V) {S : Finset V}
    (v : V) (hv : v ∈ S) (c : V → Fin 4) (hproper : ProperOn G c (S \ {v}))
    (hsmall : ((neighborsIn G S v).image c).card ≤ 3) :
    ∃ c', ProperOn G c' S ∧ ∀ u, u ≠ v → c' u = c u := by
  obtain ⟨k, hk⟩ := exists_free_color _ hsmall
  apply extend_at_vertex_on G v hv c hproper k
  intro u hu
  have hmem : c u ∈ (neighborsIn G S v).image c :=
    Finset.mem_image.mpr ⟨u, hu, rfl⟩
  exact fun h => hk (h ▸ hmem)

/-- A two-colour Kempe chain: reachability from `x` through regions
    coloured `a` or `b`, staying inside `T`. The chain is the connected
    region of the two colours containing `x`. -/
inductive KempeReach {V : Type*} (G : FinGraph V) (T : Finset V) (c : V → Fin 4)
    (a b : Fin 4) (x : V) : V → Prop

  | refl (hx : c x = a ∨ c x = b) : KempeReach G T c a b x x

  | step {y z : V} (h : KempeReach G T c a b x y) (hzT : z ∈ T)
      (hadj : G.Adj y z) (hz : c z = a ∨ c z = b) : KempeReach G T c a b x z

/-- Every region a Kempe chain reaches carries one of the two colours. -/
theorem kempe_color {V : Type*} {G : FinGraph V} {T : Finset V} {c : V → Fin 4}
    {a b : Fin 4} {x y : V} (h : KempeReach G T c a b x y)
    (hx : c x = a ∨ c x = b) : c y = a ∨ c y = b := by
  induction h with
  | refl _hx => exact hx
  | step _ _ _ hz _ => exact hz

/-- The colour swap on two colours: exchanges `a` and `b`, fixes the rest. -/
def swapCol (a b k : Fin 4) : Fin 4 := if k = a then b else if k = b then a else k

theorem swapCol_a (a b : Fin 4) : swapCol a b a = b := ite_eq_left rfl

theorem swapCol_b {a b : Fin 4} (hab : a ≠ b) : swapCol a b b = a := by
  simp [swapCol, Ne.symm hab]

/-- The swap keeps a colour of the pair inside the pair. -/
theorem swapCol_mem {a b : Fin 4} (hab : a ≠ b) {k : Fin 4}
    (hk : k = a ∨ k = b) : swapCol a b k = a ∨ swapCol a b k = b := by
  rcases hk with rfl | rfl
  · exact Or.inr (swapCol_a _ _)
  · exact Or.inl (swapCol_b hab)
open Classical in

noncomputable def kempeSwap {V : Type*} (G : FinGraph V) (T : Finset V) (c : V → Fin 4)
    (a b : Fin 4) (x z : V) : Fin 4 :=
  if KempeReach G T c a b x z then swapCol a b (c z) else c z

theorem kempeSwap_of_reach {V : Type*} {G : FinGraph V} {T : Finset V} {c : V → Fin 4}
    {a b : Fin 4} {x z : V} (h : KempeReach G T c a b x z) :
    kempeSwap G T c a b x z = swapCol a b (c z) := ite_eq_left h

theorem kempeSwap_of_not_reach {V : Type*} {G : FinGraph V} {T : Finset V} {c : V → Fin 4}
    {a b : Fin 4} {x z : V} (h : ¬ KempeReach G T c a b x z) :
    kempeSwap G T c a b x z = c z := ite_eq_right h

/-- THE KEMPE SWAP PRESERVES PROPERNESS. Along one two-colour chain the
    two colours are exchanged; across the chain's border nothing changes:
    a region outside the chain adjacent to one inside it carries neither
    of the two colours (else it would be in the chain), so the exchange
    cannot create a clash. This is the whole content of Kempe's move,
    and it uses no geometry — the geometry enters only in Part V's last
    theorem, where two chains are kept apart by the crossing datum. -/
theorem kempeSwap_proper {V : Type*} (G : FinGraph V) {T : Finset V} (c : V → Fin 4)
    (hproper : ProperOn G c T) (a b : Fin 4) (hab : a ≠ b) (x : V)
    (hxc : c x = a ∨ c x = b) :
    ProperOn G (kempeSwap G T c a b x) T := by
  intro y hyT z hzT hadj
  have hne := hproper y hyT z hzT hadj
  by_cases hy : KempeReach G T c a b x y <;> by_cases hz : KempeReach G T c a b x z
  · -- Both in the chain: colours in {a, b}, distinct, so swaps distinct.
    have hcy := kempe_color hy hxc
    have hcz := kempe_color hz hxc
    rw [kempeSwap_of_reach hy, kempeSwap_of_reach hz]
    rcases hcy with h1 | h1 <;> rcases hcz with h2 | h2
    · exact absurd (h1.trans h2.symm) hne
    · rw [h1, h2, swapCol_a, swapCol_b hab]; exact Ne.symm hab
    · rw [h1, h2, swapCol_b hab, swapCol_a]; exact hab
    · exact absurd (h1.trans h2.symm) hne
  · -- y in, z out: z carries neither colour, the swap at y stays in {a, b}.
    have hcz : ¬ (c z = a ∨ c z = b) :=
      fun hzc => hz (KempeReach.step hy hzT hadj hzc)
    rw [kempeSwap_of_reach hy, kempeSwap_of_not_reach hz]
    have hmem := swapCol_mem hab (kempe_color hy hxc)
    rcases hmem with hm | hm
    · rw [hm]; exact fun h => hcz (Or.inl h.symm)
    · rw [hm]; exact fun h => hcz (Or.inr h.symm)
  · -- z in, y out: symmetric.
    have hcy : ¬ (c y = a ∨ c y = b) :=
      fun hyc => hy (KempeReach.step hz hyT (G.symm y z hadj) hyc)
    rw [kempeSwap_of_not_reach hy, kempeSwap_of_reach hz]
    have hmem := swapCol_mem hab (kempe_color hz hxc)
    rcases hmem with hm | hm
    · rw [hm]; exact fun h => hcy (Or.inl h)
    · rw [hm]; exact fun h => hcy (Or.inr h)
  · rw [kempeSwap_of_not_reach hy, kempeSwap_of_not_reach hz]; exact hne

/-- DISCHARGE, SECOND KIND — THE KEMPE CASE. A region `v` with exactly
    four neighbours, coloured with all four colours. Two Kempe chains
    matter: the (1,3)-chain from the first neighbour and the (2,4)-chain
    from the second. THE CROSSING DATUM — the one geometric input, the
    2×2 core itself — says they cannot both join: in the plane the two
    diagonals of the crossing cannot both be drawn. So one chain is
    broken; swapping along it frees its first colour at `v`, the
    neighbours then use three colours, and the first kind of discharge
    closes. The datum is a hypothesis of this theorem, named, typed
    theorem-conditional — the plane's separation law for exactly this
    configuration, carried the way the house carries its data. -/
theorem discharge_degree_four {V : Type*} [DecidableEq V] (G : FinGraph V) {S : Finset V}
    (v : V) (hv : v ∈ S) (c : V → Fin 4) (hproper : ProperOn G c (S \ {v}))
    (w1 w2 w3 w4 : V)
    (hN : neighborsIn G S v = {w1, w2, w3, w4})
    (hc12 : c w1 ≠ c w2) (hc13 : c w1 ≠ c w3) (hc14 : c w1 ≠ c w4)
    (hc23 : c w2 ≠ c w3) (hc24 : c w2 ≠ c w4) (hc34 : c w3 ≠ c w4)
    (hcross : ¬ (KempeReach G (S \ {v}) c (c w1) (c w3) w1 w3 ∧
                 KempeReach G (S \ {v}) c (c w2) (c w4) w2 w4)) :
    ∃ c', ProperOn G c' S := by
  have hmem : ∀ w ∈ ({w1, w2, w3, w4} : Finset V), w ∈ S ∧ G.Adj v w ∧ w ≠ v := by
    intro w hw
    have hwN : w ∈ neighborsIn G S v := hN ▸ hw
    obtain ⟨hwS, hwAdj⟩ := (mem_neighborsIn G).mp hwN
    exact ⟨hwS, hwAdj, fun h => G.irrefl v (h ▸ hwAdj)⟩
  have h1 := hmem w1 (by simp)
  have h2 := hmem w2 (by simp)
  have h3 := hmem w3 (by simp)
  have h4 := hmem w4 (by simp)
  have h1T : w1 ∈ S \ {v} := Finset.mem_sdiff.mpr ⟨h1.1, by simp [h1.2.2]⟩
  have h2T : w2 ∈ S \ {v} := Finset.mem_sdiff.mpr ⟨h2.1, by simp [h2.2.2]⟩
  have h3T : w3 ∈ S \ {v} := Finset.mem_sdiff.mpr ⟨h3.1, by simp [h3.2.2]⟩
  have h4T : w4 ∈ S \ {v} := Finset.mem_sdiff.mpr ⟨h4.1, by simp [h4.2.2]⟩
  by_cases hreach : KempeReach G (S \ {v}) c (c w1) (c w3) w1 w3
  · -- The (1,3)-chain joins, so by the crossing datum the (2,4)-chain is
    -- broken: swap along it at w2, freeing the colour of w2 at v.
    have hn24 : ¬ KempeReach G (S \ {v}) c (c w2) (c w4) w2 w4 :=
      fun h => hcross ⟨hreach, h⟩
    set c' := kempeSwap G (S \ {v}) c (c w2) (c w4) w2 with hc'
    have hprop' : ProperOn G c' (S \ {v}) :=
      kempeSwap_proper G c hproper (c w2) (c w4) hc24 w2 (Or.inl rfl)
    have hv2 : c' w2 = c w4 := by
      rw [hc', kempeSwap_of_reach (KempeReach.refl (Or.inl rfl)), swapCol_a]
    have hv4 : c' w4 = c w4 := by
      rw [hc', kempeSwap_of_not_reach hn24]
    have hv1 : c' w1 = c w1 := by
      rw [hc', kempeSwap_of_not_reach (x := w2) (z := w1)]
      intro hr
      rcases kempe_color hr (Or.inl rfl : c w2 = c w2 ∨ c w2 = c w4) with h | h
      · exact hc12 h
      · exact hc14 h
    have hv3 : c' w3 = c w3 := by
      rw [hc', kempeSwap_of_not_reach (x := w2) (z := w3)]
      intro hr
      rcases kempe_color hr (Or.inl rfl : c w2 = c w2 ∨ c w2 = c w4) with h | h
      · exact hc23 h.symm
      · exact hc34 h
    have hcard : ({c w1, c w3, c w4} : Finset (Fin 4)).card ≤ 3 := by
      have e1 := Finset.card_insert_le (c w1) ({c w3, c w4} : Finset (Fin 4))
      have e2 := Finset.card_insert_le (c w3) ({c w4} : Finset (Fin 4))
      rw [Finset.card_singleton] at e2
      omega
    obtain ⟨k, hk⟩ := exists_free_color _ hcard
    have hfree : ∀ u ∈ neighborsIn G S v, c' u ≠ k := by
      intro u hu
      have hu4 : u ∈ ({w1, w2, w3, w4} : Finset V) := hN ▸ hu
      simp only [Finset.mem_insert, Finset.mem_singleton] at hu4
      rcases hu4 with rfl | rfl | rfl | rfl
      · rw [hv1]; exact fun h => hk (h ▸ Finset.mem_insert_self _ _)
      · rw [hv2]; exact fun h => hk (h ▸ Finset.mem_insert_of_mem
          (Finset.mem_insert_of_mem (Finset.mem_singleton_self _)))
      · rw [hv3]; exact fun h => hk (h ▸ Finset.mem_insert_of_mem
          (Finset.mem_insert_self _ _))
      · rw [hv4]; exact fun h => hk (h ▸ Finset.mem_insert_of_mem
          (Finset.mem_insert_of_mem (Finset.mem_singleton_self _)))
    obtain ⟨c'', hfin, -⟩ := extend_at_vertex_on G v hv c' hprop' k hfree
    exact ⟨c'', hfin⟩
  · -- The (1,3)-chain is broken: swap along it at w1, freeing its colour.
    set c' := kempeSwap G (S \ {v}) c (c w1) (c w3) w1 with hc'
    have hprop' : ProperOn G c' (S \ {v}) :=
      kempeSwap_proper G c hproper (c w1) (c w3) hc13 w1 (Or.inl rfl)
    have hv1 : c' w1 = c w3 := by
      rw [hc', kempeSwap_of_reach (KempeReach.refl (Or.inl rfl)), swapCol_a]
    have hv3 : c' w3 = c w3 := by
      rw [hc', kempeSwap_of_not_reach hreach]
    have hv2 : c' w2 = c w2 := by
      rw [hc', kempeSwap_of_not_reach (x := w1) (z := w2)]
      intro hr
      rcases kempe_color hr (Or.inl rfl : c w1 = c w1 ∨ c w1 = c w3) with h | h
      · exact hc12 h.symm
      · exact hc23 h
    have hv4 : c' w4 = c w4 := by
      rw [hc', kempeSwap_of_not_reach (x := w1) (z := w4)]
      intro hr
      rcases kempe_color hr (Or.inl rfl : c w1 = c w1 ∨ c w1 = c w3) with h | h
      · exact hc14 h.symm
      · exact hc34 h.symm
    have hcard : ({c w2, c w3, c w4} : Finset (Fin 4)).card ≤ 3 := by
      have e1 := Finset.card_insert_le (c w2) ({c w3, c w4} : Finset (Fin 4))
      have e2 := Finset.card_insert_le (c w3) ({c w4} : Finset (Fin 4))
      rw [Finset.card_singleton] at e2
      omega
    obtain ⟨k, hk⟩ := exists_free_color _ hcard
    have hfree : ∀ u ∈ neighborsIn G S v, c' u ≠ k := by
      intro u hu
      have hu4 : u ∈ ({w1, w2, w3, w4} : Finset V) := hN ▸ hu
      simp only [Finset.mem_insert, Finset.mem_singleton] at hu4
      rcases hu4 with rfl | rfl | rfl | rfl
      · rw [hv1]; exact fun h => hk (h ▸ Finset.mem_insert_of_mem
          (Finset.mem_insert_self _ _))
      · rw [hv2]; exact fun h => hk (h ▸ Finset.mem_insert_self _ _)
      · rw [hv3]; exact fun h => hk (h ▸ Finset.mem_insert_of_mem
          (Finset.mem_insert_self _ _))
      · rw [hv4]; exact fun h => hk (h ▸ Finset.mem_insert_of_mem
          (Finset.mem_insert_of_mem (Finset.mem_singleton_self _)))
    obtain ⟨c'', hfin, -⟩ := extend_at_vertex_on G v hv c' hprop' k hfree
    exact ⟨c'', hfin⟩

/-- THE ASSEMBLY. Given the three data, every finset of regions is
    properly 4-colourable, by strong induction on the number of regions.

    The data, each named and each used exactly where it belongs:
    · ESCAPE (hEscape) — every nonempty finset of regions presents a
      region with at most five neighbours inside it. This is the Euler
      datum's hereditary content; Part IV proves its counting core for
      triangulations (degree sum against the edge bound).
    · CROSSING (hCross) — at a region with exactly four neighbours
      coloured with all four colours, the embedding presents the
      neighbours in a cyclic order (four distinct regions, in the
      datum's enumeration) whose two diagonals obey the separation law:
      the (1,3)-chain and the (2,4)-chain do not both join. The
      distinctness clauses are bookkeeping read off the configuration;
      the separation is the datum's content — the 2×2 core itself.
    · CENSUS (hCensus) — at a region with exactly five neighbours
      coloured with all four colours, some recolouring of the rest
      (proper, as it stands) brings the neighbours down to three
      colours. This is the finite census of the orthodox proof — the
      unavoidable set, every member reducible — carried as a finite-
      check premise, the way the ZFC Block carries Gödel completeness:
      named, typed, never smuggled into a "proof" step.

    The induction itself is first-principle throughout: remove the
    escape region, colour the rest, then discharge — by the free colour
    (≤ 3 neighbour colours), by the census (5 neighbours), or by Kempe
    under the crossing datum (4 neighbours). 1, 2, 3 are discharged in
    order; the 4th is the closure, and nothing escapes it. -/
theorem four_color_assembly {V : Type*} [DecidableEq V] (G : FinGraph V)
    (hEscape : ∀ S : Finset V, S.Nonempty →
      ∃ v ∈ S, (neighborsIn G S v).card ≤ 5)
    (hCross : ∀ (S : Finset V) (v : V), v ∈ S → ∀ (c : V → Fin 4),
      ProperOn G c (S \ {v}) → (neighborsIn G S v).card = 4 →
      ((neighborsIn G S v).image c).card = 4 →
      ∃ w1 w2 w3 w4 : V, neighborsIn G S v = {w1, w2, w3, w4} ∧
        w1 ≠ w2 ∧ w1 ≠ w3 ∧ w1 ≠ w4 ∧ w2 ≠ w3 ∧ w2 ≠ w4 ∧ w3 ≠ w4 ∧
        ¬ (KempeReach G (S \ {v}) c (c w1) (c w3) w1 w3 ∧
           KempeReach G (S \ {v}) c (c w2) (c w4) w2 w4))
    (hCensus : ∀ (S : Finset V) (v : V), v ∈ S → ∀ (c : V → Fin 4),
      ProperOn G c (S \ {v}) → (neighborsIn G S v).card = 5 →
      ((neighborsIn G S v).image c).card = 4 →
      ∃ c', ProperOn G c' (S \ {v}) ∧ ((neighborsIn G S v).image c').card ≤ 3) :
    ∀ S : Finset V, ∃ c, ProperOn G c S := by
  have key : ∀ n : ℕ, ∀ S : Finset V, S.card = n → ∃ c, ProperOn G c S := by
    intro n
    induction n using Nat.strong_induction_on with
    | _ n IH =>
      intro S hS
      by_cases hne : S.Nonempty
      · obtain ⟨v, hvS, hdeg⟩ := hEscape S hne
        have hcard : (S \ {v}).card < n := by
          have h1 : (S \ {v}).card = S.card - 1 := by
            rw [Finset.card_sdiff,
              Finset.inter_eq_left.mpr (Finset.singleton_subset_iff.mpr hvS),
              Finset.card_singleton]
          rw [h1, hS]
          have := Finset.card_pos.mpr hne
          omega
        obtain ⟨c₀, hc₀⟩ := IH _ hcard (S \ {v}) rfl
        by_cases hm : ((neighborsIn G S v).image c₀).card ≤ 3
        · obtain ⟨c', hc', -⟩ := discharge_small G v hvS c₀ hc₀ hm
          exact ⟨c', hc'⟩
        · have hm4 : ((neighborsIn G S v).image c₀).card = 4 := by
            have hle : ((neighborsIn G S v).image c₀).card ≤ 4 := by
              have hsub := Finset.card_le_card
                (Finset.subset_univ ((neighborsIn G S v).image c₀))
              rwa [Finset.card_univ, Fintype.card_fin] at hsub
            omega
          by_cases hd5 : (neighborsIn G S v).card = 5
          · obtain ⟨c₁, hc₁, himg1⟩ := hCensus S v hvS c₀ hc₀ hd5 hm4
            obtain ⟨c', hc', -⟩ := discharge_small G v hvS c₁ hc₁ himg1
            exact ⟨c', hc'⟩
          · have hd4 : (neighborsIn G S v).card = 4 := by
              have hge := Finset.card_image_le (s := neighborsIn G S v) (f := c₀)
              omega
            obtain ⟨w1, w2, w3, w4, hEnum, hw12, hw13, hw14, hw23, hw24, hw34,
              hsep⟩ := hCross S v hvS c₀ hc₀ hd4 hm4
            have hinj : Set.InjOn c₀ ↑(neighborsIn G S v) :=
              Finset.card_image_iff.mp (hm4.trans hd4.symm)
            have hm1 : w1 ∈ neighborsIn G S v := hEnum ▸ (by simp)
            have hm2 : w2 ∈ neighborsIn G S v := hEnum ▸ (by simp)
            have hm3 : w3 ∈ neighborsIn G S v := hEnum ▸ (by simp)
            have hm4' : w4 ∈ neighborsIn G S v := hEnum ▸ (by simp)
            exact discharge_degree_four G v hvS c₀ hc₀ w1 w2 w3 w4 hEnum
              (fun h => hw12 (hinj hm1 hm2 h)) (fun h => hw13 (hinj hm1 hm3 h))
              (fun h => hw14 (hinj hm1 hm4' h)) (fun h => hw23 (hinj hm2 hm3 h))
              (fun h => hw24 (hinj hm2 hm4' h)) (fun h => hw34 (hinj hm3 hm4' h))
              hsep
      · have hempty : S = ∅ := Finset.not_nonempty_iff_eq_empty.mp hne
        subst hempty
        exact ⟨fun _ => 0, fun u hu => (Finset.notMem_empty u hu).elim⟩
  exact fun S => key S.card S rfl

/-- THE FOUR COLOR THEOREM VIA TRISDUCTION — headline form. Under the
    three named data (escape, crossing, census), the whole region graph
    is properly 4-colourable. The floor of Part II says four colours are
    necessary; this says four suffice; the number of the plane is
    exactly four, and the tetrahedron — the closed 2×2 crossing — is its
    witness from below and its shape from above. -/
theorem four_color_theorem_via_trisduction {V : Type*} [DecidableEq V] [Fintype V]
    (G : FinGraph V)
    (hEscape : ∀ S : Finset V, S.Nonempty →
      ∃ v ∈ S, (neighborsIn G S v).card ≤ 5)
    (hCross : ∀ (S : Finset V) (v : V), v ∈ S → ∀ (c : V → Fin 4),
      ProperOn G c (S \ {v}) → (neighborsIn G S v).card = 4 →
      ((neighborsIn G S v).image c).card = 4 →
      ∃ w1 w2 w3 w4 : V, neighborsIn G S v = {w1, w2, w3, w4} ∧
        w1 ≠ w2 ∧ w1 ≠ w3 ∧ w1 ≠ w4 ∧ w2 ≠ w3 ∧ w2 ≠ w4 ∧ w3 ≠ w4 ∧
        ¬ (KempeReach G (S \ {v}) c (c w1) (c w3) w1 w3 ∧
           KempeReach G (S \ {v}) c (c w2) (c w4) w2 w4))
    (hCensus : ∀ (S : Finset V) (v : V), v ∈ S → ∀ (c : V → Fin 4),
      ProperOn G c (S \ {v}) → (neighborsIn G S v).card = 5 →
      ((neighborsIn G S v).image c).card = 4 →
      ∃ c', ProperOn G c' (S \ {v}) ∧ ((neighborsIn G S v).image c').card ≤ 3) :
    ∃ c, Proper G 4 c := by
  obtain ⟨c, hc⟩ := four_color_assembly G hEscape hCross hCensus Finset.univ
  exact ⟨c, fun u w h => hc u (Finset.mem_univ u) w (Finset.mem_univ w) h⟩

/-- The darts of a graph: its directed edges. A dart is determined by
    its tail and head — the simplicity of the graph is built into the
    dart set (no parallel darts, no loops, by adjacency itself). -/
def Dart {V : Type*} (G : FinGraph V) := {p : V × V // G.Adj p.1 p.2}

noncomputable instance {V : Type*} [Fintype V] (G : FinGraph V) : Fintype (Dart G) :=
  @Subtype.fintype (V × V) (fun p => G.Adj p.1 p.2) (Classical.decPred _) _

instance {V : Type*} [DecidableEq V] (G : FinGraph V) : DecidableEq (Dart G) :=
  fun a b => if h : a.1 = b.1 then isTrue (Subtype.ext h)
    else isFalse (fun hh => h (congrArg Subtype.val hh))

/-- The edge flip: reverse every dart. An involution without fixed
    points — a dart is never its own reverse, since its ends differ. -/
def edgeFlip {V : Type*} (G : FinGraph V) : Equiv.Perm (Dart G) where
  toFun d := ⟨(d.1.2, d.1.1), G.symm d.1.1 d.1.2 d.2⟩
  invFun d := ⟨(d.1.2, d.1.1), G.symm d.1.1 d.1.2 d.2⟩
  left_inv d := Subtype.ext rfl
  right_inv d := Subtype.ext rfl

theorem edgeFlip_ne {V : Type*} (G : FinGraph V) (d : Dart G) : edgeFlip G d ≠ d := by
  intro h
  have h2 : (d.1.2, d.1.1) = (d.1.1, d.1.2) := congrArg Subtype.val h
  rw [Prod.mk.injEq] at h2
  have h3 := d.2
  rw [h2.1] at h3
  exact G.irrefl d.1.1 h3

/-- A ROTATION SYSTEM on a graph: a permutation of the darts that
    rotates the darts at each vertex — it fixes every tail and cycles
    through the whole fibre over each tail. The cyclic order it
    defines at each vertex is the embedding. -/

structure RotSys {V : Type*} [Fintype V] (G : FinGraph V) where

  rot : Equiv.Perm (Dart G)

  rot_tail : ∀ d, (rot d).1.1 = d.1.1

  rot_cycles : ∀ d₁ d₂ : Dart G, d₁.1.1 = d₂.1.1 → ∃ k : ℕ, (rot ^ k) d₁ = d₂

/-- The face permutation: cross the edge, then rotate at the new
    vertex. Its cycles are the faces of the map. -/
def facePerm {V : Type*} [Fintype V] {G : FinGraph V} (R : RotSys G) :
    Equiv.Perm (Dart G) :=
  R.rot * edgeFlip G

theorem facePerm_tail {V : Type*} [Fintype V] {G : FinGraph V} (R : RotSys G)
    (d : Dart G) : (facePerm R d).1.1 = d.1.2 :=
  calc (facePerm R d).1.1 = (edgeFlip G d).1.1 := R.rot_tail _
    _ = d.1.2 := rfl

/-- The face permutation has no fixed points: a fixed dart would have
    its head equal to its tail — a loop, which adjacency forbids. So
    every face has at least two darts; Stage 1's next step excludes
    two as well. -/
theorem facePerm_ne {V : Type*} [Fintype V] {G : FinGraph V} (R : RotSys G)
    (d : Dart G) : facePerm R d ≠ d := by
  intro h
  have ht := facePerm_tail R d
  rw [h] at ht
  have h3 := d.2
  rw [← ht] at h3
  exact G.irrefl d.1.1 h3

/-- The edge a dart belongs to, as an unordered pair of vertices. -/
def dartEdge {V : Type*} {G : FinGraph V} (d : Dart G) : Sym2 V :=
  s(d.1.1, d.1.2)
open Classical in

noncomputable def edgeFinset {V : Type*} [Fintype V] (G : FinGraph V) : Finset (Sym2 V) :=
  (Finset.univ : Finset (Dart G)).image (dartEdge (G := G))

/-- The two ways to write the same edge agree — the working form of
    `Sym2.eq`, with the relation unfolded to its two cases. -/
theorem sym2_eq_iff {V : Type*} {a b c d : V} :
    s(a, b) = s(c, d) ↔ (a = c ∧ b = d) ∨ (a = d ∧ b = c) := by
  rw [Sym2.eq]
  constructor
  · intro h
    cases h with
    | refl => exact Or.inl ⟨rfl, rfl⟩
    | swap => exact Or.inr ⟨rfl, rfl⟩
  · rintro (⟨rfl, rfl⟩ | ⟨rfl, rfl⟩)
    · exact Sym2.Rel.refl a b
    · exact Sym2.Rel.swap a b

theorem dartEdge_edgeFlip {V : Type*} {G : FinGraph V} (d : Dart G) :
    dartEdge (edgeFlip G d) = dartEdge d := by
  show s(d.1.2, d.1.1) = s(d.1.1, d.1.2)
  exact sym2_eq_iff.mpr (Or.inr ⟨rfl, rfl⟩)
open Classical in

theorem fiber_dartEdge {V : Type*} [Fintype V] {G : FinGraph V} (d : Dart G) :
    ((Finset.univ : Finset (Dart G)).filter (fun d' => dartEdge d' = dartEdge d)) =
      {d, edgeFlip G d} := by
  ext d'
  simp only [Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_insert,
    Finset.mem_singleton]
  constructor
  · intro h
    simp only [dartEdge, sym2_eq_iff] at h
    rcases h with ⟨h1, h2⟩ | ⟨h1, h2⟩
    · left; exact Subtype.ext (Prod.ext h1 h2)
    · right; exact Subtype.ext (Prod.ext h1 h2)
  · rintro (rfl | rfl)
    · rfl
    · exact dartEdge_edgeFlip d

/-- THE DART COUNT. |D| = 2E: the darts pair up over the edges. -/
theorem card_dart_eq_two_mul_edges {V : Type*} [Fintype V] (G : FinGraph V) :
    Fintype.card (Dart G) = 2 * (edgeFinset G).card := by
  classical
  have h := Finset.card_eq_sum_card_fiberwise
    (s := (Finset.univ : Finset (Dart G))) (t := edgeFinset G) (f := dartEdge)
    (by intro d _; exact Finset.mem_image.mpr ⟨d, Finset.mem_univ d, rfl⟩)
  rw [Finset.card_univ] at h
  rw [h]
  trans (∑ e ∈ edgeFinset G, 2)
  · apply Finset.sum_congr rfl
    intro e he
    simp only [edgeFinset, Finset.mem_image] at he
    obtain ⟨d, -, hd⟩ := he
    rw [← hd, fiber_dartEdge d, Finset.card_insert_of_notMem
      (Finset.mem_singleton.not.mpr (Ne.symm (edgeFlip_ne G d))), Finset.card_singleton]
  · rw [Finset.sum_const, Nat.nsmul_eq_mul, mul_comm]

/-- The faces of a rotation system, counted: F is the number of cycles
    of the face permutation — computed from the system. -/
noncomputable def faceCount {V : Type*} [Fintype V] [DecidableEq V] {G : FinGraph V}
    (R : RotSys G) : ℕ :=
  (facePerm R).cycleType.card

/-- The face degrees sum to the dart count: every dart lies on exactly
    one face. (The face permutation has no fixed points, so its support
    is everything.) -/
theorem face_cycle_sum {V : Type*} [Fintype V] [DecidableEq V] {G : FinGraph V}
    (R : RotSys G) : (facePerm R).cycleType.sum = Fintype.card (Dart G) := by
  classical
  rw [Equiv.Perm.sum_cycleType]
  have hsupp : (facePerm R).support = Finset.univ := by
    ext d
    simp [Equiv.Perm.mem_support, facePerm_ne R d]
  rw [hsupp, Finset.card_univ]

/-- FACE DEGREES ARE AT LEAST THREE. A face of one dart would be a
    loop (excluded by `facePerm_ne`); a face of two darts forces the
    rotation to fix the flipped dart — the two darts form an isolated
    edge — excluded when the rotation moves every dart (minimum degree
    at least two). The two-dart case is read off the cycle factor of
    the face permutation through its own two-step return. -/
theorem face_cycles_ge_three {V : Type*} [Fintype V] [DecidableEq V] {G : FinGraph V}
    (R : RotSys G) (hrot : ∀ d, R.rot d ≠ d) {n : ℕ}
    (hn : n ∈ (facePerm R).cycleType) : 3 ≤ n := by
  classical
  have h2 := Equiv.Perm.two_le_of_mem_cycleType hn
  by_contra hlt
  push_neg at hlt
  have hn2 : n = 2 := by omega
  -- Extract the cycle factor of length n.
  rw [Equiv.Perm.cycleType_def, Multiset.mem_map] at hn
  obtain ⟨p, hp_mem, hp_card⟩ := hn
  rw [Finset.mem_val] at hp_mem
  have hp_card' : p.support.card = 2 := by
    have := hp_card
    rw [hn2] at this
    exact this
  obtain ⟨hpcyc, hagree⟩ := Equiv.Perm.mem_cycleFactorsFinset_iff.mp hp_mem
  -- A point of the factor's support, and its image.
  have hne : p.support.Nonempty := Finset.card_pos.mp (by omega)
  obtain ⟨x, hx⟩ := hne
  have hpx : p (p x) = x := by
    have ho : orderOf p = 2 := by
      rw [hpcyc.orderOf, hp_card']
    have h2x : (p ^ 2) x = x := by
      have h1 : (p ^ 2) = 1 := by
        rw [← ho]; exact pow_orderOf_eq_one p
      rw [h1]; rfl
    rwa [pow_two, Equiv.Perm.mul_apply] at h2x
  have hpxs : p x ∈ p.support := by
    rw [Equiv.Perm.mem_support]
    intro hcon
    exact (Equiv.Perm.mem_support.mp hx) (Equiv.injective p hcon)
  have hφφ : facePerm R (facePerm R x) = x := by
    have e1 : facePerm R x = p x := (hagree x hx).symm
    have e2 : facePerm R (facePerm R x) = p (p x) := by
      rw [e1]; exact (hagree (p x) hpxs).symm
    rw [e2, hpx]
  -- The dart reading: facePerm R x is the flipped dart.
  have hd' : facePerm R x = edgeFlip G x := by
    apply Subtype.ext
    apply Prod.ext
    · exact facePerm_tail R x
    · have htl := facePerm_tail R (facePerm R x)
      rw [hφφ] at htl
      exact htl.symm
  -- But the face step is the rotation of the flip: the rotation fixes it.
  have hfr : facePerm R x = R.rot (edgeFlip G x) := rfl
  rw [hd'] at hfr
  exact hrot (edgeFlip G x) hfr.symm

/-- Three faces' worth of darts: 3F ≤ 2E for systems of minimum
    degree at least two. -/
theorem three_mul_faceCount_le {V : Type*} [Fintype V] [DecidableEq V] {G : FinGraph V}
    (R : RotSys G) (hrot : ∀ d, R.rot d ≠ d) :
    3 * faceCount R ≤ 2 * (edgeFinset G).card := by
  classical
  have hsum : ∀ n ∈ (facePerm R).cycleType, 3 ≤ n := fun n hn =>
    face_cycles_ge_three R hrot hn
  have hle := Multiset.card_nsmul_le_sum hsum
  rw [face_cycle_sum R, card_dart_eq_two_mul_edges G] at hle
  simp only [Nat.nsmul_eq_mul] at hle
  show 3 * (facePerm R).cycleType.card ≤ 2 * (edgeFinset G).card
  omega

/-- PLANARITY, DEFINED. A rotation system is planar when its own
    Euler characteristic — vertices minus edges plus faces, every
    term computed from the system — equals two. This replaces the
    Euler datum of Part III: the law of the plane is now a property
    of a defined object, checked per system. -/
def IsPlanar {V : Type*} [Fintype V] [DecidableEq V] {G : FinGraph V} (R : RotSys G) :
    Prop :=
  (Fintype.card V : ℤ) - (edgeFinset G).card + faceCount R = 2

/-- THE EDGE BOUND, as a theorem about planar systems: E ≤ 3V − 6. -/
theorem planar_edge_bound {V : Type*} [Fintype V] [DecidableEq V] {G : FinGraph V}
    (R : RotSys G) (hrot : ∀ d, R.rot d ≠ d) (hpl : IsPlanar R) :
    ((edgeFinset G).card : ℤ) ≤ 3 * Fintype.card V - 6 := by
  have h3 := three_mul_faceCount_le R hrot
  have hpl' : (faceCount R : ℤ) = 2 - Fintype.card V + (edgeFinset G).card := by
    have := hpl
    unfold IsPlanar at this
    omega
  have h3' : (3 : ℤ) * faceCount R ≤ 2 * (edgeFinset G).card := by exact_mod_cast h3
  omega
open Classical in

noncomputable def FinGraph.neighbors {V : Type*} [Fintype V] (G : FinGraph V) (v : V) :
    Finset V :=
  Finset.univ.filter (G.Adj v)

theorem FinGraph.mem_neighbors {V : Type*} [Fintype V] {G : FinGraph V} {v w : V} :
    w ∈ G.neighbors v ↔ G.Adj v w := by
  simp [FinGraph.neighbors]

/-- The darts at a vertex are its neighbours: the fibre of the tail
    map over v counts the degree of v. -/
theorem dartFiber_card {V : Type*} [Fintype V] [DecidableEq V] (G : FinGraph V)
    (v : V) :
    ((Finset.univ : Finset (Dart G)).filter (fun d => d.1.1 = v)).card =
      (G.neighbors v).card := by
  classical
  apply Finset.card_bij (fun d _ => d.1.2)
  · intro d hd
    simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hd
    apply FinGraph.mem_neighbors.mpr
    rw [← hd]
    exact d.2
  · intro d₁ hd₁ d₂ hd₂ h
    simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hd₁ hd₂
    exact Subtype.ext (Prod.ext (hd₁.trans hd₂.symm) h)
  · intro w hw
    refine ⟨⟨(v, w), FinGraph.mem_neighbors.mp hw⟩, ?_, rfl⟩
    exact Finset.mem_filter.mpr ⟨Finset.mem_univ _, rfl⟩

/-- THE CEILING, as a theorem about rotation systems: K5 carries no
    planar system. Its twenty darts make ten edges, and ten is more
    than the bound allows on five vertices. -/
theorem no_planar_K5 (R : RotSys (completeGraph (Fin 5)))
    (hrot : ∀ d, R.rot d ≠ d) : ¬ IsPlanar R := by
  intro hpl
  have hbound := planar_edge_bound R hrot hpl
  have hcard : Fintype.card (Dart (completeGraph (Fin 5))) = 20 := by
    classical
    have hfiber : ∀ v : Fin 5,
        ((Finset.univ : Finset (Dart (completeGraph (Fin 5)))).filter
          (fun d => d.1.1 = v)).card = 4 := by
      intro v
      rw [dartFiber_card]
      have hnb : ∀ w : Fin 5,
          w ∈ (completeGraph (Fin 5)).neighbors v ↔ v ≠ w :=
        fun w => FinGraph.mem_neighbors
      have herase : (completeGraph (Fin 5)).neighbors v = Finset.univ.erase v := by
        ext w
        simp [hnb w, Finset.mem_erase, ne_comm]
      rw [herase, Finset.card_erase_of_mem (Finset.mem_univ v), Finset.card_univ,
        Fintype.card_fin]
    have hsum := Finset.card_eq_sum_card_fiberwise
      (s := (Finset.univ : Finset (Dart (completeGraph (Fin 5)))))
      (t := (Finset.univ : Finset (Fin 5)))
      (f := fun d : Dart (completeGraph (Fin 5)) => d.1.1)
      (by intro d _; exact Finset.mem_univ _)
    rw [Finset.card_univ] at hsum
    rw [hsum, Finset.sum_congr rfl (fun v _ => hfiber v)]
    simp [Finset.sum_const, Finset.card_univ, Fintype.card_fin, Nat.nsmul_eq_mul]
  have hE : (edgeFinset (completeGraph (Fin 5))).card = 10 := by
    have h2 := card_dart_eq_two_mul_edges (completeGraph (Fin 5))
    omega
  rw [hE] at hbound
  simp at hbound

/-- Consecutive adjacency along a list, defined in-house. -/
inductive AdjChain {V : Type*} (G : FinGraph V) : List V → Prop

  | nil : AdjChain G []

  | singleton (x : V) : AdjChain G [x]

  | cons {x y : V} {l : List V} (h : G.Adj x y) (hc : AdjChain G (y :: l)) :
      AdjChain G (x :: y :: l)

/-- A chain stays a chain on any prefix. -/
theorem AdjChain.prefix {V : Type*} {G : FinGraph V} :
    ∀ {l₁ l₂ : List V}, AdjChain G (l₁ ++ l₂) → AdjChain G l₁ := by
  intro l₁
  induction l₁ with
  | nil => intro _ _; exact AdjChain.nil
  | cons a l₁ ih =>
    intro l₂ h
    cases l₁ with
    | nil => exact AdjChain.singleton a
    | cons b l₁ =>
      cases h with
      | cons h1 h2 => exact AdjChain.cons h1 (ih h2)

/-- A chain extends by one more step at its end. -/
theorem AdjChain.snoc {V : Type*} {G : FinGraph V} {y z : V} :
    ∀ {l : List V}, AdjChain G l → l.getLast? = some y → G.Adj y z →
      AdjChain G (l ++ [z]) := by
  intro l
  induction l with
  | nil => intro _ hlast; simp at hlast
  | cons a l ih =>
    intro h hlast hstep
    cases l with
    | nil =>
      have hay : a = y := Option.some.inj (by simpa using hlast)
      subst hay
      exact AdjChain.cons hstep (AdjChain.singleton z)
    | cons b l =>
      cases h with
      | cons h1 h2 => exact AdjChain.cons h1 (ih h2 hlast hstep)

/-- Splitting a list at the first occurrence of an element. -/
theorem List.split_at_first {V : Type*} [DecidableEq V] (l : List V) (z : V)
    (hz : z ∈ l) : ∃ l₁ l₂, l = l₁ ++ z :: l₂ ∧ z ∉ l₁ := by
  induction l with
  | nil => simp at hz
  | cons a l ih =>
    by_cases ha : a = z
    · exact ⟨[], l, by simp [ha]⟩
    · have hz' : z ∈ l := by
        have h2 := hz
        simp only [List.mem_cons] at h2
        exact h2.resolve_left (fun h => ha h.symm)
      obtain ⟨l₁, l₂, hl, hz1⟩ := ih hz'
      exact ⟨a :: l₁, l₂, by rw [hl]; rfl,
        by simp only [List.mem_cons]; exact fun h => h.elim (fun h1 => ha h1.symm) hz1⟩

/-- A simple Kempe path: the list form of a Kempe chain — distinct
    vertices, consecutive vertices adjacent, every vertex coloured
    `a` or `b`, every vertex in `T` except possibly the head. -/
def IsKempePath {V : Type*} (G : FinGraph V) (T : Finset V) (c : V → Fin 4)
    (a b : Fin 4) (x y : V) (l : List V) : Prop :=
  l.head? = some x ∧ l.getLast? = some y ∧ l.Nodup ∧
    (∀ z ∈ l, z ∈ T ∨ z = x) ∧ (∀ z ∈ l, c z = a ∨ c z = b) ∧
    AdjChain G l

/-- PATH EXTRACTION. Every Kempe reachability is realized by a
    simple Kempe path. -/
theorem kempeReach_path {V : Type*} [DecidableEq V] (G : FinGraph V) (T : Finset V)
    (c : V → Fin 4) {a b : Fin 4} {x y : V} (h : KempeReach G T c a b x y) :
    ∃ l, IsKempePath G T c a b x y l := by
  induction h with
  | refl hx =>
    exact ⟨[x], rfl, rfl, by simp,
      fun z hz => by simp at hz; exact Or.inr hz,
      fun z hz => by simp at hz; rw [hz]; exact hx, AdjChain.singleton x⟩
  | step h hzT hadj hz ih =>
    rename_i y z
    obtain ⟨l, hhead, hlast, hnodup, hmem, hcol, hchain⟩ := ih
    by_cases hzmem : z ∈ l
    · -- The new vertex already occurs: truncate at its first occurrence.
      obtain ⟨l₁, l₂, hl, hz1⟩ := List.split_at_first l z hzmem
      have hnd : (l₁ ++ z :: l₂).Nodup := hl ▸ hnodup
      have hsub : ∀ w ∈ l₁ ++ [z], w ∈ l := by
        intro w hw
        rw [List.mem_append] at hw
        rcases hw with h1 | h2
        · exact hl ▸ List.mem_append_left _ h1
        · simp at h2; exact h2 ▸ hzmem
      refine ⟨l₁ ++ [z], ?_, by simp, ?_, fun w hw => hmem w (hsub w hw),
        fun w hw => hcol w (hsub w hw), ?_⟩
      · cases l₁ with
        | nil =>
          rw [hl] at hhead
          have hzx : z = x := by simpa using hhead
          simp [hzx]
        | cons a' l₁ =>
          rw [hl] at hhead
          exact hhead
      · exact List.nodup_append.mpr ⟨(List.nodup_append.mp hnd).1,
          List.nodup_singleton _, (by
            intro w hw u hu hwu
            have huz : u = z := List.mem_singleton.mp hu
            subst huz; subst hwu; exact hz1 hw)⟩
      · have hpre : AdjChain G (l₁ ++ z :: l₂) := hl ▸ hchain
        have hpre2 : AdjChain G ((l₁ ++ [z]) ++ l₂) := by
          rw [List.append_assoc]; exact hpre
        exact hpre2.prefix (l₂ := l₂)
    · -- The new vertex is fresh: append it.
      refine ⟨l ++ [z], ?_, ?_, ?_, ?_, ?_, hchain.snoc hlast hadj⟩
      · cases l with
        | nil => simp at hhead
        | cons a' l => exact hhead
      · simp [List.getLast?_append, hlast]
      · exact List.nodup_append.mpr ⟨hnodup, List.nodup_singleton _,
          (by
            intro w hw u hu hwu
            have huz : u = z := List.mem_singleton.mp hu
            subst huz; subst hwu; exact hzmem hw)⟩
      · intro w hw
        rw [List.mem_append] at hw
        rcases hw with h1 | h2
        · exact hmem w h1
        · simp at h2; exact Or.inl (h2 ▸ hzT)
      · intro w hw
        rw [List.mem_append] at hw
        rcases hw with h1 | h2
        · exact hcol w h1
        · simp at h2; exact h2 ▸ hz

/-- The graph with the single edge `a—b` removed. -/
def FinGraph.deleteEdge {V : Type*} (G : FinGraph V) (a b : V) : FinGraph V where
  Adj u w := G.Adj u w ∧ ¬ ((u = a ∧ w = b) ∨ (u = b ∧ w = a))
  symm := fun u v h => ⟨G.symm u v h.1, fun hc => h.2
    (hc.elim (fun hh => Or.inr ⟨hh.2, hh.1⟩) (fun hh => Or.inl ⟨hh.2, hh.1⟩))⟩
  irrefl := fun v h => G.irrefl v h.1

/-- A dart of the edge-deleted graph is a dart of the ambient graph. -/
def dartIncl {V : Type*} {G : FinGraph V} {a b : V} :
    Dart (G.deleteEdge a b) → Dart G := fun d => ⟨d.1, d.2.1⟩

theorem dartIncl_injective {V : Type*} {G : FinGraph V} {a b : V} :
    Function.Injective (dartIncl (G := G) (a := a) (b := b)) :=
  fun d₁ d₂ h => Subtype.ext (congrArg (fun d : Dart G => d.1) h)
open Classical in

noncomputable def delRotPair {V : Type*} [Fintype V] {G : FinGraph V} (R : RotSys G)
    (a b : V) (d : Dart (G.deleteEdge a b)) : V × V :=
  if (R.rot (dartIncl d)).1 = (a, b) ∨ (R.rot (dartIncl d)).1 = (b, a)
    then (R.rot (R.rot (dartIncl d))).1
    else (R.rot (dartIncl d)).1

theorem delRotPair_adj {V : Type*} [Fintype V] {G : FinGraph V} (R : RotSys G)
    {a b : V} (hab : a ≠ b) (d : Dart (G.deleteEdge a b)) :
    (G.deleteEdge a b).Adj (delRotPair R a b d).1 (delRotPair R a b d).2 := by
  unfold delRotPair
  by_cases h : (R.rot (dartIncl d)).1 = (a, b) ∨ (R.rot (dartIncl d)).1 = (b, a)
  · rw [if_pos h]
    set δ := R.rot (dartIncl d) with hδ
    refine ⟨(R.rot δ).2, ?_⟩
    intro hc
    rcases hc with ⟨hc1, hc2⟩ | ⟨hc1, hc2⟩
    · rcases h with h1 | h1
      · -- (rot δ).1 = (a, b) and δ.1 = (a, b): rot fixes δ, hence
        -- dartIncl d = δ — but d is not the deleted dart.
        have hrot : R.rot δ = δ := Subtype.ext (Prod.ext
          (hc1.trans (congrArg Prod.fst h1).symm)
          (hc2.trans (congrArg Prod.snd h1).symm))
        have hdd : dartIncl d = δ := by
          rw [hδ] at hrot
          have h3 : R.rot (dartIncl d) = dartIncl d := Equiv.injective R.rot hrot
          exact h3.symm.trans hδ.symm
        apply d.2.2
        have hp : (dartIncl d).1 = (a, b) := hdd ▸ h1
        exact Or.inl ⟨congrArg Prod.fst hp, congrArg Prod.snd hp⟩
      · have ht : (R.rot δ).1.1 = δ.1.1 := R.rot_tail δ
        rw [h1] at ht
        simp only [Prod.fst] at ht
        rw [ht] at hc1
        exact hab hc1.symm
    · rcases h with h1 | h1
      · have ht : (R.rot δ).1.1 = δ.1.1 := R.rot_tail δ
        rw [h1] at ht
        simp only [Prod.fst] at ht
        rw [ht] at hc1
        exact hab hc1
      · have hrot : R.rot δ = δ := Subtype.ext (Prod.ext
          (hc1.trans (congrArg Prod.fst h1).symm)
          (hc2.trans (congrArg Prod.snd h1).symm))
        have hdd : dartIncl d = δ := by
          rw [hδ] at hrot
          have h3 : R.rot (dartIncl d) = dartIncl d := Equiv.injective R.rot hrot
          exact h3.symm.trans hδ.symm
        apply d.2.2
        have hp : (dartIncl d).1 = (b, a) := hdd ▸ h1
        exact Or.inr ⟨congrArg Prod.fst hp, congrArg Prod.snd hp⟩
  · rw [if_neg h]
    exact ⟨(R.rot (dartIncl d)).2, fun hc => h
      (hc.elim (fun hh => Or.inl (Prod.ext hh.1 hh.2))
        (fun hh => Or.inr (Prod.ext hh.1 hh.2)))⟩
open Classical in

noncomputable def delRotFun {V : Type*} [Fintype V] {G : FinGraph V} (R : RotSys G)
    {a b : V} (hab : a ≠ b) (d : Dart (G.deleteEdge a b)) :
    Dart (G.deleteEdge a b) :=
  ⟨delRotPair R a b d, delRotPair_adj R hab d⟩
open Classical in

noncomputable def delRotInvPair {V : Type*} [Fintype V] {G : FinGraph V} (R : RotSys G)
    (a b : V) (d : Dart (G.deleteEdge a b)) : V × V :=
  if (R.rot.symm (dartIncl d)).1 = (a, b) ∨ (R.rot.symm (dartIncl d)).1 = (b, a)
    then (R.rot.symm (R.rot.symm (dartIncl d))).1
    else (R.rot.symm (dartIncl d)).1

theorem delRotInvPair_adj {V : Type*} [Fintype V] {G : FinGraph V} (R : RotSys G)
    {a b : V} (hab : a ≠ b) (d : Dart (G.deleteEdge a b)) :
    (G.deleteEdge a b).Adj (delRotInvPair R a b d).1 (delRotInvPair R a b d).2 := by
  have htail : ∀ x : Dart G, (R.rot.symm x).1.1 = x.1.1 := by
    intro x
    have h := R.rot_tail (R.rot.symm x)
    rw [Equiv.apply_symm_apply] at h
    exact h.symm
  unfold delRotInvPair
  by_cases h : (R.rot.symm (dartIncl d)).1 = (a, b) ∨
      (R.rot.symm (dartIncl d)).1 = (b, a)
  · rw [if_pos h]
    set δ := R.rot.symm (dartIncl d) with hδ
    refine ⟨(R.rot.symm δ).2, ?_⟩
    intro hc
    rcases hc with ⟨hc1, hc2⟩ | ⟨hc1, hc2⟩
    · rcases h with h1 | h1
      · have hrot : R.rot.symm δ = δ := Subtype.ext (Prod.ext
          (hc1.trans (congrArg Prod.fst h1).symm)
          (hc2.trans (congrArg Prod.snd h1).symm))
        have hdd : dartIncl d = δ := by
          rw [hδ] at hrot
          have h3 : R.rot.symm (dartIncl d) = dartIncl d :=
            Equiv.injective R.rot.symm hrot
          exact h3.symm.trans hδ.symm
        apply d.2.2
        have hp : (dartIncl d).1 = (a, b) := hdd ▸ h1
        exact Or.inl ⟨congrArg Prod.fst hp, congrArg Prod.snd hp⟩
      · have ht : (R.rot.symm δ).1.1 = δ.1.1 := htail δ
        rw [h1] at ht
        simp only [Prod.fst] at ht
        rw [ht] at hc1
        exact hab hc1.symm
    · rcases h with h1 | h1
      · have ht : (R.rot.symm δ).1.1 = δ.1.1 := htail δ
        rw [h1] at ht
        simp only [Prod.fst] at ht
        rw [ht] at hc1
        exact hab hc1
      · have hrot : R.rot.symm δ = δ := Subtype.ext (Prod.ext
          (hc1.trans (congrArg Prod.fst h1).symm)
          (hc2.trans (congrArg Prod.snd h1).symm))
        have hdd : dartIncl d = δ := by
          rw [hδ] at hrot
          have h3 : R.rot.symm (dartIncl d) = dartIncl d :=
            Equiv.injective R.rot.symm hrot
          exact h3.symm.trans hδ.symm
        apply d.2.2
        have hp : (dartIncl d).1 = (b, a) := hdd ▸ h1
        exact Or.inr ⟨congrArg Prod.fst hp, congrArg Prod.snd hp⟩
  · rw [if_neg h]
    exact ⟨(R.rot.symm (dartIncl d)).2, fun hc => h
      (hc.elim (fun hh => Or.inl (Prod.ext hh.1 hh.2))
        (fun hh => Or.inr (Prod.ext hh.1 hh.2)))⟩
open Classical in

noncomputable def delRotInvFun {V : Type*} [Fintype V] {G : FinGraph V} (R : RotSys G)
    {a b : V} (hab : a ≠ b) (d : Dart (G.deleteEdge a b)) :
    Dart (G.deleteEdge a b) :=
  ⟨delRotInvPair R a b d, delRotInvPair_adj R hab d⟩

/-- The inclusion of the deleted rotation's value, skipping case. -/
theorem dartIncl_delRotFun_of_del {V : Type*} [Fintype V] {G : FinGraph V} (R : RotSys G)
    {a b : V} (hab : a ≠ b) (d : Dart (G.deleteEdge a b))
    (h : (R.rot (dartIncl d)).1 = (a, b) ∨ (R.rot (dartIncl d)).1 = (b, a)) :
    dartIncl (delRotFun R hab d) = R.rot (R.rot (dartIncl d)) := by
  apply Subtype.ext
  show (delRotPair R a b d) = (R.rot (R.rot (dartIncl d))).1
  unfold delRotPair
  rw [if_pos h]

/-- The inclusion of the deleted rotation's value, direct case. -/
theorem dartIncl_delRotFun_of_not_del {V : Type*} [Fintype V] {G : FinGraph V}
    (R : RotSys G) {a b : V} (hab : a ≠ b) (d : Dart (G.deleteEdge a b))
    (h : ¬ ((R.rot (dartIncl d)).1 = (a, b) ∨ (R.rot (dartIncl d)).1 = (b, a))) :
    dartIncl (delRotFun R hab d) = R.rot (dartIncl d) := by
  apply Subtype.ext
  show (delRotPair R a b d) = (R.rot (dartIncl d)).1
  unfold delRotPair
  rw [if_neg h]

/-- The inclusion of the inverse deleted rotation's value, skipping case. -/
theorem dartIncl_delRotInvFun_of_del {V : Type*} [Fintype V] {G : FinGraph V}
    (R : RotSys G) {a b : V} (hab : a ≠ b) (d : Dart (G.deleteEdge a b))
    (h : (R.rot.symm (dartIncl d)).1 = (a, b) ∨
      (R.rot.symm (dartIncl d)).1 = (b, a)) :
    dartIncl (delRotInvFun R hab d) = R.rot.symm (R.rot.symm (dartIncl d)) := by
  apply Subtype.ext
  show (delRotInvPair R a b d) = (R.rot.symm (R.rot.symm (dartIncl d))).1
  unfold delRotInvPair
  rw [if_pos h]

/-- The inclusion of the inverse deleted rotation's value, direct case. -/
theorem dartIncl_delRotInvFun_of_not_del {V : Type*} [Fintype V] {G : FinGraph V}
    (R : RotSys G) {a b : V} (hab : a ≠ b) (d : Dart (G.deleteEdge a b))
    (h : ¬ ((R.rot.symm (dartIncl d)).1 = (a, b) ∨
      (R.rot.symm (dartIncl d)).1 = (b, a))) :
    dartIncl (delRotInvFun R hab d) = R.rot.symm (dartIncl d) := by
  apply Subtype.ext
  show (delRotInvPair R a b d) = (R.rot.symm (dartIncl d)).1
  unfold delRotInvPair
  rw [if_neg h]

/-- The two deleted rotations are mutually inverse. -/
theorem delRot_inv_comp {V : Type*} [Fintype V] {G : FinGraph V} (R : RotSys G)
    {a b : V} (hab : a ≠ b) (d : Dart (G.deleteEdge a b)) :
    delRotInvFun R hab (delRotFun R hab d) = d := by
  apply Subtype.ext
  show (delRotInvPair R a b (delRotFun R hab d)) = d.1
  by_cases h : (R.rot (dartIncl d)).1 = (a, b) ∨ (R.rot (dartIncl d)).1 = (b, a)
  · -- The forward step skipped: the backward step skips back.
    have hincl : dartIncl (delRotFun R hab d) = R.rot (R.rot (dartIncl d)) :=
      dartIncl_delRotFun_of_del R hab d h
    have hcond : (R.rot.symm (dartIncl (delRotFun R hab d))).1 = (a, b) ∨
        (R.rot.symm (dartIncl (delRotFun R hab d))).1 = (b, a) := by
      rw [hincl, Equiv.symm_apply_apply]
      exact h
    unfold delRotInvPair
    rw [if_pos hcond, hincl]
    have h2 : R.rot.symm (R.rot.symm (R.rot (R.rot (dartIncl d)))) = dartIncl d := by
      rw [Equiv.symm_apply_apply, Equiv.symm_apply_apply]
    rw [h2]
    rfl
  · have hincl : dartIncl (delRotFun R hab d) = R.rot (dartIncl d) :=
      dartIncl_delRotFun_of_not_del R hab d h
    have hcond : ¬ ((R.rot.symm (dartIncl (delRotFun R hab d))).1 = (a, b) ∨
        (R.rot.symm (dartIncl (delRotFun R hab d))).1 = (b, a)) := by
      rw [hincl, Equiv.symm_apply_apply]
      intro hc
      apply d.2.2
      rcases hc with hc | hc
      · exact Or.inl ⟨congrArg Prod.fst hc, congrArg Prod.snd hc⟩
      · exact Or.inr ⟨congrArg Prod.fst hc, congrArg Prod.snd hc⟩
    unfold delRotInvPair
    rw [if_neg hcond, hincl, Equiv.symm_apply_apply]
    rfl

/-- The two deleted rotations are mutually inverse (other order). -/
theorem delRot_comp_inv {V : Type*} [Fintype V] {G : FinGraph V} (R : RotSys G)
    {a b : V} (hab : a ≠ b) (d : Dart (G.deleteEdge a b)) :
    delRotFun R hab (delRotInvFun R hab d) = d := by
  apply Subtype.ext
  show (delRotPair R a b (delRotInvFun R hab d)) = d.1
  by_cases h : (R.rot.symm (dartIncl d)).1 = (a, b) ∨
    (R.rot.symm (dartIncl d)).1 = (b, a)
  · have hincl : dartIncl (delRotInvFun R hab d) =
        R.rot.symm (R.rot.symm (dartIncl d)) :=
      dartIncl_delRotInvFun_of_del R hab d h
    have hcond : (R.rot (dartIncl (delRotInvFun R hab d))).1 = (a, b) ∨
        (R.rot (dartIncl (delRotInvFun R hab d))).1 = (b, a) := by
      rw [hincl, Equiv.apply_symm_apply]
      exact h
    unfold delRotPair
    rw [if_pos hcond, hincl]
    have h2 : R.rot (R.rot (R.rot.symm (R.rot.symm (dartIncl d)))) = dartIncl d := by
      rw [Equiv.apply_symm_apply, Equiv.apply_symm_apply]
    rw [h2]
    rfl
  · have hincl : dartIncl (delRotInvFun R hab d) = R.rot.symm (dartIncl d) :=
      dartIncl_delRotInvFun_of_not_del R hab d h
    have hcond : ¬ ((R.rot (dartIncl (delRotInvFun R hab d))).1 = (a, b) ∨
        (R.rot (dartIncl (delRotInvFun R hab d))).1 = (b, a)) := by
      rw [hincl, Equiv.apply_symm_apply]
      intro hc
      apply d.2.2
      rcases hc with hc | hc
      · exact Or.inl ⟨congrArg Prod.fst hc, congrArg Prod.snd hc⟩
      · exact Or.inr ⟨congrArg Prod.fst hc, congrArg Prod.snd hc⟩
    unfold delRotPair
    rw [if_neg hcond, hincl, Equiv.apply_symm_apply]
    rfl

/-- The deleted rotation, as a permutation of the smaller dart set. -/
noncomputable def delRotPerm {V : Type*} [Fintype V] {G : FinGraph V} (R : RotSys G)
    {a b : V} (hab : a ≠ b) : Equiv.Perm (Dart (G.deleteEdge a b)) where
  toFun := delRotFun R hab
  invFun := delRotInvFun R hab
  left_inv := delRot_inv_comp R hab
  right_inv := delRot_comp_inv R hab

theorem delRotPerm_apply {V : Type*} [Fintype V] {G : FinGraph V} (R : RotSys G)
    {a b : V} (hab : a ≠ b) (d : Dart (G.deleteEdge a b)) :
    delRotPerm R hab d = delRotFun R hab d := rfl

/-- REACHABILITY IN THE DELETED SYSTEM. Ambient rotation iterates
    that land on a surviving dart are realized by deleted-rotation
    iterates: the deleted rotation skips exactly the deleted dart,
    so it advances one or two ambient steps at a time and hits every
    surviving iterate. -/
theorem delRotPerm_reach {V : Type*} [Fintype V] {G : FinGraph V} (R : RotSys G)
    {a b : V} (hab : a ≠ b) (e₂ : Dart (G.deleteEdge a b)) :
    ∀ (j : ℕ) (e : Dart (G.deleteEdge a b)),
      (R.rot ^ j) (dartIncl e) = dartIncl e₂ →
        ∃ m, (delRotPerm R hab ^ m) e = e₂ := by
  intro j
  induction j using Nat.strong_induction_on with
  | _ j ih =>
    intro e hj
    by_cases hj0 : j = 0
    · subst hj0
      simp only [pow_zero, Equiv.Perm.coe_one, id_eq] at hj
      exact ⟨0, by simp [dartIncl_injective hj]⟩
    · have hj1 : (R.rot ^ j) (dartIncl e) =
          (R.rot ^ (j - 1)) (R.rot (dartIncl e)) := by
        conv_lhs => rw [← Nat.sub_add_cancel (Nat.pos_of_ne_zero hj0)]
        rw [pow_succ, Equiv.Perm.mul_apply]
      rw [hj1] at hj
      by_cases hδdel : (R.rot (dartIncl e)).1 = (a, b) ∨
          (R.rot (dartIncl e)).1 = (b, a)
      · -- The next ambient dart is deleted: the deleted rotation
        -- jumps it; the remaining distance drops by two.
        by_cases hj1' : j = 1
        · subst hj1'
          simp only [Nat.reduceSub, pow_zero, Equiv.Perm.coe_one, id_eq] at hj
          exfalso
          apply e₂.2.2
          have hp : (R.rot (dartIncl e)).1 = e₂.1 := congrArg Subtype.val hj
          rcases hδdel with h1 | h1
          · rw [h1] at hp
            exact Or.inl ⟨(congrArg Prod.fst hp).symm, (congrArg Prod.snd hp).symm⟩
          · rw [h1] at hp
            exact Or.inr ⟨(congrArg Prod.fst hp).symm, (congrArg Prod.snd hp).symm⟩
        · have hdist : (R.rot ^ (j - 2)) (dartIncl (delRotFun R hab e)) =
              dartIncl e₂ := by
            rw [dartIncl_delRotFun_of_del R hab e hδdel]
            have hstep : (R.rot ^ (j - 2)) (R.rot (R.rot (dartIncl e))) =
                (R.rot ^ (j - 1)) (R.rot (dartIncl e)) := by
              have hj2 : j - 1 = (j - 2) + 1 := by omega
              rw [hj2, pow_succ, Equiv.Perm.mul_apply]
            rw [hstep]
            exact hj
          obtain ⟨m, hm⟩ := ih (j - 2) (by omega) (delRotFun R hab e) hdist
          refine ⟨m + 1, ?_⟩
          rw [pow_succ, Equiv.Perm.mul_apply, delRotPerm_apply]
          exact hm
      · -- The next ambient dart survives: one deleted step matches it.
        have hδ' : (G.deleteEdge a b).Adj (R.rot (dartIncl e)).1.1
            (R.rot (dartIncl e)).1.2 := ⟨(R.rot (dartIncl e)).2, fun hc => hδdel
          (hc.elim (fun hh => Or.inl (Prod.ext hh.1 hh.2))
            (fun hh => Or.inr (Prod.ext hh.1 hh.2)))⟩
        set δ' : Dart (G.deleteEdge a b) := ⟨(R.rot (dartIncl e)).1, hδ'⟩ with hδ'def
        have hincl : dartIncl δ' = R.rot (dartIncl e) := Subtype.ext rfl
        have hstep : delRotFun R hab e = δ' := by
          apply Subtype.ext
          show (delRotPair R a b e) = (R.rot (dartIncl e)).1
          unfold delRotPair
          rw [if_neg hδdel]
        obtain ⟨m, hm⟩ := ih (j - 1) (by omega) δ' (by rw [hincl]; exact hj)
        refine ⟨m + 1, ?_⟩
        rw [pow_succ, Equiv.Perm.mul_apply, delRotPerm_apply, hstep]
        exact hm

/-- THE DELETED SYSTEM. A rotation system minus one edge is a
    rotation system. -/
noncomputable def delRotSys {V : Type*} [Fintype V] {G : FinGraph V} (R : RotSys G)
    {a b : V} (hab : a ≠ b) : RotSys (G.deleteEdge a b) where
  rot := delRotPerm R hab
  rot_tail := by
    intro d
    show (delRotPair R a b d).1 = d.1.1
    unfold delRotPair
    by_cases h : (R.rot (dartIncl d)).1 = (a, b) ∨ (R.rot (dartIncl d)).1 = (b, a)
    · rw [if_pos h]
      exact (R.rot_tail _).trans (R.rot_tail _)
    · rw [if_neg h]
      exact R.rot_tail _
  rot_cycles := by
    intro d₁ d₂ ht
    have ht' : (dartIncl d₁).1.1 = (dartIncl d₂).1.1 := ht
    obtain ⟨k, hk⟩ := R.rot_cycles (dartIncl d₁) (dartIncl d₂) ht'
    exact delRotPerm_reach R hab d₂ k d₁ hk

/-- The surviving darts of the deletion: all but the two deleted. -/
def SurvDart {V : Type*} (G : FinGraph V) (a b : V) :=
  {z : Dart G // z.1 ≠ (a, b) ∧ z.1 ≠ (b, a)}

/-- Stepping along a permutation and back along its inverse returns. -/
theorem pow_apply_inv_pow {α : Type*} (ψ : Equiv.Perm α) (n : ℕ) (z : α) :
    (ψ ^ n) ((ψ⁻¹ ^ n) z) = z := by
  have h : (ψ⁻¹ ^ n) = (ψ ^ n)⁻¹ := inv_pow ψ n
  rw [h]
  exact Equiv.apply_symm_apply (ψ ^ n) z

/-- Stepping partway back along the inverse. -/
theorem pow_apply_inv_pow_sub {α : Type*} (ψ : Equiv.Perm α) {k j : ℕ}
    (h : k ≤ j) (z : α) :
    (ψ ^ k) ((ψ⁻¹ ^ j) z) = (ψ⁻¹ ^ (j - k)) z := by
  have h1 : (ψ⁻¹ ^ j) z = (ψ⁻¹ ^ (j - k)) ((ψ⁻¹ ^ k) z) := by
    rw [← Equiv.Perm.mul_apply, ← pow_add, Nat.sub_add_cancel h]
  rw [h1]
  have hcomm : (ψ ^ k) * (ψ⁻¹ ^ (j - k)) = (ψ⁻¹ ^ (j - k)) * (ψ ^ k) :=
    (((Commute.refl ψ).inv_right).pow_left k).pow_right (j - k) |>.eq
  have h2 : (ψ ^ k) ((ψ⁻¹ ^ (j - k)) ((ψ⁻¹ ^ k) z)) =
      (ψ⁻¹ ^ (j - k)) ((ψ ^ k) ((ψ⁻¹ ^ k) z)) := by
    have e := congrArg (fun σ : Equiv.Perm α => σ ((ψ⁻¹ ^ k) z)) hcomm
    rwa [Equiv.Perm.mul_apply, Equiv.Perm.mul_apply] at e
  rw [pow_apply_inv_pow] at h2
  exact h2

/-- The skip distance: the least positive number of steps along `ψ`
    from a surviving dart that lands on a survivor again. The period
    of `ψ` always works (it returns to the start), so the least such
    distance exists. -/
noncomputable def skipK {V : Type*} [Fintype V] [DecidableEq V] {G : FinGraph V}
    (ψ : Equiv.Perm (Dart G)) (a b : V) (x : SurvDart G a b) : ℕ :=
  Nat.find (⟨orderOf ψ, orderOf_pos ψ,
    by rw [pow_orderOf_eq_one]; exact x.2⟩ :
    ∃ m, 0 < m ∧ (ψ ^ m) x.1 ∈ {z : Dart G | z.1 ≠ (a, b) ∧ z.1 ≠ (b, a)})

theorem skipK_spec {V : Type*} [Fintype V] [DecidableEq V] {G : FinGraph V}
    (ψ : Equiv.Perm (Dart G)) (a b : V) (x : SurvDart G a b) :
    0 < skipK ψ a b x ∧ ((ψ ^ skipK ψ a b x) x.1).1 ≠ (a, b) ∧
      ((ψ ^ skipK ψ a b x) x.1).1 ≠ (b, a) := by
  have h := Nat.find_spec (⟨orderOf ψ, orderOf_pos ψ,
    by rw [pow_orderOf_eq_one]; exact x.2⟩ :
    ∃ m, 0 < m ∧ (ψ ^ m) x.1 ∈ {z : Dart G | z.1 ≠ (a, b) ∧ z.1 ≠ (b, a)})
  exact ⟨h.1, h.2.1, h.2.2⟩

theorem skipK_min {V : Type*} [Fintype V] [DecidableEq V] {G : FinGraph V}
    (ψ : Equiv.Perm (Dart G)) (a b : V) (x : SurvDart G a b) {i : ℕ}
    (hi : 0 < i) (hik : i < skipK ψ a b x) :
    ((ψ ^ i) x.1).1 = (a, b) ∨ ((ψ ^ i) x.1).1 = (b, a) := by
  by_contra hc
  push_neg at hc
  have hle : skipK ψ a b x ≤ i := Nat.find_min' (⟨orderOf ψ, orderOf_pos ψ,
    by rw [pow_orderOf_eq_one]; exact x.2⟩ :
    ∃ m, 0 < m ∧ (ψ ^ m) x.1 ∈ {z : Dart G | z.1 ≠ (a, b) ∧ z.1 ≠ (b, a)})
    ⟨hi, hc.1, hc.2⟩
  omega

/-- The skip function: jump from a survivor to the next survivor
    along `ψ`. -/
noncomputable def skipFun {V : Type*} [Fintype V] [DecidableEq V] {G : FinGraph V}
    (ψ : Equiv.Perm (Dart G)) (a b : V) (x : SurvDart G a b) : SurvDart G a b :=
  ⟨(ψ ^ skipK ψ a b x) x.1, (skipK_spec ψ a b x).2⟩

/-- The skip of the inverse undoes the skip. -/
theorem skipFun_inv_comp {V : Type*} [Fintype V] [DecidableEq V] {G : FinGraph V}
    (ψ : Equiv.Perm (Dart G)) (a b : V) (x : SurvDart G a b) :
    skipFun ψ a b (skipFun ψ⁻¹ a b x) = x := by
  set y := skipFun ψ⁻¹ a b x with hy
  set j := skipK ψ⁻¹ a b x with hj
  set k := skipK ψ a b y with hk
  have hjpos : 0 < j := (skipK_spec ψ⁻¹ a b x).1
  have hyv : y.1 = (ψ⁻¹ ^ j) x.1 := rfl
  -- k ≤ j: stepping j steps along ψ from y.1 returns to x.1, a survivor.
  have hkj : k ≤ j := by
    apply Nat.find_min' (⟨orderOf ψ, orderOf_pos ψ,
      by rw [pow_orderOf_eq_one]; exact y.2⟩ :
      ∃ m, 0 < m ∧ (ψ ^ m) y.1 ∈ {z : Dart G | z.1 ≠ (a, b) ∧ z.1 ≠ (b, a)})
    have hcomp : (ψ ^ j) y.1 = x.1 := by
      rw [hyv]; exact pow_apply_inv_pow ψ j x.1
    rw [hcomp]
    exact ⟨hjpos, x.2.1, x.2.2⟩
  -- j ≤ k: a shorter skip from y would land on a ψ⁻¹-skipped point.
  have hkpos : 0 < k := (skipK_spec ψ a b y).1
  have hjk : j ≤ k := by
    by_contra hlt
    push_neg at hlt
    have hspec := (skipK_spec ψ a b y).2
    have hcomp : (ψ ^ k) y.1 = (ψ⁻¹ ^ (j - k)) x.1 := by
      rw [hyv]; exact pow_apply_inv_pow_sub ψ hkj x.1
    have hmin := skipK_min ψ⁻¹ a b x (show 0 < j - k by omega)
      (show j - k < j by omega)
    rw [← hcomp] at hmin
    rcases hmin with h1 | h1
    · exact hspec.1 h1
    · exact hspec.2 h1
  have hkj2 : k = j := le_antisymm hkj hjk
  apply Subtype.ext
  show (ψ ^ k) y.1 = x.1
  rw [hyv, hkj2]
  exact pow_apply_inv_pow ψ j x.1

/-- The skip, as a permutation of the surviving darts. -/
noncomputable def skipPerm {V : Type*} [Fintype V] [DecidableEq V] {G : FinGraph V}
    (ψ : Equiv.Perm (Dart G)) (a b : V) : Equiv.Perm (SurvDart G a b) where
  toFun := skipFun ψ a b
  invFun := skipFun ψ⁻¹ a b
  left_inv := by
    intro x
    have h := skipFun_inv_comp ψ⁻¹ a b x
    simpa using h
  right_inv := skipFun_inv_comp ψ a b

/-- The skip distance is pinned by its two defining properties:
    it lands on a survivor, and every shorter positive distance
    lands on a deleted dart. -/
theorem skipK_eq {V : Type*} [Fintype V] [DecidableEq V] {G : FinGraph V}
    (ψ : Equiv.Perm (Dart G)) (a b : V) (x : SurvDart G a b) {m : ℕ}
    (hmpos : 0 < m)
    (hm : ((ψ ^ m) x.1).1 ≠ (a, b) ∧ ((ψ ^ m) x.1).1 ≠ (b, a))
    (hmin : ∀ i, 0 < i → i < m →
      ((ψ ^ i) x.1).1 = (a, b) ∨ ((ψ ^ i) x.1).1 = (b, a)) :
    skipK ψ a b x = m := by
  have hle : skipK ψ a b x ≤ m := Nat.find_min' (⟨orderOf ψ, orderOf_pos ψ,
    by rw [pow_orderOf_eq_one]; exact x.2⟩ :
    ∃ m, 0 < m ∧ (ψ ^ m) x.1 ∈ {z : Dart G | z.1 ≠ (a, b) ∧ z.1 ≠ (b, a)})
    ⟨hmpos, hm.1, hm.2⟩
  have hge : m ≤ skipK ψ a b x := by
    by_contra hlt
    push_neg at hlt
    have hspec := skipK_spec ψ a b x
    have hbad := hmin (skipK ψ a b x) hspec.1 hlt
    rcases hbad with h1 | h1
    · exact hspec.2.1 h1
    · exact hspec.2.2 h1
  exact le_antisymm hle hge

/-- The value of the skip: a positive power of `ψ`, landing on a
    survivor, with every shorter positive power on a deleted dart. -/
theorem skipFun_val {V : Type*} [Fintype V] [DecidableEq V] {G : FinGraph V}
    (ψ : Equiv.Perm (Dart G)) (a b : V) (x : SurvDart G a b) :
    (skipFun ψ a b x).1 = (ψ ^ skipK ψ a b x) x.1 := rfl

/-- Iterates of the skip are powers of the ambient permutation. -/
theorem skipFun_iter_val {V : Type*} [Fintype V] [DecidableEq V] {G : FinGraph V}
    (ψ : Equiv.Perm (Dart G)) (a b : V) (x : SurvDart G a b) :
    ∀ j : ℕ, ∃ K : ℕ, (((skipPerm ψ a b) ^ j) x).1 = (ψ ^ K) x.1 := by
  intro j
  induction j with
  | zero => exact ⟨0, rfl⟩
  | succ j ih =>
    obtain ⟨K, hK⟩ := ih
    refine ⟨skipK ψ a b (((skipPerm ψ a b) ^ j) x) + K, ?_⟩
    have hstep : (((skipPerm ψ a b) ^ (j + 1)) x).1 =
        (ψ ^ skipK ψ a b (((skipPerm ψ a b) ^ j) x)) (((skipPerm ψ a b) ^ j) x).1 := by
      rw [pow_succ', Equiv.Perm.mul_apply]
      rfl
    rw [hstep, hK, ← Equiv.Perm.mul_apply, ← pow_add]

/-- The skip's cycles are the ambient cycles with the deleted points
    removed: two survivors are skip-cyclic if and only if they are
    ambient-cyclic. -/
theorem sameCycle_skip_iff {V : Type*} [Fintype V] [DecidableEq V] {G : FinGraph V}
    (ψ : Equiv.Perm (Dart G)) (a b : V) (x y : SurvDart G a b) :
    Equiv.Perm.SameCycle (skipPerm ψ a b) x y ↔
      Equiv.Perm.SameCycle ψ x.1 y.1 := by
  constructor
  · intro h
    -- one direction of travel: a nonnegative skip power is an ambient power
    have step : ∀ (s t : SurvDart G a b) (k : ℤ), 0 ≤ k →
        ((skipPerm ψ a b) ^ k) s = t → Equiv.Perm.SameCycle ψ s.1 t.1 := by
      intro s t k hk0 hk
      obtain ⟨K, hK⟩ := skipFun_iter_val ψ a b s k.toNat
      have e1 : ((skipPerm ψ a b) ^ k.toNat) s = t := by
        have e0 : (skipPerm ψ a b) ^ k = (skipPerm ψ a b) ^ k.toNat := by
          rw [← zpow_natCast, Int.toNat_of_nonneg hk0]
        rwa [e0] at hk
      rw [e1] at hK
      exact ⟨(K : ℤ), by rw [zpow_natCast]; exact hK.symm⟩
    obtain ⟨k, hk⟩ := h
    by_cases hk0 : 0 ≤ k
    · exact step x y k hk0 hk
    · have hk' : ((skipPerm ψ a b) ^ (-k)) y = x := by
        rw [← hk, ← Equiv.Perm.mul_apply, ← zpow_add]
        simp
      exact (step y x (-k) (by omega) hk').symm
  · intro h
    -- key step: an ambient power from one survivor to another is a
    -- skip power — strong induction on the power, jumping survivor
    -- to survivor; the first skip is no longer than the power, since
    -- the target itself is a survivor met along the way.
    have key : ∀ (s : SurvDart G a b) (m : ℕ) (z : SurvDart G a b),
        (ψ ^ m) s.1 = z.1 → ∃ j, ((skipPerm ψ a b) ^ j) s = z := by
      intro s m
      induction m using Nat.strong_induction_on generalizing s with
      | _ m ih =>
        intro z hz
        by_cases hm0 : m = 0
        · subst hm0
          simp only [pow_zero, Equiv.Perm.coe_one, id_eq] at hz
          refine ⟨0, ?_⟩
          simp only [pow_zero, Equiv.Perm.coe_one, id_eq]
          exact Subtype.ext hz
        · set w := skipFun ψ a b s with hw
          set k := skipK ψ a b s with hk
          have hkpos : 0 < k := (skipK_spec ψ a b s).1
          have hkm : k ≤ m := by
            by_contra hlt
            push_neg at hlt
            have hbad := skipK_min ψ a b s (show 0 < m by omega) hlt
            rw [hz] at hbad
            rcases hbad with h1 | h1
            · exact z.2.1 h1
            · exact z.2.2 h1
          by_cases hkm' : k = m
          · refine ⟨1, ?_⟩
            have e1 : ((skipPerm ψ a b) ^ 1) s = w := by
              rw [pow_one]
              rfl
            rw [e1]
            apply Subtype.ext
            show (ψ ^ k) s.1 = z.1
            rw [hkm']
            exact hz
          · have hdist : (ψ ^ (m - k)) w.1 = z.1 := by
              have e1 : (ψ ^ (m - k)) ((ψ ^ k) s.1) = (ψ ^ m) s.1 := by
                rw [← Equiv.Perm.mul_apply, ← pow_add, Nat.sub_add_cancel hkm]
              have e2 : w.1 = (ψ ^ k) s.1 := rfl
              rw [e2, e1]
              exact hz
            obtain ⟨j, hj⟩ := ih (m - k) (by omega) w z hdist
            refine ⟨j + 1, ?_⟩
            have e3 : ((skipPerm ψ a b) ^ (j + 1)) s =
                ((skipPerm ψ a b) ^ j) (((skipPerm ψ a b) ^ 1) s) := by
              rw [pow_add]
              rfl
            rw [e3]
            have e4 : ((skipPerm ψ a b) ^ 1) s = w := by
              rw [pow_one]
              rfl
            rw [e4]
            exact hj
    obtain ⟨m, hm⟩ := h
    by_cases hm0 : 0 ≤ m
    · have hm' : (ψ ^ m.toNat) x.1 = y.1 := by
        have e0 : (ψ ^ m) = (ψ ^ m.toNat) := by
          rw [← zpow_natCast, Int.toNat_of_nonneg hm0]
        rwa [e0] at hm
      obtain ⟨j, hj⟩ := key x m.toNat y hm'
      exact ⟨(j : ℤ), by rw [zpow_natCast]; exact hj⟩
    · have hm' : (ψ ^ (-m).toNat) y.1 = x.1 := by
        have e1 : (ψ ^ (-m)) y.1 = x.1 := by
          rw [← hm, ← Equiv.Perm.mul_apply, ← zpow_add]
          simp
        have e0 : (ψ ^ (-m)) = (ψ ^ (-m).toNat) := by
          rw [← zpow_natCast, Int.toNat_of_nonneg (by omega : 0 ≤ -m)]
        rwa [e0] at e1
      obtain ⟨j, hj⟩ := key y (-m).toNat x hm'
      refine ⟨-(j : ℤ), ?_⟩
      have e2 : ((skipPerm ψ a b) ^ (-(j : ℤ))) x = y := by
        have hj' : ((skipPerm ψ a b) ^ (j : ℤ)) y = x := by
          rw [zpow_natCast]
          exact hj
        rw [← hj', ← Equiv.Perm.mul_apply, ← zpow_add]
        simp
      exact e2

/-- The two darts of the deleted edge. -/
def delDartA {V : Type*} {G : FinGraph V} {a b : V} (h : G.Adj a b) : Dart G :=
  ⟨(a, b), h⟩

def delDartB {V : Type*} {G : FinGraph V} {a b : V} (h : G.Adj a b) : Dart G :=
  ⟨(b, a), G.symm a b h⟩

theorem edgeFlip_delDartA {V : Type*} {G : FinGraph V} {a b : V} (h : G.Adj a b) :
    edgeFlip G (delDartA h) = delDartB h := Subtype.ext rfl

theorem edgeFlip_delDartB {V : Type*} {G : FinGraph V} {a b : V} (h : G.Adj a b) :
    edgeFlip G (delDartB h) = delDartA h := Subtype.ext rfl

theorem edgeFlip_self_apply {V : Type*} (G : FinGraph V) (d : Dart G) :
    edgeFlip G (edgeFlip G d) = d := Subtype.ext rfl

/-- The rotation's inverse fixes tails too. -/
theorem rot_symm_tail {V : Type*} [Fintype V] {G : FinGraph V} (R : RotSys G)
    (d : Dart G) : (R.rot.symm d).1.1 = d.1.1 := by
  have h := R.rot_tail (R.rot.symm d)
  rw [Equiv.apply_symm_apply] at h
  exact h.symm

/-- The face step on the deleted darts crosses to the rotation at
    the other endpoint. -/
theorem facePerm_delDartA {V : Type*} [Fintype V] {G : FinGraph V} (R : RotSys G)
    {a b : V} (h : G.Adj a b) : facePerm R (delDartA h) = R.rot (delDartB h) := by
  show R.rot (edgeFlip G (delDartA h)) = R.rot (delDartB h)
  rw [edgeFlip_delDartA]

theorem facePerm_delDartB {V : Type*} [Fintype V] {G : FinGraph V} (R : RotSys G)
    {a b : V} (h : G.Adj a b) : facePerm R (delDartB h) = R.rot (delDartA h) := by
  show R.rot (edgeFlip G (delDartB h)) = R.rot (delDartA h)
  rw [edgeFlip_delDartB]

/-- The splice points: the face-predecessors of the deleted darts. -/
def spliceP {V : Type*} [Fintype V] {G : FinGraph V} (R : RotSys G) {a b : V}
    (h : G.Adj a b) : Dart G := edgeFlip G (R.rot.symm (delDartA h))

def spliceQ {V : Type*} [Fintype V] {G : FinGraph V} (R : RotSys G) {a b : V}
    (h : G.Adj a b) : Dart G := edgeFlip G (R.rot.symm (delDartB h))

theorem facePerm_spliceP {V : Type*} [Fintype V] {G : FinGraph V} (R : RotSys G)
    {a b : V} (h : G.Adj a b) : facePerm R (spliceP R h) = delDartA h := by
  show R.rot (edgeFlip G (spliceP R h)) = delDartA h
  unfold spliceP
  rw [edgeFlip_self_apply, Equiv.apply_symm_apply]

theorem facePerm_spliceQ {V : Type*} [Fintype V] {G : FinGraph V} (R : RotSys G)
    {a b : V} (h : G.Adj a b) : facePerm R (spliceQ R h) = delDartB h := by
  show R.rot (edgeFlip G (spliceQ R h)) = delDartB h
  unfold spliceQ
  rw [edgeFlip_self_apply, Equiv.apply_symm_apply]

/-- The splice point `p` has head `a`: its pair is never `(a, b)`. -/
theorem spliceP_snd {V : Type*} [Fintype V] {G : FinGraph V} (R : RotSys G)
    {a b : V} (h : G.Adj a b) : (spliceP R h).1.2 = a := rot_symm_tail R (delDartA h)

/-- The splice point `q` has head `b`: its pair is never `(b, a)`. -/
theorem spliceQ_snd {V : Type*} [Fintype V] {G : FinGraph V} (R : RotSys G)
    {a b : V} (h : G.Adj a b) : (spliceQ R h).1.2 = b := rot_symm_tail R (delDartB h)

/-- `p` is the deleted dart `δb` exactly when the fibre at `a` is a
    singleton (the rotation fixes `δa`). -/
theorem spliceP_eq_delDartB_iff {V : Type*} [Fintype V] {G : FinGraph V}
    (R : RotSys G) {a b : V} (h : G.Adj a b) :
    spliceP R h = delDartB h ↔ R.rot (delDartA h) = delDartA h := by
  constructor
  · intro hp
    have h1 : edgeFlip G (spliceP R h) = edgeFlip G (delDartB h) := by rw [hp]
    rw [edgeFlip_delDartB] at h1
    have h2 : R.rot.symm (delDartA h) = delDartA h := h1
    have h3 := congrArg R.rot h2
    rw [Equiv.apply_symm_apply] at h3
    exact h3.symm
  · intro hrot
    have h2 : R.rot.symm (delDartA h) = delDartA h := by
      rw [Equiv.symm_apply_eq]
      exact hrot.symm
    unfold spliceP
    rw [h2, edgeFlip_delDartA]

/-- `q` is the deleted dart `δa` exactly when the fibre at `b` is a
    singleton. -/
theorem spliceQ_eq_delDartA_iff {V : Type*} [Fintype V] {G : FinGraph V}
    (R : RotSys G) {a b : V} (h : G.Adj a b) :
    spliceQ R h = delDartA h ↔ R.rot (delDartB h) = delDartB h := by
  constructor
  · intro hq
    have h1 : edgeFlip G (spliceQ R h) = edgeFlip G (delDartA h) := by rw [hq]
    rw [edgeFlip_delDartA] at h1
    have h2 : R.rot.symm (delDartB h) = delDartB h := h1
    have h3 := congrArg R.rot h2
    rw [Equiv.apply_symm_apply] at h3
    exact h3.symm
  · intro hrot
    have h2 : R.rot.symm (delDartB h) = delDartB h := by
      rw [Equiv.symm_apply_eq]
      exact hrot.symm
    unfold spliceQ
    rw [h2, edgeFlip_delDartB]

/-- The deleted system's darts are exactly the ambient survivors. -/
def delDartEquiv {V : Type*} {G : FinGraph V} (a b : V) :
    Dart (G.deleteEdge a b) ≃ SurvDart G a b where
  toFun d := ⟨dartIncl d, by
    constructor
    · intro hpair
      exact d.2.2 (Or.inl ⟨congrArg Prod.fst hpair, congrArg Prod.snd hpair⟩)
    · intro hpair
      exact d.2.2 (Or.inr ⟨congrArg Prod.fst hpair, congrArg Prod.snd hpair⟩)⟩
  invFun x := ⟨x.1.1, x.1.2, by
    intro hc
    rcases hc with ⟨h1, h2⟩ | ⟨h1, h2⟩
    · exact x.2.1 (Prod.ext h1 h2)
    · exact x.2.2 (Prod.ext h1 h2)⟩
  left_inv d := Subtype.ext rfl
  right_inv x := Subtype.ext rfl

theorem dartIncl_delDartEquiv_symm {V : Type*} {G : FinGraph V} (a b : V)
    (x : SurvDart G a b) : dartIncl ((delDartEquiv a b).symm x) = x.1 :=
  Subtype.ext rfl

theorem delDartEquiv_val {V : Type*} {G : FinGraph V} (a b : V)
    (d : Dart (G.deleteEdge a b)) : (delDartEquiv a b d).1 = dartIncl d := rfl

/-- The skip of the ambient face permutation, transported to the
    deleted system's darts. -/
noncomputable def delFaceSkip {V : Type*} [Fintype V] [DecidableEq V] {G : FinGraph V}
    (R : RotSys G) (a b : V) : Equiv.Perm (Dart (G.deleteEdge a b)) where
  toFun d := (delDartEquiv a b).symm (skipFun (facePerm R) a b (delDartEquiv a b d))
  invFun d := (delDartEquiv a b).symm
    (skipFun (facePerm R)⁻¹ a b (delDartEquiv a b d))
  left_inv d := by
    show (delDartEquiv a b).symm (skipFun (facePerm R)⁻¹ a b
      (delDartEquiv a b ((delDartEquiv a b).symm
        (skipFun (facePerm R) a b (delDartEquiv a b d))))) = d
    rw [Equiv.apply_symm_apply]
    have h := skipFun_inv_comp (facePerm R)⁻¹ a b (delDartEquiv a b d)
    rw [inv_inv] at h
    rw [h]
    exact Equiv.symm_apply_apply _ _
  right_inv d := by
    show (delDartEquiv a b).symm (skipFun (facePerm R) a b
      (delDartEquiv a b ((delDartEquiv a b).symm
        (skipFun (facePerm R)⁻¹ a b (delDartEquiv a b d))))) = d
    rw [Equiv.apply_symm_apply, skipFun_inv_comp]
    exact Equiv.symm_apply_apply _ _

theorem dartIncl_delFaceSkip {V : Type*} [Fintype V] [DecidableEq V] {G : FinGraph V}
    (R : RotSys G) (a b : V) (d : Dart (G.deleteEdge a b)) :
    dartIncl (delFaceSkip R a b d) =
      (facePerm R ^ skipK (facePerm R) a b (delDartEquiv a b d)) (dartIncl d) := by
  show dartIncl ((delDartEquiv a b).symm
    (skipFun (facePerm R) a b (delDartEquiv a b d))) = _
  rw [dartIncl_delDartEquiv_symm, skipFun_val, delDartEquiv_val]

theorem dartIncl_edgeFlip_deleteEdge {V : Type*} {G : FinGraph V} (a b : V)
    (d : Dart (G.deleteEdge a b)) :
    dartIncl (edgeFlip (G.deleteEdge a b) d) = edgeFlip G (dartIncl d) :=
  Subtype.ext rfl

/-- The deleted face step, included: it is the ambient face step,
    followed by one extra rotation exactly when the ambient face
    step lands on a deleted dart. -/
theorem dartIncl_facePerm_delRotSys_of_del {V : Type*} [Fintype V] {G : FinGraph V}
    (R : RotSys G) {a b : V} (hab : a ≠ b) (d : Dart (G.deleteEdge a b))
    (h : (facePerm R (dartIncl d)).1 = (a, b) ∨
      (facePerm R (dartIncl d)).1 = (b, a)) :
    dartIncl (facePerm (delRotSys R hab) d) = R.rot (facePerm R (dartIncl d)) := by
  have hface : facePerm (delRotSys R hab) d =
      delRotPerm R hab (edgeFlip (G.deleteEdge a b) d) := rfl
  rw [hface, delRotPerm_apply]
  have hcond : (R.rot (dartIncl (edgeFlip (G.deleteEdge a b) d))).1 = (a, b) ∨
      (R.rot (dartIncl (edgeFlip (G.deleteEdge a b) d))).1 = (b, a) := by
    rw [dartIncl_edgeFlip_deleteEdge]
    exact h
  rw [dartIncl_delRotFun_of_del R hab _ hcond, dartIncl_edgeFlip_deleteEdge]
  rfl

theorem dartIncl_facePerm_delRotSys_of_not_del {V : Type*} [Fintype V]
    {G : FinGraph V} (R : RotSys G) {a b : V} (hab : a ≠ b)
    (d : Dart (G.deleteEdge a b))
    (h : ¬ ((facePerm R (dartIncl d)).1 = (a, b) ∨
      (facePerm R (dartIncl d)).1 = (b, a))) :
    dartIncl (facePerm (delRotSys R hab) d) = facePerm R (dartIncl d) := by
  have hface : facePerm (delRotSys R hab) d =
      delRotPerm R hab (edgeFlip (G.deleteEdge a b) d) := rfl
  rw [hface, delRotPerm_apply]
  have hcond : ¬ ((R.rot (dartIncl (edgeFlip (G.deleteEdge a b) d))).1 = (a, b) ∨
      (R.rot (dartIncl (edgeFlip (G.deleteEdge a b) d))).1 = (b, a)) := by
    rw [dartIncl_edgeFlip_deleteEdge]
    exact h
  rw [dartIncl_delRotFun_of_not_del R hab _ hcond, dartIncl_edgeFlip_deleteEdge]
  rfl

/-- In case A (the fibre at `a` has other darts), the splice point
    `p` survives the deletion. -/
theorem spliceP_survives {V : Type*} [Fintype V] {G : FinGraph V} (R : RotSys G)
    {a b : V} (hab : a ≠ b) (h : G.Adj a b)
    (hA : R.rot (delDartA h) ≠ delDartA h) :
    (spliceP R h).1 ≠ (a, b) ∧ (spliceP R h).1 ≠ (b, a) := by
  constructor
  · intro hp
    have h1 : (spliceP R h).1.2 = b := congrArg Prod.snd hp
    rw [spliceP_snd] at h1
    exact hab h1
  · intro hp
    have h2 : spliceP R h = delDartB h := Subtype.ext hp
    rw [spliceP_eq_delDartB_iff] at h2
    exact hA h2

/-- In case A at `b`, the splice point `q` survives the deletion. -/
theorem spliceQ_survives {V : Type*} [Fintype V] {G : FinGraph V} (R : RotSys G)
    {a b : V} (hab : a ≠ b) (h : G.Adj a b)
    (hA : R.rot (delDartB h) ≠ delDartB h) :
    (spliceQ R h).1 ≠ (a, b) ∧ (spliceQ R h).1 ≠ (b, a) := by
  constructor
  · intro hp
    have h2 : spliceQ R h = delDartA h := Subtype.ext hp
    rw [spliceQ_eq_delDartA_iff] at h2
    exact hA h2
  · intro hp
    have h1 : (spliceQ R h).1.2 = a := congrArg Prod.snd hp
    rw [spliceQ_snd] at h1
    exact hab h1.symm

/-- THE SPLICE, case A: both deleted fibres have other darts. The
    deleted face permutation is the skip, followed by the swap of
    the two splice points. -/
theorem facePerm_delRotSys_swap {V : Type*} [Fintype V] [DecidableEq V]
    {G : FinGraph V} (R : RotSys G) {a b : V} (hab : a ≠ b) (hAdj : G.Adj a b)
    (hA1 : R.rot (delDartA hAdj) ≠ delDartA hAdj)
    (hA2 : R.rot (delDartB hAdj) ≠ delDartB hAdj) :
    facePerm (delRotSys R hab) =
      delFaceSkip R a b * Equiv.swap
        ((delDartEquiv a b).symm ⟨spliceP R hAdj, spliceP_survives R hab hAdj hA1⟩)
        ((delDartEquiv a b).symm ⟨spliceQ R hAdj, spliceQ_survives R hab hAdj hA2⟩) := by
  set p' := (delDartEquiv a b).symm ⟨spliceP R hAdj, spliceP_survives R hab hAdj hA1⟩
    with hp'def
  set q' := (delDartEquiv a b).symm ⟨spliceQ R hAdj, spliceQ_survives R hab hAdj hA2⟩
    with hq'def
  have hincl_p' : dartIncl p' = spliceP R hAdj := dartIncl_delDartEquiv_symm a b _
  have hincl_q' : dartIncl q' = spliceQ R hAdj := dartIncl_delDartEquiv_symm a b _
  have hE_p' : delDartEquiv a b p' =
      ⟨spliceP R hAdj, spliceP_survives R hab hAdj hA1⟩ := Equiv.apply_symm_apply _ _
  have hE_q' : delDartEquiv a b q' =
      ⟨spliceQ R hAdj, spliceQ_survives R hab hAdj hA2⟩ := Equiv.apply_symm_apply _ _
  have hskip_p : skipK (facePerm R) a b
      ⟨spliceP R hAdj, spliceP_survives R hab hAdj hA1⟩ = 2 := by
    refine skipK_eq _ _ _ _ (by norm_num) ?_ ?_
    · show ((facePerm R ^ 2) (spliceP R hAdj)).1 ≠ (a, b) ∧
        ((facePerm R ^ 2) (spliceP R hAdj)).1 ≠ (b, a)
      rw [pow_two, Equiv.Perm.mul_apply, facePerm_spliceP, facePerm_delDartA]
      constructor
      · intro hp
        have h1 : (R.rot (delDartB hAdj)).1.1 = a := congrArg Prod.fst hp
        rw [R.rot_tail] at h1
        exact hab h1.symm
      · intro hp
        exact hA2 (Subtype.ext hp)
    · intro i hi0 hi2
      have hi1 : i = 1 := by omega
      subst hi1
      show ((facePerm R ^ 1) (spliceP R hAdj)).1 = (a, b) ∨
        ((facePerm R ^ 1) (spliceP R hAdj)).1 = (b, a)
      rw [pow_one, facePerm_spliceP]
      exact Or.inl rfl
  have hskip_q : skipK (facePerm R) a b
      ⟨spliceQ R hAdj, spliceQ_survives R hab hAdj hA2⟩ = 2 := by
    refine skipK_eq _ _ _ _ (by norm_num) ?_ ?_
    · show ((facePerm R ^ 2) (spliceQ R hAdj)).1 ≠ (a, b) ∧
        ((facePerm R ^ 2) (spliceQ R hAdj)).1 ≠ (b, a)
      rw [pow_two, Equiv.Perm.mul_apply, facePerm_spliceQ, facePerm_delDartB]
      constructor
      · intro hp
        exact hA1 (Subtype.ext hp)
      · intro hp
        have h1 : (R.rot (delDartA hAdj)).1.1 = b := congrArg Prod.fst hp
        rw [R.rot_tail] at h1
        exact hab h1
    · intro i hi0 hi2
      have hi1 : i = 1 := by omega
      subst hi1
      show ((facePerm R ^ 1) (spliceQ R hAdj)).1 = (a, b) ∨
        ((facePerm R ^ 1) (spliceQ R hAdj)).1 = (b, a)
      rw [pow_one, facePerm_spliceQ]
      exact Or.inr rfl
  ext d
  apply dartIncl_injective
  rw [Equiv.Perm.mul_apply]
  by_cases hdp : d = p'
  · subst hdp
    rw [Equiv.swap_apply_left, dartIncl_delFaceSkip, hE_q', hskip_q, hincl_q',
      pow_two, Equiv.Perm.mul_apply, facePerm_spliceQ, facePerm_delDartB]
    rw [dartIncl_facePerm_delRotSys_of_del R hab p'
      (Or.inl (by rw [hincl_p', facePerm_spliceP]; rfl)), hincl_p', facePerm_spliceP]
  · by_cases hdq : d = q'
    · subst hdq
      rw [Equiv.swap_apply_right, dartIncl_delFaceSkip, hE_p', hskip_p, hincl_p',
        pow_two, Equiv.Perm.mul_apply, facePerm_spliceP, facePerm_delDartA]
      rw [dartIncl_facePerm_delRotSys_of_del R hab q'
        (Or.inr (by rw [hincl_q', facePerm_spliceQ]; rfl)), hincl_q', facePerm_spliceQ]
    · rw [Equiv.swap_apply_of_ne_of_ne hdp hdq, dartIncl_delFaceSkip]
      by_cases hdel : (facePerm R (dartIncl d)).1 = (a, b) ∨
          (facePerm R (dartIncl d)).1 = (b, a)
      · exfalso
        rcases hdel with h1 | h1
        · have h2 : facePerm R (dartIncl d) = delDartA hAdj := Subtype.ext h1
          have h3 : dartIncl d = spliceP R hAdj :=
            (facePerm R).injective (by rw [h2, facePerm_spliceP])
          have h4 : d = p' := dartIncl_injective (by rw [h3, hincl_p'])
          exact hdp h4
        · have h2 : facePerm R (dartIncl d) = delDartB hAdj := Subtype.ext h1
          have h3 : dartIncl d = spliceQ R hAdj :=
            (facePerm R).injective (by rw [h2, facePerm_spliceQ])
          have h4 : d = q' := dartIncl_injective (by rw [h3, hincl_q'])
          exact hdq h4
      · rw [dartIncl_facePerm_delRotSys_of_not_del R hab d hdel]
        have hskip : skipK (facePerm R) a b (delDartEquiv a b d) = 1 := by
          refine skipK_eq _ _ _ _ (by norm_num) ?_ (fun i hi0 hi1 => by omega)
          show ((facePerm R ^ 1) (dartIncl d)).1 ≠ (a, b) ∧
            ((facePerm R ^ 1) (dartIncl d)).1 ≠ (b, a)
          rw [pow_one]
          exact ⟨fun hp => hdel (Or.inl hp), fun hp => hdel (Or.inr hp)⟩
        rw [hskip, pow_one]

/-- THE SPLICE, degenerate cases: when at least one deleted fibre
    is a singleton (a leaf edge, or the last edge of a component),
    the splice transposition degenerates and the deleted face
    permutation is the skip alone. The surviving splice point, when
    there is one, has skip distance three: its face walk crosses
    both deleted darts and the fixed rotation at the leaf before
    returning to a survivor. -/
theorem facePerm_delRotSys_skip {V : Type*} [Fintype V] [DecidableEq V]
    {G : FinGraph V} (R : RotSys G) {a b : V} (hab : a ≠ b) (hAdj : G.Adj a b)
    (h : R.rot (delDartA hAdj) = delDartA hAdj ∨
      R.rot (delDartB hAdj) = delDartB hAdj) :
    facePerm (delRotSys R hab) = delFaceSkip R a b := by
  ext d
  apply dartIncl_injective
  rw [dartIncl_delFaceSkip]
  by_cases hdel : (facePerm R (dartIncl d)).1 = (a, b) ∨
      (facePerm R (dartIncl d)).1 = (b, a)
  · rw [dartIncl_facePerm_delRotSys_of_del R hab d hdel]
    rcases hdel with h1 | h1
    · have h2 : facePerm R (dartIncl d) = delDartA hAdj := Subtype.ext h1
      have hxp : dartIncl d = spliceP R hAdj :=
        (facePerm R).injective (by rw [h2, facePerm_spliceP])
      by_cases hfa : R.rot (delDartA hAdj) = delDartA hAdj
      · exfalso
        have hp : spliceP R hAdj = delDartB hAdj :=
          (spliceP_eq_delDartB_iff R hAdj).mpr hfa
        have hx : dartIncl d = delDartB hAdj := hxp.trans hp
        have hx1 : (dartIncl d).1 = (b, a) := congrArg Subtype.val hx
        exact d.2.2 (Or.inr ⟨congrArg Prod.fst hx1, congrArg Prod.snd hx1⟩)
      · have hfb : R.rot (delDartB hAdj) = delDartB hAdj := h.resolve_left hfa
        have hφ2p : (facePerm R ^ 2) (spliceP R hAdj) = delDartB hAdj := by
          rw [pow_two, Equiv.Perm.mul_apply, facePerm_spliceP, facePerm_delDartA,
            hfb]
        have hφ3p : (facePerm R ^ 3) (spliceP R hAdj) = R.rot (delDartA hAdj) := by
          rw [pow_succ, Equiv.Perm.mul_apply, facePerm_spliceP, pow_two,
            Equiv.Perm.mul_apply, facePerm_delDartA, hfb, facePerm_delDartB]
        have hskip : skipK (facePerm R) a b (delDartEquiv a b d) = 3 := by
          refine skipK_eq _ _ _ _ (by norm_num) ?_ ?_
          · rw [delDartEquiv_val, hxp, hφ3p]
            constructor
            · intro hp
              exact hfa (Subtype.ext hp)
            · intro hp
              have h1 : (R.rot (delDartA hAdj)).1.1 = b := congrArg Prod.fst hp
              rw [R.rot_tail] at h1
              exact hab h1
          · intro i hi0 hi3
            rw [delDartEquiv_val, hxp]
            have hi12 : i = 1 ∨ i = 2 := by omega
            rcases hi12 with rfl | rfl
            · rw [pow_one, facePerm_spliceP]
              exact Or.inl rfl
            · rw [hφ2p]
              exact Or.inr rfl
        rw [hskip, h2, hxp, hφ3p]
    · have h2 : facePerm R (dartIncl d) = delDartB hAdj := Subtype.ext h1
      have hxq : dartIncl d = spliceQ R hAdj :=
        (facePerm R).injective (by rw [h2, facePerm_spliceQ])
      by_cases hfb : R.rot (delDartB hAdj) = delDartB hAdj
      · exfalso
        have hq : spliceQ R hAdj = delDartA hAdj :=
          (spliceQ_eq_delDartA_iff R hAdj).mpr hfb
        have hx : dartIncl d = delDartA hAdj := hxq.trans hq
        have hx1 : (dartIncl d).1 = (a, b) := congrArg Subtype.val hx
        exact d.2.2 (Or.inl ⟨congrArg Prod.fst hx1, congrArg Prod.snd hx1⟩)
      · have hfa : R.rot (delDartA hAdj) = delDartA hAdj := h.resolve_right hfb
        have hφ2q : (facePerm R ^ 2) (spliceQ R hAdj) = delDartA hAdj := by
          rw [pow_two, Equiv.Perm.mul_apply, facePerm_spliceQ, facePerm_delDartB,
            hfa]
        have hφ3q : (facePerm R ^ 3) (spliceQ R hAdj) = R.rot (delDartB hAdj) := by
          rw [pow_succ, Equiv.Perm.mul_apply, facePerm_spliceQ, pow_two,
            Equiv.Perm.mul_apply, facePerm_delDartB, hfa, facePerm_delDartA]
        have hskip : skipK (facePerm R) a b (delDartEquiv a b d) = 3 := by
          refine skipK_eq _ _ _ _ (by norm_num) ?_ ?_
          · rw [delDartEquiv_val, hxq, hφ3q]
            constructor
            · intro hp
              have h1 : (R.rot (delDartB hAdj)).1.1 = a := congrArg Prod.fst hp
              rw [R.rot_tail] at h1
              exact hab h1.symm
            · intro hp
              exact hfb (Subtype.ext hp)
          · intro i hi0 hi3
            rw [delDartEquiv_val, hxq]
            have hi12 : i = 1 ∨ i = 2 := by omega
            rcases hi12 with rfl | rfl
            · rw [pow_one, facePerm_spliceQ]
              exact Or.inr rfl
            · rw [hφ2q]
              exact Or.inl rfl
        rw [hskip, h2, hxq, hφ3q]
  · rw [dartIncl_facePerm_delRotSys_of_not_del R hab d hdel]
    have hskip : skipK (facePerm R) a b (delDartEquiv a b d) = 1 := by
      refine skipK_eq _ _ _ _ (by norm_num) ?_ (fun i hi0 hi1 => by omega)
      show ((facePerm R ^ 1) (dartIncl d)).1 ≠ (a, b) ∧
        ((facePerm R ^ 1) (dartIncl d)).1 ≠ (b, a)
      rw [pow_one]
      exact ⟨fun hp => hdel (Or.inl hp), fun hp => hdel (Or.inr hp)⟩
    rw [hskip, pow_one]
open Classical in

noncomputable def cycleClass {α : Type*} [Fintype α] [DecidableEq α]
    (σ : Equiv.Perm α) (x : α) : Finset α :=
  Finset.univ.filter (Equiv.Perm.SameCycle σ x)

theorem mem_cycleClass {α : Type*} [Fintype α] [DecidableEq α]
    (σ : Equiv.Perm α) (x y : α) :
    y ∈ cycleClass σ x ↔ Equiv.Perm.SameCycle σ x y := by
  simp [cycleClass]

theorem cycleClass_eq_of_sameCycle {α : Type*} [Fintype α] [DecidableEq α]
    {σ : Equiv.Perm α} {x y : α} (h : Equiv.Perm.SameCycle σ x y) :
    cycleClass σ x = cycleClass σ y := by
  ext z
  rw [mem_cycleClass, mem_cycleClass]
  exact ⟨fun hz => h.symm.trans hz, fun hz => h.trans hz⟩

/-- The number of SameCycle classes with at least two points. -/
noncomputable def bigClassCount {α : Type*} [Fintype α] [DecidableEq α]
    (σ : Equiv.Perm α) : ℕ :=
  ((Finset.univ.image (cycleClass σ)).filter (fun C => 2 ≤ C.card)).card

/-- Powers of a factor agree with powers of the ambient permutation
    at points of the factor's support, and stay in the support. -/
theorem pow_apply_eq_of_agree_on_support {α : Type*} [Fintype α] [DecidableEq α]
    {σ f : Equiv.Perm α} (hfcyc : f.IsCycle)
    (hagree : ∀ a ∈ f.support, f a = σ a) {x : α} (hx : x ∈ f.support) :
    ∀ i : ℕ, (f ^ i) x = (σ ^ i) x ∧ (f ^ i) x ∈ f.support := by
  intro i
  induction i with
  | zero => exact ⟨rfl, hx⟩
  | succ i ih =>
    have hstep : (f ^ (i + 1)) x = (σ ^ (i + 1)) x := by
      rw [pow_succ', pow_succ', Equiv.Perm.mul_apply, Equiv.Perm.mul_apply,
        hagree _ ih.2, ih.1]
    refine ⟨hstep, ?_⟩
    have hsc : Equiv.Perm.SameCycle f x ((f ^ (i + 1)) x) :=
      ⟨((i + 1 : ℕ) : ℤ), by rw [zpow_natCast]⟩
    rw [Equiv.Perm.mem_support] at hx ⊢
    exact fun hcon => hx (hsc.apply_eq_self_iff.mpr hcon)

/-- A factor of a permutation is its cycle at any of its points. -/
theorem factor_eq_cycleOf {α : Type*} [Fintype α] [DecidableEq α]
    {σ f : Equiv.Perm α} (hf : f ∈ Equiv.Perm.cycleFactorsFinset σ)
    {x : α} (hx : x ∈ f.support) : f = Equiv.Perm.cycleOf σ x := by
  obtain ⟨hfcyc, hagree⟩ := Equiv.Perm.mem_cycleFactorsFinset_iff.mp hf
  have hxσ : x ∈ σ.support := Equiv.Perm.mem_cycleFactorsFinset_support_le hf hx
  have hx' : σ x ≠ x := Equiv.Perm.mem_support.mp hxσ
  have hfx' : f x ≠ x := Equiv.Perm.mem_support.mp hx
  have hsupp : f.support = (Equiv.Perm.cycleOf σ x).support := by
    ext y
    rw [Equiv.Perm.mem_support, Equiv.Perm.mem_support_cycleOf_iff' hx']
    constructor
    · intro hy
      have hsc : Equiv.Perm.SameCycle f x y := hfcyc.sameCycle hfx' hy
      obtain ⟨i, -, hi⟩ := hsc.exists_pow_eq_of_mem_support hx
      exact ⟨(i : ℤ), by
        rw [zpow_natCast, ← (pow_apply_eq_of_agree_on_support hfcyc hagree hx i).1]
        exact hi⟩
    · intro hy
      obtain ⟨i, -, hi⟩ := hy.exists_pow_eq_of_mem_support hxσ
      have hsc : Equiv.Perm.SameCycle f x y :=
        ⟨(i : ℤ), by
          rw [zpow_natCast, (pow_apply_eq_of_agree_on_support hfcyc hagree hx i).1]
          exact hi⟩
      exact fun hcon => hfx' (hsc.apply_eq_self_iff.mpr hcon)
  ext y
  by_cases hy : y ∈ f.support
  · rw [hagree y hy]
    have hy2 : y ∈ (Equiv.Perm.cycleOf σ x).support := hsupp ▸ hy
    obtain ⟨hccyc, hagree_c⟩ := Equiv.Perm.mem_cycleFactorsFinset_iff.mp
      (Equiv.Perm.cycleOf_mem_cycleFactorsFinset_iff.mpr hxσ)
    rw [hagree_c y hy2]
  · rw [Equiv.Perm.notMem_support.mp hy,
      Equiv.Perm.notMem_support.mp (fun hy2 => hy (hsupp ▸ hy2))]

/-- The support of the cycle at a moved point is its class. -/
theorem support_cycleOf_eq_cycleClass {α : Type*} [Fintype α] [DecidableEq α]
    {σ : Equiv.Perm α} {x : α} (hx : σ x ≠ x) :
    (Equiv.Perm.cycleOf σ x).support = cycleClass σ x := by
  ext y
  rw [Equiv.Perm.mem_support_cycleOf_iff' hx, mem_cycleClass]

/-- THE COUNTING BRIDGE: the number of face cycles is the number of
    SameCycle classes with at least two points. -/
theorem cycleType_card_eq_bigClassCount {α : Type*} [Fintype α] [DecidableEq α]
    (σ : Equiv.Perm α) : σ.cycleType.card = bigClassCount σ := by
  have h1 : σ.cycleType.card = (Equiv.Perm.cycleFactorsFinset σ).card := by
    rw [Equiv.Perm.cycleType_def, Multiset.card_map]
    rfl
  rw [h1, bigClassCount]
  refine Finset.card_bij (fun f _ => f.support) ?_ ?_ ?_
  · intro f hf
    obtain ⟨hfcyc, hagree⟩ := Equiv.Perm.mem_cycleFactorsFinset_iff.mp hf
    have h2 := hfcyc.two_le_card_support
    have hne : f.support.Nonempty := Finset.card_pos.mp (by omega)
    obtain ⟨x, hx⟩ := hne
    rw [Finset.mem_filter, Finset.mem_image]
    refine ⟨⟨x, Finset.mem_univ x, ?_⟩, h2⟩
    rw [factor_eq_cycleOf hf hx, support_cycleOf_eq_cycleClass
      (Equiv.Perm.mem_support.mp (Equiv.Perm.mem_cycleFactorsFinset_support_le
        hf hx))]
  · intro f hf g hg hfg
    obtain ⟨hfcyc, hagree_f⟩ := Equiv.Perm.mem_cycleFactorsFinset_iff.mp hf
    obtain ⟨hgcyc, hagree_g⟩ := Equiv.Perm.mem_cycleFactorsFinset_iff.mp hg
    ext y
    by_cases hy : y ∈ f.support
    · rw [hagree_f y hy, hagree_g y (hfg ▸ hy)]
    · rw [Equiv.Perm.notMem_support.mp hy,
        Equiv.Perm.notMem_support.mp (fun hy2 => hy (hfg ▸ hy2))]
  · intro C hC
    rw [Finset.mem_filter, Finset.mem_image] at hC
    obtain ⟨⟨x, -, hCx⟩, hcard⟩ := hC
    have hσx : σ x ≠ x := by
      intro hfix
      have hsub : cycleClass σ x ⊆ {x} := by
        intro y hy
        rw [mem_cycleClass] at hy
        rw [Finset.mem_singleton]
        exact (hy.eq_of_left hfix).symm
      have hle : (cycleClass σ x).card ≤ 1 :=
        (Finset.card_le_card hsub).trans_eq (Finset.card_singleton x)
      rw [← hCx] at hcard
      omega
    refine ⟨Equiv.Perm.cycleOf σ x,
      Equiv.Perm.cycleOf_mem_cycleFactorsFinset_iff.mpr
        (Equiv.Perm.mem_support.mpr hσx), ?_⟩
    rw [support_cycleOf_eq_cycleClass hσx, hCx]

noncomputable instance survDartFintype {V : Type*} [Fintype V] [DecidableEq V]
    {G : FinGraph V} (a b : V) : Fintype (SurvDart G a b) :=
  @Subtype.fintype _ _ (Classical.decPred _) _

instance survDartDecidableEq {V : Type*} [DecidableEq V] {G : FinGraph V} (a b : V) :
    DecidableEq (SurvDart G a b) :=
  inferInstanceAs (DecidableEq {z : Dart G // z.1 ≠ (a, b) ∧ z.1 ≠ (b, a)})

/-- The skip class of a survivor is the ambient class, restricted
    to the survivors: the two have the same cardinality. -/
theorem cycleClass_skip_card {V : Type*} [Fintype V] [DecidableEq V] {G : FinGraph V}
    (φ : Equiv.Perm (Dart G)) (a b : V) (x : SurvDart G a b) :
    (cycleClass (skipPerm φ a b) x).card =
      ((cycleClass φ x.1).filter (fun z => z.1 ≠ (a, b) ∧ z.1 ≠ (b, a))).card := by
  refine Finset.card_bij (fun y _ => y.1) ?_ ?_ ?_
  · intro y hy
    exact Finset.mem_filter.mpr ⟨(mem_cycleClass _ _ _).mpr
      ((sameCycle_skip_iff φ a b x y).mp ((mem_cycleClass _ _ _).mp hy)), y.2⟩
  · intro y₁ _ y₂ _ h
    exact Subtype.ext h
  · intro z hz
    have hz' := Finset.mem_filter.mp hz
    exact ⟨⟨z, hz'.2⟩, (mem_cycleClass _ _ _).mpr
      ((sameCycle_skip_iff φ a b x ⟨z, hz'.2⟩).mpr
        ((mem_cycleClass _ _ _).mp hz'.1)), rfl⟩

/-- A φ-class, pulled back to the survivors. -/
noncomputable def survClass {V : Type*} [Fintype V] [DecidableEq V] {G : FinGraph V}
    (a b : V) (C : Finset (Dart G)) : Finset (SurvDart G a b) :=
  Finset.univ.filter (fun y => y.1 ∈ C)

theorem mem_survClass {V : Type*} [Fintype V] [DecidableEq V] {G : FinGraph V}
    (a b : V) (C : Finset (Dart G)) (y : SurvDart G a b) :
    y ∈ survClass a b C ↔ y.1 ∈ C := by
  simp [survClass]

theorem survClass_cycleClass {V : Type*} [Fintype V] [DecidableEq V] {G : FinGraph V}
    (φ : Equiv.Perm (Dart G)) (a b : V) (x : SurvDart G a b) :
    survClass a b (cycleClass φ x.1) = cycleClass (skipPerm φ a b) x := by
  ext y
  rw [mem_survClass, mem_cycleClass, mem_cycleClass, sameCycle_skip_iff]

theorem survClass_card {V : Type*} [Fintype V] [DecidableEq V] {G : FinGraph V}
    (a b : V) (C : Finset (Dart G)) :
    (survClass a b C).card =
      (C.filter (fun z => z.1 ≠ (a, b) ∧ z.1 ≠ (b, a))).card := by
  refine Finset.card_bij (fun y _ => y.1) ?_ ?_ ?_
  · intro y hy
    exact Finset.mem_filter.mpr ⟨(mem_survClass a b C y).mp hy, y.2⟩
  · intro y₁ _ y₂ _ h
    exact Subtype.ext h
  · intro z hz
    have hz' := Finset.mem_filter.mp hz
    exact ⟨⟨z, hz'.2⟩, (mem_survClass a b C ⟨z, hz'.2⟩).mpr hz'.1, rfl⟩

/-- The value-image of a pulled-back class is its survivor part. -/
theorem image_val_survClass {V : Type*} [Fintype V] [DecidableEq V] {G : FinGraph V}
    (a b : V) (C : Finset (Dart G)) :
    (survClass a b C).image (fun y : SurvDart G a b => y.1) =
      C.filter (fun z => z.1 ≠ (a, b) ∧ z.1 ≠ (b, a)) := by
  ext z
  rw [Finset.mem_image, Finset.mem_filter]
  constructor
  · rintro ⟨y, hy, rfl⟩
    exact ⟨(mem_survClass a b C y).mp hy, y.2⟩
  · rintro ⟨hzC, hzsurv⟩
    exact ⟨⟨z, hzsurv⟩, (mem_survClass a b C ⟨z, hzsurv⟩).mpr hzC, rfl⟩

/-- SKIP COUNTING: deleting the two darts of an edge drops the
    face count by exactly the number of exceptional classes —
    ambient classes with at least two points but at most one
    survivor. -/
theorem bigClassCount_skip {V : Type*} [Fintype V] [DecidableEq V] {G : FinGraph V}
    (φ : Equiv.Perm (Dart G)) (a b : V) :
    bigClassCount φ = bigClassCount (skipPerm φ a b) +
      (((Finset.univ.image (cycleClass φ)).filter (fun C => 2 ≤ C.card)).filter
        (fun C => ¬ 2 ≤ (C.filter (fun z => z.1 ≠ (a, b) ∧ z.1 ≠ (b, a))).card)).card := by
  have hsplit : ((Finset.univ.image (cycleClass φ)).filter
        (fun C => 2 ≤ C.card)).card =
      (((Finset.univ.image (cycleClass φ)).filter (fun C => 2 ≤ C.card)).filter
        (fun C => 2 ≤ (C.filter (fun z => z.1 ≠ (a, b) ∧ z.1 ≠ (b, a))).card)).card +
      (((Finset.univ.image (cycleClass φ)).filter (fun C => 2 ≤ C.card)).filter
        (fun C => ¬ 2 ≤ (C.filter (fun z => z.1 ≠ (a, b) ∧ z.1 ≠ (b, a))).card)).card := by
    rw [← Finset.card_filter_add_card_filter_not
      (fun C => 2 ≤ (C.filter (fun z => z.1 ≠ (a, b) ∧ z.1 ≠ (b, a))).card)]
  rw [bigClassCount, hsplit]
  congr 1
  refine Finset.card_bij (fun C _ => survClass a b C) ?_ ?_ ?_
  · intro C hC
    have hC' := Finset.mem_filter.mp hC
    have hCim := Finset.mem_filter.mp hC'.1
    obtain ⟨u, -, hCu⟩ := Finset.mem_image.mp hCim.1
    have hQ := hC'.2
    have hne : (C.filter (fun z => z.1 ≠ (a, b) ∧ z.1 ≠ (b, a))).Nonempty :=
      Finset.card_pos.mp (by omega)
    obtain ⟨z, hz⟩ := hne
    have hz' := Finset.mem_filter.mp hz
    have hzsurv : z.1 ≠ (a, b) ∧ z.1 ≠ (b, a) := hz'.2
    have hzsc : Equiv.Perm.SameCycle φ u z := by
      have hzC : z ∈ cycleClass φ u := hCu ▸ hz'.1
      rwa [mem_cycleClass] at hzC
    have heq : survClass a b C = cycleClass (skipPerm φ a b) ⟨z, hzsurv⟩ := by
      have e1 : survClass a b (cycleClass φ z) =
          cycleClass (skipPerm φ a b) ⟨z, hzsurv⟩ :=
        survClass_cycleClass φ a b ⟨z, hzsurv⟩
      have e2 : cycleClass φ z = C := by
        rw [← hCu]; exact cycleClass_eq_of_sameCycle hzsc.symm
      rw [← e2]; exact e1
    rw [Finset.mem_filter, Finset.mem_image]
    exact ⟨⟨⟨z, hzsurv⟩, Finset.mem_univ _, heq.symm⟩, by
      rw [survClass_card]; exact hQ⟩
  · intro C₁ hC₁ C₂ hC₂ hC
    have hC₁' := Finset.mem_filter.mp hC₁
    have hC₂' := Finset.mem_filter.mp hC₂
    obtain ⟨u₁, -, hC₁u⟩ := Finset.mem_image.mp (Finset.mem_filter.mp hC₁'.1).1
    obtain ⟨u₂, -, hC₂u⟩ := Finset.mem_image.mp (Finset.mem_filter.mp hC₂'.1).1
    have hparts : C₁.filter (fun z => z.1 ≠ (a, b) ∧ z.1 ≠ (b, a)) =
        C₂.filter (fun z => z.1 ≠ (a, b) ∧ z.1 ≠ (b, a)) := by
      rw [← image_val_survClass a b C₁, ← image_val_survClass a b C₂, hC]
    have hne : (C₁.filter (fun z => z.1 ≠ (a, b) ∧ z.1 ≠ (b, a))).Nonempty :=
      Finset.card_pos.mp (by omega)
    obtain ⟨z, hz⟩ := hne
    have hz₁ := (Finset.mem_filter.mp hz).1
    have hz₂ : z ∈ C₂ := (Finset.mem_filter.mp (hparts ▸ hz)).1
    have hsc₁ : Equiv.Perm.SameCycle φ u₁ z := by
      have hzC : z ∈ cycleClass φ u₁ := hC₁u ▸ hz₁
      rwa [mem_cycleClass] at hzC
    have hsc₂ : Equiv.Perm.SameCycle φ u₂ z := by
      have hzC : z ∈ cycleClass φ u₂ := hC₂u ▸ hz₂
      rwa [mem_cycleClass] at hzC
    rw [← hC₁u, ← hC₂u, ← cycleClass_eq_of_sameCycle hsc₁.symm,
      ← cycleClass_eq_of_sameCycle hsc₂.symm]
  · intro D hD
    have hD' := Finset.mem_filter.mp hD
    obtain ⟨x, -, hDx⟩ := Finset.mem_image.mp hD'.1
    have hDcard := hD'.2
    have hD2 : (cycleClass (skipPerm φ a b) x).card = D.card :=
      congrArg Finset.card hDx
    refine ⟨cycleClass φ x.1, ?_, ?_⟩
    · rw [Finset.mem_filter, Finset.mem_filter, Finset.mem_image]
      refine ⟨⟨⟨x.1, Finset.mem_univ _, rfl⟩, ?_⟩, ?_⟩
      · have hle : (cycleClass φ x.1).card ≥
            ((cycleClass φ x.1).filter
              (fun z => z.1 ≠ (a, b) ∧ z.1 ≠ (b, a))).card :=
          Finset.card_le_card (Finset.filter_subset _ _)
        rw [← cycleClass_skip_card] at hle
        omega
      · rw [← cycleClass_skip_card]
        omega
    · rw [survClass_cycleClass, hDx]

/-- Powers of a conjugated permutation, at natural exponents. -/
theorem pow_conj_nat {α β : Type*} (e : α ≃ β) (σ : Equiv.Perm α) (τ : Equiv.Perm β)
    (h : ∀ d, τ d = e (σ (e.symm d))) (n : ℕ) (d : β) :
    (τ ^ n) d = e ((σ ^ n) (e.symm d)) := by
  induction n generalizing d with
  | zero => simp
  | succ n ih =>
    rw [pow_succ', pow_succ', Equiv.Perm.mul_apply, Equiv.Perm.mul_apply, h, ih,
      Equiv.symm_apply_apply]

/-- The transfer step: SameCycle moves across a conjugation, at the
    cost of applying the equiv to both points. -/
theorem sameCycle_transfer {α β : Type*} (ρ : Equiv.Perm β) (π : Equiv.Perm α)
    (f : β ≃ α) (hn : ∀ (n : ℕ) (d : β), (ρ ^ n) d = f.symm ((π ^ n) (f d)))
    (hn' : ∀ (n : ℕ) (x : α), (π ^ n) x = f ((ρ ^ n) (f.symm x)))
    {u v : β} (huv : Equiv.Perm.SameCycle ρ u v) :
    Equiv.Perm.SameCycle π (f u) (f v) := by
  obtain ⟨k, hk⟩ := huv
  by_cases hk0 : 0 ≤ k
  · have hexp : (ρ ^ k.toNat) u = (ρ ^ k) u := by
      rw [← zpow_natCast, Int.toNat_of_nonneg hk0]
    have hexpπ : (π ^ k.toNat) (f u) = (π ^ k) (f u) := by
      rw [← zpow_natCast, Int.toNat_of_nonneg hk0]
    have hπ : (π ^ k.toNat) (f u) = f ((ρ ^ k.toNat) u) := by
      have h1 := congrArg f (hn k.toNat u)
      rw [Equiv.apply_symm_apply] at h1
      exact h1.symm
    exact ⟨k, by rw [← hexpπ, hπ, hexp, hk]⟩
  · have hk0' : 0 ≤ -k := by omega
    have hρ : (ρ ^ (-k)) v = u := by
      rw [zpow_neg]
      have h1 : (ρ ^ k) ((ρ ^ k)⁻¹ v) = (ρ ^ k) u := by
        have h2 : (ρ ^ k) ((ρ ^ k)⁻¹ v) = v := Equiv.apply_symm_apply _ _
        rw [h2]; exact hk.symm
      exact (ρ ^ k).injective h1
    have hstep : Equiv.Perm.SameCycle π (f v) (f u) := by
      refine ⟨-k, ?_⟩
      have hexp : (π ^ (-k).toNat) (f v) = (π ^ (-k)) (f v) := by
        rw [← zpow_natCast, Int.toNat_of_nonneg hk0']
      have hexp2 : (ρ ^ (-k).toNat) v = (ρ ^ (-k)) v := by
        rw [← zpow_natCast, Int.toNat_of_nonneg hk0']
      rw [← hexp, hn' (-k).toNat (f v), Equiv.symm_apply_apply, hexp2, hρ]
    exact hstep.symm

/-- SameCycle transfers across a conjugation. -/
theorem sameCycle_congr {α β : Type*} (e : α ≃ β) (σ : Equiv.Perm α) (τ : Equiv.Perm β)
    (h : ∀ d, τ d = e (σ (e.symm d))) (d₁ d₂ : β) :
    Equiv.Perm.SameCycle τ d₁ d₂ ↔
      Equiv.Perm.SameCycle σ (e.symm d₁) (e.symm d₂) := by
  have hnat' : ∀ (n : ℕ) (x : α), (σ ^ n) x = e.symm ((τ ^ n) (e x)) := by
    intro n x
    have h1 := pow_conj_nat e σ τ h n (e x)
    rw [Equiv.symm_apply_apply] at h1
    rw [h1]
    exact (Equiv.symm_apply_apply e ((σ ^ n) x)).symm
  constructor
  · intro huv
    exact sameCycle_transfer τ σ e.symm (fun n d => pow_conj_nat e σ τ h n d) hnat' huv
  · intro huv
    have key2 := sameCycle_transfer σ τ e hnat' (fun n d => pow_conj_nat e σ τ h n d)
      (u := e.symm d₁) (v := e.symm d₂) huv
    rwa [Equiv.apply_symm_apply, Equiv.apply_symm_apply] at key2

/-- Classes transfer across a conjugation, by the equiv's image. -/
theorem cycleClass_congr {α β : Type*} [Fintype α] [DecidableEq α] [Fintype β]
    [DecidableEq β] (e : α ≃ β) (σ : Equiv.Perm α) (τ : Equiv.Perm β)
    (h : ∀ d, τ d = e (σ (e.symm d))) (d : β) :
    cycleClass τ d = (cycleClass σ (e.symm d)).image e := by
  ext y
  constructor
  · intro hy
    rw [Finset.mem_image]
    exact ⟨e.symm y, (mem_cycleClass _ _ _).mpr ((sameCycle_congr e σ τ h d y).mp
      ((mem_cycleClass _ _ _).mp hy)), Equiv.apply_symm_apply e y⟩
  · intro hy
    rw [Finset.mem_image] at hy
    obtain ⟨z, hz, rfl⟩ := hy
    exact (mem_cycleClass _ _ _).mpr ((sameCycle_congr e σ τ h d (e z)).mpr (by
      rw [Equiv.symm_apply_apply]; exact (mem_cycleClass _ _ _).mp hz))

/-- TRANSPORT: conjugate permutations have the same big class count. -/
theorem bigClassCount_congr {α β : Type*} [Fintype α] [DecidableEq α] [Fintype β]
    [DecidableEq β] (e : α ≃ β) (σ : Equiv.Perm α) (τ : Equiv.Perm β)
    (h : ∀ d, τ d = e (σ (e.symm d))) : bigClassCount τ = bigClassCount σ := by
  rw [bigClassCount, bigClassCount]
  refine Finset.card_bij (fun C _ => C.image e.symm) ?_ ?_ ?_
  · intro C hC
    have hC' := Finset.mem_filter.mp hC
    obtain ⟨d, -, hCd⟩ := Finset.mem_image.mp hC'.1
    have heq : C.image e.symm = cycleClass σ (e.symm d) := by
      rw [← hCd, cycleClass_congr e σ τ h d, Finset.image_image]
      have hcomp : (e.symm ∘ e) = id := by funext x; simp
      rw [hcomp, Finset.image_id]
    rw [Finset.mem_filter, Finset.mem_image]
    refine ⟨⟨e.symm d, Finset.mem_univ _, heq.symm⟩, ?_⟩
    rw [Finset.card_image_of_injective _ e.symm.injective]
    exact hC'.2
  · intro C₁ _ C₂ _ hC
    ext z
    constructor
    · intro hz
      have hz2 : e.symm z ∈ C₂.image e.symm :=
        hC ▸ Finset.mem_image.mpr ⟨z, hz, rfl⟩
      obtain ⟨w, hw, hwe⟩ := Finset.mem_image.mp hz2
      rwa [e.symm.injective hwe] at hw
    · intro hz
      have hz2 : e.symm z ∈ C₁.image e.symm :=
        hC.symm ▸ Finset.mem_image.mpr ⟨z, hz, rfl⟩
      obtain ⟨w, hw, hwe⟩ := Finset.mem_image.mp hz2
      rwa [e.symm.injective hwe] at hw
  · intro D hD
    have hD' := Finset.mem_filter.mp hD
    obtain ⟨x, -, hDx⟩ := Finset.mem_image.mp hD'.1
    refine ⟨D.image e, ?_, ?_⟩
    · have heq : (D.image e).image e.symm = D := by
        rw [Finset.image_image]
        have hcomp : (e.symm ∘ e) = id := by funext x; simp
        rw [hcomp, Finset.image_id]
      have hmem : D.image e = cycleClass τ (e x) := by
        rw [← hDx, cycleClass_congr e σ τ h (e x), Equiv.symm_apply_apply]
      rw [Finset.mem_filter, Finset.mem_image]
      refine ⟨⟨e x, Finset.mem_univ _, hmem.symm⟩, ?_⟩
      rw [Finset.card_image_of_injective _ e.injective]
      exact hD'.2
    · rw [Finset.image_image]
      have hcomp : (e.symm ∘ e) = id := by funext x; simp
      rw [hcomp, Finset.image_id]

/-- Some positive power of a permutation fixes any given point. -/
theorem periodOf_exists {α : Type*} [Fintype α] (σ : Equiv.Perm α) (x : α) :
    ∃ j, 0 < j ∧ (σ ^ j) x = x :=
  ⟨orderOf σ, orderOf_pos σ, by simp [pow_orderOf_eq_one σ]⟩

/-- The least positive period of a point under a permutation. -/
noncomputable def periodOf {α : Type*} [Fintype α] [DecidableEq α]
    (σ : Equiv.Perm α) (x : α) : ℕ :=
  Nat.find (periodOf_exists σ x)

theorem periodOf_spec {α : Type*} [Fintype α] [DecidableEq α] (σ : Equiv.Perm α)
    (x : α) : 0 < periodOf σ x ∧ (σ ^ periodOf σ x) x = x :=
  Nat.find_spec (periodOf_exists σ x)

theorem periodOf_min {α : Type*} [Fintype α] [DecidableEq α] (σ : Equiv.Perm α)
    (x : α) {j : ℕ} (hj0 : 0 < j) (hj : (σ ^ j) x = x) : periodOf σ x ≤ j :=
  Nat.find_min' (periodOf_exists σ x) ⟨hj0, hj⟩

/-- Powers of the period permutation fix the point. -/
theorem pow_periodOf_apply {α : Type*} [Fintype α] [DecidableEq α] (σ : Equiv.Perm α) (x : α)
    (t : ℕ) : ((σ ^ periodOf σ x) ^ t) x = x := by
  induction t with
  | zero => rfl
  | succ t ih => rw [pow_succ', Equiv.Perm.mul_apply, ih]; exact (periodOf_spec σ x).2

/-- A power's effect depends only on the exponent mod the period. -/
theorem pow_mod_periodOf {α : Type*} [Fintype α] [DecidableEq α] (σ : Equiv.Perm α) (x : α)
    (m : ℕ) : (σ ^ (m % periodOf σ x)) x = (σ ^ m) x := by
  conv_rhs => rw [← Nat.mod_add_div m (periodOf σ x)]
  rw [pow_add, Equiv.Perm.mul_apply, pow_mul, pow_periodOf_apply]

/-- A power fixing a point is a multiple of the period. -/
theorem periodOf_dvd_of_pow_fix {α : Type*} [Fintype α] [DecidableEq α] (σ : Equiv.Perm α) (x : α)
    {m : ℕ} (hm : (σ ^ m) x = x) : periodOf σ x ∣ m := by
  have hN := (periodOf_spec σ x).1
  have hm' : (σ ^ (m % periodOf σ x)) x = x := by
    rw [pow_mod_periodOf]; exact hm
  have h0 : m % periodOf σ x = 0 := by
    by_contra hc
    have h1 : 0 < m % periodOf σ x := Nat.pos_of_ne_zero hc
    have h2 := periodOf_min σ x h1 hm'
    have h3 := Nat.mod_lt m hN
    omega
  exact Nat.dvd_of_mod_eq_zero h0

/-- A SameCycle is realized by a natural power. -/
theorem sameCycle_nat {α : Type*} [Fintype α] {σ : Equiv.Perm α} {x y : α}
    (h : Equiv.Perm.SameCycle σ x y) : ∃ j : ℕ, (σ ^ j) x = y := by
  obtain ⟨k, hk⟩ := h
  by_cases hk0 : 0 ≤ k
  · exact ⟨k.toNat, by rw [← zpow_natCast, Int.toNat_of_nonneg hk0]; exact hk⟩
  · have hk0' : k < 0 := lt_of_not_ge hk0
    have hm : ((-k).toNat : ℤ) = -k := Int.toNat_of_nonneg (by omega)
    have hN : (1 : ℤ) ≤ (orderOf σ : ℤ) := by exact_mod_cast orderOf_pos σ
    have hj0 : 0 ≤ k + (orderOf σ : ℤ) * (-k).toNat := by
      rw [hm]
      have h6 : k + (orderOf σ : ℤ) * (-k) = -(k * ((orderOf σ : ℤ) - 1)) := by ring
      rw [h6]
      have h7 := mul_nonpos_of_nonpos_of_nonneg (show (k : ℤ) ≤ 0 by omega)
        (show (0 : ℤ) ≤ (orderOf σ : ℤ) - 1 by omega)
      omega
    refine ⟨(k + (orderOf σ : ℤ) * (-k).toNat).toNat, ?_⟩
    rw [← zpow_natCast, Int.toNat_of_nonneg hj0]
    have h3 : (σ ^ ((orderOf σ : ℤ) * (-k).toNat)) x = x := by
      rw [zpow_mul]
      have h4 : (σ ^ (orderOf σ : ℤ)) = 1 := by
        rw [zpow_natCast]; exact pow_orderOf_eq_one σ
      rw [h4]; simp
    have h2 : (σ ^ (k + (orderOf σ : ℤ) * (-k).toNat)) x = (σ ^ k) x := by
      rw [zpow_add, Equiv.Perm.mul_apply, h3]
    rw [h2]; exact hk

/-- The period of a point is the size of its class. -/
theorem periodOf_eq_card_cycleClass {α : Type*} [Fintype α] [DecidableEq α]
    (σ : Equiv.Perm α) (x : α) : periodOf σ x = (cycleClass σ x).card := by
  have hspec := periodOf_spec σ x
  have himg : cycleClass σ x =
      (Finset.range (periodOf σ x)).image (fun j => (σ ^ j) x) := by
    ext z
    constructor
    · intro hz
      obtain ⟨j, hj⟩ := sameCycle_nat ((mem_cycleClass σ x z).mp hz)
      exact Finset.mem_image.mpr ⟨j % periodOf σ x,
        Finset.mem_range.mpr (Nat.mod_lt j hspec.1), by
          rw [pow_mod_periodOf]; exact hj⟩
    · intro hz
      obtain ⟨j, -, hjz⟩ := Finset.mem_image.mp hz
      exact (mem_cycleClass σ x z).mpr ⟨(j : ℤ), by rw [zpow_natCast]; exact hjz⟩
  rw [himg, Finset.card_image_of_injOn, Finset.card_range]
  intro j hj j' hj' h
  rw [Finset.mem_coe, Finset.mem_range] at hj hj'
  by_cases hle : j ≤ j'
  · have hd : (σ ^ (j' - j)) x = x := by
      have h1 : (σ ^ j) ((σ ^ (j' - j)) x) = (σ ^ j) x := by
        rw [← Equiv.Perm.mul_apply, ← pow_add, Nat.add_sub_cancel' hle]
        exact h.symm
      exact (σ ^ j).injective h1
    by_cases hd0 : j' - j = 0
    · omega
    · have h2 := periodOf_min σ x (show 0 < j' - j by omega) hd
      omega
  · have hd : (σ ^ (j - j')) x = x := by
      have h1 : (σ ^ j') ((σ ^ (j - j')) x) = (σ ^ j') x := by
        rw [← Equiv.Perm.mul_apply, ← pow_add, Nat.add_sub_cancel' (by omega)]
        exact h
      exact (σ ^ j').injective h1
    by_cases hd0 : j - j' = 0
    · omega
    · have h2 := periodOf_min σ x (show 0 < j - j' by omega) hd
      omega

/-- The distance from x to y along the orbit, for reachable y. -/
noncomputable def distTo {α : Type*} [Fintype α] [DecidableEq α] (σ : Equiv.Perm α) (x y : α)
    (h : ∃ j : ℕ, (σ ^ j) x = y) : ℕ :=
  Nat.find h

theorem distTo_spec {α : Type*} [Fintype α] [DecidableEq α] {σ : Equiv.Perm α} {x y : α}
    (h : ∃ j : ℕ, (σ ^ j) x = y) : (σ ^ distTo σ x y h) x = y :=
  Nat.find_spec h

theorem distTo_min {α : Type*} [Fintype α] [DecidableEq α] {σ : Equiv.Perm α} {x y : α}
    (h : ∃ j : ℕ, (σ ^ j) x = y) {j : ℕ} (hj : (σ ^ j) x = y) :
    distTo σ x y h ≤ j :=
  Nat.find_min' h hj

theorem distTo_lt {α : Type*} [Fintype α] [DecidableEq α] {σ : Equiv.Perm α} {x y : α}
    (h : ∃ j : ℕ, (σ ^ j) x = y) : distTo σ x y h < periodOf σ x := by
  have hcopy : ∃ j : ℕ, (σ ^ j) x = y := h
  obtain ⟨j, hj⟩ := hcopy
  have h1 : (σ ^ (j % periodOf σ x)) x = y := by rw [pow_mod_periodOf]; exact hj
  have h2 := distTo_min h h1
  have h3 := Nat.mod_lt j (periodOf_spec σ x).1
  omega

theorem distTo_pos_of_ne {α : Type*} [Fintype α] [DecidableEq α] {σ : Equiv.Perm α} {x y : α}
    (h : ∃ j : ℕ, (σ ^ j) x = y) (hxy : y ≠ x) : 0 < distTo σ x y h := by
  by_contra hc
  have h0 : distTo σ x y h = 0 := by omega
  have hs := distTo_spec h
  rw [h0] at hs
  simp at hs
  exact hxy hs.symm

/-- The two distances between distinct points of one class add to
    the period. -/
theorem distTo_add_eq {α : Type*} [Fintype α] [DecidableEq α] {σ : Equiv.Perm α}
    {x y : α} (hxy : ∃ j : ℕ, (σ ^ j) x = y) (hyx : ∃ j : ℕ, (σ ^ j) y = x)
    (hne : y ≠ x) :
    distTo σ x y hxy + distTo σ y x hyx = periodOf σ x := by
  have h1 : (σ ^ (distTo σ y x hyx + distTo σ x y hxy)) x = x := by
    rw [pow_add, Equiv.Perm.mul_apply, distTo_spec, distTo_spec]
  have hdvd := periodOf_dvd_of_pow_fix σ x h1
  have hlt1 := distTo_lt hxy
  have hlt2 := distTo_lt hyx
  have hpos := distTo_pos_of_ne hxy hne
  have hperiod_y : periodOf σ y = periodOf σ x := by
    rw [periodOf_eq_card_cycleClass, periodOf_eq_card_cycleClass]
    congr 1
    apply cycleClass_eq_of_sameCycle
    exact ⟨distTo σ y x hyx, by rw [zpow_natCast]; exact distTo_spec hyx⟩
  rw [hperiod_y] at hlt2
  obtain ⟨q, hq⟩ := hdvd
  have hN := (periodOf_spec σ x).1
  rcases Nat.eq_zero_or_pos q with rfl | hqpos
  · simp at hq; omega
  · have hq1 : q = 1 := by
      by_contra hc
      have hge : 2 ≤ q := by omega
      have h2N : periodOf σ x * 2 ≤ periodOf σ x * q :=
        Nat.mul_le_mul_left _ hge
      omega
    rw [hq1, Nat.mul_one] at hq
    omega

/-- Classes away from a swap are unchanged by the swap. -/
theorem cycleClass_swap_of_notMem {α : Type*} [Fintype α] [DecidableEq α]
    {σ : Equiv.Perm α} {x y z : α}
    (hzx : z ∉ cycleClass σ x) (hzy : z ∉ cycleClass σ y) :
    cycleClass (σ * Equiv.swap x y) z = cycleClass σ z := by
  have hpow : ∀ j : ℕ, ((σ * Equiv.swap x y) ^ j) z = (σ ^ j) z := by
    intro j
    induction j with
    | zero => rfl
    | succ j ih =>
      rw [pow_succ', pow_succ', Equiv.Perm.mul_apply, Equiv.Perm.mul_apply, ih]
      have hmem : (σ ^ j) z ∉ cycleClass σ x ∧ (σ ^ j) z ∉ cycleClass σ y := by
        constructor <;> intro hcon
        · apply hzx
          have hcon' := (mem_cycleClass σ x _).mp hcon
          have hzz : Equiv.Perm.SameCycle σ z ((σ ^ j) z) :=
            ⟨(j : ℤ), by rw [zpow_natCast]⟩
          exact (mem_cycleClass σ x z).mpr (hcon'.trans hzz.symm)
        · apply hzy
          have hcon' := (mem_cycleClass σ y _).mp hcon
          have hzz : Equiv.Perm.SameCycle σ z ((σ ^ j) z) :=
            ⟨(j : ℤ), by rw [zpow_natCast]⟩
          exact (mem_cycleClass σ y z).mpr (hcon'.trans hzz.symm)
      have hne1 : (σ ^ j) z ≠ x := by
        intro he
        apply hmem.1
        have hzz : Equiv.Perm.SameCycle σ z ((σ ^ j) z) :=
          ⟨(j : ℤ), by rw [zpow_natCast]⟩
        exact (mem_cycleClass σ x _).mpr ((he ▸ hzz).symm.trans hzz)
      have hne2 : (σ ^ j) z ≠ y := by
        intro he
        apply hmem.2
        have hzz : Equiv.Perm.SameCycle σ z ((σ ^ j) z) :=
          ⟨(j : ℤ), by rw [zpow_natCast]⟩
        exact (mem_cycleClass σ y _).mpr ((he ▸ hzz).symm.trans hzz)
      rw [Equiv.Perm.mul_apply, Equiv.swap_apply_of_ne_of_ne hne1 hne2]
  ext w
  rw [mem_cycleClass, mem_cycleClass]
  constructor
  · intro h
    obtain ⟨j, hj⟩ := sameCycle_nat h
    exact ⟨(j : ℤ), by rw [zpow_natCast]; rw [hpow] at hj; exact hj⟩
  · intro h
    obtain ⟨j, hj⟩ := sameCycle_nat h
    exact ⟨(j : ℤ), by rw [zpow_natCast, hpow]; exact hj⟩

/-- The period at y equals the period at x when they share a class. -/
theorem periodOf_eq_of_sameCycle {α : Type*} [Fintype α] [DecidableEq α]
    {σ : Equiv.Perm α} {x y : α} (hsc : Equiv.Perm.SameCycle σ x y) :
    periodOf σ y = periodOf σ x := by
  rw [periodOf_eq_card_cycleClass, periodOf_eq_card_cycleClass,
    cycleClass_eq_of_sameCycle hsc]

/-- SPLIT ORBIT, x side: after the swap, the orbit of x runs along
    the σ-orbit of y, up to the complementary distance. -/
theorem tau_pow_split_x {α : Type*} [Fintype α] [DecidableEq α] {σ : Equiv.Perm α}
    {x y : α} (hxy : x ≠ y) (hsc : Equiv.Perm.SameCycle σ x y) :
    ∀ j : ℕ, j + 1 ≤ periodOf σ x - distTo σ x y (sameCycle_nat hsc) →
      ((σ * Equiv.swap x y) ^ (j + 1)) x = (σ ^ (j + 1)) y := by
  have hk_lt : distTo σ x y (sameCycle_nat hsc) < periodOf σ x := distTo_lt _
  have hk_spec : (σ ^ distTo σ x y (sameCycle_nat hsc)) x = y := distTo_spec _
  have hper : periodOf σ y = periodOf σ x := periodOf_eq_of_sameCycle hsc
  intro j
  induction j with
  | zero =>
    intro _
    rw [pow_one, pow_one, Equiv.Perm.mul_apply, Equiv.swap_apply_left]
  | succ j ih =>
    intro hj
    have hj' : j + 1 ≤ periodOf σ x - distTo σ x y (sameCycle_nat hsc) := by omega
    have hstep : ((σ * Equiv.swap x y) ^ (j + 1)) x = (σ ^ (j + 1)) y := ih hj'
    have hne_y : (σ ^ (j + 1)) y ≠ y := by
      intro he
      have h1 := periodOf_min σ y (show 0 < j + 1 by omega) he
      omega
    have hne_x : (σ ^ (j + 1)) y ≠ x := by
      intro he
      have h2 : (σ ^ (j + 1 + distTo σ x y (sameCycle_nat hsc))) x = x := by
        rw [pow_add, Equiv.Perm.mul_apply, hk_spec]
        exact he
      have h3 := periodOf_min σ x (show 0 < j + 1 + distTo σ x y (sameCycle_nat hsc)
        by omega) h2
      omega
    rw [pow_succ', Equiv.Perm.mul_apply, hstep, Equiv.Perm.mul_apply,
      Equiv.swap_apply_of_ne_of_ne hne_x hne_y]
    conv_rhs => rw [pow_succ', Equiv.Perm.mul_apply]

/-- SPLIT ORBIT, y side: after the swap, the orbit of y runs along
    the σ-orbit of x, up to the distance. -/
theorem tau_pow_split_y {α : Type*} [Fintype α] [DecidableEq α] {σ : Equiv.Perm α}
    {x y : α} (hxy : x ≠ y) (hsc : Equiv.Perm.SameCycle σ x y) :
    ∀ j : ℕ, j + 1 ≤ distTo σ x y (sameCycle_nat hsc) →
      ((σ * Equiv.swap x y) ^ (j + 1)) y = (σ ^ (j + 1)) x := by
  have hk_lt : distTo σ x y (sameCycle_nat hsc) < periodOf σ x := distTo_lt _
  intro j
  induction j with
  | zero =>
    intro _
    rw [pow_one, pow_one, Equiv.Perm.mul_apply, Equiv.swap_apply_right]
  | succ j ih =>
    intro hj
    have hj' : j + 1 ≤ distTo σ x y (sameCycle_nat hsc) := by omega
    have hstep : ((σ * Equiv.swap x y) ^ (j + 1)) y = (σ ^ (j + 1)) x := ih hj'
    have hne_x : (σ ^ (j + 1)) x ≠ x := by
      intro he
      have h1 := periodOf_min σ x (show 0 < j + 1 by omega) he
      omega
    have hne_y : (σ ^ (j + 1)) x ≠ y := by
      intro he
      have h1 := distTo_min (sameCycle_nat hsc) he
      omega
    rw [pow_succ', Equiv.Perm.mul_apply, hstep, Equiv.Perm.mul_apply,
      Equiv.swap_apply_of_ne_of_ne hne_x hne_y]
    conv_rhs => rw [pow_succ', Equiv.Perm.mul_apply]

/-- Powers are injective below the period. -/
theorem injOn_pow_period {α : Type*} [Fintype α] [DecidableEq α] (σ : Equiv.Perm α)
    (z : α) : Set.InjOn (fun j => (σ ^ j) z) (Finset.Iio (periodOf σ z)) := by
  intro j hj j' hj' h
  rw [Finset.mem_coe, Finset.mem_Iio] at hj hj'
  by_cases hle : j ≤ j'
  · have hd : (σ ^ (j' - j)) z = z := by
      have h1 : (σ ^ j) ((σ ^ (j' - j)) z) = (σ ^ j) z := by
        rw [← Equiv.Perm.mul_apply, ← pow_add, Nat.add_sub_cancel' hle]
        exact h.symm
      exact (σ ^ j).injective h1
    by_cases hd0 : j' - j = 0
    · omega
    · have h2 := periodOf_min σ z (show 0 < j' - j by omega) hd
      omega
  · have hd : (σ ^ (j - j')) z = z := by
      have h1 : (σ ^ j') ((σ ^ (j - j')) z) = (σ ^ j') z := by
        rw [← Equiv.Perm.mul_apply, ← pow_add, Nat.add_sub_cancel' (by omega)]
        exact h
      exact (σ ^ j').injective h1
    by_cases hd0 : j - j' = 0
    · omega
    · have h2 := periodOf_min σ z (show 0 < j - j' by omega) hd
      omega

/-- In the split case, the complementary power of y is x. -/
theorem pow_sub_distTo {α : Type*} [Fintype α] [DecidableEq α] {σ : Equiv.Perm α}
    {x y : α} (hsc : Equiv.Perm.SameCycle σ x y) :
    (σ ^ (periodOf σ x - distTo σ x y (sameCycle_nat hsc))) y = x := by
  have hk_lt : distTo σ x y (sameCycle_nat hsc) < periodOf σ x := distTo_lt _
  have h1 : (σ ^ (periodOf σ x - distTo σ x y (sameCycle_nat hsc))) y =
      (σ ^ (periodOf σ x - distTo σ x y (sameCycle_nat hsc) +
        distTo σ x y (sameCycle_nat hsc))) x := by
    rw [pow_add, Equiv.Perm.mul_apply, distTo_spec]
  rw [h1, Nat.sub_add_cancel hk_lt.le, (periodOf_spec σ x).2]

/-- SPLIT CLASS, x side: the τ-class of x is the arc of σ-powers
    of y between 1 and the complementary distance. -/
theorem cycleClass_swap_split_x {α : Type*} [Fintype α] [DecidableEq α]
    {σ : Equiv.Perm α} {x y : α} (hxy : x ≠ y) (hsc : Equiv.Perm.SameCycle σ x y) :
    cycleClass (σ * Equiv.swap x y) x =
      (Finset.Icc 1 (periodOf σ x - distTo σ x y (sameCycle_nat hsc))).image
        (fun j => (σ ^ j) y) := by
  have hk_lt : distTo σ x y (sameCycle_nat hsc) < periodOf σ x := distTo_lt _
  have hk_pos : 0 < distTo σ x y (sameCycle_nat hsc) :=
    distTo_pos_of_ne _ (Ne.symm hxy)
  have hper : periodOf σ y = periodOf σ x := periodOf_eq_of_sameCycle hsc
  have hNk : (σ ^ (periodOf σ x - distTo σ x y (sameCycle_nat hsc))) y = x :=
    pow_sub_distTo hsc
  have key : ∀ j : ℕ, ((σ * Equiv.swap x y) ^ j) x ∈
      (Finset.Icc 1 (periodOf σ x - distTo σ x y (sameCycle_nat hsc))).image
        (fun j => (σ ^ j) y) := by
    intro j
    induction j with
    | zero =>
      show x ∈ _
      exact Finset.mem_image.mpr ⟨periodOf σ x - distTo σ x y (sameCycle_nat hsc),
        Finset.mem_Icc.mpr ⟨by omega, le_refl _⟩, hNk⟩
    | succ j ih =>
      rw [pow_succ', Equiv.Perm.mul_apply]
      obtain ⟨m, hm, hmeq⟩ := Finset.mem_image.mp ih
      have hm' := Finset.mem_Icc.mp hm
      rw [← hmeq]
      by_cases hmx : (σ ^ m) y = x
      · rw [hmx]
        refine Finset.mem_image.mpr ⟨1, Finset.mem_Icc.mpr ⟨le_refl 1, by omega⟩, ?_⟩
        rw [pow_one, Equiv.Perm.mul_apply, Equiv.swap_apply_left]
      · by_cases hmy : (σ ^ m) y = y
        · exfalso
          have h1 := periodOf_min σ y (show 0 < m by omega) hmy
          omega
        · have hmne : m ≠ periodOf σ x - distTo σ x y (sameCycle_nat hsc) :=
            fun he => hmx (by rw [he]; exact hNk)
          rw [Equiv.Perm.mul_apply, Equiv.swap_apply_of_ne_of_ne hmx hmy]
          refine Finset.mem_image.mpr ⟨m + 1,
            Finset.mem_Icc.mpr ⟨by omega, by omega⟩, ?_⟩
          rw [pow_succ', Equiv.Perm.mul_apply]
  ext z
  constructor
  · intro hz
    obtain ⟨j, hj⟩ := sameCycle_nat ((mem_cycleClass _ _ _).mp hz)
    exact hj ▸ key j
  · intro hz
    obtain ⟨j, hj, hjz⟩ := Finset.mem_image.mp hz
    have hj' := Finset.mem_Icc.mp hj
    refine (mem_cycleClass _ _ _).mpr ⟨(j : ℤ), ?_⟩
    rw [zpow_natCast]
    have h2 := tau_pow_split_x hxy hsc (j - 1) (by omega)
    rw [Nat.sub_add_cancel hj'.1] at h2
    rw [h2]; exact hjz

/-- SPLIT CLASS, y side: the τ-class of y is the arc of σ-powers
    of x between 1 and the distance. -/
theorem cycleClass_swap_split_y {α : Type*} [Fintype α] [DecidableEq α]
    {σ : Equiv.Perm α} {x y : α} (hxy : x ≠ y) (hsc : Equiv.Perm.SameCycle σ x y) :
    cycleClass (σ * Equiv.swap x y) y =
      (Finset.Icc 1 (distTo σ x y (sameCycle_nat hsc))).image
        (fun j => (σ ^ j) x) := by
  have hk_lt : distTo σ x y (sameCycle_nat hsc) < periodOf σ x := distTo_lt _
  have hk_pos : 0 < distTo σ x y (sameCycle_nat hsc) :=
    distTo_pos_of_ne _ (Ne.symm hxy)
  have key : ∀ j : ℕ, ((σ * Equiv.swap x y) ^ j) y ∈
      (Finset.Icc 1 (distTo σ x y (sameCycle_nat hsc))).image
        (fun j => (σ ^ j) x) := by
    intro j
    induction j with
    | zero =>
      show y ∈ _
      exact Finset.mem_image.mpr ⟨distTo σ x y (sameCycle_nat hsc),
        Finset.mem_Icc.mpr ⟨hk_pos, le_refl _⟩, distTo_spec _⟩
    | succ j ih =>
      rw [pow_succ', Equiv.Perm.mul_apply]
      obtain ⟨m, hm, hmeq⟩ := Finset.mem_image.mp ih
      have hm' := Finset.mem_Icc.mp hm
      rw [← hmeq]
      by_cases hmy : (σ ^ m) x = y
      · rw [hmy]
        refine Finset.mem_image.mpr ⟨1, Finset.mem_Icc.mpr ⟨le_refl 1, by omega⟩, ?_⟩
        rw [pow_one, Equiv.Perm.mul_apply, Equiv.swap_apply_right]
      · by_cases hmx : (σ ^ m) x = x
        · exfalso
          have h1 := periodOf_min σ x (show 0 < m by omega) hmx
          omega
        · have hmne : m ≠ distTo σ x y (sameCycle_nat hsc) :=
            fun he => hmy (by rw [he]; exact distTo_spec _)
          rw [Equiv.Perm.mul_apply, Equiv.swap_apply_of_ne_of_ne hmx hmy]
          refine Finset.mem_image.mpr ⟨m + 1,
            Finset.mem_Icc.mpr ⟨by omega, by omega⟩, ?_⟩
          rw [pow_succ', Equiv.Perm.mul_apply]
  ext z
  constructor
  · intro hz
    obtain ⟨j, hj⟩ := sameCycle_nat ((mem_cycleClass _ _ _).mp hz)
    exact hj ▸ key j
  · intro hz
    obtain ⟨j, hj, hjz⟩ := Finset.mem_image.mp hz
    have hj' := Finset.mem_Icc.mp hj
    refine (mem_cycleClass _ _ _).mpr ⟨(j : ℤ), ?_⟩
    rw [zpow_natCast]
    have h2 := tau_pow_split_y hxy hsc (j - 1) (by omega)
    rw [Nat.sub_add_cancel hj'.1] at h2
    rw [h2]; exact hjz

/-- The two split arcs are disjoint. -/
theorem split_arcs_disjoint {α : Type*} [Fintype α] [DecidableEq α]
    {σ : Equiv.Perm α} {x y : α} (hxy : x ≠ y) (hsc : Equiv.Perm.SameCycle σ x y) :
    Disjoint
      ((Finset.Icc 1 (periodOf σ x - distTo σ x y (sameCycle_nat hsc))).image
        (fun j => (σ ^ j) y))
      ((Finset.Icc 1 (distTo σ x y (sameCycle_nat hsc))).image
        (fun j => (σ ^ j) x)) := by
  have hk_lt : distTo σ x y (sameCycle_nat hsc) < periodOf σ x := distTo_lt _
  have hk_pos : 0 < distTo σ x y (sameCycle_nat hsc) :=
    distTo_pos_of_ne _ (Ne.symm hxy)
  have hper : periodOf σ y = periodOf σ x := periodOf_eq_of_sameCycle hsc
  have hNk : (σ ^ (periodOf σ x - distTo σ x y (sameCycle_nat hsc))) y = x :=
    pow_sub_distTo hsc
  rw [Finset.disjoint_left]
  intro z hzA hzB
  obtain ⟨j, hj, hjz⟩ := Finset.mem_image.mp hzA
  obtain ⟨m, hm, hmz⟩ := Finset.mem_image.mp hzB
  have hj' := Finset.mem_Icc.mp hj
  have hm' := Finset.mem_Icc.mp hm
  have heq : (σ ^ j) y =
      (σ ^ (m + (periodOf σ x - distTo σ x y (sameCycle_nat hsc)))) y := by
    have e1 : (σ ^ m) x =
        (σ ^ (m + (periodOf σ x - distTo σ x y (sameCycle_nat hsc)))) y := by
      conv_lhs => rw [← hNk]
      rw [← Equiv.Perm.mul_apply, ← pow_add]
    exact hjz.trans (hmz.symm.trans e1)
  have hd : (σ ^ (m + (periodOf σ x - distTo σ x y (sameCycle_nat hsc)) - j)) y
      = y := by
    have h3 : (σ ^ j) ((σ ^ (m + (periodOf σ x - distTo σ x y (sameCycle_nat hsc))
        - j)) y) = (σ ^ j) y := by
      rw [← Equiv.Perm.mul_apply, ← pow_add,
        Nat.add_sub_cancel' (by omega)]
      exact heq.symm
    exact (σ ^ j).injective h3
  have h4 := periodOf_min σ y
    (show 0 < m + (periodOf σ x - distTo σ x y (sameCycle_nat hsc)) - j by omega) hd
  have h8 : periodOf σ x ≤
      m + (periodOf σ x - distTo σ x y (sameCycle_nat hsc)) - j := hper ▸ h4
  have h6 : m + (periodOf σ x - distTo σ x y (sameCycle_nat hsc)) ≤
      periodOf σ x :=
    le_trans (Nat.add_le_add_right hm'.2 _) (le_of_eq (Nat.add_sub_cancel' hk_lt.le))
  have h9 : m + (periodOf σ x - distTo σ x y (sameCycle_nat hsc)) - j <
      m + (periodOf σ x - distTo σ x y (sameCycle_nat hsc)) :=
    Nat.sub_lt (lt_of_lt_of_le hm'.1 (Nat.le_add_right _ _)) hj'.1
  exact absurd (lt_of_lt_of_le h9 h6) (not_lt_of_ge h8)

/-- The two split arcs cover the σ-class. -/
theorem split_arcs_union {α : Type*} [Fintype α] [DecidableEq α]
    {σ : Equiv.Perm α} {x y : α} (hxy : x ≠ y) (hsc : Equiv.Perm.SameCycle σ x y) :
    (Finset.Icc 1 (periodOf σ x - distTo σ x y (sameCycle_nat hsc))).image
        (fun j => (σ ^ j) y) ∪
      (Finset.Icc 1 (distTo σ x y (sameCycle_nat hsc))).image
        (fun j => (σ ^ j) x) = cycleClass σ x := by
  have hk_lt : distTo σ x y (sameCycle_nat hsc) < periodOf σ x := distTo_lt _
  have hk_pos : 0 < distTo σ x y (sameCycle_nat hsc) :=
    distTo_pos_of_ne _ (Ne.symm hxy)
  have hper : periodOf σ y = periodOf σ x := periodOf_eq_of_sameCycle hsc
  have hdisj := split_arcs_disjoint hxy hsc
  have hcardA : ((Finset.Icc 1 (periodOf σ x - distTo σ x y (sameCycle_nat hsc))).image
      (fun j => (σ ^ j) y)).card =
      periodOf σ x - distTo σ x y (sameCycle_nat hsc) := by
    rw [Finset.card_image_of_injOn, Nat.card_Icc]
    · simp
    · exact Set.InjOn.mono (fun j hj => by
        rw [Finset.mem_coe, Finset.mem_Iio]
        have hj' := Finset.mem_Icc.mp (Finset.mem_coe.mp hj)
        omega) (injOn_pow_period σ y)
  have hcardB : ((Finset.Icc 1 (distTo σ x y (sameCycle_nat hsc))).image
      (fun j => (σ ^ j) x)).card = distTo σ x y (sameCycle_nat hsc) := by
    rw [Finset.card_image_of_injOn, Nat.card_Icc]
    · simp
    · exact Set.InjOn.mono (fun j hj => by
        rw [Finset.mem_coe, Finset.mem_Iio]
        have hj' := Finset.mem_Icc.mp (Finset.mem_coe.mp hj)
        omega) (injOn_pow_period σ x)
  apply Finset.eq_of_subset_of_card_le
  · intro z hz
    rw [Finset.mem_union] at hz
    rcases hz with hz | hz
    · obtain ⟨j, -, hjz⟩ := Finset.mem_image.mp hz
      exact (mem_cycleClass σ x z).mpr (hsc.trans ⟨(j : ℤ), by
        rw [zpow_natCast]; exact hjz⟩)
    · obtain ⟨j, -, hjz⟩ := Finset.mem_image.mp hz
      exact (mem_cycleClass σ x z).mpr ⟨(j : ℤ), by rw [zpow_natCast]; exact hjz⟩
  · rw [Finset.card_union_of_disjoint hdisj, hcardA, hcardB,
      periodOf_eq_card_cycleClass]
    omega

/-- Card of the x-side split arc. -/
theorem split_arcA_card {α : Type*} [Fintype α] [DecidableEq α] {σ : Equiv.Perm α}
    {x y : α} (hxy : x ≠ y) (hsc : Equiv.Perm.SameCycle σ x y) :
    ((Finset.Icc 1 (periodOf σ x - distTo σ x y (sameCycle_nat hsc))).image
      (fun j => (σ ^ j) y)).card =
      periodOf σ x - distTo σ x y (sameCycle_nat hsc) := by
  have hk_lt : distTo σ x y (sameCycle_nat hsc) < periodOf σ x := distTo_lt _
  have hk_pos : 0 < distTo σ x y (sameCycle_nat hsc) :=
    distTo_pos_of_ne _ (Ne.symm hxy)
  have hper : periodOf σ y = periodOf σ x := periodOf_eq_of_sameCycle hsc
  rw [Finset.card_image_of_injOn, Nat.card_Icc]
  · simp
  · exact Set.InjOn.mono (fun j hj => by
      rw [Finset.mem_coe, Finset.mem_Iio]
      have hj' := Finset.mem_Icc.mp (Finset.mem_coe.mp hj)
      omega) (injOn_pow_period σ y)

/-- Card of the y-side split arc. -/
theorem split_arcB_card {α : Type*} [Fintype α] [DecidableEq α] {σ : Equiv.Perm α}
    {x y : α} (hxy : x ≠ y) (hsc : Equiv.Perm.SameCycle σ x y) :
    ((Finset.Icc 1 (distTo σ x y (sameCycle_nat hsc))).image
      (fun j => (σ ^ j) x)).card = distTo σ x y (sameCycle_nat hsc) := by
  have hk_lt : distTo σ x y (sameCycle_nat hsc) < periodOf σ x := distTo_lt _
  rw [Finset.card_image_of_injOn, Nat.card_Icc]
  · simp
  · exact Set.InjOn.mono (fun j hj => by
      rw [Finset.mem_coe, Finset.mem_Iio]
      have hj' := Finset.mem_Icc.mp (Finset.mem_coe.mp hj)
      omega) (injOn_pow_period σ x)

/-- The τ-classes in the split case: the two arcs, plus every
    σ-class except the split one. -/
theorem image_cycleClass_swap_split {α : Type*} [Fintype α] [DecidableEq α]
    {σ : Equiv.Perm α} {x y : α} (hxy : x ≠ y) (hsc : Equiv.Perm.SameCycle σ x y) :
    Finset.univ.image (cycleClass (σ * Equiv.swap x y)) =
      insert (cycleClass (σ * Equiv.swap x y) x)
        (insert (cycleClass (σ * Equiv.swap x y) y)
          ((Finset.univ.image (cycleClass σ)).erase (cycleClass σ x))) := by
  have hCy : cycleClass σ y = cycleClass σ x := (cycleClass_eq_of_sameCycle hsc).symm
  have hunion : cycleClass (σ * Equiv.swap x y) x ∪
        cycleClass (σ * Equiv.swap x y) y = cycleClass σ x := by
    rw [cycleClass_swap_split_x hxy hsc, cycleClass_swap_split_y hxy hsc]
    exact split_arcs_union hxy hsc
  ext D
  constructor
  · intro hD
    obtain ⟨z, -, hDz⟩ := Finset.mem_image.mp hD
    by_cases hzC : z ∈ cycleClass σ x
    · have hzU : z ∈ cycleClass (σ * Equiv.swap x y) x ∪
          cycleClass (σ * Equiv.swap x y) y := by rw [hunion]; exact hzC
      rw [Finset.mem_union] at hzU
      rcases hzU with hz | hz
      · have hDA : D = cycleClass (σ * Equiv.swap x y) x := by
          rw [← hDz]
          exact (cycleClass_eq_of_sameCycle ((mem_cycleClass _ _ _).mp hz)).symm
        rw [hDA]; exact Finset.mem_insert_self _ _
      · have hDB : D = cycleClass (σ * Equiv.swap x y) y := by
          rw [← hDz]
          exact (cycleClass_eq_of_sameCycle ((mem_cycleClass _ _ _).mp hz)).symm
        rw [hDB]; exact Finset.mem_insert_of_mem (Finset.mem_insert_self _ _)
    · have hzCy : z ∉ cycleClass σ y := hCy ▸ hzC
      have hDz' : D = cycleClass σ z := by
        rw [← hDz]; exact cycleClass_swap_of_notMem hzC hzCy
      refine Finset.mem_insert_of_mem (Finset.mem_insert_of_mem ?_)
      rw [Finset.mem_erase]
      refine ⟨?_, Finset.mem_image.mpr ⟨z, Finset.mem_univ z, hDz'.symm⟩⟩
      intro hDC
      apply hzC
      rw [← hDC, hDz']
      exact (mem_cycleClass σ z z).mpr (Equiv.Perm.SameCycle.refl σ z)
  · intro hD
    rw [Finset.mem_insert, Finset.mem_insert] at hD
    rcases hD with rfl | rfl | hD
    · exact Finset.mem_image.mpr ⟨x, Finset.mem_univ x, rfl⟩
    · exact Finset.mem_image.mpr ⟨y, Finset.mem_univ y, rfl⟩
    · rw [Finset.mem_erase] at hD
      obtain ⟨w, -, hDw⟩ := Finset.mem_image.mp hD.2
      refine Finset.mem_image.mpr ⟨w, Finset.mem_univ w, ?_⟩
      have hwC : w ∉ cycleClass σ x := by
        intro hw
        apply hD.1
        rw [← hDw]
        exact (cycleClass_eq_of_sameCycle ((mem_cycleClass _ _ _).mp hw)).symm
      have hwCy : w ∉ cycleClass σ y := hCy ▸ hwC
      rw [← hDw]
      exact cycleClass_swap_of_notMem hwC hwCy

/-- SPLIT COUNTING: bigClassCount under a swap inside one class. -/
theorem bigClassCount_swap_split {α : Type*} [Fintype α] [DecidableEq α]
    {σ : Equiv.Perm α} {x y : α} (hxy : x ≠ y) (hsc : Equiv.Perm.SameCycle σ x y) :
    (bigClassCount (σ * Equiv.swap x y) : ℤ) = (bigClassCount σ : ℤ)
      + (if 2 ≤ periodOf σ x - distTo σ x y (sameCycle_nat hsc) then 1 else 0)
      + (if 2 ≤ distTo σ x y (sameCycle_nat hsc) then 1 else 0)
      - (if 2 ≤ periodOf σ x then 1 else 0) := by
  have hCy : cycleClass σ y = cycleClass σ x := (cycleClass_eq_of_sameCycle hsc).symm
  have hAcard : (cycleClass (σ * Equiv.swap x y) x).card =
      periodOf σ x - distTo σ x y (sameCycle_nat hsc) := by
    rw [cycleClass_swap_split_x hxy hsc]; exact split_arcA_card hxy hsc
  have hBcard : (cycleClass (σ * Equiv.swap x y) y).card =
      distTo σ x y (sameCycle_nat hsc) := by
    rw [cycleClass_swap_split_y hxy hsc]; exact split_arcB_card hxy hsc
  have hCcard : (cycleClass σ x).card = periodOf σ x :=
    (periodOf_eq_card_cycleClass σ x).symm
  have hAx : x ∈ cycleClass (σ * Equiv.swap x y) x :=
    (mem_cycleClass _ _ _).mpr (Equiv.Perm.SameCycle.refl _ x)
  have hAy : y ∈ cycleClass (σ * Equiv.swap x y) y :=
    (mem_cycleClass _ _ _).mpr (Equiv.Perm.SameCycle.refl _ y)
  have hdisj : Disjoint (cycleClass (σ * Equiv.swap x y) x)
      (cycleClass (σ * Equiv.swap x y) y) := by
    rw [cycleClass_swap_split_x hxy hsc, cycleClass_swap_split_y hxy hsc]
    exact split_arcs_disjoint hxy hsc
  have hAneB : cycleClass (σ * Equiv.swap x y) x ≠
      cycleClass (σ * Equiv.swap x y) y := by
    intro hAB
    have hAy' : y ∈ cycleClass (σ * Equiv.swap x y) x := by
      rw [hAB]; exact hAy
    exact (Finset.disjoint_left.mp hdisj) hAy' hAy
  have hyA_of_AC : cycleClass (σ * Equiv.swap x y) x = cycleClass σ x →
      y ∈ cycleClass (σ * Equiv.swap x y) x := by
    intro hAC
    have hyC : y ∈ cycleClass σ x := (mem_cycleClass _ _ _).mpr hsc
    rw [← hAC] at hyC
    exact hyC
  have hxB_of_BC : cycleClass (σ * Equiv.swap x y) y = cycleClass σ x →
      x ∈ cycleClass (σ * Equiv.swap x y) y := by
    intro hBC
    have hxC : x ∈ cycleClass σ x :=
      (mem_cycleClass _ _ _).mpr (Equiv.Perm.SameCycle.refl _ x)
    rw [← hBC] at hxC
    exact hxC
  have hAnotS : cycleClass (σ * Equiv.swap x y) x ∉
      Finset.univ.image (cycleClass σ) := by
    intro h
    obtain ⟨w, -, hw⟩ := Finset.mem_image.mp h
    have hAx' : x ∈ cycleClass σ w := by rw [hw]; exact hAx
    have hAC : cycleClass (σ * Equiv.swap x y) x = cycleClass σ x :=
      hw.symm.trans (cycleClass_eq_of_sameCycle ((mem_cycleClass _ _ _).mp hAx'))
    exact (Finset.disjoint_left.mp hdisj) (hyA_of_AC hAC) hAy
  have hBnotS : cycleClass (σ * Equiv.swap x y) y ∉
      Finset.univ.image (cycleClass σ) := by
    intro h
    obtain ⟨w, -, hw⟩ := Finset.mem_image.mp h
    have hAy' : y ∈ cycleClass σ w := by rw [hw]; exact hAy
    have hBC : cycleClass (σ * Equiv.swap x y) y = cycleClass σ x :=
      hw.symm.trans ((cycleClass_eq_of_sameCycle
        ((mem_cycleClass _ _ _).mp hAy')).trans hCy)
    exact (Finset.disjoint_left.mp hdisj) hAx (hxB_of_BC hBC)
  have hAnotF : cycleClass (σ * Equiv.swap x y) x ∉
      insert (cycleClass (σ * Equiv.swap x y) y)
        ((Finset.univ.image (cycleClass σ)).erase (cycleClass σ x)) := by
    rw [Finset.mem_insert, Finset.mem_erase]
    push_neg
    exact ⟨hAneB, fun _ => hAnotS⟩
  have hBnot : cycleClass (σ * Equiv.swap x y) y ∉
      (Finset.univ.image (cycleClass σ)).erase (cycleClass σ x) :=
    fun h => hBnotS (Finset.mem_erase.mp h).2
  have hstep : ∀ (D₀ : Finset α) (s : Finset (Finset α)), D₀ ∉ s →
      ((insert D₀ s).filter (fun D => 2 ≤ D.card)).card =
      (s.filter (fun D => 2 ≤ D.card)).card + (if 2 ≤ D₀.card then 1 else 0) := by
    intro D₀ s hs
    rw [Finset.filter_insert]
    split_ifs with h2
    · rw [Finset.card_insert_of_notMem
        (fun h => hs (Finset.mem_filter.mp h).1)]
    · rw [add_zero]
  have hCerase : (((Finset.univ.image (cycleClass σ)).filter
        (fun D => 2 ≤ D.card)).erase (cycleClass σ x)).card =
      ((Finset.univ.image (cycleClass σ)).filter (fun D => 2 ≤ D.card)).card
        - (if 2 ≤ (cycleClass σ x).card then 1 else 0) := by
    by_cases hC2 : 2 ≤ (cycleClass σ x).card
    · have hCmem : cycleClass σ x ∈ (Finset.univ.image (cycleClass σ)).filter
          (fun D => 2 ≤ D.card) :=
        Finset.mem_filter.mpr ⟨Finset.mem_image.mpr ⟨x, Finset.mem_univ x, rfl⟩, hC2⟩
      rw [Finset.card_erase_of_mem hCmem, if_pos hC2]
    · have hCnot : cycleClass σ x ∉ (Finset.univ.image (cycleClass σ)).filter
          (fun D => 2 ≤ D.card) :=
        fun h => hC2 (Finset.mem_filter.mp h).2
      rw [Finset.erase_eq_of_notMem hCnot, if_neg hC2, Nat.sub_zero]
  have hle : (if 2 ≤ (cycleClass σ x).card then (1 : ℕ) else 0) ≤
      ((Finset.univ.image (cycleClass σ)).filter (fun D => 2 ≤ D.card)).card
        + (if 2 ≤ (cycleClass (σ * Equiv.swap x y) x).card then 1 else 0)
        + (if 2 ≤ (cycleClass (σ * Equiv.swap x y) y).card then 1 else 0) := by
    by_cases hC2 : 2 ≤ (cycleClass σ x).card
    · rw [if_pos hC2]
      have hCmem : cycleClass σ x ∈ (Finset.univ.image (cycleClass σ)).filter
          (fun D => 2 ≤ D.card) :=
        Finset.mem_filter.mpr ⟨Finset.mem_image.mpr ⟨x, Finset.mem_univ x, rfl⟩, hC2⟩
      have hpos := Finset.card_pos.mpr ⟨cycleClass σ x, hCmem⟩
      omega
    · rw [if_neg hC2]; exact Nat.zero_le _
  have hmain : ((Finset.univ.image (cycleClass (σ * Equiv.swap x y))).filter
        (fun D => 2 ≤ D.card)).card =
      ((Finset.univ.image (cycleClass σ)).filter (fun D => 2 ≤ D.card)).card
        + (if 2 ≤ (cycleClass (σ * Equiv.swap x y) x).card then 1 else 0)
        + (if 2 ≤ (cycleClass (σ * Equiv.swap x y) y).card then 1 else 0)
        - (if 2 ≤ (cycleClass σ x).card then 1 else 0) := by
    rw [image_cycleClass_swap_split hxy hsc, hstep _ _ hAnotF, hstep _ _ hBnot,
      Finset.filter_erase, hCerase]
    by_cases hC2 : 2 ≤ (cycleClass σ x).card
    · have hX1 : 1 ≤ ((Finset.univ.image (cycleClass σ)).filter
          (fun D => 2 ≤ D.card)).card :=
        Finset.card_pos.mpr ⟨cycleClass σ x,
          Finset.mem_filter.mpr ⟨Finset.mem_image.mpr ⟨x, Finset.mem_univ x, rfl⟩, hC2⟩⟩
      simp only [hC2, if_true, if_false]
      omega
    · simp only [hC2, if_true, if_false]
      omega
  have cS : (bigClassCount σ : ℤ) =
      (((Finset.univ.image (cycleClass σ)).filter (fun D => 2 ≤ D.card)).card : ℤ) :=
    rfl
  have cSτ : (bigClassCount (σ * Equiv.swap x y) : ℤ) =
      (((Finset.univ.image (cycleClass (σ * Equiv.swap x y))).filter
        (fun D => 2 ≤ D.card)).card : ℤ) := rfl
  rw [cSτ, cS, hmain, Nat.cast_sub hle, Nat.cast_add, Nat.cast_add, hAcard,
    hBcard, hCcard]
  split_ifs <;> simp_all

/-- One insert step for the big-class count. -/
theorem filter_insert_card {α : Type*} [Fintype α] [DecidableEq α]
    (D₀ : Finset α) (s : Finset (Finset α)) (hs : D₀ ∉ s) :
    ((insert D₀ s).filter (fun D => 2 ≤ D.card)).card =
    (s.filter (fun D => 2 ≤ D.card)).card + (if 2 ≤ D₀.card then 1 else 0) := by
  rw [Finset.filter_insert]
  split_ifs with h2
  · rw [Finset.card_insert_of_notMem (fun h => hs (Finset.mem_filter.mp h).1)]
  · rw [add_zero]

/-- MERGE ORBIT, x side: below the y-period, the τ-orbit of x is
    the σ-orbit of y. -/
theorem tau_pow_merge_x {α : Type*} [Fintype α] [DecidableEq α] {σ : Equiv.Perm α}
    {x y : α} (hxy : x ≠ y) (hns : ¬ Equiv.Perm.SameCycle σ x y) :
    ∀ j : ℕ, j + 1 ≤ periodOf σ y →
      ((σ * Equiv.swap x y) ^ (j + 1)) x = (σ ^ (j + 1)) y := by
  intro j
  induction j with
  | zero =>
    intro _
    rw [pow_one, pow_one, Equiv.Perm.mul_apply, Equiv.swap_apply_left]
  | succ j ih =>
    intro hbound
    have ih' := ih (by omega)
    have hne_x : (σ ^ (j + 1)) y ≠ x := by
      intro h
      exact hns (Equiv.Perm.SameCycle.symm ⟨((j + 1 : ℕ) : ℤ), by
        rw [zpow_natCast]; exact h⟩)
    have hne_y : (σ ^ (j + 1)) y ≠ y := by
      intro h
      have h1 := periodOf_min σ y (by omega) h
      omega
    rw [pow_succ', Equiv.Perm.mul_apply, ih', Equiv.Perm.mul_apply,
      Equiv.swap_apply_of_ne_of_ne hne_x hne_y]
    conv_rhs => rw [pow_succ', Equiv.Perm.mul_apply]

/-- MERGE ORBIT, y side. -/
theorem tau_pow_merge_y {α : Type*} [Fintype α] [DecidableEq α] {σ : Equiv.Perm α}
    {x y : α} (hxy : x ≠ y) (hns : ¬ Equiv.Perm.SameCycle σ x y) :
    ∀ j : ℕ, j + 1 ≤ periodOf σ x →
      ((σ * Equiv.swap x y) ^ (j + 1)) y = (σ ^ (j + 1)) x := by
  intro j
  induction j with
  | zero =>
    intro _
    rw [pow_one, pow_one, Equiv.Perm.mul_apply, Equiv.swap_apply_right]
  | succ j ih =>
    intro hbound
    have ih' := ih (by omega)
    have hne_y : (σ ^ (j + 1)) x ≠ y := by
      intro h
      exact hns ⟨((j + 1 : ℕ) : ℤ), by rw [zpow_natCast]; exact h⟩
    have hne_x : (σ ^ (j + 1)) x ≠ x := by
      intro h
      have h1 := periodOf_min σ x (by omega) h
      omega
    rw [pow_succ', Equiv.Perm.mul_apply, ih', Equiv.Perm.mul_apply,
      Equiv.swap_apply_of_ne_of_ne hne_x hne_y]
    conv_rhs => rw [pow_succ', Equiv.Perm.mul_apply]

/-- In the merge case x and y become τ-equivalent. -/
theorem sameCycle_tau_merge {α : Type*} [Fintype α] [DecidableEq α]
    {σ : Equiv.Perm α} {x y : α} (hxy : x ≠ y)
    (hns : ¬ Equiv.Perm.SameCycle σ x y) :
    Equiv.Perm.SameCycle (σ * Equiv.swap x y) x y := by
  refine ⟨(periodOf σ y : ℤ), ?_⟩
  rw [zpow_natCast]
  have hpos : 0 < periodOf σ y := (periodOf_spec σ y).1
  have h := tau_pow_merge_x hxy hns (periodOf σ y - 1) (by omega)
  rw [Nat.sub_add_cancel hpos] at h
  rw [h, (periodOf_spec σ y).2]

/-- MERGE CLASS: the τ-class of x is the union of the two σ-classes. -/
theorem cycleClass_swap_merge {α : Type*} [Fintype α] [DecidableEq α]
    {σ : Equiv.Perm α} {x y : α} (hxy : x ≠ y)
    (hns : ¬ Equiv.Perm.SameCycle σ x y) :
    cycleClass (σ * Equiv.swap x y) x = cycleClass σ x ∪ cycleClass σ y := by
  have key : ∀ j : ℕ, ((σ * Equiv.swap x y) ^ j) x ∈
      cycleClass σ x ∪ cycleClass σ y := by
    intro j
    induction j with
    | zero =>
      show x ∈ _
      exact Finset.mem_union.mpr (Or.inl ((mem_cycleClass _ _ _).mpr
        (Equiv.Perm.SameCycle.refl _ x)))
    | succ j ih =>
      rw [pow_succ', Equiv.Perm.mul_apply]
      rw [Finset.mem_union] at ih
      rcases ih with ih | ih
      · obtain ⟨m, hm⟩ := sameCycle_nat ((mem_cycleClass _ _ _).mp ih)
        rw [← hm, Equiv.Perm.mul_apply]
        by_cases h1 : (σ ^ m) x = x
        · rw [h1, Equiv.swap_apply_left]
          exact Finset.mem_union.mpr (Or.inr ((mem_cycleClass _ _ _).mpr
            ⟨(((1 : ℕ) : ℤ)), by rw [zpow_natCast, pow_one]⟩))
        · by_cases h2 : (σ ^ m) x = y
          · exfalso
            exact hns ⟨(m : ℤ), by rw [zpow_natCast]; exact h2⟩
          · rw [Equiv.swap_apply_of_ne_of_ne h1 h2]
            exact Finset.mem_union.mpr (Or.inl ((mem_cycleClass _ _ _).mpr
              ⟨((m + 1 : ℕ) : ℤ), by
                rw [zpow_natCast, pow_succ', Equiv.Perm.mul_apply]⟩))
      · obtain ⟨m, hm⟩ := sameCycle_nat ((mem_cycleClass _ _ _).mp ih)
        rw [← hm, Equiv.Perm.mul_apply]
        by_cases h1 : (σ ^ m) y = y
        · rw [h1, Equiv.swap_apply_right]
          exact Finset.mem_union.mpr (Or.inl ((mem_cycleClass _ _ _).mpr
            ⟨(((1 : ℕ) : ℤ)), by rw [zpow_natCast, pow_one]⟩))
        · by_cases h2 : (σ ^ m) y = x
          · exfalso
            exact hns (Equiv.Perm.SameCycle.symm ⟨(m : ℤ), by
              rw [zpow_natCast]; exact h2⟩)
          · rw [Equiv.swap_apply_of_ne_of_ne h2 h1]
            exact Finset.mem_union.mpr (Or.inr ((mem_cycleClass _ _ _).mpr
              ⟨((m + 1 : ℕ) : ℤ), by
                rw [zpow_natCast, pow_succ', Equiv.Perm.mul_apply]⟩))
  have hscτ : Equiv.Perm.SameCycle (σ * Equiv.swap x y) x y :=
    sameCycle_tau_merge hxy hns
  ext z
  constructor
  · intro hz
    obtain ⟨j, hj⟩ := sameCycle_nat ((mem_cycleClass _ _ _).mp hz)
    exact hj ▸ key j
  · intro hz
    rw [Finset.mem_union] at hz
    rcases hz with hz | hz
    · refine (mem_cycleClass _ _ _).mpr ?_
      obtain ⟨m, hm⟩ := sameCycle_nat ((mem_cycleClass _ _ _).mp hz)
      by_cases hr0 : m % periodOf σ x = 0
      · have hz2 : z = x := by
          rw [← hm, ← pow_mod_periodOf σ x m, hr0]; simp
        rw [hz2]
      · have hlt : m % periodOf σ x < periodOf σ x :=
          Nat.mod_lt _ (periodOf_spec σ x).1
        refine hscτ.trans ⟨((m % periodOf σ x : ℕ) : ℤ), ?_⟩
        rw [zpow_natCast]
        have h := tau_pow_merge_y hxy hns (m % periodOf σ x - 1) (by omega)
        rw [Nat.sub_add_cancel (by omega)] at h
        rw [h, pow_mod_periodOf]
        exact hm
    · refine (mem_cycleClass _ _ _).mpr (hscτ.trans ?_)
      obtain ⟨m, hm⟩ := sameCycle_nat ((mem_cycleClass _ _ _).mp hz)
      by_cases hr0 : m % periodOf σ y = 0
      · have hz2 : z = y := by
          rw [← hm, ← pow_mod_periodOf σ y m, hr0]; simp
        rw [hz2]
      · have hlt : m % periodOf σ y < periodOf σ y :=
          Nat.mod_lt _ (periodOf_spec σ y).1
        exact hscτ.symm.trans ⟨((m % periodOf σ y : ℕ) : ℤ), by
          rw [zpow_natCast]
          have h := tau_pow_merge_x hxy hns (m % periodOf σ y - 1) (by omega)
          rw [Nat.sub_add_cancel (by omega)] at h
          rw [h, pow_mod_periodOf]
          exact hm⟩

/-- Distinct σ-classes are disjoint. -/
theorem disjoint_cycleClass_of_not_sameCycle {α : Type*} [Fintype α]
    [DecidableEq α] {σ : Equiv.Perm α} {x y : α}
    (hns : ¬ Equiv.Perm.SameCycle σ x y) :
    Disjoint (cycleClass σ x) (cycleClass σ y) := by
  rw [Finset.disjoint_left]
  intro z hz1 hz2
  exact hns (((mem_cycleClass _ _ _).mp hz1).trans
    ((mem_cycleClass _ _ _).mp hz2).symm)

/-- The τ-classes in the merge case: the merged class, plus every
    σ-class except the two merged ones. -/
theorem image_cycleClass_swap_merge {α : Type*} [Fintype α] [DecidableEq α]
    {σ : Equiv.Perm α} {x y : α} (hxy : x ≠ y)
    (hns : ¬ Equiv.Perm.SameCycle σ x y) :
    Finset.univ.image (cycleClass (σ * Equiv.swap x y)) =
      insert (cycleClass (σ * Equiv.swap x y) x)
        (((Finset.univ.image (cycleClass σ)).erase (cycleClass σ x)).erase
          (cycleClass σ y)) := by
  have hM : cycleClass (σ * Equiv.swap x y) x = cycleClass σ x ∪ cycleClass σ y :=
    cycleClass_swap_merge hxy hns
  ext D
  constructor
  · intro hD
    obtain ⟨z, -, hDz⟩ := Finset.mem_image.mp hD
    by_cases hzU : z ∈ cycleClass σ x ∪ cycleClass σ y
    · have hzM : z ∈ cycleClass (σ * Equiv.swap x y) x := hM ▸ hzU
      have hDM : D = cycleClass (σ * Equiv.swap x y) x := by
        rw [← hDz]
        exact (cycleClass_eq_of_sameCycle ((mem_cycleClass _ _ _).mp hzM)).symm
      rw [hDM]; exact Finset.mem_insert_self _ _
    · have hz1 : z ∉ cycleClass σ x :=
        fun h => hzU (Finset.mem_union.mpr (Or.inl h))
      have hz2 : z ∉ cycleClass σ y :=
        fun h => hzU (Finset.mem_union.mpr (Or.inr h))
      have hDz' : D = cycleClass σ z := by
        rw [← hDz]; exact cycleClass_swap_of_notMem hz1 hz2
      refine Finset.mem_insert_of_mem ?_
      rw [Finset.mem_erase, Finset.mem_erase]
      refine ⟨?_, ?_, Finset.mem_image.mpr ⟨z, Finset.mem_univ z, hDz'.symm⟩⟩
      · intro hDC
        apply hz2
        rw [← hDC, hDz']
        exact (mem_cycleClass σ z z).mpr (Equiv.Perm.SameCycle.refl σ z)
      · intro hDC
        apply hz1
        rw [← hDC, hDz']
        exact (mem_cycleClass σ z z).mpr (Equiv.Perm.SameCycle.refl σ z)
  · intro hD
    rw [Finset.mem_insert] at hD
    rcases hD with rfl | hD
    · exact Finset.mem_image.mpr ⟨x, Finset.mem_univ x, rfl⟩
    · rw [Finset.mem_erase, Finset.mem_erase] at hD
      obtain ⟨w, -, hDw⟩ := Finset.mem_image.mp hD.2.2
      refine Finset.mem_image.mpr ⟨w, Finset.mem_univ w, ?_⟩
      have hw1 : w ∉ cycleClass σ x := by
        intro hw
        apply hD.2.1
        rw [← hDw]
        exact (cycleClass_eq_of_sameCycle ((mem_cycleClass _ _ _).mp hw)).symm
      have hw2 : w ∉ cycleClass σ y := by
        intro hw
        apply hD.1
        rw [← hDw]
        exact (cycleClass_eq_of_sameCycle ((mem_cycleClass _ _ _).mp hw)).symm
      rw [← hDw]
      exact cycleClass_swap_of_notMem hw1 hw2

/-- MERGE COUNTING: bigClassCount under a swap across two classes. -/
theorem bigClassCount_swap_merge {α : Type*} [Fintype α] [DecidableEq α]
    {σ : Equiv.Perm α} {x y : α} (hxy : x ≠ y)
    (hns : ¬ Equiv.Perm.SameCycle σ x y) :
    (bigClassCount (σ * Equiv.swap x y) : ℤ) = (bigClassCount σ : ℤ)
      + (if 2 ≤ periodOf σ x + periodOf σ y then 1 else 0)
      - (if 2 ≤ periodOf σ x then 1 else 0)
      - (if 2 ≤ periodOf σ y then 1 else 0) := by
  have hM : cycleClass (σ * Equiv.swap x y) x = cycleClass σ x ∪ cycleClass σ y :=
    cycleClass_swap_merge hxy hns
  have hMcard : (cycleClass (σ * Equiv.swap x y) x).card =
      periodOf σ x + periodOf σ y := by
    rw [hM, Finset.card_union_of_disjoint
      (disjoint_cycleClass_of_not_sameCycle hns),
      ← periodOf_eq_card_cycleClass σ x, ← periodOf_eq_card_cycleClass σ y]
  have hXcard : (cycleClass σ x).card = periodOf σ x :=
    (periodOf_eq_card_cycleClass σ x).symm
  have hYcard : (cycleClass σ y).card = periodOf σ y :=
    (periodOf_eq_card_cycleClass σ y).symm
  have hne : cycleClass σ x ≠ cycleClass σ y := by
    intro h
    have hy : y ∈ cycleClass σ x := by
      rw [h]
      exact (mem_cycleClass _ _ _).mpr (Equiv.Perm.SameCycle.refl _ y)
    exact hns ((mem_cycleClass _ _ _).mp hy)
  have hMnotS : cycleClass (σ * Equiv.swap x y) x ∉
      Finset.univ.image (cycleClass σ) := by
    intro h
    obtain ⟨w, -, hw⟩ := Finset.mem_image.mp h
    have hwM : w ∈ cycleClass (σ * Equiv.swap x y) x := by
      rw [← hw]
      exact (mem_cycleClass _ _ _).mpr (Equiv.Perm.SameCycle.refl _ w)
    rw [hM, Finset.mem_union] at hwM
    rcases hwM with hwM | hwM
    · have hMC : cycleClass (σ * Equiv.swap x y) x = cycleClass σ x :=
        hw.symm.trans (cycleClass_eq_of_sameCycle
          ((mem_cycleClass _ _ _).mp hwM)).symm
      have hy : y ∈ cycleClass σ x := by
        rw [← hMC, hM]
        exact Finset.mem_union.mpr (Or.inr ((mem_cycleClass _ _ _).mpr
          (Equiv.Perm.SameCycle.refl _ y)))
      exact hns ((mem_cycleClass _ _ _).mp hy)
    · have hMC : cycleClass (σ * Equiv.swap x y) x = cycleClass σ y :=
        hw.symm.trans (cycleClass_eq_of_sameCycle
          ((mem_cycleClass _ _ _).mp hwM)).symm
      have hx : x ∈ cycleClass σ y := by
        rw [← hMC, hM]
        exact Finset.mem_union.mpr (Or.inl ((mem_cycleClass _ _ _).mpr
          (Equiv.Perm.SameCycle.refl _ x)))
      exact hns (((mem_cycleClass _ _ _).mp hx).symm)
  have hMnot : cycleClass (σ * Equiv.swap x y) x ∉
      ((Finset.univ.image (cycleClass σ)).erase (cycleClass σ x)).erase
        (cycleClass σ y) :=
    fun h => hMnotS (Finset.mem_erase.mp (Finset.mem_erase.mp h).2).2
  have hadd : ((((Finset.univ.image (cycleClass σ)).erase
        (cycleClass σ x)).erase (cycleClass σ y)).filter
        (fun D => 2 ≤ D.card)).card
      + (if 2 ≤ (cycleClass σ x).card then 1 else 0)
      + (if 2 ≤ (cycleClass σ y).card then 1 else 0) =
      ((Finset.univ.image (cycleClass σ)).filter (fun D => 2 ≤ D.card)).card := by
    rw [Finset.filter_erase, Finset.filter_erase]
    by_cases hX2 : 2 ≤ (cycleClass σ x).card <;>
      by_cases hY2 : 2 ≤ (cycleClass σ y).card
    · have hXmF : cycleClass σ x ∈ (Finset.univ.image (cycleClass σ)).filter
          (fun D => 2 ≤ D.card) :=
        Finset.mem_filter.mpr ⟨Finset.mem_image.mpr ⟨x, Finset.mem_univ x, rfl⟩, hX2⟩
      have hYmF : cycleClass σ y ∈ (Finset.univ.image (cycleClass σ)).filter
          (fun D => 2 ≤ D.card) :=
        Finset.mem_filter.mpr ⟨Finset.mem_image.mpr ⟨y, Finset.mem_univ y, rfl⟩, hY2⟩
      have hYm : cycleClass σ y ∈ ((Finset.univ.image (cycleClass σ)).filter
          (fun D => 2 ≤ D.card)).erase (cycleClass σ x) :=
        Finset.mem_erase.mpr ⟨Ne.symm hne, hYmF⟩
      have h2le : 2 ≤ ((Finset.univ.image (cycleClass σ)).filter
          (fun D => 2 ≤ D.card)).card :=
        Finset.one_lt_card.mpr ⟨cycleClass σ x, hXmF, cycleClass σ y, hYmF, hne⟩
      rw [Finset.card_erase_of_mem hYm, Finset.card_erase_of_mem hXmF,
        if_pos hX2, if_pos hY2]
      omega
    · have hXmF : cycleClass σ x ∈ (Finset.univ.image (cycleClass σ)).filter
          (fun D => 2 ≤ D.card) :=
        Finset.mem_filter.mpr ⟨Finset.mem_image.mpr ⟨x, Finset.mem_univ x, rfl⟩, hX2⟩
      have hYnotE : cycleClass σ y ∉ ((Finset.univ.image (cycleClass σ)).filter
          (fun D => 2 ≤ D.card)).erase (cycleClass σ x) :=
        fun h => hY2 (Finset.mem_filter.mp (Finset.mem_erase.mp h).2).2
      have h1le : 1 ≤ ((Finset.univ.image (cycleClass σ)).filter
          (fun D => 2 ≤ D.card)).card :=
        Finset.card_pos.mpr ⟨cycleClass σ x, hXmF⟩
      rw [Finset.erase_eq_of_notMem hYnotE, Finset.card_erase_of_mem hXmF,
        if_pos hX2, if_neg hY2, add_zero]
      omega
    · have hYmF : cycleClass σ y ∈ (Finset.univ.image (cycleClass σ)).filter
          (fun D => 2 ≤ D.card) :=
        Finset.mem_filter.mpr ⟨Finset.mem_image.mpr ⟨y, Finset.mem_univ y, rfl⟩, hY2⟩
      have hXnotF : cycleClass σ x ∉ (Finset.univ.image (cycleClass σ)).filter
          (fun D => 2 ≤ D.card) :=
        fun h => hX2 (Finset.mem_filter.mp h).2
      have h1le : 1 ≤ ((Finset.univ.image (cycleClass σ)).filter
          (fun D => 2 ≤ D.card)).card :=
        Finset.card_pos.mpr ⟨cycleClass σ y, hYmF⟩
      rw [Finset.erase_eq_of_notMem hXnotF, Finset.card_erase_of_mem hYmF,
        if_neg hX2, if_pos hY2, add_zero]
      omega
    · have hXnotF : cycleClass σ x ∉ (Finset.univ.image (cycleClass σ)).filter
          (fun D => 2 ≤ D.card) :=
        fun h => hX2 (Finset.mem_filter.mp h).2
      have hYnotF : cycleClass σ y ∉ (Finset.univ.image (cycleClass σ)).filter
          (fun D => 2 ≤ D.card) :=
        fun h => hY2 (Finset.mem_filter.mp h).2
      rw [Finset.erase_eq_of_notMem hXnotF, Finset.erase_eq_of_notMem hYnotF,
        if_neg hX2, if_neg hY2, add_zero, add_zero]
  have hmain : ((Finset.univ.image (cycleClass (σ * Equiv.swap x y))).filter
        (fun D => 2 ≤ D.card)).card =
      ((((Finset.univ.image (cycleClass σ)).erase (cycleClass σ x)).erase
        (cycleClass σ y)).filter (fun D => 2 ≤ D.card)).card
      + (if 2 ≤ (cycleClass (σ * Equiv.swap x y) x).card then 1 else 0) := by
    rw [image_cycleClass_swap_merge hxy hns]
    exact filter_insert_card _ _ hMnot
  have cS : (bigClassCount σ : ℤ) =
      (((Finset.univ.image (cycleClass σ)).filter (fun D => 2 ≤ D.card)).card : ℤ) :=
    rfl
  have cSτ : (bigClassCount (σ * Equiv.swap x y) : ℤ) =
      (((Finset.univ.image (cycleClass (σ * Equiv.swap x y))).filter
        (fun D => 2 ≤ D.card)).card : ℤ) := rfl
  have haddZ : ((((Finset.univ.image (cycleClass σ)).erase
        (cycleClass σ x)).erase (cycleClass σ y)).filter
        (fun D => 2 ≤ D.card)).card
      + (if 2 ≤ periodOf σ x then (1 : ℤ) else 0)
      + (if 2 ≤ periodOf σ y then (1 : ℤ) else 0) =
      (bigClassCount σ : ℤ) := by
    rw [cS]
    have h := hadd
    rw [hXcard, hYcard] at h
    exact_mod_cast h
  have hmainZ : (bigClassCount (σ * Equiv.swap x y) : ℤ) =
      ((((Finset.univ.image (cycleClass σ)).erase (cycleClass σ x)).erase
        (cycleClass σ y)).filter (fun D => 2 ≤ D.card)).card
      + (if 2 ≤ periodOf σ x + periodOf σ y then (1 : ℤ) else 0) := by
    rw [cSτ]
    have h := hmain
    rw [hMcard] at h
    exact_mod_cast h
  rw [hmainZ]
  omega

/-- A dart's head differs from its tail (adjacency is irreflexive). -/
theorem dart_snd_ne_fst {V : Type*} {G : FinGraph V} (d : Dart G) :
    d.1.2 ≠ d.1.1 := fun h => G.irrefl d.1.1 (h ▸ d.2)

/-- The transported skip has the same big-class count as the skip. -/
theorem bigClassCount_delFaceSkip {V : Type*} [Fintype V] [DecidableEq V]
    {G : FinGraph V} (R : RotSys G) (a b : V) :
    bigClassCount (delFaceSkip R a b) = bigClassCount (skipPerm (facePerm R) a b) :=
  bigClassCount_congr (delDartEquiv a b).symm (skipPerm (facePerm R) a b)
    (delFaceSkip R a b) (fun d => rfl)

/-- In case A the skip distance at the splice point p is exactly 2. -/
theorem skipK_spliceP_eq_two {V : Type*} [Fintype V] [DecidableEq V]
    {G : FinGraph V} (R : RotSys G) {a b : V} (hab : a ≠ b) (hAdj : G.Adj a b)
    (hA1 : R.rot (delDartA hAdj) ≠ delDartA hAdj)
    (hA2 : R.rot (delDartB hAdj) ≠ delDartB hAdj) :
    skipK (facePerm R) a b ⟨spliceP R hAdj, spliceP_survives R hab hAdj hA1⟩ = 2 := by
  refine skipK_eq _ _ _ _ (by norm_num) ?_ ?_
  · show ((facePerm R ^ 2) (spliceP R hAdj)).1 ≠ (a, b) ∧
      ((facePerm R ^ 2) (spliceP R hAdj)).1 ≠ (b, a)
    rw [pow_two, Equiv.Perm.mul_apply, facePerm_spliceP, facePerm_delDartA]
    constructor
    · intro hp
      have h1 : (R.rot (delDartB hAdj)).1.1 = a := congrArg Prod.fst hp
      rw [R.rot_tail] at h1
      exact hab h1.symm
    · intro hp
      exact hA2 (Subtype.ext hp)
  · intro i hi0 hi2
    have hi1 : i = 1 := by omega
    subst hi1
    show ((facePerm R ^ 1) (spliceP R hAdj)).1 = (a, b) ∨
      ((facePerm R ^ 1) (spliceP R hAdj)).1 = (b, a)
    rw [pow_one, facePerm_spliceP]
    exact Or.inl rfl

/-- In case A the skip distance at the splice point q is exactly 2. -/
theorem skipK_spliceQ_eq_two {V : Type*} [Fintype V] [DecidableEq V]
    {G : FinGraph V} (R : RotSys G) {a b : V} (hab : a ≠ b) (hAdj : G.Adj a b)
    (hA1 : R.rot (delDartA hAdj) ≠ delDartA hAdj)
    (hA2 : R.rot (delDartB hAdj) ≠ delDartB hAdj) :
    skipK (facePerm R) a b ⟨spliceQ R hAdj, spliceQ_survives R hab hAdj hA2⟩ = 2 := by
  refine skipK_eq _ _ _ _ (by norm_num) ?_ ?_
  · show ((facePerm R ^ 2) (spliceQ R hAdj)).1 ≠ (a, b) ∧
      ((facePerm R ^ 2) (spliceQ R hAdj)).1 ≠ (b, a)
    rw [pow_two, Equiv.Perm.mul_apply, facePerm_spliceQ, facePerm_delDartB]
    constructor
    · intro hp
      exact hA1 (Subtype.ext hp)
    · intro hp
      have h1 : (R.rot (delDartA hAdj)).1.1 = b := congrArg Prod.fst hp
      rw [R.rot_tail] at h1
      exact hab h1
  · intro i hi0 hi2
    have hi1 : i = 1 := by omega
    subst hi1
    show ((facePerm R ^ 1) (spliceQ R hAdj)).1 = (a, b) ∨
      ((facePerm R ^ 1) (spliceQ R hAdj)).1 = (b, a)
    rw [pow_one, facePerm_spliceQ]
    exact Or.inr rfl

/-- The survivor filter on a class is membership minus the two
    deleted darts. -/
theorem mem_filter_surv {V : Type*} [DecidableEq V] {G : FinGraph V} {a b : V}
    (hAdj : G.Adj a b)
    {C : Finset (Dart G)} {z : Dart G} :
    z ∈ C.filter (fun z => z.1 ≠ (a, b) ∧ z.1 ≠ (b, a)) ↔
      z ∈ C ∧ z ≠ delDartA hAdj ∧ z ≠ delDartB hAdj := by
  rw [Finset.mem_filter]
  constructor
  · rintro ⟨hz, h1, h2⟩
    exact ⟨hz, fun h => h1 (by rw [h]; rfl), fun h => h2 (by rw [h]; rfl)⟩
  · rintro ⟨hz, h1, h2⟩
    refine ⟨hz, fun hp => h1 (Subtype.ext hp), fun hp => h2 (Subtype.ext hp)⟩

/-- Two distinct surviving members give survivor card at least 2. -/
theorem two_le_filter_card_of_pair {V : Type*} [DecidableEq V] {G : FinGraph V}
    {a b : V}
    (hAdj : G.Adj a b) {C : Finset (Dart G)} {u v : Dart G} (huv : u ≠ v)
    (hu : u ∈ C) (hv : v ∈ C) (hu1 : u.1 ≠ (a, b)) (hu2 : u.1 ≠ (b, a))
    (hv1 : v.1 ≠ (a, b)) (hv2 : v.1 ≠ (b, a)) :
    2 ≤ (C.filter (fun z => z.1 ≠ (a, b) ∧ z.1 ≠ (b, a))).card := by
  have hsub : ({u, v} : Finset (Dart G)) ⊆
      C.filter (fun z => z.1 ≠ (a, b) ∧ z.1 ≠ (b, a)) := by
    intro z hz
    rw [Finset.mem_insert, Finset.mem_singleton] at hz
    rw [Finset.mem_filter]
    rcases hz with rfl | rfl
    · exact ⟨hu, hu1, hu2⟩
    · exact ⟨hv, hv1, hv2⟩
  have hle := Finset.card_le_card hsub
  rwa [Finset.card_pair huv] at hle

/-- The exceptional count vanishes when every big class keeps at
    least two survivors. -/
theorem exceptional_eq_zero {V : Type*} [Fintype V] [DecidableEq V]
    {G : FinGraph V} (φ : Equiv.Perm (Dart G)) (a b : V)
    (h : ∀ C ∈ Finset.univ.image (cycleClass φ), 2 ≤ C.card →
      2 ≤ (C.filter (fun z => z.1 ≠ (a, b) ∧ z.1 ≠ (b, a))).card) :
    (((Finset.univ.image (cycleClass φ)).filter (fun C => 2 ≤ C.card)).filter
      (fun C => ¬ 2 ≤ (C.filter (fun z => z.1 ≠ (a, b) ∧ z.1 ≠ (b, a))).card)).card
      = 0 := by
  rw [Finset.card_eq_zero, Finset.filter_eq_empty_iff]
  intro C hC
  rw [Finset.mem_filter] at hC
  exact fun hn => hn (h C hC.1 hC.2)

/-- If φ u = v then u lies in the φ-class of v. -/
theorem mem_cycleClass_of_facePerm_eq {V : Type*} [Fintype V] [DecidableEq V]
    {G : FinGraph V} (R : RotSys G) {u v : Dart G} (h : facePerm R u = v) :
    u ∈ cycleClass (facePerm R) v :=
  (mem_cycleClass _ _ _).mpr (Equiv.Perm.SameCycle.symm
    ⟨(((1 : ℕ) : ℤ)), by rw [zpow_natCast, pow_one]; exact h⟩)

/-- CASE A ΔF: deleting a non-leaf edge changes the face count by
    +1 when the two splice points share a face (split), −1 when
    they do not (merge). -/
theorem faceCount_deleteEdge_caseA {V : Type*} [Fintype V] [DecidableEq V]
    {G : FinGraph V} (R : RotSys G) {a b : V} (hab : a ≠ b) (hAdj : G.Adj a b)
    (hA1 : R.rot (delDartA hAdj) ≠ delDartA hAdj)
    (hA2 : R.rot (delDartB hAdj) ≠ delDartB hAdj) :
    (faceCount (delRotSys R hab) : ℤ) = (faceCount R : ℤ) +
      (if Equiv.Perm.SameCycle (facePerm R) (spliceP R hAdj) (spliceQ R hAdj)
        then 1 else -1) := by
  have hδ : delDartA hAdj ≠ delDartB hAdj :=
    fun h => hab (congrArg Prod.fst (Subtype.ext_iff.mp h))
  have hpq : spliceP R hAdj ≠ spliceQ R hAdj := by
    intro h
    have h2 := congrArg (fun d : Dart G => d.1.2) h
    rw [spliceP_snd, spliceQ_snd] at h2
    exact hab h2
  have hpδa : spliceP R hAdj ≠ delDartA hAdj :=
    fun h => (spliceP_survives R hab hAdj hA1).1 (congrArg Subtype.val h)
  have hpδb : spliceP R hAdj ≠ delDartB hAdj :=
    fun h => (spliceP_survives R hab hAdj hA1).2 (congrArg Subtype.val h)
  have hqδa : spliceQ R hAdj ≠ delDartA hAdj :=
    fun h => (spliceQ_survives R hab hAdj hA2).1 (congrArg Subtype.val h)
  have hqδb : spliceQ R hAdj ≠ delDartB hAdj :=
    fun h => (spliceQ_survives R hab hAdj hA2).2 (congrArg Subtype.val h)
  have hp_ne_rot : spliceP R hAdj ≠ R.rot (delDartB hAdj) := by
    intro h
    apply hA2
    apply Subtype.ext
    have h2 : (spliceP R hAdj).1.2 = (R.rot (delDartB hAdj)).1.2 :=
      congrArg (fun d : Dart G => d.1.2) h
    rw [spliceP_snd] at h2
    exact Prod.ext (R.rot_tail _) h2.symm
  have hq_ne_rot : spliceQ R hAdj ≠ R.rot (delDartA hAdj) := by
    intro h
    apply hA1
    apply Subtype.ext
    have h2 : (spliceQ R hAdj).1.2 = (R.rot (delDartA hAdj)).1.2 :=
      congrArg (fun d : Dart G => d.1.2) h
    rw [spliceQ_snd] at h2
    exact Prod.ext (R.rot_tail _) h2.symm
  have hrotδb1 : (R.rot (delDartB hAdj)).1 ≠ (a, b) := by
    intro hp
    have h1 : (R.rot (delDartB hAdj)).1.1 = a := congrArg Prod.fst hp
    rw [R.rot_tail] at h1
    exact hab h1.symm
  have hrotδb2 : (R.rot (delDartB hAdj)).1 ≠ (b, a) :=
    fun hp => hA2 (Subtype.ext hp)
  have hrotδa1 : (R.rot (delDartA hAdj)).1 ≠ (a, b) :=
    fun hp => hA1 (Subtype.ext hp)
  have hrotδa2 : (R.rot (delDartA hAdj)).1 ≠ (b, a) := by
    intro hp
    have h1 : (R.rot (delDartA hAdj)).1.1 = b := congrArg Prod.fst hp
    rw [R.rot_tail] at h1
    exact hab h1
  -- e = 0 in case A
  have he0 : (((Finset.univ.image (cycleClass (facePerm R))).filter
        (fun C => 2 ≤ C.card)).filter
      (fun C => ¬ 2 ≤ (C.filter (fun z => z.1 ≠ (a, b) ∧ z.1 ≠ (b, a))).card)).card
      = 0 := by
    apply exceptional_eq_zero
    intro C hC hC2
    obtain ⟨w, -, hw⟩ := Finset.mem_image.mp hC
    by_cases hδa : delDartA hAdj ∈ C
    · have hCeq : C = cycleClass (facePerm R) (delDartA hAdj) := by
        have hmem : delDartA hAdj ∈ cycleClass (facePerm R) w := by
          rw [hw]; exact hδa
        rw [← hw]
        exact cycleClass_eq_of_sameCycle ((mem_cycleClass _ _ _).mp hmem)
      have hpC : spliceP R hAdj ∈ C := by
        rw [hCeq]; exact mem_cycleClass_of_facePerm_eq R (facePerm_spliceP R hAdj)
      have hrotC : R.rot (delDartB hAdj) ∈ C := by
        rw [hCeq]
        exact (mem_cycleClass _ _ _).mpr ⟨(((1 : ℕ) : ℤ)), by
          rw [zpow_natCast, pow_one]; exact facePerm_delDartA R hAdj⟩
      exact two_le_filter_card_of_pair hAdj hp_ne_rot hpC hrotC
        (spliceP_survives R hab hAdj hA1).1 (spliceP_survives R hab hAdj hA1).2
        hrotδb1 hrotδb2
    · by_cases hδb : delDartB hAdj ∈ C
      · have hCeq : C = cycleClass (facePerm R) (delDartB hAdj) := by
          have hmem : delDartB hAdj ∈ cycleClass (facePerm R) w := by
            rw [hw]; exact hδb
          rw [← hw]
          exact cycleClass_eq_of_sameCycle ((mem_cycleClass _ _ _).mp hmem)
        have hqC : spliceQ R hAdj ∈ C := by
          rw [hCeq]; exact mem_cycleClass_of_facePerm_eq R (facePerm_spliceQ R hAdj)
        have hrotC : R.rot (delDartA hAdj) ∈ C := by
          rw [hCeq]
          exact (mem_cycleClass _ _ _).mpr ⟨(((1 : ℕ) : ℤ)), by
            rw [zpow_natCast, pow_one]; exact facePerm_delDartB R hAdj⟩
        exact two_le_filter_card_of_pair hAdj hq_ne_rot hqC hrotC
          (spliceQ_survives R hab hAdj hA2).1 (spliceQ_survives R hab hAdj hA2).2
          hrotδa1 hrotδa2
      · have hfil : C.filter (fun z => z.1 ≠ (a, b) ∧ z.1 ≠ (b, a)) = C := by
          apply Finset.filter_true_of_mem
          intro z hz
          constructor
          · intro hp
            apply hδa
            have hzz : z = delDartA hAdj := Subtype.ext hp
            rwa [hzz] at hz
          · intro hp
            apply hδb
            have hzz : z = delDartB hAdj := Subtype.ext hp
            rwa [hzz] at hz
        rw [hfil]; exact hC2
  have hF : faceCount R = bigClassCount (facePerm R) :=
    cycleType_card_eq_bigClassCount (facePerm R)
  have hBZ : bigClassCount (delFaceSkip R a b) = faceCount R := by
    rw [bigClassCount_delFaceSkip, hF]
    have h := bigClassCount_skip (facePerm R) a b
    rw [he0, add_zero] at h
    exact h.symm
  have hF' : faceCount (delRotSys R hab) =
      bigClassCount (delFaceSkip R a b * Equiv.swap
        ((delDartEquiv a b).symm ⟨spliceP R hAdj, spliceP_survives R hab hAdj hA1⟩)
        ((delDartEquiv a b).symm ⟨spliceQ R hAdj, spliceQ_survives R hab hAdj hA2⟩)) := by
    show (facePerm (delRotSys R hab)).cycleType.card = _
    rw [cycleType_card_eq_bigClassCount, facePerm_delRotSys_swap R hab hAdj hA1 hA2]
  have hF'Z : (faceCount (delRotSys R hab) : ℤ) =
      (bigClassCount (delFaceSkip R a b * Equiv.swap
        ((delDartEquiv a b).symm ⟨spliceP R hAdj, spliceP_survives R hab hAdj hA1⟩)
        ((delDartEquiv a b).symm ⟨spliceQ R hAdj, spliceQ_survives R hab hAdj hA2⟩)) : ℤ) := by
    exact_mod_cast hF'
  have hp'ne : ((delDartEquiv a b).symm ⟨spliceP R hAdj, spliceP_survives R hab hAdj hA1⟩) ≠
      ((delDartEquiv a b).symm ⟨spliceQ R hAdj, spliceQ_survives R hab hAdj hA2⟩) := by
    intro h
    apply hpq
    have h2 := congrArg (delDartEquiv a b) h
    have e1 : (delDartEquiv a b) ((delDartEquiv a b).symm
        ⟨spliceP R hAdj, spliceP_survives R hab hAdj hA1⟩) =
        ⟨spliceP R hAdj, spliceP_survives R hab hAdj hA1⟩ :=
      Equiv.apply_symm_apply _ _
    have e2 : (delDartEquiv a b) ((delDartEquiv a b).symm
        ⟨spliceQ R hAdj, spliceQ_survives R hab hAdj hA2⟩) =
        ⟨spliceQ R hAdj, spliceQ_survives R hab hAdj hA2⟩ :=
      Equiv.apply_symm_apply _ _
    rw [e1, e2] at h2
    exact Subtype.ext_iff.mp h2
  have hτ : ∀ d, delFaceSkip R a b d =
      (delDartEquiv a b).symm (skipPerm (facePerm R) a b (delDartEquiv a b d)) :=
    fun d => rfl
  have hsc_iff : Equiv.Perm.SameCycle (delFaceSkip R a b)
        ((delDartEquiv a b).symm ⟨spliceP R hAdj, spliceP_survives R hab hAdj hA1⟩)
        ((delDartEquiv a b).symm ⟨spliceQ R hAdj, spliceQ_survives R hab hAdj hA2⟩) ↔
      Equiv.Perm.SameCycle (facePerm R) (spliceP R hAdj) (spliceQ R hAdj) := by
    have e1 : (delDartEquiv a b) ((delDartEquiv a b).symm
        ⟨spliceP R hAdj, spliceP_survives R hab hAdj hA1⟩) =
        ⟨spliceP R hAdj, spliceP_survives R hab hAdj hA1⟩ :=
      Equiv.apply_symm_apply _ _
    have e2 : (delDartEquiv a b) ((delDartEquiv a b).symm
        ⟨spliceQ R hAdj, spliceQ_survives R hab hAdj hA2⟩) =
        ⟨spliceQ R hAdj, spliceQ_survives R hab hAdj hA2⟩ :=
      Equiv.apply_symm_apply _ _
    rw [sameCycle_congr (delDartEquiv a b).symm (skipPerm (facePerm R) a b)
      (delFaceSkip R a b) hτ, Equiv.symm_symm, e1, e2]
    exact sameCycle_skip_iff (facePerm R) a b _ _
  have hNp : periodOf (delFaceSkip R a b)
        ((delDartEquiv a b).symm ⟨spliceP R hAdj, spliceP_survives R hab hAdj hA1⟩) =
      ((cycleClass (facePerm R) (spliceP R hAdj)).filter
        (fun z => z.1 ≠ (a, b) ∧ z.1 ≠ (b, a))).card := by
    rw [periodOf_eq_card_cycleClass]
    have hcls : cycleClass (delFaceSkip R a b)
          ((delDartEquiv a b).symm ⟨spliceP R hAdj, spliceP_survives R hab hAdj hA1⟩) =
        (cycleClass (skipPerm (facePerm R) a b)
          ⟨spliceP R hAdj, spliceP_survives R hab hAdj hA1⟩).image
          (delDartEquiv a b).symm :=
      cycleClass_congr (delDartEquiv a b).symm (skipPerm (facePerm R) a b)
        (delFaceSkip R a b) hτ _
    rw [hcls, Finset.card_image_of_injOn (Equiv.injective _).injOn]
    exact cycleClass_skip_card (facePerm R) a b _
  have hNq : periodOf (delFaceSkip R a b)
        ((delDartEquiv a b).symm ⟨spliceQ R hAdj, spliceQ_survives R hab hAdj hA2⟩) =
      ((cycleClass (facePerm R) (spliceQ R hAdj)).filter
        (fun z => z.1 ≠ (a, b) ∧ z.1 ≠ (b, a))).card := by
    rw [periodOf_eq_card_cycleClass]
    have hcls : cycleClass (delFaceSkip R a b)
          ((delDartEquiv a b).symm ⟨spliceQ R hAdj, spliceQ_survives R hab hAdj hA2⟩) =
        (cycleClass (skipPerm (facePerm R) a b)
          ⟨spliceQ R hAdj, spliceQ_survives R hab hAdj hA2⟩).image
          (delDartEquiv a b).symm :=
      cycleClass_congr (delDartEquiv a b).symm (skipPerm (facePerm R) a b)
        (delFaceSkip R a b) hτ _
    rw [hcls, Finset.card_image_of_injOn (Equiv.injective _).injOn]
    exact cycleClass_skip_card (facePerm R) a b _
  by_cases hsc : Equiv.Perm.SameCycle (facePerm R) (spliceP R hAdj) (spliceQ R hAdj)
  · rw [if_pos hsc]
    have hsc' : Equiv.Perm.SameCycle (delFaceSkip R a b)
          ((delDartEquiv a b).symm ⟨spliceP R hAdj, spliceP_survives R hab hAdj hA1⟩)
          ((delDartEquiv a b).symm ⟨spliceQ R hAdj, spliceQ_survives R hab hAdj hA2⟩) :=
      hsc_iff.mpr hsc
    -- the split class has at least four points
    have hδaCp : delDartA hAdj ∈ cycleClass (facePerm R) (spliceP R hAdj) :=
      (mem_cycleClass _ _ _).mpr ⟨(((1 : ℕ) : ℤ)), by
        rw [zpow_natCast, pow_one]; exact facePerm_spliceP R hAdj⟩
    have hδbCp : delDartB hAdj ∈ cycleClass (facePerm R) (spliceP R hAdj) :=
      (mem_cycleClass _ _ _).mpr (hsc.trans ⟨(((1 : ℕ) : ℤ)), by
        rw [zpow_natCast, pow_one]; exact facePerm_spliceQ R hAdj⟩)
    have hsub4 : ({spliceP R hAdj, spliceQ R hAdj, delDartA hAdj, delDartB hAdj} :
        Finset (Dart G)) ⊆ cycleClass (facePerm R) (spliceP R hAdj) := by
      intro z hz
      rw [Finset.mem_insert, Finset.mem_insert, Finset.mem_insert,
        Finset.mem_singleton] at hz
      rcases hz with rfl | rfl | rfl | rfl
      · exact (mem_cycleClass _ _ _).mpr (Equiv.Perm.SameCycle.refl _ _)
      · exact (mem_cycleClass _ _ _).mpr hsc
      · exact hδaCp
      · exact hδbCp
    have h4card : ({spliceP R hAdj, spliceQ R hAdj, delDartA hAdj, delDartB hAdj} :
        Finset (Dart G)).card = 4 := by
      have g1 : spliceP R hAdj ∉ ({spliceQ R hAdj, delDartA hAdj, delDartB hAdj} :
          Finset (Dart G)) := by
        simp only [Finset.mem_insert, Finset.mem_singleton, not_or]
        exact ⟨hpq, hpδa, hpδb⟩
      have g2 : spliceQ R hAdj ∉ ({delDartA hAdj, delDartB hAdj} :
          Finset (Dart G)) := by
        simp only [Finset.mem_insert, Finset.mem_singleton, not_or]
        exact ⟨hqδa, hqδb⟩
      have g3 : delDartA hAdj ∉ ({delDartB hAdj} : Finset (Dart G)) := by
        simp only [Finset.mem_singleton]
        exact hδ
      rw [Finset.card_insert_of_notMem g1, Finset.card_insert_of_notMem g2,
        Finset.card_insert_of_notMem g3, Finset.card_singleton]
    have hC4 : 4 ≤ (cycleClass (facePerm R) (spliceP R hAdj)).card :=
      h4card ▸ Finset.card_le_card hsub4
    have hfilter_p : ((cycleClass (facePerm R) (spliceP R hAdj)).filter
          (fun z => z.1 ≠ (a, b) ∧ z.1 ≠ (b, a))) =
        ((cycleClass (facePerm R) (spliceP R hAdj)).erase (delDartA hAdj)).erase
          (delDartB hAdj) := by
      ext z
      rw [mem_filter_surv hAdj, Finset.mem_erase, Finset.mem_erase]
      constructor
      · rintro ⟨hz, h1, h2⟩; exact ⟨h2, h1, hz⟩
      · rintro ⟨h2, h1, hz⟩; exact ⟨hz, h1, h2⟩
    have hNp2 : periodOf (delFaceSkip R a b)
          ((delDartEquiv a b).symm ⟨spliceP R hAdj, spliceP_survives R hab hAdj hA1⟩) =
        (cycleClass (facePerm R) (spliceP R hAdj)).card - 2 := by
      rw [hNp, hfilter_p, Finset.card_erase_of_mem
        (Finset.mem_erase.mpr ⟨hδ.symm, hδbCp⟩), Finset.card_erase_of_mem hδaCp,
        Nat.sub_sub]
    -- both arcs have length at least 2
    have hE_p' : delDartEquiv a b
          ((delDartEquiv a b).symm ⟨spliceP R hAdj, spliceP_survives R hab hAdj hA1⟩) =
        ⟨spliceP R hAdj, spliceP_survives R hab hAdj hA1⟩ :=
      Equiv.apply_symm_apply _ _
    have hE_q' : delDartEquiv a b
          ((delDartEquiv a b).symm ⟨spliceQ R hAdj, spliceQ_survives R hab hAdj hA2⟩) =
        ⟨spliceQ R hAdj, spliceQ_survives R hab hAdj hA2⟩ :=
      Equiv.apply_symm_apply _ _
    have hdel_p : dartIncl (delFaceSkip R a b
          ((delDartEquiv a b).symm ⟨spliceP R hAdj, spliceP_survives R hab hAdj hA1⟩)) =
        R.rot (delDartB hAdj) := by
      have h1 := dartIncl_delFaceSkip R a b
        ((delDartEquiv a b).symm ⟨spliceP R hAdj, spliceP_survives R hab hAdj hA1⟩)
      rw [hE_p', skipK_spliceP_eq_two R hab hAdj hA1 hA2] at h1
      rw [h1]
      show (facePerm R ^ 2) (spliceP R hAdj) = R.rot (delDartB hAdj)
      rw [pow_two, Equiv.Perm.mul_apply, facePerm_spliceP, facePerm_delDartA]
    have hdel_q : dartIncl (delFaceSkip R a b
          ((delDartEquiv a b).symm ⟨spliceQ R hAdj, spliceQ_survives R hab hAdj hA2⟩)) =
        R.rot (delDartA hAdj) := by
      have h1 := dartIncl_delFaceSkip R a b
        ((delDartEquiv a b).symm ⟨spliceQ R hAdj, spliceQ_survives R hab hAdj hA2⟩)
      rw [hE_q', skipK_spliceQ_eq_two R hab hAdj hA1 hA2] at h1
      rw [h1]
      show (facePerm R ^ 2) (spliceQ R hAdj) = R.rot (delDartA hAdj)
      rw [pow_two, Equiv.Perm.mul_apply, facePerm_spliceQ, facePerm_delDartB]
    have hk'2 : 2 ≤ distTo (delFaceSkip R a b)
          ((delDartEquiv a b).symm ⟨spliceP R hAdj, spliceP_survives R hab hAdj hA1⟩)
          ((delDartEquiv a b).symm ⟨spliceQ R hAdj, spliceQ_survives R hab hAdj hA2⟩)
          (sameCycle_nat hsc') := by
      have hpos := distTo_pos_of_ne (sameCycle_nat hsc') (Ne.symm hp'ne)
      have hne1 : distTo (delFaceSkip R a b)
            ((delDartEquiv a b).symm ⟨spliceP R hAdj, spliceP_survives R hab hAdj hA1⟩)
            ((delDartEquiv a b).symm ⟨spliceQ R hAdj, spliceQ_survives R hab hAdj hA2⟩)
            (sameCycle_nat hsc') ≠ 1 := by
        intro h1
        have h2 := distTo_spec (sameCycle_nat hsc')
        rw [h1, pow_one] at h2
        have h3 : dartIncl (delFaceSkip R a b
              ((delDartEquiv a b).symm ⟨spliceP R hAdj, spliceP_survives R hab hAdj hA1⟩)) =
            spliceQ R hAdj := by
          rw [h2]; exact dartIncl_delDartEquiv_symm a b _
        rw [hdel_p] at h3
        have h4 : (R.rot (delDartB hAdj)).1.2 = (spliceQ R hAdj).1.2 :=
          congrArg (fun d : Dart G => d.1.2) h3
        rw [spliceQ_snd] at h4
        have h5 : (R.rot (delDartB hAdj)).1.2 = (R.rot (delDartB hAdj)).1.1 := by
          rw [R.rot_tail]; exact h4
        exact dart_snd_ne_fst _ h5
      omega
    have hk''2 : 2 ≤ distTo (delFaceSkip R a b)
          ((delDartEquiv a b).symm ⟨spliceQ R hAdj, spliceQ_survives R hab hAdj hA2⟩)
          ((delDartEquiv a b).symm ⟨spliceP R hAdj, spliceP_survives R hab hAdj hA1⟩)
          (sameCycle_nat hsc'.symm) := by
      have hpos := distTo_pos_of_ne (sameCycle_nat hsc'.symm) hp'ne
      have hne1 : distTo (delFaceSkip R a b)
            ((delDartEquiv a b).symm ⟨spliceQ R hAdj, spliceQ_survives R hab hAdj hA2⟩)
            ((delDartEquiv a b).symm ⟨spliceP R hAdj, spliceP_survives R hab hAdj hA1⟩)
            (sameCycle_nat hsc'.symm) ≠ 1 := by
        intro h1
        have h2 := distTo_spec (sameCycle_nat hsc'.symm)
        rw [h1, pow_one] at h2
        have h3 : dartIncl (delFaceSkip R a b
              ((delDartEquiv a b).symm ⟨spliceQ R hAdj, spliceQ_survives R hab hAdj hA2⟩)) =
            spliceP R hAdj := by
          rw [h2]; exact dartIncl_delDartEquiv_symm a b _
        rw [hdel_q] at h3
        have h4 : (R.rot (delDartA hAdj)).1.2 = (spliceP R hAdj).1.2 :=
          congrArg (fun d : Dart G => d.1.2) h3
        rw [spliceP_snd] at h4
        have h5 : (R.rot (delDartA hAdj)).1.2 = (R.rot (delDartA hAdj)).1.1 := by
          rw [R.rot_tail]; exact h4
        exact dart_snd_ne_fst _ h5
      omega
    have hsum := distTo_add_eq (sameCycle_nat hsc') (sameCycle_nat hsc'.symm) (Ne.symm hp'ne)
    have hswap := bigClassCount_swap_split hp'ne hsc'
    rw [hNp2] at hswap
    have hif1 : 2 ≤ (cycleClass (facePerm R) (spliceP R hAdj)).card - 2 -
        distTo (delFaceSkip R a b)
          ((delDartEquiv a b).symm ⟨spliceP R hAdj, spliceP_survives R hab hAdj hA1⟩)
          ((delDartEquiv a b).symm ⟨spliceQ R hAdj, spliceQ_survives R hab hAdj hA2⟩)
          (sameCycle_nat hsc') := by omega
    have hif2 : 2 ≤ (cycleClass (facePerm R) (spliceP R hAdj)).card - 2 := by omega
    rw [if_pos hif1, if_pos hk'2, if_pos hif2] at hswap
    rw [hF'Z, hswap, hBZ]
    omega
  · rw [if_neg hsc]
    have hsc'' : ¬ Equiv.Perm.SameCycle (delFaceSkip R a b)
          ((delDartEquiv a b).symm ⟨spliceP R hAdj, spliceP_survives R hab hAdj hA1⟩)
          ((delDartEquiv a b).symm ⟨spliceQ R hAdj, spliceQ_survives R hab hAdj hA2⟩) :=
      fun h => hsc (hsc_iff.mp h)
    have hδb_notin : delDartB hAdj ∉ cycleClass (facePerm R) (spliceP R hAdj) := by
      intro h
      apply hsc
      exact ((mem_cycleClass _ _ _).mp h).trans
        (Equiv.Perm.SameCycle.symm ⟨(((1 : ℕ) : ℤ)), by
          rw [zpow_natCast, pow_one]; exact facePerm_spliceQ R hAdj⟩)
    have hδa_notin : delDartA hAdj ∉ cycleClass (facePerm R) (spliceQ R hAdj) := by
      intro h
      apply hsc
      have hleg : Equiv.Perm.SameCycle (facePerm R) (spliceP R hAdj)
          (delDartA hAdj) :=
        ⟨(((1 : ℕ) : ℤ)), by
          rw [zpow_natCast, pow_one]; exact facePerm_spliceP R hAdj⟩
      exact hleg.trans (Equiv.Perm.SameCycle.symm ((mem_cycleClass _ _ _).mp h))
    have hδaCp : delDartA hAdj ∈ cycleClass (facePerm R) (spliceP R hAdj) :=
      (mem_cycleClass _ _ _).mpr ⟨(((1 : ℕ) : ℤ)), by
        rw [zpow_natCast, pow_one]; exact facePerm_spliceP R hAdj⟩
    have hδbCq : delDartB hAdj ∈ cycleClass (facePerm R) (spliceQ R hAdj) :=
      (mem_cycleClass _ _ _).mpr ⟨(((1 : ℕ) : ℤ)), by
        rw [zpow_natCast, pow_one]; exact facePerm_spliceQ R hAdj⟩
    have hrotCp : R.rot (delDartB hAdj) ∈ cycleClass (facePerm R) (spliceP R hAdj) :=
      (mem_cycleClass _ _ _).mpr ⟨(((2 : ℕ) : ℤ)), by
        rw [zpow_natCast, pow_two, Equiv.Perm.mul_apply, facePerm_spliceP,
          facePerm_delDartA]⟩
    have hrotCq : R.rot (delDartA hAdj) ∈ cycleClass (facePerm R) (spliceQ R hAdj) :=
      (mem_cycleClass _ _ _).mpr ⟨(((2 : ℕ) : ℤ)), by
        rw [zpow_natCast, pow_two, Equiv.Perm.mul_apply, facePerm_spliceQ,
          facePerm_delDartB]⟩
    have hsub3p : ({spliceP R hAdj, delDartA hAdj, R.rot (delDartB hAdj)} :
        Finset (Dart G)) ⊆ cycleClass (facePerm R) (spliceP R hAdj) := by
      intro z hz
      rw [Finset.mem_insert, Finset.mem_insert, Finset.mem_singleton] at hz
      rcases hz with rfl | rfl | rfl
      · exact (mem_cycleClass _ _ _).mpr (Equiv.Perm.SameCycle.refl _ _)
      · exact hδaCp
      · exact hrotCp
    have hsub3q : ({spliceQ R hAdj, delDartB hAdj, R.rot (delDartA hAdj)} :
        Finset (Dart G)) ⊆ cycleClass (facePerm R) (spliceQ R hAdj) := by
      intro z hz
      rw [Finset.mem_insert, Finset.mem_insert, Finset.mem_singleton] at hz
      rcases hz with rfl | rfl | rfl
      · exact (mem_cycleClass _ _ _).mpr (Equiv.Perm.SameCycle.refl _ _)
      · exact hδbCq
      · exact hrotCq
    have hδa_ne_rot : delDartA hAdj ≠ R.rot (delDartB hAdj) := by
      intro h
      have h1 : (delDartA hAdj).1.1 = (R.rot (delDartB hAdj)).1.1 :=
        congrArg (fun d : Dart G => d.1.1) h
      rw [R.rot_tail] at h1
      exact hab h1
    have hδb_ne_rot : delDartB hAdj ≠ R.rot (delDartA hAdj) := by
      intro h
      have h1 : (delDartB hAdj).1.1 = (R.rot (delDartA hAdj)).1.1 :=
        congrArg (fun d : Dart G => d.1.1) h
      rw [R.rot_tail] at h1
      exact hab h1.symm
    have h3cardp : ({spliceP R hAdj, delDartA hAdj, R.rot (delDartB hAdj)} :
        Finset (Dart G)).card = 3 := by
      have g1 : spliceP R hAdj ∉ ({delDartA hAdj, R.rot (delDartB hAdj)} :
          Finset (Dart G)) := by
        simp only [Finset.mem_insert, Finset.mem_singleton, not_or]
        exact ⟨hpδa, hp_ne_rot⟩
      have g2 : delDartA hAdj ∉ ({R.rot (delDartB hAdj)} : Finset (Dart G)) := by
        simp only [Finset.mem_singleton]
        exact hδa_ne_rot
      rw [Finset.card_insert_of_notMem g1, Finset.card_insert_of_notMem g2,
        Finset.card_singleton]
    have h3cardq : ({spliceQ R hAdj, delDartB hAdj, R.rot (delDartA hAdj)} :
        Finset (Dart G)).card = 3 := by
      have g1 : spliceQ R hAdj ∉ ({delDartB hAdj, R.rot (delDartA hAdj)} :
          Finset (Dart G)) := by
        simp only [Finset.mem_insert, Finset.mem_singleton, not_or]
        exact ⟨hqδb, hq_ne_rot⟩
      have g2 : delDartB hAdj ∉ ({R.rot (delDartA hAdj)} : Finset (Dart G)) := by
        simp only [Finset.mem_singleton]
        exact hδb_ne_rot
      rw [Finset.card_insert_of_notMem g1, Finset.card_insert_of_notMem g2,
        Finset.card_singleton]
    have hCp3 : 3 ≤ (cycleClass (facePerm R) (spliceP R hAdj)).card :=
      h3cardp ▸ Finset.card_le_card hsub3p
    have hCq3 : 3 ≤ (cycleClass (facePerm R) (spliceQ R hAdj)).card :=
      h3cardq ▸ Finset.card_le_card hsub3q
    have hfilter_p : ((cycleClass (facePerm R) (spliceP R hAdj)).filter
          (fun z => z.1 ≠ (a, b) ∧ z.1 ≠ (b, a))) =
        (cycleClass (facePerm R) (spliceP R hAdj)).erase (delDartA hAdj) := by
      ext z
      rw [mem_filter_surv hAdj, Finset.mem_erase]
      constructor
      · rintro ⟨hz, h1, -⟩; exact ⟨h1, hz⟩
      · rintro ⟨h1, hz⟩
        exact ⟨hz, h1, fun hzb => hδb_notin (hzb ▸ hz)⟩
    have hfilter_q : ((cycleClass (facePerm R) (spliceQ R hAdj)).filter
          (fun z => z.1 ≠ (a, b) ∧ z.1 ≠ (b, a))) =
        (cycleClass (facePerm R) (spliceQ R hAdj)).erase (delDartB hAdj) := by
      ext z
      rw [mem_filter_surv hAdj, Finset.mem_erase]
      constructor
      · rintro ⟨hz, -, h2⟩; exact ⟨h2, hz⟩
      · rintro ⟨h2, hz⟩
        exact ⟨hz, fun hza => hδa_notin (hza ▸ hz), h2⟩
    have hNp1 : periodOf (delFaceSkip R a b)
          ((delDartEquiv a b).symm ⟨spliceP R hAdj, spliceP_survives R hab hAdj hA1⟩) =
        (cycleClass (facePerm R) (spliceP R hAdj)).card - 1 := by
      rw [hNp, hfilter_p, Finset.card_erase_of_mem hδaCp]
    have hNq1 : periodOf (delFaceSkip R a b)
          ((delDartEquiv a b).symm ⟨spliceQ R hAdj, spliceQ_survives R hab hAdj hA2⟩) =
        (cycleClass (facePerm R) (spliceQ R hAdj)).card - 1 := by
      rw [hNq, hfilter_q, Finset.card_erase_of_mem hδbCq]
    have hswap := bigClassCount_swap_merge hp'ne hsc''
    rw [hNp1, hNq1] at hswap
    have hif1 : 2 ≤ (cycleClass (facePerm R) (spliceP R hAdj)).card - 1 +
        ((cycleClass (facePerm R) (spliceQ R hAdj)).card - 1) := by omega
    have hif2 : 2 ≤ (cycleClass (facePerm R) (spliceP R hAdj)).card - 1 := by omega
    have hif3 : 2 ≤ (cycleClass (facePerm R) (spliceQ R hAdj)).card - 1 := by omega
    rw [if_pos hif1, if_pos hif2, if_pos hif3] at hswap
    rw [hF'Z, hswap, hBZ]
    omega

/-- CASES B/C ΔF: deleting a leaf edge (exactly one deleted fibre
    a singleton) leaves the face count unchanged. -/
theorem faceCount_deleteEdge_caseBC {V : Type*} [Fintype V] [DecidableEq V]
    {G : FinGraph V} (R : RotSys G) {a b : V} (hab : a ≠ b) (hAdj : G.Adj a b)
    (hB : R.rot (delDartA hAdj) = delDartA hAdj ∨
      R.rot (delDartB hAdj) = delDartB hAdj)
    (hnotD : ¬ (R.rot (delDartA hAdj) = delDartA hAdj ∧
      R.rot (delDartB hAdj) = delDartB hAdj)) :
    (faceCount (delRotSys R hab) : ℤ) = (faceCount R : ℤ) := by
  have hF : faceCount R = bigClassCount (facePerm R) :=
    cycleType_card_eq_bigClassCount (facePerm R)
  have hF' : faceCount (delRotSys R hab) = bigClassCount (delFaceSkip R a b) := by
    show (facePerm (delRotSys R hab)).cycleType.card = _
    rw [cycleType_card_eq_bigClassCount, facePerm_delRotSys_skip R hab hAdj hB]
  have he0 : (((Finset.univ.image (cycleClass (facePerm R))).filter
        (fun C => 2 ≤ C.card)).filter
      (fun C => ¬ 2 ≤ (C.filter (fun z => z.1 ≠ (a, b) ∧ z.1 ≠ (b, a))).card)).card
      = 0 := by
    apply exceptional_eq_zero
    intro C hC hC2
    obtain ⟨w, -, hw⟩ := Finset.mem_image.mp hC
    have hfilC : (delDartA hAdj ∉ C ∧ delDartB hAdj ∉ C) →
        2 ≤ (C.filter (fun z => z.1 ≠ (a, b) ∧ z.1 ≠ (b, a))).card := by
      rintro ⟨hδa, hδb⟩
      have hfil : C.filter (fun z => z.1 ≠ (a, b) ∧ z.1 ≠ (b, a)) = C := by
        apply Finset.filter_true_of_mem
        intro z hz
        constructor
        · intro hp
          apply hδa
          have hzz : z = delDartA hAdj := Subtype.ext hp
          rwa [hzz] at hz
        · intro hp
          apply hδb
          have hzz : z = delDartB hAdj := Subtype.ext hp
          rwa [hzz] at hz
      rw [hfil]; exact hC2
    rcases hB with hBa | hCb
    · have hBb : R.rot (delDartB hAdj) ≠ delDartB hAdj :=
        fun h => hnotD ⟨hBa, h⟩
      have hq_ne_rot : spliceQ R hAdj ≠ R.rot (delDartB hAdj) := by
        intro h
        have h4 : (spliceQ R hAdj).1.2 = (R.rot (delDartB hAdj)).1.2 :=
          congrArg (fun d : Dart G => d.1.2) h
        rw [spliceQ_snd] at h4
        have h5 : (R.rot (delDartB hAdj)).1.2 = (R.rot (delDartB hAdj)).1.1 := by
          rw [R.rot_tail]; exact h4.symm
        exact dart_snd_ne_fst _ h5
      have hrotδb1 : (R.rot (delDartB hAdj)).1 ≠ (a, b) := by
        intro hp
        have h1 : (R.rot (delDartB hAdj)).1.1 = a := congrArg Prod.fst hp
        rw [R.rot_tail] at h1
        exact hab h1.symm
      have hrotδb2 : (R.rot (delDartB hAdj)).1 ≠ (b, a) :=
        fun hp => hBb (Subtype.ext hp)
      by_cases hδa : delDartA hAdj ∈ C
      · have hCeq : C = cycleClass (facePerm R) (delDartA hAdj) := by
          have hmem : delDartA hAdj ∈ cycleClass (facePerm R) w := by
            rw [hw]; exact hδa
          rw [← hw]
          exact cycleClass_eq_of_sameCycle ((mem_cycleClass _ _ _).mp hmem)
        have hqC : spliceQ R hAdj ∈ C := by
          rw [hCeq]
          exact (mem_cycleClass _ _ _).mpr (Equiv.Perm.SameCycle.symm
            ⟨(((2 : ℕ) : ℤ)), by
              rw [zpow_natCast, pow_two, Equiv.Perm.mul_apply, facePerm_spliceQ,
                facePerm_delDartB, hBa]⟩)
        have hrotC : R.rot (delDartB hAdj) ∈ C := by
          rw [hCeq]
          exact (mem_cycleClass _ _ _).mpr ⟨(((1 : ℕ) : ℤ)), by
            rw [zpow_natCast, pow_one]; exact facePerm_delDartA R hAdj⟩
        exact two_le_filter_card_of_pair hAdj hq_ne_rot hqC hrotC
          (spliceQ_survives R hab hAdj hBb).1 (spliceQ_survives R hab hAdj hBb).2
          hrotδb1 hrotδb2
      · by_cases hδb : delDartB hAdj ∈ C
        · have hCeq : C = cycleClass (facePerm R) (delDartB hAdj) := by
            have hmem : delDartB hAdj ∈ cycleClass (facePerm R) w := by
              rw [hw]; exact hδb
            rw [← hw]
            exact cycleClass_eq_of_sameCycle ((mem_cycleClass _ _ _).mp hmem)
          have hqC : spliceQ R hAdj ∈ C := by
            rw [hCeq]
            exact mem_cycleClass_of_facePerm_eq R (facePerm_spliceQ R hAdj)
          have hrotC : R.rot (delDartB hAdj) ∈ C := by
            rw [hCeq]
            exact (mem_cycleClass _ _ _).mpr ⟨(((2 : ℕ) : ℤ)), by
              rw [zpow_natCast, pow_two, Equiv.Perm.mul_apply, facePerm_delDartB,
                hBa, facePerm_delDartA]⟩
          exact two_le_filter_card_of_pair hAdj hq_ne_rot hqC hrotC
            (spliceQ_survives R hab hAdj hBb).1 (spliceQ_survives R hab hAdj hBb).2
            hrotδb1 hrotδb2
        · exact hfilC ⟨hδa, hδb⟩
    · have hAa : R.rot (delDartA hAdj) ≠ delDartA hAdj :=
        fun h => hnotD ⟨h, hCb⟩
      have hp_ne_rot : spliceP R hAdj ≠ R.rot (delDartA hAdj) := by
        intro h
        have h4 : (spliceP R hAdj).1.2 = (R.rot (delDartA hAdj)).1.2 :=
          congrArg (fun d : Dart G => d.1.2) h
        rw [spliceP_snd] at h4
        have h5 : (R.rot (delDartA hAdj)).1.2 = (R.rot (delDartA hAdj)).1.1 := by
          rw [R.rot_tail]; exact h4.symm
        exact dart_snd_ne_fst _ h5
      have hrotδa1 : (R.rot (delDartA hAdj)).1 ≠ (a, b) :=
        fun hp => hAa (Subtype.ext hp)
      have hrotδa2 : (R.rot (delDartA hAdj)).1 ≠ (b, a) := by
        intro hp
        have h1 : (R.rot (delDartA hAdj)).1.1 = b := congrArg Prod.fst hp
        rw [R.rot_tail] at h1
        exact hab h1
      by_cases hδb : delDartB hAdj ∈ C
      · have hCeq : C = cycleClass (facePerm R) (delDartB hAdj) := by
          have hmem : delDartB hAdj ∈ cycleClass (facePerm R) w := by
            rw [hw]; exact hδb
          rw [← hw]
          exact cycleClass_eq_of_sameCycle ((mem_cycleClass _ _ _).mp hmem)
        have hpC : spliceP R hAdj ∈ C := by
          rw [hCeq]
          exact (mem_cycleClass _ _ _).mpr (Equiv.Perm.SameCycle.symm
            ⟨(((2 : ℕ) : ℤ)), by
              rw [zpow_natCast, pow_two, Equiv.Perm.mul_apply, facePerm_spliceP,
                facePerm_delDartA, hCb]⟩)
        have hrotC : R.rot (delDartA hAdj) ∈ C := by
          rw [hCeq]
          exact (mem_cycleClass _ _ _).mpr ⟨(((1 : ℕ) : ℤ)), by
            rw [zpow_natCast, pow_one]; exact facePerm_delDartB R hAdj⟩
        exact two_le_filter_card_of_pair hAdj hp_ne_rot hpC hrotC
          (spliceP_survives R hab hAdj hAa).1 (spliceP_survives R hab hAdj hAa).2
          hrotδa1 hrotδa2
      · by_cases hδa : delDartA hAdj ∈ C
        · have hCeq : C = cycleClass (facePerm R) (delDartA hAdj) := by
            have hmem : delDartA hAdj ∈ cycleClass (facePerm R) w := by
              rw [hw]; exact hδa
            rw [← hw]
            exact cycleClass_eq_of_sameCycle ((mem_cycleClass _ _ _).mp hmem)
          have hpC : spliceP R hAdj ∈ C := by
            rw [hCeq]
            exact mem_cycleClass_of_facePerm_eq R (facePerm_spliceP R hAdj)
          have hrotC : R.rot (delDartA hAdj) ∈ C := by
            rw [hCeq]
            exact (mem_cycleClass _ _ _).mpr ⟨(((2 : ℕ) : ℤ)), by
              rw [zpow_natCast, pow_two, Equiv.Perm.mul_apply, facePerm_delDartA,
                hCb, facePerm_delDartB]⟩
          exact two_le_filter_card_of_pair hAdj hp_ne_rot hpC hrotC
            (spliceP_survives R hab hAdj hAa).1 (spliceP_survives R hab hAdj hAa).2
            hrotδa1 hrotδa2
        · exact hfilC ⟨hδa, hδb⟩
  have hBZ : bigClassCount (delFaceSkip R a b) = faceCount R := by
    rw [bigClassCount_delFaceSkip, hF]
    have h := bigClassCount_skip (facePerm R) a b
    rw [he0, add_zero] at h
    exact h.symm
  rw [hF']
  exact_mod_cast hBZ

/-- CASE D ΔF: deleting the last edge of a component (both fibres
    singletons) drops the face count by one. -/
theorem faceCount_deleteEdge_caseD {V : Type*} [Fintype V] [DecidableEq V]
    {G : FinGraph V} (R : RotSys G) {a b : V} (hab : a ≠ b) (hAdj : G.Adj a b)
    (hDa : R.rot (delDartA hAdj) = delDartA hAdj)
    (hDb : R.rot (delDartB hAdj) = delDartB hAdj) :
    (faceCount (delRotSys R hab) : ℤ) = (faceCount R : ℤ) - 1 := by
  have hδ : delDartA hAdj ≠ delDartB hAdj :=
    fun h => hab (congrArg Prod.fst (Subtype.ext_iff.mp h))
  have hF : faceCount R = bigClassCount (facePerm R) :=
    cycleType_card_eq_bigClassCount (facePerm R)
  have hF' : faceCount (delRotSys R hab) = bigClassCount (delFaceSkip R a b) := by
    show (facePerm (delRotSys R hab)).cycleType.card = _
    rw [cycleType_card_eq_bigClassCount,
      facePerm_delRotSys_skip R hab hAdj (Or.inl hDa)]
  have hclass : cycleClass (facePerm R) (delDartA hAdj) =
      {delDartA hAdj, delDartB hAdj} := by
    ext z
    constructor
    · intro hz
      obtain ⟨j, hj⟩ := sameCycle_nat ((mem_cycleClass _ _ _).mp hz)
      have claim : ∀ j : ℕ, (facePerm R ^ j) (delDartA hAdj) = delDartA hAdj ∨
          (facePerm R ^ j) (delDartA hAdj) = delDartB hAdj := by
        intro j
        induction j with
        | zero => exact Or.inl rfl
        | succ j ih =>
          rw [pow_succ', Equiv.Perm.mul_apply]
          rcases ih with ih | ih
          · rw [ih, facePerm_delDartA, hDb]; exact Or.inr rfl
          · rw [ih, facePerm_delDartB, hDa]; exact Or.inl rfl
      rw [← hj]
      rcases claim j with h | h
      · rw [h]; exact Finset.mem_insert_self _ _
      · rw [h]; exact Finset.mem_insert_of_mem (Finset.mem_singleton_self _)
    · intro hz
      rw [Finset.mem_insert, Finset.mem_singleton] at hz
      rcases hz with rfl | rfl
      · exact (mem_cycleClass _ _ _).mpr (Equiv.Perm.SameCycle.refl _ _)
      · exact (mem_cycleClass _ _ _).mpr ⟨(((1 : ℕ) : ℤ)), by
          rw [zpow_natCast, pow_one, facePerm_delDartA, hDb]⟩
  have hfil : (cycleClass (facePerm R) (delDartA hAdj)).filter
        (fun z => z.1 ≠ (a, b) ∧ z.1 ≠ (b, a)) = ∅ := by
    apply Finset.filter_eq_empty_iff.mpr
    intro z hz
    rw [hclass, Finset.mem_insert, Finset.mem_singleton] at hz
    rcases hz with rfl | rfl
    · exact fun h => h.1 rfl
    · exact fun h => h.2 rfl
  have he1 : (((Finset.univ.image (cycleClass (facePerm R))).filter
        (fun C => 2 ≤ C.card)).filter
      (fun C => ¬ 2 ≤ (C.filter (fun z => z.1 ≠ (a, b) ∧ z.1 ≠ (b, a))).card)).card
      = 1 := by
    have hset : ((Finset.univ.image (cycleClass (facePerm R))).filter
          (fun C => 2 ≤ C.card)).filter
        (fun C => ¬ 2 ≤ (C.filter (fun z => z.1 ≠ (a, b) ∧ z.1 ≠ (b, a))).card) =
        {cycleClass (facePerm R) (delDartA hAdj)} := by
      ext C
      rw [Finset.mem_filter, Finset.mem_filter, Finset.mem_singleton]
      constructor
      · rintro ⟨⟨hCim, hC2⟩, hnex⟩
        obtain ⟨w, -, hw⟩ := Finset.mem_image.mp hCim
        by_cases hδa : delDartA hAdj ∈ C
        · have hmem : delDartA hAdj ∈ cycleClass (facePerm R) w := by
            rw [hw]; exact hδa
          rw [← hw]
          exact cycleClass_eq_of_sameCycle ((mem_cycleClass _ _ _).mp hmem)
        · by_cases hδb : delDartB hAdj ∈ C
          · have hmem : delDartB hAdj ∈ cycleClass (facePerm R) w := by
              rw [hw]; exact hδb
            have hCeq : C = cycleClass (facePerm R) (delDartB hAdj) := by
              rw [← hw]
              exact cycleClass_eq_of_sameCycle ((mem_cycleClass _ _ _).mp hmem)
            rw [hCeq]
            exact cycleClass_eq_of_sameCycle ⟨(((1 : ℕ) : ℤ)), by
              rw [zpow_natCast, pow_one, facePerm_delDartB, hDa]⟩
          · exfalso
            apply hnex
            have hfilC : C.filter (fun z => z.1 ≠ (a, b) ∧ z.1 ≠ (b, a)) = C := by
              apply Finset.filter_true_of_mem
              intro z hz
              constructor
              · intro hp
                apply hδa
                have hzz : z = delDartA hAdj := Subtype.ext hp
                rwa [hzz] at hz
              · intro hp
                apply hδb
                have hzz : z = delDartB hAdj := Subtype.ext hp
                rwa [hzz] at hz
            rw [hfilC]; exact hC2
      · rintro rfl
        refine ⟨⟨?_, ?_⟩, ?_⟩
        · exact Finset.mem_image.mpr ⟨delDartA hAdj, Finset.mem_univ _, rfl⟩
        · rw [hclass, Finset.card_pair hδ]
        · rw [hfil, Finset.card_empty]
          decide
    rw [hset, Finset.card_singleton]
  have hBZ : bigClassCount (delFaceSkip R a b) + 1 = faceCount R := by
    rw [bigClassCount_delFaceSkip, hF]
    have h := bigClassCount_skip (facePerm R) a b
    rw [he1] at h
    omega
  rw [hF']
  have hZ : (bigClassCount (delFaceSkip R a b) : ℤ) + 1 = (faceCount R : ℤ) := by
    exact_mod_cast hBZ
  omega

/-- Vertex reachability in a finite graph. -/
inductive VReach {V : Type*} (G : FinGraph V) : V → V → Prop

  | refl (x : V) : VReach G x x

  | step {x y z : V} : VReach G x y → G.Adj y z → VReach G x z

theorem VReach.trans {V : Type*} {G : FinGraph V} {x y z : V} :
    VReach G x y → VReach G y z → VReach G x z := by
  intro h1 h2
  induction h2 with
  | refl => exact h1
  | step h hadj ih => exact VReach.step ih hadj

theorem VReach.symm {V : Type*} {G : FinGraph V} {x y : V} :
    VReach G x y → VReach G y x := by
  intro h
  induction h with
  | refl => exact VReach.refl _
  | step h hadj ih =>
    exact VReach.trans (VReach.step (VReach.refl _) (G.symm _ _ hadj)) ih

theorem VReach.of_adj {V : Type*} {G : FinGraph V} {x y : V} :
    G.Adj x y → VReach G x y :=
  fun h => VReach.step (VReach.refl _) h

theorem VReach.mono {V : Type*} {G G' : FinGraph V}
    (hGG : ∀ u w, G.Adj u w → G'.Adj u w) {x y : V} :
    VReach G x y → VReach G' x y := by
  intro h
  induction h with
  | refl => exact VReach.refl _
  | step h hadj ih => exact VReach.step ih (hGG _ _ hadj)
open Classical in

noncomputable def compClassV {V : Type*} [Fintype V] (G : FinGraph V) (x : V) : Finset V :=
  Finset.univ.filter (fun y => VReach G x y)

theorem mem_compClassV {V : Type*} [Fintype V] {G : FinGraph V} {x y : V} :
    y ∈ compClassV G x ↔ VReach G x y := by
  simp [compClassV]

theorem compClassV_eq_of_reach {V : Type*} [Fintype V] {G : FinGraph V} {x y : V} :
    VReach G x y → compClassV G x = compClassV G y := by
  intro h
  ext z
  rw [mem_compClassV, mem_compClassV]
  constructor
  · intro hz; exact VReach.trans h.symm hz
  · intro hz; exact VReach.trans h hz

/-- The number of vertex components. -/
noncomputable def vertexCompCount {V : Type*} [Fintype V] [DecidableEq V]
    (G : FinGraph V) : ℕ :=
  (Finset.univ.image (compClassV G)).card
open Classical in

noncomputable def isoCount {V : Type*} [Fintype V] (G : FinGraph V) : ℕ :=
  (Finset.univ.filter (fun v => ∀ w, ¬ G.Adj v w)).card
open Classical in

noncomputable def starCount {V : Type*} [Fintype V] (G : FinGraph V) : ℕ :=
  (Finset.univ.filter (fun v => ¬ (∀ w, ¬ G.Adj v w))).card

theorem starCount_add_isoCount {V : Type*} [Fintype V] (G : FinGraph V) :
    starCount G + isoCount G = Fintype.card V := by
  classical
  rw [starCount, isoCount, add_comm]
  exact Finset.card_filter_add_card_filter_not _

/-- PATH DECOMPOSITION at a deleted edge: a path in `G` either avoids
    the edge, or splits as a deleted-graph prefix to one endpoint and
    an ambient suffix from the other. -/
theorem VReach_deleteEdge {V : Type*} {G : FinGraph V} {a b x y : V} :
    VReach G x y → VReach (G.deleteEdge a b) x y ∨
      (VReach (G.deleteEdge a b) x a ∧ VReach G b y) ∨
      (VReach (G.deleteEdge a b) x b ∧ VReach G a y) := by
  intro h
  induction h with
  | refl => exact Or.inl (VReach.refl _)
  | step h hadj ih =>
    rename_i y' z'
    by_cases hdel : (G.deleteEdge a b).Adj y' z'
    · rcases ih with ih | ⟨ih1, ih2⟩ | ⟨ih1, ih2⟩
      · exact Or.inl (ih.step hdel)
      · exact Or.inr (Or.inl ⟨ih1, ih2.step hadj⟩)
      · exact Or.inr (Or.inr ⟨ih1, ih2.step hadj⟩)
    · have hP : (y' = a ∧ z' = b) ∨ (y' = b ∧ z' = a) := by
        by_contra hn
        exact hdel ⟨hadj, hn⟩
      rcases ih with ih | ⟨ih1, ih2⟩ | ⟨ih1, ih2⟩
      · rcases hP with ⟨h1, h2⟩ | ⟨h1, h2⟩
        · rw [h1] at ih; rw [h2] at ⊢
          exact Or.inr (Or.inl ⟨ih, VReach.refl _⟩)
        · rw [h1] at ih; rw [h2] at ⊢
          exact Or.inr (Or.inr ⟨ih, VReach.refl _⟩)
      · rcases hP with ⟨h1, h2⟩ | ⟨h1, h2⟩
        · rw [h1] at ih2; rw [h1, h2] at hadj; rw [h2] at ⊢
          exact Or.inr (Or.inl ⟨ih1, ih2.step hadj⟩)
        · rw [h1] at ih2; rw [h1, h2] at hadj; rw [h2] at ⊢
          exact Or.inr (Or.inl ⟨ih1, VReach.of_adj hadj⟩)
      · rcases hP with ⟨h1, h2⟩ | ⟨h1, h2⟩
        · rw [h1] at ih2; rw [h1, h2] at hadj; rw [h2] at ⊢
          exact Or.inr (Or.inr ⟨ih1, ih2.step hadj⟩)
        · rw [h1] at ih2; rw [h1, h2] at hadj; rw [h2] at ⊢
          exact Or.inr (Or.inr ⟨ih1, ih2.step hadj⟩)

/-- A vertex reaching `a` in `G` reaches `a` or `b` without the edge. -/
theorem VReach_deleteEdge_to_a {V : Type*} {G : FinGraph V} {a b x : V} :
    VReach G x a → VReach (G.deleteEdge a b) x a ∨
      VReach (G.deleteEdge a b) x b := by
  intro h
  rcases VReach_deleteEdge h with h1 | ⟨h1, -⟩ | ⟨h1, -⟩
  · exact Or.inl h1
  · exact Or.inl h1
  · exact Or.inr h1

/-- The rotation fixes the dart over `a—b` iff `a` is a leaf at `b`. -/
theorem rot_delDartA_eq_self_iff {V : Type*} [Fintype V] {G : FinGraph V}
    (R : RotSys G) {a b : V} (hAdj : G.Adj a b) :
    R.rot (delDartA hAdj) = delDartA hAdj ↔ ∀ w, G.Adj a w → w = b := by
  constructor
  · intro h w hw
    obtain ⟨k, hk⟩ := R.rot_cycles (delDartA hAdj) ⟨(a, w), hw⟩ rfl
    have claim : ∀ k : ℕ, (R.rot ^ k) (delDartA hAdj) = delDartA hAdj := by
      intro k
      induction k with
      | zero => rfl
      | succ k ih => rw [pow_succ', Equiv.Perm.mul_apply, ih, h]
    rw [claim k] at hk
    have := congrArg (fun d : Dart G => d.1.2) hk
    exact this.symm
  · intro h
    apply Subtype.ext
    have h2 : (R.rot (delDartA hAdj)).1.2 = b := by
      have hprop := (R.rot (delDartA hAdj)).2
      rw [R.rot_tail] at hprop
      exact h _ hprop
    have h1 : (R.rot (delDartA hAdj)).1.1 = a := R.rot_tail _
    exact Prod.ext h1 h2

/-- The rotation fixes the dart over `b—a` iff `b` is a leaf at `a`. -/
theorem rot_delDartB_eq_self_iff {V : Type*} [Fintype V] {G : FinGraph V}
    (R : RotSys G) {a b : V} (hAdj : G.Adj a b) :
    R.rot (delDartB hAdj) = delDartB hAdj ↔ ∀ w, G.Adj b w → w = a := by
  have hAdj' : G.Adj b a := G.symm a b hAdj
  have h := (rot_delDartA_eq_self_iff R hAdj')
  have hdel : delDartA hAdj' = delDartB hAdj := rfl
  rwa [hdel] at h

/-- A path between two vertices of a component other than the deleted
    edge's component never uses the edge. -/
theorem VReach_deleteEdge_of_class_ne {V : Type*} [Fintype V] [DecidableEq V]
    {G : FinGraph V} {a b x y : V} (hAdj : G.Adj a b)
    (hxy : VReach G x y) (hx : compClassV G x ≠ compClassV G a) :
    VReach (G.deleteEdge a b) x y := by
  rcases VReach_deleteEdge hxy with h | ⟨h1, -⟩ | ⟨h1, -⟩
  · exact h
  · exfalso
    apply hx
    have hGa : VReach G x a := VReach.mono (fun u w hh => (show G.Adj u w ∧ ¬ ((u = a ∧ w = b) ∨ (u = b ∧ w = a)) from hh).1) h1
    exact compClassV_eq_of_reach hGa
  · exfalso
    apply hx
    have hGb : VReach G x b := VReach.mono (fun u w hh => (show G.Adj u w ∧ ¬ ((u = a ∧ w = b) ∨ (u = b ∧ w = a)) from hh).1) h1
    have hGa : VReach G x a :=
      hGb.trans (VReach.of_adj (G.symm a b hAdj))
    exact compClassV_eq_of_reach hGa

/-- SPLIT BOUND: deleting one edge raises the vertex-component count
    by at most one. -/
theorem vertexCompCount_deleteEdge_le {V : Type*} [Fintype V] [DecidableEq V]
    {G : FinGraph V} {a b : V} (hAdj : G.Adj a b) :
    vertexCompCount (G.deleteEdge a b) ≤ vertexCompCount G + 1 := by
  classical
  set φ : V → Finset V × Bool :=
    fun x => (compClassV G x, decide (VReach (G.deleteEdge a b) x a)) with hφ
  set f : Finset V → Finset V × Bool :=
    fun C => if h : C.Nonempty then φ (Classical.choose h) else (∅, false) with hf
  have hsub : (Finset.univ.image φ) ⊆
      insert (compClassV G a, true)
        ((Finset.univ.image (compClassV G)) ×ˢ {false}) := by
    intro p hp
    obtain ⟨x, -, hx⟩ := Finset.mem_image.mp hp
    by_cases hside : VReach (G.deleteEdge a b) x a
    · have hdec : decide (VReach (G.deleteEdge a b) x a) = true :=
        decide_eq_true hside
      have hK : compClassV G x = compClassV G a :=
        compClassV_eq_of_reach (VReach.mono (fun u w hh => (show G.Adj u w ∧ ¬ ((u = a ∧ w = b) ∨ (u = b ∧ w = a)) from hh).1) hside)
      have hp2 : p = (compClassV G a, true) := by
        rw [← hx, hφ]
        simp only [hdec, hK]
      rw [hp2]
      exact Finset.mem_insert_self _ _
    · have hdec : decide (VReach (G.deleteEdge a b) x a) = false :=
        decide_eq_false hside
      have hp2 : p = (compClassV G x, false) := by
        rw [← hx, hφ]
        simp only [hdec]
      rw [hp2]
      exact Finset.mem_insert_of_mem (Finset.mem_product.mpr
        ⟨Finset.mem_image.mpr ⟨x, Finset.mem_univ _, rfl⟩,
          Finset.mem_singleton_self _⟩)
  have hcard2 : (Finset.univ.image φ).card ≤ vertexCompCount G + 1 := by
    calc (Finset.univ.image φ).card
        ≤ (insert (compClassV G a, true)
            ((Finset.univ.image (compClassV G)) ×ˢ {false})).card :=
          Finset.card_le_card hsub
      _ ≤ ((Finset.univ.image (compClassV G)) ×ˢ {false}).card + 1 :=
          Finset.card_insert_le _ _
      _ = vertexCompCount G + 1 := by
          rw [Finset.card_product, Finset.card_singleton, mul_one]
          rfl
  have hrep : ∀ C ∈ Finset.univ.image (compClassV (G.deleteEdge a b)),
      ∃ x ∈ C, f C = φ x ∧ compClassV (G.deleteEdge a b) x = C := by
    intro C hC
    obtain ⟨x₀, -, hx₀⟩ := Finset.mem_image.mp hC
    have hne : C.Nonempty := ⟨x₀, hx₀ ▸ (by
      rw [mem_compClassV]; exact VReach.refl _)⟩
    refine ⟨Classical.choose hne, Classical.choose_spec hne, ?_, ?_⟩
    · rw [hf]
      exact dif_pos hne
    · have hmem : Classical.choose hne ∈ compClassV (G.deleteEdge a b) x₀ :=
        hx₀.symm ▸ Classical.choose_spec hne
      rw [mem_compClassV] at hmem
      exact (compClassV_eq_of_reach hmem).symm.trans hx₀
  have hinj : Set.InjOn f (Finset.univ.image (compClassV (G.deleteEdge a b))) := by
    intro C₁ hC₁ C₂ hC₂ h12
    obtain ⟨x₁, hx₁C, hfx₁, hcl₁⟩ := hrep C₁ hC₁
    obtain ⟨x₂, hx₂C, hfx₂, hcl₂⟩ := hrep C₂ hC₂
    have hφ12 : φ x₁ = φ x₂ := by rw [← hfx₁, ← hfx₂]; exact h12
    have hclass : compClassV G x₁ = compClassV G x₂ := by
      have := congrArg Prod.fst hφ12
      simpa [hφ] using this
    have hside : VReach (G.deleteEdge a b) x₁ a ↔
        VReach (G.deleteEdge a b) x₂ a := by
      have h2 := congrArg Prod.snd hφ12
      simp only [hφ] at h2
      rw [decide_eq_decide] at h2
      exact h2
    have hG12 : VReach G x₁ x₂ := by
      have hx2 : x₂ ∈ compClassV G x₁ := by
        rw [hclass, mem_compClassV]; exact VReach.refl _
      rwa [mem_compClassV] at hx2
    have hdel12 : VReach (G.deleteEdge a b) x₁ x₂ := by
      by_cases hx1a : compClassV G x₁ = compClassV G a
      · have hG1a : VReach G x₁ a := by
          have hx1 : x₁ ∈ compClassV G a := by
            rw [← hx1a, mem_compClassV]; exact VReach.refl _
          rw [mem_compClassV] at hx1
          exact hx1.symm
        have hG2a : VReach G x₂ a := hG12.symm.trans hG1a
        rcases VReach_deleteEdge_to_a hG1a with h1 | h1 <;>
          rcases VReach_deleteEdge_to_a hG2a with h2 | h2
        · exact h1.trans h2.symm
        · exact h1.trans (hside.mp h1).symm
        · exact (hside.mpr h2).trans h2.symm
        · exact h1.trans h2.symm
      · exact VReach_deleteEdge_of_class_ne hAdj hG12 hx1a
    rw [← hcl₁, ← hcl₂]
    exact compClassV_eq_of_reach hdel12
  have hmem : ∀ C ∈ Finset.univ.image (compClassV (G.deleteEdge a b)),
      f C ∈ Finset.univ.image φ := by
    intro C hC
    obtain ⟨x, -, hfx, -⟩ := hrep C hC
    rw [hfx]
    exact Finset.mem_image.mpr ⟨x, Finset.mem_univ _, rfl⟩
  calc vertexCompCount (G.deleteEdge a b)
      = (Finset.univ.image (compClassV (G.deleteEdge a b))).card := rfl
    _ ≤ (Finset.univ.image φ).card := Finset.card_le_card_of_injOn f hmem hinj
    _ ≤ vertexCompCount G + 1 := hcard2

/-- MERGE BOUND: if the endpoints stay connected without the edge,
    the vertex-component count does not rise. -/
theorem vertexCompCount_deleteEdge_le_of_reach {V : Type*} [Fintype V]
    [DecidableEq V] {G : FinGraph V} {a b : V} (hAdj : G.Adj a b)
    (hpath : VReach (G.deleteEdge a b) a b) :
    vertexCompCount (G.deleteEdge a b) ≤ vertexCompCount G := by
  classical
  set f : Finset V → Finset V :=
    fun C => if h : C.Nonempty then compClassV G (Classical.choose h) else ∅
    with hf
  have hrep : ∀ C ∈ Finset.univ.image (compClassV (G.deleteEdge a b)),
      ∃ x ∈ C, f C = compClassV G x ∧ compClassV (G.deleteEdge a b) x = C := by
    intro C hC
    obtain ⟨x₀, -, hx₀⟩ := Finset.mem_image.mp hC
    have hne : C.Nonempty := ⟨x₀, hx₀ ▸ (by
      rw [mem_compClassV]; exact VReach.refl _)⟩
    refine ⟨Classical.choose hne, Classical.choose_spec hne, ?_, ?_⟩
    · rw [hf]
      exact dif_pos hne
    · have hmem : Classical.choose hne ∈ compClassV (G.deleteEdge a b) x₀ :=
        hx₀.symm ▸ Classical.choose_spec hne
      rw [mem_compClassV] at hmem
      exact (compClassV_eq_of_reach hmem).symm.trans hx₀
  have hinj : Set.InjOn f (Finset.univ.image (compClassV (G.deleteEdge a b))) := by
    intro C₁ hC₁ C₂ hC₂ h12
    obtain ⟨x₁, hx₁C, hfx₁, hcl₁⟩ := hrep C₁ hC₁
    obtain ⟨x₂, hx₂C, hfx₂, hcl₂⟩ := hrep C₂ hC₂
    have hclass : compClassV G x₁ = compClassV G x₂ := by
      rw [← hfx₁, ← hfx₂]; exact h12
    have hG12 : VReach G x₁ x₂ := by
      have hx2 : x₂ ∈ compClassV G x₁ := by
        rw [hclass, mem_compClassV]; exact VReach.refl _
      rwa [mem_compClassV] at hx2
    have hdel12 : VReach (G.deleteEdge a b) x₁ x₂ := by
      by_cases hx1a : compClassV G x₁ = compClassV G a
      · have hG1a : VReach G x₁ a := by
          have hx1 : x₁ ∈ compClassV G a := by
            rw [← hx1a, mem_compClassV]; exact VReach.refl _
          rw [mem_compClassV] at hx1
          exact hx1.symm
        have hG2a : VReach G x₂ a := hG12.symm.trans hG1a
        rcases VReach_deleteEdge_to_a hG1a with h1 | h1 <;>
          rcases VReach_deleteEdge_to_a hG2a with h2 | h2
        · exact h1.trans h2.symm
        · exact h1.trans (hpath.trans h2.symm)
        · exact h1.trans (hpath.symm.trans h2.symm)
        · exact h1.trans h2.symm
      · exact VReach_deleteEdge_of_class_ne hAdj hG12 hx1a
    rw [← hcl₁, ← hcl₂]
    exact compClassV_eq_of_reach hdel12
  have hmem : ∀ C ∈ Finset.univ.image (compClassV (G.deleteEdge a b)),
      f C ∈ Finset.univ.image (compClassV G) := by
    intro C hC
    obtain ⟨x, -, hfx, -⟩ := hrep C hC
    rw [hfx]
    exact Finset.mem_image.mpr ⟨x, Finset.mem_univ _, rfl⟩
  calc vertexCompCount (G.deleteEdge a b)
      = (Finset.univ.image (compClassV (G.deleteEdge a b))).card := rfl
    _ ≤ (Finset.univ.image (compClassV G)).card :=
        Finset.card_le_card_of_injOn f hmem hinj
    _ = vertexCompCount G := rfl

/-- THE MERGE PATH. In case A with the two splice points on different
    face cycles, the face orbit of `δb` reaches `q` through surviving
    darts only, and reading that orbit as a vertex walk joins `a` to
    `b` in the deleted graph. -/
theorem VReach_deleteEdge_of_merge {V : Type*} [Fintype V] [DecidableEq V]
    {G : FinGraph V} (R : RotSys G) {a b : V} (hab : a ≠ b) (hAdj : G.Adj a b)
    (hA2 : R.rot (delDartB hAdj) ≠ delDartB hAdj)
    (hmerge : ¬ Equiv.Perm.SameCycle (facePerm R) (spliceP R hAdj)
      (spliceQ R hAdj)) :
    VReach (G.deleteEdge a b) a b := by
  have hqmem : spliceQ R hAdj ∈ cycleClass (facePerm R) (delDartB hAdj) :=
    mem_cycleClass_of_facePerm_eq R (facePerm_spliceQ R hAdj)
  have hpmem : spliceP R hAdj ∈ cycleClass (facePerm R) (delDartA hAdj) :=
    mem_cycleClass_of_facePerm_eq R (facePerm_spliceP R hAdj)
  have hsc : Equiv.Perm.SameCycle (facePerm R) (delDartB hAdj)
      (spliceQ R hAdj) := (mem_cycleClass _ _ _).mp hqmem
  have hqq : ∃ j : ℕ, (facePerm R ^ j) (delDartB hAdj) = spliceQ R hAdj :=
    sameCycle_nat hsc
  have hspec : (facePerm R ^ distTo (facePerm R) (delDartB hAdj)
      (spliceQ R hAdj) hqq) (delDartB hAdj) = spliceQ R hAdj :=
    distTo_spec hqq
  have hqne : spliceQ R hAdj ≠ delDartB hAdj := by
    intro h
    have h2 := spliceQ_survives R hab hAdj hA2
    rw [h] at h2
    exact h2.2 rfl
  have hnpos : 0 < distTo (facePerm R) (delDartB hAdj) (spliceQ R hAdj) hqq :=
    distTo_pos_of_ne hqq hqne
  have hnlt : distTo (facePerm R) (delDartB hAdj) (spliceQ R hAdj) hqq <
      periodOf (facePerm R) (delDartB hAdj) := distTo_lt hqq
  have hclassne : cycleClass (facePerm R) (delDartA hAdj) ≠
      cycleClass (facePerm R) (delDartB hAdj) := by
    intro hce
    apply hmerge
    have hqclass : cycleClass (facePerm R) (delDartB hAdj) =
        cycleClass (facePerm R) (spliceQ R hAdj) :=
      cycleClass_eq_of_sameCycle hsc
    have hpinq : spliceP R hAdj ∈ cycleClass (facePerm R) (spliceQ R hAdj) := by
      have h1 : spliceP R hAdj ∈ cycleClass (facePerm R) (delDartB hAdj) :=
        hce ▸ hpmem
      rwa [hqclass] at h1
    exact ((mem_cycleClass _ _ _).mp hpinq).symm
  have hsurv : ∀ i : ℕ, 1 ≤ i →
      i ≤ distTo (facePerm R) (delDartB hAdj) (spliceQ R hAdj) hqq →
      ((facePerm R ^ i) (delDartB hAdj)).1 ≠ (a, b) ∧
      ((facePerm R ^ i) (delDartB hAdj)).1 ≠ (b, a) := by
    intro i hi1 hin
    constructor
    · intro hcon
      have hgi : (facePerm R ^ i) (delDartB hAdj) = delDartA hAdj :=
        Subtype.ext hcon
      have hmem : delDartA hAdj ∈ cycleClass (facePerm R) (delDartB hAdj) :=
        hgi ▸ (by
          rw [mem_cycleClass]
          exact ⟨(((i : ℕ) : ℤ)), by rw [zpow_natCast]⟩)
      exact hclassne (cycleClass_eq_of_sameCycle
        ((mem_cycleClass _ _ _).mp hmem)).symm
    · intro hcon
      have hgi : (facePerm R ^ i) (delDartB hAdj) = delDartB hAdj :=
        Subtype.ext hcon
      have h00 : (facePerm R ^ i) (delDartB hAdj) =
          (facePerm R ^ (0 : ℕ)) (delDartB hAdj) := by
        rw [hgi]; simp
      have hieq : i = 0 := injOn_pow_period (facePerm R) (delDartB hAdj)
        (Finset.mem_Iio.mpr (lt_of_le_of_lt hin hnlt))
        (Finset.mem_Iio.mpr (periodOf_spec _ _).1) h00
      omega
  have hwalk : ∀ i : ℕ, 1 ≤ i →
      i ≤ distTo (facePerm R) (delDartB hAdj) (spliceQ R hAdj) hqq →
      VReach (G.deleteEdge a b) a ((facePerm R ^ i) (delDartB hAdj)).1.2 := by
    intro i
    induction i with
    | zero => intro h1 _; exact absurd h1 (by decide)
    | succ i ih =>
      intro hi1 hin
      by_cases hi0 : i = 0
      · subst hi0
        have hstep : (G.deleteEdge a b).Adj a ((facePerm R ^ 1)
            (delDartB hAdj)).1.2 := by
          obtain ⟨h1, h2⟩ := hsurv 1 le_rfl hin
          set g : Dart (G.deleteEdge a b) := (delDartEquiv a b).symm
            ⟨(facePerm R ^ 1) (delDartB hAdj), h1, h2⟩ with hgdef
          have hval : g.1 = ((facePerm R ^ 1) (delDartB hAdj)).1 :=
            congrArg Subtype.val (dartIncl_delDartEquiv_symm a b
              ⟨(facePerm R ^ 1) (delDartB hAdj), h1, h2⟩)
          have hadj := g.2
          rw [hval] at hadj
          have hfst : ((facePerm R ^ 1) (delDartB hAdj)).1.1 = a := by
            rw [pow_one]
            exact R.rot_tail _
          rwa [hfst] at hadj
        exact VReach.step (VReach.refl _) hstep
      · have hi1' : 1 ≤ i := by omega
        have hin' : i ≤ distTo (facePerm R) (delDartB hAdj)
            (spliceQ R hAdj) hqq := by omega
        have hprev := ih hi1' hin'
        have hstep : (G.deleteEdge a b).Adj ((facePerm R ^ i) (delDartB hAdj)).1.2
            ((facePerm R ^ (i + 1)) (delDartB hAdj)).1.2 := by
          obtain ⟨h1, h2⟩ := hsurv (i + 1) hi1 hin
          set g : Dart (G.deleteEdge a b) := (delDartEquiv a b).symm
            ⟨(facePerm R ^ (i + 1)) (delDartB hAdj), h1, h2⟩ with hgdef
          have hval : g.1 = ((facePerm R ^ (i + 1)) (delDartB hAdj)).1 :=
            congrArg Subtype.val (dartIncl_delDartEquiv_symm a b
              ⟨(facePerm R ^ (i + 1)) (delDartB hAdj), h1, h2⟩)
          have hadj := g.2
          rw [hval] at hadj
          have hfst : ((facePerm R ^ (i + 1)) (delDartB hAdj)).1.1 =
              ((facePerm R ^ i) (delDartB hAdj)).1.2 := by
            rw [pow_succ', Equiv.Perm.mul_apply]
            exact R.rot_tail _
          rwa [hfst] at hadj
        exact VReach.step hprev hstep
  have hfin := hwalk _ hnpos le_rfl
  rwa [hspec, spliceQ_snd] at hfin

/-- Isolated after deleting `a—b`: previously isolated, or a leaf
    endpoint of the deleted edge. -/
theorem mem_isoSet_deleteEdge {V : Type*} {G : FinGraph V} {a b v : V}
    (hab : a ≠ b) :
    (∀ w, ¬ (G.deleteEdge a b).Adj v w) ↔
      (∀ w, ¬ G.Adj v w) ∨ (v = a ∧ ∀ w, G.Adj a w → w = b) ∨
        (v = b ∧ ∀ w, G.Adj b w → w = a) := by
  constructor
  · intro h
    by_cases hva : v = a
    · have h' : ∀ w, ¬ (G.deleteEdge a b).Adj a w := hva ▸ h
      by_cases hleaf : ∀ w, G.Adj a w → w = b
      · exact Or.inr (Or.inl ⟨hva, hleaf⟩)
      · exfalso
        push_neg at hleaf
        obtain ⟨w, hw, hwb⟩ := hleaf
        exact h' w ⟨hw, fun hc => hc.elim (fun hh => hwb hh.2) (fun hh => hab hh.1)⟩
    · by_cases hvb : v = b
      · have h' : ∀ w, ¬ (G.deleteEdge a b).Adj b w := hvb ▸ h
        by_cases hleaf : ∀ w, G.Adj b w → w = a
        · exact Or.inr (Or.inr ⟨hvb, hleaf⟩)
        · exfalso
          push_neg at hleaf
          obtain ⟨w, hw, hwa⟩ := hleaf
          exact h' w ⟨hw, fun hc => hc.elim (fun hh => hab hh.1.symm)
            (fun hh => hwa hh.2)⟩
      · left
        intro w hw
        exact h w ⟨hw, fun hc => hc.elim (fun hh => hva hh.1) (fun hh => hvb hh.1)⟩
  · rintro (h | ⟨rfl, hleaf⟩ | ⟨rfl, hleaf⟩) w hw
    · exact h w hw.1
    · exact hw.2 (Or.inl ⟨rfl, hleaf w hw.1⟩)
    · exact hw.2 (Or.inr ⟨rfl, hleaf w hw.1⟩)

theorem isoCount_deleteEdge_caseA {V : Type*} [Fintype V] [DecidableEq V]
    {G : FinGraph V} {a b : V} (hab : a ≠ b) (hAdj : G.Adj a b)
    (hA1 : ¬ (∀ w, G.Adj a w → w = b)) (hA2 : ¬ (∀ w, G.Adj b w → w = a)) :
    isoCount (G.deleteEdge a b) = isoCount G := by
  classical
  have hset : (Finset.univ.filter (fun v => ∀ w, ¬ (G.deleteEdge a b).Adj v w)) =
      Finset.univ.filter (fun v => ∀ w, ¬ G.Adj v w) := by
    apply Finset.filter_congr
    intro v _
    constructor
    · intro h
      rcases (mem_isoSet_deleteEdge hab).mp h with h | ⟨rfl, hleaf⟩ | ⟨rfl, hleaf⟩
      · exact h
      · exact absurd hleaf hA1
      · exact absurd hleaf hA2
    · intro h
      exact (mem_isoSet_deleteEdge hab).mpr (Or.inl h)
  unfold isoCount; rw [hset]

theorem isoCount_deleteEdge_caseB {V : Type*} [Fintype V] [DecidableEq V]
    {G : FinGraph V} {a b : V} (hab : a ≠ b) (hAdj : G.Adj a b)
    (hB1 : ∀ w, G.Adj a w → w = b) (hB2 : ¬ (∀ w, G.Adj b w → w = a)) :
    isoCount (G.deleteEdge a b) = isoCount G + 1 := by
  classical
  have haG : a ∉ Finset.univ.filter (fun v => ∀ w, ¬ G.Adj v w) := by
    simp only [Finset.mem_filter, Finset.mem_univ, true_and]
    intro hcon
    exact hcon b hAdj
  have hset : (Finset.univ.filter (fun v => ∀ w, ¬ (G.deleteEdge a b).Adj v w)) =
      insert a (Finset.univ.filter (fun v => ∀ w, ¬ G.Adj v w)) := by
    ext v
    simp only [Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_insert]
    constructor
    · intro h
      rcases (mem_isoSet_deleteEdge hab).mp h with h | ⟨rfl, -⟩ | ⟨rfl, hleaf⟩
      · exact Or.inr h
      · exact Or.inl rfl
      · exact absurd hleaf hB2
    · rintro (rfl | h)
      · exact (mem_isoSet_deleteEdge hab).mpr (Or.inr (Or.inl ⟨rfl, hB1⟩))
      · exact (mem_isoSet_deleteEdge hab).mpr (Or.inl h)
  unfold isoCount; rw [hset, Finset.card_insert_of_notMem haG]

theorem isoCount_deleteEdge_caseC {V : Type*} [Fintype V] [DecidableEq V]
    {G : FinGraph V} {a b : V} (hab : a ≠ b) (hAdj : G.Adj a b)
    (hC1 : ¬ (∀ w, G.Adj a w → w = b)) (hC2 : ∀ w, G.Adj b w → w = a) :
    isoCount (G.deleteEdge a b) = isoCount G + 1 := by
  classical
  have hbG : b ∉ Finset.univ.filter (fun v => ∀ w, ¬ G.Adj v w) := by
    simp only [Finset.mem_filter, Finset.mem_univ, true_and]
    intro hcon
    exact hcon a (G.symm a b hAdj)
  have hset : (Finset.univ.filter (fun v => ∀ w, ¬ (G.deleteEdge a b).Adj v w)) =
      insert b (Finset.univ.filter (fun v => ∀ w, ¬ G.Adj v w)) := by
    ext v
    simp only [Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_insert]
    constructor
    · intro h
      rcases (mem_isoSet_deleteEdge hab).mp h with h | ⟨rfl, hleaf⟩ | ⟨rfl, -⟩
      · exact Or.inr h
      · exact absurd hleaf hC1
      · exact Or.inl rfl
    · rintro (rfl | h)
      · exact (mem_isoSet_deleteEdge hab).mpr (Or.inr (Or.inr ⟨rfl, hC2⟩))
      · exact (mem_isoSet_deleteEdge hab).mpr (Or.inl h)
  unfold isoCount; rw [hset, Finset.card_insert_of_notMem hbG]

theorem isoCount_deleteEdge_caseD {V : Type*} [Fintype V] [DecidableEq V]
    {G : FinGraph V} {a b : V} (hab : a ≠ b) (hAdj : G.Adj a b)
    (hD1 : ∀ w, G.Adj a w → w = b) (hD2 : ∀ w, G.Adj b w → w = a) :
    isoCount (G.deleteEdge a b) = isoCount G + 2 := by
  classical
  have haG : a ∉ Finset.univ.filter (fun v => ∀ w, ¬ G.Adj v w) := by
    simp only [Finset.mem_filter, Finset.mem_univ, true_and]
    intro hcon
    exact hcon b hAdj
  have hbG : b ∉ Finset.univ.filter (fun v => ∀ w, ¬ G.Adj v w) := by
    simp only [Finset.mem_filter, Finset.mem_univ, true_and]
    intro hcon
    exact hcon a (G.symm a b hAdj)
  have hset : (Finset.univ.filter (fun v => ∀ w, ¬ (G.deleteEdge a b).Adj v w)) =
      insert a (insert b (Finset.univ.filter (fun v => ∀ w, ¬ G.Adj v w))) := by
    ext v
    simp only [Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_insert]
    constructor
    · intro h
      rcases (mem_isoSet_deleteEdge hab).mp h with h | ⟨rfl, -⟩ | ⟨rfl, -⟩
      · exact Or.inr (Or.inr h)
      · exact Or.inl rfl
      · exact Or.inr (Or.inl rfl)
    · rintro (rfl | rfl | h)
      · exact (mem_isoSet_deleteEdge hab).mpr (Or.inr (Or.inl ⟨rfl, hD1⟩))
      · exact (mem_isoSet_deleteEdge hab).mpr (Or.inr (Or.inr ⟨rfl, hD2⟩))
      · exact (mem_isoSet_deleteEdge hab).mpr (Or.inl h)
  have hab' : a ∉ insert b (Finset.univ.filter (fun v => ∀ w, ¬ G.Adj v w)) := by
    simp only [Finset.mem_insert, not_or]
    exact ⟨hab, haG⟩
  unfold isoCount; rw [hset, Finset.card_insert_of_notMem hab',
    Finset.card_insert_of_notMem hbG]

/-- Deleting one edge removes exactly two darts. -/
theorem card_dart_deleteEdge {V : Type*} [Fintype V] [DecidableEq V]
    {G : FinGraph V} {a b : V} (hAdj : G.Adj a b) :
    Fintype.card (Dart (G.deleteEdge a b)) + 2 = Fintype.card (Dart G) := by
  have hab : a ≠ b := fun hh => G.irrefl b (hh ▸ hAdj)
  have hδ : delDartA hAdj ≠ delDartB hAdj :=
    fun h => hab (congrArg Prod.fst (Subtype.ext_iff.mp h))
  have h1 : Fintype.card (Dart (G.deleteEdge a b)) =
      Fintype.card (SurvDart G a b) := Fintype.card_congr (delDartEquiv a b)
  have h2 : Fintype.card (SurvDart G a b) =
      (Finset.univ.filter (fun z : Dart G => z.1 ≠ (a, b) ∧ z.1 ≠ (b, a))).card := by
    rw [← Finset.card_univ]
    apply Finset.card_bij (fun (z : SurvDart G a b) _ => z.1)
    · intro z _
      rw [Finset.mem_filter]
      exact ⟨Finset.mem_univ _, z.2⟩
    · intro z₁ _ z₂ _ h
      exact Subtype.ext h
    · intro w hw
      rw [Finset.mem_filter] at hw
      exact ⟨⟨w, hw.2⟩, Finset.mem_univ _, rfl⟩
  have h3 : (Finset.univ.filter (fun z : Dart G => z.1 ≠ (a, b) ∧ z.1 ≠ (b, a))) =
      Finset.univ \ {delDartA hAdj, delDartB hAdj} := by
    ext z
    simp only [Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_sdiff,
      Finset.mem_insert, Finset.mem_singleton, not_or]
    constructor
    · rintro ⟨h1, h2⟩
      exact ⟨fun hh => h1 (congrArg Subtype.val hh),
        fun hh => h2 (congrArg Subtype.val hh)⟩
    · rintro ⟨h1, h2⟩
      constructor
      · intro hh; exact h1 (Subtype.ext hh)
      · intro hh; exact h2 (Subtype.ext hh)
  have hge : 2 ≤ Fintype.card (Dart G) := by
    rw [← Finset.card_univ]
    calc (2 : ℕ) = ({delDartA hAdj, delDartB hAdj} : Finset (Dart G)).card :=
          (Finset.card_pair hδ).symm
      _ ≤ Finset.univ.card := Finset.card_le_card (Finset.subset_univ _)
  rw [h1, h2, h3, Finset.card_sdiff, Finset.inter_univ, Finset.card_univ,
    Finset.card_pair hδ]
  omega

/-- The Euler characteristic on edge-carrying vertices: V* − E + F. -/
noncomputable def chiStar {V : Type*} [Fintype V] [DecidableEq V] {G : FinGraph V}
    (R : RotSys G) : ℤ :=
  (starCount G : ℤ) - (Fintype.card (Dart G) : ℤ) / 2 + (faceCount R : ℤ)

/-- C*: vertex components minus isolated vertices. -/
noncomputable def compStar {V : Type*} [Fintype V] [DecidableEq V]
    (G : FinGraph V) : ℤ :=
  (vertexCompCount G : ℤ) - (isoCount G : ℤ)

/-- MONOTONICITY: one-edge deletion never decreases χ* − 2C*. -/
theorem chiStar_delRotSys_ge {V : Type*} [Fintype V] [DecidableEq V]
    {G : FinGraph V} (R : RotSys G) {a b : V} (hab : a ≠ b) (hAdj : G.Adj a b) :
    chiStar R - 2 * compStar G ≤
      chiStar (delRotSys R hab) - 2 * compStar (G.deleteEdge a b) := by
  have hId : (starCount (G.deleteEdge a b) : ℤ) =
      (starCount G : ℤ) - ((isoCount (G.deleteEdge a b) : ℤ) -
        (isoCount G : ℤ)) := by
    have h1 : (starCount (G.deleteEdge a b) : ℤ) +
        (isoCount (G.deleteEdge a b) : ℤ) = Fintype.card V := by
      exact_mod_cast starCount_add_isoCount (G.deleteEdge a b)
    have h2 : (starCount G : ℤ) + (isoCount G : ℤ) = Fintype.card V := by
      exact_mod_cast starCount_add_isoCount G
    omega
  have hDart : (Fintype.card (Dart (G.deleteEdge a b)) : ℤ) =
      (Fintype.card (Dart G) : ℤ) - 2 := by
    have h : (Fintype.card (Dart (G.deleteEdge a b)) : ℤ) + 2 =
        Fintype.card (Dart G) := by
      exact_mod_cast card_dart_deleteEdge hAdj
    omega
  have hchi : chiStar (delRotSys R hab) =
      chiStar R + (((starCount (G.deleteEdge a b) : ℤ) - (starCount G : ℤ)) + 1 +
        ((faceCount (delRotSys R hab) : ℤ) - (faceCount R : ℤ))) := by
    unfold chiStar
    rw [hDart]
    omega
  have hcomp : compStar (G.deleteEdge a b) = compStar G +
      (((vertexCompCount (G.deleteEdge a b) : ℤ) - (vertexCompCount G : ℤ)) -
        ((isoCount (G.deleteEdge a b) : ℤ) - (isoCount G : ℤ))) := by
    unfold compStar
    ring
  by_cases hA1 : R.rot (delDartA hAdj) = delDartA hAdj <;>
    by_cases hA2 : R.rot (delDartB hAdj) = delDartB hAdj
  · have hF : (faceCount (delRotSys R hab) : ℤ) = (faceCount R : ℤ) - 1 :=
      faceCount_deleteEdge_caseD R hab hAdj hA1 hA2
    have hiso : (isoCount (G.deleteEdge a b) : ℤ) = (isoCount G : ℤ) + 2 := by
      exact_mod_cast isoCount_deleteEdge_caseD hab hAdj
        ((rot_delDartA_eq_self_iff R hAdj).mp hA1)
        ((rot_delDartB_eq_self_iff R hAdj).mp hA2)
    have hvcc : (vertexCompCount (G.deleteEdge a b) : ℤ) ≤
        (vertexCompCount G : ℤ) + 1 := by
      exact_mod_cast vertexCompCount_deleteEdge_le hAdj
    omega
  · have hnotD : ¬ (R.rot (delDartA hAdj) = delDartA hAdj ∧
        R.rot (delDartB hAdj) = delDartB hAdj) := fun hh => hA2 hh.2
    have hF : (faceCount (delRotSys R hab) : ℤ) = (faceCount R : ℤ) :=
      faceCount_deleteEdge_caseBC R hab hAdj (Or.inl hA1) hnotD
    have hiso : (isoCount (G.deleteEdge a b) : ℤ) = (isoCount G : ℤ) + 1 := by
      exact_mod_cast isoCount_deleteEdge_caseB hab hAdj
        ((rot_delDartA_eq_self_iff R hAdj).mp hA1)
        (mt (rot_delDartB_eq_self_iff R hAdj).mpr hA2)
    have hvcc : (vertexCompCount (G.deleteEdge a b) : ℤ) ≤
        (vertexCompCount G : ℤ) + 1 := by
      exact_mod_cast vertexCompCount_deleteEdge_le hAdj
    omega
  · have hnotD : ¬ (R.rot (delDartA hAdj) = delDartA hAdj ∧
        R.rot (delDartB hAdj) = delDartB hAdj) := fun hh => hA1 hh.1
    have hF : (faceCount (delRotSys R hab) : ℤ) = (faceCount R : ℤ) :=
      faceCount_deleteEdge_caseBC R hab hAdj (Or.inr hA2) hnotD
    have hiso : (isoCount (G.deleteEdge a b) : ℤ) = (isoCount G : ℤ) + 1 := by
      exact_mod_cast isoCount_deleteEdge_caseC hab hAdj
        (mt (rot_delDartA_eq_self_iff R hAdj).mpr hA1)
        ((rot_delDartB_eq_self_iff R hAdj).mp hA2)
    have hvcc : (vertexCompCount (G.deleteEdge a b) : ℤ) ≤
        (vertexCompCount G : ℤ) + 1 := by
      exact_mod_cast vertexCompCount_deleteEdge_le hAdj
    omega
  · have hF : (faceCount (delRotSys R hab) : ℤ) = (faceCount R : ℤ) +
        (if Equiv.Perm.SameCycle (facePerm R) (spliceP R hAdj) (spliceQ R hAdj)
          then 1 else -1) :=
      faceCount_deleteEdge_caseA R hab hAdj hA1 hA2
    have hiso : (isoCount (G.deleteEdge a b) : ℤ) = (isoCount G : ℤ) := by
      exact_mod_cast isoCount_deleteEdge_caseA hab hAdj
        (mt (rot_delDartA_eq_self_iff R hAdj).mpr hA1)
        (mt (rot_delDartB_eq_self_iff R hAdj).mpr hA2)
    by_cases hsc : Equiv.Perm.SameCycle (facePerm R) (spliceP R hAdj)
        (spliceQ R hAdj)
    · rw [if_pos hsc] at hF
      have hvcc : (vertexCompCount (G.deleteEdge a b) : ℤ) ≤
          (vertexCompCount G : ℤ) + 1 := by
        exact_mod_cast vertexCompCount_deleteEdge_le hAdj
      omega
    · rw [if_neg hsc] at hF
      have hvcc : (vertexCompCount (G.deleteEdge a b) : ℤ) ≤
          (vertexCompCount G : ℤ) := by
        exact_mod_cast vertexCompCount_deleteEdge_le_of_reach hAdj
          (VReach_deleteEdge_of_merge R hab hAdj hA2 hsc)
      omega

/-- THE GENUS BOUND: every rotation system has χ* ≤ 2C*. -/
theorem chiStar_le_two_compStar : ∀ (n : ℕ) {V : Type*} [Fintype V]
    [DecidableEq V] {G : FinGraph V} (R : RotSys G),
    Fintype.card (Dart G) = n → chiStar R ≤ 2 * compStar G := by
  intro n
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    intro V _ _ G R hcard
    by_cases h0 : Fintype.card (Dart G) = 0
    · classical
      have hnoadj : ∀ u w, ¬ G.Adj u w := by
        intro u w hw
        have hempty : IsEmpty (Dart G) := Fintype.card_eq_zero_iff.mp h0
        exact hempty.false ⟨(u, w), hw⟩
      have hstar : starCount G = 0 := by
        rw [starCount, Finset.card_eq_zero]
        apply Finset.filter_false_of_mem
        intro v _ hcon
        obtain ⟨w, hw⟩ : ∃ w, G.Adj v w := by
          by_contra hn
          exact hcon (fun w hw => hn ⟨w, hw⟩)
        exact hnoadj v w hw
      have hF0 : faceCount R = 0 := by
        by_contra hne
        have hcard : 0 < (facePerm R).cycleType.card := Nat.pos_of_ne_zero hne
        obtain ⟨n, hn⟩ := Multiset.exists_mem_of_ne_zero
          (Multiset.card_pos.mp hcard)
        have h2 := Equiv.Perm.two_le_of_mem_cycleType hn
        have hsum := Equiv.Perm.sum_cycleType_le (facePerm R)
        obtain ⟨t, ht⟩ := Multiset.exists_cons_of_mem hn
        have hle : n ≤ (facePerm R).cycleType.sum := by
          rw [ht, Multiset.sum_cons]
          exact Nat.le_add_right _ _
        omega
      have hiso : isoCount G = Fintype.card V := by
        rw [isoCount]
        have hset : (Finset.univ.filter (fun v => ∀ w, ¬ G.Adj v w)) =
            Finset.univ := by
          apply Finset.filter_true_of_mem
          intro v _ w
          exact hnoadj v w
        rw [hset, Finset.card_univ]
      have hvcc : vertexCompCount G = Fintype.card V := by
        have hclass : ∀ x : V, compClassV G x = {x} := by
          intro x
          ext y
          rw [mem_compClassV]
          constructor
          · intro h
            induction h with
            | refl => exact Finset.mem_singleton_self _
            | step _ hadj _ => exact absurd hadj (hnoadj _ _)
          · intro h
            rw [Finset.mem_singleton] at h
            rw [h]; exact VReach.refl _
        unfold vertexCompCount
        rw [Finset.image_congr (fun x _ => hclass x)]
        have hinj : Function.Injective (fun x : V => ({x} : Finset V)) := by
          intro x y h
          have h2 : ({x} : Finset V) = {y} := h
          have hx : x ∈ ({y} : Finset V) := by
            rw [← h2]; exact Finset.mem_singleton_self x
          exact Finset.mem_singleton.mp hx
        rw [Finset.card_image_of_injective _ hinj, Finset.card_univ]
      have hcomp : compStar G = 0 := by
        rw [compStar, hvcc, hiso]
        exact sub_self _
      have hchi : chiStar R = 0 := by
        unfold chiStar
        rw [hstar, hF0, h0]
        simp
      rw [hchi, hcomp]
      simp
    · obtain ⟨d₀⟩ : Nonempty (Dart G) :=
        Fintype.card_pos_iff.mp (Nat.pos_of_ne_zero h0)
      have hAdj : G.Adj d₀.1.1 d₀.1.2 := d₀.2
      have hab : d₀.1.1 ≠ d₀.1.2 := fun hh => G.irrefl _ (hh ▸ d₀.2)
      have hlt : Fintype.card (Dart (G.deleteEdge d₀.1.1 d₀.1.2)) < n := by
        have h := card_dart_deleteEdge hAdj
        omega
      have ih' := ih _ hlt (delRotSys R hab) rfl
      have hmono := chiStar_delRotSys_ge R hab hAdj
      omega

/-- The graph with every edge of the list removed (tail first). -/
def deleteList {V : Type*} (G : FinGraph V) : List (V × V) → FinGraph V
  | [] => G
  | (a, b) :: l => (deleteList G l).deleteEdge a b

/-- The iterated deleted rotation system. -/
noncomputable def delRotList {V : Type*} [Fintype V] {G : FinGraph V}
    (R : RotSys G) :
    ∀ (l : List (V × V)), (∀ p ∈ l, p.1 ≠ p.2) → RotSys (deleteList G l)
  | [], _ => R
  | (a, b) :: l, hl =>
    delRotSys (delRotList R l (fun p hp => hl p (List.mem_cons_of_mem _ hp)))
      (hl (a, b) (List.mem_cons_self))

/-- Adjacency in the list-deleted graph: ambient adjacency with no
    listed pair in either orientation. -/
theorem deleteList_adj {V : Type*} {G : FinGraph V} :
    ∀ (l : List (V × V)) (x y : V),
      (deleteList G l).Adj x y ↔ G.Adj x y ∧ (x, y) ∉ l ∧ (y, x) ∉ l := by
  intro l
  induction l with
  | nil => intro x y; simp [deleteList]
  | cons p l ih =>
    obtain ⟨a, b⟩ := p
    intro x y
    have hrec : deleteList G ((a, b) :: l) = (deleteList G l).deleteEdge a b :=
      rfl
    rw [hrec]
    show ((deleteList G l).deleteEdge a b).Adj x y ↔ _
    constructor
    · intro h
      obtain ⟨h1, h2⟩ := h
      rw [ih] at h1
      refine ⟨h1.1, ?_, ?_⟩
      · intro hm
        rw [List.mem_cons] at hm
        rcases hm with hm | hm
        · rw [Prod.mk.injEq] at hm
          exact h2 (Or.inl hm)
        · exact h1.2.1 hm
      · intro hm
        rw [List.mem_cons] at hm
        rcases hm with hm | hm
        · rw [Prod.mk.injEq] at hm
          exact h2 (Or.inr ⟨hm.2, hm.1⟩)
        · exact h1.2.2 hm
    · rintro ⟨h1, h2, h3⟩
      constructor
      · rw [ih]
        exact ⟨h1, fun hm => h2 (List.mem_cons_of_mem _ hm),
          fun hm => h3 (List.mem_cons_of_mem _ hm)⟩
      · intro hc
        rcases hc with ⟨h4, h5⟩ | ⟨h4, h5⟩
        · exact h2 (h4 ▸ h5 ▸ List.mem_cons_self)
        · exact h3 (h5 ▸ h4 ▸ List.mem_cons_self)

/-- The inclusion of darts of the list-deleted graph into ambient
    darts (same pair, ambient adjacency from the characterization). -/
def dartInclList {V : Type*} {G : FinGraph V} {l : List (V × V)}
    (d : Dart (deleteList G l)) : Dart G :=
  ⟨d.1, ((deleteList_adj l d.1.1 d.1.2).mp d.2).1⟩

theorem dartInclList_val {V : Type*} {G : FinGraph V} {l : List (V × V)}
    (d : Dart (deleteList G l)) : (dartInclList d).1 = d.1 := rfl

/-- MONOTONICITY ALONG A LIST: deleting any list of edges never
    decreases χ* − 2C*. The list must consist of genuine edges, with
    no pair repeated and no pair's flip present (each unordered edge
    is deleted once, and is still present when its turn comes). -/
theorem chiStar_delRotList_ge {V : Type*} [Fintype V] [DecidableEq V]
    {G : FinGraph V} (R : RotSys G) :
    ∀ (l : List (V × V)) (hl : ∀ p ∈ l, p.1 ≠ p.2),
      l.Nodup → (∀ p ∈ l, (p.2, p.1) ∉ l) → (∀ p ∈ l, G.Adj p.1 p.2) →
      chiStar R - 2 * compStar G ≤
        chiStar (delRotList R l hl) - 2 * compStar (deleteList G l) := by
  intro l
  induction l with
  | nil =>
    intro hl _ _ _
    simp [delRotList, deleteList]
  | cons p l ih =>
    obtain ⟨a, b⟩ := p
    intro hl hnodup hflip hadj
    have hl' : ∀ q ∈ l, q.1 ≠ q.2 := fun q hq => hl q (List.mem_cons_of_mem _ hq)
    have hab : a ≠ b := hl (a, b) List.mem_cons_self
    have hnodup' : l.Nodup := (List.nodup_cons.mp hnodup).2
    have hnin : (a, b) ∉ l := (List.nodup_cons.mp hnodup).1
    have hflip' : ∀ q ∈ l, (q.2, q.1) ∉ l :=
      fun q hq hmem => hflip q (List.mem_cons_of_mem _ hq)
        (List.mem_cons_of_mem _ hmem)
    have hadj' : ∀ q ∈ l, G.Adj q.1 q.2 :=
      fun q hq => hadj q (List.mem_cons_of_mem _ hq)
    have hflipab : (b, a) ∉ l := by
      intro hm
      have hmem : (b, a) ∈ (a, b) :: l := List.mem_cons_of_mem _ hm
      exact hflip (a, b) List.mem_cons_self hmem
    have hAdjStep : (deleteList G l).Adj a b := by
      rw [deleteList_adj]
      exact ⟨hadj (a, b) List.mem_cons_self, hnin, hflipab⟩
    have hstep := chiStar_delRotSys_ge (delRotList R l hl') hab hAdjStep
    have ih' := ih hl' hnodup' hflip' hadj'
    have hdef : delRotList R ((a, b) :: l) hl =
        delRotSys (delRotList R l hl') hab := rfl
    rw [hdef]
    show chiStar R - 2 * compStar G ≤
      chiStar (delRotSys (delRotList R l hl') hab) -
        2 * compStar ((deleteList G l).deleteEdge a b)
    omega

/-- PLANARITY, per component: χ* = 2C* — every component has genus
    zero. For a connected system with no isolated vertices this is the
    Stage 1 Euler equation V − E + F = 2. -/
noncomputable def IsPlanarR {V : Type*} [Fintype V] [DecidableEq V]
    {G : FinGraph V} (R : RotSys G) : Prop :=
  chiStar R = 2 * compStar G

/-- HEREDITY: every list-deleted subsystem of a planar system is
    planar (monotonicity from below, the genus bound from above). -/
theorem IsPlanarR_delRotList {V : Type*} [Fintype V] [DecidableEq V]
    {G : FinGraph V} (R : RotSys G) (hplan : IsPlanarR R)
    (l : List (V × V)) (hl : ∀ p ∈ l, p.1 ≠ p.2) (hnodup : l.Nodup)
    (hflip : ∀ p ∈ l, (p.2, p.1) ∉ l) (hadj : ∀ p ∈ l, G.Adj p.1 p.2) :
    IsPlanarR (delRotList R l hl) := by
  have hge := chiStar_delRotList_ge R l hl hnodup hflip hadj
  have hle := chiStar_le_two_compStar (Fintype.card (Dart (deleteList G l)))
    (delRotList R l hl) rfl
  unfold IsPlanarR at hplan ⊢
  omega

/-- UNTOUCHED FIBRE: if no dart at `x` is deleted by the list (in
    either orientation), the deleted rotation at a dart over `x` is
    the ambient rotation. -/
theorem dartInclList_delRotList_rot_of_untouched {V : Type*} [Fintype V]
    [DecidableEq V] :
    ∀ {G : FinGraph V} (R : RotSys G) (l : List (V × V))
      (hl : ∀ p ∈ l, p.1 ≠ p.2) (x : V),
      (∀ z : Dart G, z.1.1 = x → ∀ p ∈ l, z.1 ≠ p ∧ z.1 ≠ (p.2, p.1)) →
      ∀ d : Dart (deleteList G l), d.1.1 = x →
        dartInclList ((delRotList R l hl).rot d) = R.rot (dartInclList d) := by
  intro G R l
  induction l generalizing G R with
  | nil =>
    intro hl x _ d _
    apply Subtype.ext
    show ((delRotList R [] hl).rot d).1 = (R.rot (dartInclList d)).1
    congr 1
  | cons p l ih =>
    obtain ⟨a, b⟩ := p
    intro hl x hunto d hd
    have hl' : ∀ q ∈ l, q.1 ≠ q.2 := fun q hq => hl q (List.mem_cons_of_mem _ hq)
    have hab : a ≠ b := hl (a, b) List.mem_cons_self
    have hunto' : ∀ z : Dart G, z.1.1 = x → ∀ q ∈ l, z.1 ≠ q ∧ z.1 ≠ (q.2, q.1) :=
      fun z hz q hq => hunto z hz q (List.mem_cons_of_mem _ hq)
    -- the same dart, viewed in the one-step-deleted graph
    set e' : Dart ((deleteList G l).deleteEdge a b) := ⟨d.1, d.2⟩ with he'def
    have hIH := ih R hl' x hunto' (dartIncl e') hd
    have hnotdel : ¬ (((delRotList R l hl').rot (dartIncl e')).1 = (a, b) ∨
        ((delRotList R l hl').rot (dartIncl e')).1 = (b, a)) := by
      intro hc
      have hpair : ((delRotList R l hl').rot (dartIncl e')).1 =
          (R.rot (dartInclList d)).1 := by
        have h1 : dartInclList (dartIncl e') = dartInclList d :=
          Subtype.ext rfl
        rw [← h1]
        exact congrArg Subtype.val hIH
      have htail : (R.rot (dartInclList d)).1.1 = x := by
        rw [R.rot_tail]; exact hd
      obtain ⟨hne1, hne2⟩ := hunto (R.rot (dartInclList d)) htail (a, b)
        List.mem_cons_self
      rcases hc with hc | hc
      · exact hne1 (hpair ▸ hc)
      · exact hne2 (hpair ▸ hc)
    have hstep : dartIncl (delRotFun (delRotList R l hl') hab e') =
        (delRotList R l hl').rot (dartIncl e') :=
      dartIncl_delRotFun_of_not_del _ hab e' hnotdel
    have h1 : (delRotList R ((a, b) :: l) hl).rot d =
        delRotFun (delRotList R l hl') hab e' := by
      apply Subtype.ext
      show delRotPair (delRotList R l hl') a b e' =
        delRotPair (delRotList R l hl') a b e'
      rfl
    apply Subtype.ext
    show ((delRotList R ((a, b) :: l) hl).rot d).1 = (R.rot (dartInclList d)).1
    rw [h1]
    have e1 : (delRotFun (delRotList R l hl') hab e').1 =
        ((delRotList R l hl').rot (dartIncl e')).1 := congrArg Subtype.val hstep
    rw [e1]
    have e2 : ((delRotList R l hl').rot (dartIncl e')).1 =
        (R.rot (dartInclList d)).1 := by
      have h1' : dartInclList (dartIncl e') = dartInclList d :=
        Subtype.ext rfl
      rw [← h1']
      exact congrArg Subtype.val hIH
    rw [e2]

/-- FIBRE SWAP: in any rotation system, if the fibre at `x` consists
    of exactly two darts, the rotation swaps them. -/
theorem rot_eq_of_fibre_pair {V : Type*} [Fintype V] [DecidableEq V]
    {G : FinGraph V} (R : RotSys G) {x : V} {d d' : Dart G}
    (hd : d.1.1 = x) (hd' : d'.1.1 = x) (hne : d ≠ d')
    (hfib : ∀ z : Dart G, z.1.1 = x → z = d ∨ z = d') :
    R.rot d = d' := by
  have hmem : R.rot d = d ∨ R.rot d = d' :=
    hfib (R.rot d) (by rw [R.rot_tail]; exact hd)
  rcases hmem with h | h
  · exfalso
    obtain ⟨k, hk⟩ := R.rot_cycles d d' (by rw [hd, hd'])
    have claim : ∀ k : ℕ, (R.rot ^ k) d = d := by
      intro k
      induction k with
      | zero => rfl
      | succ k ih => rw [pow_succ', Equiv.Perm.mul_apply, ih, h]
    rw [claim k] at hk
    exact hne hk
  · exact h

/-- `y` immediately follows `x` in the list `l`. -/
def AdjIn {V : Type*} (l : List V) (x y : V) : Prop :=
  ∃ l₁ l₂, l = l₁ ++ x :: y :: l₂

theorem AdjIn.mem_left {V : Type*} {l : List V} {x y : V} (h : AdjIn l x y) :
    x ∈ l := by
  obtain ⟨l₁, l₂, rfl⟩ := h
  exact List.mem_append_right _ List.mem_cons_self

theorem AdjIn.mem_right {V : Type*} {l : List V} {x y : V} (h : AdjIn l x y) :
    y ∈ l := by
  obtain ⟨l₁, l₂, rfl⟩ := h
  exact List.mem_append_right _ (List.mem_cons_of_mem _ List.mem_cons_self)

/-- Consecutive entries of an adjacency chain are adjacent. -/
theorem AdjIn.adj {V : Type*} {G : FinGraph V} {l : List V} {x y : V} :
    AdjChain G l → AdjIn l x y → G.Adj x y := by
  intro hc ha
  induction hc with
  | nil =>
    obtain ⟨l₁, l₂, h⟩ := ha
    cases l₁ <;> simp at h
  | singleton z =>
    obtain ⟨l₁, l₂, h⟩ := ha
    have hlen := congrArg List.length h
    cases l₁ <;> simp at hlen
  | cons hadj hc ih =>
    obtain ⟨l₁, l₂, h⟩ := ha
    cases l₁ with
    | nil =>
      simp only [List.nil_append, List.cons.injEq] at h
      exact h.1 ▸ h.2.1 ▸ hadj
    | cons u l₁ =>
      exact ih ⟨l₁, l₂, (List.cons.inj h).2⟩

/-- The first-occurrence decomposition of a list at `x` is unique. -/
theorem List.split_first_unique {V : Type*} {x : V} :
    ∀ {l l₁ r₁ l₂ r₂ : List V}, l = l₁ ++ x :: r₁ → x ∉ l₁ →
      l = l₂ ++ x :: r₂ → x ∉ l₂ → l₁ = l₂ ∧ r₁ = r₂ := by
  intro l l₁
  induction l₁ generalizing l with
  | nil =>
    intro r₁ l₂ r₂ h₁ hx₁ h₂ hx₂
    cases l₂ with
    | nil =>
      simp only [List.nil_append] at h₁ h₂
      exact ⟨rfl, (List.cons.inj (h₁.symm.trans h₂)).2⟩
    | cons u l₂ =>
      exfalso
      simp only [List.nil_append] at h₁
      have hxu : x = u := (List.cons.inj (h₁.symm.trans h₂)).1
      exact hx₂ (List.mem_cons.mpr (Or.inl hxu))
  | cons u l₁ ih =>
    intro r₁ l₂ r₂ h₁ hx₁ h₂ hx₂
    cases l₂ with
    | nil =>
      exfalso
      simp only [List.nil_append] at h₂
      have hxu : x = u := (List.cons.inj (h₂.symm.trans h₁)).1
      exact hx₁ (List.mem_cons.mpr (Or.inl hxu))
    | cons w l₂ =>
      have huw : u = w := (List.cons.inj (h₁.symm.trans h₂)).1
      obtain rfl : w = u := huw.symm
      have htail : l₁ ++ x :: r₁ = l₂ ++ x :: r₂ :=
        (List.cons.inj (h₁.symm.trans h₂)).2
      obtain ⟨h1, h2⟩ := ih rfl
        (fun hm => hx₁ (List.mem_cons_of_mem _ hm)) htail
        (fun hm => hx₂ (List.mem_cons_of_mem _ hm))
      exact ⟨congrArg (List.cons w) h1, h2⟩

/-- In a nodup list, an `AdjIn` decomposition at `x` is automatically
    the first-occurrence decomposition. -/
theorem AdjIn.first_occurrence {V : Type*} [DecidableEq V] {l : List V} (hnd : l.Nodup)
    {x y : V} (h : AdjIn l x y) :
    ∃ l₁ r, l = l₁ ++ x :: y :: r ∧ x ∉ l₁ := by
  have hxmem : x ∈ l := AdjIn.mem_left h
  obtain ⟨m₁, m₂, hm⟩ := h
  have hx : x ∉ m₁ := by
    intro hxmem
    have hpair := (List.pairwise_append.mp (hm ▸ hnd)).2.2
    exact hpair x hxmem x (List.mem_cons_self) rfl
  obtain ⟨l₁, l₂, hl, hlx⟩ := List.split_at_first l x hxmem
  obtain ⟨h1, h2⟩ := List.split_first_unique hl hlx hm hx
  exact ⟨l₁, m₂, h1 ▸ hm, hlx⟩

/-- Successors are unique in a nodup list. -/
theorem AdjIn.succ_unique {V : Type*} [DecidableEq V] {l : List V} (hnd : l.Nodup) {x y y' : V}
    (h : AdjIn l x y) (h' : AdjIn l x y') : y = y' := by
  obtain ⟨l₁, r, hl, hlx⟩ := h.first_occurrence hnd
  obtain ⟨l₁', r', hl', hlx'⟩ := h'.first_occurrence hnd
  obtain ⟨-, h2⟩ := List.split_first_unique hl hlx hl' hlx'
  exact (List.cons.inj h2).1

/-- `AdjIn` transports along reversal, swapping the roles. -/
theorem AdjIn.reverse {V : Type*} {l : List V} {x y : V} :
    AdjIn l x y ↔ AdjIn l.reverse y x := by
  constructor
  · intro h
    obtain ⟨l₁, l₂, hl⟩ := h
    refine ⟨l₂.reverse, l₁.reverse, ?_⟩
    rw [hl, List.reverse_append]
    simp [List.reverse_cons, List.append_assoc]
  · intro h
    obtain ⟨l₁, l₂, hl⟩ := h
    refine ⟨l₂.reverse, l₁.reverse, ?_⟩
    have hl2 : l = (l₁ ++ y :: x :: l₂).reverse := by
      conv_lhs => rw [← List.reverse_reverse l]
      rw [hl]
    rw [hl2, List.reverse_append]
    simp [List.reverse_cons, List.append_assoc]

/-- Predecessors are unique in a nodup list. -/
theorem AdjIn.pred_unique {V : Type*} [DecidableEq V] {l : List V} (hnd : l.Nodup) {x y y' : V}
    (h : AdjIn l y x) (h' : AdjIn l y' x) : y = y' :=
  AdjIn.succ_unique (List.nodup_reverse.mpr hnd) (AdjIn.reverse.mp h)
    (AdjIn.reverse.mp h')

/-- A nonempty list ends in a singleton append. -/
theorem List.exists_append_singleton {V : Type*} {l : List V} (h : l ≠ []) :
    ∃ l' x, l = l' ++ [x] := by
  induction l with
  | nil => simp at h
  | cons a l ih =>
    cases l with
    | nil => exact ⟨[], a, rfl⟩
    | cons b l =>
      obtain ⟨l', x, hx⟩ := ih (by simp)
      exact ⟨a :: l', x, by rw [hx]; rfl⟩

/-- Every entry of a list except the last has a successor. -/
theorem AdjIn.succ_exists {V : Type*} [DecidableEq V] {l : List V} {x : V}
    (hx : x ∈ l) : (∃ y, AdjIn l x y) ∨ l.getLast? = some x := by
  obtain ⟨l₁, l₂, hl, -⟩ := List.split_at_first l x hx
  cases l₂ with
  | nil =>
    right
    have hgl : ∀ (m : List V) (z : V), (m ++ [z]).getLast? = some z := by
      intro m z
      induction m with
      | nil => rfl
      | cons u m ih =>
        cases m with
        | nil => rfl
        | cons w m => exact ih
    rw [hl]
    have : l₁ ++ x :: [] = l₁ ++ [x] := rfl
    rw [this]
    exact hgl l₁ x
  | cons y l₂ => exact Or.inl ⟨y, l₁, l₂, hl⟩

/-- Every entry of a list except the head has a predecessor. -/
theorem AdjIn.pred_exists {V : Type*} [DecidableEq V] {l : List V} {x : V}
    (hx : x ∈ l) : (∃ y, AdjIn l y x) ∨ l.head? = some x := by
  obtain ⟨l₁, l₂, hl, -⟩ := List.split_at_first l x hx
  cases l₁ with
  | nil =>
    right
    rw [hl]
    rfl
  | cons u l₁ =>
    obtain ⟨l₁', w, hw⟩ := List.exists_append_singleton
      (l := u :: l₁) (by simp)
    refine Or.inl ⟨w, l₁', l₂, ?_⟩
    rw [hl, hw]
    simp [List.append_assoc]
open Classical in

/-- The deletion list of all non-`E` edges, one orientation each. -/
noncomputable def edgeList {V : Type*} [Fintype V] [DecidableEq V] (G : FinGraph V)
    (E : V → V → Prop) : List (V × V) :=
  ((Finset.univ.filter (fun p : V × V => G.Adj p.1 p.2 ∧ ¬ E p.1 p.2)).filter
    (fun p => ((Fintype.equivFin V) p.1).val < ((Fintype.equivFin V) p.2).val)).toList

theorem mem_edgeList {V : Type*} [Fintype V] [DecidableEq V] {G : FinGraph V}
    {E : V → V → Prop} {p : V × V} :
    p ∈ edgeList G E ↔ (G.Adj p.1 p.2 ∧ ¬ E p.1 p.2) ∧
      ((Fintype.equivFin V) p.1).val < ((Fintype.equivFin V) p.2).val := by
  classical
  unfold edgeList
  simp only [Finset.mem_toList, Finset.mem_filter, Finset.mem_univ, true_and]

theorem edgeList_ne {V : Type*} [Fintype V] [DecidableEq V] {G : FinGraph V}
    {E : V → V → Prop} : ∀ p ∈ edgeList G E, p.1 ≠ p.2 :=
  fun p hp h => G.irrefl p.2 (h ▸ (mem_edgeList.mp hp).1.1)

theorem edgeList_nodup {V : Type*} [Fintype V] [DecidableEq V] {G : FinGraph V}
    {E : V → V → Prop} : (edgeList G E).Nodup :=
  Finset.nodup_toList _

theorem edgeList_flip {V : Type*} [Fintype V] [DecidableEq V] {G : FinGraph V}
    {E : V → V → Prop} : ∀ p ∈ edgeList G E, (p.2, p.1) ∉ edgeList G E := by
  intro p hp hflip
  have h1 := (mem_edgeList.mp hp).2
  have h2 := (mem_edgeList.mp hflip).2
  simp only at h2
  omega

theorem edgeList_adj {V : Type*} [Fintype V] [DecidableEq V] {G : FinGraph V}
    {E : V → V → Prop} : ∀ p ∈ edgeList G E, G.Adj p.1 p.2 :=
  fun p hp => (mem_edgeList.mp hp).1.1

/-- The subsystem cut out by a symmetric edge predicate has exactly
    the predicate's edges. -/
theorem deleteList_edgeList_adj {V : Type*} [Fintype V] [DecidableEq V]
    {G : FinGraph V} {E : V → V → Prop} (hEsymm : ∀ x y, E x y → E y x)
    (x y : V) :
    (deleteList G (edgeList G E)).Adj x y ↔ G.Adj x y ∧ E x y := by
  rw [deleteList_adj]
  constructor
  · rintro ⟨hAdj, h1, h2⟩
    refine ⟨hAdj, ?_⟩
    by_contra hE
    by_cases hlt : ((Fintype.equivFin V) x).val < ((Fintype.equivFin V) y).val
    · exact h1 (mem_edgeList.mpr ⟨⟨hAdj, hE⟩, hlt⟩)
    · have hne : x ≠ y := by
        rintro rfl
        exact G.irrefl x hAdj
      have hlt' : ((Fintype.equivFin V) y).val < ((Fintype.equivFin V) x).val := by
        have hinj : ((Fintype.equivFin V) x).val ≠ ((Fintype.equivFin V) y).val := by
          intro hv
          exact hne ((Fintype.equivFin V).injective (Fin.ext hv))
        omega
      exact h2 (mem_edgeList.mpr ⟨⟨G.symm x y hAdj, fun hEy => hE (hEsymm y x hEy)⟩, hlt'⟩)
  · rintro ⟨hAdj, hE⟩
    refine ⟨hAdj, fun hmem => (mem_edgeList.mp hmem).1.2 hE, fun hmem => ?_⟩
    exact (mem_edgeList.mp hmem).1.2 (hEsymm x y hE)

/-- The tail of a dart is unchanged by any power of the rotation. -/
theorem rot_pow_tail {V : Type*} [Fintype V] [DecidableEq V] {G : FinGraph V} (R : RotSys G) :
    ∀ (σ : Equiv.Perm (Dart G)), (∀ e, (σ e).1.1 = e.1.1) →
    ∀ (n : ℕ) (d : Dart G), ((σ ^ n) d).1.1 = d.1.1 := by
  intro σ hσ n
  induction n with
  | zero => intro d; rfl
  | succ n ih =>
    intro d
    rw [pow_succ', Equiv.Perm.mul_apply, hσ, ih]

/-- The tail of a dart is unchanged by any integer power of the
    rotation — so a `SameCycle` under `rot` stays inside one fibre. -/
theorem rot_zpow_tail {V : Type*} [Fintype V] [DecidableEq V] {G : FinGraph V} (R : RotSys G) (d : Dart G) :
    ∀ k : ℤ, ((R.rot ^ k) d).1.1 = d.1.1 := by
  have hinv : ∀ σ : Equiv.Perm (Dart G), (∀ e, (σ e).1.1 = e.1.1) →
      ∀ e, ((σ⁻¹) e).1.1 = e.1.1 := by
    intro σ hσ e
    have h := hσ (σ⁻¹ e)
    have key : σ (σ⁻¹ e) = e := by
      have h2 : (σ * σ⁻¹) e = e := by
        rw [mul_inv_cancel]
        rfl
      rwa [Equiv.Perm.mul_apply] at h2
    rw [key] at h
    exact h.symm
  intro k
  obtain ⟨n, hn | hn⟩ := Int.eq_nat_or_neg k
  · rw [hn, zpow_natCast]
    exact rot_pow_tail R R.rot R.rot_tail n d
  · rw [hn, zpow_neg, zpow_natCast]
    exact hinv (R.rot ^ n) (fun e => rot_pow_tail R R.rot R.rot_tail n e) d

/-- The last entry of a nodup list has no successor in the list. -/
theorem AdjIn.not_succ_of_last {V : Type*} [DecidableEq V] {l : List V} {x : V}
    (hlast : l.getLast? = some x) (hnd : l.Nodup) : ¬ ∃ y, AdjIn l x y := by
  rintro ⟨y, h⟩
  obtain ⟨m₁, r, hm, -⟩ := h.first_occurrence hnd
  have hgl : l.getLast? = (y :: r).getLast? := by
    rw [hm]
    exact List.getLast?_append_of_ne_nil m₁ (by simp)
  rw [hgl] at hlast
  have hxmem : x ∈ y :: r := by
    have h2 := List.getLast?_eq_getLast_of_ne_nil (l := y :: r) (by simp)
    rw [hlast] at h2
    have hx2 : x = (y :: r).getLast (by simp) := by
      have h3 : some x = some ((y :: r).getLast (by simp)) := h2
      exact Option.some.inj h3
    rw [hx2]
    exact List.getLast_mem (by simp)
  have hnd2 : ((m₁ ++ [x]) ++ (y :: r)).Pairwise (· ≠ ·) := by
    rw [List.append_assoc]
    exact hm ▸ hnd
  have hrel := (List.pairwise_append.mp hnd2).2.2
  exact hrel x (List.mem_append_right _ (List.mem_singleton_self x)) x hxmem rfl

/-- The head entry of a nodup list has no predecessor in the list. -/
theorem AdjIn.not_pred_of_head {V : Type*} [DecidableEq V] {l : List V} {x : V}
    (hhead : l.head? = some x) (hnd : l.Nodup) : ¬ ∃ y, AdjIn l y x := by
  rintro ⟨y, h⟩
  obtain ⟨m₁, r, hm, -⟩ := h.first_occurrence hnd
  -- `l = m₁ ++ y :: x :: r`; the first-occurrence prefix of `x` is `m₁ ++ [y]`.
  have hxm : x ∉ m₁ ++ [y] := by
    intro hxmem
    rw [List.mem_append, List.mem_singleton] at hxmem
    rcases hxmem with hx1 | hx2
    · have hnd2 : (m₁ ++ (y :: x :: r)).Pairwise (· ≠ ·) := hm ▸ hnd
      have hrel := (List.pairwise_append.mp hnd2).2.2
      exact hrel x hx1 x (List.mem_cons_of_mem _ List.mem_cons_self) rfl
    · have hyx : y = x := hx2.symm
      have hnd2 : (m₁ ++ (y :: x :: r)).Pairwise (· ≠ ·) := hm ▸ hnd
      have htail := (List.pairwise_append.mp hnd2).2.1
      rw [hyx] at htail
      have hcon := (List.pairwise_cons.mp htail).1
      exact hcon x List.mem_cons_self rfl
  obtain ⟨A, B, hA, hxA⟩ := List.split_at_first l x (by
    rw [hm]
    exact List.mem_append_right _ (List.mem_cons_of_mem _ List.mem_cons_self))
  have hAeq : A = m₁ ++ [y] := by
    have hdec : l = (m₁ ++ [y]) ++ x :: r := by
      rw [hm]; simp [List.append_assoc]
    exact (List.split_first_unique hA hxA hdec hxm).1
  cases hm₁ : m₁ with
  | nil =>
    rw [hm₁] at hm
    simp only [List.nil_append] at hm
    rw [hm] at hhead
    simp only [List.head?_cons] at hhead
    have hyx : y = x := Option.some.inj hhead
    exact hxm (by rw [hm₁]; simp [hyx])
  | cons a m₁' =>
    have hhead2 : l.head? = some a := by
      rw [hm, hm₁]
      rfl
    rw [hhead] at hhead2
    have hax : a = x := (Option.some.inj hhead2).symm
    exact hxA (by rw [hAeq, hm₁, hax]; exact List.mem_cons_self)

/-- A walk out of an isolated vertex goes nowhere. -/
theorem VReach.eq_of_isolated {V : Type*} {G : FinGraph V} {x y : V}
    (h : VReach G x y) : (∀ z, ¬ G.Adj x z) → y = x := by
  induction h with
  | refl => intro _; rfl
  | step h hadj ih =>
    intro hiso
    rw [ih hiso] at hadj
    exact absurd hadj (hiso _)

/-- In a nodup list, the predecessor and successor of an entry are
    different — a list has no 2-cycles. -/
theorem AdjIn.pred_ne_succ {V : Type*} [DecidableEq V] {l : List V} (hnd : l.Nodup)
    {x y z : V} (h1 : AdjIn l z x) (h2 : AdjIn l x y) : z ≠ y := by
  intro hzy
  obtain ⟨m₁, r₁, hm₁, hzm⟩ := h1.first_occurrence hnd
  obtain ⟨m₂, r₂, hm₂, hxm⟩ := h2.first_occurrence hnd
  have hxpref : x ∉ m₁ ++ [z] := by
    intro hxmem
    rw [List.mem_append, List.mem_singleton] at hxmem
    rcases hxmem with hx1 | hx2
    · have hrel := (List.pairwise_append.mp (hm₁ ▸ hnd)).2.2
      exact hrel x hx1 x (List.mem_cons_of_mem _ List.mem_cons_self) rfl
    · have htail := (List.pairwise_append.mp (hm₁ ▸ hnd)).2.1
      exact (List.pairwise_cons.mp htail).1 x List.mem_cons_self hx2.symm
  have hypref : y ∉ m₂ ++ [x] := by
    intro hymem
    rw [List.mem_append, List.mem_singleton] at hymem
    rcases hymem with hy1 | hy2
    · have hrel := (List.pairwise_append.mp (hm₂ ▸ hnd)).2.2
      exact hrel y hy1 y (List.mem_cons_of_mem _ List.mem_cons_self) rfl
    · have htail := (List.pairwise_append.mp (hm₂ ▸ hnd)).2.1
      exact (List.pairwise_cons.mp htail).1 y List.mem_cons_self hy2.symm
  have hdecB : l = (m₁ ++ [z]) ++ x :: r₁ := by
    rw [hm₁]; simp [List.append_assoc]
  have hpx : m₂ = m₁ ++ [z] := (List.split_first_unique hm₂ hxm hdecB hxpref).1
  have hdecB' : l = (m₂ ++ [x]) ++ y :: r₂ := by
    rw [hm₂]; simp [List.append_assoc]
  have hpy : m₁ = m₂ ++ [x] := by
    have hm₁' : l = m₁ ++ y :: x :: r₁ := by
      have h3 : l = m₁ ++ z :: x :: r₁ := hm₁
      rwa [hzy] at h3
    have hym₁ : y ∉ m₁ := by
      rw [← hzy]; exact hzm
    exact (List.split_first_unique hm₁' hym₁ hdecB' hypref).1
  have hlen1 := congrArg List.length hpx
  have hlen2 := congrArg List.length hpy
  simp only [List.length_append, List.length_singleton] at hlen1 hlen2
  omega

theorem planar_cross {V : Type*} [Fintype V] [DecidableEq V] {G : FinGraph V}
    (R : RotSys G) (hplan : IsPlanarR R) :
    ∀ (S : Finset V) (v : V), v ∈ S → ∀ (c : V → Fin 4),
      ProperOn G c (S \ {v}) → (neighborsIn G S v).card = 4 →
      ((neighborsIn G S v).image c).card = 4 →
      ∃ w1 w2 w3 w4 : V, neighborsIn G S v = {w1, w2, w3, w4} ∧
        w1 ≠ w2 ∧ w1 ≠ w3 ∧ w1 ≠ w4 ∧ w2 ≠ w3 ∧ w2 ≠ w4 ∧ w3 ≠ w4 ∧
        ¬ (KempeReach G (S \ {v}) c (c w1) (c w3) w1 w3 ∧
           KempeReach G (S \ {v}) c (c w2) (c w4) w2 w4) := by
  intro S v hv c hc hd4 hm4
  -- The subsystem induced on `S`, and its planarity by heredity.
  set ES : V → V → Prop := fun x y => x ∈ S ∧ y ∈ S with hESdef
  set GS : FinGraph V := deleteList G (edgeList G ES) with hGSdef
  set RS : RotSys GS := delRotList R (edgeList G ES) edgeList_ne with hRSdef
  have hGSadj : ∀ x y, GS.Adj x y ↔ G.Adj x y ∧ x ∈ S ∧ y ∈ S := by
    intro x y
    have h := deleteList_edgeList_adj (G := G) (E := ES)
      (fun x y h => ⟨h.2, h.1⟩) x y
    constructor
    · intro hh
      have h2 := h.mp hh
      exact ⟨h2.1, h2.2.1, h2.2.2⟩
    · intro hh
      exact h.mpr ⟨hh.1, hh.2.1, hh.2.2⟩
  have hplanS : IsPlanarR RS :=
    IsPlanarR_delRotList R hplan _ edgeList_ne edgeList_nodup edgeList_flip edgeList_adj
  have hneigh : GS.neighbors v = neighborsIn G S v := by
    ext w
    rw [FinGraph.mem_neighbors, hGSadj, mem_neighborsIn]
    constructor
    · rintro ⟨h1, -, h2⟩; exact ⟨h2, h1⟩
    · rintro ⟨h1, h2⟩; exact ⟨h2, hv, h1⟩
  have hfib4 : ((Finset.univ : Finset (Dart GS)).filter (fun d => d.1.1 = v)).card = 4 := by
    rw [dartFiber_card, hneigh, hd4]
  obtain ⟨w1, hw1⟩ : (neighborsIn G S v).Nonempty :=
    Finset.card_pos.mp (by omega)
  have hw1S : w1 ∈ S := ((mem_neighborsIn G).mp hw1).1
  have hw1adj : G.Adj v w1 := ((mem_neighborsIn G).mp hw1).2
  -- The four spokes, in the cyclic order the rotation gives at `v`.
  set d1 : Dart GS := ⟨(v, w1), (hGSadj v w1).mpr ⟨hw1adj, hv, hw1S⟩⟩ with hd1def
  set d2 : Dart GS := RS.rot d1 with hd2def
  set d3 : Dart GS := RS.rot d2 with hd3def
  set d4 : Dart GS := RS.rot d3 with hd4def
  set w2 : V := d2.1.2 with hw2def
  set w3 : V := d3.1.2 with hw3def
  set w4 : V := d4.1.2 with hw4def
  have ht1 : d1.1.1 = v := rfl
  have ht2 : d2.1.1 = v := (RS.rot_tail d1).trans ht1
  have ht3 : d3.1.1 = v := (RS.rot_tail d2).trans ht2
  have ht4 : d4.1.1 = v := (RS.rot_tail d3).trans ht3
  have hmem : ∀ (d : Dart GS), d.1.1 = v → d.1.2 ∈ neighborsIn G S v := by
    intro d hd
    have hadj : GS.Adj v d.1.2 := by
      have h2 := d.2
      rwa [hd] at h2
    rw [← hneigh]
    exact (FinGraph.mem_neighbors).mpr hadj
  have hw2 : w2 ∈ neighborsIn G S v := hmem d2 ht2
  have hw3 : w3 ∈ neighborsIn G S v := hmem d3 ht3
  have hw4 : w4 ∈ neighborsIn G S v := hmem d4 ht4
  -- The rotation at `v` has period exactly four.
  have hclass : cycleClass RS.rot d1 =
      (Finset.univ : Finset (Dart GS)).filter (fun d => d.1.1 = v) := by
    ext d
    simp only [mem_cycleClass, Finset.mem_filter, Finset.mem_univ, true_and]
    constructor
    · intro hsc
      obtain ⟨k, hk⟩ := hsc
      have h3 : ((RS.rot ^ k) d1).1.1 = d.1.1 :=
        congrArg (fun e : Dart GS => e.1.1) hk
      rw [rot_zpow_tail] at h3
      rw [ht1] at h3
      exact h3.symm
    · intro hd
      obtain ⟨k, hk⟩ := RS.rot_cycles d1 d (by rw [ht1, hd])
      exact ⟨(k : ℤ), by rw [zpow_natCast]; exact hk⟩
  have hper : periodOf RS.rot d1 = 4 := by
    rw [periodOf_eq_card_cycleClass, hclass, hfib4]
  have hinj : Set.InjOn (fun j => (RS.rot ^ j) d1)
      ↑(Finset.Iio (periodOf RS.rot d1)) := injOn_pow_period RS.rot d1
  have hdist : ∀ {i j : ℕ}, i < 4 → j < 4 → i ≠ j →
      (RS.rot ^ i) d1 ≠ (RS.rot ^ j) d1 := by
    intro i j hi hj hij hcon
    have h2 := hinj (by rw [hper]; exact Finset.mem_coe.mpr (Finset.mem_Iio.mpr hi))
      (by rw [hper]; exact Finset.mem_coe.mpr (Finset.mem_Iio.mpr hj)) hcon
    exact hij h2
  have hd1' : (RS.rot ^ (0 : ℕ)) d1 = d1 := by rw [pow_zero]; rfl
  have hd2' : (RS.rot ^ (1 : ℕ)) d1 = d2 := by rw [pow_one]
  have hd3' : (RS.rot ^ (2 : ℕ)) d1 = d3 := by
    rw [pow_two, Equiv.Perm.mul_apply, ← hd2def]
  have hd4' : (RS.rot ^ (3 : ℕ)) d1 = d4 := by
    show (RS.rot ^ (2 + 1)) d1 = d4
    rw [pow_succ', Equiv.Perm.mul_apply, hd3']
  have hd12 : d1 ≠ d2 := by
    rw [← hd1', ← hd2']; exact hdist (by norm_num) (by norm_num) (by norm_num)
  have hd13 : d1 ≠ d3 := by
    rw [← hd1', ← hd3']; exact hdist (by norm_num) (by norm_num) (by norm_num)
  have hd14 : d1 ≠ d4 := by
    rw [← hd1', ← hd4']; exact hdist (by norm_num) (by norm_num) (by norm_num)
  have hd23 : d2 ≠ d3 := by
    rw [← hd2', ← hd3']; exact hdist (by norm_num) (by norm_num) (by norm_num)
  have hd24 : d2 ≠ d4 := by
    rw [← hd2', ← hd4']; exact hdist (by norm_num) (by norm_num) (by norm_num)
  have hd34 : d3 ≠ d4 := by
    rw [← hd3', ← hd4']; exact hdist (by norm_num) (by norm_num) (by norm_num)
  have hrot4 : RS.rot d4 = d1 := by
    have h5 : (RS.rot ^ (4 : ℕ)) d1 = d1 := by
      have h6 := pow_periodOf_apply RS.rot d1 1
      rw [pow_one, hper] at h6
      exact h6
    have h7 : RS.rot ((RS.rot ^ (3 : ℕ)) d1) = (RS.rot ^ (4 : ℕ)) d1 := by
      have h8 : (RS.rot ^ (4 : ℕ)) d1 = RS.rot ((RS.rot ^ (3 : ℕ)) d1) := by
        show (RS.rot ^ (3 + 1)) d1 = RS.rot ((RS.rot ^ (3 : ℕ)) d1)
        rw [pow_succ', Equiv.Perm.mul_apply]
      exact h8.symm
    rw [← hd4', h7, h5]
  -- Hence the four spoke-heads are pairwise distinct.
  have hwd : ∀ {d e : Dart GS}, d.1.1 = v → e.1.1 = v → d ≠ e →
      d.1.2 ≠ e.1.2 := by
    intro d e hd he hde hwe
    exact hde (Subtype.ext (Prod.ext (hd.trans he.symm) hwe))
  have hw12 : w1 ≠ w2 := hwd ht1 ht2 hd12
  have hw13 : w1 ≠ w3 := hwd ht1 ht3 hd13
  have hw14 : w1 ≠ w4 := hwd ht1 ht4 hd14
  have hw23 : w2 ≠ w3 := hwd ht2 ht3 hd23
  have hw24 : w2 ≠ w4 := hwd ht2 ht4 hd24
  have hw34 : w3 ≠ w4 := hwd ht3 ht4 hd34
  have hfin : neighborsIn G S v = {w1, w2, w3, w4} := by
    have hsub : ({w1, w2, w3, w4} : Finset V) ⊆ neighborsIn G S v := by
      intro x hx
      simp only [Finset.mem_insert, Finset.mem_singleton] at hx
      rcases hx with rfl | rfl | rfl | rfl
      · exact hw1
      · exact hw2
      · exact hw3
      · exact hw4
    have hnm1 : w1 ∉ ({w2, w3, w4} : Finset V) := by
      simp only [Finset.mem_insert, Finset.mem_singleton, not_or]
      exact ⟨hw12, hw13, hw14⟩
    have hnm2 : w2 ∉ ({w3, w4} : Finset V) := by
      simp only [Finset.mem_insert, Finset.mem_singleton, not_or]
      exact ⟨hw23, hw24⟩
    have hnm3 : w3 ∉ ({w4} : Finset V) := by
      simp only [Finset.mem_singleton]
      exact hw34
    have hcard4 : ({w1, w2, w3, w4} : Finset V).card = 4 := by
      rw [Finset.card_insert_of_notMem hnm1, Finset.card_insert_of_notMem hnm2,
        Finset.card_insert_of_notMem hnm3, Finset.card_singleton]
    exact (Finset.eq_of_subset_of_card_le hsub (by rw [hcard4, hd4])).symm
  refine ⟨w1, w2, w3, w4, hfin, hw12, hw13, hw14, hw23, hw24, hw34, ?_⟩
  rintro ⟨hPreach, hQreach⟩
  obtain ⟨P, hPpath⟩ := kempeReach_path G (S \ {v}) c hPreach
  obtain ⟨Q, hQpath⟩ := kempeReach_path G (S \ {v}) c hQreach
  -- The four spoke colours are pairwise distinct.
  have hinjC : Set.InjOn c (neighborsIn G S v) :=
    Finset.injOn_of_card_image_eq (by rw [hm4, hd4])
  have hc12 : c w1 ≠ c w2 := fun h => hw12 (hinjC (Finset.mem_coe.mpr hw1) (Finset.mem_coe.mpr hw2) h)
  have hc14 : c w1 ≠ c w4 := fun h => hw14 (hinjC (Finset.mem_coe.mpr hw1) (Finset.mem_coe.mpr hw4) h)
  have hc32 : c w3 ≠ c w2 := fun h => hw23 (hinjC (Finset.mem_coe.mpr hw3) (Finset.mem_coe.mpr hw2) h).symm
  have hc34 : c w3 ≠ c w4 := fun h => hw34 (hinjC (Finset.mem_coe.mpr hw3) (Finset.mem_coe.mpr hw4) h)
  obtain ⟨hPhead, hPlast, hPnodup, hPmem, hPcol, hPchain⟩ := hPpath
  obtain ⟨hQhead, hQlast, hQnodup, hQmem, hQcol, hQchain⟩ := hQpath
  have hw2S : w2 ∈ S := ((mem_neighborsIn G).mp hw2).1
  have hw3S : w3 ∈ S := ((mem_neighborsIn G).mp hw3).1
  have hw4S : w4 ∈ S := ((mem_neighborsIn G).mp hw4).1
  have hw1P : w1 ∈ P := by
    cases hP : P with
    | nil => rw [hP] at hPhead; simp at hPhead
    | cons a P' =>
      rw [hP] at hPhead
      simp only [List.head?_cons] at hPhead
      have ha : a = w1 := Option.some.inj hPhead
      rw [← ha]
      exact List.mem_cons_self
  have hw3P : w3 ∈ P := by
    have hne : P ≠ [] := by rintro rfl; simp at hPhead
    have h2 : w3 ∈ P.getLast? := by rw [hPlast]; exact Option.mem_some_self w3
    obtain ⟨h, hh⟩ := List.mem_getLast?_eq_getLast h2
    rw [hh]; exact List.getLast_mem h
  have hw2Q : w2 ∈ Q := by
    cases hQ : Q with
    | nil => rw [hQ] at hQhead; simp at hQhead
    | cons a Q' =>
      rw [hQ] at hQhead
      simp only [List.head?_cons] at hQhead
      have ha : a = w2 := Option.some.inj hQhead
      rw [← ha]
      exact List.mem_cons_self
  have hw4Q : w4 ∈ Q := by
    have hne : Q ≠ [] := by rintro rfl; simp at hQhead
    have h2 : w4 ∈ Q.getLast? := by rw [hQlast]; exact Option.mem_some_self w4
    obtain ⟨h, hh⟩ := List.mem_getLast?_eq_getLast h2
    rw [hh]; exact List.getLast_mem h
  have hPv : v ∉ P := by
    intro h
    rcases hPmem v h with h2 | h2
    · exact (Finset.mem_sdiff.mp h2).2 (Finset.mem_singleton_self v)
    · rw [h2] at hw1adj; exact G.irrefl w1 hw1adj
  have hQv : v ∉ Q := by
    intro h
    rcases hQmem v h with h2 | h2
    · exact (Finset.mem_sdiff.mp h2).2 (Finset.mem_singleton_self v)
    · have hA := ((mem_neighborsIn G).mp hw2).2
      rw [h2] at hA; exact G.irrefl w2 hA
  have hPS : ∀ z ∈ P, z ∈ S := by
    intro z hz
    rcases hPmem z hz with h2 | h2
    · exact (Finset.mem_sdiff.mp h2).1
    · rw [h2]; exact hw1S
  have hQS : ∀ z ∈ Q, z ∈ S := by
    intro z hz
    rcases hQmem z hz with h2 | h2
    · exact (Finset.mem_sdiff.mp h2).1
    · rw [h2]; exact hw2S
  have hPQ : ∀ z, z ∈ P → z ∉ Q := by
    intro z hzP hzQ
    rcases hPcol z hzP with h1 | h1 <;> rcases hQcol z hzQ with h2 | h2
    · exact hc12 (h1.symm.trans h2)
    · exact hc14 (h1.symm.trans h2)
    · exact hc32 (h1.symm.trans h2)
    · exact hc34 (h1.symm.trans h2)
  have hQP : ∀ z, z ∈ Q → z ∉ P := fun z hzQ hzP => hPQ z hzP hzQ
  -- The crossing configuration `H`, cut out of the `S`-subsystem.
  set EH : V → V → Prop := fun x y =>
    (x = v ∧ (y = w1 ∨ y = w2 ∨ y = w3 ∨ y = w4)) ∨
    (y = v ∧ (x = w1 ∨ x = w2 ∨ x = w3 ∨ x = w4)) ∨
    AdjIn P x y ∨ AdjIn P y x ∨ AdjIn Q x y ∨ AdjIn Q y x with hEHdef
  set GH : FinGraph V := deleteList GS (edgeList GS EH) with hGHdef
  set RH : RotSys GH := delRotList RS (edgeList GS EH) edgeList_ne with hRHdef
  have hEsymmH : ∀ x y, EH x y → EH y x := by
    intro x y h
    have h' : (y = v ∧ (x = w1 ∨ x = w2 ∨ x = w3 ∨ x = w4)) ∨
        (x = v ∧ (y = w1 ∨ y = w2 ∨ y = w3 ∨ y = w4)) ∨
        AdjIn P y x ∨ AdjIn P x y ∨ AdjIn Q y x ∨ AdjIn Q x y := by
      rcases h with ⟨rfl, h2⟩ | ⟨rfl, h2⟩ | h | h | h | h
      · exact Or.inr (Or.inl ⟨rfl, h2⟩)
      · exact Or.inl ⟨rfl, h2⟩
      · exact Or.inr (Or.inr (Or.inr (Or.inl h)))
      · exact Or.inr (Or.inr (Or.inl h))
      · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr h))))
      · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h))))
    exact h'
  have hGHadj : ∀ x y, GH.Adj x y ↔ EH x y := by
    intro x y
    have h := deleteList_edgeList_adj (G := GS) (E := EH) hEsymmH x y
    constructor
    · intro hh; exact (h.mp hh).2
    · intro hh
      refine h.mpr ⟨?_, hh⟩
      have hsp : ∀ i : V, ∀ hi : i ∈ neighborsIn G S v,
          GS.Adj v i := fun i hi => (hGSadj v i).mpr
            ⟨((mem_neighborsIn G).mp hi).2, hv, ((mem_neighborsIn G).mp hi).1⟩
      rcases hh with ⟨h1, h2⟩ | ⟨h1, h2⟩ | h3 | h3 | h3 | h3
      · rw [h1]
        rcases h2 with h | h | h | h
        · rw [h]; exact hsp w1 hw1
        · rw [h]; exact hsp w2 hw2
        · rw [h]; exact hsp w3 hw3
        · rw [h]; exact hsp w4 hw4
      · rw [h1]
        rcases h2 with h | h | h | h
        · rw [h]; exact GS.symm v w1 (hsp w1 hw1)
        · rw [h]; exact GS.symm v w2 (hsp w2 hw2)
        · rw [h]; exact GS.symm v w3 (hsp w3 hw3)
        · rw [h]; exact GS.symm v w4 (hsp w4 hw4)
      · exact (hGSadj x y).mpr ⟨h3.adj hPchain, hPS x h3.mem_left, hPS y h3.mem_right⟩
      · exact (hGSadj x y).mpr ⟨G.symm y x (h3.adj hPchain), hPS x h3.mem_right,
          hPS y h3.mem_left⟩
      · exact (hGSadj x y).mpr ⟨h3.adj hQchain, hQS x h3.mem_left, hQS y h3.mem_right⟩
      · exact (hGSadj x y).mpr ⟨G.symm y x (h3.adj hQchain), hQS x h3.mem_right,
          hQS y h3.mem_left⟩
  have hplanH : IsPlanarR RH :=
    IsPlanarR_delRotList RS hplanS _ edgeList_ne edgeList_nodup edgeList_flip edgeList_adj
  have hw1v : w1 ≠ v := by
    intro hh; rw [hh] at hw1adj; exact G.irrefl v hw1adj
  have hw2v : w2 ≠ v := by
    intro hh
    have h2 := ((mem_neighborsIn G).mp hw2).2
    rw [hh] at h2; exact G.irrefl v h2
  have hw3v : w3 ≠ v := by
    intro hh
    have h2 := ((mem_neighborsIn G).mp hw3).2
    rw [hh] at h2; exact G.irrefl v h2
  have hw4v : w4 ≠ v := by
    intro hh
    have h2 := ((mem_neighborsIn G).mp hw4).2
    rw [hh] at h2; exact G.irrefl v h2
  -- Successors and predecessors along the two chains.
  obtain ⟨s1, hs1⟩ : ∃ y, AdjIn P w1 y := by
    rcases AdjIn.succ_exists hw1P with h | h
    · exact h
    · exfalso; rw [hPlast] at h; exact hw13 (Option.some.inj h).symm
  obtain ⟨p3, hp3⟩ : ∃ y, AdjIn P y w3 := by
    rcases AdjIn.pred_exists hw3P with h | h
    · exact h
    · exfalso; rw [hPhead] at h; exact hw13 (Option.some.inj h)
  obtain ⟨s2, hs2⟩ : ∃ y, AdjIn Q w2 y := by
    rcases AdjIn.succ_exists hw2Q with h | h
    · exact h
    · exfalso; rw [hQlast] at h; exact hw24 (Option.some.inj h).symm
  obtain ⟨p4, hp4⟩ : ∃ y, AdjIn Q y w4 := by
    rcases AdjIn.pred_exists hw4Q with h | h
    · exact h
    · exfalso; rw [hQhead] at h; exact hw24 (Option.some.inj h)
  have hs1P : s1 ∈ P := hs1.mem_right
  have hp3P : p3 ∈ P := hp3.mem_left
  have hs2Q : s2 ∈ Q := hs2.mem_right
  have hp4Q : p4 ∈ Q := hp4.mem_left
  -- The neighbourhoods in `H`: at `v`, and along the chains.
  have hneighv : GH.neighbors v = {w1, w2, w3, w4} := by
    ext y
    rw [FinGraph.mem_neighbors, hGHadj]
    simp only [Finset.mem_insert, Finset.mem_singleton]
    constructor
    · intro h
      rcases h with ⟨-, h2⟩ | ⟨h2, h3⟩ | h | h | h | h
      · exact h2
      · exfalso
        rcases h3 with h | h | h | h
        · exact hw1v h.symm
        · exact hw2v h.symm
        · exact hw3v h.symm
        · exact hw4v h.symm
      · exact absurd h.mem_left hPv
      · exact absurd h.mem_right hPv
      · exact absurd h.mem_left hQv
      · exact absurd h.mem_right hQv
    · intro h
      rcases h with rfl | rfl | rfl | rfl
      · exact Or.inl ⟨rfl, Or.inl rfl⟩
      · exact Or.inl ⟨rfl, Or.inr (Or.inl rfl)⟩
      · exact Or.inl ⟨rfl, Or.inr (Or.inr (Or.inl rfl))⟩
      · exact Or.inl ⟨rfl, Or.inr (Or.inr (Or.inr rfl))⟩
  have hneighw1 : GH.neighbors w1 = {v, s1} := by
    ext y
    rw [FinGraph.mem_neighbors, hGHadj]
    simp only [Finset.mem_insert, Finset.mem_singleton]
    constructor
    · intro h
      rcases h with ⟨h1, -⟩ | ⟨h1, -⟩ | h | h | h | h
      · exact absurd h1 hw1v
      · exact Or.inl h1
      · exact Or.inr (AdjIn.succ_unique hPnodup hs1 h).symm
      · exfalso; exact AdjIn.not_pred_of_head hPhead hPnodup ⟨y, h⟩
      · exact absurd h.mem_left (hPQ w1 hw1P)
      · exact absurd h.mem_right (hPQ w1 hw1P)
    · intro h
      rcases h with rfl | rfl
      · exact Or.inr (Or.inl ⟨rfl, Or.inl rfl⟩)
      · exact Or.inr (Or.inr (Or.inl hs1))
  have hneighw3 : GH.neighbors w3 = {v, p3} := by
    ext y
    rw [FinGraph.mem_neighbors, hGHadj]
    simp only [Finset.mem_insert, Finset.mem_singleton]
    constructor
    · intro h
      rcases h with ⟨h1, -⟩ | ⟨h1, -⟩ | h | h | h | h
      · exact absurd h1 hw3v
      · exact Or.inl h1
      · exfalso; exact AdjIn.not_succ_of_last hPlast hPnodup ⟨y, h⟩
      · exact Or.inr (AdjIn.pred_unique hPnodup hp3 h).symm
      · exact absurd h.mem_left (hPQ w3 hw3P)
      · exact absurd h.mem_right (hPQ w3 hw3P)
    · intro h
      rcases h with rfl | rfl
      · exact Or.inr (Or.inl ⟨rfl, Or.inr (Or.inr (Or.inl rfl))⟩)
      · exact Or.inr (Or.inr (Or.inr (Or.inl hp3)))
  have hneighw2 : GH.neighbors w2 = {v, s2} := by
    ext y
    rw [FinGraph.mem_neighbors, hGHadj]
    simp only [Finset.mem_insert, Finset.mem_singleton]
    constructor
    · intro h
      rcases h with ⟨h1, -⟩ | ⟨h1, -⟩ | h | h | h | h
      · exact absurd h1 hw2v
      · exact Or.inl h1
      · exact absurd h.mem_left (hQP w2 hw2Q)
      · exact absurd h.mem_right (hQP w2 hw2Q)
      · exact Or.inr (AdjIn.succ_unique hQnodup hs2 h).symm
      · exfalso; exact AdjIn.not_pred_of_head hQhead hQnodup ⟨y, h⟩
    · intro h
      rcases h with rfl | rfl
      · exact Or.inr (Or.inl ⟨rfl, Or.inr (Or.inl rfl)⟩)
      · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl hs2))))
  have hneighw4 : GH.neighbors w4 = {v, p4} := by
    ext y
    rw [FinGraph.mem_neighbors, hGHadj]
    simp only [Finset.mem_insert, Finset.mem_singleton]
    constructor
    · intro h
      rcases h with ⟨h1, -⟩ | ⟨h1, -⟩ | h | h | h | h
      · exact absurd h1 hw4v
      · exact Or.inl h1
      · exact absurd h.mem_left (hQP w4 hw4Q)
      · exact absurd h.mem_right (hQP w4 hw4Q)
      · exfalso; exact AdjIn.not_succ_of_last hQlast hQnodup ⟨y, h⟩
      · exact Or.inr (AdjIn.pred_unique hQnodup hp4 h).symm
    · intro h
      rcases h with rfl | rfl
      · exact Or.inr (Or.inl ⟨rfl, Or.inr (Or.inr (Or.inr rfl))⟩)
      · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr hp4))))
  have hneighPmid : ∀ x ∈ P, x ≠ w1 → x ≠ w3 →
      ∃ a b, GH.neighbors x = {a, b} ∧ a ≠ b := by
    intro x hxP hx1 hx3
    obtain ⟨sx, hsx⟩ : ∃ y, AdjIn P x y := by
      rcases AdjIn.succ_exists hxP with h | h
      · exact h
      · exfalso; rw [hPlast] at h; exact hx3 (Option.some.inj h).symm
    obtain ⟨px, hpx⟩ : ∃ y, AdjIn P y x := by
      rcases AdjIn.pred_exists hxP with h | h
      · exact h
      · exfalso; rw [hPhead] at h; exact hx1 (Option.some.inj h).symm
    refine ⟨px, sx, ?_, AdjIn.pred_ne_succ hPnodup hpx hsx⟩
    ext y
    rw [FinGraph.mem_neighbors, hGHadj]
    simp only [Finset.mem_insert, Finset.mem_singleton]
    constructor
    · intro h
      rcases h with ⟨h1, -⟩ | ⟨h1, h2⟩ | h | h | h | h
      · exfalso; rw [h1] at hxP; exact hPv hxP
      · exfalso
        rcases h2 with h | h | h | h
        · exact hx1 h
        · rw [h] at hxP; exact hPQ w2 hxP hw2Q
        · exact hx3 h
        · rw [h] at hxP; exact hPQ w4 hxP hw4Q
      · exact Or.inr (AdjIn.succ_unique hPnodup hsx h).symm
      · exact Or.inl (AdjIn.pred_unique hPnodup hpx h).symm
      · exact absurd h.mem_left (hPQ x hxP)
      · exact absurd h.mem_right (hPQ x hxP)
    · intro h
      rcases h with rfl | rfl
      · exact Or.inr (Or.inr (Or.inr (Or.inl hpx)))
      · exact Or.inr (Or.inr (Or.inl hsx))
  have hneighQmid : ∀ x ∈ Q, x ≠ w2 → x ≠ w4 →
      ∃ a b, GH.neighbors x = {a, b} ∧ a ≠ b := by
    intro x hxQ hx2 hx4
    obtain ⟨sx, hsx⟩ : ∃ y, AdjIn Q x y := by
      rcases AdjIn.succ_exists hxQ with h | h
      · exact h
      · exfalso; rw [hQlast] at h; exact hx4 (Option.some.inj h).symm
    obtain ⟨px, hpx⟩ : ∃ y, AdjIn Q y x := by
      rcases AdjIn.pred_exists hxQ with h | h
      · exact h
      · exfalso; rw [hQhead] at h; exact hx2 (Option.some.inj h).symm
    refine ⟨px, sx, ?_, AdjIn.pred_ne_succ hQnodup hpx hsx⟩
    ext y
    rw [FinGraph.mem_neighbors, hGHadj]
    simp only [Finset.mem_insert, Finset.mem_singleton]
    constructor
    · intro h
      rcases h with ⟨h1, -⟩ | ⟨h1, h2⟩ | h | h | h | h
      · exfalso; rw [h1] at hxQ; exact hQv hxQ
      · exfalso
        rcases h2 with h | h | h | h
        · rw [h] at hxQ; exact hQP w1 hxQ hw1P
        · exact hx2 h
        · rw [h] at hxQ; exact hQP w3 hxQ hw3P
        · exact hx4 h
      · exact absurd h.mem_left (hQP x hxQ)
      · exact absurd h.mem_right (hQP x hxQ)
      · exact Or.inr (AdjIn.succ_unique hQnodup hsx h).symm
      · exact Or.inl (AdjIn.pred_unique hQnodup hpx h).symm
    · intro h
      rcases h with rfl | rfl
      · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr hpx))))
      · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl hsx))))
  have hfibP : ∀ x ∈ P, (GH.neighbors x).card = 2 := by
    intro x hxP
    by_cases hx1 : x = w1
    · have h2 := hneighw1
      rw [← hx1] at h2
      rw [h2]
      apply Finset.card_pair
      intro hh; rw [← hh] at hs1; exact hPv hs1.mem_right
    by_cases hx3 : x = w3
    · have h2 := hneighw3
      rw [← hx3] at h2
      rw [h2]
      apply Finset.card_pair
      intro hh; rw [← hh] at hp3; exact hPv hp3.mem_left
    · obtain ⟨a, b, hab, hne⟩ := hneighPmid x hxP hx1 hx3
      rw [hab]
      exact Finset.card_pair hne
  have hfibQ : ∀ x ∈ Q, (GH.neighbors x).card = 2 := by
    intro x hxQ
    by_cases hx2 : x = w2
    · have h2 := hneighw2
      rw [← hx2] at h2
      rw [h2]
      apply Finset.card_pair
      intro hh; rw [← hh] at hs2; exact hQv hs2.mem_right
    by_cases hx4 : x = w4
    · have h2 := hneighw4
      rw [← hx4] at h2
      rw [h2]
      apply Finset.card_pair
      intro hh; rw [← hh] at hp4; exact hQv hp4.mem_left
    · obtain ⟨a, b, hab, hne⟩ := hneighQmid x hxQ hx2 hx4
      rw [hab]
      exact Finset.card_pair hne
  -- Support: a vertex carries an `H`-edge iff it is `v` or on a chain.
  have hsupp : ∀ x, (∃ y, GH.Adj x y) ↔ x = v ∨ x ∈ P ∨ x ∈ Q := by
    intro x
    constructor
    · rintro ⟨y, hy⟩
      rw [hGHadj] at hy
      rcases hy with ⟨rfl, -⟩ | ⟨-, h2⟩ | h | h | h | h
      · exact Or.inl rfl
      · rcases h2 with rfl | rfl | rfl | rfl
        · exact Or.inr (Or.inl hw1P)
        · exact Or.inr (Or.inr hw2Q)
        · exact Or.inr (Or.inl hw3P)
        · exact Or.inr (Or.inr hw4Q)
      · exact Or.inr (Or.inl h.mem_left)
      · exact Or.inr (Or.inl h.mem_right)
      · exact Or.inr (Or.inr h.mem_left)
      · exact Or.inr (Or.inr h.mem_right)
    · intro h
      rcases h with h | hxP | hxQ
      · rw [h]
        exact ⟨w1, (hGHadj v w1).mpr (Or.inl ⟨rfl, Or.inl rfl⟩)⟩
      · rcases AdjIn.succ_exists hxP with h | h
        · obtain ⟨y, hy⟩ := h
          exact ⟨y, (hGHadj x y).mpr (Or.inr (Or.inr (Or.inl hy)))⟩
        · rcases AdjIn.pred_exists hxP with h2 | h2
          · obtain ⟨y, hy⟩ := h2
            exact ⟨y, (hGHadj x y).mpr (Or.inr (Or.inr (Or.inr (Or.inl hy))))⟩
          · exfalso
            have e1 : x = w1 := Option.some.inj (h2.symm.trans hPhead)
            have e2 : x = w3 := Option.some.inj (h.symm.trans hPlast)
            exact hw13 (e1.symm.trans e2)
      · rcases AdjIn.succ_exists hxQ with h | h
        · obtain ⟨y, hy⟩ := h
          exact ⟨y, (hGHadj x y).mpr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl hy)))))⟩
        · rcases AdjIn.pred_exists hxQ with h2 | h2
          · obtain ⟨y, hy⟩ := h2
            exact ⟨y, (hGHadj x y).mpr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr hy)))))⟩
          · exfalso
            have e1 : x = w2 := Option.some.inj (h2.symm.trans hQhead)
            have e2 : x = w4 := Option.some.inj (h.symm.trans hQlast)
            exact hw24 (e1.symm.trans e2)
  have hvnin : v ∉ P.toFinset ∪ Q.toFinset := by
    simp only [Finset.mem_union, List.mem_toFinset, not_or]
    exact ⟨hPv, hQv⟩
  have hdisj : Disjoint P.toFinset Q.toFinset :=
    Finset.disjoint_left.mpr (fun x hx1 hx2 =>
      hPQ x (List.mem_toFinset.mp hx1) (List.mem_toFinset.mp hx2))
  have hstar : starCount GH = P.length + Q.length + 1 := by
    classical
    have hset : (Finset.univ.filter (fun x => ¬ (∀ y, ¬ GH.Adj x y))) =
        insert v (P.toFinset ∪ Q.toFinset) := by
      ext x
      simp only [Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_insert,
        Finset.mem_union, List.mem_toFinset]
      constructor
      · intro h
        have hex : ∃ y, GH.Adj x y := by
          by_contra hcon
          push_neg at hcon
          exact h hcon
        exact (hsupp x).mp hex
      · intro h
        obtain ⟨y, hy⟩ := (hsupp x).mpr h
        exact fun hall => hall y hy
    unfold starCount
    rw [hset, Finset.card_insert_of_notMem hvnin,
      Finset.card_union_of_disjoint hdisj, List.toFinset_card_of_nodup hPnodup,
      List.toFinset_card_of_nodup hQnodup]
  have hdart : Fintype.card (Dart GH) = 2 * (P.length + Q.length + 2) := by
    have hsum : Fintype.card (Dart GH) = ∑ x, (GH.neighbors x).card := by
      rw [← Finset.card_univ,
        Finset.card_eq_sum_card_fiberwise (fun d _ => Finset.mem_univ (d.1.1))]
      exact Finset.sum_congr rfl (fun x _ => dartFiber_card GH x)
    have hsuppF : ∀ x ∉ insert v (P.toFinset ∪ Q.toFinset),
        (GH.neighbors x).card = 0 := by
      intro x hx
      simp only [Finset.mem_insert, Finset.mem_union, List.mem_toFinset,
        not_or] at hx
      have hempty : GH.neighbors x = ∅ := by
        ext y
        simp only [Finset.notMem_empty, iff_false]
        intro hy
        have h3 := (hsupp x).mp ⟨y, (FinGraph.mem_neighbors).mp hy⟩
        rcases h3 with h | h | h
        · exact hx.1 h
        · exact hx.2.1 h
        · exact hx.2.2 h
      rw [hempty]; exact Finset.card_empty
    have hsumEq : ∑ x, (GH.neighbors x).card =
        ∑ x ∈ insert v (P.toFinset ∪ Q.toFinset), (GH.neighbors x).card :=
      (Finset.sum_subset (Finset.subset_univ _) (fun x _ hx => hsuppF x hx)).symm
    have hsumP : ∑ x ∈ P.toFinset, (GH.neighbors x).card = 2 * P.length := by
      have h1 : ∑ x ∈ P.toFinset, (GH.neighbors x).card =
          ∑ x ∈ P.toFinset, 2 :=
        Finset.sum_congr rfl (fun x hx => hfibP x (List.mem_toFinset.mp hx))
      rw [h1, Finset.sum_const, List.toFinset_card_of_nodup hPnodup, smul_eq_mul,
        mul_comm]
    have hsumQ : ∑ x ∈ Q.toFinset, (GH.neighbors x).card = 2 * Q.length := by
      have h1 : ∑ x ∈ Q.toFinset, (GH.neighbors x).card =
          ∑ x ∈ Q.toFinset, 2 :=
        Finset.sum_congr rfl (fun x hx => hfibQ x (List.mem_toFinset.mp hx))
      rw [h1, Finset.sum_const, List.toFinset_card_of_nodup hQnodup, smul_eq_mul,
        mul_comm]
    have hcard4' : ({w1, w2, w3, w4} : Finset V).card = 4 := by
      have hnm1 : w1 ∉ ({w2, w3, w4} : Finset V) := by
        simp only [Finset.mem_insert, Finset.mem_singleton, not_or]
        exact ⟨hw12, hw13, hw14⟩
      have hnm2 : w2 ∉ ({w3, w4} : Finset V) := by
        simp only [Finset.mem_insert, Finset.mem_singleton, not_or]
        exact ⟨hw23, hw24⟩
      have hnm3 : w3 ∉ ({w4} : Finset V) := by
        simp only [Finset.mem_singleton]
        exact hw34
      rw [Finset.card_insert_of_notMem hnm1, Finset.card_insert_of_notMem hnm2,
        Finset.card_insert_of_notMem hnm3, Finset.card_singleton]
    have hv2 : (GH.neighbors v).card = 4 := by rw [hneighv]; exact hcard4'
    rw [hsum, hsumEq, Finset.sum_insert hvnin, Finset.sum_union hdisj, hv2,
      hsumP, hsumQ]
    ring
  -- Every support vertex walks to `v` along its chain and a spoke.
  have hwalkP : ∀ x ∈ P, VReach GH x v := by
    have hwalk3 : ∀ (n : ℕ) (l₁ : List V) (x : V) (l₂ : List V),
        l₂.length = n → P = l₁ ++ x :: l₂ → VReach GH x w3 := by
      intro n
      induction n with
      | zero =>
        intro l₁ x l₂ hlen hPeq
        cases l₂ with
        | cons y l₂' => simp only [List.length_cons] at hlen; omega
        | nil =>
          have hgl : P.getLast? = some x := by
            rw [hPeq]
            exact List.getLast?_append_of_ne_nil l₁ (by simp)
          rw [hPlast] at hgl
          have hxx : x = w3 := (Option.some.inj hgl).symm
          rw [hxx]
          exact VReach.refl _
      | succ n ih =>
        intro l₁ x l₂ hlen hPeq
        cases hl₂ : l₂ with
        | nil => rw [hl₂] at hlen; simp at hlen
        | cons y l₂' =>
          have hadj : AdjIn P x y := ⟨l₁, l₂', by rw [hPeq, hl₂]⟩
          have hstep : VReach GH x y := (VReach.refl x).step
            ((hGHadj x y).mpr (Or.inr (Or.inr (Or.inl hadj))))
          have hrest : VReach GH y w3 := ih (l₁ ++ [x]) y l₂'
            (by simp only [hl₂, List.length_cons] at hlen; omega)
            (by rw [hPeq, hl₂]; simp [List.append_assoc])
          exact hstep.trans hrest
    intro x hxP
    obtain ⟨l₁, l₂, hl, -⟩ := List.split_at_first P x hxP
    exact (hwalk3 l₂.length l₁ x l₂ rfl hl).trans
      ((VReach.refl w3).step ((hGHadj w3 v).mpr
        (Or.inr (Or.inl ⟨rfl, Or.inr (Or.inr (Or.inl rfl))⟩))))
  have hwalkQ : ∀ x ∈ Q, VReach GH x v := by
    have hwalk4 : ∀ (n : ℕ) (l₁ : List V) (x : V) (l₂ : List V),
        l₂.length = n → Q = l₁ ++ x :: l₂ → VReach GH x w4 := by
      intro n
      induction n with
      | zero =>
        intro l₁ x l₂ hlen hQeq
        cases l₂ with
        | cons y l₂' => simp only [List.length_cons] at hlen; omega
        | nil =>
          have hgl : Q.getLast? = some x := by
            rw [hQeq]
            exact List.getLast?_append_of_ne_nil l₁ (by simp)
          rw [hQlast] at hgl
          have hxx : x = w4 := (Option.some.inj hgl).symm
          rw [hxx]
          exact VReach.refl _
      | succ n ih =>
        intro l₁ x l₂ hlen hQeq
        cases hl₂ : l₂ with
        | nil => rw [hl₂] at hlen; simp at hlen
        | cons y l₂' =>
          have hadj : AdjIn Q x y := ⟨l₁, l₂', by rw [hQeq, hl₂]⟩
          have hstep : VReach GH x y := (VReach.refl x).step
            ((hGHadj x y).mpr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl hadj))))))
          have hrest : VReach GH y w4 := ih (l₁ ++ [x]) y l₂'
            (by simp only [hl₂, List.length_cons] at hlen; omega)
            (by rw [hQeq, hl₂]; simp [List.append_assoc])
          exact hstep.trans hrest
    intro x hxQ
    obtain ⟨l₁, l₂, hl, -⟩ := List.split_at_first Q x hxQ
    exact (hwalk4 l₂.length l₁ x l₂ rfl hl).trans
      ((VReach.refl w4).step ((hGHadj w4 v).mpr
        (Or.inr (Or.inl ⟨rfl, Or.inr (Or.inr (Or.inr rfl))⟩))))
  have hcomp : vertexCompCount GH = isoCount GH + 1 := by
    classical
    have himg : Finset.univ.image (compClassV GH) =
        insert (compClassV GH v)
          ((Finset.univ.filter (fun x => ∀ y, ¬ GH.Adj x y)).image
            (fun x => {x})) := by
      ext C
      constructor
      · intro hC
        obtain ⟨x, -, hxC⟩ := Finset.mem_image.mp hC
        by_cases hiso : ∀ y, ¬ GH.Adj x y
        · refine Finset.mem_insert_of_mem (Finset.mem_image.mpr
            ⟨x, Finset.mem_filter.mpr ⟨Finset.mem_univ x, hiso⟩, ?_⟩)
          rw [← hxC]
          ext z
          rw [mem_compClassV, Finset.mem_singleton]
          constructor
          · intro hz; rw [hz]; exact VReach.refl x
          · intro hz; exact (VReach.eq_of_isolated hz) hiso
        · have hreach : VReach GH x v := by
            have hex : ∃ y, GH.Adj x y := by
              by_contra hcon; push_neg at hcon; exact hiso hcon
            rcases (hsupp x).mp hex with h | hxP | hxQ
            · rw [h]; exact VReach.refl v
            · exact hwalkP x hxP
            · exact hwalkQ x hxQ
          refine Finset.mem_insert.mpr (Or.inl ?_)
          rw [← hxC]
          exact compClassV_eq_of_reach hreach
      · intro hC
        rcases Finset.mem_insert.mp hC with h | h
        · exact Finset.mem_image.mpr ⟨v, Finset.mem_univ v, h.symm⟩
        · obtain ⟨x, hx, hxC⟩ := Finset.mem_image.mp h
          refine Finset.mem_image.mpr ⟨x, Finset.mem_univ x, ?_⟩
          rw [← hxC]
          ext z
          rw [mem_compClassV, Finset.mem_singleton]
          have hiso : ∀ y, ¬ GH.Adj x y := (Finset.mem_filter.mp hx).2
          constructor
          · intro hz; exact (VReach.eq_of_isolated hz) hiso
          · intro hz; rw [hz]; exact VReach.refl x
    have hnin : compClassV GH v ∉
        (Finset.univ.filter (fun x => ∀ y, ¬ GH.Adj x y)).image
          (fun x => {x}) := by
      intro h
      obtain ⟨x, hx, hxC⟩ := Finset.mem_image.mp h
      have hiso : ∀ y, ¬ GH.Adj x y := (Finset.mem_filter.mp hx).2
      have h1 : v ∈ compClassV GH v := mem_compClassV.mpr (VReach.refl v)
      have h2 : w1 ∈ compClassV GH v := mem_compClassV.mpr
        ((VReach.refl v).step ((hGHadj v w1).mpr (Or.inl ⟨rfl, Or.inl rfl⟩)))
      have hxC' : compClassV GH v = {x} := hxC.symm
      rw [hxC'] at h1 h2
      simp only [Finset.mem_singleton] at h1 h2
      exact hw1v (h2.trans h1.symm)
    have hinj : Set.InjOn (fun x : V => ({x} : Finset V))
        (Finset.univ.filter (fun x => ∀ y, ¬ GH.Adj x y)) := by
      intro a _ b _ hab
      exact Finset.singleton_inj.mp hab
    unfold vertexCompCount isoCount
    rw [himg, Finset.card_insert_of_notMem hnin,
      Finset.card_image_of_injOn hinj]
  have hcompStar : compStar GH = 1 := by
    unfold compStar
    rw [hcomp]
    push_cast
    ring
  -- The face trace in `H`: every dart lies on a single face.
  set φ : Equiv.Perm (Dart GH) := facePerm RH with hφdef
  set d0 : Dart GH := ⟨(v, w1), (hGHadj v w1).mpr (Or.inl ⟨rfl, Or.inl rfl⟩)⟩ with hd0def
  have hφstep : ∀ e : Dart GH, φ e = RH.rot (edgeFlip GH e) := by
    intro e
    rfl
  -- Rotation at a two-dart fibre swaps the two darts.
  have hrot2 : ∀ (x a b : V) (e e' : Dart GH), GH.neighbors x = {a, b} →
      a ≠ b → e.1 = (x, a) → e'.1 = (x, b) → RH.rot e = e' := by
    intro x a b e e' hneigh hab he he'
    apply rot_eq_of_fibre_pair RH (x := x) (d := e) (d' := e')
    · rw [he]
    · rw [he']
    · intro hcon
      rw [hcon, he'] at he
      have hthis : (x, b) = (x, a) := he
      exact hab ((Prod.mk.injEq .. |>.mp hthis).2).symm
    · intro z hz
      have hz2 : z.1.2 ∈ GH.neighbors x := by
        rw [FinGraph.mem_neighbors]
        have h2 := z.2
        rwa [hz] at h2
      rw [hneigh] at hz2
      simp only [Finset.mem_insert, Finset.mem_singleton] at hz2
      rcases hz2 with h | h
      · left
        apply Subtype.ext
        rw [he]
        exact Prod.ext hz h
      · right
        apply Subtype.ext
        rw [he']
        exact Prod.ext hz h
  -- Neighbourhoods at chain vertices with named predecessor/successor.
  have hneighP : ∀ (x px sx : V), AdjIn P px x → AdjIn P x sx →
      GH.neighbors x = {px, sx} := by
    intro x px sx hpx hsx
    ext y
    rw [FinGraph.mem_neighbors, hGHadj]
    simp only [Finset.mem_insert, Finset.mem_singleton]
    constructor
    · intro h
      rcases h with ⟨h1, -⟩ | ⟨h1, h2⟩ | h | h | h | h
      · exfalso; rw [h1] at hpx; exact hPv hpx.mem_right
      · exfalso
        rcases h2 with h | h | h | h
        · rw [h] at hpx; exact AdjIn.not_pred_of_head hPhead hPnodup ⟨px, hpx⟩
        · rw [h] at hsx; exact hPQ w2 hsx.mem_left hw2Q
        · rw [h] at hsx; exact AdjIn.not_succ_of_last hPlast hPnodup ⟨sx, hsx⟩
        · rw [h] at hsx; exact hPQ w4 hsx.mem_left hw4Q
      · exact Or.inr (AdjIn.succ_unique hPnodup hsx h).symm
      · exact Or.inl (AdjIn.pred_unique hPnodup hpx h).symm
      · exact absurd h.mem_left (hPQ x hpx.mem_right)
      · exact absurd h.mem_right (hPQ x hpx.mem_right)
    · intro h
      rcases h with rfl | rfl
      · exact Or.inr (Or.inr (Or.inr (Or.inl hpx)))
      · exact Or.inr (Or.inr (Or.inl hsx))
  have hneighQ : ∀ (x px sx : V), AdjIn Q px x → AdjIn Q x sx →
      GH.neighbors x = {px, sx} := by
    intro x px sx hpx hsx
    ext y
    rw [FinGraph.mem_neighbors, hGHadj]
    simp only [Finset.mem_insert, Finset.mem_singleton]
    constructor
    · intro h
      rcases h with ⟨h1, -⟩ | ⟨h1, h2⟩ | h | h | h | h
      · exfalso; rw [h1] at hpx; exact hQv hpx.mem_right
      · exfalso
        rcases h2 with h | h | h | h
        · rw [h] at hpx; exact hQP w1 hpx.mem_right hw1P
        · rw [h] at hpx; exact AdjIn.not_pred_of_head hQhead hQnodup ⟨px, hpx⟩
        · rw [h] at hsx; exact hQP w3 hsx.mem_left hw3P
        · rw [h] at hsx; exact AdjIn.not_succ_of_last hQlast hQnodup ⟨sx, hsx⟩
      · exact absurd h.mem_left (hQP x hpx.mem_right)
      · exact absurd h.mem_right (hQP x hpx.mem_right)
      · exact Or.inr (AdjIn.succ_unique hQnodup hsx h).symm
      · exact Or.inl (AdjIn.pred_unique hQnodup hpx h).symm
    · intro h
      rcases h with rfl | rfl
      · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr hpx))))
      · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl hsx))))
  -- The rotation at `v` in `H` is the ambient rotation of the
  -- `S`-subsystem: the fibre at `v` is untouched by the second cut.
  have hrotV : ∀ (e : Dart GH) (i : V) (hi : i ∈ neighborsIn G S v),
      e.1 = (v, i) →
      (RH.rot e).1 = (RS.rot ⟨(v, i), (hGSadj v i).mpr
        ⟨((mem_neighborsIn G).mp hi).2, hv, ((mem_neighborsIn G).mp hi).1⟩⟩).1 := by
    intro e i hi he
    have hunto : ∀ z : Dart GS, z.1.1 = v → ∀ p ∈ edgeList GS EH,
        z.1 ≠ p ∧ z.1 ≠ (p.2, p.1) := by
      intro z hz p hp
      have hpm := (mem_edgeList).mp hp
      have hzi : z.1.2 ∈ neighborsIn G S v := hmem z hz
      rw [hfin] at hzi
      simp only [Finset.mem_insert, Finset.mem_singleton] at hzi
      constructor
      · intro hcon
        have hEH : EH v z.1.2 := Or.inl ⟨rfl, hzi⟩
        have hp1 : p.1 = v := (congrArg Prod.fst hcon).symm.trans hz
        have hp2 : p.2 = z.1.2 := (congrArg Prod.snd hcon).symm
        rw [← hp1, ← hp2] at hEH
        exact hpm.1.2 hEH
      · intro hcon
        have hEH : EH z.1.2 v := Or.inr (Or.inl ⟨rfl, hzi⟩)
        have hp2 : p.2 = v := (congrArg Prod.fst hcon).symm.trans hz
        have hp1 : p.1 = z.1.2 := (congrArg Prod.snd hcon).symm
        rw [← hp1, ← hp2] at hEH
        exact hpm.1.2 hEH
    have hmain := dartInclList_delRotList_rot_of_untouched RS (edgeList GS EH)
      edgeList_ne v hunto e (by rw [he])
    have hinc : dartInclList e = ⟨(v, i), (hGSadj v i).mpr
        ⟨((mem_neighborsIn G).mp hi).2, hv, ((mem_neighborsIn G).mp hi).1⟩⟩ :=
      Subtype.ext (by rw [dartInclList_val, he])
    rw [hinc] at hmain
    have hval := congrArg Subtype.val hmain
    rwa [dartInclList_val] at hval
  -- One face-step at a spoke: `φ (i → v) = (v → j)` when the ambient
  -- rotation sends the spoke `(v, i)` to a dart with head `j`.
  have hstepV : ∀ (e e' : Dart GH) (i j : V) (hi : i ∈ neighborsIn G S v),
      e.1 = (i, v) → e'.1 = (v, j) →
      (RS.rot ⟨(v, i), (hGSadj v i).mpr
        ⟨((mem_neighborsIn G).mp hi).2, hv, ((mem_neighborsIn G).mp hi).1⟩⟩).1 =
        (v, j) →
      φ e = e' := by
    intro e e' i j hi he he' hrot
    apply Subtype.ext
    show (φ e).1 = e'.1
    rw [hφstep, he']
    have hflip : (edgeFlip GH e).1 = (v, i) := by
      have h1 : (edgeFlip GH e).1 = (e.1.2, e.1.1) := rfl
      rw [h1]
      exact Prod.ext (congrArg Prod.snd he) (congrArg Prod.fst he)
    have h2 := hrotV (edgeFlip GH e) i hi hflip
    rw [h2, hrot]
  -- Segment A: the forward darts of `P` are on the face of `d0`.
  have hsegA : ∀ (n : ℕ) (l₁ : List V) (x y : V) (l₂ : List V),
      l₁.length = n → P = l₁ ++ x :: y :: l₂ →
      ∀ e : Dart GH, e.1 = (x, y) → ∃ k : ℕ, (φ ^ k) d0 = e := by
    intro n
    induction n with
    | zero =>
      intro l₁ x y l₂ hlen hPeq e he
      have hl₁ : l₁ = [] := by
        cases l₁ with
        | nil => rfl
        | cons a l₁' => simp at hlen
      subst hl₁
      simp only [List.nil_append] at hPeq
      have hx1 : x = w1 := by
        have h2 : P.head? = some x := by rw [hPeq]; rfl
        rw [hPhead] at h2
        exact (Option.some.inj h2).symm
      have hy : y = s1 := by
        have hadj : AdjIn P x y := ⟨[], l₂, hPeq⟩
        rw [hx1] at hadj
        exact (AdjIn.succ_unique hPnodup hs1 hadj).symm
      refine ⟨1, ?_⟩
      rw [pow_one, hφstep]
      apply hrot2 w1 v s1 (edgeFlip GH d0) e hneighw1
      · intro hh; rw [← hh] at hs1; exact hPv hs1.mem_right
      · have h1 : (edgeFlip GH d0).1 = (d0.1.2, d0.1.1) := rfl
        rw [h1]
      · rw [he, hx1, hy]
    | succ n ih =>
      intro l₁ x y l₂ hlen hPeq e he
      have hl₁ne : l₁ ≠ [] := by
        rintro rfl
        simp at hlen
      obtain ⟨l₁', u, hl₁'⟩ := List.exists_append_singleton hl₁ne
      have hlen' : l₁'.length = n := by
        rw [hl₁'] at hlen
        simp only [List.length_append, List.length_singleton] at hlen
        omega
      have hPeq' : P = l₁' ++ u :: x :: (y :: l₂) := by
        rw [hPeq, hl₁']; simp [List.append_assoc]
      have hadjux : AdjIn P u x := ⟨l₁', y :: l₂, hPeq'⟩
      have hadjxy : AdjIn P x y := ⟨l₁' ++ [u], l₂, by
        rw [hPeq, hl₁']⟩
      set e₁ : Dart GH := ⟨(u, x), (hGHadj u x).mpr
        (Or.inr (Or.inr (Or.inl hadjux)))⟩ with he₁def
      obtain ⟨k, hk⟩ := ih l₁' u x (y :: l₂) hlen' hPeq' e₁ rfl
      refine ⟨k + 1, ?_⟩
      have hstep : φ e₁ = e := by
        rw [hφstep]
        apply hrot2 x u y (edgeFlip GH e₁) e
          (hneighP x u y hadjux hadjxy)
        · exact AdjIn.pred_ne_succ hPnodup hadjux hadjxy
        · have h1 : (edgeFlip GH e₁).1 = (e₁.1.2, e₁.1.1) := rfl
          rw [h1]
        · exact he
      rw [pow_succ', Equiv.Perm.mul_apply, hk, hstep]
  -- Entry: the dart `(w3, v)` and then `(v, w4)` are on the face.
  have hE_w3v : ∀ e : Dart GH, e.1 = (w3, v) → ∃ k : ℕ, (φ ^ k) d0 = e := by
    intro e he
    obtain ⟨l₁, l₂, hdec⟩ := hp3
    have hp3c : AdjIn P p3 w3 := ⟨l₁, l₂, hdec⟩
    set e₁ : Dart GH := ⟨(p3, w3), (hGHadj p3 w3).mpr
      (Or.inr (Or.inr (Or.inl hp3c)))⟩ with he₁def
    obtain ⟨k, hk⟩ := hsegA l₁.length l₁ p3 w3 l₂ rfl hdec e₁ rfl
    refine ⟨k + 1, ?_⟩
    have hstep : φ e₁ = e := by
      rw [hφstep]
      apply hrot2 w3 p3 v (edgeFlip GH e₁) e
      · rw [Finset.pair_comm]; exact hneighw3
      · intro hh; rw [hh] at hp3c; exact hPv hp3c.mem_left
      · have h1 : (edgeFlip GH e₁).1 = (e₁.1.2, e₁.1.1) := rfl
        rw [h1]
      · exact he
    rw [pow_succ', Equiv.Perm.mul_apply, hk, hstep]
  have hE_vw4 : ∀ e : Dart GH, e.1 = (v, w4) → ∃ k : ℕ, (φ ^ k) d0 = e := by
    intro e he
    obtain ⟨k, hk⟩ := hE_w3v ⟨(w3, v), (hGHadj w3 v).mpr
      (Or.inr (Or.inl ⟨rfl, Or.inr (Or.inr (Or.inl rfl))⟩))⟩ rfl
    refine ⟨k + 1, ?_⟩
    have hstep : φ ⟨(w3, v), (hGHadj w3 v).mpr
        (Or.inr (Or.inl ⟨rfl, Or.inr (Or.inr (Or.inl rfl))⟩))⟩ = e := by
      apply hstepV _ e w3 w4 hw3 rfl he
      have hd3eq : (⟨(v, w3), (hGSadj v w3).mpr
          ⟨((mem_neighborsIn G).mp hw3).2, hv, ((mem_neighborsIn G).mp hw3).1⟩⟩ :
          Dart GS) = d3 := Subtype.ext (Prod.ext ht3.symm rfl)
      rw [hd3eq]
      exact Prod.ext ht4 rfl
    rw [pow_succ', Equiv.Perm.mul_apply, hk, hstep]
  -- Segment B_Q: the backward darts of `Q` are on the face.
  have hsegBQ : ∀ (n : ℕ) (l₁ : List V) (x y : V) (l₂ : List V),
      l₂.length = n → Q = l₁ ++ y :: x :: l₂ →
      ∀ e : Dart GH, e.1 = (x, y) → ∃ k : ℕ, (φ ^ k) d0 = e := by
    intro n
    induction n with
    | zero =>
      intro l₁ x y l₂ hlen hQeq e he
      have hl₂ : l₂ = [] := by
        cases l₂ with
        | nil => rfl
        | cons a l₂' => simp at hlen
      subst hl₂
      have hx4 : x = w4 := by
        have hgl : Q.getLast? = some x := by
          rw [hQeq]
          exact List.getLast?_append_of_ne_nil l₁ (by simp)
        rw [hQlast] at hgl
        exact (Option.some.inj hgl).symm
      have hy : y = p4 := by
        have hadj : AdjIn Q y x := ⟨l₁, [], hQeq⟩
        rw [hx4] at hadj
        exact (AdjIn.pred_unique hQnodup hp4 hadj).symm
      set e₀ : Dart GH := ⟨(v, w4), (hGHadj v w4).mpr
        (Or.inl ⟨rfl, Or.inr (Or.inr (Or.inr rfl))⟩)⟩ with he₀def
      obtain ⟨k, hk⟩ := hE_vw4 e₀ rfl
      refine ⟨k + 1, ?_⟩
      have hstep : φ e₀ = e := by
        rw [hφstep]
        apply hrot2 w4 v p4 (edgeFlip GH e₀) e hneighw4
        · intro hh; rw [← hh] at hp4; exact hQv hp4.mem_left
        · have h1 : (edgeFlip GH e₀).1 = (e₀.1.2, e₀.1.1) := rfl
          rw [h1]
        · rw [he, hx4, hy]
      rw [pow_succ', Equiv.Perm.mul_apply, hk, hstep]
    | succ n ih =>
      intro l₁ x y l₂ hlen hQeq e he
      cases hl₂ : l₂ with
      | nil => rw [hl₂] at hlen; simp at hlen
      | cons z l₂' =>
        have hlen' : l₂'.length = n := by
          simp only [hl₂, List.length_cons] at hlen; omega
        have hQeq' : Q = (l₁ ++ [y]) ++ x :: z :: l₂' := by
          rw [hQeq, hl₂]; simp [List.append_assoc]
        have hadj1 : AdjIn Q y x := ⟨l₁, z :: l₂', by rw [hQeq, hl₂]⟩
        have hadj2 : AdjIn Q x z := ⟨l₁ ++ [y], l₂', hQeq'⟩
        set e₁ : Dart GH := ⟨(z, x), (hGHadj z x).mpr
          (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr hadj2)))))⟩ with he₁def
        obtain ⟨k, hk⟩ := ih (l₁ ++ [y]) z x l₂' hlen' hQeq' e₁ rfl
        refine ⟨k + 1, ?_⟩
        have hstep : φ e₁ = e := by
          rw [hφstep]
          apply hrot2 x z y (edgeFlip GH e₁) e
          · rw [Finset.pair_comm]; exact hneighQ x y z hadj1 hadj2
          · exact (AdjIn.pred_ne_succ hQnodup hadj1 hadj2).symm
          · have h1 : (edgeFlip GH e₁).1 = (e₁.1.2, e₁.1.1) := rfl
            rw [h1]
          · exact he
        rw [pow_succ', Equiv.Perm.mul_apply, hk, hstep]
  -- Entry: the dart `(w2, v)`, then `(v, w3)`, are on the face.
  have hE_w2v : ∀ e : Dart GH, e.1 = (w2, v) → ∃ k : ℕ, (φ ^ k) d0 = e := by
    intro e he
    obtain ⟨l₁, l₂, hdec⟩ := hs2
    have hs2c : AdjIn Q w2 s2 := ⟨l₁, l₂, hdec⟩
    set e₁ : Dart GH := ⟨(s2, w2), (hGHadj s2 w2).mpr
      (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr hs2c)))))⟩ with he₁def
    obtain ⟨k, hk⟩ := hsegBQ l₂.length (l₁) s2 w2 l₂ rfl
      hdec e₁ rfl
    refine ⟨k + 1, ?_⟩
    have hstep : φ e₁ = e := by
      rw [hφstep]
      apply hrot2 w2 s2 v (edgeFlip GH e₁) e
      · rw [Finset.pair_comm]; exact hneighw2
      · intro hh; have hmem : s2 ∈ Q := hs2c.mem_right
        rw [hh] at hmem; exact hQv hmem
      · have h1 : (edgeFlip GH e₁).1 = (e₁.1.2, e₁.1.1) := rfl
        rw [h1]
      · exact he
    rw [pow_succ', Equiv.Perm.mul_apply, hk, hstep]
  have hE_vw3 : ∀ e : Dart GH, e.1 = (v, w3) → ∃ k : ℕ, (φ ^ k) d0 = e := by
    intro e he
    obtain ⟨k, hk⟩ := hE_w2v ⟨(w2, v), (hGHadj w2 v).mpr
      (Or.inr (Or.inl ⟨rfl, Or.inr (Or.inl rfl)⟩))⟩ rfl
    refine ⟨k + 1, ?_⟩
    have hstep : φ ⟨(w2, v), (hGHadj w2 v).mpr
        (Or.inr (Or.inl ⟨rfl, Or.inr (Or.inl rfl)⟩))⟩ = e := by
      apply hstepV _ e w2 w3 hw2 rfl he
      have hd2eq : (⟨(v, w2), (hGSadj v w2).mpr
          ⟨((mem_neighborsIn G).mp hw2).2, hv, ((mem_neighborsIn G).mp hw2).1⟩⟩ :
          Dart GS) = d2 := Subtype.ext (Prod.ext ht2.symm rfl)
      rw [hd2eq]
      exact Prod.ext ht3 rfl
    rw [pow_succ', Equiv.Perm.mul_apply, hk, hstep]
  -- Segment B: the backward darts of `P` are on the face.
  have hsegB : ∀ (n : ℕ) (l₁ : List V) (x y : V) (l₂ : List V),
      l₂.length = n → P = l₁ ++ y :: x :: l₂ →
      ∀ e : Dart GH, e.1 = (x, y) → ∃ k : ℕ, (φ ^ k) d0 = e := by
    intro n
    induction n with
    | zero =>
      intro l₁ x y l₂ hlen hPeq e he
      have hl₂ : l₂ = [] := by
        cases l₂ with
        | nil => rfl
        | cons a l₂' => simp at hlen
      subst hl₂
      have hx3 : x = w3 := by
        have hgl : P.getLast? = some x := by
          rw [hPeq]
          exact List.getLast?_append_of_ne_nil l₁ (by simp)
        rw [hPlast] at hgl
        exact (Option.some.inj hgl).symm
      have hy : y = p3 := by
        have hadj : AdjIn P y x := ⟨l₁, [], hPeq⟩
        rw [hx3] at hadj
        exact (AdjIn.pred_unique hPnodup hp3 hadj).symm
      set e₀ : Dart GH := ⟨(v, w3), (hGHadj v w3).mpr
        (Or.inl ⟨rfl, Or.inr (Or.inr (Or.inl rfl))⟩)⟩ with he₀def
      obtain ⟨k, hk⟩ := hE_vw3 e₀ rfl
      refine ⟨k + 1, ?_⟩
      have hstep : φ e₀ = e := by
        rw [hφstep]
        apply hrot2 w3 v p3 (edgeFlip GH e₀) e hneighw3
        · intro hh; rw [← hh] at hp3; exact hPv hp3.mem_left
        · have h1 : (edgeFlip GH e₀).1 = (e₀.1.2, e₀.1.1) := rfl
          rw [h1]
        · rw [he, hx3, hy]
      rw [pow_succ', Equiv.Perm.mul_apply, hk, hstep]
    | succ n ih =>
      intro l₁ x y l₂ hlen hPeq e he
      cases hl₂ : l₂ with
      | nil => rw [hl₂] at hlen; simp at hlen
      | cons z l₂' =>
        have hlen' : l₂'.length = n := by
          simp only [hl₂, List.length_cons] at hlen; omega
        have hPeq' : P = (l₁ ++ [y]) ++ x :: z :: l₂' := by
          rw [hPeq, hl₂]; simp [List.append_assoc]
        have hadj1 : AdjIn P y x := ⟨l₁, z :: l₂', by rw [hPeq, hl₂]⟩
        have hadj2 : AdjIn P x z := ⟨l₁ ++ [y], l₂', hPeq'⟩
        set e₁ : Dart GH := ⟨(z, x), (hGHadj z x).mpr
          (Or.inr (Or.inr (Or.inr (Or.inl hadj2))))⟩ with he₁def
        obtain ⟨k, hk⟩ := ih (l₁ ++ [y]) z x l₂' hlen' hPeq' e₁ rfl
        refine ⟨k + 1, ?_⟩
        have hstep : φ e₁ = e := by
          rw [hφstep]
          apply hrot2 x z y (edgeFlip GH e₁) e
          · rw [Finset.pair_comm]; exact hneighP x y z hadj1 hadj2
          · exact (AdjIn.pred_ne_succ hPnodup hadj1 hadj2).symm
          · have h1 : (edgeFlip GH e₁).1 = (e₁.1.2, e₁.1.1) := rfl
            rw [h1]
          · exact he
        rw [pow_succ', Equiv.Perm.mul_apply, hk, hstep]
  -- Entry: the dart `(w1, v)`, then `(v, w2)`, are on the face.
  have hE_w1v : ∀ e : Dart GH, e.1 = (w1, v) → ∃ k : ℕ, (φ ^ k) d0 = e := by
    intro e he
    obtain ⟨l₁, l₂, hdec⟩ := hs1
    have hs1c : AdjIn P w1 s1 := ⟨l₁, l₂, hdec⟩
    set e₁ : Dart GH := ⟨(s1, w1), (hGHadj s1 w1).mpr
      (Or.inr (Or.inr (Or.inr (Or.inl hs1c))))⟩ with he₁def
    obtain ⟨k, hk⟩ := hsegB l₂.length l₁ s1 w1 l₂ rfl
      hdec e₁ rfl
    refine ⟨k + 1, ?_⟩
    have hstep : φ e₁ = e := by
      rw [hφstep]
      apply hrot2 w1 s1 v (edgeFlip GH e₁) e
      · rw [Finset.pair_comm]; exact hneighw1
      · intro hh; have hmem : s1 ∈ P := hs1c.mem_right
        rw [hh] at hmem; exact hPv hmem
      · have h1 : (edgeFlip GH e₁).1 = (e₁.1.2, e₁.1.1) := rfl
        rw [h1]
      · exact he
    rw [pow_succ', Equiv.Perm.mul_apply, hk, hstep]
  have hE_vw2 : ∀ e : Dart GH, e.1 = (v, w2) → ∃ k : ℕ, (φ ^ k) d0 = e := by
    intro e he
    obtain ⟨k, hk⟩ := hE_w1v ⟨(w1, v), (hGHadj w1 v).mpr
      (Or.inr (Or.inl ⟨rfl, Or.inl rfl⟩))⟩ rfl
    refine ⟨k + 1, ?_⟩
    have hstep : φ ⟨(w1, v), (hGHadj w1 v).mpr
        (Or.inr (Or.inl ⟨rfl, Or.inl rfl⟩))⟩ = e := by
      apply hstepV _ e w1 w2 hw1 rfl he
      have hd1eq : (⟨(v, w1), (hGSadj v w1).mpr
          ⟨((mem_neighborsIn G).mp hw1).2, hv, ((mem_neighborsIn G).mp hw1).1⟩⟩ :
          Dart GS) = d1 := Subtype.ext rfl
      rw [hd1eq]
      exact Prod.ext ht2 rfl
    rw [pow_succ', Equiv.Perm.mul_apply, hk, hstep]
  -- Segment A_Q: the forward darts of `Q` are on the face.
  have hsegAQ : ∀ (n : ℕ) (l₁ : List V) (x y : V) (l₂ : List V),
      l₁.length = n → Q = l₁ ++ x :: y :: l₂ →
      ∀ e : Dart GH, e.1 = (x, y) → ∃ k : ℕ, (φ ^ k) d0 = e := by
    intro n
    induction n with
    | zero =>
      intro l₁ x y l₂ hlen hQeq e he
      have hl₁ : l₁ = [] := by
        cases l₁ with
        | nil => rfl
        | cons a l₁' => simp at hlen
      subst hl₁
      simp only [List.nil_append] at hQeq
      have hx2 : x = w2 := by
        have h2 : Q.head? = some x := by rw [hQeq]; rfl
        rw [hQhead] at h2
        exact (Option.some.inj h2).symm
      have hy : y = s2 := by
        have hadj : AdjIn Q x y := ⟨[], l₂, hQeq⟩
        rw [hx2] at hadj
        exact (AdjIn.succ_unique hQnodup hs2 hadj).symm
      set e₀ : Dart GH := ⟨(v, w2), (hGHadj v w2).mpr
        (Or.inl ⟨rfl, Or.inr (Or.inl rfl)⟩)⟩ with he₀def
      obtain ⟨k, hk⟩ := hE_vw2 e₀ rfl
      refine ⟨k + 1, ?_⟩
      have hstep : φ e₀ = e := by
        rw [hφstep]
        apply hrot2 w2 v s2 (edgeFlip GH e₀) e hneighw2
        · intro hh; rw [← hh] at hs2; exact hQv hs2.mem_right
        · have h1 : (edgeFlip GH e₀).1 = (e₀.1.2, e₀.1.1) := rfl
          rw [h1]
        · rw [he, hx2, hy]
      rw [pow_succ', Equiv.Perm.mul_apply, hk, hstep]
    | succ n ih =>
      intro l₁ x y l₂ hlen hQeq e he
      have hl₁ne : l₁ ≠ [] := by
        rintro rfl
        simp at hlen
      obtain ⟨l₁', u, hl₁'⟩ := List.exists_append_singleton hl₁ne
      have hlen' : l₁'.length = n := by
        rw [hl₁'] at hlen
        simp only [List.length_append, List.length_singleton] at hlen
        omega
      have hQeq' : Q = l₁' ++ u :: x :: (y :: l₂) := by
        rw [hQeq, hl₁']; simp [List.append_assoc]
      have hadjux : AdjIn Q u x := ⟨l₁', y :: l₂, hQeq'⟩
      have hadjxy : AdjIn Q x y := ⟨l₁' ++ [u], l₂, by
        rw [hQeq, hl₁']⟩
      set e₁ : Dart GH := ⟨(u, x), (hGHadj u x).mpr
        (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl hadjux)))))⟩ with he₁def
      obtain ⟨k, hk⟩ := ih l₁' u x (y :: l₂) hlen' hQeq' e₁ rfl
      refine ⟨k + 1, ?_⟩
      have hstep : φ e₁ = e := by
        rw [hφstep]
        apply hrot2 x u y (edgeFlip GH e₁) e
          (hneighQ x u y hadjux hadjxy)
        · exact AdjIn.pred_ne_succ hQnodup hadjux hadjxy
        · have h1 : (edgeFlip GH e₁).1 = (e₁.1.2, e₁.1.1) := rfl
          rw [h1]
        · exact he
      rw [pow_succ', Equiv.Perm.mul_apply, hk, hstep]
  -- Entry: the dart `(w4, v)` is on the face, closing the trace.
  have hE_w4v : ∀ e : Dart GH, e.1 = (w4, v) → ∃ k : ℕ, (φ ^ k) d0 = e := by
    intro e he
    obtain ⟨l₁, l₂, hdec⟩ := hp4
    have hp4c : AdjIn Q p4 w4 := ⟨l₁, l₂, hdec⟩
    set e₁ : Dart GH := ⟨(p4, w4), (hGHadj p4 w4).mpr
      (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl hp4c)))))⟩ with he₁def
    obtain ⟨k, hk⟩ := hsegAQ l₁.length l₁ p4 w4 l₂ rfl hdec e₁ rfl
    refine ⟨k + 1, ?_⟩
    have hstep : φ e₁ = e := by
      rw [hφstep]
      apply hrot2 w4 p4 v (edgeFlip GH e₁) e
      · rw [Finset.pair_comm]; exact hneighw4
      · intro hh; rw [hh] at hp4c; exact hQv hp4c.mem_left
      · have h1 : (edgeFlip GH e₁).1 = (e₁.1.2, e₁.1.1) := rfl
        rw [h1]
      · exact he
    rw [pow_succ', Equiv.Perm.mul_apply, hk, hstep]
  -- Every dart of `H` lies on the single face of `d0`.
  have htrace : ∀ d : Dart GH, Equiv.Perm.SameCycle φ d0 d := by
    intro d
    have hd : EH d.1.1 d.1.2 := (hGHadj d.1.1 d.1.2).mp d.2
    rcases hd with ⟨h1, h2⟩ | ⟨h1, h2⟩ | h | h | h | h
    · rcases h2 with h2 | h2 | h2 | h2
      · have hdd : d = d0 := Subtype.ext (Prod.ext h1 h2)
        exact ⟨0, by simp [hdd]⟩
      · obtain ⟨k, hk⟩ := hE_vw2 d (Prod.ext h1 h2)
        exact ⟨(k : ℤ), by rw [zpow_natCast]; exact hk⟩
      · obtain ⟨k, hk⟩ := hE_vw3 d (Prod.ext h1 h2)
        exact ⟨(k : ℤ), by rw [zpow_natCast]; exact hk⟩
      · obtain ⟨k, hk⟩ := hE_vw4 d (Prod.ext h1 h2)
        exact ⟨(k : ℤ), by rw [zpow_natCast]; exact hk⟩
    · rcases h2 with h2 | h2 | h2 | h2
      · obtain ⟨k, hk⟩ := hE_w1v d (Prod.ext h2 h1)
        exact ⟨(k : ℤ), by rw [zpow_natCast]; exact hk⟩
      · obtain ⟨k, hk⟩ := hE_w2v d (Prod.ext h2 h1)
        exact ⟨(k : ℤ), by rw [zpow_natCast]; exact hk⟩
      · obtain ⟨k, hk⟩ := hE_w3v d (Prod.ext h2 h1)
        exact ⟨(k : ℤ), by rw [zpow_natCast]; exact hk⟩
      · obtain ⟨k, hk⟩ := hE_w4v d (Prod.ext h2 h1)
        exact ⟨(k : ℤ), by rw [zpow_natCast]; exact hk⟩
    · obtain ⟨l₁, l₂, hdec⟩ := h
      obtain ⟨k, hk⟩ := hsegA l₁.length l₁ d.1.1 d.1.2 l₂ rfl hdec d rfl
      exact ⟨(k : ℤ), by rw [zpow_natCast]; exact hk⟩
    · obtain ⟨l₁, l₂, hdec⟩ := h
      obtain ⟨k, hk⟩ := hsegB l₂.length l₁ d.1.1 d.1.2 l₂ rfl hdec d rfl
      exact ⟨(k : ℤ), by rw [zpow_natCast]; exact hk⟩
    · obtain ⟨l₁, l₂, hdec⟩ := h
      obtain ⟨k, hk⟩ := hsegAQ l₁.length l₁ d.1.1 d.1.2 l₂ rfl hdec d rfl
      exact ⟨(k : ℤ), by rw [zpow_natCast]; exact hk⟩
    · obtain ⟨l₁, l₂, hdec⟩ := h
      obtain ⟨k, hk⟩ := hsegBQ l₂.length l₁ d.1.1 d.1.2 l₂ rfl hdec d rfl
      exact ⟨(k : ℤ), by rw [zpow_natCast]; exact hk⟩
  -- Hence `H` has exactly one face, and `χ*(H) = 0 ≠ 2 = 2·C*(H)`.
  have hface : faceCount RH = 1 := by
    have hclass0 : cycleClass φ d0 = Finset.univ := by
      ext d
      rw [mem_cycleClass]
      exact ⟨fun _ => Finset.mem_univ d, fun _ => htrace d⟩
    have himg2 : (Finset.univ.image (cycleClass φ)) = {Finset.univ} := by
      ext C
      constructor
      · intro hC
        obtain ⟨d, -, hdC⟩ := Finset.mem_image.mp hC
        rw [Finset.mem_singleton, ← hdC]
        exact (cycleClass_eq_of_sameCycle (htrace d)).symm.trans hclass0
      · intro hC
        rw [Finset.mem_singleton] at hC
        exact Finset.mem_image.mpr ⟨d0, Finset.mem_univ d0, by
          rw [hC]; exact hclass0⟩
    show (facePerm RH).cycleType.card = 1
    rw [cycleType_card_eq_bigClassCount, ← hφdef]
    unfold bigClassCount
    have hbig : 2 ≤ (Finset.univ : Finset (Dart GH)).card := by
      rw [Finset.card_univ, hdart]; omega
    rw [himg2, Finset.filter_singleton, if_pos hbig, Finset.card_singleton]
  have hchi : chiStar RH = 0 := by
    unfold chiStar
    rw [hstar, hdart, hface]
    push_cast
    omega
  have hfin2 : chiStar RH = 2 * compStar GH := hplanH
  rw [hchi, hcompStar] at hfin2
  norm_num at hfin2

/-- A dart fixed by the rotation is the only dart at its vertex: the
    fibre is a singleton, so the degree is one. -/
theorem card_neighbors_eq_one_of_rot_eq {V : Type*} [Fintype V] [DecidableEq V]
    {G : FinGraph V} (R : RotSys G) {d : Dart G} (h : R.rot d = d) :
    (G.neighbors d.1.1).card = 1 := by
  classical
  rw [← dartFiber_card G d.1.1]
  have hpow : ∀ k : ℕ, (R.rot ^ k) d = d := by
    intro k
    induction k with
    | zero => simp
    | succ k ih => rw [pow_succ', Equiv.Perm.mul_apply, ih, h]
  have hset : (Finset.univ.filter (fun e : Dart G => e.1.1 = d.1.1)) = {d} := by
    ext e
    simp only [Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_singleton]
    constructor
    · intro he
      obtain ⟨k, hk⟩ := R.rot_cycles d e he.symm
      rw [hpow k] at hk
      exact hk.symm
    · intro he
      rw [he]
  rw [hset, Finset.card_singleton]

/-- One edge forces a nontrivial component: C* counts at least one
    once any edge exists — the class of an endpoint contains its
    neighbour, so it is no isolated singleton class. -/
theorem isoCount_add_one_le_vertexCompCount_of_edge {V : Type*} [Fintype V]
    [DecidableEq V] {G : FinGraph V} {x y : V} (h : G.Adj x y) :
    isoCount G + 1 ≤ vertexCompCount G := by
  classical
  have hxy : x ≠ y := fun hh => G.irrefl x (hh ▸ h)
  have hymem : y ∈ compClassV G x := mem_compClassV.mpr (VReach.of_adj h)
  have hxmem : x ∈ compClassV G x := mem_compClassV.mpr (VReach.refl x)
  set isoImg : Finset (Finset V) :=
    (Finset.univ.filter (fun z => ∀ w, ¬ G.Adj z w)).image (fun z => {z}) with himgdef
  have hinj : Set.InjOn (fun z : V => ({z} : Finset V))
      ↑(Finset.univ.filter (fun z => ∀ w, ¬ G.Adj z w)) := by
    intro a _ b _ hab
    exact Finset.singleton_inj.mp hab
  have hcardimg : isoImg.card = isoCount G := by
    rw [himgdef, Finset.card_image_of_injOn hinj]
    rfl
  have hsub : isoImg ⊆ Finset.univ.image (compClassV G) := by
    intro C hC
    rw [himgdef] at hC
    obtain ⟨z, hz, hzC⟩ := Finset.mem_image.mp hC
    have hzC' : ({z} : Finset V) = C := hzC
    have hiso : ∀ w, ¬ G.Adj z w := (Finset.mem_filter.mp hz).2
    have hclass : compClassV G z = {z} := by
      ext w
      rw [mem_compClassV, Finset.mem_singleton]
      constructor
      · intro hr
        exact VReach.eq_of_isolated hr hiso
      · intro hw
        rw [hw]
        exact VReach.refl z
    exact Finset.mem_image.mpr ⟨z, Finset.mem_univ z, hclass.trans hzC'⟩
  have hC0 : compClassV G x ∈ Finset.univ.image (compClassV G) :=
    Finset.mem_image.mpr ⟨x, Finset.mem_univ x, rfl⟩
  have hC0not : compClassV G x ∉ isoImg := by
    intro hC
    rw [himgdef] at hC
    obtain ⟨z, hz, hzC⟩ := Finset.mem_image.mp hC
    have hzC' : ({z} : Finset V) = compClassV G x := hzC
    have hy : y ∈ ({z} : Finset V) := by
      rw [hzC']; exact hymem
    have hx : x ∈ ({z} : Finset V) := by
      rw [hzC']; exact hxmem
    rw [Finset.mem_singleton] at hy hx
    exact hxy (hx.trans hy.symm)
  have hle : (insert (compClassV G x) isoImg).card ≤
      (Finset.univ.image (compClassV G)).card :=
    Finset.card_le_card (Finset.insert_subset hC0 hsub)
  rw [Finset.card_insert_of_notMem hC0not, hcardimg] at hle
  exact hle

/-- THE ESCAPE, in the χ* register: a planar rotation system is either
    edgeless or has a vertex of degree between one and five. The
    counting: degrees sum to the dart count, faces have at least three
    darts when no fibre is a singleton, and χ* = 2C* ≥ 2 — against
    6V* ≤ 2E ≤ 3F these force a small degree. -/
theorem exists_degree_le_five_of_planarR {V : Type*} [Fintype V] [DecidableEq V]
    {G : FinGraph V} (R : RotSys G) (hplan : IsPlanarR R) :
    (∀ v, (G.neighbors v).card = 0) ∨
      ∃ v, (G.neighbors v).card ≤ 5 ∧ 1 ≤ (G.neighbors v).card := by
  classical
  by_cases hall : ∀ v, (G.neighbors v).card = 0 ∨ 6 ≤ (G.neighbors v).card
  · by_cases hz : ∀ v, (G.neighbors v).card = 0
    · exact Or.inl hz
    · exfalso
      push_neg at hz
      obtain ⟨v₀, hv₀⟩ := hz
      have hv₀6 : 6 ≤ (G.neighbors v₀).card :=
        (hall v₀).elim (fun h => absurd h hv₀) id
      obtain ⟨w₀, hw₀⟩ := Finset.card_pos.mp
        (show 0 < (G.neighbors v₀).card by omega)
      have hadj : G.Adj v₀ w₀ := FinGraph.mem_neighbors.mp hw₀
      have hcomp : 1 ≤ compStar G := by
        have h := isoCount_add_one_le_vertexCompCount_of_edge hadj
        have h' : (isoCount G : ℤ) + 1 ≤ (vertexCompCount G : ℤ) := by
          exact_mod_cast h
        unfold compStar
        omega
      have hrot : ∀ d : Dart G, R.rot d ≠ d := by
        intro d hd
        have h1 := card_neighbors_eq_one_of_rot_eq R hd
        rcases hall d.1.1 with h | h <;> omega
      have h3F' : (3 : ℤ) * (faceCount R : ℤ) ≤ 2 * (edgeFinset G).card := by
        exact_mod_cast three_mul_faceCount_le R hrot
      have hsum : ∑ v : V, (G.neighbors v).card = Fintype.card (Dart G) := by
        have h := Finset.card_eq_sum_card_fiberwise
          (s := (Finset.univ : Finset (Dart G))) (t := (Finset.univ : Finset V))
          (f := fun d : Dart G => d.1.1) (by intro d _; exact Finset.mem_univ _)
        rw [Finset.card_univ] at h
        rw [h]
        apply Finset.sum_congr rfl
        intro v _
        exact (dartFiber_card G v).symm
      have h6 : 6 * starCount G ≤ ∑ v : V, (G.neighbors v).card := by
        have hstar : starCount G =
            (Finset.univ.filter (fun v => ¬ (∀ w, ¬ G.Adj v w))).card := rfl
        calc 6 * starCount G
            = ∑ v ∈ Finset.univ.filter (fun v => ¬ (∀ w, ¬ G.Adj v w)), 6 := by
              rw [Finset.sum_const, smul_eq_mul, hstar, mul_comm]
          _ ≤ ∑ v ∈ Finset.univ.filter (fun v => ¬ (∀ w, ¬ G.Adj v w)),
                (G.neighbors v).card := by
              apply Finset.sum_le_sum
              intro v hv
              have hv2 : ¬ (∀ w, ¬ G.Adj v w) := (Finset.mem_filter.mp hv).2
              obtain ⟨w, hw⟩ : ∃ w, G.Adj v w := by
                by_contra hcon
                push_neg at hcon
                exact hv2 hcon
              have h1 : 1 ≤ (G.neighbors v).card :=
                Finset.card_pos.mpr ⟨w, FinGraph.mem_neighbors.mpr hw⟩
              rcases hall v with h | h
              · omega
              · exact h
          _ ≤ ∑ v : V, (G.neighbors v).card :=
              Finset.sum_le_sum_of_subset_of_nonneg (Finset.filter_subset _ _)
                (fun v _ _ => Nat.zero_le _)
      have hcard2 : Fintype.card (Dart G) = 2 * (edgeFinset G).card :=
        card_dart_eq_two_mul_edges G
      have hchi : chiStar R =
          (starCount G : ℤ) - (edgeFinset G).card + faceCount R := by
        have hdiv : (((2 * (edgeFinset G).card : ℕ) : ℤ)) / 2 =
            ((edgeFinset G).card : ℤ) := by
          push_cast
          omega
        unfold chiStar
        rw [hcard2, hdiv]
      have hplan' : chiStar R = 2 * compStar G := hplan
      have hE' : (starCount G : ℤ) * 6 ≤ 2 * (edgeFinset G).card := by
        have h1 : 6 * starCount G ≤ Fintype.card (Dart G) := h6.trans hsum.le
        have h2 : (6 : ℤ) * (starCount G : ℤ) ≤
            (Fintype.card (Dart G) : ℤ) := by
          exact_mod_cast h1
        rw [hcard2] at h2
        push_cast at h2
        omega
      omega
  · right
    push_neg at hall
    obtain ⟨v, hv1, hv2⟩ := hall
    exact ⟨v, by omega, by omega⟩

/-- THE ESCAPE DATUM, SUPPLIED for planar rotation systems: every
    finite vertex set has a member with at most five neighbours in the
    set. The induced subsystem is planar by heredity; its escape
    vertex (in the χ* register) is the set's escape vertex. -/
theorem planar_escape_of_planarR {V : Type*} [Fintype V] [DecidableEq V]
    {G : FinGraph V} (R : RotSys G) (hplan : IsPlanarR R) :
    ∀ S : Finset V, S.Nonempty → ∃ v ∈ S, (neighborsIn G S v).card ≤ 5 := by
  intro S hS
  classical
  set ES : V → V → Prop := fun x y => x ∈ S ∧ y ∈ S with hESdef
  set GS : FinGraph V := deleteList G (edgeList G ES) with hGSdef
  set RS : RotSys GS := delRotList R (edgeList G ES) edgeList_ne with hRSdef
  have hplanS : IsPlanarR RS :=
    IsPlanarR_delRotList R hplan _ edgeList_ne edgeList_nodup edgeList_flip
      edgeList_adj
  have hGSadj : ∀ x y, GS.Adj x y ↔ G.Adj x y ∧ x ∈ S ∧ y ∈ S := by
    intro x y
    have h := deleteList_edgeList_adj (G := G) (E := ES)
      (fun x y h => ⟨h.2, h.1⟩) x y
    constructor
    · intro hh
      have h2 := h.mp hh
      exact ⟨h2.1, h2.2.1, h2.2.2⟩
    · intro hh
      exact h.mpr ⟨hh.1, hh.2.1, hh.2.2⟩
  have hneigh : ∀ v ∈ S, GS.neighbors v = neighborsIn G S v := by
    intro v hv
    ext w
    rw [FinGraph.mem_neighbors, mem_neighborsIn]
    constructor
    · intro h
      have h2 := (hGSadj v w).mp h
      exact ⟨h2.2.2, h2.1⟩
    · intro h
      exact (hGSadj v w).mpr ⟨h.2, hv, h.1⟩
  rcases exists_degree_le_five_of_planarR RS hplanS with hall | ⟨v, hv5, hv1⟩
  · obtain ⟨v, hvS⟩ := hS
    refine ⟨v, hvS, ?_⟩
    rw [← hneigh v hvS, hall v]
    exact Nat.zero_le 5
  · have hvne : (GS.neighbors v).Nonempty := Finset.card_pos.mp (by omega)
    obtain ⟨w, hw⟩ := hvne
    have hadj : GS.Adj v w := FinGraph.mem_neighbors.mp hw
    have hvS : v ∈ S := ((hGSadj v w).mp hadj).2.1
    exact ⟨v, hvS, by rw [← hneigh v hvS]; exact hv5⟩

/-- THE FOUR COLOR THEOREM FOR PLANAR ROTATION SYSTEMS — the headline
    with two of the three data now theorems. Given a planar rotation
    system, the escape is `planar_escape_of_planarR` and the crossing
    is `planar_cross`; only the census datum remains, and the graph is
    properly 4-colourable. -/
theorem four_color_of_planarR {V : Type*} [Fintype V] [DecidableEq V]
    {G : FinGraph V} (R : RotSys G) (hplan : IsPlanarR R)
    (hCensus : ∀ (S : Finset V) (v : V), v ∈ S → ∀ (c : V → Fin 4),
      ProperOn G c (S \ {v}) → (neighborsIn G S v).card = 5 →
      ((neighborsIn G S v).image c).card = 4 →
      ∃ c', ProperOn G c' (S \ {v}) ∧ ((neighborsIn G S v).image c').card ≤ 3) :
    ∃ c, Proper G 4 c :=
  four_color_theorem_via_trisduction G (planar_escape_of_planarR R hplan)
    (planar_cross R hplan) hCensus

/-- THE CENSUS ⟺ THE HEADLINE, for planar rotation systems. -/
theorem census_iff_headline {V : Type*} [Fintype V] [DecidableEq V]
    {G : FinGraph V} (R : RotSys G) (hplan : IsPlanarR R) :
    (∀ (S : Finset V) (v : V), v ∈ S → ∀ (c : V → Fin 4),
      ProperOn G c (S \ {v}) → (neighborsIn G S v).card = 5 →
      ((neighborsIn G S v).image c).card = 4 →
      ∃ c', ProperOn G c' (S \ {v}) ∧ ((neighborsIn G S v).image c').card ≤ 3) ↔
    ∃ c, Proper G 4 c := by
  constructor
  · intro hCensus
    exact four_color_of_planarR R hplan hCensus
  · intro h
    obtain ⟨c₀, hc₀⟩ := h
    intro S v hv c hc hd5 hm4
    refine ⟨c₀, ?_, ?_⟩
    · intro u hu w hw hadj
      exact hc₀ u w hadj
    · have hsub : (neighborsIn G S v).image c₀ ⊆ Finset.univ.erase (c₀ v) := by
        intro k hk
        obtain ⟨w, hw, hwk⟩ := Finset.mem_image.mp hk
        rw [Finset.mem_erase]
        refine ⟨?_, Finset.mem_univ k⟩
        intro hkv
        have hadj : G.Adj v w := ((mem_neighborsIn G).mp hw).2
        exact hc₀ v w hadj (hwk.trans hkv).symm
      have hle := Finset.card_le_card hsub
      rwa [Finset.card_erase_of_mem (Finset.mem_univ _), Finset.card_univ,
        Fintype.card_fin] at hle

/-- Properness with five colours, relative to a finset. -/
def ProperOn5 {V : Type*} (G : FinGraph V) (c : V → Fin 5) (S : Finset V) :
    Prop :=
  ∀ u ∈ S, ∀ w ∈ S, G.Adj u w → c u ≠ c w

/-- The extension step at five colours. -/
theorem extend_at_vertex_on5 {V : Type*} [DecidableEq V] (G : FinGraph V)
    {S : Finset V} (v : V) (hv : v ∈ S) (c : V → Fin 5)
    (hproper : ProperOn5 G c (S \ {v})) (k : Fin 5)
    (hfree : ∀ u ∈ neighborsIn G S v, c u ≠ k) :
    ∃ c', ProperOn5 G c' S ∧ ∀ u, u ≠ v → c' u = c u := by
  refine ⟨Function.update c v k, ?_, fun u hu => Function.update_of_ne hu k c⟩
  intro x hx y hy hxy
  by_cases hxv : x = v <;> by_cases hyv : y = v
  · subst hxv; subst hyv; exact absurd hxy (G.irrefl _)
  · subst hxv
    rw [Function.update_self, Function.update_of_ne hyv k c]
    exact (hfree y ((mem_neighborsIn G).mpr ⟨hy, hxy⟩)).symm
  · subst hyv
    rw [Function.update_of_ne hxv k c, Function.update_self]
    exact hfree x ((mem_neighborsIn G).mpr ⟨hx, G.symm _ _ hxy⟩)
  · rw [Function.update_of_ne hxv k c, Function.update_of_ne hyv k c]
    exact hproper x (Finset.mem_sdiff.mpr ⟨hx, by simp [hxv]⟩)
      y (Finset.mem_sdiff.mpr ⟨hy, by simp [hyv]⟩) hxy

/-- A finset of at most four colours in `Fin 5` leaves a colour free. -/
theorem exists_free_color5 (s : Finset (Fin 5)) (hs : s.card ≤ 4) :
    ∃ k, k ∉ s := by
  have hlt : s.card < (Finset.univ : Finset (Fin 5)).card := by
    rw [Finset.card_univ, Fintype.card_fin]; omega
  obtain ⟨k, -, hk⟩ := Finset.exists_mem_notMem_of_card_lt_card hlt
  exact ⟨k, hk⟩

/-- DISCHARGE, FIRST KIND, at five colours: at most four neighbour
    colours leave a free colour for `v`. -/
theorem discharge_small5 {V : Type*} [DecidableEq V] (G : FinGraph V)
    {S : Finset V} (v : V) (hv : v ∈ S) (c : V → Fin 5)
    (hproper : ProperOn5 G c (S \ {v}))
    (hsmall : ((neighborsIn G S v).image c).card ≤ 4) :
    ∃ c', ProperOn5 G c' S ∧ ∀ u, u ≠ v → c' u = c u := by
  obtain ⟨k, hk⟩ := exists_free_color5 _ hsmall
  apply extend_at_vertex_on5 G v hv c hproper k
  intro u hu
  have hmem : c u ∈ (neighborsIn G S v).image c :=
    Finset.mem_image.mpr ⟨u, hu, rfl⟩
  exact fun h => hk (h ▸ hmem)

inductive KempeReach5 {V : Type*} (G : FinGraph V) (T : Finset V) (c : V → Fin 5)
    (a b : Fin 5) (x : V) : V → Prop

  | refl (hx : c x = a ∨ c x = b) : KempeReach5 G T c a b x x

  | step {y z : V} (h : KempeReach5 G T c a b x y) (hzT : z ∈ T)
      (hadj : G.Adj y z) (hz : c z = a ∨ c z = b) : KempeReach5 G T c a b x z

/-- Every region a Kempe chain reaches carries one of the two colours. -/
theorem kempe_color5 {V : Type*} {G : FinGraph V} {T : Finset V} {c : V → Fin 5}
    {a b : Fin 5} {x y : V} (h : KempeReach5 G T c a b x y)
    (hx : c x = a ∨ c x = b) : c y = a ∨ c y = b := by
  induction h with
  | refl _hx => exact hx
  | step _ _ _ hz _ => exact hz

/-- The colour swap on two colours: exchanges `a` and `b`, fixes the rest. -/
def swapCol5 (a b k : Fin 5) : Fin 5 := if k = a then b else if k = b then a else k

theorem swapCol5_a (a b : Fin 5) : swapCol5 a b a = b := ite_eq_left rfl

theorem swapCol5_b {a b : Fin 5} (hab : a ≠ b) : swapCol5 a b b = a := by
  simp [swapCol5, Ne.symm hab]

/-- The swap keeps a colour of the pair inside the pair. -/
theorem swapCol5_mem {a b : Fin 5} (hab : a ≠ b) {k : Fin 5}
    (hk : k = a ∨ k = b) : swapCol5 a b k = a ∨ swapCol5 a b k = b := by
  rcases hk with rfl | rfl
  · exact Or.inr (swapCol5_a _ _)
  · exact Or.inl (swapCol5_b hab)
open Classical in

noncomputable def kempeSwap5 {V : Type*} (G : FinGraph V) (T : Finset V) (c : V → Fin 5)
    (a b : Fin 5) (x z : V) : Fin 5 :=
  if KempeReach5 G T c a b x z then swapCol5 a b (c z) else c z

theorem kempeSwap5_of_reach {V : Type*} {G : FinGraph V} {T : Finset V} {c : V → Fin 5}
    {a b : Fin 5} {x z : V} (h : KempeReach5 G T c a b x z) :
    kempeSwap5 G T c a b x z = swapCol5 a b (c z) := ite_eq_left h

theorem kempeSwap5_of_not_reach {V : Type*} {G : FinGraph V} {T : Finset V} {c : V → Fin 5}
    {a b : Fin 5} {x z : V} (h : ¬ KempeReach5 G T c a b x z) :
    kempeSwap5 G T c a b x z = c z := ite_eq_right h

/-- THE KEMPE SWAP PRESERVES PROPERNESS. Along one two-colour chain the
    two colours are exchanged; across the chain's border nothing changes:
    a region outside the chain adjacent to one inside it carries neither
    of the two colours (else it would be in the chain), so the exchange
    cannot create a clash. This is the whole content of Kempe's move,
    and it uses no geometry — the geometry enters only in Part V's last
    theorem, where two chains are kept apart by the crossing datum. -/
theorem kempeSwap5_proper {V : Type*} (G : FinGraph V) {T : Finset V} (c : V → Fin 5)
    (hproper : ProperOn5 G c T) (a b : Fin 5) (hab : a ≠ b) (x : V)
    (hxc : c x = a ∨ c x = b) :
    ProperOn5 G (kempeSwap5 G T c a b x) T := by
  intro y hyT z hzT hadj
  have hne := hproper y hyT z hzT hadj
  by_cases hy : KempeReach5 G T c a b x y <;> by_cases hz : KempeReach5 G T c a b x z
  · -- Both in the chain: colours in {a, b}, distinct, so swaps distinct.
    have hcy := kempe_color5 hy hxc
    have hcz := kempe_color5 hz hxc
    rw [kempeSwap5_of_reach hy, kempeSwap5_of_reach hz]
    rcases hcy with h1 | h1 <;> rcases hcz with h2 | h2
    · exact absurd (h1.trans h2.symm) hne
    · rw [h1, h2, swapCol5_a, swapCol5_b hab]; exact Ne.symm hab
    · rw [h1, h2, swapCol5_b hab, swapCol5_a]; exact hab
    · exact absurd (h1.trans h2.symm) hne
  · -- y in, z out: z carries neither colour, the swap at y stays in {a, b}.
    have hcz : ¬ (c z = a ∨ c z = b) :=
      fun hzc => hz (KempeReach5.step hy hzT hadj hzc)
    rw [kempeSwap5_of_reach hy, kempeSwap5_of_not_reach hz]
    have hmem := swapCol5_mem hab (kempe_color5 hy hxc)
    rcases hmem with hm | hm
    · rw [hm]; exact fun h => hcz (Or.inl h.symm)
    · rw [hm]; exact fun h => hcz (Or.inr h.symm)
  · -- z in, y out: symmetric.
    have hcy : ¬ (c y = a ∨ c y = b) :=
      fun hyc => hy (KempeReach5.step hz hyT (G.symm y z hadj) hyc)
    rw [kempeSwap5_of_not_reach hy, kempeSwap5_of_reach hz]
    have hmem := swapCol5_mem hab (kempe_color5 hz hxc)
    rcases hmem with hm | hm
    · rw [hm]; exact fun h => hcy (Or.inl h)
    · rw [hm]; exact fun h => hcy (Or.inr h)
  · rw [kempeSwap5_of_not_reach hy, kempeSwap5_of_not_reach hz]; exact hne

/-- A Kempe chain at five colours stays inside `T` past its seed. -/
theorem kempeReach5_mem {V : Type*} {G : FinGraph V} {T : Finset V}
    {c : V → Fin 5} {a b : Fin 5} {x y : V}
    (h : KempeReach5 G T c a b x y) (hx : x ∈ T) : y ∈ T := by
  induction h with
  | refl _ => exact hx
  | step _ hzT _ _ _ => exact hzT

/-- Kempe reachability at five colours depends on the graph only
    through adjacencies between members of `T`: two graphs agreeing
    there have the same chains. This is what lets the crossing,
    proved for the spoke-deleted subsystem, speak about the chains
    of the ambient graph. -/
theorem kempeReach5_congr {V : Type*} {G G' : FinGraph V} {T : Finset V}
    {c : V → Fin 5} {a b : Fin 5} {x y : V}
    (hG : ∀ p q, p ∈ T → q ∈ T → (G.Adj p q ↔ G'.Adj p q)) (hx : x ∈ T) :
    KempeReach5 G T c a b x y ↔ KempeReach5 G' T c a b x y := by
  constructor
  · intro h
    induction h with
    | refl hxc => exact KempeReach5.refl hxc
    | step hreach hzT hadj hz ih =>
      exact KempeReach5.step ih hzT
        ((hG _ _ (kempeReach5_mem hreach hx) hzT).mp hadj) hz
  · intro h
    induction h with
    | refl hxc => exact KempeReach5.refl hxc
    | step hreach hzT hadj hz ih =>
      exact KempeReach5.step ih hzT
        ((hG _ _ (kempeReach5_mem hreach hx) hzT).mpr hadj) hz

def IsKempePath5 {V : Type*} (G : FinGraph V) (T : Finset V) (c : V → Fin 5)
    (a b : Fin 5) (x y : V) (l : List V) : Prop :=
  l.head? = some x ∧ l.getLast? = some y ∧ l.Nodup ∧
    (∀ z ∈ l, z ∈ T ∨ z = x) ∧ (∀ z ∈ l, c z = a ∨ c z = b) ∧
    AdjChain G l

/-- PATH EXTRACTION. Every Kempe reachability is realized by a
    simple Kempe path. -/
theorem kempeReach_path5 {V : Type*} [DecidableEq V] (G : FinGraph V) (T : Finset V)
    (c : V → Fin 5) {a b : Fin 5} {x y : V} (h : KempeReach5 G T c a b x y) :
    ∃ l, IsKempePath5 G T c a b x y l := by
  induction h with
  | refl hx =>
    exact ⟨[x], rfl, rfl, by simp,
      fun z hz => by simp at hz; exact Or.inr hz,
      fun z hz => by simp at hz; rw [hz]; exact hx, AdjChain.singleton x⟩
  | step h hzT hadj hz ih =>
    rename_i y z
    obtain ⟨l, hhead, hlast, hnodup, hmem, hcol, hchain⟩ := ih
    by_cases hzmem : z ∈ l
    · -- The new vertex already occurs: truncate at its first occurrence.
      obtain ⟨l₁, l₂, hl, hz1⟩ := List.split_at_first l z hzmem
      have hnd : (l₁ ++ z :: l₂).Nodup := hl ▸ hnodup
      have hsub : ∀ w ∈ l₁ ++ [z], w ∈ l := by
        intro w hw
        rw [List.mem_append] at hw
        rcases hw with h1 | h2
        · exact hl ▸ List.mem_append_left _ h1
        · simp at h2; exact h2 ▸ hzmem
      refine ⟨l₁ ++ [z], ?_, by simp, ?_, fun w hw => hmem w (hsub w hw),
        fun w hw => hcol w (hsub w hw), ?_⟩
      · cases l₁ with
        | nil =>
          rw [hl] at hhead
          have hzx : z = x := by simpa using hhead
          simp [hzx]
        | cons a' l₁ =>
          rw [hl] at hhead
          exact hhead
      · exact List.nodup_append.mpr ⟨(List.nodup_append.mp hnd).1,
          List.nodup_singleton _, (by
            intro w hw u hu hwu
            have huz : u = z := List.mem_singleton.mp hu
            subst huz; subst hwu; exact hz1 hw)⟩
      · have hpre : AdjChain G (l₁ ++ z :: l₂) := hl ▸ hchain
        have hpre2 : AdjChain G ((l₁ ++ [z]) ++ l₂) := by
          rw [List.append_assoc]; exact hpre
        exact hpre2.prefix (l₂ := l₂)
    · -- The new vertex is fresh: append it.
      refine ⟨l ++ [z], ?_, ?_, ?_, ?_, ?_, hchain.snoc hlast hadj⟩
      · cases l with
        | nil => simp at hhead
        | cons a' l => exact hhead
      · simp [List.getLast?_append, hlast]
      · exact List.nodup_append.mpr ⟨hnodup, List.nodup_singleton _,
          (by
            intro w hw u hu hwu
            have huz : u = z := List.mem_singleton.mp hu
            subst huz; subst hwu; exact hzmem hw)⟩
      · intro w hw
        rw [List.mem_append] at hw
        rcases hw with h1 | h2
        · exact hmem w h1
        · simp at h2; exact Or.inl (h2 ▸ hzT)
      · intro w hw
        rw [List.mem_append] at hw
        rcases hw with h1 | h2
        · exact hcol w h1
        · simp at h2; exact h2 ▸ hz

/-- THE CROSSING AT FIVE COLOURS. The §XVI theorem with `Fin 5` colours:
    for a planar rotation system, at a vertex with exactly four
    neighbours coloured with four distinct colours of `Fin 5`, the two
    Kempe chains cannot both join. The proof is the §XVI face trace,
    unchanged — it never used that the colour type had four elements. -/
theorem planar_cross5 {V : Type*} [Fintype V] [DecidableEq V] {G : FinGraph V}
    (R : RotSys G) (hplan : IsPlanarR R) :
    ∀ (S : Finset V) (v : V), v ∈ S → ∀ (c : V → Fin 5),
      ProperOn5 G c (S \ {v}) → (neighborsIn G S v).card = 4 →
      ((neighborsIn G S v).image c).card = 4 →
      ∃ w1 w2 w3 w4 : V, neighborsIn G S v = {w1, w2, w3, w4} ∧
        w1 ≠ w2 ∧ w1 ≠ w3 ∧ w1 ≠ w4 ∧ w2 ≠ w3 ∧ w2 ≠ w4 ∧ w3 ≠ w4 ∧
        ¬ (KempeReach5 G (S \ {v}) c (c w1) (c w3) w1 w3 ∧
           KempeReach5 G (S \ {v}) c (c w2) (c w4) w2 w4) := by
  intro S v hv c hc hd4 hm4
  -- The subsystem induced on `S`, and its planarity by heredity.
  set ES : V → V → Prop := fun x y => x ∈ S ∧ y ∈ S with hESdef
  set GS : FinGraph V := deleteList G (edgeList G ES) with hGSdef
  set RS : RotSys GS := delRotList R (edgeList G ES) edgeList_ne with hRSdef
  have hGSadj : ∀ x y, GS.Adj x y ↔ G.Adj x y ∧ x ∈ S ∧ y ∈ S := by
    intro x y
    have h := deleteList_edgeList_adj (G := G) (E := ES)
      (fun x y h => ⟨h.2, h.1⟩) x y
    constructor
    · intro hh
      have h2 := h.mp hh
      exact ⟨h2.1, h2.2.1, h2.2.2⟩
    · intro hh
      exact h.mpr ⟨hh.1, hh.2.1, hh.2.2⟩
  have hplanS : IsPlanarR RS :=
    IsPlanarR_delRotList R hplan _ edgeList_ne edgeList_nodup edgeList_flip edgeList_adj
  have hneigh : GS.neighbors v = neighborsIn G S v := by
    ext w
    rw [FinGraph.mem_neighbors, hGSadj, mem_neighborsIn]
    constructor
    · rintro ⟨h1, -, h2⟩; exact ⟨h2, h1⟩
    · rintro ⟨h1, h2⟩; exact ⟨h2, hv, h1⟩
  have hfib4 : ((Finset.univ : Finset (Dart GS)).filter (fun d => d.1.1 = v)).card = 4 := by
    rw [dartFiber_card, hneigh, hd4]
  obtain ⟨w1, hw1⟩ : (neighborsIn G S v).Nonempty :=
    Finset.card_pos.mp (by omega)
  have hw1S : w1 ∈ S := ((mem_neighborsIn G).mp hw1).1
  have hw1adj : G.Adj v w1 := ((mem_neighborsIn G).mp hw1).2
  -- The four spokes, in the cyclic order the rotation gives at `v`.
  set d1 : Dart GS := ⟨(v, w1), (hGSadj v w1).mpr ⟨hw1adj, hv, hw1S⟩⟩ with hd1def
  set d2 : Dart GS := RS.rot d1 with hd2def
  set d3 : Dart GS := RS.rot d2 with hd3def
  set d4 : Dart GS := RS.rot d3 with hd4def
  set w2 : V := d2.1.2 with hw2def
  set w3 : V := d3.1.2 with hw3def
  set w4 : V := d4.1.2 with hw4def
  have ht1 : d1.1.1 = v := rfl
  have ht2 : d2.1.1 = v := (RS.rot_tail d1).trans ht1
  have ht3 : d3.1.1 = v := (RS.rot_tail d2).trans ht2
  have ht4 : d4.1.1 = v := (RS.rot_tail d3).trans ht3
  have hmem : ∀ (d : Dart GS), d.1.1 = v → d.1.2 ∈ neighborsIn G S v := by
    intro d hd
    have hadj : GS.Adj v d.1.2 := by
      have h2 := d.2
      rwa [hd] at h2
    rw [← hneigh]
    exact (FinGraph.mem_neighbors).mpr hadj
  have hw2 : w2 ∈ neighborsIn G S v := hmem d2 ht2
  have hw3 : w3 ∈ neighborsIn G S v := hmem d3 ht3
  have hw4 : w4 ∈ neighborsIn G S v := hmem d4 ht4
  -- The rotation at `v` has period exactly four.
  have hclass : cycleClass RS.rot d1 =
      (Finset.univ : Finset (Dart GS)).filter (fun d => d.1.1 = v) := by
    ext d
    simp only [mem_cycleClass, Finset.mem_filter, Finset.mem_univ, true_and]
    constructor
    · intro hsc
      obtain ⟨k, hk⟩ := hsc
      have h3 : ((RS.rot ^ k) d1).1.1 = d.1.1 :=
        congrArg (fun e : Dart GS => e.1.1) hk
      rw [rot_zpow_tail] at h3
      rw [ht1] at h3
      exact h3.symm
    · intro hd
      obtain ⟨k, hk⟩ := RS.rot_cycles d1 d (by rw [ht1, hd])
      exact ⟨(k : ℤ), by rw [zpow_natCast]; exact hk⟩
  have hper : periodOf RS.rot d1 = 4 := by
    rw [periodOf_eq_card_cycleClass, hclass, hfib4]
  have hinj : Set.InjOn (fun j => (RS.rot ^ j) d1)
      ↑(Finset.Iio (periodOf RS.rot d1)) := injOn_pow_period RS.rot d1
  have hdist : ∀ {i j : ℕ}, i < 4 → j < 4 → i ≠ j →
      (RS.rot ^ i) d1 ≠ (RS.rot ^ j) d1 := by
    intro i j hi hj hij hcon
    have h2 := hinj (by rw [hper]; exact Finset.mem_coe.mpr (Finset.mem_Iio.mpr hi))
      (by rw [hper]; exact Finset.mem_coe.mpr (Finset.mem_Iio.mpr hj)) hcon
    exact hij h2
  have hd1' : (RS.rot ^ (0 : ℕ)) d1 = d1 := by rw [pow_zero]; rfl
  have hd2' : (RS.rot ^ (1 : ℕ)) d1 = d2 := by rw [pow_one]
  have hd3' : (RS.rot ^ (2 : ℕ)) d1 = d3 := by
    rw [pow_two, Equiv.Perm.mul_apply, ← hd2def]
  have hd4' : (RS.rot ^ (3 : ℕ)) d1 = d4 := by
    show (RS.rot ^ (2 + 1)) d1 = d4
    rw [pow_succ', Equiv.Perm.mul_apply, hd3']
  have hd12 : d1 ≠ d2 := by
    rw [← hd1', ← hd2']; exact hdist (by norm_num) (by norm_num) (by norm_num)
  have hd13 : d1 ≠ d3 := by
    rw [← hd1', ← hd3']; exact hdist (by norm_num) (by norm_num) (by norm_num)
  have hd14 : d1 ≠ d4 := by
    rw [← hd1', ← hd4']; exact hdist (by norm_num) (by norm_num) (by norm_num)
  have hd23 : d2 ≠ d3 := by
    rw [← hd2', ← hd3']; exact hdist (by norm_num) (by norm_num) (by norm_num)
  have hd24 : d2 ≠ d4 := by
    rw [← hd2', ← hd4']; exact hdist (by norm_num) (by norm_num) (by norm_num)
  have hd34 : d3 ≠ d4 := by
    rw [← hd3', ← hd4']; exact hdist (by norm_num) (by norm_num) (by norm_num)
  have hrot4 : RS.rot d4 = d1 := by
    have h5 : (RS.rot ^ (4 : ℕ)) d1 = d1 := by
      have h6 := pow_periodOf_apply RS.rot d1 1
      rw [pow_one, hper] at h6
      exact h6
    have h7 : RS.rot ((RS.rot ^ (3 : ℕ)) d1) = (RS.rot ^ (4 : ℕ)) d1 := by
      have h8 : (RS.rot ^ (4 : ℕ)) d1 = RS.rot ((RS.rot ^ (3 : ℕ)) d1) := by
        show (RS.rot ^ (3 + 1)) d1 = RS.rot ((RS.rot ^ (3 : ℕ)) d1)
        rw [pow_succ', Equiv.Perm.mul_apply]
      exact h8.symm
    rw [← hd4', h7, h5]
  -- Hence the four spoke-heads are pairwise distinct.
  have hwd : ∀ {d e : Dart GS}, d.1.1 = v → e.1.1 = v → d ≠ e →
      d.1.2 ≠ e.1.2 := by
    intro d e hd he hde hwe
    exact hde (Subtype.ext (Prod.ext (hd.trans he.symm) hwe))
  have hw12 : w1 ≠ w2 := hwd ht1 ht2 hd12
  have hw13 : w1 ≠ w3 := hwd ht1 ht3 hd13
  have hw14 : w1 ≠ w4 := hwd ht1 ht4 hd14
  have hw23 : w2 ≠ w3 := hwd ht2 ht3 hd23
  have hw24 : w2 ≠ w4 := hwd ht2 ht4 hd24
  have hw34 : w3 ≠ w4 := hwd ht3 ht4 hd34
  have hfin : neighborsIn G S v = {w1, w2, w3, w4} := by
    have hsub : ({w1, w2, w3, w4} : Finset V) ⊆ neighborsIn G S v := by
      intro x hx
      simp only [Finset.mem_insert, Finset.mem_singleton] at hx
      rcases hx with rfl | rfl | rfl | rfl
      · exact hw1
      · exact hw2
      · exact hw3
      · exact hw4
    have hnm1 : w1 ∉ ({w2, w3, w4} : Finset V) := by
      simp only [Finset.mem_insert, Finset.mem_singleton, not_or]
      exact ⟨hw12, hw13, hw14⟩
    have hnm2 : w2 ∉ ({w3, w4} : Finset V) := by
      simp only [Finset.mem_insert, Finset.mem_singleton, not_or]
      exact ⟨hw23, hw24⟩
    have hnm3 : w3 ∉ ({w4} : Finset V) := by
      simp only [Finset.mem_singleton]
      exact hw34
    have hcard4 : ({w1, w2, w3, w4} : Finset V).card = 4 := by
      rw [Finset.card_insert_of_notMem hnm1, Finset.card_insert_of_notMem hnm2,
        Finset.card_insert_of_notMem hnm3, Finset.card_singleton]
    exact (Finset.eq_of_subset_of_card_le hsub (by rw [hcard4, hd4])).symm
  refine ⟨w1, w2, w3, w4, hfin, hw12, hw13, hw14, hw23, hw24, hw34, ?_⟩
  rintro ⟨hPreach, hQreach⟩
  obtain ⟨P, hPpath⟩ := kempeReach_path5 G (S \ {v}) c hPreach
  obtain ⟨Q, hQpath⟩ := kempeReach_path5 G (S \ {v}) c hQreach
  -- The four spoke colours are pairwise distinct.
  have hinjC : Set.InjOn c (neighborsIn G S v) :=
    Finset.injOn_of_card_image_eq (by rw [hm4, hd4])
  have hc12 : c w1 ≠ c w2 := fun h => hw12 (hinjC (Finset.mem_coe.mpr hw1) (Finset.mem_coe.mpr hw2) h)
  have hc14 : c w1 ≠ c w4 := fun h => hw14 (hinjC (Finset.mem_coe.mpr hw1) (Finset.mem_coe.mpr hw4) h)
  have hc32 : c w3 ≠ c w2 := fun h => hw23 (hinjC (Finset.mem_coe.mpr hw3) (Finset.mem_coe.mpr hw2) h).symm
  have hc34 : c w3 ≠ c w4 := fun h => hw34 (hinjC (Finset.mem_coe.mpr hw3) (Finset.mem_coe.mpr hw4) h)
  obtain ⟨hPhead, hPlast, hPnodup, hPmem, hPcol, hPchain⟩ := hPpath
  obtain ⟨hQhead, hQlast, hQnodup, hQmem, hQcol, hQchain⟩ := hQpath
  have hw2S : w2 ∈ S := ((mem_neighborsIn G).mp hw2).1
  have hw3S : w3 ∈ S := ((mem_neighborsIn G).mp hw3).1
  have hw4S : w4 ∈ S := ((mem_neighborsIn G).mp hw4).1
  have hw1P : w1 ∈ P := by
    cases hP : P with
    | nil => rw [hP] at hPhead; simp at hPhead
    | cons a P' =>
      rw [hP] at hPhead
      simp only [List.head?_cons] at hPhead
      have ha : a = w1 := Option.some.inj hPhead
      rw [← ha]
      exact List.mem_cons_self
  have hw3P : w3 ∈ P := by
    have hne : P ≠ [] := by rintro rfl; simp at hPhead
    have h2 : w3 ∈ P.getLast? := by rw [hPlast]; exact Option.mem_some_self w3
    obtain ⟨h, hh⟩ := List.mem_getLast?_eq_getLast h2
    rw [hh]; exact List.getLast_mem h
  have hw2Q : w2 ∈ Q := by
    cases hQ : Q with
    | nil => rw [hQ] at hQhead; simp at hQhead
    | cons a Q' =>
      rw [hQ] at hQhead
      simp only [List.head?_cons] at hQhead
      have ha : a = w2 := Option.some.inj hQhead
      rw [← ha]
      exact List.mem_cons_self
  have hw4Q : w4 ∈ Q := by
    have hne : Q ≠ [] := by rintro rfl; simp at hQhead
    have h2 : w4 ∈ Q.getLast? := by rw [hQlast]; exact Option.mem_some_self w4
    obtain ⟨h, hh⟩ := List.mem_getLast?_eq_getLast h2
    rw [hh]; exact List.getLast_mem h
  have hPv : v ∉ P := by
    intro h
    rcases hPmem v h with h2 | h2
    · exact (Finset.mem_sdiff.mp h2).2 (Finset.mem_singleton_self v)
    · rw [h2] at hw1adj; exact G.irrefl w1 hw1adj
  have hQv : v ∉ Q := by
    intro h
    rcases hQmem v h with h2 | h2
    · exact (Finset.mem_sdiff.mp h2).2 (Finset.mem_singleton_self v)
    · have hA := ((mem_neighborsIn G).mp hw2).2
      rw [h2] at hA; exact G.irrefl w2 hA
  have hPS : ∀ z ∈ P, z ∈ S := by
    intro z hz
    rcases hPmem z hz with h2 | h2
    · exact (Finset.mem_sdiff.mp h2).1
    · rw [h2]; exact hw1S
  have hQS : ∀ z ∈ Q, z ∈ S := by
    intro z hz
    rcases hQmem z hz with h2 | h2
    · exact (Finset.mem_sdiff.mp h2).1
    · rw [h2]; exact hw2S
  have hPQ : ∀ z, z ∈ P → z ∉ Q := by
    intro z hzP hzQ
    rcases hPcol z hzP with h1 | h1 <;> rcases hQcol z hzQ with h2 | h2
    · exact hc12 (h1.symm.trans h2)
    · exact hc14 (h1.symm.trans h2)
    · exact hc32 (h1.symm.trans h2)
    · exact hc34 (h1.symm.trans h2)
  have hQP : ∀ z, z ∈ Q → z ∉ P := fun z hzQ hzP => hPQ z hzP hzQ
  -- The crossing configuration `H`, cut out of the `S`-subsystem.
  set EH : V → V → Prop := fun x y =>
    (x = v ∧ (y = w1 ∨ y = w2 ∨ y = w3 ∨ y = w4)) ∨
    (y = v ∧ (x = w1 ∨ x = w2 ∨ x = w3 ∨ x = w4)) ∨
    AdjIn P x y ∨ AdjIn P y x ∨ AdjIn Q x y ∨ AdjIn Q y x with hEHdef
  set GH : FinGraph V := deleteList GS (edgeList GS EH) with hGHdef
  set RH : RotSys GH := delRotList RS (edgeList GS EH) edgeList_ne with hRHdef
  have hEsymmH : ∀ x y, EH x y → EH y x := by
    intro x y h
    have h' : (y = v ∧ (x = w1 ∨ x = w2 ∨ x = w3 ∨ x = w4)) ∨
        (x = v ∧ (y = w1 ∨ y = w2 ∨ y = w3 ∨ y = w4)) ∨
        AdjIn P y x ∨ AdjIn P x y ∨ AdjIn Q y x ∨ AdjIn Q x y := by
      rcases h with ⟨rfl, h2⟩ | ⟨rfl, h2⟩ | h | h | h | h
      · exact Or.inr (Or.inl ⟨rfl, h2⟩)
      · exact Or.inl ⟨rfl, h2⟩
      · exact Or.inr (Or.inr (Or.inr (Or.inl h)))
      · exact Or.inr (Or.inr (Or.inl h))
      · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr h))))
      · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h))))
    exact h'
  have hGHadj : ∀ x y, GH.Adj x y ↔ EH x y := by
    intro x y
    have h := deleteList_edgeList_adj (G := GS) (E := EH) hEsymmH x y
    constructor
    · intro hh; exact (h.mp hh).2
    · intro hh
      refine h.mpr ⟨?_, hh⟩
      have hsp : ∀ i : V, ∀ hi : i ∈ neighborsIn G S v,
          GS.Adj v i := fun i hi => (hGSadj v i).mpr
            ⟨((mem_neighborsIn G).mp hi).2, hv, ((mem_neighborsIn G).mp hi).1⟩
      rcases hh with ⟨h1, h2⟩ | ⟨h1, h2⟩ | h3 | h3 | h3 | h3
      · rw [h1]
        rcases h2 with h | h | h | h
        · rw [h]; exact hsp w1 hw1
        · rw [h]; exact hsp w2 hw2
        · rw [h]; exact hsp w3 hw3
        · rw [h]; exact hsp w4 hw4
      · rw [h1]
        rcases h2 with h | h | h | h
        · rw [h]; exact GS.symm v w1 (hsp w1 hw1)
        · rw [h]; exact GS.symm v w2 (hsp w2 hw2)
        · rw [h]; exact GS.symm v w3 (hsp w3 hw3)
        · rw [h]; exact GS.symm v w4 (hsp w4 hw4)
      · exact (hGSadj x y).mpr ⟨h3.adj hPchain, hPS x h3.mem_left, hPS y h3.mem_right⟩
      · exact (hGSadj x y).mpr ⟨G.symm y x (h3.adj hPchain), hPS x h3.mem_right,
          hPS y h3.mem_left⟩
      · exact (hGSadj x y).mpr ⟨h3.adj hQchain, hQS x h3.mem_left, hQS y h3.mem_right⟩
      · exact (hGSadj x y).mpr ⟨G.symm y x (h3.adj hQchain), hQS x h3.mem_right,
          hQS y h3.mem_left⟩
  have hplanH : IsPlanarR RH :=
    IsPlanarR_delRotList RS hplanS _ edgeList_ne edgeList_nodup edgeList_flip edgeList_adj
  have hw1v : w1 ≠ v := by
    intro hh; rw [hh] at hw1adj; exact G.irrefl v hw1adj
  have hw2v : w2 ≠ v := by
    intro hh
    have h2 := ((mem_neighborsIn G).mp hw2).2
    rw [hh] at h2; exact G.irrefl v h2
  have hw3v : w3 ≠ v := by
    intro hh
    have h2 := ((mem_neighborsIn G).mp hw3).2
    rw [hh] at h2; exact G.irrefl v h2
  have hw4v : w4 ≠ v := by
    intro hh
    have h2 := ((mem_neighborsIn G).mp hw4).2
    rw [hh] at h2; exact G.irrefl v h2
  -- Successors and predecessors along the two chains.
  obtain ⟨s1, hs1⟩ : ∃ y, AdjIn P w1 y := by
    rcases AdjIn.succ_exists hw1P with h | h
    · exact h
    · exfalso; rw [hPlast] at h; exact hw13 (Option.some.inj h).symm
  obtain ⟨p3, hp3⟩ : ∃ y, AdjIn P y w3 := by
    rcases AdjIn.pred_exists hw3P with h | h
    · exact h
    · exfalso; rw [hPhead] at h; exact hw13 (Option.some.inj h)
  obtain ⟨s2, hs2⟩ : ∃ y, AdjIn Q w2 y := by
    rcases AdjIn.succ_exists hw2Q with h | h
    · exact h
    · exfalso; rw [hQlast] at h; exact hw24 (Option.some.inj h).symm
  obtain ⟨p4, hp4⟩ : ∃ y, AdjIn Q y w4 := by
    rcases AdjIn.pred_exists hw4Q with h | h
    · exact h
    · exfalso; rw [hQhead] at h; exact hw24 (Option.some.inj h)
  have hs1P : s1 ∈ P := hs1.mem_right
  have hp3P : p3 ∈ P := hp3.mem_left
  have hs2Q : s2 ∈ Q := hs2.mem_right
  have hp4Q : p4 ∈ Q := hp4.mem_left
  -- The neighbourhoods in `H`: at `v`, and along the chains.
  have hneighv : GH.neighbors v = {w1, w2, w3, w4} := by
    ext y
    rw [FinGraph.mem_neighbors, hGHadj]
    simp only [Finset.mem_insert, Finset.mem_singleton]
    constructor
    · intro h
      rcases h with ⟨-, h2⟩ | ⟨h2, h3⟩ | h | h | h | h
      · exact h2
      · exfalso
        rcases h3 with h | h | h | h
        · exact hw1v h.symm
        · exact hw2v h.symm
        · exact hw3v h.symm
        · exact hw4v h.symm
      · exact absurd h.mem_left hPv
      · exact absurd h.mem_right hPv
      · exact absurd h.mem_left hQv
      · exact absurd h.mem_right hQv
    · intro h
      rcases h with rfl | rfl | rfl | rfl
      · exact Or.inl ⟨rfl, Or.inl rfl⟩
      · exact Or.inl ⟨rfl, Or.inr (Or.inl rfl)⟩
      · exact Or.inl ⟨rfl, Or.inr (Or.inr (Or.inl rfl))⟩
      · exact Or.inl ⟨rfl, Or.inr (Or.inr (Or.inr rfl))⟩
  have hneighw1 : GH.neighbors w1 = {v, s1} := by
    ext y
    rw [FinGraph.mem_neighbors, hGHadj]
    simp only [Finset.mem_insert, Finset.mem_singleton]
    constructor
    · intro h
      rcases h with ⟨h1, -⟩ | ⟨h1, -⟩ | h | h | h | h
      · exact absurd h1 hw1v
      · exact Or.inl h1
      · exact Or.inr (AdjIn.succ_unique hPnodup hs1 h).symm
      · exfalso; exact AdjIn.not_pred_of_head hPhead hPnodup ⟨y, h⟩
      · exact absurd h.mem_left (hPQ w1 hw1P)
      · exact absurd h.mem_right (hPQ w1 hw1P)
    · intro h
      rcases h with rfl | rfl
      · exact Or.inr (Or.inl ⟨rfl, Or.inl rfl⟩)
      · exact Or.inr (Or.inr (Or.inl hs1))
  have hneighw3 : GH.neighbors w3 = {v, p3} := by
    ext y
    rw [FinGraph.mem_neighbors, hGHadj]
    simp only [Finset.mem_insert, Finset.mem_singleton]
    constructor
    · intro h
      rcases h with ⟨h1, -⟩ | ⟨h1, -⟩ | h | h | h | h
      · exact absurd h1 hw3v
      · exact Or.inl h1
      · exfalso; exact AdjIn.not_succ_of_last hPlast hPnodup ⟨y, h⟩
      · exact Or.inr (AdjIn.pred_unique hPnodup hp3 h).symm
      · exact absurd h.mem_left (hPQ w3 hw3P)
      · exact absurd h.mem_right (hPQ w3 hw3P)
    · intro h
      rcases h with rfl | rfl
      · exact Or.inr (Or.inl ⟨rfl, Or.inr (Or.inr (Or.inl rfl))⟩)
      · exact Or.inr (Or.inr (Or.inr (Or.inl hp3)))
  have hneighw2 : GH.neighbors w2 = {v, s2} := by
    ext y
    rw [FinGraph.mem_neighbors, hGHadj]
    simp only [Finset.mem_insert, Finset.mem_singleton]
    constructor
    · intro h
      rcases h with ⟨h1, -⟩ | ⟨h1, -⟩ | h | h | h | h
      · exact absurd h1 hw2v
      · exact Or.inl h1
      · exact absurd h.mem_left (hQP w2 hw2Q)
      · exact absurd h.mem_right (hQP w2 hw2Q)
      · exact Or.inr (AdjIn.succ_unique hQnodup hs2 h).symm
      · exfalso; exact AdjIn.not_pred_of_head hQhead hQnodup ⟨y, h⟩
    · intro h
      rcases h with rfl | rfl
      · exact Or.inr (Or.inl ⟨rfl, Or.inr (Or.inl rfl)⟩)
      · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl hs2))))
  have hneighw4 : GH.neighbors w4 = {v, p4} := by
    ext y
    rw [FinGraph.mem_neighbors, hGHadj]
    simp only [Finset.mem_insert, Finset.mem_singleton]
    constructor
    · intro h
      rcases h with ⟨h1, -⟩ | ⟨h1, -⟩ | h | h | h | h
      · exact absurd h1 hw4v
      · exact Or.inl h1
      · exact absurd h.mem_left (hQP w4 hw4Q)
      · exact absurd h.mem_right (hQP w4 hw4Q)
      · exfalso; exact AdjIn.not_succ_of_last hQlast hQnodup ⟨y, h⟩
      · exact Or.inr (AdjIn.pred_unique hQnodup hp4 h).symm
    · intro h
      rcases h with rfl | rfl
      · exact Or.inr (Or.inl ⟨rfl, Or.inr (Or.inr (Or.inr rfl))⟩)
      · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr hp4))))
  have hneighPmid : ∀ x ∈ P, x ≠ w1 → x ≠ w3 →
      ∃ a b, GH.neighbors x = {a, b} ∧ a ≠ b := by
    intro x hxP hx1 hx3
    obtain ⟨sx, hsx⟩ : ∃ y, AdjIn P x y := by
      rcases AdjIn.succ_exists hxP with h | h
      · exact h
      · exfalso; rw [hPlast] at h; exact hx3 (Option.some.inj h).symm
    obtain ⟨px, hpx⟩ : ∃ y, AdjIn P y x := by
      rcases AdjIn.pred_exists hxP with h | h
      · exact h
      · exfalso; rw [hPhead] at h; exact hx1 (Option.some.inj h).symm
    refine ⟨px, sx, ?_, AdjIn.pred_ne_succ hPnodup hpx hsx⟩
    ext y
    rw [FinGraph.mem_neighbors, hGHadj]
    simp only [Finset.mem_insert, Finset.mem_singleton]
    constructor
    · intro h
      rcases h with ⟨h1, -⟩ | ⟨h1, h2⟩ | h | h | h | h
      · exfalso; rw [h1] at hxP; exact hPv hxP
      · exfalso
        rcases h2 with h | h | h | h
        · exact hx1 h
        · rw [h] at hxP; exact hPQ w2 hxP hw2Q
        · exact hx3 h
        · rw [h] at hxP; exact hPQ w4 hxP hw4Q
      · exact Or.inr (AdjIn.succ_unique hPnodup hsx h).symm
      · exact Or.inl (AdjIn.pred_unique hPnodup hpx h).symm
      · exact absurd h.mem_left (hPQ x hxP)
      · exact absurd h.mem_right (hPQ x hxP)
    · intro h
      rcases h with rfl | rfl
      · exact Or.inr (Or.inr (Or.inr (Or.inl hpx)))
      · exact Or.inr (Or.inr (Or.inl hsx))
  have hneighQmid : ∀ x ∈ Q, x ≠ w2 → x ≠ w4 →
      ∃ a b, GH.neighbors x = {a, b} ∧ a ≠ b := by
    intro x hxQ hx2 hx4
    obtain ⟨sx, hsx⟩ : ∃ y, AdjIn Q x y := by
      rcases AdjIn.succ_exists hxQ with h | h
      · exact h
      · exfalso; rw [hQlast] at h; exact hx4 (Option.some.inj h).symm
    obtain ⟨px, hpx⟩ : ∃ y, AdjIn Q y x := by
      rcases AdjIn.pred_exists hxQ with h | h
      · exact h
      · exfalso; rw [hQhead] at h; exact hx2 (Option.some.inj h).symm
    refine ⟨px, sx, ?_, AdjIn.pred_ne_succ hQnodup hpx hsx⟩
    ext y
    rw [FinGraph.mem_neighbors, hGHadj]
    simp only [Finset.mem_insert, Finset.mem_singleton]
    constructor
    · intro h
      rcases h with ⟨h1, -⟩ | ⟨h1, h2⟩ | h | h | h | h
      · exfalso; rw [h1] at hxQ; exact hQv hxQ
      · exfalso
        rcases h2 with h | h | h | h
        · rw [h] at hxQ; exact hQP w1 hxQ hw1P
        · exact hx2 h
        · rw [h] at hxQ; exact hQP w3 hxQ hw3P
        · exact hx4 h
      · exact absurd h.mem_left (hQP x hxQ)
      · exact absurd h.mem_right (hQP x hxQ)
      · exact Or.inr (AdjIn.succ_unique hQnodup hsx h).symm
      · exact Or.inl (AdjIn.pred_unique hQnodup hpx h).symm
    · intro h
      rcases h with rfl | rfl
      · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr hpx))))
      · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl hsx))))
  have hfibP : ∀ x ∈ P, (GH.neighbors x).card = 2 := by
    intro x hxP
    by_cases hx1 : x = w1
    · have h2 := hneighw1
      rw [← hx1] at h2
      rw [h2]
      apply Finset.card_pair
      intro hh; rw [← hh] at hs1; exact hPv hs1.mem_right
    by_cases hx3 : x = w3
    · have h2 := hneighw3
      rw [← hx3] at h2
      rw [h2]
      apply Finset.card_pair
      intro hh; rw [← hh] at hp3; exact hPv hp3.mem_left
    · obtain ⟨a, b, hab, hne⟩ := hneighPmid x hxP hx1 hx3
      rw [hab]
      exact Finset.card_pair hne
  have hfibQ : ∀ x ∈ Q, (GH.neighbors x).card = 2 := by
    intro x hxQ
    by_cases hx2 : x = w2
    · have h2 := hneighw2
      rw [← hx2] at h2
      rw [h2]
      apply Finset.card_pair
      intro hh; rw [← hh] at hs2; exact hQv hs2.mem_right
    by_cases hx4 : x = w4
    · have h2 := hneighw4
      rw [← hx4] at h2
      rw [h2]
      apply Finset.card_pair
      intro hh; rw [← hh] at hp4; exact hQv hp4.mem_left
    · obtain ⟨a, b, hab, hne⟩ := hneighQmid x hxQ hx2 hx4
      rw [hab]
      exact Finset.card_pair hne
  -- Support: a vertex carries an `H`-edge iff it is `v` or on a chain.
  have hsupp : ∀ x, (∃ y, GH.Adj x y) ↔ x = v ∨ x ∈ P ∨ x ∈ Q := by
    intro x
    constructor
    · rintro ⟨y, hy⟩
      rw [hGHadj] at hy
      rcases hy with ⟨rfl, -⟩ | ⟨-, h2⟩ | h | h | h | h
      · exact Or.inl rfl
      · rcases h2 with rfl | rfl | rfl | rfl
        · exact Or.inr (Or.inl hw1P)
        · exact Or.inr (Or.inr hw2Q)
        · exact Or.inr (Or.inl hw3P)
        · exact Or.inr (Or.inr hw4Q)
      · exact Or.inr (Or.inl h.mem_left)
      · exact Or.inr (Or.inl h.mem_right)
      · exact Or.inr (Or.inr h.mem_left)
      · exact Or.inr (Or.inr h.mem_right)
    · intro h
      rcases h with h | hxP | hxQ
      · rw [h]
        exact ⟨w1, (hGHadj v w1).mpr (Or.inl ⟨rfl, Or.inl rfl⟩)⟩
      · rcases AdjIn.succ_exists hxP with h | h
        · obtain ⟨y, hy⟩ := h
          exact ⟨y, (hGHadj x y).mpr (Or.inr (Or.inr (Or.inl hy)))⟩
        · rcases AdjIn.pred_exists hxP with h2 | h2
          · obtain ⟨y, hy⟩ := h2
            exact ⟨y, (hGHadj x y).mpr (Or.inr (Or.inr (Or.inr (Or.inl hy))))⟩
          · exfalso
            have e1 : x = w1 := Option.some.inj (h2.symm.trans hPhead)
            have e2 : x = w3 := Option.some.inj (h.symm.trans hPlast)
            exact hw13 (e1.symm.trans e2)
      · rcases AdjIn.succ_exists hxQ with h | h
        · obtain ⟨y, hy⟩ := h
          exact ⟨y, (hGHadj x y).mpr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl hy)))))⟩
        · rcases AdjIn.pred_exists hxQ with h2 | h2
          · obtain ⟨y, hy⟩ := h2
            exact ⟨y, (hGHadj x y).mpr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr hy)))))⟩
          · exfalso
            have e1 : x = w2 := Option.some.inj (h2.symm.trans hQhead)
            have e2 : x = w4 := Option.some.inj (h.symm.trans hQlast)
            exact hw24 (e1.symm.trans e2)
  have hvnin : v ∉ P.toFinset ∪ Q.toFinset := by
    simp only [Finset.mem_union, List.mem_toFinset, not_or]
    exact ⟨hPv, hQv⟩
  have hdisj : Disjoint P.toFinset Q.toFinset :=
    Finset.disjoint_left.mpr (fun x hx1 hx2 =>
      hPQ x (List.mem_toFinset.mp hx1) (List.mem_toFinset.mp hx2))
  have hstar : starCount GH = P.length + Q.length + 1 := by
    classical
    have hset : (Finset.univ.filter (fun x => ¬ (∀ y, ¬ GH.Adj x y))) =
        insert v (P.toFinset ∪ Q.toFinset) := by
      ext x
      simp only [Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_insert,
        Finset.mem_union, List.mem_toFinset]
      constructor
      · intro h
        have hex : ∃ y, GH.Adj x y := by
          by_contra hcon
          push_neg at hcon
          exact h hcon
        exact (hsupp x).mp hex
      · intro h
        obtain ⟨y, hy⟩ := (hsupp x).mpr h
        exact fun hall => hall y hy
    unfold starCount
    rw [hset, Finset.card_insert_of_notMem hvnin,
      Finset.card_union_of_disjoint hdisj, List.toFinset_card_of_nodup hPnodup,
      List.toFinset_card_of_nodup hQnodup]
  have hdart : Fintype.card (Dart GH) = 2 * (P.length + Q.length + 2) := by
    have hsum : Fintype.card (Dart GH) = ∑ x, (GH.neighbors x).card := by
      rw [← Finset.card_univ,
        Finset.card_eq_sum_card_fiberwise (fun d _ => Finset.mem_univ (d.1.1))]
      exact Finset.sum_congr rfl (fun x _ => dartFiber_card GH x)
    have hsuppF : ∀ x ∉ insert v (P.toFinset ∪ Q.toFinset),
        (GH.neighbors x).card = 0 := by
      intro x hx
      simp only [Finset.mem_insert, Finset.mem_union, List.mem_toFinset,
        not_or] at hx
      have hempty : GH.neighbors x = ∅ := by
        ext y
        simp only [Finset.notMem_empty, iff_false]
        intro hy
        have h3 := (hsupp x).mp ⟨y, (FinGraph.mem_neighbors).mp hy⟩
        rcases h3 with h | h | h
        · exact hx.1 h
        · exact hx.2.1 h
        · exact hx.2.2 h
      rw [hempty]; exact Finset.card_empty
    have hsumEq : ∑ x, (GH.neighbors x).card =
        ∑ x ∈ insert v (P.toFinset ∪ Q.toFinset), (GH.neighbors x).card :=
      (Finset.sum_subset (Finset.subset_univ _) (fun x _ hx => hsuppF x hx)).symm
    have hsumP : ∑ x ∈ P.toFinset, (GH.neighbors x).card = 2 * P.length := by
      have h1 : ∑ x ∈ P.toFinset, (GH.neighbors x).card =
          ∑ x ∈ P.toFinset, 2 :=
        Finset.sum_congr rfl (fun x hx => hfibP x (List.mem_toFinset.mp hx))
      rw [h1, Finset.sum_const, List.toFinset_card_of_nodup hPnodup, smul_eq_mul,
        mul_comm]
    have hsumQ : ∑ x ∈ Q.toFinset, (GH.neighbors x).card = 2 * Q.length := by
      have h1 : ∑ x ∈ Q.toFinset, (GH.neighbors x).card =
          ∑ x ∈ Q.toFinset, 2 :=
        Finset.sum_congr rfl (fun x hx => hfibQ x (List.mem_toFinset.mp hx))
      rw [h1, Finset.sum_const, List.toFinset_card_of_nodup hQnodup, smul_eq_mul,
        mul_comm]
    have hcard4' : ({w1, w2, w3, w4} : Finset V).card = 4 := by
      have hnm1 : w1 ∉ ({w2, w3, w4} : Finset V) := by
        simp only [Finset.mem_insert, Finset.mem_singleton, not_or]
        exact ⟨hw12, hw13, hw14⟩
      have hnm2 : w2 ∉ ({w3, w4} : Finset V) := by
        simp only [Finset.mem_insert, Finset.mem_singleton, not_or]
        exact ⟨hw23, hw24⟩
      have hnm3 : w3 ∉ ({w4} : Finset V) := by
        simp only [Finset.mem_singleton]
        exact hw34
      rw [Finset.card_insert_of_notMem hnm1, Finset.card_insert_of_notMem hnm2,
        Finset.card_insert_of_notMem hnm3, Finset.card_singleton]
    have hv2 : (GH.neighbors v).card = 4 := by rw [hneighv]; exact hcard4'
    rw [hsum, hsumEq, Finset.sum_insert hvnin, Finset.sum_union hdisj, hv2,
      hsumP, hsumQ]
    ring
  -- Every support vertex walks to `v` along its chain and a spoke.
  have hwalkP : ∀ x ∈ P, VReach GH x v := by
    have hwalk3 : ∀ (n : ℕ) (l₁ : List V) (x : V) (l₂ : List V),
        l₂.length = n → P = l₁ ++ x :: l₂ → VReach GH x w3 := by
      intro n
      induction n with
      | zero =>
        intro l₁ x l₂ hlen hPeq
        cases l₂ with
        | cons y l₂' => simp only [List.length_cons] at hlen; omega
        | nil =>
          have hgl : P.getLast? = some x := by
            rw [hPeq]
            exact List.getLast?_append_of_ne_nil l₁ (by simp)
          rw [hPlast] at hgl
          have hxx : x = w3 := (Option.some.inj hgl).symm
          rw [hxx]
          exact VReach.refl _
      | succ n ih =>
        intro l₁ x l₂ hlen hPeq
        cases hl₂ : l₂ with
        | nil => rw [hl₂] at hlen; simp at hlen
        | cons y l₂' =>
          have hadj : AdjIn P x y := ⟨l₁, l₂', by rw [hPeq, hl₂]⟩
          have hstep : VReach GH x y := (VReach.refl x).step
            ((hGHadj x y).mpr (Or.inr (Or.inr (Or.inl hadj))))
          have hrest : VReach GH y w3 := ih (l₁ ++ [x]) y l₂'
            (by simp only [hl₂, List.length_cons] at hlen; omega)
            (by rw [hPeq, hl₂]; simp [List.append_assoc])
          exact hstep.trans hrest
    intro x hxP
    obtain ⟨l₁, l₂, hl, -⟩ := List.split_at_first P x hxP
    exact (hwalk3 l₂.length l₁ x l₂ rfl hl).trans
      ((VReach.refl w3).step ((hGHadj w3 v).mpr
        (Or.inr (Or.inl ⟨rfl, Or.inr (Or.inr (Or.inl rfl))⟩))))
  have hwalkQ : ∀ x ∈ Q, VReach GH x v := by
    have hwalk4 : ∀ (n : ℕ) (l₁ : List V) (x : V) (l₂ : List V),
        l₂.length = n → Q = l₁ ++ x :: l₂ → VReach GH x w4 := by
      intro n
      induction n with
      | zero =>
        intro l₁ x l₂ hlen hQeq
        cases l₂ with
        | cons y l₂' => simp only [List.length_cons] at hlen; omega
        | nil =>
          have hgl : Q.getLast? = some x := by
            rw [hQeq]
            exact List.getLast?_append_of_ne_nil l₁ (by simp)
          rw [hQlast] at hgl
          have hxx : x = w4 := (Option.some.inj hgl).symm
          rw [hxx]
          exact VReach.refl _
      | succ n ih =>
        intro l₁ x l₂ hlen hQeq
        cases hl₂ : l₂ with
        | nil => rw [hl₂] at hlen; simp at hlen
        | cons y l₂' =>
          have hadj : AdjIn Q x y := ⟨l₁, l₂', by rw [hQeq, hl₂]⟩
          have hstep : VReach GH x y := (VReach.refl x).step
            ((hGHadj x y).mpr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl hadj))))))
          have hrest : VReach GH y w4 := ih (l₁ ++ [x]) y l₂'
            (by simp only [hl₂, List.length_cons] at hlen; omega)
            (by rw [hQeq, hl₂]; simp [List.append_assoc])
          exact hstep.trans hrest
    intro x hxQ
    obtain ⟨l₁, l₂, hl, -⟩ := List.split_at_first Q x hxQ
    exact (hwalk4 l₂.length l₁ x l₂ rfl hl).trans
      ((VReach.refl w4).step ((hGHadj w4 v).mpr
        (Or.inr (Or.inl ⟨rfl, Or.inr (Or.inr (Or.inr rfl))⟩))))
  have hcomp : vertexCompCount GH = isoCount GH + 1 := by
    classical
    have himg : Finset.univ.image (compClassV GH) =
        insert (compClassV GH v)
          ((Finset.univ.filter (fun x => ∀ y, ¬ GH.Adj x y)).image
            (fun x => {x})) := by
      ext C
      constructor
      · intro hC
        obtain ⟨x, -, hxC⟩ := Finset.mem_image.mp hC
        by_cases hiso : ∀ y, ¬ GH.Adj x y
        · refine Finset.mem_insert_of_mem (Finset.mem_image.mpr
            ⟨x, Finset.mem_filter.mpr ⟨Finset.mem_univ x, hiso⟩, ?_⟩)
          rw [← hxC]
          ext z
          rw [mem_compClassV, Finset.mem_singleton]
          constructor
          · intro hz; rw [hz]; exact VReach.refl x
          · intro hz; exact (VReach.eq_of_isolated hz) hiso
        · have hreach : VReach GH x v := by
            have hex : ∃ y, GH.Adj x y := by
              by_contra hcon; push_neg at hcon; exact hiso hcon
            rcases (hsupp x).mp hex with h | hxP | hxQ
            · rw [h]; exact VReach.refl v
            · exact hwalkP x hxP
            · exact hwalkQ x hxQ
          refine Finset.mem_insert.mpr (Or.inl ?_)
          rw [← hxC]
          exact compClassV_eq_of_reach hreach
      · intro hC
        rcases Finset.mem_insert.mp hC with h | h
        · exact Finset.mem_image.mpr ⟨v, Finset.mem_univ v, h.symm⟩
        · obtain ⟨x, hx, hxC⟩ := Finset.mem_image.mp h
          refine Finset.mem_image.mpr ⟨x, Finset.mem_univ x, ?_⟩
          rw [← hxC]
          ext z
          rw [mem_compClassV, Finset.mem_singleton]
          have hiso : ∀ y, ¬ GH.Adj x y := (Finset.mem_filter.mp hx).2
          constructor
          · intro hz; exact (VReach.eq_of_isolated hz) hiso
          · intro hz; rw [hz]; exact VReach.refl x
    have hnin : compClassV GH v ∉
        (Finset.univ.filter (fun x => ∀ y, ¬ GH.Adj x y)).image
          (fun x => {x}) := by
      intro h
      obtain ⟨x, hx, hxC⟩ := Finset.mem_image.mp h
      have hiso : ∀ y, ¬ GH.Adj x y := (Finset.mem_filter.mp hx).2
      have h1 : v ∈ compClassV GH v := mem_compClassV.mpr (VReach.refl v)
      have h2 : w1 ∈ compClassV GH v := mem_compClassV.mpr
        ((VReach.refl v).step ((hGHadj v w1).mpr (Or.inl ⟨rfl, Or.inl rfl⟩)))
      have hxC' : compClassV GH v = {x} := hxC.symm
      rw [hxC'] at h1 h2
      simp only [Finset.mem_singleton] at h1 h2
      exact hw1v (h2.trans h1.symm)
    have hinj : Set.InjOn (fun x : V => ({x} : Finset V))
        (Finset.univ.filter (fun x => ∀ y, ¬ GH.Adj x y)) := by
      intro a _ b _ hab
      exact Finset.singleton_inj.mp hab
    unfold vertexCompCount isoCount
    rw [himg, Finset.card_insert_of_notMem hnin,
      Finset.card_image_of_injOn hinj]
  have hcompStar : compStar GH = 1 := by
    unfold compStar
    rw [hcomp]
    push_cast
    ring
  -- The face trace in `H`: every dart lies on a single face.
  set φ : Equiv.Perm (Dart GH) := facePerm RH with hφdef
  set d0 : Dart GH := ⟨(v, w1), (hGHadj v w1).mpr (Or.inl ⟨rfl, Or.inl rfl⟩)⟩ with hd0def
  have hφstep : ∀ e : Dart GH, φ e = RH.rot (edgeFlip GH e) := by
    intro e
    rfl
  -- Rotation at a two-dart fibre swaps the two darts.
  have hrot2 : ∀ (x a b : V) (e e' : Dart GH), GH.neighbors x = {a, b} →
      a ≠ b → e.1 = (x, a) → e'.1 = (x, b) → RH.rot e = e' := by
    intro x a b e e' hneigh hab he he'
    apply rot_eq_of_fibre_pair RH (x := x) (d := e) (d' := e')
    · rw [he]
    · rw [he']
    · intro hcon
      rw [hcon, he'] at he
      have hthis : (x, b) = (x, a) := he
      exact hab ((Prod.mk.injEq .. |>.mp hthis).2).symm
    · intro z hz
      have hz2 : z.1.2 ∈ GH.neighbors x := by
        rw [FinGraph.mem_neighbors]
        have h2 := z.2
        rwa [hz] at h2
      rw [hneigh] at hz2
      simp only [Finset.mem_insert, Finset.mem_singleton] at hz2
      rcases hz2 with h | h
      · left
        apply Subtype.ext
        rw [he]
        exact Prod.ext hz h
      · right
        apply Subtype.ext
        rw [he']
        exact Prod.ext hz h
  -- Neighbourhoods at chain vertices with named predecessor/successor.
  have hneighP : ∀ (x px sx : V), AdjIn P px x → AdjIn P x sx →
      GH.neighbors x = {px, sx} := by
    intro x px sx hpx hsx
    ext y
    rw [FinGraph.mem_neighbors, hGHadj]
    simp only [Finset.mem_insert, Finset.mem_singleton]
    constructor
    · intro h
      rcases h with ⟨h1, -⟩ | ⟨h1, h2⟩ | h | h | h | h
      · exfalso; rw [h1] at hpx; exact hPv hpx.mem_right
      · exfalso
        rcases h2 with h | h | h | h
        · rw [h] at hpx; exact AdjIn.not_pred_of_head hPhead hPnodup ⟨px, hpx⟩
        · rw [h] at hsx; exact hPQ w2 hsx.mem_left hw2Q
        · rw [h] at hsx; exact AdjIn.not_succ_of_last hPlast hPnodup ⟨sx, hsx⟩
        · rw [h] at hsx; exact hPQ w4 hsx.mem_left hw4Q
      · exact Or.inr (AdjIn.succ_unique hPnodup hsx h).symm
      · exact Or.inl (AdjIn.pred_unique hPnodup hpx h).symm
      · exact absurd h.mem_left (hPQ x hpx.mem_right)
      · exact absurd h.mem_right (hPQ x hpx.mem_right)
    · intro h
      rcases h with rfl | rfl
      · exact Or.inr (Or.inr (Or.inr (Or.inl hpx)))
      · exact Or.inr (Or.inr (Or.inl hsx))
  have hneighQ : ∀ (x px sx : V), AdjIn Q px x → AdjIn Q x sx →
      GH.neighbors x = {px, sx} := by
    intro x px sx hpx hsx
    ext y
    rw [FinGraph.mem_neighbors, hGHadj]
    simp only [Finset.mem_insert, Finset.mem_singleton]
    constructor
    · intro h
      rcases h with ⟨h1, -⟩ | ⟨h1, h2⟩ | h | h | h | h
      · exfalso; rw [h1] at hpx; exact hQv hpx.mem_right
      · exfalso
        rcases h2 with h | h | h | h
        · rw [h] at hpx; exact hQP w1 hpx.mem_right hw1P
        · rw [h] at hpx; exact AdjIn.not_pred_of_head hQhead hQnodup ⟨px, hpx⟩
        · rw [h] at hsx; exact hQP w3 hsx.mem_left hw3P
        · rw [h] at hsx; exact AdjIn.not_succ_of_last hQlast hQnodup ⟨sx, hsx⟩
      · exact absurd h.mem_left (hQP x hpx.mem_right)
      · exact absurd h.mem_right (hQP x hpx.mem_right)
      · exact Or.inr (AdjIn.succ_unique hQnodup hsx h).symm
      · exact Or.inl (AdjIn.pred_unique hQnodup hpx h).symm
    · intro h
      rcases h with rfl | rfl
      · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr hpx))))
      · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl hsx))))
  -- The rotation at `v` in `H` is the ambient rotation of the
  -- `S`-subsystem: the fibre at `v` is untouched by the second cut.
  have hrotV : ∀ (e : Dart GH) (i : V) (hi : i ∈ neighborsIn G S v),
      e.1 = (v, i) →
      (RH.rot e).1 = (RS.rot ⟨(v, i), (hGSadj v i).mpr
        ⟨((mem_neighborsIn G).mp hi).2, hv, ((mem_neighborsIn G).mp hi).1⟩⟩).1 := by
    intro e i hi he
    have hunto : ∀ z : Dart GS, z.1.1 = v → ∀ p ∈ edgeList GS EH,
        z.1 ≠ p ∧ z.1 ≠ (p.2, p.1) := by
      intro z hz p hp
      have hpm := (mem_edgeList).mp hp
      have hzi : z.1.2 ∈ neighborsIn G S v := hmem z hz
      rw [hfin] at hzi
      simp only [Finset.mem_insert, Finset.mem_singleton] at hzi
      constructor
      · intro hcon
        have hEH : EH v z.1.2 := Or.inl ⟨rfl, hzi⟩
        have hp1 : p.1 = v := (congrArg Prod.fst hcon).symm.trans hz
        have hp2 : p.2 = z.1.2 := (congrArg Prod.snd hcon).symm
        rw [← hp1, ← hp2] at hEH
        exact hpm.1.2 hEH
      · intro hcon
        have hEH : EH z.1.2 v := Or.inr (Or.inl ⟨rfl, hzi⟩)
        have hp2 : p.2 = v := (congrArg Prod.fst hcon).symm.trans hz
        have hp1 : p.1 = z.1.2 := (congrArg Prod.snd hcon).symm
        rw [← hp1, ← hp2] at hEH
        exact hpm.1.2 hEH
    have hmain := dartInclList_delRotList_rot_of_untouched RS (edgeList GS EH)
      edgeList_ne v hunto e (by rw [he])
    have hinc : dartInclList e = ⟨(v, i), (hGSadj v i).mpr
        ⟨((mem_neighborsIn G).mp hi).2, hv, ((mem_neighborsIn G).mp hi).1⟩⟩ :=
      Subtype.ext (by rw [dartInclList_val, he])
    rw [hinc] at hmain
    have hval := congrArg Subtype.val hmain
    rwa [dartInclList_val] at hval
  -- One face-step at a spoke: `φ (i → v) = (v → j)` when the ambient
  -- rotation sends the spoke `(v, i)` to a dart with head `j`.
  have hstepV : ∀ (e e' : Dart GH) (i j : V) (hi : i ∈ neighborsIn G S v),
      e.1 = (i, v) → e'.1 = (v, j) →
      (RS.rot ⟨(v, i), (hGSadj v i).mpr
        ⟨((mem_neighborsIn G).mp hi).2, hv, ((mem_neighborsIn G).mp hi).1⟩⟩).1 =
        (v, j) →
      φ e = e' := by
    intro e e' i j hi he he' hrot
    apply Subtype.ext
    show (φ e).1 = e'.1
    rw [hφstep, he']
    have hflip : (edgeFlip GH e).1 = (v, i) := by
      have h1 : (edgeFlip GH e).1 = (e.1.2, e.1.1) := rfl
      rw [h1]
      exact Prod.ext (congrArg Prod.snd he) (congrArg Prod.fst he)
    have h2 := hrotV (edgeFlip GH e) i hi hflip
    rw [h2, hrot]
  -- Segment A: the forward darts of `P` are on the face of `d0`.
  have hsegA : ∀ (n : ℕ) (l₁ : List V) (x y : V) (l₂ : List V),
      l₁.length = n → P = l₁ ++ x :: y :: l₂ →
      ∀ e : Dart GH, e.1 = (x, y) → ∃ k : ℕ, (φ ^ k) d0 = e := by
    intro n
    induction n with
    | zero =>
      intro l₁ x y l₂ hlen hPeq e he
      have hl₁ : l₁ = [] := by
        cases l₁ with
        | nil => rfl
        | cons a l₁' => simp at hlen
      subst hl₁
      simp only [List.nil_append] at hPeq
      have hx1 : x = w1 := by
        have h2 : P.head? = some x := by rw [hPeq]; rfl
        rw [hPhead] at h2
        exact (Option.some.inj h2).symm
      have hy : y = s1 := by
        have hadj : AdjIn P x y := ⟨[], l₂, hPeq⟩
        rw [hx1] at hadj
        exact (AdjIn.succ_unique hPnodup hs1 hadj).symm
      refine ⟨1, ?_⟩
      rw [pow_one, hφstep]
      apply hrot2 w1 v s1 (edgeFlip GH d0) e hneighw1
      · intro hh; rw [← hh] at hs1; exact hPv hs1.mem_right
      · have h1 : (edgeFlip GH d0).1 = (d0.1.2, d0.1.1) := rfl
        rw [h1]
      · rw [he, hx1, hy]
    | succ n ih =>
      intro l₁ x y l₂ hlen hPeq e he
      have hl₁ne : l₁ ≠ [] := by
        rintro rfl
        simp at hlen
      obtain ⟨l₁', u, hl₁'⟩ := List.exists_append_singleton hl₁ne
      have hlen' : l₁'.length = n := by
        rw [hl₁'] at hlen
        simp only [List.length_append, List.length_singleton] at hlen
        omega
      have hPeq' : P = l₁' ++ u :: x :: (y :: l₂) := by
        rw [hPeq, hl₁']; simp [List.append_assoc]
      have hadjux : AdjIn P u x := ⟨l₁', y :: l₂, hPeq'⟩
      have hadjxy : AdjIn P x y := ⟨l₁' ++ [u], l₂, by
        rw [hPeq, hl₁']⟩
      set e₁ : Dart GH := ⟨(u, x), (hGHadj u x).mpr
        (Or.inr (Or.inr (Or.inl hadjux)))⟩ with he₁def
      obtain ⟨k, hk⟩ := ih l₁' u x (y :: l₂) hlen' hPeq' e₁ rfl
      refine ⟨k + 1, ?_⟩
      have hstep : φ e₁ = e := by
        rw [hφstep]
        apply hrot2 x u y (edgeFlip GH e₁) e
          (hneighP x u y hadjux hadjxy)
        · exact AdjIn.pred_ne_succ hPnodup hadjux hadjxy
        · have h1 : (edgeFlip GH e₁).1 = (e₁.1.2, e₁.1.1) := rfl
          rw [h1]
        · exact he
      rw [pow_succ', Equiv.Perm.mul_apply, hk, hstep]
  -- Entry: the dart `(w3, v)` and then `(v, w4)` are on the face.
  have hE_w3v : ∀ e : Dart GH, e.1 = (w3, v) → ∃ k : ℕ, (φ ^ k) d0 = e := by
    intro e he
    obtain ⟨l₁, l₂, hdec⟩ := hp3
    have hp3c : AdjIn P p3 w3 := ⟨l₁, l₂, hdec⟩
    set e₁ : Dart GH := ⟨(p3, w3), (hGHadj p3 w3).mpr
      (Or.inr (Or.inr (Or.inl hp3c)))⟩ with he₁def
    obtain ⟨k, hk⟩ := hsegA l₁.length l₁ p3 w3 l₂ rfl hdec e₁ rfl
    refine ⟨k + 1, ?_⟩
    have hstep : φ e₁ = e := by
      rw [hφstep]
      apply hrot2 w3 p3 v (edgeFlip GH e₁) e
      · rw [Finset.pair_comm]; exact hneighw3
      · intro hh; rw [hh] at hp3c; exact hPv hp3c.mem_left
      · have h1 : (edgeFlip GH e₁).1 = (e₁.1.2, e₁.1.1) := rfl
        rw [h1]
      · exact he
    rw [pow_succ', Equiv.Perm.mul_apply, hk, hstep]
  have hE_vw4 : ∀ e : Dart GH, e.1 = (v, w4) → ∃ k : ℕ, (φ ^ k) d0 = e := by
    intro e he
    obtain ⟨k, hk⟩ := hE_w3v ⟨(w3, v), (hGHadj w3 v).mpr
      (Or.inr (Or.inl ⟨rfl, Or.inr (Or.inr (Or.inl rfl))⟩))⟩ rfl
    refine ⟨k + 1, ?_⟩
    have hstep : φ ⟨(w3, v), (hGHadj w3 v).mpr
        (Or.inr (Or.inl ⟨rfl, Or.inr (Or.inr (Or.inl rfl))⟩))⟩ = e := by
      apply hstepV _ e w3 w4 hw3 rfl he
      have hd3eq : (⟨(v, w3), (hGSadj v w3).mpr
          ⟨((mem_neighborsIn G).mp hw3).2, hv, ((mem_neighborsIn G).mp hw3).1⟩⟩ :
          Dart GS) = d3 := Subtype.ext (Prod.ext ht3.symm rfl)
      rw [hd3eq]
      exact Prod.ext ht4 rfl
    rw [pow_succ', Equiv.Perm.mul_apply, hk, hstep]
  -- Segment B_Q: the backward darts of `Q` are on the face.
  have hsegBQ : ∀ (n : ℕ) (l₁ : List V) (x y : V) (l₂ : List V),
      l₂.length = n → Q = l₁ ++ y :: x :: l₂ →
      ∀ e : Dart GH, e.1 = (x, y) → ∃ k : ℕ, (φ ^ k) d0 = e := by
    intro n
    induction n with
    | zero =>
      intro l₁ x y l₂ hlen hQeq e he
      have hl₂ : l₂ = [] := by
        cases l₂ with
        | nil => rfl
        | cons a l₂' => simp at hlen
      subst hl₂
      have hx4 : x = w4 := by
        have hgl : Q.getLast? = some x := by
          rw [hQeq]
          exact List.getLast?_append_of_ne_nil l₁ (by simp)
        rw [hQlast] at hgl
        exact (Option.some.inj hgl).symm
      have hy : y = p4 := by
        have hadj : AdjIn Q y x := ⟨l₁, [], hQeq⟩
        rw [hx4] at hadj
        exact (AdjIn.pred_unique hQnodup hp4 hadj).symm
      set e₀ : Dart GH := ⟨(v, w4), (hGHadj v w4).mpr
        (Or.inl ⟨rfl, Or.inr (Or.inr (Or.inr rfl))⟩)⟩ with he₀def
      obtain ⟨k, hk⟩ := hE_vw4 e₀ rfl
      refine ⟨k + 1, ?_⟩
      have hstep : φ e₀ = e := by
        rw [hφstep]
        apply hrot2 w4 v p4 (edgeFlip GH e₀) e hneighw4
        · intro hh; rw [← hh] at hp4; exact hQv hp4.mem_left
        · have h1 : (edgeFlip GH e₀).1 = (e₀.1.2, e₀.1.1) := rfl
          rw [h1]
        · rw [he, hx4, hy]
      rw [pow_succ', Equiv.Perm.mul_apply, hk, hstep]
    | succ n ih =>
      intro l₁ x y l₂ hlen hQeq e he
      cases hl₂ : l₂ with
      | nil => rw [hl₂] at hlen; simp at hlen
      | cons z l₂' =>
        have hlen' : l₂'.length = n := by
          simp only [hl₂, List.length_cons] at hlen; omega
        have hQeq' : Q = (l₁ ++ [y]) ++ x :: z :: l₂' := by
          rw [hQeq, hl₂]; simp [List.append_assoc]
        have hadj1 : AdjIn Q y x := ⟨l₁, z :: l₂', by rw [hQeq, hl₂]⟩
        have hadj2 : AdjIn Q x z := ⟨l₁ ++ [y], l₂', hQeq'⟩
        set e₁ : Dart GH := ⟨(z, x), (hGHadj z x).mpr
          (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr hadj2)))))⟩ with he₁def
        obtain ⟨k, hk⟩ := ih (l₁ ++ [y]) z x l₂' hlen' hQeq' e₁ rfl
        refine ⟨k + 1, ?_⟩
        have hstep : φ e₁ = e := by
          rw [hφstep]
          apply hrot2 x z y (edgeFlip GH e₁) e
          · rw [Finset.pair_comm]; exact hneighQ x y z hadj1 hadj2
          · exact (AdjIn.pred_ne_succ hQnodup hadj1 hadj2).symm
          · have h1 : (edgeFlip GH e₁).1 = (e₁.1.2, e₁.1.1) := rfl
            rw [h1]
          · exact he
        rw [pow_succ', Equiv.Perm.mul_apply, hk, hstep]
  -- Entry: the dart `(w2, v)`, then `(v, w3)`, are on the face.
  have hE_w2v : ∀ e : Dart GH, e.1 = (w2, v) → ∃ k : ℕ, (φ ^ k) d0 = e := by
    intro e he
    obtain ⟨l₁, l₂, hdec⟩ := hs2
    have hs2c : AdjIn Q w2 s2 := ⟨l₁, l₂, hdec⟩
    set e₁ : Dart GH := ⟨(s2, w2), (hGHadj s2 w2).mpr
      (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr hs2c)))))⟩ with he₁def
    obtain ⟨k, hk⟩ := hsegBQ l₂.length (l₁) s2 w2 l₂ rfl
      hdec e₁ rfl
    refine ⟨k + 1, ?_⟩
    have hstep : φ e₁ = e := by
      rw [hφstep]
      apply hrot2 w2 s2 v (edgeFlip GH e₁) e
      · rw [Finset.pair_comm]; exact hneighw2
      · intro hh; have hmem : s2 ∈ Q := hs2c.mem_right
        rw [hh] at hmem; exact hQv hmem
      · have h1 : (edgeFlip GH e₁).1 = (e₁.1.2, e₁.1.1) := rfl
        rw [h1]
      · exact he
    rw [pow_succ', Equiv.Perm.mul_apply, hk, hstep]
  have hE_vw3 : ∀ e : Dart GH, e.1 = (v, w3) → ∃ k : ℕ, (φ ^ k) d0 = e := by
    intro e he
    obtain ⟨k, hk⟩ := hE_w2v ⟨(w2, v), (hGHadj w2 v).mpr
      (Or.inr (Or.inl ⟨rfl, Or.inr (Or.inl rfl)⟩))⟩ rfl
    refine ⟨k + 1, ?_⟩
    have hstep : φ ⟨(w2, v), (hGHadj w2 v).mpr
        (Or.inr (Or.inl ⟨rfl, Or.inr (Or.inl rfl)⟩))⟩ = e := by
      apply hstepV _ e w2 w3 hw2 rfl he
      have hd2eq : (⟨(v, w2), (hGSadj v w2).mpr
          ⟨((mem_neighborsIn G).mp hw2).2, hv, ((mem_neighborsIn G).mp hw2).1⟩⟩ :
          Dart GS) = d2 := Subtype.ext (Prod.ext ht2.symm rfl)
      rw [hd2eq]
      exact Prod.ext ht3 rfl
    rw [pow_succ', Equiv.Perm.mul_apply, hk, hstep]
  -- Segment B: the backward darts of `P` are on the face.
  have hsegB : ∀ (n : ℕ) (l₁ : List V) (x y : V) (l₂ : List V),
      l₂.length = n → P = l₁ ++ y :: x :: l₂ →
      ∀ e : Dart GH, e.1 = (x, y) → ∃ k : ℕ, (φ ^ k) d0 = e := by
    intro n
    induction n with
    | zero =>
      intro l₁ x y l₂ hlen hPeq e he
      have hl₂ : l₂ = [] := by
        cases l₂ with
        | nil => rfl
        | cons a l₂' => simp at hlen
      subst hl₂
      have hx3 : x = w3 := by
        have hgl : P.getLast? = some x := by
          rw [hPeq]
          exact List.getLast?_append_of_ne_nil l₁ (by simp)
        rw [hPlast] at hgl
        exact (Option.some.inj hgl).symm
      have hy : y = p3 := by
        have hadj : AdjIn P y x := ⟨l₁, [], hPeq⟩
        rw [hx3] at hadj
        exact (AdjIn.pred_unique hPnodup hp3 hadj).symm
      set e₀ : Dart GH := ⟨(v, w3), (hGHadj v w3).mpr
        (Or.inl ⟨rfl, Or.inr (Or.inr (Or.inl rfl))⟩)⟩ with he₀def
      obtain ⟨k, hk⟩ := hE_vw3 e₀ rfl
      refine ⟨k + 1, ?_⟩
      have hstep : φ e₀ = e := by
        rw [hφstep]
        apply hrot2 w3 v p3 (edgeFlip GH e₀) e hneighw3
        · intro hh; rw [← hh] at hp3; exact hPv hp3.mem_left
        · have h1 : (edgeFlip GH e₀).1 = (e₀.1.2, e₀.1.1) := rfl
          rw [h1]
        · rw [he, hx3, hy]
      rw [pow_succ', Equiv.Perm.mul_apply, hk, hstep]
    | succ n ih =>
      intro l₁ x y l₂ hlen hPeq e he
      cases hl₂ : l₂ with
      | nil => rw [hl₂] at hlen; simp at hlen
      | cons z l₂' =>
        have hlen' : l₂'.length = n := by
          simp only [hl₂, List.length_cons] at hlen; omega
        have hPeq' : P = (l₁ ++ [y]) ++ x :: z :: l₂' := by
          rw [hPeq, hl₂]; simp [List.append_assoc]
        have hadj1 : AdjIn P y x := ⟨l₁, z :: l₂', by rw [hPeq, hl₂]⟩
        have hadj2 : AdjIn P x z := ⟨l₁ ++ [y], l₂', hPeq'⟩
        set e₁ : Dart GH := ⟨(z, x), (hGHadj z x).mpr
          (Or.inr (Or.inr (Or.inr (Or.inl hadj2))))⟩ with he₁def
        obtain ⟨k, hk⟩ := ih (l₁ ++ [y]) z x l₂' hlen' hPeq' e₁ rfl
        refine ⟨k + 1, ?_⟩
        have hstep : φ e₁ = e := by
          rw [hφstep]
          apply hrot2 x z y (edgeFlip GH e₁) e
          · rw [Finset.pair_comm]; exact hneighP x y z hadj1 hadj2
          · exact (AdjIn.pred_ne_succ hPnodup hadj1 hadj2).symm
          · have h1 : (edgeFlip GH e₁).1 = (e₁.1.2, e₁.1.1) := rfl
            rw [h1]
          · exact he
        rw [pow_succ', Equiv.Perm.mul_apply, hk, hstep]
  -- Entry: the dart `(w1, v)`, then `(v, w2)`, are on the face.
  have hE_w1v : ∀ e : Dart GH, e.1 = (w1, v) → ∃ k : ℕ, (φ ^ k) d0 = e := by
    intro e he
    obtain ⟨l₁, l₂, hdec⟩ := hs1
    have hs1c : AdjIn P w1 s1 := ⟨l₁, l₂, hdec⟩
    set e₁ : Dart GH := ⟨(s1, w1), (hGHadj s1 w1).mpr
      (Or.inr (Or.inr (Or.inr (Or.inl hs1c))))⟩ with he₁def
    obtain ⟨k, hk⟩ := hsegB l₂.length l₁ s1 w1 l₂ rfl
      hdec e₁ rfl
    refine ⟨k + 1, ?_⟩
    have hstep : φ e₁ = e := by
      rw [hφstep]
      apply hrot2 w1 s1 v (edgeFlip GH e₁) e
      · rw [Finset.pair_comm]; exact hneighw1
      · intro hh; have hmem : s1 ∈ P := hs1c.mem_right
        rw [hh] at hmem; exact hPv hmem
      · have h1 : (edgeFlip GH e₁).1 = (e₁.1.2, e₁.1.1) := rfl
        rw [h1]
      · exact he
    rw [pow_succ', Equiv.Perm.mul_apply, hk, hstep]
  have hE_vw2 : ∀ e : Dart GH, e.1 = (v, w2) → ∃ k : ℕ, (φ ^ k) d0 = e := by
    intro e he
    obtain ⟨k, hk⟩ := hE_w1v ⟨(w1, v), (hGHadj w1 v).mpr
      (Or.inr (Or.inl ⟨rfl, Or.inl rfl⟩))⟩ rfl
    refine ⟨k + 1, ?_⟩
    have hstep : φ ⟨(w1, v), (hGHadj w1 v).mpr
        (Or.inr (Or.inl ⟨rfl, Or.inl rfl⟩))⟩ = e := by
      apply hstepV _ e w1 w2 hw1 rfl he
      have hd1eq : (⟨(v, w1), (hGSadj v w1).mpr
          ⟨((mem_neighborsIn G).mp hw1).2, hv, ((mem_neighborsIn G).mp hw1).1⟩⟩ :
          Dart GS) = d1 := Subtype.ext rfl
      rw [hd1eq]
      exact Prod.ext ht2 rfl
    rw [pow_succ', Equiv.Perm.mul_apply, hk, hstep]
  -- Segment A_Q: the forward darts of `Q` are on the face.
  have hsegAQ : ∀ (n : ℕ) (l₁ : List V) (x y : V) (l₂ : List V),
      l₁.length = n → Q = l₁ ++ x :: y :: l₂ →
      ∀ e : Dart GH, e.1 = (x, y) → ∃ k : ℕ, (φ ^ k) d0 = e := by
    intro n
    induction n with
    | zero =>
      intro l₁ x y l₂ hlen hQeq e he
      have hl₁ : l₁ = [] := by
        cases l₁ with
        | nil => rfl
        | cons a l₁' => simp at hlen
      subst hl₁
      simp only [List.nil_append] at hQeq
      have hx2 : x = w2 := by
        have h2 : Q.head? = some x := by rw [hQeq]; rfl
        rw [hQhead] at h2
        exact (Option.some.inj h2).symm
      have hy : y = s2 := by
        have hadj : AdjIn Q x y := ⟨[], l₂, hQeq⟩
        rw [hx2] at hadj
        exact (AdjIn.succ_unique hQnodup hs2 hadj).symm
      set e₀ : Dart GH := ⟨(v, w2), (hGHadj v w2).mpr
        (Or.inl ⟨rfl, Or.inr (Or.inl rfl)⟩)⟩ with he₀def
      obtain ⟨k, hk⟩ := hE_vw2 e₀ rfl
      refine ⟨k + 1, ?_⟩
      have hstep : φ e₀ = e := by
        rw [hφstep]
        apply hrot2 w2 v s2 (edgeFlip GH e₀) e hneighw2
        · intro hh; rw [← hh] at hs2; exact hQv hs2.mem_right
        · have h1 : (edgeFlip GH e₀).1 = (e₀.1.2, e₀.1.1) := rfl
          rw [h1]
        · rw [he, hx2, hy]
      rw [pow_succ', Equiv.Perm.mul_apply, hk, hstep]
    | succ n ih =>
      intro l₁ x y l₂ hlen hQeq e he
      have hl₁ne : l₁ ≠ [] := by
        rintro rfl
        simp at hlen
      obtain ⟨l₁', u, hl₁'⟩ := List.exists_append_singleton hl₁ne
      have hlen' : l₁'.length = n := by
        rw [hl₁'] at hlen
        simp only [List.length_append, List.length_singleton] at hlen
        omega
      have hQeq' : Q = l₁' ++ u :: x :: (y :: l₂) := by
        rw [hQeq, hl₁']; simp [List.append_assoc]
      have hadjux : AdjIn Q u x := ⟨l₁', y :: l₂, hQeq'⟩
      have hadjxy : AdjIn Q x y := ⟨l₁' ++ [u], l₂, by
        rw [hQeq, hl₁']⟩
      set e₁ : Dart GH := ⟨(u, x), (hGHadj u x).mpr
        (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl hadjux)))))⟩ with he₁def
      obtain ⟨k, hk⟩ := ih l₁' u x (y :: l₂) hlen' hQeq' e₁ rfl
      refine ⟨k + 1, ?_⟩
      have hstep : φ e₁ = e := by
        rw [hφstep]
        apply hrot2 x u y (edgeFlip GH e₁) e
          (hneighQ x u y hadjux hadjxy)
        · exact AdjIn.pred_ne_succ hQnodup hadjux hadjxy
        · have h1 : (edgeFlip GH e₁).1 = (e₁.1.2, e₁.1.1) := rfl
          rw [h1]
        · exact he
      rw [pow_succ', Equiv.Perm.mul_apply, hk, hstep]
  -- Entry: the dart `(w4, v)` is on the face, closing the trace.
  have hE_w4v : ∀ e : Dart GH, e.1 = (w4, v) → ∃ k : ℕ, (φ ^ k) d0 = e := by
    intro e he
    obtain ⟨l₁, l₂, hdec⟩ := hp4
    have hp4c : AdjIn Q p4 w4 := ⟨l₁, l₂, hdec⟩
    set e₁ : Dart GH := ⟨(p4, w4), (hGHadj p4 w4).mpr
      (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl hp4c)))))⟩ with he₁def
    obtain ⟨k, hk⟩ := hsegAQ l₁.length l₁ p4 w4 l₂ rfl hdec e₁ rfl
    refine ⟨k + 1, ?_⟩
    have hstep : φ e₁ = e := by
      rw [hφstep]
      apply hrot2 w4 p4 v (edgeFlip GH e₁) e
      · rw [Finset.pair_comm]; exact hneighw4
      · intro hh; rw [hh] at hp4c; exact hQv hp4c.mem_left
      · have h1 : (edgeFlip GH e₁).1 = (e₁.1.2, e₁.1.1) := rfl
        rw [h1]
      · exact he
    rw [pow_succ', Equiv.Perm.mul_apply, hk, hstep]
  -- Every dart of `H` lies on the single face of `d0`.
  have htrace : ∀ d : Dart GH, Equiv.Perm.SameCycle φ d0 d := by
    intro d
    have hd : EH d.1.1 d.1.2 := (hGHadj d.1.1 d.1.2).mp d.2
    rcases hd with ⟨h1, h2⟩ | ⟨h1, h2⟩ | h | h | h | h
    · rcases h2 with h2 | h2 | h2 | h2
      · have hdd : d = d0 := Subtype.ext (Prod.ext h1 h2)
        exact ⟨0, by simp [hdd]⟩
      · obtain ⟨k, hk⟩ := hE_vw2 d (Prod.ext h1 h2)
        exact ⟨(k : ℤ), by rw [zpow_natCast]; exact hk⟩
      · obtain ⟨k, hk⟩ := hE_vw3 d (Prod.ext h1 h2)
        exact ⟨(k : ℤ), by rw [zpow_natCast]; exact hk⟩
      · obtain ⟨k, hk⟩ := hE_vw4 d (Prod.ext h1 h2)
        exact ⟨(k : ℤ), by rw [zpow_natCast]; exact hk⟩
    · rcases h2 with h2 | h2 | h2 | h2
      · obtain ⟨k, hk⟩ := hE_w1v d (Prod.ext h2 h1)
        exact ⟨(k : ℤ), by rw [zpow_natCast]; exact hk⟩
      · obtain ⟨k, hk⟩ := hE_w2v d (Prod.ext h2 h1)
        exact ⟨(k : ℤ), by rw [zpow_natCast]; exact hk⟩
      · obtain ⟨k, hk⟩ := hE_w3v d (Prod.ext h2 h1)
        exact ⟨(k : ℤ), by rw [zpow_natCast]; exact hk⟩
      · obtain ⟨k, hk⟩ := hE_w4v d (Prod.ext h2 h1)
        exact ⟨(k : ℤ), by rw [zpow_natCast]; exact hk⟩
    · obtain ⟨l₁, l₂, hdec⟩ := h
      obtain ⟨k, hk⟩ := hsegA l₁.length l₁ d.1.1 d.1.2 l₂ rfl hdec d rfl
      exact ⟨(k : ℤ), by rw [zpow_natCast]; exact hk⟩
    · obtain ⟨l₁, l₂, hdec⟩ := h
      obtain ⟨k, hk⟩ := hsegB l₂.length l₁ d.1.1 d.1.2 l₂ rfl hdec d rfl
      exact ⟨(k : ℤ), by rw [zpow_natCast]; exact hk⟩
    · obtain ⟨l₁, l₂, hdec⟩ := h
      obtain ⟨k, hk⟩ := hsegAQ l₁.length l₁ d.1.1 d.1.2 l₂ rfl hdec d rfl
      exact ⟨(k : ℤ), by rw [zpow_natCast]; exact hk⟩
    · obtain ⟨l₁, l₂, hdec⟩ := h
      obtain ⟨k, hk⟩ := hsegBQ l₂.length l₁ d.1.1 d.1.2 l₂ rfl hdec d rfl
      exact ⟨(k : ℤ), by rw [zpow_natCast]; exact hk⟩
  -- Hence `H` has exactly one face, and `χ*(H) = 0 ≠ 2 = 2·C*(H)`.
  have hface : faceCount RH = 1 := by
    have hclass0 : cycleClass φ d0 = Finset.univ := by
      ext d
      rw [mem_cycleClass]
      exact ⟨fun _ => Finset.mem_univ d, fun _ => htrace d⟩
    have himg2 : (Finset.univ.image (cycleClass φ)) = {Finset.univ} := by
      ext C
      constructor
      · intro hC
        obtain ⟨d, -, hdC⟩ := Finset.mem_image.mp hC
        rw [Finset.mem_singleton, ← hdC]
        exact (cycleClass_eq_of_sameCycle (htrace d)).symm.trans hclass0
      · intro hC
        rw [Finset.mem_singleton] at hC
        exact Finset.mem_image.mpr ⟨d0, Finset.mem_univ d0, by
          rw [hC]; exact hclass0⟩
    show (facePerm RH).cycleType.card = 1
    rw [cycleType_card_eq_bigClassCount, ← hφdef]
    unfold bigClassCount
    have hbig : 2 ≤ (Finset.univ : Finset (Dart GH)).card := by
      rw [Finset.card_univ, hdart]; omega
    rw [himg2, Finset.filter_singleton, if_pos hbig, Finset.card_singleton]
  have hchi : chiStar RH = 0 := by
    unfold chiStar
    rw [hstar, hdart, hface]
    push_cast
    omega
  have hfin2 : chiStar RH = 2 * compStar GH := hplanH
  rw [hchi, hcompStar] at hfin2
  norm_num at hfin2

/-- THE SWAP STEP of the five-colour discharge. Five neighbours
    `insert m {x, y, z, t}` carry five distinct colours; if the
    `(c x, c z)`-chain does not join `x` to `z`, swapping it frees
    the colour `c x` from the whole neighbourhood: at most four
    colours remain. -/
theorem discharge_five_swap {V : Type*} [DecidableEq V] {G : FinGraph V}
    {S : Finset V} (v : V) (hv : v ∈ S) (c : V → Fin 5)
    (hproper : ProperOn5 G c (S \ {v}))
    {x y z t m : V} (hN : neighborsIn G S v = insert m {x, y, z, t})
    (hxy : x ≠ y) (hxz : x ≠ z) (hxt : x ≠ t) (hxm : x ≠ m)
    (hyz : y ≠ z) (hzt : z ≠ t) (hzm : z ≠ m)
    (hinj : Set.InjOn c ↑(neighborsIn G S v))
    (hnot : ¬ KempeReach5 G (S \ {v}) c (c x) (c z) x z) :
    ∃ c', ProperOn5 G c' (S \ {v}) ∧ ((neighborsIn G S v).image c').card ≤ 4 := by
  classical
  have hxN : x ∈ neighborsIn G S v := by rw [hN]; simp
  have hyN : y ∈ neighborsIn G S v := by rw [hN]; simp
  have hzN : z ∈ neighborsIn G S v := by rw [hN]; simp
  have htN : t ∈ neighborsIn G S v := by rw [hN]; simp
  have hmN : m ∈ neighborsIn G S v := by rw [hN]; simp
  have hcxz : c x ≠ c z := fun h => hxz (hinj hxN hzN h)
  have hcxy : c x ≠ c y := fun h => hxy (hinj hxN hyN h)
  have hcxt : c x ≠ c t := fun h => hxt (hinj hxN htN h)
  have hcxm : c x ≠ c m := fun h => hxm (hinj hxN hmN h)
  have hcyz : c y ≠ c z := fun h => hyz (hinj hyN hzN h)
  have hczt : c z ≠ c t := fun h => hzt (hinj hzN htN h)
  have hczm : c z ≠ c m := fun h => hzm (hinj hzN hmN h)
  set c' : V → Fin 5 := kempeSwap5 G (S \ {v}) c (c x) (c z) x with hc'def
  have hprop' : ProperOn5 G c' (S \ {v}) :=
    kempeSwap5_proper G c hproper (c x) (c z) hcxz x (Or.inl rfl)
  have hcx' : c' x = c z := by
    rw [hc'def, kempeSwap5_of_reach (KempeReach5.refl (Or.inl rfl)), swapCol5_a]
  have hcz' : c' z = c z := by
    rw [hc'def, kempeSwap5_of_not_reach hnot]
  have hy_not : ¬ KempeReach5 G (S \ {v}) c (c x) (c z) x y := by
    intro hr
    rcases kempe_color5 hr (Or.inl rfl) with h | h
    · exact hcxy h.symm
    · exact hcyz h
  have hcy' : c' y = c y := kempeSwap5_of_not_reach hy_not
  have ht_not : ¬ KempeReach5 G (S \ {v}) c (c x) (c z) x t := by
    intro hr
    rcases kempe_color5 hr (Or.inl rfl) with h | h
    · exact hcxt h.symm
    · exact hczt h.symm
  have hct' : c' t = c t := kempeSwap5_of_not_reach ht_not
  have hm_not : ¬ KempeReach5 G (S \ {v}) c (c x) (c z) x m := by
    intro hr
    rcases kempe_color5 hr (Or.inl rfl) with h | h
    · exact hcxm h.symm
    · exact hczm h.symm
  have hcm' : c' m = c m := kempeSwap5_of_not_reach hm_not
  refine ⟨c', hprop', ?_⟩
  have hsub : (neighborsIn G S v).image c' ⊆ Finset.univ.erase (c x) := by
    intro k hk
    obtain ⟨u, hu, huk⟩ := Finset.mem_image.mp hk
    rw [Finset.mem_erase]
    refine ⟨?_, Finset.mem_univ k⟩
    intro hkv
    rw [hN] at hu
    simp only [Finset.mem_insert, Finset.mem_singleton] at hu
    rcases hu with hum | hux | huy | huz | hut
    · rw [hum] at huk
      have h1 : c' m = c x := huk.trans hkv
      rw [hcm'] at h1
      exact hcxm h1.symm
    · rw [hux] at huk
      have h1 : c' x = c x := huk.trans hkv
      rw [hcx'] at h1
      exact hcxz h1.symm
    · rw [huy] at huk
      have h1 : c' y = c x := huk.trans hkv
      rw [hcy'] at h1
      exact hcxy h1.symm
    · rw [huz] at huk
      have h1 : c' z = c x := huk.trans hkv
      rw [hcz'] at h1
      exact hcxz h1.symm
    · rw [hut] at huk
      have h1 : c' t = c x := huk.trans hkv
      rw [hct'] at h1
      exact hcxt h1.symm
  have hcardle := Finset.card_le_card hsub
  rwa [Finset.card_erase_of_mem (Finset.mem_univ _), Finset.card_univ,
    Fintype.card_fin] at hcardle

/-- DISCHARGE, SECOND KIND, at five colours. A vertex with five
    neighbours in five distinct colours: delete one spoke; in the
    subsystem the vertex has four neighbours, and the crossing
    (`planar_cross5`) separates one of the two chains; the swap step
    then frees a colour, and the first-kind discharge closes. -/
theorem discharge_five {V : Type*} [Fintype V] [DecidableEq V] {G : FinGraph V}
    (R : RotSys G) (hplan : IsPlanarR R) {S : Finset V} (v : V) (hv : v ∈ S)
    (c : V → Fin 5) (hproper : ProperOn5 G c (S \ {v}))
    (hcard : (neighborsIn G S v).card = 5)
    (himg : ((neighborsIn G S v).image c).card = 5) :
    ∃ c', ProperOn5 G c' S := by
  classical
  have hinj : Set.InjOn c ↑(neighborsIn G S v) :=
    Finset.card_image_iff.mp (himg.trans hcard.symm)
  obtain ⟨m, hm⟩ := Finset.card_pos.mp (show 0 < (neighborsIn G S v).card by omega)
  have hAdjvm : G.Adj v m := ((mem_neighborsIn G).mp hm).2
  have hne : v ≠ m := by
    intro hcon
    rw [hcon] at hAdjvm
    exact G.irrefl m hAdjvm
  set l : List (V × V) := [(v, m)] with hldef
  have hlne : ∀ p ∈ l, p.1 ≠ p.2 := by
    intro p hp
    rw [hldef, List.mem_singleton] at hp
    rw [hp]
    exact hne
  have hlnodup : l.Nodup := by rw [hldef]; exact List.nodup_singleton _
  have hlflip : ∀ p ∈ l, (p.2, p.1) ∉ l := by
    intro p hp hcon
    rw [hldef, List.mem_singleton] at hp hcon
    have e1 : p.2 = v := congrArg Prod.fst hcon
    have e2 : p.2 = m := congrArg Prod.snd hp
    exact hne (e1.symm.trans e2)
  have hladj : ∀ p ∈ l, G.Adj p.1 p.2 := by
    intro p hp
    rw [hldef, List.mem_singleton] at hp
    rw [hp]
    exact hAdjvm
  set GS' : FinGraph V := deleteList G l with hGS'def
  set RS' : RotSys GS' := delRotList R l hlne with hRS'def
  have hplan' : IsPlanarR RS' :=
    IsPlanarR_delRotList R hplan l hlne hlnodup hlflip hladj
  have hN' : neighborsIn GS' S v = (neighborsIn G S v).erase m := by
    ext w
    rw [Finset.mem_erase, mem_neighborsIn, mem_neighborsIn]
    constructor
    · intro h
      have hadj := (deleteList_adj l v w).mp h.2
      refine ⟨?_, h.1, hadj.1⟩
      intro hwm
      exact hadj.2.1 (by rw [hldef, List.mem_singleton]; exact Prod.ext rfl hwm)
    · intro h
      refine ⟨h.2.1, ?_⟩
      rw [deleteList_adj]
      refine ⟨h.2.2, ?_, ?_⟩
      · rw [hldef, List.mem_singleton]
        intro hcon
        exact h.1 (Prod.ext_iff.mp hcon).2
      · rw [hldef, List.mem_singleton]
        intro hcon
        exact hne (Prod.ext_iff.mp hcon).2
  have hcard' : (neighborsIn GS' S v).card = 4 := by
    rw [hN', Finset.card_erase_of_mem hm, hcard]
  have himg' : ((neighborsIn GS' S v).image c).card = 4 := by
    rw [hN']
    have hinjE : Set.InjOn c ↑((neighborsIn G S v).erase m) :=
      fun x hx y hy hxy => hinj (Finset.mem_erase.mp hx).2
        (Finset.mem_erase.mp hy).2 hxy
    rw [Finset.card_image_iff.mpr hinjE, Finset.card_erase_of_mem hm, hcard]
  have hproper' : ProperOn5 GS' c (S \ {v}) := by
    intro x hx y hy hadj
    exact hproper x hx y hy ((deleteList_adj l x y).mp hadj).1
  obtain ⟨w1, w2, w3, w4, hEnum, hw12, hw13, hw14, hw23, hw24, hw34, hsep⟩ :=
    planar_cross5 RS' hplan' S v hv c hproper' hcard' himg'
  have hw1G : w1 ∈ neighborsIn GS' S v := by rw [hEnum]; simp
  have hw2G : w2 ∈ neighborsIn GS' S v := by rw [hEnum]; simp
  have hw3G : w3 ∈ neighborsIn GS' S v := by rw [hEnum]; simp
  have hw4G : w4 ∈ neighborsIn GS' S v := by rw [hEnum]; simp
  have hw1N : w1 ∈ neighborsIn G S v := (Finset.mem_erase.mp (hN' ▸ hw1G)).2
  have hw2N : w2 ∈ neighborsIn G S v := (Finset.mem_erase.mp (hN' ▸ hw2G)).2
  have hw3N : w3 ∈ neighborsIn G S v := (Finset.mem_erase.mp (hN' ▸ hw3G)).2
  have hw4N : w4 ∈ neighborsIn G S v := (Finset.mem_erase.mp (hN' ▸ hw4G)).2
  have hw1m : w1 ≠ m := (Finset.mem_erase.mp (hN' ▸ hw1G)).1
  have hw2m : w2 ≠ m := (Finset.mem_erase.mp (hN' ▸ hw2G)).1
  have hw3m : w3 ≠ m := (Finset.mem_erase.mp (hN' ▸ hw3G)).1
  have hw4m : w4 ≠ m := (Finset.mem_erase.mp (hN' ▸ hw4G)).1
  have hmkT : ∀ w ∈ neighborsIn G S v, w ∈ S \ {v} := by
    intro w hw
    have h1 := (mem_neighborsIn G).mp hw
    refine Finset.mem_sdiff.mpr ⟨h1.1, ?_⟩
    rw [Finset.mem_singleton]
    intro hcon
    rw [hcon] at h1
    exact G.irrefl v h1.2
  have hw1T : w1 ∈ S \ {v} := hmkT w1 hw1N
  have hw2T : w2 ∈ S \ {v} := hmkT w2 hw2N
  have hG' : ∀ p q, p ∈ S \ {v} → q ∈ S \ {v} → (G.Adj p q ↔ GS'.Adj p q) := by
    intro p q hp hq
    have hpv : p ≠ v := by
      have h2 := (Finset.mem_sdiff.mp hp).2
      simpa using h2
    have hqv : q ≠ v := by
      have h2 := (Finset.mem_sdiff.mp hq).2
      simpa using h2
    rw [hGS'def, deleteList_adj]
    constructor
    · intro h
      refine ⟨h, ?_, ?_⟩
      · rw [hldef, List.mem_singleton]
        intro hcon
        exact hpv (Prod.ext_iff.mp hcon).1
      · rw [hldef, List.mem_singleton]
        intro hcon
        exact hqv (Prod.ext_iff.mp hcon).1
    · intro h
      exact h.1
  have hN : neighborsIn G S v = insert m {w1, w2, w3, w4} := by
    rw [← hEnum, hN']
    exact (Finset.insert_erase hm).symm
  by_cases hA : KempeReach5 G (S \ {v}) c (c w1) (c w3) w1 w3
  · have hB : ¬ KempeReach5 G (S \ {v}) c (c w2) (c w4) w2 w4 := by
      intro hB'
      apply hsep
      constructor
      · exact (kempeReach5_congr hG' hw1T).mp hA
      · exact (kempeReach5_congr hG' hw2T).mp hB'
    have hset : ({w2, w1, w4, w3} : Finset V) = {w1, w2, w3, w4} := by
      ext u
      simp only [Finset.mem_insert, Finset.mem_singleton]
      tauto
    have hNB : neighborsIn G S v = insert m {w2, w1, w4, w3} := by
      rw [hset, ← hEnum, hN']
      exact (Finset.insert_erase hm).symm
    obtain ⟨c', hc'1, hc'2⟩ := discharge_five_swap v hv c hproper hNB
      hw12.symm hw24 hw23 hw2m hw14 hw34.symm hw4m hinj hB
    obtain ⟨c'', hc'', -⟩ := discharge_small5 G v hv c' hc'1 hc'2
    exact ⟨c'', hc''⟩
  · obtain ⟨c', hc'1, hc'2⟩ := discharge_five_swap v hv c hproper hN
      hw12 hw13 hw14 hw1m hw23 hw34 hw3m hinj hA
    obtain ⟨c'', hc'', -⟩ := discharge_small5 G v hv c' hc'1 hc'2
    exact ⟨c'', hc''⟩

/-- THE FIVE COLOUR ASSEMBLY: strong induction on the set, the escape
    supplying the vertex, the two discharges closing every case. -/
theorem five_color_assembly {V : Type*} [Fintype V] [DecidableEq V]
    {G : FinGraph V} (R : RotSys G) (hplan : IsPlanarR R) :
    ∀ S : Finset V, ∃ c, ProperOn5 G c S := by
  have key : ∀ n : ℕ, ∀ S : Finset V, S.card = n → ∃ c, ProperOn5 G c S := by
    intro n
    induction n using Nat.strong_induction_on with
    | _ n IH =>
      intro S hS
      by_cases hne : S.Nonempty
      · obtain ⟨v, hvS, hdeg⟩ := planar_escape_of_planarR R hplan S hne
        have hcard : (S \ {v}).card < n := by
          have h1 : (S \ {v}).card = S.card - 1 := by
            rw [Finset.card_sdiff,
              Finset.inter_eq_left.mpr (Finset.singleton_subset_iff.mpr hvS),
              Finset.card_singleton]
          rw [h1, hS]
          have := Finset.card_pos.mpr hne
          omega
        obtain ⟨c₀, hc₀⟩ := IH _ hcard (S \ {v}) rfl
        by_cases hm : ((neighborsIn G S v).image c₀).card ≤ 4
        · obtain ⟨c', hc', -⟩ := discharge_small5 G v hvS c₀ hc₀ hm
          exact ⟨c', hc'⟩
        · have hm5 : ((neighborsIn G S v).image c₀).card = 5 := by
            have hle : ((neighborsIn G S v).image c₀).card ≤ 5 := by
              have hsub := Finset.card_le_card
                (Finset.subset_univ ((neighborsIn G S v).image c₀))
              rwa [Finset.card_univ, Fintype.card_fin] at hsub
            omega
          have hd5 : (neighborsIn G S v).card = 5 := by
            have hge := Finset.card_image_le (s := neighborsIn G S v) (f := c₀)
            omega
          obtain ⟨c', hc'⟩ := discharge_five R hplan v hvS c₀ hc₀ hd5 hm5
          exact ⟨c', hc'⟩
      · have hempty : S = ∅ := Finset.not_nonempty_iff_eq_empty.mp hne
        subst hempty
        exact ⟨fun _ => 0, fun u hu => (Finset.notMem_empty u hu).elim⟩
  exact fun S => key S.card S rfl

/-- THE FIVE COLOR THEOREM, from first principles, in house: every
    graph carrying a planar rotation system is properly 5-colourable.
    No census, no datum — escape, heredity, the crossing and the swap
    close it, and the cone is the standard one. -/
theorem five_color_theorem_of_planarR {V : Type*} [Fintype V] [DecidableEq V]
    {G : FinGraph V} (R : RotSys G) (hplan : IsPlanarR R) :
    ∃ c, Proper G 5 c := by
  obtain ⟨c, hc⟩ := five_color_assembly R hplan Finset.univ
  exact ⟨c, fun u w h => hc u (Finset.mem_univ u) w (Finset.mem_univ w) h⟩
set_option maxHeartbeats 2000000
open Finset
section CycleSeparationCore

variable {V : Type*} [Fintype V] [DecidableEq V]

/-- Cyclic successor and predecessor on `Fin k` (linear arithmetic for `omega`). -/
def nextIdx {k : ℕ} (hk : 3 ≤ k) (i : Fin k) : Fin k :=
  if h : i.val + 1 < k then ⟨i.val + 1, h⟩ else ⟨0, by omega⟩

def prevIdx {k : ℕ} (hk : 3 ≤ k) (i : Fin k) : Fin k :=
  if h : 0 < i.val then ⟨i.val - 1, by omega⟩ else ⟨k - 1, by omega⟩

theorem nextIdx_val {k : ℕ} (hk : 3 ≤ k) (i : Fin k) :
    (nextIdx hk i).val = if i.val + 1 < k then i.val + 1 else 0 := by
  unfold nextIdx; split_ifs <;> rfl

theorem prevIdx_val {k : ℕ} (hk : 3 ≤ k) (i : Fin k) :
    (prevIdx hk i).val = if 0 < i.val then i.val - 1 else k - 1 := by
  unfold prevIdx; split_ifs <;> rfl

theorem nextIdx_prevIdx {k : ℕ} (hk : 3 ≤ k) (i : Fin k) :
    nextIdx hk (prevIdx hk i) = i := by
  have hi := i.isLt
  apply Fin.ext
  rw [nextIdx_val, prevIdx_val]
  split_ifs <;> omega

theorem prevIdx_nextIdx {k : ℕ} (hk : 3 ≤ k) (i : Fin k) :
    prevIdx hk (nextIdx hk i) = i := by
  have hi := i.isLt
  apply Fin.ext
  rw [prevIdx_val, nextIdx_val]
  split_ifs <;> omega

theorem nextIdx_ne_prevIdx {k : ℕ} (hk : 3 ≤ k) (i : Fin k) :
    nextIdx hk i ≠ prevIdx hk i := by
  have hi := i.isLt
  intro h
  have hv := congrArg Fin.val h
  rw [nextIdx_val, prevIdx_val] at hv
  split_ifs at hv <;> omega

/-- Block-diagonal permutation on a sum type, definitional on constructors. -/
def sumPerm {α β : Type*} (σ : Equiv.Perm α) (τ : Equiv.Perm β) :
    Equiv.Perm (α ⊕ β) where
  toFun
    | Sum.inl a => Sum.inl (σ a)
    | Sum.inr b => Sum.inr (τ b)
  invFun
    | Sum.inl a => Sum.inl (σ.symm a)
    | Sum.inr b => Sum.inr (τ.symm b)
  left_inv x := by cases x <;> simp
  right_inv x := by cases x <;> simp

/-- Any exponent below the period equals `distTo`. -/
theorem distTo_eq_of_lt_period {α : Type*} [Fintype α] [DecidableEq α]
    {σ : Equiv.Perm α} {x y : α} {j : ℕ} (hj : j < periodOf σ x)
    (hxy : (σ ^ j) x = y) (h : ∃ m : ℕ, (σ ^ m) x = y) :
    distTo σ x y h = j :=
  injOn_pow_period σ x
    (Finset.mem_coe.mpr (Finset.mem_Iio.mpr (distTo_lt h)))
    (Finset.mem_coe.mpr (Finset.mem_Iio.mpr hj))
    ((distTo_spec h).trans hxy.symm)

/-- A simple cycle of length k ≥ 3 in `G`. -/

structure SimpleCycle (G : FinGraph V) (k : ℕ) where

  hk : 3 ≤ k

  vert : Fin k → V

  inj : Function.Injective vert

  adj : ∀ i : Fin k, G.Adj (vert i) (vert (nextIdx hk i))

def dFwd {G : FinGraph V} {k : ℕ} (C : SimpleCycle G k) (i : Fin k) : Dart G :=
  ⟨(C.vert i, C.vert (nextIdx C.hk i)), C.adj i⟩

def dBwd {G : FinGraph V} {k : ℕ} (C : SimpleCycle G k) (i : Fin k) : Dart G :=
  ⟨(C.vert i, C.vert (prevIdx C.hk i)),
    G.symm _ _ (by simpa [nextIdx_prevIdx C.hk i] using C.adj (prevIdx C.hk i))⟩

def isCycleDart {G : FinGraph V} {k : ℕ} (C : SimpleCycle G k) (d : Dart G) : Prop :=
  ∃ i : Fin k, d = dFwd C i ∨ d = dBwd C i

theorem dFwd_inj {G : FinGraph V} {k : ℕ} (C : SimpleCycle G k) {i j : Fin k}
    (h : dFwd C i = dFwd C j) : i = j :=
  C.inj (congrArg (fun d : Dart G => d.1.1) h)

theorem dBwd_inj {G : FinGraph V} {k : ℕ} (C : SimpleCycle G k) {i j : Fin k}
    (h : dBwd C i = dBwd C j) : i = j :=
  C.inj (congrArg (fun d : Dart G => d.1.1) h)

theorem dFwd_ne_dBwd {G : FinGraph V} {k : ℕ} (C : SimpleCycle G k) (i : Fin k) :
    dFwd C i ≠ dBwd C i := by
  intro h
  exact nextIdx_ne_prevIdx C.hk i (C.inj (congrArg (fun d : Dart G => d.1.2) h))

theorem dFwd_ne_dBwd_any {G : FinGraph V} {k : ℕ} (C : SimpleCycle G k) (i j : Fin k) :
    dFwd C i ≠ dBwd C j := by
  intro h
  have hij : i = j := C.inj (congrArg (fun d : Dart G => d.1.1) h)
  subst hij
  exact dFwd_ne_dBwd C i h

theorem edgeFlip_dFwd {G : FinGraph V} {k : ℕ} (C : SimpleCycle G k) (i : Fin k) :
    edgeFlip G (dFwd C i) = dBwd C (nextIdx C.hk i) :=
  Subtype.ext (Prod.ext rfl
    (by show C.vert i = C.vert (prevIdx C.hk (nextIdx C.hk i)); rw [prevIdx_nextIdx]))

theorem edgeFlip_dBwd {G : FinGraph V} {k : ℕ} (C : SimpleCycle G k) (i : Fin k) :
    edgeFlip G (dBwd C i) = dFwd C (prevIdx C.hk i) :=
  Subtype.ext (Prod.ext rfl
    (by show C.vert i = C.vert (nextIdx C.hk (prevIdx C.hk i)); rw [nextIdx_prevIdx]))

theorem isCycleDart_edgeFlip {G : FinGraph V} {k : ℕ} (C : SimpleCycle G k)
    {d : Dart G} (h : ¬ isCycleDart C d) : ¬ isCycleDart C (edgeFlip G d) := by
  rintro ⟨i, hf | hb⟩
  · apply h
    refine ⟨nextIdx C.hk i, Or.inr ?_⟩
    have := congrArg (edgeFlip G) hf
    rw [edgeFlip_self_apply, edgeFlip_dFwd] at this
    exact this
  · apply h
    refine ⟨prevIdx C.hk i, Or.inl ?_⟩
    have := congrArg (edgeFlip G) hb
    rw [edgeFlip_self_apply, edgeFlip_dBwd] at this
    exact this

/-- Strict Left arc at `C.vert i` under `R.rot`. -/
noncomputable def isLeftDart {G : FinGraph V} (R : RotSys G) {k : ℕ}
    (C : SimpleCycle G k) (i : Fin k) (d : Dart G) (ht : d.1.1 = C.vert i) : Prop :=
  distTo R.rot (dFwd C i) d (R.rot_cycles (dFwd C i) d ht.symm) <
    distTo R.rot (dFwd C i) (dBwd C i) (R.rot_cycles (dFwd C i) (dBwd C i) rfl)

abbrev SplitV (V : Type*) (k : ℕ) := V ⊕ Fin k

def splitProj {G : FinGraph V} {k : ℕ} (C : SimpleCycle G k) : SplitV V k → V
  | Sum.inl v => v
  | Sum.inr i => C.vert i
open Classical in

noncomputable def tailLift {G : FinGraph V} (R : RotSys G) {k : ℕ}
    (C : SimpleCycle G k) (d : Dart G) : SplitV V k :=
  if h : ∃ i : Fin k, d.1.1 = C.vert i then
    let i := Classical.choose h
    if isLeftDart R C i d (Classical.choose_spec h) then
      Sum.inl (C.vert i)
    else
      Sum.inr i
  else
    Sum.inl d.1.1

theorem splitProj_tailLift {G : FinGraph V} (R : RotSys G) {k : ℕ}
    (C : SimpleCycle G k) (d : Dart G) :
    splitProj C (tailLift R C d) = d.1.1 := by
  classical
  unfold tailLift
  by_cases h : ∃ i : Fin k, d.1.1 = C.vert i
  · rw [dif_pos h]
    dsimp only
    split_ifs
    · exact (Classical.choose_spec h).symm
    · exact (Classical.choose_spec h).symm
  · rw [dif_neg h]; rfl

theorem tailLift_of_cycle_left {G : FinGraph V} (R : RotSys G) {k : ℕ}
    (C : SimpleCycle G k) {i : Fin k} {d : Dart G} (ht : d.1.1 = C.vert i)
    (hL : isLeftDart R C i d ht) :
    tailLift R C d = Sum.inl (C.vert i) := by
  classical
  have hex : ∃ j : Fin k, d.1.1 = C.vert j := ⟨i, ht⟩
  unfold tailLift
  rw [dif_pos hex]
  have hch : Classical.choose hex = i := C.inj ((Classical.choose_spec hex).symm.trans ht)
  subst hch
  rw [if_pos hL]

theorem tailLift_of_cycle_right {G : FinGraph V} (R : RotSys G) {k : ℕ}
    (C : SimpleCycle G k) {i : Fin k} {d : Dart G} (ht : d.1.1 = C.vert i)
    (hR : ¬ isLeftDart R C i d ht) :
    tailLift R C d = Sum.inr i := by
  classical
  have hex : ∃ j : Fin k, d.1.1 = C.vert j := ⟨i, ht⟩
  unfold tailLift
  rw [dif_pos hex]
  have hch : Classical.choose hex = i := C.inj ((Classical.choose_spec hex).symm.trans ht)
  subst hch
  rw [if_neg hR]

theorem tailLift_of_not_cycle {G : FinGraph V} (R : RotSys G) {k : ℕ}
    (C : SimpleCycle G k) {d : Dart G} (hnc : ∀ i : Fin k, d.1.1 ≠ C.vert i) :
    tailLift R C d = Sum.inl d.1.1 := by
  classical
  unfold tailLift
  rw [dif_neg (by rintro ⟨i, hi⟩; exact hnc i hi)]

def splitAdj {G : FinGraph V} (R : RotSys G) {k : ℕ} (C : SimpleCycle G k)
    (x y : SplitV V k) : Prop :=
  (∃ i : Fin k,
    (x = Sum.inl (C.vert i) ∧ y = Sum.inl (C.vert (nextIdx C.hk i))) ∨
    (x = Sum.inl (C.vert (nextIdx C.hk i)) ∧ y = Sum.inl (C.vert i))) ∨
  (∃ i : Fin k,
    (x = Sum.inr i ∧ y = Sum.inr (nextIdx C.hk i)) ∨
    (x = Sum.inr (nextIdx C.hk i) ∧ y = Sum.inr i)) ∨
  (∃ d : Dart G, ¬ isCycleDart C d ∧
    tailLift R C d = x ∧ tailLift R C (edgeFlip G d) = y)

theorem splitAdj_proj {G : FinGraph V} (R : RotSys G) {k : ℕ}
    (C : SimpleCycle G k) {x y : SplitV V k} (h : splitAdj R C x y) :
    G.Adj (splitProj C x) (splitProj C y) := by
  rcases h with ⟨i, ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩⟩ | ⟨i, ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩⟩ |
      ⟨d, -, rfl, rfl⟩
  · exact C.adj i
  · exact G.symm _ _ (C.adj i)
  · exact C.adj i
  · exact G.symm _ _ (C.adj i)
  · rw [splitProj_tailLift, splitProj_tailLift]; exact d.2

def splitGraph {G : FinGraph V} (R : RotSys G) {k : ℕ}
    (C : SimpleCycle G k) : FinGraph (SplitV V k) where
  Adj := splitAdj R C
  symm := by
    intro x y h
    rcases h with ⟨i, h1 | h1⟩ | ⟨i, h1 | h1⟩ | ⟨d, hnc, hx, hy⟩
    · exact Or.inl ⟨i, Or.inr ⟨h1.2, h1.1⟩⟩
    · exact Or.inl ⟨i, Or.inl ⟨h1.2, h1.1⟩⟩
    · exact Or.inr (Or.inl ⟨i, Or.inr ⟨h1.2, h1.1⟩⟩)
    · exact Or.inr (Or.inl ⟨i, Or.inl ⟨h1.2, h1.1⟩⟩)
    · exact Or.inr (Or.inr ⟨edgeFlip G d, isCycleDart_edgeFlip C hnc, hy,
        by rw [edgeFlip_self_apply]; exact hx⟩)
  irrefl := fun x h => G.irrefl (splitProj C x) (splitAdj_proj R C h)

def dFwdL {G : FinGraph V} (R : RotSys G) {k : ℕ} (C : SimpleCycle G k)
    (i : Fin k) : Dart (splitGraph R C) :=
  ⟨(Sum.inl (C.vert i), Sum.inl (C.vert (nextIdx C.hk i))),
    Or.inl ⟨i, Or.inl ⟨rfl, rfl⟩⟩⟩

def dBwdL {G : FinGraph V} (R : RotSys G) {k : ℕ} (C : SimpleCycle G k)
    (i : Fin k) : Dart (splitGraph R C) :=
  ⟨(Sum.inl (C.vert i), Sum.inl (C.vert (prevIdx C.hk i))),
    Or.inl ⟨prevIdx C.hk i, Or.inr ⟨by rw [nextIdx_prevIdx], rfl⟩⟩⟩

def dFwdR {G : FinGraph V} (R : RotSys G) {k : ℕ} (C : SimpleCycle G k)
    (i : Fin k) : Dart (splitGraph R C) :=
  ⟨(Sum.inr i, Sum.inr (nextIdx C.hk i)),
    Or.inr (Or.inl ⟨i, Or.inl ⟨rfl, rfl⟩⟩)⟩

def dBwdR {G : FinGraph V} (R : RotSys G) {k : ℕ} (C : SimpleCycle G k)
    (i : Fin k) : Dart (splitGraph R C) :=
  ⟨(Sum.inr i, Sum.inr (prevIdx C.hk i)),
    Or.inr (Or.inl ⟨prevIdx C.hk i, Or.inr ⟨by rw [nextIdx_prevIdx], rfl⟩⟩)⟩

noncomputable def liftNonCycleDart {G : FinGraph V} (R : RotSys G) {k : ℕ}
    (C : SimpleCycle G k) (d : Dart G) (hnc : ¬ isCycleDart C d) :
    Dart (splitGraph R C) :=
  ⟨(tailLift R C d, tailLift R C (edgeFlip G d)),
    Or.inr (Or.inr ⟨d, hnc, rfl, rfl⟩)⟩

theorem dFwdL_inj {G : FinGraph V} (R : RotSys G) {k : ℕ} (C : SimpleCycle G k)
    {i j : Fin k} (h : dFwdL R C i = dFwdL R C j) : i = j := by
  have h1 := congrArg (fun e : Dart (splitGraph R C) => e.1.1) h
  exact C.inj (Sum.inl.inj h1)

theorem dBwdR_inj {G : FinGraph V} (R : RotSys G) {k : ℕ} (C : SimpleCycle G k)
    {i j : Fin k} (h : dBwdR R C i = dBwdR R C j) : i = j := by
  have h1 := congrArg (fun e : Dart (splitGraph R C) => e.1.1) h
  exact Sum.inr.inj h1

theorem edgeFlip_dFwdL {G : FinGraph V} (R : RotSys G) {k : ℕ}
    (C : SimpleCycle G k) (i : Fin k) :
    edgeFlip (splitGraph R C) (dFwdL R C i) = dBwdL R C (nextIdx C.hk i) :=
  Subtype.ext (Prod.ext rfl (by show Sum.inl (C.vert i) = Sum.inl (C.vert (prevIdx C.hk (nextIdx C.hk i))); rw [prevIdx_nextIdx]))

theorem edgeFlip_dBwdL {G : FinGraph V} (R : RotSys G) {k : ℕ}
    (C : SimpleCycle G k) (i : Fin k) :
    edgeFlip (splitGraph R C) (dBwdL R C i) = dFwdL R C (prevIdx C.hk i) :=
  Subtype.ext (Prod.ext rfl (by show Sum.inl (C.vert i) = Sum.inl (C.vert (nextIdx C.hk (prevIdx C.hk i))); rw [nextIdx_prevIdx]))

theorem edgeFlip_dFwdR {G : FinGraph V} (R : RotSys G) {k : ℕ}
    (C : SimpleCycle G k) (i : Fin k) :
    edgeFlip (splitGraph R C) (dFwdR R C i) = dBwdR R C (nextIdx C.hk i) :=
  Subtype.ext (Prod.ext rfl (by show (Sum.inr i : SplitV V k) = Sum.inr (prevIdx C.hk (nextIdx C.hk i)); rw [prevIdx_nextIdx]))

theorem edgeFlip_dBwdR {G : FinGraph V} (R : RotSys G) {k : ℕ}
    (C : SimpleCycle G k) (i : Fin k) :
    edgeFlip (splitGraph R C) (dBwdR R C i) = dFwdR R C (prevIdx C.hk i) :=
  Subtype.ext (Prod.ext rfl (by show (Sum.inr i : SplitV V k) = Sum.inr (nextIdx C.hk (prevIdx C.hk i)); rw [nextIdx_prevIdx]))

theorem edgeFlip_liftNonCycleDart {G : FinGraph V} (R : RotSys G) {k : ℕ}
    (C : SimpleCycle G k) (d : Dart G) (hnc : ¬ isCycleDart C d) :
    edgeFlip (splitGraph R C) (liftNonCycleDart R C d hnc) =
      liftNonCycleDart R C (edgeFlip G d) (isCycleDart_edgeFlip C hnc) :=
  Subtype.ext (Prod.ext rfl
    (by show tailLift R C d = tailLift R C (edgeFlip G (edgeFlip G d))
        rw [edgeFlip_self_apply]))
open Classical in

noncomputable def oldEmb {G : FinGraph V} (R : RotSys G) {k : ℕ}
    (C : SimpleCycle G k) (d : Dart G) : Dart (splitGraph R C) :=
  if hF : ∃ i, d = dFwd C i then dFwdR R C (Classical.choose hF)
  else if hB : ∃ i, d = dBwd C i then dBwdL R C (Classical.choose hB)
  else liftNonCycleDart R C d (fun ⟨i, hi⟩ => hi.elim (fun hf => hF ⟨i, hf⟩)
    (fun hb => hB ⟨i, hb⟩))

theorem oldEmb_dFwd {G : FinGraph V} (R : RotSys G) {k : ℕ} (C : SimpleCycle G k)
    (i : Fin k) : oldEmb R C (dFwd C i) = dFwdR R C i := by
  classical
  have hex : ∃ j, dFwd C i = dFwd C j := ⟨i, rfl⟩
  unfold oldEmb
  rw [dif_pos hex]
  congr 1
  exact (dFwd_inj C (Classical.choose_spec hex)).symm

theorem oldEmb_dBwd {G : FinGraph V} (R : RotSys G) {k : ℕ} (C : SimpleCycle G k)
    (i : Fin k) : oldEmb R C (dBwd C i) = dBwdL R C i := by
  classical
  have hnF : ¬ ∃ j, dBwd C i = dFwd C j := by
    rintro ⟨j, hj⟩; exact dFwd_ne_dBwd_any C j i hj.symm
  have hex : ∃ j, dBwd C i = dBwd C j := ⟨i, rfl⟩
  unfold oldEmb
  rw [dif_neg hnF, dif_pos hex]
  congr 1
  exact (dBwd_inj C (Classical.choose_spec hex)).symm

theorem oldEmb_nonCycle {G : FinGraph V} (R : RotSys G) {k : ℕ}
    (C : SimpleCycle G k) {d : Dart G} (hnc : ¬ isCycleDart C d) :
    oldEmb R C d = liftNonCycleDart R C d hnc := by
  classical
  have hnF : ¬ ∃ j, d = dFwd C j := fun ⟨j, hj⟩ => hnc ⟨j, Or.inl hj⟩
  have hnB : ¬ ∃ j, d = dBwd C j := fun ⟨j, hj⟩ => hnc ⟨j, Or.inr hj⟩
  unfold oldEmb
  rw [dif_neg hnF, dif_neg hnB]

noncomputable def splitDartFrom {G : FinGraph V} (R : RotSys G) {k : ℕ}
    (C : SimpleCycle G k) :
    Dart G ⊕ (Fin k ⊕ Fin k) → Dart (splitGraph R C)
  | Sum.inl d => oldEmb R C d
  | Sum.inr (Sum.inl i) => dFwdL R C i
  | Sum.inr (Sum.inr i) => dBwdR R C i
open Classical in

noncomputable def splitDartTo {G : FinGraph V} (R : RotSys G) {k : ℕ}
    (C : SimpleCycle G k) (e : Dart (splitGraph R C)) :
    Dart G ⊕ (Fin k ⊕ Fin k) :=
  if hL : ∃ i : Fin k, e = dFwdL R C i then
    Sum.inr (Sum.inl (Classical.choose hL))
  else if hR : ∃ i : Fin k, e = dBwdR R C i then
    Sum.inr (Sum.inr (Classical.choose hR))
  else
    Sum.inl ⟨(splitProj C e.1.1, splitProj C e.1.2), splitAdj_proj R C e.2⟩

theorem splitDartTo_from {G : FinGraph V} (R : RotSys G) {k : ℕ}
    (C : SimpleCycle G k) (x : Dart G ⊕ (Fin k ⊕ Fin k)) :
    splitDartTo R C (splitDartFrom R C x) = x := by
  classical
  cases x with
  | inr y =>
    cases y with
    | inl i =>
      have hL : ∃ j, dFwdL R C i = dFwdL R C j := ⟨i, rfl⟩
      unfold splitDartFrom splitDartTo
      rw [dif_pos hL]
      congr 2
      exact (dFwdL_inj R C (Classical.choose_spec hL)).symm
    | inr i =>
      have hnL : ¬ ∃ j, dBwdR R C i = dFwdL R C j := by
        rintro ⟨j, hj⟩
        have := congrArg (fun e : Dart (splitGraph R C) => e.1.1) hj
        simp [dBwdR, dFwdL] at this
      have hR : ∃ j, dBwdR R C i = dBwdR R C j := ⟨i, rfl⟩
      unfold splitDartFrom splitDartTo
      rw [dif_neg hnL, dif_pos hR]
      congr 2
      exact (dBwdR_inj R C (Classical.choose_spec hR)).symm
  | inl d =>
    by_cases hF : ∃ i, d = dFwd C i
    · obtain ⟨i, rfl⟩ := hF
      simp only [splitDartFrom, oldEmb_dFwd]
      have hnL : ¬ ∃ j, dFwdR R C i = dFwdL R C j := by
        rintro ⟨j, hj⟩
        have := congrArg (fun e : Dart (splitGraph R C) => e.1.1) hj
        simp [dFwdR, dFwdL] at this
      have hnR : ¬ ∃ j, dFwdR R C i = dBwdR R C j := by
        rintro ⟨j, hj⟩
        have h1 : i = j := Sum.inr.inj (congrArg (fun e : Dart (splitGraph R C) => e.1.1) hj)
        subst h1
        have h2 : nextIdx C.hk i = prevIdx C.hk i :=
          Sum.inr.inj (congrArg (fun e : Dart (splitGraph R C) => e.1.2) hj)
        exact nextIdx_ne_prevIdx C.hk i h2
      unfold splitDartTo
      rw [dif_neg hnL, dif_neg hnR]
      rfl
    · by_cases hB : ∃ i, d = dBwd C i
      · obtain ⟨i, rfl⟩ := hB
        simp only [splitDartFrom, oldEmb_dBwd]
        have hnL : ¬ ∃ j, dBwdL R C i = dFwdL R C j := by
          rintro ⟨j, hj⟩
          have h1 : i = j :=
            C.inj (Sum.inl.inj (congrArg (fun e : Dart (splitGraph R C) => e.1.1) hj))
          subst h1
          have h2 : prevIdx C.hk i = nextIdx C.hk i :=
            C.inj (Sum.inl.inj (congrArg (fun e : Dart (splitGraph R C) => e.1.2) hj))
          exact nextIdx_ne_prevIdx C.hk i h2.symm
        have hnR : ¬ ∃ j, dBwdL R C i = dBwdR R C j := by
          rintro ⟨j, hj⟩
          have := congrArg (fun e : Dart (splitGraph R C) => e.1.1) hj
          simp [dBwdL, dBwdR] at this
        unfold splitDartTo
        rw [dif_neg hnL, dif_neg hnR]
        rfl
      · have hnc : ¬ isCycleDart C d := fun ⟨i, hi⟩ =>
          hi.elim (fun hf => hF ⟨i, hf⟩) (fun hb => hB ⟨i, hb⟩)
        simp only [splitDartFrom, oldEmb_nonCycle R C hnc]
        have hnL : ¬ ∃ j, liftNonCycleDart R C d hnc = dFwdL R C j := by
          rintro ⟨j, hj⟩
          apply hnc
          refine ⟨j, Or.inl (Subtype.ext (Prod.ext ?_ ?_))⟩
          · have h1 : splitProj C (liftNonCycleDart R C d hnc).1.1 =
                splitProj C (dFwdL R C j).1.1 :=
              congrArg (fun e : Dart (splitGraph R C) => splitProj C e.1.1) hj
            have h1' : splitProj C (tailLift R C d) = splitProj C (dFwdL R C j).1.1 := h1
            rw [splitProj_tailLift] at h1'
            exact h1'
          · have h2 : splitProj C (liftNonCycleDart R C d hnc).1.2 =
                splitProj C (dFwdL R C j).1.2 :=
              congrArg (fun e : Dart (splitGraph R C) => splitProj C e.1.2) hj
            have h2' : splitProj C (tailLift R C (edgeFlip G d)) =
                splitProj C (dFwdL R C j).1.2 := h2
            rw [splitProj_tailLift] at h2'
            exact h2'
        have hnR : ¬ ∃ j, liftNonCycleDart R C d hnc = dBwdR R C j := by
          rintro ⟨j, hj⟩
          apply hnc
          refine ⟨j, Or.inr (Subtype.ext (Prod.ext ?_ ?_))⟩
          · have h1 : splitProj C (liftNonCycleDart R C d hnc).1.1 =
                splitProj C (dBwdR R C j).1.1 :=
              congrArg (fun e : Dart (splitGraph R C) => splitProj C e.1.1) hj
            have h1' : splitProj C (tailLift R C d) = splitProj C (dBwdR R C j).1.1 := h1
            rw [splitProj_tailLift] at h1'
            exact h1'
          · have h2 : splitProj C (liftNonCycleDart R C d hnc).1.2 =
                splitProj C (dBwdR R C j).1.2 :=
              congrArg (fun e : Dart (splitGraph R C) => splitProj C e.1.2) hj
            have h2' : splitProj C (tailLift R C (edgeFlip G d)) =
                splitProj C (dBwdR R C j).1.2 := h2
            rw [splitProj_tailLift] at h2'
            exact h2'
        unfold splitDartTo
        rw [dif_neg hnL, dif_neg hnR]
        congr 1
        apply Subtype.ext
        exact Prod.ext (splitProj_tailLift R C d) (splitProj_tailLift R C (edgeFlip G d))

theorem splitDartFrom_to {G : FinGraph V} (R : RotSys G) {k : ℕ}
    (C : SimpleCycle G k) (e : Dart (splitGraph R C)) :
    splitDartFrom R C (splitDartTo R C e) = e := by
  classical
  unfold splitDartTo
  split_ifs with hL hR
  · exact (Classical.choose_spec hL).symm
  · exact (Classical.choose_spec hR).symm
  · simp only [splitDartFrom]
    rcases e.2 with ⟨i, ⟨h1, h2⟩ | ⟨h1, h2⟩⟩ | ⟨i, ⟨h1, h2⟩ | ⟨h1, h2⟩⟩ |
        ⟨d, hnc, h1, h2⟩
    · exfalso
      exact hL ⟨i, Subtype.ext (Prod.ext h1 h2)⟩
    · have heq : (⟨(splitProj C e.1.1, splitProj C e.1.2), splitAdj_proj R C e.2⟩ : Dart G) =
          dBwd C (nextIdx C.hk i) :=
        Subtype.ext (Prod.ext
          (by show splitProj C e.1.1 = C.vert (nextIdx C.hk i); rw [h1]; rfl)
          (by show splitProj C e.1.2 = C.vert (prevIdx C.hk (nextIdx C.hk i))
              rw [h2, prevIdx_nextIdx]; rfl))
      rw [heq, oldEmb_dBwd]
      exact Subtype.ext (Prod.ext h1.symm
        (by show Sum.inl (C.vert (prevIdx C.hk (nextIdx C.hk i))) = e.1.2
            rw [prevIdx_nextIdx, h2]))
    · have heq : (⟨(splitProj C e.1.1, splitProj C e.1.2), splitAdj_proj R C e.2⟩ : Dart G) =
          dFwd C i :=
        Subtype.ext (Prod.ext
          (by show splitProj C e.1.1 = C.vert i; rw [h1]; rfl)
          (by show splitProj C e.1.2 = C.vert (nextIdx C.hk i); rw [h2]; rfl))
      rw [heq, oldEmb_dFwd]
      exact Subtype.ext (Prod.ext h1.symm h2.symm)
    · exfalso
      exact hR ⟨nextIdx C.hk i, Subtype.ext (Prod.ext h1
        (by show e.1.2 = Sum.inr (prevIdx C.hk (nextIdx C.hk i)); rw [prevIdx_nextIdx, h2]))⟩
    · have heq : (⟨(splitProj C e.1.1, splitProj C e.1.2), splitAdj_proj R C e.2⟩ : Dart G) =
          d :=
        Subtype.ext (Prod.ext
          (by show splitProj C e.1.1 = d.1.1; rw [← h1, splitProj_tailLift])
          (by show splitProj C e.1.2 = d.1.2; rw [← h2, splitProj_tailLift]; rfl))
      rw [heq, oldEmb_nonCycle R C hnc]
      exact Subtype.ext (Prod.ext h1 h2)

/-- Exact dart bijection `Dart (splitGraph R C) ≃ Dart G ⊕ (Fin k ⊕ Fin k)`. -/
noncomputable def splitDartEquiv {G : FinGraph V} (R : RotSys G) {k : ℕ}
    (C : SimpleCycle G k) :
    Dart (splitGraph R C) ≃ Dart G ⊕ (Fin k ⊕ Fin k) where
  toFun := splitDartTo R C
  invFun := splitDartFrom R C
  left_inv := splitDartFrom_to R C
  right_inv := splitDartTo_from R C
open Classical in

noncomputable def rotBFun {G : FinGraph V} {k : ℕ} (C : SimpleCycle G k) :
    Dart G ⊕ (Fin k ⊕ Fin k) → Dart G ⊕ (Fin k ⊕ Fin k)
  | Sum.inl d =>
      if hF : ∃ i, d = dFwd C i then Sum.inr (Sum.inr (Classical.choose hF))
      else if hB : ∃ i, d = dBwd C i then Sum.inr (Sum.inl (Classical.choose hB))
      else Sum.inl d
  | Sum.inr (Sum.inl i) => Sum.inl (dFwd C i)
  | Sum.inr (Sum.inr i) => Sum.inl (dBwd C i)
open Classical in

noncomputable def rotBInvFun {G : FinGraph V} {k : ℕ} (C : SimpleCycle G k) :
    Dart G ⊕ (Fin k ⊕ Fin k) → Dart G ⊕ (Fin k ⊕ Fin k)
  | Sum.inl d =>
      if hF : ∃ i, d = dFwd C i then Sum.inr (Sum.inl (Classical.choose hF))
      else if hB : ∃ i, d = dBwd C i then Sum.inr (Sum.inr (Classical.choose hB))
      else Sum.inl d
  | Sum.inr (Sum.inl i) => Sum.inl (dBwd C i)
  | Sum.inr (Sum.inr i) => Sum.inl (dFwd C i)

theorem not_exists_dBwd_eq_dFwd {G : FinGraph V} {k : ℕ} (C : SimpleCycle G k) (i : Fin k) :
    ¬ ∃ j, dBwd C i = dFwd C j :=
  fun ⟨j, hj⟩ => dFwd_ne_dBwd_any C j i hj.symm

theorem choose_dFwd {G : FinGraph V} {k : ℕ} (C : SimpleCycle G k) (i : Fin k)
    (h : ∃ j, dFwd C i = dFwd C j) : Classical.choose h = i :=
  (dFwd_inj C (Classical.choose_spec h)).symm

theorem choose_dBwd {G : FinGraph V} {k : ℕ} (C : SimpleCycle G k) (i : Fin k)
    (h : ∃ j, dBwd C i = dBwd C j) : Classical.choose h = i :=
  (dBwd_inj C (Classical.choose_spec h)).symm

theorem rotBFun_dFwd {G : FinGraph V} {k : ℕ} (C : SimpleCycle G k) (i : Fin k) :
    rotBFun C (Sum.inl (dFwd C i)) = Sum.inr (Sum.inr i) := by
  have hex : ∃ j, dFwd C i = dFwd C j := ⟨i, rfl⟩
  simp only [rotBFun]
  rw [dif_pos hex, choose_dFwd C i hex]

theorem rotBFun_dBwd {G : FinGraph V} {k : ℕ} (C : SimpleCycle G k) (i : Fin k) :
    rotBFun C (Sum.inl (dBwd C i)) = Sum.inr (Sum.inl i) := by
  have hex : ∃ j, dBwd C i = dBwd C j := ⟨i, rfl⟩
  simp only [rotBFun]
  rw [dif_neg (not_exists_dBwd_eq_dFwd C i), dif_pos hex, choose_dBwd C i hex]

theorem rotBFun_nonCycle {G : FinGraph V} {k : ℕ} (C : SimpleCycle G k) {d : Dart G}
    (hnc : ¬ isCycleDart C d) : rotBFun C (Sum.inl d) = Sum.inl d := by
  have hnF : ¬ ∃ j, d = dFwd C j := fun ⟨j, hj⟩ => hnc ⟨j, Or.inl hj⟩
  have hnB : ¬ ∃ j, d = dBwd C j := fun ⟨j, hj⟩ => hnc ⟨j, Or.inr hj⟩
  simp only [rotBFun]
  rw [dif_neg hnF, dif_neg hnB]

theorem rotBInvFun_dFwd {G : FinGraph V} {k : ℕ} (C : SimpleCycle G k) (i : Fin k) :
    rotBInvFun C (Sum.inl (dFwd C i)) = Sum.inr (Sum.inl i) := by
  have hex : ∃ j, dFwd C i = dFwd C j := ⟨i, rfl⟩
  simp only [rotBInvFun]
  rw [dif_pos hex, choose_dFwd C i hex]

theorem rotBInvFun_dBwd {G : FinGraph V} {k : ℕ} (C : SimpleCycle G k) (i : Fin k) :
    rotBInvFun C (Sum.inl (dBwd C i)) = Sum.inr (Sum.inr i) := by
  have hex : ∃ j, dBwd C i = dBwd C j := ⟨i, rfl⟩
  simp only [rotBInvFun]
  rw [dif_neg (not_exists_dBwd_eq_dFwd C i), dif_pos hex, choose_dBwd C i hex]

theorem rotBInvFun_nonCycle {G : FinGraph V} {k : ℕ} (C : SimpleCycle G k) {d : Dart G}
    (hnc : ¬ isCycleDart C d) : rotBInvFun C (Sum.inl d) = Sum.inl d := by
  have hnF : ¬ ∃ j, d = dFwd C j := fun ⟨j, hj⟩ => hnc ⟨j, Or.inl hj⟩
  have hnB : ¬ ∃ j, d = dBwd C j := fun ⟨j, hj⟩ => hnc ⟨j, Or.inr hj⟩
  simp only [rotBInvFun]
  rw [dif_neg hnF, dif_neg hnB]

/-- Three-way case split on an old dart. -/
theorem dart_trichotomy {G : FinGraph V} {k : ℕ} (C : SimpleCycle G k) (d : Dart G) :
    (∃ i, d = dFwd C i) ∨ (∃ i, d = dBwd C i) ∨ ¬ isCycleDart C d := by
  by_cases hF : ∃ i, d = dFwd C i
  · exact Or.inl hF
  · by_cases hB : ∃ i, d = dBwd C i
    · exact Or.inr (Or.inl hB)
    · exact Or.inr (Or.inr fun ⟨i, hi⟩ =>
        hi.elim (fun hf => hF ⟨i, hf⟩) (fun hb => hB ⟨i, hb⟩))

noncomputable def rotB {G : FinGraph V} {k : ℕ} (C : SimpleCycle G k) :
    Equiv.Perm (Dart G ⊕ (Fin k ⊕ Fin k)) where
  toFun := rotBFun C
  invFun := rotBInvFun C
  left_inv x := by
    rcases x with d | i | i
    · rcases dart_trichotomy C d with ⟨i, rfl⟩ | ⟨i, rfl⟩ | hnc
      · rw [rotBFun_dFwd]; rfl
      · rw [rotBFun_dBwd]; rfl
      · rw [rotBFun_nonCycle C hnc, rotBInvFun_nonCycle C hnc]
    · show rotBInvFun C (Sum.inl (dFwd C i)) = _
      rw [rotBInvFun_dFwd]
    · show rotBInvFun C (Sum.inl (dBwd C i)) = _
      rw [rotBInvFun_dBwd]
  right_inv x := by
    rcases x with d | i | i
    · rcases dart_trichotomy C d with ⟨i, rfl⟩ | ⟨i, rfl⟩ | hnc
      · rw [rotBInvFun_dFwd]; rfl
      · rw [rotBInvFun_dBwd]; rfl
      · rw [rotBInvFun_nonCycle C hnc, rotBFun_nonCycle C hnc]
    · show rotBFun C (Sum.inl (dBwd C i)) = _
      rw [rotBFun_dBwd]
    · show rotBFun C (Sum.inl (dFwd C i)) = _
      rw [rotBFun_dFwd]

/-- Model of the split rotation on `Dart G ⊕ (Fin k ⊕ Fin k)`. -/
noncomputable def rotModel {G : FinGraph V} (R : RotSys G) {k : ℕ}
    (C : SimpleCycle G k) : Equiv.Perm (Dart G ⊕ (Fin k ⊕ Fin k)) :=
  sumPerm R.rot 1 * rotB C

theorem rotModel_dFwd {G : FinGraph V} (R : RotSys G) {k : ℕ}
    (C : SimpleCycle G k) (i : Fin k) :
    rotModel R C (Sum.inl (dFwd C i)) = Sum.inr (Sum.inr i) := by
  show sumPerm R.rot 1 (rotBFun C (Sum.inl (dFwd C i))) = _
  rw [rotBFun_dFwd]; rfl

theorem rotModel_dBwd {G : FinGraph V} (R : RotSys G) {k : ℕ}
    (C : SimpleCycle G k) (i : Fin k) :
    rotModel R C (Sum.inl (dBwd C i)) = Sum.inr (Sum.inl i) := by
  show sumPerm R.rot 1 (rotBFun C (Sum.inl (dBwd C i))) = _
  rw [rotBFun_dBwd]; rfl

theorem rotModel_nonCycle {G : FinGraph V} (R : RotSys G) {k : ℕ}
    (C : SimpleCycle G k) {d : Dart G} (hnc : ¬ isCycleDart C d) :
    rotModel R C (Sum.inl d) = Sum.inl (R.rot d) := by
  show sumPerm R.rot 1 (rotBFun C (Sum.inl d)) = _
  rw [rotBFun_nonCycle C hnc]; rfl

theorem rotModel_fwdL {G : FinGraph V} (R : RotSys G) {k : ℕ}
    (C : SimpleCycle G k) (i : Fin k) :
    rotModel R C (Sum.inr (Sum.inl i)) = Sum.inl (R.rot (dFwd C i)) := rfl

theorem rotModel_bwdR {G : FinGraph V} (R : RotSys G) {k : ℕ}
    (C : SimpleCycle G k) (i : Fin k) :
    rotModel R C (Sum.inr (Sum.inr i)) = Sum.inl (R.rot (dBwd C i)) := rfl

/-- The split rotation permutation, obtained by conjugating `rotModel`. -/
noncomputable def splitRot {G : FinGraph V} (R : RotSys G) {k : ℕ}
    (C : SimpleCycle G k) : Equiv.Perm (Dart (splitGraph R C)) :=
  (splitDartEquiv R C).trans ((rotModel R C).trans (splitDartEquiv R C).symm)

theorem splitRot_apply {G : FinGraph V} (R : RotSys G) {k : ℕ}
    (C : SimpleCycle G k) (e : Dart (splitGraph R C)) :
    splitRot R C e =
      (splitDartEquiv R C).symm (rotModel R C (splitDartEquiv R C e)) := rfl

/-- Non-cycle characterization for strictly interior powers in the fibre of `C.vert i`. -/
theorem not_isCycleDart_of_pow_range {G : FinGraph V} (R : RotSys G) {k : ℕ}
    (C : SimpleCycle G k) (i : Fin k) {j : ℕ}
    (hj0 : 0 < j) (hjN : j < periodOf R.rot (dFwd C i))
    (hjm : j ≠ distTo R.rot (dFwd C i) (dBwd C i) (R.rot_cycles _ _ rfl)) :
    ¬ isCycleDart C ((R.rot ^ j) (dFwd C i)) := by
  have htail : ((R.rot ^ j) (dFwd C i)).1.1 = C.vert i :=
    rot_pow_tail R R.rot R.rot_tail j (dFwd C i)
  rintro ⟨i', hf | hb⟩
  · have hii : i' = i :=
      C.inj ((congrArg (fun d : Dart G => d.1.1) hf).symm.trans htail)
    rw [hii] at hf
    have h0 := injOn_pow_period R.rot (dFwd C i)
      (Finset.mem_coe.mpr (Finset.mem_Iio.mpr hjN))
      (Finset.mem_coe.mpr (Finset.mem_Iio.mpr (periodOf_spec R.rot (dFwd C i)).1))
      (by simpa using hf)
    omega
  · have hii : i' = i :=
      C.inj ((congrArg (fun d : Dart G => d.1.1) hb).symm.trans htail)
    rw [hii] at hb
    have hm := distTo_lt (R.rot_cycles (dFwd C i) (dBwd C i) rfl)
    have hm_eq := injOn_pow_period R.rot (dFwd C i)
      (Finset.mem_coe.mpr (Finset.mem_Iio.mpr hjN))
      (Finset.mem_coe.mpr (Finset.mem_Iio.mpr hm))
      (hb.trans (distTo_spec (R.rot_cycles (dFwd C i) (dBwd C i) rfl)).symm)
    exact hjm hm_eq

/-- Tail preservation for `splitRot`. -/
theorem splitRot_tail {G : FinGraph V} (R : RotSys G) {k : ℕ}
    (C : SimpleCycle G k) (e : Dart (splitGraph R C)) :
    (splitRot R C e).1.1 = e.1.1 := by
  set x := splitDartEquiv R C e with hxdef
  have he : e = splitDartFrom R C x := by
    rw [hxdef]; exact (splitDartFrom_to R C e).symm
  rw [splitRot_apply, ← hxdef, he]
  show (splitDartFrom R C (rotModel R C x)).1.1 = (splitDartFrom R C x).1.1
  cases x with
  | inr y =>
    cases y with
    | inl i =>
      rw [rotModel_fwdL]
      show (oldEmb R C (R.rot (dFwd C i))).1.1 = Sum.inl (C.vert i)
      set m := distTo R.rot (dFwd C i) (dBwd C i) (R.rot_cycles _ _ rfl)
      have hmpos : 0 < m := distTo_pos_of_ne _ (dFwd_ne_dBwd C i).symm
      have hmlt : m < periodOf R.rot (dFwd C i) := distTo_lt _
      by_cases hm1 : m = 1
      · have hstep : R.rot (dFwd C i) = dBwd C i := by
          have hs : (R.rot ^ m) (dFwd C i) = dBwd C i := distTo_spec _
          rwa [hm1, pow_one] at hs
        rw [hstep, oldEmb_dBwd]; rfl
      · have h1lt : 1 < periodOf R.rot (dFwd C i) := by omega
        have hnc : ¬ isCycleDart C (R.rot (dFwd C i)) := by
          simpa [pow_one] using not_isCycleDart_of_pow_range R C i (j := 1)
            (by omega) h1lt (by omega)
        rw [oldEmb_nonCycle R C hnc]
        have ht : (R.rot (dFwd C i)).1.1 = C.vert i := R.rot_tail _
        have hdist : distTo R.rot (dFwd C i) (R.rot (dFwd C i))
            (R.rot_cycles _ _ ht.symm) = 1 :=
          distTo_eq_of_lt_period h1lt (pow_one R.rot ▸ rfl) _
        exact tailLift_of_cycle_left R C ht (by unfold isLeftDart; omega)
    | inr i =>
      rw [rotModel_bwdR]
      show (oldEmb R C (R.rot (dBwd C i))).1.1 = Sum.inr i
      set m := distTo R.rot (dFwd C i) (dBwd C i) (R.rot_cycles _ _ rfl)
      set N := periodOf R.rot (dFwd C i)
      have hmpos : 0 < m := distTo_pos_of_ne _ (dFwd_ne_dBwd C i).symm
      have hmlt : m < N := distTo_lt _
      have hpow : (R.rot ^ (m + 1)) (dFwd C i) = R.rot (dBwd C i) := by
        rw [pow_succ', Equiv.Perm.mul_apply, distTo_spec]
      by_cases hmN : m + 1 = N
      · have hstep : R.rot (dBwd C i) = dFwd C i := by
          rw [← hpow, hmN]; exact (periodOf_spec R.rot (dFwd C i)).2
        rw [hstep, oldEmb_dFwd]; rfl
      · have hltN : m + 1 < N := by omega
        have hnc : ¬ isCycleDart C (R.rot (dBwd C i)) := by
          rw [← hpow]
          exact not_isCycleDart_of_pow_range R C i (by omega) hltN (by omega)
        rw [oldEmb_nonCycle R C hnc]
        have ht : (R.rot (dBwd C i)).1.1 = C.vert i := R.rot_tail _
        have hdist : distTo R.rot (dFwd C i) (R.rot (dBwd C i))
            (R.rot_cycles _ _ ht.symm) = m + 1 :=
          distTo_eq_of_lt_period hltN hpow _
        exact tailLift_of_cycle_right R C ht (by unfold isLeftDart; omega)
  | inl d =>
    by_cases hF : ∃ i, d = dFwd C i
    · obtain ⟨i, rfl⟩ := hF
      rw [rotModel_dFwd]; simp [splitDartFrom, oldEmb_dFwd, dFwdR, dBwdR]
    · by_cases hB : ∃ i, d = dBwd C i
      · obtain ⟨i, rfl⟩ := hB
        rw [rotModel_dBwd]; simp [splitDartFrom, oldEmb_dBwd, dBwdL, dFwdL]
      · have hnc : ¬ isCycleDart C d := fun ⟨i, hi⟩ =>
          hi.elim (fun hf => hF ⟨i, hf⟩) (fun hb => hB ⟨i, hb⟩)
        rw [rotModel_nonCycle R C hnc]
        show (oldEmb R C (R.rot d)).1.1 = (oldEmb R C d).1.1
        rw [oldEmb_nonCycle R C hnc]
        by_cases hC : ∃ i : Fin k, d.1.1 = C.vert i
        · obtain ⟨i, ht⟩ := hC
          set m := distTo R.rot (dFwd C i) (dBwd C i) (R.rot_cycles _ _ rfl)
          set N := periodOf R.rot (dFwd C i)
          set j := distTo R.rot (dFwd C i) d (R.rot_cycles _ _ ht.symm)
          have hjpos : 0 < j :=
            distTo_pos_of_ne _ (fun h => hnc ⟨i, Or.inl h⟩)
          have hjlt : j < N := distTo_lt _
          have hjm : j ≠ m := fun h => by
            apply hnc; refine ⟨i, Or.inr ?_⟩
            have h1 : (R.rot ^ j) (dFwd C i) = d := distTo_spec _
            have h2 : (R.rot ^ m) (dFwd C i) = dBwd C i := distTo_spec _
            rw [h] at h1
            exact h1.symm.trans h2
          have hpow : (R.rot ^ (j + 1)) (dFwd C i) = R.rot d := by
            rw [pow_succ', Equiv.Perm.mul_apply, distTo_spec]
          have htr : (R.rot d).1.1 = C.vert i := (R.rot_tail d).trans ht
          by_cases hL : isLeftDart R C i d ht
          · have hjL : j < m := hL
            rw [show (liftNonCycleDart R C d hnc).1.1 = Sum.inl (C.vert i) from
              tailLift_of_cycle_left R C ht hL]
            by_cases hj1m : j + 1 = m
            · have hstep : R.rot d = dBwd C i := by
                rw [← hpow, hj1m]; exact distTo_spec _
              rw [hstep, oldEmb_dBwd]; rfl
            · have hltN : j + 1 < N := lt_trans (by omega : j + 1 < m) (distTo_lt _)
              have hnc' : ¬ isCycleDart C (R.rot d) := by
                rw [← hpow]
                exact not_isCycleDart_of_pow_range R C i (by omega) hltN (by omega)
              rw [oldEmb_nonCycle R C hnc']
              have hdist : distTo R.rot (dFwd C i) (R.rot d)
                  (R.rot_cycles _ _ htr.symm) = j + 1 :=
                distTo_eq_of_lt_period hltN hpow _
              exact tailLift_of_cycle_left R C htr (by unfold isLeftDart; omega)
          · have hjR : m < j := by unfold isLeftDart at hL; omega
            rw [show (liftNonCycleDart R C d hnc).1.1 = Sum.inr i from
              tailLift_of_cycle_right R C ht hL]
            by_cases hj1N : j + 1 = N
            · have hstep : R.rot d = dFwd C i := by
                rw [← hpow, hj1N]; exact (periodOf_spec R.rot (dFwd C i)).2
              rw [hstep, oldEmb_dFwd]; rfl
            · have hltN : j + 1 < N := by omega
              have hnc' : ¬ isCycleDart C (R.rot d) := by
                rw [← hpow]
                exact not_isCycleDart_of_pow_range R C i (by omega) hltN (by omega)
              rw [oldEmb_nonCycle R C hnc']
              have hdist : distTo R.rot (dFwd C i) (R.rot d)
                  (R.rot_cycles _ _ htr.symm) = j + 1 :=
                distTo_eq_of_lt_period hltN hpow _
              exact tailLift_of_cycle_right R C htr (by unfold isLeftDart; omega)
        · push_neg at hC
          have hCr : ∀ i : Fin k, (R.rot d).1.1 ≠ C.vert i := by
            intro i; rw [R.rot_tail]; exact hC i
          have hnc' : ¬ isCycleDart C (R.rot d) := by
            rintro ⟨i, hf | hb⟩
            · exact hCr i (congrArg (fun z : Dart G => z.1.1) hf)
            · exact hCr i (congrArg (fun z : Dart G => z.1.1) hb)
          rw [oldEmb_nonCycle R C hnc']
          show tailLift R C (R.rot d) = tailLift R C d
          rw [tailLift_of_not_cycle R C hCr, tailLift_of_not_cycle R C hC, R.rot_tail]

/-- Rotation distance from `dFwd C i` to `dBwd C i` at `C.vert i`. -/
noncomputable def mI {G : FinGraph V} (R : RotSys G) {k : ℕ} (C : SimpleCycle G k)
    (i : Fin k) : ℕ :=
  distTo R.rot (dFwd C i) (dBwd C i) (R.rot_cycles _ _ rfl)

theorem mI_spec {G : FinGraph V} (R : RotSys G) {k : ℕ} (C : SimpleCycle G k) (i : Fin k) :
    (R.rot ^ mI R C i) (dFwd C i) = dBwd C i := distTo_spec _

theorem mI_pos {G : FinGraph V} (R : RotSys G) {k : ℕ} (C : SimpleCycle G k) (i : Fin k) :
    0 < mI R C i := distTo_pos_of_ne _ (dFwd_ne_dBwd C i).symm

theorem mI_lt {G : FinGraph V} (R : RotSys G) {k : ℕ} (C : SimpleCycle G k) (i : Fin k) :
    mI R C i < periodOf R.rot (dFwd C i) := distTo_lt _

theorem splitRot_pow_from {G : FinGraph V} (R : RotSys G) {k : ℕ} (C : SimpleCycle G k)
    (n : ℕ) (x : Dart G ⊕ (Fin k ⊕ Fin k)) :
    (splitRot R C ^ n) (splitDartFrom R C x) = splitDartFrom R C ((rotModel R C ^ n) x) := by
  have h := pow_conj_nat (splitDartEquiv R C).symm (rotModel R C) (splitRot R C)
    (fun _ => rfl) n (splitDartFrom R C x)
  rw [h]
  show splitDartFrom R C ((rotModel R C ^ n) (splitDartTo R C (splitDartFrom R C x))) = _
  rw [splitDartTo_from]

theorem splitDartFrom_inl {G : FinGraph V} (R : RotSys G) {k : ℕ} (C : SimpleCycle G k)
    (d : Dart G) : splitDartFrom R C (Sum.inl d) = oldEmb R C d := rfl

/-- Model orbit from the Right base `Sum.inr (Sum.inr i)`. -/
theorem model_orbit_R {G : FinGraph V} (R : RotSys G) {k : ℕ} (C : SimpleCycle G k)
    (i : Fin k) : ∀ t : ℕ, 1 ≤ t → t ≤ periodOf R.rot (dFwd C i) - mI R C i →
      (rotModel R C ^ t) (Sum.inr (Sum.inr i)) =
        Sum.inl ((R.rot ^ (mI R C i + t)) (dFwd C i)) := by
  have hmlt := mI_lt R C i
  intro t
  induction t with
  | zero => intro h _; omega
  | succ t ih =>
    intro _ htN
    by_cases ht0 : t = 0
    · subst ht0
      rw [pow_one, rotModel_bwdR, pow_succ', Equiv.Perm.mul_apply, mI_spec]
    · have ih' := ih (by omega) (by omega)
      have hnc : ¬ isCycleDart C ((R.rot ^ (mI R C i + t)) (dFwd C i)) :=
        not_isCycleDart_of_pow_range R C i (by omega) (by omega)
          (by show mI R C i + t ≠ mI R C i; omega)
      rw [pow_succ', Equiv.Perm.mul_apply, ih', rotModel_nonCycle R C hnc,
        ← Nat.add_assoc, pow_succ' R.rot, Equiv.Perm.mul_apply]

/-- Model orbit from the Left base `Sum.inr (Sum.inl i)`. -/
theorem model_orbit_L {G : FinGraph V} (R : RotSys G) {k : ℕ} (C : SimpleCycle G k)
    (i : Fin k) : ∀ t : ℕ, 1 ≤ t → t ≤ mI R C i →
      (rotModel R C ^ t) (Sum.inr (Sum.inl i)) = Sum.inl ((R.rot ^ t) (dFwd C i)) := by
  have hmlt := mI_lt R C i
  intro t
  induction t with
  | zero => intro h _; omega
  | succ t ih =>
    intro _ htm
    by_cases ht0 : t = 0
    · subst ht0
      rw [pow_one, pow_one, rotModel_fwdL]
    · have ih' := ih (by omega) (by omega)
      have hnc : ¬ isCycleDart C ((R.rot ^ t) (dFwd C i)) :=
        not_isCycleDart_of_pow_range R C i (by omega) (by omega)
          (by show t ≠ mI R C i; omega)
      rw [pow_succ', Equiv.Perm.mul_apply, ih', rotModel_nonCycle R C hnc,
        pow_succ' R.rot, Equiv.Perm.mul_apply]

/-- Model orbit at a vertex off the cycle: the model is `R.rot`. -/
theorem model_orbit_off {G : FinGraph V} (R : RotSys G) {k : ℕ} (C : SimpleCycle G k)
    {v : V} (hv : ∀ i : Fin k, v ≠ C.vert i) :
    ∀ (n : ℕ) (d : Dart G), d.1.1 = v →
      (rotModel R C ^ n) (Sum.inl d) = Sum.inl ((R.rot ^ n) d) := by
  intro n
  induction n with
  | zero => intro d _; rfl
  | succ n ih =>
    intro d hd
    have hnc : ¬ isCycleDart C d := by
      rintro ⟨j, hf | hb⟩
      · exact hv j (hd.symm.trans (congrArg (fun z : Dart G => z.1.1) hf))
      · exact hv j (hd.symm.trans (congrArg (fun z : Dart G => z.1.1) hb))
    rw [pow_succ, Equiv.Perm.mul_apply, rotModel_nonCycle R C hnc,
      ih (R.rot d) ((R.rot_tail d).trans hd), pow_succ R.rot, Equiv.Perm.mul_apply]

theorem tail_lift_eq {G : FinGraph V} (R : RotSys G) {k : ℕ} (C : SimpleCycle G k)
    {d : Dart G} (hnc : ¬ isCycleDart C d) :
    (oldEmb R C d).1.1 = tailLift R C d := by
  rw [oldEmb_nonCycle R C hnc]; rfl

/-- Every model dart over the Right copy `Sum.inr i` is reached from its base. -/
theorem model_reach_R {G : FinGraph V} (R : RotSys G) {k : ℕ} (C : SimpleCycle G k)
    (i : Fin k) (x : Dart G ⊕ (Fin k ⊕ Fin k))
    (hx : (splitDartFrom R C x).1.1 = Sum.inr i) :
    ∃ n : ℕ, (rotModel R C ^ n) (Sum.inr (Sum.inr i)) = x := by
  have hmlt := mI_lt R C i
  rcases x with d | j | j
  · rw [splitDartFrom_inl] at hx
    rcases dart_trichotomy C d with ⟨j, rfl⟩ | ⟨j, rfl⟩ | hnc
    · rw [oldEmb_dFwd] at hx
      change Sum.inr j = Sum.inr i at hx
      rw [Sum.inr.inj hx]
      refine ⟨periodOf R.rot (dFwd C i) - mI R C i, ?_⟩
      rw [model_orbit_R R C i _ (by omega) le_rfl, Nat.add_sub_cancel' hmlt.le,
        (periodOf_spec R.rot (dFwd C i)).2]
    · rw [oldEmb_dBwd] at hx
      change Sum.inl (C.vert j) = Sum.inr i at hx
      cases hx
    · rw [tail_lift_eq R C hnc] at hx
      have htd : d.1.1 = C.vert i := by
        rw [← splitProj_tailLift R C d, hx]; rfl
      have hnL : ¬ isLeftDart R C i d htd := by
        intro hL
        rw [tailLift_of_cycle_left R C htd hL] at hx
        cases hx
      have hj : ¬ distTo R.rot (dFwd C i) d (R.rot_cycles _ _ htd.symm) < mI R C i := hnL
      have hspec : (R.rot ^ distTo R.rot (dFwd C i) d (R.rot_cycles _ _ htd.symm))
          (dFwd C i) = d := distTo_spec _
      have hjlt : distTo R.rot (dFwd C i) d (R.rot_cycles _ _ htd.symm) <
          periodOf R.rot (dFwd C i) := distTo_lt _
      have hjm : distTo R.rot (dFwd C i) d (R.rot_cycles _ _ htd.symm) ≠ mI R C i := by
        intro h
        apply hnc
        refine ⟨i, Or.inr ?_⟩
        rw [h] at hspec
        rw [← hspec, mI_spec]
      generalize distTo R.rot (dFwd C i) d (R.rot_cycles _ _ htd.symm) = j at hj hspec hjlt hjm
      refine ⟨j - mI R C i, ?_⟩
      rw [model_orbit_R R C i _ (by omega) (by omega), Nat.add_sub_cancel' (by omega), hspec]
  · change Sum.inl (C.vert j) = Sum.inr i at hx
    cases hx
  · change Sum.inr j = Sum.inr i at hx
    rw [Sum.inr.inj hx]
    exact ⟨0, rfl⟩

/-- Every model dart over the Left copy `Sum.inl (C.vert i)` is reached from its base. -/
theorem model_reach_L {G : FinGraph V} (R : RotSys G) {k : ℕ} (C : SimpleCycle G k)
    (i : Fin k) (x : Dart G ⊕ (Fin k ⊕ Fin k))
    (hx : (splitDartFrom R C x).1.1 = Sum.inl (C.vert i)) :
    ∃ n : ℕ, (rotModel R C ^ n) (Sum.inr (Sum.inl i)) = x := by
  rcases x with d | j | j
  · rw [splitDartFrom_inl] at hx
    rcases dart_trichotomy C d with ⟨j, rfl⟩ | ⟨j, rfl⟩ | hnc
    · rw [oldEmb_dFwd] at hx
      change Sum.inr j = Sum.inl (C.vert i) at hx
      cases hx
    · rw [oldEmb_dBwd] at hx
      change Sum.inl (C.vert j) = Sum.inl (C.vert i) at hx
      rw [C.inj (Sum.inl.inj hx)]
      exact ⟨mI R C i, by rw [model_orbit_L R C i _ (mI_pos R C i) le_rfl, mI_spec]⟩
    · rw [tail_lift_eq R C hnc] at hx
      have htd : d.1.1 = C.vert i := by
        rw [← splitProj_tailLift R C d, hx]; rfl
      have hL : isLeftDart R C i d htd := by
        by_contra hnL
        rw [tailLift_of_cycle_right R C htd hnL] at hx
        cases hx
      have hj : distTo R.rot (dFwd C i) d (R.rot_cycles _ _ htd.symm) < mI R C i := hL
      have hspec : (R.rot ^ distTo R.rot (dFwd C i) d (R.rot_cycles _ _ htd.symm))
          (dFwd C i) = d := distTo_spec _
      have hjpos : 0 < distTo R.rot (dFwd C i) d (R.rot_cycles _ _ htd.symm) :=
        distTo_pos_of_ne _ (fun h => hnc ⟨i, Or.inl h⟩)
      generalize distTo R.rot (dFwd C i) d (R.rot_cycles _ _ htd.symm) = j at hj hspec hjpos
      exact ⟨j, by rw [model_orbit_L R C i j hjpos hj.le, hspec]⟩
  · change Sum.inl (C.vert j) = Sum.inl (C.vert i) at hx
    rw [C.inj (Sum.inl.inj hx)]
    exact ⟨0, rfl⟩
  · change Sum.inr j = Sum.inl (C.vert i) at hx
    cases hx

/-- Over a vertex off the cycle, every model dart is an old dart with that tail. -/
theorem model_reach_off {G : FinGraph V} (R : RotSys G) {k : ℕ} (C : SimpleCycle G k)
    {v : V} (hv : ∀ i : Fin k, v ≠ C.vert i) (x : Dart G ⊕ (Fin k ⊕ Fin k))
    (hx : (splitDartFrom R C x).1.1 = Sum.inl v) :
    ∃ d : Dart G, d.1.1 = v ∧ x = Sum.inl d := by
  rcases x with d | j | j
  · rw [splitDartFrom_inl] at hx
    rcases dart_trichotomy C d with ⟨j, rfl⟩ | ⟨j, rfl⟩ | hnc
    · rw [oldEmb_dFwd] at hx
      change Sum.inr j = Sum.inl v at hx
      cases hx
    · rw [oldEmb_dBwd] at hx
      change Sum.inl (C.vert j) = Sum.inl v at hx
      exact absurd (Sum.inl.inj hx).symm (hv j)
    · rw [tail_lift_eq R C hnc] at hx
      refine ⟨d, ?_, rfl⟩
      rw [← splitProj_tailLift R C d, hx]; rfl
  · change Sum.inl (C.vert j) = Sum.inl v at hx
    exact absurd (Sum.inl.inj hx).symm (hv j)
  · change Sum.inr j = Sum.inl v at hx
    cases hx

/-- Fibre transitivity for `splitRot`. -/
theorem splitRot_cycles {G : FinGraph V} (R : RotSys G) {k : ℕ}
    (C : SimpleCycle G k) (e₁ e₂ : Dart (splitGraph R C))
    (ht : e₁.1.1 = e₂.1.1) : ∃ n : ℕ, (splitRot R C ^ n) e₁ = e₂ := by
  obtain ⟨x₁, rfl⟩ : ∃ x, splitDartFrom R C x = e₁ := ⟨_, splitDartFrom_to R C e₁⟩
  obtain ⟨x₂, rfl⟩ : ∃ x, splitDartFrom R C x = e₂ := ⟨_, splitDartFrom_to R C e₂⟩
  suffices hm : ∃ n : ℕ, (rotModel R C ^ n) x₁ = x₂ by
    obtain ⟨n, hn⟩ := hm
    exact ⟨n, by rw [splitRot_pow_from, hn]⟩
  have key : ∀ b, (∃ n : ℕ, (rotModel R C ^ n) b = x₁) →
      (∃ n : ℕ, (rotModel R C ^ n) b = x₂) → ∃ n : ℕ, (rotModel R C ^ n) x₁ = x₂ := by
    rintro b ⟨n₁, hn₁⟩ ⟨n₂, hn₂⟩
    have h1 : Equiv.Perm.SameCycle (rotModel R C) b x₁ :=
      ⟨(n₁ : ℤ), by rw [zpow_natCast]; exact hn₁⟩
    have h2 : Equiv.Perm.SameCycle (rotModel R C) b x₂ :=
      ⟨(n₂ : ℤ), by rw [zpow_natCast]; exact hn₂⟩
    exact sameCycle_nat (h1.symm.trans h2)
  rcases hu : (splitDartFrom R C x₁).1.1 with v | i
  · by_cases hv : ∃ i : Fin k, v = C.vert i
    · obtain ⟨i, rfl⟩ := hv
      exact key _ (model_reach_L R C i x₁ hu) (model_reach_L R C i x₂ (ht.symm.trans hu))
    · have hv' : ∀ i : Fin k, v ≠ C.vert i := fun i h => hv ⟨i, h⟩
      obtain ⟨d₁, hd₁, rfl⟩ := model_reach_off R C hv' x₁ hu
      obtain ⟨d₂, hd₂, rfl⟩ := model_reach_off R C hv' x₂ (ht.symm.trans hu)
      obtain ⟨n, hn⟩ := R.rot_cycles d₁ d₂ (hd₁.trans hd₂.symm)
      exact ⟨n, by rw [model_orbit_off R C hv' n d₁ hd₁, hn]⟩
  · exact key _ (model_reach_R R C i x₁ hu) (model_reach_R R C i x₂ (ht.symm.trans hu))

/-- THE SPLIT ROTATION SYSTEM, unconditional on any simple cycle. -/
noncomputable def splitRotSys {G : FinGraph V} (R : RotSys G) {k : ℕ}
    (C : SimpleCycle G k) : RotSys (splitGraph R C) where
  rot := splitRot R C
  rot_tail := splitRot_tail R C
  rot_cycles := splitRot_cycles R C

/-- Block-diagonal face model: `facePerm R` on old darts plus two fresh k-cycles. -/
def splitFaceModel {G : FinGraph V} (R : RotSys G) {k : ℕ}
    (C : SimpleCycle G k) : Equiv.Perm (Dart G ⊕ (Fin k ⊕ Fin k)) :=
  sumPerm (facePerm R)
    (sumPerm
      ⟨nextIdx C.hk, prevIdx C.hk, prevIdx_nextIdx C.hk, nextIdx_prevIdx C.hk⟩
      ⟨prevIdx C.hk, nextIdx C.hk, nextIdx_prevIdx C.hk, prevIdx_nextIdx C.hk⟩)

/-- EXACT FACE CONJUGATION: `facePerm (splitRotSys R C)` is strictly conjugate
    to `splitFaceModel R C` via `splitDartEquiv R C`. -/
theorem facePerm_splitRotSys_conj {G : FinGraph V} (R : RotSys G) {k : ℕ}
    (C : SimpleCycle G k) (e : Dart (splitGraph R C)) :
    facePerm (splitRotSys R C) e =
      (splitDartEquiv R C).symm (splitFaceModel R C (splitDartEquiv R C e)) := by
  set x := splitDartEquiv R C e with hxdef
  have he : e = splitDartFrom R C x := by
    rw [hxdef]; exact (splitDartFrom_to R C e).symm
  show (splitDartEquiv R C).symm
      (rotModel R C (splitDartEquiv R C (edgeFlip (splitGraph R C) e))) =
    (splitDartEquiv R C).symm (splitFaceModel R C x)
  congr 1
  rw [he]
  cases x with
  | inr y =>
    cases y with
    | inl i =>
      change rotModel R C (splitDartEquiv R C (edgeFlip (splitGraph R C) (dFwdL R C i))) =
        Sum.inr (Sum.inl (nextIdx C.hk i))
      rw [edgeFlip_dFwdL, ← oldEmb_dBwd]
      have hto : splitDartEquiv R C (oldEmb R C (dBwd C (nextIdx C.hk i))) =
          Sum.inl (dBwd C (nextIdx C.hk i)) :=
        splitDartTo_from R C (Sum.inl (dBwd C (nextIdx C.hk i)))
      rw [hto, rotModel_dBwd]
    | inr i =>
      change rotModel R C (splitDartEquiv R C (edgeFlip (splitGraph R C) (dBwdR R C i))) =
        Sum.inr (Sum.inr (prevIdx C.hk i))
      rw [edgeFlip_dBwdR, ← oldEmb_dFwd]
      have hto : splitDartEquiv R C (oldEmb R C (dFwd C (prevIdx C.hk i))) =
          Sum.inl (dFwd C (prevIdx C.hk i)) :=
        splitDartTo_from R C (Sum.inl (dFwd C (prevIdx C.hk i)))
      rw [hto, rotModel_dFwd]
  | inl d =>
    by_cases hF : ∃ i, d = dFwd C i
    · obtain ⟨i, rfl⟩ := hF
      change rotModel R C (splitDartEquiv R C
          (edgeFlip (splitGraph R C) (oldEmb R C (dFwd C i)))) =
        Sum.inl (facePerm R (dFwd C i))
      rw [oldEmb_dFwd, edgeFlip_dFwdR]
      have hto : splitDartEquiv R C (dBwdR R C (nextIdx C.hk i)) =
          Sum.inr (Sum.inr (nextIdx C.hk i)) :=
        splitDartTo_from R C (Sum.inr (Sum.inr (nextIdx C.hk i)))
      rw [hto, rotModel_bwdR, ← edgeFlip_dFwd]
      rfl
    · by_cases hB : ∃ i, d = dBwd C i
      · obtain ⟨i, rfl⟩ := hB
        change rotModel R C (splitDartEquiv R C
            (edgeFlip (splitGraph R C) (oldEmb R C (dBwd C i)))) =
          Sum.inl (facePerm R (dBwd C i))
        rw [oldEmb_dBwd, edgeFlip_dBwdL]
        have hto : splitDartEquiv R C (dFwdL R C (prevIdx C.hk i)) =
            Sum.inr (Sum.inl (prevIdx C.hk i)) :=
          splitDartTo_from R C (Sum.inr (Sum.inl (prevIdx C.hk i)))
        rw [hto, rotModel_fwdL, ← edgeFlip_dBwd]
        rfl
      · have hnc : ¬ isCycleDart C d := fun ⟨i, hi⟩ =>
          hi.elim (fun hf => hF ⟨i, hf⟩) (fun hb => hB ⟨i, hb⟩)
        have hnc' : ¬ isCycleDart C (edgeFlip G d) := isCycleDart_edgeFlip C hnc
        change rotModel R C (splitDartEquiv R C
            (edgeFlip (splitGraph R C) (oldEmb R C d))) =
          Sum.inl (facePerm R d)
        rw [oldEmb_nonCycle R C hnc, edgeFlip_liftNonCycleDart, ← oldEmb_nonCycle R C hnc']
        have hto : splitDartEquiv R C (oldEmb R C (edgeFlip G d)) =
            Sum.inl (edgeFlip G d) :=
          splitDartTo_from R C (Sum.inl (edgeFlip G d))
        rw [hto, rotModel_nonCycle R C hnc']
        rfl
end CycleSeparationCore

section CycleSeparationComplete

variable {V : Type*} [Fintype V] [DecidableEq V]

/-- Canonical base index `0 : Fin k` for `3 ≤ k`. -/
def idx0 {k : ℕ} (hk : 3 ≤ k) : Fin k := ⟨0, by omega⟩

/-- Cyclic shift permutations on `Fin k`. -/
def nextPerm {k : ℕ} (hk : 3 ≤ k) : Equiv.Perm (Fin k) where
  toFun := nextIdx hk
  invFun := prevIdx hk
  left_inv := prevIdx_nextIdx hk
  right_inv := nextIdx_prevIdx hk

def prevPerm {k : ℕ} (hk : 3 ≤ k) : Equiv.Perm (Fin k) where
  toFun := prevIdx hk
  invFun := nextIdx hk
  left_inv := nextIdx_prevIdx hk
  right_inv := prevIdx_nextIdx hk

theorem prevPerm_eq_inv {k : ℕ} (hk : 3 ≤ k) :
    prevPerm hk = (nextPerm hk)⁻¹ := rfl

theorem sumPerm_pow_inl {α β : Type*} (σ : Equiv.Perm α) (τ : Equiv.Perm β)
    (n : ℕ) (a : α) :
    ((sumPerm σ τ) ^ n) (Sum.inl a) = Sum.inl ((σ ^ n) a) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [pow_succ', pow_succ', Equiv.Perm.mul_apply, Equiv.Perm.mul_apply, ih]
    rfl

theorem sumPerm_pow_inr {α β : Type*} (σ : Equiv.Perm α) (τ : Equiv.Perm β)
    (n : ℕ) (b : β) :
    ((sumPerm σ τ) ^ n) (Sum.inr b) = Sum.inr ((τ ^ n) b) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [pow_succ', pow_succ', Equiv.Perm.mul_apply, Equiv.Perm.mul_apply, ih]
    rfl

theorem sameCycle_sumPerm_inl_iff {α β : Type*} [Fintype α] [Fintype β]
    (σ : Equiv.Perm α) (τ : Equiv.Perm β) (a₁ a₂ : α) :
    Equiv.Perm.SameCycle (sumPerm σ τ) (Sum.inl a₁) (Sum.inl a₂) ↔
      Equiv.Perm.SameCycle σ a₁ a₂ := by
  constructor
  · intro h
    obtain ⟨n, hn⟩ := sameCycle_nat h
    rw [sumPerm_pow_inl] at hn
    exact ⟨(n : ℤ), by rw [zpow_natCast]; exact Sum.inl.inj hn⟩
  · intro h
    obtain ⟨n, hn⟩ := sameCycle_nat h
    exact ⟨(n : ℤ), by rw [zpow_natCast, sumPerm_pow_inl, hn]⟩

theorem sameCycle_sumPerm_inr_iff {α β : Type*} [Fintype α] [Fintype β]
    (σ : Equiv.Perm α) (τ : Equiv.Perm β) (b₁ b₂ : β) :
    Equiv.Perm.SameCycle (sumPerm σ τ) (Sum.inr b₁) (Sum.inr b₂) ↔
      Equiv.Perm.SameCycle τ b₁ b₂ := by
  constructor
  · intro h
    obtain ⟨n, hn⟩ := sameCycle_nat h
    rw [sumPerm_pow_inr] at hn
    exact ⟨(n : ℤ), by rw [zpow_natCast]; exact Sum.inr.inj hn⟩
  · intro h
    obtain ⟨n, hn⟩ := sameCycle_nat h
    exact ⟨(n : ℤ), by rw [zpow_natCast, sumPerm_pow_inr, hn]⟩

theorem not_sameCycle_sumPerm_inl_inr {α β : Type*} [Fintype α] [Fintype β]
    (σ : Equiv.Perm α) (τ : Equiv.Perm β) (a : α) (b : β) :
    ¬ Equiv.Perm.SameCycle (sumPerm σ τ) (Sum.inl a) (Sum.inr b) := by
  intro h
  obtain ⟨n, hn⟩ := sameCycle_nat h
  rw [sumPerm_pow_inl] at hn
  cases hn

theorem not_sameCycle_sumPerm_inr_inl {α β : Type*} [Fintype α] [Fintype β]
    (σ : Equiv.Perm α) (τ : Equiv.Perm β) (b : β) (a : α) :
    ¬ Equiv.Perm.SameCycle (sumPerm σ τ) (Sum.inr b) (Sum.inl a) := by
  intro h
  obtain ⟨n, hn⟩ := sameCycle_nat h
  rw [sumPerm_pow_inr] at hn
  cases hn

theorem cycleClass_sumPerm_inl {α β : Type*} [Fintype α] [DecidableEq α]
    [Fintype β] [DecidableEq β] (σ : Equiv.Perm α) (τ : Equiv.Perm β) (a : α) :
    cycleClass (sumPerm σ τ) (Sum.inl a) = (cycleClass σ a).image Sum.inl := by
  ext x
  cases x with
  | inl a' =>
    rw [mem_cycleClass, sameCycle_sumPerm_inl_iff, Finset.mem_image]
    constructor
    · intro h; exact ⟨a', (mem_cycleClass σ a a').mpr h, rfl⟩
    · rintro ⟨a₀, ha₀, hEq⟩
      rw [← Sum.inl.inj hEq]
      exact (mem_cycleClass σ a a₀).mp ha₀
  | inr b =>
    rw [mem_cycleClass, Finset.mem_image]
    constructor
    · intro h; exact absurd h (not_sameCycle_sumPerm_inl_inr σ τ a b)
    · rintro ⟨_, _, hEq⟩; cases hEq

theorem cycleClass_sumPerm_inr {α β : Type*} [Fintype α] [DecidableEq α]
    [Fintype β] [DecidableEq β] (σ : Equiv.Perm α) (τ : Equiv.Perm β) (b : β) :
    cycleClass (sumPerm σ τ) (Sum.inr b) = (cycleClass τ b).image Sum.inr := by
  ext x
  cases x with
  | inl a =>
    rw [mem_cycleClass, Finset.mem_image]
    constructor
    · intro h; exact absurd h (not_sameCycle_sumPerm_inr_inl σ τ b a)
    · rintro ⟨_, _, hEq⟩; cases hEq
  | inr b' =>
    rw [mem_cycleClass, sameCycle_sumPerm_inr_iff, Finset.mem_image]
    constructor
    · intro h; exact ⟨b', (mem_cycleClass τ b b').mpr h, rfl⟩
    · rintro ⟨b₀, hb₀, hEq⟩
      rw [← Sum.inr.inj hEq]
      exact (mem_cycleClass τ b b₀).mp hb₀

theorem bigClassCount_sumPerm {α β : Type*} [Fintype α] [DecidableEq α]
    [Fintype β] [DecidableEq β] (σ : Equiv.Perm α) (τ : Equiv.Perm β) :
    bigClassCount (sumPerm σ τ) = bigClassCount σ + bigClassCount τ := by
  classical
  set SL := (Finset.univ.image (cycleClass σ)).filter (fun C => 2 ≤ C.card)
  set SR := (Finset.univ.image (cycleClass τ)).filter (fun C => 2 ≤ C.card)
  have hinjL : Function.Injective (fun s : Finset α => s.image (Sum.inl : α → α ⊕ β)) := by
    intro s₁ s₂ h
    ext a
    have hm : Sum.inl a ∈ s₁.image (Sum.inl : α → α ⊕ β) ↔
        Sum.inl a ∈ s₂.image (Sum.inl : α → α ⊕ β) := by
      rw [show s₁.image (Sum.inl : α → α ⊕ β) = s₂.image Sum.inl from h]
    simp only [Finset.mem_image] at hm
    constructor
    · intro ha
      obtain ⟨a', ha', hEq⟩ := hm.mp ⟨a, ha, rfl⟩
      rwa [Sum.inl.inj hEq] at ha'
    · intro ha
      obtain ⟨a', ha', hEq⟩ := hm.mpr ⟨a, ha, rfl⟩
      rwa [Sum.inl.inj hEq] at ha'
  have hinjR : Function.Injective (fun s : Finset β => s.image (Sum.inr : β → α ⊕ β)) := by
    intro s₁ s₂ h
    ext b
    have hm : Sum.inr b ∈ s₁.image (Sum.inr : β → α ⊕ β) ↔
        Sum.inr b ∈ s₂.image (Sum.inr : β → α ⊕ β) := by
      rw [show s₁.image (Sum.inr : β → α ⊕ β) = s₂.image Sum.inr from h]
    simp only [Finset.mem_image] at hm
    constructor
    · intro hb
      obtain ⟨b', hb', hEq⟩ := hm.mp ⟨b, hb, rfl⟩
      rwa [Sum.inr.inj hEq] at hb'
    · intro hb
      obtain ⟨b', hb', hEq⟩ := hm.mpr ⟨b, hb, rfl⟩
      rwa [Sum.inr.inj hEq] at hb'
  have hdisj : Disjoint (SL.image (Finset.image Sum.inl))
      (SR.image (Finset.image Sum.inr)) := by
    rw [Finset.disjoint_left]
    intro D hDL hDR
    obtain ⟨C₁, hC₁, hD₁⟩ := Finset.mem_image.mp hDL
    obtain ⟨C₂, -, hD₂⟩ := Finset.mem_image.mp hDR
    have hpos : 0 < C₁.card := by
      have := (Finset.mem_filter.mp hC₁).2; omega
    obtain ⟨a, ha⟩ := Finset.card_pos.mp hpos
    have hin : (Sum.inl a : α ⊕ β) ∈ C₂.image Sum.inr := by
      rw [hD₂, ← hD₁]; exact Finset.mem_image.mpr ⟨a, ha, rfl⟩
    obtain ⟨_, _, hEq⟩ := Finset.mem_image.mp hin
    cases hEq
  have hunion : (Finset.univ.image (cycleClass (sumPerm σ τ))).filter
      (fun C => 2 ≤ C.card) =
      SL.image (Finset.image Sum.inl) ∪ SR.image (Finset.image Sum.inr) := by
    ext D
    rw [Finset.mem_filter, Finset.mem_image, Finset.mem_union,
      Finset.mem_image, Finset.mem_image]
    constructor
    · rintro ⟨⟨x, -, hxD⟩, hcard⟩
      cases x with
      | inl a =>
        left
        refine ⟨cycleClass σ a, ?_, ?_⟩
        · rw [Finset.mem_filter, Finset.mem_image]
          refine ⟨⟨a, Finset.mem_univ a, rfl⟩, ?_⟩
          rw [← hxD, cycleClass_sumPerm_inl,
            Finset.card_image_of_injective _ (fun _ _ h => Sum.inl.inj h)] at hcard
          exact hcard
        · rw [← hxD, cycleClass_sumPerm_inl]
      | inr b =>
        right
        refine ⟨cycleClass τ b, ?_, ?_⟩
        · rw [Finset.mem_filter, Finset.mem_image]
          refine ⟨⟨b, Finset.mem_univ b, rfl⟩, ?_⟩
          rw [← hxD, cycleClass_sumPerm_inr,
            Finset.card_image_of_injective _ (fun _ _ h => Sum.inr.inj h)] at hcard
          exact hcard
        · rw [← hxD, cycleClass_sumPerm_inr]
    · rintro (⟨C, hC, rfl⟩ | ⟨C, hC, rfl⟩)
      · have hC' := Finset.mem_filter.mp hC
        obtain ⟨a, -, rfl⟩ := Finset.mem_image.mp hC'.1
        refine ⟨⟨Sum.inl a, Finset.mem_univ _, cycleClass_sumPerm_inl σ τ a⟩, ?_⟩
        rw [Finset.card_image_of_injective _ (fun _ _ h => Sum.inl.inj h)]
        exact hC'.2
      · have hC' := Finset.mem_filter.mp hC
        obtain ⟨b, -, rfl⟩ := Finset.mem_image.mp hC'.1
        refine ⟨⟨Sum.inr b, Finset.mem_univ _, cycleClass_sumPerm_inr σ τ b⟩, ?_⟩
        rw [Finset.card_image_of_injective _ (fun _ _ h => Sum.inr.inj h)]
        exact hC'.2
  unfold bigClassCount
  rw [hunion, Finset.card_union_of_disjoint hdisj,
    Finset.card_image_of_injective _ hinjL,
    Finset.card_image_of_injective _ hinjR]

theorem nextPerm_pow_zero {k : ℕ} (hk : 3 ≤ k) :
    ∀ n : ℕ, (hn : n < k) → (nextPerm hk ^ n) (idx0 hk) = ⟨n, hn⟩ := by
  intro n
  induction n with
  | zero => intro _; rfl
  | succ n ih =>
    intro hn
    rw [pow_succ', Equiv.Perm.mul_apply, ih (by omega)]
    show nextIdx hk ⟨n, by omega⟩ = ⟨n + 1, hn⟩
    unfold nextIdx
    rw [dif_pos hn]

theorem bigClassCount_nextPerm {k : ℕ} (hk : 3 ≤ k) :
    bigClassCount (nextPerm hk) = 1 := by
  have hsc : ∀ i : Fin k, Equiv.Perm.SameCycle (nextPerm hk) (idx0 hk) i :=
    fun i => ⟨(i.val : ℤ), by rw [zpow_natCast]; exact nextPerm_pow_zero hk i.val i.isLt⟩
  have hcls : ∀ i : Fin k, cycleClass (nextPerm hk) i = Finset.univ := by
    intro i
    ext j
    simp only [mem_cycleClass, Finset.mem_univ, iff_true]
    exact (hsc i).symm.trans (hsc j)
  have himg : Finset.univ.image (cycleClass (nextPerm hk)) = {Finset.univ} := by
    ext C
    simp only [Finset.mem_image, Finset.mem_univ, true_and, Finset.mem_singleton]
    constructor
    · rintro ⟨i, hi⟩; rw [← hi, hcls i]
    · intro hC; exact ⟨idx0 hk, (hcls (idx0 hk)).trans hC.symm⟩
  unfold bigClassCount
  rw [himg, Finset.filter_singleton,
    if_pos (by rw [Finset.card_univ, Fintype.card_fin]; omega), Finset.card_singleton]

theorem bigClassCount_prevPerm {k : ℕ} (hk : 3 ≤ k) :
    bigClassCount (prevPerm hk) = 1 := by
  have hsc : ∀ i : Fin k, Equiv.Perm.SameCycle (prevPerm hk) (idx0 hk) i := by
    intro i
    refine ⟨-(i.val : ℤ), ?_⟩
    rw [prevPerm_eq_inv, zpow_neg, zpow_natCast, inv_pow, inv_inv]
    exact nextPerm_pow_zero hk i.val i.isLt
  have hcls : ∀ i : Fin k, cycleClass (prevPerm hk) i = Finset.univ := by
    intro i
    ext j
    simp only [mem_cycleClass, Finset.mem_univ, iff_true]
    exact (hsc i).symm.trans (hsc j)
  have himg : Finset.univ.image (cycleClass (prevPerm hk)) = {Finset.univ} := by
    ext C
    simp only [Finset.mem_image, Finset.mem_univ, true_and, Finset.mem_singleton]
    constructor
    · rintro ⟨i, hi⟩; rw [← hi, hcls i]
    · intro hC; exact ⟨idx0 hk, (hcls (idx0 hk)).trans hC.symm⟩
  unfold bigClassCount
  rw [himg, Finset.filter_singleton,
    if_pos (by rw [Finset.card_univ, Fintype.card_fin]; omega), Finset.card_singleton]

/-- UNCONDITIONAL FACE COUNT IDENTITY: ΔF = +2 for every simple cycle. -/
theorem faceCount_splitRotSys {G : FinGraph V} (R : RotSys G) {k : ℕ}
    (C : SimpleCycle G k) :
    faceCount (splitRotSys R C) = faceCount R + 2 := by
  show (facePerm (splitRotSys R C)).cycleType.card = (facePerm R).cycleType.card + 2
  rw [cycleType_card_eq_bigClassCount, cycleType_card_eq_bigClassCount]
  rw [bigClassCount_congr (splitDartEquiv R C).symm (splitFaceModel R C)
    (facePerm (splitRotSys R C)) (fun e => facePerm_splitRotSys_conj R C e)]
  change bigClassCount (sumPerm (facePerm R) (sumPerm (nextPerm C.hk) (prevPerm C.hk))) =
    bigClassCount (facePerm R) + 2
  rw [bigClassCount_sumPerm, bigClassCount_sumPerm,
    bigClassCount_nextPerm C.hk, bigClassCount_prevPerm C.hk]

theorem card_dart_splitGraph {G : FinGraph V} (R : RotSys G) {k : ℕ}
    (C : SimpleCycle G k) :
    Fintype.card (Dart (splitGraph R C)) = Fintype.card (Dart G) + 2 * k := by
  rw [Fintype.card_congr (splitDartEquiv R C)]
  simp only [Fintype.card_sum, Fintype.card_fin]
  omega

theorem no_iso_of_connected_cycle {G : FinGraph V} {k : ℕ}
    (C : SimpleCycle G k) (hconn : ∀ x y : V, VReach G x y) (x : V) :
    ∃ y : V, G.Adj x y := by
  by_contra h
  push_neg at h
  have h1 : C.vert (idx0 C.hk) = x :=
    VReach.eq_of_isolated (hconn x (C.vert (idx0 C.hk))) h
  have h2 : C.vert (nextIdx C.hk (idx0 C.hk)) = x :=
    VReach.eq_of_isolated (hconn x (C.vert (nextIdx C.hk (idx0 C.hk)))) h
  have hadj := C.adj (idx0 C.hk)
  rw [h1, h2] at hadj
  exact G.irrefl x hadj

theorem no_iso_splitGraph {G : FinGraph V} (R : RotSys G) {k : ℕ}
    (C : SimpleCycle G k) (hconn : ∀ x y : V, VReach G x y) (u : SplitV V k) :
    ∃ w : SplitV V k, (splitGraph R C).Adj u w := by
  cases u with
  | inr i =>
    exact ⟨Sum.inr (nextIdx C.hk i), Or.inr (Or.inl ⟨i, Or.inl ⟨rfl, rfl⟩⟩)⟩
  | inl x =>
    by_cases hC : ∃ i : Fin k, x = C.vert i
    · obtain ⟨i, rfl⟩ := hC
      exact ⟨Sum.inl (C.vert (nextIdx C.hk i)), Or.inl ⟨i, Or.inl ⟨rfl, rfl⟩⟩⟩
    · push_neg at hC
      obtain ⟨y, hy⟩ := no_iso_of_connected_cycle C hconn x
      set d : Dart G := ⟨(x, y), hy⟩
      have hnc : ¬ isCycleDart C d := by
        rintro ⟨i, hf | hb⟩
        · exact hC i (congrArg (fun z : Dart G => z.1.1) hf)
        · exact hC i (congrArg (fun z : Dart G => z.1.1) hb)
      refine ⟨tailLift R C (edgeFlip G d), Or.inr (Or.inr ⟨d, hnc, ?_, rfl⟩)⟩
      exact tailLift_of_not_cycle R C hC

theorem isoCount_eq_zero_of_no_iso {α : Type*} [Fintype α] {G : FinGraph α}
    (h : ∀ x : α, ∃ y : α, G.Adj x y) : isoCount G = 0 := by
  classical
  unfold isoCount
  rw [Finset.card_eq_zero]
  apply Finset.filter_false_of_mem
  intro x _ hx
  obtain ⟨y, hy⟩ := h x
  exact hx y hy

theorem chiStar_splitRotSys {G : FinGraph V} (R : RotSys G) {k : ℕ}
    (C : SimpleCycle G k) (hconn : ∀ x y : V, VReach G x y) :
    chiStar (splitRotSys R C) = chiStar R + 2 := by
  have hisoG : isoCount G = 0 :=
    isoCount_eq_zero_of_no_iso (no_iso_of_connected_cycle C hconn)
  have hisoS : isoCount (splitGraph R C) = 0 :=
    isoCount_eq_zero_of_no_iso (no_iso_splitGraph R C hconn)
  have hstarG : starCount G = Fintype.card V := by
    have h := starCount_add_isoCount G; omega
  have hstarS : starCount (splitGraph R C) = Fintype.card V + k := by
    have h := starCount_add_isoCount (splitGraph R C)
    rw [hisoS, add_zero] at h
    rw [h, Fintype.card_sum, Fintype.card_fin]
  have h2E := card_dart_eq_two_mul_edges G
  have hD := card_dart_splitGraph R C
  have hdivG : (Fintype.card (Dart G) : ℤ) / 2 = ((edgeFinset G).card : ℤ) := by
    rw [h2E]; push_cast; omega
  have hdivS : (Fintype.card (Dart (splitGraph R C)) : ℤ) / 2 =
      ((edgeFinset G).card : ℤ) + (k : ℤ) := by
    rw [hD, h2E]; push_cast; omega
  have hFS := faceCount_splitRotSys R C
  unfold chiStar
  rw [hstarS, hstarG, hdivS, hdivG, hFS]
  push_cast
  omega

def v0L {G : FinGraph V} {k : ℕ} (C : SimpleCycle G k) : SplitV V k :=
  Sum.inl (C.vert (idx0 C.hk))

def v0R {G : FinGraph V} {k : ℕ} (C : SimpleCycle G k) : SplitV V k :=
  Sum.inr (idx0 C.hk)

theorem splitGraph_reach_cycleL {G : FinGraph V} (R : RotSys G) {k : ℕ}
    (C : SimpleCycle G k) (i : Fin k) :
    VReach (splitGraph R C) (v0L C) (Sum.inl (C.vert i)) := by
  have key : ∀ n : ℕ, (hn : n < k) →
      VReach (splitGraph R C) (v0L C) (Sum.inl (C.vert ⟨n, hn⟩)) := by
    intro n
    induction n with
    | zero => intro _; exact VReach.refl _
    | succ n ih =>
      intro hn
      have hnext : nextIdx C.hk ⟨n, by omega⟩ = ⟨n + 1, hn⟩ := by
        unfold nextIdx; rw [dif_pos hn]
      exact (ih (by omega)).step (Or.inl ⟨⟨n, by omega⟩, Or.inl ⟨rfl, by rw [hnext]⟩⟩)
  exact key i.val i.isLt

theorem splitGraph_reach_cycleR {G : FinGraph V} (R : RotSys G) {k : ℕ}
    (C : SimpleCycle G k) (i : Fin k) :
    VReach (splitGraph R C) (v0R C) (Sum.inr i) := by
  have key : ∀ n : ℕ, (hn : n < k) →
      VReach (splitGraph R C) (v0R C) (Sum.inr ⟨n, hn⟩) := by
    intro n
    induction n with
    | zero => intro _; exact VReach.refl _
    | succ n ih =>
      intro hn
      have hnext : nextIdx C.hk ⟨n, by omega⟩ = ⟨n + 1, hn⟩ := by
        unfold nextIdx; rw [dif_pos hn]
      exact (ih (by omega)).step
        (Or.inr (Or.inl ⟨⟨n, by omega⟩, Or.inl ⟨rfl, by rw [hnext]⟩⟩))
  exact key i.val i.isLt

theorem splitGraph_reach_cycle_copy {G : FinGraph V} (R : RotSys G) {k : ℕ}
    (C : SimpleCycle G k) (hconn : ∀ x y : V, VReach G x y) (u : SplitV V k) :
    VReach (splitGraph R C) (v0L C) u ∨ VReach (splitGraph R C) (v0R C) u := by
  have walkInl : ∀ {x : V}, VReach G (C.vert (idx0 C.hk)) x →
      (∃ i : Fin k, x = C.vert i) ∨
      VReach (splitGraph R C) (v0L C) (Sum.inl x) ∨
      VReach (splitGraph R C) (v0R C) (Sum.inl x) := by
    intro x hx
    induction hx with
    | refl => exact Or.inl ⟨idx0 C.hk, rfl⟩
    | step hwalk hadj ih =>
      rename_i y z
      by_cases hzC : ∃ i : Fin k, z = C.vert i
      · exact Or.inl hzC
      · push_neg at hzC
        right
        set d : Dart G := ⟨(y, z), hadj⟩
        have hnc : ¬ isCycleDart C d := by
          rintro ⟨i, hf | hb⟩
          · exact hzC (nextIdx C.hk i) (congrArg (fun e : Dart G => e.1.2) hf)
          · exact hzC (prevIdx C.hk i) (congrArg (fun e : Dart G => e.1.2) hb)
        have htlZ : tailLift R C (edgeFlip G d) = Sum.inl z :=
          tailLift_of_not_cycle R C hzC
        have hstep : (splitGraph R C).Adj (tailLift R C d) (Sum.inl z) :=
          Or.inr (Or.inr ⟨d, hnc, rfl, htlZ⟩)
        by_cases hyC : ∃ i : Fin k, y = C.vert i
        · obtain ⟨i, hyi⟩ := hyC
          have htd : d.1.1 = C.vert i := hyi
          by_cases hL : isLeftDart R C i d htd
          · rw [tailLift_of_cycle_left R C htd hL] at hstep
            exact Or.inl ((splitGraph_reach_cycleL R C i).step hstep)
          · rw [tailLift_of_cycle_right R C htd hL] at hstep
            exact Or.inr ((splitGraph_reach_cycleR R C i).step hstep)
        · push_neg at hyC
          have htlY : tailLift R C d = Sum.inl y := tailLift_of_not_cycle R C hyC
          rw [htlY] at hstep
          rcases ih with ⟨i, hi⟩ | hL | hR
          · exact absurd hi (hyC i)
          · exact Or.inl (hL.step hstep)
          · exact Or.inr (hR.step hstep)
  cases u with
  | inr i => exact Or.inr (splitGraph_reach_cycleR R C i)
  | inl x =>
    rcases walkInl (hconn (C.vert (idx0 C.hk)) x) with ⟨i, rfl⟩ | hL | hR
    · exact Or.inl (splitGraph_reach_cycleL R C i)
    · exact Or.inl hL
    · exact Or.inr hR

theorem compStar_splitRotSys_le_two {G : FinGraph V} (R : RotSys G) {k : ℕ}
    (C : SimpleCycle G k) (hconn : ∀ x y : V, VReach G x y) :
    compStar (splitGraph R C) ≤ 2 := by
  have hisoS : isoCount (splitGraph R C) = 0 :=
    isoCount_eq_zero_of_no_iso (no_iso_splitGraph R C hconn)
  have hsub : Finset.univ.image (compClassV (splitGraph R C)) ⊆
      {compClassV (splitGraph R C) (v0L C), compClassV (splitGraph R C) (v0R C)} := by
    intro K hK
    obtain ⟨u, -, rfl⟩ := Finset.mem_image.mp hK
    simp only [Finset.mem_insert, Finset.mem_singleton]
    rcases splitGraph_reach_cycle_copy R C hconn u with hL | hR
    · exact Or.inl (compClassV_eq_of_reach hL).symm
    · exact Or.inr (compClassV_eq_of_reach hR).symm
  have hcard : vertexCompCount (splitGraph R C) ≤ 2 := by
    calc vertexCompCount (splitGraph R C)
        ≤ ({compClassV (splitGraph R C) (v0L C),
            compClassV (splitGraph R C) (v0R C)} : Finset _).card :=
          Finset.card_le_card hsub
      _ ≤ ({compClassV (splitGraph R C) (v0R C)} : Finset _).card + 1 :=
          Finset.card_insert_le _ _
      _ = 2 := by rw [Finset.card_singleton]
  unfold compStar
  rw [hisoS]
  omega

/-- THE SEPARATION KILL SHOT: the two cycle copies lie in distinct
    components of `splitGraph R C`, and `splitRotSys R C` is planar. -/
theorem splitGraph_separated {G : FinGraph V} (R : RotSys G)
    (hplan : IsPlanarR R) (hconn : ∀ x y : V, VReach G x y)
    {k : ℕ} (C : SimpleCycle G k) :
    ¬ VReach (splitGraph R C) (v0L C) (v0R C) ∧
    IsPlanarR (splitRotSys R C) := by
  have hisoG : isoCount G = 0 :=
    isoCount_eq_zero_of_no_iso (no_iso_of_connected_cycle C hconn)
  have hvccG : vertexCompCount G = 1 := by
    have himg : Finset.univ.image (compClassV G) =
        {compClassV G (C.vert (idx0 C.hk))} := by
      ext K
      simp only [Finset.mem_image, Finset.mem_univ, true_and, Finset.mem_singleton]
      constructor
      · rintro ⟨x, rfl⟩
        exact (compClassV_eq_of_reach (hconn (C.vert (idx0 C.hk)) x)).symm
      · intro hK; exact ⟨C.vert (idx0 C.hk), hK.symm⟩
    unfold vertexCompCount
    rw [himg, Finset.card_singleton]
  have hcompG : compStar G = 1 := by
    unfold compStar; rw [hvccG, hisoG]; norm_num
  have hchi4 : chiStar (splitRotSys R C) = 4 := by
    rw [chiStar_splitRotSys R C hconn, hplan, hcompG]; norm_num
  have hle : chiStar (splitRotSys R C) ≤ 2 * compStar (splitGraph R C) :=
    chiStar_le_two_compStar _ (splitRotSys R C) rfl
  have hcap : compStar (splitGraph R C) ≤ 2 :=
    compStar_splitRotSys_le_two R C hconn
  have hC2 : compStar (splitGraph R C) = 2 := by omega
  refine ⟨?_, ?_⟩
  · intro hreach
    have hisoS : isoCount (splitGraph R C) = 0 :=
      isoCount_eq_zero_of_no_iso (no_iso_splitGraph R C hconn)
    have hall : ∀ u : SplitV V k, VReach (splitGraph R C) (v0L C) u := by
      intro u
      rcases splitGraph_reach_cycle_copy R C hconn u with hL | hR
      · exact hL
      · exact hreach.trans hR
    have himg : Finset.univ.image (compClassV (splitGraph R C)) =
        {compClassV (splitGraph R C) (v0L C)} := by
      ext K
      simp only [Finset.mem_image, Finset.mem_univ, true_and, Finset.mem_singleton]
      constructor
      · rintro ⟨u, rfl⟩; exact (compClassV_eq_of_reach (hall u)).symm
      · intro hK; exact ⟨v0L C, hK.symm⟩
    have hvcc1 : vertexCompCount (splitGraph R C) = 1 := by
      unfold vertexCompCount; rw [himg, Finset.card_singleton]
    have hC1 : compStar (splitGraph R C) = 1 := by
      unfold compStar; rw [hvcc1, hisoS]; norm_num
    omega
  · unfold IsPlanarR; omega

theorem compStar_eq_nonIsoCompCount {α : Type*} [Fintype α] [DecidableEq α]
    (G : FinGraph α) :
    compStar G =
      (((Finset.univ.image (compClassV G)).filter (fun C => 2 ≤ C.card)).card : ℤ) := by
  classical
  have hsplit : vertexCompCount G =
      ((Finset.univ.image (compClassV G)).filter (fun C => 2 ≤ C.card)).card +
      ((Finset.univ.image (compClassV G)).filter (fun C => ¬ 2 ≤ C.card)).card := by
    unfold vertexCompCount
    exact (Finset.card_filter_add_card_filter_not _).symm
  have hisoEq : ((Finset.univ.image (compClassV G)).filter
      (fun C => ¬ 2 ≤ C.card)).card = isoCount G := by
    unfold isoCount
    symm
    refine Finset.card_bij (fun (x : α) _ => ({x} : Finset α)) ?_ ?_ ?_
    · intro x hx
      have hiso : ∀ w, ¬ G.Adj x w := (Finset.mem_filter.mp hx).2
      have hcls : compClassV G x = {x} := by
        ext z
        rw [mem_compClassV, Finset.mem_singleton]
        exact ⟨fun hr => VReach.eq_of_isolated hr hiso, fun hz => by rw [hz]; exact VReach.refl x⟩
      rw [Finset.mem_filter, Finset.mem_image]
      refine ⟨⟨x, Finset.mem_univ x, hcls⟩, ?_⟩
      rw [Finset.card_singleton]; omega
    · intro x₁ _ x₂ _ hEq
      exact Finset.singleton_inj.mp hEq
    · intro C hC
      obtain ⟨hCim, hCsmall⟩ := Finset.mem_filter.mp hC
      obtain ⟨x, -, rfl⟩ := Finset.mem_image.mp hCim
      have hiso : ∀ w, ¬ G.Adj x w := by
        intro w hw
        have hne : x ≠ w := fun he => G.irrefl x (he ▸ hw)
        have hsub : ({x, w} : Finset α) ⊆ compClassV G x := by
          intro z hz
          rw [Finset.mem_insert, Finset.mem_singleton] at hz
          rw [mem_compClassV]
          rcases hz with h | h <;> rw [h]
          · exact VReach.refl x
          · exact VReach.of_adj hw
        have h2 : 2 ≤ (compClassV G x).card := by
          rw [← Finset.card_pair hne]; exact Finset.card_le_card hsub
        exact hCsmall h2
      have hcls : compClassV G x = {x} := by
        ext z
        rw [mem_compClassV, Finset.mem_singleton]
        exact ⟨fun hr => VReach.eq_of_isolated hr hiso, fun hz => by rw [hz]; exact VReach.refl x⟩
      exact ⟨x, Finset.mem_filter.mpr ⟨Finset.mem_univ x, hiso⟩, hcls.symm⟩
  unfold compStar
  rw [hsplit, hisoEq]
  omega

/-- Transport a planar rotation system across an injective vertex map that hits
    every non-isolated vertex, preserving `IsPlanarR` and the face permutation. -/
theorem transport_planarR {α β : Type*} [Fintype α] [DecidableEq α]
    [Fintype β] [DecidableEq β] {G₁ : FinGraph α} {G₂ : FinGraph β}
    (R₁ : RotSys G₁) (hplan : IsPlanarR R₁)
    (f : β → α) (hf : Function.Injective f)
    (hAdj : ∀ x y : β, G₂.Adj x y ↔ G₁.Adj (f x) (f y))
    (hSurj : ∀ u v : α, G₁.Adj u v → ∃ x : β, f x = u) :
    ∃ R₂ : RotSys G₂, IsPlanarR R₂ ∧
      ∀ d : Dart G₂,
        (f (facePerm R₂ d).1.1, f (facePerm R₂ d).1.2) =
          (facePerm R₁ ⟨(f d.1.1, f d.1.2), (hAdj _ _).mp d.2⟩).1 := by
  classical
  let dartE : Dart G₂ ≃ Dart G₁ :=
    { toFun := fun d => ⟨(f d.1.1, f d.1.2), (hAdj _ _).mp d.2⟩
      invFun := fun e =>
        let hx := hSurj e.1.1 e.1.2 e.2
        let hy := hSurj e.1.2 e.1.1 (G₁.symm _ _ e.2)
        ⟨(Classical.choose hx, Classical.choose hy),
          (hAdj _ _).mpr (by rw [Classical.choose_spec hx, Classical.choose_spec hy]; exact e.2)⟩
      left_inv := fun d => by
        apply Subtype.ext
        apply Prod.ext
        · exact hf (Classical.choose_spec (hSurj (f d.1.1) (f d.1.2) ((hAdj _ _).mp d.2)))
        · exact hf (Classical.choose_spec
            (hSurj (f d.1.2) (f d.1.1) (G₁.symm _ _ ((hAdj _ _).mp d.2))))
      right_inv := fun e => by
        apply Subtype.ext
        apply Prod.ext
        · exact Classical.choose_spec (hSurj e.1.1 e.1.2 e.2)
        · exact Classical.choose_spec (hSurj e.1.2 e.1.1 (G₁.symm _ _ e.2)) }
  let rot₂ : Equiv.Perm (Dart G₂) := dartE.trans (R₁.rot.trans dartE.symm)
  have hrot₂_apply : ∀ d : Dart G₂, rot₂ d = dartE.symm (R₁.rot (dartE d)) := fun _ => rfl
  let R₂ : RotSys G₂ :=
    { rot := rot₂
      rot_tail := fun d => by
        apply hf
        have h1 : (dartE (rot₂ d)).1.1 = (R₁.rot (dartE d)).1.1 := by
          rw [hrot₂_apply, Equiv.apply_symm_apply]
        exact h1.trans (R₁.rot_tail (dartE d))
      rot_cycles := fun d₁ d₂ ht => by
        have ht1 : (dartE d₁).1.1 = (dartE d₂).1.1 := congrArg f ht
        obtain ⟨n, hn⟩ := R₁.rot_cycles (dartE d₁) (dartE d₂) ht1
        refine ⟨n, ?_⟩
        have hp := pow_conj_nat dartE.symm R₁.rot rot₂ (fun _ => rfl) n d₁
        rw [hp, Equiv.symm_symm, hn, Equiv.symm_apply_apply] }
  have hflip : ∀ d : Dart G₂, dartE (edgeFlip G₂ d) = edgeFlip G₁ (dartE d) :=
    fun _ => Subtype.ext rfl
  have hfaceConj : ∀ d : Dart G₂,
      facePerm R₂ d = dartE.symm (facePerm R₁ (dartE d)) := by
    intro d
    show dartE.symm (R₁.rot (dartE (edgeFlip G₂ d))) =
      dartE.symm (R₁.rot (edgeFlip G₁ (dartE d)))
    rw [hflip]
  have hF : faceCount R₂ = faceCount R₁ := by
    show (facePerm R₂).cycleType.card = (facePerm R₁).cycleType.card
    rw [cycleType_card_eq_bigClassCount, cycleType_card_eq_bigClassCount]
    exact bigClassCount_congr dartE.symm (facePerm R₁) (facePerm R₂)
      (fun d => by rw [Equiv.symm_symm]; exact hfaceConj d)
  have hD : Fintype.card (Dart G₂) = Fintype.card (Dart G₁) :=
    Fintype.card_congr dartE
  have hStar : starCount G₂ = starCount G₁ := by
    unfold starCount
    refine Finset.card_bij (fun x _ => f x) ?_ ?_ ?_
    · intro x hx
      rw [Finset.mem_filter] at hx ⊢
      refine ⟨Finset.mem_univ _, fun hall => hx.2 (fun y hy => hall (f y) ((hAdj x y).mp hy))⟩
    · intro x₁ _ x₂ _ hEq; exact hf hEq
    · intro u hu
      have hne : ¬ (∀ v, ¬ G₁.Adj u v) := (Finset.mem_filter.mp hu).2
      obtain ⟨v, hv⟩ : ∃ v, G₁.Adj u v := by
        by_contra h; push_neg at h; exact hne h
      obtain ⟨x, rfl⟩ := hSurj u v hv
      obtain ⟨y, rfl⟩ := hSurj v (f x) (G₁.symm _ _ hv)
      refine ⟨x, Finset.mem_filter.mpr ⟨Finset.mem_univ _, ?_⟩, rfl⟩
      intro hall
      exact hall y ((hAdj x y).mpr hv)
  have hreach_iff : ∀ x y : β, VReach G₂ x y ↔ VReach G₁ (f x) (f y) := by
    intro x y
    constructor
    · intro h
      induction h with
      | refl => exact VReach.refl _
      | step _ hadj ih => exact ih.step ((hAdj _ _).mp hadj)
    · intro h
      have key : ∀ {u v : α}, VReach G₁ u v →
          ∀ a b : β, f a = u → f b = v → VReach G₂ a b := by
        intro u v hr
        induction hr with
        | refl =>
          intro a b ha hb
          rw [hf (ha.trans hb.symm)]; exact VReach.refl _
        | step h' hadj ih =>
          rename_i w z
          intro a b ha hb
          obtain ⟨c, hc⟩ := hSurj w z hadj
          have hbc : G₂.Adj c b := (hAdj c b).mpr (by rw [hc, hb]; exact hadj)
          exact (ih a c ha hc).step hbc
      exact key h x y rfl rfl
  have hclsImg : ∀ x : β, (compClassV G₂ x).image f = compClassV G₁ (f x) := by
    intro x
    ext u
    rw [Finset.mem_image, mem_compClassV]
    constructor
    · rintro ⟨y, hy, rfl⟩
      exact (hreach_iff x y).mp ((mem_compClassV).mp hy)
    · intro hr
      cases hr with
      | refl => exact ⟨x, mem_compClassV.mpr (VReach.refl x), rfl⟩
      | step h' hadj =>
        obtain ⟨y, hy⟩ := hSurj _ _ (G₁.symm _ _ hadj)
        refine ⟨y, mem_compClassV.mpr ((hreach_iff x y).mpr ?_), hy⟩
        rw [hy]; exact h'.step hadj
  have hComp : compStar G₂ = compStar G₁ := by
    rw [compStar_eq_nonIsoCompCount, compStar_eq_nonIsoCompCount]
    congr 1
    refine Finset.card_bij (fun C _ => C.image f) ?_ ?_ ?_
    · intro C hC
      obtain ⟨hCim, hC2⟩ := Finset.mem_filter.mp hC
      obtain ⟨x, -, rfl⟩ := Finset.mem_image.mp hCim
      rw [Finset.mem_filter, Finset.mem_image]
      refine ⟨⟨f x, Finset.mem_univ _, (hclsImg x).symm⟩, ?_⟩
      rwa [Finset.card_image_of_injective _ hf]
    · intro C₁ _ C₂ _ hEq
      ext x
      have hm : f x ∈ C₁.image f ↔ f x ∈ C₂.image f := by rw [hEq]
      simp only [Finset.mem_image] at hm
      constructor
      · intro hx
        obtain ⟨x', hx', hfx⟩ := hm.mp ⟨x, hx, rfl⟩
        rwa [hf hfx] at hx'
      · intro hx
        obtain ⟨x', hx', hfx⟩ := hm.mpr ⟨x, hx, rfl⟩
        rwa [hf hfx] at hx'
    · intro D hD
      obtain ⟨hDim, hD2⟩ := Finset.mem_filter.mp hD
      obtain ⟨u, -, rfl⟩ := Finset.mem_image.mp hDim
      have hne : ∃ v, G₁.Adj u v := by
        by_contra h
        push_neg at h
        have hcls : compClassV G₁ u = {u} := by
          ext z
          rw [mem_compClassV, Finset.mem_singleton]
          exact ⟨fun hr => VReach.eq_of_isolated hr h, fun hz => by rw [hz]; exact VReach.refl u⟩
        rw [hcls, Finset.card_singleton] at hD2
        omega
      obtain ⟨v, hv⟩ := hne
      obtain ⟨x, rfl⟩ := hSurj u v hv
      refine ⟨compClassV G₂ x, ?_, hclsImg x⟩
      rw [Finset.mem_filter, Finset.mem_image]
      refine ⟨⟨x, Finset.mem_univ x, rfl⟩, ?_⟩
      rw [← Finset.card_image_of_injective (compClassV G₂ x) hf, hclsImg x]
      exact hD2
  refine ⟨R₂, ?_, ?_⟩
  · unfold IsPlanarR at hplan ⊢
    have hchi : chiStar R₂ = chiStar R₁ := by
      unfold chiStar; rw [hStar, hD, hF]
    rw [hchi, hComp]
    exact hplan
  · intro d
    have h1 := congrArg (fun e : Dart G₁ => e.1) (congrArg dartE (hfaceConj d))
    rw [Equiv.apply_symm_apply] at h1
    exact h1
open Classical in

noncomputable def leftInt {G : FinGraph V} (R : RotSys G) {k : ℕ}
    (C : SimpleCycle G k) : Finset V :=
  Finset.univ.filter fun x =>
    (∀ i : Fin k, x ≠ C.vert i) ∧
    VReach (splitGraph R C) (v0L C) (Sum.inl x)
open Classical in

noncomputable def rightInt {G : FinGraph V} (R : RotSys G) {k : ℕ}
    (C : SimpleCycle G k) : Finset V :=
  Finset.univ.filter fun x =>
    (∀ i : Fin k, x ≠ C.vert i) ∧
    VReach (splitGraph R C) (v0R C) (Sum.inl x)

def sideGraphL {G : FinGraph V} (R : RotSys G) {k : ℕ}
    (C : SimpleCycle G k) : FinGraph V where
  Adj x y :=
    VReach (splitGraph R C) (v0L C) (Sum.inl x) ∧
    VReach (splitGraph R C) (v0L C) (Sum.inl y) ∧
    (splitGraph R C).Adj (Sum.inl x) (Sum.inl y)
  symm := fun _ _ ⟨hx, hy, h⟩ => ⟨hy, hx, (splitGraph R C).symm _ _ h⟩
  irrefl := fun _ ⟨_, _, h⟩ => (splitGraph R C).irrefl _ h
open Classical in

noncomputable def rightSection {G : FinGraph V} {k : ℕ}
    (C : SimpleCycle G k) (x : V) : SplitV V k :=
  if h : ∃ i : Fin k, x = C.vert i then Sum.inr (Classical.choose h) else Sum.inl x

theorem splitProj_rightSection {G : FinGraph V} {k : ℕ}
    (C : SimpleCycle G k) (x : V) :
    splitProj C (rightSection C x) = x := by
  classical
  unfold rightSection
  split_ifs with h
  · exact (Classical.choose_spec h).symm
  · rfl

theorem rightSection_inj {G : FinGraph V} {k : ℕ} (C : SimpleCycle G k) :
    Function.Injective (rightSection C) :=
  fun x y h => by
    have := congrArg (splitProj C) h
    rwa [splitProj_rightSection, splitProj_rightSection] at this

theorem rightSection_vert {G : FinGraph V} {k : ℕ}
    (C : SimpleCycle G k) (i : Fin k) :
    rightSection C (C.vert i) = Sum.inr i := by
  classical
  have h : ∃ j : Fin k, C.vert i = C.vert j := ⟨i, rfl⟩
  unfold rightSection
  rw [dif_pos h]
  congr 1
  exact (C.inj (Classical.choose_spec h)).symm

theorem rightSection_of_not_cycle {G : FinGraph V} {k : ℕ}
    (C : SimpleCycle G k) {x : V} (hx : ∀ i : Fin k, x ≠ C.vert i) :
    rightSection C x = Sum.inl x := by
  classical
  unfold rightSection
  rw [dif_neg (by rintro ⟨i, hi⟩; exact hx i hi)]

def sideGraphR {G : FinGraph V} (R : RotSys G) {k : ℕ}
    (C : SimpleCycle G k) : FinGraph V where
  Adj x y :=
    VReach (splitGraph R C) (v0R C) (rightSection C x) ∧
    VReach (splitGraph R C) (v0R C) (rightSection C y) ∧
    (splitGraph R C).Adj (rightSection C x) (rightSection C y)
  symm := fun _ _ ⟨hx, hy, h⟩ => ⟨hy, hx, (splitGraph R C).symm _ _ h⟩
  irrefl := fun _ ⟨_, _, h⟩ => (splitGraph R C).irrefl _ h

theorem sideGraphL_adj_cycle {G : FinGraph V} (R : RotSys G) {k : ℕ}
    (C : SimpleCycle G k) (i : Fin k) :
    (sideGraphL R C).Adj (C.vert i) (C.vert (nextIdx C.hk i)) :=
  ⟨splitGraph_reach_cycleL R C i, splitGraph_reach_cycleL R C (nextIdx C.hk i),
    Or.inl ⟨i, Or.inl ⟨rfl, rfl⟩⟩⟩

theorem sideGraphR_adj_cycle {G : FinGraph V} (R : RotSys G) {k : ℕ}
    (C : SimpleCycle G k) (i : Fin k) :
    (sideGraphR R C).Adj (C.vert i) (C.vert (prevIdx C.hk i)) := by
  show VReach _ _ (rightSection C (C.vert i)) ∧
    VReach _ _ (rightSection C (C.vert (prevIdx C.hk i))) ∧
    (splitGraph R C).Adj (rightSection C (C.vert i))
      (rightSection C (C.vert (prevIdx C.hk i)))
  rw [rightSection_vert, rightSection_vert]
  exact ⟨splitGraph_reach_cycleR R C i, splitGraph_reach_cycleR R C (prevIdx C.hk i),
    Or.inr (Or.inl ⟨prevIdx C.hk i, Or.inr ⟨by rw [nextIdx_prevIdx], rfl⟩⟩)⟩

/-- C3-SEP HEADLINE: exact planar Jordan separation on `RotSys`. -/
theorem planar_cycle_separation {G : FinGraph V} (R : RotSys G)
    (hplan : IsPlanarR R) (hconn : ∀ x y : V, VReach G x y)
    {k : ℕ} (C : SimpleCycle G k) :
    Disjoint (leftInt R C) (rightInt R C) ∧
    (∀ x : V, (∃ i, x = C.vert i) ∨ x ∈ leftInt R C ∨ x ∈ rightInt R C) ∧
    (∀ x y : V, G.Adj x y → (sideGraphL R C).Adj x y ∨ (sideGraphR R C).Adj x y) ∧
    (∃ RL : RotSys (sideGraphL R C), IsPlanarR RL ∧
      ∀ i : Fin k,
        (facePerm RL ⟨(C.vert i, C.vert (nextIdx C.hk i)),
          sideGraphL_adj_cycle R C i⟩).1 =
        (C.vert (nextIdx C.hk i), C.vert (nextIdx C.hk (nextIdx C.hk i)))) ∧
    (∃ RR : RotSys (sideGraphR R C), IsPlanarR RR ∧
      ∀ i : Fin k,
        (facePerm RR ⟨(C.vert i, C.vert (prevIdx C.hk i)),
          sideGraphR_adj_cycle R C i⟩).1 =
        (C.vert (prevIdx C.hk i), C.vert (prevIdx C.hk (prevIdx C.hk i)))) ∧
    (∀ cL cR : V → Fin 4,
      Proper (sideGraphL R C) 4 cL → Proper (sideGraphR R C) 4 cR →
      (∀ i : Fin k, cL (C.vert i) = cR (C.vert i)) →
      ∃ c : V → Fin 4, Proper G 4 c) := by
  classical
  obtain ⟨hsep, hplanS⟩ := splitGraph_separated R hplan hconn C
  have hleft_is_inl : ∀ u : SplitV V k,
      VReach (splitGraph R C) (v0L C) u → u = Sum.inl (splitProj C u) := by
    intro u hu
    cases u with
    | inl x => rfl
    | inr i =>
      exact absurd (hu.trans (splitGraph_reach_cycleR R C i).symm) hsep
  have hright_is_sec : ∀ u : SplitV V k,
      VReach (splitGraph R C) (v0R C) u → u = rightSection C (splitProj C u) := by
    intro u hu
    cases u with
    | inr i => exact (rightSection_vert C i).symm
    | inl x =>
      have hnx : ∀ i : Fin k, x ≠ C.vert i := by
        intro i hi
        subst hi
        exact hsep ((splitGraph_reach_cycleL R C i).trans hu.symm)
      exact (rightSection_of_not_cycle C hnx).symm
  -- Clause (1): Disjointness of `leftInt` and `rightInt`.
  have h1 : Disjoint (leftInt R C) (rightInt R C) := by
    rw [Finset.disjoint_left]
    intro x hxL hxR
    have hL : VReach (splitGraph R C) (v0L C) (Sum.inl x) :=
      (Finset.mem_filter.mp hxL).2.2
    have hR : VReach (splitGraph R C) (v0R C) (Sum.inl x) :=
      (Finset.mem_filter.mp hxR).2.2
    exact hsep (hL.trans hR.symm)
  -- Clause (2): Coverage of `V`.
  have h2 : ∀ x : V, (∃ i, x = C.vert i) ∨ x ∈ leftInt R C ∨ x ∈ rightInt R C := by
    intro x
    by_cases hC : ∃ i, x = C.vert i
    · exact Or.inl hC
    · push_neg at hC
      right
      rcases splitGraph_reach_cycle_copy R C hconn (Sum.inl x) with hL | hR
      · left; exact Finset.mem_filter.mpr ⟨Finset.mem_univ x, hC, hL⟩
      · right; exact Finset.mem_filter.mpr ⟨Finset.mem_univ x, hC, hR⟩
  -- Clause (3): Every edge of `G` belongs to `sideGraphL` or `sideGraphR`.
  have h3 : ∀ x y : V, G.Adj x y →
      (sideGraphL R C).Adj x y ∨ (sideGraphR R C).Adj x y := by
    intro x y hxy
    set d : Dart G := ⟨(x, y), hxy⟩
    by_cases hcyc : isCycleDart C d
    · left
      obtain ⟨i, hf | hb⟩ := hcyc
      · have hx : x = C.vert i := congrArg (fun e : Dart G => e.1.1) hf
        have hy : y = C.vert (nextIdx C.hk i) := congrArg (fun e : Dart G => e.1.2) hf
        rw [hx, hy]; exact sideGraphL_adj_cycle R C i
      · have hx : x = C.vert i := congrArg (fun e : Dart G => e.1.1) hb
        have hy : y = C.vert (prevIdx C.hk i) := congrArg (fun e : Dart G => e.1.2) hb
        rw [hx, hy]
        exact (sideGraphL R C).symm _ _
          (by simpa [nextIdx_prevIdx C.hk i] using sideGraphL_adj_cycle R C (prevIdx C.hk i))
    · set u := tailLift R C d
      set w := tailLift R C (edgeFlip G d)
      have hadjS : (splitGraph R C).Adj u w := Or.inr (Or.inr ⟨d, hcyc, rfl, rfl⟩)
      have hpu : splitProj C u = x := splitProj_tailLift R C d
      have hpw : splitProj C w = y := splitProj_tailLift R C (edgeFlip G d)
      rcases splitGraph_reach_cycle_copy R C hconn u with huL | huR
      · left
        have hwL : VReach (splitGraph R C) (v0L C) w := huL.step hadjS
        have huEq : u = Sum.inl x := by rw [← hpu]; exact hleft_is_inl u huL
        have hwEq : w = Sum.inl y := by rw [← hpw]; exact hleft_is_inl w hwL
        rw [huEq] at huL hadjS
        rw [hwEq] at hwL hadjS
        exact ⟨huL, hwL, hadjS⟩
      · right
        have hwR : VReach (splitGraph R C) (v0R C) w := huR.step hadjS
        have huEq : u = rightSection C x := by rw [← hpu]; exact hright_is_sec u huR
        have hwEq : w = rightSection C y := by rw [← hpw]; exact hright_is_sec w hwR
        rw [huEq] at huR hadjS
        rw [hwEq] at hwR hadjS
        exact ⟨huR, hwR, hadjS⟩
  -- Clause (4): Planar rotation system `RL` with boundary face `C`.
  have h4 : ∃ RL : RotSys (sideGraphL R C), IsPlanarR RL ∧
      ∀ i : Fin k,
        (facePerm RL ⟨(C.vert i, C.vert (nextIdx C.hk i)),
          sideGraphL_adj_cycle R C i⟩).1 =
        (C.vert (nextIdx C.hk i), C.vert (nextIdx C.hk (nextIdx C.hk i))) := by
    let EL : SplitV V k → SplitV V k → Prop := fun u w =>
      VReach (splitGraph R C) (v0L C) u ∧ VReach (splitGraph R C) (v0L C) w
    let GLsub := deleteList (splitGraph R C) (edgeList (splitGraph R C) EL)
    let RLsub : RotSys GLsub :=
      delRotList (splitRotSys R C) (edgeList (splitGraph R C) EL) edgeList_ne
    have hplanLsub : IsPlanarR RLsub :=
      IsPlanarR_delRotList (splitRotSys R C) hplanS _ edgeList_ne edgeList_nodup
        edgeList_flip edgeList_adj
    have hGLadj : ∀ u w, GLsub.Adj u w ↔
        (splitGraph R C).Adj u w ∧
        VReach (splitGraph R C) (v0L C) u ∧
        VReach (splitGraph R C) (v0L C) w := fun u w =>
      deleteList_edgeList_adj (fun _ _ h => ⟨h.2, h.1⟩) u w
    have hAdjL : ∀ x y : V, (sideGraphL R C).Adj x y ↔ GLsub.Adj (Sum.inl x) (Sum.inl y) := by
      intro x y
      rw [hGLadj]
      exact ⟨fun ⟨a, b, c⟩ => ⟨c, a, b⟩, fun ⟨c, a, b⟩ => ⟨a, b, c⟩⟩
    have hSurjL : ∀ u w : SplitV V k, GLsub.Adj u w → ∃ x : V, Sum.inl x = u := by
      intro u w hw
      exact ⟨splitProj C u, (hleft_is_inl u ((hGLadj u w).mp hw).2.1).symm⟩
    obtain ⟨RL, hplanL, hfaceL⟩ :=
      transport_planarR RLsub hplanLsub Sum.inl (fun _ _ h => Sum.inl.inj h) hAdjL hSurjL
    refine ⟨RL, hplanL, ?_⟩
    intro i
    let d : Dart (sideGraphL R C) :=
      ⟨(C.vert i, C.vert (nextIdx C.hk i)), sideGraphL_adj_cycle R C i⟩
    let d' : Dart GLsub :=
      ⟨(Sum.inl (C.vert i), Sum.inl (C.vert (nextIdx C.hk i))), (hAdjL _ _).mp d.2⟩
    have hunto : ∀ z : Dart (splitGraph R C),
        z.1.1 = Sum.inl (C.vert (nextIdx C.hk i)) →
        ∀ p ∈ edgeList (splitGraph R C) EL, z.1 ≠ p ∧ z.1 ≠ (p.2, p.1) := by
      intro z hz p hp
      have hnEL : ¬ EL p.1 p.2 := (mem_edgeList.mp hp).1.2
      have hz1 : VReach (splitGraph R C) (v0L C) z.1.1 := by
        rw [hz]; exact splitGraph_reach_cycleL R C (nextIdx C.hk i)
      have hz2 : VReach (splitGraph R C) (v0L C) z.1.2 := hz1.step z.2
      constructor
      · intro hEq; apply hnEL; rw [← hEq]; exact ⟨hz1, hz2⟩
      · intro hEq; apply hnEL
        have hp1 : p.1 = z.1.2 := (congrArg Prod.snd hEq).symm
        have hp2 : p.2 = z.1.1 := (congrArg Prod.fst hEq).symm
        rw [hp1, hp2]; exact ⟨hz2, hz1⟩
    have hrotEq := dartInclList_delRotList_rot_of_untouched (splitRotSys R C)
      (edgeList (splitGraph R C) EL) edgeList_ne
      (Sum.inl (C.vert (nextIdx C.hk i))) hunto (edgeFlip GLsub d') rfl
    have hflipIncl : dartInclList (edgeFlip GLsub d') =
        edgeFlip (splitGraph R C) (dFwdL R C i) := Subtype.ext rfl
    have hfaceSub : (facePerm RLsub d').1 =
        (Sum.inl (C.vert (nextIdx C.hk i)),
          Sum.inl (C.vert (nextIdx C.hk (nextIdx C.hk i)))) := by
      have hval := congrArg Subtype.val hrotEq
      rw [dartInclList_val, hflipIncl] at hval
      change (RLsub.rot (edgeFlip GLsub d')).1 = _
      rw [hval]
      change (facePerm (splitRotSys R C) (dFwdL R C i)).1 = _
      rw [facePerm_splitRotSys_conj]
      have hto : splitDartEquiv R C (dFwdL R C i) = Sum.inr (Sum.inl i) :=
        splitDartTo_from R C (Sum.inr (Sum.inl i))
      rw [hto]
      rfl
    have hpair := (hfaceL d).trans hfaceSub
    have hpair' := Prod.mk.inj hpair
    exact Prod.ext (Sum.inl.inj hpair'.1) (Sum.inl.inj hpair'.2)
  -- Clause (5): Planar rotation system `RR` with boundary face `C` reversed.
  have h5 : ∃ RR : RotSys (sideGraphR R C), IsPlanarR RR ∧
      ∀ i : Fin k,
        (facePerm RR ⟨(C.vert i, C.vert (prevIdx C.hk i)),
          sideGraphR_adj_cycle R C i⟩).1 =
        (C.vert (prevIdx C.hk i), C.vert (prevIdx C.hk (prevIdx C.hk i))) := by
    let ER : SplitV V k → SplitV V k → Prop := fun u w =>
      VReach (splitGraph R C) (v0R C) u ∧ VReach (splitGraph R C) (v0R C) w
    let GRsub := deleteList (splitGraph R C) (edgeList (splitGraph R C) ER)
    let RRsub : RotSys GRsub :=
      delRotList (splitRotSys R C) (edgeList (splitGraph R C) ER) edgeList_ne
    have hplanRsub : IsPlanarR RRsub :=
      IsPlanarR_delRotList (splitRotSys R C) hplanS _ edgeList_ne edgeList_nodup
        edgeList_flip edgeList_adj
    have hGRadj : ∀ u w, GRsub.Adj u w ↔
        (splitGraph R C).Adj u w ∧
        VReach (splitGraph R C) (v0R C) u ∧
        VReach (splitGraph R C) (v0R C) w := fun u w =>
      deleteList_edgeList_adj (fun _ _ h => ⟨h.2, h.1⟩) u w
    have hAdjR : ∀ x y : V,
        (sideGraphR R C).Adj x y ↔ GRsub.Adj (rightSection C x) (rightSection C y) := by
      intro x y
      rw [hGRadj]
      exact ⟨fun ⟨a, b, c⟩ => ⟨c, a, b⟩, fun ⟨c, a, b⟩ => ⟨a, b, c⟩⟩
    have hSurjR : ∀ u w : SplitV V k, GRsub.Adj u w →
        ∃ x : V, rightSection C x = u := by
      intro u w hw
      exact ⟨splitProj C u, (hright_is_sec u ((hGRadj u w).mp hw).2.1).symm⟩
    obtain ⟨RR, hplanR, hfaceR⟩ :=
      transport_planarR RRsub hplanRsub (rightSection C) (rightSection_inj C) hAdjR hSurjR
    refine ⟨RR, hplanR, ?_⟩
    intro i
    let d : Dart (sideGraphR R C) :=
      ⟨(C.vert i, C.vert (prevIdx C.hk i)), sideGraphR_adj_cycle R C i⟩
    let d' : Dart GRsub :=
      ⟨(rightSection C (C.vert i), rightSection C (C.vert (prevIdx C.hk i))),
        (hAdjR _ _).mp d.2⟩
    have hunto : ∀ z : Dart (splitGraph R C),
        z.1.1 = Sum.inr (prevIdx C.hk i) →
        ∀ p ∈ edgeList (splitGraph R C) ER, z.1 ≠ p ∧ z.1 ≠ (p.2, p.1) := by
      intro z hz p hp
      have hnER : ¬ ER p.1 p.2 := (mem_edgeList.mp hp).1.2
      have hz1 : VReach (splitGraph R C) (v0R C) z.1.1 := by
        rw [hz]; exact splitGraph_reach_cycleR R C (prevIdx C.hk i)
      have hz2 : VReach (splitGraph R C) (v0R C) z.1.2 := hz1.step z.2
      constructor
      · intro hEq; apply hnER; rw [← hEq]; exact ⟨hz1, hz2⟩
      · intro hEq; apply hnER
        have hp1 : p.1 = z.1.2 := (congrArg Prod.snd hEq).symm
        have hp2 : p.2 = z.1.1 := (congrArg Prod.fst hEq).symm
        rw [hp1, hp2]; exact ⟨hz2, hz1⟩
    have htailFlip : (edgeFlip GRsub d').1.1 = Sum.inr (prevIdx C.hk i) := by
      show rightSection C (C.vert (prevIdx C.hk i)) = Sum.inr (prevIdx C.hk i)
      exact rightSection_vert C (prevIdx C.hk i)
    have hrotEq := dartInclList_delRotList_rot_of_untouched (splitRotSys R C)
      (edgeList (splitGraph R C) ER) edgeList_ne
      (Sum.inr (prevIdx C.hk i)) hunto (edgeFlip GRsub d') htailFlip
    have hflipIncl : dartInclList (edgeFlip GRsub d') =
        edgeFlip (splitGraph R C) (dBwdR R C i) := by
      apply Subtype.ext
      apply Prod.ext
      · exact rightSection_vert C (prevIdx C.hk i)
      · exact rightSection_vert C i
    have hfaceSub : (facePerm RRsub d').1 =
        (rightSection C (C.vert (prevIdx C.hk i)),
          rightSection C (C.vert (prevIdx C.hk (prevIdx C.hk i)))) := by
      have hval := congrArg Subtype.val hrotEq
      rw [dartInclList_val, hflipIncl] at hval
      change (RRsub.rot (edgeFlip GRsub d')).1 = _
      rw [hval]
      change (facePerm (splitRotSys R C) (dBwdR R C i)).1 = _
      rw [facePerm_splitRotSys_conj]
      have hto : splitDartEquiv R C (dBwdR R C i) = Sum.inr (Sum.inr i) :=
        splitDartTo_from R C (Sum.inr (Sum.inr i))
      rw [hto]
      change (dBwdR R C (prevIdx C.hk i)).1 = _
      rw [rightSection_vert, rightSection_vert]
      rfl
    have hpair := (hfaceR d).trans hfaceSub
    have hpair' := Prod.mk.inj hpair
    exact Prod.ext (rightSection_inj C hpair'.1) (rightSection_inj C hpair'.2)
  -- Clause (6): Gluing proper 4-colorings agreeing on `C`.
  have h6 : ∀ cL cR : V → Fin 4,
      Proper (sideGraphL R C) 4 cL → Proper (sideGraphR R C) 4 cR →
      (∀ i : Fin k, cL (C.vert i) = cR (C.vert i)) →
      ∃ c : V → Fin 4, Proper G 4 c := by
    intro cL cR hL hR hEq
    refine ⟨fun x => if x ∈ rightInt R C then cR x else cL x, ?_⟩
    intro x y hxy
    rcases h3 x y hxy with hAdjL | hAdjR
    · have hxNot : x ∉ rightInt R C := by
        intro hxR
        exact hsep (hAdjL.1.trans (Finset.mem_filter.mp hxR).2.2.symm)
      have hyNot : y ∉ rightInt R C := by
        intro hyR
        exact hsep (hAdjL.2.1.trans (Finset.mem_filter.mp hyR).2.2.symm)
      simp only [hxNot, hyNot, if_false]
      exact hL x y hAdjL
    · have hvalR : ∀ z : V, VReach (splitGraph R C) (v0R C) (rightSection C z) →
          (if z ∈ rightInt R C then cR z else cL z) = cR z := by
        intro z hz
        by_cases hzC : ∃ i : Fin k, z = C.vert i
        · obtain ⟨i, rfl⟩ := hzC
          have hnot : C.vert i ∉ rightInt R C := fun hm =>
            (Finset.mem_filter.mp hm).2.1 i rfl
          rw [if_neg hnot, hEq i]
        · push_neg at hzC
          rw [rightSection_of_not_cycle C hzC] at hz
          have hmem : z ∈ rightInt R C :=
            Finset.mem_filter.mpr ⟨Finset.mem_univ z, hzC, hz⟩
          rw [if_pos hmem]
      beta_reduce
      rw [hvalR x hAdjR.1, hvalR y hAdjR.2.1]
      exact hR x y hAdjR
  exact ⟨h1, h2, h3, h4, h5, h6⟩

/-- Two vertices lie on a common face of `R`. -/
def OnCommonFace {G : FinGraph V} (R : RotSys G) (a b : V) : Prop :=
  ∃ da db : Dart G, da.1.1 = a ∧ db.1.1 = b ∧
    Equiv.Perm.SameCycle (facePerm R) da db
end CycleSeparationComplete

section SimpleContraction

variable {V : Type*} [Fintype V] [DecidableEq V]

/-- Walking along `facePerm` stays inside one vertex component. -/
theorem VReach_of_sameCycle_facePerm {G : FinGraph V} (R : RotSys G)
    {d₁ d₂ : Dart G} (h : Equiv.Perm.SameCycle (facePerm R) d₁ d₂) :
    VReach G d₁.1.1 d₂.1.1 := by
  obtain ⟨n, hn⟩ := sameCycle_nat h
  have key : ∀ m : ℕ, VReach G d₁.1.1 ((facePerm R ^ m) d₁).1.1 := by
    intro m
    induction m with
    | zero => exact VReach.refl _
    | succ m ih =>
      rw [pow_succ', Equiv.Perm.mul_apply, facePerm_tail]
      exact ih.step ((facePerm R ^ m) d₁).2
  rw [← hn]
  exact key n

/-- Any moved point has period at least 2. -/
theorem two_le_periodOf_of_ne {α : Type*} [Fintype α] [DecidableEq α]
    {σ : Equiv.Perm α} {x : α} (hx : σ x ≠ x) : 2 ≤ periodOf σ x := by
  have hpos := (periodOf_spec σ x).1
  have hne1 : periodOf σ x ≠ 1 := by
    intro h1
    have hs := (periodOf_spec σ x).2
    rw [h1, pow_one] at hs
    exact hx hs
  omega

/-- Single-edge deletion preserves planarity. -/
theorem IsPlanarR_delRotSys {G : FinGraph V} (R : RotSys G) (hplan : IsPlanarR R)
    {a b : V} (hab : a ≠ b) (hAdj : G.Adj a b) :
    IsPlanarR (delRotSys R hab) := by
  have hge := chiStar_delRotSys_ge R hab hAdj
  have hle := chiStar_le_two_compStar _ (delRotSys R hab) rfl
  unfold IsPlanarR at hplan ⊢
  omega

/-- `SameCycle` for `delFaceSkip` matches `SameCycle` for `facePerm R`. -/
theorem sameCycle_delFaceSkip_iff {G : FinGraph V} (R : RotSys G) (a b : V)
    (d₁ d₂ : Dart (G.deleteEdge a b)) :
    Equiv.Perm.SameCycle (delFaceSkip R a b) d₁ d₂ ↔
      Equiv.Perm.SameCycle (facePerm R) (dartIncl d₁) (dartIncl d₂) := by
  rw [sameCycle_congr (delDartEquiv a b).symm (skipPerm (facePerm R) a b)
    (delFaceSkip R a b) (fun _ => rfl), Equiv.symm_symm]
  exact sameCycle_skip_iff (facePerm R) a b (delDartEquiv a b d₁) (delDartEquiv a b d₂)

/-- Merging two distinct cycles via a swap preserves all existing `SameCycle` pairs. -/
theorem sameCycle_swap_merge_of_sameCycle {α : Type*} [Fintype α] [DecidableEq α]
    {σ : Equiv.Perm α} {p q x y : α} (hpq : p ≠ q)
    (hns : ¬ Equiv.Perm.SameCycle σ p q) (hxy : Equiv.Perm.SameCycle σ x y) :
    Equiv.Perm.SameCycle (σ * Equiv.swap p q) x y := by
  by_cases hxp : x ∈ cycleClass σ p
  · have hM := cycleClass_swap_merge hpq hns
    have hxM : x ∈ cycleClass (σ * Equiv.swap p q) p := by
      rw [hM]; exact Finset.mem_union.mpr (Or.inl hxp)
    have hyM : y ∈ cycleClass (σ * Equiv.swap p q) p := by
      rw [hM]
      exact Finset.mem_union.mpr (Or.inl ((mem_cycleClass _ _ _).mpr
        (((mem_cycleClass _ _ _).mp hxp).trans hxy)))
    exact ((mem_cycleClass _ _ _).mp hxM).symm.trans ((mem_cycleClass _ _ _).mp hyM)
  · by_cases hxq : x ∈ cycleClass σ q
    · have hM := cycleClass_swap_merge hpq hns
      have hxM : x ∈ cycleClass (σ * Equiv.swap p q) p := by
        rw [hM]; exact Finset.mem_union.mpr (Or.inr hxq)
      have hyM : y ∈ cycleClass (σ * Equiv.swap p q) p := by
        rw [hM]
        exact Finset.mem_union.mpr (Or.inr ((mem_cycleClass _ _ _).mpr
          (((mem_cycleClass _ _ _).mp hxq).trans hxy)))
      exact ((mem_cycleClass _ _ _).mp hxM).symm.trans ((mem_cycleClass _ _ _).mp hyM)
    · have hcls := cycleClass_swap_of_notMem hxp hxq
      have hy : y ∈ cycleClass (σ * Equiv.swap p q) x := by
        rw [hcls]; exact (mem_cycleClass _ _ _).mpr hxy
      exact (mem_cycleClass _ _ _).mp hy

/-- Deletion-phase invariant for identifying `b` into `a`. -/
def CanGlue {G : FinGraph V} (R : RotSys G) (a b : V) : Prop :=
  (∀ w, ¬ G.Adj b w) ∨ ¬ VReach G a b ∨ OnCommonFace R a b

/-- Deleting any single edge `(b, w)` with `w ≠ a` preserves `CanGlue R a b`. -/
theorem canGlue_delRotSys {G : FinGraph V} (R : RotSys G) (hplan : IsPlanarR R)
    {a b w : V} (hab : a ≠ b) (haw : a ≠ w) (hbw : b ≠ w) (hAdj : G.Adj b w)
    (hg : CanGlue R a b) : CanGlue (delRotSys R hbw) a b := by
  rcases hg with hiso | hnr | hface
  · exact absurd hAdj (hiso w)
  · exact Or.inr (Or.inl fun hr => hnr (VReach.mono (G := G.deleteEdge b w) (fun _ _ h => h.1) hr))
  · by_cases hBa : R.rot (delDartA hAdj) = delDartA hAdj
    · left
      intro u hu
      have hleaf := (rot_delDartA_eq_self_iff R hAdj).mp hBa
      exact hu.2 (Or.inl ⟨rfl, hleaf u hu.1⟩)
    · obtain ⟨da, db, hda, hdb, hsc⟩ := hface
      have hda_surv : da.1 ≠ (b, w) ∧ da.1 ≠ (w, b) :=
        ⟨fun h => hab (hda.symm.trans (congrArg Prod.fst h)),
         fun h => haw (hda.symm.trans (congrArg Prod.fst h))⟩
      let da' : Dart (G.deleteEdge b w) := (delDartEquiv b w).symm ⟨da, hda_surv⟩
      have hda'_incl : dartIncl da' = da := dartIncl_delDartEquiv_symm b w _
      have hda'_tail : da'.1.1 = a := by
        have := congrArg (fun d : Dart G => d.1.1) hda'_incl
        exact this.trans hda
      let rA : Dart G := R.rot (delDartA hAdj)
      have hrA_tail : rA.1.1 = b := R.rot_tail _
      have hrA_surv : rA.1 ≠ (b, w) ∧ rA.1 ≠ (w, b) :=
        ⟨fun h => hBa (Subtype.ext h),
         fun h => hbw (hrA_tail.symm.trans (congrArg Prod.fst h))⟩
      let rA' : Dart (G.deleteEdge b w) := (delDartEquiv b w).symm ⟨rA, hrA_surv⟩
      have hrA'_incl : dartIncl rA' = rA := dartIncl_delDartEquiv_symm b w _
      have hrA'_tail : rA'.1.1 = b := by
        have := congrArg (fun d : Dart G => d.1.1) hrA'_incl
        exact this.trans hrA_tail
      by_cases hBb : R.rot (delDartB hAdj) = delDartB hAdj
      · right; right
        have hfp := facePerm_delRotSys_skip R hbw hAdj (Or.inr hBb)
        by_cases hdb_eq : db = delDartA hAdj
        · refine ⟨da', rA', hda'_tail, hrA'_tail, ?_⟩
          rw [hfp, sameCycle_delFaceSkip_iff, hda'_incl, hrA'_incl]
          have hstep : Equiv.Perm.SameCycle (facePerm R) (delDartA hAdj) rA :=
            ⟨(2 : ℤ), by
              change (facePerm R ^ (2 : ℕ)) (delDartA hAdj) = rA
              rw [pow_two, Equiv.Perm.mul_apply, facePerm_delDartA, hBb, facePerm_delDartB]⟩
          exact hsc.trans (hdb_eq ▸ hstep)
        · have hdb_surv : db.1 ≠ (b, w) ∧ db.1 ≠ (w, b) :=
            ⟨fun h => hdb_eq (Subtype.ext h),
             fun h => hbw (hdb.symm.trans (congrArg Prod.fst h))⟩
          let db' : Dart (G.deleteEdge b w) := (delDartEquiv b w).symm ⟨db, hdb_surv⟩
          have hdb'_incl : dartIncl db' = db := dartIncl_delDartEquiv_symm b w _
          have hdb'_tail : db'.1.1 = b := by
            have := congrArg (fun d : Dart G => d.1.1) hdb'_incl
            exact this.trans hdb
          refine ⟨da', db', hda'_tail, hdb'_tail, ?_⟩
          rw [hfp, sameCycle_delFaceSkip_iff, hda'_incl, hdb'_incl]
          exact hsc
      · have hfp := facePerm_delRotSys_swap R hbw hAdj hBa hBb
        let p' : Dart (G.deleteEdge b w) :=
          (delDartEquiv b w).symm ⟨spliceP R hAdj, spliceP_survives R hbw hAdj hBa⟩
        let q' : Dart (G.deleteEdge b w) :=
          (delDartEquiv b w).symm ⟨spliceQ R hAdj, spliceQ_survives R hbw hAdj hBb⟩
        have hp'_incl : dartIncl p' = spliceP R hAdj := dartIncl_delDartEquiv_symm b w _
        have hq'_incl : dartIncl q' = spliceQ R hAdj := dartIncl_delDartEquiv_symm b w _
        have hpq' : p' ≠ q' := by
          intro h
          have h1 := congrArg (fun e : Dart (G.deleteEdge b w) => (dartIncl e).1.2) h
          rw [hp'_incl, hq'_incl, spliceP_snd, spliceQ_snd] at h1
          exact hbw h1
        have hfp_p' : facePerm (delRotSys R hbw) p' = rA' := by
          apply dartIncl_injective
          rw [dartIncl_facePerm_delRotSys_of_del R hbw p'
            (Or.inl (by rw [hp'_incl, facePerm_spliceP]; rfl)),
            hp'_incl, facePerm_spliceP, hrA'_incl]
        let rB : Dart G := R.rot (delDartB hAdj)
        have hrB_tail : rB.1.1 = w := R.rot_tail _
        have hrB_surv : rB.1 ≠ (b, w) ∧ rB.1 ≠ (w, b) :=
          ⟨fun h => hbw ((congrArg Prod.fst h).symm.trans hrB_tail),
           fun h => hBb (Subtype.ext h)⟩
        let rB' : Dart (G.deleteEdge b w) := (delDartEquiv b w).symm ⟨rB, hrB_surv⟩
        have hrB'_incl : dartIncl rB' = rB := dartIncl_delDartEquiv_symm b w _
        have hrB'_tail : rB'.1.1 = w := by
          have := congrArg (fun d : Dart G => d.1.1) hrB'_incl
          exact this.trans hrB_tail
        have hfp_q' : facePerm (delRotSys R hbw) q' = rB' := by
          apply dartIncl_injective
          rw [dartIncl_facePerm_delRotSys_of_del R hbw q'
            (Or.inr (by rw [hq'_incl, facePerm_spliceQ]; rfl)),
            hq'_incl, facePerm_spliceQ, hrB'_incl]
        by_cases hsc_pq : Equiv.Perm.SameCycle (facePerm R) (spliceP R hAdj) (spliceQ R hAdj)
        · -- Case A split: `b — w` is a bridge of `G`.
          have hsc_pq' : Equiv.Perm.SameCycle (delFaceSkip R b w) p' q' := by
            rw [sameCycle_delFaceSkip_iff, hp'_incl, hq'_incl]; exact hsc_pq
          have hnoReach : ¬ VReach (G.deleteEdge b w) b w := by
            intro hreach
            have hvcc : (vertexCompCount (G.deleteEdge b w) : ℤ) ≤ (vertexCompCount G : ℤ) := by
              exact_mod_cast vertexCompCount_deleteEdge_le_of_reach hAdj hreach
            have hiso : (isoCount (G.deleteEdge b w) : ℤ) = (isoCount G : ℤ) := by
              exact_mod_cast isoCount_deleteEdge_caseA hbw hAdj
                (mt (rot_delDartA_eq_self_iff R hAdj).mpr hBa)
                (mt (rot_delDartB_eq_self_iff R hAdj).mpr hBb)
            have hstar : (starCount (G.deleteEdge b w) : ℤ) = (starCount G : ℤ) := by
              have h1 : (starCount (G.deleteEdge b w) : ℤ) +
                  (isoCount (G.deleteEdge b w) : ℤ) = Fintype.card V := by
                exact_mod_cast starCount_add_isoCount (G.deleteEdge b w)
              have h2 : (starCount G : ℤ) + (isoCount G : ℤ) = Fintype.card V := by
                exact_mod_cast starCount_add_isoCount G
              omega
            have hdart : (Fintype.card (Dart (G.deleteEdge b w)) : ℤ) + 2 =
                (Fintype.card (Dart G) : ℤ) := by
              exact_mod_cast card_dart_deleteEdge hAdj
            have hF : (faceCount (delRotSys R hbw) : ℤ) = (faceCount R : ℤ) + 1 := by
              have h := faceCount_deleteEdge_caseA R hbw hAdj hBa hBb
              rwa [if_pos hsc_pq] at h
            have hle := chiStar_le_two_compStar _ (delRotSys R hbw) rfl
            unfold IsPlanarR at hplan
            unfold chiStar compStar at hplan hle
            omega
          by_cases hda_in : da' ∈ cycleClass (delFaceSkip R b w) p'
          · have hunion : cycleClass (facePerm (delRotSys R hbw)) p' ∪
                cycleClass (facePerm (delRotSys R hbw)) q' =
                cycleClass (delFaceSkip R b w) p' := by
              rw [hfp, cycleClass_swap_split_x hpq' hsc_pq',
                cycleClass_swap_split_y hpq' hsc_pq']
              exact split_arcs_union hpq' hsc_pq'
            have hmemU : da' ∈ cycleClass (facePerm (delRotSys R hbw)) p' ∪
                cycleClass (facePerm (delRotSys R hbw)) q' := hunion.symm ▸ hda_in
            rw [Finset.mem_union] at hmemU
            rcases hmemU with hL | hR
            · right; right
              refine ⟨da', rA', hda'_tail, hrA'_tail, ?_⟩
              have hp_rA : Equiv.Perm.SameCycle (facePerm (delRotSys R hbw)) p' rA' :=
                ⟨(1 : ℤ), by rw [zpow_one]; exact hfp_p'⟩
              exact ((mem_cycleClass _ _ _).mp hL).symm.trans hp_rA
            · right; left
              have hq_rB : Equiv.Perm.SameCycle (facePerm (delRotSys R hbw)) q' rB' :=
                ⟨(1 : ℤ), by rw [zpow_one]; exact hfp_q'⟩
              have hda_rB : Equiv.Perm.SameCycle (facePerm (delRotSys R hbw)) da' rB' :=
                ((mem_cycleClass _ _ _).mp hR).symm.trans hq_rB
              have haw_reach : VReach (G.deleteEdge b w) a w := by
                have hr := VReach_of_sameCycle_facePerm (delRotSys R hbw) hda_rB
                rwa [hda'_tail, hrB'_tail] at hr
              exact fun hab_reach => hnoReach (hab_reach.symm.trans haw_reach)
          · have hdb_ne : db ≠ delDartA hAdj := by
              intro hEq
              apply hda_in
              rw [mem_cycleClass, sameCycle_delFaceSkip_iff, hp'_incl, hda'_incl]
              have hp_dA : Equiv.Perm.SameCycle (facePerm R) (spliceP R hAdj) (delDartA hAdj) :=
                ⟨(1 : ℤ), by rw [zpow_one]; exact facePerm_spliceP R hAdj⟩
              exact hp_dA.trans (hEq ▸ hsc.symm)
            have hdb_surv : db.1 ≠ (b, w) ∧ db.1 ≠ (w, b) :=
              ⟨fun h => hdb_ne (Subtype.ext h),
               fun h => hbw (hdb.symm.trans (congrArg Prod.fst h))⟩
            let db' : Dart (G.deleteEdge b w) := (delDartEquiv b w).symm ⟨db, hdb_surv⟩
            have hdb'_incl : dartIncl db' = db := dartIncl_delDartEquiv_symm b w _
            have hdb'_tail : db'.1.1 = b := by
              have := congrArg (fun d : Dart G => d.1.1) hdb'_incl
              exact this.trans hdb
            have hda_notq : da' ∉ cycleClass (delFaceSkip R b w) q' := by
              rwa [← cycleClass_eq_of_sameCycle hsc_pq']
            right; right
            refine ⟨da', db', hda'_tail, hdb'_tail, ?_⟩
            have hcls := cycleClass_swap_of_notMem hda_in hda_notq
            rw [← mem_cycleClass, hfp, hcls, mem_cycleClass, sameCycle_delFaceSkip_iff,
              hda'_incl, hdb'_incl]
            exact hsc
        · -- Case A merge: merging two face cycles keeps `a` and `b` on a common face.
          have hns_pq' : ¬ Equiv.Perm.SameCycle (delFaceSkip R b w) p' q' := by
            rw [sameCycle_delFaceSkip_iff, hp'_incl, hq'_incl]; exact hsc_pq
          right; right
          by_cases hdb_eq : db = delDartA hAdj
          · refine ⟨da', rA', hda'_tail, hrA'_tail, ?_⟩
            have hda_p : Equiv.Perm.SameCycle (delFaceSkip R b w) da' p' := by
              rw [sameCycle_delFaceSkip_iff, hda'_incl, hp'_incl]
              have hp_dA : Equiv.Perm.SameCycle (facePerm R) (spliceP R hAdj) (delDartA hAdj) :=
                ⟨(1 : ℤ), by rw [zpow_one]; exact facePerm_spliceP R hAdj⟩
              exact hsc.trans (hdb_eq ▸ hp_dA.symm)
            have hda_p_m := sameCycle_swap_merge_of_sameCycle hpq' hns_pq' hda_p
            have hp_rA : Equiv.Perm.SameCycle (facePerm (delRotSys R hbw)) p' rA' :=
              ⟨(1 : ℤ), by rw [zpow_one]; exact hfp_p'⟩
            rw [hfp] at hp_rA ⊢
            exact hda_p_m.trans hp_rA
          · have hdb_surv : db.1 ≠ (b, w) ∧ db.1 ≠ (w, b) :=
              ⟨fun h => hdb_eq (Subtype.ext h),
               fun h => hbw (hdb.symm.trans (congrArg Prod.fst h))⟩
            let db' : Dart (G.deleteEdge b w) := (delDartEquiv b w).symm ⟨db, hdb_surv⟩
            have hdb'_incl : dartIncl db' = db := dartIncl_delDartEquiv_symm b w _
            have hdb'_tail : db'.1.1 = b := by
              have := congrArg (fun d : Dart G => d.1.1) hdb'_incl
              exact this.trans hdb
            refine ⟨da', db', hda'_tail, hdb'_tail, ?_⟩
            rw [hfp]
            apply sameCycle_swap_merge_of_sameCycle hpq' hns_pq'
            rw [sameCycle_delFaceSkip_iff, hda'_incl, hdb'_incl]
            exact hsc

def deleteStarList (G : FinGraph V) (b : V) : List V → FinGraph V
  | [] => G
  | w :: l => (deleteStarList G b l).deleteEdge b w

theorem deleteStarList_adj (G : FinGraph V) (b : V) :
    ∀ (l : List V) (x y : V),
      (deleteStarList G b l).Adj x y ↔
        G.Adj x y ∧ ¬ ((x = b ∧ y ∈ l) ∨ (y = b ∧ x ∈ l)) := by
  intro l
  induction l with
  | nil => intro x y; simp [deleteStarList]
  | cons w l ih =>
    intro x y
    show ((deleteStarList G b l).deleteEdge b w).Adj x y ↔ _
    change (deleteStarList G b l).Adj x y ∧ ¬ ((x = b ∧ y = w) ∨ (x = w ∧ y = b)) ↔ _
    rw [ih]
    simp only [List.mem_cons]
    tauto

theorem deleteStarList_planar_canGlue {G : FinGraph V} (R : RotSys G)
    (hplan : IsPlanarR R) {a b : V} (hab : a ≠ b) (hg : CanGlue R a b) :
    ∀ (l : List V), l.Nodup → (∀ w ∈ l, a ≠ w ∧ b ≠ w ∧ G.Adj b w) →
      ∃ R₁ : RotSys (deleteStarList G b l),
        IsPlanarR R₁ ∧ CanGlue R₁ a b := by
  intro l
  induction l with
  | nil => intro _ _; exact ⟨R, hplan, hg⟩
  | cons w l ih =>
    intro hnd hw
    have hnd' : l.Nodup := (List.nodup_cons.mp hnd).2
    have hnin : w ∉ l := (List.nodup_cons.mp hnd).1
    have hw' : ∀ u ∈ l, a ≠ u ∧ b ≠ u ∧ G.Adj b u :=
      fun u hu => hw u (List.mem_cons_of_mem _ hu)
    obtain ⟨haw, hbw, hAdj⟩ := hw w List.mem_cons_self
    obtain ⟨R₀, hplan₀, hg₀⟩ := ih hnd' hw'
    have hAdj₀ : (deleteStarList G b l).Adj b w := by
      rw [deleteStarList_adj]
      refine ⟨hAdj, ?_⟩
      rintro (⟨-, hm⟩ | ⟨hb, -⟩)
      · exact hnin hm
      · exact hbw hb.symm
    exact ⟨delRotSys R₀ hbw, IsPlanarR_delRotSys R₀ hplan₀ hbw hAdj₀,
      canGlue_delRotSys R₀ hplan₀ hab haw hbw hAdj₀ hg₀⟩

def identMap {a b : V} (hab : a ≠ b) (v : V) : {u : V // u ≠ b} :=
  if hv : v = b then ⟨a, hab⟩ else ⟨v, hv⟩

theorem identMap_b {a b : V} (hab : a ≠ b) : identMap hab b = ⟨a, hab⟩ := by
  unfold identMap; rw [dif_pos rfl]

theorem identMap_a {a b : V} (hab : a ≠ b) : identMap hab a = ⟨a, hab⟩ := by
  unfold identMap; rw [dif_neg hab]

theorem identMap_of_ne {a b : V} (hab : a ≠ b) {v : V} (hv : v ≠ b) :
    identMap hab v = ⟨v, hv⟩ := by
  unfold identMap; rw [dif_neg hv]

def contractGraph (G₁ : FinGraph V) {a b : V} (hnadj : ¬ G₁.Adj a b) :
    FinGraph {u : V // u ≠ b} where
  Adj x y := G₁.Adj x.1 y.1 ∨ (x.1 = a ∧ G₁.Adj b y.1) ∨ (y.1 = a ∧ G₁.Adj x.1 b)
  symm := by
    rintro x y (h | ⟨hx, h⟩ | ⟨hy, h⟩)
    · exact Or.inl (G₁.symm _ _ h)
    · exact Or.inr (Or.inr ⟨hx, G₁.symm _ _ h⟩)
    · exact Or.inr (Or.inl ⟨hy, G₁.symm _ _ h⟩)
  irrefl := by
    rintro x (h | ⟨hx, h⟩ | ⟨hx, h⟩)
    · exact G₁.irrefl _ h
    · rw [hx] at h; exact hnadj (G₁.symm _ _ h)
    · rw [hx] at h; exact hnadj h

theorem contractGraph_adj_ident {G₁ : FinGraph V} {a b : V} (hab : a ≠ b)
    (hnadj : ¬ G₁.Adj a b) {u w : V} (h : G₁.Adj u w) :
    (contractGraph G₁ hnadj).Adj (identMap hab u) (identMap hab w) := by
  by_cases hub : u = b
  · rw [hub] at h ⊢
    have hwb : w ≠ b := fun he => G₁.irrefl b (by rw [he] at h; exact h)
    rw [identMap_b, identMap_of_ne hab hwb]
    exact Or.inr (Or.inl ⟨rfl, h⟩)
  · by_cases hwb : w = b
    · rw [hwb] at h ⊢
      rw [identMap_of_ne hab hub, identMap_b]
      exact Or.inr (Or.inr ⟨rfl, h⟩)
    · rw [identMap_of_ne hab hub, identMap_of_ne hab hwb]
      exact Or.inl h

/-- Forward dart map of the contraction. -/
def contractDartFwd {G₁ : FinGraph V} {a b : V} (hab : a ≠ b) (hnadj : ¬ G₁.Adj a b)
    (d : Dart G₁) : Dart (contractGraph G₁ hnadj) :=
  ⟨(identMap hab d.1.1, identMap hab d.1.2), contractGraph_adj_ident hab hnadj d.2⟩
open Classical in

/-- Backward vertex pair of the contraction. -/
noncomputable def contractPair {G₁ : FinGraph V} {a b : V} (hnadj : ¬ G₁.Adj a b)
    (e : Dart (contractGraph G₁ hnadj)) : V × V :=
  if G₁.Adj e.1.1.1 e.1.2.1 then (e.1.1.1, e.1.2.1)
  else if e.1.1.1 = a ∧ G₁.Adj b e.1.2.1 then (b, e.1.2.1)
  else (e.1.1.1, b)

theorem contractPair_adj {G₁ : FinGraph V} {a b : V} (hnadj : ¬ G₁.Adj a b)
    (e : Dart (contractGraph G₁ hnadj)) :
    G₁.Adj (contractPair hnadj e).1 (contractPair hnadj e).2 := by
  classical
  unfold contractPair
  split_ifs with h1 h2
  · exact h1
  · exact h2.2
  · rcases e.2 with h | h | h
    · exact absurd h h1
    · exact absurd h h2
    · exact h.2

/-- Backward dart map of the contraction. -/
noncomputable def contractDartBwd {G₁ : FinGraph V} {a b : V} (hnadj : ¬ G₁.Adj a b)
    (e : Dart (contractGraph G₁ hnadj)) : Dart G₁ :=
  ⟨contractPair hnadj e, contractPair_adj hnadj e⟩
open Classical in

theorem contractDartBwd_val {G₁ : FinGraph V} {a b : V} (hnadj : ¬ G₁.Adj a b)
    (e : Dart (contractGraph G₁ hnadj)) :
    (contractDartBwd hnadj e).1 =
      if G₁.Adj e.1.1.1 e.1.2.1 then (e.1.1.1, e.1.2.1)
      else if e.1.1.1 = a ∧ G₁.Adj b e.1.2.1 then (b, e.1.2.1)
      else (e.1.1.1, b) := rfl

theorem contractDartBwd_fwd {G₁ : FinGraph V} {a b : V} (hab : a ≠ b)
    (hnadj : ¬ G₁.Adj a b) (hncomm : ∀ w, ¬ (G₁.Adj a w ∧ G₁.Adj b w))
    (d : Dart G₁) : contractDartBwd hnadj (contractDartFwd hab hnadj d) = d := by
  classical
  obtain ⟨⟨x, y⟩, hxy⟩ := d
  apply Subtype.ext
  rw [contractDartBwd_val]
  show (if G₁.Adj (identMap hab x).1 (identMap hab y).1
      then ((identMap hab x).1, (identMap hab y).1)
      else if (identMap hab x).1 = a ∧ G₁.Adj b (identMap hab y).1
      then (b, (identMap hab y).1) else ((identMap hab x).1, b)) = (x, y)
  by_cases hxb : x = b
  · have hby : G₁.Adj b y := by rw [← hxb]; exact hxy
    have hyb : y ≠ b := fun he => G₁.irrefl b (by rw [he] at hby; exact hby)
    have hna : ¬ G₁.Adj a y := fun ha => hncomm y ⟨ha, hby⟩
    rw [hxb, identMap_b, identMap_of_ne hab hyb]
    dsimp only
    rw [if_neg hna, if_pos ⟨rfl, hby⟩]
  · by_cases hyb : y = b
    · have hxb' : G₁.Adj x b := by rw [← hyb]; exact hxy
      have hna : ¬ G₁.Adj x a := fun ha => hncomm x ⟨G₁.symm _ _ ha, G₁.symm _ _ hxb'⟩
      have hnb : ¬ (x = a ∧ G₁.Adj b a) := fun h => hnadj (G₁.symm _ _ h.2)
      rw [hyb, identMap_b, identMap_of_ne hab hxb]
      dsimp only
      rw [if_neg hna, if_neg hnb]
    · rw [identMap_of_ne hab hxb, identMap_of_ne hab hyb]
      dsimp only
      rw [if_pos hxy]

theorem contractDartFwd_bwd {G₁ : FinGraph V} {a b : V} (hab : a ≠ b)
    (hnadj : ¬ G₁.Adj a b) (e : Dart (contractGraph G₁ hnadj)) :
    contractDartFwd hab hnadj (contractDartBwd hnadj e) = e := by
  classical
  apply Subtype.ext
  show (identMap hab (contractDartBwd hnadj e).1.1,
    identMap hab (contractDartBwd hnadj e).1.2) = e.1
  rw [contractDartBwd_val]
  split_ifs with h1 h2
  · exact Prod.ext (identMap_of_ne hab e.1.1.2) (identMap_of_ne hab e.1.2.2)
  · refine Prod.ext ?_ (identMap_of_ne hab e.1.2.2)
    rw [identMap_b]; exact Subtype.ext h2.1.symm
  · have h3 : e.1.2.1 = a ∧ G₁.Adj e.1.1.1 b := by
      rcases e.2 with h | h | h
      · exact absurd h h1
      · exact absurd h h2
      · exact h
    refine Prod.ext (identMap_of_ne hab e.1.1.2) ?_
    rw [identMap_b]; exact Subtype.ext h3.1.symm

/-- Exact dart bijection when `a` and `b` are non-adjacent with no common neighbors. -/
noncomputable def contractDartEquiv {G₁ : FinGraph V} {a b : V} (hab : a ≠ b)
    (hnadj : ¬ G₁.Adj a b) (hncomm : ∀ w, ¬ (G₁.Adj a w ∧ G₁.Adj b w)) :
    Dart G₁ ≃ Dart (contractGraph G₁ hnadj) where
  toFun := contractDartFwd hab hnadj
  invFun := contractDartBwd hnadj
  left_inv := contractDartBwd_fwd hab hnadj hncomm
  right_inv := contractDartFwd_bwd hab hnadj

theorem contractDartEquiv_edgeFlip {G₁ : FinGraph V} {a b : V} (hab : a ≠ b)
    (hnadj : ¬ G₁.Adj a b) (hncomm : ∀ w, ¬ (G₁.Adj a w ∧ G₁.Adj b w))
    (d : Dart G₁) :
    contractDartEquiv hab hnadj hncomm (edgeFlip G₁ d) =
      edgeFlip (contractGraph G₁ hnadj) (contractDartEquiv hab hnadj hncomm d) :=
  Subtype.ext rfl

theorem ident_contract_vreach {G₁ : FinGraph V} {a b : V} (hab : a ≠ b)
    (hnadj : ¬ G₁.Adj a b) {u v : V} (h : VReach G₁ u v) :
    VReach (contractGraph G₁ hnadj) (identMap hab u) (identMap hab v) := by
  induction h with
  | refl => exact VReach.refl _
  | step _ hadj ih => exact ih.step (contractGraph_adj_ident hab hnadj hadj)

/-- Exact reachability relation in `contractGraph`. -/
theorem VReach_contractGraph_iff {G₁ : FinGraph V} {a b : V} (hab : a ≠ b)
    (hnadj : ¬ G₁.Adj a b) (x y : {u : V // u ≠ b}) :
    VReach (contractGraph G₁ hnadj) x y ↔
      VReach G₁ x.1 y.1 ∨
        ((VReach G₁ x.1 a ∨ VReach G₁ x.1 b) ∧ (VReach G₁ y.1 a ∨ VReach G₁ y.1 b)) := by
  constructor
  · intro hr
    induction hr with
    | refl => exact Or.inl (VReach.refl _)
    | step _ hadj ih =>
      rename_i z w
      rcases hadj with h | ⟨hz, h⟩ | ⟨hw, h⟩
      · rcases ih with hxz | ⟨hx, hz⟩
        · exact Or.inl (hxz.step h)
        · exact Or.inr ⟨hx, hz.elim (fun h1 => Or.inl ((VReach.of_adj h).symm.trans h1))
            (fun h1 => Or.inr ((VReach.of_adj h).symm.trans h1))⟩
      · right
        refine ⟨?_, Or.inr (VReach.of_adj h).symm⟩
        rcases ih with hxz | ⟨hx, -⟩
        · exact Or.inl (hz ▸ hxz)
        · exact hx
      · right
        refine ⟨?_, Or.inl (by rw [hw]; exact VReach.refl _)⟩
        rcases ih with hxz | ⟨hx, -⟩
        · exact Or.inr (hxz.step h)
        · exact hx
  · rintro (h | ⟨hx, hy⟩)
    · have := ident_contract_vreach hab hnadj h
      rwa [identMap_of_ne hab x.2, identMap_of_ne hab y.2] at this
    · have hx' : VReach (contractGraph G₁ hnadj) x ⟨a, hab⟩ := by
        rcases hx with hxa | hxb
        · have := ident_contract_vreach hab hnadj hxa
          rwa [identMap_of_ne hab x.2, identMap_a] at this
        · have := ident_contract_vreach hab hnadj hxb
          rwa [identMap_of_ne hab x.2, identMap_b] at this
      have hy' : VReach (contractGraph G₁ hnadj) y ⟨a, hab⟩ := by
        rcases hy with hya | hyb
        · have := ident_contract_vreach hab hnadj hya
          rwa [identMap_of_ne hab y.2, identMap_a] at this
        · have := ident_contract_vreach hab hnadj hyb
          rwa [identMap_of_ne hab y.2, identMap_b] at this
      exact hx'.trans hy'.symm

/-- Core splice construction: identifies non-isolated `b` into non-isolated `a`
    when `¬ G₁.Adj a b`, no common neighbors exist, and either `¬ VReach G₁ a b`
    or `OnCommonFace R₁ a b`. -/
theorem identify_planarR {G₁ : FinGraph V} (R₁ : RotSys G₁) (hplan : IsPlanarR R₁)
    {a b : V} (hab : a ≠ b) (hnadj : ¬ G₁.Adj a b)
    (hncomm : ∀ w, ¬ (G₁.Adj a w ∧ G₁.Adj b w))
    (ha_adj : ∃ w, G₁.Adj a w) (hb_adj : ∃ w, G₁.Adj b w)
    (hglue : ¬ VReach G₁ a b ∨ OnCommonFace R₁ a b) :
    ∃ R' : RotSys (contractGraph G₁ hnadj), IsPlanarR R' := by
  classical
  let G' := contractGraph G₁ hnadj
  let a' : {u : V // u ≠ b} := ⟨a, hab⟩
  let eD : Dart G₁ ≃ Dart G' := contractDartEquiv hab hnadj hncomm
  obtain ⟨wa, hwa⟩ := ha_adj
  obtain ⟨wb, hwb⟩ := hb_adj
  have hwa_ne_a : wa ≠ a := fun h => G₁.irrefl a (h ▸ hwa)
  have hwa_ne_b : wa ≠ b := fun h => hnadj (h ▸ hwa)
  have hwb_ne_b : wb ≠ b := fun h => G₁.irrefl b (h ▸ hwb)
  -- Choose splice darts `da` (tail `a`) and `db` (tail `b`).
  have hexDarts : ∃ da db : Dart G₁, da.1.1 = a ∧ db.1.1 = b ∧
      (VReach G₁ a b → Equiv.Perm.SameCycle (facePerm R₁) da db) := by
    by_cases hr : VReach G₁ a b
    · rcases hglue with hnr | ⟨da, db, hda, hdb, hsc⟩
      · exact absurd hr hnr
      · exact ⟨da, db, hda, hdb, fun _ => hsc⟩
    · exact ⟨⟨(a, wa), hwa⟩, ⟨(b, wb), hwb⟩, rfl, rfl, fun h => absurd h hr⟩
  obtain ⟨da, db, hda, hdb, hsc_of_reach⟩ := hexDarts
  let pa : Dart G₁ := R₁.rot.symm da
  let pb : Dart G₁ := R₁.rot.symm db
  have hpa_tail : pa.1.1 = a := (rot_symm_tail R₁ da).trans hda
  have hpb_tail : pb.1.1 = b := (rot_symm_tail R₁ db).trans hdb
  have hpab : pa ≠ pb := fun h => hab (hpa_tail.symm.trans ((congrArg (fun d : Dart G₁ => d.1.1) h).trans hpb_tail))
  have hns_rot : ¬ Equiv.Perm.SameCycle R₁.rot pa pb := by
    rintro ⟨k, hk⟩
    have ht := congrArg (fun d : Dart G₁ => d.1.1) hk
    rw [rot_zpow_tail, hpa_tail, hpb_tail] at ht
    exact hab ht
  let rot₁ : Equiv.Perm (Dart G₁) := R₁.rot * Equiv.swap pa pb
  let rot' : Equiv.Perm (Dart G') := eD.symm.trans (rot₁.trans eD)
  have hrot'_apply : ∀ e : Dart G', rot' e = eD (rot₁ (eD.symm e)) := fun _ => rfl
  let R' : RotSys G' :=
    { rot := rot'
      rot_tail := fun e => by
        rw [hrot'_apply]
        obtain ⟨d, rfl⟩ : ∃ d, eD d = e := ⟨eD.symm e, Equiv.apply_symm_apply eD e⟩
        rw [Equiv.symm_apply_apply]
        change identMap hab (rot₁ d).1.1 = identMap hab d.1.1
        by_cases h1 : d = pa
        · rw [h1]
          have hstep : rot₁ pa = db := by
            change R₁.rot (Equiv.swap pa pb pa) = db
            rw [Equiv.swap_apply_left]; exact Equiv.apply_symm_apply R₁.rot db
          rw [hstep, hdb, hpa_tail, identMap_b, identMap_a]
        · by_cases h2 : d = pb
          · rw [h2]
            have hstep : rot₁ pb = da := by
              change R₁.rot (Equiv.swap pa pb pb) = da
              rw [Equiv.swap_apply_right]; exact Equiv.apply_symm_apply R₁.rot da
            rw [hstep, hda, hpb_tail, identMap_a, identMap_b]
          · have hstep : rot₁ d = R₁.rot d := by
              change R₁.rot (Equiv.swap pa pb d) = R₁.rot d
              rw [Equiv.swap_apply_of_ne_of_ne h1 h2]
            rw [hstep, R₁.rot_tail]
      rot_cycles := fun e₁ e₂ ht => by
        let d₁ := eD.symm e₁
        let d₂ := eD.symm e₂
        have he₁ : e₁ = eD d₁ := (Equiv.apply_symm_apply eD e₁).symm
        have he₂ : e₂ = eD d₂ := (Equiv.apply_symm_apply eD e₂).symm
        have htid : identMap hab d₁.1.1 = identMap hab d₂.1.1 := by
          have := ht; rw [he₁, he₂] at this; exact this
        have hsc : Equiv.Perm.SameCycle rot₁ d₁ d₂ := by
          by_cases h1ab : d₁.1.1 = a ∨ d₁.1.1 = b
          · have h2ab : d₂.1.1 = a ∨ d₂.1.1 = b := by
              have h1eq : identMap hab d₁.1.1 = a' := by
                rcases h1ab with h | h
                · rw [h, identMap_a]
                · rw [h, identMap_b]
              rw [h1eq] at htid
              by_cases h2b : d₂.1.1 = b
              · exact Or.inr h2b
              · rw [identMap_of_ne hab h2b] at htid
                exact Or.inl (congrArg Subtype.val htid).symm
            have hM := cycleClass_swap_merge hpab hns_rot
            have hmem : ∀ d : Dart G₁, d.1.1 = a ∨ d.1.1 = b →
                d ∈ cycleClass rot₁ pa := by
              intro d hd
              rw [hM, Finset.mem_union, mem_cycleClass, mem_cycleClass]
              rcases hd with h | h
              · obtain ⟨k, hk⟩ := R₁.rot_cycles pa d (hpa_tail.trans h.symm)
                exact Or.inl ⟨(k : ℤ), by rw [zpow_natCast]; exact hk⟩
              · obtain ⟨k, hk⟩ := R₁.rot_cycles pb d (hpb_tail.trans h.symm)
                exact Or.inr ⟨(k : ℤ), by rw [zpow_natCast]; exact hk⟩
            exact ((mem_cycleClass _ _ _).mp (hmem d₁ h1ab)).symm.trans
              ((mem_cycleClass _ _ _).mp (hmem d₂ h2ab))
          · push_neg at h1ab
            have h2b : d₂.1.1 ≠ b := by
              intro h2b
              rw [identMap_of_ne hab h1ab.2, h2b, identMap_b] at htid
              exact h1ab.1 (congrArg Subtype.val htid)
            rw [identMap_of_ne hab h1ab.2, identMap_of_ne hab h2b] at htid
            have htail : d₁.1.1 = d₂.1.1 := congrArg Subtype.val htid
            have h1na : d₁ ∉ cycleClass R₁.rot pa := by
              intro h
              obtain ⟨k, hk⟩ := (mem_cycleClass _ _ _).mp h
              have := congrArg (fun d : Dart G₁ => d.1.1) hk
              rw [rot_zpow_tail, hpa_tail] at this
              exact h1ab.1 this.symm
            have h1nb : d₁ ∉ cycleClass R₁.rot pb := by
              intro h
              obtain ⟨k, hk⟩ := (mem_cycleClass _ _ _).mp h
              have := congrArg (fun d : Dart G₁ => d.1.1) hk
              rw [rot_zpow_tail, hpb_tail] at this
              exact h1ab.2 this.symm
            have hcls := cycleClass_swap_of_notMem h1na h1nb
            obtain ⟨k, hk⟩ := R₁.rot_cycles d₁ d₂ htail
            have hd2 : d₂ ∈ cycleClass rot₁ d₁ := by
              rw [hcls, mem_cycleClass]; exact ⟨(k : ℤ), by rw [zpow_natCast]; exact hk⟩
            exact (mem_cycleClass _ _ _).mp hd2
        obtain ⟨n, hn⟩ := sameCycle_nat hsc
        refine ⟨n, ?_⟩
        rw [pow_conj_nat eD rot₁ rot' hrot'_apply n e₁, hn, Equiv.apply_symm_apply] }
  -- Face permutation conjugation: `facePerm R'` is conjugate to `facePerm R₁ * swap fa fb`.
  let fa : Dart G₁ := edgeFlip G₁ pa
  let fb : Dart G₁ := edgeFlip G₁ pb
  have hfa_fp : facePerm R₁ fa = da := by
    change R₁.rot (edgeFlip G₁ (edgeFlip G₁ pa)) = da
    rw [edgeFlip_self_apply]; exact Equiv.apply_symm_apply R₁.rot da
  have hfb_fp : facePerm R₁ fb = db := by
    change R₁.rot (edgeFlip G₁ (edgeFlip G₁ pb)) = db
    rw [edgeFlip_self_apply]; exact Equiv.apply_symm_apply R₁.rot db
  have hfab : fa ≠ fb := fun h => hpab (by
    have := congrArg (edgeFlip G₁) h
    rwa [edgeFlip_self_apply, edgeFlip_self_apply] at this)
  have hfaceConj : ∀ e : Dart G',
      facePerm R' e = eD ((facePerm R₁ * Equiv.swap fa fb) (eD.symm e)) := by
    intro e
    let d := eD.symm e
    have hflipSymm : eD.symm (edgeFlip G' e) = edgeFlip G₁ d := by
      apply eD.injective
      rw [Equiv.apply_symm_apply, contractDartEquiv_edgeFlip, Equiv.apply_symm_apply]
    change eD (R₁.rot (Equiv.swap pa pb (eD.symm (edgeFlip G' e)))) =
      eD (R₁.rot (edgeFlip G₁ (Equiv.swap fa fb d)))
    rw [hflipSymm]
    congr 2
    by_cases h1 : d = fa
    · rw [h1]
      rw [Equiv.swap_apply_left, edgeFlip_self_apply, Equiv.swap_apply_left,
        edgeFlip_self_apply]
    · by_cases h2 : d = fb
      · rw [h2]
        rw [Equiv.swap_apply_right, edgeFlip_self_apply, Equiv.swap_apply_right,
          edgeFlip_self_apply]
      · have h1' : edgeFlip G₁ d ≠ pa := fun h => h1 (by
          have := congrArg (edgeFlip G₁) h; rwa [edgeFlip_self_apply] at this)
        have h2' : edgeFlip G₁ d ≠ pb := fun h => h2 (by
          have := congrArg (edgeFlip G₁) h; rwa [edgeFlip_self_apply] at this)
        rw [Equiv.swap_apply_of_ne_of_ne h1 h2, Equiv.swap_apply_of_ne_of_ne h1' h2']
  have hfaceCountEq : faceCount R' = bigClassCount (facePerm R₁ * Equiv.swap fa fb) := by
    show (facePerm R').cycleType.card = _
    rw [cycleType_card_eq_bigClassCount]
    exact bigClassCount_congr eD (facePerm R₁ * Equiv.swap fa fb) (facePerm R') hfaceConj
  have hD : Fintype.card (Dart G') = Fintype.card (Dart G₁) :=
    (Fintype.card_congr eD).symm
  -- `starCount G' + 1 = starCount G₁`.
  have hStar : starCount G' + 1 = starCount G₁ := by
    let S₁ := Finset.univ.filter (fun v : V => ¬ ∀ w, ¬ G₁.Adj v w)
    let S' := Finset.univ.filter (fun x : {u : V // u ≠ b} => ¬ ∀ y, ¬ G'.Adj x y)
    have hb_in : b ∈ S₁ :=
      Finset.mem_filter.mpr ⟨Finset.mem_univ b, fun h => h wb hwb⟩
    have hbij : S'.card = (S₁.erase b).card := by
      refine Finset.card_bij (fun x _ => x.1) ?_ ?_ ?_
      · intro x hx
        have hnx : ¬ ∀ y, ¬ G'.Adj x y := (Finset.mem_filter.mp hx).2
        rw [Finset.mem_erase, Finset.mem_filter]
        refine ⟨x.2, Finset.mem_univ x.1, ?_⟩
        intro hall
        by_cases hxa : x.1 = a
        · rw [hxa] at hall; exact hall wa hwa
        · apply hnx
          intro y hy
          rcases hy with h | ⟨h, -⟩ | ⟨-, h⟩
          · exact hall y.1 h
          · exact hxa h
          · exact hall b h
      · intro x₁ _ x₂ _ hEq; exact Subtype.ext hEq
      · intro v hv
        obtain ⟨hvb, hv1⟩ := Finset.mem_erase.mp hv
        have hnv : ¬ ∀ w, ¬ G₁.Adj v w := (Finset.mem_filter.mp hv1).2
        obtain ⟨w, hw⟩ : ∃ w, G₁.Adj v w := by
          by_contra h; push_neg at h; exact hnv h
        refine ⟨⟨v, hvb⟩, Finset.mem_filter.mpr ⟨Finset.mem_univ _, ?_⟩, rfl⟩
        intro hall
        have hadj := contractGraph_adj_ident hab hnadj hw
        rw [identMap_of_ne hab hvb] at hadj
        exact hall (identMap hab w) hadj
    change S'.card + 1 = S₁.card
    rw [hbij, Finset.card_erase_of_mem hb_in]
    have hpos : 1 ≤ S₁.card := Finset.card_pos.mpr ⟨b, hb_in⟩
    omega
  have ha'_pair : 2 ≤ (compClassV G' a').card := by
    have hsub : ({a', ⟨wa, hwa_ne_b⟩} : Finset {u : V // u ≠ b}) ⊆ compClassV G' a' := by
      intro z hz
      rw [Finset.mem_insert, Finset.mem_singleton] at hz
      rw [mem_compClassV]
      rcases hz with rfl | rfl
      · exact VReach.refl _
      · exact VReach.of_adj (Or.inl hwa)
    have hne : (a' : {u : V // u ≠ b}) ≠ ⟨wa, hwa_ne_b⟩ :=
      fun h => hwa_ne_a (congrArg Subtype.val h).symm
    calc 2 = ({a', ⟨wa, hwa_ne_b⟩} : Finset {u : V // u ≠ b}).card :=
          (Finset.card_pair hne).symm
      _ ≤ (compClassV G' a').card := Finset.card_le_card hsub
  have ha_pair : 2 ≤ (compClassV G₁ a).card := by
    have hsub : ({a, wa} : Finset V) ⊆ compClassV G₁ a := by
      intro z hz
      rw [Finset.mem_insert, Finset.mem_singleton] at hz
      rw [mem_compClassV]
      rcases hz with rfl | rfl
      · exact VReach.refl _
      · exact VReach.of_adj hwa
    calc 2 = ({a, wa} : Finset V).card := (Finset.card_pair hwa_ne_a.symm).symm
      _ ≤ (compClassV G₁ a).card := Finset.card_le_card hsub
  have hb_pair : 2 ≤ (compClassV G₁ b).card := by
    have hsub : ({b, wb} : Finset V) ⊆ compClassV G₁ b := by
      intro z hz
      rw [Finset.mem_insert, Finset.mem_singleton] at hz
      rw [mem_compClassV]
      rcases hz with rfl | rfl
      · exact VReach.refl _
      · exact VReach.of_adj hwb
    calc 2 = ({b, wb} : Finset V).card := (Finset.card_pair hwb_ne_b.symm).symm
      _ ≤ (compClassV G₁ b).card := Finset.card_le_card hsub
  refine ⟨R', ?_⟩
  by_cases hreach : VReach G₁ a b
  · -- Subcase 2b: `a` and `b` are in the same component, on a common face.
    -- `ΔV* = -1`, `ΔE = 0`, `ΔF = +1`, `ΔC* = 0`.
    have hsc_da_db : Equiv.Perm.SameCycle (facePerm R₁) da db := hsc_of_reach hreach
    have hsc_fa_fb : Equiv.Perm.SameCycle (facePerm R₁) fa fb := by
      have h1 : Equiv.Perm.SameCycle (facePerm R₁) fa da :=
        ⟨(1 : ℤ), by rw [zpow_one]; exact hfa_fp⟩
      have h2 : Equiv.Perm.SameCycle (facePerm R₁) fb db :=
        ⟨(1 : ℤ), by rw [zpow_one]; exact hfb_fp⟩
      exact h1.trans (hsc_da_db.trans h2.symm)
    have hd1_ge : 2 ≤ distTo (facePerm R₁) fa fb (sameCycle_nat hsc_fa_fb) := by
      have hpos := distTo_pos_of_ne (sameCycle_nat hsc_fa_fb) hfab.symm
      have hne1 : distTo (facePerm R₁) fa fb (sameCycle_nat hsc_fa_fb) ≠ 1 := by
        intro h1
        have hs := distTo_spec (sameCycle_nat hsc_fa_fb)
        rw [h1, pow_one, hfa_fp] at hs
        have hhead : da.1.2 = b := by
          have := congrArg (fun d : Dart G₁ => d.1.2) hs
          exact this.trans hpb_tail
        have hAdj := da.2
        rw [hda, hhead] at hAdj
        exact hnadj hAdj
      omega
    have hd2_ge : 2 ≤ distTo (facePerm R₁) fb fa (sameCycle_nat hsc_fa_fb.symm) := by
      have hpos := distTo_pos_of_ne (sameCycle_nat hsc_fa_fb.symm) hfab
      have hne1 : distTo (facePerm R₁) fb fa (sameCycle_nat hsc_fa_fb.symm) ≠ 1 := by
        intro h1
        have hs := distTo_spec (sameCycle_nat hsc_fa_fb.symm)
        rw [h1, pow_one, hfb_fp] at hs
        have hhead : db.1.2 = a := by
          have := congrArg (fun d : Dart G₁ => d.1.2) hs
          exact this.trans hpa_tail
        have hAdj := db.2
        rw [hdb, hhead] at hAdj
        exact hnadj (G₁.symm _ _ hAdj)
      omega
    have hsum := distTo_add_eq (sameCycle_nat hsc_fa_fb) (sameCycle_nat hsc_fa_fb.symm) hfab.symm
    have hF : (faceCount R' : ℤ) = (faceCount R₁ : ℤ) + 1 := by
      have hsp := bigClassCount_swap_split hfab hsc_fa_fb
      have hper2 : 2 ≤ periodOf (facePerm R₁) fa := by omega
      have hsub2 : 2 ≤ periodOf (facePerm R₁) fa -
          distTo (facePerm R₁) fa fb (sameCycle_nat hsc_fa_fb) := by omega
      rw [if_pos hsub2, if_pos hd1_ge, if_pos hper2] at hsp
      have hF1 : faceCount R₁ = bigClassCount (facePerm R₁) :=
        cycleType_card_eq_bigClassCount (facePerm R₁)
      rw [hfaceCountEq, hF1]
      omega
    have hvr_eq : ∀ x y : {u : V // u ≠ b}, VReach G' x y ↔ VReach G₁ x.1 y.1 := by
      intro x y
      rw [VReach_contractGraph_iff hab hnadj]
      constructor
      · rintro (h | ⟨hx, hy⟩)
        · exact h
        · have hxa : VReach G₁ x.1 a := hx.elim id (fun h => h.trans hreach.symm)
          have hya : VReach G₁ y.1 a := hy.elim id (fun h => h.trans hreach.symm)
          exact hxa.trans hya.symm
      · exact Or.inl
    have himgCls : ∀ u : V, (compClassV G₁ u).image (identMap hab) =
        compClassV G' (identMap hab u) := by
      intro u
      ext y
      rw [Finset.mem_image, mem_compClassV]
      constructor
      · rintro ⟨w, hw, rfl⟩
        exact ident_contract_vreach hab hnadj ((mem_compClassV).mp hw)
      · intro hr
        refine ⟨y.1, mem_compClassV.mpr ?_, identMap_of_ne hab y.2⟩
        by_cases hub : u = b
        · subst hub
          rw [identMap_b] at hr
          exact hreach.symm.trans ((hvr_eq a' y).mp hr)
        · rw [identMap_of_ne hab hub] at hr
          exact (hvr_eq ⟨u, hub⟩ y).mp hr
    have hComp : compStar G' = compStar G₁ := by
      rw [compStar_eq_nonIsoCompCount, compStar_eq_nonIsoCompCount]
      congr 1
      symm
      refine Finset.card_bij (fun C _ => C.image (identMap hab)) ?_ ?_ ?_
      · intro C hC
        obtain ⟨hCim, hC2⟩ := Finset.mem_filter.mp hC
        obtain ⟨u, -, rfl⟩ := Finset.mem_image.mp hCim
        rw [Finset.mem_filter, Finset.mem_image]
        refine ⟨⟨identMap hab u, Finset.mem_univ _, (himgCls u).symm⟩, ?_⟩
        by_cases hbmem : b ∈ compClassV G₁ u
        · have hua : VReach G₁ u a := ((mem_compClassV).mp hbmem).trans hreach.symm
          have hclsEq : compClassV G' (identMap hab u) = compClassV G' a' := by
            have := ident_contract_vreach hab hnadj hua
            rw [identMap_a] at this
            exact compClassV_eq_of_reach this
          rw [himgCls u, hclsEq]
          exact ha'_pair
        · rw [Finset.card_image_of_injOn]
          · exact hC2
          · intro w₁ hw₁ w₂ hw₂ hEq
            have h1 : w₁ ≠ b := fun h => hbmem (h ▸ hw₁)
            have h2 : w₂ ≠ b := fun h => hbmem (h ▸ hw₂)
            rw [identMap_of_ne hab h1, identMap_of_ne hab h2] at hEq
            exact congrArg Subtype.val hEq
      · intro C₁ hC₁ C₂ hC₂ hEq
        obtain ⟨u₁, -, rfl⟩ := Finset.mem_image.mp (Finset.mem_filter.mp hC₁).1
        obtain ⟨u₂, -, rfl⟩ := Finset.mem_image.mp (Finset.mem_filter.mp hC₂).1
        rw [himgCls u₁, himgCls u₂] at hEq
        have hr' : VReach G' (identMap hab u₁) (identMap hab u₂) := by
          have : identMap hab u₂ ∈ compClassV G' (identMap hab u₁) := by
            rw [hEq, mem_compClassV]; exact VReach.refl _
          exact (mem_compClassV).mp this
        have h12 : VReach G₁ u₁ u₂ := by
          by_cases h1 : u₁ = b <;> by_cases h2 : u₂ = b
          · subst h1; subst h2; exact VReach.refl _
          · subst h1; rw [identMap_b, identMap_of_ne hab h2] at hr'
            exact hreach.symm.trans ((hvr_eq a' ⟨u₂, h2⟩).mp hr')
          · subst h2; rw [identMap_of_ne hab h1, identMap_b] at hr'
            exact ((hvr_eq ⟨u₁, h1⟩ a').mp hr').trans hreach
          · rw [identMap_of_ne hab h1, identMap_of_ne hab h2] at hr'
            exact (hvr_eq ⟨u₁, h1⟩ ⟨u₂, h2⟩).mp hr'
        exact compClassV_eq_of_reach h12
      · intro D hD
        obtain ⟨hDim, hD2⟩ := Finset.mem_filter.mp hD
        obtain ⟨x, -, rfl⟩ := Finset.mem_image.mp hDim
        refine ⟨compClassV G₁ x.1, ?_, by rw [himgCls, identMap_of_ne hab x.2]⟩
        rw [Finset.mem_filter, Finset.mem_image]
        refine ⟨⟨x.1, Finset.mem_univ _, rfl⟩, ?_⟩
        have hle := Finset.card_image_le (s := compClassV G₁ x.1) (f := identMap hab)
        rw [himgCls, identMap_of_ne hab x.2, Subtype.coe_eta] at hle
        omega
    unfold IsPlanarR at hplan ⊢
    unfold chiStar at hplan ⊢
    rw [hD, hComp, hF]
    have hStarZ : (starCount G' : ℤ) + 1 = (starCount G₁ : ℤ) := by exact_mod_cast hStar
    have hSG : (starCount G' : ℤ) = (starCount (contractGraph G₁ hnadj) : ℤ) := rfl
    have hCG : compStar G' = compStar (contractGraph G₁ hnadj) := rfl
    omega
  · -- Subcase 2a: `a` and `b` are in different components.
    -- `ΔV* = -1`, `ΔE = 0`, `ΔF = -1`, `ΔC* = -1`.
    have hns_fa_fb : ¬ Equiv.Perm.SameCycle (facePerm R₁) fa fb := by
      intro hsc
      have h1 : Equiv.Perm.SameCycle (facePerm R₁) fa da :=
        ⟨(1 : ℤ), by rw [zpow_one]; exact hfa_fp⟩
      have h2 : Equiv.Perm.SameCycle (facePerm R₁) fb db :=
        ⟨(1 : ℤ), by rw [zpow_one]; exact hfb_fp⟩
      have hr := VReach_of_sameCycle_facePerm R₁ (h1.symm.trans (hsc.trans h2))
      rw [hda, hdb] at hr
      exact hreach hr
    have hF : (faceCount R' : ℤ) = (faceCount R₁ : ℤ) - 1 := by
      have hm := bigClassCount_swap_merge hfab hns_fa_fb
      have hpa2 : 2 ≤ periodOf (facePerm R₁) fa := two_le_periodOf_of_ne (facePerm_ne R₁ fa)
      have hpb2 : 2 ≤ periodOf (facePerm R₁) fb := two_le_periodOf_of_ne (facePerm_ne R₁ fb)
      have hsum2 : 2 ≤ periodOf (facePerm R₁) fa + periodOf (facePerm R₁) fb := by omega
      rw [if_pos hsum2, if_pos hpa2, if_pos hpb2] at hm
      have hF1 : faceCount R₁ = bigClassCount (facePerm R₁) :=
        cycleType_card_eq_bigClassCount (facePerm R₁)
      rw [hfaceCountEq, hF1]
      omega
    have hComp : compStar G' + 1 = compStar G₁ := by
      rw [compStar_eq_nonIsoCompCount, compStar_eq_nonIsoCompCount]
      let S₁ := (Finset.univ.image (compClassV G₁)).filter (fun C => 2 ≤ C.card)
      let S' := (Finset.univ.image (compClassV G')).filter (fun C => 2 ≤ C.card)
      have hCa_mem : compClassV G₁ a ∈ S₁ :=
        Finset.mem_filter.mpr ⟨Finset.mem_image.mpr ⟨a, Finset.mem_univ _, rfl⟩, ha_pair⟩
      have hCb_mem : compClassV G₁ b ∈ S₁ :=
        Finset.mem_filter.mpr ⟨Finset.mem_image.mpr ⟨b, Finset.mem_univ _, rfl⟩, hb_pair⟩
      have hCab_ne : compClassV G₁ a ≠ compClassV G₁ b := by
        intro hEq
        have : b ∈ compClassV G₁ a := by rw [hEq, mem_compClassV]; exact VReach.refl _
        exact hreach ((mem_compClassV).mp this)
      have haway_img : ∀ u : V, ¬ VReach G₁ u a → ¬ VReach G₁ u b →
          (compClassV G₁ u).image (identMap hab) = compClassV G' (identMap hab u) ∧
          (compClassV G₁ u).card = (compClassV G' (identMap hab u)).card ∧
          compClassV G' (identMap hab u) ≠ compClassV G' a' := by
        intro u hua hub
        have hub_ne : u ≠ b := fun h => hub (h ▸ VReach.refl _)
        have himg : (compClassV G₁ u).image (identMap hab) =
            compClassV G' (identMap hab u) := by
          ext y
          rw [Finset.mem_image, mem_compClassV]
          constructor
          · rintro ⟨w, hw, rfl⟩
            exact ident_contract_vreach hab hnadj ((mem_compClassV).mp hw)
          · intro hr
            rw [identMap_of_ne hab hub_ne, VReach_contractGraph_iff hab hnadj] at hr
            rcases hr with hr | ⟨hbad, -⟩
            · exact ⟨y.1, mem_compClassV.mpr hr, identMap_of_ne hab y.2⟩
            · exact absurd hbad (not_or.mpr ⟨hua, hub⟩)
        have hcard : (compClassV G₁ u).card = (compClassV G' (identMap hab u)).card := by
          rw [← himg]
          symm
          apply Finset.card_image_of_injOn
          intro w₁ hw₁ w₂ hw₂ hEq
          have h1 : w₁ ≠ b := fun h => hub (h ▸ (mem_compClassV).mp hw₁)
          have h2 : w₂ ≠ b := fun h => hub (h ▸ (mem_compClassV).mp hw₂)
          rw [identMap_of_ne hab h1, identMap_of_ne hab h2] at hEq
          exact congrArg Subtype.val hEq
        have hne : compClassV G' (identMap hab u) ≠ compClassV G' a' := by
          intro hEq
          have hm : a' ∈ compClassV G' (identMap hab u) := by
            rw [hEq, mem_compClassV]; exact VReach.refl _
          rw [mem_compClassV, identMap_of_ne hab hub_ne,
            VReach_contractGraph_iff hab hnadj] at hm
          rcases hm with h | ⟨hbad, -⟩
          · exact hua h
          · exact absurd hbad (not_or.mpr ⟨hua, hub⟩)
        exact ⟨himg, hcard, hne⟩
      have hbij : (S₁.erase (compClassV G₁ b)).card = S'.card := by
        refine Finset.card_bij
          (fun C _ => if C = compClassV G₁ a then compClassV G' a'
            else C.image (identMap hab)) ?_ ?_ ?_
        · intro C hC
          obtain ⟨hCnb, hC1⟩ := Finset.mem_erase.mp hC
          obtain ⟨hCim, hC2⟩ := Finset.mem_filter.mp hC1
          obtain ⟨u, -, rfl⟩ := Finset.mem_image.mp hCim
          by_cases hCa : compClassV G₁ u = compClassV G₁ a
          · rw [if_pos hCa]
            exact Finset.mem_filter.mpr
              ⟨Finset.mem_image.mpr ⟨a', Finset.mem_univ _, rfl⟩, ha'_pair⟩
          · rw [if_neg hCa]
            have hua : ¬ VReach G₁ u a := fun h => hCa (compClassV_eq_of_reach h)
            have hub : ¬ VReach G₁ u b := fun h => hCnb (compClassV_eq_of_reach h)
            obtain ⟨himg, hcard, -⟩ := haway_img u hua hub
            rw [himg]
            exact Finset.mem_filter.mpr
              ⟨Finset.mem_image.mpr ⟨identMap hab u, Finset.mem_univ _, rfl⟩, hcard ▸ hC2⟩
        · intro C₁ hC₁ C₂ hC₂ hEq
          obtain ⟨h1nb, h1m⟩ := Finset.mem_erase.mp hC₁
          obtain ⟨h2nb, h2m⟩ := Finset.mem_erase.mp hC₂
          obtain ⟨u₁, -, rfl⟩ := Finset.mem_image.mp (Finset.mem_filter.mp h1m).1
          obtain ⟨u₂, -, rfl⟩ := Finset.mem_image.mp (Finset.mem_filter.mp h2m).1
          by_cases h1a : compClassV G₁ u₁ = compClassV G₁ a <;>
            by_cases h2a : compClassV G₁ u₂ = compClassV G₁ a
          · exact h1a.trans h2a.symm
          · rw [if_pos h1a, if_neg h2a] at hEq
            have hua : ¬ VReach G₁ u₂ a := fun h => h2a (compClassV_eq_of_reach h)
            have hub : ¬ VReach G₁ u₂ b := fun h => h2nb (compClassV_eq_of_reach h)
            obtain ⟨himg, -, hne⟩ := haway_img u₂ hua hub
            rw [himg] at hEq
            exact absurd hEq.symm hne
          · rw [if_neg h1a, if_pos h2a] at hEq
            have hua : ¬ VReach G₁ u₁ a := fun h => h1a (compClassV_eq_of_reach h)
            have hub : ¬ VReach G₁ u₁ b := fun h => h1nb (compClassV_eq_of_reach h)
            obtain ⟨himg, -, hne⟩ := haway_img u₁ hua hub
            rw [himg] at hEq
            exact absurd hEq hne
          · rw [if_neg h1a, if_neg h2a] at hEq
            have h1ua : ¬ VReach G₁ u₁ a := fun h => h1a (compClassV_eq_of_reach h)
            have h1ub : ¬ VReach G₁ u₁ b := fun h => h1nb (compClassV_eq_of_reach h)
            have h2ua : ¬ VReach G₁ u₂ a := fun h => h2a (compClassV_eq_of_reach h)
            have h2ub : ¬ VReach G₁ u₂ b := fun h => h2nb (compClassV_eq_of_reach h)
            obtain ⟨himg1, -, -⟩ := haway_img u₁ h1ua h1ub
            obtain ⟨himg2, -, -⟩ := haway_img u₂ h2ua h2ub
            rw [himg1, himg2] at hEq
            have hr' : VReach G' (identMap hab u₁) (identMap hab u₂) := by
              have : identMap hab u₂ ∈ compClassV G' (identMap hab u₁) := by
                rw [hEq, mem_compClassV]; exact VReach.refl _
              exact (mem_compClassV).mp this
            have hu1b : u₁ ≠ b := fun h => h1ub (h ▸ VReach.refl _)
            have hu2b : u₂ ≠ b := fun h => h2ub (h ▸ VReach.refl _)
            rw [identMap_of_ne hab hu1b, identMap_of_ne hab hu2b,
              VReach_contractGraph_iff hab hnadj] at hr'
            rcases hr' with h12 | ⟨hbad, -⟩
            · exact compClassV_eq_of_reach h12
            · exact absurd hbad (not_or.mpr ⟨h1ua, h1ub⟩)
        · intro D hD
          obtain ⟨hDim, hD2⟩ := Finset.mem_filter.mp hD
          obtain ⟨x, -, rfl⟩ := Finset.mem_image.mp hDim
          by_cases hax : VReach G' a' x
          · refine ⟨compClassV G₁ a, Finset.mem_erase.mpr ⟨hCab_ne, hCa_mem⟩, ?_⟩
            rw [if_pos rfl]
            exact compClassV_eq_of_reach hax
          · have hxa : ¬ VReach G₁ x.1 a := fun h => hax (by
              have := ident_contract_vreach hab hnadj h.symm
              rwa [identMap_a, identMap_of_ne hab x.2] at this)
            have hxb : ¬ VReach G₁ x.1 b := fun h => hax (by
              have := ident_contract_vreach hab hnadj h.symm
              rwa [identMap_b, identMap_of_ne hab x.2] at this)
            obtain ⟨himg, hcard, -⟩ := haway_img x.1 hxa hxb
            have hCna : compClassV G₁ x.1 ≠ compClassV G₁ a := fun hEq =>
              hxa ((mem_compClassV).mp (by rw [hEq, mem_compClassV]; exact VReach.refl _))
            have hCnb : compClassV G₁ x.1 ≠ compClassV G₁ b := fun hEq =>
              hxb ((mem_compClassV).mp (by rw [hEq, mem_compClassV]; exact VReach.refl _))
            refine ⟨compClassV G₁ x.1, Finset.mem_erase.mpr ⟨hCnb,
              Finset.mem_filter.mpr ⟨Finset.mem_image.mpr ⟨x.1, Finset.mem_univ _, rfl⟩,
                ?_⟩⟩, ?_⟩
            · rw [identMap_of_ne hab x.2, Subtype.coe_eta] at hcard; omega
            · rw [if_neg hCna, himg, identMap_of_ne hab x.2]
      have hcard_eq : S'.card + 1 = S₁.card := by
        rw [← hbij, Finset.card_erase_of_mem hCb_mem]
        have hpos : 1 ≤ S₁.card := Finset.card_pos.mpr ⟨compClassV G₁ b, hCb_mem⟩
        omega
      change (S'.card : ℤ) + 1 = (S₁.card : ℤ)
      exact_mod_cast hcard_eq
    unfold IsPlanarR at hplan ⊢
    unfold chiStar at hplan ⊢
    rw [hD, hF]
    have hStarZ : (starCount G' : ℤ) + 1 = (starCount G₁ : ℤ) := by exact_mod_cast hStar
    have hSG : (starCount G' : ℤ) = (starCount (contractGraph G₁ hnadj) : ℤ) := rfl
    have hCG : compStar G' = compStar (contractGraph G₁ hnadj) := rfl
    omega

/-- C2 HEADLINE: delete common-neighbor edges at `b` and contract `b` into `a`,
    producing a strictly simple planar rotation system on `{v : V // v ≠ b}`
    whose 4-colorings lift to `G` with `c a = c b`. -/
theorem delContract_planarR {G : FinGraph V} (R : RotSys G) (hplan : IsPlanarR R)
    {a b : V} (hab : a ≠ b) (hnadj : ¬ G.Adj a b)
    (hface : OnCommonFace R a b) :
    ∃ (G' : FinGraph {v : V // v ≠ b}) (R' : RotSys G'),
      IsPlanarR R' ∧
      ∀ c' : {v : V // v ≠ b} → Fin 4, Proper G' 4 c' →
        ∃ c : V → Fin 4, Proper G 4 c ∧ c a = c b ∧
          ∀ (v : V) (hv : v ≠ b), c v = c' ⟨v, hv⟩ := by
  classical
  let W : List V := (Finset.univ.filter fun w : V => G.Adj a w ∧ G.Adj b w).toList
  have hW_mem : ∀ w : V, w ∈ W ↔ G.Adj a w ∧ G.Adj b w := by
    intro w
    simp [W, Finset.mem_toList, Finset.mem_filter]
  have hW_nd : W.Nodup := Finset.nodup_toList _
  have hW_spec : ∀ w ∈ W, a ≠ w ∧ b ≠ w ∧ G.Adj b w := by
    intro w hw
    obtain ⟨haw, hbw⟩ := (hW_mem w).mp hw
    exact ⟨fun h => G.irrefl a (h ▸ haw), fun h => G.irrefl b (h ▸ hbw), hbw⟩
  obtain ⟨R₁, hplan₁, hglue₁⟩ :=
    deleteStarList_planar_canGlue R hplan hab (Or.inr (Or.inr hface)) W hW_nd hW_spec
  let G₁ := deleteStarList G b W
  have hG₁_adj : ∀ x y, G₁.Adj x y ↔
      G.Adj x y ∧ ¬ ((x = b ∧ G.Adj a y) ∨ (y = b ∧ G.Adj a x)) := by
    intro x y
    rw [deleteStarList_adj]
    constructor
    · rintro ⟨hxy, hnot⟩
      refine ⟨hxy, ?_⟩
      rintro (⟨rfl, hay⟩ | ⟨rfl, hax⟩)
      · exact hnot (Or.inl ⟨rfl, (hW_mem y).mpr ⟨hay, hxy⟩⟩)
      · exact hnot (Or.inr ⟨rfl, (hW_mem x).mpr ⟨hax, G.symm _ _ hxy⟩⟩)
    · rintro ⟨hxy, hnot⟩
      refine ⟨hxy, ?_⟩
      rintro (⟨rfl, hyW⟩ | ⟨rfl, hxW⟩)
      · exact hnot (Or.inl ⟨rfl, ((hW_mem y).mp hyW).1⟩)
      · exact hnot (Or.inr ⟨rfl, ((hW_mem x).mp hxW).1⟩)
  have hnadj₁ : ¬ G₁.Adj a b := fun h => hnadj ((hG₁_adj a b).mp h).1
  have hncomm₁ : ∀ w, ¬ (G₁.Adj a w ∧ G₁.Adj b w) := by
    rintro w ⟨haw, hbw⟩
    exact ((hG₁_adj b w).mp hbw).2 (Or.inl ⟨rfl, ((hG₁_adj a w).mp haw).1⟩)
  -- `a` stays non-isolated because `hface` supplies a dart at `a` and `¬ G.Adj a b`.
  have ha_adj₁ : ∃ w, G₁.Adj a w := by
    obtain ⟨da, -, hda, -, -⟩ := hface
    have hAdj : G.Adj a da.1.2 := hda ▸ da.2
    have hnb : da.1.2 ≠ b := fun h => hnadj (h ▸ hAdj)
    refine ⟨da.1.2, (hG₁_adj a da.1.2).mpr ⟨hAdj, ?_⟩⟩
    rintro (⟨h, -⟩ | ⟨h, -⟩)
    · exact hab h
    · exact hnb h
  by_cases hb_iso : ∀ w, ¬ G₁.Adj b w
  · -- Case 1: `b` is isolated in `G₁`; transport `R₁` directly onto `{v // v ≠ b}`.
    let G' : FinGraph {v : V // v ≠ b} :=
      { Adj := fun x y => G₁.Adj x.1 y.1
        symm := fun _ _ h => G₁.symm _ _ h
        irrefl := fun _ h => G₁.irrefl _ h }
    have hSurj : ∀ u w : V, G₁.Adj u w → ∃ x : {v : V // v ≠ b}, x.1 = u := by
      intro u w huw
      have hub : u ≠ b := fun h => hb_iso w (h ▸ huw)
      exact ⟨⟨u, hub⟩, rfl⟩
    obtain ⟨R', hplan', -⟩ :=
      transport_planarR (G₂ := G') R₁ hplan₁ Subtype.val Subtype.val_injective (fun _ _ => Iff.rfl) hSurj
    refine ⟨G', R', hplan', ?_⟩
    intro c' hc'
    refine ⟨fun v => c' (identMap hab v), ?_, ?_, ?_⟩
    · intro x y hxy
      beta_reduce
      by_cases hxb : x = b
      · rw [hxb] at hxy ⊢
        have hyb : y ≠ b := fun h => G.irrefl b (by rw [h] at hxy; exact hxy)
        have hay : G.Adj a y := by
          by_contra hnay
          exact hb_iso y ((hG₁_adj b y).mpr ⟨hxy, by
            rintro (⟨-, h⟩ | ⟨h, -⟩)
            · exact hnay h
            · exact hyb h⟩)
        have hay₁ : G₁.Adj a y := (hG₁_adj a y).mpr ⟨hay, by
          rintro (⟨h, -⟩ | ⟨h, -⟩)
          · exact hab h
          · exact hyb h⟩
        rw [identMap_b, identMap_of_ne hab hyb]
        exact hc' ⟨a, hab⟩ ⟨y, hyb⟩ hay₁
      · by_cases hyb : y = b
        · rw [hyb] at hxy ⊢
          have hax : G.Adj a x := by
            by_contra hnax
            exact hb_iso x (G₁.symm _ _ ((hG₁_adj x b).mpr ⟨hxy, by
              rintro (⟨h, -⟩ | ⟨-, h⟩)
              · exact hxb h
              · exact hnax h⟩))
          have hxa₁ : G₁.Adj x a := (hG₁_adj x a).mpr ⟨G.symm _ _ hax, by
            rintro (⟨h, -⟩ | ⟨h, -⟩)
            · exact hxb h
            · exact hab h⟩
          rw [identMap_of_ne hab hxb, identMap_b]
          exact hc' ⟨x, hxb⟩ ⟨a, hab⟩ hxa₁
        · have hxy₁ : G₁.Adj x y := (hG₁_adj x y).mpr ⟨hxy, by
            rintro (⟨h, -⟩ | ⟨h, -⟩)
            · exact hxb h
            · exact hyb h⟩
          rw [identMap_of_ne hab hxb, identMap_of_ne hab hyb]
          exact hc' ⟨x, hxb⟩ ⟨y, hyb⟩ hxy₁
    · beta_reduce; rw [identMap_a, identMap_b]
    · intro v hv; beta_reduce; rw [identMap_of_ne hab hv]
  · -- Case 2: `b` is non-isolated in `G₁`; splice `b`'s fibre into `a`'s.
    push_neg at hb_iso
    have hglue' : ¬ VReach G₁ a b ∨ OnCommonFace R₁ a b := by
      rcases hglue₁ with hiso | hnr | hfc
      · obtain ⟨wb, hwb⟩ := hb_iso; exact absurd hwb (hiso wb)
      · exact Or.inl hnr
      · exact Or.inr hfc
    obtain ⟨R', hplan'⟩ :=
      identify_planarR R₁ hplan₁ hab hnadj₁ hncomm₁ ha_adj₁ hb_iso hglue'
    refine ⟨contractGraph G₁ hnadj₁, R', hplan', ?_⟩
    intro c' hc'
    refine ⟨fun v => c' (identMap hab v), ?_, ?_, ?_⟩
    · intro x y hxy
      beta_reduce
      by_cases hxy₁ : G₁.Adj x y
      · exact hc' _ _ (contractGraph_adj_ident hab hnadj₁ hxy₁)
      · have hdel : (x = b ∧ G.Adj a y) ∨ (y = b ∧ G.Adj a x) := by
          by_contra hnot
          exact hxy₁ ((hG₁_adj x y).mpr ⟨hxy, hnot⟩)
        rcases hdel with ⟨hxb, hay⟩ | ⟨hyb, hax⟩
        · rw [hxb] at hxy ⊢
          have hyb : y ≠ b := fun h => G.irrefl b (by rw [h] at hxy; exact hxy)
          have hay₁ : G₁.Adj a y := (hG₁_adj a y).mpr ⟨hay, by
            rintro (⟨h, -⟩ | ⟨h, -⟩)
            · exact hab h
            · exact hyb h⟩
          rw [identMap_b, identMap_of_ne hab hyb]
          exact hc' ⟨a, hab⟩ ⟨y, hyb⟩ (Or.inl hay₁)
        · rw [hyb] at hxy ⊢
          have hxb : x ≠ b := fun h => G.irrefl b (by rw [h] at hxy; exact hxy)
          have hxa₁ : G₁.Adj x a := (hG₁_adj x a).mpr ⟨G.symm _ _ hax, by
            rintro (⟨h, -⟩ | ⟨h, -⟩)
            · exact hxb h
            · exact hab h⟩
          rw [identMap_of_ne hab hxb, identMap_b]
          exact hc' ⟨x, hxb⟩ ⟨a, hab⟩ (Or.inl hxa₁)
    · beta_reduce; rw [identMap_a, identMap_b]
    · intro v hv; beta_reduce; rw [identMap_of_ne hab hv]
end SimpleContraction

section SeparatingTriangle

/-- The colour of `Fin 4` missing from three given colours (the fourth one when
    the three are distinct). -/
def missing3 (a b c : Fin 4) : Fin 4 :=
  if 0 ≠ a ∧ 0 ≠ b ∧ 0 ≠ c then 0
  else if 1 ≠ a ∧ 1 ≠ b ∧ 1 ≠ c then 1
  else if 2 ≠ a ∧ 2 ≠ b ∧ 2 ≠ c then 2 else 3

/-- The recolouring sending `b₀, b₁, b₂` to `a₀, a₁, a₂` and the fourth colour
    to the fourth colour. -/
def align3 (a0 a1 a2 b0 b1 b2 : Fin 4) (x : Fin 4) : Fin 4 :=
  if x = b0 then a0 else if x = b1 then a1 else if x = b2 then a2 else missing3 a0 a1 a2

/-- `align3` is injective on distinct triples: 65,536 cases, kernel-checked. -/
theorem align3_inj : ∀ a0 a1 a2 b0 b1 b2 x y : Fin 4,
    a0 ≠ a1 → a0 ≠ a2 → a1 ≠ a2 → b0 ≠ b1 → b0 ≠ b2 → b1 ≠ b2 → x ≠ y →
    align3 a0 a1 a2 b0 b1 b2 x ≠ align3 a0 a1 a2 b0 b1 b2 y := by
  decide +kernel

theorem align3_b0 (a0 a1 a2 b0 b1 b2 : Fin 4) : align3 a0 a1 a2 b0 b1 b2 b0 = a0 := by
  unfold align3; rw [if_pos rfl]

theorem align3_b1 (a0 a1 a2 b0 b1 b2 : Fin 4) (h10 : b1 ≠ b0) :
    align3 a0 a1 a2 b0 b1 b2 b1 = a1 := by
  unfold align3; rw [if_neg h10, if_pos rfl]

theorem align3_b2 (a0 a1 a2 b0 b1 b2 : Fin 4) (h20 : b2 ≠ b0) (h21 : b2 ≠ b1) :
    align3 a0 a1 a2 b0 b1 b2 b2 = a2 := by
  unfold align3; rw [if_neg h20, if_neg h21, if_pos rfl]
universe uST
variable {V : Type uST} [Fintype V] [DecidableEq V]

/-- The graph `H` restricted to the vertices outside `S`. -/
def avoidGraph (H : FinGraph V) (S : Finset V) : FinGraph {v : V // v ∉ S} where
  Adj x y := H.Adj x.1 y.1
  symm := fun _ _ h => H.symm _ _ h
  irrefl := fun _ h => H.irrefl _ h

/-- The minimality hypothesis: every planar map on fewer vertices is 4-colourable. -/
def MinimalBelow (V : Type uST) [Fintype V] : Prop :=
  ∀ (W : Type uST) [Fintype W] [DecidableEq W] (H : FinGraph W) (RH : RotSys H),
    IsPlanarR RH → Fintype.card W < Fintype.card V → ∃ c : W → Fin 4, Proper H 4 c

/-- A planar map whose edges avoid a nonempty vertex set `S` is 4-coloured by
    minimality: transport it onto the complement of `S`. -/
theorem color_of_avoid (hmin : MinimalBelow V) (H : FinGraph V) (RH : RotSys H)
    (hplan : IsPlanarR RH) (S : Finset V) (hS : S.Nonempty)
    (havoid : ∀ u w : V, H.Adj u w → u ∉ S) : ∃ c : V → Fin 4, Proper H 4 c := by
  classical
  obtain ⟨R₂, hp₂, -⟩ := transport_planarR (G₂ := avoidGraph H S) RH hplan Subtype.val
    Subtype.val_injective (fun _ _ => Iff.rfl) (fun u w h => ⟨⟨u, havoid u w h⟩, rfl⟩)
  obtain ⟨s, hs⟩ := hS
  have hcard : Fintype.card {v : V // v ∉ S} < Fintype.card V :=
    Fintype.card_subtype_lt (p := fun v => v ∉ S) (x := s) (by simpa using hs)
  obtain ⟨c', hc'⟩ := hmin {v : V // v ∉ S} (avoidGraph H S) R₂ hp₂ hcard
  refine ⟨fun v => if h : v ∈ S then 0 else c' ⟨v, h⟩, ?_⟩
  intro u w huw
  have hu : u ∉ S := havoid u w huw
  have hw : w ∉ S := havoid w u (H.symm _ _ huw)
  show (if h : u ∈ S then 0 else c' ⟨u, h⟩) ≠ (if h : w ∈ S then 0 else c' ⟨w, h⟩)
  rw [dif_neg hu, dif_neg hw]
  exact hc' ⟨u, hu⟩ ⟨w, hw⟩ huw

/-- Edges of the left side graph never touch the right interior. -/
theorem sideGraphL_avoid {G : FinGraph V} (R : RotSys G) (hplan : IsPlanarR R)
    (hconn : ∀ x y : V, VReach G x y) {k : ℕ} (C : SimpleCycle G k) :
    ∀ u w : V, (sideGraphL R C).Adj u w → u ∉ rightInt R C := by
  classical
  intro u w huw hu
  obtain ⟨hsep, -⟩ := splitGraph_separated R hplan hconn C
  exact hsep (huw.1.trans (Finset.mem_filter.mp hu).2.2.symm)

/-- Edges of the right side graph never touch the left interior. -/
theorem sideGraphR_avoid {G : FinGraph V} (R : RotSys G) (hplan : IsPlanarR R)
    (hconn : ∀ x y : V, VReach G x y) {k : ℕ} (C : SimpleCycle G k) :
    ∀ u w : V, (sideGraphR R C).Adj u w → u ∉ leftInt R C := by
  classical
  intro u w huw hu
  obtain ⟨hsep, -⟩ := splitGraph_separated R hplan hconn C
  have hmem := Finset.mem_filter.mp hu
  have hsec : rightSection C u = Sum.inl u := rightSection_of_not_cycle C hmem.2.1
  have hR : VReach (splitGraph R C) (v0R C) (Sum.inl u) := by
    rw [← hsec]; exact huw.1
  exact hsep (hmem.2.2.trans hR.symm)

theorem nextIdx_three (h : 3 ≤ 3) :
    nextIdx h 0 = 1 ∧ nextIdx h 1 = 2 ∧ nextIdx h 2 = 0 := by
  refine ⟨Fin.ext ?_, Fin.ext ?_, Fin.ext ?_⟩ <;> rw [nextIdx_val] <;> rfl

theorem prevIdx_three (h : 3 ≤ 3) :
    prevIdx h 0 = 2 ∧ prevIdx h 1 = 0 ∧ prevIdx h 2 = 1 := by
  refine ⟨Fin.ext ?_, Fin.ext ?_, Fin.ext ?_⟩ <;> rw [prevIdx_val] <;> rfl

/-- **C3-CONN-I.** A connected planar map with a separating triangle (both
    interiors nonempty) is 4-colourable whenever every planar map on fewer
    vertices is. A minimal counterexample therefore has no separating
    triangle. -/
theorem color_of_separating_triangle (hmin : MinimalBelow V) {G : FinGraph V}
    (R : RotSys G) (hplan : IsPlanarR R) (hconn : ∀ x y : V, VReach G x y)
    (C : SimpleCycle G 3) (hL : (leftInt R C).Nonempty) (hR : (rightInt R C).Nonempty) :
    ∃ c : V → Fin 4, Proper G 4 c := by
  classical
  obtain ⟨-, -, -, ⟨RL, hpL, -⟩, ⟨RR, hpR, -⟩, hglue⟩ :=
    planar_cycle_separation R hplan hconn C
  obtain ⟨cL, hcL⟩ := color_of_avoid hmin (sideGraphL R C) RL hpL (rightInt R C) hR
    (sideGraphL_avoid R hplan hconn C)
  obtain ⟨cR, hcR⟩ := color_of_avoid hmin (sideGraphR R C) RR hpR (leftInt R C) hL
    (sideGraphR_avoid R hplan hconn C)
  obtain ⟨n0, n1, n2⟩ := nextIdx_three C.hk
  obtain ⟨p0, p1, p2⟩ := prevIdx_three C.hk
  have eL : ∀ i : Fin 3, cL (C.vert i) ≠ cL (C.vert (nextIdx C.hk i)) :=
    fun i => hcL _ _ (sideGraphL_adj_cycle R C i)
  have eR : ∀ i : Fin 3, cR (C.vert i) ≠ cR (C.vert (prevIdx C.hk i)) :=
    fun i => hcR _ _ (sideGraphR_adj_cycle R C i)
  have l01 := eL 0
  have l12 := eL 1
  have l20 := eL 2
  rw [n0] at l01
  rw [n1] at l12
  rw [n2] at l20
  have r10 := eR 1
  have r21 := eR 2
  have r02 := eR 0
  rw [p1] at r10
  rw [p2] at r21
  rw [p0] at r02
  let f := align3 (cL (C.vert 0)) (cL (C.vert 1)) (cL (C.vert 2))
    (cR (C.vert 0)) (cR (C.vert 1)) (cR (C.vert 2))
  have hfinj : ∀ x y : Fin 4, x ≠ y → f x ≠ f y := fun x y hxy =>
    align3_inj _ _ _ _ _ _ x y l01 (Ne.symm l20) l12 (Ne.symm r10) r02 (Ne.symm r21) hxy
  have hcR' : Proper (sideGraphR R C) 4 (fun v => f (cR v)) :=
    fun u w huw => hfinj _ _ (hcR u w huw)
  refine hglue cL (fun v => f (cR v)) hcL hcR' ?_
  intro i
  fin_cases i
  · exact (align3_b0 _ _ _ _ _ _).symm
  · exact (align3_b1 _ _ _ _ _ _ r10).symm
  · exact (align3_b2 _ _ _ _ _ _ (Ne.symm r02) r21).symm
end SeparatingTriangle

theorem planar_cross_paths {V : Type*} [Fintype V] [DecidableEq V] {G : FinGraph V}
    (R : RotSys G) (hplan : IsPlanarR R) :
    ∀ (S : Finset V) (v : V), v ∈ S → (neighborsIn G S v).card = 4 →
      ∃ w1 w2 w3 w4 : V, neighborsIn G S v = {w1, w2, w3, w4} ∧
        w1 ≠ w2 ∧ w1 ≠ w3 ∧ w1 ≠ w4 ∧ w2 ≠ w3 ∧ w2 ≠ w4 ∧ w3 ≠ w4 ∧
        ∀ (c : V → Fin 4) (a b a' b' : Fin 4) (P Q : List V),
          IsKempePath G (S \ {v}) c a b w1 w3 P →
          IsKempePath G (S \ {v}) c a' b' w2 w4 Q →
          (∀ z, z ∈ P → z ∉ Q) → False := by
  intro S v hv hd4
  -- The subsystem induced on `S`, and its planarity by heredity.
  set ES : V → V → Prop := fun x y => x ∈ S ∧ y ∈ S with hESdef
  set GS : FinGraph V := deleteList G (edgeList G ES) with hGSdef
  set RS : RotSys GS := delRotList R (edgeList G ES) edgeList_ne with hRSdef
  have hGSadj : ∀ x y, GS.Adj x y ↔ G.Adj x y ∧ x ∈ S ∧ y ∈ S := by
    intro x y
    have h := deleteList_edgeList_adj (G := G) (E := ES)
      (fun x y h => ⟨h.2, h.1⟩) x y
    constructor
    · intro hh
      have h2 := h.mp hh
      exact ⟨h2.1, h2.2.1, h2.2.2⟩
    · intro hh
      exact h.mpr ⟨hh.1, hh.2.1, hh.2.2⟩
  have hplanS : IsPlanarR RS :=
    IsPlanarR_delRotList R hplan _ edgeList_ne edgeList_nodup edgeList_flip edgeList_adj
  have hneigh : GS.neighbors v = neighborsIn G S v := by
    ext w
    rw [FinGraph.mem_neighbors, hGSadj, mem_neighborsIn]
    constructor
    · rintro ⟨h1, -, h2⟩; exact ⟨h2, h1⟩
    · rintro ⟨h1, h2⟩; exact ⟨h2, hv, h1⟩
  have hfib4 : ((Finset.univ : Finset (Dart GS)).filter (fun d => d.1.1 = v)).card = 4 := by
    rw [dartFiber_card, hneigh, hd4]
  obtain ⟨w1, hw1⟩ : (neighborsIn G S v).Nonempty :=
    Finset.card_pos.mp (by omega)
  have hw1S : w1 ∈ S := ((mem_neighborsIn G).mp hw1).1
  have hw1adj : G.Adj v w1 := ((mem_neighborsIn G).mp hw1).2
  -- The four spokes, in the cyclic order the rotation gives at `v`.
  set d1 : Dart GS := ⟨(v, w1), (hGSadj v w1).mpr ⟨hw1adj, hv, hw1S⟩⟩ with hd1def
  set d2 : Dart GS := RS.rot d1 with hd2def
  set d3 : Dart GS := RS.rot d2 with hd3def
  set d4 : Dart GS := RS.rot d3 with hd4def
  set w2 : V := d2.1.2 with hw2def
  set w3 : V := d3.1.2 with hw3def
  set w4 : V := d4.1.2 with hw4def
  have ht1 : d1.1.1 = v := rfl
  have ht2 : d2.1.1 = v := (RS.rot_tail d1).trans ht1
  have ht3 : d3.1.1 = v := (RS.rot_tail d2).trans ht2
  have ht4 : d4.1.1 = v := (RS.rot_tail d3).trans ht3
  have hmem : ∀ (d : Dart GS), d.1.1 = v → d.1.2 ∈ neighborsIn G S v := by
    intro d hd
    have hadj : GS.Adj v d.1.2 := by
      have h2 := d.2
      rwa [hd] at h2
    rw [← hneigh]
    exact (FinGraph.mem_neighbors).mpr hadj
  have hw2 : w2 ∈ neighborsIn G S v := hmem d2 ht2
  have hw3 : w3 ∈ neighborsIn G S v := hmem d3 ht3
  have hw4 : w4 ∈ neighborsIn G S v := hmem d4 ht4
  -- The rotation at `v` has period exactly four.
  have hclass : cycleClass RS.rot d1 =
      (Finset.univ : Finset (Dart GS)).filter (fun d => d.1.1 = v) := by
    ext d
    simp only [mem_cycleClass, Finset.mem_filter, Finset.mem_univ, true_and]
    constructor
    · intro hsc
      obtain ⟨k, hk⟩ := hsc
      have h3 : ((RS.rot ^ k) d1).1.1 = d.1.1 :=
        congrArg (fun e : Dart GS => e.1.1) hk
      rw [rot_zpow_tail] at h3
      rw [ht1] at h3
      exact h3.symm
    · intro hd
      obtain ⟨k, hk⟩ := RS.rot_cycles d1 d (by rw [ht1, hd])
      exact ⟨(k : ℤ), by rw [zpow_natCast]; exact hk⟩
  have hper : periodOf RS.rot d1 = 4 := by
    rw [periodOf_eq_card_cycleClass, hclass, hfib4]
  have hinj : Set.InjOn (fun j => (RS.rot ^ j) d1)
      ↑(Finset.Iio (periodOf RS.rot d1)) := injOn_pow_period RS.rot d1
  have hdist : ∀ {i j : ℕ}, i < 4 → j < 4 → i ≠ j →
      (RS.rot ^ i) d1 ≠ (RS.rot ^ j) d1 := by
    intro i j hi hj hij hcon
    have h2 := hinj (by rw [hper]; exact Finset.mem_coe.mpr (Finset.mem_Iio.mpr hi))
      (by rw [hper]; exact Finset.mem_coe.mpr (Finset.mem_Iio.mpr hj)) hcon
    exact hij h2
  have hd1' : (RS.rot ^ (0 : ℕ)) d1 = d1 := by rw [pow_zero]; rfl
  have hd2' : (RS.rot ^ (1 : ℕ)) d1 = d2 := by rw [pow_one]
  have hd3' : (RS.rot ^ (2 : ℕ)) d1 = d3 := by
    rw [pow_two, Equiv.Perm.mul_apply, ← hd2def]
  have hd4' : (RS.rot ^ (3 : ℕ)) d1 = d4 := by
    show (RS.rot ^ (2 + 1)) d1 = d4
    rw [pow_succ', Equiv.Perm.mul_apply, hd3']
  have hd12 : d1 ≠ d2 := by
    rw [← hd1', ← hd2']; exact hdist (by norm_num) (by norm_num) (by norm_num)
  have hd13 : d1 ≠ d3 := by
    rw [← hd1', ← hd3']; exact hdist (by norm_num) (by norm_num) (by norm_num)
  have hd14 : d1 ≠ d4 := by
    rw [← hd1', ← hd4']; exact hdist (by norm_num) (by norm_num) (by norm_num)
  have hd23 : d2 ≠ d3 := by
    rw [← hd2', ← hd3']; exact hdist (by norm_num) (by norm_num) (by norm_num)
  have hd24 : d2 ≠ d4 := by
    rw [← hd2', ← hd4']; exact hdist (by norm_num) (by norm_num) (by norm_num)
  have hd34 : d3 ≠ d4 := by
    rw [← hd3', ← hd4']; exact hdist (by norm_num) (by norm_num) (by norm_num)
  have hrot4 : RS.rot d4 = d1 := by
    have h5 : (RS.rot ^ (4 : ℕ)) d1 = d1 := by
      have h6 := pow_periodOf_apply RS.rot d1 1
      rw [pow_one, hper] at h6
      exact h6
    have h7 : RS.rot ((RS.rot ^ (3 : ℕ)) d1) = (RS.rot ^ (4 : ℕ)) d1 := by
      have h8 : (RS.rot ^ (4 : ℕ)) d1 = RS.rot ((RS.rot ^ (3 : ℕ)) d1) := by
        show (RS.rot ^ (3 + 1)) d1 = RS.rot ((RS.rot ^ (3 : ℕ)) d1)
        rw [pow_succ', Equiv.Perm.mul_apply]
      exact h8.symm
    rw [← hd4', h7, h5]
  -- Hence the four spoke-heads are pairwise distinct.
  have hwd : ∀ {d e : Dart GS}, d.1.1 = v → e.1.1 = v → d ≠ e →
      d.1.2 ≠ e.1.2 := by
    intro d e hd he hde hwe
    exact hde (Subtype.ext (Prod.ext (hd.trans he.symm) hwe))
  have hw12 : w1 ≠ w2 := hwd ht1 ht2 hd12
  have hw13 : w1 ≠ w3 := hwd ht1 ht3 hd13
  have hw14 : w1 ≠ w4 := hwd ht1 ht4 hd14
  have hw23 : w2 ≠ w3 := hwd ht2 ht3 hd23
  have hw24 : w2 ≠ w4 := hwd ht2 ht4 hd24
  have hw34 : w3 ≠ w4 := hwd ht3 ht4 hd34
  have hfin : neighborsIn G S v = {w1, w2, w3, w4} := by
    have hsub : ({w1, w2, w3, w4} : Finset V) ⊆ neighborsIn G S v := by
      intro x hx
      simp only [Finset.mem_insert, Finset.mem_singleton] at hx
      rcases hx with rfl | rfl | rfl | rfl
      · exact hw1
      · exact hw2
      · exact hw3
      · exact hw4
    have hnm1 : w1 ∉ ({w2, w3, w4} : Finset V) := by
      simp only [Finset.mem_insert, Finset.mem_singleton, not_or]
      exact ⟨hw12, hw13, hw14⟩
    have hnm2 : w2 ∉ ({w3, w4} : Finset V) := by
      simp only [Finset.mem_insert, Finset.mem_singleton, not_or]
      exact ⟨hw23, hw24⟩
    have hnm3 : w3 ∉ ({w4} : Finset V) := by
      simp only [Finset.mem_singleton]
      exact hw34
    have hcard4 : ({w1, w2, w3, w4} : Finset V).card = 4 := by
      rw [Finset.card_insert_of_notMem hnm1, Finset.card_insert_of_notMem hnm2,
        Finset.card_insert_of_notMem hnm3, Finset.card_singleton]
    exact (Finset.eq_of_subset_of_card_le hsub (by rw [hcard4, hd4])).symm
  refine ⟨w1, w2, w3, w4, hfin, hw12, hw13, hw14, hw23, hw24, hw34, ?_⟩
  intro c a b a' b' P Q hPpath hQpath hPQ
  obtain ⟨hPhead, hPlast, hPnodup, hPmem, hPcol, hPchain⟩ := hPpath
  obtain ⟨hQhead, hQlast, hQnodup, hQmem, hQcol, hQchain⟩ := hQpath
  have hw2S : w2 ∈ S := ((mem_neighborsIn G).mp hw2).1
  have hw3S : w3 ∈ S := ((mem_neighborsIn G).mp hw3).1
  have hw4S : w4 ∈ S := ((mem_neighborsIn G).mp hw4).1
  have hw1P : w1 ∈ P := by
    cases hP : P with
    | nil => rw [hP] at hPhead; simp at hPhead
    | cons a P' =>
      rw [hP] at hPhead
      simp only [List.head?_cons] at hPhead
      have ha : a = w1 := Option.some.inj hPhead
      rw [← ha]
      exact List.mem_cons_self
  have hw3P : w3 ∈ P := by
    have hne : P ≠ [] := by rintro rfl; simp at hPhead
    have h2 : w3 ∈ P.getLast? := by rw [hPlast]; exact Option.mem_some_self w3
    obtain ⟨h, hh⟩ := List.mem_getLast?_eq_getLast h2
    rw [hh]; exact List.getLast_mem h
  have hw2Q : w2 ∈ Q := by
    cases hQ : Q with
    | nil => rw [hQ] at hQhead; simp at hQhead
    | cons a Q' =>
      rw [hQ] at hQhead
      simp only [List.head?_cons] at hQhead
      have ha : a = w2 := Option.some.inj hQhead
      rw [← ha]
      exact List.mem_cons_self
  have hw4Q : w4 ∈ Q := by
    have hne : Q ≠ [] := by rintro rfl; simp at hQhead
    have h2 : w4 ∈ Q.getLast? := by rw [hQlast]; exact Option.mem_some_self w4
    obtain ⟨h, hh⟩ := List.mem_getLast?_eq_getLast h2
    rw [hh]; exact List.getLast_mem h
  have hPv : v ∉ P := by
    intro h
    rcases hPmem v h with h2 | h2
    · exact (Finset.mem_sdiff.mp h2).2 (Finset.mem_singleton_self v)
    · rw [h2] at hw1adj; exact G.irrefl w1 hw1adj
  have hQv : v ∉ Q := by
    intro h
    rcases hQmem v h with h2 | h2
    · exact (Finset.mem_sdiff.mp h2).2 (Finset.mem_singleton_self v)
    · have hA := ((mem_neighborsIn G).mp hw2).2
      rw [h2] at hA; exact G.irrefl w2 hA
  have hPS : ∀ z ∈ P, z ∈ S := by
    intro z hz
    rcases hPmem z hz with h2 | h2
    · exact (Finset.mem_sdiff.mp h2).1
    · rw [h2]; exact hw1S
  have hQS : ∀ z ∈ Q, z ∈ S := by
    intro z hz
    rcases hQmem z hz with h2 | h2
    · exact (Finset.mem_sdiff.mp h2).1
    · rw [h2]; exact hw2S
  have hQP : ∀ z, z ∈ Q → z ∉ P := fun z hzQ hzP => hPQ z hzP hzQ
  -- The crossing configuration `H`, cut out of the `S`-subsystem.
  set EH : V → V → Prop := fun x y =>
    (x = v ∧ (y = w1 ∨ y = w2 ∨ y = w3 ∨ y = w4)) ∨
    (y = v ∧ (x = w1 ∨ x = w2 ∨ x = w3 ∨ x = w4)) ∨
    AdjIn P x y ∨ AdjIn P y x ∨ AdjIn Q x y ∨ AdjIn Q y x with hEHdef
  set GH : FinGraph V := deleteList GS (edgeList GS EH) with hGHdef
  set RH : RotSys GH := delRotList RS (edgeList GS EH) edgeList_ne with hRHdef
  have hEsymmH : ∀ x y, EH x y → EH y x := by
    intro x y h
    have h' : (y = v ∧ (x = w1 ∨ x = w2 ∨ x = w3 ∨ x = w4)) ∨
        (x = v ∧ (y = w1 ∨ y = w2 ∨ y = w3 ∨ y = w4)) ∨
        AdjIn P y x ∨ AdjIn P x y ∨ AdjIn Q y x ∨ AdjIn Q x y := by
      rcases h with ⟨rfl, h2⟩ | ⟨rfl, h2⟩ | h | h | h | h
      · exact Or.inr (Or.inl ⟨rfl, h2⟩)
      · exact Or.inl ⟨rfl, h2⟩
      · exact Or.inr (Or.inr (Or.inr (Or.inl h)))
      · exact Or.inr (Or.inr (Or.inl h))
      · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr h))))
      · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h))))
    exact h'
  have hGHadj : ∀ x y, GH.Adj x y ↔ EH x y := by
    intro x y
    have h := deleteList_edgeList_adj (G := GS) (E := EH) hEsymmH x y
    constructor
    · intro hh; exact (h.mp hh).2
    · intro hh
      refine h.mpr ⟨?_, hh⟩
      have hsp : ∀ i : V, ∀ hi : i ∈ neighborsIn G S v,
          GS.Adj v i := fun i hi => (hGSadj v i).mpr
            ⟨((mem_neighborsIn G).mp hi).2, hv, ((mem_neighborsIn G).mp hi).1⟩
      rcases hh with ⟨h1, h2⟩ | ⟨h1, h2⟩ | h3 | h3 | h3 | h3
      · rw [h1]
        rcases h2 with h | h | h | h
        · rw [h]; exact hsp w1 hw1
        · rw [h]; exact hsp w2 hw2
        · rw [h]; exact hsp w3 hw3
        · rw [h]; exact hsp w4 hw4
      · rw [h1]
        rcases h2 with h | h | h | h
        · rw [h]; exact GS.symm v w1 (hsp w1 hw1)
        · rw [h]; exact GS.symm v w2 (hsp w2 hw2)
        · rw [h]; exact GS.symm v w3 (hsp w3 hw3)
        · rw [h]; exact GS.symm v w4 (hsp w4 hw4)
      · exact (hGSadj x y).mpr ⟨h3.adj hPchain, hPS x h3.mem_left, hPS y h3.mem_right⟩
      · exact (hGSadj x y).mpr ⟨G.symm y x (h3.adj hPchain), hPS x h3.mem_right,
          hPS y h3.mem_left⟩
      · exact (hGSadj x y).mpr ⟨h3.adj hQchain, hQS x h3.mem_left, hQS y h3.mem_right⟩
      · exact (hGSadj x y).mpr ⟨G.symm y x (h3.adj hQchain), hQS x h3.mem_right,
          hQS y h3.mem_left⟩
  have hplanH : IsPlanarR RH :=
    IsPlanarR_delRotList RS hplanS _ edgeList_ne edgeList_nodup edgeList_flip edgeList_adj
  have hw1v : w1 ≠ v := by
    intro hh; rw [hh] at hw1adj; exact G.irrefl v hw1adj
  have hw2v : w2 ≠ v := by
    intro hh
    have h2 := ((mem_neighborsIn G).mp hw2).2
    rw [hh] at h2; exact G.irrefl v h2
  have hw3v : w3 ≠ v := by
    intro hh
    have h2 := ((mem_neighborsIn G).mp hw3).2
    rw [hh] at h2; exact G.irrefl v h2
  have hw4v : w4 ≠ v := by
    intro hh
    have h2 := ((mem_neighborsIn G).mp hw4).2
    rw [hh] at h2; exact G.irrefl v h2
  -- Successors and predecessors along the two chains.
  obtain ⟨s1, hs1⟩ : ∃ y, AdjIn P w1 y := by
    rcases AdjIn.succ_exists hw1P with h | h
    · exact h
    · exfalso; rw [hPlast] at h; exact hw13 (Option.some.inj h).symm
  obtain ⟨p3, hp3⟩ : ∃ y, AdjIn P y w3 := by
    rcases AdjIn.pred_exists hw3P with h | h
    · exact h
    · exfalso; rw [hPhead] at h; exact hw13 (Option.some.inj h)
  obtain ⟨s2, hs2⟩ : ∃ y, AdjIn Q w2 y := by
    rcases AdjIn.succ_exists hw2Q with h | h
    · exact h
    · exfalso; rw [hQlast] at h; exact hw24 (Option.some.inj h).symm
  obtain ⟨p4, hp4⟩ : ∃ y, AdjIn Q y w4 := by
    rcases AdjIn.pred_exists hw4Q with h | h
    · exact h
    · exfalso; rw [hQhead] at h; exact hw24 (Option.some.inj h)
  have hs1P : s1 ∈ P := hs1.mem_right
  have hp3P : p3 ∈ P := hp3.mem_left
  have hs2Q : s2 ∈ Q := hs2.mem_right
  have hp4Q : p4 ∈ Q := hp4.mem_left
  -- The neighbourhoods in `H`: at `v`, and along the chains.
  have hneighv : GH.neighbors v = {w1, w2, w3, w4} := by
    ext y
    rw [FinGraph.mem_neighbors, hGHadj]
    simp only [Finset.mem_insert, Finset.mem_singleton]
    constructor
    · intro h
      rcases h with ⟨-, h2⟩ | ⟨h2, h3⟩ | h | h | h | h
      · exact h2
      · exfalso
        rcases h3 with h | h | h | h
        · exact hw1v h.symm
        · exact hw2v h.symm
        · exact hw3v h.symm
        · exact hw4v h.symm
      · exact absurd h.mem_left hPv
      · exact absurd h.mem_right hPv
      · exact absurd h.mem_left hQv
      · exact absurd h.mem_right hQv
    · intro h
      rcases h with rfl | rfl | rfl | rfl
      · exact Or.inl ⟨rfl, Or.inl rfl⟩
      · exact Or.inl ⟨rfl, Or.inr (Or.inl rfl)⟩
      · exact Or.inl ⟨rfl, Or.inr (Or.inr (Or.inl rfl))⟩
      · exact Or.inl ⟨rfl, Or.inr (Or.inr (Or.inr rfl))⟩
  have hneighw1 : GH.neighbors w1 = {v, s1} := by
    ext y
    rw [FinGraph.mem_neighbors, hGHadj]
    simp only [Finset.mem_insert, Finset.mem_singleton]
    constructor
    · intro h
      rcases h with ⟨h1, -⟩ | ⟨h1, -⟩ | h | h | h | h
      · exact absurd h1 hw1v
      · exact Or.inl h1
      · exact Or.inr (AdjIn.succ_unique hPnodup hs1 h).symm
      · exfalso; exact AdjIn.not_pred_of_head hPhead hPnodup ⟨y, h⟩
      · exact absurd h.mem_left (hPQ w1 hw1P)
      · exact absurd h.mem_right (hPQ w1 hw1P)
    · intro h
      rcases h with rfl | rfl
      · exact Or.inr (Or.inl ⟨rfl, Or.inl rfl⟩)
      · exact Or.inr (Or.inr (Or.inl hs1))
  have hneighw3 : GH.neighbors w3 = {v, p3} := by
    ext y
    rw [FinGraph.mem_neighbors, hGHadj]
    simp only [Finset.mem_insert, Finset.mem_singleton]
    constructor
    · intro h
      rcases h with ⟨h1, -⟩ | ⟨h1, -⟩ | h | h | h | h
      · exact absurd h1 hw3v
      · exact Or.inl h1
      · exfalso; exact AdjIn.not_succ_of_last hPlast hPnodup ⟨y, h⟩
      · exact Or.inr (AdjIn.pred_unique hPnodup hp3 h).symm
      · exact absurd h.mem_left (hPQ w3 hw3P)
      · exact absurd h.mem_right (hPQ w3 hw3P)
    · intro h
      rcases h with rfl | rfl
      · exact Or.inr (Or.inl ⟨rfl, Or.inr (Or.inr (Or.inl rfl))⟩)
      · exact Or.inr (Or.inr (Or.inr (Or.inl hp3)))
  have hneighw2 : GH.neighbors w2 = {v, s2} := by
    ext y
    rw [FinGraph.mem_neighbors, hGHadj]
    simp only [Finset.mem_insert, Finset.mem_singleton]
    constructor
    · intro h
      rcases h with ⟨h1, -⟩ | ⟨h1, -⟩ | h | h | h | h
      · exact absurd h1 hw2v
      · exact Or.inl h1
      · exact absurd h.mem_left (hQP w2 hw2Q)
      · exact absurd h.mem_right (hQP w2 hw2Q)
      · exact Or.inr (AdjIn.succ_unique hQnodup hs2 h).symm
      · exfalso; exact AdjIn.not_pred_of_head hQhead hQnodup ⟨y, h⟩
    · intro h
      rcases h with rfl | rfl
      · exact Or.inr (Or.inl ⟨rfl, Or.inr (Or.inl rfl)⟩)
      · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl hs2))))
  have hneighw4 : GH.neighbors w4 = {v, p4} := by
    ext y
    rw [FinGraph.mem_neighbors, hGHadj]
    simp only [Finset.mem_insert, Finset.mem_singleton]
    constructor
    · intro h
      rcases h with ⟨h1, -⟩ | ⟨h1, -⟩ | h | h | h | h
      · exact absurd h1 hw4v
      · exact Or.inl h1
      · exact absurd h.mem_left (hQP w4 hw4Q)
      · exact absurd h.mem_right (hQP w4 hw4Q)
      · exfalso; exact AdjIn.not_succ_of_last hQlast hQnodup ⟨y, h⟩
      · exact Or.inr (AdjIn.pred_unique hQnodup hp4 h).symm
    · intro h
      rcases h with rfl | rfl
      · exact Or.inr (Or.inl ⟨rfl, Or.inr (Or.inr (Or.inr rfl))⟩)
      · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr hp4))))
  have hneighPmid : ∀ x ∈ P, x ≠ w1 → x ≠ w3 →
      ∃ a b, GH.neighbors x = {a, b} ∧ a ≠ b := by
    intro x hxP hx1 hx3
    obtain ⟨sx, hsx⟩ : ∃ y, AdjIn P x y := by
      rcases AdjIn.succ_exists hxP with h | h
      · exact h
      · exfalso; rw [hPlast] at h; exact hx3 (Option.some.inj h).symm
    obtain ⟨px, hpx⟩ : ∃ y, AdjIn P y x := by
      rcases AdjIn.pred_exists hxP with h | h
      · exact h
      · exfalso; rw [hPhead] at h; exact hx1 (Option.some.inj h).symm
    refine ⟨px, sx, ?_, AdjIn.pred_ne_succ hPnodup hpx hsx⟩
    ext y
    rw [FinGraph.mem_neighbors, hGHadj]
    simp only [Finset.mem_insert, Finset.mem_singleton]
    constructor
    · intro h
      rcases h with ⟨h1, -⟩ | ⟨h1, h2⟩ | h | h | h | h
      · exfalso; rw [h1] at hxP; exact hPv hxP
      · exfalso
        rcases h2 with h | h | h | h
        · exact hx1 h
        · rw [h] at hxP; exact hPQ w2 hxP hw2Q
        · exact hx3 h
        · rw [h] at hxP; exact hPQ w4 hxP hw4Q
      · exact Or.inr (AdjIn.succ_unique hPnodup hsx h).symm
      · exact Or.inl (AdjIn.pred_unique hPnodup hpx h).symm
      · exact absurd h.mem_left (hPQ x hxP)
      · exact absurd h.mem_right (hPQ x hxP)
    · intro h
      rcases h with rfl | rfl
      · exact Or.inr (Or.inr (Or.inr (Or.inl hpx)))
      · exact Or.inr (Or.inr (Or.inl hsx))
  have hneighQmid : ∀ x ∈ Q, x ≠ w2 → x ≠ w4 →
      ∃ a b, GH.neighbors x = {a, b} ∧ a ≠ b := by
    intro x hxQ hx2 hx4
    obtain ⟨sx, hsx⟩ : ∃ y, AdjIn Q x y := by
      rcases AdjIn.succ_exists hxQ with h | h
      · exact h
      · exfalso; rw [hQlast] at h; exact hx4 (Option.some.inj h).symm
    obtain ⟨px, hpx⟩ : ∃ y, AdjIn Q y x := by
      rcases AdjIn.pred_exists hxQ with h | h
      · exact h
      · exfalso; rw [hQhead] at h; exact hx2 (Option.some.inj h).symm
    refine ⟨px, sx, ?_, AdjIn.pred_ne_succ hQnodup hpx hsx⟩
    ext y
    rw [FinGraph.mem_neighbors, hGHadj]
    simp only [Finset.mem_insert, Finset.mem_singleton]
    constructor
    · intro h
      rcases h with ⟨h1, -⟩ | ⟨h1, h2⟩ | h | h | h | h
      · exfalso; rw [h1] at hxQ; exact hQv hxQ
      · exfalso
        rcases h2 with h | h | h | h
        · rw [h] at hxQ; exact hQP w1 hxQ hw1P
        · exact hx2 h
        · rw [h] at hxQ; exact hQP w3 hxQ hw3P
        · exact hx4 h
      · exact absurd h.mem_left (hQP x hxQ)
      · exact absurd h.mem_right (hQP x hxQ)
      · exact Or.inr (AdjIn.succ_unique hQnodup hsx h).symm
      · exact Or.inl (AdjIn.pred_unique hQnodup hpx h).symm
    · intro h
      rcases h with rfl | rfl
      · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr hpx))))
      · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl hsx))))
  have hfibP : ∀ x ∈ P, (GH.neighbors x).card = 2 := by
    intro x hxP
    by_cases hx1 : x = w1
    · have h2 := hneighw1
      rw [← hx1] at h2
      rw [h2]
      apply Finset.card_pair
      intro hh; rw [← hh] at hs1; exact hPv hs1.mem_right
    by_cases hx3 : x = w3
    · have h2 := hneighw3
      rw [← hx3] at h2
      rw [h2]
      apply Finset.card_pair
      intro hh; rw [← hh] at hp3; exact hPv hp3.mem_left
    · obtain ⟨a, b, hab, hne⟩ := hneighPmid x hxP hx1 hx3
      rw [hab]
      exact Finset.card_pair hne
  have hfibQ : ∀ x ∈ Q, (GH.neighbors x).card = 2 := by
    intro x hxQ
    by_cases hx2 : x = w2
    · have h2 := hneighw2
      rw [← hx2] at h2
      rw [h2]
      apply Finset.card_pair
      intro hh; rw [← hh] at hs2; exact hQv hs2.mem_right
    by_cases hx4 : x = w4
    · have h2 := hneighw4
      rw [← hx4] at h2
      rw [h2]
      apply Finset.card_pair
      intro hh; rw [← hh] at hp4; exact hQv hp4.mem_left
    · obtain ⟨a, b, hab, hne⟩ := hneighQmid x hxQ hx2 hx4
      rw [hab]
      exact Finset.card_pair hne
  -- Support: a vertex carries an `H`-edge iff it is `v` or on a chain.
  have hsupp : ∀ x, (∃ y, GH.Adj x y) ↔ x = v ∨ x ∈ P ∨ x ∈ Q := by
    intro x
    constructor
    · rintro ⟨y, hy⟩
      rw [hGHadj] at hy
      rcases hy with ⟨rfl, -⟩ | ⟨-, h2⟩ | h | h | h | h
      · exact Or.inl rfl
      · rcases h2 with rfl | rfl | rfl | rfl
        · exact Or.inr (Or.inl hw1P)
        · exact Or.inr (Or.inr hw2Q)
        · exact Or.inr (Or.inl hw3P)
        · exact Or.inr (Or.inr hw4Q)
      · exact Or.inr (Or.inl h.mem_left)
      · exact Or.inr (Or.inl h.mem_right)
      · exact Or.inr (Or.inr h.mem_left)
      · exact Or.inr (Or.inr h.mem_right)
    · intro h
      rcases h with h | hxP | hxQ
      · rw [h]
        exact ⟨w1, (hGHadj v w1).mpr (Or.inl ⟨rfl, Or.inl rfl⟩)⟩
      · rcases AdjIn.succ_exists hxP with h | h
        · obtain ⟨y, hy⟩ := h
          exact ⟨y, (hGHadj x y).mpr (Or.inr (Or.inr (Or.inl hy)))⟩
        · rcases AdjIn.pred_exists hxP with h2 | h2
          · obtain ⟨y, hy⟩ := h2
            exact ⟨y, (hGHadj x y).mpr (Or.inr (Or.inr (Or.inr (Or.inl hy))))⟩
          · exfalso
            have e1 : x = w1 := Option.some.inj (h2.symm.trans hPhead)
            have e2 : x = w3 := Option.some.inj (h.symm.trans hPlast)
            exact hw13 (e1.symm.trans e2)
      · rcases AdjIn.succ_exists hxQ with h | h
        · obtain ⟨y, hy⟩ := h
          exact ⟨y, (hGHadj x y).mpr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl hy)))))⟩
        · rcases AdjIn.pred_exists hxQ with h2 | h2
          · obtain ⟨y, hy⟩ := h2
            exact ⟨y, (hGHadj x y).mpr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr hy)))))⟩
          · exfalso
            have e1 : x = w2 := Option.some.inj (h2.symm.trans hQhead)
            have e2 : x = w4 := Option.some.inj (h.symm.trans hQlast)
            exact hw24 (e1.symm.trans e2)
  have hvnin : v ∉ P.toFinset ∪ Q.toFinset := by
    simp only [Finset.mem_union, List.mem_toFinset, not_or]
    exact ⟨hPv, hQv⟩
  have hdisj : Disjoint P.toFinset Q.toFinset :=
    Finset.disjoint_left.mpr (fun x hx1 hx2 =>
      hPQ x (List.mem_toFinset.mp hx1) (List.mem_toFinset.mp hx2))
  have hstar : starCount GH = P.length + Q.length + 1 := by
    classical
    have hset : (Finset.univ.filter (fun x => ¬ (∀ y, ¬ GH.Adj x y))) =
        insert v (P.toFinset ∪ Q.toFinset) := by
      ext x
      simp only [Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_insert,
        Finset.mem_union, List.mem_toFinset]
      constructor
      · intro h
        have hex : ∃ y, GH.Adj x y := by
          by_contra hcon
          push_neg at hcon
          exact h hcon
        exact (hsupp x).mp hex
      · intro h
        obtain ⟨y, hy⟩ := (hsupp x).mpr h
        exact fun hall => hall y hy
    unfold starCount
    rw [hset, Finset.card_insert_of_notMem hvnin,
      Finset.card_union_of_disjoint hdisj, List.toFinset_card_of_nodup hPnodup,
      List.toFinset_card_of_nodup hQnodup]
  have hdart : Fintype.card (Dart GH) = 2 * (P.length + Q.length + 2) := by
    have hsum : Fintype.card (Dart GH) = ∑ x, (GH.neighbors x).card := by
      rw [← Finset.card_univ,
        Finset.card_eq_sum_card_fiberwise (fun d _ => Finset.mem_univ (d.1.1))]
      exact Finset.sum_congr rfl (fun x _ => dartFiber_card GH x)
    have hsuppF : ∀ x ∉ insert v (P.toFinset ∪ Q.toFinset),
        (GH.neighbors x).card = 0 := by
      intro x hx
      simp only [Finset.mem_insert, Finset.mem_union, List.mem_toFinset,
        not_or] at hx
      have hempty : GH.neighbors x = ∅ := by
        ext y
        simp only [Finset.notMem_empty, iff_false]
        intro hy
        have h3 := (hsupp x).mp ⟨y, (FinGraph.mem_neighbors).mp hy⟩
        rcases h3 with h | h | h
        · exact hx.1 h
        · exact hx.2.1 h
        · exact hx.2.2 h
      rw [hempty]; exact Finset.card_empty
    have hsumEq : ∑ x, (GH.neighbors x).card =
        ∑ x ∈ insert v (P.toFinset ∪ Q.toFinset), (GH.neighbors x).card :=
      (Finset.sum_subset (Finset.subset_univ _) (fun x _ hx => hsuppF x hx)).symm
    have hsumP : ∑ x ∈ P.toFinset, (GH.neighbors x).card = 2 * P.length := by
      have h1 : ∑ x ∈ P.toFinset, (GH.neighbors x).card =
          ∑ x ∈ P.toFinset, 2 :=
        Finset.sum_congr rfl (fun x hx => hfibP x (List.mem_toFinset.mp hx))
      rw [h1, Finset.sum_const, List.toFinset_card_of_nodup hPnodup, smul_eq_mul,
        mul_comm]
    have hsumQ : ∑ x ∈ Q.toFinset, (GH.neighbors x).card = 2 * Q.length := by
      have h1 : ∑ x ∈ Q.toFinset, (GH.neighbors x).card =
          ∑ x ∈ Q.toFinset, 2 :=
        Finset.sum_congr rfl (fun x hx => hfibQ x (List.mem_toFinset.mp hx))
      rw [h1, Finset.sum_const, List.toFinset_card_of_nodup hQnodup, smul_eq_mul,
        mul_comm]
    have hcard4' : ({w1, w2, w3, w4} : Finset V).card = 4 := by
      have hnm1 : w1 ∉ ({w2, w3, w4} : Finset V) := by
        simp only [Finset.mem_insert, Finset.mem_singleton, not_or]
        exact ⟨hw12, hw13, hw14⟩
      have hnm2 : w2 ∉ ({w3, w4} : Finset V) := by
        simp only [Finset.mem_insert, Finset.mem_singleton, not_or]
        exact ⟨hw23, hw24⟩
      have hnm3 : w3 ∉ ({w4} : Finset V) := by
        simp only [Finset.mem_singleton]
        exact hw34
      rw [Finset.card_insert_of_notMem hnm1, Finset.card_insert_of_notMem hnm2,
        Finset.card_insert_of_notMem hnm3, Finset.card_singleton]
    have hv2 : (GH.neighbors v).card = 4 := by rw [hneighv]; exact hcard4'
    rw [hsum, hsumEq, Finset.sum_insert hvnin, Finset.sum_union hdisj, hv2,
      hsumP, hsumQ]
    ring
  -- Every support vertex walks to `v` along its chain and a spoke.
  have hwalkP : ∀ x ∈ P, VReach GH x v := by
    have hwalk3 : ∀ (n : ℕ) (l₁ : List V) (x : V) (l₂ : List V),
        l₂.length = n → P = l₁ ++ x :: l₂ → VReach GH x w3 := by
      intro n
      induction n with
      | zero =>
        intro l₁ x l₂ hlen hPeq
        cases l₂ with
        | cons y l₂' => simp only [List.length_cons] at hlen; omega
        | nil =>
          have hgl : P.getLast? = some x := by
            rw [hPeq]
            exact List.getLast?_append_of_ne_nil l₁ (by simp)
          rw [hPlast] at hgl
          have hxx : x = w3 := (Option.some.inj hgl).symm
          rw [hxx]
          exact VReach.refl _
      | succ n ih =>
        intro l₁ x l₂ hlen hPeq
        cases hl₂ : l₂ with
        | nil => rw [hl₂] at hlen; simp at hlen
        | cons y l₂' =>
          have hadj : AdjIn P x y := ⟨l₁, l₂', by rw [hPeq, hl₂]⟩
          have hstep : VReach GH x y := (VReach.refl x).step
            ((hGHadj x y).mpr (Or.inr (Or.inr (Or.inl hadj))))
          have hrest : VReach GH y w3 := ih (l₁ ++ [x]) y l₂'
            (by simp only [hl₂, List.length_cons] at hlen; omega)
            (by rw [hPeq, hl₂]; simp [List.append_assoc])
          exact hstep.trans hrest
    intro x hxP
    obtain ⟨l₁, l₂, hl, -⟩ := List.split_at_first P x hxP
    exact (hwalk3 l₂.length l₁ x l₂ rfl hl).trans
      ((VReach.refl w3).step ((hGHadj w3 v).mpr
        (Or.inr (Or.inl ⟨rfl, Or.inr (Or.inr (Or.inl rfl))⟩))))
  have hwalkQ : ∀ x ∈ Q, VReach GH x v := by
    have hwalk4 : ∀ (n : ℕ) (l₁ : List V) (x : V) (l₂ : List V),
        l₂.length = n → Q = l₁ ++ x :: l₂ → VReach GH x w4 := by
      intro n
      induction n with
      | zero =>
        intro l₁ x l₂ hlen hQeq
        cases l₂ with
        | cons y l₂' => simp only [List.length_cons] at hlen; omega
        | nil =>
          have hgl : Q.getLast? = some x := by
            rw [hQeq]
            exact List.getLast?_append_of_ne_nil l₁ (by simp)
          rw [hQlast] at hgl
          have hxx : x = w4 := (Option.some.inj hgl).symm
          rw [hxx]
          exact VReach.refl _
      | succ n ih =>
        intro l₁ x l₂ hlen hQeq
        cases hl₂ : l₂ with
        | nil => rw [hl₂] at hlen; simp at hlen
        | cons y l₂' =>
          have hadj : AdjIn Q x y := ⟨l₁, l₂', by rw [hQeq, hl₂]⟩
          have hstep : VReach GH x y := (VReach.refl x).step
            ((hGHadj x y).mpr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl hadj))))))
          have hrest : VReach GH y w4 := ih (l₁ ++ [x]) y l₂'
            (by simp only [hl₂, List.length_cons] at hlen; omega)
            (by rw [hQeq, hl₂]; simp [List.append_assoc])
          exact hstep.trans hrest
    intro x hxQ
    obtain ⟨l₁, l₂, hl, -⟩ := List.split_at_first Q x hxQ
    exact (hwalk4 l₂.length l₁ x l₂ rfl hl).trans
      ((VReach.refl w4).step ((hGHadj w4 v).mpr
        (Or.inr (Or.inl ⟨rfl, Or.inr (Or.inr (Or.inr rfl))⟩))))
  have hcomp : vertexCompCount GH = isoCount GH + 1 := by
    classical
    have himg : Finset.univ.image (compClassV GH) =
        insert (compClassV GH v)
          ((Finset.univ.filter (fun x => ∀ y, ¬ GH.Adj x y)).image
            (fun x => {x})) := by
      ext C
      constructor
      · intro hC
        obtain ⟨x, -, hxC⟩ := Finset.mem_image.mp hC
        by_cases hiso : ∀ y, ¬ GH.Adj x y
        · refine Finset.mem_insert_of_mem (Finset.mem_image.mpr
            ⟨x, Finset.mem_filter.mpr ⟨Finset.mem_univ x, hiso⟩, ?_⟩)
          rw [← hxC]
          ext z
          rw [mem_compClassV, Finset.mem_singleton]
          constructor
          · intro hz; rw [hz]; exact VReach.refl x
          · intro hz; exact (VReach.eq_of_isolated hz) hiso
        · have hreach : VReach GH x v := by
            have hex : ∃ y, GH.Adj x y := by
              by_contra hcon; push_neg at hcon; exact hiso hcon
            rcases (hsupp x).mp hex with h | hxP | hxQ
            · rw [h]; exact VReach.refl v
            · exact hwalkP x hxP
            · exact hwalkQ x hxQ
          refine Finset.mem_insert.mpr (Or.inl ?_)
          rw [← hxC]
          exact compClassV_eq_of_reach hreach
      · intro hC
        rcases Finset.mem_insert.mp hC with h | h
        · exact Finset.mem_image.mpr ⟨v, Finset.mem_univ v, h.symm⟩
        · obtain ⟨x, hx, hxC⟩ := Finset.mem_image.mp h
          refine Finset.mem_image.mpr ⟨x, Finset.mem_univ x, ?_⟩
          rw [← hxC]
          ext z
          rw [mem_compClassV, Finset.mem_singleton]
          have hiso : ∀ y, ¬ GH.Adj x y := (Finset.mem_filter.mp hx).2
          constructor
          · intro hz; exact (VReach.eq_of_isolated hz) hiso
          · intro hz; rw [hz]; exact VReach.refl x
    have hnin : compClassV GH v ∉
        (Finset.univ.filter (fun x => ∀ y, ¬ GH.Adj x y)).image
          (fun x => {x}) := by
      intro h
      obtain ⟨x, hx, hxC⟩ := Finset.mem_image.mp h
      have hiso : ∀ y, ¬ GH.Adj x y := (Finset.mem_filter.mp hx).2
      have h1 : v ∈ compClassV GH v := mem_compClassV.mpr (VReach.refl v)
      have h2 : w1 ∈ compClassV GH v := mem_compClassV.mpr
        ((VReach.refl v).step ((hGHadj v w1).mpr (Or.inl ⟨rfl, Or.inl rfl⟩)))
      have hxC' : compClassV GH v = {x} := hxC.symm
      rw [hxC'] at h1 h2
      simp only [Finset.mem_singleton] at h1 h2
      exact hw1v (h2.trans h1.symm)
    have hinj : Set.InjOn (fun x : V => ({x} : Finset V))
        (Finset.univ.filter (fun x => ∀ y, ¬ GH.Adj x y)) := by
      intro a _ b _ hab
      exact Finset.singleton_inj.mp hab
    unfold vertexCompCount isoCount
    rw [himg, Finset.card_insert_of_notMem hnin,
      Finset.card_image_of_injOn hinj]
  have hcompStar : compStar GH = 1 := by
    unfold compStar
    rw [hcomp]
    push_cast
    ring
  -- The face trace in `H`: every dart lies on a single face.
  set φ : Equiv.Perm (Dart GH) := facePerm RH with hφdef
  set d0 : Dart GH := ⟨(v, w1), (hGHadj v w1).mpr (Or.inl ⟨rfl, Or.inl rfl⟩)⟩ with hd0def
  have hφstep : ∀ e : Dart GH, φ e = RH.rot (edgeFlip GH e) := by
    intro e
    rfl
  -- Rotation at a two-dart fibre swaps the two darts.
  have hrot2 : ∀ (x a b : V) (e e' : Dart GH), GH.neighbors x = {a, b} →
      a ≠ b → e.1 = (x, a) → e'.1 = (x, b) → RH.rot e = e' := by
    intro x a b e e' hneigh hab he he'
    apply rot_eq_of_fibre_pair RH (x := x) (d := e) (d' := e')
    · rw [he]
    · rw [he']
    · intro hcon
      rw [hcon, he'] at he
      have hthis : (x, b) = (x, a) := he
      exact hab ((Prod.mk.injEq .. |>.mp hthis).2).symm
    · intro z hz
      have hz2 : z.1.2 ∈ GH.neighbors x := by
        rw [FinGraph.mem_neighbors]
        have h2 := z.2
        rwa [hz] at h2
      rw [hneigh] at hz2
      simp only [Finset.mem_insert, Finset.mem_singleton] at hz2
      rcases hz2 with h | h
      · left
        apply Subtype.ext
        rw [he]
        exact Prod.ext hz h
      · right
        apply Subtype.ext
        rw [he']
        exact Prod.ext hz h
  -- Neighbourhoods at chain vertices with named predecessor/successor.
  have hneighP : ∀ (x px sx : V), AdjIn P px x → AdjIn P x sx →
      GH.neighbors x = {px, sx} := by
    intro x px sx hpx hsx
    ext y
    rw [FinGraph.mem_neighbors, hGHadj]
    simp only [Finset.mem_insert, Finset.mem_singleton]
    constructor
    · intro h
      rcases h with ⟨h1, -⟩ | ⟨h1, h2⟩ | h | h | h | h
      · exfalso; rw [h1] at hpx; exact hPv hpx.mem_right
      · exfalso
        rcases h2 with h | h | h | h
        · rw [h] at hpx; exact AdjIn.not_pred_of_head hPhead hPnodup ⟨px, hpx⟩
        · rw [h] at hsx; exact hPQ w2 hsx.mem_left hw2Q
        · rw [h] at hsx; exact AdjIn.not_succ_of_last hPlast hPnodup ⟨sx, hsx⟩
        · rw [h] at hsx; exact hPQ w4 hsx.mem_left hw4Q
      · exact Or.inr (AdjIn.succ_unique hPnodup hsx h).symm
      · exact Or.inl (AdjIn.pred_unique hPnodup hpx h).symm
      · exact absurd h.mem_left (hPQ x hpx.mem_right)
      · exact absurd h.mem_right (hPQ x hpx.mem_right)
    · intro h
      rcases h with rfl | rfl
      · exact Or.inr (Or.inr (Or.inr (Or.inl hpx)))
      · exact Or.inr (Or.inr (Or.inl hsx))
  have hneighQ : ∀ (x px sx : V), AdjIn Q px x → AdjIn Q x sx →
      GH.neighbors x = {px, sx} := by
    intro x px sx hpx hsx
    ext y
    rw [FinGraph.mem_neighbors, hGHadj]
    simp only [Finset.mem_insert, Finset.mem_singleton]
    constructor
    · intro h
      rcases h with ⟨h1, -⟩ | ⟨h1, h2⟩ | h | h | h | h
      · exfalso; rw [h1] at hpx; exact hQv hpx.mem_right
      · exfalso
        rcases h2 with h | h | h | h
        · rw [h] at hpx; exact hQP w1 hpx.mem_right hw1P
        · rw [h] at hpx; exact AdjIn.not_pred_of_head hQhead hQnodup ⟨px, hpx⟩
        · rw [h] at hsx; exact hQP w3 hsx.mem_left hw3P
        · rw [h] at hsx; exact AdjIn.not_succ_of_last hQlast hQnodup ⟨sx, hsx⟩
      · exact absurd h.mem_left (hQP x hpx.mem_right)
      · exact absurd h.mem_right (hQP x hpx.mem_right)
      · exact Or.inr (AdjIn.succ_unique hQnodup hsx h).symm
      · exact Or.inl (AdjIn.pred_unique hQnodup hpx h).symm
    · intro h
      rcases h with rfl | rfl
      · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr hpx))))
      · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl hsx))))
  -- The rotation at `v` in `H` is the ambient rotation of the
  -- `S`-subsystem: the fibre at `v` is untouched by the second cut.
  have hrotV : ∀ (e : Dart GH) (i : V) (hi : i ∈ neighborsIn G S v),
      e.1 = (v, i) →
      (RH.rot e).1 = (RS.rot ⟨(v, i), (hGSadj v i).mpr
        ⟨((mem_neighborsIn G).mp hi).2, hv, ((mem_neighborsIn G).mp hi).1⟩⟩).1 := by
    intro e i hi he
    have hunto : ∀ z : Dart GS, z.1.1 = v → ∀ p ∈ edgeList GS EH,
        z.1 ≠ p ∧ z.1 ≠ (p.2, p.1) := by
      intro z hz p hp
      have hpm := (mem_edgeList).mp hp
      have hzi : z.1.2 ∈ neighborsIn G S v := hmem z hz
      rw [hfin] at hzi
      simp only [Finset.mem_insert, Finset.mem_singleton] at hzi
      constructor
      · intro hcon
        have hEH : EH v z.1.2 := Or.inl ⟨rfl, hzi⟩
        have hp1 : p.1 = v := (congrArg Prod.fst hcon).symm.trans hz
        have hp2 : p.2 = z.1.2 := (congrArg Prod.snd hcon).symm
        rw [← hp1, ← hp2] at hEH
        exact hpm.1.2 hEH
      · intro hcon
        have hEH : EH z.1.2 v := Or.inr (Or.inl ⟨rfl, hzi⟩)
        have hp2 : p.2 = v := (congrArg Prod.fst hcon).symm.trans hz
        have hp1 : p.1 = z.1.2 := (congrArg Prod.snd hcon).symm
        rw [← hp1, ← hp2] at hEH
        exact hpm.1.2 hEH
    have hmain := dartInclList_delRotList_rot_of_untouched RS (edgeList GS EH)
      edgeList_ne v hunto e (by rw [he])
    have hinc : dartInclList e = ⟨(v, i), (hGSadj v i).mpr
        ⟨((mem_neighborsIn G).mp hi).2, hv, ((mem_neighborsIn G).mp hi).1⟩⟩ :=
      Subtype.ext (by rw [dartInclList_val, he])
    rw [hinc] at hmain
    have hval := congrArg Subtype.val hmain
    rwa [dartInclList_val] at hval
  -- One face-step at a spoke: `φ (i → v) = (v → j)` when the ambient
  -- rotation sends the spoke `(v, i)` to a dart with head `j`.
  have hstepV : ∀ (e e' : Dart GH) (i j : V) (hi : i ∈ neighborsIn G S v),
      e.1 = (i, v) → e'.1 = (v, j) →
      (RS.rot ⟨(v, i), (hGSadj v i).mpr
        ⟨((mem_neighborsIn G).mp hi).2, hv, ((mem_neighborsIn G).mp hi).1⟩⟩).1 =
        (v, j) →
      φ e = e' := by
    intro e e' i j hi he he' hrot
    apply Subtype.ext
    show (φ e).1 = e'.1
    rw [hφstep, he']
    have hflip : (edgeFlip GH e).1 = (v, i) := by
      have h1 : (edgeFlip GH e).1 = (e.1.2, e.1.1) := rfl
      rw [h1]
      exact Prod.ext (congrArg Prod.snd he) (congrArg Prod.fst he)
    have h2 := hrotV (edgeFlip GH e) i hi hflip
    rw [h2, hrot]
  -- Segment A: the forward darts of `P` are on the face of `d0`.
  have hsegA : ∀ (n : ℕ) (l₁ : List V) (x y : V) (l₂ : List V),
      l₁.length = n → P = l₁ ++ x :: y :: l₂ →
      ∀ e : Dart GH, e.1 = (x, y) → ∃ k : ℕ, (φ ^ k) d0 = e := by
    intro n
    induction n with
    | zero =>
      intro l₁ x y l₂ hlen hPeq e he
      have hl₁ : l₁ = [] := by
        cases l₁ with
        | nil => rfl
        | cons a l₁' => simp at hlen
      subst hl₁
      simp only [List.nil_append] at hPeq
      have hx1 : x = w1 := by
        have h2 : P.head? = some x := by rw [hPeq]; rfl
        rw [hPhead] at h2
        exact (Option.some.inj h2).symm
      have hy : y = s1 := by
        have hadj : AdjIn P x y := ⟨[], l₂, hPeq⟩
        rw [hx1] at hadj
        exact (AdjIn.succ_unique hPnodup hs1 hadj).symm
      refine ⟨1, ?_⟩
      rw [pow_one, hφstep]
      apply hrot2 w1 v s1 (edgeFlip GH d0) e hneighw1
      · intro hh; rw [← hh] at hs1; exact hPv hs1.mem_right
      · have h1 : (edgeFlip GH d0).1 = (d0.1.2, d0.1.1) := rfl
        rw [h1]
      · rw [he, hx1, hy]
    | succ n ih =>
      intro l₁ x y l₂ hlen hPeq e he
      have hl₁ne : l₁ ≠ [] := by
        rintro rfl
        simp at hlen
      obtain ⟨l₁', u, hl₁'⟩ := List.exists_append_singleton hl₁ne
      have hlen' : l₁'.length = n := by
        rw [hl₁'] at hlen
        simp only [List.length_append, List.length_singleton] at hlen
        omega
      have hPeq' : P = l₁' ++ u :: x :: (y :: l₂) := by
        rw [hPeq, hl₁']; simp [List.append_assoc]
      have hadjux : AdjIn P u x := ⟨l₁', y :: l₂, hPeq'⟩
      have hadjxy : AdjIn P x y := ⟨l₁' ++ [u], l₂, by
        rw [hPeq, hl₁']⟩
      set e₁ : Dart GH := ⟨(u, x), (hGHadj u x).mpr
        (Or.inr (Or.inr (Or.inl hadjux)))⟩ with he₁def
      obtain ⟨k, hk⟩ := ih l₁' u x (y :: l₂) hlen' hPeq' e₁ rfl
      refine ⟨k + 1, ?_⟩
      have hstep : φ e₁ = e := by
        rw [hφstep]
        apply hrot2 x u y (edgeFlip GH e₁) e
          (hneighP x u y hadjux hadjxy)
        · exact AdjIn.pred_ne_succ hPnodup hadjux hadjxy
        · have h1 : (edgeFlip GH e₁).1 = (e₁.1.2, e₁.1.1) := rfl
          rw [h1]
        · exact he
      rw [pow_succ', Equiv.Perm.mul_apply, hk, hstep]
  -- Entry: the dart `(w3, v)` and then `(v, w4)` are on the face.
  have hE_w3v : ∀ e : Dart GH, e.1 = (w3, v) → ∃ k : ℕ, (φ ^ k) d0 = e := by
    intro e he
    obtain ⟨l₁, l₂, hdec⟩ := hp3
    have hp3c : AdjIn P p3 w3 := ⟨l₁, l₂, hdec⟩
    set e₁ : Dart GH := ⟨(p3, w3), (hGHadj p3 w3).mpr
      (Or.inr (Or.inr (Or.inl hp3c)))⟩ with he₁def
    obtain ⟨k, hk⟩ := hsegA l₁.length l₁ p3 w3 l₂ rfl hdec e₁ rfl
    refine ⟨k + 1, ?_⟩
    have hstep : φ e₁ = e := by
      rw [hφstep]
      apply hrot2 w3 p3 v (edgeFlip GH e₁) e
      · rw [Finset.pair_comm]; exact hneighw3
      · intro hh; rw [hh] at hp3c; exact hPv hp3c.mem_left
      · have h1 : (edgeFlip GH e₁).1 = (e₁.1.2, e₁.1.1) := rfl
        rw [h1]
      · exact he
    rw [pow_succ', Equiv.Perm.mul_apply, hk, hstep]
  have hE_vw4 : ∀ e : Dart GH, e.1 = (v, w4) → ∃ k : ℕ, (φ ^ k) d0 = e := by
    intro e he
    obtain ⟨k, hk⟩ := hE_w3v ⟨(w3, v), (hGHadj w3 v).mpr
      (Or.inr (Or.inl ⟨rfl, Or.inr (Or.inr (Or.inl rfl))⟩))⟩ rfl
    refine ⟨k + 1, ?_⟩
    have hstep : φ ⟨(w3, v), (hGHadj w3 v).mpr
        (Or.inr (Or.inl ⟨rfl, Or.inr (Or.inr (Or.inl rfl))⟩))⟩ = e := by
      apply hstepV _ e w3 w4 hw3 rfl he
      have hd3eq : (⟨(v, w3), (hGSadj v w3).mpr
          ⟨((mem_neighborsIn G).mp hw3).2, hv, ((mem_neighborsIn G).mp hw3).1⟩⟩ :
          Dart GS) = d3 := Subtype.ext (Prod.ext ht3.symm rfl)
      rw [hd3eq]
      exact Prod.ext ht4 rfl
    rw [pow_succ', Equiv.Perm.mul_apply, hk, hstep]
  -- Segment B_Q: the backward darts of `Q` are on the face.
  have hsegBQ : ∀ (n : ℕ) (l₁ : List V) (x y : V) (l₂ : List V),
      l₂.length = n → Q = l₁ ++ y :: x :: l₂ →
      ∀ e : Dart GH, e.1 = (x, y) → ∃ k : ℕ, (φ ^ k) d0 = e := by
    intro n
    induction n with
    | zero =>
      intro l₁ x y l₂ hlen hQeq e he
      have hl₂ : l₂ = [] := by
        cases l₂ with
        | nil => rfl
        | cons a l₂' => simp at hlen
      subst hl₂
      have hx4 : x = w4 := by
        have hgl : Q.getLast? = some x := by
          rw [hQeq]
          exact List.getLast?_append_of_ne_nil l₁ (by simp)
        rw [hQlast] at hgl
        exact (Option.some.inj hgl).symm
      have hy : y = p4 := by
        have hadj : AdjIn Q y x := ⟨l₁, [], hQeq⟩
        rw [hx4] at hadj
        exact (AdjIn.pred_unique hQnodup hp4 hadj).symm
      set e₀ : Dart GH := ⟨(v, w4), (hGHadj v w4).mpr
        (Or.inl ⟨rfl, Or.inr (Or.inr (Or.inr rfl))⟩)⟩ with he₀def
      obtain ⟨k, hk⟩ := hE_vw4 e₀ rfl
      refine ⟨k + 1, ?_⟩
      have hstep : φ e₀ = e := by
        rw [hφstep]
        apply hrot2 w4 v p4 (edgeFlip GH e₀) e hneighw4
        · intro hh; rw [← hh] at hp4; exact hQv hp4.mem_left
        · have h1 : (edgeFlip GH e₀).1 = (e₀.1.2, e₀.1.1) := rfl
          rw [h1]
        · rw [he, hx4, hy]
      rw [pow_succ', Equiv.Perm.mul_apply, hk, hstep]
    | succ n ih =>
      intro l₁ x y l₂ hlen hQeq e he
      cases hl₂ : l₂ with
      | nil => rw [hl₂] at hlen; simp at hlen
      | cons z l₂' =>
        have hlen' : l₂'.length = n := by
          simp only [hl₂, List.length_cons] at hlen; omega
        have hQeq' : Q = (l₁ ++ [y]) ++ x :: z :: l₂' := by
          rw [hQeq, hl₂]; simp [List.append_assoc]
        have hadj1 : AdjIn Q y x := ⟨l₁, z :: l₂', by rw [hQeq, hl₂]⟩
        have hadj2 : AdjIn Q x z := ⟨l₁ ++ [y], l₂', hQeq'⟩
        set e₁ : Dart GH := ⟨(z, x), (hGHadj z x).mpr
          (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr hadj2)))))⟩ with he₁def
        obtain ⟨k, hk⟩ := ih (l₁ ++ [y]) z x l₂' hlen' hQeq' e₁ rfl
        refine ⟨k + 1, ?_⟩
        have hstep : φ e₁ = e := by
          rw [hφstep]
          apply hrot2 x z y (edgeFlip GH e₁) e
          · rw [Finset.pair_comm]; exact hneighQ x y z hadj1 hadj2
          · exact (AdjIn.pred_ne_succ hQnodup hadj1 hadj2).symm
          · have h1 : (edgeFlip GH e₁).1 = (e₁.1.2, e₁.1.1) := rfl
            rw [h1]
          · exact he
        rw [pow_succ', Equiv.Perm.mul_apply, hk, hstep]
  -- Entry: the dart `(w2, v)`, then `(v, w3)`, are on the face.
  have hE_w2v : ∀ e : Dart GH, e.1 = (w2, v) → ∃ k : ℕ, (φ ^ k) d0 = e := by
    intro e he
    obtain ⟨l₁, l₂, hdec⟩ := hs2
    have hs2c : AdjIn Q w2 s2 := ⟨l₁, l₂, hdec⟩
    set e₁ : Dart GH := ⟨(s2, w2), (hGHadj s2 w2).mpr
      (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr hs2c)))))⟩ with he₁def
    obtain ⟨k, hk⟩ := hsegBQ l₂.length (l₁) s2 w2 l₂ rfl
      hdec e₁ rfl
    refine ⟨k + 1, ?_⟩
    have hstep : φ e₁ = e := by
      rw [hφstep]
      apply hrot2 w2 s2 v (edgeFlip GH e₁) e
      · rw [Finset.pair_comm]; exact hneighw2
      · intro hh; have hmem : s2 ∈ Q := hs2c.mem_right
        rw [hh] at hmem; exact hQv hmem
      · have h1 : (edgeFlip GH e₁).1 = (e₁.1.2, e₁.1.1) := rfl
        rw [h1]
      · exact he
    rw [pow_succ', Equiv.Perm.mul_apply, hk, hstep]
  have hE_vw3 : ∀ e : Dart GH, e.1 = (v, w3) → ∃ k : ℕ, (φ ^ k) d0 = e := by
    intro e he
    obtain ⟨k, hk⟩ := hE_w2v ⟨(w2, v), (hGHadj w2 v).mpr
      (Or.inr (Or.inl ⟨rfl, Or.inr (Or.inl rfl)⟩))⟩ rfl
    refine ⟨k + 1, ?_⟩
    have hstep : φ ⟨(w2, v), (hGHadj w2 v).mpr
        (Or.inr (Or.inl ⟨rfl, Or.inr (Or.inl rfl)⟩))⟩ = e := by
      apply hstepV _ e w2 w3 hw2 rfl he
      have hd2eq : (⟨(v, w2), (hGSadj v w2).mpr
          ⟨((mem_neighborsIn G).mp hw2).2, hv, ((mem_neighborsIn G).mp hw2).1⟩⟩ :
          Dart GS) = d2 := Subtype.ext (Prod.ext ht2.symm rfl)
      rw [hd2eq]
      exact Prod.ext ht3 rfl
    rw [pow_succ', Equiv.Perm.mul_apply, hk, hstep]
  -- Segment B: the backward darts of `P` are on the face.
  have hsegB : ∀ (n : ℕ) (l₁ : List V) (x y : V) (l₂ : List V),
      l₂.length = n → P = l₁ ++ y :: x :: l₂ →
      ∀ e : Dart GH, e.1 = (x, y) → ∃ k : ℕ, (φ ^ k) d0 = e := by
    intro n
    induction n with
    | zero =>
      intro l₁ x y l₂ hlen hPeq e he
      have hl₂ : l₂ = [] := by
        cases l₂ with
        | nil => rfl
        | cons a l₂' => simp at hlen
      subst hl₂
      have hx3 : x = w3 := by
        have hgl : P.getLast? = some x := by
          rw [hPeq]
          exact List.getLast?_append_of_ne_nil l₁ (by simp)
        rw [hPlast] at hgl
        exact (Option.some.inj hgl).symm
      have hy : y = p3 := by
        have hadj : AdjIn P y x := ⟨l₁, [], hPeq⟩
        rw [hx3] at hadj
        exact (AdjIn.pred_unique hPnodup hp3 hadj).symm
      set e₀ : Dart GH := ⟨(v, w3), (hGHadj v w3).mpr
        (Or.inl ⟨rfl, Or.inr (Or.inr (Or.inl rfl))⟩)⟩ with he₀def
      obtain ⟨k, hk⟩ := hE_vw3 e₀ rfl
      refine ⟨k + 1, ?_⟩
      have hstep : φ e₀ = e := by
        rw [hφstep]
        apply hrot2 w3 v p3 (edgeFlip GH e₀) e hneighw3
        · intro hh; rw [← hh] at hp3; exact hPv hp3.mem_left
        · have h1 : (edgeFlip GH e₀).1 = (e₀.1.2, e₀.1.1) := rfl
          rw [h1]
        · rw [he, hx3, hy]
      rw [pow_succ', Equiv.Perm.mul_apply, hk, hstep]
    | succ n ih =>
      intro l₁ x y l₂ hlen hPeq e he
      cases hl₂ : l₂ with
      | nil => rw [hl₂] at hlen; simp at hlen
      | cons z l₂' =>
        have hlen' : l₂'.length = n := by
          simp only [hl₂, List.length_cons] at hlen; omega
        have hPeq' : P = (l₁ ++ [y]) ++ x :: z :: l₂' := by
          rw [hPeq, hl₂]; simp [List.append_assoc]
        have hadj1 : AdjIn P y x := ⟨l₁, z :: l₂', by rw [hPeq, hl₂]⟩
        have hadj2 : AdjIn P x z := ⟨l₁ ++ [y], l₂', hPeq'⟩
        set e₁ : Dart GH := ⟨(z, x), (hGHadj z x).mpr
          (Or.inr (Or.inr (Or.inr (Or.inl hadj2))))⟩ with he₁def
        obtain ⟨k, hk⟩ := ih (l₁ ++ [y]) z x l₂' hlen' hPeq' e₁ rfl
        refine ⟨k + 1, ?_⟩
        have hstep : φ e₁ = e := by
          rw [hφstep]
          apply hrot2 x z y (edgeFlip GH e₁) e
          · rw [Finset.pair_comm]; exact hneighP x y z hadj1 hadj2
          · exact (AdjIn.pred_ne_succ hPnodup hadj1 hadj2).symm
          · have h1 : (edgeFlip GH e₁).1 = (e₁.1.2, e₁.1.1) := rfl
            rw [h1]
          · exact he
        rw [pow_succ', Equiv.Perm.mul_apply, hk, hstep]
  -- Entry: the dart `(w1, v)`, then `(v, w2)`, are on the face.
  have hE_w1v : ∀ e : Dart GH, e.1 = (w1, v) → ∃ k : ℕ, (φ ^ k) d0 = e := by
    intro e he
    obtain ⟨l₁, l₂, hdec⟩ := hs1
    have hs1c : AdjIn P w1 s1 := ⟨l₁, l₂, hdec⟩
    set e₁ : Dart GH := ⟨(s1, w1), (hGHadj s1 w1).mpr
      (Or.inr (Or.inr (Or.inr (Or.inl hs1c))))⟩ with he₁def
    obtain ⟨k, hk⟩ := hsegB l₂.length l₁ s1 w1 l₂ rfl
      hdec e₁ rfl
    refine ⟨k + 1, ?_⟩
    have hstep : φ e₁ = e := by
      rw [hφstep]
      apply hrot2 w1 s1 v (edgeFlip GH e₁) e
      · rw [Finset.pair_comm]; exact hneighw1
      · intro hh; have hmem : s1 ∈ P := hs1c.mem_right
        rw [hh] at hmem; exact hPv hmem
      · have h1 : (edgeFlip GH e₁).1 = (e₁.1.2, e₁.1.1) := rfl
        rw [h1]
      · exact he
    rw [pow_succ', Equiv.Perm.mul_apply, hk, hstep]
  have hE_vw2 : ∀ e : Dart GH, e.1 = (v, w2) → ∃ k : ℕ, (φ ^ k) d0 = e := by
    intro e he
    obtain ⟨k, hk⟩ := hE_w1v ⟨(w1, v), (hGHadj w1 v).mpr
      (Or.inr (Or.inl ⟨rfl, Or.inl rfl⟩))⟩ rfl
    refine ⟨k + 1, ?_⟩
    have hstep : φ ⟨(w1, v), (hGHadj w1 v).mpr
        (Or.inr (Or.inl ⟨rfl, Or.inl rfl⟩))⟩ = e := by
      apply hstepV _ e w1 w2 hw1 rfl he
      have hd1eq : (⟨(v, w1), (hGSadj v w1).mpr
          ⟨((mem_neighborsIn G).mp hw1).2, hv, ((mem_neighborsIn G).mp hw1).1⟩⟩ :
          Dart GS) = d1 := Subtype.ext rfl
      rw [hd1eq]
      exact Prod.ext ht2 rfl
    rw [pow_succ', Equiv.Perm.mul_apply, hk, hstep]
  -- Segment A_Q: the forward darts of `Q` are on the face.
  have hsegAQ : ∀ (n : ℕ) (l₁ : List V) (x y : V) (l₂ : List V),
      l₁.length = n → Q = l₁ ++ x :: y :: l₂ →
      ∀ e : Dart GH, e.1 = (x, y) → ∃ k : ℕ, (φ ^ k) d0 = e := by
    intro n
    induction n with
    | zero =>
      intro l₁ x y l₂ hlen hQeq e he
      have hl₁ : l₁ = [] := by
        cases l₁ with
        | nil => rfl
        | cons a l₁' => simp at hlen
      subst hl₁
      simp only [List.nil_append] at hQeq
      have hx2 : x = w2 := by
        have h2 : Q.head? = some x := by rw [hQeq]; rfl
        rw [hQhead] at h2
        exact (Option.some.inj h2).symm
      have hy : y = s2 := by
        have hadj : AdjIn Q x y := ⟨[], l₂, hQeq⟩
        rw [hx2] at hadj
        exact (AdjIn.succ_unique hQnodup hs2 hadj).symm
      set e₀ : Dart GH := ⟨(v, w2), (hGHadj v w2).mpr
        (Or.inl ⟨rfl, Or.inr (Or.inl rfl)⟩)⟩ with he₀def
      obtain ⟨k, hk⟩ := hE_vw2 e₀ rfl
      refine ⟨k + 1, ?_⟩
      have hstep : φ e₀ = e := by
        rw [hφstep]
        apply hrot2 w2 v s2 (edgeFlip GH e₀) e hneighw2
        · intro hh; rw [← hh] at hs2; exact hQv hs2.mem_right
        · have h1 : (edgeFlip GH e₀).1 = (e₀.1.2, e₀.1.1) := rfl
          rw [h1]
        · rw [he, hx2, hy]
      rw [pow_succ', Equiv.Perm.mul_apply, hk, hstep]
    | succ n ih =>
      intro l₁ x y l₂ hlen hQeq e he
      have hl₁ne : l₁ ≠ [] := by
        rintro rfl
        simp at hlen
      obtain ⟨l₁', u, hl₁'⟩ := List.exists_append_singleton hl₁ne
      have hlen' : l₁'.length = n := by
        rw [hl₁'] at hlen
        simp only [List.length_append, List.length_singleton] at hlen
        omega
      have hQeq' : Q = l₁' ++ u :: x :: (y :: l₂) := by
        rw [hQeq, hl₁']; simp [List.append_assoc]
      have hadjux : AdjIn Q u x := ⟨l₁', y :: l₂, hQeq'⟩
      have hadjxy : AdjIn Q x y := ⟨l₁' ++ [u], l₂, by
        rw [hQeq, hl₁']⟩
      set e₁ : Dart GH := ⟨(u, x), (hGHadj u x).mpr
        (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl hadjux)))))⟩ with he₁def
      obtain ⟨k, hk⟩ := ih l₁' u x (y :: l₂) hlen' hQeq' e₁ rfl
      refine ⟨k + 1, ?_⟩
      have hstep : φ e₁ = e := by
        rw [hφstep]
        apply hrot2 x u y (edgeFlip GH e₁) e
          (hneighQ x u y hadjux hadjxy)
        · exact AdjIn.pred_ne_succ hQnodup hadjux hadjxy
        · have h1 : (edgeFlip GH e₁).1 = (e₁.1.2, e₁.1.1) := rfl
          rw [h1]
        · exact he
      rw [pow_succ', Equiv.Perm.mul_apply, hk, hstep]
  -- Entry: the dart `(w4, v)` is on the face, closing the trace.
  have hE_w4v : ∀ e : Dart GH, e.1 = (w4, v) → ∃ k : ℕ, (φ ^ k) d0 = e := by
    intro e he
    obtain ⟨l₁, l₂, hdec⟩ := hp4
    have hp4c : AdjIn Q p4 w4 := ⟨l₁, l₂, hdec⟩
    set e₁ : Dart GH := ⟨(p4, w4), (hGHadj p4 w4).mpr
      (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl hp4c)))))⟩ with he₁def
    obtain ⟨k, hk⟩ := hsegAQ l₁.length l₁ p4 w4 l₂ rfl hdec e₁ rfl
    refine ⟨k + 1, ?_⟩
    have hstep : φ e₁ = e := by
      rw [hφstep]
      apply hrot2 w4 p4 v (edgeFlip GH e₁) e
      · rw [Finset.pair_comm]; exact hneighw4
      · intro hh; rw [hh] at hp4c; exact hQv hp4c.mem_left
      · have h1 : (edgeFlip GH e₁).1 = (e₁.1.2, e₁.1.1) := rfl
        rw [h1]
      · exact he
    rw [pow_succ', Equiv.Perm.mul_apply, hk, hstep]
  -- Every dart of `H` lies on the single face of `d0`.
  have htrace : ∀ d : Dart GH, Equiv.Perm.SameCycle φ d0 d := by
    intro d
    have hd : EH d.1.1 d.1.2 := (hGHadj d.1.1 d.1.2).mp d.2
    rcases hd with ⟨h1, h2⟩ | ⟨h1, h2⟩ | h | h | h | h
    · rcases h2 with h2 | h2 | h2 | h2
      · have hdd : d = d0 := Subtype.ext (Prod.ext h1 h2)
        exact ⟨0, by simp [hdd]⟩
      · obtain ⟨k, hk⟩ := hE_vw2 d (Prod.ext h1 h2)
        exact ⟨(k : ℤ), by rw [zpow_natCast]; exact hk⟩
      · obtain ⟨k, hk⟩ := hE_vw3 d (Prod.ext h1 h2)
        exact ⟨(k : ℤ), by rw [zpow_natCast]; exact hk⟩
      · obtain ⟨k, hk⟩ := hE_vw4 d (Prod.ext h1 h2)
        exact ⟨(k : ℤ), by rw [zpow_natCast]; exact hk⟩
    · rcases h2 with h2 | h2 | h2 | h2
      · obtain ⟨k, hk⟩ := hE_w1v d (Prod.ext h2 h1)
        exact ⟨(k : ℤ), by rw [zpow_natCast]; exact hk⟩
      · obtain ⟨k, hk⟩ := hE_w2v d (Prod.ext h2 h1)
        exact ⟨(k : ℤ), by rw [zpow_natCast]; exact hk⟩
      · obtain ⟨k, hk⟩ := hE_w3v d (Prod.ext h2 h1)
        exact ⟨(k : ℤ), by rw [zpow_natCast]; exact hk⟩
      · obtain ⟨k, hk⟩ := hE_w4v d (Prod.ext h2 h1)
        exact ⟨(k : ℤ), by rw [zpow_natCast]; exact hk⟩
    · obtain ⟨l₁, l₂, hdec⟩ := h
      obtain ⟨k, hk⟩ := hsegA l₁.length l₁ d.1.1 d.1.2 l₂ rfl hdec d rfl
      exact ⟨(k : ℤ), by rw [zpow_natCast]; exact hk⟩
    · obtain ⟨l₁, l₂, hdec⟩ := h
      obtain ⟨k, hk⟩ := hsegB l₂.length l₁ d.1.1 d.1.2 l₂ rfl hdec d rfl
      exact ⟨(k : ℤ), by rw [zpow_natCast]; exact hk⟩
    · obtain ⟨l₁, l₂, hdec⟩ := h
      obtain ⟨k, hk⟩ := hsegAQ l₁.length l₁ d.1.1 d.1.2 l₂ rfl hdec d rfl
      exact ⟨(k : ℤ), by rw [zpow_natCast]; exact hk⟩
    · obtain ⟨l₁, l₂, hdec⟩ := h
      obtain ⟨k, hk⟩ := hsegBQ l₂.length l₁ d.1.1 d.1.2 l₂ rfl hdec d rfl
      exact ⟨(k : ℤ), by rw [zpow_natCast]; exact hk⟩
  -- Hence `H` has exactly one face, and `χ*(H) = 0 ≠ 2 = 2·C*(H)`.
  have hface : faceCount RH = 1 := by
    have hclass0 : cycleClass φ d0 = Finset.univ := by
      ext d
      rw [mem_cycleClass]
      exact ⟨fun _ => Finset.mem_univ d, fun _ => htrace d⟩
    have himg2 : (Finset.univ.image (cycleClass φ)) = {Finset.univ} := by
      ext C
      constructor
      · intro hC
        obtain ⟨d, -, hdC⟩ := Finset.mem_image.mp hC
        rw [Finset.mem_singleton, ← hdC]
        exact (cycleClass_eq_of_sameCycle (htrace d)).symm.trans hclass0
      · intro hC
        rw [Finset.mem_singleton] at hC
        exact Finset.mem_image.mpr ⟨d0, Finset.mem_univ d0, by
          rw [hC]; exact hclass0⟩
    show (facePerm RH).cycleType.card = 1
    rw [cycleType_card_eq_bigClassCount, ← hφdef]
    unfold bigClassCount
    have hbig : 2 ≤ (Finset.univ : Finset (Dart GH)).card := by
      rw [Finset.card_univ, hdart]; omega
    rw [himg2, Finset.filter_singleton, if_pos hbig, Finset.card_singleton]
  have hchi : chiStar RH = 0 := by
    unfold chiStar
    rw [hstar, hdart, hface]
    push_cast
    omega
  have hfin2 : chiStar RH = 2 * compStar GH := hplanH
  rw [hchi, hcompStar] at hfin2
  norm_num at hfin2
universe uB
namespace SPHYSBridge

open Classical
variable {V : Type uB} [Fintype V] [DecidableEq V] {G : FinGraph V}

/-- The dual hypermap of a rotation system: its faces are the vertices of `G`. -/
def toHyp (R : RotSys G) : FourColor.Hypermap (Dart G) where
  edge := edgeFlip G
  node := (facePerm R).symm
  face := R.rot
  edgeK x := by
    show (facePerm R).symm (R.rot (edgeFlip G x)) = x
    exact (facePerm R).symm_apply_apply x

theorem rot_pow_apply_succ (R : RotSys G) (n : ℕ) (d : Dart G) :
    (R.rot ^ (n + 1)) d = R.rot ((R.rot ^ n) d) := by
  rw [pow_succ', Equiv.Perm.mul_apply]

theorem rot_connect_tail (R : RotSys G) {x y : Dart G}
    (h : Relation.ReflTransGen (fun a b : Dart G => R.rot a = b) x y) : y.1.1 = x.1.1 := by
  induction h with
  | refl => rfl
  | tail _ hab ih => rw [← hab, R.rot_tail, ih]

theorem rot_pow_connect (R : RotSys G) (n : ℕ) (d : Dart G) :
    Relation.ReflTransGen (fun a b : Dart G => R.rot a = b) d ((R.rot ^ n) d) := by
  induction n with
  | zero => exact Relation.ReflTransGen.refl
  | succ n ih => exact ih.tail (rot_pow_apply_succ R n d).symm

theorem rot_connect_of_tail (R : RotSys G) {x y : Dart G} (h : x.1.1 = y.1.1) :
    Relation.ReflTransGen (fun a b : Dart G => R.rot a = b) x y := by
  obtain ⟨n, hn⟩ := R.rot_cycles x y h
  rw [← hn]
  exact rot_pow_connect R n x

theorem toHyp_bridgeless (R : RotSys G) : (toHyp R).Bridgeless := by
  rintro ⟨x, hx⟩
  have h1 : ((toHyp R).edge x).1.1 = x.1.1 := rot_connect_tail R hx
  have h2 : ((toHyp R).edge x).1.1 = x.1.2 := rfl
  have h3 := x.2
  rw [← h2, h1] at h3
  exact G.irrefl _ h3

/-- The number of classes of a relation, as a finset count. -/
theorem nComp_univ_eq (e : Dart G → Dart G → Prop) :
    FourColor.nComp e Set.univ = (Finset.univ.image (FourColor.comp e)).card := by
  unfold FourColor.nComp
  rw [← Set.ncard_coe_finset]
  congr 1
  ext S
  simp

/-- Edge orbits have at most two darts. -/
theorem card_le_two_mul_fcard_edge (R : RotSys G) :
    Fintype.card (Dart G) ≤ 2 * FourColor.fcard (toHyp R).edge Set.univ := by
  unfold FourColor.fcard
  rw [nComp_univ_eq, ← Finset.card_univ]
  apply Finset.card_le_mul_card_image
  intro S hS
  obtain ⟨x0, -, rfl⟩ := Finset.mem_image.mp hS
  calc (Finset.univ.filter (fun a => FourColor.comp (FourColor.frel (toHyp R).edge) a =
          FourColor.comp (FourColor.frel (toHyp R).edge) x0)).card
      ≤ ({x0, edgeFlip G x0} : Finset (Dart G)).card := by
        apply Finset.card_le_card
        intro a ha
        rw [Finset.mem_filter] at ha
        have hmem : a ∈ FourColor.comp (FourColor.frel (toHyp R).edge) x0 := by
          rw [← ha.2]; exact Relation.ReflTransGen.refl
        have key : ∀ y, Relation.ReflTransGen (FourColor.frel (toHyp R).edge) x0 y →
            y = x0 ∨ y = edgeFlip G x0 := by
          intro y hy
          induction hy with
          | refl => exact Or.inl rfl
          | tail _ hbc ih =>
            rcases ih with rfl | rfl
            · exact Or.inr hbc.symm
            · left; rw [← hbc]; exact Subtype.ext rfl
        rcases key a hmem with rfl | rfl <;> simp
    _ ≤ 2 := Finset.card_le_two

/-- Face orbits are the rotation cycles: at least one per vertex with an edge. -/
theorem starCount_le_fcard_face (R : RotSys G) :
    starCount G ≤ FourColor.fcard (toHyp R).face Set.univ := by
  unfold FourColor.fcard
  rw [nComp_univ_eq, starCount]
  let f : V → Set (Dart G) := fun v =>
    if h : ∃ w, G.Adj v w then
      FourColor.comp (FourColor.frel (toHyp R).face) ⟨(v, h.choose), h.choose_spec⟩
    else ∅
  have hf : ∀ v (h : ∃ w, G.Adj v w), f v =
      FourColor.comp (FourColor.frel (toHyp R).face) ⟨(v, h.choose), h.choose_spec⟩ :=
    fun v h => dif_pos h
  apply Finset.card_le_card_of_injOn f
  · intro v hv
    have hv' : ∃ w, G.Adj v w := by
      have := (Finset.mem_filter.mp hv).2
      push_neg at this
      exact this
    rw [Finset.mem_coe, hf v hv']
    exact Finset.mem_image_of_mem _ (Finset.mem_univ _)
  · intro v1 hv1 v2 hv2 heq
    have h1 : ∃ w, G.Adj v1 w := by
      have := (Finset.mem_filter.mp hv1).2; push_neg at this; exact this
    have h2 : ∃ w, G.Adj v2 w := by
      have := (Finset.mem_filter.mp hv2).2; push_neg at this; exact this
    simp only [hf v1 h1, hf v2 h2] at heq
    have hmem : (⟨(v2, h2.choose), h2.choose_spec⟩ : Dart G) ∈
        FourColor.comp (FourColor.frel (toHyp R).face) ⟨(v1, h1.choose), h1.choose_spec⟩ := by
      rw [heq]; exact Relation.ReflTransGen.refl
    exact (rot_connect_tail R hmem).symm

/-- Node orbits are the cycles of the face permutation. -/
theorem faceCount_le_fcard_node (R : RotSys G) :
    faceCount R ≤ FourColor.fcard (toHyp R).node Set.univ := by
  unfold FourColor.fcard
  rw [nComp_univ_eq, faceCount, Equiv.Perm.cycleType_def, Multiset.card_map]
  change (facePerm R).cycleFactorsFinset.card ≤ _
  let σ := facePerm R
  let f : Equiv.Perm (Dart G) → Set (Dart G) := fun c =>
    if h : c.support.Nonempty then FourColor.comp (FourColor.frel (toHyp R).node) h.choose
    else ∅
  have hne : ∀ c ∈ σ.cycleFactorsFinset, c.support.Nonempty := fun c hc =>
    (Equiv.Perm.mem_cycleFactorsFinset_iff.mp hc).1.nonempty_support
  have hf : ∀ c (h : c.support.Nonempty), f c =
      FourColor.comp (FourColor.frel (toHyp R).node) h.choose := fun c h => dif_pos h
  apply Finset.card_le_card_of_injOn f
  · intro c hc
    rw [Finset.mem_coe, hf c (hne c hc)]
    exact Finset.mem_image_of_mem _ (Finset.mem_univ _)
  · intro c1 hc1 c2 hc2 heq
    have n1 := hne c1 hc1
    have n2 := hne c2 hc2
    simp only [hf c1 n1, hf c2 n2] at heq
    have hmem : n2.choose ∈ FourColor.comp (FourColor.frel (toHyp R).node) n1.choose := by
      rw [heq]; exact Relation.ReflTransGen.refl
    have hsc : σ.SameCycle n1.choose n2.choose := by
      have key : ∀ y, Relation.ReflTransGen (FourColor.frel (toHyp R).node) n1.choose y →
          σ.SameCycle n1.choose y := by
        intro y hy
        induction hy with
        | refl => exact Equiv.Perm.SameCycle.refl _ _
        | tail _ hbc ih =>
          refine ih.trans ?_
          apply Equiv.Perm.sameCycle_inv.mp
          exact ⟨1, by rw [zpow_one]; exact hbc⟩
      exact key _ hmem
    rw [Equiv.Perm.cycle_is_cycleOf n1.choose_spec hc1,
      Equiv.Perm.cycle_is_cycleOf n2.choose_spec hc2]
    exact hsc.cycleOf_eq

theorem rot_connect_glink (R : RotSys G) {x y : Dart G}
    (h : Relation.ReflTransGen (fun a b : Dart G => R.rot a = b) x y) :
    FourColor.connect (toHyp R).glink x y := by
  induction h with
  | refl => exact Relation.ReflTransGen.refl
  | tail _ hab ih => exact Relation.ReflTransGen.tail ih (Or.inr (Or.inr hab))

/-- A walk in `G` lifts to a `glink` walk between any darts at its ends. -/
theorem reach_glink_connect (R : RotSys G) {a b : V} (h : VReach G a b) :
    ∀ x y : Dart G, x.1.1 = a → y.1.1 = b → FourColor.connect (toHyp R).glink x y := by
  induction h with
  | refl =>
    intro x y hx hy
    exact rot_connect_glink R (rot_connect_of_tail R (hx.trans hy.symm))
  | step _ hadj ih =>
    intro x y hx hy
    let d : Dart G := ⟨(_, _), hadj⟩
    have h1 := ih x d hx rfl
    have h2 : FourColor.connect (toHyp R).glink d (edgeFlip G d) :=
      Relation.ReflTransGen.single (Or.inl rfl)
    have h3 : FourColor.connect (toHyp R).glink (edgeFlip G d) y :=
      rot_connect_glink R (rot_connect_of_tail R (by rw [hy]; rfl))
    exact (h1.trans h2).trans h3

theorem reach_of_iso {v y : V} (hv : ∀ w, ¬ G.Adj v w) (h : VReach G v y) : y = v := by
  induction h with
  | refl => rfl
  | step _ hadj ih => subst ih; exact absurd hadj (hv _)

/-- Dart components number at most the vertex components that carry an edge. -/
theorem nComp_glink_le (R : RotSys G) :
    (FourColor.nComp (toHyp R).glink Set.univ : ℤ) ≤ compStar G := by
  rw [nComp_univ_eq, compStar, vertexCompCount, isoCount]
  set iso := Finset.univ.filter (fun v : V => ∀ w, ¬ G.Adj v w) with hiso
  set nis := Finset.univ.filter (fun v : V => ¬ ∀ w, ¬ G.Adj v w) with hnis
  -- the image of all vertices splits into edge-carrying and isolated classes
  have hsplit : Finset.univ.image (compClassV G) =
      nis.image (compClassV G) ∪ iso.image (compClassV G) := by
    ext S
    simp only [Finset.mem_image, Finset.mem_union, Finset.mem_univ, true_and, hiso, hnis,
      Finset.mem_filter]
    constructor
    · rintro ⟨v, rfl⟩
      by_cases hv : ∀ w, ¬ G.Adj v w
      · exact Or.inr ⟨v, hv, rfl⟩
      · exact Or.inl ⟨v, hv, rfl⟩
    · rintro (⟨v, -, rfl⟩ | ⟨v, -, rfl⟩) <;> exact ⟨v, rfl⟩
  have hdisj : Disjoint (nis.image (compClassV G)) (iso.image (compClassV G)) := by
    rw [Finset.disjoint_left]
    intro S hS1 hS2
    obtain ⟨w, hw, rfl⟩ := Finset.mem_image.mp hS1
    obtain ⟨v, hv, hvw⟩ := Finset.mem_image.mp hS2
    have hw' := (Finset.mem_filter.mp hw).2
    have hv' := (Finset.mem_filter.mp hv).2
    have : w ∈ compClassV G v := by rw [hvw]; exact mem_compClassV.mpr (VReach.refl _)
    have hwv := reach_of_iso hv' (mem_compClassV.mp this)
    exact hw' (hwv ▸ hv')
  have hisoCard : (iso.image (compClassV G)).card = iso.card := by
    apply Finset.card_image_of_injOn
    intro v1 hv1 v2 hv2 heq
    have hv1' := (Finset.mem_filter.mp hv1).2
    have : v2 ∈ compClassV G v1 := by
      rw [heq]; exact mem_compClassV.mpr (VReach.refl _)
    exact (reach_of_iso hv1' (mem_compClassV.mp this)).symm
  have hcard : (Finset.univ.image (compClassV G)).card =
      (nis.image (compClassV G)).card + iso.card := by
    rw [hsplit, (Finset.card_union_eq_card_add_card).2 hdisj, hisoCard]
  -- dart components inject into the edge-carrying vertex classes
  have hinj : (Finset.univ.image (FourColor.comp (toHyp R).glink)).card ≤
      (nis.image (compClassV G)).card := by
    let f : Set (Dart G) → Finset V := fun S =>
      if h : S.Nonempty then compClassV G h.choose.1.1 else ∅
    have hf : ∀ S (h : S.Nonempty), f S = compClassV G h.choose.1.1 := fun S h => dif_pos h
    have hsym := (toHyp R).glinkC
    have hne : ∀ x : Dart G, (FourColor.comp (toHyp R).glink x).Nonempty :=
      fun x => ⟨x, Relation.ReflTransGen.refl⟩
    apply Finset.card_le_card_of_injOn f
    · intro S hS
      obtain ⟨x, -, rfl⟩ := Finset.mem_image.mp hS
      rw [Finset.mem_coe, hf _ (hne x)]
      apply Finset.mem_image_of_mem
      rw [hnis, Finset.mem_filter]
      refine ⟨Finset.mem_univ _, ?_⟩
      intro hall
      exact hall _ (hne x).choose.2
    · intro S1 hS1 S2 hS2 heq
      obtain ⟨x1, -, rfl⟩ := Finset.mem_image.mp (Finset.mem_coe.mp hS1)
      obtain ⟨x2, -, rfl⟩ := Finset.mem_image.mp (Finset.mem_coe.mp hS2)
      simp only [hf _ (hne x1), hf _ (hne x2)] at heq
      set c1 := (hne x1).choose with hc1
      set c2 := (hne x2).choose with hc2
      have hc1m : FourColor.connect (toHyp R).glink x1 c1 := (hne x1).choose_spec
      have hc2m : FourColor.connect (toHyp R).glink x2 c2 := (hne x2).choose_spec
      have hr : VReach G c1.1.1 c2.1.1 := by
        have : c2.1.1 ∈ compClassV G c1.1.1 := by
          rw [heq]; exact mem_compClassV.mpr (VReach.refl _)
        exact mem_compClassV.mp this
      have hcc : FourColor.connect (toHyp R).glink c1 c2 :=
        reach_glink_connect R hr c1 c2 rfl rfl
      have hx : FourColor.connect (toHyp R).glink x1 x2 :=
        (hc1m.trans hcc).trans (hsym _ _ hc2m)
      exact (FourColor.comp_eq_iff hsym).mpr hx
  have hnisCard : iso.card ≤ (Finset.univ.image (compClassV G)).card := by omega
  push_cast
  omega

theorem toHyp_planar (R : RotSys G) (hp : IsPlanarR R) : (toHyp R).Planar := by
  have hA := card_le_two_mul_fcard_edge R
  have hB := starCount_le_fcard_face R
  have hC := faceCount_le_fcard_node R
  have hD := nComp_glink_le R
  unfold IsPlanarR chiStar at hp
  unfold FourColor.Hypermap.Planar FourColor.Hypermap.genus FourColor.Hypermap.eulerLhs
    FourColor.Hypermap.eulerRhs
  have hle : 2 * FourColor.nComp (toHyp R).glink Set.univ + Fintype.card (Dart G) ≤
      FourColor.fcard (toHyp R).edge Set.univ +
        (FourColor.fcard (toHyp R).node Set.univ + FourColor.fcard (toHyp R).face Set.univ) := by
    omega
  omega

theorem toHyp_planarBridgeless (R : RotSys G) (hp : IsPlanarR R) :
    (toHyp R).PlanarBridgeless :=
  ⟨toHyp_planar R hp, toHyp_bridgeless R⟩

def colFin : FourColor.Color → Fin 4
  | .Color0 => 0
  | .Color1 => 1
  | .Color2 => 2
  | .Color3 => 3

theorem colFin_inj : Function.Injective colFin := by
  intro a b h
  cases a <;> cases b <;> first | rfl | exact absurd h (by decide)

theorem coloring_rot_pow (R : RotSys G) {k : Dart G → FourColor.Color}
    (hk : ∀ x, k (R.rot x) = k x) (n : ℕ) (d : Dart G) : k ((R.rot ^ n) d) = k d := by
  induction n with
  | zero => rfl
  | succ n ih => rw [rot_pow_apply_succ, hk, ih]

/-- A colouring of the dual hypermap is a proper vertex colouring. -/
theorem proper_of_coloring (R : RotSys G) {k : Dart G → FourColor.Color}
    (hk : (toHyp R).Coloring k) : ∃ c : V → Fin 4, Proper G 4 c := by
  have hrot : ∀ x, k (R.rot x) = k x := hk.2
  let c : V → Fin 4 := fun v =>
    if h : ∃ d : Dart G, d.1.1 = v then colFin (k h.choose) else 0
  have hc : ∀ d : Dart G, c d.1.1 = colFin (k d) := by
    intro d
    have h : ∃ d' : Dart G, d'.1.1 = d.1.1 := ⟨d, rfl⟩
    show (if h : ∃ d' : Dart G, d'.1.1 = d.1.1 then colFin (k h.choose) else 0) = _
    rw [dif_pos h]
    obtain ⟨n, hn⟩ := R.rot_cycles h.choose d h.choose_spec
    have hkn := coloring_rot_pow R hrot n h.choose
    rw [hn] at hkn
    exact congrArg colFin hkn.symm
  refine ⟨c, fun u v huv heq => ?_⟩
  let d : Dart G := ⟨(u, v), huv⟩
  have h1 : c u = colFin (k d) := hc d
  have h2 : c v = colFin (k (edgeFlip G d)) := hc (edgeFlip G d)
  rw [h1, h2] at heq
  exact hk.1 d (colFin_inj heq).symm

/-- THE BRIDGE: the hypermap Four Colour Theorem gives the record's headline. -/
theorem four_color_of_hypermap_theorem
    (h4 : ∀ (D : Type uB) [Fintype D] [DecidableEq D] (H : FourColor.Hypermap D),
      H.PlanarBridgeless → H.FourColorable)
    (R : RotSys G) (hp : IsPlanarR R) : ∃ c : V → Fin 4, Proper G 4 c := by
  obtain ⟨k, hk⟩ := h4 (Dart G) (toHyp R) (toHyp_planarBridgeless R hp)
  exact proper_of_coloring R hk
end SPHYSBridge

/-- THE FOUR COLOUR THEOREM, in the record's terms: every graph carrying a
    planar rotation system is properly 4-colourable. -/
theorem four_color_planarR_transfer {V : Type uB} [Fintype V] [DecidableEq V]
    {G : FinGraph V} (R : RotSys G) (hp : IsPlanarR R) : ∃ c : V → Fin 4, Proper G 4 c :=
  SPHYSBridge.four_color_of_hypermap_theorem
    (fun _ _ _ H hH => FourColor.four_color_hypermap H hH) R hp

/-- The record's census datum (Part VI), discharged. -/
theorem census_discharged {V : Type uB} [Fintype V] [DecidableEq V]
    {G : FinGraph V} (R : RotSys G) (hp : IsPlanarR R) :
    ∀ (S : Finset V) (v : V), v ∈ S → ∀ (c : V → Fin 4),
      ProperOn G c (S \ {v}) → (neighborsIn G S v).card = 5 →
      ((neighborsIn G S v).image c).card = 4 →
      ∃ c', ProperOn G c' (S \ {v}) ∧ ((neighborsIn G S v).image c').card ≤ 3 :=
  (census_iff_headline R hp).mpr (four_color_planarR_transfer R hp)

/-- The record's own assembly, its last premise discharged. -/
theorem four_color_of_planarR_closed {V : Type uB} [Fintype V] [DecidableEq V]
    {G : FinGraph V} (R : RotSys G) (hp : IsPlanarR R) : ∃ c, Proper G 4 c :=
  four_color_of_planarR R hp (census_discharged R hp)

/-! ## Axiom report
    Every theorem the paper cites, and the imported theorem the bridge
    carries back, depends on propext, Classical.choice and Quot.sound at
    most. -/

#print axioms tetrahedron_not_three_colorable
#print axioms tetrahedron_four_colorable
#print axioms no_five_pairwise_adjacent_regions
#print axioms no_planar_K5
#print axioms four_color_assembly
#print axioms planar_escape_of_planarR
#print axioms planar_cross
#print axioms planar_cross5
#print axioms planar_cross_paths
#print axioms five_color_theorem_of_planarR
#print axioms census_iff_headline
#print axioms planar_cycle_separation
#print axioms color_of_separating_triangle
#print axioms four_color_planarR_transfer
#print axioms census_discharged
#print axioms four_color_of_planarR_closed
#print axioms FourColor.four_color_hypermap
