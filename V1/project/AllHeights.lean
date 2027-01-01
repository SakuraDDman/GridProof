import AuditSmall
import Audit15
import Audit16
import Audit17
import MemoOmegaBound
import From18

namespace RectangleAudit
open Filter Topology

theorem grid_roots (m j : Nat) (hm : 11 ≤ m) :
    Tendsto (fun n : Nat => (A m j n : ℝ) ^ (1 / (n : ℝ))) atTop
      (𝓝 ((3 + 2 * Real.sqrt 2 : ℝ) ^ (1 / 5 : ℝ))) := by
  by_cases old : 11 ≤ m ∧ m ≤ 14 ∨ 18 ≤ m
  · exact audited_roots m j old
  rcases (show m = 15 ∨ m = 16 ∨ m = 17 by omega) with rfl | rfl | rfl
  · exact Double.root15 j
  · exact Double.root16 j
  · exact Double.root17 j

theorem grid_optimum (m : Nat) (hm : 11 ≤ m) :
    Tendsto (fun n : Nat => (A m 0 n : ℝ) ^ (1 / (n : ℝ))) atTop
      (𝓝 ((3 + 2 * Real.sqrt 2 : ℝ) ^ (1 / 5 : ℝ))) :=
  grid_roots m 0 hm

#check grid_optimum
#print axioms grid_roots
#print axioms grid_optimum

theorem grid_exact_eventual (m n : Nat) (hm : 14 ≤ m) (hn : 302062 ≤ n) :
    G m n = target m n := by
  rcases (show m=14 ∨ m=15 ∨ m=16 ∨ m=17 ∨ 18≤m by omega) with rfl|rfl|rfl|rfl|h
  · exact exact14 n hn
  · exact exact15 n hn
  · exact exact16 n hn
  · exact exact17 n hn
  exact exact_from_18 m n h (by omega)

theorem grid_count_bounds (m j : Nat) (hm : 14 ≤ m) :
    ∃ c C : ℝ, ∃ k : Nat, 0 < c ∧ 0 < C ∧ ∀ᶠ n : Nat in atTop,
      c*(n:ℝ)^j*Growth.rho^n ≤ (A m j n:ℝ) ∧ (A m j n:ℝ) ≤ C*(n:ℝ)^k*Growth.rho^n := by
  apply growth_bounds_of_weight m j hm
  filter_upwards [eventually_ge_atTop 302062] with n hn
  exact grid_exact_eventual m n hm hn

#print axioms grid_exact_eventual
#print axioms grid_count_bounds
end RectangleAudit
