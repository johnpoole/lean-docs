/-!
# Part 3: the article's security claims as logic

Not part of the neutral pass. A few of the article's claims are written as
definitions over an abstract model, and Lean proves what follows. Which claims
to model and how to read each was the formalizer's choice; the readings are
recorded beside each result.

The model is deliberately abstract. A block cipher is any family of bijections
on a type of blocks (one bijection per key), with no assumption about AES
beyond invertibility. This is weaker than real AES, so a property proved here
holds for any such cipher; it says nothing about AES's strength.

Three claims are modelled:

1. Security access (sections 5.2): the login key is a function of the firmware
   secret and the seed/data, so anyone holding the extracted secret can log in.
2. The two mistakes (section 7): a symmetric tag whose key is in the firmware is
   forgeable after a firmware dump; an asymmetric signature is not, provided the
   private key is not in the firmware. The proviso is an outside assumption,
   named as a hypothesis.
3. The HSM signing oracle (section 8): with code execution on a newer ECU, an
   attacker who cannot read the key can still get a valid tag for any message by
   asking the HSM, which breaks message authenticity. The oracle property is an
   outside assumption, named as a hypothesis.
-/

namespace SecOC.Model

/-! ## An abstract block cipher -/

/-- A family of bijections on `Block`, one per `Key`, with an explicit inverse. -/
structure Cipher (Block : Type) where
  enc : Block → Block → Block
  dec : Block → Block → Block
  dec_enc : ∀ k x, dec k (enc k x) = x
  enc_dec : ∀ k x, enc k (dec k x) = x

variable {Block : Type}

/-! ## 1. Security access (sections 5.2, seed/key figure)

Reading: the ECU holds a 16-byte `secret`. The tester sends `data` with the
seed request; the ECU returns a random `seed`. The derived key is
`enc secret data`, and the login key is `dec (enc secret data) seed`. The ECU
accepts the tester when the tester's key equals the ECU's own computation. -/

/-- The login key, as both sides compute it. -/
def loginKey (c : Cipher Block) (secret data seed : Block) : Block :=
  c.dec (c.enc secret data) seed

/-- The ECU accepts a submitted key exactly when it equals the login key. The
check depends on nothing the attacker lacks once `secret` is known. -/
def ecuAccepts (c : Cipher Block) (secret data seed submitted : Block) : Prop :=
  submitted = loginKey c secret data seed

/-- An attacker who has extracted `secret` logs in: the key they compute from
`secret`, the `data` they chose and the `seed` they are given is accepted,
with no other secret from the ECU. -/
theorem attacker_with_secret_logs_in
    (c : Cipher Block) (secret data seed : Block) :
    ecuAccepts c secret data seed (loginKey c secret data seed) := rfl

/-- The random seed adds freshness, not secrecy: for a fixed secret and data,
the login key is a function of the seed alone, so two sessions with the same
seed produce the same key. -/
theorem seed_determines_the_key
    (c : Cipher Block) (secret data seed seed' : Block) (h : seed = seed') :
    loginKey c secret data seed = loginKey c secret data seed' := by rw [h]

/-! ## 2. The two mistakes (section 7)

A tag scheme over a type of messages and tags. `tag` makes a tag; the verifier
accepts `(m, t)` when `t = tag kVerifyModel m`. We model what a firmware dump
hands the attacker and whether that suffices to make an accepted tag. -/

structure TagScheme (Msg Tag : Type) where
  /-- Make a tag from the signing key and a message. -/
  tag : (signKey : Nat) → Msg → Tag
  /-- The key the verifier checks against. -/
  verifyKey : Nat

/-- The verifier accepts a message/tag pair. -/
def accepts {Msg Tag : Type} [DecidableEq Tag]
    (s : TagScheme Msg Tag) (m : Msg) (t : Tag) : Prop :=
  t = s.tag s.verifyKey m

/-- Symmetric case (CMAC): one key both makes and verifies tags, and it is the
key the firmware contains. -/
def symmetric {Msg Tag : Type} (tagFn : Nat → Msg → Tag) (k : Nat) : TagScheme Msg Tag :=
  { tag := tagFn, verifyKey := k }

/-- The main mistake, modelled: once the symmetric key `k` is extracted from the
firmware, the attacker makes an accepted tag for ANY message `m` -- just run the
tag function on the extracted key. SecOC's authenticity guarantee fails. -/
theorem symmetric_tag_is_forgeable_after_firmware_dump
    {Msg Tag : Type} [DecidableEq Tag] (tagFn : Nat → Msg → Tag) (k : Nat) (m : Msg) :
    accepts (symmetric tagFn k) m (tagFn k m) := rfl

/-- Asymmetric case (PKCS#1 RSA, the article's fix): the verifier checks against
a public key; a separate private key makes signatures. -/
structure SignatureScheme (Msg Sig : Type) where
  sign : (privKey : Nat) → Msg → Sig
  privateKey : Nat
  publicKey : Nat
  /-- Accept exactly the signatures made with the matching private key. -/
  verify : Msg → Sig → Prop
  verify_iff : ∀ m t, verify m t ↔ ∃ m', t = sign privateKey m' ∧ m' = m

/-- Outside assumption A2 (section 7, and standard practice), passed as a
hypothesis: the firmware does not contain the private signing key. We model
"what the attacker can produce from the firmware" as a set of signatures that
does not include anything signed with the private key. -/
theorem asymmetric_signature_not_forgeable_from_firmware
    {Msg Sig : Type} (s : SignatureScheme Msg Sig) (m : Msg) (t : Sig)
    (fromFirmware : Sig → Prop)
    -- A2: nothing the attacker can produce from the firmware was signed with the private key
    (A2 : ∀ u, fromFirmware u → ¬ ∃ m', u = s.sign s.privateKey m')
    (produced : fromFirmware t) :
    ¬ s.verify m t := by
  intro hv
  rcases (s.verify_iff m t).1 hv with ⟨m', ht, _⟩
  exact A2 t produced ⟨m', ht⟩

/-! ## 3. The HSM signing oracle (section 8)

Reading: on a newer ECU the key sits in an HSM and cannot be read from RAM, but
code running on the ECU can ask the HSM to tag any message. So the attacker's
power is not "knows the key" but "can obtain a tag for any message". -/

/-- Outside assumption A3 (section 8), as a hypothesis: the HSM returns a valid
tag for any message presented to it. `oracle m` is the tag the HSM returns. -/
theorem hsm_oracle_breaks_authenticity
    {Msg Tag : Type} [DecidableEq Tag] (s : TagScheme Msg Tag) (m : Msg)
    (oracle : Msg → Tag)
    -- A3: the HSM's tag for any message is one the verifier accepts
    (A3 : ∀ m', accepts s m' (oracle m')) :
    accepts s m (oracle m) :=
  A3 m

/-- The oracle attack needs no key: it is stated entirely in terms of `oracle`,
the per-message tag, with no `verifyKey` of the scheme supplied to the
attacker. This records the article's point that authenticity falls even though
the key is never extracted. -/
theorem oracle_attack_uses_no_key
    {Msg Tag : Type} [DecidableEq Tag] (s : TagScheme Msg Tag) (m : Msg)
    (oracle : Msg → Tag) (A3 : ∀ m', accepts s m' (oracle m')) :
    ∃ t, accepts s m t := ⟨oracle m, A3 m⟩

end SecOC.Model
