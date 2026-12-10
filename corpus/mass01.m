CS00051 ; id: C-S01-0051 origin: hand stratum: S1
 ; addition, numeric contexts
 W "C-S01-0051: ",2+3,"|",101+(-50),"|",.5+.25,!
 Q

CS00052 ; id: C-S01-0052 origin: hand stratum: S1
 ; addition, mixed magnitudes
 W "C-S01-0052: ",0+0,"|",99999+1,"|",.125+.875,!
 Q

CS00053 ; id: C-S01-0053 origin: hand stratum: S1
 ; subtraction
 W "C-S01-0053: ",7-2,"|",2-7,"|",.75-.25,!
 Q

CS00054 ; id: C-S01-0054 origin: hand stratum: S1
 ; subtraction to negative and zero
 W "C-S01-0054: ",5-5,"|",0-3,"|",.25-.75,!
 Q

CS00055 ; id: C-S01-0055 origin: hand stratum: S1
 ; multiplication
 W "C-S01-0055: ",6*7,"|",2.5*4,"|",(-3)*3,!
 Q

CS00056 ; id: C-S01-0056 origin: hand stratum: S1
 ; multiplication by zero and one
 W "C-S01-0056: ",0*5,"|",1*8,"|",.5*.5,!
 Q

CS00057 ; id: C-S01-0057 origin: hand stratum: S1
 ; division, exact dyadic results
 W "C-S01-0057: ",7/2,"|",1/4,"|",(-9)/3,!
 Q

CS00058 ; id: C-S01-0058 origin: hand stratum: S1
 ; division by one, sign combinations
 W "C-S01-0058: ",8/1,"|",(-6)/2,"|",6/(-2),!
 Q

CS00059 ; id: C-S01-0059 origin: hand stratum: S1
 ; integer division
 W "C-S01-0059: ",7\2,"|",9\4,"|",(-7)\2,!
 Q

CS00060 ; id: C-S01-0060 origin: hand stratum: S1
 ; integer division, exact cases
 W "C-S01-0060: ",8\2,"|",100\7,"|",0\5,!
 Q

CS00061 ; id: C-S01-0061 origin: hand stratum: S1
 ; modulo
 W "C-S01-0061: ",7#2,"|",9#4,"|",(-7)#2,!
 Q

CS00062 ; id: C-S01-0062 origin: hand stratum: S1
 ; modulo, zero remainder
 W "C-S01-0062: ",8#2,"|",100#10,"|",0#5,!
 Q

CS00063 ; id: C-S01-0063 origin: hand stratum: S1
 ; string concatenation
 W "C-S01-0063: ","ab"_"cd","|",1_2,"|",""_"x"_"",!
 Q

CS00064 ; id: C-S01-0064 origin: hand stratum: S1
 ; concatenation, three operands
 W "C-S01-0064: ","a"_"b"_"c","|",1_""_2,"|","x"_""_"y",!
 Q

CS00065 ; id: C-S01-0065 origin: hand stratum: S1
 ; concatenation with numeric canonicalization
 W "C-S01-0065: ",007_1,"|",1.50_"","|",.5_"x",!
 Q

CS00066 ; id: C-S01-0066 origin: hand stratum: S1
 ; concatenation with negative numbers
 W "C-S01-0066: ",(-2)_"y","|",0_"z","|",(-.5)_"w",!
 Q

CS00067 ; id: C-S01-0067 origin: hand stratum: S1
 ; unary minus
 W "C-S01-0067: ",-0,"|",-(3),"|",-"5",!
 Q

CS00068 ; id: C-S01-0068 origin: hand stratum: S1
 ; unary plus, numeric coercion of strings
 W "C-S01-0068: ",+"abc","|",+"12","|",+.5,!
 Q

CS00069 ; id: C-S01-0069 origin: hand stratum: S1
 ; logical not with numeric truth
 W "C-S01-0069: ",'1,"|",'0,"|",'5,!
 Q

CS00070 ; id: C-S01-0070 origin: hand stratum: S1
 ; logical not with string truth values, via variables
 S A="a",B="",C="0abc"
 W "C-S01-0070: ",'A,"|",'B,"|",'C,!
 Q

CS00071 ; id: C-S01-0071 origin: hand stratum: S1
 ; logical and
 W "C-S01-0071: ",1&1,"|",1&0,"|",0&5,!
 Q

CS00072 ; id: C-S01-0072 origin: hand stratum: S1
 ; logical and with relational operands
 W "C-S01-0072: ",(2<3)&(4<5),"|",(2=3)&1,"|",1&(5=5),!
 Q

CS00073 ; id: C-S01-0073 origin: hand stratum: S1
 ; logical or
 W "C-S01-0073: ",0!0,"|",1!0,"|",0!7,!
 Q

CS00074 ; id: C-S01-0074 origin: hand stratum: S1
 ; logical or with relational operands
 W "C-S01-0074: ",(3>4)!(5>4),"|",(1=1)!0,"|",0!(2=3),!
 Q

CS00075 ; id: C-S01-0075 origin: hand stratum: S1
 ; equality, numeric
 W "C-S01-0075: ",1=1,"|",2=3,"|",0=0,!
 Q

CS00076 ; id: C-S01-0076 origin: hand stratum: S1
 ; equality with numeric coercion
 W "C-S01-0076: ",1="1","|","01"=1,"|","1.0"=1,!
 Q

CS00077 ; id: C-S01-0077 origin: hand stratum: S1
 ; equality with non-numeric strings
 W "C-S01-0077: ","abc"=0,"|",""=0,"|"," "=" ",!
 Q

CS00078 ; id: C-S01-0078 origin: hand stratum: S1
 ; equality, strings are case-sensitive
 W "C-S01-0078: ","a"="a","|","a"="A","|",""="",!
 Q

CS00079 ; id: C-S01-0079 origin: hand stratum: S1
 ; follows operator, strings
 W "C-S01-0079: ","b"]"a","|","a"]"b","|","a"]"a",!
 Q

CS00080 ; id: C-S01-0080 origin: hand stratum: S1
 ; follows operator, empty string boundary
 S A="a",E="",P="|" W "C-S01-0080: ",A]E,"|",P]A,"|",P]E,!
 Q

CS00081 ; id: C-S01-0081 origin: hand stratum: S1
 ; follows operator, digit vs letter ordering
 W "C-S01-0081: ","a"]"9","|","A"]"a","|","Z"]"A",!
 Q

CS00082 ; id: C-S01-0082 origin: hand stratum: S1
 ; follows vs numeric compare on same literals
 W "C-S01-0082: ",10]9,"|","10"]"9","|","9"]"10",!
 Q

CS00083 ; id: C-S01-0083 origin: hand stratum: S1
 ; pattern match, literal patterns
 W "C-S01-0083: ","abc"?"abc","|","abc"?"abd","|",""?0E,!
 Q

CS00084 ; id: C-S01-0084 origin: hand stratum: S1
 ; pattern match, .E and .N classes
 W "C-S01-0084: ","abc"?.E,"|","123"?.N,"|","a1"?.N,!
 Q

CS00085 ; id: C-S01-0085 origin: hand stratum: S1
 ; pattern match, .E with zero repetitions
 W "C-S01-0085: ",""?.E,"|","x"?0E,"|",""?0E,!
 Q

CS00086 ; id: C-S01-0086 origin: hand stratum: S1
 ; pattern match, exact counts
 W "C-S01-0086: ","123"?3N,"|","12"?3N,"|","12345"?3N,!
 Q

CS00087 ; id: C-S01-0087 origin: hand stratum: S1
 ; pattern match, literal count prefix
 W "C-S01-0087: ","123"?1"23","|","23"?1"23","|","123"?2"23",!
 Q

CS00088 ; id: C-S01-0088 origin: hand stratum: S1
 ; pattern match, alternation
 W "C-S01-0088: ","ab"?1(1"ab",1"cd"),"|","cd"?1(1"ab",1"cd"),"|","ef"?1(1"ab",1"cd"),!
 Q

CS00089 ; id: C-S01-0089 origin: hand stratum: S1
 ; pattern match, five-element alternation
 W "C-S01-0089: ","5"?1(1"1",1"2",1"3",1"4",1"5"),"|","6"?1(1"1",1"2",1"3",1"4",1"5"),!
 Q

CS00090 ; id: C-S01-0090 origin: hand stratum: S1
 ; pattern match, mixed literal and class anchors
 W "C-S01-0090: ","a1b"?"a"1N1E,"|","x.y"?1E1"."1E,"|","a1b"?"b"1N1E,!
 Q

CS00091 ; id: C-S01-0091 origin: hand stratum: S1
 ; pattern match, character classes U and L
 W "C-S01-0091: ","ABC"?3U,"|","abc"?3L,"|","aB"?1L1U,!
 Q

CS00092 ; id: C-S01-0092 origin: hand stratum: S1
 ; pattern match, A and P classes
 W "C-S01-0092: ","ab"?2A,"|","a1"?2A,"|",".! "?3P,!
 Q

CS00093 ; id: C-S01-0093 origin: hand stratum: S1
 ; negated pattern match
 W "C-S01-0093: ","abc"'?.N,"|","123"'?.N,"|","abc"'?.E,!
 Q

CS00094 ; id: C-S01-0094 origin: hand stratum: S1
 ; pattern match, greedy alternation with classes
 W "C-S01-0094: ","ab1"?1A1E1N,"|","1a"?1(1N1A,1A1N),"|","zz"?2(1A),!
 Q

CS00095 ; id: C-S01-0095 origin: hand stratum: S1
 ; precedence: multiplication before addition
 W "C-S01-0095: ",2+3*4,"|",(2+3)*4,"|",2*3+4,!
 Q

CS00096 ; id: C-S01-0096 origin: hand stratum: S1
 ; precedence: backslash and hash with multiplication
 W "C-S01-0096: ",2*3\4,"|",7#3*2,"|",2+7#3,!
 Q

CS00097 ; id: C-S01-0097 origin: hand stratum: S1
 ; precedence: left association of same-rank operators
 W "C-S01-0097: ",10-4-3,"|",10-4+3,"|",100\7\2,!
 Q

CS00098 ; id: C-S01-0098 origin: hand stratum: S1
 ; precedence: concatenation binds tighter than comparison
 W "C-S01-0098: ","a"_"b"="ab","|",1_2="12","|","a"_1="a1",!
 Q

CS00099 ; id: C-S01-0099 origin: hand stratum: S1
 ; precedence: and binds tighter than or
 W "C-S01-0099: ",1!0&0,"|",(1!0)&0,"|",1&(1!0),!
 Q

CS00100 ; id: C-S01-0100 origin: hand stratum: S1
 ; precedence: not applied before comparison
 S X=(1=1)
 W "C-S01-0100: ",'1=1,"|",'X,"|",'0=1,!
 Q

CS00101 ; id: C-S01-0101 origin: hand stratum: S1
 ; canonical numeric output forms
 W "C-S01-0101: ",007,"|",7.0,"|",.500,!
 Q

CS00102 ; id: C-S01-0102 origin: hand stratum: S1
 ; canonical numeric output, negative zero
 W "C-S01-0102: ",-0,"|",(-.0),"|",0.0,!
 Q

CS00103 ; id: C-S01-0103 origin: hand stratum: S1
 ; strings are not canonicalized on output
 W "C-S01-0103: ","007","|","1.50","|",".500",!
 Q

CS00104 ; id: C-S01-0104 origin: hand stratum: S1
 ; numeric strings canonicalize through arithmetic
 W "C-S01-0104: ","007"+0,"|","1.50"*1,"|",".500"+0,!
 Q

CS00105 ; id: C-S01-0105 origin: hand stratum: S1
 ; empty string coerces to zero numerically
 W "C-S01-0105: ",""+1,"|",""*3,"|",""\1,!
 Q

CS00106 ; id: C-S01-0106 origin: hand stratum: S1
 ; space string coerces to zero numerically
 W "C-S01-0106: "," "+1,"|","a"+1,"|","1a"+1,!
 Q

CS00107 ; id: C-S01-0107 origin: hand stratum: S1
 ; leading-numeric string coercion forms
 W "C-S01-0107: ","12abc"+0,"|","12.5xyz"*2,"|","-3abc"#2,!
 Q

CS00108 ; id: C-S01-0108 origin: hand stratum: S1
 ; relational comparisons produce 0 or 1
 W "C-S01-0108: ",3>2,"|",2>3,"|",(1=1)+(2=2),!
 Q

CS00109 ; id: C-S01-0109 origin: hand stratum: S1
 ; chained arithmetic with parentheses nesting
 W "C-S01-0109: ",1+2*3-4/2,"|",((1+2)*3),"|",(1+(2*3)),!
 Q

CS00110 ; id: C-S01-0110 origin: hand stratum: S1
 ; unary operators inside expressions
 W "C-S01-0110: ",-2+3,"|",-(2+3),"|",2*(-3),!
 Q

CS00111 ; id: C-S01-0111 origin: hand stratum: S1
 ; comparison of arithmetic results
 W "C-S01-0111: ",(1+1)=2,"|",(2*3)]5,"|",(7\2)=3,!
 Q

CS00112 ; id: C-S01-0112 origin: hand stratum: S1
 ; string equality of concatenated results
 W "C-S01-0112: ",("1"_"2")="12","|",(""_"x")="x","|",(1_"")="1",!
 Q

CS00113 ; id: C-S01-0113 origin: hand stratum: S1
 ; logical operations on comparison results
 S X=(1=2)
 W "C-S01-0113: ",(1=1)&(2=2),"|",(1=2)!(3=3),"|",'X,!
 Q

CS00114 ; id: C-S01-0114 origin: hand stratum: S1
 ; string vs numeric equality distinction
 W "C-S01-0114: ","7"=7,"|","07"=7,"|","7.0"=7,!
 Q

CS00115 ; id: C-S01-0115 origin: hand stratum: S1
 ; logical not of string truth values, via variables
 S A="abc",B=" ",C=""
 W "C-S01-0115: ",'A,"|",'C,"|",'B,!
 Q

CS00116 ; id: C-S01-0116 origin: hand stratum: S1
 ; large integer arithmetic, exact products
 W "C-S01-0116: ",12345*6789,"|",99999+1,"|",100000*100000,!
 Q

CS00117 ; id: C-S01-0117 origin: hand stratum: S1
 ; dyadic fractions stay exact
 W "C-S01-0117: ",.25+.25,"|",.5*.5,"|",.75-.5,!
 Q

CS00118 ; id: C-S01-0118 origin: hand stratum: S1
 ; integer divide then modulo relationship
 W "C-S01-0118: ",17\5,"|",17#5,"|",(17\5)*5+(17#5),!
 Q

CS00119 ; id: C-S01-0119 origin: hand stratum: S1
 ; negative operand divide and modulo
 W "C-S01-0119: ",(-17)\5,"|",(-17)#5,"|",17\(-5),!
 Q

CS00120 ; id: C-S01-0120 origin: hand stratum: S1
 ; division results are exact for dyadic cases
 W "C-S01-0120: ",1/8,"|",3/4,"|",(-5)/8,!
 Q

CS00121 ; id: C-S01-0121 origin: hand stratum: S1
 ; follows with multi-character strings, prefix cases
 W "C-S01-0121: ","ab"]"aa","|","aa"]"ab","|","abc"]"abd",!
 Q

CS00122 ; id: C-S01-0122 origin: hand stratum: S1
 ; follows on strings of different lengths
 W "C-S01-0122: ","ab"]"a","|","a"]"ab","|","ab"]"ab ",!
 Q

CS00123 ; id: C-S01-0123 origin: hand stratum: S1
 ; equality on strings differing only by trailing space
 W "C-S01-0123: ","a"="a ","|","a "="a","|","a "="a ",!
 Q

CS00124 ; id: C-S01-0124 origin: hand stratum: S1
 ; pattern with repeated class counts
 W "C-S01-0124: ","aabb"?2A2A,"|","aaaa"?2(2A),"|","ab"?1A1A,!
 Q

CS00125 ; id: C-S01-0125 origin: hand stratum: S1
 ; pattern match on empty alternatives list boundary
 W "C-S01-0125: ",""?1(1"ab"),"|","a"?1(1"ab"),"|","ab"?2(1"a",1"b"),!
 Q

CS00126 ; id: C-S01-0126 origin: hand stratum: S1
 ; pattern with punctuation class
 W "C-S01-0126: ","!?."?3P,"|","a!"?1A1P,"|","..."?3P,!
 Q

CS00127 ; id: C-S01-0127 origin: hand stratum: S1
 ; pattern negation with counts
 W "C-S01-0127: ","123"'?3N,"|","12a"'?3N,"|","12a"?2N1A,!
 Q

CS00128 ; id: C-S01-0128 origin: hand stratum: S1
 ; concatenate then follow
 W "C-S01-0128: ",("a"_"b")]"ab","|",("b"_"a")]"ab","|",("9"_"9")]"9z",!
 Q

CS00129 ; id: C-S01-0129 origin: hand stratum: S1
 ; arithmetic then concatenate
 W "C-S01-0129: ",(2+3)_"x","|",2+3_"x","|",(""_(1+1))_"",!
 Q

CS00130 ; id: C-S01-0130 origin: hand stratum: S1
 ; comparison binds looser than concatenation
 W "C-S01-0130: ","x"_1="x1","|","x"_1]"x0","|","x"_"1"="x1",!
 Q

CS00131 ; id: C-S01-0131 origin: hand stratum: S1
 ; not-or-and precedence chain
 W "C-S01-0131: ",'0!1&1,"|",'1&0!1,"|",'0&'0,!
 Q

CS00132 ; id: C-S01-0132 origin: hand stratum: S1
 ; double negation via variables
 S X=1,A="a"
 S Y='X,Z='Y,B='A,C='B
 W "C-S01-0132: ",Y,"|",Z,"|",B,"|",C,!
 Q

CS00133 ; id: C-S01-0133 origin: hand stratum: S1
 ; unary plus on results
 W "C-S01-0133: ",+(1=1),"|",+"abc","|",+("12abc"),!
 Q

CS00134 ; id: C-S01-0134 origin: hand stratum: S1
 ; unary minus on string operands
 W "C-S01-0134: ",-"12","|",-"abc","|",-"1.5",!
 Q

CS00135 ; id: C-S01-0135 origin: hand stratum: S1
 ; parenthesized negative results in comparisons
 W "C-S01-0135: ",(-1)<0,"|",(-1)=-1,"|",(0-1)](-2),!
 Q

CS00136 ; id: C-S01-0136 origin: hand stratum: S1
 ; mixed equality of numeric strings of differing scale
 W "C-S01-0136: ",".5"=.5,"|","0.5"=.5,"|",".500"=.5,!
 Q

CS00137 ; id: C-S01-0137 origin: hand stratum: S1
 ; subtraction and concatenation precedence
 W "C-S01-0137: ",5-3_"x","|",5_(3-3),"|",(5-3)_("x"_"y"),!
 Q

CS00138 ; id: C-S01-0138 origin: hand stratum: S1
 ; modulo and concatenation precedence
 W "C-S01-0138: ",7#3_"m","|",(7#3)_("m"_"n"),"|",7#(3_"x"),!
 Q

CS00139 ; id: C-S01-0139 origin: hand stratum: S1
 ; logical results as arithmetic operands
 W "C-S01-0139: ",(3>2)+(2>3),"|",(1=1)*5,"|",(0!1)+1,!
 Q

CS00140 ; id: C-S01-0140 origin: hand stratum: S1
 ; string literal containing operator characters
 W "C-S01-0140: ","a+b=c&d!e","|","2\2#2","|","x""y",!
 Q

CS00141 ; id: C-S01-0141 origin: hand stratum: S1
 ; escaped quotes inside string literals
 W "C-S01-0141: ","he said ""hi""","|","""","|","a""b""c",!
 Q

CS00142 ; id: C-S01-0142 origin: hand stratum: S1
 ; local variables in value expressions
 S X=3,Y=4 W "C-S01-0142: ",X+Y,"|",X*Y,"|",X_"-"_Y,!
 Q

CS00143 ; id: C-S01-0143 origin: hand stratum: S1
 ; local variable holding strings, coercion reuse
 S A="12",B="abc" W "C-S01-0143: ",A+0,"|",B+0,"|",A_B,!
 Q

CS00144 ; id: C-S01-0144 origin: hand stratum: S1
 ; local variables compared after reassignment
 S X=1 S X=X+1 S X=X*10 W "C-S01-0144: ",X,"|",X=20,"|",X]"19",!
 Q

CS00145 ; id: C-S01-0145 origin: hand stratum: S1
 ; kill then reuse a local
 S X=5 K X S X="x" W "C-S01-0145: ",X,"|",X="x","|",X+0,!
 Q

CS00146 ; id: C-S01-0146 origin: hand stratum: S1
 ; multiple set on one line with expressions
 S X=2+2,Y=X*3,Z=Y-1 W "C-S01-0146: ",X,"|",Y,"|",Z,!
 Q

CS00147 ; id: C-S01-0147 origin: hand stratum: S1
 ; plain if on comparisons
 I 2>1 W "C-S01-0147: T" I 1=2 W "BAD"
 W "|",1=1,!
 Q

CS00148 ; id: C-S01-0148 origin: hand stratum: S1
 ; write with exclamation newlines in sequence
 W "C-S01-0148: a",!,"b",!,"c",!
 Q

CS00149 ; id: C-S01-0149 origin: hand stratum: S1
 ; write ! produces newline, empty write outputs nothing
 W "C-S01-0149: ",!
 W "",!
 W "end",!
 Q

CS00150 ; id: C-S01-0150 origin: hand stratum: S1
 ; combined operator survey, one value per operator
 W "C-S01-0150: ",2+2,"|",5-1,"|",2*3,"|",9/3,"|",9\2,"|",9#2,"|","a"_"b","|",1=1,"|","b"]"a","|","x"?.E,"|",1&1,"|",0!1,"|",'0,"|",-3,!
 Q
