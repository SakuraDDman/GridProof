import Fall
namespace RectangleAudit.Diag
open Finset Corner
variable {m n : Nat} (b : Board m n)
theorem plus_diag (d : Nat) (hd : d<9) :
    Corner.diag b (8-(d:Int)) = ∑ i ∈ range (d+1), pay b (i,8-d+i) := by
  unfold Corner.diag square
  rw [sum_product]
  symm
  let f (i j : Nat) := if offset (i,j) = 8-(d:Int) then pay b (i,j) else 0
  change _ = ∑ i ∈ range 9, ∑ j ∈ range 9, f i j
  trans ∑ i ∈ range (d+1), ∑ j ∈ range 9, f i j
  · apply sum_congr rfl
    intro i hi
    have ilt := mem_range.mp hi
    rw [sum_eq_single (8-d+i)]
    · simp [f,offset]; omega
    · intro j hj ne
      exact if_neg (by unfold offset; simp only; omega)
    · intro hn; have := mem_range.not.mp hn; omega
  · apply sum_subset (range_mono (by omega))
    intro i hi h
    have := mem_range.not.mp h
    apply sum_eq_zero
    intro j hj
    have := mem_range.mp hj
    exact if_neg (by unfold offset; simp only; omega)
theorem minus_diag (d : Nat) (hd : d<9) :
    Corner.diag b ((d:Int)-9) = ∑ j ∈ range d, pay b (8-d+j+1,j) := by
  unfold Corner.diag square
  rw [sum_product,sum_comm]
  symm
  let f (j i : Nat) := if offset (i,j) = (d:Int)-9 then pay b (i,j) else 0
  change _ = ∑ j ∈ range 9, ∑ i ∈ range 9, f j i
  trans ∑ j ∈ range d, ∑ i ∈ range 9, f j i
  · apply sum_congr rfl
    intro j hj
    have jlt := mem_range.mp hj
    rw [sum_eq_single (8-d+j+1)]
    · simp [f,offset]; omega
    · intro i hi ne
      exact if_neg (by unfold offset; simp only; omega)
    · intro hn; have := mem_range.not.mp hn; omega
  · apply sum_subset (range_mono (by omega))
    intro j hj h
    have := mem_range.not.mp h
    apply sum_eq_zero
    intro i hi
    have := mem_range.mp hi
    exact if_neg (by unfold offset; simp only; omega)
#print axioms plus_diag
#print axioms minus_diag
end RectangleAudit.Diag


