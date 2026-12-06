# Rubicon D-3 census — RSM v1.83.1 (executed 2026-12-05)

Method: Mark downloaded the GitLab main-branch archive
(rsm-main.tar.gz, 533,695 bytes, 2026-12-04 22:17 local). The
main branch HEAD was verified EQUAL to the pinned v1.83.1 tag
commit via the GitLab API (both ad679d0e9d82558daa930d87d35ca368
33b7dff6, "Fix: fix exclusive KILL bug and snap issues"), so
the archive IS the pinned source content. Extracted with the
Mac's built-in tar (BSD tar refused 3 symlinks: two LICENSES
texts and one doc path - none are source code) to ~/Projects/
mumps-research/rsm-v1.83.1/ (transient workspace; trashable).

Counts (exact, find/wc on the extracted tree):
- 50 .c files, 32,049 C LOC. 9 .h files, 1,948 LOC. No C++,
  no .m files (the 7.15% M in the GitLab API statistic is
  docs/utility M routines elsewhere; the ENGINE is C only -
  the carried fact is fully validated at file level).
- Subsystem layout (C files): runtime 10, seqio 8, database 13,
  util 6, init 5, compile 5, symbol 2, xcall 1.
- Largest files: runtime/run.c 3,569; seqio/seqio.c 2,677;
  compile/parse.c 2,068; xcall/xcall.c 1,836; runtime/ssvn.c
  1,650; symbol/util.c 1,439; runtime/math.c 1,414; runtime/
  func.c 1,399.

Function-level census (HEURISTIC, methodology recorded):
- 352 function definitions detected by awk pattern (signature
  line at column 0 matching type+name+(params, no semicolon,
  not a comment) followed by a column-0 open brace). Per
  directory: runtime 86, seqio 72, database 61, util 40,
  compile 28, xcall 28, symbol 28, init 9.
- This is an APPROXIMATE unit-roster size for planning; the
  binding unit roster for the study is produced by the same
  brace-aware extractor used in Study 1 (dump4-class tooling)
  against the pinned tree, before pre-registration.

SCALE VERDICT (R-D2 confirmation gate): the render corpus is
the SAME ORDER as Study 1's 308-unit corpus (352 heuristic
units, 32k LOC vs 308 units). Full coverage per R-D2 is
CONFIRMED FEASIBLE by this census; no scope revisit is needed
on size grounds.

PROVENANCE FACT (new, from SPDX headers in every C file): RSM
is "Derived from MUMPS V1 (BSD-3-Clause), Original work by
Raymond Douglas Newman (1999-2018)" plus Fourth Watch Software
2020-2026 under AGPL-3.0-or-later. Recorded in the charter:
the Ruby derivative's lineage is MUMPS V1 -> RSM -> Rubicon,
with BSD-3 and AGPL-3.0 obligations noted.
