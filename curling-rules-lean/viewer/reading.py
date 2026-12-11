# Generates Curling/Reading.lean from analysis.py: the paragraph-by-paragraph reading.
# Run:  python reading.py
import os, sys, io, re, contextlib
HERE = os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0, HERE)
with contextlib.redirect_stdout(io.StringIO()):
    import cr_lean as G
from analysis import ANALYSIS
ENT = G.ENT
KIND = dict(undefined=1, ambiguous=2, gap=3, inconsistent=4)
flat = lambda ps: re.sub(r'\s+', ' ', ' '.join(ps))
gloss, body = flat(G.PAGES[57:]), flat(G.PAGES[3:52])
PROB, TERMS = [], []
for i, e in enumerate(ENT):
    plain, issues = ANALYSIS[e['ref']]
    e['plain'], e['issues'] = plain, issues
    for kind, note in issues:
        PROB.append((i, e, kind, note))
        if kind == 'undefined':
            TERMS.append((note, len(re.findall(re.escape(note), body, re.I)), len(re.findall(re.escape(note), gloss, re.I))))
ST = dict(read=len(ENT), withProblem=sum(1 for e in ENT if e['issues']), problems=len(PROB),
          **{k: sum(1 for p in PROB if p[2] == k) for k in KIND}, terms=TERMS)
esc = lambda q: q.replace('\\', '\\\\').replace('"', '\\"')
o = f'''import Curling.Catalogue

/-!
# Every paragraph, read one at a time

The catalogue records which words each paragraph uses, and the checks compare
numbers. Neither reads a rule for what it says. This file records a reading
of every one of the {ST['read']} paragraphs: each was restated in plain words
(viewer/analysis.py) and any problem in it written down. The problems are
listed here by paragraph.

Kinds: 1 a term the rule relies on that the rulebook never defines; 2 wording
that can fairly be read two ways; 3 a situation or consequence left out;
4 two places in the rulebook that do not agree.

The reading was done by hand (by Claude). Lean checks the bookkeeping: that
every paragraph has an entry, and the counts. It cannot check the reading.
Rules that leave something to judgement on purpose are not listed.
-/

namespace Curling.Reading
open Curling

structure Problem where
  /-- Position of the paragraph in the catalogue, counting from 0. -/
  entry : Nat
  kind : Nat
  note : String

def problems : List Problem := [
''' + ',\n'.join(f'  -- {e["ref"]}\n  {{ entry := {i}, kind := {KIND[k]}, note := "{esc(n)}" }}' for i, e, k, n in PROB) + f'''
]

/-- Paragraphs given a plain-language restatement. -/
def paragraphsRead : Nat := {ST['read']}

/-- Every catalogued paragraph was read: the two numbers are the same. -/
theorem every_paragraph_was_read : paragraphsRead = catalogue.length := by decide +kernel

/-- Every problem points at a real paragraph. -/
theorem problems_point_at_paragraphs :
    problems.all (fun p => Nat.blt p.entry catalogue.length) = true := by decide +kernel

def paragraphsWithAProblem : List Nat := (problems.map (fun p => p.entry)).eraseDups

theorem problems_found : problems.length = {ST['problems']} ∧ paragraphsWithAProblem.length = {ST['withProblem']} := by
  decide +kernel

def ofKind (k : Nat) : Nat := (problems.filter (fun p => p.kind == k)).length

theorem undefined_terms : ofKind 1 = {ST['undefined']} := by decide +kernel
theorem ambiguous_wordings : ofKind 2 = {ST['ambiguous']} := by decide +kernel
theorem gaps : ofKind 3 = {ST['gap']} := by decide +kernel
theorem inconsistencies : ofKind 4 = {ST['inconsistent']} := by decide +kernel

/-- Each undefined term, how often the rules use it, and how often the
glossary mentions it. Counted by script. -/
def undefinedTerms : List (String × Nat × Nat) := [
''' + ',\n'.join(f'  ("{esc(t)}", {a}, {b})' for t, a, b in TERMS) + f'''
]

/-- None of them appears anywhere in the glossary. -/
theorem undefined_terms_are_absent_from_the_glossary :
    undefinedTerms.all (fun t => Nat.blt 0 t.2.1 && t.2.2 == 0) = true := by decide +kernel

end Curling.Reading
'''
open(os.path.join(HERE, '..', 'Curling', 'Reading.lean'), 'w', encoding='utf-8').write(o)
if __name__ == '__main__': print(ST)
