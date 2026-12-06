# Rubicon Register — hash-chained append-only ledger

Format: seq | ISO timestamp | author | prev-entry-sha256 |
entry text. Entries never edited; corrections are new entries.
Register commits are PI-signed (single-signer reality);
checkpoint tag per closed tranche (R-D6).

## E-0001
timestamp: 2026-12-05T22:00:00Z
author: PI (recorded by agent)
prev: GENESIS
sha256: 3c93b11c80b18e3ed83c3c4c215dd85cf55898a5d4294ee0a018c5d7ea5c1166
text: SUBJECT PIN EXECUTED (R-D10): Reference Standard M v1.83.1; tag 4ccc9502ac9f8d7ca4c3bd877b0d308eec4d0e1d (annotated, GPG-signed); commit ad679d0e9d82558daa930d87d35ca36833b7dff6; AGPLv3; conformance claim ANSI/MDC X11.1-1995 (ISO/IEC 11756:1999) recorded as vendor claim.

## E-0002
timestamp: 2026-12-05T23:00:00Z
author: agent (verified)
prev: 3c93b11c80b18e3ed83c3c4c215dd85cf55898a5d4294ee0a018c5d7ea5c1166
sha256: 317634c357a113df8b3b09b822a9bc9f475305c703f164bed01a6839aa6d5f24
text: D-3 CENSUS EXECUTED: 50 .c files, 32,049 C LOC, 9 .h files 1,948 LOC, no C++. R-D2 gate PASSED (full coverage feasible). Provenance fact: RSM derived from MUMPS V1 (BSD-3, R. D. Newman 1999-2018).

## E-0003
timestamp: 2026-12-06T00:00:00Z
author: agent (verified)
prev: 317634c357a113df8b3b09b822a9bc9f475305c703f164bed01a6839aa6d5f24
sha256: 933a9ead6b77111f30fcbc08a63727db47f909434ca6a6359ca542fded6ef1ac
text: T-1 EXTENSION INVENTORY: 19 commands + comment; 24 intrinsic functions; 17 special variables; 7 ssvns; 20 operators; author conformance-clause exceptions (extensions and restrictions); transaction processing NOT implemented; corpus strata S1-S18 proposed.

## E-0004
timestamp: 2026-12-06T01:00:00Z
author: agent (verified)
prev: 933a9ead6b77111f30fcbc08a63727db47f909434ca6a6359ca542fded6ef1ac
sha256: fd9de8c7842212f937fd90da08339207722f199ae69fe1e5b98aea86beba7a0e
text: T-2 BINDING ROSTER: 342 function units, 27,031 body LOC, no duplicate names, all 50 files; supersedes the 352 census heuristic. T-3 CALL GRAPH: 1,002 internal edges, 9 recursive units, 6 SCCs, 18 dependency tranches (deepest-first render schedule per R-PR7). ST_SymGet verified dead code (comment block). Scan is conservative (function pointers by address not captured).

## E-0005
timestamp: 2026-12-06T02:00:00Z
author: agent (verified)
prev: fd9de8c7842212f937fd90da08339207722f199ae69fe1e5b98aea86beba7a0e
sha256: c06d3eff26a7c375773bc8533526cb2e35b887b226bc278646625fed1c0f7ba3
text: T-5 BIBLIOGRAPHY SEEDED (D-9): 12 entries, sections A-D, live-web verification recorded; update protocol appended. T-4 PREPARED: oracle-build-recipe.md staged for the PI-designated Ubuntu fleet node; Dafny 4.11.0 verified latest stable; Ruby pin pending PI choice (MRI 4.0.10 vs 3.4.13); gcc pin pending fleet build report.
