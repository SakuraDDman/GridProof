import Phase15_6
import Phase15_7
namespace RectangleAudit.Double
noncomputable section
set_option Elab.async false
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
private theorem Edge15_6Part2LLLL : passLayer 15 12254 (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part2LLLR : passLayer 15 12254 (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part2LLL : passLayer 15 12254 (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC Phase15_6))))))) Phase15_7 = true := pass3 (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC Phase15_6))))))) Edge15_6Part2LLLL Edge15_6Part2LLLR (by decide +kernel)
private theorem Edge15_6Part2LLRL : passLayer 15 12254 (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part2LLRR : passLayer 15 12254 (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part2LLR : passLayer 15 12254 (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC Phase15_6))))))) Phase15_7 = true := pass3 (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC Phase15_6))))))) Edge15_6Part2LLRL Edge15_6Part2LLRR (by decide +kernel)
private theorem Edge15_6Part2LL : passLayer 15 12254 (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC Phase15_6)))))) Phase15_7 = true := pass3 (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC Phase15_6)))))) Edge15_6Part2LLL Edge15_6Part2LLR (by decide +kernel)
private theorem Edge15_6Part2LRLL : passLayer 15 12254 (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part2LRLR : passLayer 15 12254 (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part2LRL : passLayer 15 12254 (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC Phase15_6))))))) Phase15_7 = true := pass3 (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC Phase15_6))))))) Edge15_6Part2LRLL Edge15_6Part2LRLR (by decide +kernel)
private theorem Edge15_6Part2LRRL : passLayer 15 12254 (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part2LRRR : passLayer 15 12254 (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part2LRR : passLayer 15 12254 (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC Phase15_6))))))) Phase15_7 = true := pass3 (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC Phase15_6))))))) Edge15_6Part2LRRL Edge15_6Part2LRRR (by decide +kernel)
private theorem Edge15_6Part2LR : passLayer 15 12254 (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC Phase15_6)))))) Phase15_7 = true := pass3 (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC Phase15_6)))))) Edge15_6Part2LRL Edge15_6Part2LRR (by decide +kernel)
private theorem Edge15_6Part2L : passLayer 15 12254 (lhsC (lhsC (rhsC (lhsC (lhsC Phase15_6))))) Phase15_7 = true := pass3 (lhsC (lhsC (rhsC (lhsC (lhsC Phase15_6))))) Edge15_6Part2LL Edge15_6Part2LR (by decide +kernel)
private theorem Edge15_6Part2RLLL : passLayer 15 12254 (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part2RLLR : passLayer 15 12254 (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part2RLL : passLayer 15 12254 (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC Phase15_6))))))) Phase15_7 = true := pass3 (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC Phase15_6))))))) Edge15_6Part2RLLL Edge15_6Part2RLLR (by decide +kernel)
private theorem Edge15_6Part2RLRL : passLayer 15 12254 (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part2RLRR : passLayer 15 12254 (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part2RLR : passLayer 15 12254 (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC Phase15_6))))))) Phase15_7 = true := pass3 (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC Phase15_6))))))) Edge15_6Part2RLRL Edge15_6Part2RLRR (by decide +kernel)
private theorem Edge15_6Part2RL : passLayer 15 12254 (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC Phase15_6)))))) Phase15_7 = true := pass3 (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC Phase15_6)))))) Edge15_6Part2RLL Edge15_6Part2RLR (by decide +kernel)
private theorem Edge15_6Part2RRLL : passLayer 15 12254 (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part2RRLR : passLayer 15 12254 (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part2RRL : passLayer 15 12254 (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC Phase15_6))))))) Phase15_7 = true := pass3 (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC Phase15_6))))))) Edge15_6Part2RRLL Edge15_6Part2RRLR (by decide +kernel)
private theorem Edge15_6Part2RRRL : passLayer 15 12254 (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part2RRRR : passLayer 15 12254 (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part2RRR : passLayer 15 12254 (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC Phase15_6))))))) Phase15_7 = true := pass3 (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC Phase15_6))))))) Edge15_6Part2RRRL Edge15_6Part2RRRR (by decide +kernel)
private theorem Edge15_6Part2RR : passLayer 15 12254 (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC Phase15_6)))))) Phase15_7 = true := pass3 (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC Phase15_6)))))) Edge15_6Part2RRL Edge15_6Part2RRR (by decide +kernel)
private theorem Edge15_6Part2R : passLayer 15 12254 (rhsC (lhsC (rhsC (lhsC (lhsC Phase15_6))))) Phase15_7 = true := pass3 (rhsC (lhsC (rhsC (lhsC (lhsC Phase15_6))))) Edge15_6Part2RL Edge15_6Part2RR (by decide +kernel)
theorem Edge15_6Part2 : passLayer 15 12254 (lhsC (rhsC (lhsC (lhsC Phase15_6)))) Phase15_7 = true := pass3 (lhsC (rhsC (lhsC (lhsC Phase15_6)))) Edge15_6Part2L Edge15_6Part2R (by decide +kernel)
#print axioms Edge15_6Part2

end
end RectangleAudit.Double
