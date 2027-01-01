import AllHeights
import MemoF14Result
import MemoF15Result
import MemoF16Result
import MemoF17Result
import MemoGridDefinition

namespace RectangleAudit
open Filter Topology
theorem grid_weight (m n : ℕ) (hm : 14 ≤ m) (hn : 470 ≤ n) :
    G m n = target m n := by
  rcases (show m=14 ∨ m=15 ∨ m=16 ∨ m=17 ∨ 18≤m by omega) with rfl|rfl|rfl|rfl|h
  · exact Fine.H14.proved n hn
  · exact Fine.H15.proved n hn
  · exact Fine.H16.proved n hn
  · exact Fine.H17.proved n hn
  exact exact_from_18 m n h hn

theorem grid_weight_both (m n : ℕ) (h : 14 ≤ m ∧ 470 ≤ n ∨ 470 ≤ m ∧ 14 ≤ n) :
    G m n = (2*m*n+2*m+2*n)/5 - (if m%5=4 ∧ n%5=4 then 1 else 0) := by
  change G m n = target m n
  rcases h with h|h
  · exact grid_weight m n h.1 h.2
  rw [Fine.swap_min n m,Fine.swap_target]
  exact grid_weight n m h.2 h.1

theorem grid_binomial (m n j : ℕ) (hm : 14 ≤ m) (hn : 470 ≤ n) :
    (Ribbon.words ((n-15)/5) false).card^2 * n.choose j ≤ A m j n :=
  Ribbon.binomial_variants hm (by omega) (grid_weight m n hm hn) j

theorem grid_lower (m n j : ℕ) (hm : 14 ≤ m) (hn : 470 ≤ n) (hj : 2*j+2 ≤ n) :
    (1/(4*Growth.rho^19) / ((2:ℝ)^j * j.factorial)) * (n:ℝ)^j * Growth.rho^n ≤
    (A m j n:ℝ) :=
  quantitative_lower j hm (by omega) hj (grid_weight m n hm hn)

open Classical in
theorem labelled_optimal_root (m : ℕ) (hm : 11 ≤ m) :
    Tendsto (fun n : ℕ =>
      ((Finset.univ.filter (fun x : Grid.Filling m n => Grid.best x)).card : ℝ) ^
        (1/(n:ℝ))) atTop (𝓝 ((3+2*Real.sqrt 2 : ℝ) ^ (1/5 : ℝ))) := by
  simp only [Grid.optimal_count]
  exact grid_optimum m hm

theorem labelled_layer_root (m j : ℕ) (hm : 11 ≤ m) :
    Tendsto (fun n : ℕ => (Grid.number m n j : ℝ) ^ (1/(n:ℝ))) atTop
      (𝓝 ((3+2*Real.sqrt 2 : ℝ) ^ (1/5 : ℝ))) := by
  simp only [Grid.count_eq]
  exact grid_roots m j hm

theorem labelled_weight (m n : ℕ) (h : 14 ≤ m ∧ 470 ≤ n ∨ 470 ≤ m ∧ 14 ≤ n)
    (x : Grid.Filling m n) :
    Grid.best x ↔ Grid.dominates x ∧
      Grid.mass x = (2*m*n+2*m+2*n)/5 - (if m%5=4 ∧ n%5=4 then 1 else 0) := by
  rw [Grid.best_iff,Grid.admissible,Grid.sum_eq,grid_weight_both m n h]

#check labelled_optimal_root
#check labelled_layer_root
#check labelled_weight
#print axioms labelled_optimal_root
#print axioms labelled_layer_root
#print axioms labelled_weight
#check grid_optimum
#check grid_roots
#check grid_weight_both
#check grid_count_bounds
#check grid_lower
#print axioms grid_optimum
#print axioms grid_roots
#print axioms grid_weight
#print axioms grid_weight_both
#print axioms grid_binomial
#print axioms grid_lower
#print axioms grid_count_bounds
end RectangleAudit

