# lean-stochastic-thermodynamics

[![Lean](https://github.com/richardsondx/lean-stochastic-thermodynamics/actions/workflows/lean.yml/badge.svg)](https://github.com/richardsondx/lean-stochastic-thermodynamics/actions/workflows/lean.yml)
[![Lean 4](https://img.shields.io/badge/Lean-v4.36.0-blue)](https://github.com/leanprover/lean4/releases/tag/v4.36.0)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)


Stochastic thermodynamics in Lean. The library builds the recorded flux layer for a finite Markov jump process in steady state: a finite state type, recorded forward fluxes and backward fluxes, all positive in the stated class, with the pairing fact that the backward flux of a pair is the forward flux of the swapped pair. For that class it defines the current, the entropy production term, and the entropy production as a sum over all ordered pairs, and it proves the first theorems of the class: the entropy term is nonnegative, the entropy term is symmetric under swapping the fluxes, the entropy production is nonnegative, and the current is antisymmetric. The ordered pair sum counts each unordered pair twice. The diagonal terms are zero. The sum therefore equals twice the standard steady-state entropy production rate. The positivity fields quantify over all pairs including i = j, so the record requires positive self-loop fluxes, and every pair of states is connected in both directions. It states the thermodynamic uncertainty relation itself as a recorded schema form over recorded parameters, the bench task lean-tur-steady-state class, Barato and Seifert 2015. The product form of the relation is a named hypothesis def, `TURBound`. Two algebra theorems take `TURBound σ v m` as a named hypothesis and prove its ratio form and its precision form. No theorem proves `TURBound`. The detailed fluctuation theorem class, Crooks 1999, is also stated as a recorded schema form. No Markov process is constructed. Lean checks every theorem.

## Part of Physics in Lean

This project is part of [Physics in Lean](https://github.com/richardsondx/physics-in-lean). Physics in Lean builds the Lean libraries that physics needs. Lean checks every definition in the program.

## Where it sits

| **UPSTREAM** · [Mathlib](https://github.com/leanprover-community/mathlib4) ↑ |
| --- |
| Mathlib gives the base: manifolds, analysis, and algebra. This project builds on that base. |
| **THIS PROJECT** |
| A Tier 1 pilot. It builds on Mathlib v4.36.0. It states its problems at the level of recorded numbers: forward fluxes, backward fluxes, an entropy production rate, a current variance, and a current mean. The sibling library lean-thermodynamics-statmech covers equilibrium thermodynamics only. This pilot imports none of it. |
| **ADJACENT** · [Physlib](https://github.com/leanprover-community/physlib) → · [CSLib](https://github.com/leanprover/cslib) → |
| Physlib is the community physics library in Lean. CSLib is the community computer science library in Lean. This project is separate from both. Neither Physlib nor Mathlib holds stochastic thermodynamics or entropy production in any form. |

## Status

Pilot done. Tier 1, 2 Dec 2026, independent checker verdict v01.

Audit, 2 Dec 2026: stochastic thermodynamics 0 files in Physlib, 0 in Mathlib. Entropy production 0 and 0. Seifert 0 and 0. Barato 0 and 0. Jarzynski 0 and 0. Crooks 0 and 0. Uncertainty relation 3 and 0: the 3 Physlib files are quantum uncertainty relations for observables in C-star algebras, not the thermodynamic uncertainty relation. Fluctuation 5 and 0: two of the files are the C-star algebra files, on the fluctuation of an observable around its mean, and three are canonical ensemble files, on the equilibrium fluctuation-dissipation theorem for energy. None of them holds a fluctuation theorem of stochastic thermodynamics.

## What Lean has checked

Six named theorems, all inside the axiom allowlist. Each one depends on exactly these axioms: propext, Classical.choice, Quot.sound.

- `entropyTerm_nonneg` in [lean/StochasticThermodynamics.lean](lean/StochasticThermodynamics.lean): for positive x and y, the entropy term (x - y) * log (x / y) is nonnegative.
- `entropyTerm_symm` in [lean/StochasticThermodynamics.lean](lean/StochasticThermodynamics.lean): the entropy term is symmetric under swapping the two fluxes, for positive x and y.
- `entropyProduction_nonneg` in [lean/StochasticThermodynamics.lean](lean/StochasticThermodynamics.lean): the entropy production of a flux record is nonnegative, under the positivity class hypotheses of the record.
- `current_antisymm` in [lean/StochasticThermodynamics.lean](lean/StochasticThermodynamics.lean): the current is antisymmetric, J i j + J j i = 0, under the pairing fact of the record.
- `tur_ratio_form` in [lean/StochasticThermodynamics.lean](lean/StochasticThermodynamics.lean): the ratio form 2 / σ ≤ v / m^2. The theorem takes `TURBound σ v m` as a named hypothesis, the hypothesis form of the TUR in this file. The file does not prove `TURBound`.
- `tur_precision_form` in [lean/StochasticThermodynamics.lean](lean/StochasticThermodynamics.lean): the precision form m^2 / v ≤ σ / 2. The theorem takes `TURBound σ v m` as a named hypothesis, the hypothesis form of the TUR in this file. The file does not prove `TURBound`.

Two statements sit in the same file, stated and not proved:

- `TURStatement`: a recorded schema form of the thermodynamic uncertainty relation class, the bench task lean-tur-steady-state, Barato and Seifert 2015. The parameters σ, v, and m are recorded numbers. The schema says the relative uncertainty v / m^2 is at least 2 / σ. No Markov process is constructed, and the variance and the mean are not built from a process.
- `FluctuationStatement`: a recorded schema form of the detailed fluctuation theorem class, Crooks 1999. The parameters are the forward path weight, the reverse path weight, and the entropy production along the path, as recorded numbers. The schema says the ratio of the weights is the exponential of the entropy production. No path measure is constructed. The Jarzynski integral form of 1997 is a GAP item.

Lean exits 0, no sorry, no admit.

## What this project covers

- Recorded forward and backward fluxes on a finite state type, all positive in the stated class, with the pairing fact. The positivity fields quantify over all pairs including i = j, so the record requires positive self-loop fluxes, and every pair of states is connected in both directions.
- The current of a pair, and its antisymmetry under the pairing fact.
- The entropy production term of a pair, its nonnegativity, and its swap symmetry.
- The entropy production of a record as a sum over all ordered pairs, and its nonnegativity. The ordered pair sum counts each unordered pair twice. The diagonal terms are zero. The sum therefore equals twice the standard steady-state entropy production rate.
- The ratio form of the TUR as algebra. The theorem takes `TURBound σ v m` as a named hypothesis, the hypothesis form of the TUR in this file.
- The precision form of the TUR as algebra. The theorem takes `TURBound σ v m` as a named hypothesis, the hypothesis form of the TUR in this file.
- Recorded schema forms, in Lean, of the thermodynamic uncertainty relation class and the detailed fluctuation theorem class.

## What this project does not claim

- It does not solve the bench task lean-tur-steady-state. The TUR is stated, not proved.
- It does not prove `TURBound`. The product form enters the two algebra theorems as the named hypothesis `TURBound`, and those theorems say so.
- The entropy production results run on recorded positive fluxes. The zero-flux boundary is a GAP item.
- It does not construct a Markov jump process, a steady state, or a path measure. GAP.md names those steps.
- It does not claim any open problem as proved.

Those items stay open. See [GAP.md](GAP.md).

## How to build and check it

Baseline: Lean v4.36.0, Mathlib v4.36.0.

```bash
lake build StochasticThermodynamics
```

Exit 0, no sorry. The check script in the expansion kit compiles lean/StochasticThermodynamics.lean against the pinned Mathlib and prints the axioms.

Every file must pass with exit 0. Every file must have no sorry. Every file may use only three axioms: propext, Classical.choice, and Quot.sound.

## The rules

- Every item needs Lean exit 0, no sorry, and only three axioms: propext, Classical.choice, and Quot.sound.
- A definition with no theorem is a definition. We label a theorem about algebra as algebra.
- We claim no proof unless Lean checks it. Each gap file lists every hypothesis with no Lean proof. Each line names a paper and the result it covers, or marks the layer open in Lean.
- AI tools draft the Lean code. Lean checks every claim. An independent judge pass checks each claim against the files. A human approves each push.

## Prior work

Physlib holds no stochastic thermodynamics file and no entropy production file. Its 3 uncertainty relation files are quantum uncertainty relations for C-star algebra observables. Its fluctuation hits are observable fluctuations in the same C-star algebra files and the equilibrium fluctuation-dissipation theorem in canonical ensemble files. Mathlib holds none of these terms. Mathlib holds probability kernels, martingales, adapted processes, and Markov categories, and no continuous-time Markov jump process layer. The sibling library lean-thermodynamics-statmech covers equilibrium thermodynamics only. This project is the first Lean library in either collection that builds the recorded flux layer for stochastic thermodynamics and states the TUR class. The audit is in the expansion run workspace, file evidence/audit-v7.txt.

## Citing the project

To cite this library, use:

```bibtex
@misc{lean-stochastic-thermodynamics,
  author = {Dackam, Richardson and the Physics in Lean community},
  title = {lean-stochastic-thermodynamics: Stochastic thermodynamics in Lean},
  year = {2026},
  publisher = {GitHub},
  journal = {GitHub repository},
  howpublished = {\url{https://github.com/richardsondx/lean-stochastic-thermodynamics}},
}
```

Cite the hub for the program as a whole. Cite this repo for this library only.

## Author

Richardson Dackam, independent researcher, Toronto, Canada.
LinkedIn: https://linkedin.com/in/richardsondx
X: https://x.com/RichardsonDx

## License

MIT. See LICENSE.
