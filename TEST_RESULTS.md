# Blockchain test table — STUDY REFERENCE (evidence from real Remix VM run)

Hash method used: **SHA-256** on the fictional text `CERT-2026-0001`, computed with Python `hashlib.sha256(text.encode()).hexdigest()`.
The same method was used for registration and verification. Fictional student reference only.

Hashes used in the run:
- `CERT-2026-0001` → `0x0ac60cfe01f7a2c5137486aac8d1e65740729e4cddad3afd543c4ce98f9123a2` (registered document)
- `CERT-2026-0002` → `0x79ea3ede10028eed422ca2ee8e072e720713949be60d7158141e261e34405c13` (changed text, used as a wrong/submitted hash)
- `cert-2026-0001` → `0x7d45426960f92c6483bc25a9f32fe186593853fa044833975ebb2a52cd7e498d` (case change gives a different hash)

In Solidity the `bytes32` value is the `0x`-prefixed form of the SHA-256 digest.

Deployed contract address on Remix VM (Osaka): `0xd9145CCE52D386f254917e481eB44e9943F39138`
Deploying account: `0x5B38Da6a701c568545dCfcB03FcB875f56beddC4` (100.000 fake ETH)

| Test | Input used | Expected result | Actual result (screenshot no.) |
|---|---|---|---|
| Registration | id `CERT-2026-0001`, hash `0x0ac60c…3a2`, ref `STU-DEMO-001` | Registered, event emitted | **Screenshot 4** — passed. Transaction `0x757d88…d4ca`, block 2, status `1`, logs `1`, event `CertificateRegistered` with args `0x0ac60c…3a2`, `STU-DEMO-001`, `0x5B38…eddC4`; 96582 gas |
| Verification (valid) | id `CERT-2026-0001`, correct hash `0x0ac60c…3a2` | `true` | **Screenshot 5** — passed. `verify` returned `bool: true` |
| Verification (modified) | id `CERT-2026-0001`, hash `0x79ea3e…4c13` | `false` | **Screenshot 6** — passed. `verify` returned `bool: false` |
| Duplicate registration | same id `CERT-2026-0001`, same hash and ref again | Reverted: "Certificate already registered" | **Screenshot 7** — passed. Transaction reverted to initial state; reason `"Certificate already registered"` |
| Unknown certificate id | id `CERT-9999`, hash `0x0ac60c…3a2` | Reverted: "Unknown certificate id" | **Screenshot 8** — passed. `verify` call reverted; reason `"Unknown certificate id"` |

Screenshot checklist:
1. `01_remix_code.png` — contract code in Remix editor
2. `02_remix_compile.png` — successful compilation
3. `03_remix_deployed.png` — deployed contract with address on Remix VM
4. `04_remix_register_event.png` — registration transaction and `CertificateRegistered` event
5. `05_remix_verify_valid.png` — `verify` returned `true`
6. `06_remix_verify_modified.png` — `verify` returned `false`
7. `07_remix_duplicate_revert.png` — duplicate registration revert
8. `08_remix_unknown_id.png` — unknown id revert (optional test)

All testing was done on **Remix VM** with fake ETH. No wallet, no real money, no real student data.
