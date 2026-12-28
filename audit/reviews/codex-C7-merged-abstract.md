# C7. Merged abstract v9, title and historical citations

Informed review, 28 December 2026. Target audit/inputs/abstract-merged-v9.tex, SHA-256 a328bd5533dea5c806c86d81a852509503a022638191433ac575695cdd04b967. Compared with the manuscript's Theorems 1–3, 12 and 14 and the deletion discussion in Section 1. No proof changes required.

**Title.** Support “Sharp deletion thresholds for group multiplication tables.” The quarter alternative reads as a statement about the number of cells deleted, or a guarantee at exact equality. Neither follows. The quarter is a fraction of each list and the positive result requires slack. It is a worst-case leading bound.

## Sentence review

| v9 sentence | Decision |
|---|---|
| 1. Choose one cell | Correct for the full table. After erasure apply the definition to retained names only. |
| 2. Hall–Paige | Correct. Sources below. |
| 3. Deletion question | Correct in context. Put equal counts and the sum requirement close to the question. |
| 4. Answer asymptotically | Qualify as the cyclic and worst-group questions at each order, with at least two retained entries per list. Empty lists work and compatible singletons always work in abelian groups. |
| 5. One quarter | Correct as a leading fraction of each list for even cyclic groups. |
| 6. Sum | Correct with ordinary symbol orientation. For a general reader first use addition modulo n and then identify the general test as summation in the largest abelian quotient. |
| 7. Either side | Correct. With any fixed margin below one quarter Theorem 1 applies. At m = floor(3n/4) − 20 one already has compatible failures, so “just above” is justified, without claiming failure at the very next integer. |
| 8. Prime | Change “The safe fraction is governed” to “The guaranteed fraction for large groups depends”. Theorem 1 gives a universal sufficient bound. Even groups without a quotient of order two or three do not all have a proved quarter threshold. |
| 9. Limit | Correct. One subtracts the retained density from one. The deletion fraction tends to 1/3, the retained density to 2/3. Fixed positive slack is essential. |
| 10. Sharpness | Correct for all three named families. For the worst group at each order take the cyclic group, using the least prime of the order and monotonicity. |
| 11. Half | Specify a sequence with minimum nontrivial complex representation dimension tending to infinity. A fixed unspecified dimension cutoff may fail to give the assertion for every slack. |
| 12. Bans | Supported with a small allowance depending on the slack, measured locally at every retained label. |
| 13. Counting | Use “ordered families of h cell-disjoint transversals”. If M denotes maximum pack size, M ≤ K by feasibility. Thus h ≤ (1−ξ)M implies h ≤ (1−ξ)K and the claimed range follows directly. Require fixed 0 < ξ < 1. Do not promise counting at M for irregular tables. |
| 14. One set | Supported for fixed ε > 0 and large r. The application requires nonzero vectors, sum zero, size divisible by three and density at least 3/4 + ε relative to 2^r. Describing the sharp asymptotic density for subsets of binary projective space is equivalent since its point count is 2^r−1. |

## History checked against the journals

- [Hall and Paige, Complete mappings of finite groups](https://msp.org/pjm/1955/5-4/pjm-v5-n4-p07-s.pdf), Pacific Journal of Mathematics 5 (1955), 541–549. The opening page explicitly states the conjecture. “Conjectured in 1955” is supported by the publication and Evans's historical account.
- [Stewart Wilcox](https://doi.org/10.1016/j.jalgebra.2008.11.033), Journal of Algebra 321 (2009), 1407–1428. Reduction to the sporadic groups and the Tits group.
- [Anthony B. Evans](https://doi.org/10.1016/j.jalgebra.2008.09.028), Journal of Algebra 321 (2009), 105–116. Reduces the remaining issue to J₄ and reports that Bray had settled this case.
- [John N. Bray, Qi Cai, Peter J. Cameron, Pablo Spiga and Hua Zhang](https://doi.org/10.1016/j.jalgebra.2019.02.025), Journal of Algebra 545 (2020), 27–42. Documents the final case. [Preprint](https://arxiv.org/abs/1811.12671) available in 2018.

All four bibliography entries match. Prefer the undated proof attribution in Section 1. “Completion was reported by 2009” is defensible if chronology is needed. “Proved in 2009” needlessly implies an exact discovery date. For maximum historical precision, attribute the last case to Bray and its published account to Bray et al.

## Suggested shorter wording

The input has 302 whitespace-delimited words. The proposal below has 293. It merges the robustness and motivation sentences, defines the sum condition through the example, removes the redundant representation of the prime rule and gives the one-set application in density language. The regular endpoint is left to Theorem 3.

```tex
Choose one cell in each row and each column of a group's multiplication table so that every symbol appears once. The Hall--Paige theorem, conjectured in 1955, tells us which finite groups admit such a selection, called a transversal. How many rows, columns and symbols can we erase and still guarantee one?

For addition modulo a large even integer, the answer is one quarter. Erase the same number from each list. The remaining row and column labels together must sum to the remaining symbols. Below one quarter by any fixed margin, this condition suffices. Just above one quarter, some choices satisfy it but admit no transversal.

In general we test sums in the largest abelian quotient. We answer the deletion questions of M\"uyesser and Pokrovskiy asymptotically for cyclic groups and for the worst group of each order, retaining at least two entries per list.

The guaranteed fraction for large groups depends on one prime, $2$ in even order and in odd order the least prime dividing the order of that quotient. It equals one quarter for $2$ and $3$ and tends to one third as the prime grows. The bound is sharp for every abelian group and every odd-order group. As the minimum dimension of a nontrivial complex representation tends to infinity, the sharp fraction rises to one half.

With fixed positive slack we can also forbid a small proportion of cells at each label. We give the leading term of the log count of ordered families of $h$ cell-disjoint transversals for every $1\le h\le(1-\xi)M$, where $0<\xi<1$ is fixed and $M$ is the maximum family size. One application of our hypergraph theorem gives a sharp density of three quarters for partitioning zero-sum sets of size divisible by three into lines in binary projective space.
```
