import Diagonal
import BandTransfer
import Corner
namespace RectangleAudit.Diag
open StripGeneral.Rectangle Pack
variable {m n : Nat}
def dual (s : State 9) (i : Nat) :=
  if h : i < 9 then Pack.base (value s.last i) + (cap s.last ⟨i,h⟩ - s.need ⟨i,h⟩) else 0

theorem dual_ok (s : State 9) (i : Fin 9) :
    dual s i.val < 6 ∧ Pack.cell (dual s i.val) = (s.last i).val ∧
    Pack.need (dual s i.val) = cap s.last i - s.need i := by
  simp only [dual,value,dif_pos i.isLt]
  apply Transfer.pair
  change cap s.last i - s.need i + (s.last i).val ≤ 2
  have := cap_le s.last i
  omega

def swap (s : State 9) (i : Nat) (rev : Bool) (j : Nat) :=
  if decide (j < i) = rev then Transfer.enc s j else dual s j

theorem swap_ok (s : State 9) (i : Nat) (rev : Bool) :
    Valid (swap s i rev) := by
  intro j hj
  unfold swap; split
  · exact Transfer.enc_ok s _ hj
  exact (dual_ok s ⟨j,hj⟩).1

theorem swap_cell (s : State 9) (i : Nat) (rev : Bool) (j : Nat) :
    Pack.cell (swap s i rev j) = value s.last j := by
  unfold swap; split
  · exact Transfer.cell_enc _ _
  by_cases h : j<9
  · rw [value,dif_pos h]
    exact (dual_ok s ⟨j,h⟩).2.1
  simp [dual,value,h,Pack.cell]

theorem swap_change (s : State 9) (i : Nat) (rev : Bool) :
    Pack.Angle.replace (swap s i rev) i (swap s (i+1) rev i) = swap s (i+1) rev := by
  funext j
  by_cases hj : j=i
  · subst j; simp [Pack.Angle.replace]
  simp only [Pack.Angle.replace,if_neg hj,swap,show (j < i+1)=(j < i) by apply propext; omega]

theorem swap_legal (s : State 9) (i : Fin 9) (rev : Bool) :
    Pack.Angle.legal 0 i.val (swap s i.val rev) (swap s (i.val+1) rev i.val) := by
  have a : Pack.cell (old i.val (swap s i.val rev)) =
      (if i.val = 0 then 0 else value s.last (i.val-1)) := by
    unfold old; split
    · rfl
    exact swap_cell _ _ _ _
  have b : Pack.cell (Pack.Angle.right (swap s i.val rev) i.val) =
      value s.last (i.val+1) := by
    unfold Pack.Angle.right; split
    · rename_i hi; rw [hi]; rfl
    exact swap_cell _ _ _ _
  unfold Pack.Angle.legal
  rw [a,b]
  have e : Pack.need (Transfer.enc s i.val) = s.need i := by
    simp [Transfer.req]
  have f := (dual_ok s i).2.2
  have g : 2 - (value s.last i.val + (if i.val = 0 then 0 else value s.last (i.val-1)) +
      value s.last (i.val+1)) = cap s.last i := by simp [cap,value]
  have := s.valid i
  simp only [Pack.Angle.permitted,swap_cell,g,decide_eq_true_eq,true_and]
  cases rev <;> simp [swap,e,f] <;> omega

#print axioms swap_legal
end RectangleAudit.Diag

