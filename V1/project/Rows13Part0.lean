import Blocks13
namespace RectangleAudit.Thirteen
open Double (all3 lhsC rhsC rootC Catalog atPrice nextPhase)
noncomputable section
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
set_option Elab.async false
private theorem Rows13Part0LLLL : (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC seeds13))))))).all check13 = true := by decide +kernel
private theorem Rows13Part0LLLR : (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC seeds13))))))).all check13 = true := by decide +kernel
private theorem Rows13Part0LLL : (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC seeds13)))))).all check13 = true := all3 (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC seeds13)))))) Rows13Part0LLLL Rows13Part0LLLR (by decide +kernel)
private theorem Rows13Part0LLRL : (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC seeds13))))))).all check13 = true := by decide +kernel
private theorem Rows13Part0LLRR : (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC seeds13))))))).all check13 = true := by decide +kernel
private theorem Rows13Part0LLR : (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC seeds13)))))).all check13 = true := all3 (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC seeds13)))))) Rows13Part0LLRL Rows13Part0LLRR (by decide +kernel)
private theorem Rows13Part0LL : (lhsC (lhsC (lhsC (lhsC (lhsC seeds13))))).all check13 = true := all3 (lhsC (lhsC (lhsC (lhsC (lhsC seeds13))))) Rows13Part0LLL Rows13Part0LLR (by decide +kernel)
private theorem Rows13Part0LRLL : (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC seeds13))))))).all check13 = true := by decide +kernel
private theorem Rows13Part0LRLR : (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC seeds13))))))).all check13 = true := by decide +kernel
private theorem Rows13Part0LRL : (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC seeds13)))))).all check13 = true := all3 (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC seeds13)))))) Rows13Part0LRLL Rows13Part0LRLR (by decide +kernel)
private theorem Rows13Part0LRRL : (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC seeds13))))))).all check13 = true := by decide +kernel
private theorem Rows13Part0LRRR : (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC seeds13))))))).all check13 = true := by decide +kernel
private theorem Rows13Part0LRR : (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC seeds13)))))).all check13 = true := all3 (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC seeds13)))))) Rows13Part0LRRL Rows13Part0LRRR (by decide +kernel)
private theorem Rows13Part0LR : (rhsC (lhsC (lhsC (lhsC (lhsC seeds13))))).all check13 = true := all3 (rhsC (lhsC (lhsC (lhsC (lhsC seeds13))))) Rows13Part0LRL Rows13Part0LRR (by decide +kernel)
private theorem Rows13Part0L : (lhsC (lhsC (lhsC (lhsC seeds13)))).all check13 = true := all3 (lhsC (lhsC (lhsC (lhsC seeds13)))) Rows13Part0LL Rows13Part0LR (by decide +kernel)
private theorem Rows13Part0RLLL : (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC seeds13))))))).all check13 = true := by decide +kernel
private theorem Rows13Part0RLLR : (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC seeds13))))))).all check13 = true := by decide +kernel
private theorem Rows13Part0RLL : (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC seeds13)))))).all check13 = true := all3 (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC seeds13)))))) Rows13Part0RLLL Rows13Part0RLLR (by decide +kernel)
private theorem Rows13Part0RLRL : (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC seeds13))))))).all check13 = true := by decide +kernel
private theorem Rows13Part0RLRR : (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC seeds13))))))).all check13 = true := by decide +kernel
private theorem Rows13Part0RLR : (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC seeds13)))))).all check13 = true := all3 (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC seeds13)))))) Rows13Part0RLRL Rows13Part0RLRR (by decide +kernel)
private theorem Rows13Part0RL : (lhsC (rhsC (lhsC (lhsC (lhsC seeds13))))).all check13 = true := all3 (lhsC (rhsC (lhsC (lhsC (lhsC seeds13))))) Rows13Part0RLL Rows13Part0RLR (by decide +kernel)
private theorem Rows13Part0RRLL : (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC seeds13))))))).all check13 = true := by decide +kernel
private theorem Rows13Part0RRLR : (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC seeds13))))))).all check13 = true := by decide +kernel
private theorem Rows13Part0RRL : (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC seeds13)))))).all check13 = true := all3 (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC seeds13)))))) Rows13Part0RRLL Rows13Part0RRLR (by decide +kernel)
private theorem Rows13Part0RRRL : (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC seeds13))))))).all check13 = true := by decide +kernel
private theorem Rows13Part0RRRR : (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC seeds13))))))).all check13 = true := by decide +kernel
private theorem Rows13Part0RRR : (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC seeds13)))))).all check13 = true := all3 (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC seeds13)))))) Rows13Part0RRRL Rows13Part0RRRR (by decide +kernel)
private theorem Rows13Part0RR : (rhsC (rhsC (lhsC (lhsC (lhsC seeds13))))).all check13 = true := all3 (rhsC (rhsC (lhsC (lhsC (lhsC seeds13))))) Rows13Part0RRL Rows13Part0RRR (by decide +kernel)
private theorem Rows13Part0R : (rhsC (lhsC (lhsC (lhsC seeds13)))).all check13 = true := all3 (rhsC (lhsC (lhsC (lhsC seeds13)))) Rows13Part0RL Rows13Part0RR (by decide +kernel)
theorem Rows13Part0 : (lhsC (lhsC (lhsC seeds13))).all check13 = true := all3 (lhsC (lhsC (lhsC seeds13))) Rows13Part0L Rows13Part0R (by decide +kernel)
#print axioms Rows13Part0
end
end RectangleAudit.Thirteen
