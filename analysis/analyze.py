import csv, sys
sys.setrecursionlimit(100000)

roster = {}   # name -> (file, loc)
order = []
with open('/home/user/rubicon-t2t3/roster-canonical.tsv') as f:
    for row in csv.reader(f, delimiter='\t'):
        roster[row[1]] = (row[0], int(row[6]))
        order.append(row[1])

internal = set()
ext = {}
fanout = {n: set() for n in roster}
fanin = {n: set() for n in roster}
with open('/home/user/rubicon-t2t3/edges-final.tsv') as f:
    for row in csv.reader(f, delimiter='\t'):
        c, k = row[0], row[1]
        if c in roster and k in roster and c != k:
            internal.add((c, k))
            fanout[c].add(k); fanin[k].add(c)
        elif c in roster:
            fanout[c]  # externals counted below
            ext.setdefault(c, set()).add(k)

selfloops = {n for n in roster if (n, n) in internal or any(
    r[0]==n and r[1]==n for r in [])}
# recompute self-edges from raw file (they were excluded above)
selfe = set()
with open('/home/user/rubicon-t2t3/edges-final.tsv') as f:
    for row in csv.reader(f, delimiter='\t'):
        if row[0] == row[1] and row[0] in roster:
            selfe.add(row[0])

print(f"units: {len(roster)}  internal edges (excl self): {len(internal)}  self-recursive: {sorted(selfe)}")
iso = [n for n in roster if not fanout[n] and not fanin[n]]
print(f"isolated (no internal edges): {len(iso)} {sorted(iso)[:20]}")

# Tarjan SCC
idx = {}; low = {}; onstk = {}; stk = []; comp = {}; ccount = 0; counter = 0
def strong(v):
    global counter, ccount
    idx[v] = low[v] = counter; counter += 1
    stk.append(v); onstk[v] = True
    for w in fanout[v]:
        if w not in idx:
            strong(w); low[v] = min(low[v], low[w])
        elif onstk.get(w):
            low[v] = min(low[v], idx[w])
    if low[v] == idx[v]:
        ccount += 1
        comp[v] = ccount
        members = []
        while True:
            w = stk.pop(); onstk[w] = False; comp[w] = ccount; members.append(w)
            if w == v: break
for n in roster:
    if n not in idx: strong(n)

comp_members = {}
for n, c in comp.items(): comp_members.setdefault(c, []).append(n)
multi = {c: sorted(m) for c, m in comp_members.items() if len(m) > 1}
print(f"\nSCCs >1 member: {len(multi)}")
for c, m in sorted(multi.items(), key=lambda kv: -len(kv[1])):
    print(f"  SCC({len(m)}): {m}")

# Condensation + Kahn tranches (unit-level: seed = no unresolved internal deps)
cdep = {c: set() for c in comp_members}
for (a, b) in internal:
    if comp[a] != comp[b]: cdep[comp[b]].add(comp[a])
level = {}
def clevel(c):
    if c in level: return level[c]
    lv = 0 if not cdep[c] else max(clevel(d) for d in cdep[c]) + 1
    level[c] = lv; return lv
for c in comp_members: clevel(c)
tranches = {}
for n in roster: tranches.setdefault(level[comp[n]], []).append(n)
print(f"\nDependency tranches (condensation levels): {len(tranches)}")
tl = 0
for lv in sorted(tranches):
    m = sorted(tranches[lv], key=lambda n: -roster[n][1])
    loc = sum(roster[n][1] for n in m)
    print(f"T{lv}: {len(m)} units, {loc} LOC  -- {', '.join(m[:8])}{'...' if len(m)>8 else ''}")
    tl += loc
print(f"total LOC in tranches: {tl}")

print("\nTop fan-in (most-called):")
for n in sorted(roster, key=lambda n: -len(fanin[n]))[:12]:
    print(f"  {n}: in={len(fanin[n])} out={len(fanout[n])} loc={roster[n][1]} ({roster[n][0]})")
print("Top fan-out:")
for n in sorted(roster, key=lambda n: -len(fanout[n]))[:12]:
    print(f"  {n}: out={len(fanout[n])} in={len(fanin[n])} loc={roster[n][1]}")

with open('/home/user/rubicon-t2t3/tranches.txt','w') as f:
    for lv in sorted(tranches):
        f.write(f"== T{lv} ==\n")
        for n in sorted(tranches[lv], key=lambda n: roster[n][0]):
            f.write(f"{n}\t{roster[n][0]}\t{roster[n][1]}\n")
