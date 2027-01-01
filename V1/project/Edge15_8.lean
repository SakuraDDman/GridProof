import Phase15_8
import Phase15_9
import Edge15_8Part0
import Edge15_8Part1
import Edge15_8Part2
import Edge15_8Part3
namespace RectangleAudit.Double
noncomputable section
set_option Elab.async false
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
private theorem Edge15_8L : passLayer 15 12254 (lhsC Phase15_8) Phase15_9 = true := pass3 (lhsC Phase15_8) Edge15_8Part0 Edge15_8Part1 (by decide +kernel)
private theorem Edge15_8R : passLayer 15 12254 (rhsC Phase15_8) Phase15_9 = true := pass3 (rhsC Phase15_8) Edge15_8Part2 Edge15_8Part3 (by decide +kernel)
theorem Edge15_8 : passLayer 15 12254 Phase15_8 Phase15_9 = true := pass3 Phase15_8 Edge15_8L Edge15_8R (by decide +kernel)
#print axioms Edge15_8

end
end RectangleAudit.Double
