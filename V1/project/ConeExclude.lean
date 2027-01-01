import ConeReal
namespace RectangleAudit.Cone
open StripGeneral.Rectangle Cut Physical Pruning
noncomputable section
variable {h w : Nat}
set_option maxHeartbeats 3000000

theorem ordinary_long (lo : 46 ≤ h) (x : B h w) (hx : Legal x) (rev : Bool)
    (k : Nat) (lk : 4 ≤ k) (hk : k < w) (hm : (9+h+9)%5 ≠ 4) :
    -43 < (walk x rev).cost k := by
  by_contra! cap
  let t := walk x rev
  let r := (9+h+9)%5
  have hr : r < 4 := by unfold r; omega
  have all : ∀ j, j ≤ 4 → FoundEnd (layer r j) (5-j) (t.key j) (t.cost j) := by
    intro j hj
    induction j with
    | zero =>
      have z := (start_long lo x hx rev k lk hk (by simpa [limit,hm] using cap)).2
      change matchesEnd (safeEnds r) (view (t.key 0).2.2) (t.key 0).1 (t.key 0).2.1 (t.cost 0) = true at z
      simp only [matchesEnd,List.any_eq_true,decide_eq_true_eq,(ends_view _).1,
        (ends_view _).2,List.take_take,min_eq_left (by decide : 5 ≤ 11)] at z
      exact z
    | succ j ih =>
      have hjw : j+1 < w := by omega
      let f := triple x rev j
      have hf : ok f := cross3 x hx rev j hjw
      have l : Cut.pair Label.id f 1 = t.key j := mapped_key _ _ _ _ j hjw 0 (by decide)
      have b : Cut.pair Label.id f 2 = t.key (j+1) := mapped_key _ _ _ _ j hjw 1 (by decide)
      have d : charge (Label.adjusted Transfer.H) f = t.delta j := charge_eq _ _ _ _ _ hjw
      have c : t.cost (j+1) ≤ -43 := (increasing x hx rev (by omega : j+1 ≤ k) hk).trans cap
      rw [Track.advance t j hjw,← d] at c ⊢
      rw [← b]
      exact real_end lo r j hr (by omega) f hf _ (by rw [l]; exact ih (by omega)) c
  obtain ⟨q,m,_⟩ := all 4 le_rfl
  exact List.not_mem_nil m
#print axioms ordinary_long
end
end RectangleAudit.Cone
