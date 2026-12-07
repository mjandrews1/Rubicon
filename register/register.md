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

## E-0006
timestamp: 2026-12-06T02:05:00Z
author: agent (verified)
prev: c06d3eff26a7c375773bc8533526cb2e35b887b226bc278646625fed1c0f7ba3
sha256: f4d340f95b85595d73eceb98d1ec6b8589476f7cd5b9244c0d88305ad29b6844
text: T-3 TRANCHES CORRECTION (deviation + recovery): the prior tranches.txt (sha256 0f3d0901b04745a324285ab49de78eeb5df84253be413d875b458a8e3ce01beb) carried tic_bits/tic_block/tic_full tab-merge transcription defects that also distorted the graph (the tic_* names matched no edges). REGENERATED from byte-verified roster-canonical.tsv (dde9a2d8d51ca2bcfc61ba11e4fa73d57654bf0eaa8053644dd8fb58d39a0119) + edges-final.tsv (cc2927e0fb0535105209ceaba5cfd4dd3d953a7fd7b95571fa713a653325ee2e) by UNMODIFIED analyze.py (d50b8746e8720ad5e769ce6e491457690d0e9503410eee657e7f240a4afa996b): canonical schedule sha256 614647f3560451285ff623466ae9bddd5599685ea83b1402eb1c6e4278f1e01f, commit c5e85648156a922ba989a4a29f3305fd84e97307; the superseded file is NOT committed as canonical. Corrected stats SUPERSEDE E-0004's T-3 figures: 1,018 internal edges (was 1,002), 10 self-recursive units (was 9), zero isolated units (ic_bits NOT isolated), T0 = main+signalHandler only, ic_full T4 / ic_block T5 / ic_bits T6, tranche LOC range 51-5,030. roster5.tsv (e5351fa88c1bcd6ef3130e1cc6976f5954c3a1dc2d48613afaf56855d7c0cbe4) and edges-final.tsv committed to analysis/ in the same commit.

## E-0007
timestamp: 2026-12-06T02:05:30Z
author: agent (verified)
prev: f4d340f95b85595d73eceb98d1ec6b8589476f7cd5b9244c0d88305ad29b6844
sha256: 34cb5c6134fce6f1f6eb034a61eba34d3d235179893c2fee6a233596ff9a5c41
text: GLASS-BOX GOAL EXPANSION (PI ruling, charter round 4, commit 9a410b8b294ef1e2e9e4108b4eb60eb3b24fd1f5): R-GB1 drawn-thin event-stream architecture (the engine emits unit-boundary events; views are tooling beside the engine; instrumentation opt-in, side-effect-free, OUTSIDE the compared surface); R-GB2 ISO pane pinned to the MDC-distributed ANSI/MDC X11.1-1995 free copy (ISO/IEC 11756:1999 cited as its ISO twin); R-GB3 trace matrix ALL 342 units, every pane that exists, N/A marked honestly, filled at render time never backfilled; R-GB4 epistemic labels VERIFIED/TESTED/INSTRUMENTED on every view (agent-recorded consequence, amendable by dated PI note). Equivalence study UNAFFECTED: prereg E1, corpus, and byte-exact criterion stand. New tasks T-7 (ISO standard pin + clause index) and T-8 (event-stream spec + trace-matrix schema): block the FIRST RENDER, not the registration act.

## E-0008
timestamp: 2026-12-06T02:06:00Z
author: agent (verified)
prev: 34cb5c6134fce6f1f6eb034a61eba34d3d235179893c2fee6a233596ff9a5c41
sha256: 51fda9d270650a3f76bceee99fe6239782e6cea5498f1e847090c615afe399fc
text: T-4 ORACLE BUILD EXECUTED (PI on fleet node `container`, ~2026-12-06T01:55Z): default GNUmakefile build of RSM v1.83.1 (commit ad679d0e9d82558daa930d87d35ca36833b7dff6), clean (50 compiles + link, no warnings), no dbver override. PINS (prereg section 5): gcc (Ubuntu 15.2.0-16ubuntu1) 15.2.0; kernel Linux container 7.0.0-44-generic #44-Ubuntu SMP PREEMPT_DYNAMIC Fri Nov 6 02:38:04 UTC 2026 x86_64 GNU/Linux; oracle binary rsm sha256 1210209002f37901c7ba6a547601802bc97bac5b88c164351109033398722b64; build log committed at register/oracle-build.log, sha256 0c2faa472acd6a317d045cd225a38552b304ef91d6d22ecfc1c94461b9860308, byte-verified against the build host's tee copy. SMOKE TEST PASSED: volume RUBICON (4 KiB blocks, 1007 blocks, MGR UCI), environment 4 jobs / 64 MiB global buffers / 16 MiB routine space, rsm -x 'W "T4",! HALT' printed T4, clean shutdown via rsm -k. Recipe flag correction (smoke uses -x, not -e; -V is the version flag) recorded in docs/oracle-build-recipe.md.

## E-0009
timestamp: 2026-12-06T02:07:00Z
author: PI (recorded by agent)
prev: 51fda9d270650a3f76bceee99fe6239782e6cea5498f1e847090c615afe399fc
sha256: 311148bd1caeb7cd95ddab90752a9274ea6f1a03982f1291b3177e01f6be7b5b
text: REGISTRATION ACT (PI, act DATED 2026-12-05, America/Chicago; UTC 2026-12-06): prereg v0.9 ratified as THE REGISTRATION with pins filled (prereg/prereg-v0.9.md, this act commit); charter act entry records the act. Tranche schedule RATIFIED per R-PR7: analysis/tranches.txt sha256 614647f3560451285ff623466ae9bddd5599685ea83b1402eb1c6e4278f1e01f (the corrected regeneration; superseded 0f3d0901 defective per E-0006). Toolchain pins: Ruby MRI 4.0.10 (amended R-D8); Dafny 4.11.0 (R-D5); JDK OpenJDK 25 LTS (PI pin at the act, supersedes proposed 21; exact build string to be recorded at installation). Oracle pins per E-0008. RENDERING OPENS per prereg section 8 order of work, tranche by tranche deepest-first (T17 to T0), SCC members as units, rolling claim-verified gate per unit BEFORE any translated claim enters this ledger.

## E-0010
timestamp: 2026-12-06T02:20:00Z
author: PI (recorded by agent)
prev: 311148bd1caeb7cd95ddab90752a9274ea6f1a03982f1291b3177e01f6be7b5b
sha256: e4d731274d16c2c87264cccfe4799abdfbbee87994206ea39c9282897e1a0d9b
text: TRACK A RATIFICATIONS (PI en-bloc approval 2026-12-06; T-8 and A3 RATIFIED v1.0, A4 RULED per D-5): docs/t8-render-convention.md (sha256 40d6a10f superseded by this ratification edit; ratified version committed in this act) - engine event stream JSONL via RUBICON_TRACE, unit boundaries v0, m.step schema deferred; TRACE MATRIX SEEDED AT RATIFICATION per R-GB3: trace/matrix.tsv, 342 PENDING rows (tranche counts verified against the ratified schedule 614647f3; 21 SCC members tagged, 6 SCCs); render convention binding (immutable roster naming, flat Rubicon namespace, -fwrapv/mask helpers with gate lint, single State, no runtime gems; open-question defaults ratified as proposed). docs/a3-serialization-runner.md - prereg section 4 byte syntax FIXED (KEY|TAG:VALUE + END terminator, single \n, comma-separated M-literal subscripts, N:/S:/NULL tags, $ORDER depth-first walk, numeric-before-string collation, 63-subscript bound); RUBSER GUARD/SERIALIZE/CLEANUP with ^$GLOBAL cleanup; instrument-equivalence gate (both serializers byte-match the same hand-authored test set, shas registered); runner cycle with 10s cap, drop-on-timeout; per-batch volume default. docs/a4-core-eligibility.md - C1-C5 criteria, exemption taxonomy default-exempt with carve-out notes, render-time per-tranche decisions logged in the matrix, three-way protocol with disagreement classes into the E4 ledger; calibration 15-40 cores expected (honest minority). RENDERING DESIGN NOW FULLY RATIFIED; remaining render blockers: T-7 clause index, B2 stand-up (routine-load mechanism + cleanup verification), C3-C4 corpus.

## E-0011
timestamp: 2026-12-06T02:40:00Z
author: agent (verified)
prev: e4d731274d16c2c87264cccfe4799abdfbbee87994206ea39c9282897e1a0d9b
sha256: 62be4213ee69f8266dd8c81cb4953b8fce5507e8fc04451d867c0082b7207777
text: T-7 STANDARD PIN + CLAUSE INDEX EXECUTED: governing document ANSI/MDC X11.1-1995 (ISO/IEC 11756:1999 twin; ANSI clause numbering used). Pinned copy: the 1995-edition text in The Annotated M[UMPS] Standards as deployed at mumps-dev.github.io/jsr/Demo/AnnoStd (repo mumps-dev/mumps-dev.github.io, commit 4ad2a112c8a11dc94a2075079eafa3d4b486dba1, retrieved 2026-12-06 UTC); per-clause git blob SHA1 pins recorded in docs/t7-standard-index.md (sha256 ad9d39e08bbe88f06bee3e87ff9e3b4ab509b67116bf58e0c7e9f7a07a11c6b8). The MDC host 71.174.62.16/Demo/AnnoStd refused automated access; PI directed use of the GitHub Pages deployment of the same Annotated Standards. Coverage: 23 command pages (8.1.2-8.2.26) + general 8.1.x clauses, 22 intrinsic function clauses (7.1.5.1-7.1.5.22), 17 ISVs (7.1.4.10), 7 SSVNs (7.1.3.1-7.1.3.7), full operator map (7.2.1.1-7.2.3, 7.1.4.11, indirection at 7.1.2.x/8.1.3), structure map clauses 1-9. FINDINGS (divergence-ledger seeds): $INCREMENT (RSM-declared extension, no 1995 clause); $NEXT (introduced 1977, REMOVED in 1995; RSM implements it, conformance clause does not declare it); $REFERENCE (not defined in the 1995 standard per the AnnoStd editor's note; RSM implements it, undeclared). T-1 inventory count discrepancies flagged (22 command tokens vs stated 19+comment; 19 operator tokens vs stated 20); element lists treated as canonical, corrections reserved for a future register entry. Secondary aids recorded non-normative: Marshall pocket guide 5th ed (text extraction only, PDF bytes unpinned), Newman MUMPS V1 docs, AnnoStd M[UMPS] by Example pages.

## E-0012
timestamp: 2026-12-06T02:52:00Z
author: PI (recorded by agent)
prev: 62be4213ee69f8266dd8c81cb4953b8fce5507e8fc04451d867c0082b7207777
sha256: f274452122c13ad44772a068b71064965569a2ff2bb095848c0d9f7ea3fb8af9
text: PI VERIFICATION OF THE T-7 STANDARD PIN (fleet node `container`, 2026-12-06): the PI ran curl -s <raw.githubusercontent URL> | git hash-object --stdin on the BREAK clause page (AnnoStd 1995-edition file, Page=a108024, Edition=1995) and obtained 7f0e8ebf66e9f72ddc867f473f74ec127724185e, matching the git blob SHA1 recorded at E-0011. First independent verification of the standard pin on PI hardware (independent host and network path from the agent's fetch). T-7 pin now double-verified.

## E-0013
timestamp: 2026-12-07T00:27:00Z
author: PI (recorded by agent)
prev: f274452122c13ad44772a068b71064965569a2ff2bb095848c0d9f7ea3fb8af9
sha256: 318ba51191984e18798b6dc1b05cc3b8f2c60207f41da5f4c6166f49d07048e2
text: B2 STAND-UP EXECUTED AND BYTE-VERIFIED (fleet node `container`, 2026-12-06 America/Chicago): the PI ran all nine B2 commands; every observed output matched the expected output byte-for-byte. Volume pin: CORPUS at /home/mark/rubicon-corpus/corpus.dat, created with ./rsm -v CORPUS -b 16 -s 4096 -e MGR (4103 16-KiB blocks plus a 16 KiB label/map block); deliberate divergence from the T4 oracle volume (-b 4), per RSM README routine-loading guidance (>=14 KiB blocks). Environment pin: ./rsm -j 4 -g 64 -r 16, shut down with ./rsm -k after verification. Bootstrap file format pinned: b2-smoke.rsm, 8 lines, sha256 c6ca28a4d255209e8f439920db34d575ae3794038a5f0408057f6eb238cca80e; mirrors the utils.rsm vendor bootstrap (two-line bootstrap header + loader, routine name line, blank-line-terminated source blocks, exactly two trailing blank lines so the outer loader loop quits on an empty READ rather than EOF); header and loader lines are utils.rsm verbatim minus the %C helper. Mechanisms pinned for the study pipeline: routine load via MERGE ^$routine(rou)=ln; unload via KILL ^$routine(name) (the CLEANUP primitive of the A3 serialization runner); enumeration via $ORDER(^$ROUTINE("")). Observed outputs: B2-SMOKE; B2TST / (blank) / Loaded 1 routines; B2TST-RAN; B2TST|; |; ENV_STOPPED. RSM build string re-confirmed on container: Reference Standard M V1.83.1 Built Dec 6 2026 at 01:55:29 for Linux x86_64 [container]. B2 stand-up blocker (E-0010) cleared; next: RUBSER (GUARD/SERIALIZE/CLEANUP) and instrument test set authoring; pilot batch remains gated on A5 ratification.
