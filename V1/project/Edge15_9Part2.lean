import Phase15_9
import Phase15_10
namespace RectangleAudit.Double
noncomputable section
set_option Elab.async false
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
private theorem Edge15_9Part2LLLL : passLayer 15 12254 (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC Phase15_9)))))) Phase15_10 = true := by decide +kernel
private theorem Edge15_9Part2LLLR : passLayer 15 12254 (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC Phase15_9)))))) Phase15_10 = true := by decide +kernel
private theorem Edge15_9Part2LLL : passLayer 15 12254 (lhsC (lhsC (lhsC (lhsC (rhsC Phase15_9))))) Phase15_10 = true := pass3 (lhsC (lhsC (lhsC (lhsC (rhsC Phase15_9))))) Edge15_9Part2LLLL Edge15_9Part2LLLR (by decide +kernel)
private theorem Edge15_9Part2LLRL : passLayer 15 12254 (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC Phase15_9)))))) Phase15_10 = true := by decide +kernel
private theorem Edge15_9Part2LLRR : passLayer 15 12254 (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC Phase15_9)))))) Phase15_10 = true := by decide +kernel
private theorem Edge15_9Part2LLR : passLayer 15 12254 (rhsC (lhsC (lhsC (lhsC (rhsC Phase15_9))))) Phase15_10 = true := pass3 (rhsC (lhsC (lhsC (lhsC (rhsC Phase15_9))))) Edge15_9Part2LLRL Edge15_9Part2LLRR (by decide +kernel)
private theorem Edge15_9Part2LL : passLayer 15 12254 (lhsC (lhsC (lhsC (rhsC Phase15_9)))) Phase15_10 = true := pass3 (lhsC (lhsC (lhsC (rhsC Phase15_9)))) Edge15_9Part2LLL Edge15_9Part2LLR (by decide +kernel)
private theorem Edge15_9Part2LRLL : passLayer 15 12254 (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC Phase15_9)))))) Phase15_10 = true := by decide +kernel
private theorem Edge15_9Part2LRLR : passLayer 15 12254 (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC Phase15_9)))))) Phase15_10 = true := by decide +kernel
private theorem Edge15_9Part2LRL : passLayer 15 12254 (lhsC (rhsC (lhsC (lhsC (rhsC Phase15_9))))) Phase15_10 = true := pass3 (lhsC (rhsC (lhsC (lhsC (rhsC Phase15_9))))) Edge15_9Part2LRLL Edge15_9Part2LRLR (by decide +kernel)
private theorem Edge15_9Part2LRRL : passLayer 15 12254 (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC Phase15_9)))))) Phase15_10 = true := by decide +kernel
private theorem Edge15_9Part2LRRR : passLayer 15 12254 (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC Phase15_9)))))) Phase15_10 = true := by decide +kernel
private theorem Edge15_9Part2LRR : passLayer 15 12254 (rhsC (rhsC (lhsC (lhsC (rhsC Phase15_9))))) Phase15_10 = true := pass3 (rhsC (rhsC (lhsC (lhsC (rhsC Phase15_9))))) Edge15_9Part2LRRL Edge15_9Part2LRRR (by decide +kernel)
private theorem Edge15_9Part2LR : passLayer 15 12254 (rhsC (lhsC (lhsC (rhsC Phase15_9)))) Phase15_10 = true := pass3 (rhsC (lhsC (lhsC (rhsC Phase15_9)))) Edge15_9Part2LRL Edge15_9Part2LRR (by decide +kernel)
private theorem Edge15_9Part2L : passLayer 15 12254 (lhsC (lhsC (rhsC Phase15_9))) Phase15_10 = true := pass3 (lhsC (lhsC (rhsC Phase15_9))) Edge15_9Part2LL Edge15_9Part2LR (by decide +kernel)
private theorem Edge15_9Part2RLLL : passLayer 15 12254 (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC Phase15_9)))))) Phase15_10 = true := by decide +kernel
private theorem Edge15_9Part2RLLR : passLayer 15 12254 (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC Phase15_9)))))) Phase15_10 = true := by decide +kernel
private theorem Edge15_9Part2RLL : passLayer 15 12254 (lhsC (lhsC (rhsC (lhsC (rhsC Phase15_9))))) Phase15_10 = true := pass3 (lhsC (lhsC (rhsC (lhsC (rhsC Phase15_9))))) Edge15_9Part2RLLL Edge15_9Part2RLLR (by decide +kernel)
private theorem Edge15_9Part2RLRL : passLayer 15 12254 (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC Phase15_9)))))) Phase15_10 = true := by decide +kernel
private theorem Edge15_9Part2RLRR : passLayer 15 12254 (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC Phase15_9)))))) Phase15_10 = true := by decide +kernel
private theorem Edge15_9Part2RLR : passLayer 15 12254 (rhsC (lhsC (rhsC (lhsC (rhsC Phase15_9))))) Phase15_10 = true := pass3 (rhsC (lhsC (rhsC (lhsC (rhsC Phase15_9))))) Edge15_9Part2RLRL Edge15_9Part2RLRR (by decide +kernel)
private theorem Edge15_9Part2RL : passLayer 15 12254 (lhsC (rhsC (lhsC (rhsC Phase15_9)))) Phase15_10 = true := pass3 (lhsC (rhsC (lhsC (rhsC Phase15_9)))) Edge15_9Part2RLL Edge15_9Part2RLR (by decide +kernel)
private theorem Edge15_9Part2RRLL : passLayer 15 12254 (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC Phase15_9)))))) Phase15_10 = true := by decide +kernel
private theorem Edge15_9Part2RRLR : passLayer 15 12254 (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC Phase15_9)))))) Phase15_10 = true := by decide +kernel
private theorem Edge15_9Part2RRL : passLayer 15 12254 (lhsC (rhsC (rhsC (lhsC (rhsC Phase15_9))))) Phase15_10 = true := pass3 (lhsC (rhsC (rhsC (lhsC (rhsC Phase15_9))))) Edge15_9Part2RRLL Edge15_9Part2RRLR (by decide +kernel)
private theorem Edge15_9Part2RRRL : passLayer 15 12254 (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC Phase15_9)))))) Phase15_10 = true := by decide +kernel
private theorem Edge15_9Part2RRRR : passLayer 15 12254 (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC Phase15_9)))))) Phase15_10 = true := by decide +kernel
private theorem Edge15_9Part2RRR : passLayer 15 12254 (rhsC (rhsC (rhsC (lhsC (rhsC Phase15_9))))) Phase15_10 = true := pass3 (rhsC (rhsC (rhsC (lhsC (rhsC Phase15_9))))) Edge15_9Part2RRRL Edge15_9Part2RRRR (by decide +kernel)
private theorem Edge15_9Part2RR : passLayer 15 12254 (rhsC (rhsC (lhsC (rhsC Phase15_9)))) Phase15_10 = true := pass3 (rhsC (rhsC (lhsC (rhsC Phase15_9)))) Edge15_9Part2RRL Edge15_9Part2RRR (by decide +kernel)
private theorem Edge15_9Part2R : passLayer 15 12254 (rhsC (lhsC (rhsC Phase15_9))) Phase15_10 = true := pass3 (rhsC (lhsC (rhsC Phase15_9))) Edge15_9Part2RL Edge15_9Part2RR (by decide +kernel)
theorem Edge15_9Part2 : passLayer 15 12254 (lhsC (rhsC Phase15_9)) Phase15_10 = true := pass3 (lhsC (rhsC Phase15_9)) Edge15_9Part2L Edge15_9Part2R (by decide +kernel)
#print axioms Edge15_9Part2

end
end RectangleAudit.Double
