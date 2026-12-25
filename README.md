# CDC Lean formalization

This project kernel-checks an unconditional cycle double cover theorem for finite loopless
bridgeless multigraphs. The main theorem is `CDCLean.cycleDoubleCover_of_bridgeless` in
`CDCLean/Main.lean`. It uses the formalized Jaeger--Kilpatrick eight-flow theorem to construct
a nowhere-zero `Gamma = (ZMod 2)^3` flow and then converts that flow into a cycle double cover.
Lean is pinned to `v4.37.1` and Mathlib to `58f6e1abecd1dd1ec62c854c5c1d0aa266502bcf`.

## Setup

Install [elan](https://github.com/leanprover/elan) if `lake` is not already available.

```bash
curl https://raw.githubusercontent.com/leanprover/elan/master/elan-init.sh -sSf | sh
source "$HOME/.elan/env"
```

This port follows [OpenAI’s CDC Lean formalization](https://github.com/openai/cdc-lean/tree/577e9d9ea326d520f80672ee69b830bf1d513df5).
Clone this fork and run the following commands at the repository root.

```bash
lake exe cache get
lake --wfail build CDCLean
```

If no cache exists for the pinned Mathlib revision, skip `lake exe cache get`. The build will
compile dependencies from source.

## Verify

```bash
lake env lean CDCLean/Audit.lean
rg -n '\b(sorry|admit|native_decide|implemented_by)\b|^\s*(axiom|opaque|unsafe)\b' --glob '*.lean' CDCLean CDCLean.lean
```

The audit should list only `propext`, `Classical.choice`, and `Quot.sound`. The source scan should
print nothing.
