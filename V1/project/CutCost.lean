import BackWindow
namespace RectangleAudit.Double
open Finset StripGeneral.Rectangle Band Overlap
noncomputable section
variable {m n : Nat}
def charge (x : Board m n) (t : Nat) :=
  300*(5*(∑ i ∈ range m, line x t i)-2*(m:Int)-2)
def frontCost (x : Board m n) (r : Nat) := ∑ i ∈ range r, charge x (i+1)
theorem prefix_total (x : Board m n) :
    frontCost x n = 300*(5*(wt x:Int)-2*(m:Int)*n-2*n) := by
  unfold frontCost charge
  rw [← mul_sum,sum_sub_distrib,sum_sub_distrib,← mul_sum,mass]
  simp only [sum_const,card_range,nsmul_eq_mul]
  ring
theorem split_at (x : Board m n) (r : Nat) (h : r ≤ n) :
    frontCost x r + frontCost (back x) (n-r) = frontCost x n := by
  unfold frontCost
  conv => rhs; arg 1; rw [← Nat.add_sub_of_le h]
  rw [sum_range_add,← sum_range_reflect (fun i => charge (back x) (i+1)) (n-r)]
  congr 1
  apply sum_congr rfl
  intro i hi
  have := mem_range.mp hi
  unfold charge line
  rw [back_col _ _ (by omega),show n+1-(n-r-1-i+1)=r+i+1 by omega]
theorem growing (lo : 14 ≤ m) (hi : m ≤ 17) (x : Board m n) (hx : Legal x)
    (r : Nat) (h : r<n) :
    frontCost x r + credit lo x (r+1) + flag (stretch lo x) (r+1) ≤
      frontCost x (r+1) + credit lo x (r+1+1) := by
  have u := step lo x hi hx (r+1) (by omega) h
  unfold frontCost charge
  rw [sum_range_succ]
  linarith
theorem seam_price (lo : 14 ≤ m) (x : Board m n) (r : Nat) (h : r ≤ n) :
    credit lo x (r+1) + credit lo (back x) (n-r+1) =
    book (state lo x false (r+1)) + book (state lo x true (r+1)) +
    book (state lo (back x) false (n-r+1)) + book (state lo (back x) true (n-r+1)) := by
  unfold credit
  simp only [Nat.add_sub_cancel]
  have rev (t : Nat) (ht : t≤n+1) : line (back x) t = line x (n+1-t) := by
    unfold line
    rw [back_col x t ht]
  rw [rev (n-r+1) (by omega),rev (n-r) (by omega),
    show n+1-(n-r+1)=r by omega,show n+1-(n-r)=r+1 by omega]
  ring
#print axioms seam_price
#print axioms split_at
end
end RectangleAudit.Double

