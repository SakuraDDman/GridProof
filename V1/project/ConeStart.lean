import ConeInitial
import ConeDebt
import MiddleLower
namespace RectangleAudit.Cone
open StripGeneral.Rectangle Cut Diag Pruning Physical
noncomputable section
variable {h w : Nat}
abbrev walk (x : B h w) (rev : Bool) := track x rev Label.id (Label.adjusted Transfer.H)
theorem increasing (x : B h w) (hx : Legal x) (rev : Bool)
    {i j : Nat} (le : i ≤ j) (hj : j < w) :
    (walk x rev).cost i ≤ (walk x rev).cost j := by
  induction j,le using Nat.le_induction with
  | base => exact le_rfl
  | succ j l ih =>
    obtain ⟨_,_,_,_,fee⟩ := paid x hx rev j hj
    have := ih (by omega)
    unfold walk at *
    omega

theorem start_long (lo : 46 ≤ h) (x : B h w) (hx : Legal x) (rev : Bool)
    (k : Nat) (lk : 4 ≤ k) (hk : k < w)
    (cap : (walk x rev).cost k ≤ limit (9+h+9)) :
    let s := (walk x rev).key 0
    ((9+h+9)%5=4 → (view s.2.2).cyc=true ∧ (view s.2.2).dirty=false) ∧
    matchesEnd (safeEnds ((9+h+9)%5)) (view s.2.2) s.1 s.2.1 ((walk x rev).cost 0) = true := by
  have c := (increasing x hx rev (Nat.zero_le k) hk).trans cap
  have z : Covers (safeEnds ((9+h+9)%5)) (9+h+9) ((walk x rev).key 0) ((walk x rev).cost 0) := by
    unfold walk at c ⊢
    rw [← cost0 _ _ _ _ (by omega)] at c ⊢
    rw [← key0]
    exact cover witness all_valid lo _ (viable_front x hx rev) c
  refine ⟨z.1,z.2 ?_⟩
  unfold surcharge
  split
  · next bad =>
    obtain ⟨u,sub,b⟩ := conflict _ bad
    have e := conflict_cost (fun j => ((walk x rev).key j).2.2) (walk x rev).cost 0 4
      (fun i _ hi => paid x hx rev i (by omega)) u sub b
    exact e.trans ((increasing x hx rev lk hk).trans cap)
  · simpa using c
#print axioms start_long
end
end RectangleAudit.Cone
