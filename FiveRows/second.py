"""Finite data for the upper-diagonal section of paper.tex. Run python -B second.py (stdlib only).

The imports first run all the checks of structure.py. Here the exploration
keeps the first four cost levels, including zero multiplicities.
"""
from collections import Counter
from pathlib import Path
import json
from structure import B, C, E, H, I, N, S, Z, check, core, label, q


def counts(entry):
    # Use only starting marks 0..9 for oriented returns and suffixes.
    layer = Counter()
    if entry:
        for b in C:
            layer[I[label(Z, b)], q(b)] += 1
    else:
        for u in core:
            j = S[u][2]
            if j < 10:
                for v, w in E[u]:
                    layer[v, H[j] + w] += 1
    # Distance to each vertex, stopping upon the first hit of a mark.
    dist = [None]*N
    for (i, a) in layer:
        if dist[i] is None or a < dist[i]:
            dist[i] = a
    for _ in range(N):
        old = dist.copy()
        for i, val in enumerate(old):
            if val is None or S[i][2] >= 0:
                continue
            for j, w in E[i]:
                if dist[j] is None or val + w < dist[j]:
                    dist[j] = val + w
        if dist == old:
            break
    else:
        raise AssertionError("distances failed to stabilize")
    hit, stop = Counter(), Counter()
    while layer:
        nxt = Counter()
        for (i, a), m in layer.items():
            if a > dist[i] + 3:
                continue
            _, need, j = S[i]
            if j >= 0:
                hit[a-H[j]] += m
                continue
            if need == Z:
                stop[a] += m
            for v, w in E[i]:
                if a+w <= dist[v]+3:
                    nxt[v, a+w] += m
        layer = nxt

    def first_four(c):
        m = min(c)
        return m, tuple(c[m+t] for t in range(4))

    return first_four(hit), first_four(stop)


P, _ = counts(True)
D, X = counts(False)
check(P == (6, (2, 8, 10, 24)))
check(D == (2, (1, 0, 1, 11)))
check(X == (11, (1, 4, 5, 12)))
print("First four cost levels (minimum, multiplicities):", P, D, X)

# Each row gives prefix cost, last mark and the complete prefix.
caps = [(6, 6, (39, 82, 91, 10)),
        (7, 2, (93, 91, 28)),
        (7, 2, (91, 91, 28)),
        (7, 4, (93, 82, 37, 30, 84)),
        (7, 6, (18, 164, 9, 39, 82, 91, 10))]


def follow(s, word):
    for c in word:
        b, need, j = s
        check(j < 0 and all(x >= y for x, y in zip(c, need)))
        s = label(b, c)
    return s


prefixes, suffixes = set(), set()
for a, i, codes in caps:
    w = tuple(C[x] for x in codes)
    check(len(w) == (4 if a == 6 else i+1))
    for t in (0, 10):
        z = w if t == 0 else tuple(b[::-1] for b in w)
        check(follow(label(Z, z[0]), z[1:])[2] == i+t)
        check(sum(map(q, z))-H[i+t] == a)
        prefixes.add((a, z))
    # Reverse, consuming the two starting columns as the starting mark.
    j = (17-i) % 20
    check((w[-1], w[-2]) == (B[j], B[(j+1) % 20]))
    x = w[:-2][::-1]
    if j >= 10:
        j -= 10
        x = tuple(b[::-1] for b in x)
    start = label(B[j], B[j+1])
    check(start[2] == j and x)
    check(x[0] != B[(j+2) % 20])
    check(all(u >= v for u, v in zip(x[0], start[1])))
    final = follow(label(B[j+1], x[0]), x[1:])
    check(final[1] == Z and final[2] < 0)
    check(sum(map(q, x))+H[j] == a+5)
    suffixes.add((a+5, j, x))
check(len(prefixes) == 10 and len(suffixes) == 5)
source = label(B[1], B[2])
target = label(B[6], B[7])
check(source[2] == 1 and target[2] == 6 and B[7] == C[10])
check((I[target], q(C[10])) in E[I[source]])
check(H[1]+q(C[10])-H[6] == 2)
print("All extremal prefixes, suffixes and the one-step return verified.")

for a, i, u in caps:
    for b, h, v in caps:
        eps = a+b-12
        if eps > 1:
            continue
        gap = (17-i-h) % 10
        check(len(u) + len(v)-2 + gap == 11+3*eps)
        check((1-i) % 10 + 1 + (17-6-h) % 10 == gap+6)

# Sanity check the second coefficient on all ten optimal polynomials.
# Values of t start two periods beyond the shortest leading list here.
rows = json.loads(Path(__file__).with_name("results.json").read_text())["rows"]
for r, b, row, _ in rows:
    e = 10*((23*b+26)//10)-23*b
    k, eps = divmod(e-17, 2)
    c = 2 if eps == 0 else 16
    check(row[k] == c)
    check(b == 11+3*eps+6*k+20)
    if k:
        # Translate binom(t,k) from t=0 to t=2.
        check(row[k-1] == (50+4*k if eps == 0 else 90+54*k) + 2*c)
print("Leading and subleading coefficients agree with all ten optimal rows.")

