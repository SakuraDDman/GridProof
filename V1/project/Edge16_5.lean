import MemoTight
import Edge16_5Batch0
import Edge16_5Batch1
import Edge16_5Batch2
import Edge16_5Batch3
import MemoDB16
import Phase16_5
import Phase16_6
namespace RectangleAudit.Double
noncomputable section
set_option Elab.async false
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
private theorem Edge16_5LLLL : Rapid.pass Rapid.DB16.bank 16 12482 (lhsC (lhsC (lhsC (lhsC Phase16_5)))) Phase16_6 = true := Rapid.split3 (lhsC (lhsC (lhsC (lhsC Phase16_5)))) Edge16_5Part0 Edge16_5Part1 (by decide +kernel)
private theorem Edge16_5LLLR : Rapid.pass Rapid.DB16.bank 16 12482 (rhsC (lhsC (lhsC (lhsC Phase16_5)))) Phase16_6 = true := Rapid.split3 (rhsC (lhsC (lhsC (lhsC Phase16_5)))) Edge16_5Part2 Edge16_5Part3 (by decide +kernel)
private theorem Edge16_5LLL : Rapid.pass Rapid.DB16.bank 16 12482 (lhsC (lhsC (lhsC Phase16_5))) Phase16_6 = true := Rapid.split3 (lhsC (lhsC (lhsC Phase16_5))) Edge16_5LLLL Edge16_5LLLR (by decide +kernel)
private theorem Edge16_5LLRL : Rapid.pass Rapid.DB16.bank 16 12482 (lhsC (rhsC (lhsC (lhsC Phase16_5)))) Phase16_6 = true := Rapid.split3 (lhsC (rhsC (lhsC (lhsC Phase16_5)))) Edge16_5Part4 Edge16_5Part5 (by decide +kernel)
private theorem Edge16_5LLRR : Rapid.pass Rapid.DB16.bank 16 12482 (rhsC (rhsC (lhsC (lhsC Phase16_5)))) Phase16_6 = true := Rapid.split3 (rhsC (rhsC (lhsC (lhsC Phase16_5)))) Edge16_5Part6 Edge16_5Part7 (by decide +kernel)
private theorem Edge16_5LLR : Rapid.pass Rapid.DB16.bank 16 12482 (rhsC (lhsC (lhsC Phase16_5))) Phase16_6 = true := Rapid.split3 (rhsC (lhsC (lhsC Phase16_5))) Edge16_5LLRL Edge16_5LLRR (by decide +kernel)
private theorem Edge16_5LL : Rapid.pass Rapid.DB16.bank 16 12482 (lhsC (lhsC Phase16_5)) Phase16_6 = true := Rapid.split3 (lhsC (lhsC Phase16_5)) Edge16_5LLL Edge16_5LLR (by decide +kernel)
private theorem Edge16_5LRLL : Rapid.pass Rapid.DB16.bank 16 12482 (lhsC (lhsC (rhsC (lhsC Phase16_5)))) Phase16_6 = true := Rapid.split3 (lhsC (lhsC (rhsC (lhsC Phase16_5)))) Edge16_5Part8 Edge16_5Part9 (by decide +kernel)
private theorem Edge16_5LRLR : Rapid.pass Rapid.DB16.bank 16 12482 (rhsC (lhsC (rhsC (lhsC Phase16_5)))) Phase16_6 = true := Rapid.split3 (rhsC (lhsC (rhsC (lhsC Phase16_5)))) Edge16_5Part10 Edge16_5Part11 (by decide +kernel)
private theorem Edge16_5LRL : Rapid.pass Rapid.DB16.bank 16 12482 (lhsC (rhsC (lhsC Phase16_5))) Phase16_6 = true := Rapid.split3 (lhsC (rhsC (lhsC Phase16_5))) Edge16_5LRLL Edge16_5LRLR (by decide +kernel)
private theorem Edge16_5LRRL : Rapid.pass Rapid.DB16.bank 16 12482 (lhsC (rhsC (rhsC (lhsC Phase16_5)))) Phase16_6 = true := Rapid.split3 (lhsC (rhsC (rhsC (lhsC Phase16_5)))) Edge16_5Part12 Edge16_5Part13 (by decide +kernel)
private theorem Edge16_5LRRR : Rapid.pass Rapid.DB16.bank 16 12482 (rhsC (rhsC (rhsC (lhsC Phase16_5)))) Phase16_6 = true := Rapid.split3 (rhsC (rhsC (rhsC (lhsC Phase16_5)))) Edge16_5Part14 Edge16_5Part15 (by decide +kernel)
private theorem Edge16_5LRR : Rapid.pass Rapid.DB16.bank 16 12482 (rhsC (rhsC (lhsC Phase16_5))) Phase16_6 = true := Rapid.split3 (rhsC (rhsC (lhsC Phase16_5))) Edge16_5LRRL Edge16_5LRRR (by decide +kernel)
private theorem Edge16_5LR : Rapid.pass Rapid.DB16.bank 16 12482 (rhsC (lhsC Phase16_5)) Phase16_6 = true := Rapid.split3 (rhsC (lhsC Phase16_5)) Edge16_5LRL Edge16_5LRR (by decide +kernel)
private theorem Edge16_5L : Rapid.pass Rapid.DB16.bank 16 12482 (lhsC Phase16_5) Phase16_6 = true := Rapid.split3 (lhsC Phase16_5) Edge16_5LL Edge16_5LR (by decide +kernel)
private theorem Edge16_5RLLL : Rapid.pass Rapid.DB16.bank 16 12482 (lhsC (lhsC (lhsC (rhsC Phase16_5)))) Phase16_6 = true := Rapid.split3 (lhsC (lhsC (lhsC (rhsC Phase16_5)))) Edge16_5Part16 Edge16_5Part17 (by decide +kernel)
private theorem Edge16_5RLLR : Rapid.pass Rapid.DB16.bank 16 12482 (rhsC (lhsC (lhsC (rhsC Phase16_5)))) Phase16_6 = true := Rapid.split3 (rhsC (lhsC (lhsC (rhsC Phase16_5)))) Edge16_5Part18 Edge16_5Part19 (by decide +kernel)
private theorem Edge16_5RLL : Rapid.pass Rapid.DB16.bank 16 12482 (lhsC (lhsC (rhsC Phase16_5))) Phase16_6 = true := Rapid.split3 (lhsC (lhsC (rhsC Phase16_5))) Edge16_5RLLL Edge16_5RLLR (by decide +kernel)
private theorem Edge16_5RLRL : Rapid.pass Rapid.DB16.bank 16 12482 (lhsC (rhsC (lhsC (rhsC Phase16_5)))) Phase16_6 = true := Rapid.split3 (lhsC (rhsC (lhsC (rhsC Phase16_5)))) Edge16_5Part20 Edge16_5Part21 (by decide +kernel)
private theorem Edge16_5RLRR : Rapid.pass Rapid.DB16.bank 16 12482 (rhsC (rhsC (lhsC (rhsC Phase16_5)))) Phase16_6 = true := Rapid.split3 (rhsC (rhsC (lhsC (rhsC Phase16_5)))) Edge16_5Part22 Edge16_5Part23 (by decide +kernel)
private theorem Edge16_5RLR : Rapid.pass Rapid.DB16.bank 16 12482 (rhsC (lhsC (rhsC Phase16_5))) Phase16_6 = true := Rapid.split3 (rhsC (lhsC (rhsC Phase16_5))) Edge16_5RLRL Edge16_5RLRR (by decide +kernel)
private theorem Edge16_5RL : Rapid.pass Rapid.DB16.bank 16 12482 (lhsC (rhsC Phase16_5)) Phase16_6 = true := Rapid.split3 (lhsC (rhsC Phase16_5)) Edge16_5RLL Edge16_5RLR (by decide +kernel)
private theorem Edge16_5RRLL : Rapid.pass Rapid.DB16.bank 16 12482 (lhsC (lhsC (rhsC (rhsC Phase16_5)))) Phase16_6 = true := Rapid.split3 (lhsC (lhsC (rhsC (rhsC Phase16_5)))) Edge16_5Part24 Edge16_5Part25 (by decide +kernel)
private theorem Edge16_5RRLR : Rapid.pass Rapid.DB16.bank 16 12482 (rhsC (lhsC (rhsC (rhsC Phase16_5)))) Phase16_6 = true := Rapid.split3 (rhsC (lhsC (rhsC (rhsC Phase16_5)))) Edge16_5Part26 Edge16_5Part27 (by decide +kernel)
private theorem Edge16_5RRL : Rapid.pass Rapid.DB16.bank 16 12482 (lhsC (rhsC (rhsC Phase16_5))) Phase16_6 = true := Rapid.split3 (lhsC (rhsC (rhsC Phase16_5))) Edge16_5RRLL Edge16_5RRLR (by decide +kernel)
private theorem Edge16_5RRRL : Rapid.pass Rapid.DB16.bank 16 12482 (lhsC (rhsC (rhsC (rhsC Phase16_5)))) Phase16_6 = true := Rapid.split3 (lhsC (rhsC (rhsC (rhsC Phase16_5)))) Edge16_5Part28 Edge16_5Part29 (by decide +kernel)
private theorem Edge16_5RRRR : Rapid.pass Rapid.DB16.bank 16 12482 (rhsC (rhsC (rhsC (rhsC Phase16_5)))) Phase16_6 = true := Rapid.split3 (rhsC (rhsC (rhsC (rhsC Phase16_5)))) Edge16_5Part30 Edge16_5Part31 (by decide +kernel)
private theorem Edge16_5RRR : Rapid.pass Rapid.DB16.bank 16 12482 (rhsC (rhsC (rhsC Phase16_5))) Phase16_6 = true := Rapid.split3 (rhsC (rhsC (rhsC Phase16_5))) Edge16_5RRRL Edge16_5RRRR (by decide +kernel)
private theorem Edge16_5RR : Rapid.pass Rapid.DB16.bank 16 12482 (rhsC (rhsC Phase16_5)) Phase16_6 = true := Rapid.split3 (rhsC (rhsC Phase16_5)) Edge16_5RRL Edge16_5RRR (by decide +kernel)
private theorem Edge16_5R : Rapid.pass Rapid.DB16.bank 16 12482 (rhsC Phase16_5) Phase16_6 = true := Rapid.split3 (rhsC Phase16_5) Edge16_5RL Edge16_5RR (by decide +kernel)
theorem Edge16_5 : Rapid.pass Rapid.DB16.bank 16 12482 Phase16_5 Phase16_6 = true := Rapid.split3 Phase16_5 Edge16_5L Edge16_5R (by decide +kernel)
#print axioms Edge16_5

end
end RectangleAudit.Double
