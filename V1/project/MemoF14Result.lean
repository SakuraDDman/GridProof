import MemoF14Cost
import MemoF14Cuts
import MemoF14Chain
import Audit14
set_option Elab.async false
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
namespace RectangleAudit.Fine.H14
open StripGeneral.Rectangle Band Pack Transfer Double
noncomputable section

theorem proved (n : Nat) (hn : 470 ≤ n) : G 14 n = target 14 n := by
  let T := assemble (m:=14) le_rfl (by decide) done14
  exact weight470 (by decide) (by decide) T (cuts_ok T done14.terminal stitched) valid toll surplus hn
#print axioms proved
end
end RectangleAudit.Fine.H14
