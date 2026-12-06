# Rubicon T-1: RSM v1.83.1 extension inventory (executed 2026-12-05)

Source: the pinned tree's own docs — doc/adoc/conformance.adoc
(the author's CONFORMANCE CLAUSE, GFDL) and doc/adoc/language
.adoc (Language Guide, 2,884 lines). Everything below is the
vendor's own declaration; the study tests it, we do not assume
it (charter stance).

## A. The compared language surface (complete, from language.adoc)

COMMANDS (19 + comment): ; BREAK CLOSE DO ELSE FOR GOTO HALT
HANG IF JOB KILL LOCK MERGE NEW OPEN QUIT READ SET USE VIEW
WRITE XECUTE. Not implemented (per conformance clause): CLOSE
device parameters; JOB process parameters.

INTRINSIC FUNCTIONS (24, guide section "Intrinsic Functions",
heading-verified): $ASCII $CHAR $DATA $EXTRACT $FIND $FNUMBER
$GET $INCREMENT $JUSTIFY $LENGTH $NAME $NEXT $ORDER $PIECE
$QLENGTH $QSUBSCRIPT $QUERY $RANDOM $REVERSE $SELECT $STACK
$TEXT $TRANSLATE $VIEW.

INTRINSIC SPECIAL VARIABLES (17, guide section "Intrinsic
Special Variables", heading-verified): $DEVICE $ECODE $ESTACK
$ETRAP $HOROLOG $IO $JOB $KEY $PRINCIPAL $QUIT $REFERENCE
$STACK $STORAGE $SYSTEM $TEST $X $Y.

STRUCTURED SYSTEM VARIABLES (7): ^$CHARACTER ^$DEVICE ^$GLOBAL
^$JOB ^$LOCK ^$ROUTINE ^$SYSTEM.

OPERATORS (20): _ + - * / \ # ** = < > ] [ ]] ' & ! ? @.

TOPICS BEYOND THE CORE LANGUAGE (guide sections, in-scope per
R-PR3 unless standard-excluded): Open M Interconnect (OMI);
M Windowing API (MWAPI); character sets (M character set
profile ONLY per conformance clause); mnemonic namespaces;
transaction processing (NOT IMPLEMENTED per conformance clause
- the ssvn $TW does not exist); implementation-specific
syntax; external calls (xcall); volume sets and UCIs; volumes
and journals; VIEW and $VIEW; scientific exponent notation;
privilege.

## B. The author's declared conformance exceptions (verbatim
##     set from conformance.adoc, both extensions and
##     restrictions — ALL in the compared surface per R-PR3)

Extensions beyond X11.1-1995:
- Names: up to 32 uniquely distinguished characters (not 8);
  lower-case alphabetic characters allowed in names.
- Longer-than-32 names return error M56 rather than truncating.
- Comment can start in the first column.
- $INCREMENT implemented.
- Reverse $QUERY implemented.
- $FNUMBER supports the "." format code.
- $QUERY behaves like $ORDER w.r.t. the naked indicator and
  $REFERENCE (does not empty them).
- ^$GLOBAL, ^$JOB, ^$ROUTINE include extra nodes; ^$SYSTEM
  includes many extra nodes (and does not use $SYSTEM contents
  as first subscript).

Restrictions / divergences (standard-permitted or not):
- Only the M character set profile.
- Transaction processing NOT implemented.
- Local/global variables: max 63 subscripts.
- No name indirection in FOR; some forms of expression
  indirection supported.
- Extraneous syntax allowed in certain numeric contexts.
- Routine references: no environments / extended references.
- OPEN does not always acquire exclusive device access.
- HANG 0 gives up the timeslice (not ignored).
- SET evaluates RHS before LHS subscripts (order divergence).
- $DEVICE may not be settable.
- $STORAGE returns free local variable slots, not characters.
- $SYSTEM uniqueness likely but not guaranteed.
- ^$CHARACTER: no "PATCODE" node or algorithm.

## C. Corpus strata mapping (feeds the >=2,000-program corpus)

Per stratum minimum 25 programs (R-PR2). Proposed strata:
S1 value expressions + operators (20 operators, numeric and
string contexts); S2 intrinsic functions (one stratum family,
>=25 per subfamily cluster); S3 special variables (17);
S4 ssvns (7, with extra-node behavior probes); S5 commands +
postconditions + argument indirection; S6 indirection +
XECUTE + @; S7 error handling ($ECODE/$ETRAP/$STACK interplay);
S8 globals CRUD + naked indicator + $REFERENCE semantics
(incl. the $QUERY/$ORDER divergence above); S9 $ORDER/$QUERY
walks incl. reverse $QUERY; S10 pattern match; S11 I/O: OPEN
USE READ WRITE CLOSE, mnemonic namespaces, $KEY/$X/$Y;
S12 LOCK forms; S13 JOB/VIEW/$VIEW/xcall (environment-touching,
per the in/out list at registration); S14 name-length and
case behavior (32-char names, M56, lower case); S15 SET
evaluation-order divergence probes; S16 $STORAGE/$DEVICE
implementation-specific semantics; S17 journal/volume/UCI
surfaces (if in-scope at registration); S18 curated RSM test
material (R-PR6). Count target: ~18 strata, >=25 each, >=2,000
total.

## D. Notes for the render policy (facts, not rulings)

- Every declared exception above is a DIVERGENCE-LEDGER seed:
  expected RSM behavior differs from a strict reading of the
  standard in exactly these ways; the corpus probes them.
- "Transaction processing is not implemented" bounds the
  language surface: no TSTART/TCOMMIT/TRESTART, no $TW ssvn.
- The $VIEW/VIEW + privilege + OMI/MWAPI sections describe
  environment-touching surfaces: the in/out declaration at
  registration decides how far the Ruby product reproduces
  them; the C tree implements VIEW (database/view.c) and
  xcall (xcall/xcall.c, 1,836 LOC) as first-class subsystems.
