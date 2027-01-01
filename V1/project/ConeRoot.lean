import ConeExclude
import LongFree
import MiddleRoot
namespace RectangleAudit.Cone
open StripGeneral.Rectangle Ledger Physical Pruning Pruning.ReplayData Band CutData Cut Filter Topology
noncomputable section
variable {h w : Nat}
def Bound (h : Nat) := ∀ {w : Nat} (x : B h w), Legal x → ∀ rev k, 6 ≤ k → k < w →
    EndBound (9+h+9) k ((walk x rev).key k) ((walk x rev).cost k)

theorem halves (lo : 46 ≤ h) (endpoints : Bound h) (hn : 470 ≤ 9+w+9)
    (x : B h w) (hx : Legal x) (hw : wt x < target (9+h+9) (9+w+9)) :
    Nonempty (HalfCertificate (9+h+9) (9+w+9) (wt x)) := by
  obtain ⟨i,j,il,jl,len,zero,good⟩ := Stationary.long_locate Transfer.closed Transfer.free
    x hx (by omega) hn hw
  let l := track x false Label.id (Label.adjusted Transfer.H)
  let r := track x true Label.id (Label.adjusted Transfer.H)
  have h₁ : EndBound (9+h+9) i (l.key i) (l.cost i) := endpoints x hx false i il (by omega)
  have h₂ : EndBound (9+h+9) j (r.key j) (r.cost j) := endpoints x hx true j jl (by omega)
  refine ⟨⟨l.cost i,r.cost j,?_, fun hm => ⟨h₁.1 hm,h₂.1 hm⟩,
    fun hm => ⟨(h₁.2 hm).1,(h₂.2 hm).1⟩,?_⟩⟩
  · simp only [Track.cost,Bool.false_eq_true,if_false,if_true]
    rw [show w-1-j=i by omega]
    exact Ledger.budget x hx i j len _ _
      (cut_both x hx Label.id (Label.adjusted Transfer.H) i j len good)
  · intro hm hl hr
    obtain ⟨p,hp,ep,mp⟩ := (h₁.2 hm).2 hl
    obtain ⟨q,hq,eq,mq⟩ := (h₂.2 hm).2 hr
    refine ⟨p,hp,q,hq,_,mp,_,mq,?_,by omega⟩
    have hh : 6 ≤ h := by omega
    simp only [project,Track.key,prior,index,if_true,if_false,Bool.false_eq_true,take_word _ h _ _ hh]
    rw [show 9+w-j=10+i by omega,show 8+w-j=9+i by omega]
    exact match_board x hx hh (by omega) zero


theorem exact_bound (lo : 46 ≤ h) (ep : Bound h) (hn : 470 ≤ 9+w+9) :
    G (9+h+9) (9+w+9) = target (9+h+9) (9+w+9) := by
  by_cases gt : target (9+h+9) (9+w+9) ≤ G (9+h+9) (9+w+9)
  · exact le_antisymm (Pump.upper _ _ (by omega) (by omega)) gt
  obtain ⟨x,hx,eq⟩ := ((weight_iff (m:=9+h+9) (n:=9+w+9) _).mp rfl).2
  obtain ⟨c⟩ := halves lo ep hn x hx (eq.trans_lt (lt_of_not_ge gt))
  have b := Closure.exclude (9+h+9) (9+w+9) (wt x) _ rfl c.left c.right
    c.budget c.empty c.floor4 (by
      intro hm hl hr
      obtain ⟨p,hp,q,hq,a,ha,b,hb,t,e⟩ := c.cover hm hl hr
      exact e.trans (Meeting.residue p q a b hp hq ha hb t))
  exact (gt (eq ▸ b)).elim

theorem bound_root (m : Nat) (lo : 64 ≤ m) (ep : Bound (m-18)) (j : Nat) :
    Tendsto (fun n : Nat => (A m j n:ℝ) ^ (1/(n:ℝ))) atTop
      (𝓝 ((3+2*Real.sqrt 2 : ℝ) ^ (1/5 : ℝ))) := by
  apply root_from_weight m (by omega) _ j
  filter_upwards [eventually_ge_atTop 470] with n hn
  simpa only [show 9+(m-18)+9=m by omega,show 9+(n-18)+9=n by omega,target] using
    exact_bound (w:=n-18) (by omega) ep (by omega)

theorem ordinary_root (m : Nat) (lo : 21 ≤ m) (hm : m%5 ≠ 4) (j : Nat) :
    Tendsto (fun n : Nat => (A m j n:ℝ) ^ (1/(n:ℝ))) atTop
      (𝓝 ((3+2*Real.sqrt 2 : ℝ) ^ (1/5 : ℝ))) := by
  by_cases hi : m ≤ 63
  · exact middle_root m lo hi j
  apply bound_root m (by omega) _ j
  intro w x hx rev k lk hk
  exact ⟨ordinary_long (by omega) x hx rev k (by omega) hk,fun bad => by omega⟩
#print axioms halves
#print axioms ordinary_root
end
end RectangleAudit.Cone
