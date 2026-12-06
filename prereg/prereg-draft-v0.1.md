# Rubicon Pre-Registration — DRAFT v0.1 (NOT REGISTERED)

Status: DRAFT for PI revision. This document becomes a
registration only when the PI dates it and commits it to the
Rubicon repository with a charter entry recording the act.
Nothing here binds until then; the PI may strike or amend any
part. Draft date: 2026-12-05 (evening), subject pin RSM v1.83.1
already executed (charter, "Subject pin, EXECUTED").

## 1. Design

Single-arm construction study (R-D7). One build of one Ruby M
engine from the pinned RSM source, by the agent-assisted process
of charter Part 6. Full coverage of the pinned source (R-D2),
confirmed by the unit census before rendering opens; any scope
change after confirmation requires a dated ruling.

Study arms: none. There is no comparison between methods,
models, or researchers anywhere in the analysis.

## 2. Estimands

E1 (PRIMARY): CONFORMANCE PASS RATE. The proportion of programs
in the frozen conformance corpus for which the Ruby product
reproduces the pinned RSM binary's results BYTE-EXACTLY on all
three compared surfaces: stdout, exit code, and serialized final
global state. Reported as a proportion with an exact
(Clopper-Pearson) 95% confidence interval.

ACCEPTANCE CRITERION (PI-ruled 2026-12-05): E1 >= 0.995 on the
frozen corpus, with every failure classified in the divergence
ledger before the final run is closed. This is a DECISION RULE,
not a hypothesis test; no p-values are computed for it.

E2 (secondary, descriptive): FIRST-PASS RENDER YIELD — the
proportion of units whose first claim-based gate submission
passes without rework, with per-unit rework counts.

E3 (secondary, descriptive): CLAIM-BASED GATE CONCORDANCE —
renders passing the rolling per-tranche claim-based verification
gate, cumulative census vs verified count, honest gap reported
at every checkpoint.

E4 (secondary, descriptive): DIVERGENCE LEDGER CENSUS — failure
and divergence counts by class: (a) implementation-defined
behavior (standard-permitted divergence), (b) vendor quirk
faithfully reproduced, (c) suspected defect in the Ruby product,
(d) suspected defect or ambiguity in RSM itself.

E5 (secondary, descriptive): DAFNY CORE COVERAGE — units
carrying a verified semantic core, and the three-way agreement
rate (Ruby vs RSM vs extracted gold model) on those units.

No estimand compares conditions. No p-values. Exact intervals
only. Descriptive statistics carry the whole analysis unless a
future dated ruling adds a registered inferential aim.

## 3. Conformance corpus protocol (fixes E1's denominator)

Construction, stratified over the ISO/IEC 11756 language
surface: value expressions and operators; $FUNCTION inventory
of the standard; commands (with indirection and XECUTE); $ORDER/
$QUERY walks; error handling (error traps, $EC/$ES semantics);
globals CRUD and $DATA; locking (LOCK +/- argument forms);
I/O devices and format strings; pattern match; VIEW and other
environment-touching features handled per the in/out list.

Sources (PI-ruled 2026-12-05): hand-authored programs,
feature-list-derived probes, AND curated items from RSM's own
AGPL-licensed test material. NO randomly generated programs
without review; every program is committed with its origin.

EXPECTED OUTPUTS ARE GENERATED, NEVER AUTHORED: for every corpus
program, the expected triple (stdout, exit, serialized globals)
is produced by RUNNING the pinned RSM binary. The corpus is
therefore differential by construction; the study does not
claim RSM is correct, only that the Ruby product matches it.

FROZEN CORPUS RULE: the primary E1 evaluation runs on a corpus
frozen and committed before the final evaluation pass. Mid-study
corpus additions are allowed for regression testing and re-runs,
but the primary number is computed on the frozen set only.
CORPUS SIZE (PI-ruled 2026-12-05): minimum 2,000 programs,
stratified, minimum 25 per stratum; the heavier corpus raises
the precision of E1's exact interval at the cost of corpus
construction effort (recorded trade-off).

## 4. Global-state serialization (drafts the open D-4 sub-task)

Canonical dump definition: walk the global tree in $ORDER
sequence (M collation), emit each node as
KEY path (dot- or caret-delimited, exact form fixed at
registration) + TYPE TAG (string vs canonical numeric, per the
M internal numeric canonical form) + VALUE bytes, recursively
for subscripts, with a fixed terminator and fixed newline
convention. The dump is a byte stream; byte comparison is
exact. Edge cases to fix at registration: numeric canonicalization
rules, empty-string vs null nodes, subscript collation for
non-string subscripts, device-level state (excluded — globals
only). SERIALIZATION ADOPTED AS DRAFTED (PI-ruled 2026-12-05).

## 5. Oracles and pins

- RSM SOURCE: v1.83.1, tag 4ccc9502..., commit ad679d0e...
  (charter pin section; GPG-signed tag).
- RSM BINARY (PI-ruled 2026-12-05): built from the pinned
  source with the PROJECT'S DOCUMENTED TOOLCHAIN — the
  GNUmakefile default (CC := gcc, CFLAGS -std=c11 -Wall -Wextra
  -Wpedantic -Wmissing-prototypes -fsigned-char -fwrapv,
  CPPFLAGS -Iinclude -D_FILE_OFFSET_BITS=64 -D_DEFAULT_SOURCE,
  LDLIBS -lcrypt -lm) — with the exact gcc VERSION pinned at
  registration. Built once, sha256 recorded, sole oracle for
  the corpus's expected outputs. Rationale: C behavior varies
  with the compiler AND THE FLAGS; notably -fwrapv makes
  signed integer overflow defined (wrapping) in the oracle
  build — the render policy records this semantic fact for
  the Ruby render of arithmetic (do not reproduce C UB where
  the oracle's flags define it; match the DEFINED behavior).
- RUBY RUNTIME: latest stable MRI per R-D8, exact version pinned
  at registration; gem set pinned.
- DAFNY: version pinned; extraction to Java per R-D5; JDK
  version pinned.

## 6. Register and gates (binding mechanics)

- Hash-chained append-only ledger: every entry carries a
  sequence number, ISO timestamp, author, and SHA-256 of the
  previous entry's canonical bytes. Entries never edited;
  corrections are new entries.
- Signed commits: every register commit is GPG/SSH-signed by
  the PI's key; agent-authored content is committed through
  the PI's signature (single-signer reality recorded).
- Checkpoint tag per closed tranche, per R-D6.
- Rolling claim-based verification gate per unit BEFORE any
  "translated" claim enters the ledger; the completion
  instrument fills at render time (Study 1 non-negotiables).
- Deviation entries: any departure from this registration is
  logged as a deviation entry with reason and recovery before
  work continues (Study 1 discipline).

## 7. Threats and honest limits (pre-declared)

- Single model, single researcher, single codebase, single
  language pair: findings describe THIS build, nothing broader.
- Corpus circularity: expected outputs come from RSM, so
  conformance means "matches RSM," not "is correct per the
  standard." Divergence classes (b) and (d) exist precisely to
  surface cases where the standard permits RSM to be odd.
- Byte-exactness over-constrains on implementation-defined
  cases: those are listed per stratum at corpus freeze and are
  excluded from E1's numerator/denominator only if the standard
  explicitly permits divergence; every exclusion is enumerated
  in the register, never silent.
- Dafny cores cover a minority of units (Study 1 expectation);
  the verified artifact is the Dafny program; the Ruby
  correspondence is tested, never proven (charter Part 5).
- The agent (assistant) is a study instrument, not an author:
  agent-authored claims are trace data subject to the same
  claim-based verification as renders (Study 1 C-022 A2 stance).

## 8. What happens next (order of work)

1. PI revisions of this draft; census inputs (unit roster,
   LOC, strata) land from the v1.83.1 checkout.
2. Corpus size and E1 threshold set by PI.
3. Serialization edge cases fixed.
4. Registration act: dated commit to the Rubicon repository
   plus charter entry.
5. Rendering opens only after 4 (non-negotiable).

End of draft v0.1.
