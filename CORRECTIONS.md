# Corrections

For a mathematical correction, identify the theorem, lemma or section and the hypotheses affected. For a priority correction, identify the earlier result, its source and a stable link.

After publication, report a correction through the repository issue tracker and identify the affected version. Confirmed prior art warrants a dated change to attribution. For a proof error, the author will identify the affected result and hypotheses, publish a correction or withdrawal, and link it to the archived version.

## Versions

- 1.1.0: admitted 29 December 2026; tag [`v1.1.0`](https://github.com/jeff-kline/group-transversal-thresholds/releases/tag/v1.1.0) (commit 99f0f53), version DOI [10.5281/zenodo.25734231](https://doi.org/10.5281/zenodo.25734231). It adds Lean 4 proofs of the second paragraph of Theorem 1, one sentence of the abstract that says so, and the credit to Grüttmüller described below. No theorem or proof changed. The tagged copy calls itself a release candidate, and its PDF carries no DOI for version 1.1.0. The living copy shows the DOI and the release times.
- 1.0.0: released 28 December 2026, tag [`v1.0.0`](https://github.com/jeff-kline/group-transversal-thresholds/releases/tag/v1.0.0), DOI [10.5281/zenodo.25730911](https://doi.org/10.5281/zenodo.25730911).

## 29 December 2026

**Correcting the record.** Version 1.0.0 gave compatible lists without a transversal in the second paragraph of Theorem 1, and for cyclic groups described their sizes as reaching $\lfloor\rho_p n\rfloor-20$, without citing earlier work. Grüttmüller (Discrete Applied Mathematics 138 (2004) 89–97) had constructed partial transversals of the addition table of $\mathbb Z_n$, $n$ odd, that do not extend to a transversal. Their complements are compatible lists without a transversal for every $2\le m\le\lfloor(2n-2)/3\rfloor$, which for cyclic groups of prime order $p\ge5$ reaches $\lfloor\rho_p p\rfloor-1$. We found this during our own review on 28 December 2026; none was reported to us. We are correcting the record: the credit belongs to Grüttmüller for these cyclic cases, and version 1.1.0 cites his work in Section 13 and in the README. No theorem, proof or other claim changes. The tag v1.0.0 and its archive are unchanged.

Corrections made before the first release are listed in the [review record](audit/README.md).

## Preservation

A material correction or superseding result receives a new version. The original tag and archive remain identifiable. The living record will link the affected and replacement versions in both the correction history and the claim description. A withdrawn result will retain a dated explanation of the issue and the scope of the withdrawal.
