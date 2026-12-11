/-!
# The guidebook's density averaging rule (lean-docs issue 6)

New Community Planning Guidebook 2.2 (2)(b)(i): an area structure plan may
give one neighbourhood a density below 20, to a minimum of 15 units per gross
developable residential hectare, if another neighbourhood in the same
community is higher, and "the density of the two Neighbourhoods must average
20 ... considering their respective gross developable areas".

The issue proposed Mathlib for this. Mathlib could not be installed: its
source is reachable but its prebuilt files are on hosts the laptop sandbox
cannot reach, and building it from source needs hours and more memory than
the sandbox has. It turned out not to be needed. An area-weighted average of
at least 20 is the same as

    20 × (a1 + a2) ≤ d1 × a1 + d2 × a2

which is exact in whole numbers, with no division.

Not part of the neutral pass. Hand-written.
-/

namespace CalgaryPlan.Averaging

/-- Densities `d1`, `d2` (units per hectare) on areas `a1`, `a2` (hectares)
average at least 20. -/
abbrev averagesTwenty (d1 a1 d2 a2 : Nat) : Prop := 20 * (a1 + a2) ≤ d1 * a1 + d2 * a2

/-- What the guidebook allows for a pair of neighbourhoods. -/
abbrev guidebookAllows (d1 a1 d2 a2 : Nat) : Prop := 15 ≤ d1 ∧ 15 ≤ d2 ∧ averagesTwenty d1 a1 d2 a2

/-- What the Calgary Plan allows (5.1.1 b, read as applying to each area). -/
abbrev planAllows (d1 d2 : Nat) : Prop := 25 ≤ d1 ∧ 25 ≤ d2

/-- Whatever the areas, a pair the plan allows is a pair the guidebook allows. -/
theorem plan_implies_guidebook_average (d1 a1 d2 a2 : Nat) (h : planAllows d1 d2) :
    guidebookAllows d1 a1 d2 a2 := by
  obtain ⟨h1, h2⟩ := h
  have e1 : 25 * a1 ≤ d1 * a1 := Nat.mul_le_mul_right a1 h1
  have e2 : 25 * a2 ≤ d2 * a2 := Nat.mul_le_mul_right a2 h2
  refine ⟨by omega, by omega, ?_⟩
  show 20 * (a1 + a2) ≤ d1 * a1 + d2 * a2
  omega

/-- The reverse fails. Neighbourhoods of 40 hectares each at 15 and 25 units
per hectare average exactly 20: the guidebook allows them, the plan does not. -/
theorem guidebook_allows_what_the_plan_forbids :
    guidebookAllows 15 40 25 40 ∧ ¬ planAllows 15 25 := by decide

/-- Averaging cannot be had for free: if one neighbourhood is below 20, the
other must be above 20. -/
theorem a_low_neighbourhood_needs_a_high_one (d1 a1 d2 a2 : Nat) (hlow : d1 < 20) (ha : 0 < a1)
    (h : guidebookAllows d1 a1 d2 a2) : 20 < d2 := by
  obtain ⟨_, _, havg⟩ := h
  refine Nat.lt_of_not_le (fun hle => ?_)
  have e1 : d1 * a1 ≤ 19 * a1 := Nat.mul_le_mul_right a1 (by omega)
  have e2 : d2 * a2 ≤ 20 * a2 := Nat.mul_le_mul_right a2 hle
  have e3 : 20 * (a1 + a2) ≤ d1 * a1 + d2 * a2 := havg
  omega

/-- So the averaging allowance has no effect once the plan applies: the plan's
flat minimum of 25 rules out every case the allowance was written for. -/
theorem averaging_allowance_is_dead_under_the_plan (d1 d2 : Nat) (hlow : d1 < 20) :
    ¬ planAllows d1 d2 := by
  intro h
  obtain ⟨h1, _⟩ := h
  omega

end CalgaryPlan.Averaging
