# Generates Curling/Catalogue.lean and Curling/Checks.lean from the catalogue.
# Run:  python cr_lean.py
import sys, io, os, re, contextlib
HERE = os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0, HERE)
with contextlib.redirect_stdout(io.StringIO()):
    import verify as V
ENT, PAGES = V.ENT, V.PAGES
OUT = os.path.join(HERE, '..', 'Curling'); os.makedirs(OUT, exist_ok=True)
b = lambda x: 'true' if x else 'false'
esc = lambda q: q.replace('\\', '\\\\').replace('"', '\\"')
flat = lambda p: re.sub(r'\s+', ' ', p)
FORM = dict(plain=0, firm=1, may=2)
for e in ENT:
    if e['rule'] in ('MS', 'EL'):
        e['partN'], e['num'], e['let'], e['numbered'] = 3, 1 if e['rule'] == 'MS' else 2, int(e['letter']), True
    else:
        e['partN'], e['num'] = (1 if e['rule'][0] == 'R' else 2), int(e['rule'][1:])
        e['let'], e['numbered'] = (ord(e['letter']) - 96 if e['letter'] else 0), False
cnt = lambda f: sum(1 for e in ENT if f(e))

# ---- unit conversions: every "metric (imperial)" pair in the text
def half_inches(s):
    s = s.replace('minimum', '').strip()
    ft = re.search(r'(\d+)\s*(?:feet|ft)', s); inch = re.search(r'([\d./]+)\s*(?:inches|in)', s)
    total = 0.0
    if ft: total += int(ft.group(1)) * 12
    if inch:
        v = inch.group(1).rstrip('.')
        total += 0.5 if v == '1/2' else float(v)
    return int(round(total * 2))
CONV, LBS = [], []
for i, p in enumerate(PAGES):
    f = flat(p)
    for m in re.finditer(r'(\d[\d.]*)\s?(mm|m|metres)\b\.?\s*\(((?:minimum )?[^)]{1,22}(?:ft|feet|in|inches)\.?)\)', f):
        mm = int(round(float(m.group(1)) * (1 if m.group(2) == 'mm' else 1000)))
        CONV.append((i + 1, mm, half_inches(m.group(3)), m.group(0)))
    for m in re.finditer(r'(\d+)’(\d+)”\s*\((\d),(\d+) m\)', f):
        CONV.append((i + 1, int(m.group(3)) * 1000 + int(m.group(4)), (int(m.group(1)) * 12 + int(m.group(2))) * 2, m.group(0)))
    for m in re.finditer(r'([\d.]+) kg \((\d+) lbs', f):
        LBS.append((i + 1, int(round(float(m.group(1)) * 1000)), int(m.group(2))))
seen, UC = set(), []
for pg, mm, hi, txt in CONV:
    if (mm, hi) not in seen: seen.add((mm, hi)); UC.append((pg, mm, hi, txt))
conv_ok = lambda mm, hi: abs(mm * 10 - hi * 127) <= 5
BADC = [(pg, mm, hi, txt) for pg, mm, hi, txt in UC if not conv_ok(mm, hi)]

# ---- contents page: stated page against the page the heading is on
TOC = []
for m in re.finditer(r'^([RC]\d+)\.\s.*?\.{3,}\s*(\d+)\s*$', PAGES[2], re.M):
    actual = next(e['page'] for e in ENT if e['rule'] == m.group(1))
    TOC.append((m.group(1), int(m.group(2)), actual))

# ---- cross-references, typed by hand from the text (page, from, part, rule, letter; letter 0 = the whole rule)
# part: 1 Rules of Curling, 2 Rules of Competition, 3 Eligibility (lettered paragraph expected)
XR = [
 (7, 'R3 (b)', 1, 3, 3), (8, 'R3 (c)', 1, 3, 6), (8, 'R3 (c)', 1, 3, 7), (13, 'R7 (b)', 1, 6, 2),
 (14, 'R8', 1, 8, 2), (14, 'R8', 1, 8, 7), (22, 'R14 (e)', 1, 14, 2), (22, 'R14 (e)', 1, 14, 4),
 (24, 'R15 (a)', 1, 14, 0), (24, 'R15 (a)', 1, 14, 6), (24, 'R15 (b)', 1, 17, 0), (24, 'R15 (b)', 1, 17, 12),
 (24, 'R16 (b)', 1, 3, 6), (24, 'R16 (b)', 1, 3, 7), (34, 'C2 (k)', 1, 4, 0), (35, 'C3 (e)', 2, 3, 7),
 (38, 'C6 (b)', 1, 12, 11), (39, 'C6 (j)', 2, 6, 10), (46, 'C9 (b)', 2, 9, 2), (46, 'C9 (b)', 2, 9, 6),
 (47, 'C9 (d)', 2, 9, 2), (47, 'C9 (d)', 2, 9, 3), (47, 'C9 (d)', 2, 9, 4), (47, 'C9 (d)', 2, 9, 3),
 (48, 'C9 (e)', 2, 9, 0), (49, 'C9 (f)', 2, 9, 6), (52, 'EL 6', 3, 2, 8),
]
count = lambda rx: sum(len(re.findall(rx, flat(p))) for p in PAGES)
GLOSS = flat(' '.join(PAGES[57:]))
ST = dict(N=len(ENT), R=cnt(lambda e: e['partN'] == 1), C=cnt(lambda e: e['partN'] == 2), E=cnt(lambda e: e['partN'] == 3),
    rules=len({e['rule'] for e in ENT if e['partN'] < 3}),
    firm=cnt(lambda e: e['form'] == 'firm'), may=cnt(lambda e: e['form'] == 'may'), plain=cnt(lambda e: e['form'] == 'plain'),
    must=cnt(lambda e: 'must' in e['mods']), shall=cnt(lambda e: 'shall' in e['mods']), will=cnt(lambda e: 'will' in e['mods']),
    should=cnt(lambda e: 'should' in e['mods']), mustAndShall=cnt(lambda e: 'must' in e['mods'] and 'shall' in e['mods']),
    neg=cnt(lambda e: e['neg']), **{k: cnt(lambda e, k=k: k in e['outcomes']) for k in V.OUTCOME},
    conv=len(UC), badConv=[(mm, hi) for _, mm, hi, _ in BADC], badConvText=[(pg, t) for pg, _, _, t in BADC], lbs=LBS,
    toc=len(TOC), tocWrong=[t for t in TOC if t[1] != t[2]], xrefs=len(XR),
    noTickZone=count(r'No-Tick Zone'), noTickZoneGloss=len(re.findall(r'No-Tick', GLOSS)),
    inOrTouching=count(r'in or touching the house'), withinHouse=len(re.findall(r'within the house and closer', GLOSS)))

# =============================== Catalogue.lean ===============================
o = ['''/-!
# Catalogue: every lettered rule in the Rules of Curling, in order

Source: World Curling, The Rules of Curling and Rules of Competition,
1 September 2026 (64-page PDF). Page numbers are the printed page numbers.

This is the neutral pass. Nothing here tests a question chosen in advance.
The unit is the document's own: one entry per lettered paragraph, from R1 (a)
to C10 (h). A rule with no lettered paragraphs (R13, R18, R19) is one entry.
The numbered items under Minimum Standards and Eligibility are also entries.
Roman-numbered sub-items stay inside their paragraph. The play-off diagrams
and the glossary are not catalogued.

The rulebook does not define its directive words. Coding rules, applied by
script (viewer/verify.py) to the full text of each paragraph:
* `must`, `shall`, `may`, `will`, `should`, `can`: the word appears.
* `form`: 1 if the paragraph uses "must" or "shall"; otherwise 2 if it uses
  "may" or "can"; otherwise 0, a plain statement of what is or what happens.
* `neg`: a prohibition ("must not", "may not", "cannot", "not allowed",
  "prohibited", "no player").
* Outcomes named in the paragraph: a stone `removed` from play, stones
  `replaced`, a stone `redelivered`, an end `replayed`, a game `forfeit`, an
  `option` given to a team, and a call for `judgement` ("reasonably
  considers", "discretion", "extenuating").
* Every quote was checked by script to appear verbatim in the PDF text.
-/

namespace Curling

structure Entry where
  /-- 1 Rules of Curling (R), 2 Rules of Competition (C), 3 Minimum Standards and Eligibility. -/
  part : Nat
  /-- Rule number. In part 3: 1 Minimum Standards, 2 Eligibility. -/
  num : Nat
  /-- Paragraph letter as a number (a is 1), 0 if the rule has none; in part 3 the item number. -/
  letter : Nat
  /-- True where the paragraph is numbered, not lettered (part 3). -/
  numbered : Bool
  page : Nat
  quote : String
  /-- 0 plain statement, 1 uses must or shall, 2 uses may or can. -/
  form : Nat
  must : Bool
  shall : Bool
  may : Bool
  will : Bool
  should : Bool
  neg : Bool
  removed : Bool
  replaced : Bool
  redelivered : Bool
  replayed : Bool
  forfeit : Bool
  option : Bool
  judgement : Bool

def catalogue : List Entry := [''']
rows = []
for e in ENT:
    m, oc = set(e['mods']), set(e['outcomes'])
    w = ', '.join(f"{k} := {b(k in m)}" for k in ['must', 'shall', 'may', 'will', 'should'])
    oo = ', '.join(f"{k} := {b(k in oc)}" for k in ['removed', 'replaced', 'redelivered', 'replayed', 'forfeit', 'option', 'judgement'])
    rows.append(f'  -- {e["ref"]}\n  {{ part := {e["partN"]}, num := {e["num"]}, letter := {e["let"]}, numbered := {b(e["numbered"])}, page := {e["page"]},\n    quote := "{esc(e["quote"])}",\n    form := {FORM[e["form"]]}, {w}, neg := {b(e["neg"])},\n    {oo} }}')
o.append(',\n'.join(rows))
o.append(''']

def countIf (p : Entry → Bool) : List Entry → Nat
  | [] => 0
  | e :: es => (if p e then 1 else 0) + countIf p es

def sameRule (a b : Entry) : Bool := a.part == b.part && a.num == b.num

def startsAux (prev : Entry) : List Entry → Nat
  | [] => 0
  | b :: rest => (if sameRule prev b then 0 else 1) + startsAux b rest

/-- Number of rules: one for the first entry, plus one wherever the rule changes. -/
def ruleStarts : List Entry → Nat
  | [] => 0
  | a :: rest => 1 + startsAux a rest

def runAux (prev : Entry) : List Entry → Bool
  | [] => true
  | b :: rest => (!(sameRule prev b) || b.letter == prev.letter + 1) && runAux b rest

/-- Within a rule each letter follows the one before it. -/
def lettersRun : List Entry → Bool
  | [] => true
  | a :: rest => runAux a rest

/-! ## Counts, computed by Lean from the catalogue -/
''')
def th(name, doc, expr, val): o.append(f"/-- {doc} -/\ntheorem {name} : {expr} = {val} := by decide +kernel\n")
th('catalogue_size', 'Number of catalogued paragraphs.', 'catalogue.length', ST['N'])
th('count_rules_of_curling', 'Paragraphs in the Rules of Curling, R1 to R19.', 'countIf (fun e => e.part == 1) catalogue', ST['R'])
th('count_rules_of_competition', 'Paragraphs in the Rules of Competition, C1 to C10.', 'countIf (fun e => e.part == 2) catalogue', ST['C'])
th('count_standards_and_eligibility', 'Items under Minimum Standards and Eligibility.', 'countIf (fun e => e.part == 3) catalogue', ST['E'])
th('rule_count', 'Rules R1 to R19 and C1 to C10, plus the two closing sections.', 'ruleStarts catalogue', ST['rules'] + 2)
th('count_firm', 'Paragraphs that use "must" or "shall".', 'countIf (fun e => e.form == 1) catalogue', ST['firm'])
th('count_may', 'Paragraphs that use "may" or "can" and neither "must" nor "shall".', 'countIf (fun e => e.form == 2) catalogue', ST['may'])
th('count_plain', 'Paragraphs that use none of those words: plain statements of what is or what happens.', 'countIf (fun e => e.form == 0) catalogue', ST['plain'])
th('forms_partition', 'Every paragraph falls in exactly one of the three groups.', 'countIf (fun e => e.form == 0) catalogue + countIf (fun e => e.form == 1) catalogue + countIf (fun e => e.form == 2) catalogue', 'catalogue.length')
th('count_must', 'Paragraphs that use "must".', 'countIf (fun e => e.must) catalogue', ST['must'])
th('count_shall', 'Paragraphs that use "shall".', 'countIf (fun e => e.shall) catalogue', ST['shall'])
th('count_must_and_shall', 'Paragraphs that use both "must" and "shall".', 'countIf (fun e => e.must && e.shall) catalogue', ST['mustAndShall'])
th('count_will', 'Paragraphs that use "will".', 'countIf (fun e => e.will) catalogue', ST['will'])
th('count_should', 'Paragraphs that use "should".', 'countIf (fun e => e.should) catalogue', ST['should'])
th('count_prohibitions', 'Paragraphs that contain a prohibition.', 'countIf (fun e => e.neg) catalogue', ST['neg'])
for k, doc in [('removed', 'a stone removed from play'), ('replaced', 'stones replaced to where they were'), ('redelivered', 'a stone redelivered'), ('replayed', 'an end replayed'), ('forfeit', 'a forfeited game'), ('option', 'an option given to a team'), ('judgement', 'a call for judgement')]:
    th(f'count_{k}', f'Paragraphs that name {doc}.', f'countIf (fun e => e.{k}) catalogue', ST[k])
o.append('''/-- Within every rule the letters run in order with none skipped. -/
theorem letters_run_in_order : lettersRun catalogue = true := by decide +kernel

end Curling
''')
open(os.path.join(OUT, 'Catalogue.lean'), 'w', encoding='utf-8').write('\n'.join(o))

# =============================== Checks.lean ===============================
sub = lambda s: re.sub(r'\{((?:ST|len|UC|TOC|XR|LBS)[^{}]*)\}', lambda m: str(eval(m.group(1))), s)
c = sub('''import Curling.Catalogue

/-!
# Checks

Mechanical checks across the whole rulebook: cross-references resolve, the
contents page is right, metric and imperial figures agree, tables add up, and
the same thing is defined the same way wherever it appears.

Which kinds of check to run was a choice made by the author of this
formalization. Within each kind, every instance found is listed.
-/

namespace Curling

/-! ## 1. Cross-references

Every place one rule cites another, typed by hand from the text. `part`: 1
Rules of Curling, 2 Rules of Competition, 3 Eligibility. `letter` 0 means the
whole rule. A reference by letter expects a lettered paragraph. -/

structure XRef where
  page : Nat
  part : Nat
  num : Nat
  letter : Nat

def xrefs : List XRef := [
''') + ',\n'.join(f"  {{ page := {x[0]}, part := {x[2]}, num := {x[3]}, letter := {x[4]} }}" for x in XR) + sub('''
]

def XRef.resolves (x : XRef) : Bool :=
  catalogue.any (fun e => e.part == x.part && e.num == x.num && (x.letter == 0 || (e.letter == x.letter && !e.numbered)))

def dangling : List XRef := xrefs.filter (fun x => !x.resolves)

theorem xref_count : xrefs.length = {ST['xrefs']} := by decide +kernel

/-- One reference does not resolve. Eligibility item 6 (page 52) says the
senior championships are "regulated below in (h)". The Eligibility items are
numbered 1 to 9, not lettered, so there is no (h). The senior rule is item 7;
the eighth item is about wheelchair curling. -/
theorem dangling_count : dangling.length = 1
    ∧ dangling.all (fun x => x.page == 52 && x.part == 3 && x.letter == 8) = true := by decide +kernel

/-! ## 2. Contents page

For each rule listed in the contents: the page stated and the page the rule
starts on, found by script. -/

def contents : List (Nat × Nat) := [
''') + ', '.join(f"({t[1]}, {t[2]})" for t in TOC) + sub('''
]

/-- All {ST['toc']} contents entries give the right page. -/
theorem contents_pages_are_right :
    contents.length = {ST['toc']} ∧ contents.all (fun p => p.1 == p.2) = true := by decide +kernel

/-! ## 3. Metric and imperial figures

Every "metric (imperial)" length in the text, found by script: millimetres,
and the imperial figure in half inches. One inch is 25.4 mm exactly, so a half
inch is 12.7 mm. A pair agrees if the metric figure is the imperial one
rounded to the nearest millimetre. -/

structure Conversion where
  page : Nat
  mm : Nat
  halfInches : Nat

def conversions : List Conversion := [
''') + ',\n'.join(f"  -- {txt}\n  {{ page := {pg}, mm := {mm}, halfInches := {hi} }}" for pg, mm, hi, txt in UC) + sub('''
]

/-- Within half a millimetre: |10 × mm − 127 × half-inches| ≤ 5. -/
def Conversion.agrees (c : Conversion) : Bool :=
  Nat.ble (c.mm * 10) (c.halfInches * 127 + 5) && Nat.ble (c.halfInches * 127) (c.mm * 10 + 5)

def disagreeing : List Conversion := conversions.filter (fun c => !c.agrees)

theorem conversion_count : conversions.length = {ST['conv']} := by decide +kernel

/-- Two of the {ST['conv']} distinct pairs do not agree to the millimetre. The tee line
is "17.375 m (57 ft.)": 57 feet is 17.374 m. The maximum Last Stone Draw
distance is "1.996 m (6 ft. 6.5 in.)": 6 ft 6.5 in is 1.994 m. -/
theorem two_conversions_disagree :
    disagreeing.map (fun c => (c.mm, c.halfInches)) = {ST['badConv']} := by decide +kernel

/-- The stone weights: 19.96 kg (44 lbs) and 17.24 kg (38 lbs). One pound is
453.592 g. Both agree to the nearest 10 g. -/
def weights : List (Nat × Nat) := [(19960, 44), (17240, 38)]
theorem weights_agree :
    weights.all (fun w => Nat.ble (w.1 * 1000) (w.2 * 453592 + 5000) && Nat.ble (w.2 * 453592) (w.1 * 1000 + 5000)) = true := by
  decide +kernel

/-! ## 4. Figures that depend on each other (typed by hand) -/

/-- C8 (c) III: a Last Stone Draw stone not in the house is recorded as
1.854 m + 142 mm = 1.996 m. -/
theorem lsd_maximum_adds_up : 1854 + 142 = 1996 := by decide

/-- R2 (a) limits a stone's circumference to 914 mm. C8 (c) II sets the
official radius at 142 mm. A stone of radius 142 mm has a circumference of
about 892 mm, inside the limit (using 355/113, slightly more than pi). -/
theorem official_radius_fits_the_circumference_limit : 2 * 355 * 142 ≤ 914 * 113 := by decide

/-- The house is 3.658 m across (R1 (d)); the narrowest sheet allowed is
4.420 m (R1 (a)). The hack line is 3.658 m behind the tee line (R1 (b) IV),
which is 17.375 m from the middle; the shortest sheet allowed is 44.501 m. So
the house and the hack line fit on the smallest sheet. -/
theorem house_and_hack_fit_the_smallest_sheet :
    2 * 1829 ≤ 4420 ∧ 2 * (17375 + 3658) ≤ 44501 := by decide

/-- Mixed doubles, R17 (f) I: the four possible marks for Position A are
1.372, 1.981, 2.591 and 3.200 m in front of the house. The hog line is
6.401 m from the tee and the house edge 1.829 m, leaving 4.572 m. A stone is
at most 291 mm across. Every mark leaves the stone between the house and the
hog line. -/
def positionAMarks : List Nat := [1372, 1981, 2591, 3200]
theorem position_a_marks_are_in_the_free_guard_zone :
    positionAMarks.all (fun d => Nat.ble (d + 291) (6401 - 1829)) = true := by decide

/-! ## 5. Stones per end -/

/-- R3 (a): four players, two stones each. R2 (b): a set of eight stones. -/
theorem eight_stones : 4 * 2 = 8 := by decide

/-- R17 (d), mixed doubles: one player delivers the first and last stones, the
other the second, third and fourth. Five in all. -/
theorem five_stones_in_mixed_doubles : 2 + 3 = 5 := by decide

/-- R3 (f): a player delivers one stone and cannot deliver the second. Who
delivers how many, for each of the four positions. -/
def oneStoneMissed : List (List Nat) := [[1, 3, 2, 2], [3, 1, 2, 2], [2, 3, 1, 2], [2, 2, 3, 1]]
/-- R3 (g): a player can deliver neither stone. -/
def bothStonesMissed : List (List Nat) := [[0, 3, 3, 2], [3, 0, 3, 2], [3, 3, 0, 2], [2, 3, 3, 0]]

/-- In all eight cases the team still delivers eight stones and nobody delivers more than three. -/
theorem substitution_tables_add_up :
    (oneStoneMissed ++ bothStonesMissed).all (fun r => r.foldl (· + ·) 0 == 8 && r.all (fun n => Nat.ble n 3)) = true := by
  decide

/-! ## 6. Thinking time (C6)

C6 (a): thinking time per team. C6 (b): the time taken off for each end
counted as played when a team is late. Seconds. -/

structure Timing where
  thinking : Nat
  ends : Nat
  perEndReduction : Nat

/-- 10-end games, 8-end games, wheelchair, wheelchair mixed doubles, mixed doubles. -/
def timings : List Timing := [
  { thinking := 2280, ends := 10, perEndReduction := 225 },
  { thinking := 1800, ends := 8, perEndReduction := 225 },
  { thinking := 2280, ends := 8, perEndReduction := 285 },
  { thinking := 1560, ends := 8, perEndReduction := 195 },
  { thinking := 1320, ends := 8, perEndReduction := 165 } ]

/-- In four of the five formats the reduction per end is exactly the thinking
time divided by the number of ends. In 10-end games it is not: 38 minutes over
10 ends is 3:48 an end, and the reduction is 3:45, the 8-end figure. -/
theorem reduction_is_a_fair_share_except_in_ten_end_games :
    timings.map (fun t => decide (t.perEndReduction * t.ends = t.thinking)) = [false, true, true, true, true]
    ∧ 2280 - 225 * 10 = 30 := by decide

/-! ## 7. The Last Stone Draw table (C8 (d))

Round robin games considered, stones considered, and for each player the
minimum stones, minimum clockwise and minimum counter-clockwise. The row for
three games sets its turn requirement per team, so its last two figures are 0. -/

structure LsdRow where
  games : Nat
  stones : Nat
  perPlayer : Nat
  clockwise : Nat
  counter : Nat

def lsdTable : List LsdRow := [
  { games := 3, stones := 6, perPlayer := 1, clockwise := 0, counter := 0 },
  { games := 4, stones := 8, perPlayer := 2, clockwise := 1, counter := 1 },
  { games := 5, stones := 10, perPlayer := 2, clockwise := 1, counter := 1 },
  { games := 6, stones := 12, perPlayer := 2, clockwise := 1, counter := 1 },
  { games := 7, stones := 14, perPlayer := 3, clockwise := 1, counter := 1 },
  { games := 8, stones := 16, perPlayer := 3, clockwise := 1, counter := 1 },
  { games := 9, stones := 18, perPlayer := 4, clockwise := 2, counter := 2 },
  { games := 10, stones := 20, perPlayer := 4, clockwise := 2, counter := 2 },
  { games := 11, stones := 22, perPlayer := 4, clockwise := 2, counter := 2 },
  { games := 12, stones := 24, perPlayer := 5, clockwise := 2, counter := 2 },
  { games := 13, stones := 26, perPlayer := 6, clockwise := 3, counter := 3 } ]

/-- Every row is possible: two stones a game; four players can each reach the
minimum; each game supplies one clockwise and one counter-clockwise stone, and
that is enough for four players' minimums; and the turn minimums fit inside
the stone minimum. -/
theorem lsd_table_is_feasible :
    lsdTable.all (fun r => r.stones == 2 * r.games && Nat.ble (4 * r.perPlayer) r.stones
      && Nat.ble (4 * r.clockwise) r.games && Nat.ble (4 * r.counter) r.games
      && Nat.ble (r.clockwise + r.counter) r.perPlayer) = true := by decide

/-- With four games there is no slack at all: four players at two stones each
use all eight, so an alternate cannot deliver a counted stone without a
regular player falling short. -/
theorem no_slack_with_four_games :
    (lsdTable.filter (fun r => r.stones == 4 * r.perPlayer)).map (fun r => r.games) = [4] := by decide

/-! ## 8. One thing, two wordings -/

/-- R12 (b), and the glossary under "Point" and "Counter", count stones "in or
touching the house". The glossary under "Scoring" says "within the house". -/
def inOrTouchingUses : Nat := {ST['inOrTouching']}
def withinTheHouseUses : Nat := {ST['withinHouse']}
theorem scoring_is_worded_two_ways : 0 < inOrTouchingUses ∧ withinTheHouseUses = 1 := by decide

/-- R2 (i) allows measuring to see if a stone is "in the No-Tick Zone". The
phrase appears once. R7 describes a no-tick shot but defines no zone, and the
glossary has no entry for it. -/
def noTickZoneUses : Nat := {ST['noTickZone']}
def noTickGlossaryEntries : Nat := {ST['noTickZoneGloss']}
theorem no_tick_zone_is_used_but_not_defined : noTickZoneUses = 1 ∧ noTickGlossaryEntries = 0 := by decide

end Curling
''')
open(os.path.join(OUT, 'Checks.lean'), 'w', encoding='utf-8').write(c)
if __name__ == '__main__':
    print({k: v for k, v in ST.items()})
    print(TOC)
