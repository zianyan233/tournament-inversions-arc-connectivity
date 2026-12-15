"""Exact checks for MFCS 2026 Question 17. Python 3.10+, standard library."""
from itertools import combinations
from math import comb


def check(test, reason):
    if not test:
        raise AssertionError(reason)


def span_basis(masks):
    """Row reduction over GF(2). A mask records unordered pairs to toggle."""
    pivots = {}
    for x in masks:
        while x:
            i = x.bit_length() - 1
            if i not in pivots:
                pivots[i] = x
                break
            x ^= pivots[i]
    return list(pivots.values())


def verify():
    # Label 5 is the source. An edge bit is 1 if the larger label wins.
    n, k, p = 6, 2, 3
    vertices = range(n)
    pairs = list(combinations(vertices, 2))
    check(p >= 3 and k >= 1 and n >= p + 2, "size hypotheses")
    start = sum(1 << i for i, (u, v) in enumerate(pairs)
                if v == 5 or (u - v) % 5 in (1, 2))

    def arcs(mask):
        return [(v, u) if mask >> i & 1 else (u, v)
                for i, (u, v) in enumerate(pairs)]

    def scores(mask):
        wins = [0] * n
        for u, v in arcs(mask):
            wins[u] += 1
        return tuple(wins)

    def cut(mask, shore):
        return sum(u in shore and v not in shore for u, v in arcs(mask))

    d = scores(start)
    check(d == (2, 2, 2, 2, 2, 5), "initial scores")
    shores = [frozenset(s) for r in range(1, n) for s in combinations(vertices, r)]
    sizes = [cut(start, s) + cut(start, set(vertices) - s) for s in shores]
    check(len(sizes) == 2**n - 2 and min(sizes) > 2 * k, "tight cut")
    print(f"n={n} k={k} p={p} scores={d}")
    print(f"underlying cuts={len(sizes)} minimum={min(sizes)} tight={sizes.count(2*k)}")

    def parity(mask):
        return tuple(x % 2 for x in scores(mask))

    def move(s):
        return sum(1 << i for i, (u, v) in enumerate(pairs) if u in s and v in s)

    moves = [move(s) for s in combinations(vertices, p)]
    check(all(m.bit_count() == comb(p, 2) for m in moves), "move size")
    basis = span_basis(moves)
    orbit = {start}
    for row in basis:
        orbit |= {x ^ row for x in orbit}
    check(len(orbit) == 2**len(basis) == 1024, "orbit rank")
    check(all(x ^ m in orbit for m in moves for x in orbit), "closure")
    check(all(parity(x) == parity(start) for x in orbit), "parity")
    # Test the actual directed cuts independently of the score argument.
    strong = sum(all(cut(x, s) >= k for s in shores) for x in sorted(orbit))
    check(strong == 0, "reachable strong tournament")
    print(f"moves={len(moves)} rank={len(basis)} reachable={len(orbit)}")
    print(f"closed transitions={len(orbit)*len(moves)} parity violations=0")
    print(f"reachable {k}-arc-strong orientations={strong}")
    forced = tuple(k if a == k % 2 else k+1 for a in parity(start))
    check(sum(forced) == 13 < len(pairs), "score contradiction")
    print(f"forced scores={forced} total={sum(forced)} arcs={len(pairs)}")
    print("PASS")


if __name__ == "__main__":
    verify()
