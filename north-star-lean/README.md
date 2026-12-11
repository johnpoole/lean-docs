# North Star in Lean 4

A Lean 4 formalization of *North Star: Canada's Foreign Policy* (Global Affairs
Canada, December 2026), with a check for internal consistency.

Source: `north-star-canada-foreign-policy.pdf` in this folder. Only the
document's own text and graphics were used. Page numbers are the printed page
numbers (PDF page minus 3).

## Two parts, and why

1. **Neutral pass** (`NorthStar/Catalogue.lean`). Every commitment in the
   document, in page order, with no question chosen in advance.
2. **Targeted tests** (`Commitments`, `Consistency`, `Assumptions`,
   `Findings`). These go deeper on specific questions that were picked
   beforehand from a conversation about the document: how Israel is treated
   relative to China, India and the Gulf states, how "values-based realism"
   weighs values against interests, and the U.S. reliance language. They are
   valid, but they are not a neutral audit, and they were designed by the same
   author who had already written a critique making similar points.

Read part 1 for what the document as a whole commits to. Read part 2 only as
answers to those specific questions.

## Status

**Both parts compiled.** `lake build` succeeded on 2026-12-11 with Lean 4.36.0
(Windows), with no errors or warnings. Part 2 was built first; Part 1
(`Catalogue.lean`) was added and built afterwards.

The `#print axioms` output shows the Part 1 results depend on no axioms at
all. Some Part 2 results depend on `propext`, one of Lean's standard built-in
axioms. No project-specific axiom is used anywhere.

To re-check, run `lake build` in the project folder.

## What Lean does and does not check

Lean checks that the theorems follow from the definitions in these files. It
does not check that the definitions capture what the prose means. Turning a
sentence such as "calibrate the depth of its relationships" into a formula is
a human judgment, and a different reasonable reading could give different
results. Each such judgment is listed below.

## Layout

| File | Contents |
| --- | --- |
| `NorthStar/Catalogue.lean` | Part 1. All 100 entries in page order, their logical forms, counts, and the consistency check |
| `NorthStar/Vocabulary.lean` | Goals, national interests, pillars, principles, capabilities, lines of effort, the two targets, actors, relationship labels, stated attributes |
| `NorthStar/Commitments.lean` | Part 2. `World` (the vocabulary) and `Commitments` (fourteen commitments with more structure than Part 1 gives them) |
| `NorthStar/Consistency.lean` | Part 2. A model of those commitments |
| `NorthStar/Assumptions.lean` | Outside assumptions A1 to A3. Nothing here is from the document |
| `NorthStar/Findings.lean` | Part 2. The Israel comparison and the vagueness results |

## Part 1: the neutral pass

**Method.** Every sentence where Canada says it "will" do something is an
entry, in the order it appears, plus the normative statements phrased another
way ("not isolation", "does not signal endorsement") and the three stated
targets. Each entry has its printed page, a short quote and a logical form. A
plain commitment is a single proposition. Conditionals and negative
statements keep their structure.

**Results** (each is a Lean theorem in `Catalogue.lean`):

| Measure | Count | Theorem |
| --- | --- | --- |
| Entries | 100 | `catalogue_size` |
| Use "will" as a commitment | 91 | `count_will` |
| Plain positive commitments (no condition, no negation) | 88 | `count_positive` |
| Contain a conditional ("where X, we will Y") | 7 | `count_conditional` |
| Contain a negation | 6 | `count_negative` |
| State a number | 3 | `count_with_number` |
| State a date or deadline | 3 | `count_with_date` |
| Name a specific country, region or institution | 29 | `count_naming_counterpart` |

- **No contradiction.** `catalogue_satisfiable`: one assignment makes all 100
  entries true.
- **Why none was possible.** `positive_true`: positive commitments can never
  contradict each other at this level, in any document. 88 of the 100 entries
  are positive. Only the other 12 could produce a contradiction.
- **Where entries interact.** `only_engagement_is_mixed`: across the whole
  catalogue, exactly one proposition appears both as something promised and
  as a condition or negation: "Canada remains engaged". Those uses do not
  conflict.
- **Measurability.** The three entries with a number are the same three with
  a date: $1 trillion in investment over five years (p.13), $600 billion in
  non-U.S. exports by 2035 (p.13), and the path to NATO's 5% pledge by 2035
  (p.16). The other 97 state neither.

**The 12 entries that are not plain positive commitments:**

| Page | Quote | Form |
| --- | --- | --- |
| 1 | "nor can Canada afford to be overly reliant on any one partner" | negation |
| 3 | "Where interests align, we will deepen cooperation" | conditional |
| 3 | "where they diverge, we will remain engaged ... managing risks with guardrails" | conditional |
| 5 | "best built through engagement and partnerships - not isolation" | negation |
| 5 | "The answer is not to abandon the rule of law, but to strengthen it" | negation |
| 5 | "Engagement with states whose values may differ from our own does not signal endorsement" | conditional and negation |
| 7 | "Greater strategic autonomy does not mean isolation." | negation |
| 10 | "Where differences are significant and our interests are at stake, we will engage" | conditional |
| 13 | "Where Canadian and U.S. interests align, we will develop joint initiatives" | conditional |
| 13 | "Where our interests diverge, Canada will resolutely advance Canadian priorities and values." | conditional |
| 17 | "our resources are finite and ... cannot be spread thinly across every issue" | negation |
| 18 | "Where we see mutual interests with other middle or emerging powers, we will find ways to invest together" | conditional |

**Limits of Part 1.**

- Each plain commitment is its own proposition, so the 88 are treated as
  independent. Commitments that could pull against each other in practice
  (competing for budget or attention, say) do not register as contradictions.
  Showing such a conflict needs an assumption about what the words mean, and
  choosing that assumption is a judgment. Part 1 makes none.
- Deciding what counts as a commitment and where a sentence starts and ends
  was done by hand. So were the three flags (number, date, named
  counterpart).
- "Will" sentences that predict or describe were left out as non-commitments:
  p.1 "Achieving these goals will require discipline"; p.2 "this document
  will be a guiding light"; p.3 "This will expand opportunities"; p.7
  "Greater strategic autonomy will make Canada more resilient"; p.10 "This
  will mean strengthening Canada's presence"; p.11 "China will continue to
  shape the strategic landscape"; p.13 "These investments will reinforce
  Canada's independence"; p.14 "New ports, mines, and energy corridors ...
  will drive growth" and "Proposed legislation will accelerate projects";
  p.17 "This work will require sustained coordination"; p.19 "This will
  strengthen the national capabilities". Also left out: p.1 "may require
  forgoing quick wins", which is a possibility, not a commitment.

# Part 2: targeted tests

Everything from here to the end concerns Part 2.

## What was formalized

Structure (all from the text and the graphics on pp.4 and 6): 2 goals, 5
national interests, 3 pillars, 4 principles, 8 strategic capabilities (plus
the 5 emerging-technology examples in footnote 1), 6 lines of effort, and the
two numeric targets on p.13.

Commitments (`Commitments` in `Commitments.lean`):

| Field | Page | Text |
| --- | --- | --- |
| `calibration` | 5, 10 | "calibrate the depth of its relationships according to shared interests and values" |
| `noEndorsement` | 5 | engagement "does not signal endorsement" |
| `alignDeepen` | 3 | "Where interests align, we will deepen cooperation" |
| `divergeEngage` | 3 | "where they diverge, we will remain engaged ... managing risks with guardrails" |
| `usMostImportant` | 12 | "most important bilateral relationship" |
| `noOverReliance` | 1, 7 | not "overly reliant on any one partner" |
| `notIsolated` | 5, 7 | "not isolation" |
| `diversifyAndDeepen` | 12 | diversify "in certain areas while deepening collaboration with the United States in others" |
| `deepenEurope` | 10 | "deepen cooperation with our European partners" |
| `deepenIndia` | 11 | "We will deepen cooperation with India" |
| `chinaEngageWithGuardrails` | 11 | "pragmatic engagement ... appropriate domestic guardrails" |
| `engageGulf` | 11 | "deepen engagement with the region" |
| `twoState` | 12 | "advance a negotiated two-state solution" |
| `addressUndermining` | 12 | "address actions that undermine peace" |

Relationship labels (`labels` in `Vocabulary.lean`): United States "most
important bilateral relationship"; Europe "cornerstone partner" and a
Strategic Partnership Agreement; India "trusted partner" and Strategic
Partnership; ASEAN Strategic Partnership; China Strategic Partnership; Gulf
states "strategic partners"; Mexico "trusted" and "long-standing partner";
Israel, Africa, Latin America and the Caribbean, and Ukraine: none of these
labels.

## Interpretive judgments made in the formalization

These are readings of the text, not outside facts, but they are still choices.

1. **"Calibrate" is read as an ordering.** If actor B shares at least as much
   as A on values and on interests, B's relationship is at least as deep. This
   is the weakest ordering pp.5 and 10 support. It says nothing when one actor
   is higher on values and the other on interests.
2. **Depth, shared values, shared interests and importance are numbers.** The
   document gives no scale. Only their order is used.
3. **"Importance" and "depth" are separate.** The document calls the U.S.
   relationship the most important; it does not say the deepest.
4. **Stated attributes are coded by hand** (`stated` in `Vocabulary.lean`),
   each with its quote. For example, "largest democracy" is treated as a
   description of India, not a statement that values are shared.
5. **Areas and peace-undermining actions are indexed abstractly**, because the
   document lists neither.

## Results of the targeted tests

**Contradictions found in the document's own commitments: none.**
`consistent` and `no_contradiction` exhibit a world satisfying all fourteen
commitments, so `False` is not derivable from them.

This is a weak result, and the reason matters: the commitments are loose
enough that almost any state of affairs satisfies them. Consistency here
mostly reflects vagueness, not rigor.

**Israel versus China, India and the Gulf states: undetermined.**

- `israel_can_be_shallower` and `israel_can_be_deeper`: there are worlds
  satisfying every commitment where the Israel relationship is shallower than
  all three, and worlds where it is deeper. `israel_depth_undetermined` states
  this for China.
- The cause: the calibration principle takes shared values and interests as
  input, and the document states nothing about either for Israel
  (`israel_only_silent`: under the hand coding, Israel is the only actor with
  no label and no stated attribute). The principle has nothing to work on.
- The document also never says its labels reflect depth, so the labeling does
  not connect to the calibration principle without an added assumption.

**A conflict appears only with two outside assumptions together.**

- `conflict_needs_two_assumptions` (and `conflict_china`, `conflict_india`,
  `conflict_gulf`): commitments + A1 + A2 give `False`. Minimal set:
  `calibration` (p.5), A1, A2.
- `a1_alone_is_consistent`, `a2_alone_is_consistent`: each assumption alone is
  compatible with the commitments, so both are needed.
- `implicit_ranking`: commitments + A1 imply that Israel shares strictly less
  than each labelled actor on values or on interests. If labels do track
  depth, the labeling carries that unstated claim.

**Values-based realism weighting: undetermined.** `weighting_undetermined`
fixes the facts (one actor higher on values, another higher on interests) and
shows both depth orderings satisfy every commitment.

**U.S. "most important" versus "not overly reliant": consistent as written.**
They collide only under A3 (`us_tension_needs_assumption`).

## Outside assumptions (none are in the document)

| Name | Statement | Results that depend on it |
| --- | --- | --- |
| A1 `LabelTracksDepth` | A labelled actor has a strictly deeper relationship than an unlabelled one | `conflict_*`, `implicit_ranking` |
| A2 `IsraelSharesAtLeastAsMuchAs x` | Israel shares at least as much as `x` on values and on interests. A contested factual premise, included only to show what follows from it | `conflict_*` |
| A3 `MostImportantMeansOverReliant` | The strictly most important relationship is one Canada is overly reliant on. Deliberately strong | `us_tension_needs_assumption` |

No theorem uses an assumption without naming it as a hypothesis. The
`#print axioms` lines in `NorthStar.lean` show during the build that no
project-specific axiom is used anywhere.

## Too vague to formalize without adding assumptions

- **"Guardrails"** (pp.3, 10, 11). Never defined. It is an uninterpreted
  predicate here, so it constrains nothing.
- **Values versus interests weighting** (p.5). No rule for when they pull
  apart. See `weighting_undetermined`.
- **"Overly reliant"** (pp.1, 7). No threshold.
- **"Trusted partner"** (throughout). No criteria for who qualifies.
- **"Address actions that undermine peace"** (p.12). No actor and no action
  named.
- **"Variable geometry", "practical action"** (p.5). Method statements with no
  testable content.
- **"Middle power"** (p.5). Defined by description, with no membership test.

## Not formalized

- Descriptive and promotional claims (sources of Canadian power, pp.7-9).
- The defence, trade and international-assistance sections beyond the two
  numeric targets. They are statements of intent with no conditions that could
  conflict.
- Named but undefined initiatives: "Alliance for the Future", "NATO 3.0", the
  "strategic crescent".
- The implementation page (p.19), which assigns ministers and states no
  testable commitment.
