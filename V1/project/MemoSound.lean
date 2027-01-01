import MemoIndex
namespace RectangleAudit.Double.Memo
open StripGeneral.Rectangle Band Label CutData
noncomputable section
set_option Elab.async false

theorem hit {t : State 9} {a b : Nat} {ok : Nat → Bool} {xs : List Nat}
    (ha : a ≤ b) (hx : xs.all (fun w => tag (state w) == w%400000000) = true)
    (h : listed a (tag t) xs = true) (q : entries b ok xs = true) :
    ∃ w, price w ≤ a ∧ state w = t ∧ ok w = true := by
  induction xs with
  | nil => simp [listed] at h
  | cons w ws ih =>
    simp only [List.all_cons,Bool.and_eq_true,beq_iff_eq] at hx
    rw [listed] at h
    split at h
    · contradiction
    next hw =>
      rw [entries,if_neg (by omega : ¬ b < price w)] at q
      simp only [Bool.and_eq_true] at q
      obtain ⟨q₁,q₂⟩ := q
      simp only [Bool.or_eq_true] at h
      rcases h with he|he
      · exact ⟨w,by omega,tag_unique (hx.1.trans (beq_iff_eq.mp he)),q₁⟩
      exact ih hx.2 he q₂

theorem found {s t : State 9} {b : Nat} {ok : Nat → Bool} {I : Index}
    (hv : valid I = true) (adj : adjacent s t) (cheap : toll s t ≤ (b:Int))
    (q : query (tag s) b ok I = true) :
    ∃ w, (price w:Int) ≤ toll s t ∧ state w = t ∧ ok w = true := by
  induction I with
  | nil => simp [query] at q
  | node k n xs l r il ir =>
    simp only [valid,Bool.and_eq_true] at hv
    rw [query] at q
    split at q
    next hk =>
      simp only [Bool.and_eq_true] at q
      obtain ⟨hn,hq⟩ := q
      have hn' := of_decide_eq_true hn
      have safe' := hv.1.1
      simp only [safe,Bool.and_eq_true,beq_iff_eq] at safe'
      have e : recover k = s := tag_unique (safe'.1.1.trans hk.symm)
      have cert := safe'.2
      rw [e] at cert
      have a := exit_found adj cert (by omega)
      simp only [fit,unpack_adj adj] at a
      obtain ⟨w,hw,eq,h⟩ := hit (by omega) safe'.1.2 a hq
      have := toll_nn adj
      exact ⟨w,by omega,eq,h⟩
    split at q
    · exact il hv.1.2 q
    exact ir hv.2 q

theorem cover {I : Index} {m L : Nat} {src dst : Catalog} (lo : 14 ≤ m) (hi : m ≤ 17)
    (hv : valid I = true) (h : pass I m L src dst = true) {p q : Duo}
    (bd : atPrice L dst q ≤ (L:Int)+1) (u : atPrice L src p ≤ L) (step : hop m p q) :
    atPrice L dst q ≤ atPrice L src p + delta m p q := by
  unfold atPrice at u ⊢
  cases e : src.lookup (keyOf p) with
  | none => simp [e] at u
  | some v =>
    have a := Catalog.check_get h e
    simp only [node,Bool.and_eq_true,beq_iff_eq] at a
    rw [key_injective a.1.1.2] at a
    have ok := a.1.2
    simp only [aligned,List.all_eq_true,decide_eq_true_eq] at ok
    change atPrice L dst q ≤ (v:Int) + delta m p q
    by_cases expensive : L < (v:Int) + delta m p q
    · omega
    have hp : matched m p := fun i => ok i (by simp)
    have x := delta_toll lo hi hp step
    have y := toll_nn step.2.2.1
    obtain ⟨w,hw,ew,hw'⟩ := found hv step.2.1 (by omega) a.2
    obtain ⟨z,hz,ez,hz'⟩ := found hv step.2.2.1 (by omega) hw'
    have j : joins m p q = true := by
      simp only [joins,aligned,Bool.and_eq_true,decide_eq_true_eq,List.all_eq_true]
      exact ⟨⟨fun i _ => hp i,fun i _ => step.1 i⟩,step.2.2.2⟩
    simpa only [ew,ez,Prod.mk.eta,test,j,if_true,decide_eq_true_eq,shortFare_eq,compact_eq,delta] using hz'
#print axioms cover
end
end RectangleAudit.Double.Memo

