import Reduction
import Guard
import EarlyScanCases
import EarlyScanSound
import TripleCenter
namespace RectangleAudit.Cut
open StripGeneral.Rectangle Ledger Physical Pruning Pruning.ReplayData Band CutData
noncomputable section
variable {h : ℕ} {r : H}

def movement (r : H) (f : Triple h) (bot : Bool) : ℤ :=
  17*(D (seq f bot 3) + inner f bot 2) + potential (Label.adjusted r) (seq f bot 3)
    - potential (Label.adjusted r) (seq f bot 2)

theorem real_move (hp : OrdinaryPotential (Label.adjusted r))
    (f : Triple h) (hf : ok f) (bot : Bool) :
    0 ≤ movement r f bot ∧
    Label.arc r (Label.id (seq f bot 2)) (inner f bot 2) (Label.id (seq f bot 3))
      (movement r f bot).toNat := by
  obtain ⟨a,b⟩ := valid3 f hf bot
  have c : 0 ≤ movement r f bot := by
    have := hp _ _ a
    unfold movement
    omega
  refine ⟨c,_,_,rfl,rfl,a,?_,b,(Int.toNat_of_nonneg c).symm⟩
  unfold inner value
  split
  · exact Nat.le_of_lt_succ (Fin.isLt _)
  · omega

theorem account3 (r : H) (f : Triple h) :
    charge (Label.adjusted r) f =
    movement r f false + movement r f true + 17*center (cells f) h 1 := by
  unfold charge movement pots
  rw [← D_pair,← inner_pair,show (2:ℕ)+1=3 by rfl,show (1:ℕ)+1=2 by rfl]
  ring

theorem scan_step (lo : 21 ≤ 9+h+9) (hi : 9+h+9 ≤ 63)
    (hp : OrdinaryPotential (Label.adjusted r))
    (j : Fin 11) (f : Triple h) (hf : ok f) (p : ℤ)
    (src : (pair Label.id f 1,p) ∈ Early.layer (9+h+9) j.val)
    (hcap : p+charge (Label.adjusted r) f ≤ limit (9+h+9)) :
    Has (Early.layer (9+h+9) (j.val+1)) (pair Label.id f 2)
      (p+charge (Label.adjusted r) f) := by
  have ok := EarlyScan.allCases _ lo hi
  obtain ⟨ta,tb⟩ := EarlyScan.get_ids ok j.isLt src
  obtain ⟨topPos,top⟩ := real_move hp f hf false
  obtain ⟨botPos,bot⟩ := real_move hp f hf true
  obtain ⟨le,re⟩ := inner_ends Label.id f (by omega)
  rw [← le] at top
  rw [← re] at bot
  have centerHit := center_step Label.id f hf
  rw [← Label.inner_of_id (seq f true 2) tb,← Label.inner_of_id (seq f false 2) ta] at centerHit
  have hc := center3 f hf
  have eq : p+charge (Label.adjusted r) f =
      p+((movement r f false).toNat : ℤ)+(movement r f true).toNat+
        17*(center (cells f) h 1).toNat := by
    rw [account3]; omega
  rw [eq] at hcap ⊢
  exact EarlyScan.sound ok j.isLt (Label.complete r) src top bot centerHit hcap

def Initial (h : ℕ) (r : H) :=
  ∀ f : Front h, viable f → seedCost (Label.adjusted r) f ≤ limit (9+h+9) →
    Has (Early.layer (9+h+9) 0) (seedKey Label.id f) (seedCost (Label.adjusted r) f)

def checks (lo : 21 ≤ 9+h+9) (hi : 9+h+9 ≤ 63)
    (hp : OrdinaryPotential (Label.adjusted r)) (start : Initial h r) : Checks h where
  id := Label.id
  rest := Label.adjusted r
  ordinary := hp
  front := start
  next := scan_step lo hi hp

#print axioms real_move
#print axioms scan_step
#print axioms checks
end
end RectangleAudit.Cut
