# Cold checks on the two claims

At this point my only input in the advance directory is quasi-question.md. No answer, proof, supporting estimates or code inspected. I treat the big-O in the pair count as having a fixed constant and n as sufficiently large for that constant.

## Fractional weights

I expect the quasirandom assertion to hold. My independent test is the support function inequality

    sum_v w_v <= (C/n) sum_{residual triples} (w_x+w_y+w_z)_+

for every real w. This is necessary and sufficient by separation of the incidence image of a box. Assume positive total, shift by constants summing to zero across parts so the part means coincide, and normalize the sum over parts of mean absolute weight to 1. For independent uniform X,Y,Z, conditioning on one coordinate gives E|w_X+w_Y+w_Z| >= E|w_X+2a| where a is the common mean. Also E|w_X+w_Y+w_Z| >= 3a. Thus the positive part has expectation bounded below by a constant. Mixing for boxes alone cannot be quoted for arbitrary duals without controlling concentration. My splitting test is as follows.

* If a tiny fixed share of L1 mass lies above a large absolute cutoff K in magnitude, truncate those weights to zero. The error for product measure is tiny, and for actual triples divided by n² it is at most that share by the upper degree bound. Bounded rounding, then box mixing and deletion control should finish.
* If the tail is large but negative, that argument has a gap. Instead replace only negative tails by zero, while controlling the spurious positive contributions on their incident triples. Direct control works by splitting on the positive tail. If positives above K carry significant mass, each such vertex has at least epsilon n residual triples with both partners of magnitude at most K/4 by Latin injectivity and K large. Otherwise discard positives above K for a lower bound, clip negatives at -2K (no change of positive part), and compare this bounded statistic by mixing. On product measure the losses from discarding positives are small. This gives a complete route without any lower-bound assumption on the density of cut boxes.

## Exchange tests

Removing initial triples leaves two equal-sized lists in each part, with opposite coverage owed. In abelianization the net initial sum is zero so the requested sum condition is necessary. Large D removes this obstruction. I have no independent proof of the full exchange claim. Here are my attempts to break it.

* A naive one-step transfer of (x,y) via shared b needs B and two translates of C to intersect. Three sets of density just above half can have empty intersection, even with a fixed difference of order two. A long forced walk with one random seed has similarly uncontrolled intersections. One needs fresh variables or uniform large-set connections, including for adversarial prescribed differences.
* In xyz=1, c=(xb)^(-1), d=(yb)^(-1) implies c^(-1)d=xy^(-1). Reversing order may quietly conjugate a noncentral element. Test the product order, orientations on cycling the parts and all partial products for identity. Repeated ratios and inverse consecutive ratios allow forced repeated vertices even if initial cells are disjoint.
* Test a single central difference in a perfect group, as well as elements with small conjugacy classes. Counting a bounded number of commutator representations need not yield well-spread choices. In the ordinary case include elementary abelian 2-groups where words with doubled letters collapse.
* Every auxiliary edge wholly away from the initial support requires two effective free group variables. A triple whose vertices all move but are determined by one random translate fails the n^(-2) test. Every added triple touching two initial vertices is deterministic conditional on those vertices and must have very small probability. A proof by conditioning must bound the cost globally or sequentially, avoiding a constant loss raised to the number of pairs. Check deletions by degree for anchored edges and total size for free edges.
* Distinctness inside each matching is insufficient if the two matchings can repeat a triple. Conversely a collision between the two sides may be compulsory at vertices. Check the exact signed boundary, simplicity on each side, and no common triple after gluing.

No contradiction obtained yet. No network, external computation or further file reads used.
