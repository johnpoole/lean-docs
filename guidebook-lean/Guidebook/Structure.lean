/-!
# Structure and stated numbers

The classification system the Guidebook defines, and the numbers it states,
transcribed from the text and figures. Page numbers are printed page numbers.
-/

namespace Guidebook

/-- The urban form categories of Figure 6 (p.22). Page 20: "The urban form
classification system is comprised of fourteen categories". -/
inductive Category where
  | commercialMajor
  | commercialMinor
  | commercialLocal
  | housingMajor
  | housingMinor
  | housingLocal
  | industrialTransition
  | civicRecMajor
  | civicRecMinor
  | civicRecLocal
  | naturalAreas
  | industrialGeneral
  | industrialHeavy
  | regionalCampus

def allCategories : List Category :=
  [Category.commercialMajor, Category.commercialMinor, Category.commercialLocal,
   Category.housingMajor, Category.housingMinor, Category.housingLocal,
   Category.industrialTransition,
   Category.civicRecMajor, Category.civicRecMinor, Category.civicRecLocal,
   Category.naturalAreas,
   Category.industrialGeneral, Category.industrialHeavy,
   Category.regionalCampus]

namespace Category

/-- Neighbourhood Commercial general function (p.24: "three Neighbourhood
Commercial categories"). -/
def isCommercial : Category → Bool
  | .commercialMajor | .commercialMinor | .commercialLocal => true
  | _ => false

/-- Neighbourhood Housing general function (p.38: "three urban form
categories"). -/
def isHousing : Category → Bool
  | .housingMajor | .housingMinor | .housingLocal => true
  | _ => false

/-- Neighbourhood purpose (p.23): Commercial, Housing and Industrial
Transition general functions. -/
def isNeighbourhood : Category → Bool
  | .commercialMajor | .commercialMinor | .commercialLocal
  | .housingMajor | .housingMinor | .housingLocal
  | .industrialTransition => true
  | _ => false

/-- Civic and Recreation general function (p.59: "three Civic and Recreation
categories"). -/
def isCivicRec : Category → Bool
  | .civicRecMajor | .civicRecMinor | .civicRecLocal => true
  | _ => false

/-- Parks and Open Space purpose (p.58). -/
def isParks : Category → Bool
  | .civicRecMajor | .civicRecMinor | .civicRecLocal | .naturalAreas => true
  | _ => false

/-- Industrial purpose (p.64: "divided into two general functions"). -/
def isIndustrial : Category → Bool
  | .industrialGeneral | .industrialHeavy => true
  | _ => false

def isRegionalCampus : Category → Bool
  | .regionalCampus => true
  | _ => false

/-- Categories that Figure 6 gives a Major, Minor or Local activity level. -/
def hasActivityLevel : Category → Bool
  | .commercialMajor | .commercialMinor | .commercialLocal
  | .housingMajor | .housingMinor | .housingLocal
  | .civicRecMajor | .civicRecMinor | .civicRecLocal => true
  | _ => false

end Category

def countCat (p : Category → Bool) : List Category → Nat
  | [] => 0
  | c :: cs => (if p c then 1 else 0) + countCat p cs

def oneIf (b : Bool) : Nat := if b then 1 else 0

/-! ## Stated counts against the enumeration -/

/-- p.20: "fourteen categories". -/
theorem fourteen_categories : allCategories.length = 14 := by decide +kernel

/-- p.24: three Neighbourhood Commercial categories. -/
theorem three_commercial : countCat Category.isCommercial allCategories = 3 := by
  decide +kernel

/-- p.38: three Neighbourhood Housing categories. -/
theorem three_housing : countCat Category.isHousing allCategories = 3 := by
  decide +kernel

/-- p.59: three Civic and Recreation categories. -/
theorem three_civic_rec : countCat Category.isCivicRec allCategories = 3 := by
  decide +kernel

/-- p.64: two Industrial categories. -/
theorem two_industrial : countCat Category.isIndustrial allCategories = 2 := by
  decide +kernel

/-- p.21: four purposes. Every category belongs to exactly one. -/
theorem each_category_has_one_purpose :
    allCategories.all (fun c =>
      oneIf c.isNeighbourhood + oneIf c.isParks + oneIf c.isIndustrial
        + oneIf c.isRegionalCampus == 1) = true := by decide +kernel

/-- p.21: activity levels "only apply to the Neighbourhood and Civic and
Recreation urban form categories". Figure 6 agrees. -/
theorem activity_levels_only_where_stated :
    allCategories.all (fun c =>
      !c.hasActivityLevel || c.isNeighbourhood || c.isCivicRec) = true := by
  decide +kernel

/-- One Neighbourhood category has no activity level in Figure 6:
Neighbourhood Industrial Transition. -/
theorem neighbourhood_without_activity_level :
    countCat (fun c => c.isNeighbourhood && !c.hasActivityLevel) allCategories = 1 := by
  decide +kernel

/-! ## Policy modifiers and where they apply -/

/-- The six policy modifiers (pp.71 to 77), numbered 1 to 6 in the document. -/
inductive Modifier where
  | activeFrontage
  | commercialFlex
  | commercialCluster
  | parksFrontage
  | vehicleOriented
  | comprehensiveSite

def allModifiers : List Modifier :=
  [Modifier.activeFrontage, Modifier.commercialFlex, Modifier.commercialCluster,
   Modifier.parksFrontage, Modifier.vehicleOriented, Modifier.comprehensiveSite]

def Modifier.isVehicleOriented : Modifier → Bool
  | .vehicleOriented => true
  | _ => false

theorem six_modifiers : allModifiers.length = 6 := by decide +kernel

/-- Source 1: the "Applicable Policy Modifiers" list printed on each
category's own page (pp.27 to 67). -/
def byCategoryPage : Category → Modifier → Bool
  | .commercialMajor, .activeFrontage => true
  | .commercialMajor, .commercialFlex => true
  | .commercialMajor, .parksFrontage => true
  | .commercialMajor, .vehicleOriented => true
  | .commercialMajor, .comprehensiveSite => true
  | .commercialMinor, .activeFrontage => true
  | .commercialMinor, .commercialFlex => true
  | .commercialMinor, .parksFrontage => true
  | .commercialMinor, .vehicleOriented => true
  | .commercialMinor, .comprehensiveSite => true
  | .commercialLocal, .parksFrontage => true
  | .commercialLocal, .vehicleOriented => true
  | .commercialLocal, .comprehensiveSite => true
  | .housingMajor, .commercialCluster => true
  | .housingMajor, .parksFrontage => true
  | .housingMajor, .vehicleOriented => true
  | .housingMajor, .comprehensiveSite => true
  | .housingMinor, .commercialCluster => true
  | .housingMinor, .parksFrontage => true
  | .housingMinor, .vehicleOriented => true
  | .housingMinor, .comprehensiveSite => true
  | .housingLocal, .commercialCluster => true
  | .housingLocal, .parksFrontage => true
  | .housingLocal, .vehicleOriented => true
  | .housingLocal, .comprehensiveSite => true
  | .industrialTransition, .parksFrontage => true
  | .industrialTransition, .vehicleOriented => true
  | .industrialTransition, .comprehensiveSite => true
  | .industrialGeneral, .parksFrontage => true
  | .industrialGeneral, .comprehensiveSite => true
  | .industrialHeavy, .comprehensiveSite => true
  | _, _ => false

/-- Source 2: the "Applicable Urban Form Categories" list printed on each
modifier's own page (pp.72 to 77). -/
def byModifierPage : Category → Modifier → Bool
  | c, .activeFrontage =>
    match c with
    | .commercialMajor | .commercialMinor => true
    | _ => false
  | c, .commercialFlex =>
    match c with
    | .commercialMajor | .commercialMinor => true
    | _ => false
  | c, .commercialCluster => c.isHousing
  | c, .parksFrontage =>
    match c with
    | .industrialGeneral => true
    | other => other.isNeighbourhood
  | c, .vehicleOriented => c.isNeighbourhood
  | c, .comprehensiveSite => c.isNeighbourhood || c.isIndustrial

/-- Source 3: the dots in the matrix of Figure 30 (p.70), read from the
image. -/
def byFigure30 : Category → Modifier → Bool
  | .commercialMajor, m =>
    match m with
    | .commercialCluster => false
    | _ => true
  | .commercialMinor, m =>
    match m with
    | .commercialCluster => false
    | _ => true
  | .commercialLocal, m =>
    match m with
    | .parksFrontage | .vehicleOriented | .comprehensiveSite => true
    | _ => false
  | .housingMajor, m =>
    match m with
    | .activeFrontage | .commercialFlex => false
    | _ => true
  | .housingMinor, m =>
    match m with
    | .activeFrontage | .commercialFlex => false
    | _ => true
  | .housingLocal, m =>
    match m with
    | .activeFrontage | .commercialFlex => false
    | _ => true
  | .industrialTransition, m =>
    match m with
    | .parksFrontage | .vehicleOriented | .comprehensiveSite => true
    | _ => false
  | .industrialGeneral, m =>
    match m with
    | .parksFrontage | .comprehensiveSite => true
    | _ => false
  | .industrialHeavy, m =>
    match m with
    | .comprehensiveSite => true
    | _ => false
  | _, _ => false

def agree (f g : Category → Modifier → Bool) : Bool :=
  allCategories.all (fun c => allModifiers.all (fun m => f c m == g c m))

/-- The three places the document states which modifier applies to which
category all agree. -/
theorem applicability_sources_agree :
    (agree byCategoryPage byModifierPage && agree byModifierPage byFigure30) = true := by
  decide +kernel

/-- Source 4: the scope each modifier's own policy "a." gives in words.
2.16 a: Neighbourhood Commercial Major and Minor. 2.17 a: "Neighbourhood
Commercial urban form categories", with no Major or Minor limit. 2.18 a:
Neighbourhood Housing areas. 2.19 a: "Neighbourhood or Industrial General".
2.20 a: Neighbourhood areas. 2.21 a names no category, so it is left equal to
the lists. -/
def byPolicyWording : Category → Modifier → Bool
  | c, .commercialFlex => c.isCommercial
  | c, m => byModifierPage c m

def wordingMismatches : Nat :=
  countCat (fun c =>
    allModifiers.any (fun m => !(byPolicyWording c m == byModifierPage c m))) allCategories

/-- The policy wording and the lists differ for one category: 2.17 a's
wording takes in Neighbourhood Commercial Local, and the lists and Figure 30
leave it out of Commercial Flex. -/
theorem one_wording_mismatch : wordingMismatches = 1 := by decide +kernel

theorem the_mismatch_is_commercial_flex_on_commercial_local :
    (byPolicyWording Category.commercialLocal Modifier.commercialFlex
      && !byModifierPage Category.commercialLocal Modifier.commercialFlex) = true := by
  decide +kernel

/-! ## Scale modifiers -/

/-- p.78: "There are five scale modifiers". -/
inductive Scale where
  | limited
  | low
  | mid
  | high
  | tall

def allScales : List Scale :=
  [Scale.limited, Scale.low, Scale.mid, Scale.high, Scale.tall]

theorem five_scales : allScales.length = 5 := by decide +kernel

/-- The storey figure each scale states in three places: Figure 32 (p.79),
the paragraph above the policy, and the policy itself (2.22 to 2.26). For
Tall it is the minimum; for the others the maximum. -/
structure ScaleFigures where
  figure32 : Nat
  intro : Nat
  policy : Nat

def Scale.figures : Scale → ScaleFigures
  | .limited => ⟨3, 3, 3⟩
  | .low => ⟨6, 6, 6⟩
  | .mid => ⟨12, 12, 12⟩
  | .high => ⟨26, 26, 26⟩
  | .tall => ⟨27, 27, 27⟩

/-- The three statements of each scale's storey figure agree. -/
theorem scale_figures_agree :
    allScales.all (fun s =>
      s.figures.figure32 == s.figures.intro && s.figures.intro == s.figures.policy) = true := by
  decide +kernel

/-- Whether a building of `n` storeys fits a scale. -/
def Scale.permits : Scale → Nat → Bool
  | .limited, n => Nat.ble 1 n && Nat.ble n 3
  | .low, n => Nat.ble 1 n && Nat.ble n 6
  | .mid, n => Nat.ble 1 n && Nat.ble n 12
  | .high, n => Nat.ble 1 n && Nat.ble n 26
  | .tall, n => Nat.ble 27 n

def countScales (p : Scale → Bool) : List Scale → Nat
  | [] => 0
  | s :: ss => (if p s then 1 else 0) + countScales p ss

/-- Heights 1 to 100. -/
def heights : List Nat := (List.range 100).map (fun n => n + 1)

/-- Every height from 1 to 100 storeys fits at least one scale: no gap. -/
theorem no_gap_in_scales :
    heights.all (fun n => allScales.any (fun s => s.permits n)) = true := by
  decide +kernel

/-- No height fits both High and Tall: the 26 and 27 storey limits meet
without overlap. -/
theorem high_and_tall_do_not_overlap :
    heights.all (fun n => !(Scale.high.permits n && Scale.tall.permits n)) = true := by
  decide +kernel

/-- The four capped scales are nested: what fits Limited fits Low, what fits
Low fits Mid, what fits Mid fits High. -/
theorem capped_scales_are_nested :
    heights.all (fun n =>
      (!Scale.limited.permits n || Scale.low.permits n)
      && (!Scale.low.permits n || Scale.mid.permits n)
      && (!Scale.mid.permits n || Scale.high.permits n)) = true := by
  decide +kernel

/-- Because the caps are "or less", a two-storey building fits four of the
five scales. The scales set ceilings; they do not sort buildings into bands. -/
theorem two_storeys_fit_four_scales :
    countScales (fun s => s.permits 2) allScales = 4 := by decide +kernel

/-- Policy 2.26 d applies to "Buildings above 40 storeys". Those fit only the
Tall scale. -/
theorem above_forty_is_tall_only :
    (countScales (fun s => s.permits 41) allScales == 1 && Scale.tall.permits 41) = true := by
  decide +kernel

/-! ## Transit distances (pp.119 to 120 and the Glossary, p.123) -/

/-- Core zone: "within a 200 - 300-metre walk shed of a transit station".
Stated on p.119 and again in the Glossary. -/
def coreZoneMin : Nat := 200
def coreZoneMax : Nat := 300

/-- Transition zone: "up to an additional 300-meter walk shed". Stated on
p.119 and again in the Glossary. -/
def transitionZoneExtra : Nat := 300

/-- Policies 4.3 b and 4.3 c use 600 metres from a transit station. -/
def stationAreaRadius : Nat := 600

/-- The largest core zone plus the transition zone is the 600 metres that
policy 4.3 uses. -/
theorem zones_add_up : coreZoneMax + transitionZoneExtra = stationAreaRadius := by
  decide

/-- Mid-block crossings: where block lengths exceed 120 metres in the core
zone (4.1 a) and 170 metres in the transition zone (4.2 a). The core zone
has the tighter figure. -/
def coreBlockLimit : Nat := 120
def transitionBlockLimit : Nat := 170

theorem core_block_limit_is_tighter : coreBlockLimit < transitionBlockLimit := by decide

end Guidebook
