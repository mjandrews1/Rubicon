# RSM v1.83.1 binding unit roster + call graph (T-2, T-3 EXECUTED)

Executed 2026-12-05/06 in the authorized folder
`~/Projects/mumps-research/rsm-v1.83.1/` (extracted tarball of the
pinned subject, RSM v1.83.1, commit ad679d0). All artifacts live in
that folder; the server-side copies under /home/user/rubicon-t2t3/
were WIPED by a sandbox reset (2026-12-06). Re-staged 2026-12-06 at
/home/user/rubicon-genesis/analysis/ (byte-verified against the Mac
originals: strip/extract3/extract4/callgraph/analyze/roster-canonical
all match by char-level hash).

TRANSCRIPTION DEFECT FOUND AND CORRECTED (2026-12-06): the roster
name `ic_bits` renders as `tic_bits` when the leading tab merges
with the name in chat display; cat -A on the Mac is ground truth
(^Iic_bits^I). The previous session's server transcription carried
`tic_bits`, so the Mac `tranches.txt` T0 line (generated server-side
by analyze.py from the transcribed roster) says `tic_bits`, as did
this knowledge file. Roster, edges, and the C source all say
`ic_bits`. tranches.txt must be REGENERATED from the byte-verified
artifacts (or the name corrected) BEFORE the T-6 ratification, and
the defect recorded in the register at the act.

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

RESULTS:
- 1,002 internal edges (341 of 342 units have at least one internal
  edge; `ic_bits` is the lone isolated unit).
- 9 self-recursive units: atom, do_zot, parse, parse_kill, parse_new,
  pminmax, runtime_power, ST_RemDp, ST_Restore.
- 6 SCCs (cycles), all small: daemon family (DB_Daemon, daemon_check,
  do_daemon, do_free, do_garb, do_zot), eval family (atom, dodollar,
  eval, localvar, routine), (Dget1, Dget2, Dstack2x, SS_Get),
  (patmat, pattern), (root, runtime_power), (Debug, run).
- **18 dependency tranches** (T0 roots: main, signalHandler,
  ic_bits → T17 deepest: UTIL_Key_Extract). Full schedule: `tranches.txt`
  (name, file, LOC per tranche). Tranche LOC ranges 51-5,295.
- Fan-in hubs (render early + Dafny-core candidates): SemOp (49),
  getError (48), current_time (28), panic (25), eval (21),
  ltocstring (21), comperror (17), mcopy (17), UTIL_Key_KeyCmp (14),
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
The proposed schedule is `tranches.txt`, to be ratified at the
registration act (T-6) along with the prereg.

## Remaining

T-4 gcc pin (at registration), T-5 bibliography seeding, T-6
registration act. Rendering opens only after T-6.
