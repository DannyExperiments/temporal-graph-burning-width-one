# Lean certificate

**Phase B confinement**

Every path through phase B preserves the element label of its starting center or incidence relay. If all starting labels belong to an input set, every reached center belongs to it. The proof allows both orientations and any ordering of phase B contacts.

The ignition budget, the other phases, and NP-completeness are proved in the paper.

The principal checked declaration is `PhaseB.element_confinement`. See [From a strategy to a cover](../paper/manuscript.tex#L49) in the manuscript. [Lean source](Q72.lean) · [Verification workflow](../.github/workflows/lean.yml)

Replay with Lean 4.30.0 and its standard library from the repository root.

```sh
lean -DwarningAsError=true formalization/Q72.lean
```
