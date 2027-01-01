import Blocks13
namespace RectangleAudit.Thirteen
open Double (all3 lhsC rhsC rootC Catalog atPrice nextPhase)
noncomputable section
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
set_option Elab.async false
private theorem Rows13Part6LLLL : (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC seeds13))))))).all check13 = true := by decide +kernel
private theorem Rows13Part6LLLR : (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC seeds13))))))).all check13 = true := by decide +kernel
private theorem Rows13Part6LLL : (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC seeds13)))))).all check13 = true := all3 (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC seeds13)))))) Rows13Part6LLLL Rows13Part6LLLR (by decide +kernel)
private theorem Rows13Part6LLRL : (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC seeds13))))))).all check13 = true := by decide +kernel
private theorem Rows13Part6LLRR : (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC seeds13))))))).all check13 = true := by decide +kernel
private theorem Rows13Part6LLR : (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC seeds13)))))).all check13 = true := all3 (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC seeds13)))))) Rows13Part6LLRL Rows13Part6LLRR (by decide +kernel)
private theorem Rows13Part6LL : (lhsC (lhsC (lhsC (rhsC (rhsC seeds13))))).all check13 = true := all3 (lhsC (lhsC (lhsC (rhsC (rhsC seeds13))))) Rows13Part6LLL Rows13Part6LLR (by decide +kernel)
private theorem Rows13Part6LRLL : (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC seeds13))))))).all check13 = true := by decide +kernel
private theorem Rows13Part6LRLR : (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC seeds13))))))).all check13 = true := by decide +kernel
private theorem Rows13Part6LRL : (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC seeds13)))))).all check13 = true := all3 (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC seeds13)))))) Rows13Part6LRLL Rows13Part6LRLR (by decide +kernel)
private theorem Rows13Part6LRRL : (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC seeds13))))))).all check13 = true := by decide +kernel
private theorem Rows13Part6LRRR : (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC seeds13))))))).all check13 = true := by decide +kernel
private theorem Rows13Part6LRR : (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC seeds13)))))).all check13 = true := all3 (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC seeds13)))))) Rows13Part6LRRL Rows13Part6LRRR (by decide +kernel)
private theorem Rows13Part6LR : (rhsC (lhsC (lhsC (rhsC (rhsC seeds13))))).all check13 = true := all3 (rhsC (lhsC (lhsC (rhsC (rhsC seeds13))))) Rows13Part6LRL Rows13Part6LRR (by decide +kernel)
private theorem Rows13Part6L : (lhsC (lhsC (rhsC (rhsC seeds13)))).all check13 = true := all3 (lhsC (lhsC (rhsC (rhsC seeds13)))) Rows13Part6LL Rows13Part6LR (by decide +kernel)
private theorem Rows13Part6RLLL : (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC seeds13))))))).all check13 = true := by decide +kernel
private theorem Rows13Part6RLLR : (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC seeds13))))))).all check13 = true := by decide +kernel
private theorem Rows13Part6RLL : (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC seeds13)))))).all check13 = true := all3 (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC seeds13)))))) Rows13Part6RLLL Rows13Part6RLLR (by decide +kernel)
private theorem Rows13Part6RLRL : (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC seeds13))))))).all check13 = true := by decide +kernel
private theorem Rows13Part6RLRR : (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC seeds13))))))).all check13 = true := by decide +kernel
private theorem Rows13Part6RLR : (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC seeds13)))))).all check13 = true := all3 (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC seeds13)))))) Rows13Part6RLRL Rows13Part6RLRR (by decide +kernel)
private theorem Rows13Part6RL : (lhsC (rhsC (lhsC (rhsC (rhsC seeds13))))).all check13 = true := all3 (lhsC (rhsC (lhsC (rhsC (rhsC seeds13))))) Rows13Part6RLL Rows13Part6RLR (by decide +kernel)
private theorem Rows13Part6RRLL : (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC seeds13))))))).all check13 = true := by decide +kernel
private theorem Rows13Part6RRLR : (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC seeds13))))))).all check13 = true := by decide +kernel
private theorem Rows13Part6RRL : (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC seeds13)))))).all check13 = true := all3 (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC seeds13)))))) Rows13Part6RRLL Rows13Part6RRLR (by decide +kernel)
private theorem Rows13Part6RRRL : (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC seeds13))))))).all check13 = true := by decide +kernel
private theorem Rows13Part6RRRR : (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC seeds13))))))).all check13 = true := by decide +kernel
private theorem Rows13Part6RRR : (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC seeds13)))))).all check13 = true := all3 (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC seeds13)))))) Rows13Part6RRRL Rows13Part6RRRR (by decide +kernel)
private theorem Rows13Part6RR : (rhsC (rhsC (lhsC (rhsC (rhsC seeds13))))).all check13 = true := all3 (rhsC (rhsC (lhsC (rhsC (rhsC seeds13))))) Rows13Part6RRL Rows13Part6RRR (by decide +kernel)
private theorem Rows13Part6R : (rhsC (lhsC (rhsC (rhsC seeds13)))).all check13 = true := all3 (rhsC (lhsC (rhsC (rhsC seeds13)))) Rows13Part6RL Rows13Part6RR (by decide +kernel)
theorem Rows13Part6 : (lhsC (rhsC (rhsC seeds13))).all check13 = true := all3 (lhsC (rhsC (rhsC seeds13))) Rows13Part6L Rows13Part6R (by decide +kernel)
#print axioms Rows13Part6
end
end RectangleAudit.Thirteen
