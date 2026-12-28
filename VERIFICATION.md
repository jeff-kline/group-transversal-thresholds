# Verification

No result depends on a computer calculation. The evidence for the theorems is the proofs in the paper. AI systems reviewed the proofs in contexts separate from the ones that wrote them, and [audit/README.md](audit/README.md) lists what each review covered, what it found and what was changed. No independent human expert has examined them.

## What the proofs rest on

The nonabelian odd-order case with $p\ge5$ uses Theorem 2.3 and Corollary 1.3 of [DeVos, The structure of critical product sets](https://arxiv.org/abs/1301.0096); the abelian case uses Kneser's theorem instead. The odd-order case uses the odd order theorem of Feit and Thompson. The positive existence and counting results, including the single-transversal assertion, use the criterion and the correction and greedy results of Vine's [companion preprint](https://doi.org/10.5281/zenodo.25669021) (Sections 2–6); the obstructions do not use them. The arithmetic removal step uses [Kráľ, Serra and Vena](https://arxiv.org/abs/0804.4847).

## Files

`make verify` compares every file with `MANIFEST.sha256`, using `sha256sum` or `shasum -a 256`. The manifest covers every file of the release except itself.

## Rebuilding the paper

`make paper` replaces `paper/main.pdf` with a rebuilt copy. It needs `pdflatex`, `glyphtounicode.tex` and the packages `amsmath`, `amssymb`, `amsthm`, `booktabs`, `microtype`, `fancyhdr`, `geometry`, `xcolor` and `hyperref`. It runs three passes and fails if the last log reports an undefined reference, an overfull box or a request to run LaTeX again. The recorded compiler is pdfTeX 3.141592653-2.6-1.40.22 (TeX Live 2021).

SHA-256 of `paper/main.pdf`: `3396cf16f6958ab26c70c5ad2224e9ad22eaeb663577721a0d4a2d56dae17a6d`

This living PDF differs from the tagged one only in its title block, which now shows the version, the DOI and the date of first release, in its running header ("Version 1.0.0" for "Release candidate 1.0.0"), and in its section "Release history". The tagged PDF has SHA-256 `7df14633604ae83f513522f79cdd2fa32bfdaa4053b38febb2e36330593456c1`, and `make paper` on the Zenodo archive reproduces it.
