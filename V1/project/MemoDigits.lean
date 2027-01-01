import MemoCharge
namespace RectangleAudit.Double.Rapid
open StripGeneral.Rectangle Band CutData Pack Transfer
noncomputable section
set_option Elab.async false
set_option maxHeartbeats 4000000

def payload (r : Digits) : Int :=
  (Wide.val (Wide.layers 9) r : Int) +
  (1500*cell (r 0)+1500*cell (r 1)+1500*cell (r 2)+1500*cell (r 3)+
   1422*cell (r 4)+1128*cell (r 5)+840*cell (r 6)+630*cell (r 7)+348*cell (r 8)-(4476:Int))

def prev (r : Digits) (i : Nat) :=
  2 - (cell (r i) + cell (r (i-1)) + cell (r (i+1))) - need (r i)

def net (r : Digits) (i : Nat) := (cell (r i):Int) - prev r i

def bonusA (m : Nat) (d : Digits) :=
  payload d + Overlap.gap m 0 * net d 5 + Overlap.gap m 1 * net d 6 +
    Overlap.gap m 2 * net d 7 + Overlap.gap m 3 * net d 8
def bonusB (m : Nat) (d : Digits) :=
  payload d + Overlap.gap m 4 * net d (m-10) + Overlap.gap m 5 * net d (m-11) +
    Overlap.gap m 6 * net d (m-12)

theorem payload_eq (s : State 9) : payload (enc s) = compactBook s := by
  simp only [payload,cell_enc,compactBook,Weighted.V]
  rfl

theorem prev_eq (s : State 9) {i : Nat} (lo : 0 < i) (hi : i < 9) :
    prev (enc s) i = prior s ⟨i,hi⟩ := by
  simp only [prev,cell_enc,need_enc,req,dif_pos hi,prior,cap,if_neg (by omega : i≠0)]
  simp only [value,dif_pos hi]

theorem bonusA_eq (m : Nat) (s : State 9) : bonusA m (enc s) = creditA m s := by
  simp only [bonusA,payload_eq,net,cell_enc,creditA,compactLoss,colA,backA]
  norm_num [prev_eq]
  ring

theorem bonusB_eq {m : Nat} (lo : 15 ≤ m) (hi : m ≤ 17) (s : State 9) :
    bonusB m (enc s) = creditB m s := by
  have e (i : Nat) (a : 10 ≤ i) (b : i ≤ 12) :
      prev (enc s) (m-i) = prior s ⟨m-i,by omega⟩ := prev_eq s (by omega) (by omega)
  unfold bonusB creditB
  simp only [payload_eq,net,cell_enc,compactLoss,colB,backB]
  norm_num [e,show m-1-9=m-10 by omega,show m-1-10=m-11 by omega,
    show m-1-11=m-12 by omega,show m-10<9 by omega,show m-11<9 by omega,show m-12<9 by omega]
  ring

#print axioms bonusB_eq
end
end RectangleAudit.Double.Rapid
