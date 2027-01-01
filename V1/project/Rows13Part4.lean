import Blocks13
namespace RectangleAudit.Thirteen
open Double (all3 lhsC rhsC rootC Catalog atPrice nextPhase)
noncomputable section
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
set_option Elab.async false
private theorem Rows13Part4LLLL : (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC seeds13))))))).all check13 = true := by decide +kernel
private theorem Rows13Part4LLLR : (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC seeds13))))))).all check13 = true := by decide +kernel
private theorem Rows13Part4LLL : (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC seeds13)))))).all check13 = true := all3 (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC seeds13)))))) Rows13Part4LLLL Rows13Part4LLLR (by decide +kernel)
private theorem Rows13Part4LLRL : (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC seeds13))))))).all check13 = true := by decide +kernel
private theorem Rows13Part4LLRR : (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC seeds13))))))).all check13 = true := by decide +kernel
private theorem Rows13Part4LLR : (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC seeds13)))))).all check13 = true := all3 (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC seeds13)))))) Rows13Part4LLRL Rows13Part4LLRR (by decide +kernel)
private theorem Rows13Part4LL : (lhsC (lhsC (lhsC (lhsC (rhsC seeds13))))).all check13 = true := all3 (lhsC (lhsC (lhsC (lhsC (rhsC seeds13))))) Rows13Part4LLL Rows13Part4LLR (by decide +kernel)
private theorem Rows13Part4LRLL : (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC seeds13))))))).all check13 = true := by decide +kernel
private theorem Rows13Part4LRLR : (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC seeds13))))))).all check13 = true := by decide +kernel
private theorem Rows13Part4LRL : (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC seeds13)))))).all check13 = true := all3 (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC seeds13)))))) Rows13Part4LRLL Rows13Part4LRLR (by decide +kernel)
private theorem Rows13Part4LRRL : (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC seeds13))))))).all check13 = true := by decide +kernel
private theorem Rows13Part4LRRR : (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC seeds13))))))).all check13 = true := by decide +kernel
private theorem Rows13Part4LRR : (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC seeds13)))))).all check13 = true := all3 (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC seeds13)))))) Rows13Part4LRRL Rows13Part4LRRR (by decide +kernel)
private theorem Rows13Part4LR : (rhsC (lhsC (lhsC (lhsC (rhsC seeds13))))).all check13 = true := all3 (rhsC (lhsC (lhsC (lhsC (rhsC seeds13))))) Rows13Part4LRL Rows13Part4LRR (by decide +kernel)
private theorem Rows13Part4L : (lhsC (lhsC (lhsC (rhsC seeds13)))).all check13 = true := all3 (lhsC (lhsC (lhsC (rhsC seeds13)))) Rows13Part4LL Rows13Part4LR (by decide +kernel)
private theorem Rows13Part4RLLL : (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC seeds13))))))).all check13 = true := by decide +kernel
private theorem Rows13Part4RLLR : (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC seeds13))))))).all check13 = true := by decide +kernel
private theorem Rows13Part4RLL : (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC seeds13)))))).all check13 = true := all3 (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC seeds13)))))) Rows13Part4RLLL Rows13Part4RLLR (by decide +kernel)
private theorem Rows13Part4RLRL : (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC seeds13))))))).all check13 = true := by decide +kernel
private theorem Rows13Part4RLRR : (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC seeds13))))))).all check13 = true := by decide +kernel
private theorem Rows13Part4RLR : (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC seeds13)))))).all check13 = true := all3 (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC seeds13)))))) Rows13Part4RLRL Rows13Part4RLRR (by decide +kernel)
private theorem Rows13Part4RL : (lhsC (rhsC (lhsC (lhsC (rhsC seeds13))))).all check13 = true := all3 (lhsC (rhsC (lhsC (lhsC (rhsC seeds13))))) Rows13Part4RLL Rows13Part4RLR (by decide +kernel)
private theorem Rows13Part4RRLL : (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC seeds13))))))).all check13 = true := by decide +kernel
private theorem Rows13Part4RRLR : (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC seeds13))))))).all check13 = true := by decide +kernel
private theorem Rows13Part4RRL : (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC seeds13)))))).all check13 = true := all3 (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC seeds13)))))) Rows13Part4RRLL Rows13Part4RRLR (by decide +kernel)
private theorem Rows13Part4RRRL : (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC seeds13))))))).all check13 = true := by decide +kernel
private theorem Rows13Part4RRRR : (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC seeds13))))))).all check13 = true := by decide +kernel
private theorem Rows13Part4RRR : (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC seeds13)))))).all check13 = true := all3 (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC seeds13)))))) Rows13Part4RRRL Rows13Part4RRRR (by decide +kernel)
private theorem Rows13Part4RR : (rhsC (rhsC (lhsC (lhsC (rhsC seeds13))))).all check13 = true := all3 (rhsC (rhsC (lhsC (lhsC (rhsC seeds13))))) Rows13Part4RRL Rows13Part4RRR (by decide +kernel)
private theorem Rows13Part4R : (rhsC (lhsC (lhsC (rhsC seeds13)))).all check13 = true := all3 (rhsC (lhsC (lhsC (rhsC seeds13)))) Rows13Part4RL Rows13Part4RR (by decide +kernel)
theorem Rows13Part4 : (lhsC (lhsC (rhsC seeds13))).all check13 = true := all3 (lhsC (lhsC (rhsC seeds13))) Rows13Part4L Rows13Part4R (by decide +kernel)
#print axioms Rows13Part4
end
end RectangleAudit.Thirteen
