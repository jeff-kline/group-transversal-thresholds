# C1. Mathematical fidelity of the first release abstract

28 December 2026. Informed Codex review of paper/main.tex, SHA-256 6f7bd686478866538d28591c1eac3a08e9696f0d7da10b1a2fb3a69114bf215a. This compares wording with the stated theorems. It does not certify the proofs.

**Title.** Supported. Sharpness holds in the families named in the abstract and for the worst group at each order. Keep these qualifications near the claim.

| Sentence | Assessment and evidence |
|---|---|
| 1. Density and question | Qualify. The journal version of Müyesser and Pokrovskiy, §7.4, Problems 7.3 and 7.4, asks for the largest deletion count, universally at each order and for cyclic groups. Empty lists always work and a compatible singleton always works in an abelian group. Write “answering the deletion questions of Müyesser and Pokrovskiy asymptotically for retained sizes at least two.” The lower examples at every smaller nontrivial size make this valid without monotonicity. The open individual even groups are outside the worst-group question. |
| 2. Lists | Supported. For symbols in their usual orientation the row sum plus column sum equals the symbol sum in the abelianization. The paper inverts the third list. Giving this equality would help. |
| 3. Transversal | Supported by the three tagged parts. |
| 4. Prime | Supported by Theorem 1 and nontrivial abelianization for nontrivial odd-order groups. |
| 5. Upper density | Supported for every fixed positive ε by using min(ε,1/40) in the theorem. Explicitly say “for the remaining primes **at least five**” to keep 2 out of the last residue case. The ordered cases already exclude it. |
| 6. Failures | Supported under the stated quotient alternatives. The upper integer endpoint is precisely floor(ρₚ n) − 20. |
| 7. Sharp families | Supported asymptotically. An abelian group has a quotient of order its least prime divisor. In odd order use the least prime of the abelianization. For the worst group use the smallest prime of the order, monotonicity of ρ along primes, and the cyclic group attaining the obstruction. “Three quarters” denotes a leading density, including for even cyclic groups. |
| 8. Half | Sharp. Write “For sequences of groups in which the minimum dimension of a nontrivial irreducible complex representation tends to infinity, the sharp leading density is one half.” A single fixed lower bound on dimension need not handle every slack by Theorem 2. Taking Dε > 1 makes the abelianization trivial. The identity in the first list cannot be used when the third avoids the inverse of the second. This works for every size through floor(n/2). |
| 9. Resilience | Supported for the sufficient conditions. Say “For each fixed positive slack, the guarantees allow up to β(ε)n forbidden cells at each retained row, column and symbol, for some β(ε)>0.” |
| 10. Counting | Specify “ordered collections of h cell-disjoint transversals” with fixed positive density slack, “for every h up to any fixed fraction below one of the fractional capacity, and also **at** capacity in the regular case.” Theorem 3 gives additive o(hn) in log count, and the regular endpoint uses Vine. “Up to capacity” suggests uniformity also for a sublinear deficit from capacity. See below. |
| 11. Transfer and lines | **Correct the object.** Theorem 12 needs all four hypotheses and zero total label. Theorem 14 yields “a sharp three-quarter density for partitioning zero-sum subsets of binary projective space of size divisible by three into lines.” Whole-space resolutions are already treated by Vine. Sets without these conditions need not admit any partition, however dense. |

**Optional endpoint observation.** If the stronger regular wording is desired, it follows with an extra argument. For regular degree d let t = d−h = o(d). A prefix of h ordered disjoint perfect matchings extends in at most (t!)^m ways. At residual degree j, expose the edge on the first uncovered vertex at each step, giving at most j^m choices. Thus log N_h ≥ log N_d − m log(t!). By concavity the regular optimizer is constant h/d, so the formula's main term is m(d log d − t log t − kh). The endpoint lower bound loses at most kmt + o(md) against this, using log(t!) ≤ t log t. Section 11 already gives the matching upper bound for growing h. A subsequence argument joins this to the fixed-slack range. This is an informed observation outside the reviewed statement. The smallest editorial fix is “also at capacity.”

**Disposition requested.** Revise sentences 1, 8, 10 and 11 before freezing the abstract. All eleven sentences and the title were compared. No theorem change is required.

## Recheck (draft 5)

Reviewed paper/main.tex e09686c6c7fa34718bf416a471d3796ba1f207637169a880422240527ddb5fbb. Theorems 1–2 support the stated leading densities, quotient conditions, minimum-dimension limit and local budgets. The restriction to m ≥ 2 resolves the deletion convention. Theorems 3 and 12 support the revised range with the separate regular endpoint. Theorem 14 supports the corrected subset, sum, divisibility, size and sharpness statements.

Two remaining precision edits in the counting sentence are advisable. Use “ordered collections of h cell-disjoint transversals” and specify “at each chosen row, column and symbol” in both the capacity definition and regularity test. Taken over the entire ambient table, an omitted row would force s = 0. “Above these thresholds” means by fixed positive slack. The opening is supported when read with its next two sentences. The individual threshold for all even groups is not claimed. No mathematical objection to the revised claims with these conventions.
