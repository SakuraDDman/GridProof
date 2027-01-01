import OpenDone
import ClosedDone
namespace RectangleAudit.Free
open Finset StripGeneral.Rectangle Ledger Band Stationary
noncomputable section
variable {n h w : Nat}
variable (P : OpenBand) (y : Board (9+w+9) n) (hy : Legal y) (bot : Bool)
include hy in
theorem long_tail (k t : ℕ) (lo : 1 ≤ t) (hi : t+k ≤ n) :
    D (seq y bot t) + P.V (seq y bot t) ≤
    (∑ j ∈ range (k+1), (D (seq y bot (t+j)) + (inner y bot (t+j) : ℤ))) +
    mass9 (vec y bot (t+k+1)) - mass9 (vec y bot (t+k)) := by
  induction k generalizing t with
  | zero =>
    obtain ⟨a,b⟩ := next y hy bot t lo hi
    have e := P.table.toProof.finish _ _ a
    change P.V (seq y bot t) ≤ _ at e
    change _ ≤ _ + mass9 (vec y bot (t+1)) - mass9 (vec y bot t) at e
    simp
    omega
  | succ k ih =>
    obtain ⟨a,b⟩ := next y hy bot t lo (by omega)
    have e := P.step _ _ a
    have r := ih (t+1) (by omega) (by omega)
    rw [sum_range_succ']
    have sh (j : ℕ) : t+(j+1) = (t+1)+j := by omega
    rw [Nat.add_zero, sh k]
    have ee : (∑ j ∈ range (k+1), (D (seq y bot (t+(j+1))) + (inner y bot (t+(j+1)) : ℤ))) =
        ∑ j ∈ range (k+1), (D (seq y bot (t+1+j)) + (inner y bot (t+1+j) : ℤ)) := by
      apply sum_congr rfl
      intro j _
      rw [sh j]
    rw [ee]
    simp only [Nat.add_zero]
    omega

include P in
theorem long_side (x : Board (9+h+9) (9+w+9)) (hx : Legal x)
    (lo : 1 ≤ h) (b : Bool) :
    -4 ≤ freeSide (cells x) h (offset w b) (row w b 8) (row w b 9) := by
  obtain ⟨k,rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : h ≠ 0)
  have e := long_tail P (flip x) (flip_legal x hx) b k 10 (by omega) (by omega)
  have a := P.table.toProof.start 0 (by omega) (vec (flip x) b 9) (vec (flip x) b 10)
  change -4 ≤ mass9 (vec (flip x) b (8+1)) - mass9 (vec (flip x) b (9+1)) +
      D (seq (flip x) b 10) + P.V (seq (flip x) b 10) at a
  rw [vec_line,vec_line] at a
  have s : ∀ j : ℕ, 10 + j = 9 + j + 1 := by intro j; omega
  have u : ∀ j : ℕ,
      D (seq (flip x) b (10+j)) + (inner (flip x) b (10+j) : ℤ) =
      5 * line (cells x (9+j)) (offset w b) 9 -
      cells x (9+j) (row w b 8) - 19 + cells x (9+j) (row w b 9) := by
    intro j
    rw [s,D_col,inner_cell,swap_cells]
    rfl
  simp only [u,sum_add_distrib,sum_sub_distrib,← mul_sum,sum_const,card_range,nsmul_eq_mul] at e
  rw [vec_line,show 10+k = 8+(k+1)+1 by omega, vec_line] at e
  unfold freeSide box
  simp only [line,transpose] at a e ⊢
  push_cast at e ⊢
  simp only [Nat.succ_eq_add_one] at e ⊢
  omega

include P in
theorem long_bounds (x : Board (9+h+9) (9+w+9)) (hx : Legal x)
    (lo : 1 ≤ h) :
    -4 ≤ freeSide (cells x) h 0 8 9 ∧
    -4 ≤ freeSide (cells x) h (9+w) (8+w+1) (8+w) := by
  refine ⟨long_side P x hx lo false,?_⟩
  have e := long_side P x hx lo true
  simp only [row,offset,if_true] at e
  rw [show 9+w+8-8=8+w+1 by omega,show 9+w+8-9=8+w by omega] at e
  exact e


#print axioms long_bounds
end
end RectangleAudit.Free
namespace RectangleAudit.Stationary
open StripGeneral.Rectangle Ledger Finset Band Window CutData Classical
noncomputable section
variable {h w : Nat}
theorem long_locate (P : ClosedBand) (Q : OpenBand) (x : Cut.B h w) (hx : Legal x)
    (hl : 1 ≤ h) (hn : 470 ≤ 9+w+9)
    (hw : wt x < target (9+h+9) (9+w+9)) :
    ∃ l r, 6 ≤ l ∧ 6 ≤ r ∧ w=l+1+r ∧ center (cells x) h (9+l) = 0 ∧
      ∀ bot, (seq x bot (9+l+1),seq x bot (9+l+1+1)) ∈ selected := by
  obtain ⟨left,right⟩ := Free.long_bounds Q x hx hl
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


#print axioms long_locate
end
end RectangleAudit.Stationary
