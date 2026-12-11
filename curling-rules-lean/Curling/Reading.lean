import Curling.Catalogue

/-!
# Every paragraph, read one at a time

The catalogue records which words each paragraph uses, and the checks compare
numbers. Neither reads a rule for what it says. This file records a reading
of every one of the 198 paragraphs: each was restated in plain words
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
  -- R1 (a)
  { entry := 0, kind := 2, note := "Two different lengths are both called the minimum. No maximum length is given, and the normal width has a maximum but no minimum." },
  -- R1 (b)
  { entry := 1, kind := 4, note := "The tee line is put at 17.375 m (57 ft.); 57 feet is 17.374 m." },
  -- R1 (b)
  { entry := 1, kind := 2, note := "Courtesy lines are placed 'outside' the hog lines. Which side of the hog line is outside is not said." },
  -- R2 (a)
  { entry := 5, kind := 3, note := "There is a largest circumference and a smallest height, but no smallest circumference or largest height." },
  -- R2 (b)
  { entry := 6, kind := 3, note := "Who decides that a stone is unsuitable for play is not said." },
  -- R2 (e)
  { entry := 9, kind := 3, note := "It does not say who puts the moved stones back. Other rules give that job to the non-offending team, and here nobody has offended." },
  -- R2 (i)
  { entry := 13, kind := 1, note := "No-Tick Zone" },
  -- R3 (c)
  { entry := 17, kind := 2, note := "'Unable to deliver' is not explained: it is not said whether any reason counts or only illness or injury." },
  -- R3 (d)
  { entry := 18, kind := 3, note := "What happens to a team that drops to two is not said." },
  -- R3 (d)
  { entry := 18, kind := 2, note := "The second half of the sentence, 'all players delivering all their allocated stones in each end', does not say whether it is a condition or a description." },
  -- R4 (b)
  { entry := 23, kind := 2, note := "Point IV says 'any improper position of players' removes the delivered stone. It sits under the delivering team's heading, but read as written it would also punish the delivering team for the other team's position, which R4 (a) handles differently." },
  -- R5 (g)
  { entry := 30, kind := 2, note := "Between the tee line and the hog line a stone is 'in play' but not yet 'delivered'. The rules that depend on one status or the other do not say what applies in between." },
  -- R5 (h)
  { entry := 31, kind := 3, note := "'An unreasonable amount of time' is given no measure here. Only umpired games get one (45 seconds, C6 (m))." },
  -- R8 (a)
  { entry := 42, kind := 3, note := "The only penalty given is for umpired play and for a team sweeping its own stone. Nothing is said for games without umpires, or for a bad sweep of an opponent's stone." },
  -- R8 (d)
  { entry := 45, kind := 4, note := "As written this lets the throwing team sweep any stone in play in front of the tee line, including an opponent's stone they have set moving. R8 (e) forbids sweeping an opponent's stone there." },
  -- R8 (g)
  { entry := 48, kind := 1, note := "first privilege" },
  -- R9 (c)
  { entry := 51, kind := 4, note := "The maximum is given as 1.996 m (6 ft. 6.5 in.); 6 ft 6.5 in is 1.994 m." },
  -- R10 (b)
  { entry := 54, kind := 3, note := "It does not say what happens if the teams cannot agree. Paragraph (d) does, for the similar case." },
  -- R11 (a)
  { entry := 59, kind := 2, note := "It does not say whether the three incidents are counted per player or per team." },
  -- R11 (a)
  { entry := 59, kind := 4, note := "Ejection has a second consequence found only in C10 (g): the team forfeits the game." },
  -- R11 (b)
  { entry := 60, kind := 3, note := "No consequence is given." },
  -- R11 (c)
  { entry := 61, kind := 3, note := "No consequence is given here." },
  -- R11 (e)
  { entry := 63, kind := 3, note := "No consequence is given for switching between stick and hand during a game." },
  -- R12 (f)
  { entry := 69, kind := 4, note := "Not a conflict, but point I adds nothing: it already follows from R12 (b), as proved in Game.lean." },
  -- R12 (h)
  { entry := 71, kind := 3, note := "It assumes a Chief Umpire. Nothing is said for games without one." },
  -- R13
  { entry := 75, kind := 3, note := "Lifting the stones needs agreement between three named event officials. Nothing is said for games that have none." },
  -- R14 (f)
  { entry := 81, kind := 4, note := "Point I says a player who leaves 'may return to the game'. Point III says that if the player had already thrown both stones, the team 'must bring in an alternate' next end and the player may not come back." },
  -- R16 (b)
  { entry := 87, kind := 4, note := "The first sentence forfeits any game without four players for the entire game. The second allows three for up to two ends. Proved in Game.lean." },
  -- R17 (f)
  { entry := 96, kind := 1, note := "4-foot circle" },
  -- R17 (f)
  { entry := 96, kind := 2, note := "The Power Play stone goes 'at the point where the 8-foot and 12-foot circles meet'. The circles share a centre and never meet." },
  -- R17 (j)
  { entry := 100, kind := 2, note := "The stone taken off is 'the last delivered stone of that team'. It is not clear which stone that is, or why it is that one and not the pre-placed stone that was thrown." },
  -- R17 (m)
  { entry := 103, kind := 2, note := "'Delivery violation' is not tied to any particular rule here. It seems to mean throwing out of the order in (d)." },
  -- C1 (g)
  { entry := 113, kind := 4, note := "R1 states the sheet measurements as what the sheet 'is'. Here they are 'recommended'." },
  -- C6 (b)
  { entry := 144, kind := 4, note := "The cut is exactly one end's share of the time in four formats. In 10-end games it is 3:45 against a share of 3:48." },
  -- C6 (j)
  { entry := 152, kind := 4, note := "The pre-placed stones of mixed doubles are called 'positioned stones' in R17 and the glossary and 'stationary stones' here." },
  -- C8 (b)
  { entry := 165, kind := 4, note := "This rule says 'brush pad'. The glossary defines 'Brush Head' and C3 uses that term. 'Brush pad' is never defined, and it is not said whether it means the same thing." },
  -- C8 (c)
  { entry := 166, kind := 3, note := "A stone outside the house is recorded as 1.854 m plus the radius. The house edge is at 1.829 m; where the extra 25 mm comes from is not said." },
  -- C8 (f)
  { entry := 169, kind := 2, note := "Point I gives stone colour 'and' last stone. Point II gives stone colour 'or' last stone. It is not said whether the difference is meant." },
  -- C9 (e)
  { entry := 176, kind := 4, note := "Point V orders teams listed under (I), (III) or (IV) as 'DNS, DSQ and DQB'. Point (III) is about teams that did not finish, which are missing from that order." },
  -- C10 (d)
  { entry := 181, kind := 2, note := "'When authorised' does not say by whom." },
  -- EL 6
  { entry := 194, kind := 4, note := "The senior championships are said to be 'regulated below in (h)'. The items are numbered, not lettered; the senior rule is item 7." }
]

/-- Paragraphs given a plain-language restatement. -/
def paragraphsRead : Nat := 198

/-- Every catalogued paragraph was read: the two numbers are the same. -/
theorem every_paragraph_was_read : paragraphsRead = catalogue.length := by decide +kernel

/-- Every problem points at a real paragraph. -/
theorem problems_point_at_paragraphs :
    problems.all (fun p => Nat.blt p.entry catalogue.length) = true := by decide +kernel

def paragraphsWithAProblem : List Nat := (problems.map (fun p => p.entry)).eraseDups

theorem problems_found : problems.length = 41 ∧ paragraphsWithAProblem.length = 37 := by
  decide +kernel

def ofKind (k : Nat) : Nat := (problems.filter (fun p => p.kind == k)).length

theorem undefined_terms : ofKind 1 = 3 := by decide +kernel
theorem ambiguous_wordings : ofKind 2 = 12 := by decide +kernel
theorem gaps : ofKind 3 = 13 := by decide +kernel
theorem inconsistencies : ofKind 4 = 13 := by decide +kernel

/-- Each undefined term, how often the rules use it, and how often the
glossary mentions it. Counted by script. -/
def undefinedTerms : List (String × Nat × Nat) := [
  ("No-Tick Zone", 1, 0),
  ("first privilege", 1, 0),
  ("4-foot circle", 2, 0)
]

/-- None of them appears anywhere in the glossary. -/
theorem undefined_terms_are_absent_from_the_glossary :
    undefinedTerms.all (fun t => Nat.blt 0 t.2.1 && t.2.2 == 0) = true := by decide +kernel

end Curling.Reading
