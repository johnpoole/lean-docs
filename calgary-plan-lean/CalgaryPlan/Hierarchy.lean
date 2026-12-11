import CalgaryPlan.Rules

/-!
# The plan hierarchy as types (lean-docs issue 3)

Act s. 638 and page 5 of the plan set an order: the Act, the Calgary Plan,
area structure plans, outline plans. Here a lower plan is a type that cannot
be built without a proof that it meets every firm rule above it. An
inconsistent plan is not a plan that fails a check. It cannot be written.

Not part of the neutral pass. Hand-written.
-/

namespace CalgaryPlan.Hierarchy
open CalgaryPlan.Rules
open CalgaryPlan.Decomposed (Area Stage)

/-- A plan made of places, under a set of rules. The second field is a proof
that every place meets every rule. -/
structure PlanUnder (above : List Rule) where
  places : List Place
  conforms : (places.all fun p => above.all fun r => r.ok p) = true

/-- What sits above an area structure plan: the Act's rules and the Calgary
Plan's "must" rules. ("Should" rules allow exceptions, so they are left out.) -/
def aboveAnAreaStructurePlan : List Rule :=
  [actReserveCap, actSmallParcel, lightDensity, floodFringe, aspDensity, planReserve]

/-- That list is exactly the Act's rules plus the plan's "must" rules. -/
theorem above_is_act_plus_plan_musts :
    aboveAnAreaStructurePlan.map (fun r => r.id)
      = (actRules ++ planRules.filter (fun r => decide (r.strength = Strength.must))).map (fun r => r.id) := by
  decide +kernel

abbrev AreaStructurePlan := PlanUnder aboveAnAreaStructurePlan

/-- A worked example: three areas, each a two-hectare subdivision. It exists
because the proof goes through. -/
def exampleAreaStructurePlan : AreaStructurePlan :=
  { places := [modelFor Area.light Stage.developing, modelFor Area.moderate Stage.developing,
               modelFor Area.high Stage.developing],
    conforms := by decide +kernel }

theorem example_has_three_places : exampleAreaStructurePlan.places.length = 3 := by decide +kernel

/-- A Light Activity area in a developing area at 22 units per hectare. -/
def tooSparse : Place := { modelFor Area.light Stage.developing with density := 22 }

/-- No area structure plan can contain it. -/
theorem no_area_structure_plan_contains_22 (asp : AreaStructurePlan) : tooSparse ∉ asp.places := by
  intro hmem
  have h2 : (aboveAnAreaStructurePlan.all fun r => r.ok tooSparse) = true :=
    (List.all_eq_true.mp asp.conforms) tooSparse hmem
  exact absurd h2 (by decide +kernel)

/-- With 5.1.4 a read literally, no area structure plan can contain a
subdivision of 0.8 hectares or less at all: the Act and the plan cannot both
be satisfied there. -/
theorem no_area_structure_plan_has_a_small_subdivision (asp : AreaStructurePlan) (p : Place)
    (hp : p ∈ asp.places) (hs : p.subdivision = true) (hsmall : p.parcelTenths ≤ 8) : False := by
  have hall : (aboveAnAreaStructurePlan.all fun r => r.ok p) = true :=
    (List.all_eq_true.mp asp.conforms) p hp
  have h := List.all_eq_true.mp hall
  have h1 : planReserve.ok p = true := h planReserve (by simp [aboveAnAreaStructurePlan])
  have h2 : actSmallParcel.ok p = true := h actSmallParcel (by simp [aboveAnAreaStructurePlan])
  exact reserve_conflict_on_small_parcels p hs hsmall ⟨h1, h2⟩

/-- An outline plan sits under one particular area structure plan: its type
names that plan, and every place in it must be a place of that plan. -/
structure OutlinePlan (asp : AreaStructurePlan) where
  places : List Place
  within : ∀ p, p ∈ places → p ∈ asp.places

/-- So an outline plan inherits conformity without being checked again. -/
theorem outline_plan_inherits (asp : AreaStructurePlan) (op : OutlinePlan asp) (p : Place)
    (hp : p ∈ op.places) (r : Rule) (hr : r ∈ aboveAnAreaStructurePlan) : r.ok p = true := by
  have hall : (aboveAnAreaStructurePlan.all fun r => r.ok p) = true :=
    (List.all_eq_true.mp asp.conforms) p (op.within p hp)
  exact (List.all_eq_true.mp hall) r hr

end CalgaryPlan.Hierarchy
