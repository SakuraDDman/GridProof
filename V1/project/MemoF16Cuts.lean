import MemoFinePiece
import MemoF16Spec
import JoinedAll
set_option Elab.async false
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
namespace RectangleAudit.Fine.H16
open StripGeneral.Rectangle Band Pack Transfer Double
noncomputable section


theorem stitched : checkCuts edges 16 (ending 16) = true := joined16
#print axioms stitched
end
end RectangleAudit.Fine.H16
