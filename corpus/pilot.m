CS00001 ; id: C-S01-0001 origin: hand stratum: S1
 ; operator precedence, numeric and string contexts
 W "C-S01-0001: ",2+3*4,!
 W "C-S01-0001: ",2+3*4=14,!
 W "C-S01-0001: ","ab"_"cd",!
 HALT

CS00002 ; id: C-S01-0002 origin: hand stratum: S1
 ; integer division and modulus, negative operands
 W "C-S01-0002: ",7\2,!
 W "C-S01-0002: ",7#2,!
 W "C-S01-0002: ",-7\2,!
 W "C-S01-0002: ",-7#2,!
 HALT

CS00003 ; id: C-S01-0003 origin: hand stratum: S1
 ; relational and logical operators
 W "C-S01-0003: ",5>3,!
 W "C-S01-0003: ",3'<3,!
 W "C-S01-0003: ",1&1,!
 W "C-S01-0003: ",0!1,!
 W "C-S01-0003: ",'0,!
 HALT

CS00004 ; id: C-S02-0004 origin: hand stratum: S2
 ; $LENGTH and $EXTRACT
 W "C-S02-0004: ",$L("abc"),!
 W "C-S02-0004: ",$E("abcdef",2,4),!
 W "C-S02-0004: ",$E("abcdef",5),!
 HALT

CS00005 ; id: C-S02-0005 origin: hand stratum: S2
 ; $PIECE and $FIND
 W "C-S02-0005: ",$P("a,b,c",",",2),!
 W "C-S02-0005: ",$P("a,b,c",","),!
 W "C-S02-0005: ",$F("abcabc","b"),!
 HALT

CS00006 ; id: C-S02-0006 origin: hand stratum: S2
 ; $ASCII, $CHAR, two-arg $JUSTIFY (pads only)
 W "C-S02-0006: ",$A("A"),!
 W "C-S02-0006: ",$C(65),!
 W "C-S02-0006: ",$J(5,7),!
 HALT

CS00007 ; id: C-S03-0007 origin: hand stratum: S3
 ; $HOROLOG invariant predicate
 W "C-S03-0007: ",$H>0,!
 HALT

CS00008 ; id: C-S03-0008 origin: hand stratum: S3
 ; $TEST set by postconditional SET
 S:1 Y=1
 W "C-S03-0008: ",$T,!
 S:0 Y=2
 W "C-S03-0008: ",$T,!
 HALT

CS00009 ; id: C-S04-0009 origin: probe stratum: S4
 ; ^$GLOBAL SSVN existence probes (extra-node surface)
 W "C-S04-0009: ",$D(^$GLOBAL("A")),!
 W "C-S04-0009: ",$D(^$GLOBAL("RUBICON")),!
 HALT

CS00010 ; id: C-S04-0010 origin: probe stratum: S4
 ; ^$ROUTINE SSVN existence probes (extra-node surface)
 W "C-S04-0010: ",$D(^$ROUTINE("RUBSER")),!
 W "C-S04-0010: ",$D(^$ROUTINE("NOSUCH")),!
 HALT

CS00011 ; id: C-S05-0011 origin: hand stratum: S5
 ; SET with postcondition
 S:1 A=1
 W "C-S05-0011: ",$G(A),!
 S:0 A=9
 W "C-S05-0011: ",A,!
 HALT

CS00012 ; id: C-S05-0012 origin: hand stratum: S5
 ; postconditional argumentless QUIT inside FOR (two-space rule)
 F I=1:1:10 Q:I>3  W "C-S05-0012: ",I,!
 HALT

CS00013 ; id: C-S05-0013 origin: hand stratum: S5
 ; argument indirection in SET and KILL
 S X="A"
 S @X=5
 W "C-S05-0013: ",A,!
 K @X
 W "C-S05-0013: ",$D(A),!
 HALT

CS00014 ; id: C-S06-0014 origin: hand stratum: S6
 ; XECUTE of a code string
 X "S B=2+2 W ""C-S06-0014: "",B,!"
 HALT

CS00015 ; id: C-S06-0015 origin: hand stratum: S6
 ; value indirection in an expression
 S X="7"
 W "C-S06-0015: ",@X+1,!
 HALT

CS00016 ; id: C-S07-0016 origin: hand stratum: S7
 ; fresh-state $ECODE and $ETRAP
 W "C-S07-0016: ",$ECODE="",!
 W "C-S07-0016: ",$ETRAP="",!
 HALT

CS00017 ; id: C-S07-0017 origin: hand stratum: S7
 ; $ETRAP trap on a provoked error (divide by zero)
 S $ETRAP="W ""C-S07-0017: "",$ECODE,! HALT"
 X "S Y=1/0"
 W "C-S07-0017: ","NOTREACHED",!
 HALT

CS00018 ; id: C-S08-0018 origin: hand stratum: S8
 ; global CRUD and $DATA codes
 S ^A(1)=1,^A(2)=2
 W "C-S08-0018: ",$D(^A),!
 K ^A(2)
 W "C-S08-0018: ",$D(^A(2)),!
 W "C-S08-0018: ",$G(^A(1)),!
 K ^A
 W "C-S08-0018: ",$D(^A),!
 HALT

CS00019 ; id: C-S08-0019 origin: hand stratum: S8
 ; naked indicator
 S ^B(1)=1,^("x")=2
 W "C-S08-0019: ",$D(^B("x")),!
 W "C-S08-0019: ",$G(^B(1)),!
 HALT

CS00020 ; id: C-S08-0020 origin: probe stratum: S8
 ; $REFERENCE after a global SET (RSM extension, divergence-ledger seed)
 S ^C(5)=5
 W "C-S08-0020: ",$REFERENCE,!
 HALT

CS00021 ; id: C-S09-0021 origin: hand stratum: S9
 ; $ORDER forward walk, mixed keys
 S ^D(2)=2,^D(7)=7,^D("a")="x"
 W "C-S09-0021: ",$O(^D("")),!
 W "C-S09-0021: ",$O(^D(2)),!
 W "C-S09-0021: ",$O(^D("a"))="",!
 HALT

CS00022 ; id: C-S09-0022 origin: hand stratum: S9
 ; $QUERY depth-first pre-order walk
 S ^E(1)=1,^E(1,1)=2,^E("z")=3
 S R="^E"
 F  S R=$Q(@R) Q:R=""  W "C-S09-0022: ",R,!
 HALT

CS00023 ; id: C-S09-0023 origin: hand stratum: S9
 ; reverse $ORDER
 S ^F(2)=2,^F(9)=9
 W "C-S09-0023: ",$O(^F(""),-1),!
 W "C-S09-0023: ",$O(^F(9),-1),!
 HALT

CS00024 ; id: C-S10-0024 origin: hand stratum: S10
 ; lowercase pattern
 W "C-S10-0024: ","abc"?3l,!
 W "C-S10-0024: ","ab1"?3l,!
 HALT

CS00025 ; id: C-S10-0025 origin: hand stratum: S10
 ; numeric pattern
 W "C-S10-0025: ","123"?3N,!
 W "C-S10-0025: ","12a"?3N,!
 W "C-S10-0025: ","12"?3N,!
 HALT

CS00026 ; id: C-S10-0026 origin: hand stratum: S10
 ; alternation pattern
 W "C-S10-0026: ","bat"?1(1"c",1"b")"at",!
 W "C-S10-0026: ","cat"?1(1"c",1"b")"at",!
 HALT

CS00027 ; id: C-S11-0027 origin: hand stratum: S11
 ; $X column tracking on the principal device
 W "C-S11-0027: ","AB"
 W "C-S11-0027: ",$X,!
 W "C-S11-0027: ",!
 W "C-S11-0027: ",$X=0,!
 HALT

CS00028 ; id: C-S11-0028 origin: hand stratum: S11
 ; OPEN/USE/WRITE/CLOSE then reopen/READ round-trip
 O 2:("/home/mark/rubicon-corpus/io-probe.tmp":"write")
 U 2 W "PILOT",! C 2
 O 2:("/home/mark/rubicon-corpus/io-probe.tmp":"read")
 U 2 R V:10 C 2 U 0
 W "C-S11-0028: ",$G(V),!
 HALT

CS00029 ; id: C-S12-0029 origin: hand stratum: S12
 ; LOCK increment with zero timeout
 L +PIL:0
 W "C-S12-0029: ",$T,!
 L -PIL
 HALT

CS00030 ; id: C-S12-0030 origin: hand stratum: S12
 ; LOCK increment/decrement, same process
 L +P2
 L +P2
 W "C-S12-0030: ",$T,!
 L -P2
 L -P2
 HALT

CS00031 ; id: C-S13-0031 origin: hand stratum: S13
 ; xcall %ROUCHK on a loaded routine (registered extension mechanism)
 W "C-S13-0031: ",$&%ROUCHK("RUBSER"),!
 HALT

CS00032 ; id: C-S13-0032 origin: hand stratum: S13
 ; JOB spawn of an immediately-terminating target
 J JOBPK^JOBPK
 W "C-S13-0032: ",$T,!
 HALT

CS00033AAAAAAAAAAAAAAAAAAAAAAAAA ; id: C-S14-0033 origin: hand stratum: S14
 ; 32-character routine name (R6-exempt surface)
 W "C-S14-0033: ",1,!
 HALT

cs00034 ; id: C-S14-0034 origin: hand stratum: S14
 ; lowercase routine name (R6-exempt surface)
 W "C-S14-0034: ",1,!
 HALT

CS00035 ; id: C-S15-0035 origin: hand stratum: S15
 ; SET left-to-right evaluation order (divergence-expected stratum)
 S A=1,A=A+1
 W "C-S15-0035: ",A,!
 HALT

CS00036 ; id: C-S15-0036 origin: hand stratum: S15
 ; SET argument order with indirection (divergence-expected stratum)
 S X="A",@X=3,X="B",@X=4
 W "C-S15-0036: ",A_"|"_B,!
 HALT

CS00037 ; id: C-S16-0037 origin: probe stratum: S16
 ; $STORAGE invariant predicate (divergence-expected stratum)
 W "C-S16-0037: ",$STORAGE>0,!
 HALT

CS00038 ; id: C-S16-0038 origin: probe stratum: S16
 ; $DEVICE fresh-state predicate (divergence-expected stratum)
 W "C-S16-0038: ",$DEVICE="",!
 HALT

CS00039 ; id: C-S17-0039 origin: probe stratum: S17
 ; ^$GLOBAL surface: enumeration after the registered leak name
 W "C-S17-0039: ",$O(^$GLOBAL("RUBICON")),!
 HALT

CS00040 ; id: C-S17-0040 origin: probe stratum: S17
 ; ^$GLOBAL info-node existence probe
 W "C-S17-0040: ",$D(^$GLOBAL("RUBICON"))>0,!
 HALT

CS00041 ; id: C-S01-0041 origin: hand stratum: S1
 ; string follows / not-follows operators
 W "C-S01-0041: ","b"]"a",!
 W "C-S01-0041: ","a"]"b",!
 W "C-S01-0041: ","b"']"b",!
 HALT

CS00042 ; id: C-S02-0042 origin: hand stratum: S2
 ; $TRANSLATE with and without replacement
 W "C-S02-0042: ",$TR("abc","ab","xy"),!
 W "C-S02-0042: ",$TR("abc","b"),!
 HALT

CS00043 ; id: C-S08-0043 origin: hand stratum: S8
 ; KILL of a subscripted subtree
 S ^G(1,1)=1,^G(1,2)=2,^G(2)=3
 K ^G(1)
 W "C-S08-0043: ",$D(^G),!
 W "C-S08-0043: ",$D(^G(1)),!
 W "C-S08-0043: ",$G(^G(2)),!
 HALT

CS00044 ; id: C-S09-0044 origin: hand stratum: S9
 ; $QUERY from a valued root
 S ^H=5,^H("a")=1
 W "C-S09-0044: ",$Q(^H),!
 HALT

CS00045 ; id: C-S05-0045 origin: hand stratum: S5
 ; FOR with negative increment
 F I=5:-1:1 W "C-S05-0045: ",I,!
 HALT

CS00046 ; id: C-S06-0046 origin: hand stratum: S6
 ; nested XECUTE
 X "X ""W """"C-S06-0046: """",7,!"""
 HALT

CS00047 ; id: C-S03-0047 origin: hand stratum: S3
 ; default $TEST at routine entry
 W "C-S03-0047: ",$T,!
 HALT

CS00048 ; id: C-S10-0048 origin: hand stratum: S10
 ; indefinite-repetition pattern
 W "C-S10-0048: ","abab"?2(1"ab"),!
 W "C-S10-0048: ","abc"?2(1"ab"),!
 HALT

CS00049 ; id: C-S18-0049 origin: rsm-test stratum: S18
 ; adapted from ~/rsm-main/utils.rsm routine %D, extrinsic D(d)
 ; (Fourth Watch Software LC, AGPL-3.0-or-later; derived from
 ; MUMPS V1, Raymond Douglas Newman). Mod: inlined, fixed input
 ; d=7385, wrapped in template, id-prefixed output, HALT added.
 N M,Y,%,D
 S D=7385
 Q:D<0!(D>423316)
 S:D>21608 D=D+1
 S M=1,Y=D\1461*4+1841,D=D#1461
 S:'D D=1461,Y=Y-4
 F %=1:1:3 Q:D<366  S Y=Y+1,D=D-365
 F %=31,28+(Y#4=0),31,30,31,30,31,31,30,31,30,31 Q:D'>%  S M=M+1,D=D-%
 S M=$P("Jan,Feb,Mar,Apr,May,Jun,Jul,Aug,Sep,Oct,Nov,Dec",",",M)
 W "C-S18-0049: ",$TR($J(D,2)," ",0)_" "_M_" "_Y,!
 HALT

CS00050 ; id: C-S18-0050 origin: rsm-test stratum: S18
 ; adapted from ~/rsm-main/utils.rsm routine %T, extrinsic T(h)
 ; (Fourth Watch Software LC, AGPL-3.0-or-later; derived from
 ; MUMPS V1, Raymond Douglas Newman). Mod: inlined, fixed input
 ; h=3661, wrapped in template, id-prefixed output, HALT added.
 N TYP,M,S,%,H
 S H=3661,TYP=0,%=""
 Q:H<0!(H>86399)
 S S=H#60,H=H\60,M=H#60,H=H\60
 I 'TYP S %=$S(H<12:" AM",1:" PM"),H=H#13+('H*12)+(H>12)
 W "C-S18-0050: ",$TR($J(H,2)," ",0)_":"_$TR($J(M,2)," ",0)_":"_$TR($J(S,2)," ",0)_%_"",!
 HALT
