BEGIN {
  FS = "	"
  DEF["__linux__"] = 1; DEF["NDEBUG"] = 1; DEF["BUILD_INFO"] = 1
  DEF["S_ISWHT"] = 1; DEF["_DEFAULT_SOURCE"] = 1; DEF["_FILE_OFFSET_BITS"] = 64
  DEF["__STDC__"] = 1
  KEY["if"] = 1; KEY["while"] = 1; KEY["for"] = 1; KEY["switch"] = 1
  KEY["return"] = 1; KEY["sizeof"] = 1; KEY["defined"] = 1; KEY["do"] = 1
  KEY["case"] = 1; KEY["else"] = 1
  ppD = 0; CURF = ""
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
function evalexpr(e,    v) {
  S = subdefs(e); P = 1
  if (length(S) == 0) return 0
  v = por()
  return v
}
{
  if (FILENAME == RPATH) {
    RU = RU + 1
    Rname[RU] = $2; Rfile[RU] = $1; Rstart[RU] = $3 + 0; Ropen[RU] = $4 + 0; Rend[RU] = $5 + 0
  } else {
    if (FILENAME != CURF) {
      CURF = FILENAME; NU = 0
      for (i = 1; i <= RU; i++) {
        if (Rfile[i] == SRCF) { NU = NU + 1; UN[NU] = i }
      }
    }
    line = $0
    if (line ~ /^[ \t]*#[ \t]*(if|ifdef|ifndef|elif|else|endif)/) {
      d = line; gsub(/^[ \t]*#[ \t]*/, "", d)
      match(d, /^[a-z]+/); kw = substr(d, 1, RLENGTH); rest = substr(d, RLENGTH + 1)
      gsub(/[ \t]/, "", rest)
      if (kw == "if" || kw == "elif") {
        val = evalexpr(rest)
        if (kw == "if") { ppD = ppD + 1; ppT[ppD] = val; ppA[ppD] = ((ppD == 1 ? 1 : ppA[ppD - 1]) && val) }
        else { nt = (!ppT[ppD] && val); ppA[ppD] = ((ppD == 1 ? 1 : ppA[ppD - 1]) && nt); ppT[ppD] = (ppT[ppD] || val) }
      } else if (kw == "ifdef" || kw == "ifndef") {
        nm = rest; gsub(/\(.*/, "", nm)
        if (kw == "ifdef") expr = "defined(" nm ")"; else expr = "!defined(" nm ")"
        val = evalexpr(expr)
        ppD = ppD + 1; ppT[ppD] = val; ppA[ppD] = ((ppD == 1 ? 1 : ppA[ppD - 1]) && val)
      } else if (kw == "else") {
        ppA[ppD] = ((ppD == 1 ? 1 : ppA[ppD - 1]) && !ppT[ppD]); ppT[ppD] = 1
      } else if (kw == "endif") {
        ppD = ppD - 1
      }
    } else if (line ~ /^[ \t]*#/) {
      # other preprocessor lines: skip
    } else {
      live = 1
      for (k = 1; k <= ppD; k++) live = (live && ppA[k])
      if (live) {
        u = 0
        for (i = 1; i <= NU; i++) {
          ui = UN[i]
          if (FNR >= Rstart[ui] && FNR <= Rend[ui]) u = ui
        }
        if (u > 0 && FNR > Ropen[u]) {
          m = length(line); j = 1; prev = ""
          while (j <= m) {
            ch = substr(line, j, 1)
            if (ch ~ /[A-Za-z_]/) {
              id = ""
              while (j <= m && substr(line, j, 1) ~ /[A-Za-z0-9_]/) { id = id substr(line, j, 1); j = j + 1 }
              q = j
              while (q <= m && substr(line, q, 1) ~ /[ \t]/) q = q + 1
              if (substr(line, q, 1) == "(") {
                if (! (id in KEY) && prev != "." && prev != ">") {
                  key = Rname[u] SUBSEP id
                  E[key] = E[key] + 1
                }
              }
              prev = id
            } else {
              if (ch !~ /[ \t]/) prev = ch
              j = j + 1
            }
          }
        }
      }
    }
  }
}
END {
  for (k in E) {
    split(k, a, SUBSEP)
    print a[1] "\t" a[2] "\t" E[k]
  }
}
