REGG ; pilot infrastructure: register the allowed-globals set (^A..^Z)
 N I
 F I=1:1:26 S ^RUBICON("G",$C($A("A")+I-1))=1
 Q

CORPG ; pilot infrastructure: defensive residue check after CLEANUP.
 ; Enumerates ^$GLOBAL; skips ALL SSVN names ($-prefixed: $GLOBAL,
 ; $ROUTINE, ... enumerated via the F1-class $O(^$GLOBAL("")) leak,
 ; db_order.c:329) and the RUBICON registry itself.
 ; Prints any non-infrastructure global holding data, else END.
 N GN
 S GN=""
 F  S GN=$O(^$GLOBAL(GN)) Q:GN=""  D
 . Q:$E(GN)="$"!(GN="RUBICON")
 . I $D(@("^"_GN)) W GN,!
 W "END",!
 Q

JOBPK ; pilot infrastructure: JOB target, terminates immediately
 Q
