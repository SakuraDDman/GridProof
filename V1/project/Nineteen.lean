import NarrowCoverage
namespace RectangleAudit.Narrow
open StripGeneral.Rectangle Cut Physical Pruning Ledger CutData Band Filter Topology
noncomputable section
variable {w : Nat}
set_option maxHeartbeats 350000
theorem selected_pair (a b : State 9) (h : (a,b) ∈ selected) :
    (Label.id a,Label.id (back a b)) ∈ pairs := by
  have t := all_pairs
  simp only [List.all_eq_true,decide_eq_true_eq] at t
  exact t (a,b) h

theorem compatible {i j : Nat} (hi : i < 5) (hj : j < 5)
    (a b : Pruning.ReplayData.Key × Int) (ma : a ∈ data (6+i)) (mb : b ∈ data (6+j))
    (hit : (a.1.1,b.1.1) ∈ pairs) : (31+i+j)%5=4 := by
  have t := joins
  simp only [List.all_eq_true,List.mem_range,decide_eq_true_eq] at t
  exact t i hi j hj a ma b mb hit

theorem lower19 (hn : 470 ≤ 9+w+9) : target 19 (9+w+9) ≤ G 19 (9+w+9) := by
  obtain ⟨x,hx,eq⟩ := ((weight_iff (m:=9+1+9) (n:=9+w+9) _).mp rfl).2
  by_contra! he
  obtain ⟨i,j,il,jl,len,_,good⟩ := Stationary.long_locate (h:=1) (w:=w)
    Transfer.closed Transfer.free x hx (by decide) hn (eq.trans_lt he)
  let l := Cone.walk x false
  let r := Cone.walk x true
  obtain ⟨a,b⟩ := affordable x hx false i il (by omega)
  obtain ⟨c,d⟩ := affordable x hx true j jl (by omega)
  refine (not_lt_of_ge ?_ (eq.trans_lt he))
  refine Closure.exclude 19 (9+w+9) (wt x) _ rfl (l.cost i) (r.cost j) ?_
    (fun h => (h rfl).elim) (fun _ => ⟨a,c⟩) ?_
  · simp only [Track.cost,Bool.false_eq_true,if_false,if_true]
    rw [show w-1-j=i by omega]
    exact Ledger.budget x hx i j len _ _
      (cut_both x hx Label.id (Label.adjusted Transfer.H) i j len good)
  · intro _ hl hr
    obtain ⟨p,mp⟩ := b hl
    obtain ⟨q,mq⟩ := d hr
    have hit : (l.top i,r.top j) ∈ pairs := by
      change (Label.id (atStep x false false i),Label.id (atStep x true false j)) ∈ pairs
      rw [(aligned x false i j len).1,(aligned x false i j len).2]
      exact selected_pair _ _ (good false)
    have phase : (31+(i-6)%5+(j-6)%5)%5=4 := compatible (by omega) (by omega) _ _ mp mq hit
    omega
#print axioms lower19
end
end RectangleAudit.Narrow



