# Viewer data for this project. Used by tools/build_viewer.py at the repo root.
import os, sys, io, contextlib
HERE = os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0, HERE)
with contextlib.redirect_stdout(io.StringIO()):
    import build as B
    import reading as R
ENT, ST = B.ENT, B.ST
RS = R.ST
KL = dict(undefined='Not defined', ambiguous='Reads two ways, or a slip', gap='Left out, or marked unknown', inconsistent='Two places disagree')

# attach reading
from analysis import ANALYSIS
for e in ENT:
    e['plain'], e['issues'] = ANALYSIS[e['n']]

# section groups, in document order
groups = []
for e in ENT:
    if e['sec'] not in groups: groups.append(e['sec'])

entries = [dict(n=e['n'], g=groups.index(e['sec']), ref=e['ref'], page=e['top'],
                where=f"\u00a7{e['sec']} ({e['title']})", quote=e['quote'], form=e['form'], plain=e['plain'],
                problems=[dict(kind=k, label=KL[k], note=n) for k, n in e['issues']],
                flags=dict(problem=bool(e['issues']), spec=e['form'] == 'spec', hasHex=e['hasHex'],
                           hasWidth=e['hasWidth'], isItem=e['kind'] == 'li', note=bool(e['notes'])))
           for e in ENT]
N = ST['N']

TITLE = 'SecOC key extraction in Lean'
SEARCH = "An interactive viewer for a Lean 4 formalization of I CAN Hack's blog post on extracting SecOC keys from a 2021 Toyota RAV4 Prime. It shows every unit of the post as a mark by section, the internal-number checks Lean ran (SecOC field widths, the payload layout, UDS identifiers), the problems found on a close reading, and the post's security claims proved as logic."

def data(BUILT):
  return dict(
 meta=dict(title="SecOC key extraction in Lean",
   subtitle="A Lean 4 formalization of \u201cExtracting SecOC keys from a 2021 Toyota RAV4 Prime\u201d (Willem Melching, I CAN Hack, 1 March 2024)",
   pills=[f"{N} units read from the post", "Every quote checked against the post"],
   caveat="Lean checks the logic of this formalization. It does not check that the formalization captures the post. Units were extracted by script; the SecOC field widths, payload offsets and identifiers, and the security models, were typed by hand from the post and its figures."),
 tiles=[dict(value=str(N), label=f"units: {ST['paras']} paragraphs and {ST['items']} list items, across {ST['topSections']} sections"),
        dict(value=str(ST['spec']), label="state a concrete value a check can test (a hex literal or a width)"),
        dict(value=str(ST['reference']), label="point outside the post: a standard, tool, repository or person"),
        dict(value=str(ST['narrative']), label="are narrative: motivation or method"),
        dict(value=str(RS['withProblem']), label=f"units with a problem found on reading, {RS['problems']} problems in all")],
 strip=dict(title="Every unit, by section",
   note="One mark per unit, stacked on its section. Grey marks are narrative. Select a mark to read its opening words and the plain-language restatement.",
   tableLabel="Show all units as a table", axisLabel="Section", groups=groups, rotate=True, minStep=10,
   ring=dict(flag="problem", label="A problem was found")),
 forms=[dict(key="spec", label="States a value", color="neg", symbol="square"),
        dict(key="reference", label="Points outside", color="cond", symbol="diamond"),
        dict(key="narrative", label="Narrative", color="plain", symbol="circle")],
 filters=[dict(label="All"), dict(label="States a value", form="spec"), dict(label="Points outside", form="reference"),
          dict(label="Narrative", form="narrative"), dict(label="Has a problem", flag="problem"),
          dict(label="Has a hex value", flag="hasHex"), dict(label="States a width", flag="hasWidth"),
          dict(label="List item", flag="isItem"), dict(label="Carries a footnote", flag="note")],
 flagLabels=[dict(key="problem", label="A problem was found on reading it", short="Problem"),
             dict(key="spec", label="States a concrete value", short="Value"),
             dict(key="hasHex", label="Contains a hex literal", short="Hex"),
             dict(key="hasWidth", label="States a width in bits, bytes or kb", short="Width"),
             dict(key="isItem", label="A list item", short="List item"),
             dict(key="note", label="Carries a footnote marker", short="Footnote")],
 entries=entries,
 defaultEntry=1,
 notes=dict(proved="Each line is a theorem in the project. Dashed chips mark a result that rests on something typed by hand or on an outside assumption. Select a line to see what it rests on in the diagram below.",
            deps="Left: what the result rests on. Right: results. A dashed box is something other than the post's own text.",
            axiomsPending="Lean axioms: pending build"),
 parts=[dict(id=1, title="Part 1: the catalogue", note="Every unit of the post in order. The post defines no directive words, so units are sorted by a neutral form computed by script: does the unit state a value a check can test, point outside the post, or neither."),
        dict(id=2, title="Part 2: the post's numbers checked", note="The post's own concrete figures, checked for internal agreement: the SecOC field widths, the payload layout, the UDS identifiers. Which checks to run was the formalizer's choice."),
        dict(id=4, title="Part 4: every unit read", note="Each unit was restated in plain words and any problem written down: a term nothing defines, wording that reads two ways or a slip, something left out or marked unknown, or two places that disagree. The reading was done by hand by Claude; Lean checks only that every unit has an entry and the counts. Marked units in the strip above carry a ring."),
        dict(id=3, title="Part 3: the security claims as logic", note="Not part of the neutral pass. Three of the post's security claims are written as definitions over an abstract model and Lean proves what follows. Which claims to model and how to read each was the formalizer's choice; two results add an outside assumption, shown beside them."),
        dict(id=5, title="Part 5: cross-check against AUTOSAR", note="Not part of the neutral pass. The post's message-level numbers checked against the AUTOSAR SecOC Protocol spec (R20-11), the standard it names only generically. Each result compares a post number (from Part 2) with an AUTOSAR figure typed by hand from the spec: Lean checks the two numbers agree, not that either matches the PDF. The one thing AUTOSAR does NOT fix is the Freshness Value's internal layout (section 5.1.1 leaves it to the implementer), so the imprecise counter boundaries flagged in \u00a72.1 are Toyota's design and cannot be settled from the standard \u2014 that is recorded in the reading, not asserted as a theorem.")],
 inputs=[dict(id="doc", kind="document", short="the post", label="The post's own text, read by script"),
         dict(id="H1", kind="hand", short="H1", label="Figures and values typed by hand",
              text="The SecOC field widths, the payload offsets and sizes, and the UDS identifiers in Part 2 were typed by hand from the post's text and figures (SecOC/Checks.lean). Lean checks that these figures agree with each other. It cannot check the typing, nor that they match the figures."),
         dict(id="RP", kind="hand", short="the reading", label="A reading of each unit, by hand",
              text="viewer/analysis.py holds a plain-language restatement of every unit and the problems found in it. This is judgement, not computation. A different reader could find more or fewer. An independent second reader checked the Part 3 readings against the post."),
         dict(id="RD", kind="hand", short="readings", label="How each claim was modelled",
              text="Each definition in SecOC/Model.lean is one reading of a claim in the post, kept abstract (a block cipher is any family of bijections). The results hold for those readings and for any such cipher; they say nothing about AES's strength."),
         dict(id="A2", kind="assumption", short="A2", label="A2: the private key is not in the firmware",
              text="For the asymmetric-signature result: the firmware holds only the public verification key, not the private signing key. The post recommends this (section 7); it is standard practice, not something the post proves. Passed to the theorem as a hypothesis."),
         dict(id="A3", kind="assumption", short="A3", label="A3: the HSM signs any message",
              text="For the HSM-oracle result: code running on the ECU can ask the HSM to produce a valid tag for any message, with no per-message authorization. This is the post's claim (section 8). Passed to the theorem as a hypothesis."),
         dict(id="UDS", kind="assumption", short="UDS", label="UDS response convention (ISO 14229)",
              text="A UDS positive-response service ID is the request ID plus 0x40 (so 0x27 is answered by 0x67). This is an outside standard the post cites (footnote 4), not a fact the post states numerically."),
         dict(id="PRS", kind="assumption", short="PRS", label="AUTOSAR SecOC Protocol spec (R20-11)",
              text="The AUTOSAR SecOC Protocol Requirements Specification, R20-11 (AUTOSAR_PRS_SecOcProtocol.pdf). The post names AUTOSAR only generically. The requirement IDs and figures were typed by hand from the spec; Lean checks the numeric correspondence, not that the post's ECU in fact follows AUTOSAR.")],
 results=[
  dict(id="r1", part=1, name="catalogue_size", short=f"{N} units in {ST['topSections']} sections", text=f"The post has {N} catalogued units: {ST['paras']} paragraphs and {ST['items']} list items (the Freshness Value fields, the findings, the update-procedure steps, the summary and the footnotes), from the introduction to the last footnote. The section numbers never decrease down the list, so the units are in document order.", uses=["doc"]),
  dict(id="r2", part=1, name="count_spec", short=f"{ST['spec']} units state a testable value", text=f"Of {N} units, {ST['spec']} state a concrete value a check can test (a hex literal or a width in bits, bytes or kb), {ST['reference']} point outside the post to a named standard, tool, repository or person, and {ST['narrative']} are narrative. Every unit falls in exactly one of the three, computed by script from the unit's own text.", uses=["doc"]),
  dict(id="r3", part=1, name="sections_run_in_order", short="The units are in document order", text=f"The {N} units carry non-decreasing section numbers, confirming the catalogue follows the post from start to finish with nothing reordered.", uses=["doc"]),
  dict(id="r4", part=2, name="mac_input_fields_fill_96_bits", short="The MAC input is 16 + 32 + 48 = 96 bits", text="The data the MAC signs concatenates the Message ID (16 bits), the payload (32) and the Freshness Value (48). The three widths, read off the figure's bit positions, fill the 96-bit input exactly.", uses=["doc", "H1"]),
  dict(id="r5", part=2, name="secured_message_is_eight_bytes", short="The sent message is 32 + 4 + 28 = 64 bits (8 bytes)", text="The secured CAN message concatenates the payload (32 bits), the truncated Freshness Value (4) and the truncated authenticator (28, the top 28 bits of the 128-bit CMAC). They fill the 8-byte frame exactly, matching the post's note that a CAN message carries only 8 bytes.", uses=["doc", "H1"]),
  dict(id="r6", part=2, name="truncated_fv_window_matches_the_message", short="The 4-bit truncated-FV window matches the message", text="On the Freshness Value figure the truncated-FV window spans bits 6 to 2, four bits, and the Reset Flag spans bits 14 to 12, two bits. The 4-bit window is the same width as the Truncated Freshness Value field carried in the secured message.", uses=["doc", "H1"]),
  dict(id="r7", part=2, name="upload_is_four_kib", short="The upload is 0x1000 = 4096 bytes", text="The payload uploaded to RAM is 0x1000 bytes, which is 4096, i.e. the \u201c4kb\u201d the post names (4 KiB, not 4 kilobits or 4000 bytes).", uses=["doc", "H1"]),
  dict(id="r8", part=2, name="cmac_ends_the_block", short="The 16-byte CMAC ends the 0x1000 block", text="The AES CMAC sits at offset 0xFF0 and is 16 bytes, so it ends exactly at 0x1000, the end of the uploaded block.", uses=["doc", "H1"]),
  dict(id="r9", part=2, name="crc_covers_up_to_the_cmac", short="The CRC covers everything before the CMAC", text="The CRC32 size is 0x0FF0, equal to the CMAC's offset of 0xFF0, so the CRC covers the whole payload up to the CMAC. The upload address, the CRC start and the entrypoint pointer are all 0xFEBF0000, the start of the payload, and the header offsets 0xFD0, 0xFE0, 0xFF0 are 16 bytes apart.", uses=["doc", "H1"]),
  dict(id="r10", part=2, name="update_uses_seven_distinct_sids", short="Seven distinct UDS service IDs drive the update", text="The update procedure names seven distinct UDS service identifiers: 0x10, 0x27, 0x2E, 0x34, 0x36, 0x37 and 0x31.", uses=["doc", "H1"]),
  dict(id="r11", part=2, name="temp_key_ids_are_eight_consecutive", short="The temporary-key CAN IDs are eight consecutive", text="The CAN Arbitration IDs that can set a temporary SecOC key, 0x13 through 0x1a, are eight consecutive identifiers, as the post lists them.", uses=["doc", "H1"]),
  dict(id="r12", part=2, name="security_access_response_sid", short="Security access: 0x27 is answered by 0x67", text="A UDS positive-response service ID is the request ID plus 0x40, so the 0x27 security-access request is answered by 0x67, as the seed/key figure shows. This rests on the UDS standard the post cites, not on a number the post states.", uses=["doc", "H1", "UDS"]),
  dict(id="r13", part=4, name="every_unit_was_read", short=f"All {N} units were restated", text=f"Every one of the {N} catalogued units has a plain-language restatement in viewer/analysis.py. Lean checks that the number restated equals the number catalogued.", uses=["doc", "RP"]),
  dict(id="r14", part=4, name="problems_found", short=f"{RS['withProblem']} units carry a problem, {RS['problems']} in all", text=f"On a close reading, {RS['withProblem']} of {N} units have at least one problem, {RS['problems']} in all: {RS['ambiguous']} wordings that read two ways or transcription slips, {RS['gap']} values or conditions left out or marked unknown, and {RS['inconsistent']} places that disagree (the introduction's absolute claim versus the boot-window finding, and two names for the master key). None is an undefined term with no outside source.", uses=["doc", "RP"]),
  dict(id="r15", part=4, name="undefined_terms_outside_source", short=f"{RS['terms']} undefined terms, each defined elsewhere", text=f"The post has no glossary. {RS['terms']} terms it uses but never defines were recorded; each is defined by an outside source, and {RS['termsCited']} of those sources are named in the post itself (CMAC, UDS, SecOC, SHE and the rest). Lean checks each term actually appears in the post and has a named source.", uses=["doc", "RP"]),
  dict(id="m1", part=3, name="attacker_with_secret_logs_in", short="Extracting the firmware secret is enough to log in", text="The security-access login key is defined as decrypt(encrypt(secret, data), seed). An attacker who has extracted the 16-byte firmware secret computes a key the ECU accepts, using only the data they chose and the seed they are given \u2014 no other ECU secret. This is the post's point that all the key material was in the extracted firmware.", uses=["doc", "RD"]),
  dict(id="m2", part=3, name="seed_determines_the_key", short="The random seed adds freshness, not secrecy", text="For a fixed secret and data, the login key is a function of the seed alone. The randomness makes each session fresh but adds no secrecy once the secret is known.", uses=["doc", "RD"]),
  dict(id="m3", part=3, name="symmetric_tag_is_forgeable_after_firmware_dump", short="The symmetric key is forgeable after a firmware dump", text="The post's main criticism, modelled: a symmetric tag (CMAC) uses one key both to make and to verify tags, and that key is in the firmware. Once it is extracted, the attacker produces a tag the verifier accepts for any message \u2014 so SecOC's authenticity guarantee fails. Proved with no outside assumption.", uses=["doc", "RD"]),
  dict(id="m4", part=3, name="asymmetric_signature_not_forgeable_from_firmware", short="An RSA signature is not forgeable from the firmware", text="The post's fix, modelled: a signature scheme verifies against a public key while a separate private key signs. If the firmware does not hold the private key (assumption A2), nothing the attacker can produce from the firmware verifies. This is why \u201cextracting the firmware does not allow you to generate valid signatures\u201d.", uses=["doc", "RD", "A2"]),
  dict(id="m5", part=3, name="hsm_oracle_breaks_authenticity", short="An HSM signing oracle breaks authenticity without the key", text="On newer ECUs the key sits in an HSM and cannot be read from RAM, but code on the ECU can ask the HSM to tag any message (assumption A3). The attacker then obtains a tag the verifier accepts for a chosen message \u2014 authenticity falls even though the key is never extracted.", uses=["doc", "RD", "A3"]),
  dict(id="m6", part=3, name="oracle_attack_uses_no_key", short="The oracle attack needs no key at all", text="The oracle result is stated entirely in terms of the per-message tag the HSM returns, with no key supplied to the attacker. It records the post's distinction: on HSM cars you can still forge a message, but you cannot pull the raw key out for a standalone third-party device.", uses=["doc", "RD", "A3"]),
  dict(id="a1", part=5, name="data_id_width_matches_autosar", short="The 16-bit Message ID is AUTOSAR's Data Id", text="The post's Message ID, read from Part 2's MAC-input widths, is 16 bits \u2014 the \u201cfull 16-bit representation of the Data Id\u201d AUTOSAR fixes (PRS_SecOc_00208). The standard also fixes Big-Endian byte order, settling the one ordering question the post's figures leave open. Lean checks the post's 16 against AUTOSAR's 16, both typed by hand.", uses=["doc", "H1", "PRS"]),
  dict(id="a2", part=5, name="secured_pdu_field_count_matches_autosar", short="The message has AUTOSAR's three content fields", text="AUTOSAR's Secured I-PDU (PRS_SecOc_00211) is Authentic I-PDU | Freshness Value | Authenticator (truncated) \u2014 three content fields. The post's secured message, from Part 2, also has three: payload, truncated freshness, truncated authenticator. Lean checks the field count against the standard's; the field order (the same in both) was matched by hand.", uses=["doc", "H1", "PRS"]),
  dict(id="a3", part=5, name="mac_truncation_matches_profile3", short="The 28-bit MAC matches AUTOSAR Profile 3", text="AUTOSAR Profile 1 (PRS_SecOc_00610) keeps the top 24 bits of the CMAC; Profile 3 (PRS_SecOc_00630) keeps the top 28. The post's truncated authenticator, from Part 2, is 28 bits \u2014 matching Profile 3, not Profile 1. (The post's 4-bit truncated freshness is within AUTOSAR's configurable freshness-truncation length.) Lean checks the post's 28 against AUTOSAR's 28 and 24, all typed by hand.", uses=["doc", "H1", "PRS"]),
 ],
 footnotes=[
  "Where the data comes from: viewer/extract.py reads the units from the saved blog HTML, viewer/build.py classifies each and checks every quote appears in the post, and viewer/sl_lean.py generates the catalogue and checks. SecOC/Model.lean is written by hand. Quotes are the opening words of each unit.",
  "The proved status and axiom lists come from the lake build log for this project, saved in viewer/axioms.json.",
  "To reuse this page for another Lean project, replace the JSON block marked TEMPLATE DATA."],
 plain=dict(
  title="Extracting SecOC keys: what a line-by-line check found",
  lead=f"This page reports a mechanical check of a 2024 blog post by Willem Melching (I CAN Hack) on how researchers pulled the message-authentication keys out of a 2021 Toyota RAV4 Prime's power-steering computer. Every one of the post's {N} paragraphs and list items was pulled out and restated, the numbers it gives were tested against each other, and its main security claims were rewritten as strict logic to see whether they hold.",
  statusOk="All the checks below were run by computer and passed.",
  statusWait="The computer checks have not been run yet. Treat everything below as provisional.",
  short=[
   "The post is internally consistent on its numbers. The widths of the secured message add up to the one CAN frame it has to fit, and the sizes and addresses of the uploaded attack payload line up.",
   f"Every unit was read one at a time and restated in plain words. {RS['withProblem']} of {N} have a problem of some kind: {RS['ambiguous']} wordings that read two ways or small typos, {RS['gap']} places where a value is left out or the post itself says the purpose is unknown, and {RS['inconsistent']} places that disagree.",
   "The post's central security argument checks out as logic: because the same secret key both makes and checks the message tags, and that key is sitting in the firmware, anyone who copies the firmware can forge messages. A proper digital signature would not have this weakness.",
   "This is a check of the post's wording, numbers and reasoning. It does not re-do the research or test the car."],
  kindsTitle="What kind of writing is in the post?",
  kindsNote="The post has no defined terms to sort by, so each unit was sorted by what it contains.",
  kinds=[dict(form="spec", label="state a concrete value", explain="They give a number the rest of the check can test: a hex value, or a size in bits or bytes."),
         dict(form="reference", label="point outside the post", explain="They name a standard, a tool, a code repository or a person, without giving a testable value."),
         dict(form="narrative", label="are narrative", explain="They describe why or how the work was done, with no testable value.")],
  issuesTitle="Things the post leaves unclear",
  issuesNote="None of these affects whether the attack works. They are places where the text is unclear, incomplete, or slightly inconsistent with itself.",
  findings=[
   dict(title="The opening claim is stronger than the rest of the post",
        text="The introduction says SecOC stops any device without the secret key from talking to the car. Later the post itself shows two holes in that: for the first second after the car boots, messages with a wrong tag are accepted anyway, and the key can be copied straight out of the firmware. The opening does not mention either.",
        quote="This prevents devices that have no knowledge of the secret AES key to communicate with the rest of the vehicle.",
        where="Introduction, and section 4"),
   dict(title="The master key is called by two different names",
        text="One section calls the long-lived master key \u201cMASTER_ECU_KEY\u201d; another calls it \u201cECU_MASTER_KEY\u201d. They are the same key.",
        where="Sections 2.4 and 4"),
   dict(title="A few sizes are given only in the diagrams, not the words",
        text="The text lists what goes into the message tag and what the car sends back, but the exact bit widths (16, 32, 48 bits; the top 28 bits of the tag) appear only in the figures. A reader with the text alone could not pin them down."),
   dict(title="Some values are deliberately left out or marked unknown",
        text="The post says outright that the purpose of certain commands and one of the written values is unknown, and it withholds the secret needed to encrypt your own attack payload, calling it \u201can exercise to the reader\u201d. These are honest gaps, not mistakes."),
   dict(title="A couple of small typos",
        text="\u201ca balance between between\u201d, \u201ca set or CAN Arbitration IDs\u201d, and \u201ctwo mistakes made my the developers\u201d. None changes the meaning."),
   dict(ok=True, title="The message sizes add up to one CAN frame",
        text="A standard CAN message holds 8 bytes. The post's secured message splits those 8 bytes into the payload, a few freshness bits and a shortened tag, and the three parts add up to exactly 8 bytes."),
   dict(ok=True, title="The attack payload's layout is self-consistent",
        text="The 4-kilobyte block uploaded to the car's memory has its tag at the end, its checksum covering everything before it, and its addresses all pointing at the right place. Every number lines up."),
   dict(ok=True, title="Copying the firmware is enough to forge messages",
        text="Because the car uses one shared secret key to both stamp and check messages, and that key is in the firmware, the logic confirms that anyone who copies the firmware can produce messages the car will accept. The post's recommended fix, a proper digital signature, does not have this weakness, because the key that signs is never in the car."),
   dict(ok=True, title="Newer cars with a security chip are harder, but not immune",
        text="On newer cars the key lives in a dedicated security chip and cannot be copied out of memory. But the logic confirms the post's point: with code running on the car you can still ask that chip to stamp any message you like, so you can forge messages even without ever seeing the key."),
   dict(ok=True, title="The message format follows the AUTOSAR standard",
        text="The post names its standard (AUTOSAR) only in passing. Checking the post's message layout against the actual AUTOSAR SecOC specification, the pieces match: the same fields in the same order, a 16-bit message identifier, and a 28-bit shortened tag that matches one of AUTOSAR's defined profiles. The one thing the standard does NOT pin down is how the freshness counter is split up inside \u2014 AUTOSAR leaves that to the car maker. So the fuzzy counter boundaries in the post's diagram are Toyota's own design, not something the standard would make precise.")],
  limits=[
   "It checks the post's wording, numbers and reasoning, not the car. It does not repeat the hardware attack.",
   "The checking program (Lean) confirms the reasoning was done correctly. It cannot confirm that each sentence and figure was read off correctly. The units were pulled out by script; the field sizes, addresses and the security models were typed in by hand from the post and its diagrams.",
   "The security claims were turned into logic using a deliberately simple model of the cryptography. The results hold for that model and for any cipher of that shape; they say nothing about how strong AES itself is.",
   "Finding the message sizes consistent is a weak kind of check: it shows the post does not contradict its own numbers, not that the numbers are right.",
   "Which checks to run was chosen by the AI that did this work, not by the post's author and not by the person who asked for it.",
   "Every result also assumes the checking program's own logic is sound, which it cannot prove about itself from the inside."],
  lookupTitle="Look up a part of the post",
  registerTitle="Every problem found, unit by unit",
  registerNote="Each unit is restated in plain words, followed by anything wrong or unclear in it. This reading was done by an AI, unit by unit; a human reader could find more, or disagree.",
  lookupNote="Type a word or a section number to see matching units in plain words, and any problem found in them.",
  lookupPlaceholder="For example: freshness, bootloader, 2.3"))
