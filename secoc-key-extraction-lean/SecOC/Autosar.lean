import SecOC.Checks

/-!
# Cross-check against the AUTOSAR SecOC Protocol specification

Not part of the neutral pass. The post names its standard only generically
("a new standard by AUTOSAR"; footnote 2 adds JasPar ST-CSP-6). This file
records the correspondence between the post's message-level structure (the
figures encoded in `Checks`) and the AUTOSAR SecOC Protocol Requirements
Specification, R20-11 (AUTOSAR_PRS_SecOcProtocol.pdf), an outside source.

Each theorem below compares a number the post gives (read from `Checks`, which
was typed from the post's figures) against an AUTOSAR figure typed by hand from
the PRS. Lean checks that the two typed numbers agree; it does NOT check either
against the PDF, nor that the post's ECU in fact follows AUTOSAR. This is a
premise cross-check, judgement rather than proof.

What the standard does NOT fix is left to prose: section 5.1.1 of the PRS leaves
the Freshness Value's internal structure (its counters and their widths) to the
implementer, so the post's Trip/Reset/Message-counter subdivision is the ECU
maker's design and the imprecise internal boundaries flagged in the reading of
section 2.1 cannot be settled from the standard. That is recorded in the reading
and on the page, not asserted here as a theorem (it is not a mathematical fact).
-/

namespace SecOC.Autosar
open SecOC

/-- AUTOSAR DataToAuthenticator (PRS_SecOc_00208, section 5.1.1) opens with the
"full 16-bit representation of the Data Id", Big-Endian. The post's MAC-input
Message ID, read from `Checks.macInput`, is 16 bits -- so it is AUTOSAR's Data
Id, and the standard also settles the Big-Endian byte order the figures leave
unstated. -/
theorem data_id_width_matches_autosar : macInput.headD 0 = 16 := by decide

/-- AUTOSAR Secured I-PDU (PRS_SecOc_00211): `AuthenticIPDU | FreshnessValue |
Authenticator` (truncated), three content fields. The post's secured message,
`Checks.securedMessage`, also has three content fields (payload, truncated
freshness, truncated authenticator). Lean checks the field count against the
standard's; the field order was matched by hand. -/
def autosarSecuredFields : List String := ["payload", "freshness", "authenticator"]

theorem secured_pdu_field_count_matches_autosar :
    securedMessage.length = autosarSecuredFields.length := by decide

/-- AUTOSAR Profile 1 (PRS_SecOc_00610) keeps the top 24 bits of the CMAC;
Profile 3 (PRS_SecOc_00630) keeps the top 28. The post's truncated authenticator,
read from `Checks.truncatedAuthenticator`, is 28 bits -- matching Profile 3, not
Profile 1. -/
def autosarProfile1TruncMac : Nat := 24
def autosarProfile3TruncMac : Nat := 28

theorem mac_truncation_matches_profile3 :
    truncatedAuthenticator = autosarProfile3TruncMac
      ∧ truncatedAuthenticator ≠ autosarProfile1TruncMac := by decide

end SecOC.Autosar
