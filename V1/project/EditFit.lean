import EditBlock
namespace RectangleAudit.Ribbon
open Ledger Pump
set_option maxHeartbeats 2500000
variable {m n s : Nat} {x : Plane} {u : Tile} {c : Int}
theorem outside (i j : Nat) (a : 2 ≤ i ∨ j < s ∨ s+4 ≤ j) :
    edit x s u i j = x i j := by unfold edit; split_ifs <;> first | rfl | omega

theorem no_drop (d : Input x s u c) (i j : Nat)
    (a : i > 0 ∨ j < s ∨ s+4 ≤ j ∨ (j=s ∧ u ≠ .C)) : x i j ≤ edit x s u i j := by
  by_cases h : 2 ≤ i ∨ j < s ∨ s+4 ≤ j
  · rw [outside i j h]
  have v := d.l0
  simp only [pattern,Prod.mk.injEq] at v
  by_cases ij : j=s
  · subst j
    rcases (show i=0 ∨ i=1 by omega) with rfl|rfl <;> cases u <;> simp [edit,p,v.1,v.2.1] at *
  unfold edit
  split_ifs <;> first | exact le_rfl | omega

theorem fit_edit (f : Fit x m n) (a : 6 ≤ s) (b : s+5<n) (h : 15 ≤ m)
    (d : Input x s u c) : Fit (edit x s u) m n := by
  intro i j hi hj
  by_cases inside : i≤1 ∧ s ≤ j ∧ j ≤ s+4
  · exact on_block f a b h d i j inside.1 inside.2.1 inside.2.2
  have same : edit x s u i j = x i j := outside i j (by omega)
  obtain ⟨v,w,z⟩ := f i j hi hj
  refine ⟨same.symm ▸ v,same.symm ▸ w,?_⟩
  by_cases risk : i=0 ∧ j=s-1 ∧ u=.C
  · obtain ⟨rfl,rfl,rfl⟩ := risk
    have prev : s-1-1=s-2 := by omega
    rw [same,d.left]
    unfold along transpose
    simp only [if_neg (show 0+1≠m by omega),if_neg (show s-1≠0 by omega),
      prev,show s-1+1=s by omega]
    rw [outside 0 (s-2) (by omega),outside 1 (s-1) (by omega),d.guard rfl]
    have := (f 1 (s-1) (by omega) (by omega)).1
    simp [edit,p]; omega
  rw [same]
  apply z.trans
  unfold along transpose
  refine add_le_add (add_le_add le_rfl (add_le_add ?_ ?_)) (add_le_add ?_ ?_)
  · split
    · exact le_rfl
    apply no_drop d; omega
  · split
    · exact le_rfl
    apply no_drop d; omega
  · split
    · exact le_rfl
    apply no_drop d; omega
  · split
    · exact le_rfl
    apply no_drop d
    by_cases e : u=.C
    · have : ¬(i=0 ∧ j=s-1) := fun z => risk ⟨z.1,z.2,e⟩
      omega
    by_cases z : j+1=s
    · exact Or.inr (Or.inr (Or.inr ⟨z,e⟩))
    omega
#print axioms fit_edit
end RectangleAudit.Ribbon


