import CalgaryPlan.Decomposed

/-!
# Every numeric rule, decomposed (lean-docs issues 1, 2 and 5)

Every Calgary Plan policy that sets a number a place has to meet is written
here as a rule: where it applies, and one bound on one quantity. The Act's
reserve limits and two rules from the New Community Planning Guidebook are
added so the three documents can be tested together.

Because each requirement is a bound on a single quantity, whether one rule
implies another, or conflicts with it, can be decided by a small program
(`impliesB`, `conflictB`). The program is proved correct once
(`impliesB_sound`, `conflictB_sound`), so every verdict it gives is a proof.

Not part of the neutral pass. Hand-written. The reading of each policy is the
formalizer's and is stated beside the rule.

Of the 25 policies that contain a number, these are not decomposed because
they do not bound a quantity at a place: 2.1.1 b (city-wide land supply),
2.1.1 g (a comparison between places), 2.2.1 e ("Plus 15" is a name), 2.2.5 q
(five hectares describes parcels, it does not require anything), 2.3.7 b
(which flood maps to use), 4.1 f, 5.1.1 h and 5.1.1 l (list numerals and a
date), 5.3.1 b (when to review the plan).
-/

namespace CalgaryPlan.Rules
open CalgaryPlan.Decomposed (Area Stage)

/-- A place and a proposal for it. The first group of fields is the situation;
the second is what the proposal decides. -/
structure Place where
  area : Area
  stage : Stage
  /-- Metres to the nearest transit station. -/
  toStation : Nat
  nearSlope : Bool
  inFloodFringe : Bool
  newAreaStructurePlan : Bool
  criticalInfrastructure : Bool
  subdivision : Bool
  /-- Size of the parcel being subdivided, in tenths of a hectare. -/
  parcelTenths : Nat
  /-- People and jobs per gross developable hectare. -/
  intensity : Nat
  /-- Housing units per gross developable residential hectare. -/
  density : Nat
  /-- Per cent of housing that is non-market. -/
  nonMarketShare : Nat
  /-- Per cent of travel by transit, walking and wheeling. -/
  sustainableTravelShare : Nat
  /-- Tenths of a hectare of park per 1,000 residents. -/
  parkTenthsPer1000 : Nat
  /-- Metres from housing to a multi-functional park. -/
  toPark : Nat
  /-- Development setback from the top of a slope, in metres. -/
  slopeSetback : Nat
  /-- Flood event the design protects against: 200 means 1:200. -/
  floodLevel : Nat
  /-- Per cent of the land dedicated as municipal and school reserve. -/
  reservePercent : Nat
  /-- 1 if an outline plan is submitted, 0 if not. -/
  outlinePlan : Nat
  deriving Repr

inductive Field where
  | intensity | density | nonMarketShare | sustainableTravelShare | parkTenthsPer1000
  | toPark | slopeSetback | floodLevel | reservePercent | outlinePlan
  deriving DecidableEq, Repr

def Place.get (p : Place) : Field → Nat
  | .intensity => p.intensity
  | .density => p.density
  | .nonMarketShare => p.nonMarketShare
  | .sustainableTravelShare => p.sustainableTravelShare
  | .parkTenthsPer1000 => p.parkTenthsPer1000
  | .toPark => p.toPark
  | .slopeSetback => p.slopeSetback
  | .floodLevel => p.floodLevel
  | .reservePercent => p.reservePercent
  | .outlinePlan => p.outlinePlan

inductive Op where
  | atLeast | atMost | exactly
  deriving DecidableEq, Repr

/-- One bound on one quantity. "Greater than 150" is `atLeast 151`. -/
structure Bound where
  field : Field
  op : Op
  value : Nat
  deriving Repr

def Op.holds : Op → Nat → Nat → Bool
  | .atLeast, b, v => decide (b ≤ v)
  | .atMost, b, v => decide (v ≤ b)
  | .exactly, b, v => decide (v = b)

def Bound.holds (b : Bound) (p : Place) : Bool := b.op.holds b.value (p.get b.field)

inductive Source where
  | plan | act | guidebook
  deriving DecidableEq, Repr

inductive Strength where
  | must | should
  deriving DecidableEq, Repr

structure Rule where
  id : Nat
  ref : String
  source : Source
  strength : Strength
  applies : Place → Bool
  bound : Bound

/-- A place complies with a rule if the rule does not apply or its bound holds. -/
def Rule.ok (r : Rule) (p : Place) : Bool := !r.applies p || r.bound.holds p

theorem ok_of_holds (r : Rule) (p : Place) (h : r.bound.holds p = true) : r.ok p = true := by
  unfold Rule.ok
  rw [h]
  exact Bool.or_true _

theorem holds_of_ok (r : Rule) (p : Place) (ha : r.applies p = true) (hok : r.ok p = true) :
    r.bound.holds p = true := by
  unfold Rule.ok at hok
  rw [ha] at hok
  simpa using hok

/-! ## The decision procedure, and the proof that it is right -/

/-- Does bound `a` guarantee bound `b`? -/
def impliesB (a b : Bound) : Bool :=
  decide (a.field = b.field) &&
  match a.op, b.op with
  | .atLeast, .atLeast => decide (b.value ≤ a.value)
  | .atMost, .atMost => decide (a.value ≤ b.value)
  | .exactly, .atLeast => decide (b.value ≤ a.value)
  | .exactly, .atMost => decide (a.value ≤ b.value)
  | .exactly, .exactly => decide (a.value = b.value)
  | _, _ => false

/-- Can bounds `a` and `b` never hold together? -/
def conflictB (a b : Bound) : Bool :=
  decide (a.field = b.field) &&
  match a.op, b.op with
  | .atLeast, .atMost => decide (b.value < a.value)
  | .atMost, .atLeast => decide (a.value < b.value)
  | .exactly, .atLeast => decide (a.value < b.value)
  | .atLeast, .exactly => decide (b.value < a.value)
  | .exactly, .atMost => decide (b.value < a.value)
  | .atMost, .exactly => decide (a.value < b.value)
  | .exactly, .exactly => decide (a.value ≠ b.value)
  | _, _ => false

/-- If the program says `a` implies `b`, then at every place where `a` holds, `b` holds. -/
theorem impliesB_sound (a b : Bound) (h : impliesB a b = true) (p : Place)
    (ha : a.holds p = true) : b.holds p = true := by
  obtain ⟨fa, oa, va⟩ := a
  obtain ⟨fb, ob, vb⟩ := b
  cases oa <;> cases ob <;>
    simp [impliesB, Bound.holds, Op.holds] at h ha ⊢ <;>
    (try (obtain ⟨hf, hv⟩ := h; subst hf; omega))

/-- If the program says `a` and `b` conflict, then no place satisfies both. -/
theorem conflictB_sound (a b : Bound) (h : conflictB a b = true) (p : Place)
    (ha : a.holds p = true) (hb : b.holds p = true) : False := by
  obtain ⟨fa, oa, va⟩ := a
  obtain ⟨fb, ob, vb⟩ := b
  cases oa <;> cases ob <;>
    simp [conflictB, Bound.holds, Op.holds] at h ha hb <;>
    (try (obtain ⟨hf, hv⟩ := h; subst hf; omega))

/-! ## The rules -/

/-- 2.1.2 c (should): a minimum of 15 per cent non-market housing in each plan area. -/
def nonMarket : Rule :=
  { id := 1, ref := "Plan 2.1.2 c", source := .plan, strength := .should,
    applies := fun _ => true, bound := { field := .nonMarketShare, op := .atLeast, value := 15 } }

/-- 2.2.1 a (should): Greater Downtown achieves at least 60 per cent of travel
by transit, walking and wheeling. -/
def downtownTravel : Rule :=
  { id := 2, ref := "Plan 2.2.1 a", source := .plan, strength := .should,
    applies := fun p => decide (p.area = Area.greaterDowntown),
    bound := { field := .sustainableTravelShare, op := .atLeast, value := 60 } }

/-- 2.2.2 a, b (should): High Activity areas achieve more than 150 people and jobs per hectare. -/
def highIntensity : Rule :=
  { id := 3, ref := "Plan 2.2.2 a, b", source := .plan, strength := .should,
    applies := fun p => decide (p.area = Area.high),
    bound := { field := .intensity, op := .atLeast, value := 151 } }

/-- 2.2.3 a, b (should): Moderate Activity areas achieve more than 100. -/
def moderateIntensity : Rule :=
  { id := 4, ref := "Plan 2.2.3 a, b", source := .plan, strength := .should,
    applies := fun p => decide (p.area = Area.moderate),
    bound := { field := .intensity, op := .atLeast, value := 101 } }

/-- 2.2.4 a (must): Light Activity areas in area structure plans have at least
25 housing units per hectare. -/
def lightDensity : Rule :=
  { id := 5, ref := "Plan 2.2.4 a", source := .plan, strength := .must,
    applies := fun p => decide (p.area = Area.light) && decide (p.stage = Stage.developing),
    bound := { field := .density, op := .atLeast, value := 25 } }

/-- 2.3.7 i (must): new area structure plans protect the flood fringe to the 1:200 level. -/
def floodFringe : Rule :=
  { id := 6, ref := "Plan 2.3.7 i", source := .plan, strength := .must,
    applies := fun p => p.newAreaStructurePlan && p.inFloodFringe,
    bound := { field := .floodLevel, op := .atLeast, value := 200 } }

/-- 2.3.7 l (should): critical and utility infrastructure in flood hazard
areas is designed to at least the 1:200 level. -/
def floodInfrastructure : Rule :=
  { id := 7, ref := "Plan 2.3.7 l", source := .plan, strength := .should,
    applies := fun p => p.criticalInfrastructure && p.inFloodFringe,
    bound := { field := .floodLevel, op := .atLeast, value := 200 } }

/-- 3.1.3 i (should): an 18-metre setback from the top of slope. Read as at least 18. -/
def slopeSetback : Rule :=
  { id := 8, ref := "Plan 3.1.3 i", source := .plan, strength := .should,
    applies := fun p => p.nearSlope, bound := { field := .slopeSetback, op := .atLeast, value := 18 } }

/-- 4.1 c (should): multi-functional parks within 400 metres of all housing units. -/
def parkDistance : Rule :=
  { id := 9, ref := "Plan 4.1 c", source := .plan, strength := .should,
    applies := fun _ => true, bound := { field := .toPark, op := .atMost, value := 400 } }

/-- 4.1 d (should): outside the Greater Downtown, at least two hectares of
local park per 1,000 residents. -/
def parkSupply : Rule :=
  { id := 10, ref := "Plan 4.1 d", source := .plan, strength := .should,
    applies := fun p => !decide (p.area = Area.greaterDowntown),
    bound := { field := .parkTenthsPer1000, op := .atLeast, value := 20 } }

/-- 4.1 e (should): the Greater Downtown has one hectare of park per 1,000 people. -/
def downtownParkSupply : Rule :=
  { id := 11, ref := "Plan 4.1 e", source := .plan, strength := .should,
    applies := fun p => decide (p.area = Area.greaterDowntown),
    bound := { field := .parkTenthsPer1000, op := .atLeast, value := 10 } }

/-- 5.1.1 b (must): in area structure plans the minimum gross residential
density is 25 units per hectare. Read as applying to each residential area. -/
def aspDensity : Rule :=
  { id := 12, ref := "Plan 5.1.1 b", source := .plan, strength := .must,
    applies := fun p => decide (p.stage = Stage.developing),
    bound := { field := .density, op := .atLeast, value := 25 } }

/-- 5.1.3 b i (should): an outline plan is submitted when a parcel of 0.8
hectares or more is subdivided. -/
def outlinePlanNeeded : Rule :=
  { id := 13, ref := "Plan 5.1.3 b", source := .plan, strength := .should,
    applies := fun p => p.subdivision && decide (8 ≤ p.parcelTenths),
    bound := { field := .outlinePlan, op := .atLeast, value := 1 } }

/-- 5.1.4 a (must): the subdivision authority must require that 10 per cent of
the land be dedicated as reserve. Read literally: every subdivision, exactly
10 per cent. The policy ends "in accordance with the provisions of the
Municipal Government Act"; `planReserveWithExemption` below is the other
reading. -/
def planReserve : Rule :=
  { id := 14, ref := "Plan 5.1.4 a", source := .plan, strength := .must,
    applies := fun p => p.subdivision,
    bound := { field := .reservePercent, op := .exactly, value := 10 } }

/-- Act s. 666(2): reserve may not exceed 10 per cent. -/
def actReserveCap : Rule :=
  { id := 15, ref := "Act s. 666(2)", source := .act, strength := .must,
    applies := fun p => p.subdivision,
    bound := { field := .reservePercent, op := .atMost, value := 10 } }

/-- Act s. 663(c): a subdivision authority may not require reserve if the land
to be subdivided is 0.8 hectares or less. -/
def actSmallParcel : Rule :=
  { id := 16, ref := "Act s. 663(c)", source := .act, strength := .must,
    applies := fun p => p.subdivision && decide (p.parcelTenths ≤ 8),
    bound := { field := .reservePercent, op := .exactly, value := 0 } }

/-- Guidebook 2.2 (2)(b) (should): a neighbourhood achieves at least 20 units per hectare. -/
def guidebookDensity : Rule :=
  { id := 17, ref := "Guidebook 2.2 (2)(b)", source := .guidebook, strength := .should,
    applies := fun p => decide (p.stage = Stage.developing),
    bound := { field := .density, op := .atLeast, value := 20 } }

/-- Guidebook 2.9 (3)(a) (shall): within 600 metres of a station, at least 100
people and jobs per hectare. -/
def guidebookStation : Rule :=
  { id := 18, ref := "Guidebook 2.9 (3)(a)", source := .guidebook, strength := .must,
    applies := fun p => decide (p.stage = Stage.developing) && decide (p.toStation ≤ 600),
    bound := { field := .intensity, op := .atLeast, value := 100 } }

def planRules : List Rule :=
  [nonMarket, downtownTravel, highIntensity, moderateIntensity, lightDensity, floodFringe,
   floodInfrastructure, slopeSetback, parkDistance, parkSupply, downtownParkSupply, aspDensity,
   outlinePlanNeeded, planReserve]
def actRules : List Rule := [actReserveCap, actSmallParcel]
def guidebookRules : List Rule := [guidebookDensity, guidebookStation]
def allRules : List Rule := planRules ++ actRules ++ guidebookRules

theorem rule_counts : planRules.length = 14 ∧ allRules.length = 18 := by decide

/-! ## Issue 1: can the plan's numeric rules always be met together?

`comply` leaves the situation alone and sets every decided quantity. -/

def comply (p : Place) : Place :=
  { p with intensity := 200, density := 30, nonMarketShare := 15, sustainableTravelShare := 60,
           parkTenthsPer1000 := 20, toPark := 0, slopeSetback := 18, floodLevel := 200,
           reservePercent := 10, outlinePlan := 1 }

/-- `comply` does not change the situation: the area, the stage, the
distances, the flags and the parcel stay as they were. -/
theorem comply_keeps_the_situation (p : Place) :
    (comply p).area = p.area ∧ (comply p).stage = p.stage ∧ (comply p).toStation = p.toStation
    ∧ (comply p).nearSlope = p.nearSlope ∧ (comply p).inFloodFringe = p.inFloodFringe
    ∧ (comply p).newAreaStructurePlan = p.newAreaStructurePlan
    ∧ (comply p).criticalInfrastructure = p.criticalInfrastructure
    ∧ (comply p).subdivision = p.subdivision ∧ (comply p).parcelTenths = p.parcelTenths :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

/-- In every situation whatever, all fourteen of the plan's numeric rules can
be met at once. So no two of them, and no larger group, conflict anywhere. -/
theorem plan_rules_can_always_be_met (p : Place) : ∀ r, r ∈ planRules → r.ok (comply p) = true := by
  intro r hr
  simp [planRules] at hr
  rcases hr with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
    exact ok_of_holds _ _ rfl

/-- The same proposal also meets the guidebook's two rules and the Act's cap. -/
theorem guidebook_and_cap_also_met (p : Place) :
    guidebookDensity.ok (comply p) = true ∧ guidebookStation.ok (comply p) = true
    ∧ actReserveCap.ok (comply p) = true :=
  ⟨ok_of_holds _ _ rfl, ok_of_holds _ _ rfl, ok_of_holds _ _ rfl⟩

/-- The one pair that cannot both be met. On a subdivision of 0.8 hectares or
less, plan 5.1.4 a read literally requires 10 per cent reserve and Act
s. 663(c) allows none. -/
theorem reserve_conflict_on_small_parcels (p : Place) (hs : p.subdivision = true)
    (hp : p.parcelTenths ≤ 8) : ¬ (planReserve.ok p = true ∧ actSmallParcel.ok p = true) := by
  intro h
  have h1 : planReserve.bound.holds p = true := holds_of_ok planReserve p hs h.1
  have ha : actSmallParcel.applies p = true := by simp [actSmallParcel, hs, hp]
  have h2 : actSmallParcel.bound.holds p = true := holds_of_ok actSmallParcel p ha h.2
  exact conflictB_sound _ _ (by decide) p h1 h2

/-- The other reading of 5.1.4 a: "in accordance with the provisions of the
Municipal Government Act" brings in the Act's exemption, so the rule applies
only to parcels larger than 0.8 hectares. -/
def planReserveWithExemption : Rule :=
  { planReserve with id := 19, applies := fun p => p.subdivision && decide (8 < p.parcelTenths) }

/-- Under that reading the conflict is gone: on a small parcel, zero reserve
satisfies both. -/
theorem no_reserve_conflict_under_the_other_reading (p : Place) (hp : p.parcelTenths ≤ 8) :
    planReserveWithExemption.ok { p with reservePercent := 0 } = true
    ∧ actSmallParcel.ok { p with reservePercent := 0 } = true := by
  refine ⟨?_, ok_of_holds _ _ rfl⟩
  have hn : ¬ (8 < p.parcelTenths) := by omega
  simp [Rule.ok, planReserveWithExemption, planReserve, hn]

/-! ## Issue 2: a model for each area type

The hardest situation: a subdivision of a two-hectare parcel, 300 metres from
a station, beside a slope, in the flood fringe, in a new area structure plan,
with critical infrastructure on it. Every rule that can apply does. -/

def modelFor (a : Area) (s : Stage) : Place :=
  comply { area := a, stage := s, toStation := 300, nearSlope := true, inFloodFringe := true,
           newAreaStructurePlan := true, criticalInfrastructure := true, subdivision := true,
           parcelTenths := 20, intensity := 0, density := 0, nonMarketShare := 0,
           sustainableTravelShare := 0, parkTenthsPer1000 := 0, toPark := 0, slopeSetback := 0,
           floodLevel := 0, reservePercent := 0, outlinePlan := 0 }

/-- For each of the six area types, in developing and redeveloping areas, one
proposal satisfies all eighteen rules from the three documents at once. -/
theorem a_model_exists_for_every_area_type (a : Area) (s : Stage) :
    (allRules.all fun r => r.ok (modelFor a s)) = true := by
  cases a <;> cases s <;> decide +kernel

/-! ## Issue 5: every pair, checked by the program

For every pair of rules that bound the same quantity and can apply to the same
place, the proved-correct program gives a verdict. -/

def pairsOf : List Rule → List (Rule × Rule)
  | [] => []
  | r :: rs => rs.map (fun s => (r, s)) ++ pairsOf rs

/-- Situations to test whether two rules can apply together: every area type
and stage, near and far from a station, small and large parcels, with every
flag set. -/
def situations : List Place :=
  [Area.greaterDowntown, Area.high, Area.moderate, Area.light, Area.industrialCore, Area.industrialMixed].foldr
    (fun a acc =>
      [ { modelFor a Stage.developing with toStation := 300, parcelTenths := 5 },
        { modelFor a Stage.developing with toStation := 5000, parcelTenths := 20 },
        { modelFor a Stage.redeveloping with toStation := 300, parcelTenths := 5 },
        { modelFor a Stage.redeveloping with toStation := 5000, parcelTenths := 20 },
        { modelFor a Stage.developing with toStation := 300, parcelTenths := 20 },
        { modelFor a Stage.developing with toStation := 5000, parcelTenths := 5 } ] ++ acc) []

def overlap (a b : Rule) : Bool := situations.any (fun p => a.applies p && b.applies p)

inductive Verdict where
  | conflict | same | firstStricter | secondStricter | compatible
  deriving DecidableEq, Repr

def verdict (a b : Rule) : Verdict :=
  if conflictB a.bound b.bound then .conflict
  else if impliesB a.bound b.bound && impliesB b.bound a.bound then .same
  else if impliesB a.bound b.bound then .firstStricter
  else if impliesB b.bound a.bound then .secondStricter
  else .compatible

/-- Every pair of rules on the same quantity that can apply together, by rule number. -/
def findings : List (Nat × Nat × Verdict) :=
  (pairsOf allRules).filterMap (fun ab =>
    if decide (ab.1.bound.field = ab.2.bound.field) && overlap ab.1 ab.2
    then some (ab.1.id, ab.2.id, verdict ab.1 ab.2) else none)

/-- The full table, by rule reference, printed during the build. -/
def report : List String :=
  (pairsOf allRules).filterMap (fun ab =>
    if decide (ab.1.bound.field = ab.2.bound.field) && overlap ab.1 ab.2
    then some (ab.1.ref ++ "  vs  " ++ ab.2.ref ++ "  :  " ++ reprStr (verdict ab.1 ab.2)) else none)

#eval report

/-- The whole table. Rule numbers: 3 and 4 the High and Moderate intensity
targets, 5 and 12 the two 25-unit density minimums, 6 and 7 the two flood
rules, 14 the plan's reserve rule, 15 and 16 the Act's cap and small-parcel
exemption, 17 and 18 the guidebook's density and station rules. -/
theorem all_findings :
    findings =
      [(3, 18, .firstStricter), (4, 18, .firstStricter), (5, 12, .same), (5, 17, .firstStricter),
       (6, 7, .same), (12, 17, .firstStricter), (14, 15, .firstStricter), (14, 16, .conflict),
       (15, 16, .secondStricter)] := by decide +kernel

/-- Exactly one pair conflicts: plan 5.1.4 a and Act s. 663(c). -/
theorem exactly_one_conflict :
    (findings.filter (fun f => decide (f.2.2 = Verdict.conflict))).map (fun f => (f.1, f.2.1)) = [(14, 16)] := by
  decide +kernel

end CalgaryPlan.Rules
