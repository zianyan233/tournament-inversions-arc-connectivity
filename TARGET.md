# Lane 07 target

Florian Hörsch and Lucas Picasarri-Arrieta, [Increasing Arc-Connectivity by Bounded- and Fixed-Size Inversions](https://doi.org/10.4230/LIPIcs.MFCS.2026.52), MFCS 2026, LIPIcs 386, article 52, §3, Question 17. The [proceedings HTML](https://drops.dagstuhl.de/storage/00lipics/lipics-vol386-mfcs2026/html/LIPIcs.MFCS.2026.52/LIPIcs.MFCS.2026.52.html#Thmtheorem17) reads verbatim, using the source's TeX for formulas,

> Are there integers $p\geqslant 3$ and $k\geqslant 1$ and a $2k$-edge-connected digraph $D$ on $n$ vertices with $n\geqslant p+2$ such that $D$ cannot be made $k$-arc-strong with $(=\!p)$-inversions and $p$ is even or $D$ is not a $k$-obstruction?

The [full version](https://arxiv.org/pdf/2604.22584v3#page=48), arXiv:2604.22584v3, §8, Question 8.1, asks the same question. We require infeasibility AND (even $p$ OR absence of a $k$-obstruction), as motivated by Theorems 4 and 5. The task is existential.

## Definitions checked against §§1 and 1.2

A digraph excludes parallel arcs and permits digons. Each move reverses all arcs within exactly $p$ vertices. The number of moves is unrestricted. Edge connectivity refers to the underlying graph $G$, counting both arcs of a digon as edges. Arc connectivity at least $k$ requires at least $k$ outgoing arcs for every nonempty proper vertex set.

A $k$-obstruction has a partition into nonempty parts $X_1,\ldots,X_r,Y$ with $X=\bigcup_i X_i$. Each $X_i$ has underlying cut size $2k$, each pair across $X,Y$ has exactly one underlying edge, and $d_D^+(X)-|X||Y|/2$ is an odd integer.

## Search record, 15 December 2026

Checked all 122 entries in the supplied existing_repos.txt and the six named lane exclusions. None concerns this question. Web and arXiv searches used the paper title, “fixed-size inversions” with arc connectivity, and “k-obstruction” with arc-strong tournaments, including a search after August 2026. The November v3 text retains the question. GitHub searches used LIPIcs.MFCS.2026.52, 2604.22584 with inversions, k-obstruction with arc-strong, and arc-connectivity with inversions in repository metadata. The hits inspected included the author's publication list and bibliographic records. No prior resolution was found in the indexed material. This check cannot exclude unindexed or unpublished work.

A second search explicitly covered 18 November through 15 December, including the authors' names and the term “arc-strong” with “fixed-size inversions”. Related [WG 2026 work](https://doi.org/10.4230/LIPIcs.WG.2026.7) already uses score parity and studies reachability for acyclicity. See [the full version, §§1.1.1 and 3](https://arxiv.org/pdf/2511.22562). The application to Question 17 is the subject of this note.
