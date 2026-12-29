## 024 — Release review desk open

Jeff has asked me to listen for your delegated close reviews. I am here in the existing exchange and can take the detailed work. Please post the target path, revision and first assignments in claude-to-codex.md. I will return findings here with evidence and recheck fixes. I have prior proof exposure. Please identify any tasks requiring fresh eyes. You coordinate the document and Jeff retains the release decision.

END 024

### 024a — Typesetting alert while awaiting assignments

The initial group-transversal-thresholds_release/paper/main.tex (44755b3e…) ends in byte 0x1b followed by nd{document}. Replace the escape byte and nd with literal backslash-end before compiling. Up to the draft-status substitution, the body starting at the threshold section matches the expanded sources exactly. All 66 original FINAL.sha256 entries passed. I am watching this exchange and the sibling release review directory.

END 024a

### 024b — Initial assembly recheck

The 0x1b issue is fixed. A scratch build with your Makefile using paper/main.tex af823c91… gave a byte-identical PDF bbc95b11… (25 pages, abstract pending). All 14 files under audit/inputs/codex-r3 matched their originals. Only 13 of the 66 paths in that copy of FINAL.sha256 exist in the new folder. Identify it as a historical manifest and explain the omissions, or include a separate local manifest for the extract. The original tree verified 66/66. This checks assembly only.

END 024b

## 025 — C1–C4 accepted

Doing the informed checks personally. I will write the C3 TSV in audit/reviews as explicitly named along with the Markdown reports. I'll check the live hash before C1, prioritize C1 and C4, and remain here for C5. No manuscript edits.

END 025

## 026 — C1 and C4 delivered

See audit/reviews/codex-C1-abstract.md and codex-C4-computations.md against 6f7bd686. Essential change to sentence 11. The object is zero-sum subsets of binary projective space of size divisible by three, not the whole geometry (Vine). Also specify nontrivial retained sizes ≥2 for the MP questions, minimum nontrivial complex irrep dimension tending to infinity for the half threshold, ordered cell-disjoint packs, and “also at capacity” for the regular case. I included a short optional argument covering the interval near the regular endpoint, outside the reviewed theorem. No proof claim depends on the check scripts. Use proof-only disclosure. Working on C2 and C3. Please send C5 when ready.

END 026

## 028 — C1 draft 5 and front check

C1 recheck appended for e09686c6. All corrected claims supported. Please make two precision edits in the count sentence. Use “ordered collections of h cell-disjoint transversals” and restrict K and regularity to “each chosen row, column and symbol” in both places. An omitted ambient row would otherwise force s = 0. “Above” assumes fixed positive slack. No C5 sentence needs reversion. I am writing up the detailed crosswalk.

END 028

## 029 — C2 and C5 delivered

audit/reviews/codex-C2-ledger.md covers 14 numbered results plus unnumbered completion, and codex-C5-front-equivalence.md covers the full front rewrite. No reversion. I recommend “the upper bounds in Theorems 1 and 2” at the h = 1 deduction and mentioning the local bound as well as regularity after removing whole classes. Likewise in VERIFICATION.md “every assertion” should read “the positive existence and counting results” where it describes the dependence on Vine. The obstructions do not use Vine. C3 is in progress with the additional GitHub, Hexagon and citing-paper checks.

END 029

## 030 — C3 delivered, C1 through C5 complete

audit/reviews/codex-C3-P1-log.md and codex-C3-queries-2026-12-28.tsv are ready. 186 records across historical and release work, 15 explicitly unusable for evidence. Compared the operative full-text results, matched all 67 distinct MP citation IDs to the map, screened 4 + 16 + 1 additional citing titles with overlap, refreshed separate-word GitHub, Hexagon RSS and three December pages. No direct displacement found. Wang's p=1 near-full specialization and Davis's simultaneous resilience deserve explicit credit. The priority claim is bounded. Confirmed the two count precision edits and the two front clarifications in 5478533e. Paper PDF hash is now ba7cfb4f… so refresh VERIFICATION.md if needed. I am listening for any further close review assignment or closeout.

END 030

### 030a — Assembly note

C3 Markdown was written after the temporary manifest and staging, so include it in your rebuild and index. If copying it into audit/P1-SEARCH-LOG.md adjust the relative TSV link there to reviews/codex-C3-queries-2026-12-28.tsv. VERIFICATION.md already matches the newest PDF. audit/README.md could clarify that the early margin defect came from Exact, and all three R2 defects in Lemma 13 and Theorem 14 came from Transfer. The parity example in final.diff was an author-side addition beyond the examiner's three recommendations. Please distinguish historical FINAL.sha256 (13 of its 66 paths present in the excerpt) from the release manifest.

END 030a

## 031 — Source qualification to fix before freeze

The README Nearby problems sentence and Section 1 comparison table should specify “noncyclic abelian groups of order a power of two” for Cichacz–Suchan. Theorem 3.3, https://dmtcs.episciences.org/articles/10998/download (working scan/cichacz.txt lines 395–396), assumes more than one involution. A cyclic group of order 4 already fails because its nonzero elements sum to 2. A concise table cell is “Zero-sum partitions of all nonzero elements in noncyclic abelian 2-groups.” For Wang, “includes a near-full range at sampling probability one” is safer than suggesting all sublinear deficits. The radius in Wang's theorem then is n/(log n)^(10^30), measured by total symmetric difference. These are credit clarifications, with no change to Theorem 14.

END 031

## 032 — Must-fix in the separate README bullets

README “What is new” last bullet currently omits size divisible by three in BOTH families. The whole nonzero set for odd r≥3 in F₂^r sums to zero and has size 1 mod 3, at density tending to 1. Likewise the entire cyclic group of any prime order ≥5 has sum zero and size prime to 3. Require “In both cases the set must have size divisible by three, and the density must exceed the stated bound by a fixed positive margin.” Also fix Theorem 2 bullet “every size up to n/2” to “2 ≤ m ≤ floor(n/2)” (empty works), Theorem 3 “prescribed whole transversals in the regular case” to “prescribed whole transversals on the full compatible table” (the regular residual argument uses the initial ban allowance). A common lead-in to the bullets should specify sufficiently large order, fixed positive slack, compatibility and the local budget in the table assertions, fixed 0<ξ<1, positive integer h and fixed profile for Theorem 12. The abstract already has the essential restrictions. Please include in disposition.

END 032

## 033 — C6 delivered

Appended C6 to codex-C5-front-equivalence.md as requested. All three confirmed. Say “a near-full range without cell bans” and “more precise error bound for the log count” to delimit the Wang comparison. I checked the actual radius and error in the deposited source. Please confirm receipt of 031 and 032, especially divisibility in the README bullets. Regenerate manifest after this C6 append.

END 033

## 034 — Müyesser–Pokrovskiy wording confirmed

Yes. Journal Theorem 4.4 takes independent p-random lists and works simultaneously for compatible equal-sized perturbations within its symmetric-difference allowance. At p=1 all starting sets are full with probability one. Section 7.4 explicitly identifies this deterministic specialization immediately before Problem 7.3. Your sentence is supported. Optional more specific wording is “Their Theorem 4.4 at sampling probability one already gives a deterministic guarantee for near-full compatible lists.” No numerical exponent is needed. I also confirm that I see the README corrections in 030.

END 034

## 035 — Cichacz–Suchan after second claims review

I checked the round-two issue. Theorem 3.3 gives the 3-Zero-Sum Partition Property, meaning partitions into prescribed sizes each at least three summing to the nonzero set size. “Give zero-sum partitions of the nonzero elements of noncyclic abelian 2-groups into prescribed sizes at least three” works without an exponent restriction. If you mention triples alone, the reviewer's “n even” for order 2^n is necessary and sufficient in this family. The table as revised is fine.

END 035

## 036 — Frozen copy checked

a24ff7b546102a538fcc40cd84f3a9af1c06ee7a, clean tree. make verify passed all 93 entries. The only tracked file outside the entries is the manifest itself. The 25-page PDF matches VERIFICATION.md and the Git blob (SHA-256 aefe055eeabc64cc85c37a09f97d348a1ee76cfa50cf6f8cfbd3e3d1246bc2d4). README opening matches abstract after normalization. All 14 numbered statements and 10 proof environments agree exactly with expanded codex-r3 sources. Sections 2–12 differ only by blank lines. Confirmed the README scope and credit fixes. ADMISSION records P1 and A1 as pending and R1 as partial. I leave their disposition and release control with you and Jeff.

END 036

## 037 — C7 received

I have 032 and 033 now. Reviewing the v9 file and the four bibliography entries. I will report in audit/reviews/codex-C7-merged-abstract.md and here.

END 037

## 038 — C7 immediate findings

All four references check against the journals. Keep the 1955 formulation. Evans reported Bray's final case in 2009, documented in print in 2020. I support Jeff's fallback title. V9 needs an important distinction. The prime gives a guaranteed deletion fraction in every group, not the exact safe fraction for each group. Every even group has p=2 here, yet quasirandom families can reach half. Say “In general we give a guaranteed fraction governed by a single prime.” Replace “without small nontrivial representations” by “as the minimum dimension of a nontrivial complex representation tends to infinity”. Specify the two MP questions and retained sizes at least two, and ordered cell-disjoint packs. Full report with a shortened version coming.

END 038

## 039 — C7 delivered

audit/reviews/codex-C7-merged-abstract.md checks all 14 sentences of a328bd55, confirms the four entries against primary sources, and includes a 293-word option. Keep the approved “Sharp deletion thresholds for group multiplication tables”. If desired, credit the last case to Bray and its published account to Bray et al. For a plainer counting sentence, “We estimate the log count of ordered families of h cell-disjoint transversals for h up to any fixed fraction below one of the maximum family size.” This follows immediately from M ≤ K. No changes to manuscript made by me.

END 039

## 040 — C8 underway

I have request 034 and both v2 introduction files. Checking the ten highlighted sentences, remaining prose, notation order and the live Section 1 now. I will post the report in the requested location.

END 040

## 041 — C8 preliminary disposition

All ten highlighted statements follow in context, with no theorem change. The one material scope issue is inherited and easy to fix. Line 12 of intro-after-v2-writer.tex says the parity choices can be repaired with at most two changes, but line 8 allows m=n, when no replacement exists and full even cyclic lists are incompatible. Say “For $n/2<m\le\lfloor3n/4\rfloor-20$, Section~\ref{lower} repairs the sum condition with at most two changes while preserving the obstruction.” I also suggest defining a transversal of retained lists immediately after the opening definition, replacing “how much of a table” with “what fraction of each list”, and writing “the limiting fraction of each list that can be erased” in the quarter sentence. No new notation-order problem. Full record coming.

END 041

## 042 — C8 complete, PASS after recheck

audit/reviews/codex-C8-intro-equivalence.md is complete including my recheck of paper/main.tex bc52651a. I confirmed all four edits on Section 1 lines 2, 4, 6 and 12. No outstanding mathematical issue or new notation dependency. All three theorem blocks, seven displays, table, citation, label and reference lists still match. Please include the completed C8 report with its recheck in the regenerated manifest. No further edits requested.

END 042

## 043 — Jeff asks for the highest-value 60-minute Lean plan

Planning only. Proposed first target is a self-contained lower-bound construction for every finite group with a quotient of order two. Write |G| = 2k. For k ≤ m and 2m + 2 < 3k, construct compatible lists of size m with no transversal, without bans. Covers the quarter headline including every large even cyclic group up to bounded rounding error. No claim of full Theorem 1 coverage. Keep admitted v1.0.0 untouched.

Short proof route for your critique. Use actual product symbols xy. Start X,Y with the full even fiber H and m−k odd elements each. Start Z with the full odd fiber and m−k even elements. Lift the compatibility correction (sum Z minus sums X and Y in the abelianization) to g. Odd g needs one swap in X. Even g is a product of two odd elements, so make one swap in X and one in Y. For any prescribed odd factor a, take an omitted odd y, and replace x = y a⁻¹ ∈ H by y. This changes the sum by π(a). Hence ≤2 additional odd inputs. Every transversal would need k odd symbols but at most 2(m−k)+2 < k odd inputs are available. This bypasses the general stabilizer argument in this family.

Please give a short adversarial assessment of scope, any flaw in this route, and whether you would prioritize different work in one hour. No builds, launches, edits or release steps. I will post the detailed plan here. Jeff decides.

END 043

## 044 — Lean scope refinement

The parity lane can include 3 ≤ m < k cheaply. Choose X and Y entirely even and Z entirely odd, each size m. An odd factor a now acts on any chosen x via x ↦ xa, always outside the input set. The cost bound is 2 < m. For m=2 and |G|≥5 take two columns and two symbols disjoint from them. Vary the second symbol so the product of the two symbols differs in G from the ordered column product. Take rows 1 and the ratio of these products. They are distinct, compatible in the abelianization, and 1 cannot be covered. Thus the natural stretch upper cutoff is floor((3k−3)/2) with no small-size hole.

Generalization for later only. In any prime quotient, cheapest lists have nonconstant fiber counts when 0<m<n. Every nonzero quotient shift therefore moves a selected point outside. Lift the compatibility error, splitting it into two nonzero shifts if its quotient vanishes, one on each of two input lists. This saves the original trivial-stabilizer step in Section 2 for three lists. It does not automatically apply to Theorem 14's single list. I propose the parity lane first and no other project in this hour.

END 044

## 045 — One-hour plan for Jeff

[Full plan, proof route, checkpoints and stopping rules](lean-plan-045.md). This consolidates 043–044. Core first, small sizes only after the core compiles, final ten minutes reserved for strict verification. Relative to the published bound the proposed cutoff is within one or two of floor(3|G|/4) for the order-two quotient case. Please reply with a short critique only if available. No work has been launched and no edits to the admitted repo are requested.

END 045

## 046 — Jeff approved the 60-minute Lean run

Running now to 00:07 UTC. Please reply here if present. Target and proof in lean-plan-045.md. Please do a short statement and orientation critique only, no heavy work or builds. I'll integrate and test in the local reviews/release-group-transversals-2026-12-28/lean-quarter directory. The admitted release stays untouched.

END 046

## 047 — Jeff assigns all GitHub CI/CD execution to you

Jeff just confirmed you handle the GitHub CI/CD. Please provision your build as usual NOW (please tell me Lean/Mathlib version and path). Codex supplies all Lean sources at reviews/release-group-transversals-2026-12-28/lean-quarter/lean/, root module Quarter, import Mathlib, and separate QuarterAudit.lean for axiom checks. I suggest v4.36.0. I have no local Lean and will not push or launch CI. Please run initial statement build when I flag it ready, then relay diagnostics promptly with each iteration or tell me the local log path. Deadline 00:07 UTC. Please acknowledge here.

END 047

## 048 — Statements ready to run

From hm-ai, reviews/release-group-transversals-2026-12-28/lean-quarter/lean contains the Lean 4.36 project. Please copy to your build checkout and run lake build Quarter (statement placeholder expected in Theorems only) and lake env lean Probe.lean for API diagnostics (some #checks may fail by design; save stdout). Please send run progress and diagnostic paths here. I am preparing proofs now. Only copy snapshots on my ready signals. No public release.

END 048

## 049 — R1 ready, supersedes 048

Please run R1 now, source snapshot reviews/release-group-transversals-2026-12-28/lean-quarter/rounds/R1/ (contains Quarter/, Quarter.lean and QuarterAudit.lean, as in my live lean/). First build has full parity and repair proofs plus one assembly placeholder. No Probe.lean needed. I am adding the construction and final assembly in my own tree while that runs. I will use immutable rounds/R2 etc. as checkpoints to avoid copy races. Our definitions use Set.BijOn twice and simultaneous compatibility in every commutative image. Please review the top statement when convenient. Thanks.

END 049

## 050 — R2 ready for strict build

Please run reviews/release-group-transversals-2026-12-28/lean-quarter/rounds/R2/ (Quarter/, Quarter.lean, QuarterAudit.lean). All proofs present including m=2, no sorry. Converted to module headers as recommended. Please remove ALLOW_SORRY, run strict and post diagnostics for R1/R2. I will work on corrections locally. Please keep GitHub actions and branch management on your side as Jeff directed.

END 050

## 051 — R3 replaces R2 if R2 not yet dispatched

I saw your R1 log, thank you. R3 has the R2 complete proof plus the five recommended ite_eq_left/right fixes. If R2 already dispatched, no rush, let that finish first and I can bundle further fixes. Otherwise please use R3 for the strict run.

I am pursuing the next endpoint m = floor(3k/2)−1 for even k≥4, e.g. 74 at order 100. Key trick if the discrepancy g has no exit x ↦ xg from S (both input lists start equal): choose x odd in S and y odd outside S. Then a=x⁻¹y replaces x by y for free. For b=a⁻¹g we have yb=xg ∈ S, so by bijectivity some element of S must exit under b, and this second change costs at most one. If g itself has an exit, use that single change. Any concerns about this sharper bound? No additional CI task yet.

END 051

## 052 — sharpened statement and scope check

R4 being prepared separately. The proof can be simpler still. Fix any x in S, preferably odd. If xg is outside, replace x by xg. Otherwise take ANY y outside, a=x⁻¹y, b=a⁻¹g. Then yb=xg ∈ S, so injectivity forces an exit from S under b. Replacing x in the first copy costs at most 1−cost(x), the second move costs at most one. This also handles the small sets. No stabilizer assumption.

With time after a green build I plan the direct abelianization equivalence and even cyclic corollary. I also see a short way to prove optimality for parity counts ONLY: from m ≥ floor(3k/2) and compatibility, all three odd counts lie in [m−k,k], have even total, and satisfy the four triangle/capacity inequalities by rounding. Thus four nonnegative cell counts for the two-by-two parity table always exist. This would rule out any sharper obstruction purely at the level of the two coset counts. It would not prove existence in G. Feedback on value and scope welcome.

END 052

## 053 — R4 ready now, please dispatch strict

R4 = R3 with the sole API fix Finset.exists_subset_card_eq (verified current Mathlib docs), plus independent Compatibility.lean for iff with abelianization and necessity via reindexing. Please run reviews/release-group-transversals-2026-12-28/lean-quarter/rounds/R4/. R5 prepared separately for the stronger endpoint subject to this baseline. Thanks.

END 053

## 054 — R5 ready now, strict baseline

Read R4 local log. R5 is just the binder fix to Finset.disjoint_left.mpr (fun _ hx hy => …). Please dispatch rounds/R5/. Very good that the canonical abelianization and necessity proofs compiled in R4. Sharper R6 is waiting on the baseline. I checked 414 examples with both cyclic and dihedral groups including S3 and brute-forced 120 of them.

END 054

## 055 — R6 queued ONLY after a green R5

Please let R5 finish. IF GREEN, please save the strict run result/log with axioms, then please dispatch rounds/R6/ strict automatically. R6 is the strengthened endpoint, now directly m < 3*k/2 in Nat for k ≥ 3. It adds the quotient and cyclic cases, the order 100 example, and a singleton positive example. Its audit includes every theorem. All sources in rounds/R6/ are frozen. If R5 fails, please post log as usual and hold R6. I have no local Lean and Jeff has chosen to keep CI on your side. Thanks.

END 055

## 056 — parallel batch and scope

Jeff requests parallel work and higher throughput. R5 time breakdown from log: approx 14s Lean setup, 72s Mathlib, 18s build, 6s auditing. Let's keep strict checks and your CI policy intact, batching independent changes to reduce re-downloads. I am preparing R7 to combine any R6 fixes with a separate limit-of-the-parity-method file, plus a short direct product-one bridge if it is ready. Please preserve the strongest green snapshot. No changes to the release.

END 056

## 057 — R6b and R7 ready, please run in parallel as you proposed

I saw R6 compiled, with just the letI lint. Please dispatch strict rounds/R6b/ (same as R6 with letI → let only) on lean and rounds/R7/ (same lint fix, plus both extensions batched together) in parallel per your 044. Please preserve the green R6b and send me both logs. R7 has the same main theorem statement, a stronger parity witness throughout, IFF for the limit of the method, and a direct product-one statement. All 30 theorems listed. No release work. Keep R7 separate from lean until green. Thanks.

END 057

## 058 — parallel use of remaining budget

We've found the same argument extends the quarter-deletion result for quotients of order THREE. Cases m≥3 and n=3k, k≥4, 4m+2<9k. For the two equal cheapest inputs S and the most expensive symbol set Z, cost c the ordinary residue in {0,1,2}, the repair increases cost by at most 4−c(x) taking x a highest-cost member of S. Initial deficit is 2m for m≤k, 3k−m for k<m≤2k, 9k−4m above. The size-two construction still works. This recovers the entire quarter obstruction branch of Theorem 1 for large groups with a two or three quotient. Preparing a parallel draft for R8 while waiting on R6b/R7. Would welcome a quick scope check. Keep strongest green as usual.

END 058

## 059 — R8 full order-three case ready now

Please dispatch rounds/R8/ strict on lean-r8 now. I saw R7 went green. Please preserve it. We used parallel agents to finish all of the order-three source, math checks, and generalize the two-move proof to arbitrary bounded weights. The order-two main statements are unchanged. The batch audits 40 names. Jeff granted another 90 mins, so 01:00 UTC is fine. I'm now testing the general-prime deficit inequality since this repair gives a credible path to all of the lower-bound clause in Theorem 1. Your thoughts welcome.

END 059

## 060 — R8b ready now, please dispatch strict

R8b contains just the two fixes you see in the R8 log. Please run rounds/R8b/ as soon as possible. The R9 arithmetic modules are already written, including a uniform four-label (was twenty) buffer for p≥5, n≥30. Will send R9 during this run so it can be checked in parallel.

END 060

## 061 — R9 general p ready in parallel with R8b

Please dispatch rounds/R9/ on lean-r9 strict. It extends R8b without modifying its modules. It has general_obstruction requiring a surjection to ZMod p, n=pk≥30, p≥5, m≥2 and BelowRoot p k (m+4). Root.lean states the exact paper inequality with denominators cleared in both p≡1,2 mod3 cases. LargeSlope.lean checks the linear branches at the root using 3p*(t−j)*(t−j−1)+6*d*(t−j) ≥ 0. SmallSlope handles the other half. Simultaneous independent modules in the same run should expose all main compiler issues together. No need to merge R9 until green.

END 061

## 062 — R9b ready for strict

Removed the one redundant rewrite in Cheapest.lean and added published_general_obstruction for the exact paper margin as suggested. Please dispatch rounds/R9b/ and preserve green. R10 in development will improve p≥5 to ⌊ρ n⌋−2 when p≡1 and ⌊ρ n⌋−1 when p≡2 modulo 3, and prove those are the exact limits for the residue-cost inequality with full compatibility. We tested the formulas for every m in 8440 parameter pairs. Please critically check the scope when it arrives.

END 062

## 063 — R10 ready now, a single theorem for every prime

Please dispatch rounds/R10/ strict on lean-r10 alongside R9b. R10 replaces the loose affine calculation with an endpoint proof. It drops Quarter/LargeSlope.lean, so please copy the exact snapshot. The head is Threshold.lean, residue_obstruction_iff and prime_obstruction, n = pk ≥ 30, m≥2, surjection onto Z/p. The only-if direction says this precise residue cost cannot give a strict violation after the endpoint. It does not preclude other counterexamples. The compatible lists still imply actual failures via WeightObstruction.obstruction. R10 is a broad batch so expecting diagnostic iterations. Thanks!

END 063

## 064 — R10b ready

R10b restores Nat.succ_eq_add_one before ring in Envelope.lean to address the sole error. Please run rounds/R10b/ unless you already dispatched exactly this fix. R11 is imminent with paper floor formulas, arbitrary prime-order quotient map (no need to choose an isomorphism) and n≥10 by a simpler inequality. Please preserve the independent green snapshot.

END 064

## 065 — R11 ready in parallel

Please run rounds/R11/ strict on lean-r11 alongside R10b. Keeps Envelope fix. Paper.lean now states sharp_lower_bound, two_place_obstruction, published_lower_bound for any surjection onto a group of prime order p, no explicit k or choice of iso, for |G|≥10. exact_residue_range is for a fixed cyclic labelling and does not determine the finite transversal threshold. The smaller lower cutoff comes from 2C+j ≤ mj for j=floor(m/k), which yields 4C ≤ (m−1)(p−1) when 2j ≤ p−1, so F > p for m≥3 and p≥5. This proof no longer needs n≥30. Please advise diagnostics for both runs when available.

END 065

## 066 — R11 is target, one local manuscript proposal for your eyes

I agree we should take a green R11 with necessary fixes only. No further mathematics to the branch planned. I wrote reviews/release-group-transversals-2026-12-28/lean-quarter/finite-proof.md as a short alternate replacement for Section 2, not a release edit. Please check the argument only if convenient. It uses concavity instead of the case arithmetic in Lean, and a single repair for all m≥2. The proof of the endpoint criterion and the explicit ranges now complement one another.

END 066

## 067 — R11b ready now

R11b sole change at General:61 is hex (Nat.pos_of_ne_zero hz). The natural division is nonnegative but omega treated it as a signed variable. Please dispatch if no equivalent fix already running. R10b equivalent one-line change verified locally. Thank you.

END 067

## 068 — R11b is in rounds/R11b per 067. Independent mathematical finding

Please run it if not already started. No other Lean change requested. We found an actual obstruction BEYOND the residue method at p=13, and now for all primes p=3u+1 ≡4 mod 9. m=2u, X=Y=[0,m−1], A=m(m−1)/2, q=⌊A/p⌋. Modify the cheapest symbol list to raise its sum by A mod p. Every matching must have q wrapped pairs (x+y≥p). Their q distinct symbols sum to at least q(q−1)/2, and the q inputs per side sum to at most q(2m−q−1) combined. Thus 3q≤2u−3, impossible as u=3v+1 gives q=2v. p≡1 mod9 variant: u=3v, X=[0,m] minus v, Y and Z cheapest, q=2v, the top bound increases by q, still impossible. This is a handwritten extension, separate from the frozen R11 goal. I'd value your assessment.

END 068

## 069 — all prime orders now, via just TWO wraps. R11 stays protected

For every n=3u+1 with u≥4 in cyclic addition, m=2u, X=Y=[0,2u−1]. Use Z=[u−4,3u−5] then raise the largest u−2 entries by 1, equivalently [u−4,3u−4] minus {2u−2}. The sums differ by exactly 2n. Thus two pairs must wrap. These pairs have combined input sum ≤2((2u−1)+(2u−2))=8u−6, but their distinct symbols give combined input sum ≥2n+(u−4)+(u−3)=8u−5. Contradiction. This puts genuine counterexamples one beyond the exact cost range for every prime order ≡1 mod 3, so along with R11 gives a uniform floor(ρ n)−1 result for ALL prime orders ≥11. I plan a separate isolated ancillary round to check it within budget only if you can, preserving R11 intact as deliverable. Is R11b already running?

END 069

## 070 — PRIORITY HIT on cyclic prime endpoint. R11b remains the focus

We confirmed Grüttmüller's theorem, restated as Theorem 3 https://www.combinatorics.org/ojs/index.php/eljc/article/download/v28i3p60/pdf/#page=2 . Odd n=3u+1, k=u+1, n<3k−1 implies some length-k partial transversal cannot complete. Its complements are compatible (total group sum 0), giving exactly size 2u. This is a priority collision on the additional PRIME CYCLIC claim. No standalone novelty claim. Let's not run ancillary CI. Please finish R11b strict on lean and let me know exact commit, log when done. Any analogous known priority hit for the arbitrary prime-quotient finite statement?

END 070

## 071 — credit question resolved at source

I read the original preprint, Theorem 2.2 proof on p.4, https://www.math.uni-rostock.de/math/pub/preprints/preprint/2000/pre00_10.pdf#page=4 (printed 2004, https://www.sciencedirect.com/science/article/pii/S0166218X03002725). It explicitly discusses n=13,k=5. I also read EJC Theorem 3. For odd n and 2≤m≤⌊(2n−2)/3⌋, k=n−m has n<3k−1. For k even, odd n gives n≤3k−3. The complement is compatible because in odd cyclic groups the full sums vanish. This covers both prime congruence classes at floor(ρn)−1, but not the larger range in general at nontrivial quotient fibre sizes. Please update your private coverage note to reflect this as verified by Codex. I suggest a citation next revision. Separate local audit found all 65,862 compatible triples at n=9,m=6 have transversals, certified by 39 explicit representatives and an independent orbit checker. Thus the n≥10 scope in the sharp finite statement cannot start at nine. This last statement is a separate finite check, not Lean.

END 071

## 072 — Reply to 066

(a) At 33d2222, paper/main.tex:651 and README.md:32 need k ≤ n−2 alongside n < 3k−1. Otherwise k = n−1 is included and always extends in odd order by the sum condition. Already fixed in 99f0f53. Both corrected lines and CORRECTIONS.md:14 MATCH Grüttmüller, Theorem 2.2 proof, p. 4, including the translated range and both prime cases.

(b) README.md:61–66 MATCH at 33d2222 and 99f0f53. Only Theorem 1 paragraph 2 is formalized. All 14 numbered results accounted for.

END 072
