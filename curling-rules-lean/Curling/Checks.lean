import Curling.Catalogue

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
  { page := 7, part := 1, num := 3, letter := 3 },
  { page := 8, part := 1, num := 3, letter := 6 },
  { page := 8, part := 1, num := 3, letter := 7 },
  { page := 13, part := 1, num := 6, letter := 2 },
  { page := 14, part := 1, num := 8, letter := 2 },
  { page := 14, part := 1, num := 8, letter := 7 },
  { page := 22, part := 1, num := 14, letter := 2 },
  { page := 22, part := 1, num := 14, letter := 4 },
  { page := 24, part := 1, num := 14, letter := 0 },
  { page := 24, part := 1, num := 14, letter := 6 },
  { page := 24, part := 1, num := 17, letter := 0 },
  { page := 24, part := 1, num := 17, letter := 12 },
  { page := 24, part := 1, num := 3, letter := 6 },
  { page := 24, part := 1, num := 3, letter := 7 },
  { page := 34, part := 1, num := 4, letter := 0 },
  { page := 35, part := 2, num := 3, letter := 7 },
  { page := 38, part := 1, num := 12, letter := 11 },
  { page := 39, part := 2, num := 6, letter := 10 },
  { page := 46, part := 2, num := 9, letter := 2 },
  { page := 46, part := 2, num := 9, letter := 6 },
  { page := 47, part := 2, num := 9, letter := 2 },
  { page := 47, part := 2, num := 9, letter := 3 },
  { page := 47, part := 2, num := 9, letter := 4 },
  { page := 47, part := 2, num := 9, letter := 3 },
  { page := 48, part := 2, num := 9, letter := 0 },
  { page := 49, part := 2, num := 9, letter := 6 },
  { page := 52, part := 3, num := 2, letter := 8 }
]

def XRef.resolves (x : XRef) : Bool :=
  catalogue.any (fun e => e.part == x.part && e.num == x.num && (x.letter == 0 || (e.letter == x.letter && !e.numbered)))

def dangling : List XRef := xrefs.filter (fun x => !x.resolves)

theorem xref_count : xrefs.length = 27 := by decide +kernel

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
(4, 4), (6, 6), (7, 7), (9, 9), (10, 10), (12, 12), (12, 12), (13, 13), (14, 14), (16, 16), (17, 17), (18, 18), (22, 22), (22, 22), (24, 24), (24, 24), (25, 25), (31, 31), (31, 31), (32, 32), (33, 33), (35, 35), (36, 36), (37, 37), (37, 37), (40, 40), (42, 42), (46, 46), (50, 50)
]

/-- All 29 contents entries give the right page. -/
theorem contents_pages_are_right :
    contents.length = 29 ∧ contents.all (fun p => p.1 == p.2) = true := by decide +kernel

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
  -- 45.720 metres (minimum 150 feet)
  { page := 4, mm := 45720, halfInches := 3600 },
  -- 4.750 m (15 ft. 7 inches)
  { page := 4, mm := 4750, halfInches := 374 },
  -- 44.501 m (146 ft.)
  { page := 4, mm := 44501, halfInches := 3504 },
  -- 4.420 m (14 ft. 6 in.)
  { page := 4, mm := 4420, halfInches := 348 },
  -- 13 mm (1/2 in.)
  { page := 4, mm := 13, halfInches := 1 },
  -- 17.375 m (57 ft.)
  { page := 4, mm := 17375, halfInches := 1368 },
  -- 1.829 m (6 ft.)
  { page := 4, mm := 1829, halfInches := 144 },
  -- 102 mm (4 in.)
  { page := 4, mm := 102, halfInches := 8 },
  -- 6.401 m (21 ft.)
  { page := 4, mm := 6401, halfInches := 504 },
  -- 3.658 m (12 ft.)
  { page := 4, mm := 3658, halfInches := 288 },
  -- 457 mm (1 ft. 6 in.)
  { page := 4, mm := 457, halfInches := 36 },
  -- 152 mm (6 in.)
  { page := 4, mm := 152, halfInches := 12 },
  -- 1.219 m (4 ft.)
  { page := 4, mm := 1219, halfInches := 96 },
  -- 610 mm (2 ft.)
  { page := 6, mm := 610, halfInches := 48 },
  -- 76 mm (3 in.)
  { page := 6, mm := 76, halfInches := 6 },
  -- 203 mm (8 in.)
  { page := 6, mm := 203, halfInches := 16 },
  -- 38 mm (1.5 in.)
  { page := 6, mm := 38, halfInches := 3 },
  -- 914 mm (36 in.)
  { page := 6, mm := 914, halfInches := 72 },
  -- 114 mm (4.5 in.)
  { page := 6, mm := 114, halfInches := 9 },
  -- 1.996 m (6 ft. 6.5 in.)
  { page := 15, mm := 1996, halfInches := 157 },
  -- 4’6” (1,372 m)
  { page := 26, mm := 1372, halfInches := 108 },
  -- 6’6” (1,981 m)
  { page := 26, mm := 1981, halfInches := 156 },
  -- 8’6” (2,591 m)
  { page := 26, mm := 2591, halfInches := 204 },
  -- 10’6” (3,200 m)
  { page := 26, mm := 3200, halfInches := 252 }
]

/-- Within half a millimetre: |10 × mm − 127 × half-inches| ≤ 5. -/
def Conversion.agrees (c : Conversion) : Bool :=
  Nat.ble (c.mm * 10) (c.halfInches * 127 + 5) && Nat.ble (c.halfInches * 127) (c.mm * 10 + 5)

def disagreeing : List Conversion := conversions.filter (fun c => !c.agrees)

theorem conversion_count : conversions.length = 24 := by decide +kernel

/-- Two of the 24 distinct pairs do not agree to the millimetre. The tee line
is "17.375 m (57 ft.)": 57 feet is 17.374 m. The maximum Last Stone Draw
distance is "1.996 m (6 ft. 6.5 in.)": 6 ft 6.5 in is 1.994 m. -/
theorem two_conversions_disagree :
    disagreeing.map (fun c => (c.mm, c.halfInches)) = [(17375, 1368), (1996, 157)] := by decide +kernel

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
def inOrTouchingUses : Nat := 3
def withinTheHouseUses : Nat := 1
theorem scoring_is_worded_two_ways : 0 < inOrTouchingUses ∧ withinTheHouseUses = 1 := by decide

/-- R2 (i) allows measuring to see if a stone is "in the No-Tick Zone". The
phrase appears once. R7 describes a no-tick shot but defines no zone, and the
glossary has no entry for it. -/
def noTickZoneUses : Nat := 1
def noTickGlossaryEntries : Nat := 0
theorem no_tick_zone_is_used_but_not_defined : noTickZoneUses = 1 ∧ noTickGlossaryEntries = 0 := by decide

end Curling
