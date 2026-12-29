## Read-only referee report: Lean ↔ paper ↔ prose (branch release-1.1)

I read README.md, VERIFICATION.md, paper/main.tex (lines 1–200 and 645–670), lean/Quarter/{Definitions, Compatibility, Paper, PaperRange, Theorems, ProductOne, Applications, Weight, PrimeMap, Threshold, Repair, General}.lean and lean/QuarterAudit.lean. I skimmed the declaration headers of Parity, ParityLimit, Three, Endpoint and Root, plus .github/workflows/lean.yml and the Makefile. Nothing was built or run.

### (1) Table

| Item | Lean/prose says | Paper/code says | Verdict | Fix |
|---|---|---|---|---|
| `HasTransversal X Y Z` | ∃f, BijOn f X Y ∧ BijOn (x↦x·f x) X Z | A paper edge is xyz=1 in that order, so the paper's matching on X1, X2, X3 is HasTransversal X Y X3⁻¹ | MATCH | README says "maps X onto Z". The code requires a bijection; write "bijectively onto Z" |
| `Compatible` | Products agree for every hom to a CommGroup in the same universe `Type u` | Paper: Σπ(X_i)=0 in G/G′. `compatible_iff_abelianization` proves the two are equivalent, so the universe restriction loses nothing | MATCH | – |
| `Obstruction G m` | ∃ Finsets of card m, Compatible, ¬HasTransversal | Sets with no forbidden cells; mapping Z ↦ Z⁻¹ keeps card and compatibility | MATCH | – |
| `paperFloor` | p≤3: 3n/4; p%3=1: (2p+1)n/(3p); otherwise (p(2p+1)−1)n/(3p²) | ρ_2=ρ_3=3/4; (2p+1)/(3p); (2p+1)/(3p)−1/(3p²)=(p(2p+1)−1)/(3p²). ℕ division of nonnegative numbers is the floor | MATCH for p=2, 3, p≡1, p≡2 (mod 3) | – |
| `obstructionEnd` | p=3: (3n−3)/4; p%3=1: floor−2; otherwise floor−1 (this branch includes p=2) | Agrees with the README "Larger ranges" bullet. `ResidueRange` and `LargeRange` reduce to the same bounds; I checked by hand | MATCH | – |
| `published_lower_bound` | φ:G→*Q surjective, \|Q\|=p prime, \|G\|≥10, 2≤m, m+20≤paperFloor p \|G\| ⇒ Obstruction G m | Thm 1, second paragraph. Even order with an order-2 quotient: q=2. Even order with an order-3 quotient: q=3 and paperFloor 3 = 3n/4 = ⌊ρ_2 n⌋. Odd order: p divides \|A\| and A is abelian, so A (hence G) has a quotient of order p. Every case is covered. For n<30 the range is empty, so n≥10 loses nothing | MATCH (Lean is stronger: any prime quotient, every n) | See finding 4 on "for large n" |
| "p = 3 case since ρ_2=ρ_3" | – | Holds | MATCH | – |
| `quarter_product_one` | Index-2 subgroup, \|G\|=2k, k≥3, 2≤m<⌊3k/2⌋ ⇒ lists X, Y, T with product-one compatibility and no f, g with x·f x·g x=1 | The paper's order and convention. Range reaches ⌊3n/4⌋−1, wider than the paper's | MATCH | Optional: name the wider range |
| `two_place_obstruction` | m+2 ≤ paperFloor | README: m ≤ ⌊ρ_p n⌋−2 | MATCH | – |
| `sharp_lower_bound` | m ≤ obstructionEnd | Agrees with the README | MATCH | – |
| `cyclic_100` | Obstruction (Mult (ZMod 100)) 74 | 74 = ⌊75⌋−1 | MATCH | – |
| `exact_residue_range` | φ onto Mult(ZMod p), p prime, n≥10, m≥2: WeightObstruction (digit φ) m ↔ m ≤ obstructionEnd | README: "compatible lists whose costs rule out a transversal exist exactly up to the endpoint" | IMPRECISE | Write "whose residue costs (digit φ, values 0..p−1) give a strict deficit" |
| `compatible_iff_abelianization`, `transversal_compatible` | As README describes | – | MATCH | – |
| "Proof route" bullet | Two replacements in different lists | `repair` changes X by a and Y by b (Repair.lean) | MATCH | – |
| Grüttmüller "one size further" (p≡1 mod 3) | – | obstructionEnd = ⌊ρp⌋−2; Grüttmüller reaches ⌊ρp⌋−1 | MATCH | – |
| Theorem numbering | Thms 1–3, Lemmas 4–11, Thm 12, Lemma 13, Thm 14 | Shared counter. Labels in order: main, half, packs, indices, coset, supply, fraction, walk, select, spread, inv, gen, install, lines-thm. No claim environments are used | MATCH; the table covers every result | – |
| Table "no" rows | – | No declaration states Thm 1 first paragraph, Thm 2 (including its n/2 lower bound), Thm 3, Lemmas 4–11, Thm 12, Lemma 13 or Thm 14. All declarations concern Section 2 costs | MATCH | – |
| "73 listed declarations" | – | 73 `#print axioms` lines | MATCH | – |
| Axiom report link | evidence/lean-axioms.txt | **The file and the `evidence/` directory do not exist and are not tracked** | MISMATCH | Add the CI report before release |
| Abstract: "The counterexamples behind this sharpness are formalized in Lean 4." | Preceding sentence: sharp for every abelian group and every group of odd order | In Lean, the prime-order quotient is a hypothesis. For odd order, its existence needs A≠1 (odd order theorem), which is not formalized | IMPRECISE (slightly stronger than the table) | e.g. "…formalized in Lean 4, given a quotient of prime order" |
| What-is-new Lean bullet | "every group of order at least 10 with a quotient of prime order" | Matches `published_lower_bound` | MATCH | – |
| README "Lean checks the counterexamples…larger range" | – | `sharp_lower_bound` | MATCH | – |
| README "rest on absorption and hypergraph-packing" | – | "absorption" appears nowhere in main.tex; the paper uses Vine's resolution criterion, temporary classes and sampling | IMPRECISE | Use the paper's terms |
| VERIFICATION: "builds them on every push that touches lean/" | – | Workflow runs only on branches main, lean, lean-* (plus manual dispatch). release-1.1 does not trigger it | IMPRECISE | Name the branches |
| VERIFICATION: Lean/Mathlib v4.36.0, fails on warning/sorry/admit/native_decide/axiom/non-standard axioms | – | Toolchain v4.36.0, Mathlib inputRev v4.36.0. Workflow is strict because ALLOW_SORRY is absent. Grep finds no sorry, admit, native_decide or axiom | MATCH | – |
| Role of AI: "process-separated AI reviews compared the formal statements with this paper" | – | ADMISSION.md:12 marks that comparison "pending" | Becomes true once this review is filed | File it. Whether a coordinator-spawned subagent counts as "process-separated" is the owner's call |
| Grüttmüller arithmetic | m=n−k: n<3k−1 ⇔ 3m<2n−1 ⇔ 3m≤2n−2 ⇔ m≤⌊(2n−2)/3⌋ | Correct | MATCH | – |
| Compatibility after deletion | – | n odd ⇒ Σ_{Z_n}=0, so leftover rows+cols−symbols = −Σ(r_i+c_i−s_i)=0. A transversal of the leftovers would extend the partial one | MATCH | – |
| ⌊(2p−2)/3⌋ = ⌊ρ_p p⌋−1 | – | p≡1 mod 3: ρp=(2p+1)/3 (an integer), and (2p−2)/3 is that minus 1. p≡2 mod 3: ρp=(2p−1)/3+2/3−1/(3p), floor (2p−1)/3; ⌊(2p−2)/3⌋=(2p−1)/3−1 | MATCH | – |
| "whenever n<3k−1" (main.tex:651, README Earlier work) | – | Read literally, this includes k=n−1. There no non-extendable partial transversal exists: compatibility forces the last symbol. The m≥2 end needs k≤n−2 | IMPRECISE | Add "with k≤n−2" (or quote Grüttmüller's exact range) |

### (2) Findings by severity

1. **Missing axiom report.** README.md (Formal verification, first paragraph) and VERIFICATION.md (last paragraph) link `evidence/lean-axioms.txt`, and `Makefile:19` runs `cmp` against it. The file and the `evidence/` directory do not exist and are not in `git ls-files`. As things stand the link is dead and `make lean` would fail. Add the CI report before release.
2. **Abstract sentence is slightly stronger than the formalization.** README intro and main.tex:45 say "The counterexamples behind this sharpness are formalized." Here "this sharpness" means sharpness for *every group of odd order*. Lean takes the prime-order quotient as a hypothesis, and its existence for odd order uses Feit–Thompson (A≠1), which is not formalized. Suggested wording: "…formalized in Lean 4 for every group with a quotient of prime order."
3. **The Grüttmüller range lacks an upper bound on k.** main.tex:651 and README "Earlier work", first bullet. "whenever n<3k−1" needs "k≤n−2". The arithmetic and the compatibility logic are otherwise correct. I could not check that Grüttmüller's paper actually covers every k up to n−2 (m=2) and gives exactly this range.
4. **Misquoted hypothesis.** README "Theorem 1, second paragraph" bullet says 'The theorem says "for large n"'. The second paragraph of Theorem 1 (main.tex:87) has no such phrase; only the proof in Section 2 uses "for large n". Lean covers every n, since for n<30 the range is empty. Suggested wording: "The paper's proof assumes n large; Lean proves the statement for every n."
5. **`exact_residue_range` gloss.** README "Limit of that argument" bullet: "costs rule out a transversal" should say a strict deficit in the residue cost `digit φ`.
6. **Wrong term.** README, sentence under the table: "absorption" does not appear in the paper.
7. **CI trigger wording.** VERIFICATION.md, Lean paragraph: CI runs only on branches main, lean and lean-*. A candidate commit on release-1.1 needs a manual dispatch or a merge.
8. **Cosmetic.**
   - "bijectively onto Z" in the Definitions bullet.
   - main.tex:651 types a literal "Grüttmüller" where the rest of the file uses `\"u`. It is harmless under UTF-8 pdfLaTeX, but I did not build to confirm.

**Non-vacuity (Task 2).** Every hypothesis set is satisfiable with G = Multiplicative (ZMod 100), Q = Multiplicative (ZMod 2), p=2:

- `published_lower_bound`: m=2…55.
- `two_place_obstruction`: m up to 73.
- `sharp_lower_bound`: m up to 74.
- `exact_residue_range`: the iff is non-trivial on both sides.
- `quarter_product_one`: H = the even residues, k=50, m up to 74.

`cyclic_100` instantiates this G at m=74 through `even_cyclic`. No Lean term instantiates `published_lower_bound` itself, but the instance is plain.

**Not verified:**
- That the proofs compile, and the axiom output (out of scope, and the report file is absent).
- Bodies of the auxiliary lemmas beyond their statements.
- Grüttmüller's paper.
- That `check_axioms.py` does what VERIFICATION says.

Verdict: FIXES NEEDED
