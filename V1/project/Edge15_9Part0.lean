import Phase15_9
import Phase15_10
namespace RectangleAudit.Double
noncomputable section
set_option Elab.async false
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
private theorem Edge15_9Part0LLLL : passLayer 15 12254 (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC Phase15_9)))))) Phase15_10 = true := by decide +kernel
private theorem Edge15_9Part0LLLR : passLayer 15 12254 (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC Phase15_9)))))) Phase15_10 = true := by decide +kernel
private theorem Edge15_9Part0LLL : passLayer 15 12254 (lhsC (lhsC (lhsC (lhsC (lhsC Phase15_9))))) Phase15_10 = true := pass3 (lhsC (lhsC (lhsC (lhsC (lhsC Phase15_9))))) Edge15_9Part0LLLL Edge15_9Part0LLLR (by decide +kernel)
private theorem Edge15_9Part0LLRL : passLayer 15 12254 (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC Phase15_9)))))) Phase15_10 = true := by decide +kernel
private theorem Edge15_9Part0LLRR : passLayer 15 12254 (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC Phase15_9)))))) Phase15_10 = true := by decide +kernel
private theorem Edge15_9Part0LLR : passLayer 15 12254 (rhsC (lhsC (lhsC (lhsC (lhsC Phase15_9))))) Phase15_10 = true := pass3 (rhsC (lhsC (lhsC (lhsC (lhsC Phase15_9))))) Edge15_9Part0LLRL Edge15_9Part0LLRR (by decide +kernel)
private theorem Edge15_9Part0LL : passLayer 15 12254 (lhsC (lhsC (lhsC (lhsC Phase15_9)))) Phase15_10 = true := pass3 (lhsC (lhsC (lhsC (lhsC Phase15_9)))) Edge15_9Part0LLL Edge15_9Part0LLR (by decide +kernel)
private theorem Edge15_9Part0LRLL : passLayer 15 12254 (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC Phase15_9)))))) Phase15_10 = true := by decide +kernel
private theorem Edge15_9Part0LRLR : passLayer 15 12254 (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC Phase15_9)))))) Phase15_10 = true := by decide +kernel
private theorem Edge15_9Part0LRL : passLayer 15 12254 (lhsC (rhsC (lhsC (lhsC (lhsC Phase15_9))))) Phase15_10 = true := pass3 (lhsC (rhsC (lhsC (lhsC (lhsC Phase15_9))))) Edge15_9Part0LRLL Edge15_9Part0LRLR (by decide +kernel)
private theorem Edge15_9Part0LRRL : passLayer 15 12254 (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC Phase15_9)))))) Phase15_10 = true := by decide +kernel
private theorem Edge15_9Part0LRRR : passLayer 15 12254 (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC Phase15_9)))))) Phase15_10 = true := by decide +kernel
private theorem Edge15_9Part0LRR : passLayer 15 12254 (rhsC (rhsC (lhsC (lhsC (lhsC Phase15_9))))) Phase15_10 = true := pass3 (rhsC (rhsC (lhsC (lhsC (lhsC Phase15_9))))) Edge15_9Part0LRRL Edge15_9Part0LRRR (by decide +kernel)
private theorem Edge15_9Part0LR : passLayer 15 12254 (rhsC (lhsC (lhsC (lhsC Phase15_9)))) Phase15_10 = true := pass3 (rhsC (lhsC (lhsC (lhsC Phase15_9)))) Edge15_9Part0LRL Edge15_9Part0LRR (by decide +kernel)
private theorem Edge15_9Part0L : passLayer 15 12254 (lhsC (lhsC (lhsC Phase15_9))) Phase15_10 = true := pass3 (lhsC (lhsC (lhsC Phase15_9))) Edge15_9Part0LL Edge15_9Part0LR (by decide +kernel)
private theorem Edge15_9Part0RLLL : passLayer 15 12254 (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC Phase15_9)))))) Phase15_10 = true := by decide +kernel
private theorem Edge15_9Part0RLLR : passLayer 15 12254 (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC Phase15_9)))))) Phase15_10 = true := by decide +kernel
private theorem Edge15_9Part0RLL : passLayer 15 12254 (lhsC (lhsC (rhsC (lhsC (lhsC Phase15_9))))) Phase15_10 = true := pass3 (lhsC (lhsC (rhsC (lhsC (lhsC Phase15_9))))) Edge15_9Part0RLLL Edge15_9Part0RLLR (by decide +kernel)
private theorem Edge15_9Part0RLRL : passLayer 15 12254 (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC Phase15_9)))))) Phase15_10 = true := by decide +kernel
private theorem Edge15_9Part0RLRR : passLayer 15 12254 (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC Phase15_9)))))) Phase15_10 = true := by decide +kernel
private theorem Edge15_9Part0RLR : passLayer 15 12254 (rhsC (lhsC (rhsC (lhsC (lhsC Phase15_9))))) Phase15_10 = true := pass3 (rhsC (lhsC (rhsC (lhsC (lhsC Phase15_9))))) Edge15_9Part0RLRL Edge15_9Part0RLRR (by decide +kernel)
private theorem Edge15_9Part0RL : passLayer 15 12254 (lhsC (rhsC (lhsC (lhsC Phase15_9)))) Phase15_10 = true := pass3 (lhsC (rhsC (lhsC (lhsC Phase15_9)))) Edge15_9Part0RLL Edge15_9Part0RLR (by decide +kernel)
private theorem Edge15_9Part0RRLL : passLayer 15 12254 (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC Phase15_9)))))) Phase15_10 = true := by decide +kernel
private theorem Edge15_9Part0RRLR : passLayer 15 12254 (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC Phase15_9)))))) Phase15_10 = true := by decide +kernel
private theorem Edge15_9Part0RRL : passLayer 15 12254 (lhsC (rhsC (rhsC (lhsC (lhsC Phase15_9))))) Phase15_10 = true := pass3 (lhsC (rhsC (rhsC (lhsC (lhsC Phase15_9))))) Edge15_9Part0RRLL Edge15_9Part0RRLR (by decide +kernel)
private theorem Edge15_9Part0RRRL : passLayer 15 12254 (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC Phase15_9)))))) Phase15_10 = true := by decide +kernel
private theorem Edge15_9Part0RRRR : passLayer 15 12254 (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC Phase15_9)))))) Phase15_10 = true := by decide +kernel
private theorem Edge15_9Part0RRR : passLayer 15 12254 (rhsC (rhsC (rhsC (lhsC (lhsC Phase15_9))))) Phase15_10 = true := pass3 (rhsC (rhsC (rhsC (lhsC (lhsC Phase15_9))))) Edge15_9Part0RRRL Edge15_9Part0RRRR (by decide +kernel)
private theorem Edge15_9Part0RR : passLayer 15 12254 (rhsC (rhsC (lhsC (lhsC Phase15_9)))) Phase15_10 = true := pass3 (rhsC (rhsC (lhsC (lhsC Phase15_9)))) Edge15_9Part0RRL Edge15_9Part0RRR (by decide +kernel)
private theorem Edge15_9Part0R : passLayer 15 12254 (rhsC (lhsC (lhsC Phase15_9))) Phase15_10 = true := pass3 (rhsC (lhsC (lhsC Phase15_9))) Edge15_9Part0RL Edge15_9Part0RR (by decide +kernel)
theorem Edge15_9Part0 : passLayer 15 12254 (lhsC (lhsC Phase15_9)) Phase15_10 = true := pass3 (lhsC (lhsC Phase15_9)) Edge15_9Part0L Edge15_9Part0R (by decide +kernel)
#print axioms Edge15_9Part0

end
end RectangleAudit.Double
