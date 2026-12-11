import Curling.Catalogue
import Curling.Checks
import Curling.Game
import Curling.Reading

/-!
# The Rules of Curling (World Curling, 1 September 2026)

A Lean 4 formalization: every lettered rule in order (`Catalogue`),
mechanical consistency checks (`Checks`), and a few rules written as logic
with proofs of what follows from them (`Game`, not part of the neutral pass),
and a reading of every paragraph with the problems found (`Reading`).

Lean checks only the logic of this formalization. It does not check that the
formalization faithfully captures the rulebook. See README.md.
-/

#print axioms Curling.catalogue_size
#print axioms Curling.count_firm
#print axioms Curling.count_may
#print axioms Curling.count_plain
#print axioms Curling.count_must_and_shall
#print axioms Curling.count_forfeit
#print axioms Curling.letters_run_in_order
#print axioms Curling.dangling_count
#print axioms Curling.contents_pages_are_right
#print axioms Curling.two_conversions_disagree
#print axioms Curling.substitution_tables_add_up
#print axioms Curling.reduction_is_a_fair_share_except_in_ten_end_games
#print axioms Curling.lsd_table_is_feasible
#print axioms Curling.no_slack_with_four_games
#print axioms Curling.scoring_is_worded_two_ways
#print axioms Curling.no_tick_zone_is_used_but_not_defined
#print axioms Curling.house_and_hack_fit_the_smallest_sheet
#print axioms Curling.Game.at_most_one_team_scores
#print axioms Curling.Game.equal_closest_stones_blank_the_end
#print axioms Curling.Game.the_two_wordings_differ_on_a_biter
#print axioms Curling.Game.blank_ends_differ_between_the_games
#print axioms Curling.Game.the_late_table_follows_from_one_rule
#print axioms Curling.Game.competition_start_rule_is_stricter
#print axioms Curling.Game.r16b_sentences_disagree_if_read_literally
#print axioms Curling.Game.free_guard_zone_restricts_the_first_team_more
#print axioms Curling.Reading.every_paragraph_was_read
#print axioms Curling.Reading.problems_found
#print axioms Curling.Reading.undefined_terms
#print axioms Curling.Reading.ambiguous_wordings
#print axioms Curling.Reading.gaps
#print axioms Curling.Reading.inconsistencies
#print axioms Curling.Reading.undefined_terms_are_absent_from_the_glossary
