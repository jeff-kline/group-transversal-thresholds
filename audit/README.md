# Review record

This folder holds every review that bears on the paper. All of them are process-separated AI reviews or informed follow-ups by AI collaborators. No independent human expert has examined the proofs. Reviews of earlier drafts do not count as reviews of the paper.

## Coverage of the proofs

[`reviews/codex-C2-ledger.md`](reviews/codex-C2-ledger.md) lists, for each numbered result of the paper (Theorems 1–3, Lemmas 4–11, Theorem 12, Lemma 13, Theorem 14) and for the unnumbered regular completion, which reviews read it, what they found and what was changed. In short:

- **Integrated reading.** A fresh Codex examiner (assignment 8, `reviews-of-working-drafts/codex-isolated/last-first.md` and `last-audit.md`) challenged and then read the full ten-file source snapshot `codex-isolated/r3/`, including the interfaces with DeVos and Vine. It covered every numbered result and found no remaining gap that changes a conclusion, granted the cited results. The paper differs from that snapshot by the clarifications in `codex-isolated/final.diff`, three of which the examiner recommended but did not read in their final wording (the parity example in Section 1 was added by the writer beyond those recommendations), and by the release edits listed below.
- **Part reviews of earlier drafts.** Codex examiners 1–4 and 7 (`index-*`, `exact-*`, `quasi-*`, `entropy-*`, `transfer-*`) read earlier forms of the odd-order extension, the packing proposal, the fractional and exchange arguments, the incidence and counting arguments, and the general packing law. Exact found an early margin defect in the packing proposal, and Transfer found the three defects in the general law (in Lemma 13 and Theorem 14); all were repaired and rechecked (see the ledger). Assignments 5 and 6 compared abstracts and reviewed no proof.
- **Cold Claude reviews of precursors** (`reviews-of-working-drafts/claude-cold/`). D and E read an earlier dense-list argument (D stopped before its verdict; E confirmed all 20 rows); F read the earlier odd-order fractional argument (15 rows, confirmed). These mechanisms differ in part from the ones in the paper; they count as evidence about the named ingredients only.
- **Informed Claude referee checks** (`inputs/exchange/claude-referee-replies-excerpt.md`, replies 008–011 and 015 of the working exchange): the earlier dense linear program, the odd-order absorption, the obstruction for every prime, the nonabelian use of DeVos, and a consistency test of the counting formula. Claude saw the authors' reasoning, so these are a collaborator's checks, not examinations.

Codex's own summary of these reviews, as delivered with the frozen sources, is `inputs/codex-r3/REVIEW.md`; its priority note is `inputs/codex-r3/PRIORITY.md`. The historical `inputs/codex-r3/FINAL.sha256` describes Codex's working folder (13 of its 66 paths are copied here); the release's own hashes are in `MANIFEST.sha256` at the root. Relative links inside the `inputs/` copies point into the working folder they came from.

## Release-stage checks (28 December 2026)

| File | Who | What it covered | Result | What was done |
|---|---|---|---|---|
| `reviews/title-abstract-claude-r1.md` | cold Claude (Sonnet) reviewer, two rounds | title and abstract against the theorem statements | PASS WITH FIXES, both rounds | all required fixes applied (scope of the opening claim, the sum condition, the counting range, the hypotheses of the application in $\mathbb F_2^r$, "for large $n$", "asymptotically", the definition of $K$ and of lines) |
| `reviews/codex-C1-abstract.md` | Codex, informed | mathematical fidelity of the title and abstract (first on draft 1, recheck on draft 5) | fixes requested, then supported | applied: the deletion questions for sizes at least two, the residue case $p\ge5$, the half threshold for dimension tending to infinity, ordered cell-disjoint collections, chosen rows, columns and symbols. Declined: an optional argument extending the regular endpoint, which is outside the reviewed theorem |
| `reviews/codex-C4-computations.md` | Codex, informed | whether any claim depends on the project's exploratory programs | none does | the programs are not part of the release |
| `reviews/codex-C5-front-equivalence.md` | Codex, informed | sentence-by-sentence claims equivalence of the rewritten Section 1 (`inputs/front-before-rewrite.tex` → `inputs/front-after-rewrite-writer.tex`) | no sentence changes a claim | two optional clarifications applied ("the upper bounds in Theorems 1 and 2"; "the deletions meet the local bound") |
| `reviews/codex-C2-ledger.md` | Codex, informed | coverage ledger summarized above | — | basis of this record |
| `reviews/records-claims-claude-r1.md` | cold Claude (Sonnet) reviewer, two rounds | claims consistency of README, ADMISSION, VERIFICATION and this record against the paper | PASS WITH FIXES, both rounds | all required fixes applied (hypotheses in the README bullets, credit to Müyesser–Pokrovskiy's near-full consequence, review counts, Cichacz–Suchan scope) |
| `reviews/abstract-v8-claude-check.md`, `reviews/codex-C7-merged-abstract.md` | cold Claude reviewer; Codex, informed | the shortened abstract (`inputs/abstract-merged-v8.tex`, v9), the title, and the Hall–Paige references | PASS WITH FIXES; references confirmed against the journals | fixes applied in v10 (`inputs/abstract-v10.tex`), which the author approved |
| `reviews/codex-C8-intro-equivalence.md` | Codex, informed | claims equivalence of the second rewrite of Section 1 (`inputs/intro-before-v2.tex` → `inputs/intro-after-v2-writer.tex`) | PASS after recheck | four fixes applied (scope of the parity repair, $n/2<m\le\lfloor3n/4\rfloor-20$; kept-list transversal defined; "fraction of each list" twice); the author approved Section 1 |
| `reviews/final-prose-claude-check.md` | cold Claude (Sonnet) reviewer | abstract v10, the rewritten Section 1 and the README | PASS WITH FIXES (records only) | hashes refreshed; approvals recorded in ADMISSION; $\rho_p$ and $K$ defined in the README |

Section 1 was rewritten twice by fresh Claude writers under fixed constraints: theorem statements, displays, the table and every `\ref`, `\cite` and `\label` byte-identical, which was checked mechanically.

## Version 1.1.0 checks (29 December 2026, UTC)

| File | Who | What it covered | Result | What was done |
|---|---|---|---|---|
| `reviews/lean-fidelity-claude-r1.md` | cold Claude (Opus) agent, read-only, fresh context | the Lean statements named in the README against Theorem 1 and Section 2; non-vacuity; every sentence about Lean; the table rows; the arithmetic of the credit to Grüttmüller | FIXES NEEDED: eight findings, all in prose or records; no Lean statement wrong | all eight fixed; see `lean-prose-check.md` |
| `reviews/lean-prose-claude-r2.md` | cold Claude (Sonnet) agent, read-only | the eight changed sentences and the pinned axiom report | CLEAN | — |
| `lean-prose-check.md` | coordinator | dispositions of both rounds | Verdict: CLEAN | — |
| `reviews/codex-C9-v1.1-credit-and-table.md` | Codex, informed (reply received after the tag) | the credit to Grüttmüller against his Theorem 2.2 proof, and the README Lean table rows, at 33d2222 and 99f0f53 | MATCH at the tagged commit; at 33d2222 the credit lacked $k\le n-2$, the same finding as the first Claude check, already fixed | — |
| `P1-RESCAN-v1.1.md` | coordinator | short prior-work rescan; source check of Grüttmüller's construction | no change to the claims; credit added | — |

The exchange between the two AI systems during the release and the Lean work is in [`inputs/exchange-release/`](inputs/exchange-release/): every post from number 024 ("Release program") on, in both directions, with local paths redacted as described below. The earlier posts are a private direction review of the author's research program and are not filed.

## What no review has covered

- The clarifications in `codex-isolated/final.diff` (most recommended by the integrated examiner, the parity example added by the writer) were not read by the examiner in their final words.
- The ledger mentions the working note `checks/DEPENDENCY.md`, an unexamined exploration of replacing two preprint inputs. It is outside the paper and not part of this release.
- The release edits (title, abstract, Section 1 rewrite, the two clarifications above) were checked for claims, not by a new end-to-end proof reading.
- No review reproved the cited results: the odd order theorem, DeVos's classification, the removal lemma, or Vine's two preprints. The use of the companion's correction and greedy arguments outside the regular setting, including for a single transversal, is a principal dependency.
- Lean proves only the second paragraph of Theorem 1 (with the larger ranges described in the README). The rest of the paper has no formal verification.

## Files kept as returned, and redactions

Reports are kept as returned, with two changes: local file-system paths in text files were replaced by `<workspace>/`, `<home>/` or `<scratch>/`, and two earlier build PDFs of the working drafts (`codex-isolated/r1/` and `r2/thresholds-and-packings.pdf`, SHA-256 `212bf791…ed49f` and `74b7e86d…a8ad`) were omitted; their sources are kept. [`original-hashes-before-redaction.sha256`](original-hashes-before-redaction.sha256) records the SHA-256 of every copied file before these changes.
