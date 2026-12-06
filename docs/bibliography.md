# Rubicon bibliography (T-5, seeded 2026-12-05)

Bibliography seeding per charter task D-9. Entries A-D below
are the seed set established at T-5; the update record at the
end logs additions. Every prereg citation resolves to one of
these entries.

## A. Standard and conformance

- A-1 ISO/IEC 11756:1999 (ISO standard M; identical to ANSI
  X11.1-1995 content). Rubicon's conformance target at the
  language level.
- A-2 ANSI/MDC X11.1-1995. The standard RSM claims conformance
  to (upstream conformance clause, subject pin section of
  charter).
- A-3 Annotated M Standards, mumps-dev.github.io (the
  committee's annotated standard text; used to interpret
  ambiguous clauses).
- A-4 rsmlang.com, Reference Standard M project page (subject
  provenance: latest stable, release notes, conformance
  claim).

## B. Subject and provenance

- B-1 RSM repository, gitlab.com/Reference-Standard-M/rsm,
  tag v1.83.1, tag object 4ccc9502ac9f8d7ca4c3bd877b0d308eec4
  d0e1d, commit ad679d0e9d82558daa930d87d35ca36833b7dff6
  (annotated, GPG-signed). License AGPL-3.0.
- B-2 MUMPS V1, mv1.mumps.org, R. Douglas Newman (BSD-3).
  Upstream ancestor of RSM; provenance chain for the
  copyleft analysis in charter Part 1.
- B-3 Kevin O'Kane's MUMPS/MUMPS-MDH distribution,
  cs.uni.edu/~okane/source/MUMPS-MDH/ (M implementation
  lineage reference used in Study 1).

## C. Prior art of the program

- C-1 Study 1 internals (mumps-research repository,
  mjandrews1/mumps-research, frozen at master 2216a83, tag
  study1-freeze): the O'Kane interpreter translation study
  whose five-arm translation design, verification-craft
  lessons (C-018 claim-based verification), and process
  discipline Rubicon inherits.

## D. Method

- D-1 Clopper, C. J., & Pearson, E. S. (1934). The use of
  confidence or fiducial limits illustrated in the case of
  the binomial. Biometrika 26(4). Exact binomial interval
  used for the E1 one-sided lower bound (no p-values;
  decision rule only).
- D-2 Tarjan, R. E. (1972). Depth-first search and linear
  graph algorithms. SIAM J. Comput. 1(2). SCC identification
  in the T-3 call graph and tranche construction.

## Update record

- 2026-12-05: seeded with entries A-1..D-2 at T-5.
  (Reconstructed 2026-12-05 after a sandbox reset wiped the
  original file; entry set matches the T-5 record in
  charter.md. Rebuild note logged per the deviations-when-
  they-happen discipline.)
