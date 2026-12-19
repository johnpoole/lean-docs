"""Every unit of the article, read one at a time.

For each of the 68 units (one paragraph or list item, see extract.py): a
restatement in plain, equivalent words, and any problem found in it. Written by
hand (by Claude) from the full text of the article and its figures. A
restatement says what the unit says and adds no interpretation.

Kinds of problem:
  U undefined     a term the unit relies on that the article never defines and
                  that nothing outside the article defines either (see TERMS
                  for terms defined by an outside standard the post names)
  A ambiguous     wording that can fairly be read two ways, or a transcription
                  slip in the text
  G gap           a value or condition the unit leaves out, or that the article
                  itself marks as unknown
  I inconsistent  two places in the article that do not agree

Keyed by the unit number (1..68) from build.py / extract.py.

TERMS lists the terms the article uses but never defines, each with the outside
source that does define it and whether the article names that source. These are
recorded, not treated as problems: a blog post properly leaning on cited
standards is not thereby faulty.
"""
U, A, G, I = 'undefined', 'ambiguous', 'gap', 'inconsistent'

ANALYSIS = {
1: ("SecOC is an AUTOSAR standard that adds a Message Authentication Code to CAN bus messages, so a device without the secret AES key cannot talk to the vehicle; this also blocks the owner from fitting third-party devices the maker has not sanctioned.",
    [(I, "The claim that SecOC prevents a device without the key from communicating is stated without qualification here, but section 4's first finding (a wrong-MAC message is fully processed for the first second after boot) and section 7 (the key can be extracted) both narrow it.")]),
2: ("The post explains how the authors broke SecOC on a 2021 RAV4 Prime by attacking the power-steering ECU, originally to run openpilot but usable for other aftermarket devices; the code is in the I-CAN-hack/secoc repository.", []),
3: ("Order of the post: an introduction to SecOC, then firmware extraction and reverse engineering, then how the bootloader does updates and how that is used to get code execution.", []),
4: ("The author credits former colleague Greg Hogan, who helped start the research and with reverse engineering.", []),
5: ("SecOC adds authenticity checking to CAN messages. It trades cryptographic soundness against computation time (the authenticator must not disturb an ECU's real-time work) and brute-force resistance against usable payload (only part of the authenticator fits, since a standard CAN message carries only 8 bytes).", []),
6: ("Authenticity checking for CAN is not new but was done with proprietary checksums that could be forged once reverse engineered (Miller and Valasek); AUTOSAR's SecOC instead uses AES CMAC, which is fast and hardware-supported, with profiles trading brute-force resistance against payload room left to the implementer.",
    [(A, "The text repeats a word: 'a balance between between brute-force resistance and usable payload'.")]),
7: ("A diagram gives an overview of SecOC on the sender and receiver sides; the following sections detail each part.", []),
8: ("A monotonically increasing counter, the Freshness Value (FV), is included in the MAC to stop replay/cut-and-paste attacks; it must not repeat even across drives. It is built from the counters that follow.", []),
9: ("Trip Counter: incremented each time the vehicle starts; held by the SecOC coordinator (e.g. the gateway) and broadcast to the network in the synchronization message.", []),
10: ("Reset Counter: incremented at a fixed interval; also part of the synchronization message.", []),
11: ("Message Counter: incremented for each message an ECU sends; reset to zero when the Reset Counter increments.", []),
12: ("Reset Flag: the least significant bits of the Reset Counter, added into the FV again so that a truncated FV still carries the low bits of both the Reset Counter and the Message Counter.",
    [(A, "The text gives the Reset Flag's width only as 'the least few significant few bits'; it is pinned to 2 bits only by the Freshness Value figure and the decoded message (RESET_FLAG = 2)."),
     (G, "From the Freshness Value figure, these are firm: total = 48 bits, Trip Counter = bits 48 to 32 (16), Reset Counter = bits 32 to 12 (20), the Reset Flag bracket = bits 14 to 12 (2, the Reset Counter's low bits), and the truncated-FV window = bits 6 to 2 (4). What is NOT determinable is the low end: the Message Counter width and the boundary between it, the re-added Reset Flag box and the unlabeled hatched box at bits 2 to 0. On the standard: AUTOSAR Profile 3 (PRS_SecOc_00630) fixes the truncated-FV SIZE at 4 bits, matching the figure, but as the 4 least significant bits (bits 0 to 3), whereas the figure's window sits two bits higher at bits 2 to 5 (bracket edges 6 to 2) -- so the position matches only if the hatched low 2 bits (bits 0 to 1) are padding, which the post does not state. The full FV length is 48 in the figure where Profile 3's parameter table lists 64; the spec sizes FV length by key lifetime and usage, so whether 48 departs from Profile 3 is a judgement. Profile 3 defers the FV's internal construction to UC_SecOC_00202, which is not in the PRS PDF, so the subdivision is not specified by that document.")]),
13: ("A synchronization message is sent periodically by the coordinator (e.g. the gateway) so every ECU uses the same Trip and Reset Counters; it carries both full counters and is itself protected by a MAC.", []),
14: ("The MAC input is the CAN Arbitration ID (the address), the payload and the Freshness Value concatenated; the MAC is a 128-bit AES CMAC (see NIST SP 800-38B / RFC 4493; pycryptodome has a reference implementation).",
    [(G, "The text names the three MAC-input fields but not their bit widths; the widths (ID 16, payload 32, FV 48, total 96) appear only in the figure. AUTOSAR (PRS_SecOc_00208) fixes the Data Identifier at a full 16 bits and Big-Endian encoding, matching the figure's 16-bit Message ID and settling the byte order the post leaves unstated.")]),
15: ("The sent message concatenates the payload, a few low bits of the Freshness Value, and the upper bits of the MAC. The low FV bits give the receiver the low bits of the Reset and Message Counters; combined with its own state the receiver rebuilds the full FV, recomputes the MAC, and compares it to the truncated MAC sent.",
    [(G, "The text says 'the upper bits of the MAC' without a number; the figure fixes it at the top 28 bits of 128.")]),
16: ("Because the MAC uses symmetric AES, every ECU must hold the same key, yet the key must stay hard for an attacker to learn. A workshop fitting a new component must be able to set its keys to match the car, and the key must not be obtainable by watching that rekeying (which an attacker could imitate).", []),
17: ("Key management is a separate AUTOSAR standard, Secure Hardware Extensions (SHE). The key point: a new key is delivered encrypted under a key already in the ECU, either the current SecOC key or the MASTER_ECU_KEY (meant never to change in the ECU's life), so the new ECU can decrypt it without an attacker learning it (see AUTOSAR SHE or Vector KB0012486).",
    [(I, "This paragraph calls the long-lived master key MASTER_ECU_KEY; section 4's third finding calls it the ECU_MASTER_KEY. The two names refer to the same key.")]),
18: ("The research began in early 2021 when the first SecOC Toyotas appeared; the 2021 RAV4 Prime was the most common though scarce in the chip shortage. SecOC later spread to more Toyotas, first Japanese-built, now US-built Corollas.", []),
19: ("A target ECU had to be one that uses SecOC on messages it sends or receives, making the power steering (EPS), forward camera and power train (PCM) ECUs all candidates.", []),
20: ("They chose the power steering (EPS): its microcontroller must meet safety standards such as ASIL-D, hopefully meaning older technology with fewer security features, and its firmware is usually small, easing reverse engineering.", []),
21: ("Unable to find a crashed car for parts, they bought a whole new steering rack. Its EPS held a Renesas RH850/P1M-E with a locked debug port; they extracted the firmware anyway with a Voltage Fault Injection attack, detailed in an earlier post.", []),
22: ("The extracted firmware has a typical automotive layout: a bootloader (a stand-alone application that talks over CAN and updates the main application) and the main application (power-steering logic plus some CAN diagnostic endpoints).", []),
23: ("Reverse engineering of the application began by finding distinct parts of the problem and meeting in the middle; here there were three leads to connect.", []),
24: ("First lead: UDS routine control 0x0110, which updates the SecOC keys. The UDS handlers were found via UDS error-code constants; a function using both 0x35 (Invalid Key) and 0x36 (Exceeded number of attempts) is usually the security-access handler, from which the routine-control handler can be reached.", []),
25: ("Second lead: incoming CAN messages must be validated, so they found the CAN registers in the datasheet, located the code reading the CAN bus, and followed the data to where the MAC is computed.", []),
26: ("Third lead: the implementation used no Hardware Security Module (HSM) and did all AES in software, so ghidra-findcrypt located the AES S-boxes, from which higher-level functions such as block encryption were identified.", []),
27: ("After many evenings and over a thousand labelled functions, they fully reverse engineered the SecOC checks and where the keys sit in RAM (no HSM). They still needed an arbitrary-read bug to extract the keys or a way to disable SecOC validation, which proved hard.", []),
28: ("A general audit of the SecOC handling, UDS handlers and other debug protocols (CCP/XCP) found no useful bypass, but did turn up a few noteworthy findings.", []),
29: ("SecOC checking is off for the first second after boot: during that window a message with a wrong MAC is fully parsed and processed. The window seems hardcoded and could not be lengthened.",
    [(G, "The window is given as 'the first second' with no exact threshold, and it is not said whether all SecOC message IDs are affected or only some.")]),
30: ("The UDS handler implements non-standard SIDs 0xAB and 0xBA, which process 5-character commands such as BAENA, JTEKM, JTRM1; their purpose is unknown.",
    [(G, "The article states the purpose of SIDs 0xAB/0xBA and their commands is unknown.")]),
31: ("A set of CAN Arbitration IDs (0x13 through 0x1a) can temporarily set a new SecOC key, but apparently still require knowledge of the ECU_MASTER_KEY, as a real key update does.",
    [(A, "Transcription slip: 'There are a set or CAN Arbitration IDs' reads as 'a set of'.")]),
32: ("There seems to be no anti-rollback protection on the Trip Counter.", []),
33: ("With no application path to the keys, attention moved to the bootloader, a stand-alone application whose job is flashing updates; a failed flash leaves the ECU in the bootloader to retry, so its UDS code had to be reverse engineered largely from scratch.", []),
34: ("The bootloader's UDS handlers allow flashing a region of application flash and uploading data to a region of RAM; some routines called functions in that RAM region. Its exact purpose took more work to establish, since no real updates exist to observe a reflash.", []),
35: ("The bootloader held no low-level flash write/erase code; instead it prepared the data to flash in a buffer and called a function in the RAM region with a pointer to it. So getting code into that RAM region would get it executed.", []),
36: ("Why reflashing works this way is unclear: perhaps to keep the ECU fool-proof (no erase code, since there are no update files to recover with) or to keep flexibility against a bootloader bug otherwise unfixable in the field.", []),
37: ("Triggering RAM code via a flash/erase request still needed a way to upload that code. This was hard: the ECU accepts only encrypted blobs with a correct CRC and CMAC, and a security-access step must be passed first. Since all the crypto was AES, the needed key material was already in the extracted firmware.", []),
38: ("Reverse engineering the bootloader's flashing state machines yielded the following update procedure.", []),
39: ("Step 1: jump to the bootloader using UDS SID 0x10 (Diagnostic Session Control).", []),
40: ("Step 2: authenticate with UDS SID 0x27 (Security Access): request a seed and send the matching key to log in (algorithm detailed later).", []),
41: ("Step 3: set AES keys/IV with UDS SID 0x2E (Write Data By Identifier): DID 0x203 (5 bytes, purpose unknown), DID 0x201 (AES key used to derive the encryption key) and DID 0x202 (AES IV).",
    [(G, "The article states DID 0x203's purpose is unknown.")]),
42: ("Step 4: upload 4 KiB of flashing routines to RAM address 0xFEBF0000 using UDS SIDs 0x34 (Request Download), 0x36 (Transfer Data) and 0x37 (Request Transfer Exit); here an exploit/shellcode is uploaded instead (payload detailed later).",
    [(A, "'4kb' means 4 KiB: the uploaded block is 0x1000 = 4096 bytes, as the payload layout confirms, not 4 kilobits or 4000 bytes.")]),
43: ("Step 5: run routine control (UDS SID 0x31), routine identifier 0x10f0, passing the address and size, to verify the CRC and CMAC of the uploaded data.", []),
44: ("Step 6: request to erase a random area with routine control 0xff00, passing the address and size; this triggers the uploaded shellcode.", []),
45: ("Before any upload the attacker must authenticate via UDS SID 0x27 (Security Access): normally a seed is requested, a cryptographic operation on it produces a key, and the ECU logs you in if the key is correct.", []),
46: ("Here the procedure differs: requesting the seed also sends 16 bytes of data. The ECU holds a 16-byte secret used as an AES key to encrypt that data; the result is a derived key, used in a second AES operation that decrypts the random seed into the login key.",
    [(I, "The companion exploit code the post links (extract_keys.py:101-102) runs the two AES operations in the opposite order: it DECRYPTS the sent data under the 16-byte secret, then ENCRYPTS the seed under the derived key -- the inverse of the post's 'encrypt the data, then decrypt the seed'. Same operands, both directions swapped; the code is the working attack. (The companion code also settles the mode this unit leaves unstated: single-block AES-128 ECB.)")]),
47: ("Before building the payload, two values are written with UDS SID 0x2E (Write Data By Identifier) to derive keys for decryption and CMAC: an AES key (DID 0x201) and an AES IV (DID 0x202).", []),
48: ("The uploaded payload must have a fixed format or it will not run. The code (flashing routines or shellcode) comes first. At offset 0xFD0 is a pointer to the entrypoint (here the payload start). At 0xFE0 are CRC32 values: the start address and size of the checked block, which are compared to expected values; the bootloader computes the block's CRC32 and expects 0xFFFFFFFF, achieved by a crafted padding value after the start and size.", []),
49: ("A CMAC check must also pass. Its key is derived like the security-access key: a second firmware secret (not the security-access one) encrypts DID 0x201 to make a derived key. The CMAC is computed over the payload including the CRC values, prepended with the IV (DID 0x202), under that derived key, and placed at the payload's end. The whole payload is then AES-CBC-encrypted with the same derived key and IV (DID 0x202).", []),
50: ("A Python script in the repository assembles the payload and includes a sample that extracts the SecOC keys; the secret needed to encrypt your own payloads is deliberately withheld.",
    [(G, "The secret required to encrypt one's own payloads is left out on purpose ('left as an exercise to the reader').")]),
51: ("Since the keys are readable from data flash or RAM (the bootloader does not clear RAM at startup), the shellcode just needs to dump a memory region over CAN and then reboot the ECU.", []),
52: ("The payload was built with a Dockerfile that prepares a cross compiler, building binutils and gcc for the v850-elf target; only gcc's first stage is needed, with no standard libraries or headers.", []),
53: ("A C shellcode writes the data into the right registers to send it over CAN (CAN peripheral usage from the chip User Manual or the firmware in Ghidra), compiled with v850-elf-gcc -ffreestanding and turned into a raw binary with v850-elf-objcopy, then wrapped into an ECU-acceptable payload by the steps above.", []),
54: ("Summary of the steps taken to give the owner full CAN access and valid SecOC MACs.", []),
55: ("Extracted the ECU firmware, using Fault Injection to bypass the locked debug port.", []),
56: ("Reverse engineered the application code to learn how SecOC works and where the keys sit in RAM.", []),
57: ("Reverse engineered the bootloader to learn the update procedure and how to upload and run shellcode.", []),
58: ("Built a shellcode that dumps the keys from RAM over CAN and then reboots the device.", []),
59: ("The key is extracted in seconds with no change to the vehicle; holding it lets the attacker send any message and control drive-by-wire features such as Lane Keep Assist, Adaptive Cruise Control and Automatic Emergency Braking.", []),
60: ("Two developer mistakes made this possible. The main one is no proper cryptographic signature on the uploaded payload; this should use something like PKCS#1 RSA signatures, where extracting the firmware does not let you forge valid signatures. The second is storing the SecOC keys without an HSM, though without secure boot and code execution that matters less.",
    [(A, "Transcription slip: 'two mistakes made my the developers' reads as 'made by'.")]),
61: ("The post covers only the 2021 RAV4 Prime, then one of few SecOC cars; it remains to be seen whether the same methods apply to the 2024 Prius and 2024 Corolla, which also have SecOC and sell in far larger numbers.", []),
62: ("A quick look at a 2023 Corolla Cross EPS (also SecOC, same microcontroller and bootloader) made code execution trivial again and let them extract firmware without fault injection; but Toyota had moved SecOC off software and started using the microcontroller's HSM.", []),
63: ("In theory SecOC is still breakable on HSM cars: with code execution you can ask the HSM to sign any message, turning the ECU into a signing oracle.", []),
64: ("In practice you cannot simply pull the keys from RAM for use in a third-party device; how the HSM is used needs more study. The keys might be extractable another way, e.g. during rekeying; as a last resort SecOC can be disabled by patching firmware, though that is inelegant.", []),
65: ("Footnote 1: 'Remote Exploitation of an Unaltered Passenger Vehicle'; the checksum reverse engineering is on page 78.", []),
66: ("Footnote 2: the SecOC standard is also known as JasPar ST-CSP-6, Requirements Specification for Message Authentication.", []),
67: ("Footnote 3: the steering-rack part number is 44250-42310.", []),
68: ("Footnote 4: UDS is ISO 14229-1, the standard diagnostics protocol on every modern ECU.", []),
}

# Terms the article uses but never defines. Each is defined by an outside
# source; the last field is whether the article itself names that source.
TERMS = [
    ("CAN bus", "ISO 11898", False),
    ("AES", "FIPS 197", False),
    ("AES CMAC", "NIST SP 800-38B / RFC 4493", True),
    ("UDS", "ISO 14229-1", True),
    ("SecOC", "AUTOSAR; JasPar ST-CSP-6", True),
    ("SHE (Secure Hardware Extensions)", "AUTOSAR SHE; Vector KB0012486", True),
    ("MASTER_ECU_KEY", "AUTOSAR SHE", True),
    ("ASIL-D", "ISO 26262", False),
    ("Voltage Fault Injection", "the authors' earlier blog post", True),
    ("CRC32", "common usage (ISO 3309 / ITU-T V.42)", False),
    ("HSM", "common usage; AUTOSAR", False),
    ("PKCS#1 RSA", "RFC 8017", False),
]
