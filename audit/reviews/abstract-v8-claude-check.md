**PASS WITH FIXES** (body); proposed title: do not use as written.

Basis: main.tex §1, Thms 1–3, 12, 14, Scope.

## Part A: claims
1. Transversal definition: SUPPORTED (§1).
2. "conjectured in 1955 … proved in 2009": conflicts with the paper. §1 credits Wilcox, Evans and Bray et al.; the bibliography dates Bray et al. 2020. FIX: drop "in 2009" ("and it is now a theorem").
3. "How robust are they?": UNCLEAR ("they" can read as Hall and Paige). FIX: "How robust are transversals?"
4–5. MP question, "answer asymptotically": SUPPORTED (§1 "The deletion questions"; Scope).
6. Equal numbers and sum condition: SUPPORTED (§1; inverting X3 gives this form).
7. Even cyclic limit one quarter: SUPPORTED (Thm 1, rho_2 = 3/4).
8. "Erase less … slightly more": SUPPORTED (Thm 1). It is weaker than the theorem, which gives counterexamples at every kept size 2 … floor(3n/4)−20.
9. "In general … 1−rho_p": (a) the parenthesis is wrong as worded. A4 has even order and abelianization C3: the least prime of the abelianization is 3, but the paper sets p = 2. (Value unaffected.) (b) MISSING HYPOTHESIS: large order and fixed margin. (c) rho_p is a kept density, never introduced as such.
10. "sharp for every abelian …": SUPPORTED asymptotically (Thm 1 lower bound; "Deletion questions"). Even groups without a quotient of order 2 or 3 are rightly not claimed.
11. Half: the threshold and sharpness are SUPPORTED (Thm 2). But "almost half the table" is FALSE as read: what is erased is almost half of the rows, columns and symbols, which removes far more than half the cells. "Groups whose … dimension tending to infinity" should be a sequence or a large minimum degree (D_eps).
12. Cell removal: OVERSTATED slightly. Thm 1 allows only Delta(F) <= beta n, beta small and depending on eps. FIX: "up to a small fixed proportion of the cells in each row, column and symbol".
13. Counting: "any number of families" is wrong. h is the number of transversals in one family (Thm 3). FIX: "we count families of h disjoint transversals, to leading order in the exponent, for every h up to any fixed fraction below the maximum". Omitting the regular endpoint is fine.
14. Hypergraphs and F_2^r: SUPPORTED (Thms 12, 14 case 1; distinctness, nonzero, zero sum, divisibility and large r are all present).

## Part B: reach
- Length: **marginally over**: wc on the TeX source gives 307 (target 250–300). Edit 2 and 3 bring it under.
- Motivation and importance early: motivation yes; importance only partly, with the headline after about 90 words.
- No unexplained jargon: **not met** (abelianization, irreducible representations, rho_p, leading order in the exponent, linear hypergraphs).
- Memorable headline: partly. "One quarter" is good but buried.
- Second paragraph not overly detailed: the last paragraph is acceptable. The middle one is **not met**.

Three edits:
1. Lead the results paragraph with the headline: "For addition modulo a large even number, the answer is one quarter."
2. Replace the rho_p, sharpness and representation sentences with: "In general the safe fraction of rows, columns and symbols is governed by a single prime: it is one quarter when that prime is 2 or 3 and approaches one third as it grows: in large groups, any fixed margin below this is safe. This is sharp for every abelian group, every group of odd order and the worst group of each order. For large groups far from commutative, in a precise representation-theoretic sense, it rises to one half." This removes rho_p and the parenthesis.
3. Cut "The method extends to linear hypergraphs under explicit hypotheses; as an application" to "Our methods also show that".

## Part C: title
"Erasing a quarter of a group multiplication table" is **misreadable and effectively inaccurate**: it says a quarter of the cells. The result erases a quarter of rows, of columns and of symbols. It also names only the p = 2, 3 value.

**Pick: the fallback, "Sharp deletion thresholds for group multiplication tables".** It is accurate, though flat. A statement title naming "a quarter" would need "rows, columns and symbols" plus the sum condition to be exact.
