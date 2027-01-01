import MemoFastProof
namespace RectangleAudit.Double.Rapid
open StripGeneral.Rectangle Band CutData
noncomputable section
set_option Elab.async false
set_option maxHeartbeats 3000000

def certifiedRow (m k n a d : Nat) (xs : List Nat) : Prop :=
  let s := recover k
  tag s = k ∧ (a:Int) ≤ feeA m s + 32768 ∧ (d:Int) ≤ feeB m s + 32768 ∧ supplies m s n xs

def complete (m : Nat) : Tree → Prop
 | .nil => True
 | .node k n a d xs l r => certifiedRow m k n a d xs ∧ complete m l ∧ complete m r
def headOK (m : Nat) : Tree → Prop
 | .nil => True
 | .node k n a d xs _ _ => certifiedRow m k n a d xs

theorem fromSafe {m k n a d : Nat} {xs : List Nat} (h : safe m k n a d xs = true) :
    certifiedRow m k n a d xs := by
  simp only [safe,Bool.and_eq_true,beq_iff_eq,decide_eq_true_eq] at h
  refine ⟨h.1.1.1,h.1.1.2,h.1.2,?_⟩
  intro t adj cheap
  have z := exit_found adj h.2 cheap
  simpa only [book_eq,toll,unpack_adj adj] using z

theorem fromValid {m : Nat} (c : Tree) (h : valid m c = true) : complete m c := by
  induction c with
  | nil => trivial
  | node k n a d xs l r il ir =>
    simp only [valid,Bool.and_eq_true] at h
    exact ⟨fromSafe h.1.1,il h.1.2,ir h.2⟩

theorem fuse {m : Nat} (c : Tree) (l : complete m (left c)) (r : complete m (right c))
    (mid : headOK m c) : complete m c := by
  cases c with
  | nil => trivial
  | node k n a d xs l' r' => exact ⟨mid,l,r⟩

theorem centerOK {m : Nat} (c : Tree) (h : center m c = true) : headOK m c := by
  cases c with
  | nil => trivial
  | node k n a d xs l r => exact fromSafe h

theorem available {s : State 9} {b m : Nat} {f : Nat → Nat → List Nat → Bool} {I : Tree}
    (hv : complete m I) (q : fetch (tag s) b f I = true) :
    ∃ (a d : Nat) (xs : List Nat), (a:Int) ≤ feeA m s + 32768 ∧ (d:Int) ≤ feeB m s + 32768 ∧
      supplies m s b xs ∧ f a d xs = true := by
  induction I with
  | nil => simp [fetch] at q
  | node k n a d xs l r il ir =>
    rw [complete] at hv
    rw [fetch] at q
    split at q
    next hk =>
      simp only [Bool.and_eq_true,decide_eq_true_eq] at q
      have u := hv.1
      simp only [certifiedRow] at u
      have e : recover k = s := Label.tag_unique (u.1.trans hk.symm)
      rw [e] at u
      refine ⟨a,d,xs,u.2.1,u.2.2.1,?_,q.2⟩
      intro t adj cheap
      exact u.2.2.2 t adj (by omega)
    split at q
    · exact il hv.2.1 q
    exact ir hv.2.2 q
theorem fromComplete {I : Tree} {m L : Nat} {src dst : Catalog} (lo : 15 ≤ m) (hi : m ≤ 17)
    (hv : complete m I) (h : pass I m L src dst = true) : Memo.Rule m L src dst := by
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
    obtain ⟨fa,_,xs,hfa,_,left,ha⟩ := available hv a.2
    obtain ⟨_,fb,ys,_,hfb,right,hb⟩ := available hv ha
    obtain ⟨i,ei,pi,wi,_,hi'⟩ := find_exit left step.2.1 (by omega) (le_refl _) hb
    obtain ⟨j,ej,_,_,wj,hj⟩ := find_exit right step.2.2.1 (by omega) (Nat.sub_le _ _) hi'
    exact test_ok lo hi step bd hfa hfb ei ej wi wj hj


#print axioms fromComplete
end
end RectangleAudit.Double.Rapid

