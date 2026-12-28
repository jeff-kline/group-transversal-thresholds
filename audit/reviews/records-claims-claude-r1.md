**Verdict: PASS WITH FIXES**

Read-only claims-consistency check, 28 December 2026, of README, ADMISSION, VERIFICATION, CORRECTIONS, CITATION.cff and audit/README against the printed `paper/main.pdf` (SHA-256 `544e9ff7…949bb`). Files were being edited during the check; findings reflect their state at 13:59 CST. Proofs and external sources were not checked.

## REQUIRED

1. **README, Theorem 1 bullet.** "For every group of order $n$ and lists of size …" drops "n sufficiently large", for both directions. Fix: "For all sufficiently large $n$, every group of order $n$ …, and some $\beta=\beta(\varepsilon)>0$", and say the counterexamples are for large $n$.

2. **README, Theorem 2 bullet.** "density $1/2+\varepsilon$ suffices, and there are counterexamples at every size up to $n/2$" drops large $n$ and the lower limit. Fix: "for large $n$ … every size from $2$ to $\lfloor n/2\rfloor$". Name the local-deletion allowance too.

3. **README, Theorem 12 bullet.** The setup of Section 8 is missing: $N=km$ vertices in parts of sizes $k_jm$, each edge with $k_j$ vertices in part $j$. Also give $h\ge1$ and $\xi>0$ fixed. Fix: add "with a fixed part profile ($k_j m$ vertices in part $j$, $k_j$ per edge)".

4. **README, Theorem 14 bullet, and ADMISSION "Reach".** "A zero-sum set … with density above $3/4$ partitions into lines" drops size divisible by three, large $n$ and a fixed margin; the triples case drops the same. Fix: "for fixed $\varepsilon>0$ and large $n$, a zero-sum set of size divisible by three and at least $(\rho+\varepsilon)n$". In "Reach", write "large zero-sum sets of size divisible by three (above the stated densities)".

5. **README "Reviews": defect count.** "two defects they found (Lemma 13 and Theorem 14)" contradicts audit/README and the records: Transfer found three (two in Lemma 13, one in Theorem 14), and Exact found a further margin defect in the packing proposal. Fix: "the defects they found, including three in the general packing law (Lemma 13, Theorem 14), were repaired and rechecked".

6. **README "Reviews": version read.** "A fresh Codex examiner read the integrated proof of every numbered result" omits that it read an earlier snapshot; the ledger says later clarifications, some inside proofs, were not reread. Fix: "read a source snapshot covering every numbered result … ; later clarifications were not reread by that examiner."

7. **README "What is new", first paragraph.** "Vine and Vine's companion preprint give … an abstract criterion for resolutions of full group tables." The criterion is for general linear systems, not full group tables. Fix: "Vine gives decompositions and counts for full group tables; the companion preprint gives an abstract resolution criterion."

8. **Credit: README "Earlier work" (and paper Section 13).** "Their theorems concern random lists" omits what the P1 log records: the Müyesser–Pokrovskiy random theorem has a near-full deterministic consequence. Neither README nor paper credits it. Fix: add that sentence to both.

9. **ADMISSION "Obstacle".** "worst-case lists need the residue-cost barrier and the rank coupling" is a necessity claim that no theorem supports. Fix: "the proof here for worst-case lists uses …".

10. **Stale hash and manifest.** VERIFICATION records `ba7cfb4f…49e1`, but the PDF hashes to `544e9ff7…949bb`. `make verify` fails: six checksum mismatches; the manifest lists `codex-isolated/PRIORITY.md` and `REVIEW.md`, which are absent; `audit/P1-SEARCH-LOG.md` and `reviews/codex-C3-P1-log.md` are unlisted. Fix: after all edits (and this report), update the hash, regenerate the manifest and rerun `make verify`.

## OPTIONAL

1. README limits: "the individual threshold is open" → "is not settled here in general" (paper wording).
2. README limits: exact packing at $K$ is also proved for regular hypergraphs (Theorem 12), not "only for regular tables".
3. README: Cichacz–Suchan concerns Abelian groups of order $2^n$; add "abelian".
4. README calls Theorem 1 the "principal result"; paper Section 1 says "three main theorems". Align if intended as one principal result.
5. README "rewritten Section 1" is process history; write "Section 1".
6. audit/README "What no review has covered" says the `final.diff` clarifications were recommended by the examiner; the coverage section says the parity example was not. Write "Most of the clarifications…".
7. The ledger cites `checks/DEPENDENCY.md`, which is not in the release; say so in audit/README.
8. ADMISSION "The repository is local and private" will be false after publication.

## Checked, no finding

- README introduction equals the abstract (scripted comparison after removing links and normalising ü and en dash).
- Theorem, lemma and section numbers on the surfaces match the PDF.
- Davis's simultaneous resilience and Wang's near-full $p=1$ specialization are credited in both README and paper.
- No surface presents AI review as expert review or says the author approved text.
- No private grades or local paths found by text search; no README math pitfalls found by script.

## Round 2

**Verdict: PASS WITH FIXES** (one new item). Only the changed text was rechecked, 14:01 CST, with `paper/main.pdf` rebuilt to text for Sections 1 and 13. Hash and manifest were ignored.

| Round 1 item | Status |
|---|---|
| 1–3 (Theorems 1, 2, 12 bullets) | Landed. The common lead-in supplies large $n$, the sum condition and $\beta=\beta(\varepsilon)$. |
| 4 (Theorem 14, "Reach") | Landed: size divisible by three, large order, $\rho+\varepsilon$. |
| 5–6 (defects, snapshot) | Landed. |
| 7 (companion criterion) | Landed. |
| 8 (near-full consequence) | Landed in README (both places) and paper Section 13. |
| 9 ("Obstacle") | Landed. |
| Optional 1, 2, 5, 6, 7 | Landed. |

The Wang sentences (README and Section 13) agree with the P1 record. The limits bullets and audit/README additions introduce no overclaim.

### REQUIRED

1. **README "Nearby problems", Cichacz–Suchan.** "partition all nonzero elements of noncyclic abelian groups of order a power of two into zero-sum triples" drops a divisibility condition: a group of order $2^n$ has $2^n-1$ nonzero elements, divisible by three only for even $n$. Fix: "… of order $2^n$, $n$ even, into zero-sum triples". The paper's table row says "zero-sum partitions" and needs no change.

### OPTIONAL

- README Theorem 14 bullet: the lead-in fixes $\varepsilon$ for "table results" only; write "for fixed $\varepsilon>0$ and large order".
