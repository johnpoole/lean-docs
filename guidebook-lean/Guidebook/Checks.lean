import Guidebook.Structure
import Guidebook.Catalogue

/-!
# Checks

Each section applies one mechanical check to the whole document. The checks
are generic: cross-references resolve, stated numbers agree, lists that mix
"or" with "and" have one reading, the introductory text and the policy it
introduces use the same strength, and the worked examples follow the rules.

Which kinds of check to run was a choice made by the author of this
formalization, not something the document or the person who asked for it
specified. Within each kind, every instance found in the document is listed.
-/

namespace Guidebook

/-! ## 1. Cross-references to policy numbers

Every place the text cites a policy by number, with the printed page. Ranges
such as "Policies 3.8 to 3.13" are expanded. -/

structure XRef where
  page : Nat
  ch : Nat
  sec : Nat

def xrefs : List XRef := [
  { page := 20, ch := 2, sec := 1 },
  { page := 24, ch := 2, sec := 2 },
  { page := 24, ch := 2, sec := 3 },
  { page := 24, ch := 2, sec := 4 },
  { page := 38, ch := 2, sec := 5 },
  { page := 38, ch := 2, sec := 6 },
  { page := 38, ch := 2, sec := 7 },
  { page := 58, ch := 2, sec := 32 },
  { page := 58, ch := 3, sec := 14 },
  { page := 58, ch := 3, sec := 15 },
  { page := 78, ch := 3, sec := 1 },
  { page := 78, ch := 2, sec := 31 },
  { page := 92, ch := 3, sec := 1 },
  { page := 92, ch := 3, sec := 2 },
  { page := 92, ch := 3, sec := 3 },
  { page := 92, ch := 3, sec := 4 },
  { page := 92, ch := 3, sec := 5 },
  { page := 92, ch := 3, sec := 6 },
  { page := 92, ch := 3, sec := 7 },
  { page := 96, ch := 3, sec := 2 },
  { page := 102, ch := 3, sec := 8 },
  { page := 102, ch := 3, sec := 9 },
  { page := 102, ch := 3, sec := 10 },
  { page := 102, ch := 3, sec := 11 },
  { page := 102, ch := 3, sec := 12 },
  { page := 102, ch := 3, sec := 13 },
  { page := 102, ch := 3, sec := 9 },
  { page := 104, ch := 3, sec := 12 },
  { page := 104, ch := 3, sec := 13 },
  { page := 106, ch := 3, sec := 14 },
  { page := 106, ch := 3, sec := 15 },
  { page := 106, ch := 3, sec := 16 },
  { page := 106, ch := 3, sec := 17 },
  { page := 106, ch := 3, sec := 18 },
  { page := 106, ch := 3, sec := 19 },
  { page := 106, ch := 3, sec := 16 },
  { page := 106, ch := 3, sec := 17 },
  { page := 106, ch := 3, sec := 18 },
  { page := 106, ch := 3, sec := 19 }
]

/-- A policy section exists when the catalogue has at least one lettered
policy under that number. -/
def sectionExists (ch sec : Nat) : Bool :=
  catalogue.any (fun e => e.ch == ch && e.sec == sec)

def letterExists (ch sec letter : Nat) : Bool :=
  catalogue.any (fun e => e.ch == ch && e.sec == sec && e.letter == letter)

def dangling : List XRef := xrefs.filter (fun x => !sectionExists x.ch x.sec)

theorem xref_count : xrefs.length = 39 := by decide +kernel

/-- Two cross-references point at policies that do not exist. -/
theorem dangling_count : dangling.length = 2 := by decide +kernel

/-- They are "policies 2.32" (p.58) and "policies 2.31" (p.78). Chapter 2
ends at policy 2.30. -/
theorem dangling_are_2_31_and_2_32 :
    dangling.all (fun x => x.ch == 2 && (x.sec == 31 || x.sec == 32)) = true := by
  decide +kernel

/-- The three references to a specific letter resolve: 3.2 k (p.96),
3.9 a (p.102) and 3.12 a (p.104). -/
theorem letter_refs_resolve :
    (letterExists 3 2 11 && letterExists 3 9 1 && letterExists 3 12 1) = true := by
  decide +kernel

/-! ## 2. Introductory text versus the policy it introduces

Policy 4.4 l: where intent text precedes a policy and the two are
inconsistent, "the policy will take precedence". Listed here is every
sentence outside the lettered policies that states a requirement with "must"
or "require", paired with the lettered policy on the same subject.
Descriptive uses of "require" (for example "generally require larger sites")
are left out. The pairing was done by hand. -/

structure IntentPair where
  /-- Printed page of the introductory sentence. -/
  page : Nat
  quote : String
  /-- Whether a lettered policy covers the same subject. -/
  hasPolicy : Bool
  ch : Nat
  sec : Nat
  /-- Whether that policy clause uses "shall", "must" or "require". -/
  policyStrict : Bool
  /-- Which policy clause it was paired with. -/
  policy : String

def intentPairs : List IntentPair := [
  { page := 72, quote := "Active Frontage areas require active uses at grade",
    hasPolicy := true, ch := 2, sec := 16, policyStrict := false, policy := "2.16 c" },
  { page := 73, quote := "requires at-grade units that can accommodate future commercial activities",
    hasPolicy := true, ch := 2, sec := 17, policyStrict := true, policy := "2.17 c" },
  { page := 75, quote := "care and attention to the public park or open space design is also required",
    hasPolicy := false, ch := 0, sec := 0, policyStrict := false, policy := "" },
  { page := 83, quote := "portions of a building above twelve storeys must be expressed in a narrow tower form",
    hasPolicy := true, ch := 2, sec := 25, policyStrict := false, policy := "2.25 a" },
  { page := 84, quote := "portions of a building above twelve storeys must be expressed in a narrow tower form",
    hasPolicy := true, ch := 2, sec := 26, policyStrict := false, policy := "2.26 b" },
  { page := 102, quote := "must demonstrate compliance with the limited-term development policies",
    hasPolicy := true, ch := 3, sec := 10, policyStrict := false, policy := "3.10 a" },
  { page := 106, quote := "must be able to safely and conveniently move around the city",
    hasPolicy := true, ch := 3, sec := 16, policyStrict := false, policy := "3.16 to 3.19" },
  { page := 109, quote := "The design of pedestrian routes must accommodate people of all abilities",
    hasPolicy := true, ch := 3, sec := 16, policyStrict := false, policy := "3.16 a" },
  { page := 110, quote := "The design of cycling routes must accommodate people of all abilities",
    hasPolicy := true, ch := 3, sec := 17, policyStrict := false, policy := "3.17 a" },
  { page := 112, quote := "must be functional, safe and efficient however people choose to move",
    hasPolicy := true, ch := 3, sec := 19, policyStrict := false, policy := "3.19 a" }
]

def countPairs (p : IntentPair → Bool) : List IntentPair → Nat
  | [] => 0
  | x :: xs => (if p x then 1 else 0) + countPairs p xs

theorem intent_pair_count : intentPairs.length = 10 := by decide +kernel

/-- The introduction says "must" or "require" and the policy says "should". -/
theorem intent_stronger_than_policy :
    countPairs (fun x => x.hasPolicy && !x.policyStrict) intentPairs = 8 := by
  decide +kernel

/-- The introduction and the policy both use a mandatory word. -/
theorem intent_matches_policy :
    countPairs (fun x => x.hasPolicy && x.policyStrict) intentPairs = 1 := by
  decide +kernel

/-- The introduction states a requirement that no lettered policy carries. -/
theorem intent_without_policy :
    countPairs (fun x => !x.hasPolicy) intentPairs = 1 := by
  decide +kernel

/-- Applying 4.4 l: a requirement stated in the introduction stays mandatory
only if the policy itself is mandatory. -/
def survivesAsMandatory (x : IntentPair) : Bool := x.hasPolicy && x.policyStrict

theorem requirements_surviving_4_4_l :
    countPairs survivesAsMandatory intentPairs = 1 := by decide +kernel

/-! ## 3. Lists that mix "or" and "and"

Policy 2.27 a (p.85) lets the Development Authority approve a building above
its scale limit "where: i. ... infeasible; or, ii. ...; iii. ...; iv. ...;
and, v. ...". It is the only lettered policy whose list uses both
connectives. Two readings are possible. -/

/-- Reading A: (i) alone is enough; otherwise (ii) to (v) are all needed. -/
def reading227A (i ii iii iv v : Bool) : Bool := i || (ii && iii && iv && v)

/-- Reading B: (i) or (ii), and in every case (iii), (iv) and (v). -/
def reading227B (i ii iii iv v : Bool) : Bool := (i || ii) && iii && iv && v

/-- The readings give different answers. A building with demonstrated site
constraints and nothing else can be approved under A and not under B. -/
theorem readings_2_27_differ :
    (reading227A true false false false false && !reading227B true false false false false)
      = true := by decide

/-- When conditions (iii), (iv) and (v) all hold, the two readings agree. -/
theorem readings_2_27_agree_when_iii_iv_v (i ii : Bool) :
    reading227A i ii true true true = reading227B i ii true true true := by
  cases i <;> cases ii <;> rfl

/-! ## 4. The worked examples in Appendix 1

Appendix 1 (pp.129 to 130) gives eight example people, each with an activity
level and a "Potential Urban Form". Policy 4.4 c says the appendices are not
part of the statutory document, so nothing here binds. The check is whether
the examples follow the rules they illustrate. -/

inductive Activity where
  | high | moderate | low

structure Example where
  name : String
  /-- The category named in the example is one of the fourteen. -/
  namedCategoryExists : Bool
  /-- The closest of the fourteen categories. -/
  category : Category
  hasModifier : Bool
  modifier : Modifier
  activity : Activity

def Activity.isHigh : Activity → Bool
  | .high => true
  | _ => false

def examples : List Example := [
  -- "Neighbourhood Housing Major", activity high
  { name := "Eloise", namedCategoryExists := true, category := Category.housingMajor,
    hasModifier := false, modifier := Modifier.activeFrontage, activity := Activity.high },
  -- "Neighbourhood Commercial Major", activity high
  { name := "Mohammed", namedCategoryExists := true, category := Category.commercialMajor,
    hasModifier := false, modifier := Modifier.activeFrontage, activity := Activity.high },
  -- "Neighbourhood Commercial Major", activity high
  { name := "Valentina", namedCategoryExists := true, category := Category.commercialMajor,
    hasModifier := false, modifier := Modifier.activeFrontage, activity := Activity.high },
  -- "Parks Civic and Recreation Minor", activity moderate
  { name := "Tony and Maurice", namedCategoryExists := true, category := Category.civicRecMinor,
    hasModifier := false, modifier := Modifier.activeFrontage, activity := Activity.moderate },
  -- "Neighbourhood Commercial Major", activity high
  { name := "Xiping", namedCategoryExists := true, category := Category.commercialMajor,
    hasModifier := true, modifier := Modifier.vehicleOriented, activity := Activity.high },
  -- "Industrial Core General", activity low
  { name := "John", namedCategoryExists := false, category := Category.industrialGeneral,
    hasModifier := false, modifier := Modifier.activeFrontage, activity := Activity.low },
  -- "Neighbourhood Commercial Major", activity high
  { name := "Althea", namedCategoryExists := true, category := Category.commercialMajor,
    hasModifier := true, modifier := Modifier.activeFrontage, activity := Activity.high },
  -- "Neighbourhood Industrial Transition", activity moderate
  { name := "Bineshii", namedCategoryExists := true, category := Category.industrialTransition,
    hasModifier := false, modifier := Modifier.activeFrontage, activity := Activity.moderate }
]

def countExamples (p : Example → Bool) : List Example → Nat
  | [] => 0
  | x :: xs => (if p x then 1 else 0) + countExamples p xs

theorem example_count : examples.length = 8 := by decide +kernel

/-- One example names a category that is not among the fourteen:
"Industrial Core General" (John). -/
theorem examples_with_unknown_category :
    countExamples (fun x => !x.namedCategoryExists) examples = 1 := by
  decide +kernel

/-- Every policy modifier used in an example is one the document allows on
that category. -/
theorem example_modifiers_applicable :
    examples.all (fun x => !x.hasModifier || byModifierPage x.category x.modifier) = true := by
  decide +kernel

/-- One example applies the Vehicle-Oriented modifier where the stated
activity level is high (Xiping). Policy 2.20 b says Vehicle-Oriented "should
be located in areas of lower activity". -/
theorem vehicle_oriented_at_high_activity :
    countExamples
      (fun x => x.hasModifier && x.modifier.isVehicleOriented && x.activity.isHigh)
      examples = 1 := by decide +kernel

/-- One example gives an activity level to a category outside the
Neighbourhood and Civic and Recreation groups (John, an Industrial category).
Page 21 says activity levels "only apply to the Neighbourhood and Civic and
Recreation urban form categories". -/
theorem activity_level_outside_scope :
    countExamples (fun x => !(x.category.isNeighbourhood || x.category.isCivicRec)) examples
      = 1 := by decide +kernel

end Guidebook
