# Verification

No result depends on a computer calculation. The evidence for the theorems is the proofs in the paper. AI systems reviewed the proofs in contexts separate from the ones that wrote them, and [audit/README.md](audit/README.md) lists what each review covered, what it found and what was changed. No independent human expert has examined them.

## What the proofs rest on

The nonabelian odd-order case with $p\ge5$ uses Theorem 2.3 and Corollary 1.3 of [DeVos, The structure of critical product sets](https://arxiv.org/abs/1301.0096); the abelian case uses Kneser's theorem instead. The odd-order case uses the odd order theorem of Feit and Thompson. The positive existence and counting results, including the single-transversal assertion, use the criterion and the correction and greedy results of Vine's [companion preprint](https://doi.org/10.5281/zenodo.25669021) (Sections 2–6); the obstructions do not use them. The arithmetic removal step uses [Kráľ, Serra and Vena](https://arxiv.org/abs/0804.4847).

## Files

`make verify` compares every file with `MANIFEST.sha256`, using `sha256sum` or `shasum -a 256`. The manifest covers every file of the release except itself.

## Rebuilding the paper

`make paper` replaces `paper/main.pdf` with a rebuilt copy. It needs `pdflatex`, `glyphtounicode.tex` and the packages `amsmath`, `amssymb`, `amsthm`, `booktabs`, `microtype`, `fancyhdr`, `geometry`, `xcolor` and `hyperref`. It runs three passes and fails if the last log reports an undefined reference, an overfull box or a request to run LaTeX again. The recorded compiler is pdfTeX 3.141592653-2.6-1.40.22 (TeX Live 2021).

SHA-256 of `paper/main.pdf`, version 1.1.0, living copy with the DOI and the release times: `d4c1ebf7152cad91b853cc741d8a4199dae5dfff6eea584604d0cfdd4bdf1d81`

Version 1.1.0, tagged copy: `084b3c4dbd3ee281a411bf81d7d24a5c08b0b3abf60ebec8af6abe860a9618ec`. `make paper` on its Zenodo archive reproduces it.

Version 1.0.0: the tagged PDF has SHA-256 `7df14633604ae83f513522f79cdd2fa32bfdaa4053b38febb2e36330593456c1`, and `make paper` on its Zenodo archive reproduces it. The [release record](ADMISSION.md) gives the archive's details.

## Formal proofs in Lean

The Lean 4 files are in [`lean/`](lean/), with Lean and Mathlib v4.36.0. The [README](README.md#formal-verification) says which results they cover. GitHub Actions builds them on every push to `main`, `lean` or a `lean-*` branch that touches `lean/` ([workflow](.github/workflows/lean.yml)); the build fails on any warning, on `sorry`, `admit`, `native_decide` or a new axiom, and on any declaration listed in `lean/QuarterAudit.lean` whose axioms go beyond `propext`, `Classical.choice` and `Quot.sound`. [`evidence/lean-axioms.txt`](evidence/lean-axioms.txt) is the axiom report of CI run [52414678782](https://github.com/jeff-kline/group-transversal-thresholds/actions/runs/52414678782) on commit 33d2222, the last commit to change `lean/`. [Run 52416607975](https://github.com/jeff-kline/group-transversal-thresholds/actions/runs/52416607975) built the tagged commit 99f0f53 and gave the same report. `make lean` rebuilds the files (it needs `elan` and downloads the Mathlib cache) and compares the report with that file.
