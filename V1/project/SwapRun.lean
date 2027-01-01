import SwapStep
namespace RectangleAudit.Diag
open StripGeneral.Rectangle Pack Finset
noncomputable section
abbrev Run := Nat → Layer
def Test (M : Run) (a m i : Nat) :=
  (List.range 1296).all (Angle.verify m i (M a) (M (a+1))) = true

theorem first_swap (s : State 9) (rev : Bool) :
    swap s 0 rev = if rev then dual s else Transfer.enc s := by
  cases rev <;> funext i <;> simp [swap]

theorem last_swap (s : State 9) (rev : Bool) :
    swap s 9 rev = if rev then Transfer.enc s else dual s := by
  funext i
  by_cases h : i<9
  · cases rev <;> simp [swap,h]
  · cases rev <;> simp [swap,h,dual,Transfer.enc,Transfer.req,value,Pack.base]

def fee (s : State 9) (j : Nat) : Int :=
  ((if j=8 then 68 else 85) : Int)*value s.last j
theorem fee_total (s : State 9) : (∑ i ∈ range 9, fee s i) = 17*(Band.D s + 19) := by
  rw [← Fin.sum_univ_eq_sum_range (fee s)]
  have e (i : Fin 9) : fee s i.val =
      85*((s.last i).val:Int) - if i=8 then 17*((s.last i).val:Int) else 0 := by
    simp [fee,value]
    split_ifs <;> omega
  simp [e,Band.D,sum_sub_distrib,←mul_sum]
  ring

theorem swaps (M : Run) (a : Nat) (s : State 9) (rev : Bool)
    (check : ∀ i<9, Test M (a+i) 0 i) :
    (price (M a) (if rev then dual s else Transfer.enc s) : Int) ≤
      price (M (a+9)) (if rev then Transfer.enc s else dual s) + 17*(Band.D s + 19) := by
  have h (k : Nat) (hk : k ≤ 9) :
      (price (M a) (swap s 0 rev) : Int) ≤
      price (M (a+k)) (swap s k rev) + ∑ j ∈ range k, fee s j := by
    induction k with
    | zero => simp
    | succ k ih =>
      have t := Angle.sound (check k hk) (swap_ok s k rev) hk
        (swap_ok s (k+1) rev k hk) (swap_legal s ⟨k,hk⟩ rev)
      rw [swap_change,Angle.weight,swap_cell] at t
      have b := Int.ofNat_le.mpr t
      simp only [if_true,Int.natCast_add,Int.natCast_mul, Nat.cast_ite,
        Nat.cast_ofNat] at b
      rw [sum_range_succ,← Nat.add_assoc]
      have p := ih (by omega)
      unfold fee at *
      split_ifs at b ⊢ <;> omega
  rw [← first_swap,← last_swap,← fee_total]
  exact h 9 le_rfl
#print axioms swaps
end
end RectangleAudit.Diag

