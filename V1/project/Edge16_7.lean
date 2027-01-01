import MemoTight
import Edge16_7Batch0
import MemoDB16
import Phase16_7
import Phase16_8
namespace RectangleAudit.Double
noncomputable section
set_option Elab.async false
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
private theorem Edge16_7L : Rapid.pass Rapid.DB16.bank 16 12482 (lhsC Phase16_7) Phase16_8 = true := Rapid.split3 (lhsC Phase16_7) Edge16_7Part0 Edge16_7Part1 (by decide +kernel)
private theorem Edge16_7R : Rapid.pass Rapid.DB16.bank 16 12482 (rhsC Phase16_7) Phase16_8 = true := Rapid.split3 (rhsC Phase16_7) Edge16_7Part2 Edge16_7Part3 (by decide +kernel)
theorem Edge16_7 : Rapid.pass Rapid.DB16.bank 16 12482 Phase16_7 Phase16_8 = true := Rapid.split3 Phase16_7 Edge16_7L Edge16_7R (by decide +kernel)
#print axioms Edge16_7

end
end RectangleAudit.Double
