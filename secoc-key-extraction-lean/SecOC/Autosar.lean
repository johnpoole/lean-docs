import SecOC.Checks

/-!
# Cross-check against the AUTOSAR SecOC Protocol specification

Not part of the neutral pass. The post names its standard only generically
("a new standard by AUTOSAR"; footnote 2 adds JasPar ST-CSP-6). This file backs
the post's message-level bit widths (the figures encoded in `Checks`) with the
field definitions of the AUTOSAR SecOC Protocol Requirements Specification,
R20-11 (AUTOSAR_PRS_SecOcProtocol.pdf), an outside source read by hand.

Each field SIZE the spec prescribes is given a named def here, sourced to a
requirement, and the post's `Checks` value is proved equal to it, so these
checks now rest on the spec's definition, not on the post's figure:

* Data Id = 16 bits (PRS_SecOc_00208, requirement text).
* Truncated Authenticator = the 28 most significant MAC bits (Profile 3 /
  JASPAR, PRS_SecOc_00630, requirement text). The post's figure keeps bits
  128..100, which are the 28 most significant -- so size AND position match.
* Truncated Freshness Value = 4 bits (Profile 3, PRS_SecOc_00630). The post's
  SIZE matches (4 bits); its POSITION does not plainly match -- see below.
* Secured I-PDU order `AuthenticIPDU | FreshnessValue(trunc) |
  Authenticator(trunc)` (PRS_SecOc_00211) -- three content fields, the post's
  order.

Two honest caveats, both found by reading the post's figures and the PDF
directly:

1. Truncated-FV POSITION is open. Profile 3 carries the 4 LEAST SIGNIFICANT bits
   of the Freshness Value, i.e. bits 0..3. The post's Freshness Value figure puts
   its 4-bit truncated window at bits 2..5 (its bracket runs from edge 6 to edge
   2), with an unlabeled hatched box below it at bits 0..1 (edges 2 to 0). The
   two windows coincide only if those low 2 bits are unused padding
   (PRS_SecOc_00105 zero-fills unused bits), which would make the effective FV
   46 bits whose 4 least significant bits are bits 2..5. The post does not say
   what the hatched box is, so whether the post matches Profile 3 on position
   cannot be settled. Recorded by `truncated_fv_position_is_open`.

2. Full Freshness Value length. The post's MAC-input Freshness Value is 48 bits
   (the "Data to Authenticator" figure). The Profile 3 parameter table lists
   SecOCFreshnessValueLength = 64. The two differ. The general requirement sizes
   the FV length by key lifetime and counter usage (configuration), while
   PRS_SecOc_00600 says each profile shall provide this length and Profile 3's
   is 64. So whether 48 is "permitted configuration" or "a departure from
   Profile 3" is a judgement that turns on whether the ECU claims Profile 3
   conformance. Lean proves only that 48 is not 64 (`full_fv_differs_from_profile3`).

On sourcing: the widths above are taken from the PRS requirement TEXT. The
profile parameter tables are not used as authority: a direct read of the PDF
found Profile 3's table lists SecOCAuthInfoTruncLength = 24 while its own
requirement text says 28 -- an internal inconsistency in the document. The post
follows the requirement text (28).

The post's FV internal subdivision (Trip/Reset/Message counters, the Reset Flag)
is NOT specified by this PDF: Profile 3 (PRS_SecOc_00630) defers the FV
construction to [UC_SecOC_00202], which is not included here. So the imprecise
internal boundaries flagged in the reading of section 2.1 cannot be settled from
this document.

Lean checks that the post's typed numbers equal the spec numbers typed here; it
does NOT read the PDF, nor confirm the post's ECU in fact follows AUTOSAR. This
is a premise cross-check, judgement rather than proof.
-/

namespace SecOC.Autosar
open SecOC

/-! ## Sizes the spec prescribes (requirement text) -/

/-- AUTOSAR DataToAuthenticator (PRS_SecOc_00208) opens with the "full 16-bit
representation of the Data Id", Big-Endian. The post's MAC-input Message ID,
read from `Checks.macInput`, is 16 bits -- so it is AUTOSAR's Data Id, and the
standard also settles the Big-Endian byte order the figures leave unstated. -/
def specDataIdWidth : Nat := 16

theorem data_id_width_matches_autosar : macInput.headD 0 = specDataIdWidth := by decide

/-- AUTOSAR Profile 1 (PRS_SecOc_00610) keeps the top 24 bits of the CMAC;
Profile 3 / JASPAR (PRS_SecOc_00630) keeps the top 28. The post's truncated
authenticator, read from `Checks.truncatedAuthenticator`, is 28 bits -- matching
Profile 3's requirement text, not Profile 1. The post's figure keeps bits
128..100, the 28 most significant, so the position matches too. -/
def autosarProfile1TruncMac : Nat := 24
def autosarProfile3TruncMac : Nat := 28

theorem mac_truncation_matches_profile3 :
    truncatedAuthenticator = autosarProfile3TruncMac
      ∧ truncatedAuthenticator ≠ autosarProfile1TruncMac := by decide

/-- Profile 3 (PRS_SecOc_00630) carries 4 bits of the Freshness Value as the
truncated FV. The truncated-FV field of the post's secured message
(`Checks.securedMessage`, second field) and the truncated-FV window on the post's
Freshness Value figure (`Checks.truncatedFvWindow`) are both 4 bits -- so the
SIZE matches Profile 3. This says nothing about which 4 bits; see
`truncated_fv_position_is_open`. -/
def autosarProfile3TruncFv : Nat := 4

theorem truncated_fv_size_matches_profile3 :
    securedMessage[1]? = some autosarProfile3TruncFv
      ∧ truncatedFvWindow = autosarProfile3TruncFv := by decide

/-- AUTOSAR Secured I-PDU (PRS_SecOc_00211): `AuthenticIPDU | FreshnessValue |
Authenticator` (truncated), three content fields. The post's secured message,
`Checks.securedMessage`, also has three content fields (payload, truncated
freshness, truncated authenticator). Lean checks the field count against the
standard's; the field order was matched by hand. -/
def autosarSecuredFields : List String := ["payload", "freshness", "authenticator"]

theorem secured_pdu_field_count_matches_autosar :
    securedMessage.length = autosarSecuredFields.length := by decide

/-- Headline: every field SIZE the spec prescribes matches the post -- the Data
Id (16), the truncated authenticator (28) and the truncated Freshness Value (4).
Position matches too for the Data Id and the MAC; it is open for the truncated
FV (next theorem). -/
theorem prescriptive_sizes_match_spec :
    macInput.headD 0 = specDataIdWidth
      ∧ truncatedAuthenticator = autosarProfile3TruncMac
      ∧ truncatedFvWindow = autosarProfile3TruncFv := by decide

/-! ## Where the post and the spec do not plainly agree -/

/-- Truncated-FV POSITION. Both windows are written in the figure's EDGE
notation `(high, low)`, where a field spans the bits from `low` up to but not
including `high`, so its width is `high - low`. Profile 3 carries the 4 least
significant FV bits, i.e. bits 0..3, which in edge notation is `(4, 0)`. The
post's figure brackets its 4-bit window at edges `(6, 2)`, i.e. bits 2..5. These
windows are not the same, so the post matches Profile 3 on position only under
the extra assumption that the figure's low 2 bits (bits 0..1, the unlabeled
hatched box at edges `(2, 0)`) are padding. Lean records the two windows, both in
edge notation, and that they differ. -/
def blogTruncFvWindow : Nat × Nat := (6, 2)
def profile3TruncFvWindow : Nat × Nat := (4, 0)

theorem truncated_fv_position_is_open :
    blogTruncFvWindow ≠ profile3TruncFvWindow := by decide

/-- Full Freshness Value length. The post's MAC-input FV
(`Checks.freshnessValueBits`) is 48 bits; the Profile 3 parameter table lists 64.
Lean records only that they differ; whether this is permitted configuration or a
departure from Profile 3 is a judgement (see the file header). -/
def autosarProfile3FullFvTable : Nat := 64

theorem full_fv_differs_from_profile3 :
    freshnessValueBits = 48 ∧ freshnessValueBits ≠ autosarProfile3FullFvTable := by decide

end SecOC.Autosar
