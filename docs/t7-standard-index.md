# Rubicon T-7: X11.1-1995 governing-clause index (executed 2026-12-06)

Status: EXECUTED (register E-0011). This document maps every
element of the compared language surface (T-1 extension
inventory) to its governing clause in ANSI/MDC X11.1-1995, with
a per-page provenance pin for byte verification.

Copyright care: this file records clause numbers, clause titles,
page locators, and hashes only. The standard text itself stays at
its source (MDC copyright); quotations are single short sentences
with attribution.

## 1. The standard pin (B1)

- Normative document: ANSI/MDC X11.1-1995, American National
  Standard for Information Systems - Programming Languages -
  M[UMPS]. ISO/IEC 11756:1999 is its ISO twin; section numbering
  runs on in the ISO version, so ANSI clause numbers are used
  throughout this index.
- Copy pinned: the 1995-edition text as published in "The
  Annotated M[UMPS] Standards" (standard text copyright 1977-2023
  MUMPS Development Committee; annotations copyright Ed de Moel /
  Jacquard Systems Research), deployed at
  https://mumps-dev.github.io/jsr/Demo/AnnoStd
  - Repository: mumps-dev/mumps-dev.github.io (public), default
    branch, commit 4ad2a112c8a11dc94a2075079eafa3d4b486dba1
    (HEAD at retrieval, 2026-12-06 UTC).
  - Per-clause files: jsr/Demo/AnnoStd﹖Frame=Main&Page=<ID>
    &Edition=1995.html, one per clause page. The separator
    before "Frame" is U+FE56, the site's flattened query
    separator; "Edition=1995" selects the 1995-edition text
    (the same page IDs without an Edition parameter can carry
    annotation-only or other-edition content and MUST NOT be
    used for pins).
  - Byte verification: every file's git blob SHA1 is recorded
    below; re-verify any page with:
    curl -s "https://raw.githubusercontent.com/mumps-dev/\
mumps-dev.github.io/main/jsr/Demo/AnnoStd﹖Frame=Main&Page=<ID>\
&Edition=1995.html" | git hash-object --stdin
  - Table-of-contents inventory: AnnoStd﹖Frame=Menu.html,
    git blob SHA1 87d4fe9b8e4026be10cab62c5232c2b9cdf8cce5.
- Access note: the MDC host (71.174.62.16/Demo/AnnoStd) refuses
  automated access; the PI directed use of the GitHub Pages
  deployment of the same Annotated Standards (E-0011).
- Non-normative finding aids (NOT pins): Marshall, "The 1995
  Standard MUMPS Pocket Guide" (5th ed., 2010, Vista Expertise
  Network; text extraction only, PDF bytes unpinned); Newman's
  MUMPS V1 documentation (mumps.sourceforge.net/docs.html, BSD);
  the "M[UMPS] by Example" pages inside AnnoStd (Ed de Moel,
  ISBN 0-918118-42-5), including the a901xxx operator pages.

## 2. X11.1-1995 structure map (Section 1 clauses)

| Clause | Title | AnnoStd page | Git blob SHA1 |
|---|---|---|---|
| 1 | Scope | a101001 | f11fbe1f2be66bea9bde5cb2658cfde87e283e4b |
| 2 | Normative references | a102001 | 643f181a02fec234752b3ef6c3ea51e99a38d0b3 |
| 3 | Conformance (3.1 implementations) | a103001 | 8a6333e53bb8da2bd0ae3e7219587588ba7bd7b0 |
| 4 | Definitions | a104001 | 8a3aebc5a6c75219afa74ab634b83b6c450c9fa6 |
| 5 | Metalanguage description | a105001 | 97dcedac1cd87ff5a8f69f67b0000c1832ae3a81 |
| 6 | Routine (6.3 routine execution) | a106001 / a106009 | 9b570c98da09560f581e5db88c2f131aa586a157 / 8fb5493e2a596fe14b6f739fd9c26035dad008a9 |
| 7 | Expression (7.1 expression atom, 7.2 expression tail) | a107001 / a107002 / a107190 | 1fbfbd7f2711de720ca0ceceb2e40fba1dfd6059 / b73a2bb93d8a25481879cf152e623a205aca915c / 00c70810d170ead069fddc88fab1dfdcf1ec5f15 |
| 8 | Commands (8.1 general rules, 8.2 definitions) | a108001 | 6b1b0d41a2058d357f405cf0ca07f42e26a80eb8 |
| 9 | Character set profile | a109001 | 74b2be3e031953c51ae7230d0193145dbcd8fb96 |

Separate sections of the same document: Section 2, M Portability
Requirements (a200001); Section 3, X3.64 Binding (a300001).

Clause-7 substructure used by the element tables: 7.1.2 variable
name glvn (a107007, c68bf1a6aed7129ed4c2457864e15d68908d5021);
7.1.2.1 lvn (a107008, a0de08b5e99bc6a3ee89c6e9612fb10cf6b1b956);
7.1.2.4 gvn (a107011, 1f483951f1971a8ab183a3e40d4362397e4c6e28);
7.1.3 ssvn (a107012, 1bf5971367a3c563eb00c60a905e67d12f9feecd);
7.1.4.10 intrinsic special variable names svn (a107057,
90ad2b6d45768bc8f45d75c35aa2150bd6a78390); 7.1.4.11 unary
operator (a107080, d1433c3f46d3f3e8be405fce3668a52080af1327);
7.1.5 intrinsic function (a107082,
a48bbb335412810af541654a6fc1ad2f99d39f37).

## 3. Commands (T-1 list: 22 command tokens + comment)

| Element | X11.1-1995 clause | Page | Git blob SHA1 |
|---|---|---|---|
| ; (comment) | 8.1.2 | a108003 | da0d05c34bc85d92aa7a084fe1b368cab18bb7b7 |
| BREAK | 8.2.1 | a108024 | 7f0e8ebf66e9f72ddc867f473f74ec127724185e |
| CLOSE | 8.2.2 | a108025 | 52178b4ffd032c7776cedb42ee8ddbb1bbdaa9ab |
| DO | 8.2.3 | a108026 | c7878611e4cc764a442a24e3ac808ea5ebd4cbaa |
| ELSE | 8.2.4 | a108027 | 6a09c69820eac96ad5bf5c2bc3730d727289df5f |
| FOR | 8.2.5 | a108031 | 0099bc953e2d96fe65512207ae4e6e65ff1fff91 |
| GOTO | 8.2.6 | a108032 | 591352768e0b34e85346344cb155c43a6c772519 |
| HALT | 8.2.7 | a108033 | b2a783961325e51d95b8d587fc5e0f436ca5814b |
| HANG | 8.2.8 | a108034 | ce0f52505b3eb9bf03b855fec456ae2d8fb54090 |
| IF | 8.2.9 | a108035 | 459e3292b90650ed8ca9bced3fb5cdd04263c9c0 |
| JOB | 8.2.10 | a108036 | 86e780228c0683c58497ab2b85be3cb4053d80eb |
| KILL | 8.2.11 | a108037 | ee82271509ec57406eddf86eed73673dab6b55d2 |
| LOCK | 8.2.12 | a108040 | f06b1d5fd1e859b5580134bc1695b6ea0f979f99 |
| MERGE | 8.2.13 | a108041 | 2eaad6e70776fd21aaaacd69b2e397984a52997c |
| NEW | 8.2.14 | a108042 | 375a54354718ae18047d2f6efc96f4808c63454a |
| OPEN | 8.2.15 | a108043 | 7964ee0cbd56d2b235b1507dd61fb30c9f1ef54a |
| QUIT | 8.2.16 | a108044 | 8793e9274fd708561a001d6e1d63a164810d9546 |
| READ | 8.2.17 | a108045 | 4e4750f3848176fa5bf4a588c07564ffb25dd8c4 |
| SET | 8.2.18 | a108048 | 7b0193fd76c1593cd0c79ac96bd1fed4db7f787b |
| USE | 8.2.23 | a108054 | 2d2101d14eba7b1709b434d0d24b98dbb22243cd |
| VIEW | 8.2.24 | a108055 | 8a369646f369affadc5fabeb61970486abbec766 |
| WRITE | 8.2.25 | a108056 | 97fd62ac3ac16adb1a20fb885a0d32fa068fb695 |
| XECUTE | 8.2.26 | a108057 | 4835f8c7041409d90b3ed13e17147d9b70aa1d8b |

Clause numbers 8.2.19-8.2.22 belong to the THEN/transaction-
family commands (THEN, TCOMMIT, TRESTART, TROLLBACK, TSTART in
the AnnoStd TOC), which RSM does not implement per its
conformance clause; their individual assignments are not pinned
here because they are outside the compared surface.

General command clauses governing all commands:
8.1 general command rules (a108001,
6b1b0d41a2058d357f405cf0ca07f42e26a80eb8); 8.1.3 command
argument indirection (a108004,
b03f94e51d20872f6bf0f7fac4ee19163e2f2614); 8.1.4 postconditional
(a108005, dbeda467cff485b5c2d9ccf3fb8d3140ddeae428); 8.1.5
command timeout (a108008,
79f29dcc7ba5eee3480d22a1d1c83df6cd03574a); 8.1.6.1 entry
reference (a108010, c536ac0bda5437565b40e8a7756fd446ccf1c3f4);
8.1.7 parameter passing (a108014,
f2b143576913c2d69db1326e788736b859f123ca).

## 4. Intrinsic functions (T-1 list: 24; 22 governed)

| Element | X11.1-1995 clause | Page | Git blob SHA1 |
|---|---|---|---|
| $ASCII | 7.1.5.1 | a107084 | 6e7c01e7bcf21f1813e89289c58439953c4b58a0 |
| $CHAR | 7.1.5.2 | a107085 | e3cc2224ee54bed94b3ce9ff9642f6cb39a1512e |
| $DATA | 7.1.5.3 | a107086 | e6638e57ef63fe91a30cf7320522bf0fe2ea56b7 |
| $EXTRACT | 7.1.5.4 | a107089 | 1b440f9bca9012c10ada5f058dc44846214f9f84 |
| $FIND | 7.1.5.5 | a107090 | 2e331f5414c106ca6f88d75b4bab0b048ec79c49 |
| $FNUMBER | 7.1.5.6 | a107091 | 4669bddfc9769a358495f96b7addddbb0183644f |
| $GET | 7.1.5.7 | a107092 | 177c92a7ac277c261dd49fb9ac016484378c5297 |
| $JUSTIFY | 7.1.5.8 | a107094 | dc3fb0b450c5dd67091b28bdb51189cdb7d4d784 |
| $LENGTH | 7.1.5.9 | a107095 | e8ee709fe4bf6af0fab1d968497bd48fdeb4fce4 |
| $NAME | 7.1.5.10 | a107098 | 5605a85023ea052735115a1135ce14eaf2448fa3 |
| $ORDER | 7.1.5.11 | a107100 | c020aa22af9d3c3defa00b038d6aa0dba4bded04 |
| $PIECE | 7.1.5.12 | a107101 | a0f843c25b0011523d711b5c505bb6982dfb54ca |
| $QLENGTH | 7.1.5.13 | a107102 | 9751ae4cf13ebea6eb4c4a6a5df026d40cce8bef |
| $QSUBSCRIPT | 7.1.5.14 | a107103 | 3e63a50cda9f869bb894f43435b8c300332d9387 |
| $QUERY | 7.1.5.15 | a107104 | f0d211c4b4ee3391598c29631f6922a5d19e6da9 |
| $RANDOM | 7.1.5.16 | a107105 | 83a3ebb0d4e01057e2669ee1f4ca66a5852267d3 |
| $REVERSE | 7.1.5.17 | a107106 | 3eebeb52aa739cf9556611aa41b6702f409b8d39 |
| $SELECT | 7.1.5.18 | a107107 | 7ff177253fb996710636bfb627e083eef7299c22 |
| $STACK | 7.1.5.19 | a107108 | b2e5888bc62d7016cc00124fcb8f4f2770d2c779 |
| $TEXT | 7.1.5.20 | a107109 | 108ac10fb58dfabfd2fc74e69b0bfae6e6f9dd05 |
| $TRANSLATE | 7.1.5.21 | a107111 | d4c9c00c9d96835842302da12ff5b7dc1bddf9ac |
| $VIEW | 7.1.5.22 | a107112 | bcda138ba7a9f084eb9ff88217799ffcd77970aa |

$INCREMENT and $NEXT have no governing clause; see section 8.

## 5. Intrinsic special variables (T-1 list: 17)

All intrinsic special variables are governed by clause 7.1.4.10,
"Intrinsic special variable names svn"; each variable's normative
text is presented on its own AnnoStd page under that clause.

| Element | Clause | Page | Git blob SHA1 |
|---|---|---|---|
| $DEVICE | 7.1.4.10 | a107058 | f14493fb35275cb7350dd253c4593f241e3de051 |
| $ECODE | 7.1.4.10 | a107059 | c09061c0f4fefbdd39a3f50afb12eb159bfb64b4 |
| $ESTACK | 7.1.4.10 | a107060 | ee379f5e1f1944ffee8f14e1e95b7ba9d393137e |
| $ETRAP | 7.1.4.10 | a107061 | 129de9a168fb0f173be84cc95655583f6dd34a4c |
| $HOROLOG | 7.1.4.10 | a107062 | 7a395974a517b6d06497a4e348f55100b3181431 |
| $IO | 7.1.4.10 | a107063 | f73fe53369d1b2a319511915d91a0e08581beee3 |
| $JOB | 7.1.4.10 | a107065 | 914f4440477fab478876751de8030e1260d4cf5c |
| $KEY | 7.1.4.10 | a107066 | 7252c33d1a314632c2497416ee659d596c36ad5f |
| $PRINCIPAL | 7.1.4.10 | a107068 | 5079a05bb4ae4f15bee4299f93309a2e91f48d36 |
| $QUIT | 7.1.4.10 | a107069 | 1715f23de0b95de4d677b3de2ae47856446edd14 |
| $REFERENCE | none (see 8) | a107070 | afa5b530cb7aef1f7f06d3cf08964aa112748dc3 |
| $STACK | 7.1.4.10 | a107071 | c21198632e729282f00a968e538342421bae252d |
| $STORAGE | 7.1.4.10 | a107072 | 8c4147f76df18de1719c4688822e35d80dcaf136 |
| $SYSTEM | 7.1.4.10 | a107073 | 527fba69810c56e392ef66d0baf09aaf77825207 |
| $TEST | 7.1.4.10 | a107074 | 2e7d3dece78269a1297bc3aba1cc986ab99e8fc1 |
| $X | 7.1.4.10 | a107077 | 484662eb480815570da9f4ea36259c9c1eb5366 |
| $Y | 7.1.4.10 | a107078 | 2727e84672aeb5928ddaa444b99d74a8b2b55291 |

## 6. Structured system variables (T-1 list: 7)

| Element | X11.1-1995 clause | Page | Git blob SHA1 |
|---|---|---|---|
| ^$CHARACTER | 7.1.3.1 | a107013 | 243b9994f8bf14b851c6fa615651bbd2efe9abcb |
| ^$DEVICE | 7.1.3.2 | a107020 | 8375f69095c00aa0956ca2b6c25aa764868bed53 |
| ^$GLOBAL | 7.1.3.3 | a107027 | f4f68073f6108d754b345ab0b534b53949492481 |
| ^$JOB | 7.1.3.4 | a107029 | 12fd4becc177601b423d0949cbb2180411ac4c90 |
| ^$LOCK | 7.1.3.5 | a107039 | 014069d5e429fb494cff7e93a3d7c35ac87f7e69 |
| ^$ROUTINE | 7.1.3.6 | a107040 | 6c487f90e35a80cc5894484634557a90060b6ead |
| ^$SYSTEM | 7.1.3.7 | a107041 | 17ca170202466149fb5dc72b028af4059e558e7e |

## 7. Operators (T-1 list: 20 tokens)

| Element(s) | X11.1-1995 clause | Page | Git blob SHA1 |
|---|---|---|---|
| _ (concatenate) | 7.2.1.1 | a107192 | 5c0a7f23ceb41b37d1342f214b15b2ec9f0f6522 |
| + - * / \ # ** (arithmetic binary) | 7.2.1.2 | a107193 | 2d5c7410787e080459b69d7c4208583cf4b3686e |
| binaryop (the production listing them) | 7.2.1 | a107191 | 1732fe1d351c618ea7e4b6cd071a92240ab35ae5 |
| ' + - (unary: not, plus, minus) | 7.1.4.11 | a107080 | d1433c3f46d3f3e8be405fce3668a52080af1327 |
| exprtail (negation chaining) | 7.2 | a107190 | 00c70810d170ead069fddc88fab1dfdcf1ec5f15 |
| truthop | 7.2.2 | a107194 | d85eb845cf20a20898c00fb7bb4ba235db7a674e |
| = ] [ ]] (relational operators) | 7.2.2.1 | a107195 | 2537301266918210f9cd8d153501efc82730c6f3 |
| < > (numeric inequalities) | 7.2.2.2 | a107196 | 950ebfdf721a1231bbd8d4772e37589d2e6d69a8 |
| = ] [ ]] (string-relation semantics) | 7.2.2.3 | a107197 | b5da58b716c4081a5e74d45259aa521bd3511f50 |
| ! & (logical or / and) | 7.2.2.4 | a107198 | 400099e6eec2d4cff5d071e5c2f95118959b4f46 |
| ? (pattern match) | 7.2.3 | a107199 | 84d7e6985433205b475383c0f914f064a9335829 |
| @ (name indirection) | 7.1.2.1 lvn / 7.1.2.4 gvn | a107008 / a107011 | a0de08b5e99bc6a3ee89c6e9612fb10cf6b1b956 / 1f483951f1971a8ab183a3e40d4362397e4c6e28 |
| @ (command argument indirection) | 8.1.3 | a108004 | b03f94e51d20872f6bf0f7fac4ee19163e2f2614 |
| @ (XECUTE) | 8.2.26 | a108057 | 4835f8c7041409d90b3ed13e17147d9b70aa1d8b |

Note: the 7.2.2.1 relation production reads "relation ::= = ] [
]]"; the inequalities < and > are defined separately at 7.2.2.2.
The dual (negated) forms are governed by the same clauses
("'relation" at 7.2.2.1; "'&" and "'!" at 7.2.2.4).

## 8. RSM elements with no X11.1-1995 governing clause

Divergence-ledger seeds (each differs from a strict reading of
the standard; the corpus probes them):

- $INCREMENT: no X11.1-1995 clause; no AnnoStd 1995 page exists
  (page ID a107093 is absent from the 1995 edition). RSM declares
  it as an extension in its conformance clause (T-1 inventory B).
- $NEXT: introduced in X11.1-1977, removed in X11.1-1995
  (AnnoStd annotation: "Introduced in the 1977 ANSI M[UMPS]
  language standard; removed in the 1995 ANSI M[UMPS] language
  standard. This function is obsolete."). RSM implements it;
  its conformance clause does NOT declare it. Undeclared
  extension.
- $REFERENCE: not defined in X11.1-1995. The AnnoStd 1995 page
  carries the editor's note, "The definition of $REFERENCE is
  not included in this version of the standard." RSM implements
  it; its conformance clause does NOT declare it. Undeclared
  extension.

## 9. Count discrepancies in the T-1 inventory (flagged)

The T-1 extension inventory states "19 + comment" commands but
its own token list enumerates 22 command tokens plus comment;
it states 20 operators but its own token list enumerates 19.
The element lists are treated as canonical for T-7 (they match
the RSM language guide's sections); the counts are flagged here
for a future register correction entry, not changed unilaterally
(register discipline: corrections as new entries).
