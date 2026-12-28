# C8. Introduction, second rewrite

28 December 2026. Informed Codex comparison of the introduction with its predecessor and the stated results. I read each sentence and grouped adjacent sentences with the same source. The numbering in parentheses below identifies the ten requested checks. This review concerns equivalence of claims and the order of definitions. It does not re-examine the proofs.

**Decision.** Retain the new introduction. All ten highlighted assertions follow in context. One inherited sentence about repairing the parity example needs a size qualification. No theorem needs to change.

| Compared file | SHA-256 |
|---|---|
| audit/inputs/intro-before-v2.tex | 216e2e9e4807c3e19800a9baaf89837f73c5464e9706041f83ab7158fd75709d |
| audit/inputs/intro-after-v2-writer.tex | f191c36914a9eea6b87062c5e52ce353624b9bfa9f2d365a1173c1eca752c205 |
| paper/main.tex at comparison | f99e9ca660b7699be48ecf9c224e0743c5d420ce57e64f9de57d6b011899e0c3 |

The proposed text matched the live Section 1 byte for byte. I compared the three theorem environments, seven displayed equations (including two inside the theorems) and one comparison table as separate collections, allowing reordering. Each collection matched exactly. The 12 cross-references, 15 citation commands and three labels matched with multiplicity.

## Required qualification

New lines 8–12, old lines 39–43. The illustration starts with only m > n/2. The next sentence about repairing the sum condition could therefore be read as applying even to m = n. For even cyclic order, the sum of the full list is n/2 modulo n, so two copies of the input sum give zero while the symbol sum is nonzero. With every label already included, no replacement can restore compatibility. Section 2 uses the repair only in the smaller range where its cost leaves a strict obstruction. Replace the last two sentences of this example with the following.

> These choices need not satisfy the sum condition. For \(n/2<m\le\lfloor3n/4\rfloor-20\), Section 2 shows how to meet that condition with at most two changes while preserving the obstruction. For other primes it replaces parity by residue costs.

This also removes “cheapest” before costs have been defined.

## Sentence comparison

| New lines | Old lines | Assessment |
|---|---|---|
| 1–2 (1) | 1–4 | The selection rule is the full-table perfect matching after inverting the third list. “Transversal” is correct. The historical assertion and four attributions are unchanged. |
| 4 (2–3) | 4–8, 32 | The deletion question now names all three lists. “How much of a table” means the fraction erased from each list. The abelian sum follows by summing row plus column equals symbol, with each label counted once. Keep the restriction to choices satisfying the sum condition close to the question. |
| 6 (4) | 17–25, 32–36 | Equal deletions give m retained labels per part. Deleting at most a quarter minus fixed positive slack leaves the required density. For large even cyclic order the quotient of order two exists. At m = floor(3n/4) − 20 there are compatible failures, with deletion fraction just over a quarter. This says nothing about the first integer above a quarter or equality. |
| 8–12 (5) | 39–43 | The cyclic setting carries over from line 6. Each of n/2 odd symbols consumes exactly one odd input. The two input lists supply 2(m−n/2), giving the stated necessary inequality. Parity explains the obstruction. Sufficiency comes from Theorem 1. Qualify the repair as above. |
| 14 | 2, 32–36, 45 | The roadmap accurately describes the order of presentation. “Which prime governs the bound” would avoid suggesting an exact individual threshold in every even group. |
| 16–20 (6) | 4–8 | The largest abelian quotient is G/G′. The group, projection, tagged lists, edge order, inversion and necessity of compatibility agree. Inverting the third label negates its image, giving exactly the earlier ordinary-symbol convention. |
| 20–28 (7) | 8–15 | The prime rule and three cases agree. The added limit follows because the terms of orders 1/p and 1/p² vanish. The limit 2/3 refers to retention, hence 1/3 to deletion. |
| 30 (8) | 16 | A table cell determines its unique symbol, hence one edge. Forbidding that edge removes the cell from consideration. The incidence maximum still ranges over each retained row, column and symbol. Extension outside the lists is unchanged. |
| 31–43 | 17–29 | Theorems 1 and 2 retain every quantifier, constant, quotient alternative and endpoint. The perfect-group implication and isolated identity construction are unchanged. |
| 45–50 (9) | 31–36 | The return to the earlier question is a transition. The empty and singleton cases, m ≥ 2 convention, both notions of guaranteed size, families, complement, worst group, monotonicity qualification and half-threshold limit remain intact. |
| 52 | 45 | Identical example. The action gives the additive commutator subgroup and quotient of order 31. The resulting retained fractions are 21/31 for the example and 18/25 in the worst case at that order. |
| 54–60 (10) | 47–53 | The new transition is supported by the following definition of ordered packs. The common-vertex bound, degree estimate, incidence map, capacity and entropy programs, log convention and feasibility observation agree. |
| 61–68 | 54–61 | Theorem 3, the fixed-slack interval and separate regular endpoint agree. The interpretation of the two terms still specifies the linear range for coloring and directs the reader to the one-class formula. |
| 70 | 63 | The 76 percent example uses slack 0.01 and local fraction 0.0001. After floor(n/10000) disjoint classes with no initial bans, one more is allowed. The asymptotic optimum and constant-weight example are unchanged. |
| 72 | 65 | Same bounded prescriptions in a regular compatible table, with bounded membership at each vertex. The separate linear allowance concerns whole transversals on full compatible lists. The residual degree, local bound and orthogonal-square implication are intact. |
| 74–75 | 67–68 | Same obstruction, dual ordering, index, coupling, fractional weights, mixing and walks. “Gives” replaces “produces” without changing scope. |
| 77–81 | 70–74 | Same regular criterion, irregular construction, projection, upper-bound deduction, dependencies, four hypotheses and difference-matrix limitation. |
| 82–103 | 75–96 | The six comparisons and attributions in the table are unchanged. |

## Order of definitions

No new symbol is used prematurely by the reordering. The cyclic example introduces n and m locally. The general setup reintroduces them before the theorems. The quotient notation precedes compatibility, the prime precedes the formula and the forbidden set precedes its degree. The incidence map precedes the two optimization programs.

For a literal definitions-first convention, two inherited points remain. The entropy function is defined immediately after the display that first uses it. The positive constant in K ≥ c_ε n is implicit. The first can move ahead of the display and the second can read “for some c_ε > 0.” Neither is a new logical dependency.

For clarity after the full-table opening, add “After erasures we require one occurrence of each remaining row, column and symbol, using only the remaining cells.” In the question use “what fraction of each list” and in the cyclic answer use “the limiting fraction is one quarter.” These are optional clarifications.

## Recheck of the integrated revision

**Pass.** The introduction in paper/main.tex, SHA-256 bc52651ad312cb4c5a2a4fb568a5360a737714786f2c3a9e3d6a16b1499852a3, differs from the writer's input only on lines 2, 4, 6 and 12 of Section 1. I verified the definition on retained lists, the fraction per list, the limiting interpretation of one quarter and the corrected repair range. The required qualification is in place. All theorem, display, table and reference comparisons still pass. No outstanding mathematical issue in this rewrite.
