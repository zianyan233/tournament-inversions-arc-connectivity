# Odd-size inversions and arc connectivity in tournaments

[Paper (PDF)](paper/main.pdf) · [LaTeX](paper/main.tex) · [Lean theorem](lean/TripleInversions.lean#L173) · [Exact check](verification/verify.py) · [Referee report](REVIEW.md)

**Yuanhongde Wang** · [zianyan233](https://github.com/zianyan233) · [ORCID 0009-0002-0915-1481](https://orcid.org/0009-0002-0915-1481) · Independent preprint

**Yes, six vertices suffice.** A tournament can have underlying minimum cut five and no 2-obstruction while every sequence of triple inversions fails to make it 2-arc-strong.

## Source question

Florian Hörsch and Lucas Picasarri-Arrieta, *Increasing Arc-Connectivity by Bounded- and Fixed-Size Inversions*, [MFCS 2026, §3, Question 17](https://doi.org/10.4230/LIPIcs.MFCS.2026.52). The full version retains the question as [Question 8.1 on page 48](https://arxiv.org/pdf/2604.22584v3#page=48). See [TARGET.md](TARGET.md) for the exact wording, definitions and search history.

## Why the example works

Put five vertices around a circle, each pointing to its next two clockwise neighbours. Add a sixth pointing to all five. Every underlying cut has at least five edges, so no part can meet the required cut size four in a 2-obstruction.

| Outdegrees | Source | Other five vertices | Sum |
| --- | ---: | --- | ---: |
| Initial | 5 | 2, 2, 2, 2, 2 | 15 |
| Forced by parity and 2-arc-connectivity | 3 | 2, 2, 2, 2, 2 | 13 |

Inverting a triple preserves every outdegree modulo two. A 2-arc-strong tournament on six vertices needs each outdegree between two and three. The forced sum contradicts the presence of 15 arcs. The parity invariant also appears in [Bang-Jensen et al., WG 2026](https://doi.org/10.4230/LIPIcs.WG.2026.7) for acyclicity.

For odd inversion size **p ≥ 3** with **n ≥ p + 2**, Theorem 2 of the paper gives more. At **n = 2k + 2** a tournament can be made k-arc-strong exactly when it has **k + 1** odd outdegrees. At **n ≥ 2k + 3** every tournament can be made k-arc-strong. The optimal bound for arbitrary digraphs remains undetermined here.

## Reproduce the checks

Use Bash, Python 3.10 or newer, Git and elan. The [manifest](lean/lake-manifest.json) pins Mathlib to `0df444a360eaa60ab8c11dca51a86af692955474` for Lean 4.33.1. Run from the root.

```sh
python3 verification/verify.py | diff -u verification/verify.log -
(cd lean && ./locked.sh lake exe cache get Mathlib.Algebra.BigOperators.Group.Finset.Basic Mathlib.Data.Fintype.Fin)
bash lean/audit.sh
(cd paper && pdflatex -halt-on-error main.tex && pdflatex -halt-on-error main.tex)
```

The cache command speeds up a fresh setup. The [wrapper](lean/locked.sh) serializes builds with the shared WSL lock. The [audit](lean/audit.sh) checks four axiom reports and refreshes [build.log](lean/build.log) on success.

* **Lean** proves the existential answer in Theorem 1, including the cut bound, absence of a 2-obstruction and infeasibility for every finite sequence. The proof uses only `propext`, `Classical.choice` and `Quot.sound`.
* **Python** independently represents inversions as bit masks on 15 unordered pairs. It row-reduces the 20 generators over the two-element field and checks every reachable orientation against the directed cut condition. The [log](verification/verify.log) records 1,024 orientations and 20,480 transitions.
* **Theorem 2** is proved in the paper and covered by the [independent AI review](REVIEW.md). Lean and Python cover the six-vertex answer.

AI assisted the mathematical development, writing, formalization and verification. This independent preprint has no claim of peer review or publication at the source venue.

[Status](STATUS.md) · [Proof notes](NOTES.md) · [MIT licence](LICENSE) · [Citation](CITATION.cff)
