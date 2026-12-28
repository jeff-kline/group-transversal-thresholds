# Independent first pass

Exposure when written: the assigned task (a proposed extension of Vine) and review/packet.md only. No approach, manuscript, source, earlier report, or computation used.

## Claim 2

For a binary quotient write a,b,c for the numbers of ones on the lists. Every transversal has exactly (a+b−c)/2 edges of type 110 and the analogous two counts by cyclic permutation, with m−(a+b+c)/2 of type 000. Compatibility gives integrality. In a d-regular remainder the aggregate counts are exactly d times these, by the same four linear equations. For m>3n/4 by a linear margin every count has a linear lower bound since each bit has at most n/2 preimages on each list. So this tight-looking quotient constraint gives no extra contradiction. More generally a linear statistic lifting to a sum of three name functions in any abelian group automatically has the correct d-fold value. This does not rule out a non-linear or integral obstruction.

The end of an iterative proof is a genuine difficulty. A residual 2-regular triple system would have to have a bipartite intersection graph. Regularity and compatibility by themselves at that stage do not enforce it. A valid proof needs a mechanism for all leftover cells and every colour together. In particular a reserve chosen for each colour has to meet the *three* lists in compatible sets and cover its prescribed cells exactly once across the colours. A theorem for finding one matching, even robustly, will not suffice. Counting requires all but o(n²/log n) cell assignments at full logarithmic accuracy unless the remaining assignments themselves contribute entropy.

## Claim 3

For regular H the uniform optimum predicts hm(log d−3)−m(d−h)log(1−h/d). This is consistent with sequential choices and with the d endpoint. For irregular H the lower bound needs a way of realizing the optimizer while respecting exact common degrees. Interior slack from scaling a degree K solution only ensures an upper cap. One also needs positive lower weights with quantitative control, or a separate treatment of the sparse support and tiny coordinates. If a regular factor is sampled first, rounding to a nearby exact factor must retain enough choices after fixing all three sets of degree errors. Independently sampled cells need not give even one exact factor by naive concentration. Crucially, a factor of degree h can omit a constant proportion of each name's original cells, so claim 2 cannot be applied directly to that factor unless a suitable generalization to sparse or weighted hosts is proved. The upper bound must account for both the occupied set and its decomposition without assuming independence of the colours.

No counterexample established on this pass. Arbitrary moduli and the possible extra constraints of the simultaneous decomposition remain to check against the proof.
