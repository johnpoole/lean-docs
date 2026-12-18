/-!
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

def catalogue : List Entry := [
  -- §1
  { n := 1, section_ := 1, item := 0, isItem := false, form := 1, hasHex := false, hasWidth := false, notes := 0,
    quote := "Secure Onboard Communication (SecOC) is a new standard by AUTOSAR to add" },
  -- §1
  { n := 2, section_ := 1, item := 0, isItem := false, form := 1, hasHex := false, hasWidth := false, notes := 0,
    quote := "In this blog post we will explain how we broke the SecOC" },
  -- §1
  { n := 3, section_ := 1, item := 0, isItem := false, form := 0, hasHex := false, hasWidth := false, notes := 0,
    quote := "We will start with an introduction to SecOC. Then we'll describe how" },
  -- §1
  { n := 4, section_ := 1, item := 0, isItem := false, form := 1, hasHex := false, hasWidth := false, notes := 0,
    quote := "I want to give credit to my former colleague Greg Hogan. We" },
  -- §2
  { n := 5, section_ := 2, item := 0, isItem := false, form := 2, hasHex := false, hasWidth := true, notes := 0,
    quote := "The goal of SecOC is to add authenticity checking to the messages" },
  -- §2
  { n := 6, section_ := 2, item := 0, isItem := false, form := 1, hasHex := false, hasWidth := false, notes := 2,
    quote := "Authenticity checking for CAN messages is not a new concept, but was" },
  -- §2
  { n := 7, section_ := 2, item := 0, isItem := false, form := 0, hasHex := false, hasWidth := false, notes := 0,
    quote := "The diagram below shows an overview of the whole SecOC implementation on" },
  -- §2.1
  { n := 8, section_ := 2, item := 0, isItem := false, form := 0, hasHex := false, hasWidth := false, notes := 0,
    quote := "A counter is added to messages to avoid replay attacks, where an" },
  -- §2.1 (1)
  { n := 9, section_ := 2, item := 1, isItem := true, form := 0, hasHex := false, hasWidth := false, notes := 0,
    quote := "Trip Counter - incremented each time the vehicle is started. This counter" },
  -- §2.1 (2)
  { n := 10, section_ := 2, item := 2, isItem := true, form := 0, hasHex := false, hasWidth := false, notes := 0,
    quote := "Reset Counter - incremented at a fixed interval. This counter is also" },
  -- §2.1 (3)
  { n := 11, section_ := 2, item := 3, isItem := true, form := 0, hasHex := false, hasWidth := false, notes := 0,
    quote := "Message Counter - incremented each time a message is sent by a" },
  -- §2.1 (4)
  { n := 12, section_ := 2, item := 4, isItem := true, form := 0, hasHex := false, hasWidth := false, notes := 0,
    quote := "Reset Flag - The Reset Flag is composed of the least few" },
  -- §2.2
  { n := 13, section_ := 2, item := 0, isItem := false, form := 0, hasHex := false, hasWidth := false, notes := 0,
    quote := "To ensure that all ECUs on the network use the same Trip" },
  -- §2.3
  { n := 14, section_ := 2, item := 0, isItem := false, form := 2, hasHex := false, hasWidth := true, notes := 0,
    quote := "The first step of computing the MAC is to build the data" },
  -- §2.3
  { n := 15, section_ := 2, item := 0, isItem := false, form := 0, hasHex := false, hasWidth := false, notes := 0,
    quote := "After computing the MAC, the message that will be sent out over" },
  -- §2.4
  { n := 16, section_ := 2, item := 0, isItem := false, form := 0, hasHex := false, hasWidth := false, notes := 0,
    quote := "As the AES cryptography involved in computing the MAC is based on" },
  -- §2.4
  { n := 17, section_ := 2, item := 0, isItem := false, form := 1, hasHex := false, hasWidth := false, notes := 0,
    quote := "This key management is part of a different AUTOSAR standard, namely the" },
  -- §3
  { n := 18, section_ := 3, item := 0, isItem := false, form := 0, hasHex := false, hasWidth := false, notes := 0,
    quote := "This research started in the beginning of 2021 when the first Toyota" },
  -- §3
  { n := 19, section_ := 3, item := 0, isItem := false, form := 0, hasHex := false, hasWidth := false, notes := 0,
    quote := "Besides a target vehicle, we also needed to select a target ECU" },
  -- §3
  { n := 20, section_ := 3, item := 0, isItem := false, form := 0, hasHex := false, hasWidth := false, notes := 0,
    quote := "We decided to start out with the power steering (EPS). The microcontroller" },
  -- §3.1
  { n := 21, section_ := 3, item := 0, isItem := false, form := 1, hasHex := false, hasWidth := false, notes := 1,
    quote := "After choosing the target ECU we need to obtain the hardware. Unfortunately," },
  -- §3.2
  { n := 22, section_ := 3, item := 0, isItem := false, form := 0, hasHex := false, hasWidth := false, notes := 0,
    quote := "The extracted firmware has a typical layout for an automotive firmware. There" },
  -- §4
  { n := 23, section_ := 4, item := 0, isItem := false, form := 0, hasHex := false, hasWidth := false, notes := 0,
    quote := "The first step to understand how SecOC was implemented was to start" },
  -- §4
  { n := 24, section_ := 4, item := 0, isItem := false, form := 2, hasHex := true, hasWidth := false, notes := 1,
    quote := "Our first lead was the the Unified Diagnostic Services (UDS)" },
  -- §4
  { n := 25, section_ := 4, item := 0, isItem := false, form := 1, hasHex := false, hasWidth := false, notes := 0,
    quote := "The second lead was that we knew that the incoming CAN messages" },
  -- §4
  { n := 26, section_ := 4, item := 0, isItem := false, form := 1, hasHex := false, hasWidth := false, notes := 0,
    quote := "The final piece of the puzzle came when we realized the specific" },
  -- §4
  { n := 27, section_ := 4, item := 0, isItem := false, form := 0, hasHex := false, hasWidth := false, notes := 0,
    quote := "After spending many evenings reverse engineering, and labeling over a 1000 functions" },
  -- §4
  { n := 28, section_ := 4, item := 0, isItem := false, form := 0, hasHex := false, hasWidth := false, notes := 0,
    quote := "To find a way to bypass SecOC we did a general audit" },
  -- §4 (1)
  { n := 29, section_ := 4, item := 1, isItem := true, form := 0, hasHex := false, hasWidth := false, notes := 0,
    quote := "The SecOC checking is disabled for the first second after boot. During" },
  -- §4 (2)
  { n := 30, section_ := 4, item := 2, isItem := true, form := 2, hasHex := true, hasWidth := false, notes := 0,
    quote := "The UDS handler implements non-standard SIDs 0xAB and 0xBA. They process some" },
  -- §4 (3)
  { n := 31, section_ := 4, item := 3, isItem := true, form := 2, hasHex := true, hasWidth := false, notes := 0,
    quote := "There are a set or CAN Arbitration IDs (0x13, 0x14, 0x15, 0x16," },
  -- §4 (4)
  { n := 32, section_ := 4, item := 4, isItem := true, form := 0, hasHex := false, hasWidth := false, notes := 0,
    quote := "There seems to be no anti-rollback protection on the Trip Counter" },
  -- §5
  { n := 33, section_ := 5, item := 0, isItem := false, form := 0, hasHex := false, hasWidth := false, notes := 0,
    quote := "After not finding any paths in the application itself to get the" },
  -- §5
  { n := 34, section_ := 5, item := 0, isItem := false, form := 0, hasHex := false, hasWidth := false, notes := 0,
    quote := "After reverse engineering most of the UDS handlers related to flashing we" },
  -- §5
  { n := 35, section_ := 5, item := 0, isItem := false, form := 0, hasHex := false, hasWidth := false, notes := 0,
    quote := "At some point we realized that the bootloader code did not contain" },
  -- §5
  { n := 36, section_ := 5, item := 0, isItem := false, form := 0, hasHex := false, hasWidth := false, notes := 0,
    quote := "Why this method of reflashing was chosen is not exactly clear to" },
  -- §5
  { n := 37, section_ := 5, item := 0, isItem := false, form := 0, hasHex := false, hasWidth := false, notes := 0,
    quote := "Even though we knew we could trigger code from RAM by requesting" },
  -- §5.1
  { n := 38, section_ := 5, item := 0, isItem := false, form := 0, hasHex := false, hasWidth := false, notes := 0,
    quote := "By reverse engineering the bootloader, and working through all the different state" },
  -- §5.1 (1)
  { n := 39, section_ := 5, item := 1, isItem := true, form := 2, hasHex := true, hasWidth := false, notes := 0,
    quote := "Jump to bootloader, using UDS SID 0x10 (Diagnostic Session Control)" },
  -- §5.1 (2)
  { n := 40, section_ := 5, item := 2, isItem := true, form := 2, hasHex := true, hasWidth := false, notes := 0,
    quote := "Authenticate using UDS SID 0x27 (Security Access), request seed and send corresponding" },
  -- §5.1 (3)
  { n := 41, section_ := 5, item := 3, isItem := true, form := 2, hasHex := true, hasWidth := true, notes := 0,
    quote := "Set some AES keys/IV using UDS SID 0x2E (Write Data By Identifier)." },
  -- §5.1 (4)
  { n := 42, section_ := 5, item := 4, isItem := true, form := 2, hasHex := true, hasWidth := true, notes := 0,
    quote := "Upload 4kb of flashing routines to RAM address 0xFEBF0000 using UDS SID" },
  -- §5.1 (5)
  { n := 43, section_ := 5, item := 5, isItem := true, form := 2, hasHex := true, hasWidth := false, notes := 0,
    quote := "Run a routine control to verify the CRC and CMAC of the" },
  -- §5.1 (6)
  { n := 44, section_ := 5, item := 6, isItem := true, form := 2, hasHex := true, hasWidth := false, notes := 0,
    quote := "Request to erase a random area, using routine control 0xff00. We pass" },
  -- §5.2
  { n := 45, section_ := 5, item := 0, isItem := false, form := 2, hasHex := true, hasWidth := false, notes := 0,
    quote := "Before uploading any data is allowed, we need to authenticate with the" },
  -- §5.2
  { n := 46, section_ := 5, item := 0, isItem := false, form := 2, hasHex := false, hasWidth := true, notes := 0,
    quote := "However, on this ECU the procedure is slightly different. When requesting the" },
  -- §5.3
  { n := 47, section_ := 5, item := 0, isItem := false, form := 2, hasHex := true, hasWidth := false, notes := 0,
    quote := "Before we can construct the payload we need to send two values" },
  -- §5.3
  { n := 48, section_ := 5, item := 0, isItem := false, form := 2, hasHex := true, hasWidth := false, notes := 0,
    quote := "The payload that's uploaded to RAM needs to have a very specific" },
  -- §5.3
  { n := 49, section_ := 5, item := 0, isItem := false, form := 2, hasHex := true, hasWidth := false, notes := 0,
    quote := "Besides the CRC32 check, there is also a CMAC check that needs" },
  -- §5.3
  { n := 50, section_ := 5, item := 0, isItem := false, form := 1, hasHex := false, hasWidth := false, notes := 0,
    quote := "A Python script to assemble the payload can be found in the" },
  -- §6
  { n := 51, section_ := 6, item := 0, isItem := false, form := 0, hasHex := false, hasWidth := false, notes := 0,
    quote := "As we identified in Application Reverse Engineering the keys are readable from" },
  -- §6
  { n := 52, section_ := 6, item := 0, isItem := false, form := 1, hasHex := false, hasWidth := false, notes := 0,
    quote := "To build the payload we wrote a Dockerfile that prepares a cross" },
  -- §6
  { n := 53, section_ := 6, item := 0, isItem := false, form := 1, hasHex := false, hasWidth := false, notes := 0,
    quote := "We can then write a shellcode in C that writes the data" },
  -- §7
  { n := 54, section_ := 7, item := 0, isItem := false, form := 0, hasHex := false, hasWidth := false, notes := 0,
    quote := "In this blog post we discussed the different steps required to give" },
  -- §7 (1)
  { n := 55, section_ := 7, item := 1, isItem := true, form := 0, hasHex := false, hasWidth := false, notes := 0,
    quote := "Extracted the firmware from an ECU, using Fault Injection to bypass the" },
  -- §7 (2)
  { n := 56, section_ := 7, item := 2, isItem := true, form := 0, hasHex := false, hasWidth := false, notes := 0,
    quote := "Reverse engineered the application code, to understand how SecOC was implemented and" },
  -- §7 (3)
  { n := 57, section_ := 7, item := 3, isItem := true, form := 0, hasHex := false, hasWidth := false, notes := 0,
    quote := "Reverse engineered the bootloader, to understand how the update procedure works and" },
  -- §7 (4)
  { n := 58, section_ := 7, item := 4, isItem := true, form := 0, hasHex := false, hasWidth := false, notes := 0,
    quote := "We built a shellcode that extracts the keys from RAM and sends" },
  -- §7
  { n := 59, section_ := 7, item := 0, isItem := false, form := 0, hasHex := false, hasWidth := false, notes := 0,
    quote := "This allows us to extract the SecOC key in just a few" },
  -- §7
  { n := 60, section_ := 7, item := 0, isItem := false, form := 0, hasHex := false, hasWidth := false, notes := 0,
    quote := "This was possible due to two mistakes made my the developers of" },
  -- §8
  { n := 61, section_ := 8, item := 0, isItem := false, form := 0, hasHex := false, hasWidth := false, notes := 0,
    quote := "This blog post only describes the process for the 2021 Rav4 Prime." },
  -- §8
  { n := 62, section_ := 8, item := 0, isItem := false, form := 0, hasHex := false, hasWidth := false, notes := 0,
    quote := "We already took a quick look at the power steering from a" },
  -- §8
  { n := 63, section_ := 8, item := 0, isItem := false, form := 0, hasHex := false, hasWidth := false, notes := 0,
    quote := "From a theoretical perspective, SecOC can still be broken on these newer" },
  -- §8
  { n := 64, section_ := 8, item := 0, isItem := false, form := 0, hasHex := false, hasWidth := false, notes := 0,
    quote := "From a practical perspective however, we can't just extract the keys from" },
  -- §9 (1)
  { n := 65, section_ := 9, item := 1, isItem := true, form := 0, hasHex := false, hasWidth := false, notes := 0,
    quote := "Remote Exploitation of an Unaltered Passenger Vehicle. Reverse engineering of the checksum" },
  -- §9 (2)
  { n := 66, section_ := 9, item := 2, isItem := true, form := 1, hasHex := false, hasWidth := false, notes := 0,
    quote := "The standard is also known as JasPar ST-CSP-6 Requirements Specification for Message" },
  -- §9 (3)
  { n := 67, section_ := 9, item := 3, isItem := true, form := 0, hasHex := false, hasWidth := false, notes := 0,
    quote := "Part number is 44250-42310." },
  -- §9 (4)
  { n := 68, section_ := 9, item := 4, isItem := true, form := 1, hasHex := false, hasWidth := false, notes := 0,
    quote := "ISO 14229-1, standard diagnostics protocol implemented on every modern ECU." }
]

def countIf (p : Entry → Bool) : List Entry → Nat
  | [] => 0
  | e :: es => (if p e then 1 else 0) + countIf p es

/-! ## Counts, computed by Lean from the catalogue -/

/-- Number of catalogued units. -/
theorem catalogue_size : catalogue.length = 68 := by decide +kernel

/-- Narrative or descriptive paragraphs. -/
theorem count_paragraphs : countIf (fun e => !e.isItem) catalogue = 46 := by decide +kernel

/-- List items (counter definitions, findings, procedure steps, summary, footnotes). -/
theorem count_list_items : countIf (fun e => e.isItem) catalogue = 22 := by decide +kernel

/-- Units that state a concrete value a check can test. -/
theorem count_spec : countIf (fun e => e.form == 2) catalogue = 16 := by decide +kernel

/-- Units with no such value that point outside the document. -/
theorem count_reference : countIf (fun e => e.form == 1) catalogue = 13 := by decide +kernel

/-- Units that are neither: motivation or method. -/
theorem count_narrative : countIf (fun e => e.form == 0) catalogue = 39 := by decide +kernel

/-- Every unit falls in exactly one of the three forms. -/
theorem forms_partition :
    countIf (fun e => e.form == 0) catalogue + countIf (fun e => e.form == 1) catalogue
      + countIf (fun e => e.form == 2) catalogue = catalogue.length := by decide +kernel

/-- Body units that carry at least one footnote marker (four markers fall on these units). -/
theorem count_units_with_a_footnote_marker : countIf (fun e => Nat.blt 0 e.notes) catalogue = 3 := by decide +kernel

/-- The units are in document order: section numbers never decrease. -/
def nondecreasing : List Entry → Bool
  | [] => true
  | [_] => true
  | a :: b :: rest => Nat.ble a.section_ b.section_ && nondecreasing (b :: rest)

theorem sections_run_in_order : nondecreasing catalogue = true := by decide +kernel

end SecOC
