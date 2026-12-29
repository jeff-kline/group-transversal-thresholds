# Check of the Lean statements and of every sentence about Lean (version 1.1.0)

**Round 1, 29 December 2026.** One cold Claude agent (Opus 5.5, read-only, fresh context, no build) compared the Lean declarations named in the README with the paper, and every sentence about Lean in the README, the abstract, `VERIFICATION.md` and the paper's Role of AI with the Lean source on branch `release-1.1` at commit 33d2222. Its report, as returned: [`reviews/lean-fidelity-claude-r1.md`](reviews/lean-fidelity-claude-r1.md). It found the definitions, `paperFloor`, `obstructionEnd`, `published_lower_bound`, `two_place_obstruction`, `sharp_lower_bound`, `cyclic_100`, the table rows, the theorem numbering, the count of 73 audited declarations and the arithmetic of the credit to Grüttmüller correct. Every theorem with hypotheses has a satisfiable instance ($G=\mathbb Z_{100}$, $p=2$). Its verdict was FIXES NEEDED.

| # | Finding | Disposition |
|---|---|---|
| 1 | `evidence/lean-axioms.txt` missing | Fixed: the axiom report of CI run 52414678782 on 33d2222 (identical to the frozen formalization's report) is now `evidence/lean-axioms.txt`. |
| 2 | Abstract sentence slightly stronger than the formalization: for groups of odd order, the existence of a quotient of prime order uses the odd order theorem, which is not formalized | Fixed: "… formalized in Lean 4 for every group with a quotient of prime order." This changes approved wording and is shown to the author for approval. |
| 3 | "whenever $n<3k-1$" needs $k\le n-2$ (at $k=n-1$ every partial transversal extends) | Fixed in Section 13 and in the README's *Earlier work*. Grüttmüller's construction was checked by hand for $(n,k)=(5,3),(7,5),(9,7),(9,5),(9,4)$. |
| 4 | README misquoted Theorem 1 as saying "for large $n$" | Fixed: "The proof in Section 2 takes $n$ large; Lean needs only $n\ge10$." |
| 5 | `exact_residue_range` described loosely | Fixed: the bullet now defines the residue cost and the strict deficit, as in `WeightObstruction`. |
| 6 | "absorption" is not a term of the paper | Fixed: the sentence now names product sets, arithmetic removal, the packing theorem for linear hypergraphs that builds on Vine's results, and probabilistic estimates. |
| 7 | CI trigger branches not named | Fixed in `VERIFICATION.md`. |
| 8 | "bijectively onto"; literal "ü" in the TeX | Fixed both. |

Role of AI: its sentence on comparing the formal statements with the paper rests on this check and on Codex's check of the table rows.

**Round 2, 29 December 2026 (UTC).** A second cold Claude agent (Sonnet, read-only) checked the eight changed sentences at commit 44e8ddf against the Lean source and the paper, and the pinned axiom report (73 lines, standard axioms only). Report, as returned: [`reviews/lean-prose-claude-r2.md`](reviews/lean-prose-claude-r2.md). All MATCH. Its optional remark, that the list of ingredients under the table omits the quasirandom (representation-theoretic) input of Theorem 2, was not adopted: the sentence names the main ingredients and does not claim to be complete.

Verdict: CLEAN
