import Phase15_6
import Phase15_7
namespace RectangleAudit.Double
noncomputable section
set_option Elab.async false
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
private theorem Edge15_6Part1LLLL : passLayer 15 12254 (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part1LLLR : passLayer 15 12254 (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part1LLL : passLayer 15 12254 (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC Phase15_6))))))) Phase15_7 = true := pass3 (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC Phase15_6))))))) Edge15_6Part1LLLL Edge15_6Part1LLLR (by decide +kernel)
private theorem Edge15_6Part1LLRL : passLayer 15 12254 (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part1LLRR : passLayer 15 12254 (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part1LLR : passLayer 15 12254 (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC Phase15_6))))))) Phase15_7 = true := pass3 (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC Phase15_6))))))) Edge15_6Part1LLRL Edge15_6Part1LLRR (by decide +kernel)
private theorem Edge15_6Part1LL : passLayer 15 12254 (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC Phase15_6)))))) Phase15_7 = true := pass3 (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC Phase15_6)))))) Edge15_6Part1LLL Edge15_6Part1LLR (by decide +kernel)
private theorem Edge15_6Part1LRLL : passLayer 15 12254 (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part1LRLR : passLayer 15 12254 (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part1LRL : passLayer 15 12254 (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC Phase15_6))))))) Phase15_7 = true := pass3 (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC Phase15_6))))))) Edge15_6Part1LRLL Edge15_6Part1LRLR (by decide +kernel)
private theorem Edge15_6Part1LRRL : passLayer 15 12254 (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part1LRRR : passLayer 15 12254 (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part1LRR : passLayer 15 12254 (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC Phase15_6))))))) Phase15_7 = true := pass3 (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC Phase15_6))))))) Edge15_6Part1LRRL Edge15_6Part1LRRR (by decide +kernel)
private theorem Edge15_6Part1LR : passLayer 15 12254 (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC Phase15_6)))))) Phase15_7 = true := pass3 (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC Phase15_6)))))) Edge15_6Part1LRL Edge15_6Part1LRR (by decide +kernel)
private theorem Edge15_6Part1L : passLayer 15 12254 (lhsC (rhsC (lhsC (lhsC (lhsC Phase15_6))))) Phase15_7 = true := pass3 (lhsC (rhsC (lhsC (lhsC (lhsC Phase15_6))))) Edge15_6Part1LL Edge15_6Part1LR (by decide +kernel)
private theorem Edge15_6Part1RLLL : passLayer 15 12254 (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part1RLLR : passLayer 15 12254 (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part1RLL : passLayer 15 12254 (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC Phase15_6))))))) Phase15_7 = true := pass3 (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC Phase15_6))))))) Edge15_6Part1RLLL Edge15_6Part1RLLR (by decide +kernel)
private theorem Edge15_6Part1RLRL : passLayer 15 12254 (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part1RLRR : passLayer 15 12254 (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part1RLR : passLayer 15 12254 (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC Phase15_6))))))) Phase15_7 = true := pass3 (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC Phase15_6))))))) Edge15_6Part1RLRL Edge15_6Part1RLRR (by decide +kernel)
private theorem Edge15_6Part1RL : passLayer 15 12254 (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC Phase15_6)))))) Phase15_7 = true := pass3 (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC Phase15_6)))))) Edge15_6Part1RLL Edge15_6Part1RLR (by decide +kernel)
private theorem Edge15_6Part1RRLL : passLayer 15 12254 (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part1RRLR : passLayer 15 12254 (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part1RRL : passLayer 15 12254 (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC Phase15_6))))))) Phase15_7 = true := pass3 (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC Phase15_6))))))) Edge15_6Part1RRLL Edge15_6Part1RRLR (by decide +kernel)
private theorem Edge15_6Part1RRRL : passLayer 15 12254 (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part1RRRR : passLayer 15 12254 (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part1RRR : passLayer 15 12254 (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC Phase15_6))))))) Phase15_7 = true := pass3 (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC Phase15_6))))))) Edge15_6Part1RRRL Edge15_6Part1RRRR (by decide +kernel)
private theorem Edge15_6Part1RR : passLayer 15 12254 (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC Phase15_6)))))) Phase15_7 = true := pass3 (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC Phase15_6)))))) Edge15_6Part1RRL Edge15_6Part1RRR (by decide +kernel)
private theorem Edge15_6Part1R : passLayer 15 12254 (rhsC (rhsC (lhsC (lhsC (lhsC Phase15_6))))) Phase15_7 = true := pass3 (rhsC (rhsC (lhsC (lhsC (lhsC Phase15_6))))) Edge15_6Part1RL Edge15_6Part1RR (by decide +kernel)
theorem Edge15_6Part1 : passLayer 15 12254 (rhsC (lhsC (lhsC (lhsC Phase15_6)))) Phase15_7 = true := pass3 (rhsC (lhsC (lhsC (lhsC Phase15_6)))) Edge15_6Part1L Edge15_6Part1R (by decide +kernel)
#print axioms Edge15_6Part1

end
end RectangleAudit.Double
