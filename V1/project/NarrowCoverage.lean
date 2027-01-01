import NarrowStep
import NarrowSeed
namespace RectangleAudit.Narrow
open StripGeneral.Rectangle Cut Physical Pruning Ledger CutData Band Filter Topology
noncomputable section
variable {w : Nat}
set_option maxHeartbeats 350000
theorem cover19 (x : B 1 w) (hx : Legal x) (rev : Bool)
    (k : Nat) (hk : k<w) :
    let t := Cone.walk x rev
    t.cost k ≤ -67 → Has (data (stage k)) (t.key k) (t.cost k) := by
  let t := Cone.walk x rev
  change t.cost k ≤ _ → Has _ (t.key k) (t.cost k)
  induction k with
  | zero =>
    unfold t Cone.walk
    rw [← cost0 _ _ _ _ (by omega),← key0]
    exact seed _ (viable_front x hx rev)
  | succ k ih =>
    intro hc
    let f := triple x rev k
    have hf : ok f := cross3 x hx rev k hk
    have delta : charge (Label.adjusted Transfer.H) f = t.delta k := charge_eq _ _ _ _ _ hk
    have e : 0 ≤ t.delta k := delta ▸ charge_nonneg Transfer.ordinary f hf
    rw [Track.advance t k hk] at hc ⊢
    obtain ⟨q,hq,mem⟩ := ih (by omega) (by omega)
    have l : pair Label.id f 1 = t.key k := mapped_key _ _ _ _ k hk 0 (by decide)
    have r : pair Label.id f 2 = t.key (k+1) := mapped_key _ _ _ _ k hk 1 (by decide)
    have hit := step19 (stage k) (stage_lt k) f hf q (by rw [l]; exact mem) (by omega)
    have nxt : (if stage k=10 then 6 else stage k+1)=stage (k+1) := by
      unfold stage; split_ifs <;> omega
    rw [nxt,r] at hit
    obtain ⟨z,u,v⟩ := hit
    exact ⟨z,by omega,v⟩

theorem affordable (x : B 1 w) (hx : Legal x) (rev : Bool)
    (k : Nat) (lk : 6 ≤ k) (hk : k<w) :
    let t := Cone.walk x rev
    (-69 : Int) ≤ t.cost k ∧ (t.cost k ≤ -67 → ∃ p, (t.key k,p) ∈ data (6+(k-6)%5)) := by
  let t := Cone.walk x rev
  by_cases c : t.cost k ≤ -67
  · obtain ⟨p,u,v⟩ := cover19 x hx rev k hk c
    rw [stage,if_neg (by omega : ¬k<6)] at v
    have a := List.all_eq_true.mp (List.all_eq_true.mp prices19 ((k-6)%5)
      (List.mem_range.mpr (by omega))) _ v
    exact ⟨le_trans (of_decide_eq_true a) u,fun _ => ⟨p,v⟩⟩
  exact ⟨by change -69 ≤ t.cost k; omega,fun b => (c b).elim⟩

#print axioms affordable
end
end RectangleAudit.Narrow
