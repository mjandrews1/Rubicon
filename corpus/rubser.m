RUBSER ; Rubicon oracle-side global serializer (A3 v1.2) 06-Dec-2026
 ; Modes: DO GUARD^RUBSER / DO SERIALIZE^RUBSER / DO CLEANUP^RUBSER
 ; Byte syntax: docs/a3-serialization-runner.md section 1
 ; Serial file: /home/mark/rubicon-corpus/rubicon-serial.dat
 ; v1.2 changes (E-0016):
 ; - registry enumeration ^RUBICON("G",name) replaces ^$GLOBAL
 ;   (F1 fix: $O(^$GLOBAL("")) leaks the name "$GLOBAL", db_order.c:329)
 ; - ISO two-space syntax: argumentless F and postconditional
 ;   argumentless Q: followed by another command; argumentless E
 ;   (probeD round: one-space forms miscompile or hit ERRM16)
 ; - CAN: leading-dot fraction branch (RSM stores .5/-.5 canonically)
 ; - A3 amendment: stream = $QUERY-reachable nodes only
 ;   (F2 colliding keys unify; F3 empty-subscript node skipped;
 ;   F4 interior valueless nodes skipped)
 Q
GUARD ; list registered globals that hold data; END if none
 N GN,FND
 S FND=0,GN=""
 F  S GN=$O(^RUBICON("G",GN)) Q:GN=""  D
 . I $D(@("^"_GN)) W GN,! S FND=1
 I 'FND W "END",!
 Q
SERIALIZE ; write registered globals' stream to the file channel
 N GN,REF
 O 1:("/home/mark/rubicon-corpus/rubicon-serial.dat":"write")
 U 1
 S GN=""
 F  S GN=$O(^RUBICON("G",GN)) Q:GN=""  D
 . S REF="^"_GN
 . I $D(@REF) D EMIT(REF)
 . F  S REF=$Q(@REF) Q:REF=""  D EMIT(REF)
 W "END",!
 C 1
 U 0
 Q
EMIT(R) ; one node line: KEY|TAG:VALUE ; A3 amendment: $Q-reachable only
 N D,V
 S D=$D(@R)
 I D#2 D
 . S V=$G(@R)
 . I $$CAN(V) W R,"|N:",V,!
 . E  W R,"|S:",V,!
 E  W R,"|NULL",!
 Q
CLEANUP ; kill registered globals + registry, then report via GUARD
 N GN,CNT
 S CNT=0,GN=""
 F  S GN=$O(^RUBICON("G",GN)) Q:GN=""  D
 . I $D(@("^"_GN)) K @("^"_GN) S CNT=CNT+1
 K ^RUBICON
 W "KILLED ",CNT,!
 D GUARD^RUBSER
 Q
CAN(X) ; $$ canonical-numeric byte test (the N: rule)
 N Y,M
 S Y=X,M=0
 I $E(Y,1)="-" S Y=$E(Y,2,$L(Y)),M=1
 Q:Y="" 0
 I $E(Y,1)="." Q $$FRAC(Y)
 I Y'["." Q '(M&(Y="0"))&$$INT(Y)
 I $P(Y,".",2)'?1N.N Q 0
 I $E(Y,$L(Y))="0" Q 0
 Q $$INT($P(Y,".",1))
FRAC(Z) ; $$ canonical leading-dot fraction: .5 yes, .50 no
 Q:Z'?1"."1N.N 0
 Q $E(Z,$L(Z))'="0"
INT(Z) ; $$ canonical unsigned integer: "0" or [1-9]digits
 Q:Z="0" 1
 Q Z?1(1"1",1"2",1"3",1"4",1"5",1"6",1"7",1"8",1"9").N
