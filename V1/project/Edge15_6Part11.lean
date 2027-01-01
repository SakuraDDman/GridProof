import Phase15_6
import Phase15_7
namespace RectangleAudit.Double
noncomputable section
set_option Elab.async false
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
private theorem Edge15_6Part11LLLL : passLayer 15 12254 (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part11LLLR : passLayer 15 12254 (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part11LLL : passLayer 15 12254 (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC Phase15_6))))))) Phase15_7 = true := pass3 (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC Phase15_6))))))) Edge15_6Part11LLLL Edge15_6Part11LLLR (by decide +kernel)
private theorem Edge15_6Part11LLRL : passLayer 15 12254 (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part11LLRR : passLayer 15 12254 (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part11LLR : passLayer 15 12254 (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC Phase15_6))))))) Phase15_7 = true := pass3 (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC Phase15_6))))))) Edge15_6Part11LLRL Edge15_6Part11LLRR (by decide +kernel)
private theorem Edge15_6Part11LL : passLayer 15 12254 (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC Phase15_6)))))) Phase15_7 = true := pass3 (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC Phase15_6)))))) Edge15_6Part11LLL Edge15_6Part11LLR (by decide +kernel)
private theorem Edge15_6Part11LRLL : passLayer 15 12254 (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part11LRLR : passLayer 15 12254 (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part11LRL : passLayer 15 12254 (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC Phase15_6))))))) Phase15_7 = true := pass3 (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC Phase15_6))))))) Edge15_6Part11LRLL Edge15_6Part11LRLR (by decide +kernel)
private theorem Edge15_6Part11LRRL : passLayer 15 12254 (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part11LRRR : passLayer 15 12254 (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part11LRR : passLayer 15 12254 (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC Phase15_6))))))) Phase15_7 = true := pass3 (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC Phase15_6))))))) Edge15_6Part11LRRL Edge15_6Part11LRRR (by decide +kernel)
private theorem Edge15_6Part11LR : passLayer 15 12254 (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC Phase15_6)))))) Phase15_7 = true := pass3 (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC Phase15_6)))))) Edge15_6Part11LRL Edge15_6Part11LRR (by decide +kernel)
private theorem Edge15_6Part11L : passLayer 15 12254 (lhsC (rhsC (rhsC (lhsC (rhsC Phase15_6))))) Phase15_7 = true := pass3 (lhsC (rhsC (rhsC (lhsC (rhsC Phase15_6))))) Edge15_6Part11LL Edge15_6Part11LR (by decide +kernel)
private theorem Edge15_6Part11RLLL : passLayer 15 12254 (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part11RLLR : passLayer 15 12254 (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part11RLL : passLayer 15 12254 (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC Phase15_6))))))) Phase15_7 = true := pass3 (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC Phase15_6))))))) Edge15_6Part11RLLL Edge15_6Part11RLLR (by decide +kernel)
private theorem Edge15_6Part11RLRL : passLayer 15 12254 (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part11RLRR : passLayer 15 12254 (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part11RLR : passLayer 15 12254 (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC Phase15_6))))))) Phase15_7 = true := pass3 (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC Phase15_6))))))) Edge15_6Part11RLRL Edge15_6Part11RLRR (by decide +kernel)
private theorem Edge15_6Part11RL : passLayer 15 12254 (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC Phase15_6)))))) Phase15_7 = true := pass3 (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC Phase15_6)))))) Edge15_6Part11RLL Edge15_6Part11RLR (by decide +kernel)
private theorem Edge15_6Part11RRLL : passLayer 15 12254 (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part11RRLR : passLayer 15 12254 (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part11RRL : passLayer 15 12254 (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC Phase15_6))))))) Phase15_7 = true := pass3 (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC Phase15_6))))))) Edge15_6Part11RRLL Edge15_6Part11RRLR (by decide +kernel)
private theorem Edge15_6Part11RRRL : passLayer 15 12254 (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part11RRRR : passLayer 15 12254 (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part11RRR : passLayer 15 12254 (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC Phase15_6))))))) Phase15_7 = true := pass3 (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC Phase15_6))))))) Edge15_6Part11RRRL Edge15_6Part11RRRR (by decide +kernel)
private theorem Edge15_6Part11RR : passLayer 15 12254 (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC Phase15_6)))))) Phase15_7 = true := pass3 (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC Phase15_6)))))) Edge15_6Part11RRL Edge15_6Part11RRR (by decide +kernel)
private theorem Edge15_6Part11R : passLayer 15 12254 (rhsC (rhsC (rhsC (lhsC (rhsC Phase15_6))))) Phase15_7 = true := pass3 (rhsC (rhsC (rhsC (lhsC (rhsC Phase15_6))))) Edge15_6Part11RL Edge15_6Part11RR (by decide +kernel)
theorem Edge15_6Part11 : passLayer 15 12254 (rhsC (rhsC (lhsC (rhsC Phase15_6)))) Phase15_7 = true := pass3 (rhsC (rhsC (lhsC (rhsC Phase15_6)))) Edge15_6Part11L Edge15_6Part11R (by decide +kernel)
#print axioms Edge15_6Part11

end
end RectangleAudit.Double
