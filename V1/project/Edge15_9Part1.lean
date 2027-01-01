import Phase15_9
import Phase15_10
namespace RectangleAudit.Double
noncomputable section
set_option Elab.async false
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
private theorem Edge15_9Part1LLLL : passLayer 15 12254 (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC Phase15_9)))))) Phase15_10 = true := by decide +kernel
private theorem Edge15_9Part1LLLR : passLayer 15 12254 (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC Phase15_9)))))) Phase15_10 = true := by decide +kernel
private theorem Edge15_9Part1LLL : passLayer 15 12254 (lhsC (lhsC (lhsC (rhsC (lhsC Phase15_9))))) Phase15_10 = true := pass3 (lhsC (lhsC (lhsC (rhsC (lhsC Phase15_9))))) Edge15_9Part1LLLL Edge15_9Part1LLLR (by decide +kernel)
private theorem Edge15_9Part1LLRL : passLayer 15 12254 (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC Phase15_9)))))) Phase15_10 = true := by decide +kernel
private theorem Edge15_9Part1LLRR : passLayer 15 12254 (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC Phase15_9)))))) Phase15_10 = true := by decide +kernel
private theorem Edge15_9Part1LLR : passLayer 15 12254 (rhsC (lhsC (lhsC (rhsC (lhsC Phase15_9))))) Phase15_10 = true := pass3 (rhsC (lhsC (lhsC (rhsC (lhsC Phase15_9))))) Edge15_9Part1LLRL Edge15_9Part1LLRR (by decide +kernel)
private theorem Edge15_9Part1LL : passLayer 15 12254 (lhsC (lhsC (rhsC (lhsC Phase15_9)))) Phase15_10 = true := pass3 (lhsC (lhsC (rhsC (lhsC Phase15_9)))) Edge15_9Part1LLL Edge15_9Part1LLR (by decide +kernel)
private theorem Edge15_9Part1LRLL : passLayer 15 12254 (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC Phase15_9)))))) Phase15_10 = true := by decide +kernel
private theorem Edge15_9Part1LRLR : passLayer 15 12254 (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC Phase15_9)))))) Phase15_10 = true := by decide +kernel
private theorem Edge15_9Part1LRL : passLayer 15 12254 (lhsC (rhsC (lhsC (rhsC (lhsC Phase15_9))))) Phase15_10 = true := pass3 (lhsC (rhsC (lhsC (rhsC (lhsC Phase15_9))))) Edge15_9Part1LRLL Edge15_9Part1LRLR (by decide +kernel)
private theorem Edge15_9Part1LRRL : passLayer 15 12254 (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC Phase15_9)))))) Phase15_10 = true := by decide +kernel
private theorem Edge15_9Part1LRRR : passLayer 15 12254 (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC Phase15_9)))))) Phase15_10 = true := by decide +kernel
private theorem Edge15_9Part1LRR : passLayer 15 12254 (rhsC (rhsC (lhsC (rhsC (lhsC Phase15_9))))) Phase15_10 = true := pass3 (rhsC (rhsC (lhsC (rhsC (lhsC Phase15_9))))) Edge15_9Part1LRRL Edge15_9Part1LRRR (by decide +kernel)
private theorem Edge15_9Part1LR : passLayer 15 12254 (rhsC (lhsC (rhsC (lhsC Phase15_9)))) Phase15_10 = true := pass3 (rhsC (lhsC (rhsC (lhsC Phase15_9)))) Edge15_9Part1LRL Edge15_9Part1LRR (by decide +kernel)
private theorem Edge15_9Part1L : passLayer 15 12254 (lhsC (rhsC (lhsC Phase15_9))) Phase15_10 = true := pass3 (lhsC (rhsC (lhsC Phase15_9))) Edge15_9Part1LL Edge15_9Part1LR (by decide +kernel)
private theorem Edge15_9Part1RLLL : passLayer 15 12254 (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC Phase15_9)))))) Phase15_10 = true := by decide +kernel
private theorem Edge15_9Part1RLLR : passLayer 15 12254 (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC Phase15_9)))))) Phase15_10 = true := by decide +kernel
private theorem Edge15_9Part1RLL : passLayer 15 12254 (lhsC (lhsC (rhsC (rhsC (lhsC Phase15_9))))) Phase15_10 = true := pass3 (lhsC (lhsC (rhsC (rhsC (lhsC Phase15_9))))) Edge15_9Part1RLLL Edge15_9Part1RLLR (by decide +kernel)
private theorem Edge15_9Part1RLRL : passLayer 15 12254 (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC Phase15_9)))))) Phase15_10 = true := by decide +kernel
private theorem Edge15_9Part1RLRR : passLayer 15 12254 (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC Phase15_9)))))) Phase15_10 = true := by decide +kernel
private theorem Edge15_9Part1RLR : passLayer 15 12254 (rhsC (lhsC (rhsC (rhsC (lhsC Phase15_9))))) Phase15_10 = true := pass3 (rhsC (lhsC (rhsC (rhsC (lhsC Phase15_9))))) Edge15_9Part1RLRL Edge15_9Part1RLRR (by decide +kernel)
private theorem Edge15_9Part1RL : passLayer 15 12254 (lhsC (rhsC (rhsC (lhsC Phase15_9)))) Phase15_10 = true := pass3 (lhsC (rhsC (rhsC (lhsC Phase15_9)))) Edge15_9Part1RLL Edge15_9Part1RLR (by decide +kernel)
private theorem Edge15_9Part1RRLL : passLayer 15 12254 (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC Phase15_9)))))) Phase15_10 = true := by decide +kernel
private theorem Edge15_9Part1RRLR : passLayer 15 12254 (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC Phase15_9)))))) Phase15_10 = true := by decide +kernel
private theorem Edge15_9Part1RRL : passLayer 15 12254 (lhsC (rhsC (rhsC (rhsC (lhsC Phase15_9))))) Phase15_10 = true := pass3 (lhsC (rhsC (rhsC (rhsC (lhsC Phase15_9))))) Edge15_9Part1RRLL Edge15_9Part1RRLR (by decide +kernel)
private theorem Edge15_9Part1RRRL : passLayer 15 12254 (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC Phase15_9)))))) Phase15_10 = true := by decide +kernel
private theorem Edge15_9Part1RRRR : passLayer 15 12254 (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC Phase15_9)))))) Phase15_10 = true := by decide +kernel
private theorem Edge15_9Part1RRR : passLayer 15 12254 (rhsC (rhsC (rhsC (rhsC (lhsC Phase15_9))))) Phase15_10 = true := pass3 (rhsC (rhsC (rhsC (rhsC (lhsC Phase15_9))))) Edge15_9Part1RRRL Edge15_9Part1RRRR (by decide +kernel)
private theorem Edge15_9Part1RR : passLayer 15 12254 (rhsC (rhsC (rhsC (lhsC Phase15_9)))) Phase15_10 = true := pass3 (rhsC (rhsC (rhsC (lhsC Phase15_9)))) Edge15_9Part1RRL Edge15_9Part1RRR (by decide +kernel)
private theorem Edge15_9Part1R : passLayer 15 12254 (rhsC (rhsC (lhsC Phase15_9))) Phase15_10 = true := pass3 (rhsC (rhsC (lhsC Phase15_9))) Edge15_9Part1RL Edge15_9Part1RR (by decide +kernel)
theorem Edge15_9Part1 : passLayer 15 12254 (rhsC (lhsC Phase15_9)) Phase15_10 = true := pass3 (rhsC (lhsC Phase15_9)) Edge15_9Part1L Edge15_9Part1R (by decide +kernel)
#print axioms Edge15_9Part1

end
end RectangleAudit.Double
