import MemoTight
import Edge16_6Batch0
import Edge16_6Batch1
import MemoDB16
import Phase16_6
import Phase16_7
namespace RectangleAudit.Double
noncomputable section
set_option Elab.async false
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
private theorem Edge16_6LLL : Rapid.pass Rapid.DB16.bank 16 12482 (lhsC (lhsC (lhsC Phase16_6))) Phase16_7 = true := Rapid.split3 (lhsC (lhsC (lhsC Phase16_6))) Edge16_6Part0 Edge16_6Part1 (by decide +kernel)
private theorem Edge16_6LLR : Rapid.pass Rapid.DB16.bank 16 12482 (rhsC (lhsC (lhsC Phase16_6))) Phase16_7 = true := Rapid.split3 (rhsC (lhsC (lhsC Phase16_6))) Edge16_6Part2 Edge16_6Part3 (by decide +kernel)
private theorem Edge16_6LL : Rapid.pass Rapid.DB16.bank 16 12482 (lhsC (lhsC Phase16_6)) Phase16_7 = true := Rapid.split3 (lhsC (lhsC Phase16_6)) Edge16_6LLL Edge16_6LLR (by decide +kernel)
private theorem Edge16_6LRL : Rapid.pass Rapid.DB16.bank 16 12482 (lhsC (rhsC (lhsC Phase16_6))) Phase16_7 = true := Rapid.split3 (lhsC (rhsC (lhsC Phase16_6))) Edge16_6Part4 Edge16_6Part5 (by decide +kernel)
private theorem Edge16_6LRR : Rapid.pass Rapid.DB16.bank 16 12482 (rhsC (rhsC (lhsC Phase16_6))) Phase16_7 = true := Rapid.split3 (rhsC (rhsC (lhsC Phase16_6))) Edge16_6Part6 Edge16_6Part7 (by decide +kernel)
private theorem Edge16_6LR : Rapid.pass Rapid.DB16.bank 16 12482 (rhsC (lhsC Phase16_6)) Phase16_7 = true := Rapid.split3 (rhsC (lhsC Phase16_6)) Edge16_6LRL Edge16_6LRR (by decide +kernel)
private theorem Edge16_6L : Rapid.pass Rapid.DB16.bank 16 12482 (lhsC Phase16_6) Phase16_7 = true := Rapid.split3 (lhsC Phase16_6) Edge16_6LL Edge16_6LR (by decide +kernel)
private theorem Edge16_6RLL : Rapid.pass Rapid.DB16.bank 16 12482 (lhsC (lhsC (rhsC Phase16_6))) Phase16_7 = true := Rapid.split3 (lhsC (lhsC (rhsC Phase16_6))) Edge16_6Part8 Edge16_6Part9 (by decide +kernel)
private theorem Edge16_6RLR : Rapid.pass Rapid.DB16.bank 16 12482 (rhsC (lhsC (rhsC Phase16_6))) Phase16_7 = true := Rapid.split3 (rhsC (lhsC (rhsC Phase16_6))) Edge16_6Part10 Edge16_6Part11 (by decide +kernel)
private theorem Edge16_6RL : Rapid.pass Rapid.DB16.bank 16 12482 (lhsC (rhsC Phase16_6)) Phase16_7 = true := Rapid.split3 (lhsC (rhsC Phase16_6)) Edge16_6RLL Edge16_6RLR (by decide +kernel)
private theorem Edge16_6RRL : Rapid.pass Rapid.DB16.bank 16 12482 (lhsC (rhsC (rhsC Phase16_6))) Phase16_7 = true := Rapid.split3 (lhsC (rhsC (rhsC Phase16_6))) Edge16_6Part12 Edge16_6Part13 (by decide +kernel)
private theorem Edge16_6RRR : Rapid.pass Rapid.DB16.bank 16 12482 (rhsC (rhsC (rhsC Phase16_6))) Phase16_7 = true := Rapid.split3 (rhsC (rhsC (rhsC Phase16_6))) Edge16_6Part14 Edge16_6Part15 (by decide +kernel)
private theorem Edge16_6RR : Rapid.pass Rapid.DB16.bank 16 12482 (rhsC (rhsC Phase16_6)) Phase16_7 = true := Rapid.split3 (rhsC (rhsC Phase16_6)) Edge16_6RRL Edge16_6RRR (by decide +kernel)
private theorem Edge16_6R : Rapid.pass Rapid.DB16.bank 16 12482 (rhsC Phase16_6) Phase16_7 = true := Rapid.split3 (rhsC Phase16_6) Edge16_6RL Edge16_6RR (by decide +kernel)
theorem Edge16_6 : Rapid.pass Rapid.DB16.bank 16 12482 Phase16_6 Phase16_7 = true := Rapid.split3 Phase16_6 Edge16_6L Edge16_6R (by decide +kernel)
#print axioms Edge16_6

end
end RectangleAudit.Double
