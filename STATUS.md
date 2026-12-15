STATUS: SOLVED

Hörsch and Picasarri-Arrieta, [MFCS 2026, §3, Question 17](https://doi.org/10.4230/LIPIcs.MFCS.2026.52), also [arXiv:2604.22584v3, §8, Question 8.1](https://arxiv.org/pdf/2604.22584v3#page=48).

**Yes.** With p = 3, k = 2 and n = 6, add a source to a regular tournament on five vertices. The underlying minimum cut is 5, ruling out any tight part of a 2-obstruction. Inverting triples preserves the odd outdegree count of one. Every 2-arc-strong tournament of order six has three odd outdegrees.

Suggested repository slug is **tournament-inversions-arc-connectivity**.

## Verification

Run from the repository root with Bash, Python 3.10+ and elan.

~~~sh
python3 verification/verify.py | diff -u verification/verify.log -
(cd lean && ./locked.sh lake exe cache get Mathlib.Algebra.BigOperators.Group.Finset.Basic Mathlib.Data.Fintype.Fin)
bash lean/audit.sh
(cd paper && pdflatex -halt-on-error main.tex && pdflatex -halt-on-error main.tex)
~~~

The [locked Lake build](lean/build.log) passed under Lean 4.33.1 with Mathlib v4.33.1. Zero errors, warnings or proof placeholders. The four axiom reports for invariant, no_tight, impossible and question17 each list exactly propext, Classical.choice and Quot.sound. The final theorem proves the full existential answer over six vertices, quantifying over all finite inversion sequences. The paper's general tournament extension has a separate mathematical proof and independent [AI referee review](REVIEW.md). The extension is outside the Lean and Python checks.

The [exact Python check](verification/verify.log) verifies 62 nontrivial shores, 1,024 reachable orientations and closure under 20,480 transitions. None of the orientations is 2-arc-strong. See [TARGET.md](TARGET.md) for the search record through 15 December 2026. No prior solution surfaced in the sources checked. This is an independent AI-assisted preprint.
