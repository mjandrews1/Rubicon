# A3: global-state serialization harness + corpus runner (DRAFT v0.1)

Status: DRAFT for PI ratification (Track A item A3). This
document fixes the EXACT BYTE SYNTAX that prereg section 4
(adopted as drafted, R-D4/R-PR5) left "fixed at this
registration", and designs the corpus runner the PI executes on
`container`. On ratification: a register entry records it, the
syntax becomes the E1 comparison basis, and mass corpus
generation (Track C3) may proceed. Nothing here binds until
ratified.

## 1. Serialization byte syntax (the prereg section 4 fix)

- STREAM = zero or more NODE LINES followed by exactly one END
  line. Every line, including END, is terminated by a single
  \n. No other bytes appear in the stream.
- NODE LINE = `KEY|TAG:VALUE` + \n. END LINE = `END` + \n.
  (The END line is section 4's "fixed terminator"; it makes
  empty-tree output distinguishable from truncation.)
- KEY = `^NAME` or `^NAME(sub1,...,subN)`, N <= 63 (RSM's
  max-subscript fact, T-1). This resolves section 4's "caret-
  delimited subscripts, e.g. ^G(sub1,sub2)" to the concrete
  form shown in its own example: the caret is the global
  marker; subscripts are comma-separated M literals inside
  the parentheses.
- SUBSCRIPT rendering: numeric subscripts in M canonical
  numeric form, unquoted; string subscripts double-quoted with
  internal `"` doubled; the empty-string subscript is `""`
  (explicit, per section 4's edge case). M has no other
  subscript types.
- VALUE = `N:` + canonical numeric bytes (leading/trailing
  zero suppression per the standard's canonical numeric form)
  | `S:` + raw string bytes (byte-exact, no escaping; bytes
  as stored) | `NULL` (the node exists with $DATA=10: no
  value). Nodes with data emit N: or S:; valueless structural
  nodes emit NULL (section 4's "null-value nodes serialize
  with explicit tags"). Every node with $DATA >= 1 emits
  EXACTLY ONE line.
- WALK ORDER: $ORDER sequence, depth-first, node before its
  descendants; numeric subscripts collate before string
  subscripts per M collation (section 4). Whole-environment
  walk: every global present. Device-level state EXCLUDED
  (globals only, per section 4).

## 2. Oracle-side serializer: RUBSER (one M routine)

Name RUBSER, loaded into the manager UCI at batch setup
(exact routine-load commands pinned at the B2 stand-up on
`container`, per the corrected recipe pattern). Three modes,
selected by a passed argument:

- GUARD: walk the global tree; output `END` only if the tree
  is empty; otherwise list the offending roots. The runner
  aborts the item (and the batch, per section 4.2 rules) on
  any non-empty guard.
- SERIALIZE: walk per section 1 and write the stream to a FILE
  device at a fixed path (OPEN/USE/WRITE/CLOSE,
  rubicon-serial.dat) — NEVER to stdout, so the program's
  stdout channel stays clean and no sentinel bytes are needed.
- CLEANUP: enumerate global roots via ^$GLOBAL in $ORDER
  order (RSM implements ^$GLOBAL with extra nodes, T-1), KILL
  each via `K @("^"_name)`, then run GUARD internally and
  report.

INSTRUMENT VERIFICATION (Study 1 discipline): a hand-built
instrument test set — at least 20 cases covering numeric vs
string subscripts, mixed trees, the empty-string subscript,
NULL nodes, collation order (numeric-before-string), canonical
numeric forms, the 63-subscript bound, and long strings —
with expected bytes HAND-AUTHORED. RUBSER must byte-match all
of them before first corpus use. Its sha256 is pinned in the
register at corpus freeze.

## 3. Product-side twin: Rubicon.serialize_globals

- The Ruby product implements the same grammar against its
  State global store. BOTH serializers are INSTRUMENTS, not
  subjects: RUBSER is tooling run beside the oracle;
  Rubicon.serialize_globals is tooling beside the engine
  (R-GB1 architecture, outside the compared surface), not a
  translated unit and not gated as one.
- INSTRUMENT-EQUIVALENCE GATE: before any E1 claim,
  Rubicon.serialize_globals must byte-match the same
  instrument test set RUBSER matched. Both implementations'
  sha256s are recorded in the register; any change to either
  forces a re-run of the set plus a register note. Without
  this gate E1 would measure serializer drift, not
  conformance (honest-methodology note).

## 4. Corpus runner (PI executes on `container`)

### 4.1 Layout

- Repo: corpus/ — items/ (subdirs S01..S18), runner.sh,
  rubser.m, instrument/ (test set + expected bytes),
  expected/ (per-item triples), freeze/ (manifests).
- Container: mirror at ~/rubicon-corpus/; batch volume CORPUS
  via RSM_DBFILE=~/rubicon-corpus/corpus.dat; environment
  started once per batch (the corrected recipe's -v/-j
  sequence), killed at batch end.

### 4.2 Per-item cycle (idempotent; one bash loop)

1. GUARD: `rsm -x` runs RUBSER GUARD. Non-empty => abort
   item; run CLEANUP; deviation note; resume at next item.
2. RUN: load the item's routine; `timeout <cap> rsm -x 'DO
   ^<ITEM>'` capturing stdout bytes and exit code verbatim.
   Timeout => the item is DROPPED (defective for the oracle:
   no faithful expected triple exists); register note with
   the item's origin; never silent.
3. SERIALIZE: `rsm -x` runs RUBSER SERIALIZE (file channel);
   runner reads rubicon-serial.dat, records bytes + sha256.
4. CLEANUP + GUARD-verify empty (next cycle's step 1 also
   re-verifies).
- Timeout cap: 10 seconds default, stratum-overridable,
   value pinned at corpus freeze.
- Crash recovery: environment down mid-batch => restart the
   environment; the cycle's GUARD will fail => CLEANUP, note,
   resume.

### 4.3 Expected triple + manifests (per item)

- expected/<id>.stdout (bytes), <id>.exit (one line),
  <id>.serial (bytes).
- expected-manifest.tsv: id | stratum | origin | item_sha256
  | stdout_sha256 | exit | serial_sha256 | notes.
- Batch manifest + overall sha256 generated at the FREEZE;
  everything committed as the freeze (E1's denominator).
  Expected outputs are GENERATED, never authored (prereg
  section 3).

### 4.4 Item format

- One .m routine per item. ID scheme C-S<NN>-<seq> (e.g.
  C-S08-0042). Manifest rows carry origin per R-PR6: hand |
  probe | rsm-test (+ exact upstream file/path for rsm-test),
  description, stratum. Item programs are authored to
  complete under the timeout cap and to terminate cleanly.

## 5. Ratification checklist

1. The byte syntax in section 1 (prereg section 4's fix).
2. RUBSER's three modes and the file channel.
3. The instrument test set + the instrument-equivalence gate
   (both serializers, same set).
4. The runner cycle, guards, 10s timeout cap, drop-on-timeout.
5. The item ID scheme and expected-triple file formats.

Open questions (defaults proposed, PI may override):
per-item volume vs per-batch volume (propose per-batch with
^$GLOBAL cleanup; per-item volume is the fallback if cleanup
proves fragile at B2); the timeout cap value; whether RSM
exit codes need per-item normalization (inspect at the first
pilot batch, pin at freeze).
