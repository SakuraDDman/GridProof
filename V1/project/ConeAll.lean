import ConeCyclic
namespace RectangleAudit.Cone
open StripGeneral.Rectangle Cut Physical Pruning Pruning.ReplayData
noncomputable section
variable {h w : Nat}
set_option maxHeartbeats 4000000
theorem cyclic_long (lo : 46 ≤ h) (hm : (9+h+9)%5=4) (x : B h w)
    (hx : Legal x) (rev : Bool) (k : Nat) (lk : 6 ≤ k) (hk : k<w)
    (cap : (walk x rev).cost k ≤ -67) :
    -69 ≤ (walk x rev).cost k ∧ ∃ u ∈ Meeting.phases,
      u.1=(k-6)%5 ∧ project ((walk x rev).key k) ∈ u.2 := by
  let n := (h-6)/5
  let t := walk x rev
  have all : ∀ j, j ≤ k → Cyclic n j (t.key j) (t.cost j) := by
    intro j hj
    induction j with
    | zero =>
      have z := start_long lo x hx rev k (by omega) hk (by simpa [limit,hm] using cap)
      have cyc : (view (t.key 0).2.2).cyc=true := (z.1 hm).1
      have hit : matchesEnd (safeEnds 4) (view (t.key 0).2.2) (t.key 0).1
          (t.key 0).2.1 (t.cost 0) = true := by
        have e := z.2
        rw [hm] at e
        exact e
      simp only [matchesEnd,List.any_eq_true,decide_eq_true_eq] at hit
      obtain ⟨q,m,a,b,c,_,p⟩ := hit
      have test := of_decide_eq_true (List.all_eq_true.mp fits_start q m)

      rw [a,b,c] at test
      have len : (t.key 0).2.2.length=h := by simp [t,walk,Track.key,word]
      exact ⟨test.1.symm.trans_le p,_,test.2.2,cycle_expand _ cyc n (by unfold n; omega)⟩
    | succ j ih =>
      have hjw : j+1 < w := by omega
      let f := triple x rev j
      have hf : ok f := cross3 x hx rev j hjw
      have l : Cut.pair Label.id f 1 = t.key j := mapped_key _ _ _ _ j hjw 0 (by decide)
      have b : Cut.pair Label.id f 2 = t.key (j+1) := mapped_key _ _ _ _ j hjw 1 (by decide)
      have d : charge (Label.adjusted Transfer.H) f = t.delta j := charge_eq _ _ _ _ _ hjw
      have c : t.cost (j+1) ≤ -67 := (increasing x hx rev hj hk).trans cap
      rw [Track.advance t j hjw,← d] at c ⊢
      rw [← b]
      exact cyclic_step lo n j f hf _ (by rw [l]; exact ih (by omega)) c
  obtain ⟨floor,v,m,word⟩ := all k le_rfl
  have chk := List.all_eq_true.mp (List.all_eq_true.mp fits_all (k%5)
    (List.mem_range.mpr (by omega))) _ m
  simp only [fits,Bool.and_eq_true,decide_eq_true_eq] at chk
  obtain ⟨⟨_,len,rep,_,_,_,_,_,u,mu,phase,mem⟩,_⟩ := chk
  refine ⟨floor,u,mu,by omega,?_⟩
  change (t.key k).2.2.take 6 ∈ u.2
  rw [word,(expansion v len rep n).1]
  exact mem

theorem bound_all (lo : 46 ≤ h) : Bound h := by
  intro w x hx rev k lk hk
  refine ⟨ordinary_long lo x hx rev k (by omega) hk,?_⟩
  intro hm
  by_cases e : (walk x rev).cost k ≤ -67
  · have z := cyclic_long lo hm x hx rev k lk hk e
    exact ⟨z.1,fun _ => z.2⟩
  exact ⟨by omega,fun q => (e q).elim⟩
#print axioms bound_all
end
end RectangleAudit.Cone

