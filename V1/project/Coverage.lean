import Ordinary
import Early
namespace RectangleAudit.Cut
open StripGeneral.Rectangle Ledger Physical Pruning Pruning.ReplayData Band CutData Finset
noncomputable section
variable {h w : ℕ}

structure Checks (h : ℕ) where
  id : Ids
  rest : H
  ordinary : OrdinaryPotential rest
  front : ∀ f : Front h, viable f → seedCost rest f ≤ limit (9+h+9) →
    Has (Early.layer (9+h+9) 0) (seedKey id f) (seedCost rest f)
  next : ∀ j : Fin 11, ∀ f : Triple h, ok f →
    ∀ p : ℤ, (pair id f 1,p) ∈ Early.layer (9+h+9) j.val →
    p + charge rest f ≤ limit (9+h+9) →
    Has (Early.layer (9+h+9) (j.val+1)) (pair id f 2) (p + charge rest f)

def stage (k : ℕ) := if k < 6 then k else 6+(k-6)%5
theorem stage_lt (k : ℕ) : stage k < 11 := by unfold stage; split <;> omega

theorem phase (m k : ℕ) :
    Early.layer m (stage k) = Early.layer m k ∧
    Early.layer m (stage k+1) = Early.layer m (k+1) := by
  by_cases e : k < 6
  · simp [stage,e]
  · have a : ¬stage k < 6 := by unfold stage; split <;> omega
    have b : (stage k - 6)%5=(k-6)%5 := by unfold stage; split <;> omega
    have c : (stage k+1-6)%5=(k+1-6)%5 := by unfold stage; split <;> omega
    simp only [Early.layer,if_neg e,if_neg a,if_neg (show ¬stage k+1<6 by omega),
      if_neg (show ¬k+1<6 by omega),b,c,and_self]

theorem coverage (C : Checks h) (x : B h w) (hx : Legal x) (rev : Bool)
    (k : ℕ) (hk : k<w) :
    let t := track x rev C.id C.rest
    t.cost k ≤ limit (9+h+9) →
    Has (Early.layer (9+h+9) k) (t.key k) (t.cost k) := by
  let t := track x rev C.id C.rest
  change t.cost k ≤ _ → Has _ (t.key k) (t.cost k)
  induction k with
  | zero =>
    unfold t
    rw [← cost0 _ _ _ _ (by omega),← key0]
    exact C.front _ (viable_front x hx rev)
  | succ k ih =>
    intro hc
    let f := triple x rev k
    have hf : ok f := cross3 x hx rev k hk
    have delta : charge C.rest f = t.delta k := charge_eq _ _ _ _ _ hk
    have e : 0 ≤ t.delta k := delta ▸ charge_nonneg C.ordinary f hf
    rw [Track.advance t k hk] at hc ⊢
    obtain ⟨q,hq,mem⟩ := ih (by omega) (by omega)
    have left : pair C.id f 1 = t.key k := mapped_key _ _ _ _ k hk 0 (by decide)
    have right : pair C.id f 2 = t.key (k+1) := mapped_key _ _ _ _ k hk 1 (by decide)
    have hit := C.next ⟨stage k,stage_lt k⟩ f hf q
      (by rw [left]; exact (phase (9+h+9) k).1.symm ▸ mem) (by omega)
    change Has (Early.layer _ (stage k+1)) _ _ at hit
    rw [(phase _ _).2,right] at hit
    obtain ⟨r,hr,hm⟩ := hit
    exact ⟨r,by omega,hm⟩

def EndBound (m k : ℕ) (s : Key) (p : ℤ) :=
  (m%5 ≠ 4 → -43 < p) ∧
  (m%5 = 4 → -69 ≤ p ∧ (p ≤ -67 →
    ∃ u ∈ Meeting.phases, u.1=(k-6)%5 ∧ project s ∈ u.2))

theorem finish (C : Checks h) (x : B h w) (hx : Legal x)
    (lo : 21 ≤ 9+h+9) (hi : 9+h+9 ≤ 63)
    (rev : Bool) (k : ℕ) (lk : 6 ≤ k) (hk : k<w) :
    let t := track x rev C.id C.rest
    EndBound (9+h+9) k (t.key k) (t.cost k) := by
  let t := track x rev C.id C.rest
  change EndBound _ k (t.key k) (t.cost k)
  constructor
  · intro hm
    have a : Early.layer (9+h+9) 6 = [] := by
      exact ReplayData.ordinary lo hi hm
    by_contra! low
    have e : ∀ j, 6 ≤ j → j<w → t.cost j ≤ -43 → False := by
      intro j hj
      induction hj with
      | refl =>
        intro hw l
        exact empty_impossible a (coverage C x hx rev 6 hw (by simpa [limit,hm] using l))
      | @step j hj ih =>
        intro hw l
        have r := charge_nonneg C.ordinary _ (cross3 x hx rev j hw)
        rw [charge_eq C.id C.rest x rev j hw] at r
        change 0 ≤ t.delta j at r
        rw [Track.advance t j hw] at l
        exact ih (by omega) (by omega)
    exact e k lk hk low
  · intro hm
    by_cases e : t.cost k ≤ -67
    · have ht := coverage C x hx rev k hk (by simpa [limit,hm] using e)
      rw [Early.layer,if_neg (by omega : ¬k<6)] at ht
      obtain ⟨q,hq,hmem⟩ := ht
      obtain ⟨price,p⟩ := (special lo hi hm).2 ((k-6)%5) (by omega) (_,q) hmem
      exact ⟨price.trans hq,fun _ => p⟩
    · exact ⟨by omega,fun a => (e a).elim⟩

end
end RectangleAudit.Cut
