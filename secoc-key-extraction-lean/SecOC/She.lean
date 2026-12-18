import SecOC.Checks

/-!
# Cross-check against the AUTOSAR SHE specification (key update)

Not part of the neutral pass. The post's section 2.4 ("Key Update") says key
management is a different AUTOSAR standard, the Secure Hardware Extensions (SHE),
and that the new key is encrypted under an existing key — the current SecOC key
or the MASTER_ECU_KEY — so a device can install it without an attacker obtaining
it. The post gives no message format or numbers for this, so there is little to
tie numerically; this file records the correspondence with the SHE standard and
one genuine figure tie, read from the primary source
(AUTOSAR_TR_SecureHardwareExtensions.pdf, R20-11 — the same release as the PRS
already in this project). The PDF was read, not executed; this is a premise
cross-check, judgement rather than proof.

SHE memory-update protocol (TR section 4.9.1, widths from 4.7.7/4.7.9):

* M1 (128 bits): UID | slot ID | AuthID.
* M2 (256 bits): CID' | FID' | 0-block | KID' (the new key), CBC-encrypted under
  K1 = KDF(AuthID key, KEY_UPDATE_ENC_C), IV = 0.
* M3 (128 bits): CMAC under K2 = KDF(AuthID key, KEY_UPDATE_MAC_C) over M1|M2.
* M4 (256 bits), M5 (128 bits): the device's verification response.

Two correspondences with the post:

1. The new key KID' rides in M2, encrypted under K1, which is derived from the
   AuthID key — an existing key (e.g. MASTER_ECU_KEY, which Table 4.5 lets
   authorize other slots). The new key never encrypts its own update. This is
   exactly the post's section 2.4 claim. Recorded here in prose; no numeric tie.

2. The SHE key-update counter CID is "a saturating, unsigned counter with 2^28
   states" (section 4.4), 28 bits (4.7.9), and SHE stores KID' only if CID' is
   bigger than the stored CID — so it is monotonic and gives anti-rollback on
   key loads. This is a DIFFERENT counter from the SecOC Freshness Trip Counter,
   which the reading of section 4 (post line "no anti-rollback protection on the
   Trip Counter") found unprotected on this ECU. So that gap is this ECU's
   SecOC design, not inherited from SHE: SHE's own update counter is anti-rollback
   by the standard. The theorem below proves the SHE acceptance rule is strictly
   monotonic; the contrast with the Trip Counter is recorded in the reading.
-/

namespace SecOC.She
open SecOC

/-! ## The SHE key-update counter -/

/-- Section 4.7.9: CID is 28 bits. -/
def counterBits : Nat := 28
/-- Section 4.4: "a saturating, unsigned counter with 2^28 states". -/
def counterStates : Nat := 268435456

/-- The two figures the standard gives for the counter agree: a 28-bit field has
2^28 states. -/
theorem counter_width_matches_states : 2 ^ counterBits = counterStates := by decide

/-- SHE accepts a key update only when the presented counter CID' is strictly
greater than the stored CID (section 4.9.1). -/
def accepts (storedCID presentedCID : Nat) : Bool := decide (storedCID < presentedCID)

/-- An accepted SHE key update strictly increases the stored counter, so no two
accepted updates can repeat a counter value: the update counter is monotonic and
anti-rollback. (The SecOC Freshness Trip Counter, found unprotected in the
reading of section 4, is a different counter.) -/
theorem key_update_counter_is_monotonic :
    ∀ storedCID presentedCID, accepts storedCID presentedCID = true → storedCID < presentedCID := by
  intro s p h
  simpa [accepts] using h

/-! ## AES-CMAC width -/

/-- SHE's M3 and M5 are 128-bit AES-CMACs (section 4.9.1). -/
def sheCmacBits : Nat := 128

/-- The post's payload CMAC (`Checks.cmacBytes`, 16 bytes, from the section 5.3
figure) is a full 128-bit AES-CMAC, the same width as SHE's M3/M5 message MAC.
Both use AES-CMAC untruncated; they protect different messages (the post's is the
RAM upload, SHE's is the key-update exchange). -/
theorem cmac_width_matches_she : cmacBytes * 8 = sheCmacBits := by decide

end SecOC.She
