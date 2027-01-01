import Phase15_4
import Phase15_5
import Edge15_4Part0
import Edge15_4Part1
import Edge15_4Part2
import Edge15_4Part3
import Edge15_4Part4
import Edge15_4Part5
import Edge15_4Part6
import Edge15_4Part7
import Edge15_4Part8
import Edge15_4Part9
import Edge15_4Part10
import Edge15_4Part11
import Edge15_4Part12
import Edge15_4Part13
import Edge15_4Part14
import Edge15_4Part15
import Edge15_4Part16
import Edge15_4Part17
import Edge15_4Part18
import Edge15_4Part19
import Edge15_4Part20
import Edge15_4Part21
import Edge15_4Part22
import Edge15_4Part23
import Edge15_4Part24
import Edge15_4Part25
import Edge15_4Part26
import Edge15_4Part27
import Edge15_4Part28
import Edge15_4Part29
import Edge15_4Part30
import Edge15_4Part31
namespace RectangleAudit.Double
noncomputable section
set_option Elab.async false
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
private theorem Edge15_4LLLL : passLayer 15 12254 (lhsC (lhsC (lhsC (lhsC Phase15_4)))) Phase15_5 = true := pass3 (lhsC (lhsC (lhsC (lhsC Phase15_4)))) Edge15_4Part0 Edge15_4Part1 (by decide +kernel)
private theorem Edge15_4LLLR : passLayer 15 12254 (rhsC (lhsC (lhsC (lhsC Phase15_4)))) Phase15_5 = true := pass3 (rhsC (lhsC (lhsC (lhsC Phase15_4)))) Edge15_4Part2 Edge15_4Part3 (by decide +kernel)
private theorem Edge15_4LLL : passLayer 15 12254 (lhsC (lhsC (lhsC Phase15_4))) Phase15_5 = true := pass3 (lhsC (lhsC (lhsC Phase15_4))) Edge15_4LLLL Edge15_4LLLR (by decide +kernel)
private theorem Edge15_4LLRL : passLayer 15 12254 (lhsC (rhsC (lhsC (lhsC Phase15_4)))) Phase15_5 = true := pass3 (lhsC (rhsC (lhsC (lhsC Phase15_4)))) Edge15_4Part4 Edge15_4Part5 (by decide +kernel)
private theorem Edge15_4LLRR : passLayer 15 12254 (rhsC (rhsC (lhsC (lhsC Phase15_4)))) Phase15_5 = true := pass3 (rhsC (rhsC (lhsC (lhsC Phase15_4)))) Edge15_4Part6 Edge15_4Part7 (by decide +kernel)
private theorem Edge15_4LLR : passLayer 15 12254 (rhsC (lhsC (lhsC Phase15_4))) Phase15_5 = true := pass3 (rhsC (lhsC (lhsC Phase15_4))) Edge15_4LLRL Edge15_4LLRR (by decide +kernel)
private theorem Edge15_4LL : passLayer 15 12254 (lhsC (lhsC Phase15_4)) Phase15_5 = true := pass3 (lhsC (lhsC Phase15_4)) Edge15_4LLL Edge15_4LLR (by decide +kernel)
private theorem Edge15_4LRLL : passLayer 15 12254 (lhsC (lhsC (rhsC (lhsC Phase15_4)))) Phase15_5 = true := pass3 (lhsC (lhsC (rhsC (lhsC Phase15_4)))) Edge15_4Part8 Edge15_4Part9 (by decide +kernel)
private theorem Edge15_4LRLR : passLayer 15 12254 (rhsC (lhsC (rhsC (lhsC Phase15_4)))) Phase15_5 = true := pass3 (rhsC (lhsC (rhsC (lhsC Phase15_4)))) Edge15_4Part10 Edge15_4Part11 (by decide +kernel)
private theorem Edge15_4LRL : passLayer 15 12254 (lhsC (rhsC (lhsC Phase15_4))) Phase15_5 = true := pass3 (lhsC (rhsC (lhsC Phase15_4))) Edge15_4LRLL Edge15_4LRLR (by decide +kernel)
private theorem Edge15_4LRRL : passLayer 15 12254 (lhsC (rhsC (rhsC (lhsC Phase15_4)))) Phase15_5 = true := pass3 (lhsC (rhsC (rhsC (lhsC Phase15_4)))) Edge15_4Part12 Edge15_4Part13 (by decide +kernel)
private theorem Edge15_4LRRR : passLayer 15 12254 (rhsC (rhsC (rhsC (lhsC Phase15_4)))) Phase15_5 = true := pass3 (rhsC (rhsC (rhsC (lhsC Phase15_4)))) Edge15_4Part14 Edge15_4Part15 (by decide +kernel)
private theorem Edge15_4LRR : passLayer 15 12254 (rhsC (rhsC (lhsC Phase15_4))) Phase15_5 = true := pass3 (rhsC (rhsC (lhsC Phase15_4))) Edge15_4LRRL Edge15_4LRRR (by decide +kernel)
private theorem Edge15_4LR : passLayer 15 12254 (rhsC (lhsC Phase15_4)) Phase15_5 = true := pass3 (rhsC (lhsC Phase15_4)) Edge15_4LRL Edge15_4LRR (by decide +kernel)
private theorem Edge15_4L : passLayer 15 12254 (lhsC Phase15_4) Phase15_5 = true := pass3 (lhsC Phase15_4) Edge15_4LL Edge15_4LR (by decide +kernel)
private theorem Edge15_4RLLL : passLayer 15 12254 (lhsC (lhsC (lhsC (rhsC Phase15_4)))) Phase15_5 = true := pass3 (lhsC (lhsC (lhsC (rhsC Phase15_4)))) Edge15_4Part16 Edge15_4Part17 (by decide +kernel)
private theorem Edge15_4RLLR : passLayer 15 12254 (rhsC (lhsC (lhsC (rhsC Phase15_4)))) Phase15_5 = true := pass3 (rhsC (lhsC (lhsC (rhsC Phase15_4)))) Edge15_4Part18 Edge15_4Part19 (by decide +kernel)
private theorem Edge15_4RLL : passLayer 15 12254 (lhsC (lhsC (rhsC Phase15_4))) Phase15_5 = true := pass3 (lhsC (lhsC (rhsC Phase15_4))) Edge15_4RLLL Edge15_4RLLR (by decide +kernel)
private theorem Edge15_4RLRL : passLayer 15 12254 (lhsC (rhsC (lhsC (rhsC Phase15_4)))) Phase15_5 = true := pass3 (lhsC (rhsC (lhsC (rhsC Phase15_4)))) Edge15_4Part20 Edge15_4Part21 (by decide +kernel)
private theorem Edge15_4RLRR : passLayer 15 12254 (rhsC (rhsC (lhsC (rhsC Phase15_4)))) Phase15_5 = true := pass3 (rhsC (rhsC (lhsC (rhsC Phase15_4)))) Edge15_4Part22 Edge15_4Part23 (by decide +kernel)
private theorem Edge15_4RLR : passLayer 15 12254 (rhsC (lhsC (rhsC Phase15_4))) Phase15_5 = true := pass3 (rhsC (lhsC (rhsC Phase15_4))) Edge15_4RLRL Edge15_4RLRR (by decide +kernel)
private theorem Edge15_4RL : passLayer 15 12254 (lhsC (rhsC Phase15_4)) Phase15_5 = true := pass3 (lhsC (rhsC Phase15_4)) Edge15_4RLL Edge15_4RLR (by decide +kernel)
private theorem Edge15_4RRLL : passLayer 15 12254 (lhsC (lhsC (rhsC (rhsC Phase15_4)))) Phase15_5 = true := pass3 (lhsC (lhsC (rhsC (rhsC Phase15_4)))) Edge15_4Part24 Edge15_4Part25 (by decide +kernel)
private theorem Edge15_4RRLR : passLayer 15 12254 (rhsC (lhsC (rhsC (rhsC Phase15_4)))) Phase15_5 = true := pass3 (rhsC (lhsC (rhsC (rhsC Phase15_4)))) Edge15_4Part26 Edge15_4Part27 (by decide +kernel)
private theorem Edge15_4RRL : passLayer 15 12254 (lhsC (rhsC (rhsC Phase15_4))) Phase15_5 = true := pass3 (lhsC (rhsC (rhsC Phase15_4))) Edge15_4RRLL Edge15_4RRLR (by decide +kernel)
private theorem Edge15_4RRRL : passLayer 15 12254 (lhsC (rhsC (rhsC (rhsC Phase15_4)))) Phase15_5 = true := pass3 (lhsC (rhsC (rhsC (rhsC Phase15_4)))) Edge15_4Part28 Edge15_4Part29 (by decide +kernel)
private theorem Edge15_4RRRR : passLayer 15 12254 (rhsC (rhsC (rhsC (rhsC Phase15_4)))) Phase15_5 = true := pass3 (rhsC (rhsC (rhsC (rhsC Phase15_4)))) Edge15_4Part30 Edge15_4Part31 (by decide +kernel)
private theorem Edge15_4RRR : passLayer 15 12254 (rhsC (rhsC (rhsC Phase15_4))) Phase15_5 = true := pass3 (rhsC (rhsC (rhsC Phase15_4))) Edge15_4RRRL Edge15_4RRRR (by decide +kernel)
private theorem Edge15_4RR : passLayer 15 12254 (rhsC (rhsC Phase15_4)) Phase15_5 = true := pass3 (rhsC (rhsC Phase15_4)) Edge15_4RRL Edge15_4RRR (by decide +kernel)
private theorem Edge15_4R : passLayer 15 12254 (rhsC Phase15_4) Phase15_5 = true := pass3 (rhsC Phase15_4) Edge15_4RL Edge15_4RR (by decide +kernel)
theorem Edge15_4 : passLayer 15 12254 Phase15_4 Phase15_5 = true := pass3 Phase15_4 Edge15_4L Edge15_4R (by decide +kernel)
#print axioms Edge15_4

end
end RectangleAudit.Double
