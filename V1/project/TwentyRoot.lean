import TwentySeed
namespace RectangleAudit.Twenty
open Ledger StripGeneral.Rectangle Cut Diag Pruning Pruning.ReplayStep Pruning.ReplayData EarlyScan
noncomputable section
set_option maxHeartbeats 500000
theorem soundAt {bound : Int} {s t : Key} {u v e : Nat} {p : Int} {rel : ArcRel} {dest : Table Key}
    (full : Complete rel) (test : testRow (bound) dest (s,p) = true)
    (top : rel s.1 (left s.2.2 0) t.1 u)
    (bot : rel s.2.1 ((s.2.2.getLastD 0)%3) t.2.1 v)
    (central : Center (b9 s.2.1) (b9 s.1) s.2.2 t.2.2 e)
    (cap : p+(u:ℤ)+v+17*e ≤ bound) :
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
  simp only [pairTest, if_pos (show p+(u:ℤ)+v ≤ bound by omega)] at hp
  have hit := go_sound central cap hp
  obtain ⟨⟨q,w⟩,mem,he⟩ := List.any_eq_true.mp hit
  obtain ⟨eq,le⟩ := of_decide_eq_true he
  change q = t at eq
  subst q
  exact ⟨w,le,mem⟩


open Ledger Band Physical
theorem stepAt {h : Nat} {bound : Int} {dest : Table Key} (lo : 1 ≤ h) (f : Triple h) (hf : ok f) (p : Int)
    (test : testRow bound dest (pair Label.id f 1,p) = true)
    (hcap : p+charge (Label.adjusted Transfer.H) f ≤ bound) :
    Has dest (pair Label.id f 2)
      (p+charge (Label.adjusted Transfer.H) f) := by

  have ids := test
  simp only [testRow,Bool.and_eq_true,decide_eq_true_eq] at ids
  have ta := ids.1.1
  have tb := ids.1.2.1
  have hp := Transfer.ordinary
  obtain ⟨topPos,top⟩ := real_move hp f hf false
  obtain ⟨botPos,bot⟩ := real_move hp f hf true
  obtain ⟨le,re⟩ := Narrow.ends1 Label.id f (by omega)
  rw [← le] at top
  rw [← re] at bot
  have centerHit := center_step Label.id f hf
  rw [← Label.inner_of_id (seq f true 2) tb,← Label.inner_of_id (seq f false 2) ta] at centerHit
  have hc := center3 f hf
  have eq : p+charge (Label.adjusted Transfer.H) f =
      p+((movement Transfer.H f false).toNat : ℤ)+(movement Transfer.H f true).toNat+
        17*(center (cells f) h 1).toNat := by
    rw [account3]; omega
  rw [eq] at hcap ⊢
  exact soundAt (Label.complete Transfer.H) test top bot centerHit hcap



variable {w : Nat}
theorem expensive (x : B 2 w) (hx : Legal x) (rev : Bool) (k : Nat)
    (lk : 1 ≤ k) (hk : k<w) : -43 < (Cone.walk x rev).cost k := by
  let t := Cone.walk x rev
  by_contra! low
  have c : t.cost 1 ≤ -43 := (Cone.increasing x hx rev lk hk).trans low
  have q : Has start (t.key 0) (t.cost 0) := by
    have z : t.cost 0 ≤ -43 := (Cone.increasing x hx rev (by omega : 0 ≤ k) hk).trans low
    unfold t Cone.walk at z ⊢
    rw [← cost0 _ _ _ _ (by omega)] at z ⊢
    rw [← key0]
    exact seed _ (viable_front x hx rev) z
  obtain ⟨p,hp,mem⟩ := q
  let f := triple x rev 0
  have hw : 0+1 < w := by omega
  have hf : ok f := cross3 x hx rev 0 hw
  have l : pair Label.id f 1 = t.key 0 := mapped_key _ _ _ _ 0 hw 0 (by decide)
  have d : charge (Label.adjusted Transfer.H) f = t.delta 0 := charge_eq _ _ _ _ _ hw
  rw [Track.advance t 0 hw] at c
  rw [← l] at mem
  have a := List.all_eq_true.mp gone _ mem
  obtain ⟨_,_,bad⟩ := stepAt (by decide : 1 ≤ 2) f hf p a (by omega)
  exact List.not_mem_nil bad

theorem lower20 (hn : 470 ≤ 9+w+9) : target 20 (9+w+9) ≤ G 20 (9+w+9) := by
  obtain ⟨x,hx,eq⟩ := ((weight_iff (m:=9+2+9) (n:=9+w+9) _).mp rfl).2
  by_contra! he
  obtain ⟨i,j,il,jl,len,_,good⟩ := Stationary.long_locate (h:=2) (w:=w)
    Transfer.closed Transfer.free x hx (by decide) hn (eq.trans_lt he)
  let l := Cone.walk x false
  let r := Cone.walk x true
  have hl := expensive x hx false i (by omega) (by omega)
  have hr := expensive x hx true j (by omega) (by omega)
  refine not_lt_of_ge ?_ (eq.trans_lt he)
  refine Closure.exclude 20 (9+w+9) (wt x) _ rfl (l.cost i) (r.cost j) ?_
    (fun _ => ⟨hl,hr⟩) (fun h => by omega) (fun h => by omega)
  simp only [l,r,Cone.walk,Track.cost,Bool.false_eq_true,if_false,if_true]
  rw [show w-1-j=i by omega]
  exact Ledger.budget x hx i j len _ _
    (cut_both x hx Label.id (Label.adjusted Transfer.H) i j len good)
#print axioms lower20
end
end RectangleAudit.Twenty

