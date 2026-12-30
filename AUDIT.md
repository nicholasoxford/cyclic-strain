# Proof map and review notes

## What is being certified

The normalizations in Sections 1 and 3 are part of every claim. The lower bounds are statements about finite, closed, simplicial surfaces with Euclidean faces. Each marked vertex in Theorem 1 has full angle. No other local angle assumption is needed. The strict upper bounds are attained as inequalities by specific examples. Equality or optimality of a table is unproved.

| Paper step | Checked in Lean | Complementary evidence and remaining mathematical argument |
|---|---|---|
| Proposition 2 | Cyclic.oddObstruction and Cyclic.strictMargins | Group the corners and pair reflected copies as in Section 2. The function relaxation in checks/verify.py evaluates the sines and costs with Arb. |
| Lemma 3, integer part | Cyclic.Valid, Cyclic.Valid.face, Cyclic.Valid.five, Cyclic.Valid.seven and the four Valid proofs in Tables.lean | A second implementation in Python uses tuples instead of ternary ranks. The text identifies the words with actual consecutive neighbours. |
| Lemma 3, continuous part | Cyclic.secant and Cyclic.box | Sections 5–6 derive the angle derivatives and diagonal bounds. Python with Arb evaluates the boxes. Lean assumes the derivative hypotheses in the box theorem. |
| Summing the inequalities | Cyclic.signed_flip, Cyclic.cancel, Cyclic.budget, Cyclic.assemble and Cyclic.flat | Section 4 constructs the three incidence identities on a mesh. Cyclic.Local is supplied by Lemma 3, including zero energy at unused faces. |
| Theorem 1 | Cyclic.deletion, Cyclic.springAll and Cyclic.universalAll | Each input Reduction supplies the incidence and local conditions for every residual marking below the deletion thresholds. See below. |
| Interval rows | Cyclic.lengthsBound and Cyclic.shearBound | The application to the particular functions of the side lengths is the interval proof. |
| Proposition 4 | Cyclic.Torus.spring_eq and the three Upper theorems in Torus.lean | Section 7 gives the periodic construction and edge counts. The independent script checks/torus.py enumerates its faces, links and lengths. |
| Corollary 5 and weighted version | Cyclic.assemble includes the signed curvature term | Convexity, Euler's identity, tensor interpretation and the level-set argument are in the manuscript. |

## Reading the Lean hypotheses

Start at [Results.lean](lean/Results.lean), then [Assembly.lean](lean/Assembly.lean). These are ordinary implications. Their hypotheses are visible and are not new Lean axioms.

* A Patch records face and link indices, the side coordinate and the angular deviation at each face position. The field named s carries the active coordinate x. It stores lengths for spring and squared lengths in the other three rows. The field dev stores the actual angle minus π/3.
* Incidence.corners is equality of sums for **every** integer function of the central label and the reversal class of its four-neighbour window. Read one window for each incident face. Changing the orientation of a triangle reverses the word and preserves its class.
* Incidence.pairs is equality of sums for **every** real function of a side descriptor and its coordinate when the two opposite labels exchange places. Pairing the two half-edges gives this identity, including for unused faces. The endpoint labels are sorted.
* Incidence.totals is the sum of angular deviations against any weight vanishing on the unmarked label. The defect inputs are class totals. Full angle gives zero in each class.
* Local is the face inequality scaled by 10^10. The functions poly and weight use integers in units of 10^(-8), so the multiplier in Local is 100. The normalized energies are 2H/5, Q/10, Q/10 and B. Zero is used on unmarked faces even when their neighbours are marked.
* For Reduction, take the original set of marks and set the payment and threshold functions to their two degree-dependent values. Intersect each original triangle with the vertex set. On a residual subset A below the threshold on every used face, relabel all erased vertices zero. Take j and k to be the two residual counts. This gives the payment identity, Incidence and Local. A face removed at one stage cannot be used by a later subset. Nonnegativity and the threshold comparisons are separate explicit hypotheses.

The program never assumes that a numerical witness is optimal or that a spherical particle configuration has any particular valences. The Lean declarations do not construct a triangulation from arbitrary Patch data. A full end-to-end geometric formalization would need the mesh-to-incidence construction and a trusted proof of the pointwise analytic estimates for the concrete face functions.

## Exact encoding of the data

| Filename under checks/data | Row | Allowed local region |
|---|---|---|
| spring.json | H | H ≤ 0.073p + 0.054m |
| universal.json | Q | Q ≤ 0.284p + 0.211m |
| lengths.json | Q on the interval | All sides in [0.83, 1.24] |
| shear.json | B | All sides in [0.83, 1.24] |

Here p counts marked fives and m counts marked sevens on one face. The first two conditions disappear after deletion. The last two are retained. Arrays below are indexed from zero, with the end of a range excluded.

* Labels in numeric order are minus, unmarked, plus. They are digits 0, 1, 2. Sort the three pairs of own and opposite digits, concatenate the pairs and read the resulting six-character key in prices. Its value is r. Each file contains 165 keys.
* Index the 18 side types by a sorted endpoint pair with repetitions, then a sorted opposite pair without repetitions, both in lexicographic order. Equal opposite labels give zero transfer. Otherwise use the sign of the opposite label on the other face minus the label on the current face.
* In law, positions 0 and 1 are the positive weight magnitudes W₊ and W₋. The slices [2,20) and [20,38) are the coefficients t and u in Section 3.
* In potentials, the first two entries are the five and seven caps. Slice [2,92) gives 45 payments for central minus then 45 for central plus. Sort the lexicographically smaller of each four-letter word and its reversal, eliminating duplicates. Slice [92,110) is z in the same side order. The z transfer can be nonzero on unused faces.

The Python verifier reads these integers directly. The translator checks/emit.py compares the Lean source with a deterministic fresh encoding. It never edits on the normal verification path. Lean computes its own ranks, checks 729 faces and 2,430 links for each table and uses blocks of 27 cases to limit reduction memory. All finite decisions use kernel reduction. The full proof uses neither native evaluation axioms nor a custom axiom.

## Continuous proof and trust

The verifier works at 128-bit ball precision with one FLINT thread. It uses exact integers for box coordinates and pruning. For H and Q the grid is x = 1 + i/2^19 with -2^19 ≤ i ≤ 2^19. A box is discarded only if its exact squared distance from the centre exceeds its face threshold. For the interval rows the endpoints are the squared lengths 6889/10000 and 15376/10000. The side polynomial is evaluated at x in the active coordinate.

At every non-discarded leaf all eight gaps have lower enclosures strictly greater than the upper enclosure for the interpolation error. An inconclusive comparison forces subdivision. Reaching grid width one without a proof raises an exception. The count includes internal nodes and pruned boxes. Different versions can give different counts.

This part depends on the correctness of the analytic derivation, the program, Python, python-flint and FLINT/Arb. It is outside the Lean kernel. The independent integer implementation and torus enumeration are cross-checks, with no replacement for the mathematical argument on the geometry. No floating-point optimizer is in the trusted path. Both Python verifiers reject disabled assertions.

The reference transcript is [evidence/replay.txt](evidence/replay.txt). It is a local computational check. Independent human review remains pending.

## Adversarial checks

Run `python3 tests/negative.py` with the interval dependency installed. It creates temporary copies of the proof inputs and requires rejection of six bad cases. It tests disabled assertions, a seven-cycle cap lowered to one below the true maximum, divergence between the JSON and the Lean literals, a grossly excessive face price, a prohibited transfer at two unmarked endpoints, and a zeroed continuous face price. The last change makes the integer inequality easier. The interval traversal must still reject it. The [control transcript](evidence/negative.txt) records the reference run.

## Reading the background literature

The literature statements in Section 9 refer to specific versions. They are contextual citations. A reference appearing here does not imply that its proofs or formalization have been audited.

* [O'Keeffe, Section 4.4 and Proposition 10.1](https://doi.org/10.5281/zenodo.25546552) defines a once-counted edge strain and relates limiting strain and defect measures. His geometric setting must be checked separately before applying any comparison to the chordal hull.
* [Goel, version 4, Section 7](https://github.com/david44hello/paper_spherical-crystallization/blob/c94436b31c1f13257df990eb71c5724a42f7d74e/paper/spherical_crystallization_v4.tex#L713-L730) distinguishes tolerance failure from degree counts. The [earlier Oxford note](https://hexagonmath.org/2612.10339v1) is cited for the Coulomb tolerance and order result.
* [Wen, S00](https://github.com/LUOLINGc325/EDGE-Public/blob/31ec557648be74e08b66dc5161cf6b9b536c6875/papers/spherical-energy-and-magnetic-vortices/S00/paper.md#L90-L104) specifies the Gaussian input for the curvature order and names the extra short-range input for the Coulomb limit. [D1](https://github.com/LUOLINGc325/EDGE-Public/blob/31ec557648be74e08b66dc5161cf6b9b536c6875/papers/spherical-energy-and-magnetic-vortices/D1/paper.md) treats strain and defects, [D2](https://github.com/LUOLINGc325/EDGE-Public/blob/31ec557648be74e08b66dc5161cf6b9b536c6875/papers/spherical-energy-and-magnetic-vortices/D2/paper.md) discusses the limiting interface functional, and [D3](https://github.com/LUOLINGc325/EDGE-Public/blob/31ec557648be74e08b66dc5161cf6b9b536c6875/papers/spherical-energy-and-magnetic-vortices/D3/paper.md) treats its small-angle regime.
* [Zhou, Theorems 1.1 and 1.4](https://doi.org/10.5281/zenodo.25728251) gives order estimates and a count of non-six cells. The definition of the counted set matters. A bound for all non-six cells need not give a lower bound for the degree-five and degree-seven counts in Corollary 5.
* [Brauchart, Hardin and Saff, Conjecture 5](https://arxiv.org/pdf/1202.4037#page=14) states the critical-exponent expansion. The comparison concerns its bounded remainder in dimension two. The finite strain estimates do not depend on this comparison.
