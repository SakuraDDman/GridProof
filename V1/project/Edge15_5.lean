import Phase15_5
import Phase15_6
import Edge15_5Part0
import Edge15_5Part1
import Edge15_5Part2
import Edge15_5Part3
import Edge15_5Part4
import Edge15_5Part5
import Edge15_5Part6
import Edge15_5Part7
import Edge15_5Part8
import Edge15_5Part9
import Edge15_5Part10
import Edge15_5Part11
import Edge15_5Part12
import Edge15_5Part13
import Edge15_5Part14
import Edge15_5Part15
namespace RectangleAudit.Double
noncomputable section
set_option Elab.async false
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
private theorem Edge15_5LLL : passLayer 15 12254 (lhsC (lhsC (lhsC Phase15_5))) Phase15_6 = true := pass3 (lhsC (lhsC (lhsC Phase15_5))) Edge15_5Part0 Edge15_5Part1 (by decide +kernel)
private theorem Edge15_5LLR : passLayer 15 12254 (rhsC (lhsC (lhsC Phase15_5))) Phase15_6 = true := pass3 (rhsC (lhsC (lhsC Phase15_5))) Edge15_5Part2 Edge15_5Part3 (by decide +kernel)
private theorem Edge15_5LL : passLayer 15 12254 (lhsC (lhsC Phase15_5)) Phase15_6 = true := pass3 (lhsC (lhsC Phase15_5)) Edge15_5LLL Edge15_5LLR (by decide +kernel)
private theorem Edge15_5LRL : passLayer 15 12254 (lhsC (rhsC (lhsC Phase15_5))) Phase15_6 = true := pass3 (lhsC (rhsC (lhsC Phase15_5))) Edge15_5Part4 Edge15_5Part5 (by decide +kernel)
private theorem Edge15_5LRR : passLayer 15 12254 (rhsC (rhsC (lhsC Phase15_5))) Phase15_6 = true := pass3 (rhsC (rhsC (lhsC Phase15_5))) Edge15_5Part6 Edge15_5Part7 (by decide +kernel)
private theorem Edge15_5LR : passLayer 15 12254 (rhsC (lhsC Phase15_5)) Phase15_6 = true := pass3 (rhsC (lhsC Phase15_5)) Edge15_5LRL Edge15_5LRR (by decide +kernel)
private theorem Edge15_5L : passLayer 15 12254 (lhsC Phase15_5) Phase15_6 = true := pass3 (lhsC Phase15_5) Edge15_5LL Edge15_5LR (by decide +kernel)
private theorem Edge15_5RLL : passLayer 15 12254 (lhsC (lhsC (rhsC Phase15_5))) Phase15_6 = true := pass3 (lhsC (lhsC (rhsC Phase15_5))) Edge15_5Part8 Edge15_5Part9 (by decide +kernel)
private theorem Edge15_5RLR : passLayer 15 12254 (rhsC (lhsC (rhsC Phase15_5))) Phase15_6 = true := pass3 (rhsC (lhsC (rhsC Phase15_5))) Edge15_5Part10 Edge15_5Part11 (by decide +kernel)
private theorem Edge15_5RL : passLayer 15 12254 (lhsC (rhsC Phase15_5)) Phase15_6 = true := pass3 (lhsC (rhsC Phase15_5)) Edge15_5RLL Edge15_5RLR (by decide +kernel)
private theorem Edge15_5RRL : passLayer 15 12254 (lhsC (rhsC (rhsC Phase15_5))) Phase15_6 = true := pass3 (lhsC (rhsC (rhsC Phase15_5))) Edge15_5Part12 Edge15_5Part13 (by decide +kernel)
private theorem Edge15_5RRR : passLayer 15 12254 (rhsC (rhsC (rhsC Phase15_5))) Phase15_6 = true := pass3 (rhsC (rhsC (rhsC Phase15_5))) Edge15_5Part14 Edge15_5Part15 (by decide +kernel)
private theorem Edge15_5RR : passLayer 15 12254 (rhsC (rhsC Phase15_5)) Phase15_6 = true := pass3 (rhsC (rhsC Phase15_5)) Edge15_5RRL Edge15_5RRR (by decide +kernel)
private theorem Edge15_5R : passLayer 15 12254 (rhsC Phase15_5) Phase15_6 = true := pass3 (rhsC Phase15_5) Edge15_5RL Edge15_5RR (by decide +kernel)
theorem Edge15_5 : passLayer 15 12254 Phase15_5 Phase15_6 = true := pass3 Phase15_5 Edge15_5L Edge15_5R (by decide +kernel)
#print axioms Edge15_5

end
end RectangleAudit.Double
