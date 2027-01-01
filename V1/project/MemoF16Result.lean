import MemoF16Cost
import MemoF16Cuts
import MemoF16Chain
import Audit16
set_option Elab.async false
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
namespace RectangleAudit.Fine.H16
open StripGeneral.Rectangle Band Pack Transfer Double
noncomputable section

theorem proved (n : Nat) (hn : 470 ≤ n) : G 16 n = target 16 n := by
  let T := Memo.table (m:=16) verified16
  exact weight470 (by decide) (by decide) T (cuts_ok T verified16.terminal stitched) valid toll surplus hn
#print axioms proved
end
end RectangleAudit.Fine.H16
