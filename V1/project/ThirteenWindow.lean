import ThirteenUpper
import FacingWindow
namespace RectangleAudit.Thirteen
open RectangleAudit.Double (flag pay pay_succ familyBound eligible)
open Finset StripGeneral.Rectangle Band
noncomputable section
theorem facing_window {m n : Nat} (lo : 13 ≤ m) (hi : m ≤ 13)
    (x y : Board m n) (hx : Legal x) (hy : Legal y)
    (wx : wt x ≤ target m n) (wy : wt y ≤ target m n)
    (a d : Nat) (len : 2*d+1+302001*a ≤ n) :
    ∃ r, d < r ∧ r+a+d ≤ n ∧ ∀ i, i<a → ∀ b,
      (state lo x b (r+i),state lo x b (r+i+1)) ∈ CutData.selected ∧
      (state lo y b (n-(r+i)),state lo y b (n-(r+i)+1)) ∈ CutData.selected := by
  let f := flag (stretch lo x)
  let g := flag (stretch lo y)
  have fx : ∑ i ∈ range n, f i ≤ 151000 := by
    simpa only [pay,Nat.zero_add,degree,Nat.mul_zero,Nat.add_zero] using few lo hi x hx 0 (by omega)
  have gy : ∑ i ∈ range n, g i ≤ 151000 := by
    simpa only [pay,Nat.zero_add,degree,Nat.mul_zero,Nat.add_zero] using few lo hi y hy 0 (by omega)
  let k := n-(2*d+1)
  have part (u : Nat → Nat) (b : ∑ i ∈ range n, u i ≤ 151000) :
      ∑ i ∈ range k, u (d+1+i) ≤ 151000 := by
    have c := sum_le_sum_of_subset (f:=u) (range_mono (show d+1+k ≤ n by unfold k; omega))
    rw [sum_range_add] at c
    omega
  have rev := sum_range_reflect (fun i => g (d+1+i)) k
  have cost : (∑ i ∈ range k, (f (d+1+i)+g (n-(d+1+i)))) ≤ 302000 := by
    rw [sum_add_distrib]
    refine Nat.add_le_add (part f fx) (show _ ≤ 151000 from ?_)

    exact le_trans (le_of_eq (sum_congr rfl (fun i hi' => congrArg g (show n-(d+1+i)=d+1+(k-1-i) by
      have := mem_range.mp hi'; unfold k at *; omega)))) (rev.le.trans (part g gy))
  obtain ⟨r,l,u,v⟩ := Double.interval_zero (fun i => f i+g (n-i)) (d+1) k a 302000
    (by change 302001*a ≤ k; unfold k; omega) cost
  refine ⟨r,by omega,by unfold k at u; omega,?_⟩
  intro i hi' b
  have z := Nat.add_eq_zero_iff.mp (v i hi')
  exact ⟨eligible z.1 b,eligible z.2 b⟩
#print axioms facing_window
end
end RectangleAudit.Thirteen


