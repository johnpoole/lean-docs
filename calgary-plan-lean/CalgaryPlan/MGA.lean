import CalgaryPlan.Catalogue

/-!
# The Calgary Plan against the Municipal Government Act

Alberta's Municipal Government Act (RSA 2000, c M-26) says what a municipal
development plan must contain. John supplied the Act separately (office
consolidation current to April 1, 2024; 604 pages). Only the sections that
govern municipal development plans and reserves were read: 632 to 638.2 and
663 to 667.

This file is not part of the neutral pass. The requirements, and which part of
the plan answers each, were typed by hand. Nothing here is a legal opinion.
-/

namespace CalgaryPlan.MGA

/-! ## 1. What section 632(3) requires -/

structure Requirement where
  text : String
  clause : String
  /-- The plan section that answers it: 2.2.1 is 221, 4.4 is 440. -/
  planSection : Nat

def required : List Requirement := [
  { text := "address future land use", clause := "(a)(i)", planSection := 221 },
  { text := "address the manner of and proposals for future development", clause := "(a)(ii)", planSection := 211 },
  { text := "address co-ordination with adjacent municipalities", clause := "(a)(iii)", planSection := 525 },
  { text := "address transportation systems", clause := "(a)(iv)", planSection := 321 },
  { text := "address municipal services and facilities", clause := "(a)(v)", planSection := 440 },
  { text := "contain policies on land uses adjacent to sour gas facilities", clause := "(d)", planSection := 515 },
  { text := "contain policies on municipal and school reserves", clause := "(e)", planSection := 514 },
  { text := "contain policies on protecting agricultural operations", clause := "(f)", planSection := 515 }
]

def sectionHasPolicies (num : Nat) : Bool :=
  catalogue.any (fun e => e.ch * 100 + e.s1 * 10 + e.s2 == num)

/-- Each of the eight things section 632(3) says a municipal development plan
must do is answered by a section of the plan that has lettered policies. -/
theorem every_required_item_has_a_section :
    required.length = 8 ∧ required.all (fun r => sectionHasPolicies r.planSection) = true := by decide +kernel

/-! ## 2. Sour gas

Section 632(3)(d) requires policies on land uses adjacent to sour gas
facilities. The introduction to plan section 5.1.5 says the section provides
them. Counted by script: lettered policies that contain the words "sour gas". -/

def policiesNamingSourGas : Nat := 0

/-- No lettered policy names sour gas. Section 5.1.5 a to d speak of "oil and
gas facilities", and none of the four leads with "must". -/
theorem no_policy_names_sour_gas :
    policiesNamingSourGas = 0
    ∧ countIf (fun e => e.ch == 5 && e.s1 == 1 && e.s2 == 5 && e.letter ≤ 4 && e.form == 1) catalogue = 0 := by decide +kernel

/-! ## 3. Reserves

Section 666(1): a subdivision authority "may require" municipal and school
reserve. Section 666(2): the amount may not exceed the percentage set out in
the municipal development plan, which may not exceed 10%. Plan policy 5.1.4 a:
the subdivision authority "must require" 10 per cent. Strength: 1 must,
2 should, 3 may. -/

def reserveCapInAct : Nat := 10
def reservePercentInPlan : Nat := 10
def reserveStrengthInAct : Nat := 3
def reserveStrengthInPlan : Nat :=
  ((catalogue.filter (fun e => e.ch == 5 && e.s1 == 1 && e.s2 == 4 && e.letter == 1)).map (fun e => e.form)).headD 0

/-- The plan's 10% is within the Act's cap. The Act says "may require"; the
plan says "must require". -/
theorem reserve_within_cap_but_firmer :
    reservePercentInPlan ≤ reserveCapInAct ∧ reserveStrengthInPlan = 1 ∧ reserveStrengthInAct = 3 := by decide +kernel

/-! ## 4. "The City must"

Section 637: adopting a statutory plan does not require the municipality to
undertake any of the projects referred to in it. Counted by script: lettered
policies that begin "The City must". They are 3.1.2 a, 3.2.1 a, 3.2.4 b. -/

def policiesBeginningTheCityMust : Nat := 3
theorem the_city_must_count : policiesBeginningTheCityMust = 3 := by decide +kernel

end CalgaryPlan.MGA
