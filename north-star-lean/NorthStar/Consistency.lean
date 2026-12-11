import NorthStar.Commitments

/-!
# Consistency check

To show the commitments do not contradict each other, we build a world that
satisfies all of them. If `False` followed from the commitments, no such world
could exist.

`modelOf wv wi v i` is a family of worlds: `v` and `i` assign each actor a
degree of shared values and shared interests, and depth is the weighted sum
`wv * values + wi * interests`. Every member of the family satisfies the
commitments, which is what lets later files show how much the commitments
leave open.
-/

namespace NorthStar

def usFirst : Actor → Nat
  | .unitedStates => 2
  | _ => 1

theorem usFirst_spec :
    ∀ a : Actor, a ≠ Actor.unitedStates → usFirst a < usFirst Actor.unitedStates := by
  intro a h
  cases a <;> first | exact absurd rfl h | decide

def modelOf (wv wi : Nat) (v i : Actor → Nat) : World where
  depth := fun a => wv * v a + wi * i a
  sharedValues := v
  sharedInterests := i
  importance := usFirst
  valuesDiffer := fun _ => True
  interestsAlign := fun _ => True
  interestsDiverge := fun _ => True
  engages := fun _ => True
  signalsEndorsement := fun _ => False
  guardrails := fun _ => True
  deepensCooperation := fun _ => True
  overlyReliantOn := fun _ => False
  isolated := False
  diversifiesIn := fun _ => True
  deepensWithUSIn := fun _ => True
  advancesTwoState := True
  underminesPeace := fun _ => False
  addresses := fun _ => True

theorem modelOf_satisfies (wv wi : Nat) (v i : Actor → Nat) :
    Commitments (modelOf wv wi v i) where
  calibration := by
    intro a b h1 h2
    have h1' : v a ≤ v b := h1
    have h2' : i a ≤ i b := h2
    show wv * v a + wi * i a ≤ wv * v b + wi * i b
    exact Nat.add_le_add
      (Nat.mul_le_mul (Nat.le_refl wv) h1')
      (Nat.mul_le_mul (Nat.le_refl wi) h2')
  noEndorsement := fun _ _ _ h => h
  alignDeepen := fun _ _ => True.intro
  divergeEngage := fun _ _ => ⟨True.intro, True.intro⟩
  usMostImportant := fun a h => usFirst_spec a h
  noOverReliance := fun _ h => h
  notIsolated := fun h => h
  diversifyAndDeepen := ⟨0, 1, True.intro, True.intro⟩
  deepenEurope := True.intro
  deepenIndia := True.intro
  chinaEngageWithGuardrails := ⟨True.intro, True.intro⟩
  engageGulf := True.intro
  twoState := True.intro
  addressUndermining := fun _ _ => True.intro

def uniform : Actor → Nat := fun _ => 1

/-- The formalized commitments are jointly satisfiable. -/
theorem consistent : ∃ w : World, Commitments w :=
  ⟨modelOf 1 1 uniform uniform, modelOf_satisfies 1 1 uniform uniform⟩

/-- Equivalently: `False` cannot be derived from the commitments alone. -/
theorem no_contradiction : ¬ (∀ w : World, Commitments w → False) :=
  fun h => h (modelOf 1 1 uniform uniform) (modelOf_satisfies 1 1 uniform uniform)

end NorthStar
