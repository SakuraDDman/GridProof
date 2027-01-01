import Phase15_6
import Phase15_7
namespace RectangleAudit.Double
noncomputable section
set_option Elab.async false
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
private theorem Edge15_6Part10LLLL : passLayer 15 12254 (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part10LLLR : passLayer 15 12254 (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part10LLL : passLayer 15 12254 (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC Phase15_6))))))) Phase15_7 = true := pass3 (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC Phase15_6))))))) Edge15_6Part10LLLL Edge15_6Part10LLLR (by decide +kernel)
private theorem Edge15_6Part10LLRL : passLayer 15 12254 (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part10LLRR : passLayer 15 12254 (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part10LLR : passLayer 15 12254 (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC Phase15_6))))))) Phase15_7 = true := pass3 (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC Phase15_6))))))) Edge15_6Part10LLRL Edge15_6Part10LLRR (by decide +kernel)
private theorem Edge15_6Part10LL : passLayer 15 12254 (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC Phase15_6)))))) Phase15_7 = true := pass3 (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC Phase15_6)))))) Edge15_6Part10LLL Edge15_6Part10LLR (by decide +kernel)
private theorem Edge15_6Part10LRLL : passLayer 15 12254 (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part10LRLR : passLayer 15 12254 (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part10LRL : passLayer 15 12254 (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC Phase15_6))))))) Phase15_7 = true := pass3 (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC Phase15_6))))))) Edge15_6Part10LRLL Edge15_6Part10LRLR (by decide +kernel)
private theorem Edge15_6Part10LRRL : passLayer 15 12254 (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part10LRRR : passLayer 15 12254 (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part10LRR : passLayer 15 12254 (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC Phase15_6))))))) Phase15_7 = true := pass3 (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC Phase15_6))))))) Edge15_6Part10LRRL Edge15_6Part10LRRR (by decide +kernel)
private theorem Edge15_6Part10LR : passLayer 15 12254 (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC Phase15_6)))))) Phase15_7 = true := pass3 (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC Phase15_6)))))) Edge15_6Part10LRL Edge15_6Part10LRR (by decide +kernel)
private theorem Edge15_6Part10L : passLayer 15 12254 (lhsC (lhsC (rhsC (lhsC (rhsC Phase15_6))))) Phase15_7 = true := pass3 (lhsC (lhsC (rhsC (lhsC (rhsC Phase15_6))))) Edge15_6Part10LL Edge15_6Part10LR (by decide +kernel)
private theorem Edge15_6Part10RLLL : passLayer 15 12254 (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part10RLLR : passLayer 15 12254 (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part10RLL : passLayer 15 12254 (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC Phase15_6))))))) Phase15_7 = true := pass3 (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC Phase15_6))))))) Edge15_6Part10RLLL Edge15_6Part10RLLR (by decide +kernel)
private theorem Edge15_6Part10RLRL : passLayer 15 12254 (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part10RLRR : passLayer 15 12254 (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part10RLR : passLayer 15 12254 (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC Phase15_6))))))) Phase15_7 = true := pass3 (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC Phase15_6))))))) Edge15_6Part10RLRL Edge15_6Part10RLRR (by decide +kernel)
private theorem Edge15_6Part10RL : passLayer 15 12254 (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC Phase15_6)))))) Phase15_7 = true := pass3 (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC Phase15_6)))))) Edge15_6Part10RLL Edge15_6Part10RLR (by decide +kernel)
private theorem Edge15_6Part10RRLL : passLayer 15 12254 (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part10RRLR : passLayer 15 12254 (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part10RRL : passLayer 15 12254 (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC Phase15_6))))))) Phase15_7 = true := pass3 (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC Phase15_6))))))) Edge15_6Part10RRLL Edge15_6Part10RRLR (by decide +kernel)
private theorem Edge15_6Part10RRRL : passLayer 15 12254 (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part10RRRR : passLayer 15 12254 (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part10RRR : passLayer 15 12254 (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC Phase15_6))))))) Phase15_7 = true := pass3 (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC Phase15_6))))))) Edge15_6Part10RRRL Edge15_6Part10RRRR (by decide +kernel)
private theorem Edge15_6Part10RR : passLayer 15 12254 (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC Phase15_6)))))) Phase15_7 = true := pass3 (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC Phase15_6)))))) Edge15_6Part10RRL Edge15_6Part10RRR (by decide +kernel)
private theorem Edge15_6Part10R : passLayer 15 12254 (rhsC (lhsC (rhsC (lhsC (rhsC Phase15_6))))) Phase15_7 = true := pass3 (rhsC (lhsC (rhsC (lhsC (rhsC Phase15_6))))) Edge15_6Part10RL Edge15_6Part10RR (by decide +kernel)
theorem Edge15_6Part10 : passLayer 15 12254 (lhsC (rhsC (lhsC (rhsC Phase15_6)))) Phase15_7 = true := pass3 (lhsC (rhsC (lhsC (rhsC Phase15_6)))) Edge15_6Part10L Edge15_6Part10R (by decide +kernel)
#print axioms Edge15_6Part10

end
end RectangleAudit.Double
