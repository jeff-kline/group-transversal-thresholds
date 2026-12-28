# Release record

**Current verdict: NOT YET ADMITTED.** Version 1.0.0 release candidate. Prepared 28 December 2026 by Jeffery Kline. Independent expert review is pending. Admission under the [public research standard](https://jeff-kline.github.io/posts/research-program/index.html) is a release decision. It does not certify correctness and is not peer review.

## Sharp deletion thresholds for group multiplication tables

| Gate | Status | Evidence and limits |
|---|---|---|
| P1 · Prior work and credit | PENDING | [Search record](audit/P1-SEARCH-LOG.md), 28 December 2026. The closest works are Müyesser and Pokrovskiy (the question), the Davis project note (local deletions in odd abelian tables), Vine's two papers (resolutions of full tables and the criterion used here) and Eberhard, Manners and Mrazović (full-table counts). |
| A1 · Claims and evidence | PENDING | [Review record](audit/README.md). Process-separated AI reviews only; no independent human expert has examined the proofs. |
| R1 · Reproduction and archive | PARTIAL | [Build and evidence](VERIFICATION.md), [citation](CITATION.cff), [correction policy](CORRECTIONS.md) and [license](LICENSE). [Manifest](MANIFEST.sha256). There is no tag, archive or DOI. |

**Obstacle.** Müyesser and Pokrovskiy ([Inventiones Mathematicae 2025](https://doi.org/10.1007/s00222-025-01328-x), Section 7.4, Problems 7.3 and 7.4) state the deletion question as open, in particular for cyclic groups. Their methods concern random lists; for worst-case lists the proof here uses the residue-cost barrier and the rank coupling of Sections 2–4.

**Reach.** The same exchange and sampling argument gives Theorem 12, a packing law for labelled linear hypergraphs under four explicit hypotheses, and its application in Theorem 14: for large order, zero-sum sets of size divisible by three partition into lines in $\mathbb F_2^r$ (nonzero vectors, density at least $3/4+\varepsilon$) and into zero-sum triples in abelian groups of order coprime to six (density at least $\rho_p+\varepsilon$). Section 12 checks the hypotheses there.

**Prose.** The author approved, in dated entries kept with the release workspace: the title, the abstract (which is also the README introduction) and the rewritten Section 1, all on 28 December 2026. Earlier drafts went through process-separated Claude reviews and Codex checks, filed in [audit/reviews/](audit/reviews/).

The primary object is a proof. The release has no numerical experiment or computer certificate. No independent human expert has examined the manuscript. The repository is a public GitHub repository, [jeff-kline/group-transversal-thresholds](https://github.com/jeff-kline/group-transversal-thresholds), controlled by the author; it was made public on 28 December 2026, with the author's approval, before any tag.
