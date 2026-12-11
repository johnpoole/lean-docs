/-!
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

def catalogue : List Entry := [
  -- R1 (a)
  { part := 1, num := 1, letter := 1, numbered := false, page := 4,
    quote := "The length of the ice sheet from the inside edges of the back boards",
    form := 2, must := false, shall := false, may := true, will := true, should := false, neg := true,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- R1 (b)
  { part := 1, num := 1, letter := 2, numbered := false, page := 4,
    quote := "At each end of the sheet there are clearly visible parallel lines in the",
    form := 0, must := false, shall := false, may := false, will := false, should := false, neg := false,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- R1 (c)
  { part := 1, num := 1, letter := 3, numbered := false, page := 6,
    quote := "For wheelchair events, at each end of the sheet, 2 thin (i.e. – wool)",
    form := 0, must := false, shall := false, may := false, will := false, should := false, neg := false,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- R1 (d)
  { part := 1, num := 1, letter := 4, numbered := false, page := 6,
    quote := "A centre hole (tee) is placed at the intersection of each tee line and",
    form := 0, must := false, shall := false, may := false, will := false, should := false, neg := false,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- R1 (e)
  { part := 1, num := 1, letter := 5, numbered := false, page := 6,
    quote := "Two hacks are placed on the hack line, on opposite sides of the centre",
    form := 1, must := false, shall := true, may := false, will := false, should := false, neg := true,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- R2 (a)
  { part := 1, num := 2, letter := 1, numbered := false, page := 6,
    quote := "A curling stone is of circular shape, having a circumference no greater than 914",
    form := 0, must := false, shall := false, may := false, will := false, should := false, neg := false,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- R2 (b)
  { part := 1, num := 2, letter := 2, numbered := false, page := 6,
    quote := "Each team uses a set of eight stones having the same handle colour and",
    form := 0, must := false, shall := false, may := false, will := false, should := false, neg := true,
    removed := false, replaced := false, redelivered := true, replayed := false, forfeit := false, option := false, judgement := false },
  -- R2 (c)
  { part := 1, num := 2, letter := 3, numbered := false, page := 6,
    quote := "If a stone is broken in play, the teams use the “Spirit of Curling”",
    form := 2, must := false, shall := false, may := false, will := true, should := true, neg := true,
    removed := false, replaced := false, redelivered := false, replayed := true, forfeit := false, option := false, judgement := false },
  -- R2 (d)
  { part := 1, num := 2, letter := 4, numbered := false, page := 7,
    quote := "If a stone rolls over while in motion, or comes to rest on its",
    form := 0, must := false, shall := false, may := false, will := false, should := false, neg := false,
    removed := true, replaced := false, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- R2 (e)
  { part := 1, num := 2, letter := 5, numbered := false, page := 7,
    quote := "Should a handle completely separate from a stone during delivery, the delivering player has",
    form := 0, must := false, shall := false, may := false, will := false, should := true, neg := false,
    removed := false, replaced := true, redelivered := true, replayed := false, forfeit := false, option := true, judgement := false },
  -- R2 (f)
  { part := 1, num := 2, letter := 6, numbered := false, page := 7,
    quote := "A stone that does not come to rest completely beyond the inside edge of",
    form := 0, must := false, shall := false, may := false, will := false, should := false, neg := false,
    removed := true, replaced := false, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- R2 (g)
  { part := 1, num := 2, letter := 7, numbered := false, page := 7,
    quote := "A stone that completely crosses the outside edge of the back line at the",
    form := 0, must := false, shall := false, may := false, will := false, should := false, neg := false,
    removed := true, replaced := false, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- R2 (h)
  { part := 1, num := 2, letter := 8, numbered := false, page := 7,
    quote := "A stone that touches a divider or a side line is removed from play",
    form := 0, must := false, shall := false, may := false, will := false, should := false, neg := false,
    removed := true, replaced := false, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- R2 (i)
  { part := 1, num := 2, letter := 9, numbered := false, page := 7,
    quote := "A stone may be measured only visually until the last stone of the end",
    form := 2, must := false, shall := false, may := true, will := false, should := false, neg := false,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- R2 (j)
  { part := 1, num := 2, letter := 10, numbered := false, page := 7,
    quote := "Teams are not to make alterations to, nor place any object on or over,",
    form := 0, must := false, shall := false, may := false, will := false, should := false, neg := true,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- R3 (a)
  { part := 1, num := 3, letter := 1, numbered := false, page := 7,
    quote := "A team is composed of four players. A team may also include a fifth",
    form := 2, must := false, shall := false, may := true, will := false, should := false, neg := false,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- R3 (b)
  { part := 1, num := 3, letter := 2, numbered := false, page := 7,
    quote := "A team declares its delivery rotation, and the skip and vice-skip functions, prior to",
    form := 0, must := false, shall := false, may := false, will := true, should := false, neg := false,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := true, option := false, judgement := false },
  -- R3 (c)
  { part := 1, num := 3, letter := 3, numbered := false, page := 8,
    quote := "Where a player is unable to deliver one or both of their allocated stones",
    form := 1, must := true, shall := false, may := true, will := true, should := false, neg := true,
    removed := false, replaced := true, redelivered := false, replayed := false, forfeit := true, option := false, judgement := false },
  -- R3 (d)
  { part := 1, num := 3, letter := 4, numbered := false, page := 8,
    quote := "A team may not play with fewer than three players, all players delivering all",
    form := 2, must := false, shall := false, may := true, will := false, should := false, neg := true,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- R3 (e)
  { part := 1, num := 3, letter := 5, numbered := false, page := 8,
    quote := "In competitions where alternates are allowed, only one alternate can be registered and used",
    form := 2, must := false, shall := false, may := false, will := true, should := false, neg := false,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := true, option := false, judgement := false },
  -- R3 (f)
  { part := 1, num := 3, letter := 6, numbered := false, page := 8,
    quote := "If a player delivers the first allocated stone of an end and is unable",
    form := 0, must := false, shall := false, may := false, will := false, should := false, neg := true,
    removed := false, replaced := true, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- R3 (g)
  { part := 1, num := 3, letter := 7, numbered := false, page := 9,
    quote := "If a player whose turn it is to deliver is unable to deliver both",
    form := 0, must := false, shall := false, may := false, will := false, should := false, neg := true,
    removed := false, replaced := true, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- R4 (a)
  { part := 1, num := 4, letter := 1, numbered := false, page := 9,
    quote := "Non-Delivering Team: I. During the process of delivery, the players take stationary positions along",
    form := 1, must := true, shall := false, may := true, will := false, should := false, neg := true,
    removed := false, replaced := true, redelivered := true, replayed := false, forfeit := false, option := true, judgement := false },
  -- R4 (b)
  { part := 1, num := 4, letter := 2, numbered := false, page := 10,
    quote := "Delivering Team: I. The skip, or the vice-skip when it is the skip's turn",
    form := 1, must := false, shall := true, may := false, will := true, should := false, neg := true,
    removed := true, replaced := true, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- R5 (a)
  { part := 1, num := 5, letter := 1, numbered := false, page := 10,
    quote := "Unless predetermined or decided by the Last Stone Draw (LSD), the teams opposing each",
    form := 1, must := false, shall := true, may := false, will := false, should := false, neg := false,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- R5 (b)
  { part := 1, num := 5, letter := 2, numbered := false, page := 10,
    quote := "Unless predetermined, the team playing the first stone of the first end has the",
    form := 0, must := false, shall := false, may := false, will := false, should := false, neg := false,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := false, option := true, judgement := false },
  -- R5 (c)
  { part := 1, num := 5, letter := 3, numbered := false, page := 10,
    quote := "Right-handed deliveries are delivered from the hack on the left of the centre line",
    form := 0, must := false, shall := false, may := false, will := false, should := false, neg := false,
    removed := true, replaced := true, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- R5 (d)
  { part := 1, num := 5, letter := 4, numbered := false, page := 10,
    quote := "The curling stone must be delivered using the handle of the stone. Touching the",
    form := 1, must := true, shall := false, may := false, will := false, should := false, neg := true,
    removed := true, replaced := false, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- R5 (e)
  { part := 1, num := 5, letter := 5, numbered := false, page := 11,
    quote := "A stone must be clearly released from the hand before it reaches the hog",
    form := 1, must := true, shall := false, may := false, will := false, should := false, neg := false,
    removed := true, replaced := false, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- R5 (f)
  { part := 1, num := 5, letter := 6, numbered := false, page := 11,
    quote := "If a hog line violation stone is not immediately removed and strikes another stone,",
    form := 1, must := true, shall := false, may := false, will := false, should := false, neg := true,
    removed := true, replaced := true, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- R5 (g)
  { part := 1, num := 5, letter := 7, numbered := false, page := 11,
    quote := "A stone is in play when it reaches the tee line (hog line for",
    form := 2, must := false, shall := false, may := true, will := false, should := false, neg := false,
    removed := false, replaced := false, redelivered := true, replayed := false, forfeit := false, option := false, judgement := false },
  -- R5 (h)
  { part := 1, num := 5, letter := 8, numbered := false, page := 11,
    quote := "All players must be ready to deliver their stones when their turns come, and",
    form := 1, must := true, shall := false, may := false, will := false, should := false, neg := false,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- R5 (i)
  { part := 1, num := 5, letter := 9, numbered := false, page := 11,
    quote := "If a player delivers a stone belonging to the opposing team, that stone is",
    form := 0, must := false, shall := false, may := false, will := false, should := false, neg := false,
    removed := false, replaced := true, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- R5 (j)
  { part := 1, num := 5, letter := 10, numbered := false, page := 11,
    quote := "If a player delivers a stone out of proper rotation, the end continues as",
    form := 2, must := false, shall := false, may := false, will := false, should := false, neg := true,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- R5 (k)
  { part := 1, num := 5, letter := 11, numbered := false, page := 11,
    quote := "If a player inadvertently delivers too many stones in one end, the end continues",
    form := 1, must := false, shall := true, may := false, will := true, should := false, neg := false,
    removed := true, replaced := true, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- R5 (l)
  { part := 1, num := 5, letter := 12, numbered := false, page := 12,
    quote := "If a team delivers two stones in succession in the same end: I. the",
    form := 0, must := false, shall := false, may := false, will := false, should := true, neg := false,
    removed := true, replaced := true, redelivered := true, replayed := true, forfeit := false, option := false, judgement := false },
  -- R5 (m)
  { part := 1, num := 5, letter := 13, numbered := false, page := 12,
    quote := "If the wrong team delivers the first stone of an end: I. if the",
    form := 1, must := false, shall := true, may := false, will := false, should := false, neg := false,
    removed := false, replaced := false, redelivered := false, replayed := true, forfeit := false, option := false, judgement := false },
  -- R6 (a)
  { part := 1, num := 6, letter := 1, numbered := false, page := 12,
    quote := "A stone that comes to rest between the tee line and the hog line",
    form := 0, must := false, shall := false, may := false, will := false, should := false, neg := false,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- R6 (b)
  { part := 1, num := 6, letter := 2, numbered := false, page := 12,
    quote := "If, prior to the delivery of the sixth stone of an end, a delivered",
    form := 0, must := false, shall := false, may := false, will := false, should := false, neg := false,
    removed := true, replaced := true, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- R7 (a)
  { part := 1, num := 7, letter := 1, numbered := false, page := 12,
    quote := "If, prior to the delivery of the sixth stone of an end, a delivered",
    form := 0, must := false, shall := false, may := false, will := false, should := false, neg := false,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := false, option := true, judgement := false },
  -- R7 (b)
  { part := 1, num := 7, letter := 2, numbered := false, page := 13,
    quote := "If the stone is moved from the centre line to an out-of-play position, then",
    form := 0, must := false, shall := false, may := false, will := false, should := false, neg := false,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- R7 (c)
  { part := 1, num := 7, letter := 3, numbered := false, page := 13,
    quote := "This rule does not apply for Wheelchair Curling or for Mixed Doubles competitions.",
    form := 0, must := false, shall := false, may := false, will := false, should := false, neg := false,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- R8 (a)
  { part := 1, num := 8, letter := 1, numbered := false, page := 13,
    quote := "Sweeping can be in any direction (it need not cover the entire width of",
    form := 1, must := true, shall := false, may := false, will := true, should := false, neg := true,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := false, option := true, judgement := false },
  -- R8 (b)
  { part := 1, num := 8, letter := 2, numbered := false, page := 13,
    quote := "A stationary stone must be set in motion before it can be swept. A",
    form := 1, must := true, shall := false, may := true, will := false, should := false, neg := false,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- R8 (c)
  { part := 1, num := 8, letter := 3, numbered := false, page := 13,
    quote := "All players may clean the playing surface prior to the delivery of the next",
    form := 2, must := false, shall := false, may := true, will := false, should := false, neg := false,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- R8 (d)
  { part := 1, num := 8, letter := 4, numbered := false, page := 13,
    quote := "A stone in play may be swept by any one or more of the",
    form := 2, must := false, shall := false, may := true, will := false, should := false, neg := false,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- R8 (e)
  { part := 1, num := 8, letter := 5, numbered := false, page := 14,
    quote := "No player may ever sweep an opponent's stone except behind the tee line at",
    form := 2, must := false, shall := false, may := true, will := false, should := false, neg := true,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- R8 (f)
  { part := 1, num := 8, letter := 6, numbered := false, page := 14,
    quote := "Behind the tee line at the playing end, only one player from each team",
    form := 2, must := false, shall := false, may := true, will := false, should := false, neg := false,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- R8 (g)
  { part := 1, num := 8, letter := 7, numbered := false, page := 14,
    quote := "Behind the tee line, a team has first privilege of sweeping its own stone,",
    form := 1, must := true, shall := false, may := false, will := false, should := false, neg := true,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := false, option := true, judgement := false },
  -- R9 (a)
  { part := 1, num := 9, letter := 1, numbered := false, page := 14,
    quote := "Between the tee line at the delivery end and the hog line at the",
    form := 0, must := false, shall := false, may := false, will := false, should := false, neg := true,
    removed := true, replaced := false, redelivered := true, replayed := false, forfeit := false, option := false, judgement := true },
  -- R9 (b)
  { part := 1, num := 9, letter := 2, numbered := false, page := 14,
    quote := "Inside the hog line at the playing end: I. If a moving stone is",
    form := 2, must := false, shall := false, may := false, will := false, should := false, neg := true,
    removed := false, replaced := true, redelivered := true, replayed := true, forfeit := false, option := true, judgement := true },
  -- R9 (c)
  { part := 1, num := 9, letter := 3, numbered := false, page := 15,
    quote := "Last Stone Draw (LSD) stones: I. If a member of the delivering team touches",
    form := 0, must := false, shall := false, may := false, will := true, should := false, neg := false,
    removed := true, replaced := false, redelivered := true, replayed := false, forfeit := false, option := false, judgement := false },
  -- R9 (d)
  { part := 1, num := 9, letter := 4, numbered := false, page := 15,
    quote := "If a moving stone is touched by a stone deflecting off the sheet dividers,",
    form := 1, must := false, shall := true, may := false, will := false, should := false, neg := false,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := false, option := false, judgement := true },
  -- R10 (a)
  { part := 1, num := 10, letter := 1, numbered := false, page := 16,
    quote := "If a stationary stone which would have had no effect on the outcome of",
    form := 0, must := false, shall := false, may := false, will := false, should := false, neg := false,
    removed := false, replaced := true, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- R10 (b)
  { part := 1, num := 10, letter := 2, numbered := false, page := 16,
    quote := "If a stationary stone which would have had no effect on the outcome of",
    form := 0, must := false, shall := false, may := false, will := false, should := false, neg := false,
    removed := false, replaced := true, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- R10 (c)
  { part := 1, num := 10, letter := 3, numbered := false, page := 16,
    quote := "If a stone which would have altered the course of a moving stone is",
    form := 0, must := false, shall := false, may := false, will := false, should := false, neg := false,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := false, option := true, judgement := true },
  -- R10 (d)
  { part := 1, num := 10, letter := 4, numbered := false, page := 16,
    quote := "If a stone which would have altered the course of a moving stone is",
    form := 2, must := false, shall := false, may := false, will := false, should := false, neg := true,
    removed := false, replaced := true, redelivered := true, replayed := true, forfeit := false, option := false, judgement := false },
  -- R10 (e)
  { part := 1, num := 10, letter := 5, numbered := false, page := 16,
    quote := "If a displacement is caused by stones deflecting off the sheet dividers, the stones",
    form := 0, must := false, shall := false, may := false, will := false, should := false, neg := false,
    removed := false, replaced := true, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- R10 (f)
  { part := 1, num := 10, letter := 6, numbered := false, page := 17,
    quote := "Last Stone Draw (LSD) Stones: I. If a member of the delivering team displaces",
    form := 0, must := false, shall := false, may := false, will := true, should := false, neg := false,
    removed := true, replaced := true, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- R11 (a)
  { part := 1, num := 11, letter := 1, numbered := false, page := 17,
    quote := "No player shall cause damage to the ice surface by means of equipment, handprints",
    form := 1, must := false, shall := true, may := false, will := true, should := false, neg := true,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- R11 (b)
  { part := 1, num := 11, letter := 2, numbered := false, page := 17,
    quote := "No equipment shall be left unattended anywhere on the ice surface.",
    form := 1, must := false, shall := true, may := false, will := false, should := false, neg := false,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- R11 (c)
  { part := 1, num := 11, letter := 3, numbered := false, page := 17,
    quote := "Teams must not use electronic communication equipment or any device to modify the voice,",
    form := 1, must := true, shall := false, may := false, will := false, should := false, neg := true,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- R11 (d)
  { part := 1, num := 11, letter := 4, numbered := false, page := 17,
    quote := "When an electronic hog line system is being used: I. The handle must be",
    form := 1, must := true, shall := true, may := false, will := true, should := false, neg := true,
    removed := true, replaced := true, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- R11 (e)
  { part := 1, num := 11, letter := 5, numbered := false, page := 18,
    quote := "The use of a delivery stick shall be restricted as follows: I. The delivery",
    form := 1, must := true, shall := true, may := true, will := false, should := false, neg := true,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- R12 (a)
  { part := 1, num := 12, letter := 1, numbered := false, page := 18,
    quote := "The result of a game is decided by a majority of points at the",
    form := 1, must := true, shall := false, may := true, will := true, should := false, neg := true,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- R12 (b)
  { part := 1, num := 12, letter := 2, numbered := false, page := 18,
    quote := "At the completion of an end (when all stones have been played), a team",
    form := 0, must := false, shall := false, may := false, will := false, should := false, neg := false,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- R12 (c)
  { part := 1, num := 12, letter := 3, numbered := false, page := 19,
    quote := "The score of an end is decided when the skips or vice-skips in charge",
    form := 2, must := false, shall := false, may := true, will := false, should := false, neg := false,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- R12 (d)
  { part := 1, num := 12, letter := 4, numbered := false, page := 19,
    quote := "When determining the score of an end, if teams cannot visually decide which stones",
    form := 2, must := false, shall := false, may := false, will := false, should := false, neg := true,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- R12 (e)
  { part := 1, num := 12, letter := 5, numbered := false, page := 19,
    quote := "If two or more stones are so close to the tee that it is",
    form := 0, must := false, shall := false, may := false, will := false, should := false, neg := false,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- R12 (f)
  { part := 1, num := 12, letter := 6, numbered := false, page := 19,
    quote := "If a decision cannot be reached, either visually or with a measuring device, the",
    form := 2, must := false, shall := false, may := false, will := false, should := false, neg := true,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- R12 (g)
  { part := 1, num := 12, letter := 7, numbered := false, page := 19,
    quote := "Should an external force cause the displacement of stones that would have affected the",
    form := 0, must := false, shall := false, may := false, will := false, should := true, neg := false,
    removed := false, replaced := false, redelivered := false, replayed := true, forfeit := false, option := true, judgement := false },
  -- R12 (h)
  { part := 1, num := 12, letter := 8, numbered := false, page := 19,
    quote := "If a measure is required to determine the correct score in a final end,",
    form := 0, must := false, shall := false, may := false, will := true, should := false, neg := true,
    removed := false, replaced := false, redelivered := false, replayed := true, forfeit := false, option := false, judgement := false },
  -- R12 (i)
  { part := 1, num := 12, letter := 9, numbered := false, page := 20,
    quote := "A team concedes a game only when it is the delivering team. When a",
    form := 0, must := false, shall := false, may := false, will := false, should := false, neg := false,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- R12 (j)
  { part := 1, num := 12, letter := 10, numbered := false, page := 20,
    quote := "The final score of a forfeited game is recorded as “W – L” (win",
    form := 0, must := false, shall := false, may := false, will := false, should := false, neg := false,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := true, option := false, judgement := false },
  -- R12 (k)
  { part := 1, num := 12, letter := 11, numbered := false, page := 21,
    quote := "If one or both teams are not available to start a game at the",
    form := 1, must := true, shall := false, may := false, will := true, should := false, neg := true,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := true, option := false, judgement := false },
  -- R13
  { part := 1, num := 13, letter := 0, numbered := false, page := 22,
    quote := "If for any reason, a game is interrupted, the game recommences where play was",
    form := 0, must := false, shall := false, may := false, will := false, should := false, neg := false,
    removed := true, replaced := false, redelivered := false, replayed := true, forfeit := false, option := false, judgement := false },
  -- R14 (a)
  { part := 1, num := 14, letter := 1, numbered := false, page := 22,
    quote := "Stones are delivered from a stationary wheelchair.",
    form := 0, must := false, shall := false, may := false, will := false, should := false, neg := false,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- R14 (b)
  { part := 1, num := 14, letter := 2, numbered := false, page := 22,
    quote := "When the stone is delivered between the hack and the outermost edge of the",
    form := 1, must := true, shall := false, may := false, will := false, should := false, neg := false,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- R14 (c)
  { part := 1, num := 14, letter := 3, numbered := false, page := 22,
    quote := "During the process of delivery, the non-delivering team players must take stationary positions behind",
    form := 1, must := true, shall := false, may := true, will := false, should := false, neg := true,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- R14 (d)
  { part := 1, num := 14, letter := 4, numbered := false, page := 22,
    quote := "Sweeping is not permitted.",
    form := 0, must := false, shall := false, may := false, will := false, should := false, neg := true,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- R14 (e)
  { part := 1, num := 14, letter := 5, numbered := false, page := 22,
    quote := "If a delivery violation occurs, (b) or (d), the delivered stone must be removed",
    form := 1, must := true, shall := true, may := false, will := false, should := false, neg := false,
    removed := true, replaced := true, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- R14 (f)
  { part := 1, num := 14, letter := 6, numbered := false, page := 23,
    quote := "For World Curling wheelchair competitions, each on-ice team must have four players delivering stones",
    form := 1, must := true, shall := false, may := true, will := true, should := false, neg := true,
    removed := false, replaced := true, redelivered := false, replayed := false, forfeit := true, option := false, judgement := true },
  -- R14 (g)
  { part := 1, num := 14, letter := 7, numbered := false, page := 23,
    quote := "All games will be scheduled for 8 ends.",
    form := 0, must := false, shall := false, may := false, will := true, should := false, neg := false,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- R15 (a)
  { part := 1, num := 15, letter := 1, numbered := false, page := 24,
    quote := "Wheelchair Curling Rules R14 apply with the exception of (f): In Wheelchair Mixed Doubles",
    form := 1, must := true, shall := false, may := false, will := false, should := false, neg := true,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := true, option := false, judgement := false },
  -- R15 (b)
  { part := 1, num := 15, letter := 2, numbered := false, page := 24,
    quote := "Wheelchair Mixed Doubles is played as described under Rule R17, with the exception of",
    form := 0, must := false, shall := false, may := false, will := false, should := false, neg := false,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- R15 (c)
  { part := 1, num := 15, letter := 3, numbered := false, page := 24,
    quote := "Electric wheelchairs are not allowed unless the athlete uses an electric wheelchair for daily",
    form := 0, must := false, shall := false, may := false, will := false, should := false, neg := true,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- R16 (a)
  { part := 1, num := 16, letter := 1, numbered := false, page := 24,
    quote := "Each team shall have two male and two female players, and the male and",
    form := 1, must := true, shall := true, may := false, will := false, should := false, neg := false,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- R16 (b)
  { part := 1, num := 16, letter := 2, numbered := false, page := 24,
    quote := "A team must forfeit any game(s) in which it fails to have 4 players",
    form := 1, must := true, shall := false, may := true, will := false, should := false, neg := false,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := true, option := false, judgement := false },
  -- R16 (c)
  { part := 1, num := 16, letter := 3, numbered := false, page := 24,
    quote := "The delivery rotation must maintain the required gender order (M, F, M - or",
    form := 1, must := true, shall := false, may := false, will := false, should := false, neg := false,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- R16 (d)
  { part := 1, num := 16, letter := 4, numbered := false, page := 25,
    quote := "The skip and vice-skip can be anyone in the team, but they must be",
    form := 1, must := true, shall := false, may := false, will := false, should := false, neg := false,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- R16 (e)
  { part := 1, num := 16, letter := 5, numbered := false, page := 25,
    quote := "All Mixed games are scheduled for 8 ends.",
    form := 0, must := false, shall := false, may := false, will := false, should := false, neg := false,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- R17 (a)
  { part := 1, num := 17, letter := 1, numbered := false, page := 25,
    quote := "A team is composed of two players, one male and one female. Alternate players",
    form := 1, must := true, shall := false, may := false, will := false, should := false, neg := true,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := true, option := false, judgement := false },
  -- R17 (b)
  { part := 1, num := 17, letter := 2, numbered := false, page := 25,
    quote := "The scoring shall be the same as in a regular game of curling. The",
    form := 1, must := false, shall := true, may := false, will := false, should := false, neg := false,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- R17 (c)
  { part := 1, num := 17, letter := 3, numbered := false, page := 25,
    quote := "Each game will be scheduled for 8 ends.",
    form := 0, must := false, shall := false, may := false, will := true, should := false, neg := false,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- R17 (d)
  { part := 1, num := 17, letter := 4, numbered := false, page := 25,
    quote := "Each team shall deliver 5 stones per end. The player delivering the team’s first",
    form := 1, must := true, shall := true, may := false, will := false, should := false, neg := false,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- R17 (e)
  { part := 1, num := 17, letter := 5, numbered := false, page := 25,
    quote := "If, prior to the delivery of the fourth stone of an end, a delivered",
    form := 1, must := false, shall := true, may := false, will := false, should := false, neg := false,
    removed := true, replaced := true, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- R17 (f)
  { part := 1, num := 17, letter := 6, numbered := false, page := 25,
    quote := "Prior to the start of every end, one team shall place its “positioned” stone",
    form := 1, must := true, shall := true, may := false, will := true, should := false, neg := true,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- R17 (g)
  { part := 1, num := 17, letter := 7, numbered := false, page := 27,
    quote := "The team having the decision on the placement of the “positioned” stones shall be:",
    form := 1, must := false, shall := true, may := false, will := false, should := false, neg := true,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- R17 (h)
  { part := 1, num := 17, letter := 8, numbered := false, page := 27,
    quote := "If the “positioned” stones are placed in the wrong position: I. If the error",
    form := 1, must := false, shall := true, may := false, will := false, should := false, neg := false,
    removed := false, replaced := false, redelivered := false, replayed := true, forfeit := false, option := false, judgement := false },
  -- R17 (i)
  { part := 1, num := 17, letter := 9, numbered := false, page := 27,
    quote := "The team whose “positioned” stone is placed in Position A (in front of the",
    form := 1, must := false, shall := true, may := false, will := false, should := false, neg := false,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- R17 (j)
  { part := 1, num := 17, letter := 10, numbered := false, page := 27,
    quote := "If a team delivers a clearly marked “positioned” stone, the last delivered stone of",
    form := 0, must := false, shall := false, may := false, will := true, should := false, neg := false,
    removed := true, replaced := false, redelivered := false, replayed := false, forfeit := true, option := false, judgement := false },
  -- R17 (k)
  { part := 1, num := 17, letter := 11, numbered := false, page := 28,
    quote := "Each team is responsible for the placement of their stone. If either team delays",
    form := 1, must := true, shall := false, may := false, will := true, should := false, neg := false,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- R17 (l)
  { part := 1, num := 17, letter := 12, numbered := false, page := 28,
    quote := "While the team is in the process of delivery, the non-delivering player may be",
    form := 2, must := false, shall := false, may := true, will := false, should := false, neg := false,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- R17 (m)
  { part := 1, num := 17, letter := 13, numbered := false, page := 28,
    quote := "If a delivery violation occurs, the delivered stone must be removed from play, and",
    form := 1, must := true, shall := true, may := false, will := false, should := true, neg := false,
    removed := true, replaced := true, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- R17 (n)
  { part := 1, num := 17, letter := 14, numbered := false, page := 28,
    quote := "If an end needs to be replayed, the choices of the original end (e.g.,",
    form := 0, must := false, shall := false, may := false, will := false, should := false, neg := false,
    removed := false, replaced := false, redelivered := false, replayed := true, forfeit := false, option := false, judgement := false },
  -- R18
  { part := 1, num := 18, letter := 0, numbered := false, page := 31,
    quote := "The use of all performance-enhancing drugs, without therapeutic use exemption, whether taken knowingly or",
    form := 0, must := false, shall := false, may := false, will := true, should := false, neg := true,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- R19
  { part := 1, num := 19, letter := 0, numbered := false, page := 31,
    quote := "Improper conduct, foul or offensive language, equipment abuse, or wilful damage on the part",
    form := 2, must := false, shall := false, may := true, will := false, should := false, neg := true,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- C1 (a)
  { part := 2, num := 1, letter := 1, numbered := false, page := 32,
    quote := "The rules of play for World Curling competitions are the current rules of World",
    form := 0, must := false, shall := false, may := false, will := false, should := false, neg := false,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- C1 (b)
  { part := 2, num := 1, letter := 2, numbered := false, page := 32,
    quote := "The World Curling Board may remove a team or Member Association from any World",
    form := 2, must := false, shall := false, may := true, will := false, should := false, neg := false,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := false, option := false, judgement := true },
  -- C1 (c)
  { part := 2, num := 1, letter := 3, numbered := false, page := 32,
    quote := "The dates of the World Curling competitions are determined by the World Curling.",
    form := 0, must := false, shall := false, may := false, will := false, should := false, neg := false,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- C1 (d)
  { part := 2, num := 1, letter := 4, numbered := false, page := 32,
    quote := "The playing and event schedules are determined by World Curling.",
    form := 0, must := false, shall := false, may := false, will := false, should := false, neg := false,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- C1 (e)
  { part := 2, num := 1, letter := 5, numbered := false, page := 32,
    quote := "Smoking, including e-smoking devices, within the confines of the competition area at World Curling",
    form := 0, must := false, shall := false, may := false, will := false, should := false, neg := true,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- C1 (f)
  { part := 2, num := 1, letter := 6, numbered := false, page := 32,
    quote := "The World Curling Anti-Doping rules and procedures, which meet the requirements of the World",
    form := 0, must := false, shall := false, may := false, will := false, should := false, neg := false,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- C1 (g)
  { part := 2, num := 1, letter := 7, numbered := false, page := 32,
    quote := "Any variation from the recommended sheet measurements must be approved by World Curling.",
    form := 1, must := true, shall := false, may := false, will := false, should := false, neg := false,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- C1 (h)
  { part := 2, num := 1, letter := 8, numbered := false, page := 32,
    quote := "For World Curling Championships, gold medals are awarded to the first placed team, silver",
    form := 0, must := false, shall := false, may := false, will := true, should := false, neg := true,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- C2 (a)
  { part := 2, num := 2, letter := 1, numbered := false, page := 33,
    quote := "Each team is designated by its Association/Federation.",
    form := 0, must := false, shall := false, may := false, will := false, should := false, neg := false,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- C2 (b)
  { part := 2, num := 2, letter := 2, numbered := false, page := 33,
    quote := "If a designated team is unable or unwilling to participate, the Association/Federation involved nominates",
    form := 0, must := false, shall := false, may := false, will := false, should := false, neg := false,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- C2 (c)
  { part := 2, num := 2, letter := 3, numbered := false, page := 33,
    quote := "The players and team officials for each event must be declared at least 14",
    form := 1, must := true, shall := false, may := false, will := false, should := false, neg := false,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- C2 (d)
  { part := 2, num := 2, letter := 4, numbered := false, page := 33,
    quote := "All players at a World Curling competition must be bona fide members in good",
    form := 1, must := true, shall := false, may := false, will := false, should := false, neg := false,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- C2 (e)
  { part := 2, num := 2, letter := 5, numbered := false, page := 33,
    quote := "If a Member Association withdraws from or does not start an event, that Member",
    form := 0, must := false, shall := false, may := false, will := true, should := false, neg := false,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- C2 (f)
  { part := 2, num := 2, letter := 6, numbered := false, page := 33,
    quote := "Only team members who are present at the start of an event can be",
    form := 2, must := false, shall := false, may := true, will := false, should := false, neg := true,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := false, option := false, judgement := true },
  -- C2 (g)
  { part := 2, num := 2, letter := 7, numbered := false, page := 33,
    quote := "An individual can only be listed once on the original team line-up. Each individual",
    form := 1, must := true, shall := false, may := false, will := false, should := false, neg := false,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- C2 (h)
  { part := 2, num := 2, letter := 8, numbered := false, page := 33,
    quote := "One team member must attend the Team Meeting. Failure to do so results in",
    form := 1, must := true, shall := false, may := true, will := true, should := false, neg := false,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := true, option := false, judgement := true },
  -- C2 (i)
  { part := 2, num := 2, letter := 9, numbered := false, page := 34,
    quote := "The team delivery rotation, skip and vice-skip positions, alternate player (where applicable), and coach",
    form := 1, must := true, shall := false, may := false, will := false, should := false, neg := false,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- C2 (j)
  { part := 2, num := 2, letter := 10, numbered := false, page := 34,
    quote := "A team must start every game with four players (two for Mixed Doubles) delivering",
    form := 1, must := true, shall := false, may := true, will := true, should := false, neg := true,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := true, option := false, judgement := true },
  -- C2 (k)
  { part := 2, num := 2, letter := 11, numbered := false, page := 34,
    quote := "While a game is in progress, the team members in the team official field",
    form := 1, must := true, shall := false, may := true, will := true, should := false, neg := true,
    removed := true, replaced := false, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- C3 (a)
  { part := 2, num := 3, letter := 1, numbered := false, page := 35,
    quote := "All team members wear identical uniforms and appropriate footwear when accessing the field of",
    form := 1, must := false, shall := true, may := false, will := false, should := false, neg := false,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- C3 (b)
  { part := 2, num := 3, letter := 2, numbered := false, page := 35,
    quote := "Advertising is permitted on a player's clothing or equipment strictly in accordance with the",
    form := 2, must := false, shall := false, may := true, will := false, should := false, neg := false,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := false, option := false, judgement := true },
  -- C3 (c)
  { part := 2, num := 3, letter := 3, numbered := false, page := 35,
    quote := "A team member with an improper uniform shall be denied access to the field",
    form := 1, must := false, shall := true, may := false, will := false, should := false, neg := false,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- C3 (d)
  { part := 2, num := 3, letter := 4, numbered := false, page := 35,
    quote := "Awareness ribbons, armbands or any other awareness symbols are prohibited in the field of",
    form := 0, must := false, shall := false, may := false, will := false, should := false, neg := true,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- C3 (e)
  { part := 2, num := 3, letter := 5, numbered := false, page := 35,
    quote := "Each player must declare an approved sweeping device at the start of a game,",
    form := 1, must := true, shall := false, may := false, will := false, should := false, neg := false,
    removed := true, replaced := true, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- C3 (f)
  { part := 2, num := 3, letter := 6, numbered := false, page := 35,
    quote := "Players may not change their brush heads during a game unless the Chief Umpire",
    form := 2, must := false, shall := false, may := true, will := true, should := false, neg := true,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := true, option := false, judgement := false },
  -- C3 (g)
  { part := 2, num := 3, letter := 7, numbered := false, page := 36,
    quote := "If an alternate player comes into a game, all players must use the brush",
    form := 1, must := true, shall := false, may := false, will := true, should := false, neg := true,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := true, option := false, judgement := false },
  -- C3 (h)
  { part := 2, num := 3, letter := 8, numbered := false, page := 36,
    quote := "All field of play equipment used at World Curling competitions must meet the World",
    form := 1, must := true, shall := false, may := false, will := false, should := false, neg := false,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- C3 (i)
  { part := 2, num := 3, letter := 9, numbered := false, page := 36,
    quote := "The penalty for using equipment in World Curling competitions that does not conform with",
    form := 0, must := false, shall := false, may := false, will := false, should := false, neg := true,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := true, option := false, judgement := false },
  -- C3 (j)
  { part := 2, num := 3, letter := 10, numbered := false, page := 36,
    quote := "For Wheelchair Curling equipment please refer to the Wheelchair Curling Policy.",
    form := 0, must := false, shall := false, may := false, will := false, should := false, neg := false,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- C4 (a)
  { part := 2, num := 4, letter := 1, numbered := false, page := 36,
    quote := "Prior to the start of every game at World Curling competitions, each team is",
    form := 0, must := false, shall := false, may := false, will := true, should := false, neg := false,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- C4 (b)
  { part := 2, num := 4, letter := 2, numbered := false, page := 36,
    quote := "The duration of the pre-game practice is 7 minutes for Mixed Doubles and 9",
    form := 0, must := false, shall := false, may := false, will := true, should := false, neg := false,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- C4 (c)
  { part := 2, num := 4, letter := 3, numbered := false, page := 37,
    quote := "The schedule for pre-game practices during the round robin will be predetermined as much",
    form := 2, must := false, shall := false, may := false, will := true, should := false, neg := true,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- C4 (d)
  { part := 2, num := 4, letter := 4, numbered := false, page := 37,
    quote := "In post round robin games, when the Last Stone First End has been pre-determined,",
    form := 0, must := false, shall := false, may := false, will := false, should := false, neg := false,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- C4 (e)
  { part := 2, num := 4, letter := 5, numbered := false, page := 37,
    quote := "If the Chief Ice Technician deems it necessary, the ice will be cleaned, and",
    form := 0, must := false, shall := false, may := false, will := true, should := false, neg := false,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := false, option := false, judgement := true },
  -- C5 (a)
  { part := 2, num := 5, letter := 1, numbered := false, page := 37,
    quote := "In competitions in which 10 ends are scheduled, a minimum of 8 ends must",
    form := 1, must := true, shall := false, may := false, will := false, should := false, neg := false,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- C5 (b)
  { part := 2, num := 5, letter := 2, numbered := false, page := 37,
    quote := "In competitions in which 8 ends are scheduled, a minimum of 6 ends must",
    form := 1, must := true, shall := false, may := false, will := false, should := false, neg := false,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- C6 (a)
  { part := 2, num := 6, letter := 1, numbered := false, page := 37,
    quote := "Each team receives a designated amount of thinking time, which is recorded and visible",
    form := 0, must := false, shall := false, may := false, will := false, should := false, neg := false,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- C6 (b)
  { part := 2, num := 6, letter := 2, numbered := false, page := 38,
    quote := "When a team delays the start of a game, the thinking time allotted to",
    form := 0, must := false, shall := false, may := false, will := false, should := false, neg := false,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- C6 (c)
  { part := 2, num := 6, letter := 3, numbered := false, page := 38,
    quote := "When extra ends are required, the game clocks are reset and each team receives:",
    form := 0, must := false, shall := false, may := false, will := false, should := false, neg := false,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- C6 (d)
  { part := 2, num := 6, letter := 4, numbered := false, page := 38,
    quote := "The game and each end start when the allotted break time expires. The delivering",
    form := 0, must := false, shall := false, may := false, will := true, should := false, neg := true,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- C6 (e)
  { part := 2, num := 6, letter := 5, numbered := false, page := 38,
    quote := "Once all of the criteria below are met, the non-delivering team becomes the delivering",
    form := 0, must := false, shall := false, may := false, will := false, should := false, neg := false,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- C6 (f)
  { part := 2, num := 6, letter := 6, numbered := false, page := 39,
    quote := "A team’s game clock stops once the stone has reached the tee line (hog",
    form := 0, must := false, shall := false, may := false, will := false, should := false, neg := false,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- C6 (g)
  { part := 2, num := 6, letter := 7, numbered := false, page := 39,
    quote := "A team delivers stones only when its game clock is running or scheduled to",
    form := 0, must := false, shall := false, may := false, will := false, should := false, neg := false,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- C6 (h)
  { part := 2, num := 6, letter := 8, numbered := false, page := 39,
    quote := "If stones need to be repositioned due to a violation caused by an external",
    form := 0, must := false, shall := false, may := false, will := false, should := false, neg := false,
    removed := false, replaced := true, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- C6 (i)
  { part := 2, num := 6, letter := 9, numbered := false, page := 39,
    quote := "Game clocks are stopped at any time an umpire intervenes.",
    form := 0, must := false, shall := false, may := false, will := false, should := false, neg := false,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- C6 (j)
  { part := 2, num := 6, letter := 10, numbered := false, page := 39,
    quote := "After the teams have agreed on the score for an end, a break occurs,",
    form := 2, must := false, shall := false, may := true, will := true, should := true, neg := true,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- C6 (k)
  { part := 2, num := 6, letter := 11, numbered := false, page := 40,
    quote := "If a player is allowed to redeliver a stone, the umpire decides if the",
    form := 0, must := false, shall := false, may := false, will := false, should := false, neg := false,
    removed := false, replaced := false, redelivered := true, replayed := false, forfeit := false, option := false, judgement := false },
  -- C6 (l)
  { part := 2, num := 6, letter := 12, numbered := false, page := 40,
    quote := "If an end is to be replayed, the game clocks are reset to the",
    form := 0, must := false, shall := false, may := false, will := false, should := false, neg := false,
    removed := false, replaced := false, redelivered := false, replayed := true, forfeit := false, option := false, judgement := false },
  -- C6 (m)
  { part := 2, num := 6, letter := 13, numbered := false, page := 40,
    quote := "If an umpire determines that a team is unnecessarily delaying a game, the umpire",
    form := 0, must := false, shall := false, may := false, will := false, should := false, neg := false,
    removed := true, replaced := false, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- C6 (n)
  { part := 2, num := 6, letter := 14, numbered := false, page := 40,
    quote := "Each team must complete its part of a game within the time given or",
    form := 1, must := true, shall := false, may := false, will := false, should := false, neg := false,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := true, option := false, judgement := false },
  -- C6 (o)
  { part := 2, num := 6, letter := 15, numbered := false, page := 40,
    quote := "A team whose clock has run due to a timing error (wrong clock running)",
    form := 0, must := false, shall := false, may := false, will := true, should := false, neg := false,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- C6 (p)
  { part := 2, num := 6, letter := 16, numbered := false, page := 40,
    quote := "A team whose time clock did not run due to a timing error (no",
    form := 0, must := false, shall := false, may := false, will := true, should := false, neg := true,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- C6 (q)
  { part := 2, num := 6, letter := 17, numbered := false, page := 40,
    quote := "A team whose clock did not stop due to a timing error (clock running",
    form := 0, must := false, shall := false, may := false, will := true, should := false, neg := false,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- C7 (a)
  { part := 2, num := 7, letter := 1, numbered := false, page := 40,
    quote := "Team time-outs will be allowed at all World Curling events, with or without time",
    form := 0, must := false, shall := false, may := false, will := true, should := false, neg := false,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- C7 (b)
  { part := 2, num := 7, letter := 2, numbered := false, page := 40,
    quote := "Each team may call one 60 second team time-out during each game and one",
    form := 2, must := false, shall := false, may := true, will := false, should := false, neg := false,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- C7 (c)
  { part := 2, num := 7, letter := 3, numbered := false, page := 40,
    quote := "Procedures for a team time-out are as follows: I. Only the players on the",
    form := 1, must := true, shall := false, may := true, will := true, should := false, neg := true,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- C7 (d)
  { part := 2, num := 7, letter := 4, numbered := false, page := 41,
    quote := "A technical time-out may be called by a team to request a ruling, for",
    form := 2, must := false, shall := false, may := true, will := true, should := false, neg := false,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := false, option := false, judgement := true },
  -- C8 (a)
  { part := 2, num := 8, letter := 1, numbered := false, page := 42,
    quote := "The team listed first in the draw schedule for the round robin games will",
    form := 0, must := false, shall := false, may := false, will := true, should := false, neg := false,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- C8 (b)
  { part := 2, num := 8, letter := 2, numbered := false, page := 42,
    quote := "For games requiring Last Stone Draws (LSD), at the conclusion of each team’s pre-game",
    form := 1, must := true, shall := false, may := false, will := true, should := false, neg := true,
    removed := true, replaced := false, redelivered := false, replayed := false, forfeit := false, option := true, judgement := false },
  -- C8 (c)
  { part := 2, num := 8, letter := 3, numbered := false, page := 43,
    quote := "LSD distances will be measured and recorded in the following manner: I. All single",
    form := 0, must := false, shall := false, may := false, will := true, should := false, neg := false,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- C8 (d)
  { part := 2, num := 8, letter := 4, numbered := false, page := 43,
    quote := "The number of LSD stones, and the number of clockwise and counter- clockwise deliveries",
    form := 1, must := true, shall := false, may := false, will := true, should := false, neg := true,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- C8 (e)
  { part := 2, num := 8, letter := 5, numbered := false, page := 45,
    quote := "For Mixed Doubles and Wheelchair Mixed Doubles, each player delivers an equal number of",
    form := 0, must := false, shall := false, may := false, will := false, should := false, neg := false,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- C8 (f)
  { part := 2, num := 8, letter := 6, numbered := false, page := 45,
    quote := "When round robin play (one group) is used at World Curling competitions, with each",
    form := 0, must := false, shall := false, may := false, will := false, should := false, neg := false,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := false, option := true, judgement := false },
  -- C8 (g)
  { part := 2, num := 8, letter := 7, numbered := false, page := 45,
    quote := "At World Curling competitions when teams play a round robin in separate groups, for",
    form := 0, must := false, shall := false, may := false, will := true, should := false, neg := false,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := false, option := true, judgement := false },
  -- C8 (h)
  { part := 2, num := 8, letter := 8, numbered := false, page := 45,
    quote := "When a double round robin in one group is played at World Curling competitions,",
    form := 0, must := false, shall := false, may := false, will := false, should := false, neg := false,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := false, option := true, judgement := false },
  -- C9 (a)
  { part := 2, num := 9, letter := 1, numbered := false, page := 46,
    quote := "During the round robin portion of an event, teams with the same win- loss",
    form := 0, must := false, shall := false, may := false, will := true, should := false, neg := false,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- C9 (b)
  { part := 2, num := 9, letter := 2, numbered := false, page := 46,
    quote := "The following criteria (in order) will be used to rank the teams within each",
    form := 1, must := false, shall := true, may := false, will := true, should := true, neg := true,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- C9 (c)
  { part := 2, num := 9, letter := 3, numbered := false, page := 46,
    quote := "When teams compete in separate groups and the merged group ranking is used to",
    form := 0, must := false, shall := false, may := false, will := true, should := false, neg := false,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- C9 (d)
  { part := 2, num := 9, letter := 4, numbered := false, page := 47,
    quote := "The following criteria will be used to rank the teams at the completion of",
    form := 0, must := false, shall := false, may := false, will := true, should := false, neg := false,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- C9 (e)
  { part := 2, num := 9, letter := 5, numbered := false, page := 47,
    quote := "If one or more teams cannot start, finish or are disqualified from an event,",
    form := 2, must := false, shall := false, may := false, will := true, should := false, neg := true,
    removed := true, replaced := false, redelivered := false, replayed := false, forfeit := true, option := false, judgement := false },
  -- C9 (f)
  { part := 2, num := 9, letter := 6, numbered := false, page := 49,
    quote := "The Draw Shot Challenge (DSC) is the average distance of all the individual Last",
    form := 0, must := false, shall := false, may := false, will := true, should := false, neg := false,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- C10 (a)
  { part := 2, num := 10, letter := 1, numbered := false, page := 50,
    quote := "World Curling appoints a Chief Umpire and the Deputy Chief Umpire(s) for every World",
    form := 0, must := false, shall := false, may := false, will := false, should := true, neg := false,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- C10 (b)
  { part := 2, num := 10, letter := 2, numbered := false, page := 50,
    quote := "The umpire determines any matter in dispute between teams, whether or not the matter",
    form := 0, must := false, shall := false, may := false, will := false, should := false, neg := false,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- C10 (c)
  { part := 2, num := 10, letter := 3, numbered := false, page := 50,
    quote := "An umpire may intervene at any time during a competition, and give directions concerning",
    form := 2, must := false, shall := false, may := true, will := false, should := false, neg := false,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- C10 (d)
  { part := 2, num := 10, letter := 4, numbered := false, page := 50,
    quote := "The Chief Umpire, when authorised, may intervene at any time in any game and",
    form := 2, must := false, shall := false, may := true, will := false, should := false, neg := false,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- C10 (e)
  { part := 2, num := 10, letter := 5, numbered := false, page := 50,
    quote := "An umpire may delay a game for any reason and determine the length of",
    form := 2, must := false, shall := false, may := true, will := false, should := false, neg := false,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- C10 (f)
  { part := 2, num := 10, letter := 6, numbered := false, page := 50,
    quote := "All matters pertaining to the rules are adjudicated by an umpire. In the event",
    form := 0, must := false, shall := false, may := false, will := false, should := false, neg := false,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- C10 (g)
  { part := 2, num := 10, letter := 7, numbered := false, page := 50,
    quote := "The Chief Umpire may eject any team member from a game for what is",
    form := 1, must := true, shall := false, may := true, will := true, should := false, neg := true,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := true, option := false, judgement := false },
  -- C10 (h)
  { part := 2, num := 10, letter := 8, numbered := false, page := 50,
    quote := "The Chief Umpire may recommend to the curling organisation having jurisdiction the disqualification, or",
    form := 2, must := false, shall := false, may := true, will := false, should := false, neg := false,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- MS 1
  { part := 3, num := 1, letter := 1, numbered := true, page := 51,
    quote := "Curling Season: A minimum of three months.",
    form := 0, must := false, shall := false, may := false, will := false, should := false, neg := false,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- MS 2
  { part := 3, num := 1, letter := 2, numbered := true, page := 51,
    quote := "Standard of Play: World Curling may judge if the standard of play of a",
    form := 2, must := false, shall := false, may := true, will := false, should := false, neg := false,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- MS 3
  { part := 3, num := 1, letter := 3, numbered := true, page := 51,
    quote := "Qualification: No Member Association, whose Annual Subscription and arrears to World Curling are not",
    form := 0, must := false, shall := false, may := false, will := false, should := false, neg := true,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- EL 1
  { part := 3, num := 2, letter := 1, numbered := true, page := 51,
    quote := "For an athlete to be eligible to compete in any World Curling governed event,",
    form := 1, must := true, shall := false, may := false, will := false, should := false, neg := false,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- EL 2
  { part := 3, num := 2, letter := 2, numbered := true, page := 51,
    quote := "An Association’s team is made up of curlers who are bona fide members of",
    form := 0, must := false, shall := false, may := false, will := false, should := false, neg := false,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- EL 3
  { part := 3, num := 2, letter := 3, numbered := true, page := 52,
    quote := "If an athlete has represented a country in any World Curling competition or any",
    form := 2, must := false, shall := false, may := true, will := false, should := false, neg := true,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- EL 4
  { part := 3, num := 2, letter := 4, numbered := true, page := 52,
    quote := "This eligibility does not apply to competing in the Olympic / Paralympic Winter Games,",
    form := 0, must := false, shall := false, may := false, will := false, should := false, neg := false,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- EL 5
  { part := 3, num := 2, letter := 5, numbered := true, page := 52,
    quote := "The World Curling Board shall resolve any dispute relating to the determination of the",
    form := 1, must := false, shall := true, may := true, will := false, should := false, neg := false,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- EL 6
  { part := 3, num := 2, letter := 6, numbered := true, page := 52,
    quote := "To be eligible to play in any World Curling Junior events, a player must",
    form := 1, must := true, shall := false, may := false, will := false, should := false, neg := false,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- EL 7
  { part := 3, num := 2, letter := 7, numbered := true, page := 52,
    quote := "To be eligible to play in the World Senior Curling Championships (WSCC) and qualifying",
    form := 1, must := true, shall := false, may := false, will := false, should := false, neg := false,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- EL 8
  { part := 3, num := 2, letter := 8, numbered := true, page := 52,
    quote := "To be eligible to play in the World Wheelchair Curling Championships (WWhCC & WWhMDCC)",
    form := 1, must := true, shall := false, may := false, will := false, should := false, neg := false,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false },
  -- EL 9
  { part := 3, num := 2, letter := 9, numbered := true, page := 52,
    quote := "To be eligible to be a team official at any World Curling competition, an",
    form := 1, must := true, shall := false, may := false, will := false, should := false, neg := false,
    removed := false, replaced := false, redelivered := false, replayed := false, forfeit := false, option := false, judgement := false }
]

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

/-- Number of catalogued paragraphs. -/
theorem catalogue_size : catalogue.length = 198 := by decide +kernel

/-- Paragraphs in the Rules of Curling, R1 to R19. -/
theorem count_rules_of_curling : countIf (fun e => e.part == 1) catalogue = 107 := by decide +kernel

/-- Paragraphs in the Rules of Competition, C1 to C10. -/
theorem count_rules_of_competition : countIf (fun e => e.part == 2) catalogue = 79 := by decide +kernel

/-- Items under Minimum Standards and Eligibility. -/
theorem count_standards_and_eligibility : countIf (fun e => e.part == 3) catalogue = 12 := by decide +kernel

/-- Rules R1 to R19 and C1 to C10, plus the two closing sections. -/
theorem rule_count : ruleStarts catalogue = 31 := by decide +kernel

/-- Paragraphs that use "must" or "shall". -/
theorem count_firm : countIf (fun e => e.form == 1) catalogue = 68 := by decide +kernel

/-- Paragraphs that use "may" or "can" and neither "must" nor "shall". -/
theorem count_may : countIf (fun e => e.form == 2) catalogue = 34 := by decide +kernel

/-- Paragraphs that use none of those words: plain statements of what is or what happens. -/
theorem count_plain : countIf (fun e => e.form == 0) catalogue = 96 := by decide +kernel

/-- Every paragraph falls in exactly one of the three groups. -/
theorem forms_partition : countIf (fun e => e.form == 0) catalogue + countIf (fun e => e.form == 1) catalogue + countIf (fun e => e.form == 2) catalogue = catalogue.length := by decide +kernel

/-- Paragraphs that use "must". -/
theorem count_must : countIf (fun e => e.must) catalogue = 51 := by decide +kernel

/-- Paragraphs that use "shall". -/
theorem count_shall : countIf (fun e => e.shall) catalogue = 24 := by decide +kernel

/-- Paragraphs that use both "must" and "shall". -/
theorem count_must_and_shall : countIf (fun e => e.must && e.shall) catalogue = 7 := by decide +kernel

/-- Paragraphs that use "will". -/
theorem count_will : countIf (fun e => e.will) catalogue = 53 := by decide +kernel

/-- Paragraphs that use "should". -/
theorem count_should : countIf (fun e => e.should) catalogue = 8 := by decide +kernel

/-- Paragraphs that contain a prohibition. -/
theorem count_prohibitions : countIf (fun e => e.neg) catalogue = 60 := by decide +kernel

/-- Paragraphs that name a stone removed from play. -/
theorem count_removed : countIf (fun e => e.removed) catalogue = 26 := by decide +kernel

/-- Paragraphs that name stones replaced to where they were. -/
theorem count_replaced : countIf (fun e => e.replaced) catalogue = 25 := by decide +kernel

/-- Paragraphs that name a stone redelivered. -/
theorem count_redelivered : countIf (fun e => e.redelivered) catalogue = 10 := by decide +kernel

/-- Paragraphs that name an end replayed. -/
theorem count_replayed : countIf (fun e => e.replayed) catalogue = 11 := by decide +kernel

/-- Paragraphs that name a forfeited game. -/
theorem count_forfeit : countIf (fun e => e.forfeit) catalogue = 18 := by decide +kernel

/-- Paragraphs that name an option given to a team. -/
theorem count_option : countIf (fun e => e.option) catalogue = 13 := by decide +kernel

/-- Paragraphs that name a call for judgement. -/
theorem count_judgement : countIf (fun e => e.judgement) catalogue = 12 := by decide +kernel

/-- Within every rule the letters run in order with none skipped. -/
theorem letters_run_in_order : lettersRun catalogue = true := by decide +kernel

end Curling
