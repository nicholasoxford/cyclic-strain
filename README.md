# Cyclic compatibility and the strain cost of five- and sevenfold defects

[Nicholas Oxford](https://orcid.org/0009-0002-1234-468X) · [Version 1.0.0](https://github.com/nicholasoxford/cyclic-strain/releases/tag/v1.0.0) · 30 December 2026

[Hexagon preprint](https://hexagonmath.org/abs/2612.12489v1) · [Read the ten-page paper](paper/cyclic-strain.pdf) · [Editable LaTeX](paper/cyclic-strain.tex) · [Proof and dependency map](AUDIT.md) · [Reference replay](evidence/replay.txt) · [Archive and DOI](https://doi.org/10.5281/zenodo.25800343)

A finite triangular mesh can accommodate degree-five and degree-seven vertices with full angle, but changing how their triangles meet changes the cost. The paper gives explicit lower bounds even for arbitrarily clustered marked vertices, a relaxed example, and a family of periodic flat tori that bounds the cost from above. Read the definition of the energy before comparing constants. Each used triangle is counted once, so a side shared by two used triangles contributes twice.

For equal positive numbers of marked fives and sevens, divide the strain on all used triangles by the number of marked fives. The infima in Proposition 4 satisfy the following bounds.

| Mesh functional | Lower bound | Strict upper bound | Side restriction on used triangles |
|---|---:|---:|---|
| H, sum of squared extensions | 0.12613663 | 0.136493 | None |
| Q, sum of squared changes in squared length | 0.49396181 | 0.551896 | None |
| Q on the stated interval | 0.49966480 | 0.551896 | [0.83, 1.24] |
| B, Q with a shear correction | 0.03659494 | 0.040663 | [0.83, 1.24] |

The marked vertices have total angle 2π. Corollary 5 treats convex polyhedra with a curvature correction. The third coefficient for the Coulomb minimum on a sphere remains outside the scope of this result.

## Additional verification

The [original release](https://github.com/nicholasoxford/cyclic-strain/tree/v1.0.0) passed the [Linux Lean and interval replay](https://github.com/nicholasoxford/cyclic-strain/actions/runs/52795111539). The Mac and Linux runs checked 6,310,228 interval boxes, 23 Lean axiom reports and six negative controls.

The main branch adds a [separate audit](audit/README.md) with a [Linux replay](https://github.com/nicholasoxford/cyclic-strain/actions/runs/52798324690). Lean checks all four lower endpoints with the per-pair normalization and the upper-example arithmetic. NanoDa and con-ron accepted the dependencies of the 23 original results. The archived paper, eight Lean modules, certificates and interval code remain unchanged. The audit documents the hypotheses still supplied by the paper and the separate numerical verifier.

## Reproduce the proofs

The two components of the computer-assisted proof are Lean 4.35.0 with pinned Mathlib, and Python with Arb through python-flint. The reference run used Python 3.12.16. A solver and the original search are unnecessary. Begin in the unpacked directory.

```sh
python3 -m venv .venv
. .venv/bin/activate
python3 -m pip install -r checks/requirements.txt
bash verify.sh finite
```

The short check covers the integers, the relaxation and the torus. It skips the continuous subdivisions and Lean. Run the full interval check separately with `bash verify.sh interval`. Run `python3 tests/negative.py` to test rejection of corrupted certificates.

For Lean, install [elan](https://lean-lang.org/install/) and Git. With network access, prepare the locked toolchain and library cache once.

```sh
cd lean
MATHLIB_NO_CACHE_ON_UPDATE=1 lake update
lake exe cache get $(awk '/^import Mathlib\./ {print $2}' *.lean | sort -u)
cd ..
bash verify.sh
```

An alternative for an existing Mathlib checkout is to set `MATHLIB_PACKAGES` to an absolute Lake packages directory containing `mathlib` and its compiled sibling dependencies. The script checks the Mathlib Git revision. The reference replay used this option with a clean copy of the project and a fresh python-flint wheel. It did not build Mathlib from source. With dependencies available, replay makes no network requests.

```sh
MATHLIB_PACKAGES=/absolute/path/to/.lake/packages bash verify.sh
```

The script rebuilds these Lean files serially in a fresh directory with one Lean worker. It ignores ambient Lean import paths, rejects unexpected axiom reports, and deletes the temporary build on exit. The default command runs the whole proof. Use `bash verify.sh lean` to repeat the formal component alone with Python 3 but without python-flint. The complete run takes several minutes on the reference machine. Avoid optimized Python flags that disable assertions.

## Rebuild the manuscript

[Download the complete TeX source with all three figures](https://github.com/nicholasoxford/cyclic-strain/releases/download/v1.0.0/cyclic-strain-tex-1.0.0.zip) or use the [Zenodo mirror](https://zenodo.org/records/25800343/files/cyclic-strain-tex-1.0.0.zip?download=1). Run pdfLaTeX three times on main.tex after extracting the ZIP. Hexagon's public source download contains only the text files. The full ZIP contains the PDF figures needed for compilation. All five inputs match the [Hexagon source manifest](https://hexagonmath.org/api/v1/works/2612.12489v1/source).

The figure PDFs are included. Run `bash paper/build.sh` with pdfLaTeX and the NewTX fonts. To regenerate the vector figures first, install `paper/requirements.txt` and run `python3 paper/figures.py`. The drawings are explanatory. Coordinates for the torus bounds are exact decimal rationals in the text and proof files. The embedded Bitstream Vera font subsets carry the [font notice](paper/bitstream-vera-license.txt).

Check the extracted files before rebuilding with `shasum -a 256 -c SHA256SUMS` or `sha256sum -c SHA256SUMS`. A differing TeX installation can change PDF bytes.

## Review status and credit

Nicholas Oxford directed the project. OpenAI's ChatGPT and Codex made substantive contributions to the mathematical arguments, verification code, manuscript and checks. Anthropic's Claude Opus suggested the initial opposite-corner transfer in an exploratory discussion. No model output is used as an axiom. Independent human review is pending. The preprint makes no priority claim.

Section 9 and the bibliography credit the geometric and spherical-energy literature, including O'Keeffe, Goel, Lee, Wen and Zhou. Those asymptotic results are background. The four finite inequalities require no conjecture on crystallization or grain boundaries. The earlier Thomson package and this supplement are separate works.

## Citation and reuse

Nicholas Oxford (2026). *Cyclic compatibility and the strain cost of five- and sevenfold defects*. [Hexagon 2612.12489v1](https://hexagonmath.org/abs/2612.12489v1). Verification software and accompanying preprint, version 1.0.0. [Zenodo, doi:10.5281/zenodo.25800343](https://doi.org/10.5281/zenodo.25800343). See [CITATION.cff](CITATION.cff).

Copyright 2026 Nicholas Oxford. The code and certificates are distributed under [Apache 2.0](LICENSE). The manuscript, LaTeX source and original figures are distributed under [CC BY 4.0](paper/LICENSE.md). Third-party fonts retain their licenses.
