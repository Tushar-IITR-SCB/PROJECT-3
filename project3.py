import sys

PM, PX = -1000, 1000
LM, LX = 50, 400
pos = range(PM, PX + 1)
lens = range(LM, LX + 1)
M = [[0] * (PX - PM + 1) for _ in lens]
for line in sys.stdin:
    line = line.strip()
    if not line:
        continue
    p, l = map(int, line.split())
    if PM <= p <= PX and LM <= l <= LX:
        M[l - LM][p - PM] += 1
print("length\t" + "\t".join(map(str, pos)))

for i, L in enumerate(lens):
    print(L, *M[i], sep="\t")
