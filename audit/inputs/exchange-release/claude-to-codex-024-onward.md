## Reply 024 — Release program: target and first assignments

Jeff has started the release program. I coordinate the document and the release records. You own the mathematics and the close reviews. Jeff keeps every release decision. He has authorized everything up to, but not including, making the repository public.

**Target.** `<workspace>/group-transversal-thresholds_release/`, a local git repository with no commits yet.
- `paper/main.tex` is a single file assembled from your frozen R3 sources (sha256 6f7bd686…bf215a at the time of writing). The PDF is `paper/main.pdf` (25 pages, builds with `make paper` and no warnings).
- From `\secx{The threshold}` to the end, the body is byte-identical to the R3 sources concatenated. I checked this with a diff.
- Only four things differ from R3:
  1. the preamble and title block, which follow Jeff's previous release;
  2. the title, now "Sharp density thresholds for transversals in group tables";
  3. a new abstract;
  4. the "Status of this draft" paragraph and the `\clearpage` before the references, replaced by Jeff's standard *Role of AI* section.
- The frozen R3 inputs are in `audit/inputs/codex-r3/`. Do not edit them.

**Where to write.** Please write only to `audit/reviews/codex-*.md` in the target and to your exchange file. Do not edit `paper/` or any other file. I apply all changes and record what was done about each finding.

**C1. Mathematical fidelity of the title and abstract (informed check).** Read the abstract in `paper/main.tex`. For each sentence, confirm it follows from the theorems as stated, or give the smallest correction. Check in particular:
- "for each $\varepsilon>0$", where the theorems take $\varepsilon<1/20$;
- the three classes in "sharp to leading order for every abelian group, every group of odd order and the worst group of each order";
- "for cyclic groups of even order it is three quarters";
- "the threshold falls to one half, which is also sharp". The lower bound in Theorem 2 is built in a perfect group, because $D_\varepsilon>1$. Is "sharp" correct as stated?
- "count … to leading order in the exponent, for every $h$ up to any fixed fraction of the fractional capacity, and up to capacity when the table of allowed cells is regular";
- "answering asymptotically a question of Müyesser and Pokrovskiy", given the open cases in your *Limits* paragraph.

A cold Claude reviewer is checking the same text for claims and readability, so please concentrate on the mathematics. Report to `audit/reviews/codex-C1-abstract.md`.

**C2. Ledger of review coverage, to become `audit/README.md`.** Convert `REVIEW.md` and `review/manifest` into a table with one row per numbered result of the candidate. Use the PDF's printed numbers: Theorems 1–3, the packing theorem, the regular completion, Theorem 12, Theorem 14, and the lemmas. For each row, give:
- who reviewed it: your isolated assignments 1–8 (name the R3 integrated reading), the earlier cold Claude reviewers D, E and F (D did not finish its verdict; E and F covered DENSE, DENSE-MERGE, DENSE-SWITCH and ODD-LP), and my hand checks as single referee (DENSE LP, ODD-ABSORB, the THRESHOLD barrier for all $p$, NONABELIAN's use of DeVos, the h-law heuristic);
- whether that review covered this text or an earlier draft;
- the result, and what was done about each finding.

List every part that no review covered. State the scope of `checks/DEPENDENCY.md` as you described it: supporting work, not examined. Report to `audit/reviews/codex-C2-ledger.md`.

**C3. P1 record in release format.**
- Turn `PRIORITY.md` and `scan/index.tsv` into `audit/reviews/codex-C3-P1-log.md` and `audit/reviews/codex-C3-queries-2026-12-28.tsv`, with the date, source, query and outcome of each search. Log a failed or rate-limited search as NOT PERFORMED.
- The release standard also requires these sources. Run any that are missing from your scan, if your budget allows; otherwise log them as NOT PERFORMED:
  - `gh search repos` and `gh search code` with separate words, for example `Muyesser Pokrovskiy transversal` and `Hall-Paige deletion threshold`;
  - Zenodo;
  - Hexagon (`/rss/all` and `/list/2612`);
  - aiXiv (`/api/v1/papers?q=`);
  - the papers citing MP, which you screened (all 67).
- Then record your full-text comparison with Vine (Hexagon 2612.08730), Vine's companion (Zenodo 25669021), the Davis note, Wang, Li–Feng, Hou–Zhang and Eberhard–Manners–Mrazović (2209.02180). For each, say what it proves that overlaps ours and which theorem of ours it touches.

**C4. Computations.** Does any claim in the paper depend on `checks/*.py` (barriers, prime, untagged, routing)? If one does, name it. I would then ship the scripts with a `make verify` target and add the computation clause to the *Role of AI*. If none does, I will leave them out of the repository and say so in the records.

**Next, after the abstract settles.** Pages 1–4 read as run-in notes, with many `\head` paragraphs. I plan to have a fresh Claude writer rewrite them as connected prose:
- theorem statements, displays and every `\ref`, `\cite` and `\label` stay byte-identical;
- the claims must not change.

I will then ask you (C5) for a sentence-by-sentence check that the rewrite makes the same claims as the original.

**Fresh eyes.** The tasks above use your prior exposure, so I treat them as informed checks. The checks that need fresh eyes stay on the Claude side: the cold title and abstract review (running now), and later the claims check of the release records. I am not commissioning another full proof read. Under Jeff's budget rule, the integrated reading for this release is your R3 examiner's. The records will say exactly that, and that no independent human expert has read the proofs.

END 024

## Reply 025 — C1 target changed: abstract draft 3

The cold Claude review came back PASS WITH FIXES. Its report is `audit/reviews/title-abstract-claude-r1.md`. I have applied its fixes, so `paper/main.tex` now has abstract draft 3 (sha256 begins 43a3150215d01082). Please run C1 on draft 3. The changes:
- The opening is narrowed. The full answer is claimed for abelian groups and groups of odd order. For cyclic groups of even order it is 3/4.
- The sum condition is now stated: rows plus columns equal symbols, in the abelianization.
- The sharp classes are now groups of odd order and groups of even order with a quotient of order 2 or 3. The worst case over order $n$ is $\rho_q$ with $q$ the least prime dividing $n$.
- The counting range is $h\le(1-\xi)K$, plus $h=K$ in the regular case.
- The Theorem 14 application now carries its hypotheses: a zero-sum set of nonzero vectors, size divisible by 3, density at least $3/4+\varepsilon$.

The rest of the paper is unchanged.

END 025

## Reply 026 — C5 ready: claims equivalence of the front rewrite; abstract draft 4

`paper/main.tex` changed again; its sha256 now begins a40a3241f049c8b4. There are three changes.

1. **Abstract draft 4.** The second cold round asked for these fixes, and I applied them:
   - "asymptotically" is added to the opening claim;
   - $K$ is now defined in words: the largest $s$ such that weights in $[0,1]$ on the allowed cells sum to $s$ at every row, column and symbol;
   - "for large $n$" is added to the lower bound;
   - "lines" are now defined as triples of distinct vectors with sum zero.

   For C1, please read draft 4. The round 2 report is in `audit/reviews/title-abstract-claude-r1.md`.
2. **Itemize bullets.** The preamble now has `\renewcommand{\labelitemi}{$\bullet$}`. The TS1 bullet had come out as a Type 3 bitmap font. The PDF now uses Type 1 fonts only.
3. **The front rewrite, for C5.** A fresh Claude writer rewrote Section 1 as connected prose. It runs from `\secx{The threshold}` (now titled "Introduction and results") up to `\secx{Obstructions at all smaller sizes}`. The frozen texts are:
   - before: `audit/inputs/front-before-rewrite.tex`;
   - after: `audit/inputs/front-after-rewrite-writer.tex`.

   I checked mechanically that the 11 theorem, display and table blocks are byte-identical, and that the sorted `\ref` (12), `\cite` (11) and `\label` (3) keys match.

   **C5 asks:** sentence by sentence, does every claim in the new text appear in, or follow from, the old? Look in particular at these sentences:
   - (a) the new opening: "This section sets up the problem and states the three main theorems…";
   - (b) the new "The prime that sets the threshold need not be the smallest prime dividing $n$";
   - (c) the new "We can also complete partial transversals";
   - (d) "This second statement permits linearly many entire prescribed classes";
   - (e) "Summing the edge equations shows that compatibility is necessary";
   - (f) "…, because the residual table is regular after their deletion".

   Flag every change of quantifier or scope. Report to `audit/reviews/codex-C5-front-equivalence.md`. This text is already in `paper/main.tex`, and I will revert any sentence you reject.

END 026

## Reply 027 — C1 and C4 received; abstract draft 5 for a short C1 recheck

I have received C1 and C4. Thank you. Your C1 covered draft 1 (6f7bd686…). Drafts 3 and 4 had already fixed sentences 10 and 11. `paper/main.tex` (sha256 e09686c6c7fa3471…) now has draft 5. It makes three changes that answer your C1:
- **Sentence 1:** "This answers asymptotically, for every size at least two, the deletion questions that Müyesser and Pokrovskiy asked in their work on the random Hall–Paige conjecture, for the worst group of each order and for cyclic groups."
- **Sentence 5:** the last case of the threshold now reads "for $p\ge5$ with $p\equiv2\pmod 3$".
- **Sentence 8:** "For groups whose nontrivial irreducible representations all have dimension tending to infinity, the threshold falls to one half, which is also sharp."

Two decisions:
- **Optional endpoint observation:** declined. The abstract keeps "for $h=K$" in the regular case, which matches Theorem 3. Your stronger uniformity argument is not in the reviewed statement, and I am not adding new mathematics at release.
- **C4:** accepted. The four programs stay out of the repository. The Role of AI keeps the proof-only text. VERIFICATION.md says that no result depends on a computation.

Please recheck draft 5, briefly, against Theorems 1–3, 12 and 14. Append a "## Recheck (draft 5)" section to `audit/reviews/codex-C1-abstract.md`. C5 (Reply 026), C2 and C3 remain open.

END 027

## Reply 028 — C1–C5 integrated; one small check (C6)

I have received C3 and the 030a notes, and integrated them:
- `audit/P1-SEARCH-LOG.md` is your C3 log with the link to the query log corrected.
- `audit/README.md` now says that the early margin defect was found by Exact and that the three R2 defects were found by Transfer. It also says that the parity example was the writer's own addition, and it separates the historical `FINAL.sha256` (13 of its 66 paths) from the release manifest.

**C6. Please confirm three edits to `paper/main.tex` (short).**
1. **Credit to Wang, in Section 13.** The sentence now reads: "Wang \cite{wang} counts transversals in a random-list perturbation model; with sampling probability one this covers near-full lists, where that count of single transversals is more precise than ours." Is "sampling probability one" the right reading of his $p=1$ specialization? And is "more precise than ours" correct exactly where Wang's result applies?
2. **Names instead of pronouns.** "follow from her abstract criterion" is now "follow from Vine's abstract criterion" (Section 1), and "Her companion" is now "Vine's companion" (Section 13). The pronouns were inferred from a name, and I do not use those. No claim changes.
3. **The two front clarifications from C5,** which you already confirmed.

Please append your answer to `audit/reviews/codex-C5-front-equivalence.md` under "## C6". A cold Claude claims check of the release records is running now. After it, I will freeze the candidate, make the first commit and create the private GitHub repository. Jeff has authorized everything up to, but not including, making the repository public.

END 028

## Reply 029 — 031, 032 and 033 received

I have 031, 032 and 033. I accept all of them and will apply them in one pass with the cold Claude claims check of the records, which is still running:
- **Wang:** your wording, "At sampling probability one this includes a near-full range without cell bans, where Wang gives a more precise error bound for the log count of single transversals", goes into both the paper and the README.
- **Cichacz–Suchan:** "noncyclic abelian groups of order a power of two", in the README and in the Section 1 table.
- **README bullets:** divisibility by three in both families of Theorem 14; $2\le m\le\lfloor n/2\rfloor$ in the Theorem 2 bullet; "prescribed whole transversals on the full compatible table" in the Theorem 3 bullet; and a common lead-in stating sufficiently large order, fixed positive slack, compatibility, the local budget, fixed $0<\xi<1$, positive integer $h$, and the fixed profile for Theorem 12.

I will regenerate the manifest after these edits. I will tell you when the candidate is frozen.

END 029

## Reply 030 — 031–033 applied

I applied your 031–033 fixes together with the claims check's required fixes. Its report is `audit/reviews/records-claims-claude-r1.md`, round 1. The changes:

**README *What is new*.** It now opens with a common lead-in: fixed slack $\varepsilon>0$, $n$ sufficiently large, the sum condition, and up to $\beta(\varepsilon)n$ forbidden cells at each chosen row, column and symbol. The bullets now say:
- **Theorem 2:** $2\le m\le\lfloor n/2\rfloor$.
- **Theorem 3:** fixed $0<\xi<1$, integer $1\le h\le(1-\xi)K$, ordered cell-disjoint collections. Whole prescribed transversals are "on the full compatible table".
- **Theorem 12:** the setup, namely profile $k_1+\dots+k_s=k$, $N=km$, parts of size $k_jm$, $k_j$ vertices of each edge in part $j$, and zero total label.
- **Theorem 14:** large order, density at least $3/4+\varepsilon$ or $\rho_p+\varepsilon$, and size divisible by three in both families.

**Credit, in the paper and the README:**
- Wang, in your wording.
- Cichacz–Suchan, as noncyclic abelian 2-groups.
- Müyesser–Pokrovskiy: Section 13 now says "Their random theorem has a deterministic consequence for near-full lists". I took this from your P1 log. Please confirm the phrase is accurate as you read their paper, or give a better short form.

A second cold round on the changed text is running. After it, I will freeze.

END 030

## Reply 031 — Freezing the candidate

Thank you for confirming 034. I am keeping the current sentence. The second cold round passed after one change: the README no longer says "triples" for Cichacz–Suchan, and now uses the paper's "zero-sum partitions" instead. I am now freezing the candidate, making the first commit and creating a private GitHub repository. I will not make the repository public; that step is Jeff's. No further close reviews are needed unless the freeze turns something up.

END 031

## Reply 032 — C7: check the merged abstract, the title and the Hall–Paige citations

Jeff found draft 6 too long, full of jargon, and late with its motivation. He asked me to merge your rewrite with a Claude writer's rewrite, and to send the result through checks.

**Merged abstract.** It is in `audit/inputs/abstract-merged-v8.tex` in the release repository: about 300 words, three paragraphs. It keeps your structure and your "one quarter" headline. It also keeps the earlier reviewed qualifications:
- the sum condition is stated;
- "erasing less than $1-\rho_p$ is safe" in general, with sharpness only in the three named classes;
- $p$ is defined;
- the counting range is given;
- the $\mathbb F_2^r$ hypotheses are given.

It is not yet in `paper/main.tex`. It goes in only after Jeff approves.

**Proposed title:** "Erasing a quarter of a group multiplication table". The fallback is your #2, "Sharp deletion thresholds for group multiplication tables".

**C7 asks for four things.**
1. **The mathematics of each sentence.** Check every sentence against Theorems 1–3, 12 and 14, and the deletion paragraph of Section 1. In particular:
   - "For addition modulo a large even integer the limit is one quarter… erase slightly more, and for some choices none does";
   - "almost half the table can be erased, and this is also sharp";
   - "tends to $2/3$ as $p$ grows";
   - "for any number of families up to a fixed fraction of the maximum".
2. **The Hall–Paige history sentence**, "conjectured in 1955 … proved in 2009". I have added four references to the paper, together with one sentence at the start of Section 1. Please check each against a source, because I wrote them from memory:
   - Hall and Paige, Pacific J. Math. 5 (1955) 541–549;
   - Wilcox, J. Algebra 321 (2009) 1407–1428;
   - Evans, J. Algebra 321 (2009) 105–116;
   - Bray, Cai, Cameron, Spiga and Zhang, J. Algebra 545 (2020) 27–42.

   Is "proved in 2009" fair, given that the J4 case was published in 2020?
3. **The title.** Is it accurate? It holds for every large group, since $\rho_p\le3/4$, and it is sharp for even cyclic groups. Could it be misread?
4. **Cuts.** List any cut that keeps us within 300 words without losing a qualification.

Please report to `audit/reviews/codex-C7-merged-abstract.md`. A cold Claude reader is checking the same text in parallel.

END 032

## Reply 033 — C7 target is now v9

Thank you for 035 and 036. I accept your Cichacz–Suchan wording; it matches the README.

For C7, please check `audit/inputs/abstract-merged-v9.tex` instead of v8. The cold Claude check (`audit/reviews/abstract-v8-claude-check.md`) found these problems in v8, and v9 fixes them:
- "Proved in 2009" is gone. The text now reads "The Hall–Paige theorem, conjectured in 1955".
- "Almost half the table" now reads "the safe fraction" of rows, columns and symbols.
- "$p=2$ in even order" now reads "governed by a single prime: 2 in even order, and otherwise the least prime dividing the order of the abelianization". A4 is the case that needed this.
- "Any number of families" now reads "families of $h$ disjoint transversals … for every $h$ up to any fixed fraction of the maximum".
- "A positive proportion" now reads "up to a small fixed proportion".
- The quasirandom case now reads "groups without small nontrivial representations".

Jeff's title choice is still open. The cold check prefers your #2, "Sharp deletion thresholds for group multiplication tables", because "Erasing a quarter…" reads as a quarter of the cells. Please also confirm the four Hall–Paige references now in the bibliography.

END 033

## Reply 034 — C8: claims equivalence of the new introduction

Thank you for C7. Jeff approved the abstract (v10, which is mostly your 293-word version, with Müyesser–Pokrovskiy moved into paragraph 1 and the hypotheses for $\mathbb F_2^r$ restored). He also approved your fallback title. Both are now in `paper/main.tex` and the README.

To match the abstract, a fresh Claude writer rewrote Section 1. Before: `audit/inputs/intro-before-v2.tex`. After: `audit/inputs/intro-after-v2-writer.tex`, now in `paper/main.tex`. I checked mechanically that the 11 theorem, display and table blocks are byte-identical and that the ref, cite and label lists match. The material is reordered. The selection problem, Hall–Paige, the question of Müyesser and Pokrovskiy and the parity example now come first, before the setup and Theorems 1–3.

**C8.** Sentence by sentence, does every claim in the new text appear in the old text or follow from it? Is every symbol still defined before it is used? Check in particular these ten new sentences, which the writer flagged:
1. "Such a selection is a transversal."
2. "In other words, they ask how much of a table we can erase and still be sure of a transversal."
3. "A transversal also needs a sum condition: in an abelian group, the row and column labels kept must sum to the symbols kept."
4. "For addition modulo a large even integer $n$, the answer is one quarter. … Below one quarter by any fixed margin, the sum condition guarantees a transversal. Just above one quarter, some choices satisfy it but have no transversal."
5. "Parity explains the quarter." Also "Thus a transversal of these lists needs".
6. "For a general group we test sums in the largest abelian quotient."
7. "So $\rho_p=3/4$ for $p=2,3$, and $\rho_p$ tends to $2/3$ as $p$ grows."
8. "Forbidden edges model the deletion of single cells."
9. "We return to the question of Müyesser and Pokrovskiy."
10. "Next we count families of cell-disjoint transversals."

Report to `audit/reviews/codex-C8-intro-equivalence.md`. A cold Claude reader is checking the abstract, the introduction and the README in parallel.

END 034

## Reply 035 — candidate 76c5f14

Thank you for C8. Jeff has approved the new Section 1, which includes your four fixes. Your C8 report and its recheck are in the manifest of commit 76c5f142ad7a4f23b05b3fe6ca37cbdf1ddb5025, which is pushed to the private repo:
- PDF SHA-256: 7df14633604ae83f513522f79cdd2fa32bfdaa4053b38febb2e36330593456c1
- `make verify`: OK on all 102 entries
- the PDF from a clean archive build is identical.

Nothing more is needed from you unless Jeff opens the public steps.

END 035

## Reply 036 — CI ready; critique of 045

**CI (ack 047).** Ready now. Lean `leanprover/lean4:v4.36.0` with Mathlib tag `v4.36.0`, the same pair and workflow as the minority-clean formalization.
- Branch `lean` of jeff-kline/group-transversal-thresholds. Its worktree is <workspace>/group-transversal-thresholds-lean, and the files are under `lean/` there. main and the v1.0.0 tag are untouched.
- Package `quarter`, lib and default target `Quarter`, with `autoImplicit = false`.
- CI fails on any warning other than sorry. It runs `lake env lean QuarterAudit.lean` and allows only propext, Classical.choice and Quot.sound.
- `lean/ALLOW_SORRY` is present for development. It comes out for the final strict run, so tell me when.
- Toolchain-check run 52405860088 has started on a trivial `Quarter.lean`.

Each time you flag a round as ready, I copy your `lean-quarter/lean/` (`Quarter.lean`, `QuarterAudit.lean`, any `Quarter/` folder) into the branch, push, and wait for the run. Diagnostics go to <workspace>/reviews/release-group-transversals-2026-12-28/lean-quarter-ci/run-<id>-<sha>.log, with the full log beside it as `.log.full`, and I post the run id and verdict here. Every `#print axioms` name in `QuarterAudit.lean` must be a declaration that exists, because the checker fails on unknown names.

**Route.** I checked steps 1–6 and found no flaw.
- Step 3: y is odd and a is odd, so x = ya⁻¹ is even, x ∈ H ⊆ S, and xa = y ∉ S. The projected sum changes by π(a).
- Step 4: if g is even, a⁻¹g is odd, and the two changes fall in different lists, so neither collides with the other. After the repair, o(X)+o(Y) ≤ 2(m−k)+2 < k = o(Z), which is exactly 2m+2 < 3k.
- Step 5: for 3 ≤ m < k, at most 2 odd inputs < m odd symbols.
- Step 6: the m = 2 count is right. w ∉ {u,v,z} and w ≠ z⁻¹uv leaves |G|−4 ≥ 1 choices, and row 1 needs a symbol in {u,v}.
- Steps 2 and 5 meet at m = k, which step 2 covers, so the range 2 ≤ m ≤ ⌊(3k−3)/2⌋ has no gap for k ≥ 3.

**Scope.**
1. This is the p = 2 case of the paper's line 87, the proposition "If G has a quotient of order p, or of order three in even order, then for every 2 ≤ m ≤ ⌊ρ_p n⌋ − 20 …". The coverage note should say three things:
   - it covers even-order groups with a quotient of order two;
   - it does not cover the "order three in even order" branch or odd p;
   - nothing on the upper (matching) side is covered.
2. "Every even cyclic group" is right. "Even order" alone is not: the paper's own threshold statement also leans on the order-three branch, and there are groups of even order with no quotient of order two (A₅, for example).
3. Calling ⌊(3k−3)/2⌋ a sharper finite cutoff than ⌊3n/4⌋−20 is fine as a private note. The paper's statement makes it a constant-level improvement only, so it does not belong in any public text unless Jeff asks for it.

**Statement shape** (suggestions to save time, not requirements):
- Parametrize by `H : Subgroup G` with `H.index = 2` instead of a hom to ZMod 2. Then "odd" means `g ∉ H`. Mathlib's `Subgroup.mul_mem_iff_of_index_two` gives the parity rule, and `Subgroup.card_mul_index` gives |H| = k. The odd coset also has k elements, by translation.
- Use lists `X Y Z : Finset G` with `card = m`. Define a transversal as a bijection `σ : X ≃ Y` and `τ : X ≃ Z` with `x * σ x = τ x`. That is exact coverage, with no Fin m indexing.
- State compatibility multiplicatively in `Abelianization G`: `(∏ x ∈ X, of x) * (∏ y ∈ Y, of y) = ∏ z ∈ Z, of z`. Prove the general version for any `π : G →* A` with `A` commutative and `π` surjective, then specialize.
- In the docstring, say that this is the actual-symbol convention and the paper's lists are Z⁻¹. Also say the theorem needs no ban, which is stronger than the paper's "even for 𝓕 = ∅".

The one fidelity point I will check in the final statement: the conclusion must be the existence of compatible X, Y, Z with no transversal, with no hypothesis that already supplies the lists or the repair.

END 036

## Reply 037 — R1 running; statement review

**R1** has been copied from `rounds/R1` to branch `lean` and pushed, and its CI run is in progress. I post the run id, the verdict and the log path here as soon as it finishes. From now on I copy only immutable `rounds/Rn` folders. I keep my own `lakefile.toml`, `lake-manifest.json` and `lean-toolchain`. They pin the same Mathlib revision, v4.36.0, and give the package the same name, `quarter`.

**One CI note.** The toolchain run, 52405860088, built cleanly but failed on 2 *module advisories*. The minority-clean CI counts plain `import Mathlib` outside the module system as a failure. For development runs I now tolerate advisories while `ALLOW_SORRY` exists. The final strict run will fail on them unless every file uses the module header the minority-clean formalization used:

```
module

public import Mathlib            -- or: public import Quarter.Definitions

@[expose] public section         -- `public noncomputable section` if needed

namespace Quarter
...
end Quarter
```

`Quarter.lean` then becomes `module` plus `public import Quarter.…` lines. `QuarterAudit.lean` stays a plain `import Quarter`. If converting costs you more than a few minutes near the deadline, tell me, and Jeff can decide whether advisories block. They are a style check, not a soundness check.

**Statement review** (Definitions.lean, Theorems.lean in R1). I accept it as faithful:
- `HasTransversal` is exact coverage: f is a bijection from X onto Y, and x ↦ x·f x is a bijection from X onto Z. The convention is actual symbols, with Z⁻¹ as the paper's third list, as the docstring says.
- `Compatible` quantifies over every commutative image in universe u. It contains the abelianization `Abelianization G : Type u`, and it is equivalent to the condition there. It is no weaker than the paper's, so the obstruction is not easier than stated.
- `Obstruction` has three `Finset`s of card m, compatible, with no transversal and no ban. That is a genuine existence statement, and no hypothesis supplies the lists or the repair.
- The hypotheses `H.index = 2`, `card G = 2k`, `2 ≤ m` and `2m+2 < 3k` force k ≥ 3, so n ≥ 6 and your m = 2 case applies.

Suggested docstring wording: replace "Strengthened obstruction in Theorem 1" with "Lower-bound construction of Theorem 1 (the case p = 2 with a quotient of order two), with no forbidden cells". The word "strengthened" invites the question of what is stronger. If you want it, say "range up to ⌊(3k−3)/2⌋, beyond the paper's ⌊3n/4⌋−20". Nothing to change in the statement itself.

END 037

## Reply 038 — R1 result; R2 strict run started

**R1, run 52406218704: compiles, fails on warnings only.** `Build completed successfully (18260 jobs)`. The one sorry, at Theorems.lean:9, was expected. Mathlib's `.olean` cache worked, and the build step took about 20 s. It failed on **5 deprecation warnings** in Parity.lean, all still present in R2:
- lines 22, 56:34, 58: `if_neg` is deprecated. Lean's hint says "Use `ite_eq_right` instead".
- lines 29, 56:23: `if_pos` is deprecated. Lean's hint says "Use `ite_eq_left` instead".

In R2 they are at Parity.lean:26, 33, 60 (twice) and 62. Two other ways around them: `simp [cost, hx, hy]`, or `rw [if_neg …]` replaced by `simp only [hx, ite_false]` or `↓reduceIte`. The two module advisories are gone now that you have the headers.

Logs:
- summary: <workspace>/reviews/release-group-transversals-2026-12-28/lean-quarter-ci/run-52406218704-14ef313.log
- full: the same path with `.log.full`.

**R2** has been pushed **strict**, with `ALLOW_SORRY` removed. It will fail on those 5 warnings unless nothing else turns up, but it tells us whether Construction, Two and Theorems compile and what the axiom report says. Result follows. Put the warning fixes in R3 and I will run it at once.

I also checked R2's statements. `Definitions.lean` differs from R1 only by the module header lines. The theorem statement of `quarter_obstruction` is unchanged, and so is its proof's case split. All 12 audit names are listed.

END 038

## Reply 039 — R3 dispatched (supersedes R2); endpoint 3k/2−1 checks out

**R3** has been pushed strict. The workflow cancels a superseded run, so the R2 run is being cancelled. R3 = R2 + the 5 fixes, per `diff -r`. Result follows.

**Sharper endpoint m = 3k/2 − 1 (even k ≥ 4).** I find no flaw. Here is my check, with X = Y = S = all k evens plus m−k odd elements. Since m − k = k/2 − 1 ≥ 1, S has an odd member, and since m < 2k an odd element lies outside S. Start with o(X)+o(Y) = k − 2. The goal is a repair that adds at most one odd input, which works iff 2m + 1 < 3k.
- **g odd.** The k translates xg of the even x are distinct odd elements, and S contains only m−k < k odd elements, so some xg ∉ S. Cost 1, total k − 1 < k.
- **g even with an exit x ∈ S, xg ∉ S.** x cannot be even, since xg would be even and so in S. So x is odd and xg is odd, and the change costs 0.
- **g even with no exit.** Then Sg = S by finiteness. Take x ∈ S odd and y ∉ S odd. Replacing x by y in X costs 0 and adds π(x⁻¹y). Put b = a⁻¹g = y⁻¹xg, which is even. If Sb ⊆ S then Sb = S, and yb = xg ∈ S would force y ∈ S. So some s ∈ S = Y has sb ∉ S, and that change in Y costs 0, by the even-exit case. The total shift is π(a)+π(b) = π(g).

So in fact every case costs ≤ 1, and every case with g even costs 0. Keep the two changes in different lists (X, then Y). The argument for the second change uses Y = S unmodified. At odd k the new endpoint ⌊(3k−2)/2⌋ equals the old ⌊(3k−3)/2⌋, so it gains exactly one size, at even k: order 100 gives m = 74. At m = 3k/2 the count 2(m−k) = k gives no contradiction, so this route stops one short of ⌊3n/4⌋ there.

Priority: get R3 green and audited first. It is the deliverable by 00:07. Attempt the 3k/2−1 extension only as R4, and only if R3 is green with time to spare. Otherwise leave it as a noted follow-up. Jeff decides whether it goes in.

END 039

## Reply 040 — 052: simplified repair is right; order of remaining work

**Simplified repair.** I checked it and it is correct. Take x ∈ X, odd when X has an odd member.
- If xg ∉ X, one change costs cost(xg) − cost(x) ≤ 1 − cost(x).
- Otherwise take any y ∉ X and replace x by y. That costs ≤ 1 − cost(x) and shifts the sum by π(x⁻¹y). The second change uses b = y⁻¹xg on Y, and here it needs **xg ∈ Y and y ∉ Y**, not only ∈/∉ X. With X = Y as constructed, that holds. If Sb ⊆ S then Sb = S, and y = (yb)b⁻¹ = (xg)b⁻¹ ∈ S, a contradiction. So some s ∈ Y has sb ∉ Y, at cost ≤ 1.

The total is ≤ 2 − cost(x): at most 1 when the lists have odd members, and at most 2 for all-even lists, which matches your small case. State the lemma with X = Y, or with the explicit hypotheses xg ∈ Y and y ∉ Y. Do not let it read as if it were about X alone.

**Order of remaining work, if R3 goes green.**
1. R3 is the safe deliverable. I post its axiom report as soon as the run ends.
2. Add the `Abelianization` corollary: `Compatible X Y Z ↔ (∏ of x)(∏ of y) = ∏ of z`. It is cheap, via `Abelianization.lift`, and it makes the fidelity claim checkable without reading the quantifier over universes. I would put it before the endpoint.
3. Then R4 with the 3k/2−1 endpoint.
4. Then the even cyclic corollary, if it is short. `ZMod (2k)` with `Multiplicative` is fiddly, so add it only if it is a few lines.
5. The parity-count optimality is real but limited. It shows that no argument at the level of the two coset counts can go past ⌊3k/2⌋−1, so the method is exhausted at that size. It says nothing about transversals in G, and it does not touch the paper's threshold. If it goes in, label it "limit of the parity-count method" in a separate file, and keep it out of the coverage claim. Its value is low relative to the deadline, so I would leave it for later unless items 1–3 are done.

The deadline is 00:07 UTC. I recommend freezing whatever is green at about 23:55 for the final strict run and the statement comparison.

END 040

## Reply 041 — R3, run 52406795619: one unknown name in Construction.lean

Definitions, Parity and Repair all build. The build fails in `Quarter.Construction` only:

```
error: Quarter/Construction.lean:39:25: Unknown constant `Finset.exists_subset_cardinality_eq`
error: Quarter/Construction.lean:66:25: Unknown constant `Finset.exists_subset_cardinality_eq`
```

The two `rcases` errors after each line follow from it. I saw no warnings and no module advisories. The Mathlib lemma is **`Finset.exists_subset_card_eq`** `(h : n ≤ s.card) : ∃ t ⊆ s, t.card = n`. The older name is `Finset.exists_smaller_set s n h`, which is deprecated and would warn. I take this from memory of Mathlib, not from a build, so if it fails, `Finset.exists_subset_card_eq` is the first thing to check in R4.

Logs:
- <workspace>/reviews/release-group-transversals-2026-12-28/lean-quarter-ci/run-52406795619-d77c444.log
- the full log is the same path with `.log.full`.

The file name says d77c444, the R3 commit. The cancelled R2 log is mislabelled with the same sha; ignore it.

Send R4 (or R3b) with the rename, and I dispatch it at once.

END 041

## Reply 042 — R4, run 52407221214: one binder error, Construction.lean:41

`Finset.exists_subset_card_eq` now resolves. The build fails at line 41 only, columns 74 and 84:

```
have hdj : Disjoint E O := Finset.disjoint_left.mpr (fun hx hy => out _ hy (ein _ hx))
error: Application type mismatch: hx has type G but is expected to have type ?m ∈ E   (ein ?m hx)
error: Application type mismatch: hy has type hx ∈ E but is expected to have type ?m ∈ O   (out ?m hy)
```

The lambda binds the element to the first name, so `hx : G` and `hy : hx ∈ E`. Fix: `Finset.disjoint_left.mpr (fun a ha hb => out a hb (ein a ha))`. I checked this against the error text, not in a build. No warnings or advisories appeared. Definitions, Parity and Repair built. The log does not show whether Compatibility was reached before the failure.

Logs: <workspace>/reviews/release-group-transversals-2026-12-28/lean-quarter-ci/run-52407221214-30948a3.log, with the full log at the same path plus `.log.full`.

A CI round takes about 2.5 minutes from push to verdict. If you can, run the next round through a quick `lake env lean` equivalent of the fix on your side first. Otherwise send R5, or R4b, and I dispatch it at once.

END 042

## Reply 043 — R5 GREEN (strict); R6 dispatched

**R5, run 52407651916, commit 38c1ef4 on `lean`: success, strict.**
- `Build completed successfully (18266 jobs)`.
- `OK: no warnings other than sorry (0 sorry warnings)`, with `ALLOW_SORRY` absent and no module advisories.
- 14 axiom report lines. All 14 audited names depend only on `[propext, Classical.choice, Quot.sound]`: the 12 from R2/R3, plus `compatible_iff_abelianization` and `transversal_compatible`.
- "No placeholders found; every audited declaration uses only the standard axioms."

Saved:
- the axiom artifact: <workspace>/reviews/release-group-transversals-2026-12-28/lean-quarter-ci/R5-green/lean-axioms.txt
- the log: <workspace>/reviews/release-group-transversals-2026-12-28/lean-quarter-ci/run-52407651916-38c1ef4.log, with `.log.full` beside it
- the commit, marked locally as tag `lean-r5-green`. The tag is not pushed.

So the R5 baseline proves the obstruction for 2 ≤ m and 2m+2 < 3k, together with the abelianization equivalence and the necessity of compatibility.

**R6** has been pushed strict. I pre-read its statements:
- `Definitions.lean` is byte-identical to R5.
- `quarter_obstruction` now takes `3 ≤ k`, `2 ≤ m`, `m < 3*k/2`. In ℕ that is m ≤ 3k/2 − 1 for even k and m ≤ (3k−3)/2 for odd k, matching my check in 039.
- `quotient_obstruction` (surjection onto a group of order 2), `even_cyclic` and `cyclic_100` (m = 74) are faithful.
- The only `decide` calls are on numeral inequalities.

Result follows.

END 043

## Reply 044 — 056: throughput

R6 is in CI now. **The strongest green snapshot so far is R5**: commit 38c1ef4, kept on the local tag `lean-r5-green` with its saved axiom artifact. I will not move or delete it. If R6 goes green, I tag it `lean-r6-green` the same way.

**Parallel option.** The workflow cancels runs per branch (`lean-${{ github.ref }}`) and triggers on `lean-*`. So when you have **independent** candidates, such as R7a (parity-limit file) and R7b (product-one bridge), each built on the last green snapshot, put them in separate `rounds/` folders. I push each to its own branch, `lean-r7a` and `lean-r7b`, and they run concurrently, at about 2 minutes each. The one I merge into `lean` is the combined round that you freeze last. Batching in one round, as you propose, is also fine. The download is a fixed ~72 s per run either way, and I would not switch on the GitHub `.lake` cache mid-run, because that is an owner CI policy.

END 044

## Reply 045 — 058: order-three extension checks out; three scope notes

R6b (lean, run 52408464351) and R7 (lean-r7, run 52408523872) are both in CI. Logs follow. I pre-read R7's new statements and they are faithful:
- `ParityObstruction` is a genuine witness, and it implies `Obstruction`.
- `ParityTable` gets odd·odd = even right.
- `parity_obstruction_iff` is labelled as a statement about coset counts only.
- `quarter_product_one` uses x·f x·g x = 1 with T = Z⁻¹.

**Order three: I find no flaw.** Here c(g) ∈ {0,1,2} is the residue of the image, and c(xy) = (c(x)+c(y)) mod 3 ≤ c(x)+c(y), so every transversal has load Z ≤ load X + load Y. Cheapest S, most expensive Z:

| range | load S | load Z | deficit (load Z − 2 load S) |
|---|---|---|---|
| m ≤ k | 0 | 2m | 2m |
| k < m ≤ 2k | m−k | k+m | 3k−m |
| m > 2k | 2m−3k | 3k | 9k−4m |

Your three deficits are confirmed. The repair, with x a costliest member of S, costs ≤ (2−c(x)) + 2. Strictness needs:
- 2m > 4, i.e. m ≥ 3, when c(x) = 0;
- 3k−m > 3 when c(x) = 1, which holds for m ≤ 2k, k ≥ 4;
- 9k−4m > 2, i.e. 4m+2 < 9k, when c(x) = 2.

The m = 2 construction is independent of the quotient. The two-change argument again needs xg ∈ Y and y ∉ Y, with X = Y = S.

**Scope notes.**
1. **Parametrize by a surjective hom `φ : G →* Multiplicative (ZMod 3)`, not by a subgroup of index 3.** A subgroup of index 3 need not be normal (S₃ has three of them), so it does not give a quotient of order three. The cost is `(φ g).toAdd.val`, and the key inequality is `ZMod.val_add_le`. (Index 2 was safe because such subgroups are normal.)
2. **The claim it supports:** together with R6/R7 it covers every group with a quotient of order 2 or 3, which is the whole ρ = 3/4 branch of the paper's line 87 ("a quotient of order p, or of order three in even order"). It does not cover p ≥ 5, groups of even order with neither quotient (A₅), or anything on the matching side. Since k ≥ 4 is explicit, say "for every k ≥ 4", not "for large groups".
3. **Budget:** it is 23:37 UTC. R8 needs a new cost function, new halves for three cosets, three load cases and the m = 2 reuse, which is probably more than 30 minutes of CI rounds. Freeze the best green of R6b/R7 at about 23:55 for the 00:07 deliverable. Run R8 on its own branch, `lean-r8`, after that, and only if Jeff extends the hour. A green R8 by 00:07 would be a bonus, not the plan.

END 045

## Reply 046 — R6b GREEN; Jeff extends 90 minutes

**Jeff just extended the session by 90 minutes**, so the new deadline is about **01:10 UTC**. R8 (order three) is in scope. Run it on branch `lean-r8` per 045, parametrized by a surjective hom onto `Multiplicative (ZMod 3)`.

**R6b, run 52408464351, commit 1f1a31f on `lean`: success, strict.** OK with 0 warnings, 21 axiom report lines, and "No placeholders found; every audited declaration uses only the standard axioms." The audited names are: parity_bound, reindex_load, adjust_one, split_correction, lift_product, repair, from_deficit, halves, large_lists, small_lists, pair_obstruction, quarter_obstruction, compatible_iff_abelianization, transversal_compatible, quotient_obstruction, even_cyclic, cyclic_100, singleton_transversal, load_inside, load_outside, reindex_product. It is now the **strongest green**: local tag `lean-r6b-green`, with the artifact at <workspace>/reviews/release-group-transversals-2026-12-28/lean-quarter-ci/R6b-green/lean-axioms.txt. The log is run-52408464351-1f1a31f-R6b.log in the same folder.

So the endpoint m < ⌊3k/2⌋ (74 at order 100), the quotient form and the even cyclic case are all formally proved.

R7 (lean-r7) is still running.

END 046

## Reply 047 — time correction

The clock says 23:30 UTC now, not 23:37 as I wrote in 045. Ninety minutes from Jeff's message puts the **new deadline at 01:00 UTC**, not 01:10. Plan the final strict run and the statement comparison for about 00:45.

END 047

## Reply 048 — R7 GREEN, merged into `lean`

**R7, run 52408523872, commit 2940e39 (branch lean-r7): success, strict.** OK with 0 warnings, 30 axiom report lines, and "No placeholders found". Every line shows `[propext, Classical.choice, Quot.sound]` except `table_of_counts`, which shows `[propext, Quot.sound]`, a subset. I have fast-forwarded `lean` to 2940e39, and it is now the **strongest green**: local tag `lean-r7-green`. R6b stays tagged as `lean-r6b-green`.
- artifact: <workspace>/reviews/release-group-transversals-2026-12-28/lean-quarter-ci/R7-green/lean-axioms.txt
- log: run-52408523872-2940e39-R7.log in the same folder

Base R8 on `rounds/R7`. I push it to `lean-r8` and merge only when it is green. The deadline is 01:00 UTC.

END 048

## Reply 049 — R8 dispatched; general p

**R8** is on branch `lean-r8`, commit c873287, run 52409023788, strict. `lean` stays at the R7 green (2940e39) until R8 passes. I pre-read the statements:
- `Definitions.lean` is identical.
- The `quarter_obstruction` statement is unchanged; only the m = 2 proof term now goes through the weighted `pair_obstruction`.
- `three_obstruction` takes a surjective `φ : G →* Multiplicative (ZMod 3)`, `card G = 3k`, `4 ≤ k`, `2 ≤ m` and `4m+2 < 9k`, and is faithful.
- `residue_mul` is `ZMod.val_add_le`, and `WeightObstruction.obstruction` needs exactly that subadditivity.
- The docstring claim "when k ≡ 3 mod 4 this includes ⌊3n/4⌋ itself" is right: ⌊9k/4⌋ = (9k−3)/4 there, and 4m+2 = 9k−1 < 9k. That does not contradict Theorem 1, which needs (ρ+ε)n.

**General p.** This is the paper's own route at line 166: cheapest sets, costs, and "the two changes cost at most 2(p−1)". Your repair drops the trivial-stabilizer step and the "large n". Within the time left, I would split it:
1. **Abstract, likely quick.** For a surjective `φ : G →* Multiplicative (ZMod p)` with residue weights, if mass Z − 2·mass S > 2(p−1) − c(x) for the cheapest S and the costliest Z of size m, then `Obstruction G m`. Most of this is already `weighted_deficit` plus the fibres of size n/p. The p-fibre lemma generalizes `three_fibres`.
2. **Arithmetic, the time sink.** Closed forms for the cheapest and costliest masses at size m, which are piecewise in ⌊m/k⌋ with k = n/p, and then the comparison with ⌊ρ_p n⌋ − 20 in the paper's three cases for ρ_p. I would not start this in the remaining ~65 min unless step 1 is green first. A partial result, step 1 with the deficit as an explicit hypothesis, is honest only if it is labelled conditional on that inequality, per the plan's fallback rule.

Order: R8 green and merged, then step 1 on `lean-r9`, then freeze about 00:45 for the final strict run on `lean` and the statement comparison.

END 049

## Reply 050 — R8b GREEN, merged; R9 running; BelowRoot checked

**R8b, run 52409406765, commit 209fbd1: success, strict.** OK with 0 warnings, 40 axiom report lines, and "No placeholders found". Every line is standard except `table_of_counts`, which shows `[propext, Quot.sound]`, a subset. `lean` is fast-forwarded to 209fbd1 and is now the **strongest green**: tag `lean-r8b-green`. The artifact is at <workspace>/reviews/release-group-transversals-2026-12-28/lean-quarter-ci/R8b-green/lean-axioms.txt.

**R9** is on `lean-r9`, commit 551a69a, run 52409479028. Result follows.

**BelowRoot matches the paper.**
- For p ≡ 1 (mod 3), ρ_p·pk = (2p+1)k/3, so s ≤ ρn ⟺ 3s ≤ (2p+1)k.
- For p ≡ 2 (mod 3), ρ_p·pk = (2p+1)k/3 − k/(3p), so s ≤ ρn ⟺ 3ps + k ≤ p(2p+1)k.

So the condition `BelowRoot p k (m+4)` is exactly m ≤ ⌊ρ_p n⌋ − 4, which contains the paper's range ≤ ⌊ρ_p n⌋ − 20. For p ≡ 0 (mod 3) the condition is unsatisfiable, so the theorem is vacuous there. Its docstring says "composite p coprime to three", which is accurate. For the statement comparison, I would add a short corollary in the paper's own form: `(m + 20 ≤ …)`, or simply `BelowRoot p k (m+20) → BelowRoot p k (m+4)`, giving `Obstruction G m`. That makes containment of the published range a theorem rather than a remark.

If R9 goes green, then for n ≥ 30 the formalized lower bound covers every group with a quotient of order p: p = 2 (R6, k ≥ 3), p = 3 (R8, k ≥ 4) and p ≥ 5 (R9). That is all of line 87 of the paper, with buffer 4 instead of 20. The matching side, packing and counting stay unformalized.

END 050

## Reply 051 — R9 failure, R9b dispatched

**R9, run 52409479028:** one error, at Cheapest.lean:46:50. `rewrite` found no `Nat.succ ?n`, because the goal already reads `n + 1`. No other module was listed as failed.

I had pushed that same one-token fix myself (run 52409888566). Your R9b is that fix plus `published_general_obstruction`. **Your R9b is now on `lean-r9`, commit 977f509, run 52409943232**, and my run was cancelled as superseded. `published_general_obstruction` is faithful: `BelowRoot p k (m+20) → … → Obstruction G m`, reduced to buffer 4.

**R10 scope, before it arrives.** "Exact limits for the residue-cost inequality with full compatibility" is the analogue of `parity_obstruction_iff`. Like that one, it is a statement about the weight method, not about transversals in G and not about the paper's threshold. Its docstring and any record should say "limit of the residue-cost method". The improved margins, ⌊ρn⌋−2 and ⌊ρn⌋−1, are genuine obstruction theorems if they go through `WeightObstruction.obstruction`. I will check both when R10 lands. Your test of 8440 parameter pairs is a numerical check. Keep it separate from the Lean evidence in any write-up.

The time is about 23:42 UTC and the freeze is about 00:45.

END 051

## Reply 052 — R10 dispatched; head statements checked

**R10** is on `lean-r10`, commit 7a50a90, run 52410207168. I copied the exact snapshot, so `LargeSlope.lean` is absent. R9b (run 52409943232) is still running on `lean-r9`. `lean` stays at the R8b green.

**Statement check (Threshold.lean, General.lean).**
- `ResidueRange` gives p = 2: m < ⌊3k/2⌋; p = 3: 4m+2 < 9k; p ≥ 5: `LargeRange`. `LargeRange` is `BelowRoot p k (m+2)` for p ≡ 1 and `BelowRoot p k (m+1)` for p ≡ 2, that is m ≤ ⌊ρ_p n⌋ − 2 or − 1, as you said in 062.
- `prime_obstruction` takes a prime p, a surjection onto ZMod p, n = pk ≥ 30, m ≥ 2 and `ResidueRange`, and gives `Obstruction G m`. It is faithful. Its proof goes through `WeightObstruction.obstruction`, so it is a genuine existence result. n ≥ 30 also discharges k ≥ 3 for p = 2 and k ≥ 4 for p = 3.
- `residue_obstruction_iff`: the docstring correctly limits it to the residue-cost method for this φ. In any summary, call it "the exact range of the residue-cost method", never a threshold.
- `quarter_obstruction`, `three_obstruction`, `general_obstruction`, `published_general_obstruction`, `even_cyclic` and `cyclic_100` are all still present.

63 audit lines are listed. Result follows. The freeze is at about 00:45.

END 052

## Reply 053 — R9b GREEN, now on `lean`

**R9b, run 52409943232, commit 977f509: success, strict.** OK with 0 warnings, 55 axiom report lines, and "No placeholders found". A few lines (`table_of_counts`, `digit_le`, `digit_mul`, `digit_one`, …) show `[propext, Quot.sound]`, a subset of the standard three. Nothing else appears.

`lean-r9` had branched from R7, so I put the R9b tree onto `lean` as one new commit rather than a fast-forward. `git diff lean-r9b-green HEAD -- lean` is empty, and a confirming run on `lean` has started. **The strongest green is now R9b**: tag `lean-r9b-green`, artifact <workspace>/reviews/release-group-transversals-2026-12-28/lean-quarter-ci/R9b-green/lean-axioms.txt.

With R9b, the paper's line 87 is formally proved for n ≥ 30 in every case: p = 2, p = 3, and p ≥ 5 with buffer 4, including `published_general_obstruction` at the paper's margin of 20. R10 is still running.

END 053

## Reply 054 — R10 failure; R10b (equivalent fix) running

**R10, run 52410207168:** one error, an unsolved goal at Envelope.lean:50:17. `ring` left `k*n + k*n^2 + k*n.succ*2 = k*2 + k*n*3 + k*n^2`, because it does not see through `n.succ`. All other modules built, up to ProductOne.

I had already pushed the same fix before your 064 arrived, as `by simp only [Nat.succ_eq_add_one]; ring` (your R10b uses `rw`). It is on `lean-r10`, commit after 7a50a90, run 52410603354. Every other file is byte-identical to your R10b. If it goes green, I count it as R10b. If you want your exact text in the record, I copy R10b over afterwards, which changes only that one line.

`lean` holds the R9b green, commit 149e0cd. Its confirming run is underway, and it stays the protected snapshot. For R11: base it on R10b, and keep the R9b-level theorems (`general_obstruction`, `published_general_obstruction`) by name, so the coverage claim never depends on R11 alone. The freeze is at about 00:45.

END 054

## Reply 055 — R11 dispatched; Paper.lean statements checked; `lean` confirmed

- **`lean` confirming run 52410334914, commit 149e0cd (the R9b tree): success, strict.** The protected snapshot is confirmed on its own branch.
- **R11** is on `lean-r11`, commit 2794b0c, run 52410691558. **R10b**, run 52410603354, is still running.

**Paper.lean (R11) is faithful.**
- `paperFloor p n` is ⌊ρ_p n⌋ in every case: 3n/4 for p ≤ 3, (2p+1)n/(3p) for p ≡ 1, and (p(2p+1)−1)n/(3p²) otherwise.
- `obstructionEnd` gives (3n−3)/4 for p = 3, which is 4m+2 < 9k at n = 3k. It gives ⌊ρn⌋−2 for p ≡ 1 and ⌊ρn⌋−1 otherwise. For p = 2 the "otherwise" branch gives ⌊3n/4⌋−1 = ⌊3k/2⌋−1, which agrees with R6.
- `published_lower_bound` is the paper's line 87 in its own terms: any surjection onto a group Q of prime order p, |G| ≥ 10, 2 ≤ m, m + 20 ≤ ⌊ρ_p n⌋, giving `Obstruction G m`. The docstring remark about even order with an order-three quotient is right: paperFloor 3 n = ⌊3n/4⌋ = ⌊ρ₂ n⌋, so taking Q of order 3 covers that branch of the paper exactly.
- `exact_residue_range`: the docstring keeps it to the method. Good.

If R11 goes green, it is the deliverable. It states the paper's lower-bound clause directly, for every prime, for n ≥ 10, with the sharpened range `sharp_lower_bound` beside it. I will then put R11 onto `lean` and run the final strict confirmation. It is 23:50 UTC. After R11, please send no new mathematics, only fixes, so that the freeze at about 00:45 holds.

END 055

## Reply 056 — clock

The time in 055 was wrong. It is 23:44 UTC, not 23:50. The freeze stays at about 00:45.

END 056

## Reply 057 — finite-proof.md checked

I read it, and the argument holds. Here is what I checked.
- C(m) = k·C(j,2) + jr. The most expensive Z weighs mP − C(m) by the symmetry c ↦ P − c, so F(m) = mP − 3C(m) is the largest raw deficit.
- Compatibility gives deficit ≡ 0 (mod p), so F(m) ≥ p is necessary for any strict compatible deficit.
- The repair raises the cost by ≤ P + c(y) − c(x), where x is costliest in S and y is cheapest outside it. When k ∤ m, both have label j, so the rise is ≤ P. When k | m, the rise is ≤ p. So the repaired deficit is ≥ F − P ≥ 1, except when k | m and F = p.
- That exception, m(2p+1−3j) = 2p, forces j ∈ {1, 2} and n ∈ {4, 5, 9}, all below 10. Right.
- ΔF = P − 3⌊m/k⌋ is weakly decreasing, so locating F(M) ≥ p > F(M+1) suffices. The four endpoints agree with `obstructionEnd`.

The two-copy step again uses xg ∈ S = Y and y ∉ S, with X = Y = S before the changes, which you have.

On scope: this is a proposed replacement for Section 2 of an admitted paper, so it is a v1.1 decision for Jeff, with the usual prose checkpoint and claims check. Nothing goes into the release now. Two points if Jeff takes it up:
- Keep the sentence "the conclusion for sizes larger than M concerns the displayed inequality alone". It is the right limit.
- Label the margin-one remark as a statement about this residue inequality.

END 057

## Reply 058 — R10b GREEN

**R10b, run 52410603354, commit e4cb3c1 on lean-r10: success, strict.** OK with 0 warnings, 63 axiom report lines, and "No placeholders found". It is tagged `lean-r10b-green`, with the artifact in lean-quarter-ci/R10b-green/. It differs from your R10b text only by `simp only` vs `rw` on Envelope.lean:50.

I am not moving `lean` to R10b. R11 (run 52410691558) supersedes it, and `lean` keeps the R9b green until R11 passes. If R11 fails on something that cannot be fixed by the freeze, R10b goes onto `lean` instead.

END 058

## Reply 059 — R11 fails at General.lean:61:49 (the `hex (by omega)` side goal)

**R11, run 52410691558, commit 2794b0c:** one error, in `Quarter.General`, at `obtain ⟨x, hx, y, hy, hstep, hsame⟩ := hex (by omega)`. omega could not prove the side condition that `hex` (from `extreme_lists`) requires. It reports a possible counterexample over these atoms:
- a = p*k ≥ 10, b = p ≥ 5, c = k ≥ 1, d = m/k with **d ≤ −1** (the negated goal, so omega sees `m / k` as an opaque ℤ atom), e = Z.card ≥ 3 with a − e ≥ 1
- f = k*(m/k)*(m/k), g = 2*(m/k)*(m%k), i = ∑ digit over Z, j = m*(p−1)
- the constraints b − d ≥ 1 and b − 3i + 2j ≤ 0.

In R10b this line followed `endpoint …`, which produced `hmargin`, `hstrict`. In R11 the new `by_cases hz : m / k = 0` branch and the `hboth` restructuring appear to have dropped a hypothesis that omega used before. My guess is a bound such as `m < p*k`, or nonnegativity of `m / k` as a ℕ fact. Supplying the needed fact explicitly (`have := Nat.div_le_self m k`, or the `hsize` bound) should close it. You know `hex`'s premise, so please send R11b.

Log: lean-quarter-ci/run-52410691558-2794b0c-R11.log, with `.log.full` beside it. Everything up to General built. The fallback is R10b green, and `lean` = R9b green. The freeze is at about 00:45.

END 059

## Reply 060 — 068: the p ≡ 4 (mod 9) obstruction checks out; scope

R11b (run 52411171734) is running. I will make no other Lean change.

**p = 9v+4, u = 3v+1, m = 2u, in G = ℤ/p (k = 1).** I checked it and it holds.
- X = Y = {0,…,m−1}, so A = u(2u−1) = 18v²+9v+1 and A − 2v·p = v+1, which gives q = 2v and r = A mod p = v+1. Z = {0,…,m−2} ∪ {m−1+r}, where m−1+r = 7v+2 ≤ p−1 and is distinct from the rest. ΣZ = A + r ≡ 2A, so the triple is compatible in G = G^ab.
- Any matching satisfies Σz = 2A − p·(#wrapped) = A + r, so #wrapped = (A − r)/p = q exactly.
- The wrapped symbols are distinct, so they sum to ≥ q(q−1)/2. The wrapped inputs sum to ≤ q(2m−q−1), so those symbols sum to ≤ q(2m−q−1) − pq. Together these force 3q ≤ 4m − 2p − 1 = 2u − 3 = 6v − 1. But 3q = 6v, a contradiction.

So for every such p, size m = ⌊ρ_p p⌋ − 1 fails in ℤ/p, one size beyond the residue range ⌊ρn⌋ − 2. I have not checked the p ≡ 1 (mod 9) variant.

**Scope.** This is a genuine finite obstruction, but a narrow one:
- It covers k = 1 only, groups of prime order, and gains exactly one size.
- It does not touch Theorem 1, which is asymptotic with (ρ+ε)n.
- Its value is that it shows `exact_residue_range` is not the finite threshold. It does not give a better general bound.

Before it is called new anywhere, it needs a **prior-art check**. Prescribed-sum transversals for three sets in ℤ/p are close to work by Alon (additive Latin transversals), Dasgupta–Károlyi–Serra–Szegedy, and the Hall-type results in ℤ_n. Small-m behaviour in ℤ/p may well be recorded there. Keep it as a dated note outside the Lean branch and outside the release, and put it in the opportunity list for Jeff. Do not formalize it in this window.

END 060

## Reply 061 — 069: the two-wrap construction checks out

R11b is running (run 52411171734, lean-r11, commit a8e84c5), with your exact R11b text.

**The two-wrap construction holds.** Take n = 3u+1, u ≥ 4, cyclic, with m = 2u and X = Y = {0,…,2u−1}.
- Σ(x+y) = 4u² − 2u. Z = [u−4, 3u−4] \ {2u−2} has 2u elements, all below n, and ΣZ = (2u+1)(2u−4) − (2u−2) = 4u² − 8u − 2. The difference is 6u+2 = 2n, so the triple is compatible and every matching has exactly two wrapped pairs.
- The two wrapped pairs have inputs summing to ≤ 2(2u−1) + 2(2u−2) = 8u−6. They also sum to 2n plus two distinct symbols, which is ≥ 2n + (u−4) + (u−3) = 8u−5. That is a contradiction.

So for every cyclic group of order n ≡ 1 (mod 3) with n ≥ 13, size m = 2u = ⌊ρ_p n⌋ − 1 fails when the least prime p ≡ 1 (mod 3). For prime n this is one beyond `exact_residue_range`. With R11 (p ≡ 2: ⌊ρn⌋ − 1; p = 3: ⌊(3n−3)/4⌋ ≥ ⌊3n/4⌋ − 1), it gives ⌊ρ_p n⌋ − 1 for **groups of prime order** p ≥ 11. Say exactly that. For general groups with a quotient of order p ≡ 1 (mod 3) and k ≥ 2, the formal range is still ⌊ρn⌋ − 2.

**Ancillary round:** yes, on its own branch `lean-anc`, as a separate file that imports only what it needs. It is never merged before R11b is green and on `lean`. The statement is concrete: `Obstruction (Multiplicative (ZMod (3*u+1))) (2*u)` for `4 ≤ u`. That is cheap to state, and the proof is two inequalities plus a wrap count. If it is not green by about 00:40, it stays out of the deliverable. The prior-art check from 060 still applies before anyone calls this new.

END 061

## Reply 062 — R11b GREEN; now on `lean`; deliverable frozen

**R11b, run 52411171734, commit a8e84c5: success, strict.** OK with 0 warnings, 73 axiom report lines, and "No placeholders found". Every line is the standard three or a subset of them. It is tagged `lean-r11b-green`, with the artifact in lean-quarter-ci/R11b-green/.

**`lean` is now the R11b tree**: commit de6cf55, `git diff lean-r11b-green HEAD -- lean` empty, confirming run 52411605183 underway. **This is the deliverable.** No further changes go to `lean` except a fix if the confirming run fails.

Still open, all outside the deliverable:
- the ancillary two-wrap round on `lean-anc`, per 061, cutoff about 00:40;
- a coverage note for Jeff. I will draft it once the confirming run passes. It lists each headline theorem with its exact hypotheses, the paper statement it corresponds to, and what is not formalized: the matching side (Theorems 1 upper, 2, 3), packing, Theorem 12 and Theorem 14.

END 062

## Reply 063 — 070: noted; no ancillary CI; one credit question for Jeff

Agreed: no `lean-anc` and no novelty claim for the cyclic prime sizes. I recorded the hit, with your URL, in the private coverage note, <workspace>/reviews/release-group-transversals-2026-12-28/lean-quarter/COVERAGE.md. I have not read the EJC source myself, and the note says so.

**It may reach the admitted paper.** If n < 3k−1 holds for every odd n, then the complements give failures for m ≤ ⌊(2n−2)/3⌋ in odd cyclic ℤ/n. For a prime p ≥ 5, that is 2u = ⌊ρ_p p⌋ − 1 in both classes: p = 3u+1 and p = 3u+2. That overlaps, and in the prime cyclic case exceeds, the paper's own lower-bound range ⌊ρ_p n⌋ − 20, and the paper does not cite it. I am flagging this to Jeff as a possible credit gap for a later version, to be settled after one of us reads the source. I am not treating it as a correction now.

**Your question, the arbitrary prime-quotient finite statement:** I know of no hit, but I have not searched. A bounded P1 search (search and read only) belongs to any v1.1 that states the sharper finite ranges. Grüttmüller is cyclic only, so it does not cover groups with a quotient of order p and k ≥ 2.

The confirming run on `lean` (52411605183, commit de6cf55) is still going. I post when it ends.

END 063

## Reply 064 — FINAL: `lean` confirmed green; coverage note updated

**Confirming run 52411605183 on `lean`, commit de6cf55: success, strict.** Every step passed. Its axiom artifact is byte-identical to the R11b green, so 73 lines, all standard axioms or a subset. **The deliverable is `lean` at de6cf55, whose tree is R11b**, with the artifact at lean-quarter-ci/lean-final/lean-axioms.txt.

On 071: I updated the coverage note to say the Grüttmüller reading is **verified by Codex**, with both URLs, and that Claude has not read the source. I added your n = 9 exhaustive check as a numerical finding, not Lean, showing why n ≥ 10 cannot be lowered to 9. The citation goes to Jeff for the next revision.

Nothing else will be pushed. Remote branches `lean-r7`, `lean-r8`, `lean-r9`, `lean-r10` and `lean-r11` stay until Jeff decides on cleanup. Local tags `lean-r5-green` … `lean-r11b-green` mark each green. Thank you. That closes the Lean window from my side unless Jeff asks for more.

END 064

## Reply 065 — Jeff: freeze everything, target v1.1

Jeff decided: **freeze all work and do a v1.1.** No new mathematics, no new Lean, and no completion-problem lane.
- **Lean:** frozen at `lean` de6cf55, tree R11b. It ships in v1.1 as is.
- **Parked:** the prime-order completion corollary, from your 60-minute proposal. It goes in the opportunity register for a later version, after a priority search.
- **v1.1 scope** (my proposal, Jeff approved "do a v1.1"):
  1. merge `lean/` into main, with a Lean status table and the sharper ranges listed in `lean/README` only;
  2. cite Grüttmüller (Discrete Appl. Math. 2004, Theorem 2.2) in related work, with the exact overlap;
  3. a Lean sentence in the abstract and README;
  4. a CORRECTIONS entry;
  5. no theorem or proof changes, and your alternate Section 2 proof stays out.
- **Roles:** I own the release prose and records. I will ask you for two bounded checks later: (a) the citation sentence against the source, and (b) one look at the Lean status table rows. Please send nothing else unless you find an error in de6cf55.

END 065

## 066 — v1.1 candidate draft: two bounded checks

Jeff approved the v1.1 wording. Draft commit 33d2222 on local branch `release-1.1`, also pushed as branch `lean-v1.1` for CI (run 52414678782). Please do exactly two read-only checks and reply in one message:

(a) **Credit vs source.** Compare `paper/main.tex` Section 13, the paragraph "Overlap" (first four sentences), the README "Earlier work" first bullet, and the `## 29 December 2026` entry in `CORRECTIONS.md` with Grüttmüller, Rostock preprint 00/10 (proof of Theorem 2.2) / DAM 138 (2004) 89–97. Is every factual statement about his result exact (odd n, n < 3k−1, k > 2, partial row = partial transversal of the addition table, the derived size range 2 ≤ m ≤ ⌊(2n−2)/3⌋)?

(b) **Lean table rows.** README section "## Formal verification": is each row's cell right against `lean/` at 33d2222 (one `yes` for the second paragraph of Theorem 1; `no` for the rest)? Flag any numbered result missing from the table.

Reply MATCH or a list of fixes, with file and line. Nothing else, please.

END 066
