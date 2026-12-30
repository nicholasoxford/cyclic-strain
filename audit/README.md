# Checking the per-pair constants

This follow-up audit uses the eight original Lean modules from [v1.0.0](https://github.com/nicholasoxford/cyclic-strain/tree/v1.0.0/lean). The archive at [Zenodo](https://doi.org/10.5281/zenodo.25800343) preserves the release as published. The proof objects generated from the release and the new client have separate checks.

## Reading the endpoint statements

[Endpoints.lean](Endpoints.lean) is a client of the published theorems. Let M be the marks and let a Boolean label distinguish the fives from the sevens. The file proves the two-class payment identity on each remaining subset. It uses equal counts n > 0 for the final division only.

| Lean declaration in EndpointAudit | Lower bound per marked pair | Required geometric and analytic input |
|---|---:|---|
| spring | 0.12613663 | Nonnegative H and Residual at thresholds 0.073 and 0.054, with local scale 2/5 |
| square | 0.49396181 | Nonnegative Q and Residual at thresholds 0.284 and 0.211, with local scale 1/10 |
| intervalSquare | 0.49966480 | Balanced patch with flat incidence and the interval Q inequality, scaled by 1/10 |
| intervalShear | 0.03659494 | Balanced patch with flat incidence and the interval B inequality, unscaled |

Residual asks for a patch for each subset A of marks for which every used face is below its deletion threshold. Its vertex counts are computed from A. The incidence and local estimates on each patch are hypotheses. For the interval rows the energy is taken to vanish on unused faces. The fifth check, torusNumbers, verifies the three strict numerical upper bounds and the two length windows. It does not construct the periodic triangulation.

The [proof map](../AUDIT.md) describes the mathematical arguments and Arb computations required to apply these statements. The cost counts a shared side twice when both faces are used. None of the constants measures spherical Coulomb energy.

## Replaying the audit

Prepare the dependencies in the [project instructions](../README.md). From the main branch, run the ordinary Lean replay to include the [five additional axiom checks](evidence/endpoints.txt).

```sh
bash verify.sh lean
```

For an additional check, use Python 3.11 or later, leanexport, con-ron and nanoda_bin from the Lean 4.35.0 toolchain. The command below runs the two checkers sequentially on one export of the dependencies of the 23 original declarations named in [Audit.lean](../lean/Audit.lean).

```sh
CYCLIC_EXTERNAL=1 bash verify.sh lean
```

The [reference export](evidence/secondary.txt) used lean4export 3.1.0 and occupied 100,444,087 bytes. The [con-ron log](evidence/con-ron.txt) reports acceptance of 20,306 declarations in verified mode. The [NanoDa transcript](evidence/nanoda.txt) reports 21,657 declarations and prints every requested theorem statement. The counts are specific to each tool. Both consumed the same export. The [NanoDa configuration](nanoda-config.json) makes any unlisted axiom a hard error.

These are additional software checks of the original formalized arguments. Neither checker ran the Arb verifier. The five follow-up statements were checked with Lean. Independent human review of the complete proof remains welcome.
