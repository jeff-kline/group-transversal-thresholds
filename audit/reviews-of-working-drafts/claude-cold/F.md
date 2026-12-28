# Referee report F — ODD-LP.md

Status: COMPLETE. Verdict: CONFIRMED (see section 2).

Input read: `./inputs/ODD-LP.md` only. No other file opened, no web, no computation.

## 0. Prior expectation (written before reading the proof)

Expected shape of the argument. The object is presumably the 3-partite 3-uniform
hypergraph on A ⊔ B ⊔ C with edges the solutions of a + b + c = 0 (or a + b = c).
A fractional perfect matching with every edge weight ≤ K/n is an LP feasibility
problem. By Farkas / separating hyperplane, it is feasible iff for every potential
u on the vertices,
  Σ_v u(v) ≤ (K/n) Σ_e (u(a)+u(b)+u(c))_+ .
So the proof has to show that positive mass of u is "seen" by quadratically many
edges. I expect: (i) a counting/robustness step via Kneser (sumsets of dense sets
are large unless stabilised by a subgroup) and arithmetic removal (few solutions ⇒
delete o(n) elements to kill all), (ii) an extremal step identifying the obstruction
as preimages of intervals in a cyclic quotient Z_d, with threshold ρ_d, (iii) an
explicit coupling ("coupled ranks") on a model space giving a feasible near-uniform
matching, and (iv) a reduction from general u to level sets.

Where I expect it to fail, in order of prior likelihood:
1. Uniformity in p: removal-lemma constants are group-independent, but anything
   that passes through "ρ_d is monotone in d" or "ρ_p − ρ_d ≥ something" can
   degenerate as p → ∞ (gaps of size O(1/p)); ε-room can be eaten by rounding/floor
   terms of size 1/p or 1/d only if d is bounded in terms of ε.
2. Composite quotients: least prime factor p controls prime quotients, but the
   obstruction may live on Z_d with d composite (or on non-cyclic quotients), and
   ρ_d for composite d need not be ≤ ρ_p. "Competing quotients" for two primes is
   exactly where a product obstruction on Z_{pq} could slip through.
3. Removal lemma gives a qualitative "δ(ε)" with tower-type dependence and removes
   εn elements — it does not by itself give a weighted (LP-dual) inequality; passing
   from sets to real-valued potentials needs a layer-cake argument that is often
   skipped. Also removal only yields solution-free after deletion, and Kneser is then
   applied to the trimmed sets: the loss must be tracked against ε.
4. Perfect matching needs |A| = |B| = |C|; "density λ" must mean equal sizes exactly.
5. Quantifiers: C_ε must not depend on G, p, or the sets.

## 1. Per-claim table

| # | Claim | Location | Issue | Verdict | Evidence | Must-fix | Coverage |
|---|-------|----------|-------|---------|----------|----------|----------|
| 1 | Ingredient 1: arithmetic triangle removal, κ = κ(τ) uniform in G; fewer than κn² zero-sum triples ⇒ delete ≤ τn per set to become triple-free | "Three ingredients", item 1 | None material. Relies on the graph triangle removal lemma (external, standard, not cited). The sketch is the Král–Serra–Vena reduction. | CONFIRMED (conditional on graph triangle removal) | Tripartite graph on 3 copies of G, edge (g,i)→(g+x,i+1) for x in X_i. Triangles = n × (#solutions) < κn³ on 3n vertices. Removal deletes ≤ δ(3n)² edges; labels losing ≥ n/3 copies number ≤ 27δn per set, so take δ ≤ τ/27. A surviving solution has n edge-disjoint triangles (indexed by g₁) and loses < 3·(n/3) = n of them, so one survives: contradiction. κ depends on τ only. | no | Re-derived the whole reduction by hand, including the count 27δn and the edge-disjointness. Did not re-prove graph removal. |
| 2 | Ingredient 2: triple-free nonempty Y_i ⇒ with H = Stab(Y₁+Y₂), index d, coset counts satisfy Σa_i ≤ d+1; Σ card(Y_i)/n ≤ 1+1/d; d ≥ p | item 2 | None. "d ≥ p" silently needs d ≠ 1; this holds because Y₃ nonempty and Y₁+Y₂ ≠ G. | CONFIRMED (conditional on Kneser's theorem) | Kneser: card(Y₁+Y₂) ≥ card(Y₁+H)+card(Y₂+H)−card(H), so Y₁+Y₂ contains ≥ a₁+a₂−1 H-cosets; −Y₃ avoids them, so a₃ ≤ d−(a₁+a₂−1). d divides n; d = 1 would force Y₁+Y₂ = G, contradicting −Y₃ ≠ ∅ disjoint from it. | no | Full hand check. Kneser itself taken as external. |
| 3 | Ingredient 3, integer parts, d = 3u+1: J uniform on {0..2u}, K = J+u mod t, M = 3u−J−K are each uniform on {0..2u} with sum 3u = d−1 | item 3, first paragraph | None. | CONFIRMED | For J ≤ u, J+K = 2J+u ∈ {u, u+2, …, 3u}; for J ≥ u+1, K = J−u−1 and J+K = 2J−u−1 ∈ {u+1, u+3, …, 3u−1}. Together each value of u..3u exactly once, so M is a bijective image of J, uniform on {0..2u}. K is a shift mod t, uniform. dρ_d = (2d+1)/3 = 2u+1 = t, so levels 0..t−1 are the right support. | no | Full hand check. |
| 4 | Ingredient 3, integer parts, d = 3u+2: bump one coordinate with probability (x+1)/(3u+3); each marginal becomes the integer part of Uniform[0, t+α], α = t/d, t+α = dρ_d; at most one truncated level | item 3, first paragraph | None. | CONFIRMED | Σ(x_i+1) = 3u+3, so probabilities sum to 1; new sum = 3u+1 = d−1. The bump probability for coordinate i depends only on that coordinate, so level j keeps 1/t − (j+1)/(t(3u+3)) and gains j/(t(3u+3)): mass (3u+2)/(t(3u+3)) = d/(t(d+1)) for j ≤ t−1, and level t gets t/(t(3u+3)) = 1/(d+1). Uniform[0,t+α] gives 1/(t+α) = d/(t(d+1)) per full level and α/(t+α) = 1/(d+1) for the top. dρ_d = (2d−1)(d+1)/(3d) = t(d+1)/d = t+α since 2d−1 = 3t. Level t is reachable only by the single bumped coordinate. | no | Full hand check of flows, totals, and the identity t+α = dρ_d. |
| 5 | Ingredient 3, fractional parts: spherical-zone coupling gives conditional Uniform[0,l_i] with sum (Σl_i)/2; hence s_i ~ Uniform[0,ρ_d], Σ floor(d s_i) = d−1 a.s., Σ s_i ≥ 1+σ_d | item 3, second paragraph | None. The construction needs the sphere point independent of the integer parts and the triangle chosen as a function of the lengths; this is implicit but harmless. | CONFIRMED (Archimedes' zone theorem external, standard) | Lengths (1,1,1) or (1,1,α) with 0<α<1 satisfy the triangle inequalities. ⟨v_i, U⟩ is Uniform[−l_i,l_i] for U uniform on S², and the three sum to 0. Density check for d≡2: full levels d/(t(d+1)) per unit length; top level (1/(d+1))/α = d/(t(d+1)). Same density, so d·s_i is uniform on [0,t+α]. Sums: d≡1: (d−1+3/2)/d = 1+1/(2d). d≡2: untruncated (d+1/2)/d, truncated (d+α/2)/d = 1+t/(2d²) = 1+(2d−1)/(6d²). The minimum is the truncated value = 1+σ_d. | no | Full hand check of marginals, floor-sum and both sum values. |
| 6 | Rank-sum bound: with r_i = λs_i/ρ_d, Σr_i ≥ 1+1/p²+ε for every prime d ≥ p | item 3, last paragraph and display | Two unstated steps, both true: (a) "(d−2)/(6d²) ≤ 1/(6p)"; (b) "increasing λ by ε adds at least ε" needs the multiplier (1+σ_d)/ρ_d ≥ 1. The margin at p = 5 is thin but positive. | CONFIRMED | (1+σ_d)/ρ_d = 3/2 − δ_d/ρ_d with δ_d = (3/2)ρ_d−1−σ_d = 0 (d≡1) or (d−2)/(6d²) (d≡2); checked: (3/2)ρ_d = 1+(d−1)/(2d²) for d≡2, minus (2d−1)/(6d²) gives (d−2)/(6d²). (3/2)ρ_p ≥ 1+1/(2p)−1/(2p²) in both residue classes. ρ_p/ρ_d ≤ (2/3+1/15)/(2/3) = 1.1 ≤ 9/8. So Σr_i at λ=ρ_p is ≥ 1+(5/16−1/(2p))/p, and 5/16−1/(2p) > 1/p iff p > 4.8. Multiplier ≥ 3/2−1/(4d) ≥ 1.45 ≥ 1. Spot values by hand: (p,d)=(5,5): 1.06 vs 1.04; (5,11): ≈1.067 vs 1.04; (7,11): ≈1.059 vs ≈1.020; (11,17): ≈1.033 vs ≈1.008. | no | Algebra checked in general; four spot values by hand arithmetic (no computation run). |
| 7 | Monotonicity: ρ_d is decreasing along primes d ≥ 5 | item 3, "ρ_d decreases with the prime d" | Justification is one clause. It is true. Note where it is used: not in the rank-sum display (which needs only ρ_p/ρ_d ≤ 9/8) but later, for λ−ρ_d ≥ ε. | CONFIRMED | ρ_d − 2/3 = 1/(3d) (d≡1) or (d−1)/(3d²) (d≡2). The only non-obvious comparison is d≡2 against a later d′≡1, worst case d′ = d+2: (d−1)/(3d²) − 1/(3(d+2)) = (d−2)/(3d²(d+2)) > 0. Other three cases are monotone functions of d. E.g. ρ_5 = 0.72 > ρ_7 ≈ 0.7143 > ρ_11 ≈ 0.6942 > ρ_13 ≈ 0.6923. | no | All four residue-pair cases checked. |
| 8 | Dangerous vector ⇒ obstruction index d is prime, divides n, and Σa_i = d+1 | "Why a single modulus can suffice", first paragraph | None. "Nonempty for large n" holds for every n since γ > τ. | CONFIRMED | Σ card(Y_i)/n ≥ Σr_i − 3τ ≥ 1+1/p²+ε−3τ, and ≤ 1+1/d, so 1/d > 1/p² (3τ = 3ε²/1000 < ε). A composite divisor of n is ≥ p², so d is prime. If Σa_i ≤ d then Σ card(Y_i) ≤ n, contradiction. Side remark: this also gives d < 1/(ε−3τ), so for p ≥ 1/(ε−3τ) there are no dangerous vectors at all. | no | Full hand check. |
| 9 | Competing quotients: two distinct prime indices d ≠ e cannot both arise from dangerous vectors of the same three orderings | second paragraph of that section | None material. Wording: "the index" of a dangerous vector is not canonical (it depends on the deletion chosen). The argument does cover this, because it never assumes the two vectors are distinct or the deletions related; the text says so only in its last sentence. | CONFIRMED | Pigeonhole: among 3 parts, two have the same order between r and r′; call the smaller one the d-vector, parts 1,2. For i = 1,2: prefix(r)_i ⊂ prefix(r′)_i, so all but ≤ 2τn of prefix(r)_i lies in Y_i ∩ Y′_i ⊂ (a_i H-cosets) ∩ (b_i H′-cosets), of size a_i b_i n/(de) (G → G/H × G/H′ is onto: image order is divisible by d and e). Part 3: r₃ ≤ a₃/d + τ. Total 5τ as stated. a₁b₁+a₂b₂ ≤ max(a₁,a₂)(b₁+b₂) ≤ max(a₁,a₂)·e since b₃ ≥ 1 and Σb_i = e+1. max(a₁,a₂)+a₃ = d+1−min(a₁,a₂) ≤ d. So Σr_i ≤ 1+5τ < 1+1/p²+ε. Applies verbatim to r = r′ with two different deletions. The case d = e with H ≠ H′ is not excluded and does not need to be (see row 10). | no | Full hand check, including the degenerate cases r = r′ and same prime with different subgroups. |
| 10 | For the chosen prime d, a.e. coupled rank vector with all r_i ≥ γ is not dangerous, hence spans ≥ κn² prefix triples | third paragraph of that section | None. First use of monotonicity (row 7) and of the floor-sum identity (rows 3–5). | CONFIRMED | r_i − s_i = r_i(λ−ρ_d)/λ ≥ γ·ε (λ ≤ 1, λ−ρ_d ≥ λ−ρ_p ≥ ε) = ε²/8 > τ. So card(Y_i) ≥ n(r_i−τ) > n s_i ≥ (n/d)·floor(d s_i), forcing a_i ≥ floor(d s_i)+1 for cosets of whatever index-d subgroup the deletion produced. Sum ≥ d−1+3 = d+2 > d+1. The coupled vector meets the other "dangerous" preconditions (r_i ≤ λ, Σr_i ≥ 1+1/p²+ε a.s.) by row 6, so "not dangerous" really means ≥ κn² triples. Subgroup-independence means no uniqueness of H is needed, only of the prime. | no | Full hand check. |
| 11 | LP step, case all r_i ≥ γ: (−W)_+ ≤ L₀/(κn²) | "From ranks to bounded fractional weights", first paragraph | None. | CONFIRMED | Parts sorted increasingly by w, so every vertex of a prefix has weight ≤ the weight at the rank; each prefix triple e has −Σw ≥ −W, so L(e) ≥ (−W)_+; there are ≥ κn² such edges (row 10). Ties in the ordering are harmless. | no | Full hand check. |
| 12 | LP step, case some r_i < γ: (−W)_+ ≤ Σ_{e∋x} L(e)/((ε−γ)n) | second paragraph | None. | CONFIRMED | Other two ranks sum to > 1+ε−γ. Number of (y,z) in the two prefixes with y+z = −x is ≥ card(P_j)+card(P_k)−n > (ε−γ)n. x is exactly the vertex at rank r_i, and y,z have weights ≤ those at their ranks, so each such edge has L(e) ≥ (−W)_+. Two small ranks at once is impossible (third rank would exceed 1). | no | Full hand check. |
| 13 | Averaging and the separating-hyperplane test: −Σw ≤ (m/(κn²) + 3/((ε−γ)n))·L₀ certifies a fractional perfect matching with weights ≤ C_ε/n | final display and last paragraph | The test is attributed to DENSE.md, which I did not open (unverified dependency). It is not load-bearing: the test is plain Farkas/compact-convex separation. | CONFIRMED | Vertex marginal: ceil(n r_i) = k on an r-interval of length 1/n, density 1/λ, so probability 1/(λn) = 1/m; hence E W = (Σw)/m and E Σ_{e∋x_i} L(e) ≤ L₀/m per part. Farkas, derived independently: {Af : 0 ≤ f ≤ c} is compact convex; the all-ones vector lies in it iff for every y, Σ_v y_v ≤ c·Σ_e (Σ_{v∈e} y_v)_+. With y = −w this is −Σw ≤ c·L₀. The proof gives c = C/n with C = λ/κ + 3/(ε−γ) ≤ 1/κ + 24/(7ε). | no | Full hand check; Farkas form re-derived without DENSE.md. |
| 14 | Uniformity in p and quantifier order: C_ε depends on ε only; ordering and prime may depend on the dual weights | throughout; last sentence | None on uniformity. Presentation: (a) "for all sufficiently large n" is never needed and its dependence is unstated; (b) C_ε is of triangle-removal (tower) type in 1/ε, which the statement does not say; (c) m = λn integer and λ ≤ 1 are implicit. | CONFIRMED (statement slightly IMPRECISE) | Every numerical constraint involves only ε: γ = ε/8, τ = ε²/1000, κ = κ(τ); needed inequalities γ > τ, 3τ < ε, 5τ < ε, γε > τ, ε−γ > 0 hold for all 0 < ε < 1/20. p enters only through p ≥ 5 (row 6), d ≥ p (rows 2, 6, 10) and "divisors below p² are prime" (row 8). No step uses n large: prefixes have ≥ γn > τn elements for every n. | no | Traced every constant to its definition. |
| 15 | Counterexample search against the claim itself | — | None found. | No counterexample | (i) Natural extremal family, p ≡ 1 mod 3, G = Z_p × K, all three sets = t full cosets of K plus a fraction β of the next one (t = (2p+1)/3). Summing the Z_p-class over a perfect fractional matching gives F₀ − F₂ = (n/p²)(t − β(p+1)), where F₀ is the weight on the class triple (0,0,0) and F₂ on class-sum 2p. At β = 0 (density exactly ρ_p) this forces an edge of weight ≥ t/n ≈ 2p/(3n): so no p-uniform constant exists at λ = ρ_p, and the ε in the hypothesis is doing real work. At β = εp it forces weight ≥ (t − εp(p+1))/n, at most ≈ 1/(9εn) over all p: consistent with the claim, and shows C_ε ≳ 1/(9ε) is necessary (inference from this one family). (ii) Composite and coprime-product quotients are excluded by rows 8–9. (iii) A prime d > p with d ≡ 2 and d < 2p admits sets of density > ρ_p inside t+1 cosets mod d; hand check for (p,d) = (7,11) found no dual obstruction from the class-sum potential. | no | Hand calculations only; three families tried. This is an unsuccessful attack, not a proof of the claim. |

## 2. Final verdict

**CONFIRMED** (conditional on three standard external theorems; minor imprecision in the statement).

The claim follows from the argument as supplied, with the stated quantifiers and uniformly in p. I checked every step by hand and found no invalid implication and no quantitative failure. The points singled out for attack all hold: the coupled ranks have uniform marginals on [0,ρ_d], satisfy the floor-sum identity Σ floor(d s_i) = d−1 almost surely, and have Σs_i ≥ 1+σ_d with σ_d exactly the truncated-level value (rows 3–5); the bound Σr_i ≥ 1+1/p²+ε holds for every prime d ≥ p, with the tightest case p = 5 (row 6); ρ_d is decreasing along primes, the worst case being twin primes d ≡ 2, d+2 ≡ 1, where the gap is (d−2)/(3d²(d+2)) > 0 (row 7); the removal and Kneser steps are correct (rows 1–2); the competing-quotients inequality is correct and covers different deletions and equal vectors (row 9); and the final inequality is exactly the Farkas condition for a fractional perfect matching with edge cap C/n, C = λ/κ(ε²/1000) + 3/(ε−ε/8) (row 13). Constants depend on ε only (row 14). The result is conditional on the graph triangle removal lemma, Kneser's theorem and Archimedes' zone theorem, none of which the document cites or proves; all three are textbook results and are used in their standard form. The cited DENSE.md is not needed: the separating-hyperplane test it is cited for is derivable in three lines, and I derived it.

### Assessment of the version as supplied

Correct. No must-fix items.

### Suggested repairs (none affect validity)

1. Drop "for all sufficiently large n", or say what it depends on. The proof works for every n.
2. State that C_ε comes from the triangle removal lemma and is therefore of tower type in 1/ε; the lower bound from row 15 is only ≈ 1/(9ε), so the true dependence is open as far as this document goes.
3. In the rank-sum paragraph, state the two skipped facts: (d−2)/(6d²) ≤ 1/(6p), and (1+σ_d)/ρ_d ≥ 1 (needed for "increasing λ by ε adds at least ε").
4. Say that monotonicity of ρ_d is used for λ−ρ_d ≥ ε in the single-modulus section, and give the twin-prime comparison explicitly.
5. Define "obstruction index of a dangerous vector" as "any index arising from any admissible deletion", and state the uniqueness claim as: the set of all such indices over all dangerous vectors has at most one element. Note that distinct subgroups of the same prime index are allowed and harmless.
6. Cite the three external theorems, and replace the pointer to DENSE.md by the one-line Farkas statement.
7. State m = λn ∈ Z and that the sphere point is drawn independently of the integer parts.

### Weaker statements

Not applicable: no objection requires weakening the claim. For calibration, the statement cannot be strengthened to ε = 0 with a p-uniform constant when p ≡ 1 mod 3 (row 15, family (i)).

## 3. What I did not check

- The proofs of the graph triangle removal lemma, Kneser's theorem and Archimedes' zone theorem (taken as known).
- DENSE.md or any other linked document (not opened, per instructions).
- Whether ρ_p is the sharp threshold. For p ≡ 1 mod 3 the family in row 15 shows a p-uniform constant fails at λ = ρ_p exactly; for p ≡ 2 mod 3 I did not determine sharpness, and a quick hand check at p = 5 with one partial coset found no class-level dual obstruction below ρ_5, so ρ_p may be non-sharp there. This does not bear on the claim.
- Any numerical verification. No computation was run; the decimal spot values in rows 6 and 7 are hand arithmetic to 3–4 digits.
- The size of κ(τ) or any explicit value of C_ε.
- The remark "No ambient sum hypothesis is needed for this part" and whatever larger result this note feeds into.
- Row 15 is an attack that failed, on three families I chose; it is not an exhaustive search.
