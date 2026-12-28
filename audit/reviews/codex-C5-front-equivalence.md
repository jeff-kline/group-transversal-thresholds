# C5. Introduction and results

Informed comparison, 28 December 2026. I compared the two inputs sentence by sentence, grouping consecutive sentences with a common source in the table. I also checked that the new text exactly matched Section 1 in paper/main.tex at e09686c6, from the section title through the line before Section 2.

| File under audit/inputs | SHA-256 |
|---|---|
| front-before-rewrite.tex | 550d208d13e07b26821327fa992397077daacb07a63202bf3f1c034aa5b670a9 |
| front-after-rewrite-writer.tex | 3977dc7506c1096bb3fc354b75169380219e1d887db0dd7f7178eb18d1be1873 |

**Decision.** No changed theorem, quantifier, scope or dependency. No reversion needed. For the road map, “states a counting formula for collections of transversals” describes what happens in this section more precisely than “counts collections.” Two inherited qualifications are given below.

| New lines | Claim comparison |
|---|---|
| 1–2 (a) | New road map. Three theorems are stated here. The deletion discussion follows the first two. For precise ordering, drop “then.” Parity and the group example motivate the constants. The formulas are proved later. |
| 4–7 | Same abelianization, three equally large tagged lists, product order, perfect matching definition and inversion of the symbol list. The sum display is unchanged. |
| 8–15 (e) | Necessary condition follows by applying π to each product and summing, since every vertex occurs once. The odd order theorem gives solvability, hence a nontrivial abelianization for nontrivial odd order. No change to n, p or ρ. |
| 16 | Same forbidden edges, maximum incident count at one retained label, allowed complement and extension convention. |
| 17–28 | Both threshold statements unchanged, including the small slack range, order quantifiers, exceptions for the lower construction and the order of quantifiers for D and β. |
| 29 | Same perfect-group implication and isolated identity construction. No compatibility restriction survives in the trivial abelianization. |
| 31–36 | Same MP questions, empty and singleton cases, m ≥ 2, two distinct notions of first guaranteed size, four families, deletion complement, worst order, lack of a finite monotonicity assumption and limit of minimum degree of representation. |
| 38–43 | Same parity example, m > n/2, opposite-parity requirement and count of odd inputs. The compatibility warning remains. The at-most-two repair belongs to the lower-bound construction in Section 2, with its stated size range. |
| 45 (b) | New summary follows from the old example. The commutator contains the additive part since a nonidentity scalar minus one acts invertibly, and the quotient by that part is cyclic. Hence the governing prime is 31, although 5 divides the order. The densities are 21/31 and 18/25. |
| 47–53 | Same tagging, allowed cells, linearity, degree bound, ordered cell-disjoint packs, incidence map, entropy programs, log convention and pack feasibility. |
| 54–60 | Counting theorem unchanged. Uniform range below capacity, regular endpoint separate. |
| 61 | Same occupied set, coloring, linear-range interpretation and pointer to the single-class formula. |
| 63 | Same local constant within each regime. Taking ε = 0.01 in even order gives β = 0.0001. With no initial bans, floor(n/10000) prior classes still allow another. The optimum is asymptotic. Constant marginals on a full table give the entropy maximum by concavity. |
| 65 (c) | New introductory sentence is immediately qualified by regularity, compatibility, disjointness, bounded size per partial transversal and bounded membership per vertex. Same extension and log count. No arbitrary partial completion is promised. |
| 65 (d, f) | The second assertion concerns up to βn disjoint whole transversals on full compatible lists. Each removal costs one per label. After r removals the residual degree is n−r and the local ban bound holds, so Theorem 3 applies at that degree. The linear number of prescribed classes and orthogonal square conclusion are unchanged. |
| 67–68 | Same quotient cost, sorted dual, common obstructing index, rank coupling, fractional matching on sufficiently large sublists, mixing alternative and formal walks. |
| 70 | Same credit to Vine for the regular criterion. Same temporary classes, adjusted weights, two entropy terms, projection and upper bound. The last sentence describes the sufficient directions of Theorems 1–2. Their lower bounds are separate. |
| 72 | Same dependence on DeVos and Vine even for one matching as applicable. All four hypotheses are retained, as is the exclusion of any general difference-matrix claim. |
| 74–end | Same distinction between the group-specific verification and earlier resolution results. All six comparisons and attributions retained. |

**Optional inherited clarifications.** In line 70 say “the upper bounds in Theorems 1 and 2” because h = 1 cannot prove the lower constructions. In line 65 say “since the residual table is regular and the deletions meet the local bound” to display both inputs to Theorem 3. In context the original and revised versions both have these meanings. This is an equivalence check only.

## C6

28 December 2026. Checked paper/main.tex 868f293719a75c24fa34dbb94e3d96225f0606be5373c70b4338385e63592669, lines 112, 117, 642 and 645.

1. **Wang.** Yes, on the common domain without extra cell bans. In the first theorem of [Wang's deposited source](https://zenodo.org/records/25264334), p is the inclusion probability. At p = 1 all three initial sets are deterministically full, so the high-probability conclusion holds for large n. The permitted perturbations then satisfy 3(n−m) ≤ n/(log n)^(10^30). For one transversal Wang gives an explicit log main term m(log(m²/n)−2) with error O(m/(log n)^99). Theorem 3 at h = 1 gives an entropy main term with error o(n) and no comparable rate. Prefer “At sampling probability one this includes a near-full range without cell bans, where Wang gives a more precise error bound for the log count of single transversals.” This avoids implying all o(n) deficits or an improvement where only one result applies.
2. **Vine.** Both substitutions identify exactly the same source and claim. No mathematical change.
3. **Front.** Confirmed. Removing whole classes preserves regularity and meets the local bound in the specified full table. The deduction from h = 1 now refers only to the two upper bounds.
