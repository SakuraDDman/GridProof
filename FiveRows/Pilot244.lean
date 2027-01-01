import Backward
import Packed

/- Draft for kernel checking. No table or incoming-list assumptions. -/
namespace Grid.Encoding
set_option maxRecDepth 8192
set_option maxHeartbeats 8000000

theorem pilotPred : backwards 244 = [57591,57592,58320] := by
  decide +kernel

theorem pilotKey : 244 ∈ keys := by
  rw [keys,List.mem_filter,List.mem_range]
  decide +kernel

def pilotOK (i : Nat) :=
  decide (cert (i+2) 244 =
    Fast.shift (Fast.reduce (cert (i+1)) [57591,57592,58320]) (cost (colOf 244)))

theorem pilotBatch : (List.range 117).all pilotOK = true := by
  decide +kernel

theorem pilotStep (n : Nat) (lo : 1 ≤ n) (hi : n < 118) :
    cert (n+1) 244 = step (cert n) 244 := by
  rw [step,← backwards_eq 244 pilotKey,pilotPred]
  cases n with
  | zero => omega
  | succ i =>
    exact of_decide_eq_true (List.all_eq_true.mp pilotBatch i (List.mem_range.mpr (by omega)))

theorem pilotTies :
    cert 2 57591 = (9,2) ∧ cert 2 57592 = (9,1) ∧ cert 2 58320 = (10,3) ∧
    cert 3 244 = (10,3) ∧ cert 4 244 = (13,17) := by
  decide +kernel

#print axioms pilotStep
#print axioms pilotTies
end Grid.Encoding
