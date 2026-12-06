# A4: Dafny core-eligibility criteria (DRAFT v0.1, for PI ruling)

Status: DRAFT, fills the open part of D-5 (per-unit
core-eligibility criteria; Study 1 DAF-exemption taxonomy as
the starting point; correspondence testing protocol). This
one needs a PI RULING, not just ratification: it defines the
E5 denominator's basis. On ruling: a register entry records it
and the criteria bind at each unit's render-time decision.

## 1. What a "core" is

A verified Dafny spec+implementation of a unit's DECIDABLE
semantic FRAGMENT, extracted to Java (R-D5), serving as a
gold-model oracle in three-way differential tests: Ruby render
vs pinned RSM oracle vs extracted gold model (charter Part
5b). The VERIFIED artifact is the Dafny program; the Ruby
render's correspondence is TESTED, never proven (R-GB4 / the
C-018 lesson). A unit may have a core covering only part of
its semantics; the exemption covers the rest.

## 2. Eligibility criteria (a unit qualifies iff ALL hold)

- C1 DECIDABLE FRAGMENT: the fragment's semantics reduce to
  pure computation over decidable data — integers within the
  defined wrap/mask ranges (-fwrapv policy), fixed-radix
  conversions, canonical numeric forms, collation-order
  comparisons, format/justify transformations. No I/O, no
  device access, no global-store mutation inside the core.
- C2 BOUNDED STATE: everything the core reads and writes is
  finite and modelable (sequences over the M character set
  profile with explicit collation; bounded capacities).
- C3 ORACLE VALUE: the three-way test can detect real drift —
  the fragment participates in observable outputs (formatted
  bytes, ordering, arithmetic results).
- C4 PROOF BUDGET: the core verifies within the per-tranche
  proof budget; if not, EXEMPT with reason, never force-fitted.
- C5 STANDARD ANCHOR: the fragment's behavior is governed by
  an ISO clause or an RSM extension declaration (joined to the
  T-7 clause index; this anchors the trace matrix's ISO pane).

## 3. Exemption taxonomy (adapted from Study 1's DAF arm)

Default is EXEMPT; carve-outs are register notes.

- E-IO: input/output carriage (seqio/*, device plumbing).
- E-STATE: semantics dominated by global-store or process
  mutation (database/*, ST_*/SS_*/SQ_* storage). Carve-out
  note: key-arithmetic fragments (Set_data/Get_data) may be
  eligible case by case.
- E-STRING-CARRIAGE: moves/concatenates strings without
  semantic transformation.
- E-CTRL: control-flow orchestration (parse, run, signal
  handling). Note: the RULES DISPATCH ENGINE is Dafny per
  Part 5a — a different instrument, not a unit core.
- E-UNDECIDABLE: depends on host environment (time,
  filesystem, processes).
- E-LOW-VALUE: decidable but trivial (thin wrappers); the
  three-way test costs more than it catches; logged with
  reason.
- E-BUDGET: meets C1-C3, exceeds budget; revisitable.

## 4. Expectation setting (calibration, NOT a quota)

Grounded in the roster + corrected call graph:

- Likely-eligible clusters: runtime/math.c (numeric);
  runtime/util.c formatting fragments (ltocstring,
  ultocstring, canonical forms); util/key.c (UTIL_Key_Build,
  UTIL_Key_Cmp, UTIL_Key_KeyCmp: collation walks, 15+ fan-in,
  high C3); runtime/func.c's pure $FUNCTIONs; runtime/var.c
  coercion fragments. pattern.c's match is a candidate but a
  large proof effort.
- Honest expectation: a MINORITY. Study 1: 55 of 308
  candidates, most exempt. The Rubicon roster is
  interpreter-heavy; E-STATE/E-CTRL dominate. Expect roughly
  15-40 cores across 342 units; E5 reports exact coverage
  with no inflation.
- ELIGIBILITY IS DECIDED AT RENDER TIME, tranche by tranche,
  logged per unit in the trace matrix (dafny_spec path or
  N/A + exemption id). No frozen a-priori list — this matches
  the rolling gate; section 4's clusters are calibration.

## 5. Correspondence testing protocol (D-5's third part)

Per core, at the unit's gate:

- PROPERTY TESTS: the Dafny postconditions re-expressed as
  Ruby assertions over the render.
- THREE-WAY DIFFERENTIAL: identical fragment inputs →
  Ruby render output vs oracle output vs extracted-Java gold
  output, byte-exact on the fragment's outputs. The gold
  model runs as verification tooling OUTSIDE the engine; its
  extracted-Java sha256 is pinned when built.
- DISAGREEMENT CLASSES feed the E4 divergence ledger:
  Ruby != oracle = class c (suspected product defect);
  oracle != gold = class b/d (implementation-defined or
  suspected RSM defect/ambiguity);
  Ruby == gold != oracle = class d (RSM defect suspicion,
  the most interesting cell).

## 6. What the PI is ruling on

1. Criteria C1-C5 as the eligibility gate.
2. The exemption taxonomy (default-exempt, carve-outs as
   register notes).
3. Render-time, per-tranche eligibility decisions logged in
   the trace matrix (no frozen list).
4. The three-way protocol and its disagreement classes into
   the E4 ledger.

No open blockers; per-unit decisions begin with the first
rendered tranche.
