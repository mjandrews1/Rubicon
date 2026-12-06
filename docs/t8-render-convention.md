# T-8: engine event stream, trace matrix, and the Ruby render convention (DRAFT v0.1)

Status: RATIFIED v1.0 (PI en-bloc approval 2026-12-06 UTC,
register E-0010). Binding for rendering. The open questions'
proposed defaults were ratified as proposed (JSONL;
RUBICON_TRACE path verbatim; types deferred to a post-first-
tranche decision). The trace matrix (section 2) was seeded at
this ratification: trace/matrix.tsv, 342 PENDING rows, in the
same commit.

## 1. Engine event stream (R-GB1: drawn thin)

The engine's only observability obligation is a standardized,
OPTIONAL event stream. All views (the M debugger, the Ruby
runtime view) are TOOLING rendered from events, beside the
engine, exactly as the rules engine is tooling.

### 1.1 Emission contract

- OPT-IN: enabled only when the environment variable
  `RUBICON_TRACE` names an output file (e.g.
  `RUBICON_TRACE=run.jsonl`). Absent, the emitter is a null
  object; the only cost in the engine is one nil/false guard per
  observation point.
- SIDE-EFFECT-FREE on the compared surface: with tracing OFF,
  stdout, exit codes, and serialized final global state are
  byte-exact per R-D4, unchanged. With tracing ON, that run is
  OUTSIDE the compared surface (R-GB1).
- The stream is PASSIVE in v0 (write-only, post-hoc viewing).
  Interactive control (breakpoints, stepping pauses) is a future
  tool built on the same stream plus a pause protocol; the
  schema below anticipates it but v0 defines no pause channel.

### 1.2 Format

JSON Lines: one JSON object per line, UTF-8, newline-terminated.

    {"seq":<int monotonic per process>,
     "t":<Process.clock_gettime(CLOCK_MONOTONIC)>,
     "ev":<event name>,
     "unit":<roster unit name or null>,
     "data":{<event-specific fields>}}

`unit` is ALWAYS the canonical roster name (the R-GB3 join key;
names are immutable — the tic_* lesson institutionalized).

### 1.3 Event types (v0)

- `process.start` — data: {args, ruby: RUBY_VERSION, rubicon: sha}
- `process.end` — data: {exit_code}
- `unit.entry` — data: {caller_unit (or null), tranche, m_routine,
  m_line}: the engine entered a binding unit's body.
- `unit.exit` — data: {result_class}: normal | error | panic
- `m.step` — data: {m_routine, m_line, m_cmd}: an M command
  begins executing. SCHEMA DEFINED NOW, EMISSION DEFERRED: v0
  emitters emit unit.entry/unit.exit only; m.step is level 2
  (below), for the debugger tool's first interactive version.
- `m.state` — data: {snapshot of requested locals/globals}:
  emitted only at points the tool nominates in advance for v0
  (e.g. end of run); the interactive state view is future work.

### 1.4 Emission levels

`RUBICON_TRACE_LEVEL=1` (default): unit boundaries only.
`RUBICON_TRACE_LEVEL=2`: adds m.step. Levels only ADD events;
consumers must tolerate unknown event names and unknown data
fields (forward compatibility).

### 1.5 The drawn-thin line

The ENGINE emits semantic events (units, M execution, M state).
RUBY-LEVEL observation (call stacks, object allocation, GC) is
the TOOL's job via Ruby's own introspection (TracePoint, error
highlighting, stack sampling) attached to the engine process,
NEVER via engine events. This keeps the engine thin and the
epistemic boundary clean (R-GB4): engine events are facts about
the interpretation; Ruby-level data is instrumented observation
of the host.

## 2. Trace matrix (R-GB3)

File: `trace/matrix.tsv` in the repo. TSV, one header row, one
row per roster unit (342 rows at completion). Machine-readable,
diffable, committed.

Columns:

    unit | c_file | c_start | c_open | c_end | c_loc | tranche |
    scc | ruby_file | ruby_method | render_shape | dafny_spec |
    java_extract | iso_clauses | gate_entry | rendered_at

- `unit`: canonical roster name (join key).
- `c_*`: from roster-canonical.tsv verbatim.
- `tranche`, `scc`: from the ratified schedule (tranches.txt
  sha256 614647f3); scc = the SCC id or "-".
- `ruby_file`, `ruby_method`: the render location (conventions
  section 3). For render_shape=inlined, ruby_method is the
  caller and the row records the inlining.
- `render_shape`: the dispatch engine's classification id for
  the unit.
- `dafny_spec`, `java_extract`: repo paths, or N/A where no
  verified core exists (honest N/A, never silent omission).
- `iso_clauses`: governing clause references from the T-7 clause
  index (feature level), or N/A for non-linguistic infrastructure
  (e.g. daemon, storage internals).
- `gate_entry`: the register E-id of this unit's render-gate
  entry.
- `rendered_at`: ISO timestamp when the gate passed.

Mechanics: all 342 rows are seeded PENDING at ratification
(honest bookkeeping of the not-yet-rendered state, the
incomplete-cell discipline). Each row is COMPLETED AT RENDER TIME
by its unit's gate, never backfilled (C-001/C-002 by
construction). The matrix commits with each tranche's checkpoint
tag (R-D6). Emission of a unit's events and completion of its
row happen in the same act.

## 3. Ruby render convention (style guide v0.1)

### 3.1 Naming is the spine

- Roster names are IMMUTABLE and are the join key for every
  pane. A unit's Ruby method name is its C name, exactly:
  `ic_bits` renders as `ic_bits`. No renaming, ever.
- T-2 verified no duplicate names, so a flat namespace is safe:
  one module `Rubicon`, methods module_function, called with
  explicit receivers inside engine code (`Rubicon.eval(...)`)
  so Kernel-shadowing units (eval, run, parse, ...) are
  unambiguous.
- Files mirror the C tree: `ruby/database/ic.rb` carries
  database/ic.c's units. Each file opens with a generated
  provenance header: the roster rows it renders (file,
  start-open-end lines, LOC, tranche).

### 3.2 Unit boundaries and instrumentation

- Every rendered unit method opens with the null-guarded entry
  emit and closes with the exit emit (section 1). A render shape
  that inlines a callee must still emit the callee's boundary
  events and record the inlining in the matrix.
- With tracing off, the guards add one branch per unit call:
  the compared surface is byte-exact and performance parity is a
  registered non-goal regardless.

### 3.3 Arithmetic and -fwrapv (R-PR4)

- The oracle build defines signed overflow as WRAPPING
  (-fwrapv). Ruby Integers are arbitrary precision, so EVERY
  arithmetic expression whose C type is signed goes through the
  wrap helpers: `Rubicon.i32(expr)`, `Rubicon.i64(expr)`;
  unsigned C values through mask helpers `Rubicon.u32/u64`
  (C unsigned wraps at 2^N; Ruby must mask).
- Convention: wrap at the expression whose C type is known,
  not at variable assignment only — the gate carries a static
  lint heuristic for arithmetic in translated units that misses
  the helpers (heuristic, reported, never silently fatal).
- Numeric canonical forms (the Dafny-core candidates: numeric
  formatting, $JUSTIFY-class, radix/index arithmetic) route
  through the extracted gold models where cores exist; the
  three-way differential test (Ruby vs oracle vs extracted Java)
  is the correspondence test per D-5.

### 3.4 State and purity

- Engine state is a single `State` object passed explicitly; no
  hidden globals. M globals live in the state's global store
  (in scope per D-4); M locals likewise. No unit mutates
  process-global Ruby state.
- No Hash-iteration-order dependence: iterate structures in an
  order defined by C behavior (collation order etc.); any place
  where C relied on unspecified order is a divergence-ledger
  entry, decided before the unit's gate.

### 3.5 Errors and exit behavior

- C `panic` renders as `Rubicon::Panic` (RuntimeError subclass)
  carrying the same message text; the top level maps it to the
  same exit code and stderr behavior as the oracle.
- C return-code error paths stay return codes (byte-exact exit
  codes per R-D4). No rescue-and-continue sugar: control flow
  matches the oracle's.

### 3.6 Runtime and style

- MRI 4.0.10 (pinned). Product runtime dependencies: NONE
  beyond stdlib (gem policy, amended R-D8); verification tooling
  may use standard pinned gems.
- `# frozen_string_literal: true` in every file; no
  monkey-patching of core classes; no autoload of unbuilt files.
- SCC batches (6 SCCs per the corrected call graph) render as
  units together: mutual calls within the SCC are allowed and the
  gate covers the batch as one claim.

### 3.7 Rendering order and gates (R-PR7, ratified)

Deepest tranches first, T17 -> T0 (first render: UTIL_Key_Extract,
T17). Per unit, at render time: the dispatch engine classifies
(consult event to the register), the render is written, the gate
runs claim-based verification (unit probes + differential tests
vs the oracle), the matrix row completes, the register entry is
appended, and the tranche closes with a checkpoint tag.

## 4. Ratification checklist (what the PI is agreeing to)

1. JSON Lines event format and the v0 event set (unit
   boundaries now; m.step schema defined, emission deferred).
2. Trace matrix schema and PENDING-seeded, render-time-filled
   mechanics at `trace/matrix.tsv`.
3. Immutable naming: Ruby method = C unit name, flat `Rubicon`
   namespace, explicit receivers.
4. The -fwrapv/masking helper convention and its gate lint.
5. No runtime gems; stdlib only for the product.
6. The drawn-thin line: engine emits semantics; Ruby-level
   observation lives in tools via TracePoint, not engine events.

Open questions (defaults proposed, PI may override): JSONL vs
TSV events (propose JSONL); trace file naming (propose
`RUBICON_TRACE` path verbatim); RBS/Sorbet type annotations
(propose defer to a post-first-tranche decision).
