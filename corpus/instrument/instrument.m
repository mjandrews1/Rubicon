IN01 ; empty-environment probe (no setup)
 Q

IN02 ; single numeric root value
 S ^A=5
 Q

IN03 ; single string root value
 S ^A="xyz"
 Q

IN04 ; empty-string value
 S ^A=""
 Q

IN05 ; numeric subscripts + numeric collation
 S ^B(1)="a",^B(2.5)="b",^B(-3)="c",^B(0)="d"
 Q

IN06 ; string subscripts + string collation
 S ^C("b")=1,^C("a")=2
 Q

IN07 ; numeric-before-string collation
 S ^D(1)=1,^D("1")=2,^D("a")=3
 Q

IN08 ; empty-string subscript
 S ^E("x")=1,^E("")=2
 Q

IN09 ; NULL structural nodes
 S ^F(1)=1,^F(2,1)=2
 Q

IN10 ; canonical numeric forms
 S ^G=0,^G(1)=-0.5,^G(2)=7.5,^G(3)=0.5,^G(4)=-12.25,^G(5)=1000000
 Q

IN11 ; non-canonical numeric strings stay S:
 S ^H("a")="007",^H("b")="1.50",^H("c")="-0",^H("d")="1E3",^H("e")="+5",^H("f")=" 5",^H("g")="0.0",^H("h")="1."
 Q

IN12 ; canonical-form byte rule on quoted strings
 S ^I="7",^I(1)="1.5",^I(2)="abc",^I(3)=""
 Q

IN13 ; quote doubling in subscript and value
 S ^J("a""b")=1,^K="""q"""
 Q

IN14 ; depth-first pre-order mixed tree
 S ^L(1,1,1)=1,^L(1,1,2)=2,^L(1,2)=3,^L(2)=4,^L(2,1)=5,^L(2,1,1)=6
 Q

IN15 ; the 63-subscript bound
 S REF="^M("_1
 F I=2:1:63 S REF=REF_","_I
 S REF=REF_")"
 S @REF=1
 Q

IN16 ; 512-byte string value
 S V="" F I=1:1:512 S V=V_"A"
 S ^O=V
 Q

IN17 ; 100-byte string subscript
 S V="" F I=1:1:100 S V=V_"z"
 S ^P(V)=1
 Q

IN18 ; global-name collation
 S ^Z=1,^AA=1,^B=1,^A=1
 Q

IN19 ; GUARD listing output (special: guard list checked)
 S ^Z=1,^AA=1,^B=1,^A=1
 Q

IN20 ; CLEANUP count + verify (special: cleanup output checked)
 S ^X=1,^Y("k")=2,^Z=-0.25
 Q

IN21 ; root value with descendants ($DATA=11)
 S ^W("a")=1,^W("b")=2,^W=9
 Q

IN22 ; special bytes: TAB in value, comma in subscript
 S ^R="a"_$C(9)_"""b",^S("a,b")=1
 Q
