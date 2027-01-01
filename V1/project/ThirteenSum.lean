import ThirteenCost
namespace RectangleAudit.Thirteen
open RectangleAudit.Double (flag pay pay_succ familyBound eligible)
open StripGeneral.Rectangle Band Finset
noncomputable section
variable {m n : Nat} (lo : 13 ≤ m) (x : Board m n)
theorem book_bound (s : State 9) : -5000 ≤ book s ∧ book s ≤ 60000 := by
  have a : Weighted13.V s ≤ 32767 := by
    unfold Weighted13.V Pack.Band13.val
    exact_mod_cast Pack.Band13.bounded _ _
  have b : 0 ≤ Weighted13.V s := Int.natCast_nonneg _
  have c : (∑ i : Fin 9, (Pack.Band13.w i.val:Int) * (s.last i).val) ≤
      ∑ _i : Fin 9, (3000:Int) := by
    apply sum_le_sum
    intro i _
    have h : (Pack.Band13.w i.val:Int) ≤ 1500 := by fin_cases i <;> decide
    have := (s.last i).isLt
    nlinarith
  have d : 0 ≤ ∑ i : Fin 9, (Pack.Band13.w i.val:Int) * (s.last i).val :=
    sum_nonneg fun _ _ => by positivity
  norm_num at c
  unfold book Weighted13.D
  omega

theorem credit_bound (hi : m ≤ 13) (t : Nat) :
    -15000 ≤ credit lo x t ∧ credit lo x t ≤ 125000 := by
  have := book_bound (state lo x false t)
  have := book_bound (state lo x true t)
  unfold credit
  omega

theorem mass : ∑ i ∈ range n, ∑ j ∈ range m, line x (i+1) j = (wt x : Int) := by
  rw [← Ledger.mass,Ledger.swap]
  simp [Ledger.box,Ledger.line,Ledger.transpose,Ledger.cells,line,raw]

theorem total (hi : m ≤ 13) (hx : Legal x) :
    (∑ i ∈ range n, (flag (stretch lo x) (i+1):Int)) ≤
    300*(5*(wt x:Int) - 2*(m:Int)*n - 2*n)+140000 := by
  have e := sum_le_sum (s:=range n) (f:=fun i => credit lo x (i+1) + (flag (stretch lo x) (i+1):Int))
    (fun i hi' => step lo x hi hx (i+1) (by omega) (mem_range.mp hi'))
  have a := credit_bound lo x hi 1
  have b := credit_bound lo x hi (n+1)
  have z := sum_range_sub (fun i => credit lo x (i+1)) n
  simp only [sum_sub_distrib,Nat.zero_add] at z
  rw [sum_add_distrib,sum_add_distrib,← mul_sum,sum_sub_distrib,sum_sub_distrib,← mul_sum,mass] at e
  simp only [sum_const,card_range,nsmul_eq_mul] at e
  linarith
#print axioms total
end
end RectangleAudit.Thirteen
