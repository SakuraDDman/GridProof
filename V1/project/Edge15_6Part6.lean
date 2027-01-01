import Phase15_6
import Phase15_7
namespace RectangleAudit.Double
noncomputable section
set_option Elab.async false
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
private theorem Edge15_6Part6LLLL : passLayer 15 12254 (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part6LLLR : passLayer 15 12254 (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part6LLL : passLayer 15 12254 (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC Phase15_6))))))) Phase15_7 = true := pass3 (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC Phase15_6))))))) Edge15_6Part6LLLL Edge15_6Part6LLLR (by decide +kernel)
private theorem Edge15_6Part6LLRL : passLayer 15 12254 (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part6LLRR : passLayer 15 12254 (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part6LLR : passLayer 15 12254 (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC Phase15_6))))))) Phase15_7 = true := pass3 (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC Phase15_6))))))) Edge15_6Part6LLRL Edge15_6Part6LLRR (by decide +kernel)
private theorem Edge15_6Part6LL : passLayer 15 12254 (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC Phase15_6)))))) Phase15_7 = true := pass3 (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC Phase15_6)))))) Edge15_6Part6LLL Edge15_6Part6LLR (by decide +kernel)
private theorem Edge15_6Part6LRLL : passLayer 15 12254 (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part6LRLR : passLayer 15 12254 (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part6LRL : passLayer 15 12254 (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC Phase15_6))))))) Phase15_7 = true := pass3 (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC Phase15_6))))))) Edge15_6Part6LRLL Edge15_6Part6LRLR (by decide +kernel)
private theorem Edge15_6Part6LRRL : passLayer 15 12254 (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part6LRRR : passLayer 15 12254 (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part6LRR : passLayer 15 12254 (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC Phase15_6))))))) Phase15_7 = true := pass3 (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC Phase15_6))))))) Edge15_6Part6LRRL Edge15_6Part6LRRR (by decide +kernel)
private theorem Edge15_6Part6LR : passLayer 15 12254 (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC Phase15_6)))))) Phase15_7 = true := pass3 (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC Phase15_6)))))) Edge15_6Part6LRL Edge15_6Part6LRR (by decide +kernel)
private theorem Edge15_6Part6L : passLayer 15 12254 (lhsC (lhsC (rhsC (rhsC (lhsC Phase15_6))))) Phase15_7 = true := pass3 (lhsC (lhsC (rhsC (rhsC (lhsC Phase15_6))))) Edge15_6Part6LL Edge15_6Part6LR (by decide +kernel)
private theorem Edge15_6Part6RLLL : passLayer 15 12254 (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part6RLLR : passLayer 15 12254 (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part6RLL : passLayer 15 12254 (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC Phase15_6))))))) Phase15_7 = true := pass3 (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC Phase15_6))))))) Edge15_6Part6RLLL Edge15_6Part6RLLR (by decide +kernel)
private theorem Edge15_6Part6RLRL : passLayer 15 12254 (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part6RLRR : passLayer 15 12254 (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part6RLR : passLayer 15 12254 (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC Phase15_6))))))) Phase15_7 = true := pass3 (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC Phase15_6))))))) Edge15_6Part6RLRL Edge15_6Part6RLRR (by decide +kernel)
private theorem Edge15_6Part6RL : passLayer 15 12254 (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC Phase15_6)))))) Phase15_7 = true := pass3 (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC Phase15_6)))))) Edge15_6Part6RLL Edge15_6Part6RLR (by decide +kernel)
private theorem Edge15_6Part6RRLL : passLayer 15 12254 (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part6RRLR : passLayer 15 12254 (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part6RRL : passLayer 15 12254 (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC Phase15_6))))))) Phase15_7 = true := pass3 (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC Phase15_6))))))) Edge15_6Part6RRLL Edge15_6Part6RRLR (by decide +kernel)
private theorem Edge15_6Part6RRRL : passLayer 15 12254 (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part6RRRR : passLayer 15 12254 (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part6RRR : passLayer 15 12254 (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC Phase15_6))))))) Phase15_7 = true := pass3 (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC Phase15_6))))))) Edge15_6Part6RRRL Edge15_6Part6RRRR (by decide +kernel)
private theorem Edge15_6Part6RR : passLayer 15 12254 (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC Phase15_6)))))) Phase15_7 = true := pass3 (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC Phase15_6)))))) Edge15_6Part6RRL Edge15_6Part6RRR (by decide +kernel)
private theorem Edge15_6Part6R : passLayer 15 12254 (rhsC (lhsC (rhsC (rhsC (lhsC Phase15_6))))) Phase15_7 = true := pass3 (rhsC (lhsC (rhsC (rhsC (lhsC Phase15_6))))) Edge15_6Part6RL Edge15_6Part6RR (by decide +kernel)
theorem Edge15_6Part6 : passLayer 15 12254 (lhsC (rhsC (rhsC (lhsC Phase15_6)))) Phase15_7 = true := pass3 (lhsC (rhsC (rhsC (lhsC Phase15_6)))) Edge15_6Part6L Edge15_6Part6R (by decide +kernel)
#print axioms Edge15_6Part6

end
end RectangleAudit.Double
