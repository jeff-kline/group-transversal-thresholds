# C4. Computational dependencies

28 December 2026. Informed review of paper/main.tex, SHA-256 6f7bd686478866538d28591c1eac3a08e9696f0d7da10b1a2fb3a69114bf215a.

No numbered result, completion claim or example in this manuscript depends on a project computation. The paper can omit the four exploratory programs and use the proof-only AI disclosure.

| Working check | Proof dependency examined |
|---|---|
| barriers.py | Section 2 gives symbolic cost and sum repairs and the half-threshold example is explicit. Section 12 constructs both one-list obstructions. No finite enumeration closes a case. |
| prime.py | Sections 2–4 use symbolic residue calculations, subgroup indices, product-set results and rank inequalities. The semidirect example uses 31 dividing 125−1 and the displayed formulas. |
| untagged.py | Section 12 gives the distinctness, collision estimates and matching transfer for general order. Finite selector tests supply no lemma. |
| routing.py | Exercises an alternative dependency note outside the manuscript. Section 9 uses Vine's correction argument directly. |

This dependency review does not certify the programs or the alternative argument. No script output is needed to read the proof. The paper still relies on the mathematical sources it cites.
