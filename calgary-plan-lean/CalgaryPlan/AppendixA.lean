import CalgaryPlan.Catalogue

/-!
# Appendix A: The New Community Planning Guidebook

Page 5 of the Calgary Plan says the policies in "Appendix A – The New
Community Planning Guidebook" apply to area structure planning in developing
areas, and that the Calgary Plan prevails where the two conflict. The guidebook
is not in the Calgary Plan PDF. John supplied it separately: the City's office
consolidation of Municipal Development Plan Volume 2, Part 1 (39 pages,
consolidated July 2025).

This file is not part of the neutral pass. It compares the two documents on
points chosen by the formalizer after reading both. The guidebook was read in
full but not catalogued policy by policy. The copy used is the current one,
written as part of the Municipal Development Plan the Calgary Plan would
replace. The version finally attached to the Calgary Plan may differ.
-/

namespace CalgaryPlan.AppendixA

/-! ## 1. Policy language

How often each directive word appears in the guidebook (pages 6 to 39),
counted by script. The Calgary Plan defines must, should and may on page 5. -/

def shallInGuidebook : Nat := 71
def mustInGuidebook : Nat := 9
def shouldInGuidebook : Nat := 131
def mayInGuidebook : Nat := 24
def shallInCalgaryPlan : Nat := 0

/-- The guidebook's most common firm word is "shall". The Calgary Plan never
uses "shall" and gives it no definition. -/
theorem shall_is_not_defined_by_the_plan :
    0 < shallInGuidebook ∧ mustInGuidebook < shallInGuidebook ∧ shallInCalgaryPlan = 0 := by decide +kernel

/-! ## 2. Terms and references

Terms the guidebook is built on, with the number of times each appears in the
guidebook and in the Calgary Plan, counted by script. -/

structure Term where
  name : String
  inGuidebook : Nat
  inCalgaryPlan : Nat

def terms : List Term := [
  { name := "Activity Centre", inGuidebook := 22, inCalgaryPlan := 0 },
  { name := "Main Street", inGuidebook := 49, inCalgaryPlan := 0 },
  { name := "Balanced Growth Boundary", inGuidebook := 1, inCalgaryPlan := 0 },
  { name := "Approving Authority", inGuidebook := 6, inCalgaryPlan := 0 },
  { name := "TSPA", inGuidebook := 10, inCalgaryPlan := 0 }
]

/-- None of the guidebook's five structural terms appears in the Calgary Plan. -/
theorem guidebook_terms_absent_from_plan :
    terms.all (fun t => Nat.blt 0 t.inGuidebook && t.inCalgaryPlan == 0) = true := by decide +kernel

/-- Mentions in the guidebook of the Municipal Development Plan (by name or as
MDP), of its Volume 1, of the Calgary Transportation Plan (by name or as CTP),
and of the Calgary Plan. -/
def mdpMentions : Nat := 23
def volume1Mentions : Nat := 10
def ctpMentions : Nat := 6
def calgaryPlanMentions : Nat := 0

/-- The guidebook refers throughout to the plans the Calgary Plan would
replace, and never to the Calgary Plan. -/
theorem guidebook_points_to_the_old_plans :
    0 < mdpMentions ∧ 0 < volume1Mentions ∧ 0 < ctpMentions ∧ calgaryPlanMentions = 0 := by decide +kernel

/-! ## 3. Numbers stated in both documents (typed by hand) -/

/-- Minimum residential density in new communities. Guidebook 2.2 (2)(b),
page 5: a neighbourhood "should" achieve 20 units per gross developable
residential hectare, and an area structure plan may go as low as 15 if another
neighbourhood makes up the average. Calgary Plan 2.2.4 a and 5.1.1 b: the
minimum "must" be 25. -/
def densityInGuidebook : Nat := 20
def densityFloorInGuidebook : Nat := 15
def densityInCalgaryPlan : Nat := 25
theorem density_minimums_differ :
    densityInGuidebook < densityInCalgaryPlan ∧ densityFloorInGuidebook < densityInGuidebook := by decide +kernel

/-- Land within 600 metres of a transit station. Guidebook 2.9, pages 16 and
17: a Transit Station Planning Area covers 600 metres around an LRT or BRT
station and "shall" achieve at least 100 people and jobs per gross developable
hectare. Calgary Plan, pages 18 and 2.2.2 b: Neighbourhood – High Activity
areas are within 600 metres of a transit station and "should" achieve more
than 150. -/
def stationRadiusInGuidebook : Nat := 600
def stationRadiusInCalgaryPlan : Nat := 600
def stationIntensityInGuidebook : Nat := 100
def stationIntensityInCalgaryPlan : Nat := 150
theorem station_radius_agrees : stationRadiusInGuidebook = stationRadiusInCalgaryPlan := by decide +kernel
theorem station_intensity_differs : stationIntensityInGuidebook < stationIntensityInCalgaryPlan := by decide +kernel

/-! ## 4. Same subject, compared for strength

Policies that cover the same subject in both documents, matched by hand. The
list is not exhaustive. Strength: 1 for shall or must, 2 for should, 3 for
may. The Calgary Plan's strength is read from the catalogue. -/

structure Matched where
  subject : String
  guidebookRef : String
  guidebookStrength : Nat
  planSection : Nat
  planLetter : Nat

def matched : List Matched := [
  { subject := "Master drainage plan with an area structure plan", guidebookRef := "3.2.3 (1)(a)", guidebookStrength := 2, planSection := 511, planLetter := 3 },
  { subject := "Development serviced with municipal water and sanitary", guidebookRef := "3.2.1 (1)", guidebookStrength := 1, planSection := 440, planLetter := 5 },
  { subject := "Staged master drainage plan with an outline plan", guidebookRef := "3.2.3 (1)(b)", guidebookStrength := 1, planSection := 513, planLetter := 8 },
  { subject := "Outline plan approved before land use", guidebookRef := "4.2 (1)", guidebookStrength := 2, planSection := 513, planLetter := 10 },
  { subject := "Applicant supplies information at own expense", guidebookRef := "4.2 (3)(a)", guidebookStrength := 1, planSection := 513, planLetter := 9 },
  { subject := "Utility location and capacity to City standards", guidebookRef := "3.2.1 (2)", guidebookStrength := 1, planSection := 440, planLetter := 4 },
  { subject := "Growth application before a land use amendment", guidebookRef := "4.3 (2)(a)", guidebookStrength := 1, planSection := 511, planLetter := 14 },
  { subject := "Fees paid before a growth application is evaluated", guidebookRef := "4.3 (2)(b)", guidebookStrength := 1, planSection := 511, planLetter := 13 },
  { subject := "Sanitary servicing study with an outline plan", guidebookRef := "3.2.2 (2)", guidebookStrength := 3, planSection := 513, planLetter := 8 },
  { subject := "Alternative alignments for infrastructure", guidebookRef := "3.2.2 (3)", guidebookStrength := 3, planSection := 513, planLetter := 4 }
]

def planStrength (num letter : Nat) : Nat :=
  ((catalogue.filter (fun e => e.ch * 100 + e.s1 * 10 + e.s2 == num && e.letter == letter)).map (fun e => e.form)).headD 0

def differing : List Matched := matched.filter (fun m => m.guidebookStrength != planStrength m.planSection m.planLetter)

theorem matched_policy_count : matched.length = 10 := by decide +kernel

/-- Three of the matched policies differ in strength. A master drainage plan:
"should" in the guidebook, "must" in the plan (5.1.1 c). Municipal water and
sanitary servicing: "shall" in the guidebook, "should" in the plan (4.4 e). A
staged master drainage plan with an outline plan: "shall be submitted" in the
guidebook, "may be required" in the plan (5.1.3 h). -/
theorem three_matched_policies_differ_in_strength :
    differing.map (fun m => (m.guidebookStrength, planStrength m.planSection m.planLetter)) = [(2, 1), (1, 2), (1, 3)] := by
  decide +kernel

end CalgaryPlan.AppendixA
