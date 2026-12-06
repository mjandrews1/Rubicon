# Rubicon — Founding Charter (rev 2: subject changed to RSM)

Name decision (PI, 2026-12-05): "Rubicon" — crossing an
irrevocable line from C to Ruby; Ruby prefix; the immutable
register makes every step committed. Named from four candidates
(Rubicon, RubySlippers, Cairn, RubyM-descriptive).

Charter date: 2026-12-05. Revision 2: 2026-12-05 evening — the
PI replaced the subject GT.M/YottaDB with REFERENCE STANDARD M
(RSM) throughout. Revision 3: 2026-12-05 evening — the PI DROPPED
Prolog entirely; Part 5 and D-5 rewritten for Dafny-only.
Revision 4: 2026-12-05 late evening — the PI ruled on D-2, D-4,
D-5, D-6, D-7, D-8, D-10 (see the PI Rulings section); the
subject pin was EXECUTED the same evening (RSM v1.83.1).
Status: DESIGN PHASE, decisions closing. Nothing in this charter
is a pre-registration; the statistical plan and estimands get
their own registration before any rendering starts.

## The idea as stated by the PI (2026-12-05, parts 1-8, rev 2)

1) Convert the C code of Reference Standard M (RSM) to Ruby.
2) Desired result: a functionally and operationally equivalent M
   interpreter and compiler written in Ruby.
3) Expected: M code written to the ISO standard that runs under
   RSM also runs under the Ruby product and delivers the same
   results.
4) Not expected or desired: the Ruby product replicates RSM's
   operational surface (deployment, storage substrate, platform
   integrations) the way RSM does — and it is not a GT.M or
   YottaDB substitute.
5) Translation heuristics are encoded and verified in the Dafny
   proof language; verified Dafny code extracts to a supported
   target and runs as the study's rules/dispatch tooling.
   (Prolog dropped by PI ruling, rev 3.)
6) ALL translation work — research design, plan, execution,
   deviations, discovery and recovery from deviations, other
   useful notes — is stored in an immutable register.
7) Applicable scholarly literature (peer-reviewed articles,
   monographs, and beyond) grounds all work.
8) The frozen "Machine-assisted source code translation" project
   is the pilot, with full disclosure of its incomplete nature
   and the limited utility of merely descriptive statistics.

## Subject ruling (D-1, resolved by PI 2026-12-05 evening)

The subject is Reference Standard M — David Wicksell / Fourth
Watch Software LC — NOT GT.M or YottaDB. Verified facts carried
from the replication roadmap (2026-11-16): written in C;
AGPL-3.0; conforms to ANSI/MDC X11.1-1995 (ISO/IEC 11756:1999);
has an m-2021-standard branch carrying the MDC Type A
extensions. This ruling REPLACES the charter's original part 1
("the GT.M portion of YottaDB"), which contradicted the
2026-11-16 roadmap decision. Choosing RSM is CONSISTENT with the
roadmap's sequencing (RSM first, GT.M second); the roadmap's
2028 timeline does not bind Rubicon — Rubicon is the active
RSM study and supersedes the roadmap as planning for it.
Still open within the ruling: which RSM release/branch to pin
(master vs m-2021-standard), resolved at pre-registration.

## The critique (adopted with the charter, rev 2)

Part 1 - SOURCE. RSM is recorded as written in C; the language
census remains a task (now a validation of a recorded fact, not
an open question; expect no C++). Scale: RSM is a far smaller
codebase than GT.M, so FULL-COVERAGE translation becomes
genuinely feasible where for GT.M it was not — the
subsample-vs-full choice (D-2) is now a real option, decided by
a unit census plus effort estimate, not forced by impossibility.
License: AGPL-3.0; the Ruby derivative inherits copyleft
obligations (fine for research; recorded here).

Part 2 - EQUIVALENCE CLAIM. "Functional" and "operational"
equivalence are different claims. Only observable functional
equivalence over a declared language surface is realistic in
Ruby (GVL, interpreter overhead). Operational parity registers
as a NON-GOAL. Globals semantics are part of ISO M, so an
in-process Ruby global store is in scope; RSM's own storage
substrate is studied only as far as the language surface
requires (D-4).

Part 3 - CRITERION AND ORACLE. Differential testing against the
pinned RSM binary over a conformance corpus is the primary
instrument. "Same results" must be defined exactly (stdout, exit
codes, final global state; byte-exactness where the standard
demands). RSM's extensions beyond ISO 11756 — including
whatever the pinned branch carries of the MDC Type A
extensions — are in or out by explicit declaration at the pin.
Implementation-defined behaviors in the standard get a
divergence ledger from day one (the Study 1 quirks-ledger
discipline).

Part 4 - NON-GOALS. Registered as an explicit list: RSM's
deployment/operational surface; production-grade persistence;
performance parity; GT.M/YottaDB compatibility of any kind;
platform integrations. The Ruby product is an M language engine
per the declared surface, nothing broader.

Part 5 - DAFNY WITHOUT PROLOG (rev 3). Dafny verifies Dafny,
and its extraction targets (C#, Java, JavaScript, Go, Python)
include neither Ruby nor Prolog - but the rules engine never
needed to live in the product OR in Prolog: like Study 1's swipl
rules, it is TOOLING that runs beside the renders. Dropping
Prolog REMOVES the old design's weakest link (the unverified
Dafny-Prolog correspondence) because what is verified and what
runs are the same artifact, via extraction. Where Dafny is used:
(a) the RULE DISPATCH ENGINE - the heuristic decision table
authored as a Dafny datatype + function, with verified lemmas
for totality (every unit classified), determinism (at most one
rule fires), and dead-rule absence; extracted (e.g. to Python or
Java) and run in the per-unit gate, emitting the consult event to
the register; (b) DECIDABLE SEMANTIC CORES - the Study 1 DAF-arm
pattern: units whose semantics are decidable (numeric canonical
forms, $JUSTIFY-class formatting, order/sort key walks, radix and
index arithmetic) get verified Dafny specs+implementations, whose
extractions serve as gold-model oracles in three-way differential
tests (Ruby vs pinned RSM vs Dafny-extracted model); (c) optional
small mechanical checks (e.g. register hash-chain invariants) -
only if they earn their upkeep. Where Dafny is NOT used: verifying
Ruby directly (no backend, no Ruby memory model); proving whole-
engine functional equivalence (undecidable at that scale; strings,
globals, I/O beyond practical SMT); replacing the agent's
judgment about which render shape applies. Honest boundary,
non-negotiable (the C-018 lesson: ~20% false "rendered" positives
from a verification method claiming more than it delivered): the
VERIFIED artifact is the Dafny program; the Ruby render's
correspondence to the spec is TESTED (property + differential
tests), never proven, and every report states exactly which
property was verified of which artifact. Study 1 evidence for
sizing: DAF exemptions dominated (55 candidate units of 308;
most units were string-carriage or side-effecting and EXEMPT);
expect a minority of RSM units to carry verifiable cores and
budget proof effort accordingly.

Part 6 - IMMUTABLE REGISTER. Git alone is not it: append-only
hash-chained ledger (each entry cites the prior entry hash),
commit-signed, periodic checkpoint tags (the study1-freeze
pattern made routine). Two binding process fixes inherited from
Study 1: (a) claim-based verification runs as a ROLLING
PER-TRANCHE GATE, never an end-of-study audit; (b) the per-unit
completion instrument is FILLED AT RENDER TIME, never backfilled
(Study 1's C-001/C-002 decision left 1,540 check rows all-todo —
a known defect, fixed here by construction).

Part 7 - LITERATURE. Domains named for actionability: software
transplantation; automated translation and repair (including
LLM-translation); differential testing (Csmith lineage); legacy
renovation; the M/ISO standards documents; RSM's own
documentation and standard-conformance statements. Numbered-
bibliography with update record (Study 1 discipline).

Part 8 - PILOT USE. The frozen project (tag study1-freeze,
commit 2216a83; memo PROJECT_FREEZE_MEMO.md) is pilot evidence
for feasibility and BASE variance for power analysis, labeled
"unpublished pilot data, project frozen 2026-12-05, data
available." It confers NO comparative claims (n=1 model,
researcher, codebase; two incomplete arms; confirmatory pipeline
never ran). Study 1's subject (O'Kane's MUMPS interpreter) and
Rubicon's subject (RSM) are DIFFERENT codebases; the pilot
evidence transfers as process evidence, not as subject-matter
baseline.

## The open design question

Single-arm construction study vs comparative multi-arm study?
Study 1's five arms were instruction regimes; this charter
mentions none. The statistical plan, power analysis, and the
register's shape all depend on the answer. The PI's stated bar:
descriptive statistics only unless data quality supports
inference; estimands and analysis plan registered BEFORE
rendering begins.

## Non-negotiables (inherited from Study 1)

- Pre-registration precedes rendering.
- Claim-based verification of every "translated" claim; verify
  substance, never labels (the C-018 lesson).
- The completion instrument fills at render time.
- Deviations logged when they happen, with recovery records.
- Honest incomplete-cell accounting in every report.
- Vendor-quirk and divergence ledgers kept from day one.
- Bibliography with update record.

## Open decisions (to resolve before pre-registration)

D-2 Scope strategy: full coverage vs fractional subsampling of
the pinned RSM source (full coverage is now plausible; decide
by unit census + effort estimate).
D-3 Language census of the pinned source (validate the recorded
C-only fact; LOC and unit roster).
D-4 "Same results" oracle definition (compared surfaces, RSM
extension in/out list per pinned branch, byte-exactness rules)
and the Ruby global-store scope decision.
D-5 Dafny verification scope (rev 3): which properties of the
rule dispatch are verified (totality/determinism/dead-rule), the
extraction target for the rules engine, the per-unit core-eligibility
criteria (the Study 1 DAF exemption taxonomy as starting point),
and the correspondence testing protocol between Ruby renders and
Dafny gold models.
D-6 Register mechanics (hash-chain format, signing, checkpoint
cadence).
D-7 Arm structure: single-arm or multi-arm; if multi-arm, which
instruction regimes.
D-8 Ruby runtime pin (MRI version; gem/tooling policy for the
product and for verification tooling).
D-9 Bibliography seeding and the literature-review protocol.
D-10 RSM release/branch pin (master vs m-2021-standard) and
the up-to-date fact check of the carried 2026-11-16 RSM facts
(license, standard conformance, branch contents) against the
current upstream.

## PI Rulings (2026-12-05 late evening, ask-and-answer)

R-D10 SUBJECT PIN: the subject is the LATEST STABLE RSM RELEASE
on the master branch (not m-2021-standard; not a custom tag).
Sub-tasks at pin time: record the exact release + commit sha;
run the up-to-date fact check of the carried 2026-11-16 RSM facts
(license, conformance, branch contents) against current
upstream; the MDC Type A extensions are OUT of scope unless a
later dated ruling adds them.
R-D2 SCOPE: FULL COVERAGE of the pinned RSM source, confirmed
(or revisited) AFTER the unit census and effort estimate — the
census is a confirmation gate, not an open option; any revisit
requires a dated ruling.
R-D7 ARM STRUCTURE: SINGLE-ARM CONSTRUCTION STUDY. No
instruction-regime comparison. The statistical bar stays: the
conformance claim is verifiable directly (differential testing);
no between-method inferential claims at all.
R-D8 RUBY RUNTIME: LATEST STABLE MRI (3.4/3.5 line), exact
version pinned at pre-registration. Gems: product runtime
dependencies minimized and pinned; verification tooling may use
standard gems, all pinned.
R-D4 ORACLE DEFINITION: BYTE-EXACT equivalence on the compared
surface — stdout, exit codes, and final global state all
byte-exact. Sub-task at pre-registration: define the global
state SERIALIZATION for byte-comparison (key order, collation,
type tags) since globals are structured data, not a byte
stream. Best-effort divergences still get the divergence
ledger, but they do not satisfy the criterion.
R-D5 DAFNY EXTRACTION TARGET: JAVA (JVM; closer to future
reuse). The rules engine and gold models extract to Java; the
Java toolchain version is pinned with D-8.
R-D6 REGISTER: HASH-CHAINED LEDGER with SIGNED COMMITS and
periodic CHECKPOINT TAGS — the full mechanism of charter Part
6, now binding. Cadence: checkpoint tag per closed tranche.
Not yet ruled (tasks, not choices): D-3 language census at pin
time; D-4 global-state serialization definition; D-9
bibliography seeding; plus the pre-registration itself
(estimands, analysis plan, conformance-corpus construction
protocol) — all before any rendering starts.

## Subject pin, EXECUTED (2026-12-05, upstream-verified)

R-D10 executed: the subject is REFERENCE STANDARD M V1.83.1
(latest stable per rsmlang.com, released July 5 2026; "significantly
improved debugging, better M standard compliance, and dozens of
fixes").
- Repository (canonical): gitlab.com/Reference-Standard-M/rsm
  (GitHub mirror exists at github.com/Reference-Standard-M/rsm).
- Tag v1.83.1 (annotated, GPG-SIGNED by the author): tag object
  4ccc9502ac9f8d7ca4c3bd877b0d308eec4d0e1d, commit
  ad679d0e9d82558daa930d87d35ca36833b7dff6 ("Fix: fix exclusive
  KILL bug and snap issues", tagged 2026-07-05/06). Use the
  SOURCE tag v1.83.1, never the v1.83.1-doc documentation twin.
- License: GNU AGPLv3 (project page; LICENSES/ tree present).
  Copyleft consequence for the Ruby derivative: registered in
  Part 1 critique; accepted.
- Language census, API-level (gitlab languages endpoint at the
  project): C 90.98 / M 7.15 / Shell 1.19 / Makefile 0.46 /
  Dockerfile 0.21 percent. NO C++. The carried 2026-11-16 fact
  "written in C" is VALIDATED at the API level; the precise
  per-file census (D-3) runs at pin time against the actual
  tag checkout, not the API's default-branch statistics.
- Standard conformance claim (upstream): ANSI/MDC X11.1-1995
  (ISO/IEC 11756:1999); "M Development Committee (MDC)
  Reference Implementation" per rsmlang.com. Conformance CLAIM
  recorded as the vendor's claim; the conformance corpus of the
  study tests it, we do not assume it.
- m-2021-standard branch exists (MDC Type A extensions); OUT OF
  SCOPE per R-D10.
- Facts verified against the carried 2026-11-16 record: author
  David Wicksell <dlw@linux.com>, Fourth Watch Software LC -
  CONFIRMED; AGPL-3.0 - CONFIRMED; standard - CONFIRMED;
  branch - CONFIRMED; "written in C" - CONFIRMED at API level.
Sources consulted this session: rsmlang.com (release page),
gitlab.com/Reference-Standard-M/rsm (project page: GNU AGPLv3,
20 tags), GitLab REST API (repository/tags, repository/tree at
ref v1.83.1, languages endpoint), the GitHub mirror project
description. Recorded under the frozen-study lesson: pins at
shas, claims at sources.

## D-3 census EXECUTED (2026-12-05, see census-v1.83.1.md)

R-D2 confirmation gate PASSED: the pinned v1.83.1 tree is 50 C
files / 32,049 LOC / ~352 heuristic function units (same order
as Study 1's 308-unit corpus); FULL COVERAGE confirmed
feasible, no scope revisit on size grounds. Language census
validated at file level: C only, no C++. NEW PROVENANCE FACT
recorded from SPDX headers: RSM is derived from MUMPS V1
(BSD-3-Clause, Raymond Douglas Newman 1999-2018), Fourth Watch
Software 2020-2026, AGPL-3.0-or-later; the Ruby derivative
lineage is MUMPS V1 -> RSM -> Rubicon. The binding unit roster
comes from the brace-aware extractor before pre-registration.

## PI Rulings round 2 (2026-12-05, prereg inputs)

R-PR1 E1 THRESHOLD: >= 0.995 on the frozen corpus (decision
rule, no p-values), per the prereg draft.
R-PR2 CORPUS: minimum 2,000 stratified programs (>= 25 per
stratum); heavier corpus accepted for interval precision.
R-PR3 LANGUAGE SURFACE: ISO 11756 PLUS ALL OF RSM'S OWN
EXTENSIONS IN SCOPE ($VIEW, structured system variables,
VIEW, and the rest of RSM's inventory to be enumerated from
the pinned docs at registration). Consequence recorded: the
corpus strata must cover the RSM extension inventory, not just
the standard's feature list.
R-PR4 ORACLE TOOLCHAIN: the project's documented build
(GNUmakefile, CC := gcc, -std=c11 -fsigned-char -fwrapv ...),
exact gcc version pinned at registration. TRANSLATION-RELEVANT
FACT recorded: -fwrapv defines signed overflow as wrapping in
the oracle build; the Ruby render matches that defined
behavior (C undefined-behavior cases are not reproduced where
the flags define them).

## PI Rulings round 3 (2026-12-05, prereg inputs)

R-PR5 SERIALIZATION: the prereg draft section 4 global-state
serialization is ADOPTED AS DRAFTED ($ORDER walk, type tags,
fixed delimiters and terminators; the listed edge cases fixed
at registration as written).
R-PR6 CORPUS SOURCES: curated items from RSM's own AGPL-licensed
test material ARE permitted, alongside hand-authored programs
and feature probes; every item carries its origin in the
register.
R-PR7 RENDER ORDER: dependency-driven per the call graph of
the pinned tree (not leaf-up or core-first blanket policy).
Consequence: a call-graph analysis of the 50-file tree is a
pre-registration TASK (feeds the tranche schedule).
R-PR8 INFRASTRUCTURE: a NEW STANDALONE RUBICON GIT REPOSITORY
(the frozen Study 1 repo stays untouched; Rubicon's register,
charter, prereg, corpus, and Ruby product all live in the new
repo).

OUTSTANDING TASKS (no rulings pending, execution only):
T-1 DONE - extension inventory (see extension-inventory-v1.83.1.md).
T-2 DONE (2026-12-05) - binding roster: 342 units, 27,031 body LOC;
supersedes the 352 census heuristic (see rsm-roster-callgraph.md).
T-3 DONE (2026-12-05) - call graph: 1,002 internal edges, 6 SCCs,
9 recursive units, 18-tranche dependency schedule (see
rsm-roster-callgraph.md; schedule ratified at T-6).
T-4 PARTIAL (2026-12-05) - gcc pin RECIPE ready (oracle-build-
recipe.md in this folder); pin VALUE pending PI's fleet-node
build report (gcc --version, uname, sha256 of rsm binary).
T-5 DONE (2026-12-05) - bibliography seeded, 12 entries A-D with
update record (bibliography.md in this folder).
T-6 PENDING - the registration act: dated PI commit of the prereg
to the new Rubicon repo + charter entry; rendering opens only
after. BLOCKED 2026-12-05: the GitHub App integration cannot
create repositories (403 scope); PI to create mjandrews1/rubicon
(private, no auto-init files) in the GitHub web UI, then the
agent pushes via connector. Register seed E-0001..E-0005 built,
chain head c06d3eff26a7c375773bc8533526cb2e35b887b226bc27864662
5fed1c0f7ba3 (register.md in this folder).
UNBLOCKED 2026-12-06: repo created and genesis pushed
(5ab03fae46e5c4a68ef8c5897e72db3662e7e3a6); T-2/T-3 artifacts
committed at c5e85648156a922ba989a4a29f3305fd84e97307 with the
regenerated tranches.txt. T-6 now awaits only the T-4 oracle
build pins from the PI's fleet node.
T-4 DONE (2026-12-06) - oracle build EXECUTED by the PI on
`container`: pins filled in prereg section 5 (gcc 15.2.0-16ubuntu1,
kernel 7.0.0-44-generic x86_64, rsm sha256 1210209002f37901c7ba6a
547601802bc97bac5b88c164351109033398722b64, smoke test T4);
oracle-build.log committed (sha256 0c2faa472acd6a317d045cd225a3855
2b304ef91d6d22ecfc1c94461b9860308). Register E-0008.
T-6 EXECUTED (act dated 2026-12-05): prereg v0.9 ratified as THE
REGISTRATION; see the Registration act section below.
T-7 OPEN (2026-12-06, glass-box) - ISO standard pin (MDC X11.1-
1995 copy: source, retrieval date, sha256) + clause index
mapping the T-1 feature inventory to governing clauses. Blocks
the first render, not the act.
T-8 OPEN (2026-12-06, glass-box) - event-stream format spec (the
unit-boundary trace hook in the render convention) + trace-matrix
schema (R-GB3). Blocks the first render, not the act.

## Ruling amendment, 2026-12-05 (PI decision, supersedes R-D8)

R-D8 Ruby runtime pin: PI chose MRI 4.0.10 (latest stable,
released 2026-11-18) over the 3.4/3.5 line named in the original
ruling. Deviation from the ruled 3.4/3.5 line is a deliberate
amendment recorded here before the registration act; prereg
v0.9's Ruby pin cell is filled with MRI 4.0.10.

## PI Rulings round 4 (2026-12-06, GLASS-BOX GOAL EXPANSION)

The PI expanded the product goal (stated 2026-12-06): the Ruby M
interpreter does things RSM is not designed to do. It is possible
to see how Rubicon is interpreting M code (an M debugger, in the
PI's words); to see what Ruby is doing as it runs the M
interpreter; the software knows how to look at the corresponding
Dafny code and the Java Dafny emitted in the proof process; at
the corresponding C code in the RSM codebase; and at the
relevant, governing portions of the ISO standard for M. The
product becomes a GLASS BOX: a cross-artifact traceability spine
keyed on the binding unit, with panes for M-level execution,
Ruby-level execution, Dafny spec, emitted Java, C provenance,
and the governing ISO clauses.

R-GB1 ARCHITECTURE (PI ruling 2026-12-06): BOTH, DRAWN THIN. The
engine's own obligation is a standardized EVENT STREAM emitted at
defined observation points (unit boundaries above all); the
glass-box views — the M debugger and the Ruby-runtime view — are
TOOLING rendered from the events, BESIDE the engine, exactly as
the rules engine is tooling. Instrumentation is opt-in and
SIDE-EFFECT-FREE on the compared surface: with instrumentation
off, stdout/exit codes/final global state are byte-exact per
R-D4; with instrumentation on, that run is OUTSIDE the compared
surface.

R-GB2 ISO PANE PIN (PI ruling 2026-12-06): the normative document
is the MDC-distributed ANSI/MDC X11.1-1995 (free copy) — the
standard the pinned subject itself claims to conform to
(subject pin above). ISO/IEC 11756:1999 is the ISO twin of the
same standard, cited as such. The exact copy is PINNED (source,
retrieval date, file sha256) when the clause index is built
(T-7); excerpts are quoted within copyright care; the CLAUSE
INDEX maps every feature of the T-1 extension inventory
(commands, $FUNCTIONS, special variables, ssvns, operators,
strata S1-S18) to its governing clauses.

R-GB3 TRACE MATRIX (PI ruling 2026-12-06): ALL 342 UNITS, EVERY
PANE THAT EXISTS per unit. (a) C provenance — file, header,
startline, openline, endline, from roster-canonical.tsv — for
every unit; (b) Ruby render location — file, unit entry/exit,
render shape — for every unit; (c) Dafny spec + emitted Java
where they exist (core-eligible units and the dispatch engine);
(d) governing ISO clauses at feature level via the clause index.
A pane that does not exist for a unit is marked N/A honestly,
never silently omitted. The matrix FILLS AT RENDER TIME, never
backfilled (the C-001/C-002 lesson by construction).

R-GB4 HONEST BOUNDARY EXTENDED (agent-recorded consequence of
the ruling package; amendable by dated PI note): every glass-box
view LABELS the epistemic status of what it shows — VERIFIED
(the Dafny artifact), TESTED (the Ruby render's correspondence,
by property + differential tests), INSTRUMENTED (a debug view
of a run) — and never implies a proof covers a unit that only
has tested correspondence (the C-018 lesson applied to
observability).

CONSEQUENCES RECORDED (2026-12-06): the equivalence study is
UNAFFECTED — prereg v0.9, E1, the corpus, and the byte-exact
criterion stand; the glass-box surface is declared OUTSIDE the
compared surface. Two new tasks open, parallel with T-4,
neither blocking the T-6 registration act, both blocking the
first render: T-7 ISO standard pin + clause index; T-8
event-stream format spec (the render-convention trace hook) +
trace-matrix schema. The render convention gains a
unit-boundary trace hook so every render is born instrumentable
(drawn thin: the engine emits events, no view logic in the
engine).

## Registration act EXECUTED (PI, dated 2026-12-05)

The PI dated and ratified prereg v0.9 as THE REGISTRATION
(act dated 2026-12-05, America/Chicago; UTC 2026-12-06),
executed as the dated act commit to mjandrews1/rubicon
together with register E-0008 (oracle build report) and
E-0009 (the act entry). Pins at the act:
- gcc (Ubuntu 15.2.0-16ubuntu1) 15.2.0.
- Build host: Linux container 7.0.0-44-generic
  #44-Ubuntu SMP PREEMPT_DYNAMIC Fri Nov 6 02:38:04 UTC 2026
  x86_64 GNU/Linux (Ubuntu fleet node `container`).
- Oracle binary rsm sha256
  1210209002f37901c7ba6a547601802bc97bac5b88c164351109033398722b64.
- oracle-build.log sha256
  0c2faa472acd6a317d045cd225a38552b304ef91d6d22ecfc1c94461b9860308
  (committed at register/oracle-build.log, byte-verified against
  the build host's tee copy).
- Smoke test PASSED: `rsm -x 'W "T4",! HALT'` printed T4.
- JDK pin: OpenJDK 25 LTS (PI, at the act; supersedes the
  proposed 21).
- Tranche schedule ratified per R-PR7: analysis/tranches.txt,
  sha256 614647f3560451285ff623466ae9bddd5599685ea83b1402eb1c6e4278f1e01f.
T-4: DONE. T-6: DONE. RENDERING OPENS per prereg section 8
order of work, tranche by tranche (deepest first), rolling
claim-verified gates per unit.

## Relationship to prior planning docs

docs/REPLICATION_ROADMAP.md and docs/REPLICATION_PREREG_
SKELETON.md (Study 1 repo) were planning notes for a Kotlin-era
replication; Rubicon supersedes them as the ACTIVE follow-on
plan but does not edit them (the Study 1 corpus is frozen).
Anything binding gets freshly pre-registered under Rubicon.

End of charter (rev 2).
