/-!
# Parts of the game as logic

The catalogue records which words each rule uses. This file writes a few
rules as definitions and proves what follows from them. These are proofs
about every possible position or game, not counts.

Not part of the neutral pass. Which rules to model, and how to read each,
was chosen by the formalizer. The reading is stated beside each definition.
Hand-written.
-/

namespace Curling.Game

/-! ## Scoring: R12 (b) and R12 (f)

"A team scores one point for each of its own stones located in or touching the
house that are closer to the tee than any stone of the opposition."

A position is two lists: for each team, the distance in millimetres from the
tee to the nearest part of each of its stones in play (how R12 (d) says
measurements are taken). -/

/-- Outer edge of the house, R1 (d). -/
def houseRadius : Nat := 1829

/-- In or touching the house. -/
def counts (d : Nat) : Bool := decide (d ≤ houseRadius)

/-- R12 (b). "Closer" is read strictly. -/
def score (own opp : List Nat) : Nat :=
  (own.filter (fun d => counts d && opp.all (fun o => decide (d < o)))).length

/-- In no position do both teams score. -/
theorem at_most_one_team_scores (a b : List Nat) : score a b = 0 ∨ score b a = 0 := by
  cases ha : a.filter (fun d => counts d && b.all (fun o => decide (d < o))) with
  | nil => left; simp [score, ha]
  | cons x xs =>
    cases hb : b.filter (fun d => counts d && a.all (fun o => decide (d < o))) with
    | nil => right; simp [score, hb]
    | cons y ys =>
      exfalso
      have hx : x ∈ a.filter (fun d => counts d && b.all (fun o => decide (d < o))) := by rw [ha]; simp
      have hy : y ∈ b.filter (fun d => counts d && a.all (fun o => decide (d < o))) := by rw [hb]; simp
      simp only [List.mem_filter, Bool.and_eq_true, List.all_eq_true, decide_eq_true_eq] at hx hy
      have h1 := hx.2.2 y hy.1
      have h2 := hy.2.2 x hx.1
      omega

/-- A team cannot score more points than it has stones in play. -/
theorem score_at_most_stones (own opp : List Nat) : score own opp ≤ own.length :=
  List.length_filter_le _ _

/-- So no end scores more than eight (R3 (a): eight stones a team), or more
than six in mixed doubles (R17: five delivered and one positioned). -/
theorem at_most_eight (own opp : List Nat) (h : own.length ≤ 8) : score own opp ≤ 8 :=
  Nat.le_trans (score_at_most_stones own opp) h

/-- If the stone nearest the tee is matched by an opposition stone at the
same distance, nobody has a stone strictly closer than every opposing stone. -/
theorem no_score_against_an_equal_closest_stone (d : Nat) (own opp : List Nat) (hd : d ∈ opp)
    (hmin : ∀ x, x ∈ own → d ≤ x) : score own opp = 0 := by
  cases h : own.filter (fun e => counts e && opp.all (fun o => decide (e < o))) with
  | nil => simp [score, h]
  | cons x xs =>
    exfalso
    have hx : x ∈ own.filter (fun e => counts e && opp.all (fun o => decide (e < o))) := by rw [h]; simp
    simp only [List.mem_filter, Bool.and_eq_true, List.all_eq_true, decide_eq_true_eq] at hx
    have h1 := hx.2.2 d hd
    have h2 := hmin x hx.1
    omega

/-- R12 (f) I says that when the two closest stones cannot be separated, "the
end is blanked". That is not an extra rule. It already follows from R12 (b):
if each team's closest stone is at the same distance, both teams score zero. -/
theorem equal_closest_stones_blank_the_end (d : Nat) (a b : List Nat) (ha : d ∈ a) (hb : d ∈ b)
    (hmina : ∀ x, x ∈ a → d ≤ x) (hminb : ∀ y, y ∈ b → d ≤ y) : score a b = 0 ∧ score b a = 0 :=
  ⟨no_score_against_an_equal_closest_stone d a b hb hmina,
   no_score_against_an_equal_closest_stone d b a ha hminb⟩

/-- The glossary's entry for "Scoring" says "within the house" where R12 (b)
says "in or touching". Reading "within" as wholly inside (a stone is 284 mm
across at the official radius of C8 (c) II): -/
def countsWithin (d : Nat) : Bool := decide (d + 284 ≤ houseRadius)
def scoreWithin (own opp : List Nat) : Nat :=
  (own.filter (fun d => countsWithin d && opp.all (fun o => decide (d < o)))).length

/-- The two wordings give different scores. A lone stone just touching the
outer circle (a biter) is one point under R12 (b) and none under the
glossary's wording read that way. -/
theorem the_two_wordings_differ_on_a_biter :
    score [1829] [] = 1 ∧ scoreWithin [1829] [] = 0 := by decide

/-! ## Who delivers first: R5 (a), and mixed doubles R17 (g), (i) -/

inductive Team where
  | red | yellow
  deriving DecidableEq, Repr

def Team.other : Team → Team
  | .red => .yellow
  | .yellow => .red

/-- R5 (a): the order is kept "until one team scores, after which the team
that most recently scored delivers the first stone". `scorer` is `none` for a
blank end. -/
def nextFirst (first : Team) (scorer : Option Team) : Team :=
  match scorer with
  | some t => t
  | none => first

/-- The last stone belongs to the team that does not deliver first. -/
def lastStone (first : Team) : Team := first.other

/-- Whoever scores gives up last stone. -/
theorem scoring_gives_up_last_stone (first t : Team) : lastStone (nextFirst first (some t)) = t.other := rfl

/-- A blank end keeps last stone where it was. -/
theorem a_blank_end_keeps_last_stone (first : Team) : lastStone (nextFirst first none) = lastStone first := rfl

/-- Mixed doubles, R17 (g): who decides where the positioned stones go in the
next end. II: after a scoring end, the team that did not score. III: after a
blank end, the team that delivered the first stone of that end; but if the
blank came from an equal measure, the decision stays where it was. -/
def nextDecision (first holder : Team) (scorer : Option Team) (equalMeasure : Bool) : Team :=
  match scorer with
  | some t => t.other
  | none => if equalMeasure then holder else first

/-- R17 (i): the team whose stone is in the house (Position B) delivers
second, so the team with the decision can take last stone by choosing B. -/
theorem in_mixed_doubles_a_blank_end_hands_over_the_choice (first : Team) :
    nextDecision first (lastStone first) none false = first ∧ first ≠ lastStone first := by
  cases first <;> decide

/-- So a blank end means opposite things in the two games: in the four-player
game the team with last stone keeps it; in mixed doubles the choice passes to
the other team. -/
theorem blank_ends_differ_between_the_games (first : Team) :
    lastStone (nextFirst first none) = lastStone first
    ∧ nextDecision first (lastStone first) none false ≠ lastStone first := by
  cases first <;> decide

/-! ## Late teams: the table in R12 (k) from one rule

The table gives nine outcomes and a tenth below it. All ten follow from one
rule: at each time limit, an end is counted as played if either team is still
absent, and a team that is present for it while its opponent is absent gets
one point. Lateness is in seconds; the limits are 60 and 900 (the third,
1800, is a forfeit and is not modelled). -/

def limits : List Nat := [60, 900]

/-- Ends counted as played. -/
def endsLost (a b : Nat) : Nat := (limits.filter (fun t => decide (t ≤ a) || decide (t ≤ b))).length

/-- Points to the first team when it is `a` seconds late and its opponent `b`. -/
def pointsTo (a b : Nat) : Nat := (limits.filter (fun t => decide (a < t) && decide (t ≤ b))).length

/-- The table as printed: lateness class 0 (under 1:00), 1 (1:00 to 14:59),
2 (15:00 to 29:59), giving ends counted, points to team 1, points to team 2. -/
def table : Nat → Nat → Nat × Nat × Nat
  | 0, 0 => (0, 0, 0)
  | 1, 0 => (1, 0, 1)
  | 0, 1 => (1, 1, 0)
  | 1, 1 => (1, 0, 0)
  | 2, 0 => (2, 0, 2)
  | 0, 2 => (2, 2, 0)
  | 2, 2 => (2, 0, 0)
  | 1, 2 => (2, 1, 0)
  | 2, 1 => (2, 0, 1)
  | _, _ => (0, 0, 0)

def lateClass (s : Nat) : Nat := if s < 60 then 0 else if s < 900 then 1 else 2

/-- Times on each side of every limit. -/
def samples : List Nat := [0, 59, 60, 61, 899, 900, 901, 1799]

/-- At every sampled pair of times the one rule gives exactly the printed
table, including the mixed case printed under it (one team 1:00 to 14:59 late,
the other 15:00 to 29:59: two ends, one point to the less late team). -/
theorem the_late_table_follows_from_one_rule :
    samples.all (fun a => samples.all (fun b =>
      decide ((endsLost a b, pointsTo a b, pointsTo b a) = table (lateClass a) (lateClass b)))) = true := by
  decide +kernel

/-! ## How many players: R3, C2 (j) and R16 (b) -/

/-- R3 (d): a team may not play with fewer than three players. -/
abbrev rulesOfPlayAllowStart (players : Nat) : Prop := 3 ≤ players

/-- C2 (j): a team must start every game with four players; with approval in
extenuating circumstances it may start with three. -/
abbrev competitionRulesAllowStart (players : Nat) (approved : Bool) : Prop :=
  players = 4 ∨ (players = 3 ∧ approved = true)

/-- The competition rule is the stricter of the two: whatever it allows, R3 allows. -/
theorem competition_start_rule_is_stricter (players : Nat) (approved : Bool) :
    competitionRulesAllowStart players approved → rulesOfPlayAllowStart players := by
  intro h
  cases h with
  | inl h4 => show 3 ≤ players; omega
  | inr h3 => show 3 ≤ players; omega

/-- And strictly so: three players without approval. -/
theorem three_without_approval : rulesOfPlayAllowStart 3 ∧ ¬ competitionRulesAllowStart 3 false := by decide

/-- R16 (b), mixed curling, first sentence: "A team must forfeit any game(s)
in which it fails to have 4 players playing for the entire game." -/
abbrev firstSentenceAllows (endsWithThree : Nat) : Prop := endsWithThree = 0

/-- R16 (b), second sentence: where a player cannot deliver, "a team may
continue play with three players for the remainder of that end and the
following full end". -/
abbrev secondSentenceAllows (endsWithThree : Nat) : Prop := endsWithThree ≤ 2

/-- Read word for word the two sentences disagree: a game with two ends
played three-handed is allowed by the second and forfeited under the first. -/
theorem r16b_sentences_disagree_if_read_literally :
    secondSentenceAllows 2 ∧ ¬ firstSentenceAllows 2 := by decide

/-- They agree only if the second is read as an exception to the first, which
is how R3 (c) II words the same allowance for the four-player game (R3 has no
sentence like the first one). -/
theorem the_first_sentence_is_the_stricter (n : Nat) : firstSentenceAllows n → secondSentenceAllows n := by
  intro h
  show n ≤ 2
  have h' : n = 0 := h
  omega

/-! ## The free guard zone: who is restricted (R6 (b), R17 (e)) -/

/-- Stones are delivered alternately, so the team delivering first throws the odd-numbered stones. -/
def restrictedFor (firstTeam : Bool) (beforeStone : Nat) : Nat :=
  ((List.range (beforeStone - 1)).filter (fun i => if firstTeam then i % 2 == 0 else i % 2 == 1)).length

/-- R6 (b) applies "prior to the delivery of the sixth stone": the first five
stones. Three of them belong to the team delivering first and two to the team
with last stone. In mixed doubles (R17 (e), "prior to the delivery of the
fourth stone") it is two and one. -/
theorem free_guard_zone_restricts_the_first_team_more :
    restrictedFor true 6 = 3 ∧ restrictedFor false 6 = 2
    ∧ restrictedFor true 4 = 2 ∧ restrictedFor false 4 = 1 := by decide

end Curling.Game
