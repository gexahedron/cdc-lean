# Verification of the Lean 4.37.1 port

On 25 December 2026 the full library built with Lean `v4.37.1` and Mathlib
`58f6e1abecd1dd1ec62c854c5c1d0aa266502bcf`. All nine dependency checkouts
matched their revisions in `lake-manifest.json`.

## Commands

Run these commands at the repository root.

```bash
export LEAN_NUM_THREADS=2
lake --wfail build CDCLean
lake env lean CDCLean/Audit.lean
rg -n '\b(sorry|admit|native_decide|implemented_by)\b|^\s*(axiom|opaque|unsafe)\b' --glob '*.lean' CDCLean CDCLean.lean
```

## Results

- The build completed all 3,669 Lake jobs with warnings treated as errors.
- The source scan returned no matches.
- All ten declarations in the audit, including `CDCLean.cycleDoubleCover_of_bridgeless`,
  depend on exactly `propext`, `Classical.choice`, and `Quot.sound`.

The final theorem is unconditional for finite loopless bridgeless multigraphs.
It uses the formalized Jaeger–Kilpatrick eight-flow theorem to produce a nowhere-zero
`Gamma = (ZMod 2)^3` flow on a cubic expansion, then converts that flow into a cycle
double cover.
