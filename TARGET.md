# Problem source and scope

Florian Hörsch and Lucas Picasarri-Arrieta, [*Increasing Arc-Connectivity by Bounded- and Fixed-Size Inversions*](https://doi.org/10.4230/LIPIcs.MFCS.2026.52), MFCS 2026, LIPIcs 386, article 52. See [§3, Question 17](https://drops.dagstuhl.de/storage/00lipics/lipics-vol386-mfcs2026/html/LIPIcs.MFCS.2026.52/LIPIcs.MFCS.2026.52.html#Thmtheorem17) and [§8, Question 8.1 of the full version](https://arxiv.org/pdf/2604.22584v3#page=48).

## Quantifiers

Seek integers $p\ge3$, $k\ge1$ and a digraph $D$ of order $n\ge p+2$ such that:

1. Its underlying graph is at least $2k$-edge-connected.
2. No finite sequence of inversions of exactly $p$ vertices makes $D$ $k$-arc-strong.
3. Either $p$ is even or $D$ has no $k$-obstruction.

One witness suffices. The six-vertex tournament has odd $p$ and satisfies the second alternative of condition 3. The larger order hypothesis in the source's Theorem 5 is not a hypothesis of Question 17.

## Conventions

An inversion reverses every arc with both endpoints in the selected set. The number of inversions is unrestricted. Repeated inversions of the same set cancel in pairs since the operations commute. A directed graph is $k$-arc-strong precisely when every nonempty proper shore has at least $k$ outgoing arcs. Taking complements also gives the incoming condition.

A $k$-obstruction requires nonempty parts $X_1,\dots,X_r,Y$ partitioning the vertices. Write $X=\bigcup_i X_i$. Each $X_i$ has exactly $2k$ boundary edges, every pair across $X,Y$ has exactly one underlying edge, and $d_D^+(X)-|X||Y|/2$ is an odd integer. Here $d_D^+(X)$ counts outgoing arcs of the shore. The first condition alone rules out the obstruction in the witness.

## Related work

[Bang-Jensen et al., WG 2026](https://doi.org/10.4230/LIPIcs.WG.2026.7) use score parity in the context of acyclicity. See the [full version, §3](https://arxiv.org/pdf/2511.22562) for fixed-size tournament inversions. The question addressed here is about arc connectivity, not acyclicity.
