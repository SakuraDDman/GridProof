import Phase15_10
import Phase15_11
namespace RectangleAudit.Double
noncomputable section
set_option Elab.async false
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
private theorem Edge15_10Part1LLLL : passLayer 15 12254 (lhsC (lhsC (lhsC (lhsC (rhsC Phase15_10))))) Phase15_11 = true := by decide +kernel
private theorem Edge15_10Part1LLLR : passLayer 15 12254 (rhsC (lhsC (lhsC (lhsC (rhsC Phase15_10))))) Phase15_11 = true := by decide +kernel
private theorem Edge15_10Part1LLL : passLayer 15 12254 (lhsC (lhsC (lhsC (rhsC Phase15_10)))) Phase15_11 = true := pass3 (lhsC (lhsC (lhsC (rhsC Phase15_10)))) Edge15_10Part1LLLL Edge15_10Part1LLLR (by decide +kernel)
private theorem Edge15_10Part1LLRL : passLayer 15 12254 (lhsC (rhsC (lhsC (lhsC (rhsC Phase15_10))))) Phase15_11 = true := by decide +kernel
private theorem Edge15_10Part1LLRR : passLayer 15 12254 (rhsC (rhsC (lhsC (lhsC (rhsC Phase15_10))))) Phase15_11 = true := by decide +kernel
private theorem Edge15_10Part1LLR : passLayer 15 12254 (rhsC (lhsC (lhsC (rhsC Phase15_10)))) Phase15_11 = true := pass3 (rhsC (lhsC (lhsC (rhsC Phase15_10)))) Edge15_10Part1LLRL Edge15_10Part1LLRR (by decide +kernel)
private theorem Edge15_10Part1LL : passLayer 15 12254 (lhsC (lhsC (rhsC Phase15_10))) Phase15_11 = true := pass3 (lhsC (lhsC (rhsC Phase15_10))) Edge15_10Part1LLL Edge15_10Part1LLR (by decide +kernel)
private theorem Edge15_10Part1LRLL : passLayer 15 12254 (lhsC (lhsC (rhsC (lhsC (rhsC Phase15_10))))) Phase15_11 = true := by decide +kernel
private theorem Edge15_10Part1LRLR : passLayer 15 12254 (rhsC (lhsC (rhsC (lhsC (rhsC Phase15_10))))) Phase15_11 = true := by decide +kernel
private theorem Edge15_10Part1LRL : passLayer 15 12254 (lhsC (rhsC (lhsC (rhsC Phase15_10)))) Phase15_11 = true := pass3 (lhsC (rhsC (lhsC (rhsC Phase15_10)))) Edge15_10Part1LRLL Edge15_10Part1LRLR (by decide +kernel)
private theorem Edge15_10Part1LRRL : passLayer 15 12254 (lhsC (rhsC (rhsC (lhsC (rhsC Phase15_10))))) Phase15_11 = true := by decide +kernel
private theorem Edge15_10Part1LRRR : passLayer 15 12254 (rhsC (rhsC (rhsC (lhsC (rhsC Phase15_10))))) Phase15_11 = true := by decide +kernel
private theorem Edge15_10Part1LRR : passLayer 15 12254 (rhsC (rhsC (lhsC (rhsC Phase15_10)))) Phase15_11 = true := pass3 (rhsC (rhsC (lhsC (rhsC Phase15_10)))) Edge15_10Part1LRRL Edge15_10Part1LRRR (by decide +kernel)
private theorem Edge15_10Part1LR : passLayer 15 12254 (rhsC (lhsC (rhsC Phase15_10))) Phase15_11 = true := pass3 (rhsC (lhsC (rhsC Phase15_10))) Edge15_10Part1LRL Edge15_10Part1LRR (by decide +kernel)
private theorem Edge15_10Part1L : passLayer 15 12254 (lhsC (rhsC Phase15_10)) Phase15_11 = true := pass3 (lhsC (rhsC Phase15_10)) Edge15_10Part1LL Edge15_10Part1LR (by decide +kernel)
private theorem Edge15_10Part1RLLL : passLayer 15 12254 (lhsC (lhsC (lhsC (rhsC (rhsC Phase15_10))))) Phase15_11 = true := by decide +kernel
private theorem Edge15_10Part1RLLR : passLayer 15 12254 (rhsC (lhsC (lhsC (rhsC (rhsC Phase15_10))))) Phase15_11 = true := by decide +kernel
private theorem Edge15_10Part1RLL : passLayer 15 12254 (lhsC (lhsC (rhsC (rhsC Phase15_10)))) Phase15_11 = true := pass3 (lhsC (lhsC (rhsC (rhsC Phase15_10)))) Edge15_10Part1RLLL Edge15_10Part1RLLR (by decide +kernel)
private theorem Edge15_10Part1RLRL : passLayer 15 12254 (lhsC (rhsC (lhsC (rhsC (rhsC Phase15_10))))) Phase15_11 = true := by decide +kernel
private theorem Edge15_10Part1RLRR : passLayer 15 12254 (rhsC (rhsC (lhsC (rhsC (rhsC Phase15_10))))) Phase15_11 = true := by decide +kernel
private theorem Edge15_10Part1RLR : passLayer 15 12254 (rhsC (lhsC (rhsC (rhsC Phase15_10)))) Phase15_11 = true := pass3 (rhsC (lhsC (rhsC (rhsC Phase15_10)))) Edge15_10Part1RLRL Edge15_10Part1RLRR (by decide +kernel)
private theorem Edge15_10Part1RL : passLayer 15 12254 (lhsC (rhsC (rhsC Phase15_10))) Phase15_11 = true := pass3 (lhsC (rhsC (rhsC Phase15_10))) Edge15_10Part1RLL Edge15_10Part1RLR (by decide +kernel)
private theorem Edge15_10Part1RRLL : passLayer 15 12254 (lhsC (lhsC (rhsC (rhsC (rhsC Phase15_10))))) Phase15_11 = true := by decide +kernel
private theorem Edge15_10Part1RRLR : passLayer 15 12254 (rhsC (lhsC (rhsC (rhsC (rhsC Phase15_10))))) Phase15_11 = true := by decide +kernel
private theorem Edge15_10Part1RRL : passLayer 15 12254 (lhsC (rhsC (rhsC (rhsC Phase15_10)))) Phase15_11 = true := pass3 (lhsC (rhsC (rhsC (rhsC Phase15_10)))) Edge15_10Part1RRLL Edge15_10Part1RRLR (by decide +kernel)
private theorem Edge15_10Part1RRRL : passLayer 15 12254 (lhsC (rhsC (rhsC (rhsC (rhsC Phase15_10))))) Phase15_11 = true := by decide +kernel
private theorem Edge15_10Part1RRRR : passLayer 15 12254 (rhsC (rhsC (rhsC (rhsC (rhsC Phase15_10))))) Phase15_11 = true := by decide +kernel
private theorem Edge15_10Part1RRR : passLayer 15 12254 (rhsC (rhsC (rhsC (rhsC Phase15_10)))) Phase15_11 = true := pass3 (rhsC (rhsC (rhsC (rhsC Phase15_10)))) Edge15_10Part1RRRL Edge15_10Part1RRRR (by decide +kernel)
private theorem Edge15_10Part1RR : passLayer 15 12254 (rhsC (rhsC (rhsC Phase15_10))) Phase15_11 = true := pass3 (rhsC (rhsC (rhsC Phase15_10))) Edge15_10Part1RRL Edge15_10Part1RRR (by decide +kernel)
private theorem Edge15_10Part1R : passLayer 15 12254 (rhsC (rhsC Phase15_10)) Phase15_11 = true := pass3 (rhsC (rhsC Phase15_10)) Edge15_10Part1RL Edge15_10Part1RR (by decide +kernel)
theorem Edge15_10Part1 : passLayer 15 12254 (rhsC Phase15_10) Phase15_11 = true := pass3 (rhsC Phase15_10) Edge15_10Part1L Edge15_10Part1R (by decide +kernel)
#print axioms Edge15_10Part1

end
end RectangleAudit.Double
