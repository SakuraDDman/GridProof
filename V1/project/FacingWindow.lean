import DoubleUpper
namespace RectangleAudit.Double
open Finset StripGeneral.Rectangle Band
noncomputable section
theorem interval_zero (f : Nat → Nat) (t k a b : Nat)
    (len : (b+1)*a ≤ k) (cost : (∑ i ∈ range k, f (t+i)) ≤ b) :
    ∃ r, t ≤ r ∧ r+a ≤ t+k ∧ ∀ i, i<a → f (r+i)=0 := by
  induction b generalizing t k with
  | zero =>
    rw [Nat.zero_add,one_mul] at len
    refine ⟨t,le_rfl,by omega,?_⟩
    intro i hi
    have e := single_le_sum (f:=fun j => f (t+j)) (fun _ _ => Nat.zero_le _)
      (mem_range.mpr (show i<k by omega))
    exact Nat.eq_zero_of_le_zero (e.trans cost)
  | succ b ih =>
    rw [Nat.succ_mul] at len
    have e := sum_range_add (fun i => f (t+i)) a (k-a)
    rw [Nat.add_sub_of_le (by omega : a≤k)] at e
    simp only [← Nat.add_assoc] at e
    by_cases h : (∑ i ∈ range a, f (t+i)) = 0
    · exact ⟨t,le_rfl,by omega,fun i hi =>
        (sum_eq_zero_iff_of_nonneg (fun _ _ => Nat.zero_le _)).mp h i (mem_range.mpr hi)⟩
    obtain ⟨r,l,u,v⟩ := ih (t+a) (k-a) (by omega) (by omega)
    exact ⟨r,by omega,by omega,v⟩

theorem facing_window {m n : Nat} (lo : 14 ≤ m) (hi : m ≤ 17)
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
  obtain ⟨r,l,u,v⟩ := interval_zero (fun i => f i+g (n-i)) (d+1) k a 302000
    (by change 302001*a ≤ k; unfold k; omega) cost
  refine ⟨r,by omega,by unfold k at u; omega,?_⟩
  intro i hi' b
  have z := Nat.add_eq_zero_iff.mp (v i hi')
  exact ⟨eligible z.1 b,eligible z.2 b⟩
#print axioms facing_window
end
end RectangleAudit.Double


