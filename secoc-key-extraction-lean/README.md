# SecOC key extraction — a Lean 4 formalization

A Lean 4 project that catalogues, checks and reads Willem Melching's blog post
**"Extracting Secure Onboard Communication (SecOC) keys from a 2021 Toyota RAV4
Prime"** (I CAN Hack, 1 March 2024,
<https://icanhack.nl/blog/secoc-key-extraction/>).

The post is a technical write-up of a hardware/firmware attack, not a policy or
planning document. The process is the same one used for the other projects in
this repository (see `../PROCESS.md`): read the whole source, catalogue it
neutrally, check its internal numbers, read every unit for meaning, and write a
few targeted claims as logic — kept separate and labelled.

## Scope and what the formalizer chose

- **The unit** is the post's own: one paragraph or one list item, in document
  order, from the first sentence of the introduction to the last footnote —
  68 units in 9 sections. Figure titles are not units; the five content figures
  were read for the premise check.
- The post **defines no directive words and has no glossary**, so units are not
  sorted by "must/shall/may". Each is sorted by a neutral form computed by
  script: `spec` (states a hex literal or a width a check can test),
  `reference` (points outside the post to a standard, tool, repository or
  person) or `narrative`.
- **Which checks to run, which claims to model, and how to read each** were the
  formalizer's choices. The checks cover the SecOC field widths, the uploaded
  payload's layout, and the UDS identifiers. The models cover three claims:
  security access, the symmetric-vs-asymmetric "two mistakes", and the HSM
  signing oracle.

## Status

Build: run `lake build` with the toolchain in `lean-toolchain`
(`leanprover/lean4:v4.36.0`). The results page is generated from the build log
by `../tools/build_viewer.py`; until a build has passed, the page is marked
"Not built yet" and nothing here should be called checked.

## What Lean checks, and what it does not

Lean checks **the logic of this formalization**: that the counts are what the
scripts computed, that the field widths and offsets agree with each other, and
that the modelled claims follow from their definitions and stated hypotheses.

Lean does **not** check that the formalization matches the post. In particular,
coded by hand and unchecked by Lean:

- the SecOC field widths, payload offsets and sizes, and UDS identifiers in
  `Checks.lean`, typed from the post's text and figures;
- the restatements and problems in `viewer/analysis.py`;
- the abstract models in `Model.lean`, including the outside assumptions A2 and
  A3.

The models use a deliberately abstract block cipher (any family of bijections),
so the Part 3 results hold for any such cipher and say **nothing about AES's
strength**.

## Results

Coverage is reported by depth: **68 units counted**, **68 read and restated**,
and the subset below turned into logic.

### Part 1 — catalogue (`SecOC/Catalogue.lean`)
- `catalogue_size` — 68 units.
- `count_spec`, `count_reference`, `count_narrative`, `forms_partition` —
  16 state a testable value, 13 point outside, 39 are narrative; every unit in
  exactly one form.
- `sections_run_in_order` — the units are in document order.

### Part 2 — the post's numbers checked (`SecOC/Checks.lean`)
- `mac_input_fields_fill_96_bits` — Message ID 16 + Payload 32 + FV 48 = 96.
- `secured_message_is_eight_bytes` — Payload 32 + Truncated FV 4 + Truncated
  authenticator 28 = 64 bits = 8 bytes; truncated authenticator = 28 bits.
- `truncated_fv_window_matches_the_message` — the 4-bit truncated-FV window on
  the FV figure matches the 4-bit field in the message; Reset Flag = 2 bits.
- `upload_is_four_kib`, `cmac_ends_the_block`, `crc_covers_up_to_the_cmac`,
  `header_offsets_are_16_apart`, `addresses_agree` — the 0x1000 payload layout
  is self-consistent.
- `update_uses_seven_distinct_sids`, `temp_key_ids_are_eight_consecutive`,
  `security_access_response_sid` — the UDS identifiers.

### Part 4 — every unit read (`SecOC/Reading.lean`)
- `every_unit_was_read` — all 68 restated.
- `problems_found` — 15 problems across 14 units (6 ambiguous/typo, 7 gap,
  2 inconsistent; 0 undefined-with-no-source).
- `every_undefined_term_has_an_outside_source`,
  `undefined_terms_outside_source` — 12 undefined terms, each defined by an
  outside source, 6 of them cited in the post.

### Part 3 — the security claims as logic (`SecOC/Model.lean`, targeted)
- `attacker_with_secret_logs_in`, `seed_determines_the_key` — security access.
- `symmetric_tag_is_forgeable_after_firmware_dump` — the main mistake; no
  outside assumption.
- `asymmetric_signature_not_forgeable_from_firmware` — the fix; uses **A2**
  (the private key is not in the firmware).
- `hsm_oracle_breaks_authenticity`, `oracle_attack_uses_no_key` — uses **A3**
  (the HSM signs any message presented by on-ECU code).

`SecOC.lean` runs `#print axioms` on every result listed on the page.

## Limits

- This is a check of the post's wording, numbers and reasoning — **not** a
  re-run of the research and not a test of any vehicle.
- A consistency result on the post's own figures is weak evidence: it shows the
  post does not contradict its own numbers, not that the numbers are right, nor
  that they match the figures (the figures were read by a human, and the FV
  figure's internal bit boundaries are imprecise — see the reading of §2.1).
- The Part 3 results depend on the hand-written models and, for two of them, on
  the outside assumptions A2 and A3, shown beside each result on the page.
- Every result also assumes **Lean's own logic is sound**, which Lean cannot
  certify from inside.

## Layout

```
SecOC.lean            root: imports, and #print axioms for every page result
SecOC/Catalogue.lean  the 68 units and coverage counts   (generated)
SecOC/Checks.lean     the post's numbers, checked         (generated)
SecOC/Reading.lean    the unit-by-unit reading            (generated)
SecOC/Model.lean      the three security claims as logic  (hand-written)
viewer/extract.py     reads the saved blog HTML into units
viewer/build.py       classifies units, checks every quote against the post
viewer/analysis.py    restatement and problems for every unit (hand-written)
viewer/sl_lean.py     generates Catalogue.lean and Checks.lean
viewer/reading.py     generates Reading.lean
viewer/viewer_data.py the data for the two results pages
viewer/index.html     the detailed results page           (generated)
viewer/plain.html     the plain-language page             (generated)
```
