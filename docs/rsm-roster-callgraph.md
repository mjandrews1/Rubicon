# RSM v1.83.1 binding unit roster + call graph (T-2, T-3 EXECUTED)

Executed 2026-12-05/06 in the authorized folder
`~/Projects/mumps-research/rsm-v1.83.1/` (extracted tarball of the
pinned subject, RSM v1.83.1, commit ad679d0). All artifacts live in
that folder and are now committed in this repo under `analysis/`,
byte-verified against the Mac originals (sha256 pins from the PI's
Terminal): strip.awk, extract3.awk, extract4.awk, callgraph.awk,
analyze.py, roster-canonical.tsv, roster5.tsv, edges-final.tsv.

TRANSCRIPTION DEFECT FOUND, WIDER THAN FIRST THOUGHT, NOW
CORRECTED BY REGENERATION (2026-12-06): the roster names `ic_bits`,
`ic_block`, `ic_full` render as `tic_bits`/`tic_block`/`tic_full`
when the leading tab merges with the name in chat display; cat -A
on the Mac is ground truth (^Iic_bits^I). The previous session's
server transcription carried the tic_* forms, so the Mac
`tranches.txt` (generated server-side by analyze.py from the
transcribed roster) carries all three tic_* names — and its graph
was distorted, not just mislabeled: the tic_* names matched no
edges in edges-final.tsv, so the three units were mis-tranched and
the statistics undercounted.

REGENERATED 2026-12-06: analyze.py UNMODIFIED (sha256 d50b8746)
was re-run on the byte-verified `analysis/roster-canonical.tsv`
(sha256 dde9a2d8) + `analysis/edges-final.tsv` (sha256 cc2927e0),
producing the corrected `analysis/tranches.txt` (sha256
614647f3), which SUPERSEDES the defective Mac tranches.txt
(sha256 0f3d0901, 3 tic_* name lines, not committed as canonical).
Consequences of the correction (defective → corrected):
- internal edges 1,002 → **1,018** (16 recovered edges),
- self-recursive units 9 → **10** (`ic_block` is self-recursive),
- `ic_bits` is NOT isolated: **zero** isolated units (was "ic_bits
  lone isolated"),
- T0 = **main, signalHandler** only (ic_bits drops out of T0),
- placements: `ic_full` → T4, `ic_block` → T5, `ic_bits` → T6,
- fan-in deltas: SemOp 49→50, panic 25→26, UTIL_Key_KeyCmp 14→15.
The defect and supersession are to be recorded in the register at
the T-6 registration act.

## T-2 Binding unit roster — DONE

Method: two-pass awk pipeline over the 50 `.c` files, authored for
the MacBook's restricted shell (built-ins only):
- `strip.awk` — comment/string/char-literal stripper (block `/* */`,
  `//`, `"..."` with escapes, `'...'`), line-count preserving, so
  roster line numbers match the original sources.
- `extract3.awk` (final) / `extract4.awk` (adds the opening-brace
  line column) — brace-depth state machine that identifies function
  definitions (depth-0 candidate `ident(...)` header with no `;`
  before `{`), PREPROCESSOR-AWARE: `#if/#ifdef/#elif/#else/#endif`
  evaluated under the pinned build config (Linux; `__linux__`,
  `NDEBUG`, `BUILD_INFO`, `S_ISWHT` defined; `RSM_DBVER` UNDEFINED —
  the GNUmakefile only passes `-DRSM_DBVER` when `dbver` is set, so
  `#if RSM_DBVER != 1` branches are live in the default build).
- Canonical output: `roster-canonical.tsv` —
  `file, name, header, startline, openline, endline, LOC`.

RESULTS: **342 function units**, 27,031 body LOC (vs 32,049 total
file LOC; residual = includes, file-scope decls, blank/comment
lines). Largest: `run` 3,523 LOC (runtime/run.c), `Compile_Routine`
428, `SS_Get` 679, `Set_data` 439. No bad ranges, no duplicate
names, all 50 files covered.

342 vs the census's 352 "heuristic units": the census heuristic
overcounted; T-2 supersedes it. Cross-check vs `include/proto.h`
(184 prototypes): every proto name is either in the roster, a
comment word (e.g. `Newman`, `PIECE`, `Fork`), or a libc declaration
(`nanosleep`, `sched_yield`). One notable exclusion verified as
DEAD CODE: `ST_SymGet` (symbol/util.c 956-961) is inside a `/* */`
comment block, and its proto.h line is commented out — correctly
NOT a translation unit.

Vendor quirks encountered (record for future Mac-side work): the
Mac awk mishandles a `continue` inside an `else`-block at loop end
(silently skips the rest of the rule) — the pipeline avoids
`continue`/`next`/`break` entirely; `sed -i` requires a suffix arg;
`comm` gave wrong diffs (use awk set-membership instead); forgetting
`FS="\t"` silently misaligns TSV fields; per-command work on the Mac
must run under a 30s cap (chunk sweeps by subsystem).

## T-3 Call graph + tranche schedule — DONE

Method: `callgraph.awk` (same pp-aware liveness, same roster) scans
identifier-followed-by-`(` tokens inside each unit's body (definition
headers excluded via the openline column; C keywords and `.`/`->`
field references excluded) → `edges-final.tsv` (caller, callee,
count). Graph analytics in Python (`analyze.py`, Tarjan SCC +
condensation levels = Kahn tranches).

RESULTS (corrected regeneration, 2026-12-06):
- **1,018 internal edges** (all 342 units have at least one internal
  edge; zero isolated units).
- **10 self-recursive units**: ST_RemDp, ST_Restore, atom, do_zot,
  ic_block, parse, parse_kill, parse_new, pminmax, runtime_power.
- 6 SCCs (cycles), all small: daemon family (DB_Daemon, daemon_check,
  do_daemon, do_free, do_garb, do_zot), eval family (atom, dodollar,
  eval, localvar, routine), (Dget1, Dget2, Dstack2x, SS_Get),
  (patmat, pattern), (root, runtime_power), (Debug, run).
- **18 dependency tranches** (T0: main, signalHandler → T17 deepest:
  UTIL_Key_Extract). ic_full → T4, ic_block → T5, ic_bits → T6.
  Full schedule: `analysis/tranches.txt` (name, file, LOC per
  tranche). Tranche LOC range 51 (T16) – 5,030 (T4); total 27,031.
- Fan-in hubs (render early + Dafny-core candidates): SemOp (50),
  getError (48), current_time (28), panic (26), eval (21),
  ltocstring (21), comperror (17), mcopy (17), UTIL_Key_KeyCmp (15),
  Get_data (14).
- `run` is the fan-out king: 155 callees.

Conservative scan caveats (recorded for the register): function
pointers taken by address (no `(` at the reference) and macro-only
invocations are not captured; all found edges are call sites, so
the graph may under-count but not fabricate edges.

## Tranche schedule for R-PR7 (proposed)

Render order = deepest tranches first (T17 → T0), so callees exist
before callers; within a tranche, order by file then LOC. SCC
members must be rendered as a unit (they are mutually dependent).
The proposed schedule is `analysis/tranches.txt` (regenerated,
sha256 614647f3), to be ratified at the registration act (T-6)
along with the prereg.

## Remaining

T-4 gcc pin (at registration), T-6 registration act. T-5
bibliography seeded (docs/bibliography.md). Rendering opens only
after T-6.
