import FreeChain
import EndLink
import FreeStart
import FreeEnd

namespace RectangleAudit.Transfer
open StripGeneral.Rectangle Band

noncomputable def free : Stationary.OpenBand where
  V := potential Pack.Free.layers
  start := start_open (M:=Pack.Free.layers) Pack.FreeStart.valid
  finish := end_open (M:=Pack.Free.layers) Pack.FreeEnd.valid
  step s t a := by
    have b := Pack.Free.monotone a
    rw [one_mul,add_comm (D t)] at b
    exact b

theorem real_free {h w : Nat} (x : Cut.B h w) (hx : Legal x) (lo : 1 ≤ h) (hi : h ≤ 45) :
    -4 ≤ Ledger.freeSide (Ledger.cells x) h 0 8 9 ∧
    -4 ≤ Ledger.freeSide (Ledger.cells x) h (9+w) (8+w+1) (8+w) :=
  Free.bounds free.table.toProof x hx lo hi

#print axioms free
#print axioms real_free
end RectangleAudit.Transfer
