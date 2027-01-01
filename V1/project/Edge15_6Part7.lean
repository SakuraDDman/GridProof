import Phase15_6
import Phase15_7
namespace RectangleAudit.Double
noncomputable section
set_option Elab.async false
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
private theorem Edge15_6Part7LLLL : passLayer 15 12254 (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part7LLLR : passLayer 15 12254 (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part7LLL : passLayer 15 12254 (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC Phase15_6))))))) Phase15_7 = true := pass3 (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC Phase15_6))))))) Edge15_6Part7LLLL Edge15_6Part7LLLR (by decide +kernel)
private theorem Edge15_6Part7LLRL : passLayer 15 12254 (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part7LLRR : passLayer 15 12254 (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part7LLR : passLayer 15 12254 (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC Phase15_6))))))) Phase15_7 = true := pass3 (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC Phase15_6))))))) Edge15_6Part7LLRL Edge15_6Part7LLRR (by decide +kernel)
private theorem Edge15_6Part7LL : passLayer 15 12254 (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC Phase15_6)))))) Phase15_7 = true := pass3 (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC Phase15_6)))))) Edge15_6Part7LLL Edge15_6Part7LLR (by decide +kernel)
private theorem Edge15_6Part7LRLL : passLayer 15 12254 (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part7LRLR : passLayer 15 12254 (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part7LRL : passLayer 15 12254 (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC Phase15_6))))))) Phase15_7 = true := pass3 (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC Phase15_6))))))) Edge15_6Part7LRLL Edge15_6Part7LRLR (by decide +kernel)
private theorem Edge15_6Part7LRRL : passLayer 15 12254 (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part7LRRR : passLayer 15 12254 (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part7LRR : passLayer 15 12254 (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC Phase15_6))))))) Phase15_7 = true := pass3 (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC Phase15_6))))))) Edge15_6Part7LRRL Edge15_6Part7LRRR (by decide +kernel)
private theorem Edge15_6Part7LR : passLayer 15 12254 (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC Phase15_6)))))) Phase15_7 = true := pass3 (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC Phase15_6)))))) Edge15_6Part7LRL Edge15_6Part7LRR (by decide +kernel)
private theorem Edge15_6Part7L : passLayer 15 12254 (lhsC (rhsC (rhsC (rhsC (lhsC Phase15_6))))) Phase15_7 = true := pass3 (lhsC (rhsC (rhsC (rhsC (lhsC Phase15_6))))) Edge15_6Part7LL Edge15_6Part7LR (by decide +kernel)
private theorem Edge15_6Part7RLLL : passLayer 15 12254 (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part7RLLR : passLayer 15 12254 (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part7RLL : passLayer 15 12254 (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC Phase15_6))))))) Phase15_7 = true := pass3 (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC Phase15_6))))))) Edge15_6Part7RLLL Edge15_6Part7RLLR (by decide +kernel)
private theorem Edge15_6Part7RLRL : passLayer 15 12254 (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part7RLRR : passLayer 15 12254 (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part7RLR : passLayer 15 12254 (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC Phase15_6))))))) Phase15_7 = true := pass3 (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC Phase15_6))))))) Edge15_6Part7RLRL Edge15_6Part7RLRR (by decide +kernel)
private theorem Edge15_6Part7RL : passLayer 15 12254 (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC Phase15_6)))))) Phase15_7 = true := pass3 (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC Phase15_6)))))) Edge15_6Part7RLL Edge15_6Part7RLR (by decide +kernel)
private theorem Edge15_6Part7RRLL : passLayer 15 12254 (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part7RRLR : passLayer 15 12254 (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part7RRL : passLayer 15 12254 (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC Phase15_6))))))) Phase15_7 = true := pass3 (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC Phase15_6))))))) Edge15_6Part7RRLL Edge15_6Part7RRLR (by decide +kernel)
private theorem Edge15_6Part7RRRL : passLayer 15 12254 (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part7RRRR : passLayer 15 12254 (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part7RRR : passLayer 15 12254 (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC Phase15_6))))))) Phase15_7 = true := pass3 (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC Phase15_6))))))) Edge15_6Part7RRRL Edge15_6Part7RRRR (by decide +kernel)
private theorem Edge15_6Part7RR : passLayer 15 12254 (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC Phase15_6)))))) Phase15_7 = true := pass3 (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC Phase15_6)))))) Edge15_6Part7RRL Edge15_6Part7RRR (by decide +kernel)
private theorem Edge15_6Part7R : passLayer 15 12254 (rhsC (rhsC (rhsC (rhsC (lhsC Phase15_6))))) Phase15_7 = true := pass3 (rhsC (rhsC (rhsC (rhsC (lhsC Phase15_6))))) Edge15_6Part7RL Edge15_6Part7RR (by decide +kernel)
theorem Edge15_6Part7 : passLayer 15 12254 (rhsC (rhsC (rhsC (lhsC Phase15_6)))) Phase15_7 = true := pass3 (rhsC (rhsC (rhsC (lhsC Phase15_6)))) Edge15_6Part7L Edge15_6Part7R (by decide +kernel)
#print axioms Edge15_6Part7

end
end RectangleAudit.Double
