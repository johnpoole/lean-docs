"""Generates SecOC/Reading.lean from analysis.py: the unit-by-unit reading.
Run:  python -I reading.py

Records, for every one of the 68 units, that it was restated (the restatement
text lives in analysis.py), and lists every problem found. Also records the
terms the article uses but never defines, each with its outside source.
"""
import os, io, contextlib, json, re
HERE = os.path.dirname(os.path.abspath(__file__)); import sys; sys.path.insert(0, HERE)
with contextlib.redirect_stdout(io.StringIO()):
    import build as B
from analysis import ANALYSIS, TERMS
ENT = B.ENT
TEXT = open(os.path.join(HERE, 'secoc-text.txt'), encoding='utf-8').read().lower()
KIND = dict(undefined=1, ambiguous=2, gap=3, inconsistent=4)

# attach restatements and issues
missing = [e['n'] for e in ENT if e['n'] not in ANALYSIS or not ANALYSIS[e['n']][0].strip()]
assert not missing, f"units with no restatement: {missing}"
PROB = []
for e in ENT:
    plain, issues = ANALYSIS[e['n']]
    e['plain'], e['issues'] = plain, issues
    for kind, note in issues:
        PROB.append((e['n'] - 1, e, kind, note))

# every undefined term really appears in the article text, with its outside source
TERMROWS = []
for term, src, cited in TERMS:
    appears = term.split(' (')[0].lower() in TEXT
    TERMROWS.append((term, src, cited, appears))

ST = dict(read=len(ENT), withProblem=sum(1 for e in ENT if e['issues']), problems=len(PROB),
          **{k: sum(1 for p in PROB if p[2] == k) for k in KIND},
          terms=len(TERMS), termsCited=sum(1 for _, _, c, _ in TERMROWS if c))
esc = lambda q: q.replace('\\', '\\\\').replace('"', '\\"')

o = f'''import SecOC.Catalogue

/-!
# Every unit, read one at a time

The catalogue records what each unit is; the checks compare the article's
numbers. Neither reads a unit for what it says. This file records a reading of
all {ST['read']} units: each was restated in plain, equivalent words
(viewer/analysis.py) and any problem in it written down. The problems are
listed here by unit.

Kinds: 1 a term the unit relies on that nothing defines; 2 wording that reads
two ways or a transcription slip; 3 a value or condition left out, or marked
unknown by the article itself; 4 two places in the article that disagree.

The reading was done by hand (by Claude). Lean checks the bookkeeping: that
every unit has an entry, and the counts. It cannot check the reading. A
different reader could find more or fewer problems.
-/

namespace SecOC.Reading
open SecOC

structure Problem where
  /-- Position of the unit in the catalogue, counting from 0. -/
  entry : Nat
  kind : Nat
  note : String

def problems : List Problem := [
''' + ',\n'.join(f'  -- {e["ref"]}\n  {{ entry := {i}, kind := {KIND[k]}, note := "{esc(n)}" }}' for i, e, k, n in PROB) + f'''
]

/-- Units given a plain-language restatement. -/
def unitsRead : Nat := {ST['read']}

/-- Every catalogued unit was read: the two numbers are the same. -/
theorem every_unit_was_read : unitsRead = catalogue.length := by decide +kernel

/-- Every problem points at a real unit. -/
theorem problems_point_at_units :
    problems.all (fun p => Nat.blt p.entry catalogue.length) = true := by decide +kernel

def unitsWithAProblem : List Nat := (problems.map (fun p => p.entry)).eraseDups

/-- {ST['problems']} problems were found, across {ST['withProblem']} units. -/
theorem problems_found :
    problems.length = {ST['problems']} ∧ unitsWithAProblem.length = {ST['withProblem']} := by
  decide +kernel

def ofKind (k : Nat) : Nat := (problems.filter (fun p => p.kind == k)).length

theorem undefined_terms_count : ofKind 1 = {ST['undefined']} := by decide +kernel
theorem ambiguous_wordings : ofKind 2 = {ST['ambiguous']} := by decide +kernel
theorem gaps : ofKind 3 = {ST['gap']} := by decide +kernel
theorem inconsistencies : ofKind 4 = {ST['inconsistent']} := by decide +kernel

/-! ## Terms the article uses but never defines

The article has no glossary. Each term below is used in the body and defined by
an outside source; `cited` is whether the article itself names that source. -/

structure Term where
  name : String
  source : String
  /-- The article names the outside source. -/
  cited : Bool
  /-- The term appears in the article body (checked by script). -/
  appears : Bool

def undefinedTerms : List Term := [
''' + ',\n'.join(f'  {{ name := "{esc(t)}", source := "{esc(s)}", cited := {"true" if c else "false"}, appears := {"true" if a else "false"} }}' for t, s, c, a in TERMROWS) + f'''
]

/-- Every term recorded appears in the article and has a named outside source. -/
theorem every_undefined_term_has_an_outside_source :
    undefinedTerms.all (fun t => t.appears && t.source.length != 0) = true := by decide +kernel

/-- Of {ST['terms']} undefined terms, {ST['termsCited']} have their outside source named in the article. -/
theorem undefined_terms_outside_source :
    undefinedTerms.length = {ST['terms']}
      ∧ (undefinedTerms.filter (fun t => t.cited)).length = {ST['termsCited']} := by decide +kernel

end SecOC.Reading
'''
open(os.path.join(HERE, '..', 'SecOC', 'Reading.lean'), 'w', encoding='utf-8').write(o)
if __name__ == '__main__':
    print(ST)
    bad = [r for r in TERMROWS if not r[3]]
    if bad: print('TERMS not found in text:', bad)
