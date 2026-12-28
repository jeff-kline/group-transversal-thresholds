# Independent audit of arbitrary profiles and unordered triples

I found one false lemma, one false intermediate bound and one insufficient inequality in the initial text. The revised schedule and odd-order obstruction resolve these defects. I found no remaining obstruction to the two claimed theorems under the stated assumptions. This assessment takes the tagged triple case and cited results as inputs. I checked the dependencies of the transfer against the supplied companion, including the scope of its greedy estimate and its correction construction. I did not independently prove every result cited by that companion.

## Required changes and verification

1. **The original installation lemma is false.** In the original schedule, a balanced integer row could have a nonintegral common normalized sum. The companion explicitly requires integer multipliers in (5.1). Take the full binary line system on N = 4^s − 1 nonzero points. In the one-part profile every vector is balanced. For a real class, mark property 2 gives |R_i| ≫ √N, hence |T_{i+h}| ≫ √N. Two unordered pairs of distinct points in that set have equal sum by pigeonhole, and the pairs are disjoint by cancellation. Put +1 in those four columns of the temporary row and −1 in the corresponding real row. All original defect tests pass. Repartitioning triples can change a row degree sum only by a multiple of three, whereas the requested change has magnitude four. Revised schedule lines 53–54 require an integer δ_i, and line 82 derives δ_i = s_i − m from the actual number s_i of cells. Its mirror has parameter −δ_i. This repairs both the lemma and the application. Keep the real space W unchanged for fractional demands.
2. **The original claim h ≤ m fails.** The same example has K = (N−1)/2 by regularity and m = N/3, allowing h > m with ξ = 1/10. Revised schedule line 63 uses the valid bound 2h ≤ 2(N−1)/(k−1) ≤ N. Companion Proposition 5.4 allows either ordering of the row and column counts.
3. **The odd obstruction originally omitted a factor of three.** A single set of cost C(N) can gain 2(p−1) after two replacements. To keep its cost below N(p−1)/3 requires F(N) > 6(p−1) using this estimate. The original F(N) > 2(p−1) does not suffice. The revised bound in lines.tex follows from arithmetic.tex lines 10–12 by concavity and N ≥ s−2. The shift by b merely permutes residue prices. Trivial translation stabilizer still follows by forcing a unique omission in the cheapest fiber when the fiber size exceeds one. For prime n any nonempty proper subset already has trivial stabilizer. The final translation of one point restores the full group sum.

## Installation and sampling

* In the linear range the number of rows 2h and each part size are Θ(N). Condition (F) supplies minimum degree and therefore Ω(N²) cells. These are the size inputs to the companion's §§5–6. Its first routing needs integral row excesses and zero column sums. Its second routing needs zero margins separately in each part. The digit pairs lie in the first part and leave at most one pair elsewhere. If the same-part difference subgroup is trivial, ordinary rectangles suffice even for a larger ambient group.
* The signed marks force every positive use away from R_i. Each auxiliary point is listed in all classes where the corresponding initial cell participates. The uniqueness for a given oriented place and opposite class prevents duplicate coverage there. The upper bounds on lists and point loads are unchanged for fixed k. The free-point and forbidden-cell estimates are summable within an individual exchange, and choices are made successively. Applying (X) before sampling avoids any need for a whole polylogarithmic exchange to survive thinning.
* The temporary classes need no partial assignment. Designation of one vertex per reserved cell makes the bound on reuse at that vertex valid. Linearity gives the bound on the remaining losses in each class. Only the first step of companion Proposition 3.2 is used, so no equation for assigning every leftover cell is needed.
* There are k_j|P_i| − |T_i ∩ X_j| distinct installed points of part j in class i. This gives the displayed m_ij. The weighted mean equals |U_i|/k, and targeting its ratio to m_ij gives total k_j times that mean in each part. The residual lies in W after extension by zero. Restricted incidence errors shrink geometrically because linearity bounds edge losses through any surviving point by the number of deleted vertices plus local deleted edges. The positive lower bound of (F) pays for the signed correction.
* For eligible pairs y_ie = (1−α)x_e/h + O(α/N), with s_e = x_e + O(α). As x_e ≥ cτ and α = τ², the relative error in h y_ie/s_e is O(τ). This exceeds the θ scale in general. Using D = floor(h/(1+C₃τ)) is essential and sufficient. The proof of companion Proposition 4.2 uses D as a bound on individual weights and D = Θ(N) in the estimates. Its steps do not require D to equal the row count. A sampled cell has weight sum exactly one, and the mean sum at an active pair differs from one by O(N^(−1/3)). The concentration window N^(−1/4) is wider. The test sets of scale N cover every required class and point.
* The number of surviving pairs (sample, assignment) per final ordered pack is at most exp(o(N²)). The assignment omits O(√q N²) cells of the pack, and the sample has at most this many extra cells beyond the assignment. Both differences can be encoded directly. This needs no injectivity of the correction procedure.

## Entropy

Equalizing part means by shifts preserving ∑ k_j b_j = 0 is valid because |X_j| = k_j m. Orthogonal projection to W therefore uses the vertex-weighted overall mean. The price identity and positive reference vector bound the sum of absolute edge log weights by O(N²), so the dual estimate gives an O(N) sum of absolute vertex prices. At every vertex linearity leaves Ω(N) incident edges whose other prices are bounded. Unit degree bounds the price above, then all other upper bounds and degree at most N bound it below.

Given an opening vertex, an alternative edge sees k−1 disjoint matching blocks of k priorities each, independent of the opening event conditional on the vertex priority. The factor u^(k−1) for opening and u^(k(k−1)) for availability give a limiting correction −(k−1)N/k. For the occupied-set upper bound there are k distinct conflicting cells in every other class. The corresponding integral gives −k per occupied cell for growing h. The Taylor error O(h²) follows from ∑ y_e² = O(1). The projection bound permits fixed small δ followed by δ decreasing to zero. Its Taylor constant is independent of δ. The two regimes together yield uniformity by subsequences.

## Untagged walks and sharpness

The unordered weights are the sum over six permutations divided by three because a physical vertex has three copies of unit incidence. Excluding repetitions loses at most three ordered edges per fixed entry in odd order and none in the binary case. A forbidden unordered triple costs two ordered incidences per copy. The one-part inverse applies using identical shortened lists in all copies. The binary lower construction leaves n/4 + 4 unused nonzero hyperplane points after the preliminary choice, enough for a pair of any prescribed nonzero sum.

The anchor recurrence makes each running label the starting point plus a fixed offset. In the binary case avoiding the O(log n) forbidden starts and choosing the anchor nonzero keeps all four formal symbols nonzero in each surviving rectangle. The common final value cancels. A zero rectangle contributes no difference and is discarded.

On a first link the only new same-variable first/last coincidences require 2a = −t or 2a = −t−δ. In odd order doubling is bijective. In characteristic two these would force t or t−δ to vanish. Internal middle membership and the formal endpoint test exclude both. A last/middle coincidence determines a first variable. Across links a last/last collision uses an unshared first variable. Within a link it forces equality of successive middle variables, at least one free.

For a replacement step the middle c−b equals one of b, b+Δ, −c, −c−Δ precisely under the four equations in lines.tex. Either a free variable has invertible coefficient in odd order or one of the four physical positions vanishes in binary order. Both endpoints cannot be fixed on a single step. For comparison against a different step, an unshared free coordinate suffices. If the sole free coordinate is shared with a compared position, that position is already among the four tests for the step. Equality of adjacent middle labels equates the two outer endpoints, with at least one free. The deliberately shared middle labels of the two translated paths must be retained. At an old endpoint the two states replace exactly the old incidences, even if separate cancellations involve the same endpoint in opposite states.

The O_ε(n^(l−2)) loss applies within a bounded walk or per specified old vertex. A union over O(log n) earlier positions, and more generally o(n) specified exclusions, gives o(n^(l−1)) in total. This is enough for the walk supply and the minimax argument. Qualifying the last sentence about discarded walks prevents interpreting the stronger estimate as a bound for all exclusions combined.

## SHA-256 of reviewed inputs

```
a86a4dd3049f6d559c4b2fd1999fd1e0ebac75b34acd84842a2603b97db8e677  review/transfer-first.md
68b08d63174ae1db501a55036e8fe1c44bbe8fad50e1e585a1fd5534497d67f3  review/r2/schedule.tex
03d24bc8fd7612efd39a9a2aa18c7267b5b4daa7c2ae722c40ab61a197b4a22f  review/r2/lines.tex
b7d19d93786aeebf565790508c981222cc5ec5891b247fec0ba8de22f34ca658  schedule.tex
31b827bdca0ddb03c33e295a1259f68ca4c03b32ec5567d93bf5ce2327b8fae8  general.tex
efef4c7da8a195c5b6e39ac0f2e9856dcd24622231fbc083853f6f8a3b9baea5  lines.tex
378b9d164fecfcf3338c4d3f8a16d1017132e8705db287617bfefd235393a219  packing.tex
eaf4bef1442bd3c8035b8817f244ace2dd023232576704d1d1113c69f1412f93  exchange.tex
5181dec5dc707e8c02aa3139bc70c4ba702e21404f5f250a5f20f0f628b4b2da  threshold.tex
e2af4aabbc7f5624e71ffa12b69c8f51fd5d65e6c9431f4a79e67e1d5221a49b  arithmetic.tex
b81914c89d6c670c4e9e94e136d9c9798083a3e91b5b0409c0fe2a7d7dff8524  ranks.tex
58f67b162d6a9964f5ec177e76dca641a9acbda3963920d1ebda18c52af06b39  scan/vine-companion.txt
```
