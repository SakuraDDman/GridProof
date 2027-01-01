import MemoFinePiece
import MemoF17Spec
import JoinedAll
set_option Elab.async false
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
namespace RectangleAudit.Fine.H17
open StripGeneral.Rectangle Band Pack Transfer Double
noncomputable section


theorem stitched : checkCuts edges 17 (ending 17) = true := joined17
#print axioms stitched
end
end RectangleAudit.Fine.H17
