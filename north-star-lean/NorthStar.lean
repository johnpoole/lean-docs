import NorthStar.Vocabulary
import NorthStar.Commitments
import NorthStar.Consistency
import NorthStar.Assumptions
import NorthStar.Findings
import NorthStar.Catalogue

/-!
# North Star: Canada's Foreign Policy (Global Affairs Canada, December 2026)

A Lean 4 formalization of the document's structure and normative commitments,
with a consistency check. Page numbers are the document's printed page numbers.

Two parts:
* `Catalogue` is the neutral pass: every commitment in page order, with no
  question chosen in advance.
* `Commitments`, `Consistency`, `Assumptions` and `Findings` go deeper on
  specific questions that were chosen in advance. See README.md.

Lean checks only the logic of this formalization. It does not check that the
formalization faithfully captures the prose.
-/

-- Printed during `lake build`: which axioms each headline result depends on.
#print axioms NorthStar.catalogue_satisfiable
#print axioms NorthStar.positive_true
#print axioms NorthStar.only_engagement_is_mixed
#print axioms NorthStar.count_with_number
#print axioms NorthStar.consistent
#print axioms NorthStar.no_contradiction
#print axioms NorthStar.israel_depth_undetermined
#print axioms NorthStar.conflict_needs_two_assumptions
#print axioms NorthStar.implicit_ranking
#print axioms NorthStar.weighting_undetermined
#print axioms NorthStar.us_tension_needs_assumption
