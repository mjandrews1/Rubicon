RUBSER ; Rubicon oracle-side global serializer (A3 v1.0)
 ; Modes: DO GUARD^RUBSER / DO SERIALIZE^RUBSER / DO CLEANUP^RUBSER
 ; Byte syntax: docs/a3-serialization-runner.md section 1
 ; Serial file: /home/mark/rubicon-corpus/rubicon-serial.dat
 ; N: classification rule (pinned, E-0015): pure byte test of the
 ; stored value against the X11.1 canonical numeric form; stored
 ; type tags never matter. Two-arg $JUSTIFY only pads and was
 ; rejected as the test (runtime/func.c Djustify2).
 Q
GUARD ; list globals that hold data; END if none
 N GN,FND
 S FND=0,GN=""
 F S GN=$O(^$GLOBAL(GN)) Q:GN="" D
 . I $D(@("^"_GN)) W GN,! S FND=1
 I 'FND W "END",!
 Q
SERIALIZE ; write whole-environment stream to the file channel
 N GN,REF
 O 1:("/home/mark/rubicon-corpus/rubicon-serial.dat":"write")
 U 1
 S GN=""
 F S GN=$O(^$GLOBAL(GN)) Q:GN="" D
 . S REF="^"_GN
 . I $D(@REF) D EMIT(REF)
 . F S REF=$Q(@REF) Q:REF="" D EMIT(REF)
 W "END",!
 C 1
 U 0
 Q
EMIT(R) ; one node line: KEY|TAG:VALUE
 N D,V
 S D=$D(@R)
 I D#2 D
 . S V=$G(@R)
 . I $$CAN(V) W R,"|N:",V,!
 . E W R,"|S:",V,!
 E W R,"|NULL",!
 Q
CLEANUP ; kill all globals, then report via GUARD
 N GN,CNT
 S CNT=0,GN=""
 F S GN=$O(^$GLOBAL(GN)) Q:GN="" D
 . I $D(@("^"_GN)) K @("^"_GN) S CNT=CNT+1
 W "KILLED ",CNT,!
 D GUARD^RUBSER
 Q
CAN(X) ; $$ canonical-numeric byte test (the N: rule)
 N Y,M
 S Y=X,M=0
 I $E(Y,1)="-" S Y=$E(Y,2,$L(Y)),M=1
 Q:Y="" 0
 Q:$E(Y,1)="." 0
 I Y'["." Q '(M&(Y="0"))&$$INT(Y)
 I $P(Y,".",2)'?1N.N Q 0
 I $E(Y,$L(Y))="0" Q 0
 Q $$INT($P(Y,".",1))
INT(Z) ; $$ canonical unsigned integer: "0" or [1-9]digits
 Q:Z="0" 1
 Q Z?1(1"1",1"2",1"3",1"4",1"5",1"6",1"7",1"8",1"9").N
