import Std
import Lean
import Mathlib.Analysis.SpecialFunctions.Pow.Asymptotics
import Mathlib.Data.Fintype.Pi
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Data.Finset.Powerset
import Mathlib.Algebra.Ring.Fin
theorem cleanToolchainTest (a b : Nat) (h : a + b ≤ 7) : b ≤ 7 := by omega
#print axioms cleanToolchainTest
