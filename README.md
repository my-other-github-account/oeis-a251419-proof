# Exact domination numbers for triangular grids (OEIS A251419)

On the triangular grid with **n vertices on each side**, the fewest centers that dominate the board are **⌊(n²+7n−23)/14⌋ for every n ≥ 14**. A center covers its own vertex and its neighbors; centers may be placed anywhere on the board. The first thirteen minima are 1, 1, 2, 3, 3, 5, 6, 7, 9, 10, 13, 15, 17. At n=13 the formula would give 16, so the threshold matters. The proof also establishes the conjectured generating function, with zero constant coefficient.

[Final Lean declarations](src/WagonTheorem.lean) · [board, adjacency and quotient](src/WagonTriangle.lean) · [independent statement check](verification/BoardAudit.lean) · [cold verification receipt](verification/cold-receipt.json).

## Argument

For the upper bound, give explicit placements in each of the seven residue classes. A translation by seven preserves the local coverage tests away from the corners and gives an exact count. For the lower bound, if a dominating set has k centers, the excess of its seven coverage slots per center over the board size counts slots lost at the boundary and multiple coverage in the interior. The proof retains disjoint charges along the three sides of the **same** board. Adjacent sides must agree at their shared corner. Column masks record placements along a side; finite inequalities certify the initial, periodic and tapered parts of every admissible path. Combining the three charges gives the lower bound for n ≥ 22. For smaller boards, integer covering inequalities certify the minimum. The series identity follows by taking differences seven terms apart and checking the initial coefficients. No external optimizer is a proof premise.

## Reproduce

Requires Linux with cgroup v2 and user systemd, git, Python 3 and [elan](https://github.com/leanprover/elan). Prepare public dependencies once; this may require substantial free disk space. From a clone of this repository:

```sh
git clone https://github.com/google-deepmind/formal-conjectures.git ../a251419-fc
git -C ../a251419-fc checkout --detach 9097e2f90e66d2f6244209cb1c07f7120d17ec53
(cd ../a251419-fc && lake exe cache get)
```

With the checkout prepared, run:

```sh
sha256sum -c SHA256SUMS
systemd-run --user --scope -p MemoryMax=6G -p MemorySwapMax=0 -p CPUQuota=200%   env A251419_FC="$(cd ../a251419-fc && pwd)" python3 replay.py baseline.json "$PWD/build-cold"
```

The runner uses a *new* output directory, checks pins, source hashes, import order and absence of shadowing, builds the proof from source serially and checks the final axiom reports. It does not use prebuilt proof objects. `src/` contains the exact same sources as `baseline.tar.xz`, in browsable form. Verify `sha256sum -c SHA256SUMS` first. The optional `--target WagonUpper` is just a smoke test, not a proof replay.

## What was verified

An independent verification run freshly elaborated **798/798 proof modules** (2,492,660 raw source bytes) using warm public dependencies. Wall time 15,860.90 s; cgroup peak 4,558,512,128 B; 6 GiB maximum, no swap, quota of two CPUs, exit 0, zero OOM events. All four final declarations depend only on `propext`, `Classical.choice`, and `Quot.sound`. Compiler: Lean 4.33.1, commit `819816b2e0a3bf405af45ae5c7af2491d8f5bee6`; Mathlib `0df444a360eaa60ab8c11dca51a86af692955474`. See the [axiom output](verification/cold-root.log), [per-module source and object hashes](verification/cold-sources-objects.json), [resource counters](verification/final.txt) and [independent graph and series check](verification/BoardAudit.lean). The portable replay script differs from the historical runner only in deployment details and extra integrity checks. This is **not** an official Left to Solve checker result or a claim of points.

## Attribution and scope

Problem: Stan Wagon, [Graph Theory Problems from Hexagonal and Traditional Chess](https://doi.org/10.4169/college.math.j.45.4.278) (2014). [OEIS A251419](https://oeis.org/A251419), entry by N. J. A. Sloane, records Wagon’s formula, values including contributions by Andy Huchala and Eric W. Weisstein, and Andy Huchala’s rational generating function. OEIS entry text is [CC BY-SA 4.0](https://oeis.org/wiki/The_OEIS_End-User_License_Agreement); the board description here is restated. See also [Gutiérrez & Neira](https://arxiv.org/abs/2605.30655) for earlier upper bounds and [Huchala’s finite covering model](https://github.com/Ahuchala/OEIS/tree/master/A251419). Their code and papers are not redistributed here.

This proof, formalization, certificates and independent computational review were developed in David’s Hermes research project using GPT-6.2-Astra. External Mathlib and Lean code is fetched from its own repositories, not relicensed here. The documented search on 2026-11-28 UTC found no prior complete proof in the sources inspected; that is not a claim about unpublished or unindexed work. The later [Left to Solve registration by Sudharsan Rajendiran](https://github.com/lefttosolve2/open-math-agents/pull/50183) is a statement, not this proof.
