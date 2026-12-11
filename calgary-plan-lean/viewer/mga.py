# Generates CalgaryPlan/MGA.lean: the Calgary Plan against the sections of Alberta's
# Municipal Government Act that govern municipal development plans (s. 632, 637, 638, 666).
# The Act was supplied separately (office consolidation current to April 1, 2024) and only
# those sections were read. The requirements and where the plan meets them were typed by hand.
# Run:  python mga.py
import os, re, json
HERE = os.path.dirname(os.path.abspath(__file__))
ENT = json.load(open(os.path.join(HERE, 'extracted.json'), encoding='utf-8'))
SOUR = sum(1 for e in ENT if 'sour gas' in e['text'].lower())
CITY_MUST = [e for e in ENT if e['text'].startswith('The City must')]
# (what s. 632(3) says the plan must do, clause, Calgary Plan section packed as 2.2.1 -> 221)
REQ = [
 ('address future land use', '(a)(i)', 221),
 ('address the manner of and proposals for future development', '(a)(ii)', 211),
 ('address co-ordination with adjacent municipalities', '(a)(iii)', 525),
 ('address transportation systems', '(a)(iv)', 321),
 ('address municipal services and facilities', '(a)(v)', 440),
 ('contain policies on land uses adjacent to sour gas facilities', '(d)', 515),
 ('contain policies on municipal and school reserves', '(e)', 514),
 ('contain policies on protecting agricultural operations', '(f)', 515),
]
ST = dict(req=len(REQ), sour=SOUR, cityMust=[f"{e['sec']} {e['letter']}" for e in CITY_MUST])
o = f'''import CalgaryPlan.Catalogue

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
''' + ',\n'.join(f'  {{ text := "{t}", clause := "{c}", planSection := {n} }}' for t, c, n in REQ) + f'''
]

def sectionHasPolicies (num : Nat) : Bool :=
  catalogue.any (fun e => e.ch * 100 + e.s1 * 10 + e.s2 == num)

/-- Each of the eight things section 632(3) says a municipal development plan
must do is answered by a section of the plan that has lettered policies. -/
theorem every_required_item_has_a_section :
    required.length = {len(REQ)} ∧ required.all (fun r => sectionHasPolicies r.planSection) = true := by decide +kernel

/-! ## 2. Sour gas

Section 632(3)(d) requires policies on land uses adjacent to sour gas
facilities. The introduction to plan section 5.1.5 says the section provides
them. Counted by script: lettered policies that contain the words "sour gas". -/

def policiesNamingSourGas : Nat := {SOUR}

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
policies that begin "The City must". They are {', '.join(ST['cityMust'])}. -/

def policiesBeginningTheCityMust : Nat := {len(CITY_MUST)}
theorem the_city_must_count : policiesBeginningTheCityMust = {len(CITY_MUST)} := by decide +kernel

end CalgaryPlan.MGA
'''
open(os.path.join(HERE, '..', 'CalgaryPlan', 'MGA.lean'), 'w', encoding='utf-8').write(o)
if __name__ == '__main__': print(ST)
