/-
  Arabi_Indictment_Kernel.lean
  The kernel of "Ibn Arabi Is Wrong at His Own Core. Will You Not Reason?"
  Core Lean 4.19.0. No import, no axiom declared, no sorry, no admit, no native_decide, no unsafe.

  A faculty is a reading of a state. A reading determines when no two distinct states read alike.
  A faculty lies beyond a reading when it tells apart two states the reading reads alike.
  The Registrar lands on the line, returns every existent, and reads mirrors alike. Its structure is
  copied field for field from the author's kernel SPHYS_Existence_Is_Least_Erasure_CC.lean,
  which carries it from the author's Riemann master v3.0.47, and where existence, least
  erasure and "the registration returns the point" are proved one.

  What is proved here is proved of these objects. That reason is the Registrar, that his tier is
  distinguishing power, that the reason he names is the fetter, and that his heart is the whole
  or the pair, are identifications, graded as such in the paper; that each axis is one bit, and
  that every state exists, are premises, graded there too. The constant reading
  enters as one law; its reading belongs to a companion paper.
-/
set_option autoImplicit false
namespace ArabiIndictment

/-! ## I · The Registrar, on any carrier -/

/-- A fold: an involution. Its fixed points are the existents. -/
structure Fold (X : Type) where
  σ : X → X
  invol : ∀ x, σ (σ x) = x

/-- A registration: it lands on the line, returns every existent as itself,
    and reads a point and its mirror alike. -/
structure Registration {X : Type} (F : Fold X) where
  r : X → X
  lands : ∀ x, F.σ (r x) = r x
  fixes : ∀ x, F.σ x = x → r x = x
  forgets : ∀ x, r (F.σ x) = r x

variable {X : Type} {F : Fold X}

/-- The Registrar returns every existent as itself. -/
theorem registrar_returns_the_existent (R : Registration F) (a : X) (ha : F.σ a = a) :
    R.r a = a := R.fixes a ha

/-- Among existents nothing lies beyond the Registrar: what it reads alike is one point. -/
theorem no_beyond_among_existents (R : Registration F) (u : X → Bool) (a b : X)
    (ha : F.σ a = a) (hb : F.σ b = b) (h : R.r a = R.r b) : u a = u b := by
  have hab : a = b := (R.fixes a ha).symm.trans (h.trans (R.fixes b hb))
  rw [hab]

/-- Every beyond needs a non-existent: if a faculty tells apart two points the Registrar
    reads alike, one of the two does not exist. -/
theorem a_beyond_needs_a_nonexistent [DecidableEq X] (R : Registration F) (u : X → Bool)
    (a b : X) (h : R.r a = R.r b) (hu : u a ≠ u b) : F.σ a ≠ a ∨ F.σ b ≠ b := by
  by_cases ha : F.σ a = a
  · by_cases hb : F.σ b = b
    · exact absurd (no_beyond_among_existents R u a b ha hb h) hu
    · exact Or.inr hb
  · exact Or.inl ha

/-- In a beyond, whatever exists is reason's own: if one of the two points exists, the
    Registrar returns it as itself for both, and the other does not exist. -/
theorem the_existent_of_a_beyond_is_reasons_own (R : Registration F)
    (u : X → Bool) (a b : X) (h : R.r a = R.r b) (hu : u a ≠ u b) (ha : F.σ a = a) :
    F.σ b ≠ b ∧ R.r b = a := by
  refine ⟨?_, h.symm.trans (R.fixes a ha)⟩
  intro hb
  have hab : a = b := (R.fixes a ha).symm.trans (h.trans (R.fixes b hb))
  exact hu (by rw [hab])

/-- And off the line a beyond always exists: a point that does not exist and its mirror
    are read alike, and a faculty that names the point tells them apart. -/
theorem the_beyond_lives_off_the_line [DecidableEq X] (R : Registration F) (x : X)
    (moved : F.σ x ≠ x) : ∃ u : X → Bool, R.r x = R.r (F.σ x) ∧ u x ≠ u (F.σ x) := by
  refine ⟨fun y => decide (y = x), (R.forgets x).symm, ?_⟩
  intro h
  exact moved (of_decide_eq_true (h.symm.trans (decide_eq_true rfl)))

/-- The Registrar repeats faithfully: read twice, it returns what it returned once. -/
theorem registrar_repeats_faithfully (R : Registration F) (x : X) : R.r (R.r x) = R.r x :=
  R.fixes (R.r x) (R.lands x)

/-- A reading that fails even once to return what it returned is no Registrar. -/
theorem never_repeating_is_no_registrar (R : Registration F) : ¬ ∃ x, R.r (R.r x) ≠ R.r x :=
  fun ⟨x, hx⟩ => hx (registrar_repeats_faithfully R x)

/-! ## II · The beyond is not empty talk: a carrier where it is real -/

/-- Two coordinates and the mirror that swaps them. The existents are the diagonal. -/
abbrev Mirror := Bool × Bool

def mirrorFold : Fold Mirror := ⟨fun p => (p.2, p.1), fun _ => rfl⟩

def mirrorRegistrar : Registration mirrorFold where
  r := fun p => (p.1 && p.2, p.1 && p.2)
  lands := fun _ => rfl
  fixes := by
    intro p
    cases p with
    | mk a b =>
      cases a <;> cases b <;> intro hp <;> first | rfl | exact absurd hp (by decide)
  forgets := by
    intro p
    cases p with
    | mk a b => cases a <;> cases b <;> rfl

/-- On the mirror a beyond exists: (true, false) and (false, false) read alike,
    and the first coordinate tells them apart. -/
theorem mirror_has_a_beyond :
    ∃ u : Mirror → Bool, ∃ a b : Mirror,
      mirrorRegistrar.r a = mirrorRegistrar.r b ∧ u a ≠ u b :=
  ⟨fun p => p.1, (true, false), (false, false), rfl, by decide⟩

/-- And the point it lives on does not exist. -/
theorem mirror_beyond_is_off_the_line : mirrorFold.σ (true, false) ≠ (true, false) := by
  decide

/-! ## III · Three axes -/

/-- A state: the imprint (L1), the impression (L2), the kinetics (L3). -/
abbrev State := Bool × Bool × Bool

def Determines (R : State → State) : Prop := ∀ s₁ s₂ : State, R s₁ = R s₂ → s₁ = s₂

/-- The fetter: L1 alone, the other two axes tied down. -/
abbrev hobble : State → State := fun s => (s.1, false, false)

/-- The whole: all three axes read together. -/
abbrev whole : State → State := fun s => s

def Beyond (R : State → State) (u : State → Bool) : Prop :=
  ∃ s₁ s₂ : State, R s₁ = R s₂ ∧ u s₁ ≠ u s₂

theorem hobble_does_not_determine : ¬ Determines hobble := by
  intro h
  exact (by decide : ((false, false, false) : State) ≠ (false, true, false))
    (h (false, false, false) (false, true, false) rfl)

theorem L2_alone_does_not_determine : ¬ Determines (fun s : State => (false, s.2.1, false)) := by
  intro h
  exact (by decide : ((false, false, false) : State) ≠ (true, false, false))
    (h (false, false, false) (true, false, false) rfl)

theorem L3_alone_does_not_determine : ¬ Determines (fun s : State => (false, false, s.2.2)) := by
  intro h
  exact (by decide : ((false, false, false) : State) ≠ (true, false, false))
    (h (false, false, false) (true, false, false) rfl)

/-- Behind the fetter there is a beyond: the impression axis sees what the fetter misses. -/
theorem beyond_the_hobble : Beyond hobble (fun s : State => s.2.1) :=
  ⟨(false, false, false), (false, true, false), rfl, by decide⟩

theorem whole_determines : Determines whole := fun _ _ h => h

/-- Nothing lies beyond the whole. -/
theorem no_beyond_whole (u : State → Bool) : ¬ Beyond whole u := by
  rintro ⟨s₁, s₂, h, hu⟩
  have h' : s₁ = s₂ := h
  exact hu (by rw [h'])

/-- A constant reading says one thing of every state and determines nothing. -/
theorem tautology_determines_nothing (c : State) : ¬ Determines (fun _ : State => c) := by
  intro h
  exact (by decide : ((false, false, false) : State) ≠ (true, true, true))
    (h (false, false, false) (true, true, true) rfl)

theorem drop_L1_leaves_a_twin : ¬ Determines (fun s : State => (false, s.2.1, s.2.2)) := by
  intro h
  exact (by decide : ((false, false, false) : State) ≠ (true, false, false))
    (h (false, false, false) (true, false, false) rfl)

theorem drop_L2_leaves_a_twin : ¬ Determines (fun s : State => (s.1, false, s.2.2)) := by
  intro h
  exact (by decide : ((false, false, false) : State) ≠ (false, true, false))
    (h (false, false, false) (false, true, false) rfl)

theorem drop_L3_leaves_a_twin : ¬ Determines (fun s : State => (s.1, s.2.1, false)) := by
  intro h
  exact (by decide : ((false, false, false) : State) ≠ (false, false, true))
    (h (false, false, false) (false, false, true) rfl)

/-- His thesis: a faculty above whole reason, or whole reason failing to determine. -/
def HisThesis : Prop := (∃ u : State → Bool, Beyond whole u) ∨ ¬ Determines whole

theorem his_thesis_is_false : ¬ HisThesis := by
  rintro (⟨u, hu⟩ | h)
  · exact no_beyond_whole u hu
  · exact h whole_determines

/-- All he said of reason as binding is true of the fetter and false of the whole. -/
theorem true_of_the_amputee_false_of_the_whole :
    (¬ Determines hobble) ∧ (∃ u : State → Bool, Beyond hobble u) ∧
    Determines whole ∧ (∀ u : State → Bool, ¬ Beyond whole u) :=
  ⟨hobble_does_not_determine, ⟨fun s => s.2.1, beyond_the_hobble⟩,
   whole_determines, fun u => no_beyond_whole u⟩

/-- The capstone of the core rejection, as stated in the author's earlier kernel. -/
theorem the_core_thesis_is_rejected :
    ¬ HisThesis ∧
    (¬ Determines hobble) ∧ Determines whole ∧
    (∃ u : State → Bool, Beyond hobble u) ∧ (∀ u : State → Bool, ¬ Beyond whole u) ∧
    (∀ c : State, ¬ Determines (fun _ : State => c)) ∧
    (¬ Determines (fun s : State => (false, s.2.1, s.2.2))) ∧
    (¬ Determines (fun s : State => (s.1, false, s.2.2))) ∧
    (¬ Determines (fun s : State => (s.1, s.2.1, false))) :=
  ⟨his_thesis_is_false,
   hobble_does_not_determine, whole_determines,
   ⟨fun s => s.2.1, beyond_the_hobble⟩, fun u => no_beyond_whole u,
   fun c => tautology_determines_nothing c,
   drop_L1_leaves_a_twin, drop_L2_leaves_a_twin, drop_L3_leaves_a_twin⟩

/-! ## IV · The whole is the Registrar; the fetter is not -/

def stillFold : Fold State := ⟨fun s => s, fun _ => rfl⟩

def wholeRegistrar : Registration stillFold :=
  ⟨whole, fun _ => rfl, fun _ _ => rfl, fun _ => rfl⟩

theorem whole_is_the_registrar : wholeRegistrar.r = whole := rfl

/-- The fetter is no Registrar: it fails to return an existent as itself. -/
theorem hobble_is_no_registrar : ¬ ∃ R : Registration stillFold, R.r = hobble := by
  rintro ⟨R, hR⟩
  have h := R.fixes (false, true, false) rfl
  rw [hR] at h
  exact absurd h (by decide)

/-- Every Registrar on the states is the whole, point by point. -/
theorem every_registrar_is_whole (R : Registration stillFold) (s : State) :
    R.r s = whole s := R.fixes s rfl

/-- The whole is a Registrar on a fold of the states exactly when the fold moves no state:
    reason is the whole exactly where every state exists. -/
theorem the_whole_is_a_registrar_exactly_where_every_state_exists (F : Fold State) :
    (∃ R : Registration F, R.r = whole) ↔ ∀ x, F.σ x = x := by
  constructor
  · rintro ⟨R, hR⟩ x
    have h := R.lands x
    rw [hR] at h
    exact h
  · intro h
    exact ⟨⟨whole, fun x => h x, fun _ _ => rfl, fun x => h x⟩, rfl⟩

/-- The pair, two axes read and the third tied down, is no Registrar on any fold. -/
theorem the_pair_is_no_registrar_on_any_fold (F : Fold State) :
    ¬ ∃ R : Registration F, R.r = (fun s : State => (s.1, s.2.1, false)) := by
  rintro ⟨R, hR⟩
  have l0 : F.σ (false, false, false) = (false, false, false) := by
    have h := R.lands (false, false, false); rw [hR] at h; exact h
  have fg := R.forgets (false, false, true)
  rw [hR] at fg
  rcases hq : F.σ (false, false, true) with ⟨a, b, c⟩
  rw [hq] at fg
  cases a <;> cases b <;> cases c
  · have h2 := F.invol (false, false, true)
    rw [hq, l0] at h2
    exact absurd h2 (by decide)
  · have h3 := R.fixes (false, false, true) hq
    rw [hR] at h3
    exact absurd h3 (by decide)
  all_goals exact absurd fg (by decide)

/-- The four states that keep the imprint false. -/
theorem imprint_false_cases (y : State) (h : y.1 = false) :
    y = (false, false, false) ∨ y = (false, false, true) ∨
    y = (false, true, false) ∨ y = (false, true, true) := by
  rcases y with ⟨a, b, c⟩
  cases a
  · cases b <;> cases c
    · exact Or.inl rfl
    · exact Or.inr (Or.inl rfl)
    · exact Or.inr (Or.inr (Or.inl rfl))
    · exact Or.inr (Or.inr (Or.inr rfl))
  · exact Bool.noConfusion h

/-- The fetter is no Registrar on any fold of the states: whatever fold is taken,
    the fetter is never reason. -/
theorem the_fetter_is_no_registrar_on_any_fold (F : Fold State) :
    ¬ ∃ R : Registration F, R.r = hobble := by
  rintro ⟨R, hR⟩
  have l0 : F.σ (false, false, false) = (false, false, false) := by
    have h := R.lands (false, false, false); rw [hR] at h; exact h
  have keep : ∀ x : State, (F.σ x).1 = x.1 := by
    intro x
    have h := R.forgets x
    rw [hR] at h
    have h' := congrArg Prod.fst h
    exact h'
  have nofix : ∀ x : State, F.σ x = x → x = hobble x := by
    intro x hx
    have h := R.fixes x hx
    rw [hR] at h
    exact h.symm
  -- each of the three points is sent to one of the other two
  have send : ∀ x : State, x.1 = false → x ≠ (false, false, false) → x ≠ hobble x →
      F.σ x ≠ (false, false, false) ∧ F.σ x ≠ x ∧ (F.σ x).1 = false := by
    intro x h1 h0 hh
    refine ⟨?_, fun hx => hh (nofix x hx), (keep x).trans h1⟩
    intro hz
    have h := F.invol x
    rw [hz, l0] at h
    exact h0 h.symm
  have s1 := send (false, false, true) rfl (by decide) (by decide)
  have s2 := send (false, true, false) rfl (by decide) (by decide)
  have s3 := send (false, true, true) rfl (by decide) (by decide)
  have i1 := F.invol (false, false, true)
  have i2 := F.invol (false, true, false)
  have i3 := F.invol (false, true, true)
  rcases imprint_false_cases _ s1.2.2 with e1 | e1 | e1 | e1
  · exact s1.1 e1
  · exact s1.2.1 e1
  · -- σ(0,0,1) = (0,1,0), so σ(0,1,0) = (0,0,1)
    rw [e1] at i1
    rcases imprint_false_cases _ s3.2.2 with e3 | e3 | e3 | e3
    · exact s3.1 e3
    · rw [e3, e1] at i3
      exact absurd i3 (by decide)
    · rw [e3, i1] at i3
      exact absurd i3 (by decide)
    · exact s3.2.1 e3
  · -- σ(0,0,1) = (0,1,1), so σ(0,1,1) = (0,0,1)
    rw [e1] at i1
    rcases imprint_false_cases _ s2.2.2 with e2 | e2 | e2 | e2
    · exact s2.1 e2
    · rw [e2, e1] at i2
      exact absurd i2 (by decide)
    · exact s2.2.1 e2
    · rw [e2, i1] at i2
      exact absurd i2 (by decide)

/-- On any carrier of three axes, any fold: a reading that keeps the first axis and ties the
    other two down to fixed values registers only a world in which every existent already
    carries those values. Where anything else is impressed or done, the fetter is no Registrar. -/
theorem the_fetter_registers_only_a_tied_world {A B C : Type} (b0 : B) (c0 : C)
    (G : Fold (A × B × C)) (R : Registration G) (hR : ∀ s, R.r s = (s.1, b0, c0)) :
    ∀ a, G.σ a = a → a.2 = (b0, c0) := by
  intro a ha
  have h1 : R.r a = a := R.fixes a ha
  rw [hR a] at h1
  have h2 := congrArg Prod.snd h1
  exact h2.symm

/-- The fetter cannot be undone: nothing read behind it recovers the state. -/
theorem the_fetter_is_not_undone : ¬ ∃ g : State → State, ∀ s, g (hobble s) = s := by
  rintro ⟨g, hg⟩
  have : ((false, true, false) : State) = (false, false, false) :=
    (hg (false, true, false)).symm.trans (hg (false, false, false))
  exact absurd this (by decide)

/-- A faculty that reads behind the fetter sees no more than the fetter. -/
theorem behind_the_fetter_no_beyond (g : State → Bool) (s t : State)
    (h : hobble s = hobble t) : g (hobble s) = g (hobble t) := by rw [h]

/-- No third seat: every faculty tells apart nothing the Registrar reads alike, and whatever
    is read behind the fetter sees no more than the fetter sees. -/
theorem no_third_seat (u : State → Bool) :
    (∀ s t, wholeRegistrar.r s = wholeRegistrar.r t → u s = u t) ∧
    (∀ g : State → Bool, ∀ s t, hobble s = hobble t → g (hobble s) = g (hobble t)) :=
  ⟨fun s t h => by rw [show s = t from h], behind_the_fetter_no_beyond⟩

/-- Whatever a faculty reads, the whole has already read: it is a function of the whole. -/
theorem every_faculty_reads_through_the_whole (u : State → Bool) :
    ∃ g : State → Bool, ∀ s, u s = g (whole s) := ⟨u, fun _ => rfl⟩

/-! ## V · A fourth axis, and any count -/

/-- A reading of a state of `n` axes that keeps the axes `keep` marks and ties the rest down. -/
def keepAxes {n : Nat} (keep : Fin n → Bool) (s : Fin n → Bool) : Fin n → Bool :=
  fun i => keep i && s i

/-- For any count of axes, a reading that drops one axis leaves a twin, and the dropped axis
    tells the twins apart. States are compared axis by axis. -/
theorem fewer_than_all_axes_leave_a_twin {n : Nat} (keep : Fin n → Bool) (j : Fin n)
    (hj : keep j = false) :
    ∃ a b : Fin n → Bool, (∀ i, keepAxes keep a i = keepAxes keep b i) ∧ a j ≠ b j := by
  refine ⟨fun _ => false, fun i => decide (i = j), ?_, ?_⟩
  · intro i
    show (keep i && false) = (keep i && decide (i = j))
    by_cases h : i = j
    · rw [h, hj]
      rfl
    · rw [decide_eq_false h]
  · show false ≠ decide (j = j)
    rw [decide_eq_true rfl]
    exact Bool.noConfusion

/-- For any count of axes, what the reading that keeps them all reads alike agrees axis by axis: keeping is reading, by definition. -/
theorem all_the_axes_lock {n : Nat} (a b : Fin n → Bool)
    (h : ∀ i, keepAxes (fun _ => true) a i = keepAxes (fun _ => true) b i) : ∀ i, a i = b i :=
  fun i => h i

/-! ### The fourth axis -/

abbrev State4 := State × Bool

def stillFold4 : Fold State4 := ⟨fun p => p, fun _ => rfl⟩

/-- Read three of four axes and you are fettered again: no Registrar reads so. -/
theorem the_three_of_four_is_no_registrar :
    ¬ ∃ R : Registration stillFold4, ∀ p, R.r p = (p.1, false) := by
  rintro ⟨R, hR⟩
  have h := R.fixes (((false, false, false), true) : State4) rfl
  rw [hR] at h
  exact absurd h (by decide)

/-- The whole of four, and the beyond, in the same shape as on three axes. -/
abbrev whole4 : State4 → State4 := fun p => p

def Beyond4 (R : State4 → State4) (u : State4 → Bool) : Prop :=
  ∃ p₁ p₂ : State4, R p₁ = R p₂ ∧ u p₁ ≠ u p₂

/-- And the whole of four has no beyond either. -/
theorem no_beyond_whole4 (u : State4 → Bool) : ¬ Beyond4 whole4 u := by
  rintro ⟨p₁, p₂, h, hu⟩
  have h' : p₁ = p₂ := h
  exact hu (by rw [h'])

/-! ## VI · Perplexity is the fetter's twin; clarity is the whole -/

theorem perplexity_is_the_fetters_twin : ∃ s t : State, s ≠ t ∧ hobble s = hobble t :=
  ⟨(false, false, false), (false, true, false), by decide, rfl⟩

theorem clarity_at_the_whole (s t : State) (h : s ≠ t) : whole s ≠ whole t := h

/-! ## VII · The pair is the triad's shadow -/

/-- The pair is read from the triad. -/
theorem the_pair_is_read_from_the_triad :
    ∃ f : State → State, ∀ s, (s.1, s.2.1, false) = f (whole s) :=
  ⟨fun s => (s.1, s.2.1, false), fun _ => rfl⟩

/-- The triad is not read from the pair. -/
theorem the_triad_is_not_read_from_the_pair :
    ¬ ∃ g : State → State, ∀ s, g (s.1, s.2.1, false) = whole s := by
  rintro ⟨g, hg⟩
  have : ((false, false, true) : State) = (false, false, false) :=
    (hg (false, false, true)).symm.trans (hg (false, false, false))
  exact absurd this (by decide)

/-! ## VIII · The whole repeats in toto -/

theorem the_whole_repeats_in_toto (s : State) : whole (whole s) = whole s := rfl

/-! ## IX · The Grand Error, corrected -/

theorem the_grand_error_is_corrected :
    ¬ HisThesis ∧
    (∀ F : Fold State, ¬ ∃ R : Registration F, R.r = hobble) ∧
    (∀ R : Registration stillFold, ∀ s, R.r s = whole s) ∧
    (¬ ∃ g : State → State, ∀ s, g (hobble s) = s) ∧
    (∀ u : State → Bool, ∀ s t, wholeRegistrar.r s = wholeRegistrar.r t → u s = u t) ∧
    (∀ (Y : Type) [DecidableEq Y] (G : Fold Y) (R : Registration G) (u : Y → Bool) (a b : Y),
        R.r a = R.r b → u a ≠ u b → G.σ a ≠ a ∨ G.σ b ≠ b) ∧
    (∃ u : Mirror → Bool, ∃ a b : Mirror,
        mirrorRegistrar.r a = mirrorRegistrar.r b ∧ u a ≠ u b) ∧
    (∀ c : State, ¬ Determines (fun _ : State => c)) :=
  ⟨his_thesis_is_false, the_fetter_is_no_registrar_on_any_fold, every_registrar_is_whole,
   the_fetter_is_not_undone, fun u => (no_third_seat u).1,
   fun _ _ _ R u a b h hu => a_beyond_needs_a_nonexistent R u a b h hu,
   mirror_has_a_beyond, tautology_determines_nothing⟩

end ArabiIndictment

#print axioms ArabiIndictment.registrar_returns_the_existent
#print axioms ArabiIndictment.no_beyond_among_existents
#print axioms ArabiIndictment.a_beyond_needs_a_nonexistent
#print axioms ArabiIndictment.the_beyond_lives_off_the_line
#print axioms ArabiIndictment.registrar_repeats_faithfully
#print axioms ArabiIndictment.never_repeating_is_no_registrar
#print axioms ArabiIndictment.mirror_has_a_beyond
#print axioms ArabiIndictment.mirror_beyond_is_off_the_line
#print axioms ArabiIndictment.hobble_does_not_determine
#print axioms ArabiIndictment.L2_alone_does_not_determine
#print axioms ArabiIndictment.L3_alone_does_not_determine
#print axioms ArabiIndictment.beyond_the_hobble
#print axioms ArabiIndictment.whole_determines
#print axioms ArabiIndictment.no_beyond_whole
#print axioms ArabiIndictment.tautology_determines_nothing
#print axioms ArabiIndictment.drop_L1_leaves_a_twin
#print axioms ArabiIndictment.drop_L2_leaves_a_twin
#print axioms ArabiIndictment.drop_L3_leaves_a_twin
#print axioms ArabiIndictment.his_thesis_is_false
#print axioms ArabiIndictment.true_of_the_amputee_false_of_the_whole
#print axioms ArabiIndictment.the_core_thesis_is_rejected
#print axioms ArabiIndictment.whole_is_the_registrar
#print axioms ArabiIndictment.hobble_is_no_registrar
#print axioms ArabiIndictment.every_registrar_is_whole
#print axioms ArabiIndictment.the_fetter_is_not_undone
#print axioms ArabiIndictment.behind_the_fetter_no_beyond
#print axioms ArabiIndictment.no_third_seat
#print axioms ArabiIndictment.every_faculty_reads_through_the_whole
#print axioms ArabiIndictment.the_three_of_four_is_no_registrar
#print axioms ArabiIndictment.no_beyond_whole4
#print axioms ArabiIndictment.perplexity_is_the_fetters_twin
#print axioms ArabiIndictment.clarity_at_the_whole
#print axioms ArabiIndictment.the_pair_is_read_from_the_triad
#print axioms ArabiIndictment.the_triad_is_not_read_from_the_pair
#print axioms ArabiIndictment.the_whole_repeats_in_toto
#print axioms ArabiIndictment.the_grand_error_is_corrected
#print axioms ArabiIndictment.the_existent_of_a_beyond_is_reasons_own
#print axioms ArabiIndictment.the_whole_is_a_registrar_exactly_where_every_state_exists
#print axioms ArabiIndictment.imprint_false_cases
#print axioms ArabiIndictment.the_fetter_is_no_registrar_on_any_fold
#print axioms ArabiIndictment.the_fetter_registers_only_a_tied_world
#print axioms ArabiIndictment.the_pair_is_no_registrar_on_any_fold
#print axioms ArabiIndictment.fewer_than_all_axes_leave_a_twin
#print axioms ArabiIndictment.all_the_axes_lock
