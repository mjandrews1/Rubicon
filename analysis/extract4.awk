BEGIN {
  DEF["__linux__"] = 1; DEF["NDEBUG"] = 1; DEF["BUILD_INFO"] = 1
  DEF["S_ISWHT"] = 1; DEF["_DEFAULT_SOURCE"] = 1; DEF["_FILE_OFFSET_BITS"] = 64
  DEF["__STDC__"] = 1
  depth = 0; cand = ""; fname = ""; fstart = 0; ppD = 0
}
function subdefs(e,    m, nm, r) {
  while (match(e, /defined[ \t]*\([ \t]*[A-Za-z_][A-Za-z0-9_]*[ \t]*\)/)) {
    m = substr(e, RSTART, RLENGTH); nm = m
    gsub(/defined/, "", nm); gsub(/\(/, "", nm); gsub(/\)/, "", nm); gsub(/[ \t]/, "", nm)
    r = (nm in DEF) ? 1 : 0
    e = substr(e, 1, RSTART - 1) r substr(e, RSTART + RLENGTH)
  }
  while (match(e, /[A-Za-z_][A-Za-z0-9_]*/)) {
    nm = substr(e, RSTART, RLENGTH)
    r = (nm in DEF) ? DEF[nm] : 0
    e = substr(e, 1, RSTART - 1) r substr(e, RSTART + RLENGTH)
  }
  return e
}
function sk() { while (P <= length(S) && substr(S, P, 1) ~ /[ \t]/) P = P + 1 }
function pprim(    c, v) {
  sk(); c = substr(S, P, 1)
  if (c == "(") { P = P + 1; v = por(); sk(); if (substr(S, P, 1) == ")") P = P + 1; return v }
  if (c == "!") { P = P + 1; return (pprim() == 0) }
  v = ""
  while (P <= length(S) && substr(S, P, 1) ~ /[0-9]/) { v = v substr(S, P, 1); P = P + 1 }
  return v + 0
}
function peq(    l, op, r) {
  l = pprim(); sk()
  if (substr(S, P, 2) == "==" || substr(S, P, 2) == "!=") {
    op = substr(S, P, 2); P = P + 2; r = pprim()
    if (op == "==") l = (l == r); else l = (l != r)
  }
  return l
}
function pand(    l) {
  l = peq(); sk()
  while (substr(S, P, 2) == "&&") { P = P + 2; l = (l && peq()); sk() }
  return l
}
function por(    l) {
  l = pand(); sk()
  while (substr(S, P, 2) == "||") { P = P + 2; l = (l || pand()); sk() }
  return l
}
function evalexpr(e,    v) {
  S = subdefs(e); P = 1
  if (length(S) == 0) return 0
  v = por()
  return v
}
{
  line = $0
  if (line ~ /^[ \t]*#[ \t]*(if|ifdef|ifndef|elif|else|endif)/) {
    d = line; gsub(/^[ \t]*#[ \t]*/, "", d)
    match(d, /^[a-z]+/); kw = substr(d, 1, RLENGTH); rest = substr(d, RLENGTH + 1)
    gsub(/[ \t]/, "", rest)
    if (kw == "if" || kw == "elif") {
      val = evalexpr(rest)
      if (kw == "if") { ppD = ppD + 1; ppT[ppD] = val; ppA[ppD] = ((ppD == 1 ? 1 : ppA[ppD - 1]) && val) }
      else {
        if (ppD < 1) { print "PP-WARN elif-without-if at " NR > "/dev/stderr" }
        else { nt = (!ppT[ppD] && val); ppA[ppD] = ((ppD == 1 ? 1 : ppA[ppD - 1]) && nt); ppT[ppD] = (ppT[ppD] || val) }
      }
    } else if (kw == "ifdef" || kw == "ifndef") {
      nm = rest; gsub(/\(.*/, "", nm)
      if (kw == "ifdef") expr = "defined(" nm ")"; else expr = "!defined(" nm ")"
      val = evalexpr(expr)
      ppD = ppD + 1; ppT[ppD] = val; ppA[ppD] = ((ppD == 1 ? 1 : ppA[ppD - 1]) && val)
    } else if (kw == "else") {
      if (ppD < 1) { print "PP-WARN else-without-if at " NR > "/dev/stderr" }
      else { ppA[ppD] = ((ppD == 1 ? 1 : ppA[ppD - 1]) && !ppT[ppD]); ppT[ppD] = 1 }
    } else if (kw == "endif") {
      if (ppD < 1) { print "PP-WARN endif-without-if at " NR > "/dev/stderr" }
      else { ppD = ppD - 1 }
    }
  } else if (line ~ /^[ \t]*#/) {
    # non-directive preprocessor line (include, define, pragma): skip
  } else {
    live = 1
    for (k = 1; k <= ppD; k++) live = (live && ppA[k])
    if (live) {
      m = length(line); j = 1
      while (j <= m) {
        ch = substr(line, j, 1)
        if (depth > 0) {
          if (ch == "{") depth = depth + 1
          if (ch == "}") {
            depth = depth - 1
            if (depth == 0) {
              if (fname != "") {
                gsub(/\t/, "  ", fname)
                print F "	" fname "	" fstart "	" fopen "	" NR
                fname = ""
              }
            }
          }
          j = j + 1
        } else {
          if (ch == ";") { cand = ""; j = j + 1 }
          else if (ch == "{") {
            if (cand ~ /\(/ && cand !~ /;/) { fname = cand; fstart = candstart; fopen = NR }
            else { fname = "" }
            cand = ""
            depth = 1
            j = j + 1
          }
          else if (ch == "}") { cand = ""; j = j + 1 }
          else {
            if (cand == "" && ch ~ /[ \t]/) { j = j + 1 }
            else {
              if (cand == "") candstart = NR
              cand = cand ch
              j = j + 1
            }
          }
        }
      }
    }
  }
}
END { if (ppD != 0) print "PP-WARN unclosed-conditional eof ppD=" ppD > "/dev/stderr" }
