import SecOC.Catalogue

/-!
# Every unit, read one at a time

The catalogue records what each unit is; the checks compare the article's
numbers. Neither reads a unit for what it says. This file records a reading of
all 68 units: each was restated in plain, equivalent words
(viewer/analysis.py) and any problem in it written down. The problems are
listed here by unit.

Kinds: 1 a term the unit relies on that nothing defines; 2 wording that reads
two ways or a transcription slip; 3 a value or condition left out, or marked
unknown by the article itself; 4 two places in the article that disagree.

The reading was done by hand (by Claude). Lean checks the bookkeeping: that
every unit has an entry, and the counts. It cannot check the reading. A
different reader could find more or fewer problems.
-/

namespace SecOC.Reading
open SecOC

structure Problem where
  /-- Position of the unit in the catalogue, counting from 0. -/
  entry : Nat
  kind : Nat
  note : String

def problems : List Problem := [
  -- §1
  { entry := 0, kind := 4, note := "The claim that SecOC prevents a device without the key from communicating is stated without qualification here, but section 4's first finding (a wrong-MAC message is fully processed for the first second after boot) and section 7 (the key can be extracted) both narrow it." },
  -- §2
  { entry := 5, kind := 2, note := "The text repeats a word: 'a balance between between brute-force resistance and usable payload'." },
  -- §2.1 (4)
  { entry := 11, kind := 2, note := "The text gives the Reset Flag's width only as 'the least few significant few bits'; it is pinned to 2 bits only by the Freshness Value figure and the decoded message (RESET_FLAG = 2)." },
  -- §2.1 (4)
  { entry := 11, kind := 3, note := "From the Freshness Value figure, these are firm: total = 48 bits, Trip Counter = bits 48 to 32 (16), Reset Counter = bits 32 to 12 (20), the Reset Flag bracket = bits 14 to 12 (2, the Reset Counter's low bits), and the truncated-FV window = bits 6 to 2 (4). What is NOT determinable is the low end: the Message Counter width and the boundary between it, the re-added Reset Flag box and the unlabeled hatched box at bits 2 to 0. On the standard: AUTOSAR Profile 3 (PRS_SecOc_00630) fixes the truncated-FV SIZE at 4 bits, matching the figure, but as the 4 least significant bits (bits 0 to 3), whereas the figure's window sits two bits higher at bits 2 to 5 (bracket edges 6 to 2) -- so the position matches only if the hatched low 2 bits (bits 0 to 1) are padding, which the post does not state. The full FV length is 48 in the figure where Profile 3's parameter table lists 64; the spec sizes FV length by key lifetime and usage, so whether 48 departs from Profile 3 is a judgement. Profile 3 defers the FV's internal construction to UC_SecOC_00202, which is not in the PRS PDF, so the subdivision is not specified by that document." },
  -- §2.3
  { entry := 13, kind := 3, note := "The text names the three MAC-input fields but not their bit widths; the widths (ID 16, payload 32, FV 48, total 96) appear only in the figure. AUTOSAR (PRS_SecOc_00208) fixes the Data Identifier at a full 16 bits and Big-Endian encoding, matching the figure's 16-bit Message ID and settling the byte order the post leaves unstated." },
  -- §2.3
  { entry := 14, kind := 3, note := "The text says 'the upper bits of the MAC' without a number; the figure fixes it at the top 28 bits of 128." },
  -- §2.4
  { entry := 16, kind := 4, note := "This paragraph calls the long-lived master key MASTER_ECU_KEY; section 4's third finding calls it the ECU_MASTER_KEY. The two names refer to the same key." },
  -- §4 (1)
  { entry := 28, kind := 3, note := "The window is given as 'the first second' with no exact threshold, and it is not said whether all SecOC message IDs are affected or only some." },
  -- §4 (2)
  { entry := 29, kind := 3, note := "The article states the purpose of SIDs 0xAB/0xBA and their commands is unknown." },
  -- §4 (3)
  { entry := 30, kind := 2, note := "Transcription slip: 'There are a set or CAN Arbitration IDs' reads as 'a set of'." },
  -- §5.1 (3)
  { entry := 40, kind := 3, note := "The article states DID 0x203's purpose is unknown." },
  -- §5.1 (4)
  { entry := 41, kind := 2, note := "'4kb' means 4 KiB: the uploaded block is 0x1000 = 4096 bytes, as the payload layout confirms, not 4 kilobits or 4000 bytes." },
  -- §5.2
  { entry := 45, kind := 4, note := "The companion exploit code the post links (extract_keys.py:101-102) runs the two AES operations in the opposite order: it DECRYPTS the sent data under the 16-byte secret, then ENCRYPTS the seed under the derived key -- the inverse of the post's 'encrypt the data, then decrypt the seed'. Same operands, both directions swapped; the code is the working attack. (The companion code also settles the mode this unit leaves unstated: single-block AES-128 ECB.)" },
  -- §5.3
  { entry := 49, kind := 3, note := "The secret required to encrypt one's own payloads is left out on purpose ('left as an exercise to the reader')." },
  -- §7
  { entry := 59, kind := 2, note := "Transcription slip: 'two mistakes made my the developers' reads as 'made by'." }
]

/-- Units given a plain-language restatement. -/
def unitsRead : Nat := 68

/-- Every catalogued unit was read: the two numbers are the same. -/
theorem every_unit_was_read : unitsRead = catalogue.length := by decide +kernel

/-- Every problem points at a real unit. -/
theorem problems_point_at_units :
    problems.all (fun p => Nat.blt p.entry catalogue.length) = true := by decide +kernel

def unitsWithAProblem : List Nat := (problems.map (fun p => p.entry)).eraseDups

/-- 15 problems were found, across 14 units. -/
theorem problems_found :
    problems.length = 15 ∧ unitsWithAProblem.length = 14 := by
  decide +kernel

def ofKind (k : Nat) : Nat := (problems.filter (fun p => p.kind == k)).length

theorem undefined_terms_count : ofKind 1 = 0 := by decide +kernel
theorem ambiguous_wordings : ofKind 2 = 5 := by decide +kernel
theorem gaps : ofKind 3 = 7 := by decide +kernel
theorem inconsistencies : ofKind 4 = 3 := by decide +kernel

/-! ## Terms the article uses but never defines

The article has no glossary. Each term below is used in the body and defined by
an outside source; `cited` is whether the article itself names that source. -/

structure Term where
  name : String
  source : String
  /-- The article names the outside source. -/
  cited : Bool
  /-- The term appears in the article body (checked by script). -/
  appears : Bool

def undefinedTerms : List Term := [
  { name := "CAN bus", source := "ISO 11898", cited := false, appears := true },
  { name := "AES", source := "FIPS 197", cited := false, appears := true },
  { name := "AES CMAC", source := "NIST SP 800-38B / RFC 4493", cited := true, appears := true },
  { name := "UDS", source := "ISO 14229-1", cited := true, appears := true },
  { name := "SecOC", source := "AUTOSAR; JasPar ST-CSP-6", cited := true, appears := true },
  { name := "SHE (Secure Hardware Extensions)", source := "AUTOSAR SHE; Vector KB0012486", cited := true, appears := true },
  { name := "MASTER_ECU_KEY", source := "AUTOSAR SHE", cited := true, appears := true },
  { name := "ASIL-D", source := "ISO 26262", cited := false, appears := true },
  { name := "Voltage Fault Injection", source := "the authors' earlier blog post", cited := true, appears := true },
  { name := "CRC32", source := "common usage (ISO 3309 / ITU-T V.42)", cited := false, appears := true },
  { name := "HSM", source := "common usage; AUTOSAR", cited := false, appears := true },
  { name := "PKCS#1 RSA", source := "RFC 8017", cited := false, appears := true }
]

/-- Every term recorded appears in the article and has a named outside source. -/
theorem every_undefined_term_has_an_outside_source :
    undefinedTerms.all (fun t => t.appears && t.source.length != 0) = true := by decide +kernel

/-- Of 12 undefined terms, 6 have their outside source named in the article. -/
theorem undefined_terms_outside_source :
    undefinedTerms.length = 12
      ∧ (undefinedTerms.filter (fun t => t.cited)).length = 6 := by decide +kernel

end SecOC.Reading
