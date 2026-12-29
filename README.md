# Sharp deletion thresholds for group multiplication tables

Jeffery Kline

**Status: version 1.1.0 admitted 2026-12-29.** Tag [`v1.1.0`](https://github.com/jeff-kline/group-transversal-thresholds/releases/tag/v1.1.0), version DOI [10.5281/zenodo.25734231](https://doi.org/10.5281/zenodo.25734231), all versions [10.5281/zenodo.25730910](https://doi.org/10.5281/zenodo.25730910). The proofs were checked by process-separated AI reviews; no independent human expert has examined them. Admission is a release decision, not peer review. [Read the paper (PDF)](paper/main.pdf) · [Review record](audit/README.md) · [Release record](ADMISSION.md)

Choose one cell in each row and each column of a group's multiplication table so that every symbol appears once. The Hall–Paige theorem, conjectured in 1955, tells us which finite groups admit such a selection, called a transversal. [Müyesser and Pokrovskiy](https://doi.org/10.1007/s00222-025-01328-x) asked how many rows, columns and symbols we can erase and still guarantee one.

For addition modulo a large even integer, the answer is one quarter. Erase the same number from each list. The remaining row and column labels must sum to the remaining symbols. Below one quarter by any fixed margin, this condition suffices. Just above one quarter, some choices satisfy it but admit no transversal.

In general we test sums in the largest abelian quotient. We answer their deletion questions asymptotically for cyclic groups and for the worst group of each order, retaining at least two entries per list. The guaranteed fraction for large groups depends on one prime: $2$ in even order and, in odd order, the least prime dividing the order of that quotient. It equals one quarter for $2$ and $3$ and tends to one third as the prime grows. The bound is sharp for every abelian group and every group of odd order. The counterexamples behind this sharpness are formalized in Lean 4 for every group with a quotient of prime order. As the minimum dimension of a nontrivial complex representation tends to infinity, the sharp fraction rises to one half.

With fixed positive slack we can also forbid a small proportion of cells at each label. We give the leading term of the log count of ordered families of $h$ cell-disjoint transversals for every $1\le h\le(1-\xi)M$, where $0<\xi<1$ is fixed and $M$ is the maximum family size. A hypergraph version shows that, for large $r$, zero-sum sets of nonzero vectors of $\mathbb F_2^r$ with size divisible by three and density at least $3/4+\varepsilon$ split into zero-sum triples, and that three quarters is sharp.

## What is new

[Müyesser and Pokrovskiy](https://doi.org/10.1007/s00222-025-01328-x) (Section 7.4) asked how many entries can be deleted from the three lists of a group table, at each order and in particular for cyclic groups, before a transversal may fail to exist; their random theorem already has a deterministic consequence for near-full lists. A note of the [Davis project](https://itsdavis.com/solved-conjectures/results/ryser-latin-square/resilience/) (14 December 2026) obtains simultaneous vertex and local cell deletion tolerance $10^{-8}n$ in odd abelian tables. [Vine](https://hexagonmath.org/abs/2612.08730) gives decompositions, counts and bounded prescriptions on full group tables, and Vine's [companion preprint](https://doi.org/10.5281/zenodo.25669021) gives an abstract criterion for resolutions of linear systems.

Here $\rho_p$ is the kept density of Theorem 1, one minus the erasable fraction: $\rho_p=3/4$ for $p=2,3$, $\rho_p=(2p+1)/(3p)$ for $p\equiv1\pmod 3$ and $\rho_p=(2p+1)/(3p)-1/(3p^2)$ for the other primes $p\ge5$, so that $\rho_p$ tends to $2/3$; and $K$ is the largest $s$ for which weights in $[0,1]$ on the allowed cells sum to $s$ at every chosen row, column and symbol. In the table results below, $\varepsilon>0$ is a fixed slack, $n$ is sufficiently large, the lists satisfy the sum condition, and up to $\beta n$ cells may be forbidden at each chosen row, column and symbol, for some $\beta=\beta(\varepsilon)>0$.

- **The sharp leading threshold (Theorem 1, principal result).** For every group of order $n$, lists of size $m\ge(\rho_p+\varepsilon)n$ contain a transversal. When $G$ has a quotient of order $p$, or of order three in even order, there are counterexamples, with no forbidden cells, at every size $m$ from $2$ to $\lfloor\rho_p n\rfloor-20$. This settles the deletion questions to leading order for cyclic groups, all abelian groups, every group of odd order and every group of even order with a quotient of order two or three. In odd order the governing prime is the least prime dividing the order of the abelianization, which can exceed the least prime dividing $n$ (Section 1 gives an example of order $125^j\cdot31$ with threshold $21/31$).
- **The half threshold (Theorem 2).** If every nontrivial irreducible representation of $G$ has dimension at least $D_\varepsilon$, density $1/2+\varepsilon$ suffices, with the same local allowance; and there are counterexamples at every size $m$ with $2\le m\le\lfloor n/2\rfloor$.
- **Counting packs (Theorem 3).** Above either threshold, for fixed $0<\xi<1$ and every integer $h$ with $1\le h\le(1-\xi)K$, the number $N_h$ of ordered collections of $h$ cell-disjoint transversals satisfies $\log N_h=hm(\log h-3)+B(h)+o(hn)$, where $B(h)$ is the maximum of a binary-entropy sum over fractional solutions; when the allowed cells form a regular table it also holds at $h=K$. Section 1 also states the completion of bounded partial transversals in the regular case, and of up to $\beta n$ prescribed whole transversals on the full compatible table.
- **A packing theorem for linear hypergraphs (Theorem 12).** Fix $k\ge3$ and a profile $k_1+\dots+k_s=k$. Let $H$ be a linear hypergraph on $N=km$ vertices split into parts of sizes $k_jm$, each edge having $k_j$ vertices in part $j$, with vertex labels in an abelian group summing to zero, and satisfying the four hypotheses (I), (L), (X) and (F) of Section 8 (the first three are Vine's). Then for fixed $\xi>0$ and $1\le h\le(1-\xi)K$, $\log N_h=hm(\log h-k)+B(h)+o(hN)$. The theorem needs all four hypotheses; it makes no general assertion about difference matrices.
- **One list, no designated rows (Theorem 14).** For fixed $\varepsilon>0$ and large order, a zero-sum set of nonzero vectors of $\mathbb F_2^r$ with density at least $3/4+\varepsilon$ partitions into lines, and in an abelian group of order coprime to six a zero-sum set of density at least $\rho_p+\varepsilon$, with $p$ the least prime dividing the order, partitions into zero-sum triples of distinct elements. In both cases the set must have size divisible by three. Both densities are sharp.
- **Formal verification.** The counterexamples of Theorem 1 are formalized in Lean 4, for every group of order at least 10 with a quotient of prime order. See [Formal verification](#formal-verification).

Not new: in the regular case, the decompositions and their counts follow from Vine's criterion once its hypotheses are verified; the work here is that verification on damaged lists. The proofs also use DeVos's classification of critical product sets, Kneser's theorem, an arithmetic removal lemma and the odd order theorem. Novelty is claimed only relative to the sources searched; see [the prior-work record](audit/P1-SEARCH-LOG.md).

## Earlier work

- **Partial transversals in cyclic groups.** [Grüttmüller](https://doi.org/10.1016/S0166-218X(03)00272-5), *Completing partial latin squares with prescribed diagonals*, Discrete Applied Mathematics 138 (2004), constructed partial transversals of the addition table of $\mathbb Z_n$, $n$ odd, with $k$ cells that do not extend to a transversal whenever $k\le n-2$ and $n<3k-1$. Deleting such a partial transversal leaves compatible lists, so his construction gives lists without a transversal for every $2\le m\le\lfloor(2n-2)/3\rfloor$. For a cyclic group of prime order $p\ge5$ this reaches $\lfloor\rho_p p\rfloor-1$, beyond the range stated in Theorem 1.
- **The question.** [Müyesser and Pokrovskiy](https://doi.org/10.1007/s00222-025-01328-x), *A random Hall–Paige conjecture*, Inventiones Mathematicae (2025), Section 7.4, Problems 7.3 and 7.4. Their theorems concern random lists, with a deterministic consequence for near-full lists; Theorem 1 here concerns worst-case lists at every density above the threshold.
- **Local deletions.** The [Davis project](https://itsdavis.com/solved-conjectures/results/ryser-latin-square/resilience/) note obtains simultaneous vertex and local cell deletion tolerance $10^{-8}n$ in odd abelian tables, and packing by iteration, so a positive linear simultaneous allowance already has precedent there. Our local constant for $p\ge5$ may be smaller; the contribution here is the sharp leading list density.
- **Resolutions.** [Vine](https://hexagonmath.org/abs/2612.08730) gives decompositions, counts and bounded prescriptions on full group tables, and Vine's [companion preprint](https://doi.org/10.5281/zenodo.25669021) supplies the criterion used in Section 7 and the correction and greedy results used in Sections 9 and 10. The resolution entropy upper bound goes back to [Boyadzhiyska, Das and Szabó](https://doi.org/10.1007/s10623-020-00771-6). [Hou and Zhang](https://arxiv.org/abs/2612.35504) give a criterion for regular systems whose condition (H4) does not apply here.
- **Counts on full tables.** [Eberhard, Manners and Mrazović](https://arxiv.org/abs/2003.01798) and their [quasirandom sequel](https://arxiv.org/abs/2209.02180) give much finer counts for full tables and quasirandom Latin squares.
- **Nearby problems.** [Li and Feng](https://zenodo.org/records/25414077) treat near-full abelian lists under Fourier conditions and [blockers](https://zenodo.org/records/25419516); [Wang](https://zenodo.org/records/25264334) counts transversals in a random-list perturbation model; at sampling probability one this includes a near-full range without cell bans, where Wang gives a more precise error bound for the log count of single transversals; [Cichacz and Suchan](https://dmtcs.episciences.org/articles/10998/download) give zero-sum partitions of all nonzero elements of noncyclic abelian groups of order a power of two; [Zhang and Yang](https://arxiv.org/abs/2606.13764) study the smallest zero-sum sets that fail to partition.

Section 13 of the paper gives the comparison in full.

## What the theorems do not say

- The results are asymptotic. Nothing here settles the finite critical window or the optimal constant $\beta$; the arithmetic removal input makes some constants extremely small.
- For groups of even order with no quotient of order two or three and with bounded nontrivial representation degree, the individual threshold is not settled here; Theorem 1 gives only the upper bound $3/4$ there.
- Exact packing at the fractional maximum $K$ is proved only in the regular case (regular tables, and regular hypergraphs in Theorem 12).
- The nonabelian odd-order case with $p\ge5$ relies on DeVos's classification of critical product sets, and even the single-transversal assertion uses the correction and greedy arguments of Vine's companion preprint.
- No result gives a new Hadamard matrix or other design.

## Reviews

A fresh Codex examiner read the integrated proof of every numbered result in a source snapshot that precedes some later clarifications, and found no gap that changes a conclusion, granted the cited results; it did not reread the clarifications. Earlier drafts of the parts had further process-separated Codex and Claude reviews; the defects they found (an early margin defect in the packing proposal, and three defects in Lemma 13 and Theorem 14) were repaired and rechecked. The title, the abstract and the prose of Section 1 were checked for claims, not reproved. [audit/README.md](audit/README.md) gives the coverage of each result and what no review has covered.

## Paper

The paper is [`paper/main.pdf`](paper/main.pdf), built from [`paper/main.tex`](paper/main.tex) with `make paper`. [VERIFICATION.md](VERIFICATION.md) gives the build and the recorded hash.

## Formal verification

The Lean 4 proofs are in [`lean/`](lean/) and use the library Mathlib. The CI build compiles every Lean file there. The files contain no `sorry` (Lean's marker for a missing proof), and the [axiom report](evidence/lean-axioms.txt) for 73 listed declarations shows only Lean's three standard axioms, `propext`, `Classical.choice` and `Quot.sound`. In the second column of the table, "yes" means that the paper proves the result, if needed with the help of results that it cites.

| Result | Proof in the paper | Formalized in Lean 4 |
|---|---|---|
| Theorem 1, second paragraph (compatible lists without a transversal) | yes | yes |
| Theorem 1, first paragraph (the guaranteed transversal) | yes | no |
| Theorem 2 (the half threshold) and Theorem 3 (counting packs) | yes | no |
| Theorems 12 and 14; Lemmas 4–11 and 13 | yes | no |

Lean checks the counterexamples of Theorem 1 for every finite group of order at least 10 with a quotient of prime order, over a larger range of sizes than the theorem states. The guaranteed transversals and the counts rest on theorems about product sets, arithmetic removal, a packing theorem for linear hypergraphs that builds on cited results of Vine, and probabilistic estimates. Formalizing them was outside the budget for this release.

The [review record](audit/README.md) identifies which proofs the AI examiners checked. No independent human expert has examined them.

- **Definitions.** `HasTransversal X Y Z`: a bijection $f$ from $X$ onto $Y$ such that $x\mapsto xf(x)$ maps $X$ bijectively onto $Z$. The third list holds the symbols themselves; the paper's third list in product-one notation is $Z^{-1}$. `Compatible X Y Z`: the products agree in every abelian image of $G$. `compatible_iff_abelianization` shows this is the condition in the abelianization, and `transversal_compatible` that every transversal satisfies it. `Obstruction G m`: three compatible lists of size $m$ with no transversal; no cell is forbidden.
- **Theorem 1, second paragraph.** `published_lower_bound`: if $G$ maps onto a group of prime order $p$, $n=|G|\ge10$ and $2\le m\le\lfloor\rho_p n\rfloor-20$, then `Obstruction G m`. With $p$ the prime of Theorem 1 this is its second paragraph; an even-order group with a quotient of order three is the case $p=3$, since $\rho_2=\rho_3$. The proof in Section 2 takes $n$ large; Lean needs only $n\ge10$. `quarter_product_one` restates the case of a quotient of order two in the paper's product-one notation.
- **Larger ranges, not stated in the paper.** `two_place_obstruction` gives the same conclusion for $m\le\lfloor\rho_p n\rfloor-2$, and `sharp_lower_bound` up to $\lfloor(3n-3)/4\rfloor$ for $p=3$, $\lfloor\rho_p n\rfloor-2$ for $p\equiv1\pmod 3$ and $\lfloor\rho_p n\rfloor-1$ otherwise, including $p=2$. For example `cyclic_100` gives lists of size 74 in $\mathbb Z_{100}$ with no transversal.
- **Proof route.** The Lean proof uses costs from the quotient, as Section 2 does, but restores compatibility by two replacements in different lists, so it needs no trivial right stabilizer.
- **Limit of that argument.** `exact_residue_range`: for a group of order at least 10 and a fixed labelling of a quotient by $\mathbb Z_p$, give each element the residue of its image in $\lbrace 0,\dots,p-1\rbrace$ as its cost. Compatible lists in which the cost of $Z$ exceeds the costs of $X$ and $Y$ together, which rules out a transversal, exist exactly for the sizes $m\ge2$ up to the endpoint in `sharp_lower_bound`. It says nothing about other obstructions: for cyclic groups of prime order $p\equiv1\pmod 3$, Grüttmüller's construction goes one size further.
- **Not formalized:** the first paragraph of Theorem 1, Theorems 2, 3, 12 and 14, and Lemmas 4–11 and 13.

## Citation

Jeffery Kline, *Sharp deletion thresholds for group multiplication tables*, version 1.1.0, 2026, [doi:10.5281/zenodo.25734231](https://doi.org/10.5281/zenodo.25734231). All versions: [doi:10.5281/zenodo.25730910](https://doi.org/10.5281/zenodo.25730910). See the [citation metadata](CITATION.cff) and [correction policy](CORRECTIONS.md).

The paper is also deposited on Hexagon as [hexagon:2612.10771](https://hexagonmath.org/abs/2612.10771) under CC BY 4.0. Hexagon does not assign DOIs, so please cite the version DOI.

## License

GPL-3.0-only; see [LICENSE](LICENSE). The paper itself (`paper/main.tex` and `paper/main.pdf`) is also available under CC BY 4.0.

## Correction (29 December 2026)

**Correcting the record.** Version 1.0.0 gave compatible lists without a transversal in the second paragraph of Theorem 1, and for cyclic groups described their sizes as reaching $\lfloor\rho_p n\rfloor-20$, without citing earlier work. Grüttmüller (Discrete Applied Mathematics 138 (2004) 89–97) had constructed partial transversals of the addition table of $\mathbb Z_n$, $n$ odd, that do not extend to a transversal. Their complements are compatible lists without a transversal for every $2\le m\le\lfloor(2n-2)/3\rfloor$, which for cyclic groups of prime order $p\ge5$ reaches $\lfloor\rho_p p\rfloor-1$. We found this during our own review on 28 December 2026; none was reported to us. We are correcting the record: the credit belongs to Grüttmüller for these cyclic cases, and version 1.1.0 cites his work in Section 13 and in the README. No theorem, proof or other claim changes. The tag v1.0.0 and its archive are unchanged.
