# Odd-size inversions and arc connectivity in tournaments

[![Zenodo DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.25222208.svg)](https://doi.org/10.5281/zenodo.25222208) · [Version 1.0.0](https://github.com/zianyan233/tournament-inversions-arc-connectivity/releases/tag/v1.0.0)

**Yuanhongde Wang** · [ORCID](https://orcid.org/0009-0002-0915-1481) · Independent preprint

[Paper](paper/main.pdf) · [LaTeX](paper/main.tex) · [Lean proof](lean/TripleInversions.lean) · [Exact check](verification/verify.py) · [Reproduction](STATUS.md) · [Citation](CITATION.cff)

**Six vertices suffice.** There is a tournament with underlying minimum cut five and no 2-obstruction that cannot be made 2-arc-strong by any finite sequence of triple inversions.

## Problem source

Florian Hörsch and Lucas Picasarri-Arrieta, *Increasing Arc-Connectivity by Bounded- and Fixed-Size Inversions*, [MFCS 2026, §3, Question 17](https://drops.dagstuhl.de/storage/00lipics/lipics-vol386-mfcs2026/html/LIPIcs.MFCS.2026.52/LIPIcs.MFCS.2026.52.html#Thmtheorem17). The same question appears in the [full version, §8, Question 8.1](https://arxiv.org/pdf/2604.22584v3#page=48).

The question asks whether the stated conditions can fail to guarantee success for **some** legal choice of parameters. The example below answers yes with inversion size $p=3$, required arc connectivity $k=2$ and order $n=6$. See [definitions and scope](TARGET.md).

## The example

Place five vertices on a circle. Each points to its next two clockwise neighbours. Add a sixth vertex pointing to all five. Every nontrivial cut of the underlying complete graph has at least five edges. A 2-obstruction would require a cut of size four.

Reversing a triple preserves the parity of every outdegree. In a 2-arc-strong tournament, every vertex needs at least two incoming and two outgoing arcs. On six vertices the only possible outdegrees are therefore two and three.

| | Sixth vertex | Other five | Total |
|:--|--:|:--|--:|
| Initial outdegrees | 5 | 2, 2, 2, 2, 2 | 15 |
| Forced by parity and the degree bounds | 3 | 2, 2, 2, 2, 2 | 13 |

The sum must equal the number of arcs, which remains 15. This rules out every finite sequence of triple inversions.

## How far the argument extends

Theorem 2 concerns **tournaments** with $k\ge1$, odd $p\ge3$ and $n\ge p+2$. At $n=2k+2$, feasibility is equivalent to having exactly $k+1$ odd outdegrees. At $n\ge2k+3$, every such tournament is feasible. For each $k\ge2$ this order bound is sharp even at $p=3$. The optimal order bound for arbitrary digraphs is not determined here.

The Lean proof and exact Python check address Theorem 1, the complete existential answer. Theorem 2 has a [written proof](paper/main.pdf) only. The parity invariant is known from the [work of Bang-Jensen et al.](https://doi.org/10.4230/LIPIcs.WG.2026.7).

AI assisted the research, writing, formalization and [proof review](REVIEW.md). This preprint has not been peer reviewed. MFCS is the source of the question.

[Proof notes](NOTES.md) · [MIT licence](LICENSE)
