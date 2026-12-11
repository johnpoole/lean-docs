/-!
# Vocabulary: the document's own structure

Everything in this file is transcribed from the document. Page numbers are the
printed page numbers (the PDF page number minus 3).
-/

namespace NorthStar

/-- p.2: "This policy has two overarching goals: building strategic autonomy
and bolstering national resilience." -/
inductive Goal where
  | strategicAutonomy
  | nationalResilience
  deriving DecidableEq, Repr

/-- p.3: "to safeguard Canada's enduring national interests" (five bullets). -/
inductive NationalInterest where
  /-- "Canadian sovereignty, first and above all" -/
  | sovereignty
  /-- "A prosperous, inclusive, and innovative Canadian economy" -/
  | prosperousInclusiveInnovativeEconomy
  /-- "International stability and security" -/
  | internationalStabilityAndSecurity
  /-- "A cooperative, clear-eyed relationship with the United States" -/
  | cooperativeClearEyedUSRelationship
  /-- "A values-based society whose citizens and institutions are united and
  empowered to defend rights and freedoms" -/
  | valuesBasedSociety
  deriving DecidableEq, Repr

/-- pp.3-4 and the graphic on p.6: the three pillars. -/
inductive Pillar where
  /-- "1. Diversifying Canada's international relationships" -/
  | diversifyRelationships
  /-- "2. Deepening cooperation with trusted partners to build strategic
  capabilities" -/
  | deepenCooperationToBuildCapabilities
  /-- "3. Leading among middle powers to solve shared challenges" -/
  | leadAmongMiddlePowers
  deriving DecidableEq, Repr

/-- p.5 and the graphic on p.6: the four core principles. -/
inductive Principle where
  /-- "Strategic autonomy and national resilience are best built through
  engagement and partnerships - not isolation." -/
  | engagementAndPartnerships
  /-- "Guided by values-based realism ..." -/
  | valuesBasedRealism
  /-- "Employing variable geometry, Canada will use the right tool for the
  task at hand." -/
  | variableGeometry
  /-- "Emphasising practical action ..." -/
  | practicalAction
  deriving DecidableEq, Repr

/-- Graphic on p.4: "Our efforts focus on these eight strategic capabilities". -/
inductive Capability where
  | emergingTechnologies
  | criticalMinerals
  | defence
  | energy
  | transportation
  | pharmaceuticalsAndBiotech
  | foodSecurity
  | paymentsSettlementAndInvestment
  deriving DecidableEq, Repr

/-- Footnote 1, p.4, on "emerging technologies": "Including cloud and AI
compute, quantum computing, space-based communications and navigation,
semi-conductors and telecommunications." The word "Including" means this list
is not presented as exhaustive. -/
inductive EmergingTechnology where
  | cloudAndAICompute
  | quantumComputing
  | spaceBasedCommunicationsAndNavigation
  | semiconductors
  | telecommunications
  deriving DecidableEq, Repr

/-- p.9: "Our plan is organised around six lines of effort". -/
inductive LineOfEffort where
  | diversifyBilateralRelationships
  | newPartnershipWithUnitedStates
  | tradeInvestmentEconomicDiplomacy
  | cooperationAmongMiddleAndRegionalPowers
  | securityCooperationWithAllies
  | internationalAssistance
  deriving DecidableEq, Repr

def allGoals : List Goal :=
  [Goal.strategicAutonomy, Goal.nationalResilience]

def allNationalInterests : List NationalInterest :=
  [NationalInterest.sovereignty,
   NationalInterest.prosperousInclusiveInnovativeEconomy,
   NationalInterest.internationalStabilityAndSecurity,
   NationalInterest.cooperativeClearEyedUSRelationship,
   NationalInterest.valuesBasedSociety]

def allPillars : List Pillar :=
  [Pillar.diversifyRelationships,
   Pillar.deepenCooperationToBuildCapabilities,
   Pillar.leadAmongMiddlePowers]

def allPrinciples : List Principle :=
  [Principle.engagementAndPartnerships, Principle.valuesBasedRealism,
   Principle.variableGeometry, Principle.practicalAction]

def allCapabilities : List Capability :=
  [Capability.emergingTechnologies, Capability.criticalMinerals,
   Capability.defence, Capability.energy, Capability.transportation,
   Capability.pharmaceuticalsAndBiotech, Capability.foodSecurity,
   Capability.paymentsSettlementAndInvestment]

def allLinesOfEffort : List LineOfEffort :=
  [LineOfEffort.diversifyBilateralRelationships,
   LineOfEffort.newPartnershipWithUnitedStates,
   LineOfEffort.tradeInvestmentEconomicDiplomacy,
   LineOfEffort.cooperationAmongMiddleAndRegionalPowers,
   LineOfEffort.securityCooperationWithAllies,
   LineOfEffort.internationalAssistance]

theorem two_goals : allGoals.length = 2 := rfl
theorem five_national_interests : allNationalInterests.length = 5 := rfl
theorem three_pillars : allPillars.length = 3 := rfl
theorem four_principles : allPrinciples.length = 4 := rfl
theorem eight_capabilities : allCapabilities.length = 8 := rfl
theorem six_lines_of_effort : allLinesOfEffort.length = 6 := rfl

/-! ## The document's two measurable targets (p.13) -/

/-- p.13: "catalyse $1 trillion in investment over the next five years". -/
def investmentTargetBillions : Nat := 1000
def investmentTargetYears : Nat := 5

/-- p.13: "double non-U.S. goods and services exports to $600 billion annually
by 2035". -/
def nonUSExportTargetBillions : Nat := 600
def nonUSExportTargetYear : Nat := 2035

/-! ## Countries and regions the document discusses bilaterally (pp.10-13, 17) -/

inductive Actor where
  | unitedStates
  | europe
  | india
  | asean
  | china
  | gulfStates
  | israel
  | africa
  | latinAmericaCaribbean
  | mexico
  | ukraine
  deriving DecidableEq, Repr

/-- Relationship labels, in the document's own words. -/
inductive Label where
  /-- p.12: "The United States is Canada's most important bilateral
  relationship". -/
  | mostImportantBilateralRelationship
  /-- p.10: "Europe is a cornerstone partner for Canada". -/
  | cornerstonePartner
  /-- p.11: "The Gulf states are strategic partners for Canada." -/
  | strategicPartner
  /-- A named "Strategic Partnership": EU (p.10, "our Strategic Partnership
  Agreement"), India (p.11, "the renewed Canada-India Strategic Partnership"),
  ASEAN (p.11, "Canada's Strategic Partnership with the Association of
  Southeast Asian Nations"), China (p.11, "Under our Strategic Partnership"). -/
  | strategicPartnership
  /-- p.10: "trusted partners, such as India"; p.12: "trusted partnerships,
  including with Mexico". -/
  | trustedPartner
  /-- p.12: Mexico, "our long-standing partner in North American prosperity". -/
  | longStandingPartner
  deriving DecidableEq, Repr

/-- The labels the document applies to each actor. An empty list means the
document applies none of the labels above. Africa (p.12, "deepen partnerships
across the continent"), Latin America and the Caribbean (p.12), and Ukraine
(p.17, "enduring relationship") get descriptive language but none of these
labels. Israel appears once (p.12), in a paragraph about a two-state solution,
with no relationship label of any kind. -/
def labels : Actor → List Label
  | .unitedStates => [Label.mostImportantBilateralRelationship]
  | .europe => [Label.cornerstonePartner, Label.strategicPartnership]
  | .india => [Label.trustedPartner, Label.strategicPartnership]
  | .asean => [Label.strategicPartnership]
  | .china => [Label.strategicPartnership]
  | .gulfStates => [Label.strategicPartner]
  | .israel => []
  | .africa => []
  | .latinAmericaCaribbean => []
  | .mexico => [Label.trustedPartner, Label.longStandingPartner]
  | .ukraine => []

def hasLabel (a : Actor) : Bool := !(labels a).isEmpty

/-- What the document itself states about values and interests for an actor.
`false` means the document does not say it, not that it is untrue. -/
structure StatedAttributes where
  sharedValuesAffirmed : Bool
  valueDivergenceNoted : Bool
  sharedInterestsAffirmed : Bool
  interestDivergenceNoted : Bool

/-- Coded from the text. These are judgment calls about what counts as an
explicit statement; each is sourced below.

* United States: p.12 "shared economic and security priorities"; p.13 "Where
  our interests diverge".
* Europe: p.10 "Canada and Europe share deep democratic values, a commitment
  to the rule of law".
* India: p.11 "largest democracy" describes India, it is not a statement that
  values are shared, so values are coded as not affirmed. Interests: p.11
  "advancing work together across several areas".
* ASEAN: p.11 "Canadian trade and investment in the region are expanding
  quickly".
* China: p.11 "areas of mutual interest"; "clear-eyed about where values and
  interests diverge".
* Gulf states: p.11 "Together, we can promote shared prosperity, regional
  stability, and global energy security."
* Israel: p.12, no statement about shared or divergent values or interests.
* Africa: p.12 "sectors of shared interest".
* Latin America and the Caribbean: p.12 "our shared economic and security
  interests".
* Mexico: p.12 "long-standing partner in North American prosperity".
* Ukraine: p.17 "a defence of principles on which Canada's own security
  depends". -/
def stated : Actor → StatedAttributes
  | .unitedStates => ⟨false, false, true, true⟩
  | .europe => ⟨true, false, true, false⟩
  | .india => ⟨false, false, true, false⟩
  | .asean => ⟨false, false, true, false⟩
  | .china => ⟨false, true, true, true⟩
  | .gulfStates => ⟨false, false, true, false⟩
  | .israel => ⟨false, false, false, false⟩
  | .africa => ⟨false, false, true, false⟩
  | .latinAmericaCaribbean => ⟨false, false, true, false⟩
  | .mexico => ⟨false, false, true, false⟩
  | .ukraine => ⟨false, false, true, false⟩

/-- True when the document gives an actor no label and states nothing about
shared or divergent values or interests. -/
def silentOn (a : Actor) : Bool :=
  (labels a).isEmpty
    && !(stated a).sharedValuesAffirmed
    && !(stated a).valueDivergenceNoted
    && !(stated a).sharedInterestsAffirmed
    && !(stated a).interestDivergenceNoted

end NorthStar
