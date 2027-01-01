import MemoF15Cost
import MemoF15Cuts
import MemoF15Chain
import Audit15
set_option Elab.async false
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
namespace RectangleAudit.Fine.H15
open StripGeneral.Rectangle Band Pack Transfer Double
noncomputable section

theorem proved (n : Nat) (hn : 470 ≤ n) : G 15 n = target 15 n := by
  let T := Memo.table (m:=15) verified15
  exact weight470 (by decide) (by decide) T (cuts_ok T verified15.terminal stitched) valid toll surplus hn
#print axioms proved
end
end RectangleAudit.Fine.H15
