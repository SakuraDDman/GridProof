import SeedLedger
namespace RectangleAudit.Paint
open StripGeneral.Rectangle Cut
def mark (r : Nat) (t b l e : Bool) : Nat :=
  (if r < 2 then 1 else 0) + (if t && r==3 then 1 else 0) +
  (if b && r==2 then 1 else 0) + (if l && r==4 then 1 else 0) + (if e && r==2 then 1 else 0)
def corner (t b l e : Bool) := (t || b) && (l || e)
def val (r : Nat) (t b l e : Bool) :=
  if corner t b l e then 2 else mark r t b l e

set_option maxHeartbeats 5000000
theorem small (r : Nat) (t b l e : Bool) : val r t b l e < 3 := by
  unfold val corner mark
  cases t <;> cases b <;> cases l <;> cases e <;> simp <;> split_ifs <;> omega

theorem vlow (r : Nat) (t b l e : Bool) :
    mark r false false l e ≤ val r t b l e := by
  unfold val corner mark
  cases t <;> cases b <;> cases l <;> cases e <;> simp <;> split_ifs <;> omega
theorem hlow (r : Nat) (t b l e : Bool) :
    mark r t b false false ≤ val r t b l e := by
  unfold val corner mark
  cases t <;> cases b <;> cases l <;> cases e <;> simp <;> split_ifs <;> omega

theorem test : ∀ i : Fin 5, ∀ t b l e : Bool, ¬(t && b) = true → ¬(l && e) = true →
    2 ≤ val i t b l e +
      (if t then 0 else mark ((i.val+2)%5) false false l e) +
      (if b then 0 else mark ((i.val+3)%5) false false l e) +
      (if l then 0 else mark ((i.val+4)%5) t b false false) +
      (if e then 0 else mark ((i.val+1)%5) t b false false) := by decide +kernel

def residue (a i j : Nat) := (j+3*i+a)%5
def board (m n a : Nat) : Board m n := fun j i =>
  ⟨val (residue a i j) (i.val==0) (i.val+1==m) (j.val==0) (j.val+1==n),small _ _ _ _ _⟩

theorem legal {m n : Nat} (hm : 2 ≤ m) (hn : 2 ≤ n) (a : Nat) : Legal (board m n a) := by
  apply legal_of_cells
  intro i j hi hj
  have c := test ⟨residue a i j,by unfold residue; omega⟩
    (i==0) (i+1==m) (j==0) (j+1==n) (by simp; omega) (by simp; omega)
  rw [cell_in _ _ _ hi hj]
  refine le_trans c (Nat.add_le_add (Nat.add_le_add (Nat.add_le_add (Nat.add_le_add le_rfl ?_) ?_) ?_) ?_)
  · split
    · omega
    · rename_i z
      simp at z
      rw [show i=i-1+1 by omega,cell_in _ _ _ (by omega) hj]
      apply le_trans _ (vlow _ _ _ _ _)
      simp only [residue,show i-1+1=i by omega]
      exact le_of_eq (by congr 1; omega)
  · split
    · omega
    · rename_i z
      simp at z
      rw [cell_in _ (i+1) j (by omega) hj]
      apply le_trans _ (vlow _ _ _ _ _)
      exact le_of_eq (by unfold residue; dsimp only; congr 1; omega)
  · split
    · omega
    · rename_i z
      simp at z
      rw [show j=j-1+1 by omega,cell_in _ _ _ hi (by omega)]
      apply le_trans _ (hlow _ _ _ _ _)
      exact le_of_eq (by unfold residue; dsimp only; congr 1; omega)
  · split
    · omega
    · rename_i z
      simp at z
      rw [cell_in _ i (j+1) hi (by omega)]
      apply le_trans _ (hlow _ _ _ _ _)
      exact le_of_eq (by unfold residue; dsimp only; congr 1; omega)
#print axioms legal
end RectangleAudit.Paint

