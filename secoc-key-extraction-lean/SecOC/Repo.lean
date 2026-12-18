import SecOC.Checks

/-!
# Cross-check against the companion exploit code

Not part of the neutral pass. The post links a companion repository,
`I-CAN-hack/secoc`, that carries the working exploit. That code is the ground
truth for the attack: it is what actually unlocks and reflashes the ECU. This
file records the correspondence between the numbers the post states in its
section 5 figures (read from `Checks`, typed from the post's figures) and the
constants in that code, typed by hand here with a `file:line` citation.

Lean checks that the two typed numbers agree; it does NOT run the code, read the
repository, or check that the companion code is itself correct. Reading and
citing the code is a premise cross-check — judgement, not proof. The companion
code was read, never executed.

Two things emerged that the post alone did not settle:

* The payload layout, upload address, CRC window and 4 KiB size in the code
  match the post's figures exactly (the equalities below).
* The security-access key computation in the code is the INVERSE of the order
  the post's prose and seed/key figure describe. The post says: encrypt the data
  we sent, then decrypt the seed. The code (`extract_keys.py:101-102`) does the
  opposite: decrypt the data, then encrypt the seed. Same two operands, the two
  AES directions swapped. Since AES encrypt and decrypt are different maps, the
  described procedures are not the same; the code is ground truth, so the post's
  text and figure state the inverse. Recorded as a finding
  (`security_access_directions_disagree`) and in the reading of section 5.2.

The companion code also fixes a detail the post leaves vague: the key-derivation
step uses AES-ECB (`build_payload.py:60`) and the payload encryption uses
AES-CBC with an IV (`build_payload.py:66`) — two different modes, recorded below.
-/

namespace SecOC.Repo
open SecOC

/-! ## Payload-layout constants, from `I-CAN-hack/secoc` -/

/-- `JMP_LOCATION = 0xfd0` — build_payload.py:14. -/
def repoEntrypointOffset : Nat := 0xfd0
/-- `LENGTH = 0xfe0` — build_payload.py:13. -/
def repoCrcFieldsOffset : Nat := 0xfe0
/-- `crc32(payload[:0xff0])` and the `0xff0` size field — build_payload.py:51,57. -/
def repoCrcWindow : Nat := 0xff0
/-- `assert len(payload) == 0x1000` — extract_keys.py:140; size field extract_keys.py:131. -/
def repoUploadSize : Nat := 0x1000
/-- `struct.pack('!I', 0xfebf0000)` upload address — extract_keys.py:130;
`struct.pack("<I", 0xfebf0000)` CRC address — build_payload.py:50. -/
def repoUploadAddress : Nat := 0xfebf0000

/-- The post's entrypoint-pointer offset (`Checks.entrypointOffset`, 0xFD0)
equals the code's `JMP_LOCATION`. -/
theorem entrypoint_offset_matches_code : entrypointOffset = repoEntrypointOffset := by decide

/-- The post's CRC-fields offset (`Checks.crcFieldsOffset`, 0xFE0) equals the
code's `LENGTH`. -/
theorem crc_fields_offset_matches_code : crcFieldsOffset = repoCrcFieldsOffset := by decide

/-- The post's CRC window (`Checks.crcSize`, 0x0FF0) equals the byte range the
code's CRC covers, and equals the CMAC offset. -/
theorem crc_window_matches_code : crcSize = repoCrcWindow ∧ cmacOffset = repoCrcWindow := by decide

/-- The post's upload size (`Checks.uploadSize`, 0x1000) equals the code's
asserted payload length. -/
theorem upload_size_matches_code : uploadSize = repoUploadSize := by decide

/-- The post's RAM/CRC address (`Checks.ramAddress`, `Checks.crcStart`,
0xFEBF0000) equals the code's upload and CRC address. -/
theorem upload_address_matches_code :
    ramAddress = repoUploadAddress ∧ crcStart = repoUploadAddress := by decide

/-! ## The security-access discrepancy

Each operation is a direction only: `true` = AES encrypt, `false` = AES decrypt.
Both sequences operate on the same two operands in the same order (the data we
sent, then the seed); only the directions differ. -/

/-- Post section 5.2 and the seed/key figure: encrypt the data, then decrypt the
seed. -/
def postDirections : List Bool := [true, false]
/-- Companion code, extract_keys.py:101-102: decrypt the data, then encrypt the
seed. -/
def codeDirections : List Bool := [false, true]

/-- The post's described order and the code's actual order disagree: same
operands, both AES directions swapped. The code is ground truth. -/
theorem security_access_directions_disagree : postDirections ≠ codeDirections := by decide

/-! ## AES modes the code fixes -/

/-- Key derivation: `AES.new(secret, AES.MODE_ECB)` — build_payload.py:60. -/
def keyDerivationMode : String := "ECB"
/-- Payload encryption: `AES.new(derived_key, AES.MODE_CBC, iv=iv)` — build_payload.py:66. -/
def payloadEncryptionMode : String := "CBC"

/-- The code uses two different AES modes: ECB to derive the key, CBC to encrypt
the payload. The post does not name either mode. -/
theorem derivation_and_payload_use_different_modes :
    keyDerivationMode ≠ payloadEncryptionMode := by decide

end SecOC.Repo
