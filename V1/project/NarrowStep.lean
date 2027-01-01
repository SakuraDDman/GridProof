import NarrowData
namespace RectangleAudit.Narrow
open Ledger StripGeneral.Rectangle Cut Diag Pruning Pruning.ReplayStep Pruning.ReplayData EarlyScan
noncomputable section
set_option maxHeartbeats 3000000
theorem ends1 {h : Nat} (id : Ids) (f : Triple h) (lo : 1 ≤ h) :
    ReplayStep.left (pair id f 1).2.2 0 = Band.inner f false 2 ∧
    ((pair id f 1).2.2.getLastD 0)%3 = Band.inner f true 2 := by
  obtain ⟨k,rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : h ≠ 0)
  constructor
  · rw [slice_pair id f 0,slice_step]
    simp only [ReplayStep.left,List.headD_cons,mod3]
    have e := Band.inner_cell f false 1
    simp only [Band.row,Bool.false_eq_true,if_false] at e
    change (cells f 9 1).toNat = Band.inner f false (1+1)
    rw [← e, Int.toNat_natCast]
  · simp only [pair,Physical.word,List.range_succ,List.map_append,List.map_cons,
      List.map_nil,List.getLastD_concat,mod3]
    have e := Band.inner_cell f true 1
    simp only [Band.row,if_true] at e
    rw [show 9+k.succ+8-9 = 9+k by omega] at e
    change (cells f (9+k) 1).toNat = Band.inner f true (1+1)
    rw [← e,Int.toNat_natCast]


theorem sound19 {s t : Key} {u v e : Nat} {p : Int} {rel : ArcRel} {dest : Table Key}
    (full : Complete rel) (test : testRow (-67) dest (s,p) = true)
    (top : rel s.1 (left s.2.2 0) t.1 u)
    (bot : rel s.2.1 ((s.2.2.getLastD 0)%3) t.2.1 v)
    (central : Center (b9 s.2.1) (b9 s.1) s.2.2 t.2.2 e)
    (cap : p+(u:ℤ)+v+17*e ≤ -67) :
    Has (dest) t (p+(u:ℤ)+v+17*e) := by
  have h := test
  simp only [testRow,Bool.and_eq_true,decide_eq_true_eq] at h
  obtain ⟨⟨_,_,cu,cv⟩,h⟩ := h
  have l : (t.1,u) ∈ (topEntry s).2 := full _ _ _ _ top (by
    change (u:ℤ) ≤ (topEntry s).1
    omega)
  have r : (t.2.1,v) ∈ (botEntry s).2 := full _ _ _ _ bot (by
    change (v:ℤ) ≤ (botEntry s).1
    omega)
  have hp := List.all_eq_true.mp (List.all_eq_true.mp h (t.1,u) l) (t.2.1,v) r
  simp only [pairTest, if_pos (show p+(u:ℤ)+v ≤ -67 by omega)] at hp
  have hit := go_sound central cap hp
  obtain ⟨⟨q,w⟩,mem,he⟩ := List.any_eq_true.mp hit
  obtain ⟨eq,le⟩ := of_decide_eq_true he
  change q = t at eq
  subst q
  exact ⟨w,le,mem⟩


open Ledger Band Physical
theorem step19 (j : Nat) (hj : j<11) (f : Triple 1) (hf : ok f) (p : Int)
    (src : (pair Label.id f 1,p) ∈ data j)
    (hcap : p+charge (Label.adjusted Transfer.H) f ≤ -67) :
    Has (data (if j=10 then 6 else j+1)) (pair Label.id f 2)
      (p+charge (Label.adjusted Transfer.H) f) := by
  have test := List.all_eq_true.mp (List.all_eq_true.mp push19 j (List.mem_range.mpr hj)) _ src
  have ids := test
  simp only [testRow,Bool.and_eq_true,decide_eq_true_eq] at ids
  have ta := ids.1.1
  have tb := ids.1.2.1
  have hp := Transfer.ordinary
  obtain ⟨topPos,top⟩ := real_move hp f hf false
  obtain ⟨botPos,bot⟩ := real_move hp f hf true
  obtain ⟨le,re⟩ := ends1 Label.id f (by omega)
  rw [← le] at top
  rw [← re] at bot
  have centerHit := center_step Label.id f hf
  rw [← Label.inner_of_id (seq f true 2) tb,← Label.inner_of_id (seq f false 2) ta] at centerHit
  have hc := center3 f hf
  have eq : p+charge (Label.adjusted Transfer.H) f =
      p+((movement Transfer.H f false).toNat : ℤ)+(movement Transfer.H f true).toNat+
        17*(center (cells f) 1 1).toNat := by
    rw [account3]; omega
  rw [eq] at hcap ⊢
  exact sound19 (Label.complete Transfer.H) test top bot centerHit hcap


#print axioms step19
end
end RectangleAudit.Narrow


