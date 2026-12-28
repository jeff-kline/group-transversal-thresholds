# Revision R1. Isolated mathematical claims, 28 Dec 2026

All sets are finite. Let G be a group of order n, A its abelianization written additively, π the projection. Three tagged subsets X,Y,Z each have m labels, and the sum of all their images in A is zero. Cells are triples xyz=1 (in this order), so Z is an inverted symbol set. A transversal is a perfect matching on the three tagged lists. Delete a set of cells with at most βn incidences at each retained name. H denotes the remaining cells. Set p=2 if n is even. In odd order set p equal to the least prime dividing |A|. Put ρ=3/4 if p=2,3, (2p+1)/(3p) for p≡1 mod 3, and (2p+1)/(3p)−1/(3p²) for p≡2 mod 3, p≥5. Use natural logs. Let N_h count ordered h-tuples of pairwise cell-disjoint transversals. Let K be the largest common degree of weights on H lying between zero and one.

For each fixed 0<ε<1/20 and all sufficiently large n, for m≥(ρ+ε)n there is some β=β(ε)>0 and c=c(ε)>0 such that uniformly over these inputs

1. K≥cn. N_1≥1. If G has a quotient of order p (always in odd order), every size from 2 to floor(ρ n)−20 admits compatible lists without a transversal even with no cell deletions.
2. For regular H of degree d, N_d>0, i.e. every cell partitions into transversals. log N_d=md(log d−3+o(1)).
3. For any fixed ξ∈(0,1/2), ξn≤h≤(1−ξ)K, log N_h equals hm(log h−3) plus the maximum of Σ_e (−x_e log x_e−(1−x_e)log(1−x_e)) over weights of common degree h, plus o(n²). In particular the maximum packing size is asymptotic to K. (For that implication take arbitrarily small ξ<c/3.) The last item does not require regularity.
4. Supplemental test for 2. If χ=π pulls back a nontrivial quotient, do compatibility and regularity still suffice? Can additive constraints on a decomposition force additional obstructions?

