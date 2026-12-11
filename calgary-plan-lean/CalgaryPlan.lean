import CalgaryPlan.Catalogue
import CalgaryPlan.Checks
import CalgaryPlan.AppendixA
import CalgaryPlan.MGA
import CalgaryPlan.Decomposed
import CalgaryPlan.Rules
import CalgaryPlan.Hierarchy
import CalgaryPlan.Language
import CalgaryPlan.Averaging

/-!
# The Calgary Plan (City of Calgary, Draft, May 2026)

A Lean 4 formalization: every lettered policy in order (`Catalogue`) and
mechanical consistency checks (`Checks`), plus a comparison with the
separately supplied Appendix A (`AppendixA`), which is not part of the neutral
pass.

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
#print axioms CalgaryPlan.AppendixA.shall_is_not_defined_by_the_plan
#print axioms CalgaryPlan.AppendixA.guidebook_terms_absent_from_plan
#print axioms CalgaryPlan.AppendixA.guidebook_points_to_the_old_plans
#print axioms CalgaryPlan.AppendixA.density_minimums_differ
#print axioms CalgaryPlan.AppendixA.station_intensity_differs
#print axioms CalgaryPlan.AppendixA.three_matched_policies_differ_in_strength
#print axioms CalgaryPlan.MGA.every_required_item_has_a_section
#print axioms CalgaryPlan.MGA.no_policy_names_sour_gas
#print axioms CalgaryPlan.MGA.reserve_within_cap_but_firmer
#print axioms CalgaryPlan.MGA.the_city_must_count
#print axioms CalgaryPlan.Decomposed.should_is_must_on_fewer_sites
#print axioms CalgaryPlan.Decomposed.must_if_feasible_is_should
#print axioms CalgaryPlan.Decomposed.location_does_not_settle_the_target
#print axioms CalgaryPlan.Decomposed.light_density_follows_from_asp_density
#print axioms CalgaryPlan.Decomposed.plan_density_meets_guidebook
#print axioms CalgaryPlan.Decomposed.guidebook_density_is_not_enough
#print axioms CalgaryPlan.Decomposed.plan_station_target_meets_guidebook
#print axioms CalgaryPlan.Rules.impliesB_sound
#print axioms CalgaryPlan.Rules.conflictB_sound
#print axioms CalgaryPlan.Rules.plan_rules_can_always_be_met
#print axioms CalgaryPlan.Rules.reserve_conflict_on_small_parcels
#print axioms CalgaryPlan.Rules.no_reserve_conflict_under_the_other_reading
#print axioms CalgaryPlan.Rules.a_model_exists_for_every_area_type
#print axioms CalgaryPlan.Rules.all_findings
#print axioms CalgaryPlan.Rules.exactly_one_conflict
#print axioms CalgaryPlan.Hierarchy.no_area_structure_plan_contains_22
#print axioms CalgaryPlan.Hierarchy.no_area_structure_plan_has_a_small_subdivision
#print axioms CalgaryPlan.Hierarchy.outline_plan_inherits
#print axioms CalgaryPlan.Language.conditional_firm_is_expected
#print axioms CalgaryPlan.Language.same_word_different_force
#print axioms CalgaryPlan.Language.appendix_shall_has_no_defined_force
#print axioms CalgaryPlan.Averaging.plan_implies_guidebook_average
#print axioms CalgaryPlan.Averaging.a_low_neighbourhood_needs_a_high_one
