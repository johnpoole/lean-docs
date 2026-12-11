import Guidebook.Structure
import Guidebook.Catalogue
import Guidebook.Checks

/-!
# The Guidebook for Great Communities (City of Calgary, proposed March 2020)

A Lean 4 formalization: the classification system and stated numbers
(`Structure`), every lettered policy in order (`Catalogue`), and mechanical
consistency checks (`Checks`).

Lean checks only the logic of this formalization. It does not check that the
formalization faithfully captures the document. See README.md.
-/

-- Printed during `lake build`: which axioms each headline result depends on.
#print axioms Guidebook.catalogue_size
#print axioms Guidebook.count_strict
#print axioms Guidebook.count_should_not_strict
#print axioms Guidebook.count_no_defined_force
#print axioms Guidebook.count_no_defined_force_strict_reading
#print axioms Guidebook.count_literal_mandatory
#print axioms Guidebook.zones_add_up
#print axioms Guidebook.dangling_count
#print axioms Guidebook.intent_stronger_than_policy
#print axioms Guidebook.readings_2_27_differ
#print axioms Guidebook.applicability_sources_agree
#print axioms Guidebook.one_wording_mismatch
#print axioms Guidebook.no_gap_in_scales
#print axioms Guidebook.vehicle_oriented_at_high_activity
