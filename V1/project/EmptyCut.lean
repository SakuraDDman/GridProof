import From19
namespace RectangleAudit.Stationary
open StripGeneral.Rectangle Ledger Finset Band Window CutData Classical
noncomputable section
variable {h w : Nat}
theorem empty_locate (P : ClosedBand) (x : Cut.B h w) (hx : Legal x)
    (hl : h = 0) (hn : 470 ≤ 9+w+9)
    (hw : wt x < target (9+h+9) (9+w+9)) :
    ∃ l r, 6 ≤ l ∧ 6 ≤ r ∧ w=l+1+r ∧ center (cells x) h (9+l) = 0 ∧
      ∀ bot, (seq x bot (9+l+1),seq x bot (9+l+1+1)) ∈ selected := by
  have empty (a b c : Nat) : -4 ≤ freeSide (cells x) h a b c := by
    unfold freeSide
    simp only [hl,box,line,range_zero,sum_empty]
    norm_num
  have left := empty 0 8 9
  have right := empty (9+w) (8+w+1) (8+w)
  have top := bound P x hx false (by omega)
  have bot := bound P x hx true (by omega)
  simp only [row,offset,if_true,Bool.false_eq_true,if_false] at top bot
  rw [show 9+h+8-8=8+h+1 by omega,show 9+h+8-9=8+h by omega] at bot
  have account := real_accounting x hx
  unfold Accounting at account
  unfold target at hw
  let p := fun t => cost x false t + cost x true t + column x t
  have few : total (9+w+9) p ≤ 403 := by
    simp only [total,p,sum_add_distrib]
    unfold total at top bot account
    omega
  obtain ⟨t,lo,hi,hp⟩ := miss p hn few
  dsimp only [p] at hp
  have z := column_zero x hx t (by omega) (by omega) (by omega)
  refine ⟨t-10,w-(t-10)-1,by omega,by omega,by omega,?_,?_⟩
  · unfold center line transpose
    apply sum_eq_zero
    intro i hi
    rw [show 9+(t-10)=t-1 by omega]
    exact z i (by have := mem_range.mp hi; omega)
  · intro b
    rw [show 9+(t-10)+1=t by omega]
    have e : cost x b t = 0 := by cases b <;> omega
    by_contra he
    simp [cost,fine,he] at e


#print axioms empty_locate
end
end RectangleAudit.Stationary


