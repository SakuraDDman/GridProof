import MemoTight
import Edge16_8Batch0
import MemoDB16
import Phase16_8
import Phase16_9
namespace RectangleAudit.Double
noncomputable section
set_option Elab.async false
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
theorem Edge16_8 : Rapid.pass Rapid.DB16.bank 16 12482 Phase16_8 Phase16_9 = true := Rapid.split3 Phase16_8 Edge16_8Part0 Edge16_8Part1 (by decide +kernel)
#print axioms Edge16_8

end
end RectangleAudit.Double
