# Generates Guidebook/Catalogue.lean and Guidebook/Checks.lean from table.py.
# Run:  python gb_lean.py
import sys, io, os, contextlib, json
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
with contextlib.redirect_stdout(io.StringIO()):
    import verify
ENT = verify.ENT
OUT = os.path.join(os.path.dirname(os.path.abspath(__file__)), '..')
os.makedirs(os.path.join(OUT, 'Guidebook'), exist_ok=True)
W = ['shall','must','will','require','should','may','encourage','discourage','consider']
b = lambda x: 'true' if x else 'false'
L = 'abcdefghijklmnopqrstuvwxyz'
for e in ENT:
    e['ch'], e['num'] = map(int, e['sec'].split('.'))
    e['li'] = L.index(e['letter']) + 1
    m = set(e['mods'])
    e['strict'] = bool(m & {'shall','must','require'})
    e['will'] = 'will' in m
    e['should'] = 'should' in m
    e['defined'] = e['strict'] or e['will'] or e['should']
    e['form'] = 'mandatory' if e['strict'] else 'should' if e['should'] else 'other'
N = len(ENT)
cnt = lambda f: sum(1 for e in ENT if f(e))
ST = dict(
    N=N, sections=cnt(lambda e: e['li']==1),
    strict=cnt(lambda e: e['strict']),
    will=cnt(lambda e: e['will']),
    literal=cnt(lambda e: e['strict'] or e['will']),
    should=cnt(lambda e: e['should']),
    shouldOnlyClass=cnt(lambda e: e['should'] and not e['strict']),
    undefined=cnt(lambda e: not e['defined']),
    undefinedStrictReading=cnt(lambda e: not (e['strict'] or e['should'])),
    mixed=cnt(lambda e: e['strict'] and e['should']),
    willOnly=cnt(lambda e: e['will'] and not e['strict'] and not e['should']),
    may=cnt(lambda e: 'may' in e['mods']),
    encourage=cnt(lambda e: 'encourage' in e['mods']),
    consider=cnt(lambda e: 'consider' in e['mods']),
    noword=cnt(lambda e: not e['mods']),
    ch2=cnt(lambda e: e['ch']==2), ch3=cnt(lambda e: e['ch']==3), ch4=cnt(lambda e: e['ch']==4),
)

# ---------------- Catalogue.lean ----------------
o = []
o.append('''/-!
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

def catalogue : List Entry := [''')
rows = []
for e in ENT:
    m = set(e['mods'])
    q = e['quote'].replace('\\','\\\\').replace('"','\\"')
    flags = ', '.join(f"{w} := {b(w in m)}" for w in W)
    rows.append(f'  -- {e["sec"]} {e["letter"]}\n  {{ ch := {e["ch"]}, sec := {e["num"]}, letter := {e["li"]}, page := {e["page"]},\n    quote := "{q}",\n    {flags} }}')
o.append(',\n'.join(rows))
o.append(''']

def countIf (p : Entry → Bool) : List Entry → Nat
  | [] => 0
  | e :: es => (if p e then 1 else 0) + countIf p es

/-! ## Counts, computed by Lean from the catalogue -/
''')
def th(name, doc, expr, val):
    o.append(f"/-- {doc} -/\ntheorem {name} : {expr} = {val} := by decide +kernel\n")
th('catalogue_size','Number of lettered policies.','catalogue.length',ST['N'])
th('section_count','Number of policy sections (counted by their first lettered policy).','countIf (fun e => e.letter == 1) catalogue',ST['sections'])
th('count_chapter_2','Policies in Chapter 2.','countIf (fun e => e.ch == 2) catalogue',ST['ch2'])
th('count_chapter_3','Policies in Chapter 3.','countIf (fun e => e.ch == 3) catalogue',ST['ch3'])
th('count_chapter_4','Policies in Chapter 4.','countIf (fun e => e.ch == 4) catalogue',ST['ch4'])
th('count_strict','Policies that use "shall", "must" or "require".','countIf (fun e => e.strict) catalogue',ST['strict'])
th('count_will','Policies that use "will".','countIf (fun e => e.will) catalogue',ST['will'])
th('count_literal_mandatory','Policies that apply without exception if 4.4 n is read literally, so that "will" counts.','countIf (fun e => e.literalMandatory) catalogue',ST['literal'])
th('count_should','Policies that use "should".','countIf (fun e => e.should) catalogue',ST['should'])
th('count_should_not_strict','Policies that use "should" and none of "shall", "must", "require".','countIf (fun e => e.should && !e.strict) catalogue',ST['shouldOnlyClass'])
th('count_strict_and_should','Policies that mix "shall", "must" or "require" with "should".','countIf (fun e => e.strict && e.should) catalogue',ST['mixed'])
th('count_will_only','Policies whose only word with defined force is "will".','countIf (fun e => e.will && !e.strict && !e.should) catalogue',ST['willOnly'])
th('count_no_defined_force','Policies that use no word whose force 4.4 defines, even counting "will".','countIf (fun e => !e.definedForce) catalogue',ST['undefined'])
th('count_no_defined_force_strict_reading','Policies with no defined force when "will" is not counted.','countIf (fun e => !(e.strict || e.should)) catalogue',ST['undefinedStrictReading'])
th('count_may','Policies that use "may".','countIf (fun e => e.may) catalogue',ST['may'])
th('count_encourage','Policies that use "encourage" or "encouraged".','countIf (fun e => e.encourage) catalogue',ST['encourage'])
th('count_consider','Policies that use "consider" or "explore" as the directive.','countIf (fun e => e.consider) catalogue',ST['consider'])
th('count_no_directive_word','Policies that use none of the nine directive words.','countIf (fun e => e.noDirectiveWord) catalogue',ST['noword'])
o.append('''/-- The three classes used in the summary cover every policy exactly once:
strict; "should" without a strict word; neither. -/
theorem classes_partition :
    countIf (fun e => e.strict) catalogue
      + countIf (fun e => e.should && !e.strict) catalogue
      + countIf (fun e => !(e.strict || e.should)) catalogue
    = catalogue.length := by decide +kernel

end Guidebook
''')
open(os.path.join(OUT,'Guidebook','Catalogue.lean'),'w',encoding='utf-8').write('\n'.join(o))

# ---------------- Checks data ----------------
defined = sorted({(e['ch'],e['num']) for e in ENT})
XREF = [  # (printed page, ch, sec)
 (20,2,1),(24,2,2),(24,2,3),(24,2,4),(38,2,5),(38,2,6),(38,2,7),
 (58,2,32),(58,3,14),(58,3,15),(78,3,1),(78,2,31)]
XREF += [(92,3,k) for k in range(1,8)]
XREF += [(96,3,2)]
XREF += [(102,3,k) for k in range(8,14)] + [(102,3,9)]
XREF += [(104,3,12),(104,3,13)]
XREF += [(106,3,k) for k in range(14,20)] + [(106,3,k) for k in range(16,20)]
dang = [x for x in XREF if (x[1],x[2]) not in defined]
assert [(d[1],d[2]) for d in dang]==[(2,32),(2,31)], dang
has = lambda c,s,l: any(e['ch']==c and e['num']==s and e['li']==l for e in ENT)
assert has(3,2,11) and has(3,9,1) and has(3,12,1)
# intent statements using must/require, paired with the policy that covers the same thing
INTENT = [ # (page, quote, hasPolicy, ch, sec, policyStrict, policy clause label)
 (72,"Active Frontage areas require active uses at grade",True,2,16,False,"2.16 c"),
 (73,"requires at-grade units that can accommodate future commercial activities",True,2,17,True,"2.17 c"),
 (75,"care and attention to the public park or open space design is also required",False,0,0,False,""),
 (83,"portions of a building above twelve storeys must be expressed in a narrow tower form",True,2,25,False,"2.25 a"),
 (84,"portions of a building above twelve storeys must be expressed in a narrow tower form",True,2,26,False,"2.26 b"),
 (102,"must demonstrate compliance with the limited-term development policies",True,3,10,False,"3.10 a"),
 (106,"must be able to safely and conveniently move around the city",True,3,16,False,"3.16 to 3.19"),
 (109,"The design of pedestrian routes must accommodate people of all abilities",True,3,16,False,"3.16 a"),
 (110,"The design of cycling routes must accommodate people of all abilities",True,3,17,False,"3.17 a"),
 (112,"must be functional, safe and efficient however people choose to move",True,3,19,False,"3.19 a"),
]
import re
pages = verify.pages
norm = verify.norm
for pg,q,*_ in INTENT:
    assert norm(q) in norm(pages[pg+2-1]), (pg,q)
# check the paired policy sections really contain no strict word / do, per catalogue
for pg,q,hp,c,s,strict,lab in INTENT:
    if hp and lab.count(' ')==1 and len(lab.split()[1])==1:
        e=[x for x in ENT if x['sec']==lab.split()[0] and x['letter']==lab.split()[1]][0]
        assert e['strict']==strict, (lab,e)
IST = dict(n=len(INTENT), weaker=sum(1 for i in INTENT if i[2] and not i[5]),
           matched=sum(1 for i in INTENT if i[2] and i[5]), nopolicy=sum(1 for i in INTENT if not i[2]))
EXAMPLES = [ # name, page, stated category, isOneOf14, Category ctor, modifier ctor or None, activity
 ("Eloise",129,"Neighbourhood Housing Major",True,"housingMajor",None,"high"),
 ("Mohammed",129,"Neighbourhood Commercial Major",True,"commercialMajor",None,"high"),
 ("Valentina",129,"Neighbourhood Commercial Major",True,"commercialMajor",None,"high"),
 ("Tony and Maurice",129,"Parks Civic and Recreation Minor",True,"civicRecMinor",None,"moderate"),
 ("Xiping",129,"Neighbourhood Commercial Major",True,"commercialMajor","vehicleOriented","high"),
 ("John",129,"Industrial Core General",False,"industrialGeneral",None,"low"),
 ("Althea",129,"Neighbourhood Commercial Major",True,"commercialMajor","activeFrontage","high"),
 ("Bineshii",129,"Neighbourhood Industrial Transition",True,"industrialTransition",None,"moderate"),
]
for nm,pg,cat,*_ in EXAMPLES:
    t = norm(pages[pg+2-1]) + norm(pages[pg+2])
    assert norm(nm.split()[0]) in t and norm(cat) in t, (nm,cat)

c = []
c.append('''import Guidebook.Structure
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

def xrefs : List XRef := [''')
c.append(',\n'.join(f'  {{ page := {p}, ch := {a}, sec := {s} }}' for p,a,s in XREF))
c.append(''']

/-- A policy section exists when the catalogue has at least one lettered
policy under that number. -/
def sectionExists (ch sec : Nat) : Bool :=
  catalogue.any (fun e => e.ch == ch && e.sec == sec)

def letterExists (ch sec letter : Nat) : Bool :=
  catalogue.any (fun e => e.ch == ch && e.sec == sec && e.letter == letter)

def dangling : List XRef := xrefs.filter (fun x => !sectionExists x.ch x.sec)
''')
c.append(f'''theorem xref_count : xrefs.length = {len(XREF)} := by decide +kernel

/-- Two cross-references point at policies that do not exist. -/
theorem dangling_count : dangling.length = {len(dang)} := by decide +kernel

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

def intentPairs : List IntentPair := [''')
c.append(',\n'.join(f'  {{ page := {p}, quote := "{q}",\n    hasPolicy := {b(hp)}, ch := {a}, sec := {s}, policyStrict := {b(st)}, policy := "{lab}" }}' for p,q,hp,a,s,st,lab in INTENT))
c.append(f''']

def countPairs (p : IntentPair → Bool) : List IntentPair → Nat
  | [] => 0
  | x :: xs => (if p x then 1 else 0) + countPairs p xs

theorem intent_pair_count : intentPairs.length = {IST['n']} := by decide +kernel

/-- The introduction says "must" or "require" and the policy says "should". -/
theorem intent_stronger_than_policy :
    countPairs (fun x => x.hasPolicy && !x.policyStrict) intentPairs = {IST['weaker']} := by
  decide +kernel

/-- The introduction and the policy both use a mandatory word. -/
theorem intent_matches_policy :
    countPairs (fun x => x.hasPolicy && x.policyStrict) intentPairs = {IST['matched']} := by
  decide +kernel

/-- The introduction states a requirement that no lettered policy carries. -/
theorem intent_without_policy :
    countPairs (fun x => !x.hasPolicy) intentPairs = {IST['nopolicy']} := by
  decide +kernel

/-- Applying 4.4 l: a requirement stated in the introduction stays mandatory
only if the policy itself is mandatory. -/
def survivesAsMandatory (x : IntentPair) : Bool := x.hasPolicy && x.policyStrict

theorem requirements_surviving_4_4_l :
    countPairs survivesAsMandatory intentPairs = {IST['matched']} := by decide +kernel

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

def examples : List Example := [''')
c.append(',\n'.join(
  f'  -- "{cat}", activity {act}\n  {{ name := "{nm}", namedCategoryExists := {b(ok)}, category := Category.{ctor},\n    hasModifier := {b(mod is not None)}, modifier := Modifier.{mod or "activeFrontage"}, activity := Activity.{act} }}'
  for nm,pg,cat,ok,ctor,mod,act in EXAMPLES))
bad_names = sum(1 for x in EXAMPLES if not x[3])
c.append(f''']

def countExamples (p : Example → Bool) : List Example → Nat
  | [] => 0
  | x :: xs => (if p x then 1 else 0) + countExamples p xs

theorem example_count : examples.length = {len(EXAMPLES)} := by decide +kernel

/-- One example names a category that is not among the fourteen:
"Industrial Core General" (John). -/
theorem examples_with_unknown_category :
    countExamples (fun x => !x.namedCategoryExists) examples = {bad_names} := by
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
''')
open(os.path.join(OUT,'Guidebook','Checks.lean'),'w',encoding='utf-8').write('\n'.join(c))
json.dump(dict(ST=ST, IST=IST, XREF=len(XREF), dang=dang, examples=len(EXAMPLES)), open(os.path.join(os.path.dirname(os.path.abspath(__file__)),'stats.json'),'w'))
print(ST); print(IST, len(XREF), dang)
