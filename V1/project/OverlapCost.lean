import BoardCount
namespace RectangleAudit.Overlap
open Finset
set_option maxHeartbeats 4000000

def gap (m : Nat) (i : Fin 7) : Nat :=
  let a : List Nat := match m with
    | 14 => [6,6,6,6,0,0,0]
    | 15 => [78,66,36,66,78,0,0]
    | 16 => [78,138,96,96,138,78,0]
    | _ => [78,138,168,156,168,138,78]
  a.getD i.val 0

def cost (x : Nat → Int) :=
  1500*x 0+1500*x 1+1500*x 2+1500*x 3+1422*x 4+
  1128*x 5+840*x 6+630*x 7+348*x 8+72*x 9-4476

def loss (m : Nat) (f : Nat → Int) :=
  ∑ i : Fin 7, (gap m i : Int)*f (5+i.val)

theorem identity (m : Nat) (lo : 14 ≤ m) (hi : m ≤ 17) (f : Nat → Int) :
    cost f + cost (fun i => f (m-1-i)) +
      loss m (fun i => 3*f i + f (i-1) + f (i+1) - 2) =
    300*(5*(∑ i ∈ range m, f i)-2*(m:Int)-2) := by
  rcases (show m=14 ∨ m=15 ∨ m=16 ∨ m=17 by omega) with rfl|rfl|rfl|rfl <;>
    norm_num [cost,loss,Fin.sum_univ_succ,gap,Finset.sum_range_succ,List.getD] <;> ring

theorem combine (m : Nat) (lo : 14 ≤ m) (hi : m ≤ 17) (a f c : Nat → Int)
    (cross : ∀ i, 5 ≤ i → i < 12 → 2 ≤ a i + f i + c i + f (i-1) + f (i+1)) :
    cost f + cost (fun i => f (m-1-i)) ≤
    300*(5*(∑ i ∈ range m, f i)-2*(m:Int)-2) + loss m a + loss m c - 2*loss m f := by
  have e := identity m lo hi f
  have b : 2*loss m f ≤ loss m a + loss m c +
      loss m (fun i => 3*f i+f (i-1)+f (i+1)-2) := by
    simp only [loss,mul_sum,← sum_add_distrib]
    apply sum_le_sum
    intro i _
    have h := cross (5+i.val) (by omega) (by omega)
    have u := mul_le_mul_of_nonneg_left
      (show 2*f (5+i.val) ≤ a (5+i.val) + c (5+i.val) +
        (3*f (5+i.val)+f (5+i.val-1)+f (5+i.val+1)-2) by omega)
      (Int.natCast_nonneg (gap m i))
    linarith
  omega
#print axioms combine
end RectangleAudit.Overlap
