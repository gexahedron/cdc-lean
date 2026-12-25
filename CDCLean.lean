module

public import CDCLean.Basic
public import CDCLean.CubicLabeling
public import CDCLean.EvenCover
public import CDCLean.GeneralGraph
public import CDCLean.SixFlow
public import CDCLean.CubicBridge
public import CDCLean.CubicTheorem
public import CDCLean.FlowCount
public import CDCLean.CycleDecomposition
public import CDCLean.Expansion
public import CDCLean.PathCut
public import CDCLean.NashWilliams
public import CDCLean.JaegerKilpatrick
public import CDCLean.Main

@[expose] public section

/-!
# Cycle double covers for finite loopless bridgeless multigraphs

`CDCLean.cycleDoubleCover_of_bridgeless` uses Jaeger–Kilpatrick's eight-flow theorem, proved
in `CDCLean.JaegerKilpatrick`. The alternative implication `CDCLean.cycleDoubleCover_of_sixFlow`
takes Seymour's nowhere-zero six-flow theorem as a hypothesis.
-/
