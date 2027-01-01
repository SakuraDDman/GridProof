import MemoFetch
namespace RectangleAudit.Double.Rapid
open StripGeneral.Rectangle Band Label CutData
noncomputable section
set_option Elab.async false
set_option maxHeartbeats 3000000
theorem fromRapid {I : Tree} {m L : Nat} {src dst : Catalog} (lo : 15 ≤ m) (hi : m ≤ 17)
    (hv : valid m I = true) (h : pass I m L src dst = true) : Memo.Rule m L src dst := by
  constructor
  · intro p
    unfold atPrice
    cases e : src.lookup (keyOf p) with
    | none => simp
    | some v =>
      have a := Catalog.check_get h e
      simp only [check,Bool.and_eq_true,decide_eq_true_eq] at a
      simp only [Option.getD_some]
      omega
  intro p q bd u step
  unfold atPrice at u ⊢
  cases e : src.lookup (keyOf p) with
  | none => simp [e] at u
  | some v =>
    change atPrice L dst q ≤ (v:Int) + delta m p q
    by_cases expensive : L < (v:Int) + delta m p q
    · omega
    have a := Catalog.check_get h e
    have bound := tag_bound p.2
    have l : keyOf p / 400000000 = tag p.1 := by unfold keyOf; omega
    have r : keyOf p % 400000000 = tag p.2 := by unfold keyOf; omega
    simp only [check,Bool.and_eq_true,l,r] at a
    have hp := (seam_iff lo hi p).mp a.1.2
    have x := delta_toll (by omega) hi hp step
    have y := toll_nn step.2.2.1
    obtain ⟨fa,_,xs,hfa,_,left,ha⟩ := fetch_ok hv a.2
    obtain ⟨_,fb,ys,_,hfb,right,hb⟩ := fetch_ok hv ha
    obtain ⟨i,ei,pi,wi,_,hi'⟩ := find_exit left step.2.1 (by omega) (le_refl _) hb
    obtain ⟨j,ej,_,_,wj,hj⟩ := find_exit right step.2.2.1 (by omega) (Nat.sub_le _ _) hi'
    exact test_ok lo hi step bd hfa hfb ei ej wi wj hj

def left : Tree → Tree
 | .nil => .nil
 | .node _ _ _ _ _ l _ => l
def right : Tree → Tree
 | .nil => .nil
 | .node _ _ _ _ _ _ r => r
def center (m : Nat) : Tree → Bool
 | .nil => true
 | .node k n a d xs _ _ => safe m k n a d xs

theorem merge {m : Nat} (c : Tree) (hl : valid m (left c) = true)
    (hr : valid m (right c) = true) (hc : center m c = true) : valid m c = true := by
  cases c with
  | nil => rfl
  | node k n a d xs l r =>
    simp only [left] at hl
    simp only [right] at hr
    simp only [center] at hc
    simp only [valid,hc,hl,hr,Bool.and_true]

#print axioms fromRapid
#print axioms merge
end
end RectangleAudit.Double.Rapid
