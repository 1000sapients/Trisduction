/-
  Arabi_Name_Kernel.lean
  The kernel of "Ibn Arabi Is Wrong About Existence. The Grand Tautology."
  Core Lean 4.19.0. No import, no axiom declared, no sorry, no admit, no native_decide.

  The Fold and Registration structures are those of Paper I's kernel
  (Arabi_Indictment_Kernel.lean), field for field, and those are, field for
  field, the PrimeFreedom.Carrier structures over which Indictment II's bridge
  file, Arabi_World_Bound.lean, states `the_existents_are_the_registrations`.
  `constant_is_no_registrar` was written in advance by a second seat of the
  same review, and is carried as it was printed.

  What is proved here is proved of these objects. That «لا موجود إلا الله», read
  as he keeps the world, is the constant reading, that «عين وجود الأشياء» is a
  reading said alike of every thing, that the circle of Nūḥ (AS) is the walk
  on a circle of stations, that the Book's finding is a registration, and that
  the plural «الموجودات» of 2:21 names two or more existents, are
  identifications, printed as such in the paper.
-/
set_option autoImplicit false
namespace ArabiName

/-! ## I · The constant reading, on any carrier -/

/-- A reading determines when no two distinct things read alike. -/
def Determines {X Y : Type} (f : X → Y) : Prop := ∀ a b : X, f a = f b → a = b

/-- A reading determines a class `E` when no two distinct members of `E` read
    alike. On a fold the class is the existents. -/
def DeterminesOn {X Y : Type} (E : X → Prop) (f : X → Y) : Prop :=
  ∀ a b : X, E a → E b → f a = f b → a = b

/-- A reading that says one thing of everything determines nothing,
    wherever two distinct things stand. -/
theorem constant_determines_nothing {X Y : Type} (c : Y) (a b : X) (hne : a ≠ b) :
    ¬ Determines (fun _ : X => c) :=
  fun h => hne (h a b rfl)

/-- On a carrier with a fold the reading is judged on the existents: a reading
    that says one thing of everything does not determine them, wherever two
    distinct existents stand. -/
theorem the_constant_fails_on_the_existents {X Y : Type} (E : X → Prop) (c : Y)
    (a b : X) (ha : E a) (hb : E b) (hne : a ≠ b) :
    ¬ DeterminesOn E (fun _ : X => c) :=
  fun h => hne (h a b ha hb rfl)

/-- Paper I's law, restated on its own carrier. -/
abbrev State := Bool × Bool × Bool

theorem tautology_determines_nothing (c : State) : ¬ Determines (fun _ : State => c) :=
  constant_determines_nothing c (false, false, false) (true, true, true) (by decide)

/-! ## II · The slogan -/

/-- «لا ... إلا»: nothing has the property `P` but the one `g`. -/
def NoneBut {X : Type} (P : X → Prop) (g : X) : Prop := ∀ x, P x → x = g

/-- «لا موجود إلا الله»: the exclusion said of existing. -/
abbrev NoExistentBut {X : Type} (E : X → Prop) (g : X) : Prop := NoneBut E g

/-- Under the slogan two existents are one. -/
theorem the_slogan_admits_one {X : Type} (E : X → Prop) (g : X)
    (hs : NoExistentBut E g) (a b : X) (ha : E a) (hb : E b) : a = b :=
  (hs a ha).trans (hs b hb).symm

/-- So the slogan erases difference: two distinct things never both exist. -/
theorem the_slogan_erases_difference {X : Type} (E : X → Prop) (g : X)
    (hs : NoExistentBut E g) (a b : X) (hne : a ≠ b) : ¬ (E a ∧ E b) :=
  fun h => hne (the_slogan_admits_one E g hs a b h.1 h.2)

/-- «هو عين وجود الأشياء»: existence read of each thing is the one `g`.
    Read so, existence determines nothing among things. -/
theorem the_very_existence_determines_nothing {X G : Type} (w : X → G) (g : G)
    (hw : ∀ x, w x = g) (a b : X) (hne : a ≠ b) : ¬ Determines w :=
  fun h => hne (h a b ((hw a).trans (hw b).symm))

/-! ## III · No registrar -/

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

/-- Written in advance by a second seat of the same review; carried as printed. -/
theorem constant_is_no_registrar {X : Type} {F : Fold X} (c : X)
    (a b : X) (ha : F.σ a = a) (hb : F.σ b = b) (hne : a ≠ b) :
    ¬ ∃ R : Registration F, R.r = fun _ => c := by
  rintro ⟨R, hR⟩
  have e1 : c = a := by
    have h := R.fixes a ha
    rw [hR] at h
    exact h
  have e2 : c = b := by
    have h := R.fixes b hb
    rw [hR] at h
    exact h
  exact hne (e1.symm.trans e2)

/-- The same, pointwise: no registrar agrees with the very-existence reading
    at every point. -/
theorem the_very_existence_is_no_registrar {X : Type} {F : Fold X} (w : X → X) (g : X)
    (hw : ∀ x, w x = g) (a b : X) (ha : F.σ a = a) (hb : F.σ b = b) (hne : a ≠ b) :
    ¬ ∃ R : Registration F, ∀ x, R.r x = w x := by
  rintro ⟨R, hR⟩
  have e1 : g = a := ((hR a).trans (hw a)).symm.trans (R.fixes a ha)
  have e2 : g = b := ((hR b).trans (hw b)).symm.trans (R.fixes b hb)
  exact hne (e1.symm.trans e2)

/-- With one existent or none, the case the law above leaves: a registration that
    says one thing of everything seats nothing but that one thing. Every existent
    is its value. -/
theorem the_constant_seats_only_its_value {X : Type} {F : Fold X} (R : Registration F)
    (g : X) (hR : ∀ x, R.r x = g) (a : X) (ha : F.σ a = a) : a = g :=
  (R.fixes a ha).symm.trans (hR a)

/-- The world of one existent. Where the One is the only existent, the constant
    reading at it is a registration, and every registration is that constant:
    the registrar of that world seats the One and no thing beside it. -/
theorem the_one_existent_has_one_registrar {X : Type} (F : Fold X) (g : X)
    (hg : F.σ g = g) (hone : ∀ x, F.σ x = x → x = g) :
    (∃ R : Registration F, ∀ x, R.r x = g) ∧ (∀ R : Registration F, ∀ x, R.r x = g) :=
  ⟨⟨{ r := fun _ => g, lands := fun _ => hg,
      fixes := fun x hx => (hone x hx).symm, forgets := fun _ => rfl }, fun _ => rfl⟩,
   fun R x => hone (R.r x) (R.lands x)⟩

/-- The world of no existent. Where a thing stands and the fold fixes none, there
    is no registration at all. -/
theorem no_existent_no_registrar {X : Type} (F : Fold X) (x : X)
    (hnone : ∀ y, F.σ y ≠ y) : ¬ Nonempty (Registration F) :=
  fun ⟨R⟩ => hnone (R.r x) (R.lands x)

/-- «ليس عين الأشياء», the One read apart from the things: a reading whose every
    value is the One standing apart returns no thing as itself. -/
theorem the_apart_reading_returns_no_thing {X G : Type} (w : X → Sum X G) (g : G)
    (hw : ∀ x, w x = Sum.inr g) (a : X) : w a ≠ Sum.inl a := by
  rw [hw a]
  intro h
  cases h

/-- A registration returns each existent as itself, so it tells existents apart.
    By construction: `fixes` is the whole proof. -/
theorem the_finding_determines_existents {X : Type} {F : Fold X} (R : Registration F) :
    DeterminesOn (fun x => F.σ x = x) R.r :=
  fun a b ha hb h => (R.fixes a ha).symm.trans (h.trans (R.fixes b hb))

/-- The bare standard is not the standard on a fold: there a registration fails
    it too, wherever its fold moves a point, since it reads a point and its mirror
    alike. -/
theorem the_registrar_fails_the_bare_standard {X : Type} {F : Fold X} (R : Registration F)
    (x : X) (hx : F.σ x ≠ x) : ¬ Determines R.r :=
  fun h => hx (h (F.σ x) x (R.forgets x))

/-- What a registration registers are exactly the existents, each as itself. -/
theorem the_registered_are_the_existents {X : Type} {F : Fold X} (R : Registration F)
    (y : X) : (∃ x, R.r x = y) ↔ F.σ y = y :=
  ⟨fun ⟨x, hx⟩ => hx ▸ R.lands x, fun hy => ⟨y, R.fixes y hy⟩⟩

/-- «لم يجده شيئا»: a registration never returns a non-existent as itself; what
    it returns in its place is an existent. -/
theorem the_imagined_is_not_found {X : Type} {F : Fold X} (R : Registration F)
    (x : X) (hx : F.σ x ≠ x) : R.r x ≠ x ∧ F.σ (R.r x) = R.r x := by
  refine ⟨fun h => hx ?_, R.lands x⟩
  have hl := R.lands x
  rw [h] at hl
  exact hl

/-! ## IV · The circle and the straight path -/

/-- Position after `t` steps on a circle of `N` stations, from any station `s`;
    on a circle any station is alike a start. A circle has stations: `0 < N`. -/
def circle (N s t : Nat) : Nat := (s + t) % N

/-- The straight path: position after `t` steps from `s`. -/
def straight (s t : Nat) : Nat := s + t

/-- «فلا يبرح منه»: the walker never leaves the circle of its stations. -/
theorem the_circle_never_leaves (N s t : Nat) (hN : 0 < N) : circle N s t < N :=
  Nat.mod_lt _ hN

/-- After every whole lap the walker stands on the station he stood on. -/
theorem the_circle_returns_each_lap (N s m : Nat) : circle N s (m * N) = s % N := by
  unfold circle
  induction m with
  | zero => rw [Nat.zero_mul, Nat.add_zero]
  | succ k ih => rw [Nat.succ_mul, ← Nat.add_assoc, Nat.add_mod_right]; exact ih

/-- On a circle of one station or more, a start among its stations is met again
    after a positive number of steps: the first lap. -/
theorem the_circle_meets_its_start (N s : Nat) (hN : 0 < N) (hs : s < N) :
    ∃ t, 0 < t ∧ circle N s t = s :=
  ⟨N, hN, by unfold circle; rw [Nat.add_mod_right]; exact Nat.mod_eq_of_lt hs⟩

/-- Read lap by lap, the station and every whole lap from it read the same. -/
theorem the_laps_read_alike (N s : Nat) : ¬ Determines (fun m : Nat => circle N s (m * N)) :=
  fun h => absurd (h 0 1 ((the_circle_returns_each_lap N s 0).trans
    (the_circle_returns_each_lap N s 1).symm)) (by decide)

/-- Read step by step, the start and the end of the first lap read the same. -/
theorem the_circle_steps_read_alike (N s : Nat) (hN : 0 < N) : ¬ Determines (circle N s) :=
  fun h => absurd (h 0 N (by unfold circle; rw [Nat.add_zero, Nat.add_mod_right]))
    (Nat.ne_of_lt hN)

/-- Read step by step, the straight path tells every step from every other. -/
theorem the_straight_path_determines (s : Nat) : Determines (straight s) :=
  fun _ _ h => Nat.add_left_cancel h

/-- Read lap by lap, as the circle was read, it tells every lap from every other. -/
theorem the_straight_laps_differ (N s : Nat) (hN : 0 < N) :
    Determines (fun m : Nat => straight s (m * N)) :=
  fun _ _ h => Nat.eq_of_mul_eq_mul_right hN (Nat.add_left_cancel h)

/-- And it never comes back to where it set out. -/
theorem the_straight_path_never_returns (s t : Nat) (ht : 0 < t) : straight s t ≠ s :=
  Nat.ne_of_gt (Nat.lt_add_of_pos_right ht)

/-! ## V · On Paper I's mirror: the finding seats, the slogan does not -/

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

/-- THE GRAND TAUTOLOGY, on the mirror. A registrar exists, and it tells the two
    existents apart; no reading that says one thing of everything is a registrar,
    and none tells the two existents apart. -/
theorem the_grand_tautology :
    (∃ R : Registration mirrorFold, DeterminesOn (fun x => mirrorFold.σ x = x) R.r) ∧
    (∀ c : Mirror, ¬ ∃ R : Registration mirrorFold, ∀ x, R.r x = c) ∧
    (∀ c : Mirror, ¬ DeterminesOn (fun x => mirrorFold.σ x = x) (fun _ : Mirror => c)) :=
  ⟨⟨mirrorRegistrar, the_finding_determines_existents mirrorRegistrar⟩,
   fun c => the_very_existence_is_no_registrar (fun _ => c) c (fun _ => rfl)
     (false, false) (true, true) rfl rfl (by decide),
   fun c h => absurd (h (false, false) (true, true) rfl rfl rfl) (by decide)⟩

/-! ## VI · The Book's sentence -/

/-- «لا إله إلا الله»: the Book's exclusion is said of being a god. It is true
    while every thing exists, and it tells the One from every other thing. -/
theorem the_testimony_keeps_the_world {X : Type} (g a : X) (hne : a ≠ g) :
    ∃ E I : X → Prop, NoneBut I g ∧ (∀ x, E x) ∧ I g ∧ ¬ I a :=
  ⟨fun _ => True, fun x => x = g, fun _ h => h, fun _ => trivial, rfl, hne⟩

/-- The slogan cannot say the same: where every thing exists and a second thing
    stands, "no existent but `g`" is false. -/
theorem the_slogan_cannot_keep_the_world {X : Type} (E : X → Prop) (g a : X)
    (hne : a ≠ g) (hall : ∀ x, E x) : ¬ NoExistentBut E g :=
  fun hs => hne (hs a (hall a))

/-- THE CORRECTION, on the mirror. The finding seats and tells the two existents
    apart; the testimony names the One and leaves the other existent standing; the
    slogan, said of any existence that holds of the fold's existents, is false. -/
theorem the_correction :
    (∃ R : Registration mirrorFold, DeterminesOn (fun x => mirrorFold.σ x = x) R.r) ∧
    (∃ I : Mirror → Prop, NoneBut I (true, true) ∧ I (true, true) ∧
        mirrorFold.σ (false, false) = (false, false) ∧ ¬ I (false, false)) ∧
    (∀ E : Mirror → Prop, (∀ x, mirrorFold.σ x = x → E x) → ¬ NoExistentBut E (true, true)) :=
  ⟨the_grand_tautology.1,
   ⟨fun x => x = (true, true), fun _ h => h, rfl, rfl, by decide⟩,
   fun E hE hs => absurd (hs (false, false) (hE (false, false) rfl)) (by decide)⟩

end ArabiName

#print axioms ArabiName.constant_determines_nothing
#print axioms ArabiName.the_constant_fails_on_the_existents
#print axioms ArabiName.tautology_determines_nothing
#print axioms ArabiName.the_slogan_admits_one
#print axioms ArabiName.the_slogan_erases_difference
#print axioms ArabiName.the_very_existence_determines_nothing
#print axioms ArabiName.constant_is_no_registrar
#print axioms ArabiName.the_very_existence_is_no_registrar
#print axioms ArabiName.the_constant_seats_only_its_value
#print axioms ArabiName.the_one_existent_has_one_registrar
#print axioms ArabiName.no_existent_no_registrar
#print axioms ArabiName.the_apart_reading_returns_no_thing
#print axioms ArabiName.the_finding_determines_existents
#print axioms ArabiName.the_registrar_fails_the_bare_standard
#print axioms ArabiName.the_registered_are_the_existents
#print axioms ArabiName.the_imagined_is_not_found
#print axioms ArabiName.the_circle_never_leaves
#print axioms ArabiName.the_circle_returns_each_lap
#print axioms ArabiName.the_circle_meets_its_start
#print axioms ArabiName.the_laps_read_alike
#print axioms ArabiName.the_circle_steps_read_alike
#print axioms ArabiName.the_straight_path_determines
#print axioms ArabiName.the_straight_laps_differ
#print axioms ArabiName.the_straight_path_never_returns
#print axioms ArabiName.the_grand_tautology
#print axioms ArabiName.the_testimony_keeps_the_world
#print axioms ArabiName.the_slogan_cannot_keep_the_world
#print axioms ArabiName.the_correction
