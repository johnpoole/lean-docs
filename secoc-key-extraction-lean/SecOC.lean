import SecOC.Catalogue
import SecOC.Checks
import SecOC.Reading
import SecOC.Model
import SecOC.Autosar
import SecOC.Repo
import SecOC.She

/-!
# Extracting SecOC keys from a 2021 Toyota RAV4 Prime — a Lean 4 formalization

Source: Willem Melching, "Extracting Secure Onboard Communication (SecOC) keys
from a 2021 Toyota RAV4 Prime", I CAN Hack, 1 March 2024.

* `Catalogue` — every unit of the article in order, with a form computed by
  script, and coverage counts.
* `Checks` — the article's own concrete numbers checked for internal agreement
  (SecOC field widths, the payload layout, the UDS identifiers).
* `Reading` — a plain-language restatement of every unit and the problems found.
* `Model` — not part of the neutral pass: three of the article's security
  claims written as logic, with outside assumptions named as hypotheses.
* `Autosar`, `Repo`, `She` — not part of the neutral pass: premise cross-checks
  of the article's figures against outside sources (the AUTOSAR SecOC PRS, the
  companion exploit code, and the AUTOSAR SHE standard), read by hand.

Lean checks only the logic of this formalization. It does not check that the
formalization captures the article. Units were extracted by script; the field
widths, offsets and identifiers in `Checks` and the models in `Model` were typed
by hand. See README.md. Every result below assumes Lean's own logic is sound,
which Lean cannot certify from inside.
-/

-- Catalogue and coverage
#print axioms SecOC.catalogue_size
#print axioms SecOC.count_spec
#print axioms SecOC.count_reference
#print axioms SecOC.count_narrative
#print axioms SecOC.forms_partition
#print axioms SecOC.count_units_with_a_footnote_marker
#print axioms SecOC.sections_run_in_order

-- Checks
#print axioms SecOC.mac_input_fields_fill_96_bits
#print axioms SecOC.secured_message_is_eight_bytes
#print axioms SecOC.truncated_fv_window_matches_the_message
#print axioms SecOC.secured_message_fits_a_can_frame
#print axioms SecOC.upload_is_four_kib
#print axioms SecOC.cmac_ends_the_block
#print axioms SecOC.crc_covers_up_to_the_cmac
#print axioms SecOC.header_offsets_are_16_apart
#print axioms SecOC.addresses_agree
#print axioms SecOC.update_uses_seven_distinct_sids
#print axioms SecOC.temp_key_ids_are_eight_consecutive
#print axioms SecOC.security_access_response_sid

-- Reading
#print axioms SecOC.Reading.every_unit_was_read
#print axioms SecOC.Reading.problems_found
#print axioms SecOC.Reading.undefined_terms_count
#print axioms SecOC.Reading.ambiguous_wordings
#print axioms SecOC.Reading.gaps
#print axioms SecOC.Reading.inconsistencies
#print axioms SecOC.Reading.every_undefined_term_has_an_outside_source
#print axioms SecOC.Reading.undefined_terms_outside_source

-- AUTOSAR cross-check (targeted, outside standard)
#print axioms SecOC.Autosar.data_id_width_matches_autosar
#print axioms SecOC.Autosar.secured_pdu_field_count_matches_autosar
#print axioms SecOC.Autosar.mac_truncation_matches_profile3
#print axioms SecOC.Autosar.truncated_fv_size_matches_profile3
#print axioms SecOC.Autosar.prescriptive_sizes_match_spec
#print axioms SecOC.Autosar.truncated_fv_position_is_open
#print axioms SecOC.Autosar.full_fv_differs_from_profile3

-- Companion exploit code cross-check (targeted, outside source)
#print axioms SecOC.Repo.entrypoint_offset_matches_code
#print axioms SecOC.Repo.crc_fields_offset_matches_code
#print axioms SecOC.Repo.crc_window_matches_code
#print axioms SecOC.Repo.upload_size_matches_code
#print axioms SecOC.Repo.upload_address_matches_code
#print axioms SecOC.Repo.security_access_directions_disagree
#print axioms SecOC.Repo.derivation_and_payload_use_different_modes

-- AUTOSAR SHE cross-check (targeted, outside standard)
#print axioms SecOC.She.counter_width_matches_states
#print axioms SecOC.She.key_update_counter_is_monotonic
#print axioms SecOC.She.cmac_width_matches_she

-- Model (Part 3, targeted)
#print axioms SecOC.Model.attacker_with_secret_logs_in
#print axioms SecOC.Model.seed_determines_the_key
#print axioms SecOC.Model.symmetric_tag_is_forgeable_after_firmware_dump
#print axioms SecOC.Model.asymmetric_signature_not_forgeable_from_firmware
#print axioms SecOC.Model.hsm_oracle_breaks_authenticity
#print axioms SecOC.Model.oracle_attack_uses_no_key
