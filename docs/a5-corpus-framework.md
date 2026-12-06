# A5: corpus authoring framework (DRAFT v0.1, for PI ratification)

Status: DRAFT for PI ratification (Track A item A5, the last
one). Everything here executes the ALREADY-REGISTERED corpus
protocol (prereg section 3, R-PR2/R-PR3/R-PR6); the ratification
points are the per-stratum quotas, the item rules, and the
pilot-batch gate. On ratification: register entry; item
authoring batches begin.

## 1. Strata and proposed quotas (total exactly 2,000; heavier
## accepted for interval precision; every stratum >= 25 per R-PR2)

    S1  value expressions + operators (20 ops, numeric and
        string contexts) ................. 150
    S2  intrinsic functions (24; subfamily clusters, >= 25 per
        cluster as registered) ............ 300
    S3  special variables (17) ........... 100
    S4  ssvns (7, extra-node probes) ...... 100
    S5  commands + postconditions + argument indirection .... 200
    S6  indirection + XECUTE + @ .......... 100
    S7  error handling ($ECODE/$ETRAP/$STACK interplay) ...... 100
    S8  globals CRUD + naked indicator + $REFERENCE
        (incl. the $QUERY/$ORDER divergence) ................ 150
    S9  $ORDER/$QUERY walks incl. reverse $QUERY ............ 150
    S10 pattern match ..................... 100
    S11 I/O OPEN/USE/READ/WRITE/CLOSE, mnemonic namespaces,
        $KEY/$X/$Y ....................... 100
    S12 LOCK forms ........................  50
    S13 JOB/VIEW/$VIEW/xcall per the registered in/out list .. 75
    S14 name-length and case behavior (32-char, M56, lower
        case) .............................  50
    S15 SET evaluation-order divergence probes .............  50
    S16 $STORAGE/$DEVICE implementation-specific semantics ..  50
    S17 journal/volume/UCI surfaces (as in-scope at
        registration) .....................  40
    S18 curated RSM test material (R-PR6; origins recorded) . 135

DIVERGENCE-EXPECTED STRATA: S15 and S16 items are EXPECTED to be
enumerated byte-exact exclusions at the freeze (prereg section
7): they still run (regression value + divergence ledger seeds)
but are excluded from E1 only where the standard permits, each
exclusion enumerated.

## 2. Item rules (every item, every stratum)

- R1 SELF-CONTAINED: one .m routine, one entry label; locals
  set up inside the routine; no dependence on prior items (the
  runner's GUARD guarantees an empty global tree anyway).
- R2 TERMINATES: clean termination under the 10s cap; no
  infinite loops, no waits on input (READ only from principal
  with supplied W / timeout forms in S11 where the feature
  itself is the target).
- R3 OUTPUT INVARIANCE: the item's stdout must be IDENTICAL
  across two oracle runs. No raw $JOB, $HOROLOG, $ZVERSION-
  printing unless the printed FACT is invariant (e.g.
  $HOROLOG>0, $JOB pattern); time- and process-varying values
  print only through invariant predicates. The runner's batch
  check enforces double-run invariance on every item.
- R4 NO ORACLE-INTERNAL KNOWLEDGE: items are authored from the
  STANDARD and the RSM documentation surface (T-1), never from
  the C source internals; the corpus tests the product, not
  the oracle's private quirks (S15/S16 divergence probes
  excepted by design, and their origin is flagged).
- R5 ORIGIN RECORDED per R-PR6: hand | probe | rsm-test (+ the
  exact upstream file path for rsm-test, plus any modification
  note); the manifest row carries it.
- R6 ROUTINE NAMES: RSM's loadable routine-name rules apply
  (pinned at B2; expected <= 8 chars, letter/digit, initial
  letter or %). Items use the global sequence CS00001..CS02000;
  the manifest maps id (C-S08-0042) -> routine name. S14 items
  deliberately test the 32-char/lower-case surfaces and are
  exempt from the short-name rule, with origin flags.

## 3. Item template

    ; id: C-S08-0042   origin: hand   stratum: S8
    ; description: naked indicator across KILL boundaries
    CS0042  ;
     ... setup locals ...
     ... exercise the feature ...
     W "C-S08-0042: ",result,!  ; deterministic output line(s)
     HALT

- Output lines begin with the item id (fast triage of failures;
  never parsed for scoring — E1 compares the whole byte stream).
- Globals created by the item ARE the serialization target
  (that is the point of the expected triple's third element);
  cleanup is the runner's job, not the item's.

## 4. S18 curation plan (R-PR6)

- Enumerate the pinned tree's own AGPL-licensed test material
  at B2 (the tarball's test/ or doc-adjacent material; exact
  inventory recorded then).
- Adapt minimally into the template (wrap, rename, output
  lines), recording origin file + any modification verbatim in
  the manifest. Upstream items are never edited silently.

## 5. Pilot batch gate (before mass authoring)

- ~50 items (2-4 per stratum, hand-authored) + RUBSER's
  instrument test set + the full runner cycle, executed by the
  PI on `container` at B2: proves the whole chain (volume,
  load, run, serialize, cleanup, invariance, manifest) before
  the other ~1,950 items are authored.
- Pilot outcomes (drops, guards hit, invariance failures) go
  into the register; the framework is amended only by visible
  entries, never silently.

## 6. Ratification checklist

1. The per-stratum quotas (section 1).
2. Item rules R1-R6 (output invariance rule R3 is the
   load-bearing one).
3. The id/routine-name scheme (global sequence CS00001+).
4. The S18 curation plan and the pilot-batch gate.

Open questions (defaults proposed): quotas as tabled (PI may
rebalance at freeze); S17's 40 assuming the in-scope ruling at
registration stands (S17 items beyond in-scope are replaced by
S8/S9 items); pilot batch size 50.
