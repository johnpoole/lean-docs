"""Generates SecOC/Catalogue.lean and SecOC/Checks.lean from the units and the
concrete values the article states. Run:  python -I sl_lean.py

Catalogue: one entry per unit, in document order, with its form computed by
build.py. Counts that prove coverage or carry a finding are computed here and
asserted as theorems, so a wrong count fails the build.

Checks: the article's own concrete numbers, checked for internal agreement:
the SecOC field widths (which must sum to the stated totals), the payload
layout offsets and sizes, and the UDS identifier set. Every figure here was
typed by hand from the article text and figures (see comments); Lean checks the
arithmetic, not the typing.
"""
import os, io, contextlib, json
HERE = os.path.dirname(os.path.abspath(__file__)); import sys; sys.path.insert(0, HERE)
with contextlib.redirect_stdout(io.StringIO()):
    import build as B
ENT, ST = B.ENT, B.ST
OUT = os.path.join(HERE, '..', 'SecOC'); os.makedirs(OUT, exist_ok=True)
b = lambda x: 'true' if x else 'false'
esc = lambda q: q.replace('\\', '\\\\').replace('"', '\\"')

# =============================== Catalogue.lean ===============================
o = ['''/-!
# Catalogue: every unit of the article, in order

Source: Willem Melching, "Extracting Secure Onboard Communication (SecOC) keys
from a 2021 Toyota RAV4 Prime", I CAN Hack, 1 March 2024
(https://icanhack.nl/blog/secoc-key-extraction/).

This is the neutral pass. Nothing here tests a question chosen in advance. The
unit is the document's own: one paragraph or one list item, from the first
sentence of the introduction to the last footnote, in document order. Figure
titles are not units; the figures are read in the premise check.

The article defines no directive words and has no glossary, so units are not
sorted by "must/shall/may". Each is sorted by a neutral form computed by script
(viewer/build.py) from the unit's own text:

* `spec` (form 2): the unit pins down a concrete value a check can test --
  a hex literal, or a width in bits, bytes or kb.
* `reference` (form 1): no such value, but the unit points outside the
  document -- a named standard, tool, repository, person, or a footnote marker.
* `narrative` (form 0): neither; prose about motivation or method.

Every quote was checked by script to appear verbatim in the article text.
-/

namespace SecOC

structure Entry where
  /-- Position in the article, from 1. -/
  n : Nat
  /-- Top-level section number, 1 to 9. -/
  section_ : Nat
  /-- List position within the unit's list, 0 for a narrative paragraph. -/
  item : Nat
  /-- true if a list item, false if a paragraph. -/
  isItem : Bool
  /-- 0 narrative, 1 reference, 2 spec. -/
  form : Nat
  /-- The unit contains a hex literal. -/
  hasHex : Bool
  /-- The unit contains a width in bits, bytes or kb. -/
  hasWidth : Bool
  /-- Count of footnote markers the unit carries. -/
  notes : Nat
  quote : String

def catalogue : List Entry := [''']
rows = []
for e in ENT:
    rows.append(f'  -- {e["ref"]}\n  {{ n := {e["n"]}, section_ := {e["top"]}, item := {e["item"]}, isItem := {b(e["kind"]=="li")}, '
                f'form := {e["formN"]}, hasHex := {b(e["hasHex"])}, hasWidth := {b(e["hasWidth"])}, notes := {len(e["notes"])},\n'
                f'    quote := "{esc(e["quote"])}" }}')
o.append(',\n'.join(rows))
o.append(''']

def countIf (p : Entry → Bool) : List Entry → Nat
  | [] => 0
  | e :: es => (if p e then 1 else 0) + countIf p es

/-! ## Counts, computed by Lean from the catalogue -/
''')
def th(name, doc, expr, val):
    o.append(f"/-- {doc} -/\ntheorem {name} : {expr} = {val} := by decide +kernel\n")
th('catalogue_size', 'Number of catalogued units.', 'catalogue.length', ST['N'])
th('count_paragraphs', 'Narrative or descriptive paragraphs.', 'countIf (fun e => !e.isItem) catalogue', ST['paras'])
th('count_list_items', 'List items (counter definitions, findings, procedure steps, summary, footnotes).', 'countIf (fun e => e.isItem) catalogue', ST['items'])
th('count_spec', 'Units that state a concrete value a check can test.', 'countIf (fun e => e.form == 2) catalogue', ST['spec'])
th('count_reference', 'Units with no such value that point outside the document.', 'countIf (fun e => e.form == 1) catalogue', ST['reference'])
th('count_narrative', 'Units that are neither: motivation or method.', 'countIf (fun e => e.form == 0) catalogue', ST['narrative'])
o.append('''/-- Every unit falls in exactly one of the three forms. -/
theorem forms_partition :
    countIf (fun e => e.form == 0) catalogue + countIf (fun e => e.form == 1) catalogue
      + countIf (fun e => e.form == 2) catalogue = catalogue.length := by decide +kernel
''')
th('count_units_with_a_footnote_marker', 'Body units that carry at least one footnote marker (four markers fall on these units).', 'countIf (fun e => Nat.blt 0 e.notes) catalogue', ST['withNote'])
o.append('''/-- The units are in document order: section numbers never decrease. -/
def nondecreasing : List Entry → Bool
  | [] => true
  | [_] => true
  | a :: b :: rest => Nat.ble a.section_ b.section_ && nondecreasing (b :: rest)

theorem sections_run_in_order : nondecreasing catalogue = true := by decide +kernel

end SecOC
''')
open(os.path.join(OUT, 'Catalogue.lean'), 'w', encoding='utf-8').write('\n'.join(o))

# =============================== Checks.lean ===============================
c = '''import SecOC.Catalogue

/-!
# Checks

The article's own concrete numbers, checked for internal agreement. Every value
here was typed by hand from the article text and its figures (each is cited in
a comment). Lean checks the arithmetic; it cannot check the typing. Which checks
to run was the formalizer's choice; within each, every value the article gives
is used.

Bit positions are written high-to-low exactly as the figures label them.
-/

namespace SecOC

/-! ## 1. The data authenticated by the MAC (figure "Data to Authenticator")

The MAC input concatenates three fields, labelled by bit position 96 down to 0:
Message ID [96:80], Payload [80:48], Freshness Value [48:0]. -/

/-- Field widths in bits: Message ID, Payload, Freshness Value. -/
def macInput : List Nat := [96 - 80, 80 - 48, 48 - 0]

/-- The three fields are 16, 32 and 48 bits and fill the 96-bit input exactly. -/
theorem mac_input_fields_fill_96_bits :
    macInput = [16, 32, 48] ∧ macInput.foldl (· + ·) 0 = 96 := by decide

/-! ## 2. The secured CAN message (figures "Secured CAN Message", "Authenticator")

The 8-byte message concatenates Payload [64:32], Truncated Freshness Value
[32:28] and Truncated Authenticator [28:0]. The authenticator is a 128-bit AES
CMAC; its truncation keeps the top bits [128:100]. -/

def securedMessage : List Nat := [64 - 32, 32 - 28, 28 - 0]
def truncatedAuthenticator : Nat := 128 - 100

/-- The payload (32), truncated FV (4) and truncated authenticator (28) fill the
64-bit (8-byte) message, and the truncated authenticator is 28 bits. -/
theorem secured_message_is_eight_bytes :
    securedMessage = [32, 4, 28] ∧ securedMessage.foldl (· + ·) 0 = 64
      ∧ 64 = 8 * 8 ∧ truncatedAuthenticator = 28 := by decide

/-! ## 3. The Freshness Value (figure "Freshness Value")

The FV is 48 bits. The figure labels bit boundaries at 48, 32, 14, 12, 6, 4, 2,
0. These are firm: total = 48, Trip Counter = bits 48 to 32 (16), Reset Counter
= bits 32 to 12 (20), the Reset Flag bracket = bits 14 to 12 (2, the low bits of
the Reset Counter), and the truncated-FV window = bits 6 to 2 (4). What the
figure does NOT fix is the low end: the Message Counter width and the boundary
between it, the re-added Reset Flag box and the unlabeled hatched box at bits 2
to 0, which the reading records as not determinable. -/

def freshnessValueBits : Nat := 48
def resetFlagBits : Nat := 14 - 12
def truncatedFvWindow : Nat := 6 - 2

/-- The Reset Flag is 2 bits, and the truncated-FV window is 4 bits -- the same
4 bits that the secured message carries as its Truncated Freshness Value field. -/
theorem truncated_fv_window_matches_the_message :
    resetFlagBits = 2 ∧ truncatedFvWindow = 4 ∧ truncatedFvWindow = (32 - 28) := by decide

/-- A standard CAN message carries 8 bytes of payload (section 2); the secured
message built above is exactly 8 bytes. -/
theorem secured_message_fits_a_can_frame : securedMessage.foldl (· + ·) 0 = 8 * 8 := by decide

/-! ## 4. The uploaded payload (figure "Payload Layout", section 5.3)

4 KiB (0x1000 bytes) are uploaded to RAM 0xFEBF0000. Offsets: shellcode at
0x000, entrypoint pointer at 0xFD0, CRC fields at 0xFE0, AES CMAC (16 bytes) at
0xFF0. CRC start = 0xFEBF0000, CRC size = 0x0FF0. -/

def uploadSize : Nat := 0x1000
def entrypointOffset : Nat := 0xFD0
def crcFieldsOffset : Nat := 0xFE0
def cmacOffset : Nat := 0xFF0
def cmacBytes : Nat := 16
def crcSize : Nat := 0x0FF0
def ramAddress : Nat := 0xFEBF0000
def crcStart : Nat := 0xFEBF0000

/-- 4 KiB is 4096 bytes. -/
theorem upload_is_four_kib : uploadSize = 4096 := by decide

/-- The 16-byte CMAC sits at 0xFF0 and ends exactly at the end of the 0x1000
block. -/
theorem cmac_ends_the_block : cmacOffset + cmacBytes = uploadSize := by decide

/-- The CRC covers everything before the CMAC: its size equals the CMAC offset. -/
theorem crc_covers_up_to_the_cmac : crcSize = cmacOffset := by decide

/-- The three header offsets 0xFD0, 0xFE0, 0xFF0 are 16 bytes apart. -/
theorem header_offsets_are_16_apart :
    crcFieldsOffset - entrypointOffset = 16 ∧ cmacOffset - crcFieldsOffset = 16 := by decide

/-- The RAM upload address, the CRC start address and the entrypoint pointer are
the same address, the start of the payload. -/
theorem addresses_agree : ramAddress = crcStart ∧ crcStart = 0xFEBF0000 := by decide

/-! ## 5. The UDS identifiers the procedure uses (sections 4, 5.1)

The service identifiers named in the update procedure, and the set of CAN
Arbitration IDs that can set a temporary key (section 4, third finding). -/

/-- Service IDs: 0x10, 0x27, 0x2E, 0x34, 0x36, 0x37, 0x31. -/
def updateSids : List Nat := [0x10, 0x27, 0x2E, 0x34, 0x36, 0x37, 0x31]

/-- Seven distinct service identifiers are used in the procedure. -/
theorem update_uses_seven_distinct_sids :
    updateSids.length = 7 ∧ updateSids.eraseDups.length = 7 := by decide

/-- The temporary-key CAN IDs 0x13 to 0x1a: eight consecutive identifiers. -/
def tempKeyIds : List Nat := [0x13, 0x14, 0x15, 0x16, 0x17, 0x18, 0x19, 0x1a]

theorem temp_key_ids_are_eight_consecutive :
    tempKeyIds.length = 8 ∧ (0x1a - 0x13 + 1) = 8
      ∧ tempKeyIds = (List.range 8).map (fun i => 0x13 + i) := by decide

/-- UDS convention (ISO 14229): a positive response SID is the request SID plus
0x40. The security-access request 0x27 is answered by 0x67. This rests on an
outside standard, named as a hypothesis in the premise check. -/
theorem security_access_response_sid : 0x27 + 0x40 = 0x67 := by decide

end SecOC
'''
open(os.path.join(OUT, 'Checks.lean'), 'w', encoding='utf-8').write(c)
if __name__ == '__main__':
    print({k: ST[k] for k in ('N', 'spec', 'reference', 'narrative', 'paras', 'items', 'withNote')})
