# Release record

**Current verdict: ADMITTED for version 1.0.0**, 28 December 2026. Version 1.1.0 is a release candidate and is not yet admitted. Jeffery Kline. Independent expert review is pending. Admission under the [public research standard](https://jeff-kline.github.io/posts/research-program/index.html) is a release decision. It does not certify correctness or priority, and it is not peer review.

## Version 1.1.0 (release candidate)

29 December 2026. This version adds Lean 4 proofs of the second paragraph of Theorem 1 (compatible lists without a transversal), a sentence of the abstract that says so, and a credit to Grüttmüller (Discrete Applied Mathematics 138 (2004) 89–97) for the cyclic cases, with a dated correction. No theorem or proof in the paper changed.

| Gate | Status | Evidence and limits |
|---|---|---|
| P1 · Prior work and credit | pending | The credit to Grüttmüller was found during our own review on 28 December 2026 and checked against his preprint (Rostock preprint 00/10, proof of Theorem 2.2) and the Crossref record of the printed paper. The rescan for this version is still to be done. |
| A1 · Claims and evidence | pending | The comparison of the Lean statements with the paper and the check of every sentence about Lean are still to be done. |
| R1 · Reproduction and archive | pending | CI run on the candidate commit, `make lean`, `make verify` and `make paper` on a clean extraction are still to be done. |

## Version 1.0.0: Sharp deletion thresholds for group multiplication tables

| Gate | Status | Evidence and limits |
|---|---|---|
| P1 · Prior work and credit | PASS, bounded | [Search record](audit/P1-SEARCH-LOG.md), 28 December 2026. The closest works are Müyesser and Pokrovskiy (the question), the Davis project note (local deletions in odd abelian tables), Vine's two papers (resolutions of full tables and the criterion used here) and Eberhard, Manners and Mrazović (full-table counts). In the sources searched (logged in the [query log](audit/reviews/codex-C3-queries-2026-12-28.tsv)), no earlier statement of either sharp worst-case list law with the stated compatibility and local-deletion guarantees, or of the irregular packing formula under the four stated hypotheses, was found; the regular resolution criterion, the resolution entropy term, simultaneous local resilience in odd abelian groups and full-table completion have close precedents, credited in Section 13 and the README. The search ran on the day of the tag; there was no separate rescan. |
| A1 · Claims and evidence | PASS, AI-reviewed | [Review record](audit/README.md). A fresh Codex examiner read the integrated proof of every numbered result in a source snapshot that precedes some later clarifications, and found no gap that changes a conclusion, granted the cited results. Earlier drafts had further Codex and Claude reviews; the defects they found were repaired and rechecked ([ledger](audit/reviews/codex-C2-ledger.md)). The title, abstract, Section 1 and the records had cold Claude claims checks and Codex fidelity checks; their findings were applied. Not covered: the final wording of the later clarifications, an end-to-end rereading after the release edits, and the cited results (odd order theorem, DeVos, the removal lemma, Vine's two preprints); the use of Vine's companion outside the regular setting is a principal dependency. No formal verification. No independent human expert has examined the proofs. |
| R1 · Reproduction and archive | PASS | [Build and evidence](VERIFICATION.md), [citation](CITATION.cff), [correction policy](CORRECTIONS.md) and [license](LICENSE). [Manifest](MANIFEST.sha256). `make verify` and `make paper` were repeated on the extracted Zenodo archive, and the PDF is byte-identical to the tagged one. Tag, archive and DOI: see Publication below. |

**Obstacle.** Müyesser and Pokrovskiy ([Inventiones Mathematicae 2025](https://doi.org/10.1007/s00222-025-01328-x), Section 7.4, Problems 7.3 and 7.4) state the deletion question as open, in particular for cyclic groups. Their methods concern random lists; for worst-case lists the proof here uses the residue-cost barrier and the rank coupling of Sections 2–4.

**Reach.** The same exchange and sampling argument gives Theorem 12, a packing law for labelled linear hypergraphs under four explicit hypotheses, and its application in Theorem 14: for large order, zero-sum sets of size divisible by three partition into lines in $\mathbb F_2^r$ (nonzero vectors, density at least $3/4+\varepsilon$) and into zero-sum triples in abelian groups of order coprime to six (density at least $\rho_p+\varepsilon$). Section 12 checks the hypotheses there.

**Prose.** The author approved, in dated entries kept with the release workspace: the title, the abstract (which is also the README introduction) and the rewritten Section 1, all on 28 December 2026. Earlier drafts went through process-separated Claude reviews and Codex checks, filed in [audit/reviews/](audit/reviews/).

The primary object is a proof. The release has no numerical experiment or computer certificate. No independent human expert has examined the manuscript. The repository is a public GitHub repository, [jeff-kline/group-transversal-thresholds](https://github.com/jeff-kline/group-transversal-thresholds), controlled by the author; it was made public on 28 December 2026, with the author's approval, before any tag. The archive route is the Zenodo GitHub integration.

**Publication.**
- GitHub published v1.0.0 on 28 December 2026 at 21:45 UTC. The annotated tag `v1.0.0` (tag object 22a80e1, tagger the author's GitHub noreply identity) points to commit 33bda4762ca28e14747281b774c726a884cc9183. [Release](https://github.com/jeff-kline/group-transversal-thresholds/releases/tag/v1.0.0)
- Zenodo record 25730911: version DOI [10.5281/zenodo.25730911](https://doi.org/10.5281/zenodo.25730911), all versions [10.5281/zenodo.25730910](https://doi.org/10.5281/zenodo.25730910). Title, creator, version v1.0.0, date, license GPL-3.0 and status match, and both DOIs resolve. DataCite registered the version DOI at 21:46 UTC.
- The Zenodo file `jeff-kline/group-transversal-thresholds-v1.0.0.zip` (781780 bytes, MD5 ed3e53b9e31fee9750a0fa650d731dee, SHA-256 bbf9faebdbb5f39831a32b29fc8b53dd0d36dc8499bedb7f270c6474442ee021) is byte-identical to the GitHub `zipball/v1.0.0`, downloaded after the release.
- `make verify` (102 entries) and `make paper` pass on the extracted Zenodo archive, and the PDF is byte-identical to the tagged one (SHA-256 7df14633604ae83f513522f79cdd2fa32bfdaa4053b38febb2e36330593456c1).
- Site entry: [jeff-kline.github.io](https://jeff-kline.github.io/#project-group-transversal-thresholds), commit ae80579, deployed and read back on 28 December 2026, with the repository link and the version DOI.
