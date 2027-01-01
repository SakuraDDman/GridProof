import PairCross
namespace RectangleAudit.Double
open Finset StripGeneral.Rectangle Band Overlap
noncomputable section
variable {m : Nat} {p q : Duo}
theorem cost_col {s : State 9} {f : Nat → Int} (h : alignedCol s f) :
    cost f = Weighted.D s + 72*f 9 := by
  have u (i : Fin 9) : f i.val = (s.last i).val := by rw [h i i.isLt]; simp [value]
  unfold Weighted.D
  simp_rw [← u]
  simp [cost,Fin.sum_univ_succ,Pack.Wide.w]
  ring

theorem delta_toll (lo : 14 ≤ m) (hi : m ≤ 17) (hp : matched m p) (h : hop m p q) :
    toll p.1 q.1 + toll p.2 q.2 ≤ delta m p q := by
  have a := combine m lo hi (assumed m p.1 p.2) (readPair m p) (readPair m q)
    (fun i l r => (pairCross lo hi hp h i l r).1)
  have b : loss m (assumed m q.1 q.2) ≤ loss m (readPair m p) := by
    apply sum_le_sum
    intro i _
    exact mul_le_mul_of_nonneg_left (pairCross lo hi hp h (5+i.val) (by omega) (by omega)).2
      (Int.natCast_nonneg _)
  rw [cost_col (topCol m p),cost_col (bottomCol lo hp)] at a
  have x : (z p.1 q.1 : Int) ≤ readPair m p 9 := by
    simpa [readPair,show m-1-9=m-10 by omega] using Int.ofNat_le.mpr h.2.2.2.1
  have y : (z p.2 q.2 : Int) ≤ readPair m p (m-1-9) := by
    rw [show m-1-9=m-10 by omega,topCol m p _ (by omega)]
    exact Int.ofNat_le.mpr h.2.2.2.2
  unfold delta balance fare toll book
  omega
#print axioms delta_toll
end
end RectangleAudit.Double

