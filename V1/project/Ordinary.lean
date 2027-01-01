import Triple
import FreePath
namespace RectangleAudit.Cut
open StripGeneral.Rectangle Ledger Physical Pruning Pruning.ReplayData Band CutData Finset
noncomputable section
variable {h w : ℕ}

def OrdinaryPotential (rest : H) :=
  ∀ s t : State 9, adjacent s t →
    0 ≤ 17*(D t + z s t) + potential rest t - potential rest s

theorem valid3 (f : Triple h) (hf : ok f) (bot : Bool) :
    adjacent (seq f bot 2) (seq f bot 3) ∧ z (seq f bot 2) (seq f bot 3) ≤ inner f bot 2 := by
  have q (i : Fin 9) :
      (seq f bot 2).need i ≤ (vec f bot 3 i).val +
        if i.val = 8 then inner f bot 2 else 0 := by
    have a : Cross (col f 1) (col f 2) (col f 3) := by
      rw [inside f 0 (by decide),inside f 1 (by decide),inside f 2 (by decide)]
      exact hf
    have e := a (idx h bot i)
    have r := neighbor (col f 2) bot i
    dsimp only at r
    change cap (vec f bot 2) i - (vec f bot 1 i).val ≤ _
    unfold cap vec inner
    omega
  refine ⟨⟨?_,rfl⟩,?_⟩
  · intro i hi
    have := q i
    rw [if_neg (by omega : i.val ≠ 8)] at this
    exact this
  · have := q 8
    simp at this
    change (seq f bot 2).need 8 - (vec f bot 3 8).val ≤ _
    omega

theorem center3 (f : Triple h) (hf : ok f) :
    0 ≤ center (cells f) h 1 := by
  unfold center line transpose
  apply sum_nonneg
  intro i hi
  have him : 9+i < 9+h+9 := by have := mem_range.mp hi; omega
  have hix := mem_range.mp hi
  have him' : 9+i+1 < 9+h+9 := by omega

  have e := hf ⟨9+i,him⟩
  simp [excess,cells,List.getD_eq_getElem?_getD,value,
    him,him'] at e ⊢
  omega

theorem charge_nonneg {rest : H} (hp : OrdinaryPotential rest)
    (f : Triple h) (hf : ok f) : 0 ≤ charge rest f := by
  have a (bot : Bool) : 0 ≤ 17*(D (seq f bot 3) + inner f bot 2) +
      potential rest (seq f bot 3) - potential rest (seq f bot 2) := by
    obtain ⟨e,b⟩ := valid3 f hf bot
    have := hp _ _ e
    omega
  have := a false
  have := a true
  have := center3 f hf
  unfold charge pots
  rw [← D_pair,← inner_pair,show (2:ℕ)+1=3 by rfl,show (1:ℕ)+1=2 by rfl]
  omega

#print axioms charge_nonneg
end
end RectangleAudit.Cut

