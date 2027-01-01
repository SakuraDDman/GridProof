import PinchBound
import EmptyCut
import SeamDone
namespace RectangleAudit
open StripGeneral.Rectangle Cut Physical Pruning Ledger Filter Topology
noncomputable section
variable {w : Nat}
set_option maxHeartbeats 1200000
theorem Facing.cost18 (x : B 0 w) (hx : Legal x) (rev : Bool)
    (k : Nat) (hk : k<w) : -43 < (Cone.walk (h:=0) (w:=w) x rev).cost k := by
  apply lt_of_lt_of_le _ (Cone.increasing x hx rev (Nat.zero_le k) hk)
  unfold Cone.walk
  rw [← cost0 _ _ _ _ (by omega)]
  exact Facing.initial18 Pack.Seam.joint _ (viable_front x hx rev)

theorem Facing.lower18 (hn : 470 ≤ 9+w+9) : target 18 (9+w+9) ≤ G 18 (9+w+9) := by
  obtain ⟨x,hx,eq⟩ := ((weight_iff (m:=9+0+9) (n:=9+w+9) _).mp rfl).2
  by_contra! he
  obtain ⟨i,j,il,jl,len,_,good⟩ := Stationary.empty_locate (h:=0) (w:=w)
    Transfer.closed x hx rfl hn (eq.trans_lt he)
  let l := Cone.walk (h:=0) (w:=w) x false
  let r := Cone.walk (h:=0) (w:=w) x true
  have hl := Facing.cost18 (w:=w) x hx false i (by omega)
  have hr := Facing.cost18 (w:=w) x hx true j (by omega)
  refine not_lt_of_ge ?_ (eq.trans_lt he)
  refine Closure.exclude 18 (9+w+9) (wt x) _ rfl (l.cost i) (r.cost j) ?_
    (fun _ => ⟨hl,hr⟩) (fun h => by omega) (fun h => by omega)
  simp only [l,r,Cone.walk,Track.cost,Bool.false_eq_true,if_false,if_true]
  rw [show w-1-j=i by omega]
  exact Ledger.budget (h:=0) (w:=w) x hx i j len _ _
    (cut_both (h:=0) (w:=w) x hx Label.id (Label.adjusted Transfer.H) i j len good)

theorem exact_from_18 (m n : Nat) (lo : 18 ≤ m) (hn : 470 ≤ n) :
    G m n = (2*m*n+2*m+2*n)/5 - (if m%5=4 ∧ n%5=4 then 1 else 0) := by
  by_cases hi : 19 ≤ m
  · exact exact_from_19 m n hi hn
  have e : m=18 := by omega
  subst m
  apply le_antisymm (Pump.upper 18 n (by omega) (by omega))
  simpa only [show 9+(n-18)+9=n by omega,target] using Facing.lower18 (w:=n-18) (by omega)
theorem root_from_18 (m : Nat) (lo : 18 ≤ m) (j : Nat) :
    Tendsto (fun n : Nat => (A m j n:ℝ) ^ (1/(n:ℝ))) atTop
      (𝓝 ((3+2*Real.sqrt 2 : ℝ) ^ (1/5 : ℝ))) := by
  apply root_from_weight m (by omega) _ j
  filter_upwards [eventually_ge_atTop 470] with n hn
  exact exact_from_18 m n lo hn

theorem optimal_from_18 (m : Nat) (lo : 18 ≤ m) :
    Tendsto (fun n : Nat => (A m 0 n:ℝ) ^ (1/(n:ℝ))) atTop
      (𝓝 ((3+2*Real.sqrt 2 : ℝ) ^ (1/5 : ℝ))) := root_from_18 m lo 0
#print axioms exact_from_18
#print axioms root_from_18
#print axioms optimal_from_18
end
end RectangleAudit



