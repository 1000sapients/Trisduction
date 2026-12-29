/-
Arabi_World_Kernel.lean · the kernel of "Ibn Arabi Is Wrong About the World. Two Legs Do Not Stand."
  Core Lean 4.19.0, no import. Every law here is meant to print "does not depend on any axioms".
  RATIONALE. A renewal carries each thing, at the next breath, to its like, and a reading reads the like as the thing.
    Nothing more is assumed: the renewal need not undo itself, and nothing need repeat. A thing stands when some
    configuration holds it that is closed under the renewal and told apart by the reading. A Registrar reads every
    thing onto a thing the renewal leaves as it is, returns each such thing as itself, and reads a thing and its like
    alike. On this ground the counts of
    the indictment hold for every renewal whatever: a thing stands exactly where the renewal leaves it as it is, and
    exactly where a Registrar returns it as itself; the reading reads every like in a thing's orbit as the thing;
    where nothing repeats, no thing and its like form a closed pair; likeness is identity only where nothing is
    renewed, while read as likeness only his two sentences hold of a world of likes in which nothing stands; a closed
    configuration that holds a renewed thing is told apart neither by the reading nor by any Registrar; a renewal that
    moves every thing holds nothing that stands and, on an inhabited world, admits no Registrar; and where one thing
    alone is left as it is, every Registrar reads every thing onto
    it and returns nothing else as itself.
  TERMS. That his "like" is the renewal's image, that his one entity is the leg of inhabitation, that his renewal of
    forms is the leg of form, and that "it is it" is identity by likeness, two things read alike being one thing, are
    identifications, printed as such in the paper. The corpus's seat, where the renewal is a fold, carries the same
    counts on its own predicate of existence in the companion file `Arabi_World_Bound.lean`.
-/

namespace ArabiWorld

/-- A RENEWAL: each thing goes at the next breath to its like, and the reading reads the like as the thing. -/
structure Renewal (X Y : Type) where
  next : X → X
  read : X → Y
  alike : ∀ x, read (next x) = read x

variable {X Y : Type} (ρ : Renewal X Y)

/-- FORM: the configuration is closed under the renewal. -/
def Closed (S : X → Prop) : Prop := ∀ a, S a → S (ρ.next a)

/-- WITNESS: the reading tells apart every two members of the configuration. -/
def Told (S : X → Prop) : Prop := ∀ a b, S a → S b → ρ.read a = ρ.read b → a = b

/-- A THING STANDS: some configuration holds it, closed under the renewal and told apart by the reading. -/
def Stands (a : X) : Prop := ∃ S : X → Prop, Closed ρ S ∧ Told ρ S ∧ S a

/-- A REGISTRAR for the renewal: a reading of every thing onto a thing the renewal leaves as it is, which returns
every such thing as itself and reads a thing and its like alike. -/
structure Registrar where
  r : X → X
  lands : ∀ x, ρ.next (r x) = r x
  fixes : ∀ x, ρ.next x = x → r x = x
  forgets : ∀ x, r (ρ.next x) = r x

/-- The orbit of a thing under the renewal: the thing, its like, the like of its like, and so on. -/
def orbit (x : X) : Nat → X
  | 0 => x
  | n + 1 => ρ.next (orbit x n)

/-- A THING STANDS EXACTLY AT REST. Under every renewal, a thing stands exactly when the renewal leaves it as it is. -/
theorem a_thing_stands_exactly_at_rest (a : X) : Stands ρ a ↔ ρ.next a = a := by
  constructor
  · intro ⟨S, hc, ht, ha⟩
    exact ht (ρ.next a) a (hc a ha) ha (ρ.alike a)
  · intro h
    refine ⟨fun x => x = a, ?_, ?_, rfl⟩
    · intro x hx
      have hx' : x = a := hx
      show ρ.next x = a
      rw [hx', h]
    · intro x y hx hy _
      have hx' : x = a := hx
      have hy' : y = a := hy
      rw [hx', hy']

/-- THE LIKE IS READ AS THE THING. -/
theorem the_like_is_read_as_the_thing (x : X) : ρ.read (ρ.next x) = ρ.read x := ρ.alike x

/-- THE LIKES OF A THING READ AS ONE. However many breaths the likes run, the reading reads each of them as the
thing. -/
theorem the_likes_of_a_thing_read_as_one (x : X) : ∀ n, ρ.read (orbit ρ x n) = ρ.read x
  | 0 => rfl
  | n + 1 => (ρ.alike (orbit ρ x n)).trans (the_likes_of_a_thing_read_as_one x n)

/-- NOTHING REPEATING LEAVES NOTHING AS IT IS. If no thing ever returns to itself, no thing is left as it is at the
next breath. Every count but `nothing_repeats_closes_no_pair`, which uses the second breath too, uses only this. -/
theorem nothing_repeats_leaves_nothing_at_rest (nothing_repeats : ∀ x n, orbit ρ x (n + 1) ≠ x) :
    ∀ x, ρ.next x ≠ x :=
  fun x => nothing_repeats x 0

/-- NOTHING REPEATING CLOSES NO PAIR. If no thing ever returns to itself, a thing and its like are never a
configuration closed under the renewal: the like of the like is neither, and the likes run on. -/
theorem nothing_repeats_closes_no_pair (nothing_repeats : ∀ x n, orbit ρ x (n + 1) ≠ x) (x : X) :
    ¬ Closed ρ (fun s => s = x ∨ s = ρ.next x) := fun c =>
  (c (ρ.next x) (Or.inr rfl)).elim (fun h => nothing_repeats x 1 h) (fun h => nothing_repeats (ρ.next x) 0 h)

/-- IDENTITY BY LIKENESS FORBIDS RENEWAL. If every two things read alike are one thing, the renewal moves nothing. -/
theorem identity_by_likeness_forbids_renewal (same : ∀ a b, ρ.read a = ρ.read b → a = b) :
    ∀ x, ρ.next x = x :=
  fun x => same (ρ.next x) x (ρ.alike x)

/-- RENEWAL AND IDENTITY BY LIKENESS EXCLUDE EACH OTHER. Where the renewal moves anything, some like is not the
thing. -/
theorem renewal_and_identity_by_likeness_exclude_each_other (renewed : ∃ x, ρ.next x ≠ x) :
    ¬ ∀ a b, ρ.read a = ρ.read b → a = b := by
  intro same
  obtain ⟨x, hx⟩ := renewed
  exact hx (identity_by_likeness_forbids_renewal ρ same x)

/-- NOTHING RESTS AND IT IS IT: THE WORLD IS EMPTY. If no thing is left as it is, and every two things read alike
are one, there is no thing at all. -/
theorem nothing_rests_and_it_is_it_empty_the_world (nothing_rests : ∀ x, ρ.next x ≠ x)
    (it_is_it : ∀ a b, ρ.read a = ρ.read b → a = b) (x : X) : False :=
  nothing_rests x (identity_by_likeness_forbids_renewal ρ it_is_it x)

/-- A RENEWED THING DOES NOT STAND. -/
theorem a_renewed_thing_does_not_stand (x : X) (moved : ρ.next x ≠ x) : ¬ Stands ρ x :=
  fun h => moved ((a_thing_stands_exactly_at_rest ρ x).mp h)

/-- A CLOSED WORLD HOLDING A RENEWED THING IS NOT WITNESSED. A configuration closed under the renewal that holds a
thing the renewal moves is not told apart by the reading. -/
theorem a_closed_world_holding_a_renewed_thing_is_not_witnessed (S : X → Prop) (closed : Closed ρ S) (x : X)
    (hx : S x) (moved : ρ.next x ≠ x) : ¬ Told ρ S :=
  fun t => moved (t (ρ.next x) x (closed x hx) hx (ρ.alike x))

/-- THE REGISTRAR TELLS NO RENEWED THING APART. A configuration closed under the renewal that holds a thing the
renewal moves is not told apart by a Registrar's reading either. -/
theorem the_registrar_tells_no_renewed_thing_apart (R : Registrar ρ) (S : X → Prop) (closed : Closed ρ S) (x : X)
    (hx : S x) (moved : ρ.next x ≠ x) : ¬ ∀ a b, S a → S b → R.r a = R.r b → a = b :=
  fun t => moved (t (ρ.next x) x (closed x hx) hx (R.forgets x))

/-- TWO LEGS DO NOT STAND. Where the renewal moves a thing, its orbit holds it, is closed under the renewal, is not
told apart by the reading, and holds a thing off rest. -/
theorem two_legs_do_not_stand (x : X) (moved : ρ.next x ≠ x) :
    ∃ S : X → Prop, S x ∧ Closed ρ S ∧ ¬ Told ρ S ∧ ∃ a, S a ∧ ρ.next a ≠ a := by
  refine ⟨fun y => ∃ n, orbit ρ x n = y, ⟨0, rfl⟩, ?_, ?_, ⟨x, ⟨0, rfl⟩, moved⟩⟩
  · intro a ⟨n, hn⟩
    refine ⟨n + 1, ?_⟩
    show ρ.next (orbit ρ x n) = ρ.next a
    rw [hn]
  · intro t
    exact moved (t (ρ.next x) x ⟨1, rfl⟩ ⟨0, rfl⟩ (ρ.alike x))

/-- THE VACANT SEAT. A renewal that moves every thing holds no thing that stands. -/
theorem the_vacant_seat (renewal : ∀ a, ρ.next a ≠ a) (a : X) : ¬ Stands ρ a :=
  a_renewed_thing_does_not_stand ρ a (renewal a)

/-- HIS TWO SENTENCES HOLD OF A WORLD OF LIKES. Read with "it is it" as likeness only, "the like of a thing is not its
entity" and "it is it" hold together of an inhabited world, and in it nothing stands. -/
theorem his_two_sentences_hold_of_a_world_of_likes :
    ∃ w : Renewal Nat Unit, (∀ x, w.next x ≠ x) ∧ (∀ x, w.read (w.next x) = w.read x) ∧ ∀ x, ¬ Stands w x :=
  ⟨⟨Nat.succ, fun _ => (), fun _ => rfl⟩, Nat.succ_ne_self, fun _ => rfl,
    the_vacant_seat ⟨Nat.succ, fun _ => (), fun _ => rfl⟩ Nat.succ_ne_self⟩

/-- A RENEWAL THAT MOVES EVERY THING ADMITS NO REGISTRAR. On an inhabited world, no reading lands at rest. -/
theorem universal_renewal_admits_no_registrar (renewal : ∀ a, ρ.next a ≠ a) (x : X) (R : Registrar ρ) : False :=
  renewal (R.r x) (R.lands x)

/-- A REGISTRAR NEEDS A THING AT REST. On an inhabited world, a Registrar is seated only where something is left as
it is. -/
theorem a_registrar_needs_a_thing_at_rest (x : X) (R : Registrar ρ) : ∃ p, ρ.next p = p :=
  ⟨R.r x, R.lands x⟩

/-- A REGISTRAR SEATS A THING AT EVERY POINT IT REGISTERS. -/
theorem a_registrar_seats_a_thing (R : Registrar ρ) (x : X) : Stands ρ (R.r x) :=
  (a_thing_stands_exactly_at_rest ρ (R.r x)).mpr (R.lands x)

/-- A THING STANDS EXACTLY WHERE THE REGISTRAR RETURNS IT AS ITSELF. -/
theorem a_thing_stands_exactly_where_the_registrar_returns_it (R : Registrar ρ) (a : X) :
    Stands ρ a ↔ R.r a = a :=
  (a_thing_stands_exactly_at_rest ρ a).trans
    ⟨R.fixes a, fun h => by have l := R.lands a; rw [h] at l; exact l⟩

/-- NO REGISTRAR RETURNS A RENEWED THING AS ITSELF. -/
theorem no_registrar_returns_a_renewed_thing (R : Registrar ρ) (x : X) (moved : ρ.next x ≠ x) : R.r x ≠ x :=
  fun h => moved (by have l := R.lands x; rw [h] at l; exact l)

/-- ONE ENTITY RETURNS NOTHING BUT ITSELF. Where one thing `s` alone is left as it is, every Registrar reads every
thing onto `s`, and returns no thing as itself but `s`. -/
theorem one_entity_returns_nothing_but_itself (s : X) (only_s_rests : ∀ p, ρ.next p = p → p = s)
    (R : Registrar ρ) (a : X) : R.r a = s ∧ (R.r a = a → a = s) :=
  ⟨only_s_rests (R.r a) (R.lands a), fun h => h ▸ only_s_rests (R.r a) (R.lands a)⟩

end ArabiWorld

#print axioms ArabiWorld.a_thing_stands_exactly_at_rest
#print axioms ArabiWorld.the_like_is_read_as_the_thing
#print axioms ArabiWorld.the_likes_of_a_thing_read_as_one
#print axioms ArabiWorld.nothing_repeats_leaves_nothing_at_rest
#print axioms ArabiWorld.nothing_repeats_closes_no_pair
#print axioms ArabiWorld.identity_by_likeness_forbids_renewal
#print axioms ArabiWorld.renewal_and_identity_by_likeness_exclude_each_other
#print axioms ArabiWorld.nothing_rests_and_it_is_it_empty_the_world
#print axioms ArabiWorld.a_renewed_thing_does_not_stand
#print axioms ArabiWorld.a_closed_world_holding_a_renewed_thing_is_not_witnessed
#print axioms ArabiWorld.the_registrar_tells_no_renewed_thing_apart
#print axioms ArabiWorld.two_legs_do_not_stand
#print axioms ArabiWorld.the_vacant_seat
#print axioms ArabiWorld.his_two_sentences_hold_of_a_world_of_likes
#print axioms ArabiWorld.universal_renewal_admits_no_registrar
#print axioms ArabiWorld.a_registrar_needs_a_thing_at_rest
#print axioms ArabiWorld.a_registrar_seats_a_thing
#print axioms ArabiWorld.a_thing_stands_exactly_where_the_registrar_returns_it
#print axioms ArabiWorld.no_registrar_returns_a_renewed_thing
#print axioms ArabiWorld.one_entity_returns_nothing_but_itself
