import MemoF17Cost
import MemoF17Cuts
import MemoF17Chain
import Audit17
set_option Elab.async false
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
namespace RectangleAudit.Fine.H17
open StripGeneral.Rectangle Band Pack Transfer Double
noncomputable section

theorem proved (n : Nat) (hn : 470 ≤ n) : G 17 n = target 17 n := by
  let T := Memo.table (m:=17) verified17
  exact weight470 (by decide) (by decide) T (cuts_ok T verified17.terminal stitched) valid toll surplus hn
#print axioms proved
end
end RectangleAudit.Fine.H17
