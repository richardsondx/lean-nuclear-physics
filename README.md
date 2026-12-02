# lean-nuclear-physics

[![Lean](https://github.com/richardsondx/lean-nuclear-physics/actions/workflows/lean.yml/badge.svg)](https://github.com/richardsondx/lean-nuclear-physics/actions/workflows/lean.yml)
[![Lean 4](https://img.shields.io/badge/Lean-v4.36.0-blue)](https://github.com/leanprover/lean4/releases/tag/v4.36.0)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)


Nuclear physics in Lean. The library builds the recorded problem-level layer of nuclear physics: the semi-empirical mass formula is recorded as a sum of five recorded term values, the nuclear mass is recorded as Z * mp + N * mn - B, the asymmetry term is recorded as aA * (N - Z)^2 / A, and the Coulomb term is recorded as aC * Z^2 / r. It proves the mass formula sum algebra, the pairing sign case, the mass defect fact, binding per nucleon positivity, asymmetry term nonnegativity and its zero at N = Z, Coulomb term positivity, and the fission gain fact. It states the nuclear structure class, the drip line class, and the neutrinoless double beta decay class as recorded schema forms with named parameters. No structure, drip line, or decay result of that layer is proved. Lean checks every theorem.

## Part of Physics in Lean

This project is part of [Physics in Lean](https://github.com/richardsondx/physics-in-lean). Physics in Lean builds the Lean libraries that physics needs. Lean checks every definition in the program.

## Where it sits

| **UPSTREAM** · [Mathlib](https://github.com/leanprover-community/mathlib4) ↑ |
| --- |
| Mathlib gives the base: manifolds, analysis, and algebra. This project builds on that base. |
| **THIS PROJECT** |
| A Tier 1 pilot. It builds on Mathlib v4.36.0. It states its problems at the level of the recorded problem-level class: mass formula algebra, the mass defect fact, the asymmetry and Coulomb terms, and the fission gain fact, with the structure layer as recorded schema forms. Physlib holds zero files on nuclear physics. This pilot builds the missing problem-level layer only, which Physlib does not hold. |
| **ADJACENT** · [Physlib](https://github.com/leanprover-community/physlib) → · [CSLib](https://github.com/leanprover/cslib) → |
| Physlib is the community physics library in Lean. CSLib is the community computer science library in Lean. This project is separate from both. Physlib holds zero files on nuclear physics, binding energy, the semi-empirical mass formula, Weizsaecker, Bethe, fission, the drip line, and superheavy nuclei. |

## Status

Pilot done. Tier 1, 2 Dec 2026, independent checker verdict v01.

Audit, 2 Dec 2026: nuclear 0 files in Physlib, 0 in Mathlib. Binding energy 0 and 0. Semiempirical 0 and 0. Weizsacker 0 and 0. Bethe 0 and 0. Fission 0 and 0. Drip line 0 and 0. Superheavy 0 and 0. No Physlib or Mathlib file holds a nucleus, a mass formula, or a drip line.

## What Lean has checked

Nine named theorems, all inside the axiom allowlist. Each one depends on exactly these axioms: propext, Classical.choice, Quot.sound.

- `semf_add_vol` in [lean/NuclearPhysics.lean](lean/NuclearPhysics.lean): a volume term increase raises the recorded binding by the same amount.
- `semf_surface_mono` in [lean/NuclearPhysics.lean](lean/NuclearPhysics.lean): the binding at the larger surface value is at most the binding at the smaller one. The order fact s1 ≤ s2 is a hypothesis of the theorem.
- `semf_pair_pos` in [lean/NuclearPhysics.lean](lean/NuclearPhysics.lean): a positive pairing term raises the recorded binding above the unpaired sum. The positivity of pair is a hypothesis of the theorem.
- `mass_defect` in [lean/NuclearPhysics.lean](lean/NuclearPhysics.lean): positive binding makes the recorded nuclear mass smaller than the free nucleon sum. The positivity of B is a hypothesis of the theorem.
- `bindingPerNucleon_pos` in [lean/NuclearPhysics.lean](lean/NuclearPhysics.lean): binding per nucleon is positive when the binding and the mass number are positive. Both positivity facts are hypotheses of the theorem.
- `asymTerm_nonneg` in [lean/NuclearPhysics.lean](lean/NuclearPhysics.lean): the asymmetry term is nonnegative. The nonnegativity of aA and the positivity of A are hypotheses of the theorem.
- `asymTerm_eq_zero_at_equal` in [lean/NuclearPhysics.lean](lean/NuclearPhysics.lean): the asymmetry term vanishes at N = Z.
- `coulombTerm_pos` in [lean/NuclearPhysics.lean](lean/NuclearPhysics.lean): the Coulomb term is positive. The positivity of aC, the nonvanishing of Z, and the positivity of r are hypotheses of the theorem.
- `fission_gain` in [lean/NuclearPhysics.lean](lean/NuclearPhysics.lean): if the fragment binding per nucleon exceeds the parent value, the total fragment binding exceeds the parent binding. The order fact b1 < b2 and the positivity of A are hypotheses of the theorem.

Three statements sit in the same file, stated and not proved:

- `NuclearStructureStatement`: a recorded schema form of the nuclear structure class. `NuclearStructure` is a parameter that marks a mass number as one whose structure a structure theory assigns. The schema says such a mass number exists and is positive.
- `DripLineStatement`: a recorded schema form of the drip line class, Commons PC-000201 and PC-000207 area. `DripLine` is a parameter that marks a pair (Z, N) as the last bound isotope of its chain. The schema says a drip line pair with positive counts exists.
- `DoubleBetaStatement`: a recorded schema form of the neutrinoless double beta decay class, Commons PC-000157. `DoubleBeta` is a parameter that marks a half-life value as one a decay search assigns. The schema says a positive half-life value exists in the recorded class.

Lean exits 0, no sorry, no admit.

## What this project covers

- The recorded mass formula class: the five term sum, its volume and surface algebra, and the pairing sign case.
- The mass defect fact and binding per nucleon positivity.
- The asymmetry term: nonnegativity, and its zero at N = Z.
- The Coulomb term positivity fact.
- The fission gain fact.
- Recorded schema forms, in Lean, of the nuclear structure class, the drip line class, and the neutrinoless double beta decay class.

## What this project does not claim

- It does not compute the mass or spectrum of any specific nucleus.
- It does not settle whether neutrinoless double beta decay occurs. That question is a GAP item.
- It does not locate the drip line or the island of stability. Both are GAP items.
- It does not build a wave function, a shell model, or a matrix element.

Those items stay open. See [GAP.md](GAP.md).

## How to build and check it

Baseline: Lean v4.36.0, Mathlib v4.36.0.

```bash
lake build NuclearPhysics
```

Exit 0, no sorry. The check script in the expansion kit compiles lean/NuclearPhysics.lean against the pinned Mathlib and prints the axioms.

Every file must pass with exit 0. Every file must have no sorry. Every file may use only three axioms: propext, Classical.choice, and Quot.sound.

## The rules

- Every item needs Lean exit 0, no sorry, and only three axioms: propext, Classical.choice, and Quot.sound.
- A definition with no theorem is a definition. We label a theorem about algebra as algebra.
- We claim no proof unless Lean checks it. Each gap file lists every hypothesis with no Lean proof. For each one, it names the paper and theorem that prove it in mathematics. If no paper proves it, the file says `open`.
- AI tools draft the Lean code. Lean checks every claim. An independent judge pass checks each claim against the files. A human approves each push.

## Prior work

Physlib holds zero files on nuclear physics, binding energy, the semi-empirical mass formula, fission, the drip line, and superheavy nuclei. Mathlib holds no nuclear physics. This project builds the recorded problem-level class and proves its first theorems. The audit is in the expansion run workspace, file evidence/audit-y2.txt.

## Citing the project

To cite this library, use:

```bibtex
@misc{lean-nuclear-physics,
  author = {Dackam, Richardson and the Physics in Lean community},
  title = {lean-nuclear-physics: Nuclear physics in Lean},
  year = {2026},
  publisher = {GitHub},
  journal = {GitHub repository},
  howpublished = {\url{https://github.com/richardsondx/lean-nuclear-physics}},
}
```

Cite the hub for the program as a whole. Cite this repo for this library only.

## Author

Richardson Dackam, independent researcher, Toronto, Canada.
LinkedIn: https://linkedin.com/in/richardsondx
X: https://x.com/RichardsonDx

## License

MIT. See LICENSE.
