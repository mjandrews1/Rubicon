CS00151 ; id: C-S02-0151 origin: hand stratum: S2
 ; ASCII basic code points
 W "C-S02-0151: ",$A("A"),"|",$A("A",1),"|",$A("a"),!
 Q

CS00152 ; id: C-S02-0152 origin: hand stratum: S2
 ; ASCII with position
 W "C-S02-0152: ",$A("AB"),"|",$A("AB",2),"|",$A("BA",1),!
 Q

CS00153 ; id: C-S02-0153 origin: hand stratum: S2
 ; ASCII digit and punctuation chars
 W "C-S02-0153: ",$A("0"),"|",$A("9"),"|",$A("~"),!
 Q

CS00154 ; id: C-S02-0154 origin: hand stratum: S2
 ; ASCII empty string and out of range
 W "C-S02-0154: ",$A(""),"|",$A("",1),"|",$A("",99),!
 Q

CS00155 ; id: C-S02-0155 origin: hand stratum: S2
 ; ASCII position past end
 W "C-S02-0155: ",$A("abc",4),"|",$A("abc",99),"|",$A("abc",3),!
 Q

CS00156 ; id: C-S02-0156 origin: hand stratum: S2
 ; ASCII space characters
 W "C-S02-0156: ",$A(" "),"|",$A("  "),"|",$A(" ",2),!
 Q

CS00157 ; id: C-S02-0157 origin: hand stratum: S2
 ; CHAR basic codes
 W "C-S02-0157: ",$C(65),"|",$C(97),"|",$C(48),!
 Q

CS00158 ; id: C-S02-0158 origin: hand stratum: S2
 ; CHAR multi-code output
 W "C-S02-0158: ",$C(65,66,67),"|",$C(88,89),"|",$C(32),!
 Q

CS00159 ; id: C-S02-0159 origin: hand stratum: S2
 ; CHAR from ASCII round trip
 W "C-S02-0159: ",$C($A("Z")),"|",$C($A("z",1)),"|",$C($A("5")),!
 Q

CS00160 ; id: C-S02-0160 origin: hand stratum: S2
 ; ASCII of CHAR output
 W "C-S02-0160: ",$A($C(97,98)),"|",$A($C(97,98),2),"|",$C($A("B")),!
 Q

CS00161 ; id: C-S02-0161 origin: hand stratum: S2
 ; ASCII CHAR nested round trip
 W "C-S02-0161: ",$A($C(65,97)),"|",$A($C(65,97),2),"|",$C($A($C(65))),!
 Q

CS00162 ; id: C-S02-0162 origin: hand stratum: S2
 ; ASCII arithmetic differences
 W "C-S02-0162: ",$A("a")-$A("A"),"|",$A("b")-$A("a"),"|",$A("B")-$A("A"),!
 Q

CS00163 ; id: C-S02-0163 origin: hand stratum: S2
 ; ASCII of high punctuation
 W "C-S02-0163: ",$A($C(126)),"|",$A($C(126,125),2),"|",$C(125,126),!
 Q

CS00164 ; id: C-S02-0164 origin: hand stratum: S2
 ; CHAR from computed codes
 W "C-S02-0164: ",$C($A("a",1)+1),"|",$C($A("z")-1),"|",$C($A("A")+2),!
 Q

CS00165 ; id: C-S02-0165 origin: hand stratum: S2
 ; ASCII with concatenation
 W "C-S02-0165: ",$A("a"_"b"),"|",$A("a"_"b",2),"|",$A("ab"_""),!
 Q

CS00166 ; id: C-S02-0166 origin: hand stratum: S2
 ; ASCII and EXTRACT interplay
 W "C-S02-0166: ",$A($E("xy",2)),"|",$A($E("x")),"|",$C($A($E("abc",2,2))),!
 Q

CS00167 ; id: C-S02-0167 origin: hand stratum: S2
 ; LENGTH of CHAR output
 W "C-S02-0167: ",$L($C(65,66)),"|",$A($C(65,66,67),3),"|",$L($C(97)),!
 Q

CS00168 ; id: C-S02-0168 origin: hand stratum: S2
 ; ASCII numeric coercion
 W "C-S02-0168: ",$A("abc")+0,"|",($A("abc")+$A("A")),"|",$A("abc")*1,!
 Q

CS00169 ; id: C-S02-0169 origin: hand stratum: S2
 ; CHAR concatenation
 W "C-S02-0169: ",$C(65)_$C(66),"|",$C(65)_"x","|",$A($C(65)_$C(66)),!
 Q

CS00170 ; id: C-S02-0170 origin: hand stratum: S2
 ; ASCII of delimiters
 W "C-S02-0170: ",$A("?"),"|",$A("^"),"|",$A("|"),!
 Q

CS00171 ; id: C-S02-0171 origin: hand stratum: S2
 ; ASCII repeated characters
 W "C-S02-0171: ",$A("aa"),"|",$A("aa",1),"|",$A("aa",2),!
 Q

CS00172 ; id: C-S02-0172 origin: hand stratum: S2
 ; CHAR of delimiter codes
 W "C-S02-0172: ",$C($A("|")),"|",$C($A("^")),"|",$C($A("_")),!
 Q

CS00173 ; id: C-S02-0173 origin: hand stratum: S2
 ; ASCII magnitude comparisons
 W "C-S02-0173: ",$A("z")>$A("a"),"|",$A("Z")<$A("a"),"|",$A("0")<$A("A"),!
 Q

CS00174 ; id: C-S02-0174 origin: hand stratum: S2
 ; ASCII CHAR equality
 W "C-S02-0174: ",$A("x")=$A("x"),"|",$A("x")=$A("y"),"|",$C(65)=$C(65),!
 Q

CS00175 ; id: C-S02-0175 origin: hand stratum: S2
 ; ASCII CHAR mixed chain
 W "C-S02-0175: ",$A($C(65)),"|",$C($A($C(97,98),2)),"|",$L($C(65,66,67,68)),!
 Q

CS00176 ; id: C-S02-0176 origin: hand stratum: S2
 ; EXTRACT whole strings
 W "C-S02-0176: ",$E("abcdef"),"|",$E("abc"),"|",$E(""),!
 Q

CS00177 ; id: C-S02-0177 origin: hand stratum: S2
 ; EXTRACT from position
 W "C-S02-0177: ",$E("abcdef",3),"|",$E("abcdef",1),"|",$E("abcdef",6),!
 Q

CS00178 ; id: C-S02-0178 origin: hand stratum: S2
 ; EXTRACT past end
 W "C-S02-0178: ",$E("abcdef",7),"|",$E("abcdef",99),"|",$E("",5),!
 Q

CS00179 ; id: C-S02-0179 origin: hand stratum: S2
 ; EXTRACT ranges
 W "C-S02-0179: ",$E("abcdef",2,4),"|",$E("abcdef",1,1),"|",$E("abcdef",5,6),!
 Q

CS00180 ; id: C-S02-0180 origin: hand stratum: S2
 ; EXTRACT open-ended ranges
 W "C-S02-0180: ",$E("abcdef",2,99),"|",$E("abc",1,3),"|",$E("abc",3,3),!
 Q

CS00181 ; id: C-S02-0181 origin: hand stratum: S2
 ; EXTRACT reversed ranges
 W "C-S02-0181: ",$E("abc",3,2),"|",$E("abc",2,1),"|",$E("abc",3,1),!
 Q

CS00182 ; id: C-S02-0182 origin: hand stratum: S2
 ; EXTRACT concatenation forms
 W "C-S02-0182: ",$E("abc",2)_$E("abc",3),"|",$E("a"_"b",2),"|",$E($E("abc"),1),!
 Q

CS00183 ; id: C-S02-0183 origin: hand stratum: S2
 ; EXTRACT of CHAR output
 W "C-S02-0183: ",$E($C(97,98,99),2),"|",$E($C(97,98,99)),"|",$A($E($C(97,98,99),1)),!
 Q

CS00184 ; id: C-S02-0184 origin: hand stratum: S2
 ; EXTRACT from phrases
 W "C-S02-0184: ",$E("hello world",7),"|",$E("hello world",1,5),"|",$E("hello world",7,11),!
 Q

CS00185 ; id: C-S02-0185 origin: hand stratum: S2
 ; EXTRACT single delimiters
 W "C-S02-0185: ",$E("a|b|c",1,1),"|",$E("a|b|c",3,3),"|",$E("a|b|c",5,5),!
 Q

CS00186 ; id: C-S02-0186 origin: hand stratum: S2
 ; EXTRACT and LENGTH
 W "C-S02-0186: ",$L($E("abcdef",2,4)),"|",$E("abcdef",2,4)_$E("abcdef",5),"|",$A($E("abcdef",1)),!
 Q

CS00187 ; id: C-S02-0187 origin: hand stratum: S2
 ; EXTRACT with spaces
 W "C-S02-0187: ",$E(" x ",2),"|",$E(" x ",1,1),"|",$E(" x ",3),!
 Q

CS00188 ; id: C-S02-0188 origin: hand stratum: S2
 ; EXTRACT digit strings
 W "C-S02-0188: ",$E("0123",2,3),"|",$A($E("0123",2,2)),"|",$E("0123",1)+0,!
 Q

CS00189 ; id: C-S02-0189 origin: hand stratum: S2
 ; EXTRACT single characters
 W "C-S02-0189: ",$E("abcdef",2,2),"|",$E("abcdef",3,3),"|",$E("abcdef",4,4),!
 Q

CS00190 ; id: C-S02-0190 origin: hand stratum: S2
 ; EXTRACT string halves
 W "C-S02-0190: ",$E("abcdefgh",1,4)_$E("abcdefgh",5,8),"|",$L($E("abcdefgh",1,4)),"|",$E("abcdefgh",5,8),!
 Q

CS00191 ; id: C-S02-0191 origin: hand stratum: S2
 ; EXTRACT computed positions
 W "C-S02-0191: ",$E("abcd",$L("ab")),"|",$E("abcd",$L("abc"),4),"|",$E("abcd",2,$L("abcd")),!
 Q

CS00192 ; id: C-S02-0192 origin: hand stratum: S2
 ; EXTRACT repeated substrings
 W "C-S02-0192: ",$E("aaa",1,2),"|",$E("aaa",2,3),"|",$E("aaa",1,3),!
 Q

CS00193 ; id: C-S02-0193 origin: hand stratum: S2
 ; EXTRACT mixed case
 W "C-S02-0193: ",$E("MiXeD",1),"|",$E("MiXeD",2),"|",$E("MiXeD",5),!
 Q

CS00194 ; id: C-S02-0194 origin: hand stratum: S2
 ; EXTRACT caret-delimited
 W "C-S02-0194: ",$E("^a^",2),"|",$E("^a^",1,1),"|",$E("^a^",3,3),!
 Q

CS00195 ; id: C-S02-0195 origin: hand stratum: S2
 ; EXTRACT alphanumerics
 W "C-S02-0195: ",$E("test123",5),"|",$E("test123",5,7),"|",$E("test123",1,4),!
 Q

CS00196 ; id: C-S02-0196 origin: hand stratum: S2
 ; EXTRACT with LENGTH bounds
 W "C-S02-0196: ",$E("abc",1,$L("abc")),"|",$E("abc",$L("abc")),"|",$E("abc",$L("abc")-1),!
 Q

CS00197 ; id: C-S02-0197 origin: hand stratum: S2
 ; EXTRACT case boundaries
 W "C-S02-0197: ",$E("ABCdef",1,3),"|",$E("ABCdef",4),"|",$A($E("ABCdef",1)),!
 Q

CS00198 ; id: C-S02-0198 origin: hand stratum: S2
 ; EXTRACT of spaces
 W "C-S02-0198: ",$E("  ",1),"|",$E("  "),"|",$L($E("  ")),!
 Q

CS00199 ; id: C-S02-0199 origin: hand stratum: S2
 ; EXTRACT equality checks
 W "C-S02-0199: ",$E("ab")="ab","|",$E("ab",1)="a","|",$E("ab",2)="b",!
 Q

CS00200 ; id: C-S02-0200 origin: hand stratum: S2
 ; EXTRACT chained slices
 W "C-S02-0200: ",$E($E("abcdef",2,5),2),"|",$E($E("abcdef",2,5),1,1),"|",$A($E($E("abcdef",2,5),3)),!
 Q

CS00201 ; id: C-S02-0201 origin: hand stratum: S2
 ; LENGTH of strings
 W "C-S02-0201: ",$L("abc"),"|",$L(""),"|",$L("a"),!
 Q

CS00202 ; id: C-S02-0202 origin: hand stratum: S2
 ; LENGTH of phrases
 W "C-S02-0202: ",$L("hello"),"|",$L("hello world"),"|",$L(" "),!
 Q

CS00203 ; id: C-S02-0203 origin: hand stratum: S2
 ; LENGTH delimited caret
 W "C-S02-0203: ",$L("a^b^c","^"),"|",$L("^^","^"),"|",$L("","^"),!
 Q

CS00204 ; id: C-S02-0204 origin: hand stratum: S2
 ; LENGTH caret edges
 W "C-S02-0204: ",$L("^a^","^"),"|",$L("a^","^"),"|",$L("^a","^"),!
 Q

CS00205 ; id: C-S02-0205 origin: hand stratum: S2
 ; LENGTH pipe-delimited
 W "C-S02-0205: ",$L("a||b","|"),"|",$L("|","|"),"|",$L("|||","|"),!
 Q

CS00206 ; id: C-S02-0206 origin: hand stratum: S2
 ; LENGTH multi-char delimiter
 W "C-S02-0206: ",$L("abc","abc"),"|",$L("x","x"),"|",$L("abcabc","abc"),!
 Q

CS00207 ; id: C-S02-0207 origin: hand stratum: S2
 ; FIND repeated targets
 W "C-S02-0207: ",$F("abcabc","b"),"|",$F("abcabc","b",3),"|",$F("abcabc","b",5),!
 Q

CS00208 ; id: C-S02-0208 origin: hand stratum: S2
 ; FIND absent and empty
 W "C-S02-0208: ",$F("abc","z"),"|",$F("","a"),"|",$F("a","a"),!
 Q

CS00209 ; id: C-S02-0209 origin: hand stratum: S2
 ; FIND whole and prefix
 W "C-S02-0209: ",$F("abc","abc"),"|",$F("abc","ab"),"|",$F("abc","c"),!
 Q

CS00210 ; id: C-S02-0210 origin: hand stratum: S2
 ; FIND position restarts
 W "C-S02-0210: ",$F("abcabc","c"),"|",$F("abcabc","c",4),"|",$F("abcabc","ca"),!
 Q

CS00211 ; id: C-S02-0211 origin: hand stratum: S2
 ; FIND in banana
 W "C-S02-0211: ",$F("banana","na"),"|",$F("banana","na",3),"|",$F("banana","na",5),!
 Q

CS00212 ; id: C-S02-0212 origin: hand stratum: S2
 ; FIND caret-delimited
 W "C-S02-0212: ",$F("a^b^c","^"),"|",$F("a^b^c","^",3),"|",$F("a^b^c","^",5),!
 Q

CS00213 ; id: C-S02-0213 origin: hand stratum: S2
 ; FIND from beyond first
 W "C-S02-0213: ",$F("abc","a",2),"|",$F("abc","a",1),"|",$F("abc","b",2),!
 Q

CS00214 ; id: C-S02-0214 origin: hand stratum: S2
 ; FIND double letters
 W "C-S02-0214: ",$F("hello","l"),"|",$F("hello","l",4),"|",$F("hello","lo"),!
 Q

CS00215 ; id: C-S02-0215 origin: hand stratum: S2
 ; FIND vs LENGTH
 W "C-S02-0215: ",$F("abc","c")>$L("abc"),"|",$F("abc","c"),"|",$L("abc"),!
 Q

CS00216 ; id: C-S02-0216 origin: hand stratum: S2
 ; FIND LENGTH with concat
 W "C-S02-0216: ",$L("abc"_"def"),"|",$F("abc"_"def","d"),"|",$L($E("abcde",2,4)),!
 Q

CS00217 ; id: C-S02-0217 origin: hand stratum: S2
 ; LENGTH of CHAR
 W "C-S02-0217: ",$L($C(65,66)),"|",$F($C(97,98,99),"b"),"|",$L($C(97)),!
 Q

CS00218 ; id: C-S02-0218 origin: hand stratum: S2
 ; FIND overlapping targets
 W "C-S02-0218: ",$F("aaaa","aa"),"|",$F("aaaa","aa",2),"|",$F("aaaa","aa",3),!
 Q

CS00219 ; id: C-S02-0219 origin: hand stratum: S2
 ; FIND trailing delimiters
 W "C-S02-0219: ",$L("x^","^"),"|",$L("^x","^"),"|",$F("x^y","^"),!
 Q

CS00220 ; id: C-S02-0220 origin: hand stratum: S2
 ; FIND in mississippi
 W "C-S02-0220: ",$F("mississippi","ss"),"|",$F("mississippi","ss",3),"|",$F("mississippi","i"),!
 Q

CS00221 ; id: C-S02-0221 origin: hand stratum: S2
 ; FIND space-delimited
 W "C-S02-0221: ",$L("a b c"," "),"|",$F("a b c"," "),"|",$F("a b c"," ",3),!
 Q

CS00222 ; id: C-S02-0222 origin: hand stratum: S2
 ; FIND digit substrings
 W "C-S02-0222: ",$L("12345"),"|",$F("12345","34"),"|",$F("12345","5"),!
 Q

CS00223 ; id: C-S02-0223 origin: hand stratum: S2
 ; LENGTH repeated pairs
 W "C-S02-0223: ",$L("aabbaa","aa"),"|",$F("aabbaa","bb"),"|",$F("aabbaa","aa",4),!
 Q

CS00224 ; id: C-S02-0224 origin: hand stratum: S2
 ; LENGTH of pieces
 W "C-S02-0224: ",$L($P("a^b^c","^",2)),"|",$F("abc","bc"),"|",$L("Ab"),!
 Q

CS00225 ; id: C-S02-0225 origin: hand stratum: S2
 ; LENGTH boolean forms
 W "C-S02-0225: ",$L("")=0,"|",$L("a")=1,"|",$F("abc","d")=0,!
 Q

CS00226 ; id: C-S02-0226 origin: hand stratum: S2
 ; PIECE first and last
 S X="a^b^c"
 W "C-S02-0226: ",$P(X,"^"),"|",$P(X,"^",1),"|",$P(X,"^",3),!
 Q

CS00227 ; id: C-S02-0227 origin: hand stratum: S2
 ; PIECE middle and beyond
 S X="a^b^c"
 W "C-S02-0227: ",$P(X,"^",2),"|",$P(X,"^",4),"|",$P(X,"^",99),!
 Q

CS00228 ; id: C-S02-0228 origin: hand stratum: S2
 ; PIECE ranges
 W "C-S02-0228: ",$P("a^b^c^d","^",2,3),"|",$P("a^b^c^d","^",1,2),"|",$P("a^b^c^d","^",3,4),!
 Q

CS00229 ; id: C-S02-0229 origin: hand stratum: S2
 ; PIECE open ranges
 W "C-S02-0229: ",$P("a^b^c^d","^",2,99),"|",$P("a^b^c^d","^",1,99),"|",$P("a^b^c^d","^",4,4),!
 Q

CS00230 ; id: C-S02-0230 origin: hand stratum: S2
 ; PIECE empty pieces
 W "C-S02-0230: ",$P("^^^","^",2),"|",$P("^^^","^",1),"|",$P("^^^","^",3),!
 Q

CS00231 ; id: C-S02-0231 origin: hand stratum: S2
 ; PIECE empty strings
 W "C-S02-0231: ",$P("","^",1),"|",$P("^","^",2),"|",$P("^","^",1),!
 Q

CS00232 ; id: C-S02-0232 origin: hand stratum: S2
 ; PIECE pipe-delimited
 W "C-S02-0232: ",$P("a|b|c","|",2),"|",$P("a|b|c","|",1,2),"|",$P("a|b|c","|",3),!
 Q

CS00233 ; id: C-S02-0233 origin: hand stratum: S2
 ; PIECE single piece strings
 W "C-S02-0233: ",$P("one","^"),"|",$P("one","^",2),"|",$L($P("one","^")),!
 Q

CS00234 ; id: C-S02-0234 origin: hand stratum: S2
 ; PIECE ranges on variable
 S Y="x^y^z^w"
 W "C-S02-0234: ",$P(Y,"^",2,3),"|",$P(Y,"^",4),"|",$P(Y,"^",1,1),!
 Q

CS00235 ; id: C-S02-0235 origin: hand stratum: S2
 ; PIECE empty middle
 W "C-S02-0235: ",$P("a^^b","^",2),"|",$P("a^^b","^",3),"|",$L($P("a^^b","^",2)),!
 Q

CS00236 ; id: C-S02-0236 origin: hand stratum: S2
 ; PIECE multi-char delimiter
 W "C-S02-0236: ",$P("aXYbXYc","XY",2),"|",$P("aXYbXYc","XY",1),"|",$P("aXYbXYc","XY",3),!
 Q

CS00237 ; id: C-S02-0237 origin: hand stratum: S2
 ; PIECE whole-string delimiter
 W "C-S02-0237: ",$P("abc","abc",1),"|",$P("abcabc","abc",2),"|",$L($P("abcabc","abc")),!
 Q

CS00238 ; id: C-S02-0238 origin: hand stratum: S2
 ; PIECE nested
 W "C-S02-0238: ",$P($P("a^b^c^d","^",2,3),"^",1),"|",$P("a^b^c^d","^",2,3),"|",$E($P("a^b^c^d","^",2,3),1),!
 Q

CS00239 ; id: C-S02-0239 origin: hand stratum: S2
 ; PIECE and EXTRACT
 W "C-S02-0239: ",$E($P("hello^world","^",2),1,5),"|",$P("hello^world","^",2),"|",$P("hello^world","^",1),!
 Q

CS00240 ; id: C-S02-0240 origin: hand stratum: S2
 ; PIECE character inspection
 W "C-S02-0240: ",$A($P("A^B","^",2)),"|",$P("A^B","^",1)_$P("A^B","^",2),"|",$L($P("A^B","^",2)),!
 Q

CS00241 ; id: C-S02-0241 origin: hand stratum: S2
 ; PIECE numeric coercion
 W "C-S02-0241: ",$P("1^2^3","^",2)+0,"|",($P("1^2^3","^",1)+$P("1^2^3","^",3)),"|",$P("1^2^3","^",2),!
 Q

CS00242 ; id: C-S02-0242 origin: hand stratum: S2
 ; PIECE dot-delimited
 W "C-S02-0242: ",$P("a.b.c",".",2),"|",$P("file.txt",".",2),"|",$P("file.tar.gz",".",2,3),!
 Q

CS00243 ; id: C-S02-0243 origin: hand stratum: S2
 ; PIECE length survey
 W "C-S02-0243: ",$L($P("aa^bbbb^c","^",2)),"|",$P("aa^bbbb^c","^",2),"|",$P("aa^bbbb^c","^",3),!
 Q

CS00244 ; id: C-S02-0244 origin: hand stratum: S2
 ; PIECE all-empty pieces
 W "C-S02-0244: ",$P("^^","^",1),"|",$P("^^","^",2),"|",$P("^^","^",3),!
 Q

CS00245 ; id: C-S02-0245 origin: hand stratum: S2
 ; PIECE with spaces
 W "C-S02-0245: ",$P(" a ^ b ","^",2),"|",$P(" a ^ b ","^",1),"|",$L($P(" a ^ b ","^",1)),!
 Q

CS00246 ; id: C-S02-0246 origin: hand stratum: S2
 ; PIECE concatenation
 W "C-S02-0246: ",$P("a^b","^",2)_$P("c^d","^",1),"|",$P("a^b","^",1),"|",$P("q^r","^",2),!
 Q

CS00247 ; id: C-S02-0247 origin: hand stratum: S2
 ; PIECE of CHAR caret
 W "C-S02-0247: ",$P($C(97,94,98),"^",1),"|",$P($C(97,94,98),"^",2),"|",$C(94),!
 Q

CS00248 ; id: C-S02-0248 origin: hand stratum: S2
 ; PIECE wide ranges
 W "C-S02-0248: ",$P("a^b^c^d^e","^",2,4),"|",$P("a^b^c^d^e","^",2,2),"|",$P("a^b^c^d^e","^",5),!
 Q

CS00249 ; id: C-S02-0249 origin: hand stratum: S2
 ; PIECE equality checks
 W "C-S02-0249: ",$P("x","^",1)="x","|",$P("x","^",2)="","|",$L($P("x","^",2)),!
 Q

CS00250 ; id: C-S02-0250 origin: hand stratum: S2
 ; PIECE recombination
 W "C-S02-0250: ",$P("q1^q2^q3","^",2),"|",$P("q1^q2^q3","^",1,2)_$P("q1^q2^q3","^",3),"|",$P("q1^q2^q3","^",3),!
 Q

CS00251 ; id: C-S02-0251 origin: hand stratum: S2
 ; JUSTIFY fixed decimals
 W "C-S02-0251: ",$J(1.5,6,1),"|",$J(1.5,6,2),"|",$J(1.5,6),!
 Q

CS00252 ; id: C-S02-0252 origin: hand stratum: S2
 ; JUSTIFY negative numbers
 W "C-S02-0252: ",$J(-1.5,7,1),"|",$J(-1.5,7),"|",$J(1.5,7),!
 Q

CS00253 ; id: C-S02-0253 origin: hand stratum: S2
 ; JUSTIFY strings
 W "C-S02-0253: ",$J("ab",6),"|",$J("abc",8),"|",$J("ab",2),!
 Q

CS00254 ; id: C-S02-0254 origin: hand stratum: S2
 ; JUSTIFY rounding widths
 W "C-S02-0254: ",$J(123.456,10,2),"|",$J(123.456,4,0),"|",$J(123.456,8),!
 Q

CS00255 ; id: C-S02-0255 origin: hand stratum: S2
 ; JUSTIFY zero and fraction
 W "C-S02-0255: ",$J(0,4),"|",$J(0,4,1),"|",$J(.5,5,1),!
 Q

CS00256 ; id: C-S02-0256 origin: hand stratum: S2
 ; JUSTIFY exact widths
 W "C-S02-0256: ",$J(1,3),"|",$J(22,3),"|",$J(333,3),!
 Q

CS00257 ; id: C-S02-0257 origin: hand stratum: S2
 ; JUSTIFY rounding edge
 W "C-S02-0257: ",$J(9.99,5,1),"|",$J(9.99,5,2),"|",$J(9.99,4),!
 Q

CS00258 ; id: C-S02-0258 origin: hand stratum: S2
 ; JUSTIFY large numbers
 W "C-S02-0258: ",$J(1000000,9),"|",$J(1000000,9,1),"|",$L($J(1000000,9)),!
 Q

CS00259 ; id: C-S02-0259 origin: hand stratum: S2
 ; FNUMBER default format
 W "C-S02-0259: ",$FN(1.5,"",1),"|",$FN(1.5,""),"|",$FN(1.5,"",2),!
 Q

CS00260 ; id: C-S02-0260 origin: hand stratum: S2
 ; FNUMBER negative values
 W "C-S02-0260: ",$FN(-1.5,"",1),"|",$FN(-1.5,""),"|",$FN(1.5,"",0),!
 Q

CS00261 ; id: C-S02-0261 origin: hand stratum: S2
 ; FNUMBER T format
 W "C-S02-0261: ",$FN(1234.5,"T",2),"|",$FN(1234.5,"T"),"|",$FN(1234567.89,"T",2),!
 Q

CS00262 ; id: C-S02-0262 origin: hand stratum: S2
 ; FNUMBER P format
 W "C-S02-0262: ",$FN(1.5,"P",1),"|",$FN(-1.5,"P",1),"|",$FN(1.5,"P"),!
 Q

CS00263 ; id: C-S02-0263 origin: hand stratum: S2
 ; FNUMBER small fractions
 W "C-S02-0263: ",$FN(0.125,"",2),"|",$FN(0.125,"",3),"|",$FN(0.5,"",1),!
 Q

CS00264 ; id: C-S02-0264 origin: hand stratum: S2
 ; JUSTIFY of FNUMBER output
 W "C-S02-0264: ",$J($FN(1.5,""),8),"|",$J($FN(1.5,"",1),8),"|",$FN(1.5,""),!
 Q

CS00265 ; id: C-S02-0265 origin: hand stratum: S2
 ; FNUMBER integer forms
 W "C-S02-0265: ",$FN(100,"T",0),"|",$FN(100,""),"|",$FN(100,"P",0),!
 Q

CS00266 ; id: C-S02-0266 origin: hand stratum: S2
 ; JUSTIFY dyadic fractions
 W "C-S02-0266: ",$J(.25,6,2),"|",$J(-.25,6,2),"|",$J(.75,6,2),!
 Q

CS00267 ; id: C-S02-0267 origin: hand stratum: S2
 ; JUSTIFY integer rounding
 W "C-S02-0267: ",$J(2.5,5,0),"|",$J(3.5,5,0),"|",$J(0.05,5,1),!
 Q

CS00268 ; id: C-S02-0268 origin: hand stratum: S2
 ; FNUMBER signed fractions
 W "C-S02-0268: ",$FN(-0.5,"",1),"|",$FN(-0.5,"P",1),"|",$FN(0.5,"P",1),!
 Q

CS00269 ; id: C-S02-0269 origin: hand stratum: S2
 ; JUSTIFY precision survey
 W "C-S02-0269: ",$J(1.005,8,2),"|",$J(1.005,8,3),"|",$J(20,8,2),!
 Q

CS00270 ; id: C-S02-0270 origin: hand stratum: S2
 ; JUSTIFY output lengths
 W "C-S02-0270: ",$L($J(1.5,6,1)),"|",$L($J("ab",6)),"|",$L($J(123,6)),!
 Q

CS00271 ; id: C-S02-0271 origin: hand stratum: S2
 ; JUSTIFY of pieces
 W "C-S02-0271: ",$J($P("1^2","^",1),5),"|",$J($P("1^2","^",2)+0,5,1),"|",$P("1^2","^",2),!
 Q

CS00272 ; id: C-S02-0272 origin: hand stratum: S2
 ; FNUMBER decimal counts
 W "C-S02-0272: ",$FN(9.9,"",1),"|",$FN(9.9,"",2),"|",$FN(99.99,"",1),!
 Q

CS00273 ; id: C-S02-0273 origin: hand stratum: S2
 ; JUSTIFY narrow widths
 W "C-S02-0273: ",$J(1.5,1,1),"|",$J(12,1),"|",$J(1,1),!
 Q

CS00274 ; id: C-S02-0274 origin: hand stratum: S2
 ; FNUMBER T with zeros
 W "C-S02-0274: ",$FN(12345.678,"T",2),"|",$FN(12345.678,"T",0),"|",$FN(1234,"T"),!
 Q

CS00275 ; id: C-S02-0275 origin: hand stratum: S2
 ; JUSTIFY minimal widths
 W "C-S02-0275: ",$J(5,2),"|",$J(5,2,0),"|",$J(5,4,2),!
 Q

CS00276 ; id: C-S02-0276 origin: hand stratum: S2
 ; TRANSLATE removal
 W "C-S02-0276: ",$TR("abcabc","b"),"|",$TR("abc",""),"|",$TR("abc","x"),!
 Q

CS00277 ; id: C-S02-0277 origin: hand stratum: S2
 ; TRANSLATE substitution
 W "C-S02-0277: ",$TR("abc","b","x"),"|",$TR("abc","ab","xy"),"|",$TR("abc","ba","yx"),!
 Q

CS00278 ; id: C-S02-0278 origin: hand stratum: S2
 ; TRANSLATE marker removal
 W "C-S02-0278: ",$TR("aXbXc","X"),"|",$TR("aXbXc","X","-"),"|",$L($TR("aXbXc","X")),!
 Q

CS00279 ; id: C-S02-0279 origin: hand stratum: S2
 ; REVERSE basic
 W "C-S02-0279: ",$REVERSE("abc"),"|",$REVERSE("ab"),"|",$REVERSE("a"),!
 Q

CS00280 ; id: C-S02-0280 origin: hand stratum: S2
 ; REVERSE empty and space
 W "C-S02-0280: ",$REVERSE(""),"|",$L($REVERSE("")),"|",$REVERSE(" "),!
 Q

CS00281 ; id: C-S02-0281 origin: hand stratum: S2
 ; REVERSE double application
 W "C-S02-0281: ",$REVERSE($REVERSE("abcde")),"|",$REVERSE($REVERSE("")),"|",$REVERSE("abc"_"def"),!
 Q

CS00282 ; id: C-S02-0282 origin: hand stratum: S2
 ; TRANSLATE hello family
 W "C-S02-0282: ",$TR("hello","lo"),"|",$TR("hello","l","L"),"|",$TR("hello","el","ip"),!
 Q

CS00283 ; id: C-S02-0283 origin: hand stratum: S2
 ; REVERSE of TRANSLATE
 W "C-S02-0283: ",$REVERSE($TR("abc","b")),"|",$TR($REVERSE("abc"),"a"),"|",$REVERSE("a"),!
 Q

CS00284 ; id: C-S02-0284 origin: hand stratum: S2
 ; TRANSLATE repeated maps
 W "C-S02-0284: ",$TR("aaa","a","b"),"|",$TR("aaa","aa","bc"),"|",$TR("aa","a","bc"),!
 Q

CS00285 ; id: C-S02-0285 origin: hand stratum: S2
 ; TRANSLATE case mapping
 W "C-S02-0285: ",$TR("MiXeD","MiXeD","mixed"),"|",$A($TR("A","A","a")),"|",$TR("A","A","b"),!
 Q

CS00286 ; id: C-S02-0286 origin: hand stratum: S2
 ; TRANSLATE digit mapping
 W "C-S02-0286: ",$TR("12345","14","x"),"|",$TR("12345","12345","54321"),"|",$L($TR("12345","1")),!
 Q

CS00287 ; id: C-S02-0287 origin: hand stratum: S2
 ; REVERSE short strings
 W "C-S02-0287: ",$REVERSE("12"),"|",$REVERSE("1"),"|",$REVERSE("123"),!
 Q

CS00288 ; id: C-S02-0288 origin: hand stratum: S2
 ; TRANSLATE space handling
 W "C-S02-0288: ",$TR(" "," "),"|",$TR("a a"," ","_"),"|",$L($TR(" "," ")),!
 Q

CS00289 ; id: C-S02-0289 origin: hand stratum: S2
 ; TRANSLATE empty operands
 W "C-S02-0289: ",$TR("abc","abc"),"|",$TR("","a"),"|",$TR("","a","b"),!
 Q

CS00290 ; id: C-S02-0290 origin: hand stratum: S2
 ; TRANSLATE delimiter swap
 W "C-S02-0290: ",$TR("^a^","^","|"),"|",$REVERSE("^a^"),"|",$TR("a|b","|","^"),!
 Q

CS00291 ; id: C-S02-0291 origin: hand stratum: S2
 ; REVERSE of pieces
 W "C-S02-0291: ",$REVERSE($P("ab^cd","^",2)),"|",$P($REVERSE("dc^ba"),"^",1),"|",$TR("dc^ba","^"),!
 Q

CS00292 ; id: C-S02-0292 origin: hand stratum: S2
 ; TRANSLATE of CHAR output
 W "C-S02-0292: ",$TR($C(97,98,99),"a","A"),"|",$REVERSE($C(97,98)),"|",$TR($C(65),"A","a"),!
 Q

CS00293 ; id: C-S02-0293 origin: hand stratum: S2
 ; TRANSLATE full replacement
 W "C-S02-0293: ",$TR("abcabc","abc","xyz"),"|",$TR("abcabc","c"),"|",$L($TR("abcabc","c")),!
 Q

CS00294 ; id: C-S02-0294 origin: hand stratum: S2
 ; REVERSE phrase lengths
 W "C-S02-0294: ",$L($REVERSE("step on no pets")),"|",$REVERSE("pet"),"|",$REVERSE("on"),!
 Q

CS00295 ; id: C-S02-0295 origin: hand stratum: S2
 ; TRANSLATE mississippi
 W "C-S02-0295: ",$TR("Mississippi","iss"),"|",$TR("Mississippi","ss","s"),"|",$L($TR("Mississippi","i")),!
 Q

CS00296 ; id: C-S02-0296 origin: hand stratum: S2
 ; TRANSLATE dash handling
 W "C-S02-0296: ",$TR("a-b-c","-"),"|",$TR("a-b-c","-","."),"|",$REVERSE("a-b-c"),!
 Q

CS00297 ; id: C-S02-0297 origin: hand stratum: S2
 ; REVERSE equality checks
 W "C-S02-0297: ",$REVERSE("x")="x","|",$REVERSE("ab")="ba","|",$TR("a","a")="",!
 Q

CS00298 ; id: C-S02-0298 origin: hand stratum: S2
 ; TRANSLATE nested removal
 W "C-S02-0298: ",$TR($TR("abc","a"),"b"),"|",$TR("abc","a",""),"|",$TR("abc","ab","x"),!
 Q

CS00299 ; id: C-S02-0299 origin: hand stratum: S2
 ; REVERSE ASCII interplay
 W "C-S02-0299: ",$A($REVERSE("ba")),"|",$REVERSE($C(97,98,99)),"|",$A($TR("b","b","a")),!
 Q

CS00300 ; id: C-S02-0300 origin: hand stratum: S2
 ; TRANSLATE symmetric maps
 W "C-S02-0300: ",$TR("abcdef","fed","xyz"),"|",$REVERSE("fed"),"|",$TR($REVERSE("abcdef"),"fed"),!
 Q

CS00301 ; id: C-S02-0301 origin: hand stratum: S2
 ; DATA and GET defined global
 S ^A=1
 W "C-S02-0301: ",$D(^A),"|",$G(^A),"|",$G(^A(1)),!
 Q

CS00302 ; id: C-S02-0302 origin: hand stratum: S2
 ; DATA and GET undefined global
 W "C-S02-0302: ",$D(^B),"|",$G(^B),"|",$G(^B,"dflt"),!
 Q

CS00303 ; id: C-S02-0303 origin: hand stratum: S2
 ; DATA subscripted global
 S ^C(1)=1
 W "C-S02-0303: ",$D(^C(1)),"|",$D(^C),"|",$G(^C(1),"x"),!
 Q

CS00304 ; id: C-S02-0304 origin: hand stratum: S2
 ; DATA value plus descendant
 S ^D(1)=1,^D(1,1)=2
 W "C-S02-0304: ",$D(^D(1)),"|",$D(^D),"|",$D(^D(1,1)),!
 Q

CS00305 ; id: C-S02-0305 origin: hand stratum: S2
 ; DATA deep chain
 S ^E(1)=1,^E(1,1)=1,^E(1,1,1)=1
 W "C-S02-0305: ",$D(^E(1)),"|",$D(^E(1,1)),"|",$D(^E(1,1,1)),!
 Q

CS00306 ; id: C-S02-0306 origin: hand stratum: S2
 ; DATA and GET locals
 S F="v"
 W "C-S02-0306: ",$D(F),"|",$G(F),"|",$G(G,"none"),!
 Q

CS00307 ; id: C-S02-0307 origin: hand stratum: S2
 ; DATA descendant-only global
 S ^F(1,1)=1
 W "C-S02-0307: ",$D(^F),"|",$D(^F(1)),"|",$D(^F(1,1)),!
 Q

CS00308 ; id: C-S02-0308 origin: hand stratum: S2
 ; GET with default on deep ref
 W "C-S02-0308: ",$G(^G(9)),"|",$G(^G(9),"z"),"|",$D(^G(9)),!
 Q

CS00309 ; id: C-S02-0309 origin: hand stratum: S2
 ; GET string global
 S ^H="str"
 W "C-S02-0309: ",$G(^H),"|",$G(^H(1),"q"),"|",$D(^H(1)),!
 Q

CS00310 ; id: C-S02-0310 origin: hand stratum: S2
 ; DATA and GET defined local
 S A="w"
 W "C-S02-0310: ",$G(A),"|",$D(A),"|",$G(A,"x"),!
 Q

CS00311 ; id: C-S02-0311 origin: hand stratum: S2
 ; GET empty-string default
 W "C-S02-0311: ",$D(K),"|",$G(K),"|",$G(K,""),!
 Q

CS00312 ; id: C-S02-0312 origin: hand stratum: S2
 ; GET across siblings
 S ^J(1)=1,^J(2)=2
 W "C-S02-0312: ",$D(^J(1)),"|",$G(^J(2)),"|",$G(^J(3),"three"),!
 Q

CS00313 ; id: C-S02-0313 origin: hand stratum: S2
 ; GET after overwrite
 S ^K(1)=1 S ^K(1)=2
 W "C-S02-0313: ",$G(^K(1)),"|",$D(^K),"|",$D(^K(1)),!
 Q

CS00314 ; id: C-S02-0314 origin: hand stratum: S2
 ; DATA after kill
 S ^L(1)=1 K ^L(1)
 W "C-S02-0314: ",$D(^L(1)),"|",$G(^L(1)),"|",$D(^L),!
 Q

CS00315 ; id: C-S02-0315 origin: hand stratum: S2
 ; DATA defined-empty local
 S M=""
 W "C-S02-0315: ",$D(M),"|",$G(M),"|",$G(M,"z"),!
 Q

CS00316 ; id: C-S02-0316 origin: hand stratum: S2
 ; DATA subscripted string key
 S ^N(1)=1
 W "C-S02-0316: ",$D(^N(1)),"|",$D(^N),"|",$G(^N(1)),!
 Q

CS00317 ; id: C-S02-0317 origin: hand stratum: S2
 ; DATA undefined deep ref
 W "C-S02-0317: ",$D(^O(1,2)),"|",$D(^O),"|",$G(^O(1,2),"y"),!
 Q

CS00318 ; id: C-S02-0318 origin: hand stratum: S2
 ; DATA value with descendants
 S ^P(1)=1,^P(1,1)=2,^P(1,2)=3
 W "C-S02-0318: ",$D(^P(1)),"|",$G(^P(1,2)),"|",$G(^P(1,3),"d"),!
 Q

CS00319 ; id: C-S02-0319 origin: hand stratum: S2
 ; DATA zero subscript
 S ^Q(0)=1
 W "C-S02-0319: ",$D(^Q(0)),"|",$G(^Q(0)),"|",$G(^Q(9),"n"),!
 Q

CS00320 ; id: C-S02-0320 origin: hand stratum: S2
 ; GET multiple locals
 S R=1,T=2
 W "C-S02-0320: ",$G(R),"|",$G(T),"|",$G(U,"r3"),!
 Q

CS00321 ; id: C-S02-0321 origin: hand stratum: S2
 ; DATA descendant-only two levels
 S ^S(1,1)=1
 W "C-S02-0321: ",$D(^S),"|",$D(^S(1)),"|",$D(^S(1,1)),!
 Q

CS00322 ; id: C-S02-0322 origin: hand stratum: S2
 ; GET default on local subscript
 W "C-S02-0322: ",$G(V(1)),"|",$G(V(1),"t"),"|",$D(V(1)),!
 Q

CS00323 ; id: C-S02-0323 origin: hand stratum: S2
 ; DATA root value plus child
 S ^U=1,^U(1)=2
 W "C-S02-0323: ",$D(^U),"|",$D(^U(1)),"|",$G(^U),!
 Q

CS00324 ; id: C-S02-0324 origin: hand stratum: S2
 ; DATA empty-root local subscripts
 S Z=""
 W "C-S02-0324: ",$D(Z(1)),"|",$G(Z(1)),"|",$G(Z(1,2),"d"),!
 Q

CS00325 ; id: C-S02-0325 origin: hand stratum: S2
 ; GET across mixed depths
 S ^X(1)=1,^X(1,1)=2,^X(2)=3
 W "C-S02-0325: ",$G(^X(2)),"|",$D(^X(1)),"|",$G(^X(3),"x3"),!
 Q

CS00326 ; id: C-S02-0326 origin: hand stratum: S2
 ; ORDER forward walk
 S ^A(1)=1,^A(2)=2,^A(3)=3
 W "C-S02-0326: ",$O(^A("")),"|",$O(^A(1)),"|",$O(^A(3)),!
 Q

CS00327 ; id: C-S02-0327 origin: hand stratum: S2
 ; ORDER numeric collation
 S ^B(2)=1,^B(10)=2
 W "C-S02-0327: ",$O(^B("")),"|",$O(^B(2)),"|",$O(^B(10)),!
 Q

CS00328 ; id: C-S02-0328 origin: hand stratum: S2
 ; ORDER on undefined global
 W "C-S02-0328: ",$O(^C("")),"|",$O(^C(5)),"|",$O(^C(""),-1),!
 Q

CS00329 ; id: C-S02-0329 origin: hand stratum: S2
 ; ORDER string subscripts
 S ^D("a")=1,^D("b")=2
 W "C-S02-0329: ",$O(^D("")),"|",$O(^D("a")),"|",$O(^D("b")),!
 Q

CS00330 ; id: C-S02-0330 origin: hand stratum: S2
 ; ORDER reverse single node
 S ^E(1)=1
 W "C-S02-0330: ",$O(^E("")),"|",$O(^E(1),-1),"|",$O(^E(""),-1),!
 Q

CS00331 ; id: C-S02-0331 origin: hand stratum: S2
 ; ORDER on local array
 S X(1)=1,X(2)=2
 W "C-S02-0331: ",$O(X("")),"|",$O(X(1)),"|",$O(X(2)),!
 Q

CS00332 ; id: C-S02-0332 origin: hand stratum: S2
 ; ORDER local string result
 S Y(3)=1
 W "C-S02-0332: ",$O(Y("")),"|",$O(Y(3)),"|",$O(Y(""))="3",!
 Q

CS00333 ; id: C-S02-0333 origin: hand stratum: S2
 ; ORDER reverse walk
 S ^F(1)=1,^F(2)=2,^F(3)=3
 W "C-S02-0333: ",$O(^F(""),-1),"|",$O(^F(3),-1),"|",$O(^F(2),-1),!
 Q

CS00334 ; id: C-S02-0334 origin: hand stratum: S2
 ; ORDER undefined subscripts
 W "C-S02-0334: ",$O(^G("x")),"|",$O(^G(1)),"|",$O(^G("")),!
 Q

CS00335 ; id: C-S02-0335 origin: hand stratum: S2
 ; ORDER second level
 S ^H(1)=1,^H(1,1)=2
 W "C-S02-0335: ",$O(^H(1,"")),"|",$O(^H(1,1)),"|",$O(^H("")),!
 Q

CS00336 ; id: C-S02-0336 origin: hand stratum: S2
 ; ORDER second level strings
 S ^I(1,"a")=1,^I(1,"b")=2
 W "C-S02-0336: ",$O(^I(1,"")),"|",$O(^I(1,"a")),"|",$O(^I(1,"b")),!
 Q

CS00337 ; id: C-S02-0337 origin: hand stratum: S2
 ; ORDER forward walk
 S ^J(1)=1,^J(2)=2,^J(3)=3
 W "C-S02-0337: ",$O(^J("")),"|",$O(^J(1)),"|",$O(^J(2)),!
 Q

CS00338 ; id: C-S02-0338 origin: hand stratum: S2
 ; ORDER numeric collation
 S ^K(5)=1,^K(10)=2
 W "C-S02-0338: ",$O(^K("")),"|",$O(^K(5)),"|",$O(^K(10)),!
 Q

CS00339 ; id: C-S02-0339 origin: hand stratum: S2
 ; ORDER reverse strings
 S ^L("a")=1,^L("b")=2
 W "C-S02-0339: ",$O(^L("")),"|",$O(^L(""),-1),"|",$O(^L("b"),-1),!
 Q

CS00340 ; id: C-S02-0340 origin: hand stratum: S2
 ; ORDER local numeric walk
 S M(1)=1,M(2)=4
 W "C-S02-0340: ",$O(M("")),"|",$O(M(1)),"|",$O(M(2)),!
 Q

CS00341 ; id: C-S02-0341 origin: hand stratum: S2
 ; ORDER second level restart
 S ^O(1,1)=1,^O(1,2)=2
 W "C-S02-0341: ",$O(^O(1,"")),"|",$O(^O(1,1)),"|",$O(^O(1,2)),!
 Q

CS00342 ; id: C-S02-0342 origin: hand stratum: S2
 ; ORDER string numeric result
 S ^P(1)=1
 W "C-S02-0342: ",$O(^P("")),"|",$O(^P(""))+0,"|",$O(^P(""))="1",!
 Q

CS00343 ; id: C-S02-0343 origin: hand stratum: S2
 ; ORDER local numeric collation
 S Q(2)=1,Q(10)=2
 W "C-S02-0343: ",$O(Q("")),"|",$O(Q(2)),"|",$O(Q(10)),!
 Q

CS00344 ; id: C-S02-0344 origin: hand stratum: S2
 ; ORDER bidirectional walk
 S ^R(1)=1,^R(2)=2,^R(3)=3,^R(4)=4
 W "C-S02-0344: ",$O(^R("")),"|",$O(^R(""),-1),"|",$O(^R(2),-1),!
 Q

CS00345 ; id: C-S02-0345 origin: hand stratum: S2
 ; ORDER undefined reverse
 W "C-S02-0345: ",$O(^S(1)),"|",$O(^S("")),"|",$O(^S(""),-1),!
 Q

CS00346 ; id: C-S02-0346 origin: hand stratum: S2
 ; ORDER string-key second level
 S ^T("x",1)=1,^T("x",2)=2
 W "C-S02-0346: ",$O(^T("x","")),"|",$O(^T("x",1)),"|",$O(^T("x",2)),!
 Q

CS00347 ; id: C-S02-0347 origin: hand stratum: S2
 ; ORDER mixed depth walk
 S ^U(1)=1,^U(1,1)=2,^U(2)=3
 W "C-S02-0347: ",$O(^U("")),"|",$O(^U(1)),"|",$O(^U(1,1)),!
 Q

CS00348 ; id: C-S02-0348 origin: hand stratum: S2
 ; ORDER local string results
 S V(1)="a",V(2)="b"
 W "C-S02-0348: ",$O(V("")),"|",$O(V(1)),"|",$L($O(V(""))),!
 Q

CS00349 ; id: C-S02-0349 origin: hand stratum: S2
 ; ORDER zero subscript
 S ^W(0)=1,^W(1)=2
 W "C-S02-0349: ",$O(^W("")),"|",$O(^W(0)),"|",$O(^W(1)),!
 Q

CS00350 ; id: C-S02-0350 origin: hand stratum: S2
 ; ORDER sparse walk
 S ^X(1)=1,^X(3)=2,^X(5)=3
 W "C-S02-0350: ",$O(^X("")),"|",$O(^X(1)),"|",$O(^X(3)),!
 Q

CS00351 ; id: C-S02-0351 origin: hand stratum: S2
 ; QUERY forward walk
 S ^A(1)=1,^A(2)=2
 W "C-S02-0351: ",$Q(^A("")),"|",$Q(^A(1)),"|",$Q(^A(2)),!
 Q

CS00352 ; id: C-S02-0352 origin: hand stratum: S2
 ; QUERY depth walk
 S ^B(1)=1,^B(1,1)=2
 W "C-S02-0352: ",$Q(^B("")),"|",$Q(^B(1)),"|",$Q(^B(1,1)),!
 Q

CS00353 ; id: C-S02-0353 origin: hand stratum: S2
 ; QUERY undefined global
 W "C-S02-0353: ",$Q(^C("")),"|",$Q(^C(1)),"|",$D(^C),!
 Q

CS00354 ; id: C-S02-0354 origin: hand stratum: S2
 ; QUERY mixed depth walk
 S ^D(1)=1,^D(1,1)=2,^D(2)=3
 W "C-S02-0354: ",$Q(^D("")),"|",$Q(^D(1,1)),"|",$Q(^D(2)),!
 Q

CS00355 ; id: C-S02-0355 origin: hand stratum: S2
 ; QLENGTH name arguments
 W "C-S02-0355: ",$QL("^E(1,1)"),"|",$QL("^E"),"|",$QL("^E(1)"),!
 Q

CS00356 ; id: C-S02-0356 origin: hand stratum: S2
 ; QLENGTH QSUBSCRIPT pair
 S ^F(1,1)=1
 W "C-S02-0356: ",$QL("^F(1,1)"),"|",$QS("^F(1,1)",1),"|",$QS("^F(1,1)",2),!
 Q

CS00357 ; id: C-S02-0357 origin: hand stratum: S2
 ; QSUBSCRIPT levels
 W "C-S02-0357: ",$QS("^G(1,2)",1),"|",$QS("^G(1,2)",2),"|",$QL("^G(1,2)"),!
 Q

CS00358 ; id: C-S02-0358 origin: hand stratum: S2
 ; NAME rendering and measure
 S ^H(1)=1
 W "C-S02-0358: ",$NAME(^H(1)),"|",$QL($NAME(^H(1))),"|",$QS($NAME(^H(1)),1),!
 Q

CS00359 ; id: C-S02-0359 origin: hand stratum: S2
 ; NAME unsubscripted and deep
 W "C-S02-0359: ",$NAME(^I),"|",$NAME(^I(1)),"|",$NAME(^I(1,1)),!
 Q

CS00360 ; id: C-S02-0360 origin: hand stratum: S2
 ; NAME of mixed depth nodes
 S ^J(1)=1,^J(1,1)=2
 W "C-S02-0360: ",$NAME(^J(1)),"|",$NAME(^J(1,1)),"|",$QL($NAME(^J(1,1))),!
 Q

CS00361 ; id: C-S02-0361 origin: hand stratum: S2
 ; QSUBSCRIPT numeric names
 W "C-S02-0361: ",$QS("^K(3,4)",2),"|",$QS("^K(3,4)",1),"|",$QL("^K(3,4)"),!
 Q

CS00362 ; id: C-S02-0362 origin: hand stratum: S2
 ; QUERY chained into QLENGTH QSUBSCRIPT
 S ^L(1)=1,^L(1,1)=2
 W "C-S02-0362: ",$Q(^L(1)),"|",$QL($Q(^L(1))),"|",$QS($Q(^L(1)),2),!
 Q

CS00363 ; id: C-S02-0363 origin: hand stratum: S2
 ; QSUBSCRIPT of NAME result
 S ^M(2)=2
 W "C-S02-0363: ",$QS($NAME(^M(2)),1),"|",$Q(^M("")),"|",$NAME(^M(2)),!
 Q

CS00364 ; id: C-S02-0364 origin: hand stratum: S2
 ; QUERY second level walk
 S ^N(1,1)=1,^N(1,2)=2
 W "C-S02-0364: ",$Q(^N("")),"|",$Q(^N(1,1)),"|",$Q(^N(1,2)),!
 Q

CS00365 ; id: C-S02-0365 origin: hand stratum: S2
 ; QLENGTH deep names
 W "C-S02-0365: ",$QL("^O(1,1,1)"),"|",$QS("^O(1,1,1)",3),"|",$QS("^O(1,1,1)",1),!
 Q

CS00366 ; id: C-S02-0366 origin: hand stratum: S2
 ; QUERY with QLENGTH pair
 S ^P(1)=1
 W "C-S02-0366: ",$Q(^P("")),"|",$QL("^P(1)"),"|",$QS("^P(1)",1),!
 Q

CS00367 ; id: C-S02-0367 origin: hand stratum: S2
 ; NAME quoted subscript
 S ^Q("x")=1
 W "C-S02-0367: ",$NAME(^Q("x")),"|",$QL($NAME(^Q("x"))),"|",$Q(^Q("")),!
 Q

CS00368 ; id: C-S02-0368 origin: hand stratum: S2
 ; NAME of second level
 S ^R(1,1)=1
 W "C-S02-0368: ",$NAME(^R(1,1)),"|",$QS($NAME(^R(1,1)),2),"|",$Q(^R("")),!
 Q

CS00369 ; id: C-S02-0369 origin: hand stratum: S2
 ; QUERY across mixed nodes
 S ^S(1)=1,^S(2)=2,^S(2,1)=3
 W "C-S02-0369: ",$Q(^S(1)),"|",$Q(^S(2)),"|",$Q(^S(2,1)),!
 Q

CS00370 ; id: C-S02-0370 origin: hand stratum: S2
 ; NAME unsubscripted measure
 W "C-S02-0370: ",$NAME(^T(1)),"|",$QL("^T(1)"),"|",$NAME(^T),!
 Q

CS00371 ; id: C-S02-0371 origin: hand stratum: S2
 ; QUERY deep chain walk
 S ^U(1)=1,^U(1,1)=2,^U(1,1,1)=3
 W "C-S02-0371: ",$Q(^U("")),"|",$Q(^U(1)),"|",$Q(^U(1,1)),!
 Q

CS00372 ; id: C-S02-0372 origin: hand stratum: S2
 ; NAME of local variables
 W "C-S02-0372: ",$NAME(V),"|",$QL($NAME(V)),"|",$NAME(V(1)),!
 Q

CS00373 ; id: C-S02-0373 origin: hand stratum: S2
 ; QUERY multi level walk
 S ^W(1)=1,^W(1,1)=2,^W(1,1,1)=3
 W "C-S02-0373: ",$Q(^W("")),"|",$Q(^W(1)),"|",$Q(^W(1,1)),!
 Q

CS00374 ; id: C-S02-0374 origin: hand stratum: S2
 ; NAME triple subscript
 W "C-S02-0374: ",$NAME(^X(1,2,3)),"|",$QL("^X(1,2,3)"),"|",$QS("^X(1,2,3)",2),!
 Q

CS00375 ; id: C-S02-0375 origin: hand stratum: S2
 ; QUERY result as name argument
 S ^Y(1)=1
 W "C-S02-0375: ",$Q(^Y("")),"|",$QL($Q(^Y(""))),"|",$QS($Q(^Y("")),1),!
 Q

CS00376 ; id: C-S02-0376 origin: hand stratum: S2
 ; INCREMENT undefined global
 W "C-S02-0376: ",$I(^A),"|",$I(^A),"|",$G(^A),!
 Q

CS00377 ; id: C-S02-0377 origin: hand stratum: S2
 ; INCREMENT with step sizes
 S ^B=5
 W "C-S02-0377: ",$I(^B),"|",$I(^B,3),"|",$I(^B,-2),!
 Q

CS00378 ; id: C-S02-0378 origin: hand stratum: S2
 ; INCREMENT fractional steps
 W "C-S02-0378: ",$I(^C,0.5),"|",$I(^C,0.25),"|",$I(^C),!
 Q

CS00379 ; id: C-S02-0379 origin: hand stratum: S2
 ; INCREMENT local variable
 S D=10
 W "C-S02-0379: ",$I(D),"|",$I(D,5),"|",$I(D,-10),!
 Q

CS00380 ; id: C-S02-0380 origin: hand stratum: S2
 ; INCREMENT negative steps
 W "C-S02-0380: ",$I(^E,-1),"|",$I(^E,-1),"|",$I(^E,0),!
 Q

CS00381 ; id: C-S02-0381 origin: hand stratum: S2
 ; INCREMENT local zero step
 S F=1
 W "C-S02-0381: ",$I(F,0),"|",F,"|",$I(F,2),!
 Q

CS00382 ; id: C-S02-0382 origin: hand stratum: S2
 ; INCREMENT subscripted global
 W "C-S02-0382: ",$I(^G(1)),"|",$I(^G(1)),"|",$G(^G(1)),!
 Q

CS00383 ; id: C-S02-0383 origin: hand stratum: S2
 ; INCREMENT on existing node
 S ^H(1)=1
 W "C-S02-0383: ",$I(^H(1)),"|",$I(^H(1),2),"|",$I(^H(1),-3),!
 Q

CS00384 ; id: C-S02-0384 origin: hand stratum: S2
 ; INCREMENT deep subscript
 W "C-S02-0384: ",$I(^I(1,1)),"|",$I(^I(1,1),10),"|",$G(^I(1,1)),!
 Q

CS00385 ; id: C-S02-0385 origin: hand stratum: S2
 ; INCREMENT local from zero
 S J1=0
 W "C-S02-0385: ",$I(J1),"|",$I(J1),"|",$I(J1,100),!
 Q

CS00386 ; id: C-S02-0386 origin: hand stratum: S2
 ; INCREMENT sum chain
 W "C-S02-0386: ",$I(^K,1),"|",($I(^K)+$I(^K)),"|",$G(^K),!
 Q

CS00387 ; id: C-S02-0387 origin: hand stratum: S2
 ; INCREMENT local fractional
 S L1=2.5
 W "C-S02-0387: ",$I(L1),"|",$I(L1,0.5),"|",$I(L1),!
 Q

CS00388 ; id: C-S02-0388 origin: hand stratum: S2
 ; INCREMENT repeated calls
 W "C-S02-0388: ",$I(^M(1)),"|",$I(^M(1)),"|",$I(^M(1)),!
 Q

CS00389 ; id: C-S02-0389 origin: hand stratum: S2
 ; INCREMENT on existing value
 S ^N=6
 W "C-S02-0389: ",$I(^N,2),"|",$I(^N,-3),"|",$G(^N),!
 Q

CS00390 ; id: C-S02-0390 origin: hand stratum: S2
 ; INCREMENT across siblings
 S ^O(1)=1,^O(2)=2
 W "C-S02-0390: ",$I(^O(1)),"|",$I(^O(2)),"|",$I(^O(3)),!
 Q

CS00391 ; id: C-S02-0391 origin: hand stratum: S2
 ; INCREMENT fraction accumulation
 W "C-S02-0391: ",$I(^P,0.5),"|",$I(^P,0.5),"|",$I(^P,0.5),!
 Q

CS00392 ; id: C-S02-0392 origin: hand stratum: S2
 ; INCREMENT string-held number
 S Q1="5"
 W "C-S02-0392: ",$I(Q1),"|",$I(Q1,5),"|",$G(Q1),!
 Q

CS00393 ; id: C-S02-0393 origin: hand stratum: S2
 ; INCREMENT then DATA
 W "C-S02-0393: ",$I(^R(1)),"|",$I(^R(1),1),"|",$D(^R(1)),!
 Q

CS00394 ; id: C-S02-0394 origin: hand stratum: S2
 ; INCREMENT crossing zero
 S ^S=100
 W "C-S02-0394: ",$I(^S,-100),"|",$I(^S),"|",$I(^S,9999),!
 Q

CS00395 ; id: C-S02-0395 origin: hand stratum: S2
 ; INCREMENT second level
 W "C-S02-0395: ",$I(^T(1)),"|",$I(^T(1),1),"|",$I(^T(1)),!
 Q

CS00396 ; id: C-S02-0396 origin: hand stratum: S2
 ; INCREMENT local string start
 S U1="0"
 W "C-S02-0396: ",$I(U1),"|",$I(U1,0.5),"|",$G(U1),!
 Q

CS00397 ; id: C-S02-0397 origin: hand stratum: S2
 ; INCREMENT negative fractional
 W "C-S02-0397: ",$I(^V),"|",$I(^V,-0.5),"|",$I(^V),!
 Q

CS00398 ; id: C-S02-0398 origin: hand stratum: S2
 ; INCREMENT local step chain
 S W1=3
 W "C-S02-0398: ",$I(W1,3),"|",$I(W1,-1),"|",$I(W1),!
 Q

CS00399 ; id: C-S02-0399 origin: hand stratum: S2
 ; INCREMENT string step argument
 W "C-S02-0399: ",$I(^X),"|",$I(^X,"2"),"|",$G(^X),!
 Q

CS00400 ; id: C-S02-0400 origin: hand stratum: S2
 ; INCREMENT symmetric steps
 W "C-S02-0400: ",$I(^Y,10),"|",$I(^Y,10),"|",$I(^Y,-20),!
 Q

CS00401 ; id: C-S02-0401 origin: hand stratum: S2
 ; SELECT basic forms
 W "C-S02-0401: ",$S(1=1:7),"|",$S(1=2:5,2=2:6),"|",$S(1=1:"x"),!
 Q

CS00402 ; id: C-S02-0402 origin: hand stratum: S2
 ; SELECT first-true ordering
 W "C-S02-0402: ",$S(1=2:5,1=1:9,1=1:8),"|",$S(2>1:"a",2<1:"b"),"|",$S(1=2:1,2=2:2),!
 Q

CS00403 ; id: C-S02-0403 origin: hand stratum: S2
 ; SELECT with LENGTH conditions
 W "C-S02-0403: ",$S($L("")=0:"e"),"|",$S($L("")>0:"x",1=1:"y"),"|",$S($L("a")=1:1),!
 Q

CS00404 ; id: C-S02-0404 origin: hand stratum: S2
 ; SELECT nested selects
 W "C-S02-0404: ",$S(1=1:$S(1=1:1)),"|",$S(1=1:$S(1=2:0,1=1:1)),"|",$S(1=1:2+3),!
 Q

CS00405 ; id: C-S02-0405 origin: hand stratum: S2
 ; RANDOM singleton range
 W "C-S02-0405: ",$R(1),"|",$R(1),"|",$R(1),!
 Q

CS00406 ; id: C-S02-0406 origin: hand stratum: S2
 ; RANDOM invariant predicates
 S RA=$R(1),RB=$R(5),RC=$R(100)
 W "C-S02-0406: ",$S(RA=0:1,1:0),"|",$S(RB<5:1,1:0),"|",$S(RC<100:1,1:0),!
 Q

CS00407 ; id: C-S02-0407 origin: hand stratum: S2
 ; RANDOM small range bounds
 S RA=$R(2),RB=$R(2),RC=$R(1)
 W "C-S02-0407: ",$S(RA<2:1,1:0),"|",$S(RB<2:1,1:0),"|",RC+0,!
 Q

CS00408 ; id: C-S02-0408 origin: hand stratum: S2
 ; SELECT guarded by RANDOM
 S RA=$R(1),RB=$R(10),RC=$R(3)
 W "C-S02-0408: ",$S(RA=0:"r"),"|",$S(RB<10:"lt"),"|",$S(RC<3:1,1:0),!
 Q

CS00409 ; id: C-S02-0409 origin: hand stratum: S2
 ; SELECT returning RANDOM
 S RA=$R(1),RB=$R(1)
 W "C-S02-0409: ",$S(1=1:RA),"|",$S(1=1:RB+1),"|",$R(1),!
 Q

CS00410 ; id: C-S02-0410 origin: hand stratum: S2
 ; SELECT string equality
 W "C-S02-0410: ",$S("a"="a":1),"|",$S("a"="b":1,1=1:2),"|",$S(""="":9),!
 Q

CS00411 ; id: C-S02-0411 origin: hand stratum: S2
 ; SELECT with function results
 W "C-S02-0411: ",$S(2=2:$P("a^b","^",2)),"|",$S(1=1:$E("abc",2)),"|",$S(1=1:$A("a")),!
 Q

CS00412 ; id: C-S02-0412 origin: hand stratum: S2
 ; SELECT string assembly
 W "C-S02-0412: ",$S(1=1:"s")_$S(1=1:"t"),"|",$S(1=1:"u"_"v"),"|",$S(1=1:$C(65)),!
 Q

CS00413 ; id: C-S02-0413 origin: hand stratum: S2
 ; RANDOM and SELECT mixed
 S RA=$R(1),RB=$R(1)
 W "C-S02-0413: ",RA,"|",$S(RB=0:0),"|",RB=0,!
 Q

CS00414 ; id: C-S02-0414 origin: hand stratum: S2
 ; SELECT comparison conditions
 W "C-S02-0414: ",$S(3>2:3,3<2:2),"|",$S(1=1:$L("abc")),"|",$S(5#2=1:"odd"),!
 Q

CS00415 ; id: C-S02-0415 origin: hand stratum: S2
 ; SELECT multi-argument chains
 W "C-S02-0415: ",$S(1=1:1,2=2:2,3=3:3),"|",$S(1=2:1,2=3:2,3=3:3),"|",$S(9=9:9),!
 Q

CS00416 ; id: C-S02-0416 origin: hand stratum: S2
 ; RANDOM range predicates
 S RA=$R(4),RB=$R(4),RC=$R(4)
 W "C-S02-0416: ",$S(RA<4:1,1:0),"|",$S(RB<4:1,1:0),"|",$S(RC<4:"ok"),!
 Q

CS00417 ; id: C-S02-0417 origin: hand stratum: S2
 ; SELECT on undefined local
 W "C-S02-0417: ",$S($D(X)=0:"u"),"|",$S($G(X,"d")="d":1),"|",$G(X,"d"),!
 Q

CS00418 ; id: C-S02-0418 origin: hand stratum: S2
 ; SELECT returning formats
 W "C-S02-0418: ",$S(1=1:$J(5,3)),"|",$S(1=1:$FN(1.5,"")),"|",$S(1=1:$REVERSE("ab")),!
 Q

CS00419 ; id: C-S02-0419 origin: hand stratum: S2
 ; RANDOM degenerate range
 S RA=$R(1),RB=$R(2)
 W "C-S02-0419: ",$S(RA=0:1,1:0),"|",RA,"|",$S(RB<2:1,1:0),!
 Q

CS00420 ; id: C-S02-0420 origin: hand stratum: S2
 ; SELECT follows-condition form
 W "C-S02-0420: ",$S(1<2:"lt",1>2:"gt"),"|",$S(""="":"empty"),"|",$S("a"]"":"f"),!
 Q

CS00421 ; id: C-S02-0421 origin: hand stratum: S2
 ; SELECT ASCII conditions
 W "C-S02-0421: ",$S($A("a")=97:"is97"),"|",$S($A("A")=65:"is65",1=1:"no"),"|",$A("a"),!
 Q

CS00422 ; id: C-S02-0422 origin: hand stratum: S2
 ; SELECT deep nesting
 W "C-S02-0422: ",$S(1=1:$S(2=2:$S(3=3:"deep"))),"|",$S(1=1:1),"|",$S(1=1:0),!
 Q

CS00423 ; id: C-S02-0423 origin: hand stratum: S2
 ; RANDOM medium ranges
 S RA=$R(7),RB=$R(7),RC=$R(50)
 W "C-S02-0423: ",$S(RA<7:1,1:0),"|",$S(RB<7:1,1:0),"|",$S(RC<50:1,1:0),!
 Q

CS00424 ; id: C-S02-0424 origin: hand stratum: S2
 ; SELECT single-true variants
 W "C-S02-0424: ",$S(1=1:"a"),"|",$S(2=2:"b"),"|",$S(1=2:"x",2=2:"y"),!
 Q

CS00425 ; id: C-S02-0425 origin: hand stratum: S2
 ; RANDOM via LENGTH
 S RA=$R(1),RB=$R(9)
 W "C-S02-0425: ",$S($L(RA)=1:"l1"),"|",RA,"|",$S(RB<9:1,1:0),!
 Q

CS00426 ; id: C-S02-0426 origin: hand stratum: S2
 ; TEXT label and offsets
 W "C-S02-0426: ",$T(CS00426),"|",$T(+1^CS00426),"|",$T(+2^CS00426),!
 Q

CS00427 ; id: C-S02-0427 origin: hand stratum: S2
 ; TEXT beyond end
 W "C-S02-0427: ",$T(+3^CS00427),"|",$T(+4^CS00427),"|",$T(+5^CS00427),!
 Q

CS00428 ; id: C-S02-0428 origin: hand stratum: S2
 ; TEXT character inspection
 W "C-S02-0428: ",$T(CS00428),"|",$T(+2^CS00428),"|",$A($T(+1^CS00428)),!
 Q

CS00429 ; id: C-S02-0429 origin: hand stratum: S2
 ; STACK level basics
 W "C-S02-0429: ",$ST,"|",$ST>0,"|",$S($ST>0:1,1:0),!
 Q

CS00430 ; id: C-S02-0430 origin: hand stratum: S2
 ; STACK frame codes
 W "C-S02-0430: ",$ST(0),"|",$ST(1),"|",$ST,!
 Q

CS00431 ; id: C-S02-0431 origin: hand stratum: S2
 ; TEXT concatenated offsets
 W "C-S02-0431: ",$T(+1^CS00431)_$T(+2^CS00431),"|",$L($T(+1^CS00431)),"|",$T(CS00431),!
 Q

CS00432 ; id: C-S02-0432 origin: hand stratum: S2
 ; STACK arithmetic on level
 W "C-S02-0432: ",$ST=$ST,"|",$ST+0,"|",$ST*1,!
 Q

CS00433 ; id: C-S02-0433 origin: hand stratum: S2
 ; TEXT equality and slices
 W "C-S02-0433: ",$T(CS00433)=$T(CS00433),"|",$L($T(CS00433)),"|",$E($T(CS00433),1,7),!
 Q

CS00434 ; id: C-S02-0434 origin: hand stratum: S2
 ; TEXT source line offsets
 W "C-S02-0434: ",$T(+4^CS00434),"|",$T(+3^CS00434),"|",$T(+2^CS00434),!
 Q

CS00435 ; id: C-S02-0435 origin: hand stratum: S2
 ; STACK with TEXT mix
 W "C-S02-0435: ",$ST,"|",$T(+1^CS00435),"|",$T(CS00435),!
 Q

CS00436 ; id: C-S02-0436 origin: hand stratum: S2
 ; SELECT guarded by STACK
 W "C-S02-0436: ",$S($ST>0:$ST),"|",$ST>0,"|",$S(99>$ST:1,1:0),!
 Q

CS00437 ; id: C-S02-0437 origin: hand stratum: S2
 ; TEXT header offsets
 W "C-S02-0437: ",$T(+1^CS00437),"|",$T(+2^CS00437),"|",$T(+3^CS00437),!
 Q

CS00438 ; id: C-S02-0438 origin: hand stratum: S2
 ; TEXT pieces of source lines
 W "C-S02-0438: ",$T(CS00438),"|",$E($T(CS00438),1,2),"|",$P($T(+1^CS00438)," ",1),!
 Q

CS00439 ; id: C-S02-0439 origin: hand stratum: S2
 ; STACK frame code arithmetic
 W "C-S02-0439: ",$ST(1),"|",$ST(0),"|",$ST(1)+0,!
 Q

CS00440 ; id: C-S02-0440 origin: hand stratum: S2
 ; STACK and TEXT booleans
 W "C-S02-0440: ",$ST>0,"|",$T(CS00440),"|",$S($ST>0:1,1:0),!
 Q

CS00441 ; id: C-S02-0441 origin: hand stratum: S2
 ; TEXT offset survey
 W "C-S02-0441: ",$T(CS00441),"|",$T(+2^CS00441),"|",$T(+4^CS00441),!
 Q

CS00442 ; id: C-S02-0442 origin: hand stratum: S2
 ; TEXT contains operator
 W "C-S02-0442: ",$S($F($T(CS00442),"CS")>0:1,1:0),"|",$S($F($T(CS00442),"CS00442")>0:1,1:0),"|",$L($T(CS00442)),!
 Q

CS00443 ; id: C-S02-0443 origin: hand stratum: S2
 ; TEXT full line measures
 W "C-S02-0443: ",$T(CS00443),"|",$A($T(CS00443)),"|",$E($T(CS00443),$L($T(CS00443))),!
 Q

CS00444 ; id: C-S02-0444 origin: hand stratum: S2
 ; STACK compound predicates
 W "C-S02-0444: ",$ST>0&$ST<1000,"|",$ST>0!0,"|",1=1,!
 Q

CS00445 ; id: C-S02-0445 origin: hand stratum: S2
 ; TEXT first line repeat
 W "C-S02-0445: ",$T(+1^CS00445),"|",$T(CS00445),"|",$ST,!
 Q

CS00446 ; id: C-S02-0446 origin: hand stratum: S2
 ; TEXT stability across calls
 W "C-S02-0446: ",$T(CS00446),"|",$T(+1^CS00446),"|",$T(+3^CS00446),!
 Q

CS00447 ; id: C-S02-0447 origin: hand stratum: S2
 ; STACK self comparison
 W "C-S02-0447: ",$ST,"|",($ST=$ST),"|",($ST+1>$ST),!
 Q

CS00448 ; id: C-S02-0448 origin: hand stratum: S2
 ; TEXT token extraction
 W "C-S02-0448: ",$T(CS00448),"|",$P($T(CS00448)," ",1),"|",$P($T(CS00448)," ",2),!
 Q

CS00449 ; id: C-S02-0449 origin: hand stratum: S2
 ; TEXT prefix and STACK
 W "C-S02-0449: ",$T(CS00449),"|",$E($T(CS00449),1,6),"|",$ST>0,!
 Q

CS00450 ; id: C-S02-0450 origin: hand stratum: S2
 ; TEXT final offsets
 W "C-S02-0450: ",$T(CS00450),"|",$T(+1^CS00450),"|",$T(+4^CS00450),!
 Q
