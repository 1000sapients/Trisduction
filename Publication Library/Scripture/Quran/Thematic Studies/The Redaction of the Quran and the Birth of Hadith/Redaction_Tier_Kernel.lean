/-
  Redaction_Tier_Kernel.lean
  The Redaction of the Qurʾān and the Birth of Hadith, Appendix A.
  Core Lean 4.19.0, no import.

  A model of custody, and nothing more. A sealed text rules on the finitely
  many cases it lists. An open tier rules wherever the text is silent. The
  verdict of a custody on a case is the text's where the text speaks, and the
  tier's elsewhere. The laws below are theorems about this model only. They
  say nothing about what any custody did; that is the record's work.
-/

namespace Redaction

/-- Does a finite list of cases contain the case `c`? -/
def covers : List Nat → Nat → Bool
  | [], _ => false
  | x :: xs, c => if x = c then true else covers xs c

/-- A sealed text: the cases it lists, and its ruling on each. -/
structure Sealed where
  cases : List Nat
  rule  : Nat → Bool

/-- An open tier: a ruling on every case. -/
abbrev Tier := Nat → Bool

/-- The verdict a custody issues: the text where it speaks, the tier elsewhere. -/
def verdict (s : Sealed) (t : Tier) (c : Nat) : Bool :=
  if covers s.cases c = true then s.rule c else t c

/-- The largest case a finite list names. -/
def top : List Nat → Nat
  | [] => 0
  | x :: xs => max x (top xs)

/-- A case above the largest named case is not covered. -/
theorem covers_false_of_gt : ∀ (xs : List Nat) (c : Nat), top xs < c → covers xs c = false
  | [], _, _ => rfl
  | x :: xs, c, h => by
    have hx : x < c := Nat.lt_of_le_of_lt (Nat.le_max_left x (top xs)) h
    have hr : top xs < c := Nat.lt_of_le_of_lt (Nat.le_max_right x (top xs)) h
    have hne : x ≠ c := Nat.ne_of_lt hx
    simp [covers, hne, covers_false_of_gt xs c hr]

/-- Law 1. No seal is universal: every sealed text is silent on some case. -/
theorem silent_case (s : Sealed) : ∃ c, covers s.cases c = false :=
  ⟨top s.cases + 1, covers_false_of_gt s.cases _ (Nat.lt_succ_self _)⟩

/-- Law 2. Where the text speaks, no tier can move the verdict. -/
theorem text_rules_its_cases (s : Sealed) (t₁ t₂ : Tier) (c : Nat)
    (hc : covers s.cases c = true) : verdict s t₁ c = verdict s t₂ c := by
  simp [verdict, hc]

/-- Law 3. Where the text is silent, the verdict is the tier's alone. -/
theorem tier_rules_the_silence (s : Sealed) (t : Tier) (c : Nat)
    (hc : covers s.cases c = false) : verdict s t c = t c := by
  simp [verdict, hc]

/-- Law 4. Two custodies holding the same sealed text, whose tiers differ on a
    silent case, issue different verdicts there: the holder of the tier holds
    the verdict. -/
theorem tier_holder_holds_verdict (s : Sealed) (t₁ t₂ : Tier) (c : Nat)
    (hc : covers s.cases c = false) (h : t₁ c ≠ t₂ c) :
    verdict s t₁ c ≠ verdict s t₂ c := by
  rw [tier_rules_the_silence s t₁ c hc, tier_rules_the_silence s t₂ c hc]
  exact h

/-- Law 5. On a silent case the sealed text cannot fix the verdict: for either
    verdict there is a tier that issues it. -/
theorem text_cannot_fix_the_silence (s : Sealed) (c : Nat)
    (hc : covers s.cases c = false) (b : Bool) : ∃ t : Tier, verdict s t c = b :=
  ⟨fun _ => b, by rw [tier_rules_the_silence s _ c hc]⟩

/-- Relocation: the text keeps only the rest of its cases, and the ruling of
    the removed case `c` is carried into the tier. -/
def relocateText (rest : List Nat) (rule : Nat → Bool) : Sealed :=
  ⟨rest, rule⟩

def relocateTier (c : Nat) (rule : Nat → Bool) (t : Tier) : Tier :=
  fun x => if x = c then rule c else t x

/-- Law 6. Relocation changes no verdict. The text is shorter and the law is
    the same: what left the text rules from the tier. -/
theorem relocation_preserves_verdicts (c : Nat) (rest : List Nat)
    (rule : Nat → Bool) (t : Tier) (x : Nat) :
    verdict ⟨c :: rest, rule⟩ t x
      = verdict (relocateText rest rule) (relocateTier c rule t) x := by
  by_cases hx : c = x
  · subst hx
    cases h : covers rest c <;> simp [verdict, covers, relocateText, relocateTier, h]
  · have hx' : x ≠ c := fun e => hx e.symm
    cases h : covers rest x <;> simp [verdict, covers, relocateText, relocateTier, hx, hx', h]

/-- Law 7. After relocation the case has left the text: the shorter text is
    silent on it whenever the rest never named it. -/
theorem relocated_case_is_silent (c : Nat) (rest : List Nat) (rule : Nat → Bool)
    (h : covers rest c = false) : covers (relocateText rest rule).cases c = false := h

/-- The open tier, in one statement: every sealed text leaves a case on which
    any verdict whatever can be issued by the one who holds the tier. -/
theorem the_open_tier (s : Sealed) :
    ∃ c, ∀ b : Bool, ∃ t : Tier, verdict s t c = b := by
  obtain ⟨c, hc⟩ := silent_case s
  exact ⟨c, fun b => text_cannot_fix_the_silence s c hc b⟩

/-! The two exits. Each refuses one half of the custody law above. -/

/-- Exit one: the tier judges the text. The verdict is the tier's on every case. -/
def verdictTierRules (_s : Sealed) (t : Tier) (c : Nat) : Bool := t c

/-- Law 8. Under exit one the text is idle: any two texts issue the same verdicts. -/
theorem exit_one_text_idle (s₁ s₂ : Sealed) (t : Tier) (c : Nat) :
    verdictTierRules s₁ t c = verdictTierRules s₂ t c := rfl

/-- Exit two: the text alone, with no tier. A verdict issues only where the text speaks. -/
def verdictTextOnly (s : Sealed) (c : Nat) : Option Bool :=
  if covers s.cases c = true then some (s.rule c) else none

/-- Law 9. Under exit two some case receives no verdict at all. -/
theorem exit_two_leaves_unruled (s : Sealed) : ∃ c, verdictTextOnly s c = none := by
  obtain ⟨c, hc⟩ := silent_case s
  exact ⟨c, by simp [verdictTextOnly, hc]⟩

/-- A tier is tested against the text when it agrees with the text wherever the text speaks. -/
def Tested (s : Sealed) (t : Tier) : Prop := ∀ c, covers s.cases c = true → t c = s.rule c

/-- Law 10. A tested tier, even when it is let rule everywhere, never overturns the text. -/
theorem tested_tier_agrees (s : Sealed) (t : Tier) (h : Tested s t) (c : Nat) :
    verdictTierRules s t c = verdict s t c := by
  unfold verdictTierRules verdict
  cases hc : covers s.cases c
  · simp
  · simp [h c hc]

/-- Law 11. An untested tier, let rule the text, overturns it on a case the text speaks to. -/
theorem untested_tier_overturns (s : Sealed) (t : Tier) (c : Nat)
    (hc : covers s.cases c = true) (h : t c ≠ s.rule c) :
    verdictTierRules s t c ≠ verdict s t c := by
  simpa [verdictTierRules, verdict, hc] using h

end Redaction

#print axioms Redaction.covers_false_of_gt
#print axioms Redaction.silent_case
#print axioms Redaction.text_rules_its_cases
#print axioms Redaction.tier_rules_the_silence
#print axioms Redaction.tier_holder_holds_verdict
#print axioms Redaction.text_cannot_fix_the_silence
#print axioms Redaction.relocation_preserves_verdicts
#print axioms Redaction.relocated_case_is_silent
#print axioms Redaction.the_open_tier
#print axioms Redaction.exit_one_text_idle
#print axioms Redaction.exit_two_leaves_unruled
#print axioms Redaction.tested_tier_agrees
#print axioms Redaction.untested_tier_overturns
