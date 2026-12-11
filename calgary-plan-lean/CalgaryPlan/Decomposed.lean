/-!
# Section 2.2 decomposed: the density and intensity rules as logic

The catalogue records which words each policy uses. This file goes one step
further for a handful of policies that state numbers: it writes each one as a
rule with two parts (where it applies, what it requires) and writes the plan's
own definitions of "must" and "should" (page 5) as logic. Lean then proves how
the rules relate. These are proofs, not counts.

Not part of the neutral pass. Which policies to decompose, and how to read
each one, was chosen by the formalizer. The readings are stated beside each
rule so they can be disputed.

Hand-written, not generated.
-/

namespace CalgaryPlan.Decomposed

/-- The six land use areas of section 2.2. -/
inductive Area where
  | greaterDowntown | high | moderate | light | industrialCore | industrialMixed
  deriving DecidableEq, Repr

/-- Developing areas are planned by area structure plans, redeveloping areas
by local area plans. -/
inductive Stage where
  | developing | redeveloping
  deriving DecidableEq, Repr

/-- The facts about a piece of land that these rules look at. -/
structure Site where
  area : Area
  stage : Stage
  /-- People and jobs per gross developable hectare. -/
  intensity : Nat
  /-- Housing units per gross developable residential hectare. -/
  density : Nat
  /-- Metres to the nearest transit station. -/
  toStation : Nat
  /-- Metres to the primary transit network. -/
  toPrimaryTransit : Nat

/-- A rule in two parts: where it applies, and what it requires there. -/
structure Rule where
  applies : Site → Prop
  requires : Site → Prop

/-! ## The plan's definitions, page 5

"Must means the policy applies to all situations, without exception."
"Should means the policy applies to all situations, unless it can be clearly
demonstrated to the satisfaction of The City that the policy is not
reasonable, practical or feasible in a given situation."

`binding` stands for: no such demonstration has been made for this site. -/

def Must (r : Rule) (s : Site) : Prop := r.applies s → r.requires s

def Should (binding : Prop) (r : Rule) (s : Site) : Prop := r.applies s → binding → r.requires s

/-! ## Equivalent ways of saying the same thing -/

/-- Anything that satisfies a rule as a "must" satisfies it as a "should". -/
theorem must_implies_should (r : Rule) (s : Site) (binding : Prop) :
    Must r s → Should binding r s := by
  intro h a _
  exact h a

/-- Where no exemption has been demonstrated, "should" and "must" are the same. -/
theorem should_is_must_when_binding (r : Rule) (s : Site) (binding : Prop) (hb : binding) :
    Should binding r s ↔ Must r s := by
  constructor
  · intro h a
    exact h a hb
  · intro h a _
    exact h a

/-- A "should" is a "must" that applies to fewer sites: only those with no
demonstrated exemption. -/
theorem should_is_must_on_fewer_sites (r : Rule) (s : Site) (binding : Prop) :
    Should binding r s
      ↔ Must { applies := fun x => r.applies x ∧ binding, requires := r.requires } s := by
  constructor
  · intro h a
    have a' : r.applies s ∧ binding := a
    exact h a'.1 a'.2
  · intro h a b
    exact h ⟨a, b⟩

/-- A "must" whose requirement is worded "if feasible, X" is the same rule as
a "should" requiring X. This is the shape of the four must-policies that carry
a conditional phrase (4.6 e, 5.1.1 e, 5.1.2 a, 5.1.4 d): the condition does
the work the plan's definition gives to "should". -/
theorem must_if_feasible_is_should (applies requires : Site → Prop) (feasible : Prop) (s : Site) :
    Must { applies := applies, requires := fun x => feasible → requires x } s
      ↔ Should feasible { applies := applies, requires := requires } s := by
  constructor
  · intro h a f
    exact h a f
  · intro h a f
    exact h a f

/-! ## The rules -/

/-- 2.2.2 a and b (should): High Activity areas achieve intensities greater
than 150 people and jobs per gross developable hectare. -/
def highIntensity : Rule :=
  { applies := fun s => s.area = Area.high, requires := fun s => 150 < s.intensity }

/-- 2.2.3 a and b (should): Moderate Activity areas achieve intensities
greater than 100. -/
def moderateIntensity : Rule :=
  { applies := fun s => s.area = Area.moderate, requires := fun s => 100 < s.intensity }

/-- 2.2.4 a (must): area structure plans identify Light Activity areas as
having a minimum density of 25 housing units per gross developable
residential hectare. -/
def lightDensity : Rule :=
  { applies := fun s => s.area = Area.light ∧ s.stage = Stage.developing,
    requires := fun s => 25 ≤ s.density }

/-- 5.1.1 b (must): in area structure plans the minimum gross residential
density must be 25 units per hectare. Reading: it applies to each residential
area in a developing area. If it is instead an average across a whole plan,
the two theorems that use this rule do not follow. -/
def aspDensity : Rule :=
  { applies := fun s => s.stage = Stage.developing, requires := fun s => 25 ≤ s.density }

/-! ## What follows inside the plan -/

/-- No site is subject to both intensity targets: an area is one type. -/
theorem never_both_targets (s : Site) :
    ¬ (highIntensity.applies s ∧ moderateIntensity.applies s) := by
  intro h
  have h1 : s.area = Area.high := h.1
  have h2 : s.area = Area.moderate := h.2
  rw [h1] at h2
  cases h2

/-- Meeting the High Activity target always meets the Moderate one. -/
theorem high_target_meets_moderate (i : Nat) (h : 150 < i) : 100 < i := by
  omega

/-- Two sites, identical except for the label on the map. Both are 300 metres
from a station and 300 metres from the primary transit network, so both fit
the description of a High Activity area ("within 600 metres of a transit
station") and of a Moderate one ("typically within 400 metres of the primary
transit network"). Both plan for 120 people and jobs per hectare. -/
def siteA : Site :=
  { area := Area.high, stage := Stage.redeveloping, intensity := 120, density := 0,
    toStation := 300, toPrimaryTransit := 300 }
def siteB : Site := { siteA with area := Area.moderate }

/-- Location does not settle which target applies. The same land at the same
intensity fails the target under one label and meets it under the other. The
map decides, not the distances in the text. -/
theorem location_does_not_settle_the_target :
    siteA.toStation ≤ 600 ∧ siteA.toPrimaryTransit ≤ 400
    ∧ siteB.toStation ≤ 600 ∧ siteB.toPrimaryTransit ≤ 400
    ∧ siteA.intensity = siteB.intensity
    ∧ ¬ Must highIntensity siteA ∧ Must moderateIntensity siteB := by
  refine ⟨by decide, by decide, by decide, by decide, rfl, ?_, ?_⟩
  · intro h
    have h2 : 150 < siteA.intensity := h rfl
    exact absurd h2 (by decide)
  · intro _
    show 100 < siteB.intensity
    decide

/-- Policy 2.2.4 a adds nothing that 5.1.1 b does not already require: any
site that satisfies the area structure plan minimum satisfies the Light
Activity minimum. (Depends on the reading of 5.1.1 b given above.) -/
theorem light_density_follows_from_asp_density (s : Site) :
    Must aspDensity s → Must lightDensity s := by
  intro h a
  have a' : s.area = Area.light ∧ s.stage = Stage.developing := a
  exact h a'.2

/-! ## The plan against Appendix A

The New Community Planning Guidebook, supplied separately. -/

/-- Guidebook 2.2 (2)(b), should: a neighbourhood achieves at least 20 units
per gross developable residential hectare. -/
def guidebookDensity : Rule :=
  { applies := fun s => s.stage = Stage.developing, requires := fun s => 20 ≤ s.density }

/-- Guidebook 2.9 (3)(a), shall: development within a Transit Station
Planning Area (600 metres of a station) achieves at least 100 people and jobs
per gross developable hectare. -/
def guidebookStation : Rule :=
  { applies := fun s => s.stage = Stage.developing ∧ s.toStation ≤ 600,
    requires := fun s => 100 ≤ s.intensity }

/-- The two density rules do not conflict. Meeting the plan's 25 always meets
the guidebook's 20. -/
theorem plan_density_meets_guidebook (s : Site) :
    Must aspDensity s → Must guidebookDensity s := by
  intro h a
  have h2 : 25 ≤ s.density := h a
  show 20 ≤ s.density
  omega

/-- A new neighbourhood at 22 units per hectare. -/
def siteC : Site :=
  { area := Area.light, stage := Stage.developing, intensity := 0, density := 22,
    toStation := 5000, toPrimaryTransit := 5000 }

/-- The reverse fails: 22 units per hectare satisfies the guidebook and breaks
the plan. So the guidebook's density rule has no effect once the plan applies. -/
theorem guidebook_density_is_not_enough :
    Must guidebookDensity siteC ∧ ¬ Must aspDensity siteC := by
  refine ⟨?_, ?_⟩
  · intro _
    show 20 ≤ siteC.density
    decide
  · intro h
    have h2 : 25 ≤ siteC.density := h rfl
    exact absurd h2 (by decide)

/-- Near stations the same holds: a High Activity area that meets the plan's
target of more than 150 meets the guidebook's minimum of 100. -/
theorem plan_station_target_meets_guidebook (s : Site) (hHigh : s.area = Area.high) :
    Must highIntensity s → Must guidebookStation s := by
  intro h _
  have h2 : 150 < s.intensity := h hHigh
  show 100 ≤ s.intensity
  omega

end CalgaryPlan.Decomposed
