import ConeExpand
namespace RectangleAudit.Cone
open StripGeneral.Rectangle Cut Pruning Pruning.ReplayStep Pruning.ReplayData Ledger Band Physical EarlyScan
noncomputable section
variable {h w : Nat}
set_option maxHeartbeats 4000000
def Cyclic (n k : Nat) (s : Key) (p : Int) :=
  -69 ≤ p ∧ ∃ v, ((s.1,s.2.1,v),(-69:Int)) ∈ sheet (k%5) ∧ s.2.2 = expand v n

theorem cyclic_step (lo : 46 ≤ h) (n k : Nat)
    (f : Triple h) (hf : ok f) (p : Int)
    (src : Cyclic n k (Cut.pair Label.id f 1) p)
    (cap : p+charge (Label.adjusted Transfer.H) f ≤ -67) :
    Cyclic n (k+1) (Cut.pair Label.id f 2) (p+charge (Label.adjusted Transfer.H) f) := by
  obtain ⟨floor,v,mem,word⟩ := src
  have chk := List.all_eq_true.mp (List.all_eq_true.mp fits_all (k%5)
    (List.mem_range.mpr (by omega))) _ mem
  simp only [fits,Bool.and_eq_true,decide_eq_true_eq] at chk
  obtain ⟨⟨_,len,rep,ta,tb,edge,l,r,_⟩,next⟩ := chk
  obtain ⟨_,u,b,g⟩ := expansion v len rep n
  obtain ⟨topPos,top⟩ := real_move Transfer.ordinary f hf false
  obtain ⟨botPos,bot⟩ := real_move Transfer.ordinary f hf true
  obtain ⟨le,re⟩ := inner_ends Label.id f (by omega)
  rw [← le,word,u] at top
  rw [← re,word,b] at bot
  have z := center_step Label.id f hf
  rw [← Label.inner_of_id (seq f true 2) tb,← Label.inner_of_id (seq f false 2) ta,word] at z
  have hc := center3 f hf
  rw [account3] at cap ⊢
  have exactWord := z.unique (by omega)
  simp only [Cut.pair,show (1:Nat)+1=2 by decide] at edge l r next
  rw [g _ _ edge] at exactWord
  unfold arcEntry at l r
  have lt := Label.complete Transfer.H _ _ _ _ top (by omega)
  have rt := Label.complete Transfer.H _ _ _ _ bot (by omega)
  have pass := List.all_eq_true.mp (List.all_eq_true.mp next _ lt) _ rt
  dsimp only at pass
  rw [if_pos (by omega),decide_eq_true_eq,show (k%5+1)%5=(k+1)%5 by omega] at pass
  exact ⟨by omega,_,pass,exactWord⟩
#print axioms cyclic_step
end
end RectangleAudit.Cone

