import Blocks13
import Rows13Part0
import Rows13Part1
import Rows13Part2
import Rows13Part3
import Rows13Part4
import Rows13Part5
import Rows13Part6
import Rows13Part7
namespace RectangleAudit.Thirteen
open Double (all3 lhsC rhsC rootC Catalog atPrice nextPhase)
noncomputable section
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
set_option Elab.async false
private theorem Rows13LL : (lhsC (lhsC seeds13)).all check13 = true := all3 (lhsC (lhsC seeds13)) Rows13Part0 Rows13Part1 (by decide +kernel)
private theorem Rows13LR : (rhsC (lhsC seeds13)).all check13 = true := all3 (rhsC (lhsC seeds13)) Rows13Part2 Rows13Part3 (by decide +kernel)
private theorem Rows13L : (lhsC seeds13).all check13 = true := all3 (lhsC seeds13) Rows13LL Rows13LR (by decide +kernel)
private theorem Rows13RL : (lhsC (rhsC seeds13)).all check13 = true := all3 (lhsC (rhsC seeds13)) Rows13Part4 Rows13Part5 (by decide +kernel)
private theorem Rows13RR : (rhsC (rhsC seeds13)).all check13 = true := all3 (rhsC (rhsC seeds13)) Rows13Part6 Rows13Part7 (by decide +kernel)
private theorem Rows13R : (rhsC seeds13).all check13 = true := all3 (rhsC seeds13) Rows13RL Rows13RR (by decide +kernel)
theorem Rows13 : seeds13.all check13 = true := all3 seeds13 Rows13L Rows13R (by decide +kernel)
#print axioms Rows13
end
end RectangleAudit.Thirteen
