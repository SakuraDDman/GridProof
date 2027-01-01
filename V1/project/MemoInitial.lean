import MemoCharge
namespace RectangleAudit.Double.Rapid
open StripGeneral.Rectangle Band CutData
noncomputable section
set_option Elab.async false
set_option maxHeartbeats 1000000

def storedBase (m : Nat) (d : Catalog) (s : State 9) :=
  match d.lookup (bucketKey m s) with
  | some w => (w%400000000 == tag s) && decide (((w/400000000:Nat):Int) ≤ creditB m s)
  | none => false

def firstRow (m L : Nat) (d F : Catalog) (s : State 9) :=
  let l := groupBase m false s
  let rem := (L:Int) - compactBook s
  if rem<4478 then true else
    d.interval l (l+rem.toNat*400000000+399999999) (fun w =>
      let value := (F.lookup (tag s * 400000000 + w%400000000)).getD (L+1)
      decide ((value:Int) ≤ creditA m s + ((w/400000000:Nat):Int)))

theorem firstRow_ok {m L : Nat} {d F : Catalog} {p : Duo} (h : beginPair m p)
    (cheap : balance m p ≤ (L:Int)) (saved : storedBase m d p.2 = true)
    (pass : firstRow m L d F p.1 = true) : atPrice L F p ≤ balance m p := by
  have a := initial_book h.2.2
  have b := start_pair_price h
  have c := tag_bound p.2
  have eq : groupBase m true p.2 = groupBase m false p.1 := by
    unfold groupBase
    rw [same_profile h.1]
  simp only [firstRow,book_agrees,if_neg (by omega : ¬(L:Int)-book p.1<4478)] at pass
  unfold storedBase at saved
  split at saved
  next w e =>
    have t := interval_ok (k:=bucketKey m p.2)
      (by unfold bucketKey; rw [eq]; omega)
      (by unfold bucketKey; rw [eq,book_agrees]; omega) pass e
    simp only [Bool.and_eq_true,beq_iff_eq,decide_eq_true_eq] at saved
    simp only [decide_eq_true_eq,saved.1] at t
    unfold atPrice keyOf
    rw [← credit_eq]
    exact t.trans (add_le_add le_rfl saved.2)
  exact Bool.noConfusion saved

theorem initialOK {m L : Nat} {d F : Catalog}
    (cap : L ≤ 12854)
    (index : catalog17.all (fun w => storedBase m d (seedState w)) = true)
    (rows : catalog17.all (fun w => firstRow m L d F (seedState w)) = true)
    (p : Duo) (h : beginPair m p) (bound : atPrice L F p ≤ (L:Int)+1) :
    atPrice L F p ≤ balance m p := by
  by_cases cheap : balance m p ≤ (L:Int)
  · obtain ⟨a,b⟩ := all_initial h (by omega)
    exact firstRow_ok h cheap (start_cases b (ok:=storedBase m d) index)
      (start_cases a (ok:=firstRow m L d F) rows)
  omega
#print axioms initialOK
end
end RectangleAudit.Double.Rapid

