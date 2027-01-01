import Phase15_10
import Phase15_11
import Edge15_10Part0
import Edge15_10Part1
namespace RectangleAudit.Double
noncomputable section
set_option Elab.async false
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
theorem Edge15_10 : passLayer 15 12254 Phase15_10 Phase15_11 = true := pass3 Phase15_10 Edge15_10Part0 Edge15_10Part1 (by decide +kernel)
#print axioms Edge15_10

end
end RectangleAudit.Double
