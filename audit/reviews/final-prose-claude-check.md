# Final prose check (cold Claude reviewer, 28 December 2026)

**Verdict: PASS WITH FIXES.** No false claim found in the abstract, Section 1 or the README. The fixes are in the release records.

Scope: statements were compared with Theorems 1–3, 12, 14 and Section 1. Proofs were not reread. The PDF was read through `pdftotext`; it was not rebuilt.

## REQUIRED

1. **Stale hashes.** `shasum -a 256 -c MANIFEST.sha256` fails for `ADMISSION.md`, `CITATION.cff`, `README.md`, `paper/main.pdf` and `paper/main.tex`. `VERIFICATION.md` line 17 still records PDF hash `aefe055e…`, which is not the current PDF. After the last edit, update that line, then regenerate the manifest.
2. **`ADMISSION.md`, "Prose" paragraph.** "No reader-facing text is recorded as approved by the author" conflicts with the author's approval of the abstract, as reported to this reviewer. Record the approval (abstract only) once confirmed.

## OPTIONAL

- README "What is new" and "What the theorems do not say" use $\rho_p$ and $K$ without defining them. For example: "$\rho_p=3/4$ for $p=2,3$ and tends to $2/3$", and "$K$, the largest fractional number of disjoint transversals".
- Section 1, parity paragraph: "These cheapest choices" comes before any cost is defined. "These choices" is enough. "Use all even labels …" could say "Include all even labels …", since the lists also hold $m-n/2$ labels of the other parity.
- `ADMISSION.md` "Prose" and the release-check table in `audit/README.md` mention neither `codex-C7-merged-abstract.md`, `abstract-v8-claude-check.md`, `records-claims-claude-r1.md` nor this report. Add rows.
- Abstract, no change requested: "The guaranteed fraction for large groups depends on one prime" describes Theorem 1. The next-but-one sentence gives the larger fraction under the representation-dimension hypothesis, so it is not misleading in context.

## Checks that passed

- **Abstract.** The one-quarter statement matches Theorem 1 at $p=2$: sufficiency at $(3/4+\varepsilon)n$, and counterexamples at all sizes up to $\lfloor 3n/4\rfloor-20$. The deleted fractions $1/4$ (for $p=2,3$), tending to $1/3$, and $1/2$ match $\rho_p$ and Theorem 2. Sharpness holds for all abelian and all odd-order groups. The counting range lies inside that of Theorem 3, since $M\le K$ and $M=(1-o(1))K$. The binary statement matches Theorem 14; "zero-sum sets" carries its sum hypothesis.
- **Section 1.** The new plain sentences are true under the stated largeness and compatibility conditions. The parity bound $m\ge 3n/4$ is correct. The one-entry abelian case, the example with threshold $21/31$ against $18/25$, the $76\%$ and $n/10{,}000$ example and the iteration count check out. Motivation and the one-quarter result come first.
- **README.** The introduction equals the abstract (mechanical diff after removing links and normalizing the accent: identical). The theorem summaries, Section numbers 7–10 and 13, limits and review description agree with the paper and `audit/README.md`. No listed GitHub-math pitfall was found (source inspection, not rendered).
- **Title.** `README.md`, `CITATION.cff`, `ADMISSION.md` and the PDF metadata carry "Sharp deletion thresholds for group multiplication tables".
