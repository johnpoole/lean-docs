/-!
# Catalogue: every lettered policy in the Guidebook, in document order

Source: The Guidebook for Great Communities, City of Calgary, proposed
March 2020 (147-page PDF). Page numbers are the printed page numbers.

This is the neutral pass. Nothing here tests a question chosen in advance.
The unit is the document's own: one entry per lettered policy (2.1 a through
4.4 o). Each entry records where it is, a short verbatim quote, and which
directive words the policy uses.

The Guidebook defines the force of its own words in policy 4.4:
* 4.4 m: policies that use "should" apply in all situations unless it is
  clearly demonstrated that the policy is not reasonable, practical or
  feasible.
* 4.4 n: policies that use "shall", "will", "must" or "require" apply to all
  situations without exception.
It gives no rule for "may", "encouraged", "consider" or "explore", or for
policies that use none of these words.

Coding rules, applied by hand to every policy:
* A word is recorded when the policy or any of its sub-items uses it as the
  directive. "should be considered" and "should be encouraged" are recorded
  as "should". "may be required" is recorded as "may". The noun
  "requirements" is not recorded.
* "consider" also covers "explore".
* Every quote was checked by script to appear verbatim in the PDF text.
-/

namespace Guidebook

structure Entry where
  /-- Chapter number: 2, 3 or 4. -/
  ch : Nat
  /-- Policy number within the chapter, so 2.17 has ch 2 and sec 17. -/
  sec : Nat
  /-- Letter as a number: a is 1, b is 2, and so on. -/
  letter : Nat
  /-- Printed page number. -/
  page : Nat
  /-- A short verbatim quote identifying the policy. -/
  quote : String
  shall : Bool
  must : Bool
  will : Bool
  require : Bool
  should : Bool
  may : Bool
  encourage : Bool
  discourage : Bool
  consider : Bool

namespace Entry

/-- Uses "shall", "must" or "require". -/
def strict (e : Entry) : Bool := e.shall || e.must || e.require

/-- Uses any word that policy 4.4 n lists, read literally: "shall", "will",
"must" or "require". -/
def literalMandatory (e : Entry) : Bool := e.strict || e.will

/-- Uses at least one word whose force policy 4.4 defines. -/
def definedForce (e : Entry) : Bool := e.literalMandatory || e.should

/-- Uses none of the nine directive words at all. -/
def noDirectiveWord (e : Entry) : Bool :=
  !(e.shall || e.must || e.will || e.require || e.should || e.may
    || e.encourage || e.discourage || e.consider)

end Entry

def catalogue : List Entry := [
  -- 2.1 a
  { ch := 2, sec := 1, letter := 1, page := 19,
    quote := "Direct a greater share of growth and the highest intensities to Activity Centres",
    shall := false, must := false, will := false, require := false, should := false, may := false, encourage := false, discourage := false, consider := false },
  -- 2.1 b
  { ch := 2, sec := 1, letter := 2, page := 19,
    quote := "Support areas with high-quality transit service and infrastructure",
    shall := false, must := false, will := false, require := false, should := true, may := false, encourage := false, discourage := false, consider := false },
  -- 2.1 c
  { ch := 2, sec := 1, letter := 3, page := 19,
    quote := "Concentrate people and jobs at densities that support transit",
    shall := false, must := false, will := false, require := false, should := false, may := false, encourage := false, discourage := false, consider := false },
  -- 2.1 d
  { ch := 2, sec := 1, letter := 4, page := 19,
    quote := "Provide diverse employment opportunities that are easily accessible",
    shall := false, must := false, will := false, require := false, should := false, may := false, encourage := false, discourage := false, consider := false },
  -- 2.1 e
  { ch := 2, sec := 1, letter := 5, page := 19,
    quote := "Support development of a broad range of industrial opportunities",
    shall := false, must := false, will := false, require := false, should := false, may := false, encourage := false, discourage := false, consider := false },
  -- 2.1 f
  { ch := 2, sec := 1, letter := 6, page := 19,
    quote := "Support locating housing opportunities and employment concentrations close to each other",
    shall := false, must := false, will := false, require := false, should := false, may := false, encourage := false, discourage := false, consider := false },
  -- 2.1 g
  { ch := 2, sec := 1, letter := 7, page := 19,
    quote := "Direct new development to locations that optimize public infrastructure",
    shall := false, must := false, will := false, require := false, should := false, may := false, encourage := false, discourage := false, consider := false },
  -- 2.2 a
  { ch := 2, sec := 2, letter := 1, page := 28,
    quote := "Neighbourhood Commercial Major should identify areas of a community that will have",
    shall := false, must := false, will := true, require := false, should := true, may := false, encourage := false, discourage := false, consider := false },
  -- 2.2 b
  { ch := 2, sec := 2, letter := 2, page := 28,
    quote := "Neighbourhood Commercial Major areas are likely to include Main Streets",
    shall := false, must := false, will := false, require := false, should := false, may := false, encourage := false, discourage := false, consider := false },
  -- 2.2 c
  { ch := 2, sec := 2, letter := 3, page := 28,
    quote := "Development in Neighbourhood Commercial Major areas should provide",
    shall := false, must := false, will := false, require := false, should := true, may := true, encourage := false, discourage := false, consider := false },
  -- 2.2 d
  { ch := 2, sec := 2, letter := 4, page := 28,
    quote := "Neighbourhood Commercial Major areas support housing and offices on",
    shall := false, must := false, will := false, require := false, should := false, may := false, encourage := false, discourage := false, consider := false },
  -- 2.3 a
  { ch := 2, sec := 3, letter := 1, page := 32,
    quote := "Neighbourhood Commercial Minor should identify areas of a community that will have",
    shall := false, must := false, will := true, require := false, should := true, may := false, encourage := false, discourage := false, consider := false },
  -- 2.3 b
  { ch := 2, sec := 3, letter := 2, page := 32,
    quote := "Neighbourhood Commercial Minor should identify areas within a community that are a focus",
    shall := false, must := false, will := false, require := false, should := true, may := true, encourage := false, discourage := false, consider := false },
  -- 2.3 c
  { ch := 2, sec := 3, letter := 3, page := 32,
    quote := "Development in Neighbourhood Commercial Minor areas should provide",
    shall := false, must := false, will := false, require := false, should := true, may := true, encourage := false, discourage := false, consider := false },
  -- 2.3 d
  { ch := 2, sec := 3, letter := 4, page := 32,
    quote := "Neighbourhood Commercial Minor areas support housing and offices on",
    shall := false, must := false, will := false, require := false, should := false, may := false, encourage := false, discourage := false, consider := false },
  -- 2.4 a
  { ch := 2, sec := 4, letter := 1, page := 36,
    quote := "Neighbourhood Commercial Local should identify areas of a community that will",
    shall := false, must := false, will := true, require := false, should := true, may := true, encourage := false, discourage := false, consider := false },
  -- 2.4 b
  { ch := 2, sec := 4, letter := 2, page := 36,
    quote := "Areas identified as Neighbourhood Commercial Local should be located to generally perform",
    shall := false, must := false, will := false, require := false, should := true, may := false, encourage := false, discourage := false, consider := false },
  -- 2.4 c
  { ch := 2, sec := 4, letter := 3, page := 36,
    quote := "Development in Neighbourhood Commercial Local areas should provide",
    shall := false, must := false, will := false, require := false, should := true, may := true, encourage := false, discourage := false, consider := false },
  -- 2.4 d
  { ch := 2, sec := 4, letter := 4, page := 36,
    quote := "Neighbourhood Commercial Local areas support housing and offices along the street",
    shall := false, must := false, will := false, require := false, should := false, may := false, encourage := false, discourage := false, consider := false },
  -- 2.5 a
  { ch := 2, sec := 5, letter := 1, page := 42,
    quote := "Neighbourhood Housing Major should identify areas of a community that will have",
    shall := false, must := false, will := true, require := false, should := true, may := false, encourage := false, discourage := false, consider := false },
  -- 2.5 b
  { ch := 2, sec := 5, letter := 2, page := 42,
    quote := "Neighbourhood Housing Major areas are the most likely to have commercial opportunities",
    shall := false, must := false, will := false, require := false, should := false, may := false, encourage := false, discourage := false, consider := false },
  -- 2.5 c
  { ch := 2, sec := 5, letter := 3, page := 42,
    quote := "Development in Neighbourhood Housing Major areas should",
    shall := false, must := false, will := false, require := false, should := true, may := false, encourage := false, discourage := false, consider := false },
  -- 2.6 a
  { ch := 2, sec := 6, letter := 1, page := 46,
    quote := "Neighbourhood Housing Minor should identify areas of a community that will have",
    shall := false, must := false, will := true, require := false, should := true, may := false, encourage := false, discourage := false, consider := false },
  -- 2.6 b
  { ch := 2, sec := 6, letter := 2, page := 46,
    quote := "Neighbourhood Housing Minor areas may provide important connections",
    shall := false, must := false, will := false, require := false, should := false, may := true, encourage := false, discourage := false, consider := false },
  -- 2.6 c
  { ch := 2, sec := 6, letter := 3, page := 46,
    quote := "Development in Neighbourhood Housing Minor areas should",
    shall := false, must := false, will := false, require := false, should := true, may := false, encourage := false, discourage := false, consider := false },
  -- 2.7 a
  { ch := 2, sec := 7, letter := 1, page := 50,
    quote := "Neighbourhood Housing Local should identify areas of a community that will have",
    shall := false, must := false, will := true, require := false, should := true, may := false, encourage := false, discourage := false, consider := false },
  -- 2.7 b
  { ch := 2, sec := 7, letter := 2, page := 50,
    quote := "Areas identified as Neighbourhood Housing Local will sometimes have higher residential densities",
    shall := false, must := false, will := true, require := false, should := false, may := false, encourage := false, discourage := false, consider := false },
  -- 2.7 c
  { ch := 2, sec := 7, letter := 3, page := 50,
    quote := "Development in Neighbourhood Housing Local areas should",
    shall := false, must := false, will := false, require := false, should := true, may := false, encourage := false, discourage := false, consider := false },
  -- 2.8 a
  { ch := 2, sec := 8, letter := 1, page := 56,
    quote := "Neighbourhood Industrial Transition should identify areas of a community that will have",
    shall := false, must := false, will := true, require := false, should := true, may := false, encourage := false, discourage := false, consider := false },
  -- 2.8 b
  { ch := 2, sec := 8, letter := 2, page := 56,
    quote := "Neighbourhood Industrial Transition should be located between Industrial General areas",
    shall := false, must := false, will := false, require := false, should := true, may := false, encourage := false, discourage := false, consider := false },
  -- 2.8 c
  { ch := 2, sec := 8, letter := 3, page := 56,
    quote := "Neighbourhood Industrial Transition should be limited to strategic locations",
    shall := false, must := false, will := false, require := false, should := true, may := false, encourage := false, discourage := false, consider := false },
  -- 2.8 d
  { ch := 2, sec := 8, letter := 4, page := 56,
    quote := "Neighbourhood Industrial Transition areas should provide strong pedestrian and cycling routes",
    shall := false, must := false, will := false, require := false, should := true, may := false, encourage := false, discourage := false, consider := false },
  -- 2.8 e
  { ch := 2, sec := 8, letter := 5, page := 56,
    quote := "combine industrial working spaces with housing",
    shall := false, must := false, will := false, require := false, should := true, may := false, encourage := false, discourage := false, consider := false },
  -- 2.8 f
  { ch := 2, sec := 8, letter := 6, page := 56,
    quote := "These areas should accommodate office and small- to medium-format retail",
    shall := false, must := false, will := false, require := false, should := true, may := false, encourage := false, discourage := false, consider := false },
  -- 2.8 g
  { ch := 2, sec := 8, letter := 7, page := 56,
    quote := "Development in Neighbourhood Industrial Transition is encouraged to",
    shall := false, must := false, will := false, require := false, should := false, may := false, encourage := true, discourage := false, consider := false },
  -- 2.9 a
  { ch := 2, sec := 9, letter := 1, page := 60,
    quote := "Major urban form should identify parks and open spaces that have the following characteristics",
    shall := false, must := false, will := false, require := false, should := true, may := false, encourage := false, discourage := false, consider := false },
  -- 2.9 b
  { ch := 2, sec := 9, letter := 2, page := 60,
    quote := "Parks Civic and Recreation Major identifies parks and open space that are located to be accessible",
    shall := false, must := false, will := false, require := false, should := false, may := false, encourage := false, discourage := false, consider := false },
  -- 2.9 c
  { ch := 2, sec := 9, letter := 3, page := 60,
    quote := "Some parks and open space in this category may be appropriate in, or adjacent to, industrial areas",
    shall := false, must := false, will := false, require := false, should := false, may := true, encourage := false, discourage := false, consider := false },
  -- 2.9 d
  { ch := 2, sec := 9, letter := 4, page := 60,
    quote := "Parks Civic and Recreation Major areas should",
    shall := false, must := false, will := false, require := false, should := true, may := false, encourage := false, discourage := false, consider := false },
  -- 2.9 e
  { ch := 2, sec := 9, letter := 5, page := 60,
    quote := "Parks Civic and Recreation Major areas should consider accommodating",
    shall := false, must := false, will := false, require := false, should := true, may := false, encourage := false, discourage := false, consider := true },
  -- 2.10 a
  { ch := 2, sec := 10, letter := 1, page := 61,
    quote := "Minor should identify parks and open spaces that will have the following characteristics",
    shall := false, must := false, will := true, require := false, should := true, may := false, encourage := false, discourage := false, consider := false },
  -- 2.10 b
  { ch := 2, sec := 10, letter := 2, page := 61,
    quote := "Parks should be located to maximize proximity for residents and visitors",
    shall := false, must := false, will := false, require := false, should := true, may := false, encourage := false, discourage := false, consider := false },
  -- 2.10 c
  { ch := 2, sec := 10, letter := 3, page := 61,
    quote := "Parks Civic and Recreation Minor areas should",
    shall := false, must := false, will := false, require := false, should := true, may := false, encourage := false, discourage := false, consider := false },
  -- 2.10 d
  { ch := 2, sec := 10, letter := 4, page := 61,
    quote := "Parks Civic and Recreation Minor areas should consider accommodating",
    shall := false, must := false, will := false, require := false, should := true, may := false, encourage := false, discourage := false, consider := true },
  -- 2.11 a
  { ch := 2, sec := 11, letter := 1, page := 62,
    quote := "Local identifies parks and open spaces that will have the following characteristics",
    shall := false, must := false, will := true, require := false, should := false, may := false, encourage := false, discourage := false, consider := false },
  -- 2.11 b
  { ch := 2, sec := 11, letter := 2, page := 62,
    quote := "Parks Civic and Recreation Local should be located in proximity to the local users",
    shall := false, must := false, will := false, require := false, should := true, may := false, encourage := false, discourage := false, consider := false },
  -- 2.11 c
  { ch := 2, sec := 11, letter := 3, page := 62,
    quote := "Parks Civic and Recreation Local areas should",
    shall := false, must := false, will := false, require := false, should := true, may := false, encourage := true, discourage := false, consider := false },
  -- 2.12 a
  { ch := 2, sec := 12, letter := 1, page := 63,
    quote := "Parks Natural Areas identifies places that will have the following characteristics",
    shall := false, must := false, will := true, require := false, should := false, may := false, encourage := false, discourage := false, consider := false },
  -- 2.12 b
  { ch := 2, sec := 12, letter := 2, page := 63,
    quote := "Parks Natural Areas identifies areas of environmental significance to the city",
    shall := false, must := false, will := false, require := false, should := false, may := false, encourage := false, discourage := false, consider := false },
  -- 2.12 c
  { ch := 2, sec := 12, letter := 3, page := 63,
    quote := "Parks Natural Areas should",
    shall := false, must := false, will := false, require := false, should := true, may := false, encourage := false, discourage := false, consider := false },
  -- 2.13 a
  { ch := 2, sec := 13, letter := 1, page := 66,
    quote := "Industrial General should identify areas of a community that will have",
    shall := false, must := false, will := true, require := false, should := true, may := false, encourage := false, discourage := false, consider := false },
  -- 2.13 b
  { ch := 2, sec := 13, letter := 2, page := 66,
    quote := "Industrial General areas should be located in industrial areas as identified on the Urban Structure Map",
    shall := false, must := false, will := false, require := false, should := true, may := false, encourage := false, discourage := false, consider := false },
  -- 2.13 c
  { ch := 2, sec := 13, letter := 3, page := 66,
    quote := "Industrial General is appropriate next to Neighbourhood Industrial Transition areas and may be appropriate",
    shall := false, must := false, will := false, require := false, should := false, may := true, encourage := false, discourage := false, consider := false },
  -- 2.13 d
  { ch := 2, sec := 13, letter := 4, page := 66,
    quote := "Pedestrian, cycling and transit mobility options should be available in these areas",
    shall := false, must := false, will := false, require := false, should := true, may := false, encourage := false, discourage := false, consider := false },
  -- 2.13 e
  { ch := 2, sec := 13, letter := 5, page := 66,
    quote := "Development in Industrial General should",
    shall := false, must := false, will := false, require := false, should := true, may := false, encourage := true, discourage := false, consider := true },
  -- 2.13 f
  { ch := 2, sec := 13, letter := 6, page := 66,
    quote := "Industrial General areas may accommodate a range of automotive activities",
    shall := false, must := false, will := false, require := false, should := false, may := true, encourage := false, discourage := false, consider := false },
  -- 2.13 g
  { ch := 2, sec := 13, letter := 7, page := 66,
    quote := "Large-scale food production and urban agriculture activities are encouraged",
    shall := false, must := false, will := false, require := false, should := false, may := false, encourage := true, discourage := false, consider := false },
  -- 2.13 h
  { ch := 2, sec := 13, letter := 8, page := 66,
    quote := "Eco-industrial parks are encouraged in Industrial General areas",
    shall := false, must := false, will := false, require := false, should := false, may := false, encourage := true, discourage := false, consider := false },
  -- 2.14 a
  { ch := 2, sec := 14, letter := 1, page := 67,
    quote := "Industrial Heavy should identify areas of a community that will have",
    shall := false, must := false, will := true, require := false, should := true, may := false, encourage := false, discourage := false, consider := false },
  -- 2.14 b
  { ch := 2, sec := 14, letter := 2, page := 67,
    quote := "Industrial Heavy areas should be located in industrial areas as identified on the",
    shall := false, must := false, will := false, require := false, should := true, may := false, encourage := false, discourage := false, consider := false },
  -- 2.14 c
  { ch := 2, sec := 14, letter := 3, page := 67,
    quote := "Industrial Heavy areas should be located next to Industrial General areas or in isolated locations",
    shall := false, must := false, will := false, require := false, should := true, may := false, encourage := false, discourage := false, consider := false },
  -- 2.14 d
  { ch := 2, sec := 14, letter := 4, page := 67,
    quote := "Without substantial mitigations, this category must not be located next to Neighbourhood areas",
    shall := false, must := true, will := false, require := false, should := false, may := false, encourage := false, discourage := false, consider := false },
  -- 2.14 e
  { ch := 2, sec := 14, letter := 5, page := 67,
    quote := "Large vehicle and equipment access and circulation should be prioritized for these areas",
    shall := false, must := false, will := false, require := false, should := true, may := false, encourage := false, discourage := false, consider := false },
  -- 2.14 f
  { ch := 2, sec := 14, letter := 6, page := 67,
    quote := "Pedestrian, cycling and transit mobility options are encouraged for these areas",
    shall := false, must := false, will := false, require := false, should := false, may := false, encourage := true, discourage := false, consider := false },
  -- 2.14 g
  { ch := 2, sec := 14, letter := 7, page := 67,
    quote := "Development in Industrial Heavy should",
    shall := false, must := false, will := false, require := false, should := true, may := false, encourage := false, discourage := false, consider := true },
  -- 2.15 a
  { ch := 2, sec := 15, letter := 1, page := 68,
    quote := "Communities should integrate with Regional Campus areas by",
    shall := false, must := false, will := false, require := false, should := true, may := false, encourage := false, discourage := false, consider := false },
  -- 2.16 a
  { ch := 2, sec := 16, letter := 1, page := 72,
    quote := "Active Frontage should modify Neighbourhood Commercial Major and Minor urban form categories",
    shall := false, must := false, will := false, require := false, should := true, may := false, encourage := false, discourage := false, consider := false },
  -- 2.16 b
  { ch := 2, sec := 16, letter := 2, page := 72,
    quote := "The length and location of Active Frontage areas should be strategically located",
    shall := false, must := false, will := false, require := false, should := true, may := false, encourage := false, discourage := false, consider := false },
  -- 2.16 c
  { ch := 2, sec := 16, letter := 3, page := 72,
    quote := "Development in Active Frontage areas should provide",
    shall := false, must := false, will := false, require := false, should := true, may := false, encourage := false, discourage := false, consider := false },
  -- 2.17 a
  { ch := 2, sec := 17, letter := 1, page := 73,
    quote := "Commercial Flex should modify Neighbourhood Commercial urban form categories",
    shall := false, must := false, will := false, require := false, should := true, may := false, encourage := false, discourage := false, consider := false },
  -- 2.17 b
  { ch := 2, sec := 17, letter := 2, page := 73,
    quote := "Commercial Flex should only be located",
    shall := false, must := false, will := false, require := false, should := true, may := false, encourage := false, discourage := false, consider := false },
  -- 2.17 c
  { ch := 2, sec := 17, letter := 3, page := 73,
    quote := "Development in Commercial Flex areas must provide",
    shall := false, must := true, will := false, require := false, should := false, may := false, encourage := false, discourage := false, consider := false },
  -- 2.18 a
  { ch := 2, sec := 18, letter := 1, page := 74,
    quote := "Commercial Cluster should identify portions of Neighbourhood Housing areas",
    shall := false, must := false, will := false, require := false, should := true, may := false, encourage := false, discourage := false, consider := false },
  -- 2.18 b
  { ch := 2, sec := 18, letter := 2, page := 74,
    quote := "Commercial Cluster may be located at significant intersections",
    shall := false, must := false, will := false, require := false, should := false, may := true, encourage := false, discourage := false, consider := false },
  -- 2.18 c
  { ch := 2, sec := 18, letter := 3, page := 74,
    quote := "development in Commercial Cluster areas should be designed to integrate into Neighbourhood Housing areas",
    shall := false, must := false, will := false, require := false, should := true, may := false, encourage := false, discourage := false, consider := false },
  -- 2.19 a
  { ch := 2, sec := 19, letter := 1, page := 75,
    quote := "Frontage should modify Neighbourhood or Industrial General urban form categories",
    shall := false, must := false, will := false, require := false, should := true, may := false, encourage := false, discourage := false, consider := false },
  -- 2.19 b
  { ch := 2, sec := 19, letter := 2, page := 75,
    quote := "All development in Parks and Open Space Frontage areas should",
    shall := false, must := false, will := false, require := false, should := true, may := false, encourage := false, discourage := false, consider := false },
  -- 2.19 c
  { ch := 2, sec := 19, letter := 3, page := 75,
    quote := "Commercial development within Parks and Open Space Frontage areas should",
    shall := false, must := false, will := false, require := false, should := true, may := false, encourage := false, discourage := false, consider := false },
  -- 2.19 d
  { ch := 2, sec := 19, letter := 4, page := 75,
    quote := "Residential development within Parks and Open Space Frontage areas should contribute",
    shall := false, must := false, will := false, require := false, should := true, may := false, encourage := false, discourage := false, consider := false },
  -- 2.20 a
  { ch := 2, sec := 20, letter := 1, page := 76,
    quote := "Vehicle-Oriented should identify locations in Neighbourhood areas that are appropriate for and will accommodate",
    shall := false, must := false, will := true, require := false, should := true, may := false, encourage := false, discourage := false, consider := false },
  -- 2.20 b
  { ch := 2, sec := 20, letter := 2, page := 76,
    quote := "Vehicle-Oriented should be located in areas of lower activity",
    shall := false, must := false, will := true, require := false, should := true, may := false, encourage := false, discourage := false, consider := false },
  -- 2.20 c
  { ch := 2, sec := 20, letter := 3, page := 76,
    quote := "minimize the number of locations where vehicles cross the sidewalk",
    shall := false, must := false, will := false, require := false, should := true, may := false, encourage := false, discourage := false, consider := false },
  -- 2.20 d
  { ch := 2, sec := 20, letter := 4, page := 76,
    quote := "Vehicle-Oriented development should be designed to integrate into Neighbourhood areas",
    shall := false, must := false, will := false, require := false, should := true, may := false, encourage := false, discourage := false, consider := false },
  -- 2.20 e
  { ch := 2, sec := 20, letter := 5, page := 76,
    quote := "Development in areas identified with a Vehicle-Oriented policy modifier should",
    shall := false, must := false, will := false, require := false, should := true, may := false, encourage := false, discourage := false, consider := false },
  -- 2.20 f
  { ch := 2, sec := 20, letter := 6, page := 76,
    quote := "provide areas for large or bulky goods and vehicles to be sold, leased or rented",
    shall := false, must := false, will := false, require := false, should := false, may := true, encourage := false, discourage := false, consider := false },
  -- 2.21 a
  { ch := 2, sec := 21, letter := 1, page := 77,
    quote := "modifier should be applied to sites that warrant comprehensive planning",
    shall := false, must := false, will := false, require := false, should := true, may := false, encourage := false, discourage := false, consider := false },
  -- 2.21 b
  { ch := 2, sec := 21, letter := 2, page := 77,
    quote := "an amendment to the plan will be required to determine the appropriate urban form category",
    shall := false, must := false, will := true, require := true, should := false, may := true, encourage := false, discourage := false, consider := false },
  -- 2.21 c
  { ch := 2, sec := 21, letter := 3, page := 77,
    quote := "the plan must be amended to add the relevant scales at the planning application stage",
    shall := false, must := true, will := false, require := false, should := true, may := true, encourage := false, discourage := false, consider := false },
  -- 2.21 d
  { ch := 2, sec := 21, letter := 4, page := 77,
    quote := "detailed site design should occur prior to, or at the time of, a planning application",
    shall := false, must := false, will := false, require := false, should := true, may := false, encourage := false, discourage := false, consider := false },
  -- 2.21 e
  { ch := 2, sec := 21, letter := 5, page := 77,
    quote := "Comprehensive Planning Sites should be designed to connect and integrate into the existing community",
    shall := false, must := false, will := false, require := false, should := true, may := false, encourage := false, discourage := false, consider := false },
  -- 2.21 f
  { ch := 2, sec := 21, letter := 6, page := 77,
    quote := "A local area plan may provide specific policy for the site to inform future development",
    shall := false, must := false, will := false, require := false, should := false, may := true, encourage := false, discourage := false, consider := false },
  -- 2.22 a
  { ch := 2, sec := 22, letter := 1, page := 80,
    quote := "should be a maximum of three storeys in height",
    shall := false, must := false, will := false, require := false, should := true, may := false, encourage := true, discourage := false, consider := false },
  -- 2.22 b
  { ch := 2, sec := 22, letter := 2, page := 80,
    quote := "Limited scale housing-focused development should, relative to other scales",
    shall := false, must := false, will := false, require := false, should := true, may := false, encourage := false, discourage := false, consider := false },
  -- 2.23 a
  { ch := 2, sec := 23, letter := 1, page := 81,
    quote := "be six storeys or less in height",
    shall := false, must := false, will := false, require := false, should := true, may := false, encourage := false, discourage := false, consider := false },
  -- 2.24 a
  { ch := 2, sec := 24, letter := 1, page := 82,
    quote := "be twelve storeys or less in height",
    shall := false, must := false, will := false, require := false, should := true, may := false, encourage := false, discourage := false, consider := false },
  -- 2.25 a
  { ch := 2, sec := 25, letter := 1, page := 83,
    quote := "be 26 storeys or less in height",
    shall := false, must := false, will := false, require := false, should := true, may := false, encourage := false, discourage := false, consider := false },
  -- 2.25 b
  { ch := 2, sec := 25, letter := 2, page := 83,
    quote := "Point towers may be acceptable where they provide high-quality, human-scaled experiences",
    shall := false, must := false, will := false, require := false, should := false, may := true, encourage := false, discourage := false, consider := false },
  -- 2.26 a
  { ch := 2, sec := 26, letter := 1, page := 84,
    quote := "Buildings may be 27 storeys or more in height",
    shall := false, must := false, will := false, require := false, should := false, may := true, encourage := false, discourage := false, consider := false },
  -- 2.26 b
  { ch := 2, sec := 26, letter := 2, page := 84,
    quote := "have limited floor plate sizes for portions of the building over twelve storeys in height; and,",
    shall := false, must := false, will := false, require := false, should := true, may := false, encourage := false, discourage := false, consider := false },
  -- 2.26 c
  { ch := 2, sec := 26, letter := 3, page := 84,
    quote := "Point towers may be acceptable where they provide high-quality, human-scaled experiences at the street level with publicly-accessible amenity spaces",
    shall := false, must := false, will := false, require := false, should := false, may := true, encourage := false, discourage := false, consider := false },
  -- 2.26 d
  { ch := 2, sec := 26, letter := 4, page := 84,
    quote := "must demonstrate a high standard of architectural creativity and excellence",
    shall := false, must := true, will := false, require := false, should := true, may := false, encourage := false, discourage := false, consider := false },
  -- 2.27 a
  { ch := 2, sec := 27, letter := 1, page := 85,
    quote := "The Development Authority may approve a building that exceeds the number of storeys",
    shall := false, must := false, will := false, require := false, should := false, may := true, encourage := false, discourage := false, consider := false },
  -- 2.28 a
  { ch := 2, sec := 28, letter := 1, page := 85,
    quote := "A local area plan may specify the minimum and/or maximum height of a street wall",
    shall := false, must := false, will := false, require := false, should := false, may := true, encourage := false, discourage := false, consider := false },
  -- 2.29 a
  { ch := 2, sec := 29, letter := 1, page := 86,
    quote := "Local area plans should be informed by the identification of community characteristics and attributes",
    shall := false, must := false, will := false, require := false, should := true, may := false, encourage := false, discourage := false, consider := false },
  -- 2.29 b
  { ch := 2, sec := 29, letter := 2, page := 86,
    quote := "a local area plan should support",
    shall := false, must := false, will := false, require := false, should := true, may := false, encourage := false, discourage := false, consider := false },
  -- 2.29 c
  { ch := 2, sec := 29, letter := 3, page := 86,
    quote := "A local area plan shall contain a vision for the future of a community",
    shall := true, must := false, will := false, require := false, should := false, may := false, encourage := false, discourage := false, consider := false },
  -- 2.29 d
  { ch := 2, sec := 29, letter := 4, page := 86,
    quote := "A local area plan shall contain applicable urban form categories, scales and any policy modifiers",
    shall := true, must := false, will := false, require := false, should := false, may := false, encourage := false, discourage := false, consider := false },
  -- 2.29 e
  { ch := 2, sec := 29, letter := 5, page := 86,
    quote := "A local area plan shall contain strategies for achieving the vision of the plan",
    shall := true, must := false, will := false, require := false, should := false, may := false, encourage := false, discourage := false, consider := false },
  -- 2.29 f
  { ch := 2, sec := 29, letter := 6, page := 87,
    quote := "and key view corridors should be identified, if applicable",
    shall := false, must := false, will := false, require := false, should := true, may := false, encourage := false, discourage := false, consider := false },
  -- 2.29 g
  { ch := 2, sec := 29, letter := 7, page := 87,
    quote := "A local area plan may include density bonusing policies for landmark sites or core zones",
    shall := false, must := false, will := false, require := false, should := false, may := true, encourage := false, discourage := false, consider := false },
  -- 2.29 h
  { ch := 2, sec := 29, letter := 8, page := 87,
    quote := "the maximum height permitted by scale modifiers may be reduced by specifying a number of storeys",
    shall := false, must := false, will := false, require := false, should := false, may := true, encourage := false, discourage := false, consider := false },
  -- 2.29 i
  { ch := 2, sec := 29, letter := 9, page := 87,
    quote := "Identify transit station areas and support them with appropriate urban form categories",
    shall := false, must := false, will := false, require := false, should := false, may := false, encourage := false, discourage := false, consider := false },
  -- 2.29 j
  { ch := 2, sec := 29, letter := 10, page := 87,
    quote := "Local area plans should identify opportunities for",
    shall := false, must := false, will := false, require := false, should := true, may := false, encourage := false, discourage := false, consider := false },
  -- 2.29 k
  { ch := 2, sec := 29, letter := 11, page := 87,
    quote := "Local area plans are encouraged to conduct water and sanitary analyses",
    shall := false, must := false, will := false, require := false, should := false, may := false, encourage := true, discourage := false, consider := false },
  -- 2.29 l
  { ch := 2, sec := 29, letter := 12, page := 87,
    quote := "identify potential investments to support the future growth concept and provide guidance",
    shall := false, must := false, will := false, require := false, should := true, may := true, encourage := false, discourage := false, consider := false },
  -- 2.30 a
  { ch := 2, sec := 30, letter := 1, page := 87,
    quote := "Guidebook should only be considered for the following reasons",
    shall := false, must := false, will := false, require := false, should := true, may := false, encourage := false, discourage := false, consider := false },
  -- 2.30 b
  { ch := 2, sec := 30, letter := 2, page := 87,
    quote := "applicants are strongly encouraged to conduct community outreach",
    shall := false, must := false, will := false, require := false, should := false, may := true, encourage := true, discourage := false, consider := false },
  -- 3.1 a
  { ch := 3, sec := 1, letter := 1, page := 94,
    quote := "Buildings should be designed to",
    shall := false, must := false, will := false, require := false, should := true, may := false, encourage := false, discourage := false, consider := true },
  -- 3.1 b
  { ch := 3, sec := 1, letter := 2, page := 94,
    quote := "Various architectural styles are encouraged",
    shall := false, must := false, will := false, require := false, should := false, may := false, encourage := true, discourage := false, consider := false },
  -- 3.1 c
  { ch := 3, sec := 1, letter := 3, page := 94,
    quote := "Exterior building materials are encouraged to be durable",
    shall := false, must := false, will := false, require := false, should := false, may := false, encourage := true, discourage := false, consider := false },
  -- 3.1 d
  { ch := 3, sec := 1, letter := 4, page := 94,
    quote := "Buildings adjacent to parks and public plazas are encouraged to frame",
    shall := false, must := false, will := false, require := false, should := false, may := false, encourage := true, discourage := false, consider := false },
  -- 3.1 e
  { ch := 3, sec := 1, letter := 5, page := 94,
    quote := "Larger and longer façades should be differentiated",
    shall := false, must := false, will := false, require := false, should := true, may := false, encourage := false, discourage := false, consider := false },
  -- 3.1 f
  { ch := 3, sec := 1, letter := 6, page := 94,
    quote := "Alternative architectural approaches that create a positive human-scaled experience may be considered",
    shall := false, must := false, will := false, require := false, should := false, may := true, encourage := false, discourage := false, consider := false },
  -- 3.2 a
  { ch := 3, sec := 2, letter := 1, page := 95,
    quote := "All street-facing frontages should",
    shall := false, must := false, will := false, require := false, should := true, may := false, encourage := false, discourage := false, consider := true },
  -- 3.2 b
  { ch := 3, sec := 2, letter := 2, page := 95,
    quote := "Buildings on corner parcels should provide a transition between each façade",
    shall := false, must := false, will := false, require := false, should := true, may := false, encourage := false, discourage := false, consider := false },
  -- 3.2 c
  { ch := 3, sec := 2, letter := 3, page := 95,
    quote := "have frequent entrances and windows to enhance permeability and transparency",
    shall := false, must := false, will := false, require := false, should := true, may := false, encourage := false, discourage := false, consider := false },
  -- 3.2 d
  { ch := 3, sec := 2, letter := 4, page := 95,
    quote := "facing a street are encouraged to provide amenities including, but not limited to",
    shall := false, must := false, will := false, require := false, should := false, may := false, encourage := true, discourage := false, consider := false },
  -- 3.2 e
  { ch := 3, sec := 2, letter := 5, page := 96,
    quote := "Residential frontages should provide",
    shall := false, must := false, will := false, require := false, should := true, may := false, encourage := false, discourage := false, consider := false },
  -- 3.2 f
  { ch := 3, sec := 2, letter := 6, page := 96,
    quote := "The width of a lobby for buildings with shared entries should be limited",
    shall := false, must := false, will := false, require := false, should := true, may := false, encourage := false, discourage := false, consider := false },
  -- 3.2 g
  { ch := 3, sec := 2, letter := 7, page := 96,
    quote := "On residential frontages, consider opportunities to provide at least one convenient barrier-free entrance",
    shall := false, must := false, will := false, require := false, should := false, may := false, encourage := false, discourage := false, consider := true },
  -- 3.2 h
  { ch := 3, sec := 2, letter := 8, page := 96,
    quote := "frontages located on the ground floor facing a street should have",
    shall := false, must := false, will := false, require := false, should := true, may := false, encourage := false, discourage := false, consider := false },
  -- 3.2 i
  { ch := 3, sec := 2, letter := 9, page := 96,
    quote := "frontages are encouraged to provide amenities for employees and clients",
    shall := false, must := false, will := false, require := false, should := false, may := false, encourage := true, discourage := false, consider := false },
  -- 3.2 j
  { ch := 3, sec := 2, letter := 10, page := 96,
    quote := "Industrial transition frontages should include elements that enliven the street",
    shall := false, must := false, will := false, require := false, should := true, may := false, encourage := false, discourage := false, consider := false },
  -- 3.2 k
  { ch := 3, sec := 2, letter := 11, page := 96,
    quote := "On laneway frontages, consider opportunities for activities that are complementary",
    shall := false, must := false, will := false, require := false, should := false, may := false, encourage := false, discourage := false, consider := true },
  -- 3.2 l
  { ch := 3, sec := 2, letter := 12, page := 96,
    quote := "laneway frontages should enhance pedestrian safety and comfort",
    shall := false, must := false, will := false, require := false, should := true, may := false, encourage := false, discourage := false, consider := false },
  -- 3.3 a
  { ch := 3, sec := 3, letter := 1, page := 97,
    quote := "New development should transition building height, scale and mass",
    shall := false, must := false, will := false, require := false, should := true, may := false, encourage := false, discourage := false, consider := false },
  -- 3.3 b
  { ch := 3, sec := 3, letter := 2, page := 97,
    quote := "combinations of the following strategies may be used",
    shall := false, must := false, will := false, require := false, should := false, may := true, encourage := false, discourage := false, consider := false },
  -- 3.4 a
  { ch := 3, sec := 4, letter := 1, page := 98,
    quote := "transition should be provided through tools such as",
    shall := false, must := false, will := false, require := false, should := true, may := false, encourage := false, discourage := false, consider := false },
  -- 3.4 b
  { ch := 3, sec := 4, letter := 2, page := 98,
    quote := "Development adjacent to parks and open space should activate the park",
    shall := false, must := false, will := false, require := false, should := true, may := true, encourage := false, discourage := false, consider := false },
  -- 3.5 a
  { ch := 3, sec := 5, letter := 1, page := 99,
    quote := "orient the primary façades of buildings to frame the edges of streets",
    shall := false, must := false, will := false, require := false, should := true, may := false, encourage := false, discourage := false, consider := true },
  -- 3.5 b
  { ch := 3, sec := 5, letter := 2, page := 99,
    quote := "New driveways should not be located on streets with existing access from a lane",
    shall := false, must := false, will := false, require := false, should := true, may := true, encourage := false, discourage := false, consider := false },
  -- 3.5 c
  { ch := 3, sec := 5, letter := 3, page := 99,
    quote := "all new developments with multiple buildings should be designed for universal accessibility",
    shall := false, must := false, will := false, require := false, should := true, may := true, encourage := false, discourage := false, consider := false },
  -- 3.5 d
  { ch := 3, sec := 5, letter := 4, page := 99,
    quote := "Developments are encouraged to include secure bicycle parking",
    shall := false, must := false, will := false, require := false, should := false, may := false, encourage := true, discourage := false, consider := false },
  -- 3.5 e
  { ch := 3, sec := 5, letter := 5, page := 99,
    quote := "Secure and convenient bicycle facilities should be provided in all new commercial",
    shall := false, must := false, will := false, require := false, should := true, may := false, encourage := false, discourage := false, consider := false },
  -- 3.5 f
  { ch := 3, sec := 5, letter := 6, page := 99,
    quote := "Development in proximity to a transit station area should encourage and support transit ridership",
    shall := false, must := false, will := false, require := false, should := true, may := false, encourage := false, discourage := false, consider := false },
  -- 3.6 a
  { ch := 3, sec := 6, letter := 1, page := 100,
    quote := "Developments that occupy large areas of land should provide publicly-accessible landscaped areas",
    shall := false, must := false, will := false, require := false, should := true, may := false, encourage := false, discourage := false, consider := false },
  -- 3.6 b
  { ch := 3, sec := 6, letter := 2, page := 100,
    quote := "Publicly-accessible amenity spaces should be located and designed to provide direct visual",
    shall := false, must := false, will := false, require := false, should := true, may := false, encourage := false, discourage := false, consider := false },
  -- 3.6 c
  { ch := 3, sec := 6, letter := 3, page := 100,
    quote := "Shared private amenity spaces should be located and designed to be visible",
    shall := false, must := false, will := false, require := false, should := true, may := false, encourage := false, discourage := false, consider := false },
  -- 3.6 d
  { ch := 3, sec := 6, letter := 4, page := 100,
    quote := "should be proportional to the size of the space and provide windows",
    shall := false, must := false, will := false, require := false, should := true, may := false, encourage := false, discourage := false, consider := false },
  -- 3.6 e
  { ch := 3, sec := 6, letter := 5, page := 100,
    quote := "amenity spaces should maximize safety, comfort and enjoyment by designing the spaces to",
    shall := false, must := false, will := false, require := false, should := true, may := false, encourage := false, discourage := false, consider := true },
  -- 3.6 f
  { ch := 3, sec := 6, letter := 6, page := 100,
    quote := "spaces are encouraged to consider opportunities for communal gardens",
    shall := false, must := false, will := false, require := false, should := false, may := false, encourage := true, discourage := false, consider := true },
  -- 3.6 g
  { ch := 3, sec := 6, letter := 7, page := 100,
    quote := "Private amenity spaces should maximize safety, comfort and enjoyment by designing the spaces to",
    shall := false, must := false, will := false, require := false, should := true, may := false, encourage := false, discourage := false, consider := true },
  -- 3.7 a
  { ch := 3, sec := 7, letter := 1, page := 101,
    quote := "When selecting planting material for landscaped areas, consider strategies such as",
    shall := false, must := false, will := false, require := false, should := false, may := false, encourage := false, discourage := false, consider := true },
  -- 3.7 b
  { ch := 3, sec := 7, letter := 2, page := 101,
    quote := "Landscaped areas should ensure sufficient soil volumes",
    shall := false, must := false, will := false, require := false, should := true, may := false, encourage := false, discourage := false, consider := false },
  -- 3.7 c
  { ch := 3, sec := 7, letter := 3, page := 101,
    quote := "Landscaped plantings should be arranged to",
    shall := false, must := false, will := false, require := false, should := true, may := false, encourage := false, discourage := false, consider := false },
  -- 3.7 d
  { ch := 3, sec := 7, letter := 4, page := 101,
    quote := "and private spaces is encouraged in lieu of fencing",
    shall := false, must := false, will := false, require := false, should := false, may := false, encourage := true, discourage := false, consider := false },
  -- 3.7 e
  { ch := 3, sec := 7, letter := 5, page := 101,
    quote := "The use of onsite water conservation strategies are encouraged",
    shall := false, must := false, will := false, require := false, should := false, may := false, encourage := true, discourage := false, consider := false },
  -- 3.8 a
  { ch := 3, sec := 8, letter := 1, page := 102,
    quote := "City standards should be encouraged where the proposed solution better implements outcomes",
    shall := false, must := false, will := false, require := false, should := true, may := false, encourage := false, discourage := false, consider := false },
  -- 3.8 b
  { ch := 3, sec := 8, letter := 2, page := 102,
    quote := "barriers to innovative and alternative uses of space should be encouraged",
    shall := false, must := false, will := false, require := false, should := true, may := false, encourage := false, discourage := false, consider := false },
  -- 3.9 a
  { ch := 3, sec := 9, letter := 1, page := 102,
    quote := "changes to existing developments should improve conditions",
    shall := false, must := false, will := false, require := false, should := true, may := false, encourage := false, discourage := false, consider := false },
  -- 3.9 b
  { ch := 3, sec := 9, letter := 2, page := 102,
    quote := "City standards should be considered to support incremental improvements",
    shall := false, must := false, will := false, require := false, should := true, may := false, encourage := false, discourage := false, consider := false },
  -- 3.10 a
  { ch := 3, sec := 10, letter := 1, page := 102,
    quote := "Limited-term development should",
    shall := false, must := false, will := false, require := false, should := true, may := false, encourage := false, discourage := false, consider := false },
  -- 3.11 a
  { ch := 3, sec := 11, letter := 1, page := 103,
    quote := "Encourage the adaptive re-use of heritage resources",
    shall := false, must := false, will := false, require := false, should := false, may := false, encourage := true, discourage := false, consider := false },
  -- 3.11 b
  { ch := 3, sec := 11, letter := 2, page := 103,
    quote := "Encourage property owners to designate Inventory properties as Municipal Historic Resources",
    shall := false, must := false, will := false, require := false, should := false, may := false, encourage := true, discourage := false, consider := false },
  -- 3.11 c
  { ch := 3, sec := 11, letter := 3, page := 103,
    quote := "photo documentation of the historic property shall be obtained",
    shall := true, must := false, will := false, require := false, should := true, may := false, encourage := false, discourage := false, consider := false },
  -- 3.11 d
  { ch := 3, sec := 11, letter := 4, page := 103,
    quote := "explore opportunities to mitigate or offset negative outcomes for heritage conservation",
    shall := false, must := false, will := false, require := false, should := false, may := false, encourage := false, discourage := false, consider := true },
  -- 3.11 e
  { ch := 3, sec := 11, letter := 5, page := 103,
    quote := "Encourage the design of new development to be compatible with abutting sites on the Inventory",
    shall := false, must := false, will := false, require := false, should := false, may := false, encourage := true, discourage := false, consider := false },
  -- 3.11 f
  { ch := 3, sec := 11, letter := 6, page := 103,
    quote := "Encourage contemporary interpretations of traditional design",
    shall := false, must := false, will := false, require := false, should := false, may := false, encourage := true, discourage := false, consider := false },
  -- 3.11 g
  { ch := 3, sec := 11, letter := 7, page := 103,
    quote := "Discourage new development from creating a false sense of heritage character",
    shall := false, must := false, will := false, require := false, should := false, may := false, encourage := false, discourage := true, consider := false },
  -- 3.11 h
  { ch := 3, sec := 11, letter := 8, page := 103,
    quote := "Encourage the conservation of heritage resources, including their incorporation into new developments",
    shall := false, must := false, will := false, require := false, should := false, may := false, encourage := true, discourage := false, consider := false },
  -- 3.12 a
  { ch := 3, sec := 12, letter := 1, page := 104,
    quote := "Parking requirements should be related to geographic location throughout the city",
    shall := false, must := false, will := false, require := false, should := true, may := false, encourage := false, discourage := false, consider := false },
  -- 3.12 b
  { ch := 3, sec := 12, letter := 2, page := 104,
    quote := "Requirements may be reduced or relaxed where development is in shared mobility operating areas",
    shall := false, must := false, will := false, require := false, should := false, may := true, encourage := false, discourage := false, consider := false },
  -- 3.12 c
  { ch := 3, sec := 12, letter := 3, page := 104,
    quote := "Parking regulations and user pricing should support pedestrian, cyclist, transit",
    shall := false, must := false, will := false, require := false, should := true, may := false, encourage := false, discourage := false, consider := false },
  -- 3.12 d
  { ch := 3, sec := 12, letter := 4, page := 104,
    quote := "Provision of parking infrastructure should not inhibit desired built form outcomes",
    shall := false, must := false, will := false, require := false, should := true, may := false, encourage := false, discourage := false, consider := false },
  -- 3.12 e
  { ch := 3, sec := 12, letter := 5, page := 104,
    quote := "relaxations to parking requirements in the Land Use Bylaw are encouraged",
    shall := false, must := false, will := false, require := false, should := false, may := false, encourage := true, discourage := false, consider := false },
  -- 3.12 f
  { ch := 3, sec := 12, letter := 6, page := 104,
    quote := "combinations of the following may be provided",
    shall := false, must := false, will := false, require := false, should := false, may := true, encourage := false, discourage := false, consider := false },
  -- 3.12 g
  { ch := 3, sec := 12, letter := 7, page := 104,
    quote := "Parking requirements may be reduced or relaxed in a development outside of the areas",
    shall := false, must := false, will := false, require := false, should := false, may := true, encourage := false, discourage := false, consider := false },
  -- 3.12 h
  { ch := 3, sec := 12, letter := 8, page := 104,
    quote := "development, parking requirements should be relaxed or removed",
    shall := false, must := false, will := false, require := false, should := true, may := false, encourage := false, discourage := false, consider := false },
  -- 3.12 i
  { ch := 3, sec := 12, letter := 9, page := 104,
    quote := "Shared parking facilities between developments is encouraged",
    shall := false, must := false, will := false, require := false, should := false, may := false, encourage := true, discourage := false, consider := false },
  -- 3.12 j
  { ch := 3, sec := 12, letter := 10, page := 104,
    quote := "Surface parking is discouraged, but where unavoidable, it should be located behind",
    shall := false, must := false, will := false, require := false, should := true, may := false, encourage := false, discourage := true, consider := false },
  -- 3.12 k
  { ch := 3, sec := 12, letter := 11, page := 104,
    quote := "Surface parking should be landscaped and designed to minimize the visual and environmental impact",
    shall := false, must := false, will := false, require := false, should := true, may := false, encourage := false, discourage := false, consider := false },
  -- 3.12 l
  { ch := 3, sec := 12, letter := 12, page := 104,
    quote := "Above-grade parking structures should",
    shall := false, must := false, will := false, require := false, should := true, may := false, encourage := false, discourage := false, consider := true },
  -- 3.13 a
  { ch := 3, sec := 13, letter := 1, page := 105,
    quote := "All developments are encouraged to incorporate building features and technologies",
    shall := false, must := false, will := false, require := false, should := false, may := false, encourage := true, discourage := false, consider := false },
  -- 3.13 b
  { ch := 3, sec := 13, letter := 2, page := 105,
    quote := "Developments are encouraged to include solar energy equipment",
    shall := false, must := false, will := false, require := false, should := false, may := false, encourage := true, discourage := false, consider := false },
  -- 3.13 c
  { ch := 3, sec := 13, letter := 3, page := 105,
    quote := "Developments are encouraged to reduce water consumption",
    shall := false, must := false, will := false, require := false, should := false, may := false, encourage := true, discourage := false, consider := false },
  -- 3.13 d
  { ch := 3, sec := 13, letter := 4, page := 105,
    quote := "Adaptive re-use of existing buildings and infrastructure is encouraged",
    shall := false, must := false, will := false, require := false, should := false, may := false, encourage := true, discourage := false, consider := false },
  -- 3.13 e
  { ch := 3, sec := 13, letter := 5, page := 105,
    quote := "Developments are encouraged to consider opportunities to integrate fire protection measures",
    shall := false, must := false, will := false, require := false, should := false, may := false, encourage := true, discourage := false, consider := true },
  -- 3.13 f
  { ch := 3, sec := 13, letter := 6, page := 105,
    quote := "feasibility screening assessment may be required to support planning applications",
    shall := false, must := false, will := false, require := false, should := false, may := true, encourage := false, discourage := false, consider := false },
  -- 3.13 g
  { ch := 3, sec := 13, letter := 7, page := 105,
    quote := "the applicable technologies should be incorporated into the development",
    shall := false, must := false, will := false, require := false, should := true, may := false, encourage := false, discourage := false, consider := false },
  -- 3.14 a
  { ch := 3, sec := 14, letter := 1, page := 107,
    quote := "Parks and Recreation areas should be designed to be accessible, safe",
    shall := false, must := false, will := false, require := false, should := true, may := false, encourage := false, discourage := false, consider := false },
  -- 3.14 b
  { ch := 3, sec := 14, letter := 2, page := 107,
    quote := "Landscaping should delineate park and open space boundaries",
    shall := false, must := false, will := false, require := false, should := true, may := false, encourage := false, discourage := false, consider := false },
  -- 3.14 c
  { ch := 3, sec := 14, letter := 3, page := 107,
    quote := "Pathways adjacent to natural areas should be designed to minimize disturbance",
    shall := false, must := false, will := false, require := false, should := true, may := false, encourage := false, discourage := false, consider := false },
  -- 3.14 d
  { ch := 3, sec := 14, letter := 4, page := 107,
    quote := "The regional pathway network is a component of the open space network and should serve",
    shall := false, must := false, will := false, require := false, should := true, may := false, encourage := false, discourage := false, consider := false },
  -- 3.14 e
  { ch := 3, sec := 14, letter := 5, page := 107,
    quote := "Recreation facilities should be designed to be multi-purpose",
    shall := false, must := false, will := false, require := false, should := true, may := false, encourage := false, discourage := false, consider := false },
  -- 3.14 f
  { ch := 3, sec := 14, letter := 6, page := 107,
    quote := "Explore opportunities to restore natural ecosystem structures",
    shall := false, must := false, will := false, require := false, should := false, may := false, encourage := false, discourage := false, consider := true },
  -- 3.14 g
  { ch := 3, sec := 14, letter := 7, page := 107,
    quote := "Explore opportunities to expand the network of parks, open space and natural areas",
    shall := false, must := false, will := false, require := false, should := false, may := false, encourage := false, discourage := false, consider := true },
  -- 3.14 h
  { ch := 3, sec := 14, letter := 8, page := 107,
    quote := "At the time of redevelopment, Natural Areas, Parks and Recreation areas should",
    shall := false, must := false, will := false, require := false, should := true, may := false, encourage := false, discourage := false, consider := false },
  -- 3.15 a
  { ch := 3, sec := 15, letter := 1, page := 108,
    quote := "Community facilities and sites should be multi-purpose",
    shall := false, must := false, will := false, require := false, should := true, may := false, encourage := false, discourage := false, consider := false },
  -- 3.15 b
  { ch := 3, sec := 15, letter := 2, page := 108,
    quote := "Encourage incorporation of space for local food production",
    shall := false, must := false, will := false, require := false, should := false, may := false, encourage := true, discourage := false, consider := false },
  -- 3.15 c
  { ch := 3, sec := 15, letter := 3, page := 108,
    quote := "Consider opportunities for community associations to incorporate revenue-generating activities",
    shall := false, must := false, will := false, require := false, should := false, may := false, encourage := false, discourage := false, consider := true },
  -- 3.15 d
  { ch := 3, sec := 15, letter := 4, page := 108,
    quote := "All types of care facilities and affordable housing are encouraged to locate",
    shall := false, must := false, will := false, require := false, should := false, may := false, encourage := true, discourage := false, consider := false },
  -- 3.15 e
  { ch := 3, sec := 15, letter := 5, page := 108,
    quote := "Consider opportunities for publicly-accessible drinking fountains",
    shall := false, must := false, will := false, require := false, should := false, may := false, encourage := false, discourage := false, consider := true },
  -- 3.16 a
  { ch := 3, sec := 16, letter := 1, page := 109,
    quote := "Pedestrian routes should be universally accessible",
    shall := false, must := false, will := false, require := false, should := true, may := false, encourage := false, discourage := false, consider := false },
  -- 3.16 b
  { ch := 3, sec := 16, letter := 2, page := 109,
    quote := "All pedestrian routes should",
    shall := false, must := false, will := false, require := false, should := true, may := false, encourage := false, discourage := false, consider := false },
  -- 3.16 c
  { ch := 3, sec := 16, letter := 3, page := 109,
    quote := "and Recreation, Natural Areas and Industrial Transition areas should",
    shall := false, must := false, will := false, require := false, should := true, may := false, encourage := false, discourage := false, consider := false },
  -- 3.16 d
  { ch := 3, sec := 16, letter := 4, page := 109,
    quote := "Pedestrian routes are encouraged to provide a buffer between the sidewalk and the road",
    shall := false, must := false, will := false, require := false, should := false, may := false, encourage := true, discourage := false, consider := false },
  -- 3.16 e
  { ch := 3, sec := 16, letter := 5, page := 109,
    quote := "Explore opportunities to provide pedestrian routes that are adequately sized",
    shall := false, must := false, will := false, require := false, should := false, may := true, encourage := false, discourage := false, consider := true },
  -- 3.16 f
  { ch := 3, sec := 16, letter := 6, page := 109,
    quote := "New pedestrian crossings should be designed in a manner that is convenient and safe",
    shall := false, must := false, will := false, require := false, should := true, may := false, encourage := false, discourage := false, consider := false },
  -- 3.17 a
  { ch := 3, sec := 17, letter := 1, page := 110,
    quote := "Cycling routes should",
    shall := false, must := false, will := false, require := false, should := true, may := false, encourage := false, discourage := false, consider := false },
  -- 3.17 b
  { ch := 3, sec := 17, letter := 2, page := 110,
    quote := "Explore opportunities to improve the safety and convenience of cycling routes",
    shall := false, must := false, will := false, require := false, should := false, may := false, encourage := false, discourage := false, consider := true },
  -- 3.17 c
  { ch := 3, sec := 17, letter := 3, page := 110,
    quote := "Secure bicycle storage is encouraged in transit station areas",
    shall := false, must := false, will := false, require := false, should := false, may := false, encourage := true, discourage := false, consider := false },
  -- 3.17 d
  { ch := 3, sec := 17, letter := 4, page := 110,
    quote := "Public bicycle parking facilities should be",
    shall := false, must := false, will := false, require := false, should := true, may := false, encourage := false, discourage := false, consider := false },
  -- 3.17 e
  { ch := 3, sec := 17, letter := 5, page := 110,
    quote := "Extensions to the regional pathway network should connect to the broader cycling network",
    shall := false, must := false, will := false, require := false, should := true, may := false, encourage := false, discourage := false, consider := false },
  -- 3.18 a
  { ch := 3, sec := 18, letter := 1, page := 111,
    quote := "Direct and convenient transit connections should be provided",
    shall := false, must := false, will := false, require := false, should := true, may := false, encourage := false, discourage := false, consider := false },
  -- 3.18 b
  { ch := 3, sec := 18, letter := 2, page := 111,
    quote := "Transit stops and infrastructure should be integrated with pedestrian and cyclist routes",
    shall := false, must := false, will := false, require := false, should := true, may := false, encourage := false, discourage := false, consider := false },
  -- 3.18 c
  { ch := 3, sec := 18, letter := 3, page := 111,
    quote := "High-quality transit infrastructure should be provided at transit stops",
    shall := false, must := false, will := false, require := false, should := true, may := false, encourage := false, discourage := false, consider := false },
  -- 3.18 d
  { ch := 3, sec := 18, letter := 4, page := 111,
    quote := "New transit stations should consider opportunities to incorporate integrated civic facilities",
    shall := false, must := false, will := false, require := false, should := true, may := false, encourage := false, discourage := false, consider := true },
  -- 3.19 a
  { ch := 3, sec := 19, letter := 1, page := 112,
    quote := "Streets in Neighbourhood areas should be designed, enhanced and operated",
    shall := false, must := false, will := false, require := false, should := true, may := false, encourage := false, discourage := false, consider := false },
  -- 3.19 b
  { ch := 3, sec := 19, letter := 2, page := 112,
    quote := "Streets within industrial areas should be designed to facilitate efficient goods movement",
    shall := false, must := false, will := false, require := false, should := true, may := false, encourage := false, discourage := false, consider := false },
  -- 3.19 c
  { ch := 3, sec := 19, letter := 3, page := 112,
    quote := "furniture and places to gather should be incorporated into the design and redesign of streets",
    shall := false, must := false, will := false, require := false, should := true, may := false, encourage := false, discourage := false, consider := false },
  -- 4.1 a
  { ch := 4, sec := 1, letter := 1, page := 119,
    quote := "feature a mix of neighbourhood urban form categories that support the most activity",
    shall := false, must := false, will := false, require := false, should := true, may := false, encourage := false, discourage := false, consider := false },
  -- 4.1 b
  { ch := 4, sec := 1, letter := 2, page := 119,
    quote := "a larger walk shed (closer to 300 meters) should be considered",
    shall := false, must := false, will := false, require := false, should := true, may := true, encourage := false, discourage := false, consider := false },
  -- 4.2 a
  { ch := 4, sec := 2, letter := 1, page := 119,
    quote := "feature a mix of neighbourhood urban form categories that transition from the higher activity level",
    shall := false, must := false, will := false, require := false, should := true, may := false, encourage := false, discourage := false, consider := false },
  -- 4.3 a
  { ch := 4, sec := 3, letter := 1, page := 120,
    quote := "Affordable housing is strongly supported in transit station areas",
    shall := false, must := false, will := false, require := false, should := false, may := false, encourage := false, discourage := false, consider := false },
  -- 4.3 b
  { ch := 4, sec := 3, letter := 2, page := 120,
    quote := "Industrial areas within 600 meters of a transit station should",
    shall := false, must := false, will := false, require := false, should := true, may := false, encourage := false, discourage := false, consider := true },
  -- 4.3 c
  { ch := 4, sec := 3, letter := 3, page := 120,
    quote := "The vehicle-oriented policy modifier should not be used within a 600-meter walk shed",
    shall := false, must := false, will := false, require := false, should := true, may := false, encourage := false, discourage := false, consider := false },
  -- 4.3 d
  { ch := 4, sec := 3, letter := 4, page := 120,
    quote := "or flanking the transit station should be identified as Active Frontage",
    shall := false, must := false, will := false, require := false, should := true, may := false, encourage := false, discourage := false, consider := false },
  -- 4.3 e
  { ch := 4, sec := 3, letter := 5, page := 120,
    quote := "a Comprehensive Planning Site policy modifier may be applied",
    shall := false, must := false, will := false, require := false, should := false, may := true, encourage := false, discourage := false, consider := false },
  -- 4.4 a
  { ch := 4, sec := 4, letter := 1, page := 121,
    quote := "A local area plan may identify specific implementation actions",
    shall := false, must := false, will := false, require := false, should := false, may := true, encourage := false, discourage := false, consider := false },
  -- 4.4 b
  { ch := 4, sec := 4, letter := 2, page := 121,
    quote := "The Guidebook applies, as amended from time to time, to areas that have local area plans",
    shall := false, must := false, will := false, require := false, should := false, may := false, encourage := false, discourage := false, consider := false },
  -- 4.4 c
  { ch := 4, sec := 4, letter := 3, page := 121,
    quote := "are to be used as supporting information only and do not form part of the statutory document",
    shall := false, must := false, will := false, require := false, should := false, may := false, encourage := false, discourage := false, consider := false },
  -- 4.4 d
  { ch := 4, sec := 4, letter := 4, page := 121,
    quote := "All illustrations and photos are intended to illustrate concepts",
    shall := false, must := false, will := false, require := false, should := false, may := false, encourage := false, discourage := false, consider := false },
  -- 4.4 e
  { ch := 4, sec := 4, letter := 5, page := 121,
    quote := "amendments may be supported",
    shall := false, must := false, will := false, require := false, should := false, may := true, encourage := false, discourage := false, consider := false },
  -- 4.4 f
  { ch := 4, sec := 4, letter := 6, page := 121,
    quote := "The policies within this Guidebook shall be monitored over time",
    shall := true, must := false, will := false, require := false, should := false, may := false, encourage := false, discourage := false, consider := false },
  -- 4.4 g
  { ch := 4, sec := 4, letter := 7, page := 121,
    quote := "these policies shall be updated through the Guidebook amendment process",
    shall := true, must := false, will := false, require := false, should := false, may := false, encourage := false, discourage := false, consider := false },
  -- 4.4 h
  { ch := 4, sec := 4, letter := 8, page := 121,
    quote := "the applicant shall submit the supporting information necessary",
    shall := true, must := false, will := false, require := false, should := false, may := false, encourage := false, discourage := false, consider := false },
  -- 4.4 i
  { ch := 4, sec := 4, letter := 9, page := 122,
    quote := "This Guidebook uses language that is both general and specific",
    shall := false, must := false, will := false, require := false, should := false, may := false, encourage := false, discourage := false, consider := false },
  -- 4.4 j
  { ch := 4, sec := 4, letter := 10, page := 122,
    quote := "Where text is bolded in black, the word is defined in the glossary",
    shall := false, must := false, will := false, require := false, should := false, may := false, encourage := false, discourage := false, consider := false },
  -- 4.4 k
  { ch := 4, sec := 4, letter := 11, page := 122,
    quote := "Where general direction is given, flexibility should be used in the interpretation of the policy",
    shall := false, must := false, will := false, require := false, should := true, may := false, encourage := false, discourage := false, consider := false },
  -- 4.4 l
  { ch := 4, sec := 4, letter := 12, page := 122,
    quote := "the policy will take precedence",
    shall := false, must := false, will := true, require := false, should := false, may := false, encourage := false, discourage := false, consider := false },
  -- 4.4 m
  { ch := 4, sec := 4, letter := 13, page := 122,
    quote := "Proposed alternatives must be to the satisfaction of The City",
    shall := false, must := true, will := false, require := false, should := true, may := false, encourage := false, discourage := false, consider := false },
  -- 4.4 n
  { ch := 4, sec := 4, letter := 14, page := 122,
    quote := "apply to all situations without exception",
    shall := false, must := false, will := false, require := false, should := false, may := false, encourage := false, discourage := false, consider := false },
  -- 4.4 o
  { ch := 4, sec := 4, letter := 15, page := 122,
    quote := "Detailed site conditions or constraints must be assessed on a case-by-case basis",
    shall := false, must := true, will := true, require := false, should := false, may := false, encourage := false, discourage := false, consider := false }
]

def countIf (p : Entry → Bool) : List Entry → Nat
  | [] => 0
  | e :: es => (if p e then 1 else 0) + countIf p es

/-! ## Counts, computed by Lean from the catalogue -/

/-- Number of lettered policies. -/
theorem catalogue_size : catalogue.length = 243 := by decide +kernel

/-- Number of policy sections (counted by their first lettered policy). -/
theorem section_count : countIf (fun e => e.letter == 1) catalogue = 53 := by decide +kernel

/-- Policies in Chapter 2. -/
theorem count_chapter_2 : countIf (fun e => e.ch == 2) catalogue = 117 := by decide +kernel

/-- Policies in Chapter 3. -/
theorem count_chapter_3 : countIf (fun e => e.ch == 3) catalogue = 103 := by decide +kernel

/-- Policies in Chapter 4. -/
theorem count_chapter_4 : countIf (fun e => e.ch == 4) catalogue = 23 := by decide +kernel

/-- Policies that use "shall", "must" or "require". -/
theorem count_strict : countIf (fun e => e.strict) catalogue = 14 := by decide +kernel

/-- Policies that use "will". -/
theorem count_will : countIf (fun e => e.will) catalogue = 18 := by decide +kernel

/-- Policies that apply without exception if 4.4 n is read literally, so that "will" counts. -/
theorem count_literal_mandatory : countIf (fun e => e.literalMandatory) catalogue = 30 := by decide +kernel

/-- Policies that use "should". -/
theorem count_should : countIf (fun e => e.should) catalogue = 143 := by decide +kernel

/-- Policies that use "should" and none of "shall", "must", "require". -/
theorem count_should_not_strict : countIf (fun e => e.should && !e.strict) catalogue = 139 := by decide +kernel

/-- Policies that mix "shall", "must" or "require" with "should". -/
theorem count_strict_and_should : countIf (fun e => e.strict && e.should) catalogue = 4 := by decide +kernel

/-- Policies whose only word with defined force is "will". -/
theorem count_will_only : countIf (fun e => e.will && !e.strict && !e.should) catalogue = 4 := by decide +kernel

/-- Policies that use no word whose force 4.4 defines, even counting "will". -/
theorem count_no_defined_force : countIf (fun e => !e.definedForce) catalogue = 86 := by decide +kernel

/-- Policies with no defined force when "will" is not counted. -/
theorem count_no_defined_force_strict_reading : countIf (fun e => !(e.strict || e.should)) catalogue = 90 := by decide +kernel

/-- Policies that use "may". -/
theorem count_may : countIf (fun e => e.may) catalogue = 37 := by decide +kernel

/-- Policies that use "encourage" or "encouraged". -/
theorem count_encourage : countIf (fun e => e.encourage) catalogue = 34 := by decide +kernel

/-- Policies that use "consider" or "explore" as the directive. -/
theorem count_consider : countIf (fun e => e.consider) catalogue = 24 := by decide +kernel

/-- Policies that use none of the nine directive words. -/
theorem count_no_directive_word : countIf (fun e => e.noDirectiveWord) catalogue = 21 := by decide +kernel

/-- The three classes used in the summary cover every policy exactly once:
strict; "should" without a strict word; neither. -/
theorem classes_partition :
    countIf (fun e => e.strict) catalogue
      + countIf (fun e => e.should && !e.strict) catalogue
      + countIf (fun e => !(e.strict || e.should)) catalogue
    = catalogue.length := by decide +kernel

end Guidebook
