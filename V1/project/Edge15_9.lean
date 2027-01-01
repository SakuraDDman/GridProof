import Phase15_9
import Phase15_10
import Edge15_9Part0
import Edge15_9Part1
import Edge15_9Part2
import Edge15_9Part3
namespace RectangleAudit.Double
noncomputable section
set_option Elab.async false
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
private theorem Edge15_9L : passLayer 15 12254 (lhsC Phase15_9) Phase15_10 = true := pass3 (lhsC Phase15_9) Edge15_9Part0 Edge15_9Part1 (by decide +kernel)
private theorem Edge15_9R : passLayer 15 12254 (rhsC Phase15_9) Phase15_10 = true := pass3 (rhsC Phase15_9) Edge15_9Part2 Edge15_9Part3 (by decide +kernel)
theorem Edge15_9 : passLayer 15 12254 Phase15_9 Phase15_10 = true := pass3 Phase15_9 Edge15_9L Edge15_9R (by decide +kernel)
#print axioms Edge15_9

end
end RectangleAudit.Double
