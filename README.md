# l5-sod-vacation-chain — Certificate Verification Smart Contract

**Study reference.** Rewrite in your own words; never submit code you cannot explain (Rule 6).

## Description
A Solidity contract that registers fictional academic certificates by id + SHA-256 hash, rejects duplicates,
verifies a submitted hash, and emits a registration event.

## Features
register(id, hash, studentRef) with two require checks; verify(id, hash) returning bool;
getStudentRef; event logs; tested on Remix VM with fake ETH only.

## Technologies
Solidity ^0.8.24, Remix IDE, Remix VM, SHA-256 hash generator.

## How to run
Open remix.ethereum.org → create `contracts/CertificateVerification.sol` → compile → Deploy & Run →
environment **Remix VM** → Deploy → call register and verify. See `TEST_RESULTS.md` for the seven screenshots.

## Folder structure
```
contracts/CertificateVerification.sol   screenshots/   report/   TEST_RESULTS.md
```

## Safety
No real cryptocurrency, wallet, seed phrase, payment or real student data.

## Author
Name: Birashoboka Gift Temoin · Class: L5 SOD A (World Mission High School) · Index: not provided — add from your school record · GitHub: `busi9970-hub` · Repository link: https://github.com/busi9970-hub/l5-sod-vacation-chain

## Six push dates
1 Wed 23/12/2026 (Day 1 setup) · 2 Fri 25/12/2026 (planned) · 3 Sun 27/12/2026 (planned) · 4 Wed 30/12/2026 (planned) · 5 Fri 01/01/2027 (planned) · 6 Sun 03/01/2027 (planned)

## AI use log
18–23/12/2026 | OpenCode AI assistant | Asked AI to explain concepts, debug errors, prepare the README and repository setup | Learned the project rubric and the six-date GitHub rule | Verified the setup, saved the collaborator invitation evidence and checked the documentation myself.
