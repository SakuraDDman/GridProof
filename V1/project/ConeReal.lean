import ConeSound
import ConeStart
namespace RectangleAudit.Cone
open StripGeneral.Rectangle Cut Pruning Pruning.ReplayStep Ledger Band Physical
noncomputable section
variable {h w : Nat}
set_option maxHeartbeats 3000000
theorem real_end (lo : 46 ≤ h) (r j : Nat) (hr : r < 4) (hj : j < 4)
    (f : Triple h) (hf : ok f) (p : Int)
    (src : FoundEnd (layer r j) (5-j) (Cut.pair Label.id f 1) p)
    (cap : p+charge (Label.adjusted Transfer.H) f ≤ -43) :
    FoundEnd (layer r (j+1)) (5-(j+1)) (Cut.pair Label.id f 2)
      (p+charge (Label.adjusted Transfer.H) f) := by
  obtain ⟨q,mem,qa,qb,qt,qr,qp⟩ := src
  have test := List.all_eq_true.mp (List.all_eq_true.mp
    (List.all_eq_true.mp ordinary_checked r (List.mem_range.mpr hr)) j
      (List.mem_range.mpr hj)) q mem
  have ids := test
  simp only [testEnd,Bool.and_eq_true,decide_eq_true_eq,qa,qb] at ids
  have ta := ids.1.1
  have tb := ids.1.2.1
  obtain ⟨topPos,top⟩ := real_move Transfer.ordinary f hf false
  obtain ⟨botPos,bot⟩ := real_move Transfer.ordinary f hf true
  obtain ⟨le,re⟩ := inner_ends Label.id f (by omega)
  have flip (s : Word) : left s.reverse 0 = s.getLastD 0 % 3 := by
    induction s using List.reverseRecOn with
    | nil => rfl
    | append_singleton l x _ => simp [left]
  rw [← le] at top
  rw [← re,← flip] at bot
  have z := center_step Label.id f hf
  rw [← Label.inner_of_id (seq f true 2) tb,← Label.inner_of_id (seq f false 2) ta] at z
  have hc := center3 f hf
  have eq : p+charge (Label.adjusted Transfer.H) f =
      p+((movement Transfer.H f false).toNat : ℤ)+(movement Transfer.H f true).toNat+
        17*(center (cells f) h 1).toNat := by
    rw [account3]; omega
  rw [eq] at cap ⊢
  rw [show 5-j=4-j+1 by omega] at qt qr
  rw [show 5-(j+1)=4-j by omega]
  exact one_end (Label.complete Transfer.H) test qa qb qt qr qp top bot z
    (by simp [Cut.pair,word]) (by simp [Cut.pair,word]; omega) cap
#print axioms real_end
end
end RectangleAudit.Cone

