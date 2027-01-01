import MemoRapid
namespace RectangleAudit.Double.Rapid
open StripGeneral.Rectangle Band Label CutData
noncomputable section
set_option Elab.async false
set_option maxHeartbeats 3000000

def supplies (m : Nat) (s : State 9) (b : Nat) (xs : List Nat) :=
  ∀ t, adjacent s t → toll s t ≤ (b:Int) →
    listed m (toll s t).toNat (tag t) t xs = true

theorem fetch_ok {s : State 9} {b m : Nat} {f : Nat → Nat → List Nat → Bool} {I : Tree}
    (hv : valid m I = true) (q : fetch (tag s) b f I = true) :
    ∃ (a d : Nat) (xs : List Nat), (a:Int) ≤ feeA m s + 32768 ∧ (d:Int) ≤ feeB m s + 32768 ∧
      supplies m s b xs ∧ f a d xs = true := by
  induction I with
  | nil => simp [fetch] at q
  | node k n a d xs l r il ir =>
    simp only [valid,Bool.and_eq_true] at hv
    rw [fetch] at q
    split at q
    next hk =>
      simp only [Bool.and_eq_true,decide_eq_true_eq] at q
      have u := hv.1.1
      simp only [safe,Bool.and_eq_true,beq_iff_eq,decide_eq_true_eq] at u
      have e : recover k = s := tag_unique (u.1.1.1.trans hk.symm)
      rw [e] at u
      refine ⟨a,d,xs,u.1.1.2,u.1.2,?_,q.2⟩
      intro t adj cheap
      have h := exit_found adj u.2 (by omega)
      simpa only [unpack_adj adj,book_eq,toll] using h
    split at q
    · exact il hv.1.2 q
    exact ir hv.2 q

theorem find_exit {s t : State 9} {m b limit : Nat} {xs : List Nat} {ok : Nat → Bool}
    (supply : supplies m s limit xs) (adj : adjacent s t)
    (cheap : toll s t ≤ (b:Int)) (le : b ≤ limit) (q : walk b ok xs = true) :
    ∃ w, key w = tag t ∧ (price w:Int) ≤ toll s t ∧
      (winA w:Int) ≤ creditA m t + 32768 ∧ (winB w:Int) ≤ creditB m t + 32768 ∧
      ok w = true := by
  have h := supply t adj (by omega)
  clear supply
  have nn := toll_nn adj
  induction xs with
  | nil => simp [listed] at h
  | cons w ws ih =>
    rw [listed] at h
    split at h
    · contradiction
    next hl =>
      rw [walk,if_neg (by omega : ¬ b < price w)] at q
      simp only [Bool.and_eq_true] at q
      split at h
      next he =>
        simp only [Bool.and_eq_true,decide_eq_true_eq] at h
        exact ⟨w,he,by omega,h.1,h.2,q.1⟩
      exact ih q.2 h

theorem test_ok {m L v fa fb a b : Nat} {p q : Duo} {dst : Catalog}
    (lo : 15 ≤ m) (hi : m ≤ 17) (h : hop m p q)
    (bd : atPrice L dst q ≤ (L:Int)+1)
    (x : (fa:Int) ≤ feeA m p.1 + 32768) (y : (fb:Int) ≤ feeB m p.2 + 32768)
    (ea : key a = tag q.1) (eb : key b = tag q.2)
    (u : (winA a:Int) ≤ creditA m q.1 + 32768) (w : (winB b:Int) ≤ creditB m q.2 + 32768)
    (ok : test m L (tag p.1) (tag p.2) (v+fa+fb) dst a b = true) :
    atPrice L dst q ≤ (v:Int) + delta m p q := by
  simp only [test,ea,eb,compatible_ok lo hi h,if_true,Bool.or_eq_true,decide_eq_true_eq] at ok
  have c := credit_eq m q
  have f := fee_eq m p
  unfold delta
  unfold atPrice keyOf at bd ⊢
  omega

#print axioms test_ok
end
end RectangleAudit.Double.Rapid

