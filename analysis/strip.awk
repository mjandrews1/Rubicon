BEGIN { inc = 0; ins = 0; inch = 0 }
{
  line = $0; out = ""; i = 1; n = length(line)
  while (i <= n) {
    c = substr(line, i, 1); c2 = substr(line, i, 2)
    if (inc == 1) {
      if (c2 == "*/") { inc = 0; i = i + 2 } else { i = i + 1 }
    } else if (ins == 1) {
      if (c == "\"") { ins = 0; i = i + 1 }
      else if (c == "\\") { i = i + 2 } else { i = i + 1 }
    } else if (inch == 1) {
      if (c == "'") { inch = 0; i = i + 1 }
      else if (c == "\\") { i = i + 2 } else { i = i + 1 }
    } else {
      if (c2 == "/*") { inc = 1; i = i + 2 }
      else if (c2 == "//") { i = n + 1 }
      else if (c == "\"") { ins = 1; i = i + 1 }
      else if (c == "'") { inch = 1; i = i + 1 }
      else { out = out c; i = i + 1 }
    }
  }
  print out
}
