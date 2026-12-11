# Generates CalgaryPlan/Catalogue.lean and CalgaryPlan/Checks.lean from the catalogue.
# Run:  python cp_lean.py
import sys, io, os, re, contextlib, itertools
HERE = os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0, HERE)
with contextlib.redirect_stdout(io.StringIO()):
    import verify as V
ENT, PAGES = V.ENT, V.PAGES
OUT = os.path.join(HERE, '..', 'CalgaryPlan'); os.makedirs(OUT, exist_ok=True)
b = lambda x: 'true' if x else 'false'
L = 'abcdefghijklmnopqrstuvwxyz'
FORM = dict(other=0, must=1, should=2, may=3)
for e in ENT:
    p = [int(x) for x in e['sec'].split('.')] + [0]
    e['ch'], e['s1'], e['s2'] = p[0], p[1], p[2]
    e['li'] = L.index(e['letter']) + 1
cnt = lambda f: sum(1 for e in ENT if f(e))
secs = []
for e in ENT:
    if e['sec'] not in secs: secs.append(e['sec'])
first = {s: next(e for e in ENT if e['sec'] == s) for s in secs}

# ---- near-identical wording: pairs of policies sharing at least 60% of their distinct words
tok = lambda t: set(re.findall(r'[a-z]+', t.lower()))
T = [tok(e['text']) for e in ENT]
PAIRS = []
for i, j in itertools.combinations(range(len(ENT)), 2):
    jac = len(T[i] & T[j]) / len(T[i] | T[j])
    if jac >= 0.6: PAIRS.append((i, j, round(jac * 100)))

# ---- cross-references found in the running text (contents list and captions excluded)
flat = lambda p: re.sub(r'\s+', ' ', re.sub(r'\n[TFARD](?=\n)', '', p))
XR = []     # (printed page, kind, number, letter)
KIND = dict(map=1, figure=2, chapter=3, policy=4, appendix=5)
for i, p in enumerate(PAGES):
    pg = i + 1 - V.PAGE_OFFSET
    if pg < 4: continue                                   # cover and contents
    f = flat(p)
    for m in re.finditer(r'Map (\d)(?: (\d))?(?! ?[A-Z][a-z]+ [A-Z]| ?\d? ?[A-Z][a-z]+ing)', f):
        XR.append((pg, 'map', int(m.group(1)), 0))
        if m.group(2): XR.append((pg, 'map', int(m.group(2)), 0))
    for m in re.finditer(r'Figure (\d+)\b(?! –)', f): XR.append((pg, 'figure', int(m.group(1)), 0))
    for m in re.finditer(r'[Cc]hapter (3|three)\b(?! \|)', f):
        if 'see' in f[max(0, m.start() - 12):m.start()].lower() or 'refer to' in f[max(0, m.start() - 12):m.start()].lower():
            XR.append((pg, 'chapter', 3, 0))
    for m in re.finditer(r'policy 4\.1\.d', f): XR.append((pg, 'policy', 410, 4))
    for m in re.finditer(r'policy \(a\) above', f): XR.append((pg, 'policy', 514, 1))
    for m in re.finditer(r'Appendix A', f): XR.append((pg, 'appendix', 1, 0))
MAPS = sorted(set(int(m) for m in re.findall(r'\nMap (\d)[ \t]', PAGES[4] + PAGES[5] + PAGES[6])))
FIGS = sorted(set(int(m) for p in PAGES for m in re.findall(r'Figure (\d+) –', p)))
HAS_APPENDIX = any(re.search(r'^\s*Appendix A', p, re.M) and i > 10 for i, p in enumerate(PAGES))
DOUBLE = [(i + 1 - V.PAGE_OFFSET, int(m.group(1)), int(m.group(2))) for i, p in enumerate(PAGES) for m in re.finditer(r'Map (\d) (\d)\.', flat(p))]

# ---- "must" statements outside lettered policies. Sentence found by script; section assigned by hand from the page.
polnorm = ' '.join(V.norm(e['text']) for e in ENT)
UM_SECTION = {10: '2.1.1', 12: '2.1.2', 39: '3.1.2', 56: '4.1', 59: '4.3'}      # pages whose statement sits in one section's introduction
UM = []
for i, p in enumerate(PAGES):
    pg = i + 1 - V.PAGE_OFFSET
    for s in re.split(r'(?<=[.:;])\s+', flat(p)):
        if re.search(r'\bmust\b', s) and V.norm(s)[:60] not in polnorm and V.norm(s)[-50:] not in polnorm:
            q = s[s.rfind('|') + 1:].strip()
            q = re.sub(r'^.*?(?=Calgary\'s long-term)', '', q) if 'Using and updating' in q else q
            w = q.split(); k = next(n for n, x in enumerate(w) if x == 'must')
            UM.append((pg, ' '.join(w[max(0, k - 6):k + 7]), UM_SECTION.get(pg, '')))

# ---- name variants
count = lambda rx: sum(len(re.findall(rx, flat(p))) for p in PAGES)
NAMES = dict(light=count(r'Light Activity'), low=count(r'Low Activity'),
             mixed=count(r'Industrial – Mixed(?! Use)'), mixedUse=count(r'Industrial – Mixed Use'))

ST = dict(N=len(ENT), sections=len(secs),
    must=cnt(lambda e: e['form'] == 'must'), should=cnt(lambda e: e['form'] == 'should'),
    may=cnt(lambda e: e['form'] == 'may'), other=cnt(lambda e: e['form'] == 'other'),
    both=cnt(lambda e: e['both']), mustQual=cnt(lambda e: e['form'] == 'must' and e['qual']),
    shouldQual=cnt(lambda e: e['form'] == 'should' and e['qual']), neg=cnt(lambda e: e['neg']),
    ch2=cnt(lambda e: e['ch'] == 2), ch3=cnt(lambda e: e['ch'] == 3), ch4=cnt(lambda e: e['ch'] == 4), ch5=cnt(lambda e: e['ch'] == 5),
    notA=sum(1 for s in secs if first[s]['li'] != 1),
    pairs=len(PAIRS), pairsDiffer=sum(1 for i, j, _ in PAIRS if ENT[i]['form'] != ENT[j]['form']),
    pairsIdentical=sum(1 for i, j, k in PAIRS if k == 100),
    xrefs=len(XR), dangling=sum(1 for x in XR if x[1] == 'appendix' and not HAS_APPENDIX),
    um=len(UM), umNoMust=sum(1 for u in UM if u[2] and not any(e['sec'] == u[2] and e['form'] == 'must' for e in ENT)),
    names=NAMES, maps=MAPS, figs=FIGS, double=DOUBLE)
sub = lambda s: re.sub(r'\{((?:ST|NAMES|MAPS|FIGS|DOUBLE|len)[^{}]*)\}', lambda m: str(eval(m.group(1))), s)
esc = lambda q: q.replace('\\', '\\\\').replace('"', '\\"')

# =============================== Catalogue.lean ===============================
o = ['''/-!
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

def catalogue : List Entry := [''']
rows = []
for e in ENT:
    m = set(e['mods'])
    flags = ', '.join(f"{w} := {b(w in m)}" for w in ['must', 'should', 'may', 'will', 'required', 'encourage', 'discourage', 'consider'])
    rows.append(f'  -- {e["sec"]} {e["letter"]}\n  {{ ch := {e["ch"]}, s1 := {e["s1"]}, s2 := {e["s2"]}, letter := {e["li"]}, page := {e["page"]},\n    quote := "{esc(e["quote"])}",\n    form := {FORM[e["form"]]}, {flags}, neg := {b(e["neg"])}, qual := {b(e["qual"])} }}')
o.append(',\n'.join(rows))
o.append(''']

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
''')
def th(o, name, doc, expr, val, ty=None):
    o.append(f"/-- {doc} -/\ntheorem {name} : {expr} = {val} := by decide +kernel\n")
th(o, 'catalogue_size', 'Number of lettered policies.', 'catalogue.length', ST['N'])
th(o, 'section_count', 'Number of numbered sections that hold lettered policies.', 'sectionStarts catalogue', ST['sections'])
for c in (2, 3, 4, 5):
    th(o, f'count_chapter_{c}', f'Policies in Chapter {c}.', f'countIf (fun e => e.ch == {c}) catalogue', ST[f'ch{c}'])
th(o, 'count_must', 'Policies whose first defined word is "must": they apply without exception.', 'countIf (fun e => e.form == 1) catalogue', ST['must'])
th(o, 'count_should', 'Policies whose first defined word is "should": they apply unless clearly shown not reasonable, practical or feasible.', 'countIf (fun e => e.form == 2) catalogue', ST['should'])
th(o, 'count_may', 'Policies whose first defined word is "may": optional.', 'countIf (fun e => e.form == 3) catalogue', ST['may'])
th(o, 'count_no_defined_word', 'Policies that use none of must, should or may. The plan defines no force for them.', 'countIf (fun e => e.form == 0) catalogue', ST['other'])
th(o, 'forms_partition', 'Every policy falls in exactly one of the four groups.', 'countIf (fun e => e.form == 0) catalogue + countIf (fun e => e.form == 1) catalogue + countIf (fun e => e.form == 2) catalogue + countIf (fun e => e.form == 3) catalogue', 'catalogue.length')
th(o, 'count_must_and_should', 'Policies that use both "must" and "should".', 'countIf (fun e => e.must && e.should) catalogue', ST['both'])
th(o, 'count_must_with_condition', 'Policies whose first defined word is "must" and that also contain a conditional phrase.', 'countIf (fun e => e.form == 1 && e.qual) catalogue', ST['mustQual'])
th(o, 'count_should_with_condition', 'Policies whose first defined word is "should" and that also contain a conditional phrase.', 'countIf (fun e => e.form == 2 && e.qual) catalogue', ST['shouldQual'])
th(o, 'count_negative', 'Policies that use "must not", "should not" or "may not".', 'countIf (fun e => e.neg) catalogue', ST['neg'])
o.append('''/-! ## Lettering -/

/-- Within every section the letters run in order with none skipped. -/
theorem letters_run_in_order : lettersRun catalogue = true := by decide +kernel
''')
th(o, 'sections_not_starting_at_a', 'Sections whose first lettered policy is not "a". The one is 2.2.5 Industrial, which starts at g.', 'startsNotAtA catalogue', ST['notA'])
o.append('''/-- Section 2.2.5 starts at the letter after the last one in 2.2.4: 2.2.4 ends
at f and 2.2.5 starts at g. -/
theorem industrial_lettering_continues_from_2_2_4 :
    (catalogue.filter (fun e => e.ch == 2 && e.s1 == 2 && e.s2 == 4)).map (fun e => e.letter) = [1, 2, 3, 4, 5, 6]
    ∧ ((catalogue.filter (fun e => e.ch == 2 && e.s1 == 2 && e.s2 == 5)).map (fun e => e.letter)).head? = some 7 := by
  decide +kernel

end CalgaryPlan
''')
open(os.path.join(OUT, 'Catalogue.lean'), 'w', encoding='utf-8').write('\n'.join(o))

# =============================== Checks.lean ===============================
c = ['''import CalgaryPlan.Catalogue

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

def xrefs : List XRef := [''']
c.append(',\n'.join(f"  {{ page := {x[0]}, kind := {KIND[x[1]]}, num := {x[2]}, letter := {x[3]} }}" for x in XR))
c.append(sub(''']

/-- Maps listed in the contents. -/
def mapsListed : List Nat := {MAPS}
/-- Figures that have a caption in the document. -/
def figuresCaptioned : List Nat := {FIGS}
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
theorem xref_count : xrefs.length = {ST['xrefs']} := by decide +kernel

/-- Two references do not resolve inside this file. Both are on page 5 and
both cite "Appendix A – The New Community Planning Guidebook". The file ends
with the glossary on page 91 and has no appendix. -/
theorem dangling_count : dangling.length = {ST['dangling']}
    ∧ dangling.all (fun x => x.kind == 5 && x.page == 5) = true := by decide +kernel

/-- The contents list eight maps and the document captions fourteen figures. -/
theorem maps_and_figures : mapsListed.length = {len(MAPS)} ∧ figuresCaptioned.length = {len(FIGS)} := by decide +kernel

/-- The glossary entry for skeletal roads on page {DOUBLE[0][0]} reads "as shown on Map
{DOUBLE[0][1]} {DOUBLE[0][2]}": two map numbers. Map 5 is the primary transit network and Map 6 is the
road and street network. -/
def skeletalRoadsMapRef : List Nat := [{DOUBLE[0][1]}, {DOUBLE[0][2]}]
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
def lightActivityUses : Nat := {NAMES['light']}
def lowActivityUses : Nat := {NAMES['low']}
/-- "Industrial – Mixed" is the name in the headings, policies and figure.
"Industrial – Mixed Use" appears once, on page 14. -/
def industrialMixedUses : Nat := {NAMES['mixed']}
def industrialMixedUseUses : Nat := {NAMES['mixedUse']}

/-- Two of the six land use areas are each called by two names. -/
theorem two_areas_have_two_names :
    0 < lightActivityUses ∧ 0 < lowActivityUses
    ∧ 0 < industrialMixedUses ∧ 0 < industrialMixedUseUses
    ∧ lowActivityUses = {NAMES['low']} ∧ industrialMixedUseUses = {NAMES['mixedUse']} := by decide +kernel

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

def pairs : List Pair := ['''))
c.append(',\n'.join(f"  {{ i := {i}, j := {j}, shared := {k} }}" for i, j, k in PAIRS))
c.append(sub(''']

def formAt (n : Nat) : Nat := (catalogue.map (fun e => e.form)).getD n 0

/-- Pairs whose two policies carry different strengths. -/
def pairsThatDiffer : List Pair := pairs.filter (fun p => formAt p.i != formAt p.j)

theorem near_identical_pairs : pairs.length = {ST['pairs']} := by decide +kernel

/-- One near-identical pair differs in strength: 5.1.4 e says lands with deep
utility alignments "must not be designated as reserve"; 5.1.4 h says they
"should not be designated as environmental or conservation reserve". -/
theorem one_pair_differs_in_strength :
    pairsThatDiffer.length = {ST['pairsDiffer']}
    ∧ pairsThatDiffer.all (fun p => formAt p.i == 1 && formAt p.j == 2) = true := by decide +kernel

/-- Pairs that use exactly the same set of words. -/
theorem identical_pairs : (pairs.filter (fun p => p.shared == 100)).length = {ST['pairsIdentical']} := by decide +kernel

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

def unletteredMust : List Statement := ['''))
def secparts(s):
    p = [int(x) for x in s.split('.')] + [0] if s else [0, 0, 0]
    return p[0], p[1], p[2]
c.append(',\n'.join('  {{ page := {}, quote := "{}", ch := {}, s1 := {}, s2 := {} }}'.format(u[0], esc(u[1]), *secparts(u[2])) for u in UM))
c.append(sub(''']

def sectionHasMustPolicy (ch s1 s2 : Nat) : Bool :=
  catalogue.any (fun e => e.ch == ch && e.s1 == s1 && e.s2 == s2 && e.form == 1)

theorem unlettered_must_count : unletteredMust.length = {ST['um']} := by decide +kernel

/-- Two of these sit in the introduction to a section that has no "must"
policy of its own: housing (2.1.2, page 12) and the park system (4.1,
page 56). -/
theorem intro_must_without_must_policy :
    (unletteredMust.filter (fun s => s.ch != 0 && !(sectionHasMustPolicy s.ch s.s1 s.s2))).map (fun s => s.page) = [12, 56] := by
  decide +kernel

end CalgaryPlan
'''))
open(os.path.join(OUT, 'Checks.lean'), 'w', encoding='utf-8').write('\n'.join(c))
if __name__ == '__main__':
    print(ST); print(XR); print(UM)
