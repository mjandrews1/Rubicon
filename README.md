# Rubicon

Single-arm construction study: Reference Standard M (RSM v1.83.1),
written in C, translated to Ruby (MRI 4.0.10) with byte-exact
differential equivalence against a pinned oracle; Dafny-verified
dispatch and semantic cores extracting to Java; all work recorded in
an immutable hash-chained register.

The authority for this study is `charter.md`. Nothing here is a
pre-registration until the registration act (prereg v0.9, dated PI
commit + charter entry + register E-0006); rendering opens only
after the act.

## Layout

- `charter.md` - founding charter (PI rulings R-D2..R-D10,
  R-PR1..R-PR8; subject pin EXECUTED).
- `prereg/` - pre-registration candidate v0.9 (act-ready; gcc/host/
  binary sha256 pins pending the fleet-node oracle build report)
  and the v0.1 draft kept as provenance.
- `register/` - hash-chained append-only ledger (seed E-0001..E-0005,
  chain head c06d3eff26a7c375773bc8533526cb2e35b887b226bc2786466
  25fed1c0f7ba3). Entries are never edited; corrections are new
  entries.
- `docs/` - D-3 census, T-1 extension inventory, T-2/T-3 roster and
  call-graph record, T-4 oracle build recipe, D-9 bibliography.
- `analysis/` - the T-2/T-3 executable pipeline and its outputs:
  binding roster (342 function units, 27,031 body LOC), call-graph
  edges (1,002), tranche schedule, and the awk/Python tooling that
  produced them, byte-verified against the originals on the PI's
  machine.

## Subject pin

RSM v1.83.1 (gitlab.com/Reference-Standard-M/rsm), tag v1.83.1
(annotated, GPG-signed), tag object
4ccc9502ac9f8d7ca4c3bd877b0d308eec4d0e1d, commit
ad679d0e9d82558daa930d87d35ca36833b7dff6. AGPL-3.0.
