import CalgaryPlan.Catalogue

/-!
# Checks

Each section applies one mechanical check to the whole document: cross-
references resolve, names are used consistently, stated numbers agree,
near-identical policies carry the same strength, and statements in the
introductions are matched by policies.

Which kinds of check to run was a choice made by the author of this
formalization, not something the document or the person who asked for it
specified. Within each kind, every instance the script found is listed.
-/

namespace CalgaryPlan

/-! ## 1. Cross-references

Every place the running text cites a map, a figure, a chapter, a policy or an
appendix, found by script. Kinds: 1 map, 2 figure, 3 chapter, 4 policy,
5 appendix. For a policy, `num` packs the section (4.1 is 410, 5.1.4 is 514)
and `letter` is the letter. -/

structure XRef where
  page : Nat
  kind : Nat
  num : Nat
  letter : Nat

def xrefs : List XRef := [
  { page := 5, kind := 5, num := 1, letter := 0 },
  { page := 5, kind := 5, num := 1, letter := 0 },
  { page := 12, kind := 2, num := 2, letter := 0 },
  { page := 17, kind := 1, num := 2, letter := 0 },
  { page := 20, kind := 2, num := 4, letter := 0 },
  { page := 22, kind := 2, num := 5, letter := 0 },
  { page := 28, kind := 2, num := 9, letter := 0 },
  { page := 36, kind := 1, num := 3, letter := 0 },
  { page := 42, kind := 2, num := 11, letter := 0 },
  { page := 44, kind := 1, num := 4, letter := 0 },
  { page := 46, kind := 1, num := 5, letter := 0 },
  { page := 48, kind := 1, num := 6, letter := 0 },
  { page := 50, kind := 1, num := 7, letter := 0 },
  { page := 56, kind := 3, num := 3, letter := 0 },
  { page := 56, kind := 3, num := 3, letter := 0 },
  { page := 56, kind := 4, num := 410, letter := 4 },
  { page := 68, kind := 1, num := 8, letter := 0 },
  { page := 72, kind := 4, num := 514, letter := 1 },
  { page := 74, kind := 1, num := 7, letter := 0 },
  { page := 81, kind := 1, num := 6, letter := 0 },
  { page := 82, kind := 1, num := 6, letter := 0 },
  { page := 83, kind := 1, num := 8, letter := 0 },
  { page := 84, kind := 1, num := 1, letter := 0 },
  { page := 84, kind := 1, num := 2, letter := 0 },
  { page := 88, kind := 1, num := 5, letter := 0 },
  { page := 88, kind := 1, num := 8, letter := 0 },
  { page := 89, kind := 1, num := 5, letter := 0 },
  { page := 89, kind := 1, num := 6, letter := 0 }
]

/-- Maps listed in the contents. -/
def mapsListed : List Nat := [1, 2, 3, 4, 5, 6, 7, 8]
/-- Figures that have a caption in the document. -/
def figuresCaptioned : List Nat := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14]
/-- Chapters. -/
def chapters : List Nat := [1, 2, 3, 4, 5]
/-- Appendices contained in the 96-page file. There are none. -/
def appendicesInFile : List Nat := []

def policyExists (num letter : Nat) : Bool :=
  catalogue.any (fun e => e.ch * 100 + e.s1 * 10 + e.s2 == num && e.letter == letter)

def XRef.resolves (x : XRef) : Bool :=
  (x.kind == 1 && mapsListed.contains x.num) || (x.kind == 2 && figuresCaptioned.contains x.num)
  || (x.kind == 3 && chapters.contains x.num) || (x.kind == 4 && policyExists x.num x.letter)
  || (x.kind == 5 && appendicesInFile.contains x.num)

def dangling : List XRef := xrefs.filter (fun x => !x.resolves)

/-- Number of cross-references found. -/
theorem xref_count : xrefs.length = 28 := by decide +kernel

/-- Two references do not resolve inside this file. Both are on page 5 and
both cite "Appendix A – The New Community Planning Guidebook". The file ends
with the glossary on page 91 and has no appendix. -/
theorem dangling_count : dangling.length = 2
    ∧ dangling.all (fun x => x.kind == 5 && x.page == 5) = true := by decide +kernel

/-- The contents list eight maps and the document captions fourteen figures. -/
theorem maps_and_figures : mapsListed.length = 8 ∧ figuresCaptioned.length = 14 := by decide +kernel

/-- The glossary entry for skeletal roads on page 89 reads "as shown on Map
5 6": two map numbers. Map 5 is the primary transit network and Map 6 is the
road and street network. -/
def skeletalRoadsMapRef : List Nat := [5, 6]
def roadAndStreetNetworkMap : Nat := 6
theorem skeletal_roads_cites_two_maps :
    skeletalRoadsMapRef.length = 2 ∧ skeletalRoadsMapRef.contains roadAndStreetNetworkMap = true
    ∧ skeletalRoadsMapRef.all (fun n => n == roadAndStreetNetworkMap) = false := by decide +kernel

/-! ## 2. Names

How many times each spelling of a land use area's name appears in the PDF
text, counted by script. -/

/-- "Light Activity" is the name in the section heading, the policies and the
figures. "Low Activity" appears on page 14 (twice) and in the glossary entry
for Neighbourhood areas on page 87. -/
def lightActivityUses : Nat := 9
def lowActivityUses : Nat := 3
/-- "Industrial – Mixed" is the name in the headings, policies and figure.
"Industrial – Mixed Use" appears once, on page 14. -/
def industrialMixedUses : Nat := 10
def industrialMixedUseUses : Nat := 1

/-- Two of the six land use areas are each called by two names. -/
theorem two_areas_have_two_names :
    0 < lightActivityUses ∧ 0 < lowActivityUses
    ∧ 0 < industrialMixedUses ∧ 0 < industrialMixedUseUses
    ∧ lowActivityUses = 3 ∧ industrialMixedUseUses = 1 := by decide +kernel

/-- Page 14 says the city structure defines six areas, then names four
neighbourhood categories and two industrial ones. -/
def areasStated : Nat := 6
def neighbourhoodCategoriesNamed : List String :=
  ["Greater Downtown", "Neighbourhood – High Activity", "Neighbourhood – Moderate Activity", "Neighbourhood – Low Activity"]
def industrialCategoriesNamed : List String := ["Industrial – Core", "Industrial – Mixed"]
theorem six_areas_add_up :
    neighbourhoodCategoriesNamed.length + industrialCategoriesNamed.length = areasStated := by decide +kernel

/-! ## 3. Stated numbers

Figures that the document states in more than one place, typed by hand from
the pages cited. -/

/-- Minimum density. 2.2.4 a (page 22): 25 housing units per gross developable
residential hectare. 5.1.1 b (page 67): 25 units per hectare. -/
def densityInLightActivityPolicy : Nat := 25
def densityInAreaStructurePlanPolicy : Nat := 25
theorem minimum_density_agrees : densityInLightActivityPolicy = densityInAreaStructurePlanPolicy := by decide +kernel

/-- Distance to a transit station for High Activity areas: 600 metres on
page 18, again on page 20, and in the transit oriented development indicator
on page 80. -/
def stationDistance : List Nat := [600, 600, 600]
theorem station_distance_agrees : stationDistance.all (fun d => d == 600) = true := by decide +kernel

/-- Intensity targets in people and jobs per gross developable hectare:
High Activity greater than 150 (2.2.2 a, b), Moderate Activity greater than
100 (2.2.3 a, b). -/
def highActivityIntensity : Nat := 150
def moderateActivityIntensity : Nat := 100
theorem intensity_targets_ordered : moderateActivityIntensity < highActivityIntensity := by decide +kernel

/-- Building scales: the maximum storeys in Figure 3 (page 19) and in the
glossary (page 81). The last entry, Highest, is a minimum. -/
def scalesInFigure : List Nat := [3, 6, 12, 26, 27]
def scalesInGlossary : List Nat := [3, 6, 12, 26, 27]
theorem building_scales_agree : scalesInFigure = scalesInGlossary := by decide +kernel

/-- A height meets a scale as the glossary words it: "less than or equal to"
the figure for the first four, "27 storeys or greater" for Highest. -/
def meets (scale height : Nat) : Bool :=
  match scale with
  | 0 => Nat.ble height 3
  | 1 => Nat.ble height 6
  | 2 => Nat.ble height 12
  | 3 => Nat.ble height 26
  | _ => Nat.ble 27 height

def heights : List Nat := (List.range 100).map (fun n => n + 1)
def scaleIds : List Nat := [0, 1, 2, 3, 4]

/-- Every height from 1 to 100 storeys meets at least one scale. -/
theorem no_gap_in_scales : heights.all (fun h => scaleIds.any (fun s => meets s h)) = true := by decide +kernel

/-- As worded, the first four scales are nested, not separate bands: a
three-storey building meets Limited, Low, Mid and High alike. -/
theorem scales_overlap_as_worded : (scaleIds.filter (fun s => meets s 3)).length = 4 := by decide +kernel

/-- Park access. Policy 4.1 c (page 56) says multi-functional parks should be
within 400 metres of all housing units. The park access indicator (page 80)
measures the same thing: 45% now, 65% by 2030, 75% by 2050. -/
def parkDistanceInPolicy : Nat := 400
def parkDistanceInIndicator : Nat := 400
def parkShareInPolicy : Nat := 100
def parkShareTarget2050 : Nat := 75
theorem park_distance_agrees : parkDistanceInPolicy = parkDistanceInIndicator := by decide +kernel
theorem park_target_is_below_the_policy : parkShareTarget2050 < parkShareInPolicy := by decide +kernel

/-- The seven indicators on page 80 that give a baseline, a 2030 target and a
later target, in the table's order. Values are scaled to whole numbers (9.6%
is 96, 10% is 100, 14% is 140). `up` is true when the indicator is meant to
rise. -/
structure Indicator where
  baseline : Nat
  target2030 : Nat
  target2050 : Nat
  up : Bool

def indicators : List Indicator := [
  { baseline := 56000, target2030 := 62000, target2050 := 100000, up := true },   -- Greater Downtown population
  { baseline := 447, target2030 := 750, target2050 := 1450, up := true },         -- hectares restored
  { baseline := 45, target2030 := 65, target2050 := 75, up := true },             -- park access, %
  { baseline := 29, target2030 := 35, target2050 := 50, up := true },             -- housing near a transit station, %
  { baseline := 19, target2030 := 24, target2050 := 40, up := true },             -- trips by walking, wheeling, transit, %
  { baseline := 96, target2030 := 100, target2050 := 140, up := true },           -- tree canopy, tenths of a %
  { baseline := 356, target2030 := 315, target2050 := 285, up := false }          -- litres per person per day (2040)
]

/-- Each indicator moves in one direction from baseline to 2030 to the later target. -/
theorem indicators_move_one_way :
    indicators.all (fun i => if i.up then Nat.blt i.baseline i.target2030 && Nat.blt i.target2030 i.target2050
                             else Nat.blt i.target2050 i.target2030 && Nat.blt i.target2030 i.baseline) = true := by decide +kernel

/-! ## 4. Near-identical policies

Pairs of policies that share at least 60% of their distinct words, found by
script (viewer/cp_lean.py). Each pair is given by the two policies' positions
in the catalogue, counting from 0, and the share of words in common. -/

structure Pair where
  i : Nat
  j : Nat
  shared : Nat

def pairs : List Pair := [
  { i := 45, j := 51, shared := 92 },
  { i := 61, j := 62, shared := 63 },
  { i := 61, j := 72, shared := 93 },
  { i := 62, j := 73, shared := 91 },
  { i := 63, j := 74, shared := 90 },
  { i := 63, j := 84, shared := 83 },
  { i := 64, j := 75, shared := 92 },
  { i := 65, j := 76, shared := 62 },
  { i := 69, j := 79, shared := 100 },
  { i := 71, j := 80, shared := 100 },
  { i := 71, j := 86, shared := 95 },
  { i := 72, j := 73, shared := 63 },
  { i := 74, j := 84, shared := 86 },
  { i := 78, j := 83, shared := 84 },
  { i := 80, j := 86, shared := 95 },
  { i := 291, j := 297, shared := 74 },
  { i := 308, j := 313, shared := 82 },
  { i := 308, j := 328, shared := 72 },
  { i := 309, j := 314, shared := 89 },
  { i := 311, j := 315, shared := 91 },
  { i := 312, j := 316, shared := 67 },
  { i := 313, j := 328, shared := 76 },
  { i := 364, j := 367, shared := 76 },
  { i := 396, j := 397, shared := 67 }
]

def formAt (n : Nat) : Nat := (catalogue.map (fun e => e.form)).getD n 0

/-- Pairs whose two policies carry different strengths. -/
def pairsThatDiffer : List Pair := pairs.filter (fun p => formAt p.i != formAt p.j)

theorem near_identical_pairs : pairs.length = 24 := by decide +kernel

/-- One near-identical pair differs in strength: 5.1.4 e says lands with deep
utility alignments "must not be designated as reserve"; 5.1.4 h says they
"should not be designated as environmental or conservation reserve". -/
theorem one_pair_differs_in_strength :
    pairsThatDiffer.length = 1
    ∧ pairsThatDiffer.all (fun p => formAt p.i == 1 && formAt p.j == 2) = true := by decide +kernel

/-- Pairs that use exactly the same set of words. -/
theorem identical_pairs : (pairs.filter (fun p => p.shared == 100)).length = 2 := by decide +kernel

/-! ## 5. "Must" outside the lettered policies

Sentences that use "must" but are not part of any lettered policy, found by
script. Where the sentence sits in the introduction to one section, that
section is recorded (assigned by hand from the page); otherwise the section
is 0.0.0. -/

structure Statement where
  page : Nat
  quote : String
  ch : Nat
  s1 : Nat
  s2 : Nat

def unletteredMust : List Statement := [
  { page := 5, quote := "structure plans and local area plans must be consistent with the Calgary Plan.", ch := 0, s1 := 0, s2 := 0 },
  { page := 10, quote := "comes with costs and risks that must be strategically managed to ensure it", ch := 2, s1 := 1, s2 := 1 },
  { page := 12, quote := "Calgary’s housing supply must offer options to meet the needs", ch := 2, s1 := 1, s2 := 2 },
  { page := 39, quote := "vibrancy and economic viability, and therefore must be integrated into land use plans,", ch := 3, s1 := 1, s2 := 2 },
  { page := 39, quote := "and water security policies and practices must recognize that water is a scarce", ch := 3, s1 := 1, s2 := 2 },
  { page := 42, quote := "Calgary's mobility system must reflect this by thoughtfully integrating and", ch := 0, s1 := 0, s2 := 0 },
  { page := 56, quote := "Importantly, parks must be multi-functional, responding to diverse recreational", ch := 4, s1 := 1, s2 := 0 },
  { page := 59, quote := "Municipal civic facilities must adapt to the shifting and varied", ch := 4, s1 := 3, s2 := 0 },
  { page := 78, quote := "The Calgary Plan must be consistent with relevant intermunicipal development", ch := 0, s1 := 0, s2 := 0 },
  { page := 79, quote := "over time, and the Calgary Plan must adapt accordingly.", ch := 0, s1 := 0, s2 := 0 },
  { page := 87, quote := "Neighbourhood parks must be no smaller than 1.00 hectare", ch := 0, s1 := 0, s2 := 0 }
]

def sectionHasMustPolicy (ch s1 s2 : Nat) : Bool :=
  catalogue.any (fun e => e.ch == ch && e.s1 == s1 && e.s2 == s2 && e.form == 1)

theorem unlettered_must_count : unletteredMust.length = 11 := by decide +kernel

/-- Two of these sit in the introduction to a section that has no "must"
policy of its own: housing (2.1.2, page 12) and the park system (4.1,
page 56). -/
theorem intro_must_without_must_policy :
    (unletteredMust.filter (fun s => s.ch != 0 && !(sectionHasMustPolicy s.ch s.s1 s.s2))).map (fun s => s.page) = [12, 56] := by
  decide +kernel

end CalgaryPlan
