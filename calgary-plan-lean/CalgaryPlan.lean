import CalgaryPlan.Catalogue
import CalgaryPlan.Checks

/-!
# The Calgary Plan (City of Calgary, Draft, May 2026)

A Lean 4 formalization: every lettered policy in order (`Catalogue`) and
mechanical consistency checks (`Checks`).

Lean checks only the logic of this formalization. It does not check that the
formalization faithfully captures the document. See README.md.
-/

-- Printed during `lake build`: which axioms each headline result depends on.
#print axioms CalgaryPlan.catalogue_size
#print axioms CalgaryPlan.count_must
#print axioms CalgaryPlan.count_should
#print axioms CalgaryPlan.count_may
#print axioms CalgaryPlan.count_no_defined_word
#print axioms CalgaryPlan.count_must_and_should
#print axioms CalgaryPlan.count_must_with_condition
#print axioms CalgaryPlan.sections_not_starting_at_a
#print axioms CalgaryPlan.dangling_count
#print axioms CalgaryPlan.skeletal_roads_cites_two_maps
#print axioms CalgaryPlan.two_areas_have_two_names
#print axioms CalgaryPlan.minimum_density_agrees
#print axioms CalgaryPlan.scales_overlap_as_worded
#print axioms CalgaryPlan.park_target_is_below_the_policy
#print axioms CalgaryPlan.indicators_move_one_way
#print axioms CalgaryPlan.one_pair_differs_in_strength
#print axioms CalgaryPlan.intro_must_without_must_policy
