import From19
namespace RectangleAudit.Facing
open StripGeneral.Rectangle Cut Pack Diag
noncomputable section
abbrev Panel := Board 11 18
def pinch (b : Panel) : Panel := fun j i =>
  if j.val < 9 then b j i else if j.val=9 then
    ⟨min (2-(b 8 i).val) (b 9 i).val,by omega⟩ else 2

theorem kept (b : Panel) (i j : Nat) (hj : j ≤ 9) :
    Corner.cell (pinch b) i j = Corner.cell b i j := by
  by_cases h : i=0 ∨ j=0 ∨ 11 < i
  · rw [cell_out _ _ _ (by omega),cell_out _ _ _ (by omega)]
  obtain ⟨u,rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : i ≠ 0)
  obtain ⟨v,rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : j ≠ 0)
  rw [cell_in _ _ _ (by omega) (by omega),cell_in b _ _ (by omega) (by omega)]
  simp [pinch,show v<9 by omega]

theorem tenth (b : Panel) (i : Nat) (hi : i < 11) :
    Corner.cell (pinch b) (i+1) 10 =
    min (2-Corner.cell b (i+1) 9) (Corner.cell b (i+1) 10) := by
  rw [cell_in _ i 9 hi (by decide),cell_in b i 8 hi (by decide),cell_in b i 9 hi (by decide)]
  rfl

theorem legal (b : Panel) (hb : Legal b) : Legal (pinch b) := by
  apply legal_of_cells
  intro i j hi hj
  have full (k : Nat) (l : 10 ≤ k) (u : k<18) :
      Corner.cell (pinch b) (i+1) (k+1) = 2 := by
    rw [cell_in _ i k hi u]
    simp [pinch,show ¬ k<9 by omega,show ¬k=9 by omega]
  by_cases e : 10 ≤ j
  · have := full j e hj; omega
  by_cases d : j=9
  · subst j; rw [show (9:Nat)+2=10+1 by decide, full 10 le_rfl (by decide)]; omega
  have z := Corner.cross b hb i j hi hj
  rw [kept _ _ _ (by omega),kept _ _ _ (by omega),kept _ _ _ (by omega),kept _ _ _ (by omega)]
  by_cases f : j=8
  · subst j; norm_num at z ⊢; rw [tenth _ i hi]; omega
  rw [kept _ _ _ (by omega)]
  exact z

def digit (b : Panel) (i : Nat) :=
  if i<9 then base (Corner.cell (pinch b) (i+1) 10) + Corner.cell b (i+1) 9 else 0

theorem info (b : Panel) (i : Nat) (hi : i<9) :
    digit b i < 6 ∧ cell (digit b i) = Corner.cell (pinch b) (i+1) 10 ∧
      need (digit b i) = Corner.cell b (i+1) 9 := by
  rw [digit,if_pos hi]
  apply Transfer.pair
  rw [tenth _ _ (by omega)]
  have := Corner.cell_le b (i+1) 9
  omega

theorem face (b : Panel) : Interface (pinch b) (digit b) := by
  refine ⟨fun i hi => (info b i hi).1,fun i hi => ?_,fun i hi => (info b i hi).2.1,?_⟩
  · simp [digit,show ¬i<9 by omega]
  intro i hi
  rw [(info b i hi).2.2,kept _ _ _ le_rfl]
#print axioms legal
#print axioms face
end
end RectangleAudit.Facing

