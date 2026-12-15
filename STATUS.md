# Scope and reproduction

Theorem 1 answers [MFCS 2026 Question 17](https://doi.org/10.4230/LIPIcs.MFCS.2026.52) affirmatively. Theorem 2 is a separate generalization for odd inversion sizes in tournaments. Only Theorem 1 is formalized.

## Exact enumeration

From the root of a fresh checkout, use Python 3.10 or newer with the standard library:

```sh
python3 verification/verify.py
```

Compare the output with [the reference log](verification/verify.log). The check enumerates all 62 nonempty proper shores of the starting tournament. The 20 exact-size triple moves have rank 10 over the field of two elements. The resulting orbit consists of 1,024 orientations and is closed under all 20,480 move applications. No orientation in it is 2-arc-strong.

## Formal proof

Use Git, elan and the checked-in [Lean 4.33.1 toolchain](lean/lean-toolchain) and [Mathlib manifest](lean/lake-manifest.json). The pinned Mathlib revision is `0df444a360eaa60ab8c11dca51a86af692955474`.

```sh
(cd lean && lake exe cache get)
bash lean/verify.sh
```

The verification script rebuilds the source in a scratch directory and checks the four reports from the separate audit module. The [proof](lean/TripleInversions.lean) uses a six-element vertex type. Its final theorem quantifies over every finite sequence of legal moves, including the empty sequence.

| Declaration in `TripleInversions` | What it checks |
|:--|:--|
| `invariant` | Every odd-size inversion preserves each outdegree modulo two. |
| `no_tight` | Every nontrivial underlying cut has at least five edges. |
| `impossible` | No reachable orientation of the witness is 2-arc-strong. |
| `question17` | All hypotheses and the conclusion of the existential question hold together. |

The [reference build](lean/axioms.log) lists only `propext`, `Classical.choice` and `Quot.sound` for the four declarations. These reports do not cover Theorem 2.

## Paper

With a LaTeX installation containing the packages used by [the source](paper/main.tex), run from the repository root:

```sh
cd paper
pdflatex -halt-on-error main.tex
pdflatex -halt-on-error main.tex
```
