# Prior-work rescan for version 1.1.0

29 December 2026, by the coordinating agent (Claude). This is a short, bounded rescan. Version 1.1.0 makes no new claim of priority. It adds Lean proofs of the second paragraph of Theorem 1 and a credit to earlier work.

## Credit added in this version

- M. Grüttmüller, *Completing partial latin squares with prescribed diagonals*, Discrete Applied Mathematics 138 (2004) 89–97, doi:10.1016/S0166-218X(03)00272-5 (title, author, volume, pages and date confirmed with Crossref). We read the preprint version (Universität Rostock, Preprint 00/10, 2000), Theorem 2.2 and its proof. For k > 2 and odd n, its proof gives a partial row of k entries (a partial transversal of the addition table of $\mathbb Z_n$) that cannot be completed when n ≤ 3k−2 (k odd) or n ≤ 3k−3 (k even). For odd n, both cases say exactly n < 3k−1. Its Conjecture 5.2 says that C(k) = 3k−1. We found this during our own review on 28 December 2026 (Codex found it, and the coordinator checked it against the source); none was reported to us. The paper, the README and CORRECTIONS.md now credit it.
- Later work on the same conjecture, found in this rescan and not cited, because it concerns completing partial transversals (the positive direction), not lists without a transversal: Cavenagh, Hämäläinen and Nelson (2009), k = 3 and n prime; and the EJC paper 28(3) P3.60, which proves k ∈ {2, 3} for abelian groups of odd order and restates Grüttmüller's construction ([PDF](https://www.combinatorics.org/ojs/index.php/eljc/article/download/v28i3p60/pdf)).

## Searches

| Where | Query | Result |
|---|---|---|
| Web | partial transversal cyclic Latin square cannot be completed n < 3k−1, Grüttmüller conjecture | Grüttmüller (above); the EJC 28(3) P3.60 paper; Cavenagh, Hämäläinen and Nelson. Nothing that changes Theorem 1. |
| Web | Lean formalization, transversals, group table, compatible lists, deletion threshold, Müyesser–Pokrovskiy 7.4 | No formalization of this question. |
| GitHub repositories | `hall-paige`, `latin square transversal`, `group transversal threshold`, `complete mapping` | `zianyan233/random-hall-paige-counting` is Wang's paper (already cited as Zenodo 25264334): Lean checks finite implications of a counting theorem for §7.2, not lower bounds for §7.4. `burgerge/latin-square-transversal-parity`: Lean proofs of Best–Wanless parity conjectures, a different question. The complete-mapping repositories concern semigroups and rings. |
| GitHub code | `HasTransversal` in Lean | `google-deepmind/formal-papers` (Latin squares of order 4, orthogonality; not transversal thresholds); `keverage-guan/transversal` (a game formalization, unrelated). |

## Not searched

MathSciNet and zbMATH (no access), the Lean Zulip, and non-English sources. The README does not claim that the Lean proofs are the first formalization of anything.
