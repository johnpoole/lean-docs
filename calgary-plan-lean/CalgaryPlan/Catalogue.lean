/-!
# Catalogue: every lettered policy in the Calgary Plan, in document order

Source: The Calgary Plan, Draft, May 2026 (City of Calgary; 96-page PDF dated
2026-05-20). Page numbers are the printed page numbers.

This is the neutral pass. Nothing here tests a question chosen in advance.
The unit is the document's own: one entry per lettered policy, from 2.1.1 a to
5.3.2 b. Each entry records where it is, a short verbatim quote, and which
directive words the policy uses.

The plan defines three words on page 5, under "Policy language":
* Must: the policy applies to all situations without exception.
* Should: the policy applies unless it can be clearly demonstrated that it is
  not reasonable, practical or feasible in a given situation.
* May: the policy is optional and gives permission.

Coding rules, applied by script (viewer/verify.py) to the full text of each
policy including its sub-items:
* `must`, `should`, `may`, `will`: the word appears anywhere in the policy.
* `form`: the first of must, should or may that the policy uses. 0 means it
  uses none of the three, 1 must, 2 should, 3 may.
* `required`: "is required" or "are required". `consider` also covers
  "explore". `encourage` and `discourage` match any form of the word.
* `neg`: "must not", "should not" or "may not".
* `qual`: a conditional phrase such as "where feasible", "when available",
  "if applicable" or "if warranted".
* Every quote was checked by script to appear verbatim in the PDF text.
-/

namespace CalgaryPlan

structure Entry where
  /-- Section number: 2.1.1 is ch 2, s1 1, s2 1. Sections 4.1 to 4.7 have s2 0. -/
  ch : Nat
  s1 : Nat
  s2 : Nat
  /-- Letter as a number: a is 1, b is 2, and so on. -/
  letter : Nat
  /-- Printed page number. -/
  page : Nat
  /-- A short verbatim quote identifying the policy. -/
  quote : String
  /-- First defined word used: 0 none, 1 must, 2 should, 3 may. -/
  form : Nat
  must : Bool
  should : Bool
  may : Bool
  will : Bool
  required : Bool
  encourage : Bool
  discourage : Bool
  consider : Bool
  neg : Bool
  qual : Bool

def catalogue : List Entry := [
  -- 2.1.1 a
  { ch := 2, s1 := 1, s2 := 1, letter := 1, page := 10,
    quote := "All redeveloping areas must accommodate growth and change.",
    form := 1, must := true, should := false, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 2.1.1 b
  { ch := 2, s1 := 1, s2 := 1, letter := 2, page := 10,
    quote := "The City should maintain a three- to five- year supply of serviced land, a",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 2.1.1 c
  { ch := 2, s1 := 1, s2 := 1, letter := 3, page := 10,
    quote := "Growth approvals and investment decisions should be informed by the impact a decision will",
    form := 2, must := false, should := true, may := false, will := true, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 2.1.1 d
  { ch := 2, s1 := 1, s2 := 1, letter := 4, page := 10,
    quote := "Citywide growth monitoring data and growth forecasts should be developed, maintained and made available",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 2.1.1 e
  { ch := 2, s1 := 1, s2 := 1, letter := 5, page := 11,
    quote := "Development should be planned to be compact, contiguous to existing development, readily serviced by",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 2.1.1 f
  { ch := 2, s1 := 1, s2 := 1, letter := 6, page := 11,
    quote := "Neighbourhoods should evolve to reflect the changing needs of Calgarians and support a range",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 2.1.1 g
  { ch := 2, s1 := 1, s2 := 1, letter := 7, page := 11,
    quote := "The highest densities of housing, employment uses, shops, services and other amenities should be",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 2.1.1 h
  { ch := 2, s1 := 1, s2 := 1, letter := 8, page := 11,
    quote := "All areas should have an interconnected mobility system for direct, efficient and safe walking,",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 2.1.1 i
  { ch := 2, s1 := 1, s2 := 1, letter := 9, page := 11,
    quote := "Infrastructure, including public spaces, mobility networks and public facilities, should be planned and adapted",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 2.1.1 j
  { ch := 2, s1 := 1, s2 := 1, letter := 10, page := 11,
    quote := "The City should renew municipal infrastructure through planned reinvestment, guided by asset condition, risk,",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 2.1.1 k
  { ch := 2, s1 := 1, s2 := 1, letter := 11, page := 11,
    quote := "Growth decisions should consider impacts to water demand and availability, air quality and natural",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := true, neg := false, qual := false },
  -- 2.1.1 l
  { ch := 2, s1 := 1, s2 := 1, letter := 12, page := 11,
    quote := "The City should consider relaxations to land use regulations to encourage community design and",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := true, discourage := false, consider := true, neg := false, qual := false },
  -- 2.1.1 m
  { ch := 2, s1 := 1, s2 := 1, letter := 13, page := 11,
    quote := "Growth investments in redeveloping areas should be prioritized over growth investments in developing areas.",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 2.1.1 n
  { ch := 2, s1 := 1, s2 := 1, letter := 14, page := 11,
    quote := "Growth in developing areas must demonstrate financial and environmental sustainability in alignment with The",
    form := 1, must := true, should := false, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 2.1.1 o
  { ch := 2, s1 := 1, s2 := 1, letter := 15, page := 11,
    quote := "Growth approvals in developing areas should prioritize land that is immediately serviceable by existing",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 2.1.1 p
  { ch := 2, s1 := 1, s2 := 1, letter := 16, page := 11,
    quote := "For capital and operating investment decisions requiring municipal funding to support growth, The City",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := true, neg := false, qual := false },
  -- 2.1.2 a
  { ch := 2, s1 := 1, s2 := 2, letter := 1, page := 12,
    quote := "The City should support housing affordability by facilitating a broad range of housing types,",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 2.1.2 b
  { ch := 2, s1 := 1, s2 := 2, letter := 2, page := 12,
    quote := "The City should allow a diversity of housing types in all neighbourhoods through supportive",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 2.1.2 c
  { ch := 2, s1 := 1, s2 := 2, letter := 3, page := 12,
    quote := "The City should target a minimum of 15 per cent non-market housing within each",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 2.1.2 d
  { ch := 2, s1 := 1, s2 := 2, letter := 4, page := 12,
    quote := "A mix of housing types should be located in areas with access to equitable,",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 2.1.2 e
  { ch := 2, s1 := 1, s2 := 2, letter := 5, page := 12,
    quote := "The City should minimize the loss of existing non-market housing and the displacement of",
    form := 2, must := false, should := true, may := false, will := false, required := true, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 2.1.2 f
  { ch := 2, s1 := 1, s2 := 2, letter := 6, page := 12,
    quote := "The City may acquire and use City-owned land to create non-market housing and mixed-",
    form := 3, must := false, should := false, may := true, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 2.1.2 g
  { ch := 2, s1 := 1, s2 := 2, letter := 7, page := 12,
    quote := "The City may sell or lease City-owned land to contribute to non-market housing or",
    form := 3, must := false, should := false, may := true, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 2.1.2 h
  { ch := 2, s1 := 1, s2 := 2, letter := 8, page := 12,
    quote := "The City should support innovative designs, construction or modifications for new and existing housing",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 2.1.2 i
  { ch := 2, s1 := 1, s2 := 2, letter := 9, page := 12,
    quote := "The City should support low-carbon and climate-resilient design and construction of new housing developments",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 2.1.2 j
  { ch := 2, s1 := 1, s2 := 2, letter := 10, page := 12,
    quote := "The City should partner with other orders of government, non-governmental agencies, service providers and",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 2.1.2 k
  { ch := 2, s1 := 1, s2 := 2, letter := 11, page := 12,
    quote := "The City may partner with Indigenous peoples and housing organizations to address unmet housing",
    form := 3, must := false, should := false, may := true, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 2.1.3 a
  { ch := 2, s1 := 1, s2 := 3, letter := 1, page := 13,
    quote := "The City should support economic diversification and enable new and existing innovative, emerging technologies,",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 2.1.3 b
  { ch := 2, s1 := 1, s2 := 3, letter := 2, page := 13,
    quote := "City processes should be user friendly and supportive of new and small businesses.",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 2.1.3 c
  { ch := 2, s1 := 1, s2 := 3, letter := 3, page := 13,
    quote := "City processes and policies should be developed with the intention of creating opportunities for",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 2.1.3 d
  { ch := 2, s1 := 1, s2 := 3, letter := 4, page := 13,
    quote := "The City should encourage retail and local commercial growth, particularly around transit stations on",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := true, discourage := false, consider := false, neg := false, qual := false },
  -- 2.1.3 e
  { ch := 2, s1 := 1, s2 := 3, letter := 5, page := 13,
    quote := "The City should encourage retail, commercial and employment uses in all neighbourhood areas.",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := true, discourage := false, consider := false, neg := false, qual := false },
  -- 2.1.3 f
  { ch := 2, s1 := 1, s2 := 3, letter := 6, page := 13,
    quote := "The City should support food production, including long-term urban agriculture and agri-tourism, throughout the",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 2.1.3 g
  { ch := 2, s1 := 1, s2 := 3, letter := 7, page := 13,
    quote := "The City should support childcare facilities throughout the city.",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 2.1.3 h
  { ch := 2, s1 := 1, s2 := 3, letter := 8, page := 13,
    quote := "The City should support arts and culture throughout the city, including co-locating with other",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 2.2.1 a
  { ch := 2, s1 := 2, s2 := 1, letter := 1, page := 16,
    quote := "Greater Downtown should achieve a minimum of 60 per cent of travel occurring by",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 2.2.1 b
  { ch := 2, s1 := 2, s2 := 1, letter := 2, page := 16,
    quote := "Walking should be prioritized over other travel options by providing a high-quality, connected network",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 2.2.1 c
  { ch := 2, s1 := 2, s2 := 1, letter := 3, page := 16,
    quote := "The City should increase the amount and quality of public space in the Greater",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 2.2.1 d
  { ch := 2, s1 := 2, s2 := 1, letter := 4, page := 16,
    quote := "Downtown vibrancy should be encouraged by supporting festivals, events and activations on streets and",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := true, discourage := false, consider := false, neg := false, qual := false },
  -- 2.2.1 e
  { ch := 2, s1 := 2, s2 := 1, letter := 5, page := 16,
    quote := "The Plus 15 Network should be a part of the walking network with clearly",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 2.2.1 f
  { ch := 2, s1 := 2, s2 := 1, letter := 6, page := 16,
    quote := "New vehicle-oriented building forms, uses and designs should not be allowed in the Greater",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := true, qual := false },
  -- 2.2.1 g
  { ch := 2, s1 := 2, s2 := 1, letter := 7, page := 16,
    quote := "The City should continue to support the Greater Downtown as a hub for business,",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 2.2.1 h
  { ch := 2, s1 := 2, s2 := 1, letter := 8, page := 16,
    quote := "Development should reduce shadowing on the Bow and Elbow Rivers, and their parks and",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 2.2.1 i
  { ch := 2, s1 := 2, s2 := 1, letter := 9, page := 17,
    quote := "Public spaces should be safe and accessible to enhance the overall experience for people",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 2.2.1 j
  { ch := 2, s1 := 2, s2 := 1, letter := 10, page := 17,
    quote := "Shops, restaurants and other retail uses should have direct access from the sidewalk with",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 2.2.1 k
  { ch := 2, s1 := 2, s2 := 1, letter := 11, page := 17,
    quote := "Driveway access and commercial vehicle loading areas should be infrequent, and designed to protect",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 2.2.1 l
  { ch := 2, s1 := 2, s2 := 1, letter := 12, page := 17,
    quote := "Passive functions with views of the sidewalk and street should be adjacent to the",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 2.2.1 m
  { ch := 2, s1 := 2, s2 := 1, letter := 13, page := 17,
    quote := "Transit operations should be accommodated along the high activity streets that coincide with transit",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 2.2.1 n
  { ch := 2, s1 := 2, s2 := 1, letter := 14, page := 17,
    quote := "Transit priority measures should be used to accommodate high volumes of transit traffic.",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 2.2.1 o
  { ch := 2, s1 := 2, s2 := 1, letter := 15, page := 17,
    quote := "Transit station and bus stop infrastructure may be incorporated into the surrounding buildings.",
    form := 3, must := false, should := false, may := true, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 2.2.1 p
  { ch := 2, s1 := 2, s2 := 1, letter := 16, page := 17,
    quote := "Transit stations should be integrated with the public realm, considering factors like architectural style,",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := true, neg := false, qual := false },
  -- 2.2.1 q
  { ch := 2, s1 := 2, s2 := 1, letter := 17, page := 17,
    quote := "Driveway access and commercial vehicle loading areas should be infrequent and designed to protect",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 2.2.1 r
  { ch := 2, s1 := 2, s2 := 1, letter := 18, page := 17,
    quote := "Walking connections between transit lines, regional transit and other travel options should be as",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := true },
  -- 2.2.1 s
  { ch := 2, s1 := 2, s2 := 1, letter := 19, page := 17,
    quote := "Transit priority areas should be accessible, comfortable and safe by implementing measures such as",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 2.2.1 t
  { ch := 2, s1 := 2, s2 := 1, letter := 20, page := 17,
    quote := "Wayfinding should be clear and intuitive to guide people to nearby transit routes and",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 2.2.1 u
  { ch := 2, s1 := 2, s2 := 1, letter := 21, page := 17,
    quote := "Street trees, green stormwater infrastructure, linear parks and naturalized landscape areas should be integrated",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 2.2.1 v
  { ch := 2, s1 := 2, s2 := 1, letter := 22, page := 17,
    quote := "Connectivity between the park system, including river pathways, should be enhanced.",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 2.2.1 w
  { ch := 2, s1 := 2, s2 := 1, letter := 23, page := 17,
    quote := "The City should promote biodiversity within the Greater Downtown.",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 2.2.1 x
  { ch := 2, s1 := 2, s2 := 1, letter := 24, page := 17,
    quote := "A network of protected lanes and pathways should be planned, designed and built to",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 2.2.1 y
  { ch := 2, s1 := 2, s2 := 1, letter := 25, page := 17,
    quote := "Traffic calming, enhanced intersections and other safety measures should be implemented to create a",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 2.2.1 z
  { ch := 2, s1 := 2, s2 := 1, letter := 26, page := 17,
    quote := "End-of-trip infrastructure, including bike and e-scooter parking, secure storage or repair facilities, should be",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 2.2.2 a
  { ch := 2, s1 := 2, s2 := 2, letter := 1, page := 18,
    quote := "In redeveloping areas, a local area plan should be used to plan Neighbourhood –",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 2.2.2 b
  { ch := 2, s1 := 2, s2 := 2, letter := 2, page := 18,
    quote := "In developing areas, Neighbourhood – High Activity areas should be planned and developed to",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 2.2.2 c
  { ch := 2, s1 := 2, s2 := 2, letter := 3, page := 18,
    quote := "Neighbourhood – High Activity areas should allow a broad range of uses including housing,",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 2.2.2 d
  { ch := 2, s1 := 2, s2 := 2, letter := 4, page := 18,
    quote := "Light industrial uses may be located in a Neighbourhood – High Activity area when",
    form := 3, must := false, should := false, may := true, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 2.2.2 e
  { ch := 2, s1 := 2, s2 := 2, letter := 5, page := 18,
    quote := "City owned spaces should be designed to support increased demand and use from population",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 2.2.2 f
  { ch := 2, s1 := 2, s2 := 2, letter := 6, page := 18,
    quote := "Neighbourhood – High Activity areas should allow a",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 2.2.2 g
  { ch := 2, s1 := 2, s2 := 2, letter := 7, page := 18,
    quote := "The highest building scale may be appropriate at locations in close proximity to a",
    form := 3, must := false, should := false, may := true, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 2.2.2 h
  { ch := 2, s1 := 2, s2 := 2, letter := 8, page := 18,
    quote := "Lower building scales may be appropriate in contexts further from transit stations or in",
    form := 3, must := false, should := false, may := true, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 2.2.2 i
  { ch := 2, s1 := 2, s2 := 2, letter := 9, page := 18,
    quote := "Active frontages should be encouraged in areas with the greatest activity.",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := true, discourage := false, consider := false, neg := false, qual := false },
  -- 2.2.2 j
  { ch := 2, s1 := 2, s2 := 2, letter := 10, page := 18,
    quote := "New vehicle-oriented building forms and designs should not be allowed in Neighbourhood – High",
    form := 2, must := false, should := true, may := true, will := false, required := false, encourage := false, discourage := false, consider := false, neg := true, qual := false },
  -- 2.2.2 k
  { ch := 2, s1 := 2, s2 := 2, letter := 11, page := 18,
    quote := "Walking and wheeling networks should be improved to be higher quality, support more use",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 2.2.3 a
  { ch := 2, s1 := 2, s2 := 3, letter := 1, page := 20,
    quote := "In redeveloping areas, a local area plan should be used to plan Neighbourhood –",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 2.2.3 b
  { ch := 2, s1 := 2, s2 := 3, letter := 2, page := 20,
    quote := "In developing areas, Neighbourhood – Moderate Activity areas should be planned and developed to",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 2.2.3 c
  { ch := 2, s1 := 2, s2 := 3, letter := 3, page := 20,
    quote := "Neighbourhood – Moderate Activity areas should allow a broad range of uses including housing,",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 2.2.3 d
  { ch := 2, s1 := 2, s2 := 3, letter := 4, page := 20,
    quote := "Light industrial uses may be located in a Neighbourhood – Moderate Activity area when",
    form := 3, must := false, should := false, may := true, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 2.2.3 e
  { ch := 2, s1 := 2, s2 := 3, letter := 5, page := 20,
    quote := "City-owned public spaces should support increased demand from population growth.",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 2.2.3 f
  { ch := 2, s1 := 2, s2 := 3, letter := 6, page := 20,
    quote := "Neighbourhood – Moderate Activity areas should allow a mix of limited, low and mid-building",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 2.2.3 g
  { ch := 2, s1 := 2, s2 := 3, letter := 7, page := 20,
    quote := "Higher building scales may be appropriate if the building has appropriate transitions to adjacent",
    form := 3, must := false, should := false, may := true, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 2.2.3 h
  { ch := 2, s1 := 2, s2 := 3, letter := 8, page := 20,
    quote := "Active frontages should be encouraged in areas with the greatest activity.",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := true, discourage := false, consider := false, neg := false, qual := false },
  -- 2.2.3 i
  { ch := 2, s1 := 2, s2 := 3, letter := 9, page := 20,
    quote := "Walking and wheeling networks should be improved to be higher quality, support more use",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 2.2.4 a
  { ch := 2, s1 := 2, s2 := 4, letter := 1, page := 22,
    quote := "Any new area structure plans, or new amendments to area structure plans, must identify",
    form := 1, must := true, should := false, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 2.2.4 b
  { ch := 2, s1 := 2, s2 := 4, letter := 2, page := 22,
    quote := "Neighbourhood – Light Activity areas should enable development of limited and low-building scales (refer",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 2.2.4 c
  { ch := 2, s1 := 2, s2 := 4, letter := 3, page := 22,
    quote := "Building scales greater than low may be appropriate if the building has appropriate transitions",
    form := 3, must := false, should := false, may := true, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 2.2.4 d
  { ch := 2, s1 := 2, s2 := 4, letter := 4, page := 22,
    quote := "Neighbourhood – Light Activity areas should allow a broad range of uses including housing,",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 2.2.4 e
  { ch := 2, s1 := 2, s2 := 4, letter := 5, page := 22,
    quote := "Uses that attract significant activity from outside the local area should be discouraged. Area",
    form := 2, must := false, should := true, may := true, will := false, required := false, encourage := false, discourage := true, consider := false, neg := false, qual := false },
  -- 2.2.4 f
  { ch := 2, s1 := 2, s2 := 4, letter := 6, page := 22,
    quote := "Walking networks should be improved to be higher quality, support more use and provide",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 2.2.5 g
  { ch := 2, s1 := 2, s2 := 5, letter := 7, page := 24,
    quote := "The City should encourage the co-location of complementary industrial and employment uses at a",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := true, discourage := false, consider := false, neg := false, qual := false },
  -- 2.2.5 h
  { ch := 2, s1 := 2, s2 := 5, letter := 8, page := 24,
    quote := "The City should support circular economy practices that allow businesses and industry to thrive",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 2.2.5 i
  { ch := 2, s1 := 2, s2 := 5, letter := 9, page := 24,
    quote := "Industrial sites should have efficient connections to the goods movement network and support the",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 2.2.5 j
  { ch := 2, s1 := 2, s2 := 5, letter := 10, page := 24,
    quote := "Multiple travel options, including transit, walking and wheeling networks, should be available for workers",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 2.2.5 k
  { ch := 2, s1 := 2, s2 := 5, letter := 11, page := 24,
    quote := "The City should encourage climate-resilient infrastructure, innovative design and renewable energy for large sites",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := true, discourage := false, consider := false, neg := false, qual := false },
  -- 2.2.5 l
  { ch := 2, s1 := 2, s2 := 5, letter := 12, page := 24,
    quote := "Regional recreation and sport facilities may be located in industrial areas where extensive land",
    form := 3, must := false, should := false, may := true, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 2.2.5 m
  { ch := 2, s1 := 2, s2 := 5, letter := 13, page := 25,
    quote := "Industrial – Mixed areas should support industrial development as the primary land use, and",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 2.2.5 n
  { ch := 2, s1 := 2, s2 := 5, letter := 14, page := 25,
    quote := "Contextual, non-industrial developments that support industrial development are",
    form := 0, must := false, should := false, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 2.2.5 o
  { ch := 2, s1 := 2, s2 := 5, letter := 15, page := 25,
    quote := "Industrial uses should be retained that provide access to the goods movement network. Limited",
    form := 2, must := false, should := true, may := true, will := false, required := false, encourage := false, discourage := false, consider := true, neg := false, qual := false },
  -- 2.2.5 p
  { ch := 2, s1 := 2, s2 := 5, letter := 16, page := 25,
    quote := "Additional noise reducing buffers and landscaping areas for new construction of non-industrial developments should",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 2.2.5 q
  { ch := 2, s1 := 2, s2 := 5, letter := 17, page := 25,
    quote := "Industrial – Core areas should be for industrial operations, particularly on parcels five hectares",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 2.2.5 r
  { ch := 2, s1 := 2, s2 := 5, letter := 18, page := 25,
    quote := "Ancillary non-industrial uses in Industrial – Core areas may be allowed to support the",
    form := 3, must := false, should := false, may := true, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 2.2.5 s
  { ch := 2, s1 := 2, s2 := 5, letter := 19, page := 25,
    quote := "Industrial – Core areas must not allow new standalone multi-residential, office, regional retail, religious",
    form := 1, must := true, should := false, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := true, qual := false },
  -- 2.2.5 t
  { ch := 2, s1 := 2, s2 := 5, letter := 20, page := 25,
    quote := "The land supply of Industrial – Core should be increased near the goods movement",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 2.3.1 a
  { ch := 2, s1 := 3, s2 := 1, letter := 1, page := 28,
    quote := "The public realm, including civic facilities, transit stops, and mixed-use commercial developments should be",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 2.3.1 b
  { ch := 2, s1 := 3, s2 := 1, letter := 2, page := 28,
    quote := "For civic facilities, mixed-use and commercial developments, the public realm should consider public art",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := true, neg := false, qual := false },
  -- 2.3.1 c
  { ch := 2, s1 := 3, s2 := 1, letter := 3, page := 28,
    quote := "Publicly accessible privately owned spaces should be encouraged in large private developments including institutions,",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := true, discourage := false, consider := false, neg := false, qual := false },
  -- 2.3.1 d
  { ch := 2, s1 := 3, s2 := 1, letter := 4, page := 28,
    quote := "Public spaces and publicly accessible privately owned spaces should incorporate natural features, trees and",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := true, neg := false, qual := false },
  -- 2.3.1 e
  { ch := 2, s1 := 3, s2 := 1, letter := 5, page := 28,
    quote := "Public spaces should have access to accessible basic amenities within walking distance.",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 2.3.1 f
  { ch := 2, s1 := 3, s2 := 1, letter := 6, page := 28,
    quote := "The public realm should be designed to be inclusive, reflecting a diversity of identities,",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 2.3.2 a
  { ch := 2, s1 := 3, s2 := 2, letter := 1, page := 29,
    quote := "Development sites should be designed to integrate with the current and future planned context,",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 2.3.2 b
  { ch := 2, s1 := 3, s2 := 2, letter := 2, page := 29,
    quote := "Large developments should incorporate landscaped, shared amenity spaces with connections to streets and nearby",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 2.3.2 c
  { ch := 2, s1 := 3, s2 := 2, letter := 3, page := 29,
    quote := "Development sites adjacent to natural areas may consider providing space to support interconnected corridors",
    form := 3, must := false, should := false, may := true, will := false, required := false, encourage := false, discourage := false, consider := true, neg := false, qual := false },
  -- 2.3.2 d
  { ch := 2, s1 := 3, s2 := 2, letter := 4, page := 29,
    quote := "Unique architectural, topographical, landscape, scenic, ecological, recreational or cultural elements should be identified and",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 2.3.2 e
  { ch := 2, s1 := 3, s2 := 2, letter := 5, page := 29,
    quote := "Sites should be designed to provide opportunities for longevity and adaptation to different uses",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 2.3.2 f
  { ch := 2, s1 := 3, s2 := 2, letter := 6, page := 29,
    quote := "New developments should design interfaces to",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := true, neg := false, qual := false },
  -- 2.3.2 g
  { ch := 2, s1 := 3, s2 := 2, letter := 7, page := 29,
    quote := "Site layout and landscaping should minimize the need for watering, provide comfortable amenity areas",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 2.3.2 h
  { ch := 2, s1 := 3, s2 := 2, letter := 8, page := 29,
    quote := "Parking lots and structures should provide safe, comfortable and accessible walking connections and landscaping.",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := true },
  -- 2.3.2 i
  { ch := 2, s1 := 3, s2 := 2, letter := 9, page := 29,
    quote := "Vehicular access, and service areas should be located off a lane, when available.",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := true },
  -- 2.3.2 j
  { ch := 2, s1 := 3, s2 := 2, letter := 10, page := 29,
    quote := "Sites must provide safe and sufficient access for emergency response, emergency access and emergency",
    form := 1, must := true, should := false, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 2.3.3 a
  { ch := 2, s1 := 3, s2 := 3, letter := 1, page := 30,
    quote := "Buildings should integrate accessible building design.",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 2.3.3 b
  { ch := 2, s1 := 3, s2 := 3, letter := 2, page := 30,
    quote := "Buildings should be designed to integrate into its surroundings and context, with consideration for",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := true, neg := false, qual := false },
  -- 2.3.3 c
  { ch := 2, s1 := 3, s2 := 3, letter := 3, page := 30,
    quote := "Development should:",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := true, neg := false, qual := false },
  -- 2.3.3 d
  { ch := 2, s1 := 3, s2 := 3, letter := 4, page := 30,
    quote := "Large buildings should be designed to mitigate wind and shadow impact on the public",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 2.3.3 e
  { ch := 2, s1 := 3, s2 := 3, letter := 5, page := 30,
    quote := "Buildings with retail frontages should be designed with finer-grain details such as multiple uses",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 2.3.3 f
  { ch := 2, s1 := 3, s2 := 3, letter := 6, page := 30,
    quote := "Parking structures should be designed for adaptive reuse and integrated into development, and be",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 2.3.3 g
  { ch := 2, s1 := 3, s2 := 3, letter := 7, page := 30,
    quote := "Commercial and residential entrances should be distinguished, easy to find, accessible and directly connected",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 2.3.3 h
  { ch := 2, s1 := 3, s2 := 3, letter := 8, page := 30,
    quote := "Buildings within and adjacent to the ecological network should use bird-friendly urban design strategies.",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 2.3.3 i
  { ch := 2, s1 := 3, s2 := 3, letter := 9, page := 30,
    quote := "Buildings adjacent to the ecological network and park system should mitigate shadowing and minimize",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 2.3.3 j
  { ch := 2, s1 := 3, s2 := 3, letter := 10, page := 30,
    quote := "The City should encourage buildings that: i. Use low carbon, locally sourced, recycled and",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := true, discourage := false, consider := false, neg := false, qual := false },
  -- 2.3.4 a
  { ch := 2, s1 := 3, s2 := 4, letter := 1, page := 31,
    quote := "The City should ensure that the conservation of heritage resources is based on a",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 2.3.4 b
  { ch := 2, s1 := 3, s2 := 4, letter := 2, page := 31,
    quote := "The City may engage with Indigenous peoples for increased understanding of the distinct Indigenous",
    form := 3, must := false, should := false, may := true, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 2.3.4 c
  { ch := 2, s1 := 3, s2 := 4, letter := 3, page := 31,
    quote := "The City should explore, develop and implement all available tools and mechanisms to conserve",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := true, neg := false, qual := false },
  -- 2.3.4 d
  { ch := 2, s1 := 3, s2 := 4, letter := 4, page := 31,
    quote := "Development impacting heritage resources listed on the Inventory of Evaluated Historic Resources should pursue",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 2.3.4 e
  { ch := 2, s1 := 3, s2 := 4, letter := 5, page := 31,
    quote := "The City may request a conservation study to assist in the review process and",
    form := 3, must := false, should := false, may := true, will := false, required := false, encourage := false, discourage := false, consider := true, neg := false, qual := false },
  -- 2.3.4 f
  { ch := 2, s1 := 3, s2 := 4, letter := 6, page := 31,
    quote := "Development should integrate conservation best practices and national heritage conservation standards and guidelines into",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 2.3.4 g
  { ch := 2, s1 := 3, s2 := 4, letter := 7, page := 31,
    quote := "Development impacting heritage resources are encouraged to conserve the embodied energy and carbon and",
    form := 0, must := false, should := false, may := false, will := false, required := false, encourage := true, discourage := false, consider := true, neg := false, qual := false },
  -- 2.3.4 h
  { ch := 2, s1 := 3, s2 := 4, letter := 8, page := 31,
    quote := "The City should support the adaptive re-use and conservation of heritage resources.",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 2.3.4 i
  { ch := 2, s1 := 3, s2 := 4, letter := 9, page := 31,
    quote := "Developments that include heritage conservation measures should integrate heritage resources in a way that",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 2.3.4 j
  { ch := 2, s1 := 3, s2 := 4, letter := 10, page := 31,
    quote := "The City should consider relaxations to land use regulations for the conservation of heritage",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := true, neg := false, qual := false },
  -- 2.3.4 k
  { ch := 2, s1 := 3, s2 := 4, letter := 11, page := 31,
    quote := "Development adjacent to heritage resources should provide compatible, contemporary and distinguishable interpretations of traditional",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 2.3.4 l
  { ch := 2, s1 := 3, s2 := 4, letter := 12, page := 31,
    quote := "Development, which includes the demolition of any sites currently listed on Calgary’s Inventory of",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 2.3.4 m
  { ch := 2, s1 := 3, s2 := 4, letter := 13, page := 31,
    quote := "The City should incorporate relevant heritage interpretative elements reflective of the formally assessed history",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 2.3.4 n
  { ch := 2, s1 := 3, s2 := 4, letter := 14, page := 31,
    quote := "Development in heritage commercial areas should conserve heritage resources and encourage complementary development through",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := true, discourage := false, consider := false, neg := false, qual := false },
  -- 2.3.5 a
  { ch := 2, s1 := 3, s2 := 5, letter := 1, page := 32,
    quote := "Public art should be integrated within public spaces, particularly new public buildings, infrastructure and",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 2.3.5 b
  { ch := 2, s1 := 3, s2 := 5, letter := 2, page := 32,
    quote := "Public art should be promoted as part of building and landscape design citywide, particularly",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 2.3.5 c
  { ch := 2, s1 := 3, s2 := 5, letter := 3, page := 32,
    quote := "Public art must be location-appropriate through its inspiration, position, design and scale, and how",
    form := 1, must := true, should := false, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 2.3.5 d
  { ch := 2, s1 := 3, s2 := 5, letter := 4, page := 32,
    quote := "Public art should be engaging, interactive, educational, seasonal and reflective of multiple histories and",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 2.3.5 e
  { ch := 2, s1 := 3, s2 := 5, letter := 5, page := 32,
    quote := "The City should work with Indigenous peoples and artists on processes and opportunities for",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 2.3.5 f
  { ch := 2, s1 := 3, s2 := 5, letter := 6, page := 32,
    quote := "The City should ensure that public art reflects the city’s diverse identities, perspectives and",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 2.3.6 a
  { ch := 2, s1 := 3, s2 := 6, letter := 1, page := 32,
    quote := "The City should consider cumulative impacts of land use and mobility planning decisions on",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := true, neg := false, qual := false },
  -- 2.3.6 b
  { ch := 2, s1 := 3, s2 := 6, letter := 2, page := 32,
    quote := "The City should conduct risk analyses to identify climate and environment hazards and develop",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 2.3.6 c
  { ch := 2, s1 := 3, s2 := 6, letter := 3, page := 32,
    quote := "Development should minimize exposure and vulnerabilities to natural hazards by identifying hazard areas, applying",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 2.3.6 d
  { ch := 2, s1 := 3, s2 := 6, letter := 4, page := 32,
    quote := "The City should support public awareness initiatives of hazards, risks and measures people can",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 2.3.6 e
  { ch := 2, s1 := 3, s2 := 6, letter := 5, page := 32,
    quote := "Development next to freight rail corridors must consider risk and hazards and deploy appropriate",
    form := 1, must := true, should := false, may := false, will := false, required := false, encourage := false, discourage := false, consider := true, neg := false, qual := false },
  -- 2.3.7 a
  { ch := 2, s1 := 3, s2 := 7, letter := 1, page := 33,
    quote := "River flood area management actions must prioritize public safety, minimize property damage and support",
    form := 1, must := true, should := false, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 2.3.7 b
  { ch := 2, s1 := 3, s2 := 7, letter := 2, page := 33,
    quote := "The City should establish land use and development regulations for the river flood area",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 2.3.7 c
  { ch := 2, s1 := 3, s2 := 7, letter := 3, page := 33,
    quote := "Land use regulations should consider the most current climate data, flood modelling and flood",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := true, neg := false, qual := false },
  -- 2.3.7 d
  { ch := 2, s1 := 3, s2 := 7, letter := 4, page := 33,
    quote := "Land use regulations should account for the risks remaining after upstream and community scale",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 2.3.7 e
  { ch := 2, s1 := 3, s2 := 7, letter := 5, page := 33,
    quote := "Development should be designed to reduce the need for new flood mitigation infrastructure and",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 2.3.7 f
  { ch := 2, s1 := 3, s2 := 7, letter := 6, page := 33,
    quote := "New development in the floodway, or high hazard flood fringe, must be refused by",
    form := 1, must := true, should := false, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 2.3.7 g
  { ch := 2, s1 := 3, s2 := 7, letter := 7, page := 33,
    quote := "Development in flood hazard areas must include flood protection measures that mitigate risk at",
    form := 1, must := true, should := false, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 2.3.7 h
  { ch := 2, s1 := 3, s2 := 7, letter := 8, page := 33,
    quote := "When existing sites have multiple flood hazard areas identified and they are redeveloped, buildings",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := true },
  -- 2.3.7 i
  { ch := 2, s1 := 3, s2 := 7, letter := 9, page := 33,
    quote := "New area structure plans must include cumulative protection measures to mitigate flood damage risk",
    form := 1, must := true, should := false, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 2.3.7 j
  { ch := 2, s1 := 3, s2 := 7, letter := 10, page := 33,
    quote := "The City should consider the cumulative impacts of development in the river flood area",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := true, neg := false, qual := false },
  -- 2.3.7 k
  { ch := 2, s1 := 3, s2 := 7, letter := 11, page := 33,
    quote := "Municipal flood mitigation infrastructure should be maintained and managed following industry-leading best practices.",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 2.3.7 l
  { ch := 2, s1 := 3, s2 := 7, letter := 12, page := 33,
    quote := "Critical and utility infrastructure within flood hazard areas should be designed to at least",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 3.1.1 a
  { ch := 3, s1 := 1, s2 := 1, letter := 1, page := 36,
    quote := "The ecological network should be protected, restored and connections improved between environmentally significant areas.",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 3.1.1 b
  { ch := 3, s1 := 1, s2 := 1, letter := 2, page := 36,
    quote := "Environmentally significant areas within the major and supporting ecological network should be preserved first",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 3.1.1 c
  { ch := 3, s1 := 1, s2 := 1, letter := 3, page := 36,
    quote := "Environmentally significant areas should be protected throughout the",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 3.1.1 d
  { ch := 3, s1 := 1, s2 := 1, letter := 4, page := 36,
    quote := "Development should limit fragmentation of, and minimize cumulative impacts on, the ecological network.",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 3.1.1 e
  { ch := 3, s1 := 1, s2 := 1, letter := 5, page := 36,
    quote := "Development adjacent to the ecological network should integrate buffers and other urban design features",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 3.1.1 f
  { ch := 3, s1 := 1, s2 := 1, letter := 6, page := 36,
    quote := "Development within and adjacent to the major and supporting ecological network should minimize the",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 3.1.1 g
  { ch := 3, s1 := 1, s2 := 1, letter := 7, page := 36,
    quote := "Public access within the ecological network should be provided in ways that do not",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 3.1.1 h
  { ch := 3, s1 := 1, s2 := 1, letter := 8, page := 36,
    quote := "The City may work with Indigenous peoples in the protection, restoration and reconnection of",
    form := 3, must := false, should := false, may := true, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 3.1.1 i
  { ch := 3, s1 := 1, s2 := 1, letter := 9, page := 36,
    quote := "Development on private land within the ecological network should maintain or restore ecological connectivity.",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 3.1.1 j
  { ch := 3, s1 := 1, s2 := 1, letter := 10, page := 38,
    quote := "Areas adjacent to rivers and creeks should be designed, planned and managed to enable",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 3.1.1 k
  { ch := 3, s1 := 1, s2 := 1, letter := 11, page := 38,
    quote := "The City should implement bioengineering or vegetative techniques where erosion protection is required.",
    form := 2, must := false, should := true, may := false, will := false, required := true, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 3.1.1 l
  { ch := 3, s1 := 1, s2 := 1, letter := 12, page := 38,
    quote := "Riparian areas in the major and supporting ecological network should be conserved and restored",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 3.1.1 m
  { ch := 3, s1 := 1, s2 := 1, letter := 13, page := 38,
    quote := "The City should investigate opportunities to support riparian health in appropriate areas by allowing",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 3.1.1 n
  { ch := 3, s1 := 1, s2 := 1, letter := 14, page := 38,
    quote := "New developments that negatively impact the existing ecological network along river and creek valleys,",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := true, consider := false, neg := false, qual := false },
  -- 3.1.1 o
  { ch := 3, s1 := 1, s2 := 1, letter := 15, page := 38,
    quote := "Public recreational access to rivers and creeks should maintain ecological health, protect water quality,",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 3.1.1 p
  { ch := 3, s1 := 1, s2 := 1, letter := 16, page := 38,
    quote := "The local ecological network should be naturalized, where appropriate.",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := true },
  -- 3.1.1 q
  { ch := 3, s1 := 1, s2 := 1, letter := 17, page := 38,
    quote := "Infrastructure corridors and underutilized City-owned lands should be naturalized when not conflicting with the",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 3.1.1 r
  { ch := 3, s1 := 1, s2 := 1, letter := 18, page := 38,
    quote := "The City should maintain the natural stormwater functions of the ecological network.",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 3.1.2 a
  { ch := 3, s1 := 1, s2 := 2, letter := 1, page := 39,
    quote := "The City must adopt a coordinated approach to managing water use, planning and decision",
    form := 1, must := true, should := false, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 3.1.2 b
  { ch := 3, s1 := 1, s2 := 2, letter := 2, page := 39,
    quote := "Waterways, wetlands and their riparian areas should be protected, maintained, enhanced and restored.",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 3.1.2 c
  { ch := 3, s1 := 1, s2 := 2, letter := 3, page := 39,
    quote := "Where The City of Calgary has jurisdiction, the Glenmore and Bearspaw Reservoirs must be",
    form := 1, must := true, should := false, may := true, will := false, required := false, encourage := false, discourage := false, consider := true, neg := false, qual := false },
  -- 3.1.2 d
  { ch := 3, s1 := 1, s2 := 2, letter := 4, page := 39,
    quote := "As rivers are sacred to Indigenous peoples, The City may work with Indigenous peoples",
    form := 3, must := false, should := false, may := true, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 3.1.2 e
  { ch := 3, s1 := 1, s2 := 2, letter := 5, page := 39,
    quote := "The City may seek opportunities to increase access to rivers within City-owned lands for",
    form := 3, must := false, should := false, may := true, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 3.1.2 f
  { ch := 3, s1 := 1, s2 := 2, letter := 6, page := 39,
    quote := "Source and ground water resources should be protected, maintained, enhanced and restored.",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 3.1.2 g
  { ch := 3, s1 := 1, s2 := 2, letter := 7, page := 39,
    quote := "Drinking water protection zones should be incorporated into city and regional land use planning",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 3.1.2 h
  { ch := 3, s1 := 1, s2 := 2, letter := 8, page := 39,
    quote := "Stormwater management facility discharges and outfalls must be downstream of drinking water protection zones,",
    form := 1, must := true, should := false, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 3.1.2 i
  { ch := 3, s1 := 1, s2 := 2, letter := 9, page := 39,
    quote := "Natural infrastructure should be protected, restored and enhanced in the city to maintain source",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 3.1.2 j
  { ch := 3, s1 := 1, s2 := 2, letter := 10, page := 39,
    quote := "Development should incorporate water conservation measures in site, building and landscaping designs.",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 3.1.2 k
  { ch := 3, s1 := 1, s2 := 2, letter := 11, page := 39,
    quote := "The City should invest in water demand management programs, water reuse strategies, stormwater use",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 3.1.2 l
  { ch := 3, s1 := 1, s2 := 2, letter := 12, page := 39,
    quote := "The City should promote the use or reuse of non-potable water for activities such",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 3.1.3 a
  { ch := 3, s1 := 1, s2 := 3, letter := 1, page := 40,
    quote := "Environmentally significant areas should be protected and restored on public land.",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 3.1.3 b
  { ch := 3, s1 := 1, s2 := 3, letter := 2, page := 40,
    quote := "The City should protect natural habitats representative of the local landscape.",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 3.1.3 c
  { ch := 3, s1 := 1, s2 := 3, letter := 3, page := 40,
    quote := "The City should increase biodiversity on lands outside of the ecological network.",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 3.1.3 d
  { ch := 3, s1 := 1, s2 := 3, letter := 4, page := 40,
    quote := "Environmental reserve, conservation reserve and naturalized municipal reserve disturbed by construction should be restored",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 3.1.3 e
  { ch := 3, s1 := 1, s2 := 3, letter := 5, page := 40,
    quote := "Natural forested areas, including those that do not qualify for environmental reserve, should be",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 3.1.3 f
  { ch := 3, s1 := 1, s2 := 3, letter := 6, page := 40,
    quote := "The City should investigate forest management practices to mitigate fire risk and support natural",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 3.1.3 g
  { ch := 3, s1 := 1, s2 := 3, letter := 7, page := 40,
    quote := "Landscaping should incorporate drought-tolerant, native and climate-adaptive vegetation.",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 3.1.3 h
  { ch := 3, s1 := 1, s2 := 3, letter := 8, page := 40,
    quote := "Green stormwater infrastructure should be integrated throughout the urban environment.",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 3.1.3 i
  { ch := 3, s1 := 1, s2 := 3, letter := 9, page := 40,
    quote := "An 18-metre development setback should be applied from the top of slope of ravines,",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 3.1.3 j
  { ch := 3, s1 := 1, s2 := 3, letter := 10, page := 40,
    quote := "Development must assess the risk of slope instability over time and should use vegetation",
    form := 1, must := true, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 3.1.3 k
  { ch := 3, s1 := 1, s2 := 3, letter := 11, page := 40,
    quote := "Development in developing areas should integrate natural landforms and existing topography in design, layout",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 3.1.3 l
  { ch := 3, s1 := 1, s2 := 3, letter := 12, page := 40,
    quote := "The City may consider working with Indigenous peoples and may consider using Indigenous protocols",
    form := 3, must := false, should := false, may := true, will := true, required := false, encourage := false, discourage := false, consider := true, neg := false, qual := false },
  -- 3.1.3 m
  { ch := 3, s1 := 1, s2 := 3, letter := 13, page := 40,
    quote := "Naturally occurring wetlands and wetland complexes should be protected in place.",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 3.1.3 n
  { ch := 3, s1 := 1, s2 := 3, letter := 14, page := 40,
    quote := "Wetlands must not be modified unless the modification can be shown to improve the",
    form := 1, must := true, should := false, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := true, qual := false },
  -- 3.1.3 o
  { ch := 3, s1 := 1, s2 := 3, letter := 15, page := 40,
    quote := "In addition to the wetland protection policies above, development should restore or reconstruct wetlands",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 3.1.3 p
  { ch := 3, s1 := 1, s2 := 3, letter := 16, page := 40,
    quote := "The City should work with the Province to explore opportunities to reduce barriers to",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := true, neg := false, qual := false },
  -- 3.1.4 a
  { ch := 3, s1 := 1, s2 := 4, letter := 1, page := 41,
    quote := "The City should protect and expand a healthy urban forest, retain existing trees and",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 3.1.4 b
  { ch := 3, s1 := 1, s2 := 4, letter := 2, page := 41,
    quote := "Residential, commercial and mixed-use streetscapes should be treed. For industrial streetscapes, landscape planting may",
    form := 2, must := false, should := true, may := true, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 3.1.4 c
  { ch := 3, s1 := 1, s2 := 4, letter := 3, page := 41,
    quote := "The City should invest in tree planting on City-owned land.",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 3.1.4 d
  { ch := 3, s1 := 1, s2 := 4, letter := 4, page := 41,
    quote := "The composition of the urban forest should be diversified by increasing the populations of",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 3.1.4 e
  { ch := 3, s1 := 1, s2 := 4, letter := 5, page := 41,
    quote := "Large-canopied trees should be planted adjacent to paved infrastructure and buildings.",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 3.1.4 f
  { ch := 3, s1 := 1, s2 := 4, letter := 6, page := 41,
    quote := "Green stormwater infrastructure should be integrated on lands that support the urban forest.",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 3.1.4 g
  { ch := 3, s1 := 1, s2 := 4, letter := 7, page := 41,
    quote := "The City should encourage the protection and expansion of the urban forest on private",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := true, discourage := false, consider := false, neg := false, qual := false },
  -- 3.1.5 a
  { ch := 3, s1 := 1, s2 := 5, letter := 1, page := 41,
    quote := "The City should invest in projects that restore historical waterways, prairie grasslands and wetlands.",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 3.1.5 b
  { ch := 3, s1 := 1, s2 := 5, letter := 2, page := 41,
    quote := "Natural areas should not be modified unless the modification can be shown to improve",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := true, qual := false },
  -- 3.1.5 c
  { ch := 3, s1 := 1, s2 := 5, letter := 3, page := 41,
    quote := "The City should provide equitable access to natural areas and naturalized spaces throughout Calgary,",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 3.1.5 d
  { ch := 3, s1 := 1, s2 := 5, letter := 4, page := 41,
    quote := "The City should maintain emergency access to and within natural areas.",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 3.2.1 a
  { ch := 3, s1 := 2, s2 := 1, letter := 1, page := 43,
    quote := "The City must incorporate the safe system approach when planning, designing, building and operating",
    form := 1, must := true, should := false, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 3.2.1 b
  { ch := 3, s1 := 2, s2 := 1, letter := 2, page := 43,
    quote := "The City should enable people of all ages and abilities to choose affordable and",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 3.2.1 c
  { ch := 3, s1 := 2, s2 := 1, letter := 3, page := 43,
    quote := "The City should develop and operate a safe, accessible and interconnected mobility system that",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 3.2.1 d
  { ch := 3, s1 := 2, s2 := 1, letter := 4, page := 43,
    quote := "Mobility system design should complement adjacent buildings and public spaces, and support festivals and",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 3.2.1 e
  { ch := 3, s1 := 2, s2 := 1, letter := 5, page := 43,
    quote := "Public-facing civic facilities and park and recreation systems should be accessible by all travel",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 3.2.1 f
  { ch := 3, s1 := 2, s2 := 1, letter := 6, page := 43,
    quote := "The City should support accessible and inclusive wayfinding and trip planning tools for all",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 3.2.1 g
  { ch := 3, s1 := 2, s2 := 1, letter := 7, page := 43,
    quote := "The City should monitor and adapt to trends in travel patterns and emerging technologies",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 3.2.1 h
  { ch := 3, s1 := 2, s2 := 1, letter := 8, page := 43,
    quote := "The City should work with Indigenous peoples to incorporate Indigenous naming into mobility networks",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 3.2.2 a
  { ch := 3, s1 := 2, s2 := 2, letter := 1, page := 44,
    quote := "Sites should have accessible walking infrastructure that meets the current design standard and is",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 3.2.2 b
  { ch := 3, s1 := 2, s2 := 2, letter := 2, page := 44,
    quote := "Walking should be prioritized over other travel options in Greater Downtown and Neighbourhood Areas",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 3.2.2 c
  { ch := 3, s1 := 2, s2 := 2, letter := 3, page := 44,
    quote := "Walking priority corridors should be identified in local-scale mobility plans, area structure plans and",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 3.2.2 d
  { ch := 3, s1 := 2, s2 := 2, letter := 4, page := 44,
    quote := "School zone areas should be walking priority corridors.",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 3.2.2 e
  { ch := 3, s1 := 2, s2 := 2, letter := 5, page := 44,
    quote := "Connectivity gaps should be resolved by building safe, accessible and convenient sidewalks and crossings.",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 3.2.3 a
  { ch := 3, s1 := 2, s2 := 3, letter := 1, page := 44,
    quote := "Sites should connect to the wheeling network in a safe and direct way and",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 3.2.3 b
  { ch := 3, s1 := 2, s2 := 3, letter := 2, page := 44,
    quote := "The major wheeling network should be provided as shown in Map 4.",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 3.2.3 c
  { ch := 3, s1 := 2, s2 := 3, letter := 3, page := 44,
    quote := "The supporting wheeling network should be developed to connect to the major wheeling network.",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 3.2.3 d
  { ch := 3, s1 := 2, s2 := 3, letter := 4, page := 44,
    quote := "The major wheeling network and supporting wheeling network must be designed, built and maintained",
    form := 1, must := true, should := false, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 3.2.3 e
  { ch := 3, s1 := 2, s2 := 3, letter := 5, page := 44,
    quote := "Connectivity gaps in the major wheeling network should be resolved by adding and expanding",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 3.2.3 f
  { ch := 3, s1 := 2, s2 := 3, letter := 6, page := 44,
    quote := "Secure wheeling parking facilities should be provided at transit stations and major destinations and",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 3.2.4 a
  { ch := 3, s1 := 2, s2 := 4, letter := 1, page := 46,
    quote := "The City should plan, build and maintain a primary transit network as shown in",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 3.2.4 b
  { ch := 3, s1 := 2, s2 := 4, letter := 2, page := 46,
    quote := "The City must provide other transit services supporting the primary transit network to create",
    form := 1, must := true, should := false, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 3.2.4 c
  { ch := 3, s1 := 2, s2 := 4, letter := 3, page := 46,
    quote := "The City should deliver direct and frequent transit service that prioritizes safety, accessibility, system",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 3.2.4 d
  { ch := 3, s1 := 2, s2 := 4, letter := 4, page := 46,
    quote := "The City should improve the accessibility of all transit services to address the mobility",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 3.2.4 e
  { ch := 3, s1 := 2, s2 := 4, letter := 5, page := 46,
    quote := "The City should improve the affordability of all transit services to increase ridership for",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 3.2.4 f
  { ch := 3, s1 := 2, s2 := 4, letter := 6, page := 46,
    quote := "Transit priority measures should be implemented on the primary transit network.",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 3.2.4 g
  { ch := 3, s1 := 2, s2 := 4, letter := 7, page := 46,
    quote := "Transit stations should be designed, built and maintained to provide safe and efficient transit",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 3.2.4 h
  { ch := 3, s1 := 2, s2 := 4, letter := 8, page := 46,
    quote := "The City should incorporate plazas, seating, commercial opportunities and other amenities in transit stations",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 3.2.5 a
  { ch := 3, s1 := 2, s2 := 5, letter := 1, page := 48,
    quote := "New streets, retrofits and lifecycle projects should be planned, designed and implemented in accordance",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 3.2.5 b
  { ch := 3, s1 := 2, s2 := 5, letter := 2, page := 48,
    quote := "The capacity of existing streets and networks should be optimized before expansion is considered.",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := true, neg := false, qual := false },
  -- 3.2.5 c
  { ch := 3, s1 := 2, s2 := 5, letter := 3, page := 48,
    quote := "The lane should be the primary vehicle access, when available. Driveway crossings should be",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := true },
  -- 3.2.5 d
  { ch := 3, s1 := 2, s2 := 5, letter := 4, page := 48,
    quote := "The City should manage curb space as a strategic public asset, for purposes such",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 3.2.5 e
  { ch := 3, s1 := 2, s2 := 5, letter := 5, page := 48,
    quote := "A network of skeletal roads and arterial streets must be provided as shown in",
    form := 1, must := true, should := false, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 3.2.5 f
  { ch := 3, s1 := 2, s2 := 5, letter := 6, page := 48,
    quote := "A network of collector streets must be provided to facilitate connections for all travel",
    form := 1, must := true, should := false, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 3.2.5 g
  { ch := 3, s1 := 2, s2 := 5, letter := 7, page := 48,
    quote := "Green stormwater infrastructure, natural infrastructure, naturalization and the use of drought tolerant, native and",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := true },
  -- 3.2.5 h
  { ch := 3, s1 := 2, s2 := 5, letter := 8, page := 48,
    quote := "The mobility network should maintain the connectivity of the ecological network through the design",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 3.2.5 i
  { ch := 3, s1 := 2, s2 := 5, letter := 9, page := 48,
    quote := "The placement and design of water course crossings should minimize the fragmentation of the",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 3.2.5 j
  { ch := 3, s1 := 2, s2 := 5, letter := 10, page := 48,
    quote := "Streets must allow unobstructed access for emergency services.",
    form := 1, must := true, should := false, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 3.2.5 k
  { ch := 3, s1 := 2, s2 := 5, letter := 11, page := 48,
    quote := "Redundant emergency access routes for emergency services, and if necessary, evacuation routes should be",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := true },
  -- 3.2.6 a
  { ch := 3, s1 := 2, s2 := 6, letter := 1, page := 50,
    quote := "The City should provide a goods movement network, as shown on Map 7, that",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 3.2.6 b
  { ch := 3, s1 := 2, s2 := 6, letter := 2, page := 50,
    quote := "Large commercial motor vehicle movement should be prioritized within the goods movement network while",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 3.2.6 c
  { ch := 3, s1 := 2, s2 := 6, letter := 3, page := 50,
    quote := "Upgrades to the goods movement network should be implemented in close alignment with anticipated",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 3.2.6 d
  { ch := 3, s1 := 2, s2 := 6, letter := 4, page := 50,
    quote := "Existing goods movement infrastructure, including railway spur lines should be protected and maintained to",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 3.2.6 e
  { ch := 3, s1 := 2, s2 := 6, letter := 5, page := 50,
    quote := "Dangerous goods routes must be identified and related permitting and enforcement and hazardous materials",
    form := 1, must := true, should := false, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 3.2.6 f
  { ch := 3, s1 := 2, s2 := 6, letter := 6, page := 50,
    quote := "The City should designate and design over-dimensional vehicle routes that connect to the provincial",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 3.2.6 g
  { ch := 3, s1 := 2, s2 := 6, letter := 7, page := 50,
    quote := "The City should monitor, prepare and plan for goods movement infrastructure needs to support",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 3.2.7 a
  { ch := 3, s1 := 2, s2 := 7, letter := 1, page := 52,
    quote := "On-street parking is a public asset that must serve the needs of residents, businesses",
    form := 1, must := true, should := false, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 3.2.7 b
  { ch := 3, s1 := 2, s2 := 7, letter := 2, page := 52,
    quote := "As public assets, curb space and public parking lots may be used for vehicle",
    form := 3, must := false, should := false, may := true, will := false, required := false, encourage := true, discourage := false, consider := false, neg := false, qual := false },
  -- 3.2.7 c
  { ch := 3, s1 := 2, s2 := 7, letter := 3, page := 52,
    quote := "On-street parking should be managed by The City in areas where demand is higher",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 3.2.7 d
  { ch := 3, s1 := 2, s2 := 7, letter := 4, page := 52,
    quote := "Where there is no minimum amount of on-site parking set out in the land",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 3.2.7 e
  { ch := 3, s1 := 2, s2 := 7, letter := 5, page := 52,
    quote := "New on-site parking should include electric vehicle-ready stalls.",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 3.2.7 f
  { ch := 3, s1 := 2, s2 := 7, letter := 6, page := 52,
    quote := "The City should enable shared parking opportunities.",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 3.2.7 g
  { ch := 3, s1 := 2, s2 := 7, letter := 7, page := 52,
    quote := "Dedicated space for parking and drop-offs for people with physical and cognitive disabilities should",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 3.2.7 h
  { ch := 3, s1 := 2, s2 := 7, letter := 8, page := 52,
    quote := "Municipal revenues from parking fees may be reinvested in the areas where they were",
    form := 3, must := false, should := false, may := true, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 4.1 a
  { ch := 4, s1 := 1, s2 := 0, letter := 1, page := 56,
    quote := "The park system should be comprehensive and connected, linking natural areas, parks, open space",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 4.1 b
  { ch := 4, s1 := 1, s2 := 0, letter := 2, page := 56,
    quote := "The park system should provide equitable access and an equitable distribution of park amenities,",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 4.1 c
  { ch := 4, s1 := 1, s2 := 0, letter := 3, page := 56,
    quote := "Multi-functional parks should be within 400 metres of all housing units.",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 4.1 d
  { ch := 4, s1 := 1, s2 := 0, letter := 4, page := 56,
    quote := "Within all area structure plan and local area plan areas, except for the Greater",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 4.1 e
  { ch := 4, s1 := 1, s2 := 0, letter := 5, page := 56,
    quote := "The Greater Downtown area should have access to one hectare of park space per",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 4.1 f
  { ch := 4, s1 := 1, s2 := 0, letter := 6, page := 56,
    quote := "Gaps or an undersupply of parks within a local area plan area, including the",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := true },
  -- 4.1 g
  { ch := 4, s1 := 1, s2 := 0, letter := 7, page := 56,
    quote := "Large, comprehensive development sites within the redeveloping area should integrate an enhanced public realm,",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 4.1 h
  { ch := 4, s1 := 1, s2 := 0, letter := 8, page := 56,
    quote := "Parks and natural areas should not be disposed of, or converted to any other",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := true, qual := false },
  -- 4.1 i
  { ch := 4, s1 := 1, s2 := 0, letter := 9, page := 56,
    quote := "Developing areas should include a multi- functional neighbourhood park that is either centrally located",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 4.1 j
  { ch := 4, s1 := 1, s2 := 0, letter := 10, page := 56,
    quote := "Plazas should be provided along streets with active uses, adjacent to transit stations, in",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 4.1 k
  { ch := 4, s1 := 1, s2 := 0, letter := 11, page := 57,
    quote := "Park amenities should be inclusive and reflective of demographic and cultural needs, accessible, all-season,",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 4.1 l
  { ch := 4, s1 := 1, s2 := 0, letter := 12, page := 57,
    quote := "Accessible, inclusive and all-season public washrooms and drinking fountains should be provided in highly",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 4.1 m
  { ch := 4, s1 := 1, s2 := 0, letter := 13, page := 57,
    quote := "Subject to any use restrictions on reserve lands, retail and local businesses may operate",
    form := 3, must := false, should := false, may := true, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 4.1 n
  { ch := 4, s1 := 1, s2 := 0, letter := 14, page := 57,
    quote := "The City may work with Indigenous peoples to: i. Recognize and sustain places within",
    form := 3, must := false, should := false, may := true, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 4.2 a
  { ch := 4, s1 := 2, s2 := 0, letter := 1, page := 58,
    quote := "The public recreation system should be equitably distributed throughout the city and co-located with",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 4.2 b
  { ch := 4, s1 := 2, s2 := 0, letter := 2, page := 58,
    quote := "The public recreation system should provide equitable access to recreation spaces and amenities for",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 4.2 c
  { ch := 4, s1 := 2, s2 := 0, letter := 3, page := 58,
    quote := "The public recreation system should have equitable access, funding and distribution of active programming",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 4.2 d
  { ch := 4, s1 := 2, s2 := 0, letter := 4, page := 58,
    quote := "The development of new and enhanced public recreation spaces should be preceded by a",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := true, neg := false, qual := false },
  -- 4.2 e
  { ch := 4, s1 := 2, s2 := 0, letter := 5, page := 58,
    quote := "Public recreation system gaps and undersupply should be resolved by one or more of",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 4.2 f
  { ch := 4, s1 := 2, s2 := 0, letter := 6, page := 58,
    quote := "The public recreation system should be designed to reflect the needs of the public,",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 4.2 g
  { ch := 4, s1 := 2, s2 := 0, letter := 7, page := 58,
    quote := "The public recreation system should be inclusive and reflective of demographic and cultural needs,",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 4.2 h
  { ch := 4, s1 := 2, s2 := 0, letter := 8, page := 58,
    quote := "The public recreation system should be well-connected and integrated with the mobility system.",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 4.3 a
  { ch := 4, s1 := 3, s2 := 0, letter := 1, page := 59,
    quote := "Municipal civic facilities should be planned to be resilient, adaptable and accessible.",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 4.3 b
  { ch := 4, s1 := 3, s2 := 0, letter := 2, page := 59,
    quote := "The development of new and enhanced municipal civic facilities should be preceded by a",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := true, neg := false, qual := false },
  -- 4.3 c
  { ch := 4, s1 := 3, s2 := 0, letter := 3, page := 59,
    quote := "Land for municipal civic facilities should be identified before or as early as possible",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := true },
  -- 4.3 d
  { ch := 4, s1 := 3, s2 := 0, letter := 4, page := 59,
    quote := "Municipal civic facilities should be designed to fit within the surrounding area, considering the",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := true, neg := false, qual := true },
  -- 4.3 e
  { ch := 4, s1 := 3, s2 := 0, letter := 5, page := 59,
    quote := "Municipal civic facilities should be inclusive, provide multiple functions, allow for a range of",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 4.3 f
  { ch := 4, s1 := 3, s2 := 0, letter := 6, page := 59,
    quote := "Municipal civic facilities should be co-located, either within a single building or site, or",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 4.3 g
  { ch := 4, s1 := 3, s2 := 0, letter := 7, page := 59,
    quote := "Municipal civic facilities should incorporate energy efficiencies and natural hazard risk mitigation strategies through",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 4.3 h
  { ch := 4, s1 := 3, s2 := 0, letter := 8, page := 59,
    quote := "Municipal civic facilities should connect with district energy systems where it is feasible.",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := true },
  -- 4.3 i
  { ch := 4, s1 := 3, s2 := 0, letter := 9, page := 59,
    quote := "Municipal civic response facilities must incorporate disaster and risk mitigation strategies at all levels",
    form := 1, must := true, should := false, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 4.3 j
  { ch := 4, s1 := 3, s2 := 0, letter := 10, page := 59,
    quote := "Public-facing municipal civic facilities should locate in High and Moderate Neighbourhood Activity areas and",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 4.3 k
  { ch := 4, s1 := 3, s2 := 0, letter := 11, page := 59,
    quote := "Public-facing municipal civic facilities should be adaptable to provide safe, sheltered spaces for the",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 4.3 l
  { ch := 4, s1 := 3, s2 := 0, letter := 12, page := 59,
    quote := "Operations and emergency response facilities should be located and sized to optimize safety and",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 4.4 a
  { ch := 4, s1 := 4, s2 := 0, letter := 1, page := 60,
    quote := "Water and sanitary infrastructure must provide reliable, safe and efficient service to all areas",
    form := 1, must := true, should := false, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 4.4 b
  { ch := 4, s1 := 4, s2 := 0, letter := 2, page := 60,
    quote := "Water and sanitary infrastructure should be planned, designed, operated and maintained to manage risk",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 4.4 c
  { ch := 4, s1 := 4, s2 := 0, letter := 3, page := 60,
    quote := "Water and sanitary servicing must be planned and implemented in accordance with The City’s",
    form := 1, must := true, should := false, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 4.4 d
  { ch := 4, s1 := 4, s2 := 0, letter := 4, page := 60,
    quote := "Water and sanitary infrastructure location, alignment and capacity must be provided in accordance with",
    form := 1, must := true, should := false, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 4.4 e
  { ch := 4, s1 := 4, s2 := 0, letter := 5, page := 60,
    quote := "Approved development should be serviced with municipal water and sanitary infrastructure.",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 4.5 a
  { ch := 4, s1 := 5, s2 := 0, letter := 1, page := 61,
    quote := "Stormwater infrastructure must provide reliable, safe and efficient service to all areas of the",
    form := 1, must := true, should := false, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 4.5 b
  { ch := 4, s1 := 5, s2 := 0, letter := 2, page := 61,
    quote := "Stormwater infrastructure should be planned, designed, operated and maintained to manage risk to an",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 4.5 c
  { ch := 4, s1 := 5, s2 := 0, letter := 3, page := 61,
    quote := "Stormwater infrastructure location, alignment and capacity must be provided in accordance with City standards",
    form := 1, must := true, should := false, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 4.5 d
  { ch := 4, s1 := 5, s2 := 0, letter := 4, page := 61,
    quote := "Approved development should be serviced with municipal stormwater infrastructure.",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 4.5 e
  { ch := 4, s1 := 5, s2 := 0, letter := 5, page := 61,
    quote := "The removal, burying or re-routing of permanent, ephemeral and intermittent streams should be limited.",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 4.5 f
  { ch := 4, s1 := 5, s2 := 0, letter := 6, page := 61,
    quote := "The City should upgrade existing stormwater infrastructure where necessary and feasible.",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := true },
  -- 4.5 g
  { ch := 4, s1 := 5, s2 := 0, letter := 7, page := 61,
    quote := "Green stormwater infrastructure, including constructed stormwater wetlands, may be integrated with the ecological network,",
    form := 3, must := false, should := false, may := true, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 4.5 h
  { ch := 4, s1 := 5, s2 := 0, letter := 8, page := 61,
    quote := "The City should integrate stormwater management into all City projects, focusing on designs that",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 4.5 i
  { ch := 4, s1 := 5, s2 := 0, letter := 9, page := 61,
    quote := "The City should integrate green stormwater infrastructure within the park system and on other",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 4.6 a
  { ch := 4, s1 := 6, s2 := 0, letter := 1, page := 62,
    quote := "The City should encourage development and design practices that reduce waste and reuse materials.",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := true, discourage := false, consider := false, neg := false, qual := false },
  -- 4.6 b
  { ch := 4, s1 := 6, s2 := 0, letter := 2, page := 62,
    quote := "The circular economy should be supported in waste management practices through waste reduction, reuse,",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 4.6 c
  { ch := 4, s1 := 6, s2 := 0, letter := 3, page := 62,
    quote := "The operational needs associated with landfills, recycling, and organics processing facilities should be protected,",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 4.6 d
  { ch := 4, s1 := 6, s2 := 0, letter := 4, page := 62,
    quote := "Safe and adequate space for garbage, recycling, and organics bins must be provided, appropriate",
    form := 1, must := true, should := false, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 4.6 e
  { ch := 4, s1 := 6, s2 := 0, letter := 5, page := 62,
    quote := "Waste collection vehicles must be able to safely access waste bins that are properly",
    form := 1, must := true, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := true },
  -- 4.6 f
  { ch := 4, s1 := 6, s2 := 0, letter := 6, page := 62,
    quote := "All mobility networks, including local and lane road networks, should support the safe, direct",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 4.7 a
  { ch := 4, s1 := 7, s2 := 0, letter := 1, page := 63,
    quote := "Energy systems must provide reliable, safe and efficient service to all areas of the",
    form := 1, must := true, should := false, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 4.7 b
  { ch := 4, s1 := 7, s2 := 0, letter := 2, page := 63,
    quote := "The City should encourage energy systems to adapt to changes in population, energy demand",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := true, discourage := false, consider := false, neg := false, qual := false },
  -- 4.7 c
  { ch := 4, s1 := 7, s2 := 0, letter := 3, page := 63,
    quote := "Development should integrate low-carbon, renewable energy generation opportunities including community-scale energy systems, where feasible.",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := true },
  -- 5.1.1 a
  { ch := 5, s1 := 1, s2 := 1, letter := 1, page := 67,
    quote := "Area structure plan areas should be identified, defined and planned to allow for logical",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 5.1.1 b
  { ch := 5, s1 := 1, s2 := 1, letter := 2, page := 67,
    quote := "In area structure plans with residential areas, the minimum gross residential density must be",
    form := 1, must := true, should := false, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 5.1.1 c
  { ch := 5, s1 := 1, s2 := 1, letter := 3, page := 67,
    quote := "A master drainage plan must be done in conjunction with the approval of an",
    form := 1, must := true, should := false, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 5.1.1 d
  { ch := 5, s1 := 1, s2 := 1, letter := 4, page := 67,
    quote := "Area structure planning processes should complete and implement the recommendations of technical studies (standalone",
    form := 2, must := true, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 5.1.1 e
  { ch := 5, s1 := 1, s2 := 1, letter := 5, page := 67,
    quote := "An area structure plan must identify, at a minimum, the following: i. The ecological",
    form := 1, must := true, should := false, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := true },
  -- 5.1.1 f
  { ch := 5, s1 := 1, s2 := 1, letter := 6, page := 67,
    quote := "The planned capacity and timing of delivery of infrastructure identified by an area structure",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 5.1.1 g
  { ch := 5, s1 := 1, s2 := 1, letter := 7, page := 67,
    quote := "Existing water, sanitary and stormwater infrastructure plans may require re-evaluation when any changes to",
    form := 3, must := false, should := false, may := true, will := false, required := false, encourage := false, discourage := false, consider := true, neg := false, qual := false },
  -- 5.1.1 h
  { ch := 5, s1 := 1, s2 := 1, letter := 8, page := 67,
    quote := "Opportunities for engagement with Treaty 7 Nations and Métis Nation may be provided early",
    form := 3, must := false, should := false, may := true, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 5.1.1 i
  { ch := 5, s1 := 1, s2 := 1, letter := 9, page := 67,
    quote := "Opportunities for engagement with Indigenous peoples may be provided early in the process including",
    form := 3, must := false, should := false, may := true, will := false, required := false, encourage := false, discourage := false, consider := true, neg := false, qual := false },
  -- 5.1.1 j
  { ch := 5, s1 := 1, s2 := 1, letter := 10, page := 68,
    quote := "A growth application is required in developing areas as a mechanism for obtaining The",
    form := 0, must := false, should := false, may := false, will := false, required := true, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 5.1.1 k
  { ch := 5, s1 := 1, s2 := 1, letter := 11, page := 68,
    quote := "Growth applications should only be accepted in areas with a Council approved area structure",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 5.1.1 l
  { ch := 5, s1 := 1, s2 := 1, letter := 12, page := 68,
    quote := "Land use amendments, subdivisions and development permits in the areas outside the developing areas",
    form := 3, must := false, should := false, may := true, will := false, required := true, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 5.1.1 m
  { ch := 5, s1 := 1, s2 := 1, letter := 13, page := 68,
    quote := "Payment of any applicable fees set out in the current planning applications fee schedule,",
    form := 1, must := true, should := false, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 5.1.1 n
  { ch := 5, s1 := 1, s2 := 1, letter := 14, page := 68,
    quote := "Prior to receiving approval from Council for a land use amendment in a Plan",
    form := 1, must := true, should := false, may := true, will := true, required := true, encourage := false, discourage := false, consider := true, neg := false, qual := false },
  -- 5.1.1 o
  { ch := 5, s1 := 1, s2 := 1, letter := 15, page := 68,
    quote := "A growth application is not approved until both of the following have occurred: i.",
    form := 0, must := false, should := false, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 5.1.2 a
  { ch := 5, s1 := 1, s2 := 2, letter := 1, page := 70,
    quote := "A local area plan must contain, at a minimum, the following: i. Vision for",
    form := 1, must := true, should := false, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := true },
  -- 5.1.2 b
  { ch := 5, s1 := 1, s2 := 2, letter := 2, page := 70,
    quote := "Local area planning processes should seek to enable an engagement environment that hears from",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := true, neg := false, qual := false },
  -- 5.1.2 c
  { ch := 5, s1 := 1, s2 := 2, letter := 3, page := 70,
    quote := "Local area planning should: i. Identify policies to help protect and connect existing or",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := true, neg := false, qual := false },
  -- 5.1.2 d
  { ch := 5, s1 := 1, s2 := 2, letter := 4, page := 70,
    quote := "Local area planning may consider Indigenous peoples and equity outcomes when drafting policy.",
    form := 3, must := false, should := false, may := true, will := false, required := false, encourage := false, discourage := false, consider := true, neg := false, qual := false },
  -- 5.1.3 a
  { ch := 5, s1 := 1, s2 := 3, letter := 1, page := 71,
    quote := "Outline plans must be consistent with the South Saskatchewan Regional Plan, Intermunicipal Development Plans",
    form := 1, must := true, should := false, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 5.1.3 b
  { ch := 5, s1 := 1, s2 := 3, letter := 2, page := 71,
    quote := "Where no approved outline plan exists on a parcel of land, an outline plan",
    form := 2, must := false, should := true, may := true, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 5.1.3 c
  { ch := 5, s1 := 1, s2 := 3, letter := 3, page := 71,
    quote := "The City should confirm the capital servicing and related capital investment requirements to support",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := true },
  -- 5.1.3 d
  { ch := 5, s1 := 1, s2 := 3, letter := 4, page := 71,
    quote := "Alternative alignments for proposed mobility, utility and other infrastructure systems may be considered when",
    form := 3, must := false, should := false, may := true, will := false, required := false, encourage := false, discourage := false, consider := true, neg := false, qual := false },
  -- 5.1.3 e
  { ch := 5, s1 := 1, s2 := 3, letter := 5, page := 71,
    quote := "Outline plans and land use amendment applications must identify the location of proposed utility",
    form := 1, must := true, should := false, may := false, will := true, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 5.1.3 f
  { ch := 5, s1 := 1, s2 := 3, letter := 6, page := 71,
    quote := "Concept plans for proposed municipal and environmental reserve lands must be submitted and approved",
    form := 1, must := true, should := false, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 5.1.3 g
  { ch := 5, s1 := 1, s2 := 3, letter := 7, page := 71,
    quote := "Municipal and environmental reserve lands must be identified in accordance with the provisions of",
    form := 1, must := true, should := false, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 5.1.3 h
  { ch := 5, s1 := 1, s2 := 3, letter := 8, page := 71,
    quote := "Outline plans may be required to include the following, as determined by The City:",
    form := 3, must := false, should := false, may := true, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 5.1.3 i
  { ch := 5, s1 := 1, s2 := 3, letter := 9, page := 71,
    quote := "An outline plan and land use amendment application must provide, at the applicant's expense,",
    form := 1, must := true, should := false, may := true, will := false, required := false, encourage := false, discourage := false, consider := false, neg := true, qual := false },
  -- 5.1.3 j
  { ch := 5, s1 := 1, s2 := 3, letter := 10, page := 71,
    quote := "Where The City deems an outline plan necessary, land use approval should not be",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := true, qual := false },
  -- 5.1.4 a
  { ch := 5, s1 := 1, s2 := 4, letter := 1, page := 72,
    quote := "The subdivision authority must require that 10 per cent of lands that are the",
    form := 1, must := true, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 5.1.4 b
  { ch := 5, s1 := 1, s2 := 4, letter := 2, page := 72,
    quote := "Notwithstanding policy (a) above, in the case of a strata (volumetric) subdivision of a",
    form := 3, must := false, should := false, may := true, will := false, required := true, encourage := false, discourage := false, consider := true, neg := false, qual := false },
  -- 5.1.4 c
  { ch := 5, s1 := 1, s2 := 4, letter := 3, page := 72,
    quote := "Where The City does not require reserve to be dedicated as land or provided",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 5.1.4 d
  { ch := 5, s1 := 1, s2 := 4, letter := 4, page := 72,
    quote := "Dedication of reserves must occur in the form of reserve land, cash in lieu",
    form := 1, must := true, should := false, may := false, will := true, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := true },
  -- 5.1.4 e
  { ch := 5, s1 := 1, s2 := 4, letter := 5, page := 72,
    quote := "Lands with existing or proposed deep utility alignments must not be designated as reserve.",
    form := 1, must := true, should := false, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := true, qual := false },
  -- 5.1.4 f
  { ch := 5, s1 := 1, s2 := 4, letter := 6, page := 72,
    quote := "Additional reserve land purchased by The City or the school authorities using the Joint",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := true, neg := true, qual := false },
  -- 5.1.4 g
  { ch := 5, s1 := 1, s2 := 4, letter := 7, page := 72,
    quote := "Municipal reserve, school reserve and municipal and school reserve land should be allocated and",
    form := 2, must := false, should := true, may := true, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 5.1.4 h
  { ch := 5, s1 := 1, s2 := 4, letter := 8, page := 72,
    quote := "Lands with existing or proposed deep utility alignments should not be designated as environmental",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := true, qual := false },
  -- 5.1.4 i
  { ch := 5, s1 := 1, s2 := 4, letter := 9, page := 72,
    quote := "Environmental reserves should be provided in accordance with any applicable, Council-approved environmental policy in",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 5.1.4 j
  { ch := 5, s1 := 1, s2 := 4, letter := 10, page := 72,
    quote := "Conservation reserves should be considered when environmentally significant areas are identified through the area",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := true, neg := false, qual := false },
  -- 5.1.4 k
  { ch := 5, s1 := 1, s2 := 4, letter := 11, page := 72,
    quote := "Environmental reserve must be provided for all unstable landforms, as determined by The City",
    form := 1, must := true, should := false, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 5.1.5 a
  { ch := 5, s1 := 1, s2 := 5, letter := 1, page := 73,
    quote := "The City should engage with oil and gas facility operators to identify the location",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 5.1.5 b
  { ch := 5, s1 := 1, s2 := 5, letter := 2, page := 73,
    quote := "The City should apply appropriate setbacks on oil and gas facilities operators as determined",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := true },
  -- 5.1.5 c
  { ch := 5, s1 := 1, s2 := 5, letter := 3, page := 73,
    quote := "When determining the locations and timing of growth, The City should engage with oil",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 5.1.5 d
  { ch := 5, s1 := 1, s2 := 5, letter := 4, page := 73,
    quote := "The City should support, in principle, the accelerated resource extraction in areas with little",
    form := 2, must := false, should := true, may := false, will := true, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 5.1.5 e
  { ch := 5, s1 := 1, s2 := 5, letter := 5, page := 73,
    quote := "The City should protect existing agricultural operations by maintaining appropriate definitions and zones in",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 5.1.5 f
  { ch := 5, s1 := 1, s2 := 5, letter := 6, page := 73,
    quote := "The City should limit the premature fragmentation of agricultural land.",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 5.1.5 g
  { ch := 5, s1 := 1, s2 := 5, letter := 7, page := 73,
    quote := "The City should incorporate relevant land use, development and building policy into area structure",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 5.1.5 h
  { ch := 5, s1 := 1, s2 := 5, letter := 8, page := 73,
    quote := "The City should notify the Calgary International Airport at the outset of land use",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 5.1.6 a
  { ch := 5, s1 := 1, s2 := 6, letter := 1, page := 74,
    quote := "The City should protect existing and future aggregate sources from premature use for urban",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 5.1.6 b
  { ch := 5, s1 := 1, s2 := 6, letter := 2, page := 74,
    quote := "The City should allow the continuation of existing sand and gravel extraction operations in",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 5.1.6 c
  { ch := 5, s1 := 1, s2 := 6, letter := 3, page := 74,
    quote := "The City should support the recycling of concrete, pavement and stone in locations that",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 5.2.1 a
  { ch := 5, s1 := 2, s2 := 1, letter := 1, page := 76,
    quote := "The City should:",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 5.2.1 b
  { ch := 5, s1 := 2, s2 := 1, letter := 2, page := 76,
    quote := "Land use plans, regulations and processes should: i. Align with policies, decisions, processes and",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 5.2.1 c
  { ch := 5, s1 := 2, s2 := 1, letter := 3, page := 76,
    quote := "Infrastructure planning should coordinate growth-related upgrades with lifecycle renewal and maintenance investments.",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 5.2.2 a
  { ch := 5, s1 := 2, s2 := 2, letter := 1, page := 76,
    quote := "The City should incentivize qualifying heritage resources for municipal historic resource designation.",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 5.2.2 b
  { ch := 5, s1 := 2, s2 := 2, letter := 2, page := 76,
    quote := "The City should explore incentives for naturalization, habitat protection, tree retention and other ecological",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := true, neg := false, qual := false },
  -- 5.2.2 c
  { ch := 5, s1 := 2, s2 := 2, letter := 3, page := 76,
    quote := "The City should encourage and incentivize the shift to zero emissions vehicles.",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := true, discourage := false, consider := false, neg := false, qual := false },
  -- 5.2.2 d
  { ch := 5, s1 := 2, s2 := 2, letter := 4, page := 76,
    quote := "The City should incentivize renewable energy opportunities.",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 5.2.2 e
  { ch := 5, s1 := 2, s2 := 2, letter := 5, page := 76,
    quote := "The City should incentivize a variety of non-market and market housing types, forms, tenures",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 5.2.3 a
  { ch := 5, s1 := 2, s2 := 3, letter := 1, page := 77,
    quote := "The City may work together with Indigenous peoples on matters including, but not limited",
    form := 3, must := false, should := false, may := true, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 5.2.4 a
  { ch := 5, s1 := 2, s2 := 4, letter := 1, page := 78,
    quote := "The City should work together with the Province and related authorities and agencies on",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 5.2.4 b
  { ch := 5, s1 := 2, s2 := 4, letter := 2, page := 78,
    quote := "The City should work together with the federal government and related authorities and agencies",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 5.2.4 c
  { ch := 5, s1 := 2, s2 := 4, letter := 3, page := 78,
    quote := "The City should collaborate and coordinate on growth monitoring and planning actions with local",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 5.2.4 d
  { ch := 5, s1 := 2, s2 := 4, letter := 4, page := 78,
    quote := "The City should work together and coordinate activities with utility network owners to minimize",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 5.2.5 a
  { ch := 5, s1 := 2, s2 := 5, letter := 1, page := 78,
    quote := "The City may work with regional municipalities on matters of joint interest, to align",
    form := 3, must := false, should := false, may := true, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 5.2.5 b
  { ch := 5, s1 := 2, s2 := 5, letter := 2, page := 78,
    quote := "Development should mitigate and communicate impacts on neighboring municipalities such as transportation, servicing, watershed",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 5.2.5 c
  { ch := 5, s1 := 2, s2 := 5, letter := 3, page := 78,
    quote := "The City should consider impacts on neighboring municipalities, where development may affect transportation, servicing,",
    form := 2, must := false, should := true, may := true, will := false, required := false, encourage := false, discourage := false, consider := true, neg := false, qual := false },
  -- 5.2.5 d
  { ch := 5, s1 := 2, s2 := 5, letter := 4, page := 78,
    quote := "The City may work with regional municipalities and subregional groups in monitoring, designing and",
    form := 3, must := false, should := false, may := true, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 5.2.5 e
  { ch := 5, s1 := 2, s2 := 5, letter := 5, page := 78,
    quote := "The City may work with regional municipalities and other groups on the planning, designing",
    form := 3, must := false, should := false, may := true, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 5.3.1 a
  { ch := 5, s1 := 3, s2 := 1, letter := 1, page := 79,
    quote := "The City should update maps, measurements and policies when more current information, reports or",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 5.3.1 b
  { ch := 5, s1 := 3, s2 := 1, letter := 2, page := 79,
    quote := "The City should comprehensively revisit and update this plan within 10 years of adoption.",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 5.3.1 c
  { ch := 5, s1 := 3, s2 := 1, letter := 3, page := 79,
    quote := "The City should adjust approved, but not built-out, plans to align with Calgary Plan",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := true },
  -- 5.3.1 d
  { ch := 5, s1 := 3, s2 := 1, letter := 4, page := 79,
    quote := "The City should update any Calgary Plan maps or policies, as necessary, upon approval",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := true },
  -- 5.3.2 a
  { ch := 5, s1 := 3, s2 := 2, letter := 1, page := 79,
    quote := "The City should strive for continuous improvement of data collection and analytics to support",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false },
  -- 5.3.2 b
  { ch := 5, s1 := 3, s2 := 2, letter := 2, page := 79,
    quote := "The City should report on the progress of relevant Calgary Plan indicators.",
    form := 2, must := false, should := true, may := false, will := false, required := false, encourage := false, discourage := false, consider := false, neg := false, qual := false }
]

def countIf (p : Entry → Bool) : List Entry → Nat
  | [] => 0
  | e :: es => (if p e then 1 else 0) + countIf p es

def sameSection (a b : Entry) : Bool := a.ch == b.ch && a.s1 == b.s1 && a.s2 == b.s2

def startsAux (prev : Entry) : List Entry → Nat
  | [] => 0
  | b :: rest => (if sameSection prev b then 0 else 1) + startsAux b rest

/-- Number of sections: one for the first entry, plus one wherever the section changes. -/
def sectionStarts : List Entry → Nat
  | [] => 0
  | a :: rest => 1 + startsAux a rest

def runAux (prev : Entry) : List Entry → Bool
  | [] => true
  | b :: rest => (!(sameSection prev b) || b.letter == prev.letter + 1) && runAux b rest

/-- Within a section each letter follows the one before it. -/
def lettersRun : List Entry → Bool
  | [] => true
  | a :: rest => runAux a rest

def notAAux (prev : Entry) : List Entry → Nat
  | [] => 0
  | b :: rest => (if !(sameSection prev b) && b.letter != 1 then 1 else 0) + notAAux b rest

/-- Sections whose first policy is not lettered "a". -/
def startsNotAtA : List Entry → Nat
  | [] => 0
  | a :: rest => (if a.letter != 1 then 1 else 0) + notAAux a rest

/-! ## Counts, computed by Lean from the catalogue -/

/-- Number of lettered policies. -/
theorem catalogue_size : catalogue.length = 406 := by decide +kernel

/-- Number of numbered sections that hold lettered policies. -/
theorem section_count : sectionStarts catalogue = 47 := by decide +kernel

/-- Policies in Chapter 2. -/
theorem count_chapter_2 : countIf (fun e => e.ch == 2) catalogue = 164 := by decide +kernel

/-- Policies in Chapter 3. -/
theorem count_chapter_3 : countIf (fun e => e.ch == 3) catalogue = 110 := by decide +kernel

/-- Policies in Chapter 4. -/
theorem count_chapter_4 : countIf (fun e => e.ch == 4) catalogue = 57 := by decide +kernel

/-- Policies in Chapter 5. -/
theorem count_chapter_5 : countIf (fun e => e.ch == 5) catalogue = 75 := by decide +kernel

/-- Policies whose first defined word is "must": they apply without exception. -/
theorem count_must : countIf (fun e => e.form == 1) catalogue = 48 := by decide +kernel

/-- Policies whose first defined word is "should": they apply unless clearly shown not reasonable, practical or feasible. -/
theorem count_should : countIf (fun e => e.form == 2) catalogue = 318 := by decide +kernel

/-- Policies whose first defined word is "may": optional. -/
theorem count_may : countIf (fun e => e.form == 3) catalogue = 36 := by decide +kernel

/-- Policies that use none of must, should or may. The plan defines no force for them. -/
theorem count_no_defined_word : countIf (fun e => e.form == 0) catalogue = 4 := by decide +kernel

/-- Every policy falls in exactly one of the four groups. -/
theorem forms_partition : countIf (fun e => e.form == 0) catalogue + countIf (fun e => e.form == 1) catalogue + countIf (fun e => e.form == 2) catalogue + countIf (fun e => e.form == 3) catalogue = catalogue.length := by decide +kernel

/-- Policies that use both "must" and "should". -/
theorem count_must_and_should : countIf (fun e => e.must && e.should) catalogue = 4 := by decide +kernel

/-- Policies whose first defined word is "must" and that also contain a conditional phrase. -/
theorem count_must_with_condition : countIf (fun e => e.form == 1 && e.qual) catalogue = 4 := by decide +kernel

/-- Policies whose first defined word is "should" and that also contain a conditional phrase. -/
theorem count_should_with_condition : countIf (fun e => e.form == 2 && e.qual) catalogue = 18 := by decide +kernel

/-- Policies that use "must not", "should not" or "may not". -/
theorem count_negative : countIf (fun e => e.neg) catalogue = 11 := by decide +kernel

/-! ## Lettering -/

/-- Within every section the letters run in order with none skipped. -/
theorem letters_run_in_order : lettersRun catalogue = true := by decide +kernel

/-- Sections whose first lettered policy is not "a". The one is 2.2.5 Industrial, which starts at g. -/
theorem sections_not_starting_at_a : startsNotAtA catalogue = 1 := by decide +kernel

/-- Section 2.2.5 starts at the letter after the last one in 2.2.4: 2.2.4 ends
at f and 2.2.5 starts at g. -/
theorem industrial_lettering_continues_from_2_2_4 :
    (catalogue.filter (fun e => e.ch == 2 && e.s1 == 2 && e.s2 == 4)).map (fun e => e.letter) = [1, 2, 3, 4, 5, 6]
    ∧ ((catalogue.filter (fun e => e.ch == 2 && e.s1 == 2 && e.s2 == 5)).map (fun e => e.letter)).head? = some 7 := by
  decide +kernel

end CalgaryPlan
