# Rubicon Pre-Registration — v0.9 candidate (for the registration act)

Status: REGISTERED (THE REGISTRATION). PI act DATED 2026-12-05
(America/Chicago; UTC 2026-12-06), executed as the dated act
commit to the Rubicon repository with a charter act entry
recording the act (register E-0009); the R-PR4 oracle pins below
are FILLED from the fleet-node build report (register E-0008).
Candidate assembled
2026-12-06 from draft v0.1 (2026-12-05) plus the executed census
inputs (T-1, T-2, T-3) and the D-9 bibliography seed. Every PI
ruling incorporated is cited by its charter ruling id.

## 1. Design

Single-arm construction study (R-D7). One build of one Ruby M
engine from the pinned RSM source, by the agent-assisted process
of charter Part 6. FULL COVERAGE of the pinned source (R-D2),
confirmed: the binding roster (T-2) found 342 function units,
27,031 body LOC across 50 C files; no scope revisit is claimed.
Study arms: none.

## 2. Estimands

E1 (PRIMARY): CONFORMANCE PASS RATE. Proportion of frozen-corpus
programs for which the Ruby product reproduces the pinned RSM
oracle's results BYTE-EXACTLY on stdout, exit code, and
serialized final global state. Exact (Clopper-Pearson) 95% CI.
ACCEPTANCE CRITERION (PI-ruled 2026-12-05): E1 >= 0.995; a
DECISION RULE, not a hypothesis test; no p-values.

E2 FIRST-PASS RENDER YIELD (descriptive): proportion of units
whose first claim-based gate submission passes without rework,
with per-unit rework counts.
E3 CLAIM-BASED GATE CONCORDANCE (descriptive): rolling per-tranche
cumulative census vs verified count, honest gap at every
checkpoint.
E4 DIVERGENCE LEDGER CENSUS (descriptive): failures by class:
(a) implementation-defined behavior, (b) vendor quirk faithfully
reproduced, (c) suspected Ruby-product defect, (d) suspected
RSM defect/ambiguity.
E5 DAFNY CORE COVERAGE (descriptive): units with a verified
semantic core; three-way agreement rate (Ruby vs RSM vs
extracted gold model) on those units.

No estimand compares conditions. Exact intervals only.

## 3. Conformance corpus protocol (E1's denominator)

Stratified over the ISO/IEC 11756 surface using the T-1 strata
S1-S18 (extension-inventory-v1.83.1.md): value expressions and
operators; standard $FUNCTION inventory; special variables;
ssvns; commands with postconditions and argument indirection;
indirection/XECUTE; error handling ($ECODE/$ETRAP/$STACK);
globals CRUD + naked indicator + $REFERENCE; $ORDER/$QUERY
walks (incl. reverse); pattern match; I/O OPEN/USE/CLOSE forms
and format strings; LOCK forms; JOB/VIEW/$VIEW/xcall per the
in/out list; name-length and case behavior (32-char, M56,
lower case); SET evaluation-order divergence probes;
$STORAGE/$DEVICE implementation-specific semantics;
journal/volume/UCI surfaces if in-scope at registration;
curated RSM AGPL test material.

Sources (PI-ruled): hand-authored + feature-list probes +
curated RSM AGPL test material; every program committed with
its origin. NO random generation without review.

EXPECTED OUTPUTS ARE GENERATED, NEVER AUTHORED: every expected
triple comes from RUNNING the pinned oracle binary. The study
claims "matches RSM," not "is correct."

FROZEN CORPUS RULE: primary E1 runs on a corpus frozen and
committed before the final evaluation pass; mid-study additions
serve regression testing only. SIZE (PI-ruled): minimum 2,000
programs, >= 25 per stratum (recorded trade-off: raises E1
precision at corpus-construction cost).

## 4. Global-state serialization (adopted as drafted, R-D4)

Walk the global tree in $ORDER sequence (M collation); emit each
node as KEY path (exact delimiter form fixed at this
registration: caret-delimited subscripts, e.g. ^G(sub1,sub2))
+ TYPE TAG (canonical-numeric vs string, per the M internal
numeric canonical form) + VALUE bytes, recursively for
subscripts, fixed terminator and fixed newline convention
(single \n). Byte stream; comparison exact. Edge cases fixed
at registration: numeric canonicalization follows the M
canonical numeric form (leading/trailing zero suppression per
standard numeric interpretation); empty-string subscripts and
null-value nodes serialize with explicit tags; subscript
collation: numeric subscripts collate before strings per M
rules; device-level state EXCLUDED (globals only).

## 5. Oracles and pins

- RSM SOURCE: v1.83.1; tag 4ccc9502ac9f8d7ca4c3bd877b0d308eec4d
  0e1d (annotated, GPG-signed); commit
  ad679d0e9d82558daa930d87d35ca36833b7dff6.
- RSM BINARY ORACLE (R-PR4): built on the PI-designated Ubuntu
  fleet node (PI decision 2026-12-06) with the project's
  documented toolchain, GNUmakefile defaults (CC := gcc,
  -std=c11 -Wall -Wextra -Wpedantic -Wmissing-prototypes
  -fsigned-char -fwrapv, CPPFLAGS -Iinclude
  -D_FILE_OFFSET_BITS=64 -D_DEFAULT_SOURCE, LDLIBS -lcrypt -lm),
  no dbver override. Exact pins FILLED 2026-12-06 from the fleet
  build report (node `container`, PI-executed build): gcc
  version gcc (Ubuntu 15.2.0-16ubuntu1) 15.2.0; build host
  kernel Linux container 7.0.0-44-generic #44-Ubuntu SMP
  PREEMPT_DYNAMIC Fri Nov 6 02:38:04 UTC 2026 x86_64 GNU/Linux;
  oracle binary sha256
  1210209002f37901c7ba6a547601802bc97bac5b88c164351109033398722b64.
  Full command lines recorded verbatim in oracle-build.log
  (build log committed with the register; the actual compile
  line also carries -MMD -Wall -Wextra -Wpedantic
  -Wmissing-prototypes -O3 -DNDEBUG; NDEBUG defined, consistent
  with the roster extractor's pinned pp-config). Smoke test
  PASSED 2026-12-06 (volume RUBICON, 4 KiB/1007 blocks, MGR UCI;
  environment 4 jobs / 64 MiB global / 16 MiB routine;
  rsm -x 'W "T4",! HALT' printed T4; clean shutdown; recipe
  flag corrected: M commands execute via -x, not -e). -fwrapv is
  translation-relevant: the render must match the DEFINED
  wrapping behavior, never reproduce C UB.
- RUBY RUNTIME (R-D8, amended 2026-12-05): MRI 4.0.10 (PI
  decision recorded in charter; latest stable, released
  2026-11-18, supersedes the ruled 3.4/3.5 line). Gem policy:
  product runtime dependencies minimized and pinned;
  verification gems pinned.
- DAFNY (R-D5): version 4.11.0 (latest stable release,
  dafny-lang/dafny, verified 2026-12-06); extraction to Java;
  JDK: OpenJDK 25 LTS (PI pin at the act, dated 2026-12-05;
  supersedes the proposed 21; exact build string recorded in
  the register at installation).
- Render order (R-PR7): the 18-tranche dependency schedule of
  T-3 (deepest tranches first; SCC members rendered as units),
  ratified at the act with tranches.txt.

## 6. Register and gates (binding mechanics)

Hash-chained append-only ledger (sequence number, ISO timestamp,
author, SHA-256 of previous entry's canonical bytes); entries
never edited, corrections are new entries. Register commits
signed by the PI's key; agent content committed through the PI's
signature (single-signer reality). Checkpoint tag per closed
tranche (R-D6). Rolling claim-based verification gate per unit
BEFORE any "translated" claim enters the ledger; completion
instrument fills at render time. Deviations logged with reason
and recovery before work continues.

## 7. Threats and honest limits

Single model, single researcher, single codebase, single
language pair. Corpus circularity (conformance = "matches RSM");
divergence classes (b)/(d) surface RSM-side oddities. Byte-
exactness over-constrains on implementation-defined cases:
listed per stratum at corpus freeze, excluded from E1 only
where the standard permits divergence, every exclusion
enumerated in the register. Dafny cores cover a minority of
units; the verified artifact is the Dafny program; Ruby
correspondence is tested, never proven. The agent is a study
instrument, not an author (Study 1 C-022 A2 stance).

## 8. Order of work after the act

1. Registration act (this commit). 2. Fleet oracle build report
→ pins filled → register entries. 3. Corpus construction by
stratum with expected triples from the oracle. 4. Rendering
opens, tranche by tranche, per the R-PR7 schedule. 5. Frozen-
corpus final evaluation pass; divergence ledger closure.

End of candidate v0.9.
