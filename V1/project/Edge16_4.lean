import MemoTight
import Edge16_4Batch0
import Edge16_4Batch1
import Edge16_4Batch2
import Edge16_4Batch3
import Edge16_4Batch4
import Edge16_4Batch5
import Edge16_4Batch6
import Edge16_4Batch7
import MemoDB16
import Phase16_4
import Phase16_5
namespace RectangleAudit.Double
noncomputable section
set_option Elab.async false
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
private theorem Edge16_4LLLLL : Rapid.pass Rapid.DB16.bank 16 12482 (lhsC (lhsC (lhsC (lhsC (lhsC Phase16_4))))) Phase16_5 = true := Rapid.split3 (lhsC (lhsC (lhsC (lhsC (lhsC Phase16_4))))) Edge16_4Part0 Edge16_4Part1 (by decide +kernel)
private theorem Edge16_4LLLLR : Rapid.pass Rapid.DB16.bank 16 12482 (rhsC (lhsC (lhsC (lhsC (lhsC Phase16_4))))) Phase16_5 = true := Rapid.split3 (rhsC (lhsC (lhsC (lhsC (lhsC Phase16_4))))) Edge16_4Part2 Edge16_4Part3 (by decide +kernel)
private theorem Edge16_4LLLL : Rapid.pass Rapid.DB16.bank 16 12482 (lhsC (lhsC (lhsC (lhsC Phase16_4)))) Phase16_5 = true := Rapid.split3 (lhsC (lhsC (lhsC (lhsC Phase16_4)))) Edge16_4LLLLL Edge16_4LLLLR (by decide +kernel)
private theorem Edge16_4LLLRL : Rapid.pass Rapid.DB16.bank 16 12482 (lhsC (rhsC (lhsC (lhsC (lhsC Phase16_4))))) Phase16_5 = true := Rapid.split3 (lhsC (rhsC (lhsC (lhsC (lhsC Phase16_4))))) Edge16_4Part4 Edge16_4Part5 (by decide +kernel)
private theorem Edge16_4LLLRR : Rapid.pass Rapid.DB16.bank 16 12482 (rhsC (rhsC (lhsC (lhsC (lhsC Phase16_4))))) Phase16_5 = true := Rapid.split3 (rhsC (rhsC (lhsC (lhsC (lhsC Phase16_4))))) Edge16_4Part6 Edge16_4Part7 (by decide +kernel)
private theorem Edge16_4LLLR : Rapid.pass Rapid.DB16.bank 16 12482 (rhsC (lhsC (lhsC (lhsC Phase16_4)))) Phase16_5 = true := Rapid.split3 (rhsC (lhsC (lhsC (lhsC Phase16_4)))) Edge16_4LLLRL Edge16_4LLLRR (by decide +kernel)
private theorem Edge16_4LLL : Rapid.pass Rapid.DB16.bank 16 12482 (lhsC (lhsC (lhsC Phase16_4))) Phase16_5 = true := Rapid.split3 (lhsC (lhsC (lhsC Phase16_4))) Edge16_4LLLL Edge16_4LLLR (by decide +kernel)
private theorem Edge16_4LLRLL : Rapid.pass Rapid.DB16.bank 16 12482 (lhsC (lhsC (rhsC (lhsC (lhsC Phase16_4))))) Phase16_5 = true := Rapid.split3 (lhsC (lhsC (rhsC (lhsC (lhsC Phase16_4))))) Edge16_4Part8 Edge16_4Part9 (by decide +kernel)
private theorem Edge16_4LLRLR : Rapid.pass Rapid.DB16.bank 16 12482 (rhsC (lhsC (rhsC (lhsC (lhsC Phase16_4))))) Phase16_5 = true := Rapid.split3 (rhsC (lhsC (rhsC (lhsC (lhsC Phase16_4))))) Edge16_4Part10 Edge16_4Part11 (by decide +kernel)
private theorem Edge16_4LLRL : Rapid.pass Rapid.DB16.bank 16 12482 (lhsC (rhsC (lhsC (lhsC Phase16_4)))) Phase16_5 = true := Rapid.split3 (lhsC (rhsC (lhsC (lhsC Phase16_4)))) Edge16_4LLRLL Edge16_4LLRLR (by decide +kernel)
private theorem Edge16_4LLRRL : Rapid.pass Rapid.DB16.bank 16 12482 (lhsC (rhsC (rhsC (lhsC (lhsC Phase16_4))))) Phase16_5 = true := Rapid.split3 (lhsC (rhsC (rhsC (lhsC (lhsC Phase16_4))))) Edge16_4Part12 Edge16_4Part13 (by decide +kernel)
private theorem Edge16_4LLRRR : Rapid.pass Rapid.DB16.bank 16 12482 (rhsC (rhsC (rhsC (lhsC (lhsC Phase16_4))))) Phase16_5 = true := Rapid.split3 (rhsC (rhsC (rhsC (lhsC (lhsC Phase16_4))))) Edge16_4Part14 Edge16_4Part15 (by decide +kernel)
private theorem Edge16_4LLRR : Rapid.pass Rapid.DB16.bank 16 12482 (rhsC (rhsC (lhsC (lhsC Phase16_4)))) Phase16_5 = true := Rapid.split3 (rhsC (rhsC (lhsC (lhsC Phase16_4)))) Edge16_4LLRRL Edge16_4LLRRR (by decide +kernel)
private theorem Edge16_4LLR : Rapid.pass Rapid.DB16.bank 16 12482 (rhsC (lhsC (lhsC Phase16_4))) Phase16_5 = true := Rapid.split3 (rhsC (lhsC (lhsC Phase16_4))) Edge16_4LLRL Edge16_4LLRR (by decide +kernel)
private theorem Edge16_4LL : Rapid.pass Rapid.DB16.bank 16 12482 (lhsC (lhsC Phase16_4)) Phase16_5 = true := Rapid.split3 (lhsC (lhsC Phase16_4)) Edge16_4LLL Edge16_4LLR (by decide +kernel)
private theorem Edge16_4LRLLL : Rapid.pass Rapid.DB16.bank 16 12482 (lhsC (lhsC (lhsC (rhsC (lhsC Phase16_4))))) Phase16_5 = true := Rapid.split3 (lhsC (lhsC (lhsC (rhsC (lhsC Phase16_4))))) Edge16_4Part16 Edge16_4Part17 (by decide +kernel)
private theorem Edge16_4LRLLR : Rapid.pass Rapid.DB16.bank 16 12482 (rhsC (lhsC (lhsC (rhsC (lhsC Phase16_4))))) Phase16_5 = true := Rapid.split3 (rhsC (lhsC (lhsC (rhsC (lhsC Phase16_4))))) Edge16_4Part18 Edge16_4Part19 (by decide +kernel)
private theorem Edge16_4LRLL : Rapid.pass Rapid.DB16.bank 16 12482 (lhsC (lhsC (rhsC (lhsC Phase16_4)))) Phase16_5 = true := Rapid.split3 (lhsC (lhsC (rhsC (lhsC Phase16_4)))) Edge16_4LRLLL Edge16_4LRLLR (by decide +kernel)
private theorem Edge16_4LRLRL : Rapid.pass Rapid.DB16.bank 16 12482 (lhsC (rhsC (lhsC (rhsC (lhsC Phase16_4))))) Phase16_5 = true := Rapid.split3 (lhsC (rhsC (lhsC (rhsC (lhsC Phase16_4))))) Edge16_4Part20 Edge16_4Part21 (by decide +kernel)
private theorem Edge16_4LRLRR : Rapid.pass Rapid.DB16.bank 16 12482 (rhsC (rhsC (lhsC (rhsC (lhsC Phase16_4))))) Phase16_5 = true := Rapid.split3 (rhsC (rhsC (lhsC (rhsC (lhsC Phase16_4))))) Edge16_4Part22 Edge16_4Part23 (by decide +kernel)
private theorem Edge16_4LRLR : Rapid.pass Rapid.DB16.bank 16 12482 (rhsC (lhsC (rhsC (lhsC Phase16_4)))) Phase16_5 = true := Rapid.split3 (rhsC (lhsC (rhsC (lhsC Phase16_4)))) Edge16_4LRLRL Edge16_4LRLRR (by decide +kernel)
private theorem Edge16_4LRL : Rapid.pass Rapid.DB16.bank 16 12482 (lhsC (rhsC (lhsC Phase16_4))) Phase16_5 = true := Rapid.split3 (lhsC (rhsC (lhsC Phase16_4))) Edge16_4LRLL Edge16_4LRLR (by decide +kernel)
private theorem Edge16_4LRRLL : Rapid.pass Rapid.DB16.bank 16 12482 (lhsC (lhsC (rhsC (rhsC (lhsC Phase16_4))))) Phase16_5 = true := Rapid.split3 (lhsC (lhsC (rhsC (rhsC (lhsC Phase16_4))))) Edge16_4Part24 Edge16_4Part25 (by decide +kernel)
private theorem Edge16_4LRRLR : Rapid.pass Rapid.DB16.bank 16 12482 (rhsC (lhsC (rhsC (rhsC (lhsC Phase16_4))))) Phase16_5 = true := Rapid.split3 (rhsC (lhsC (rhsC (rhsC (lhsC Phase16_4))))) Edge16_4Part26 Edge16_4Part27 (by decide +kernel)
private theorem Edge16_4LRRL : Rapid.pass Rapid.DB16.bank 16 12482 (lhsC (rhsC (rhsC (lhsC Phase16_4)))) Phase16_5 = true := Rapid.split3 (lhsC (rhsC (rhsC (lhsC Phase16_4)))) Edge16_4LRRLL Edge16_4LRRLR (by decide +kernel)
private theorem Edge16_4LRRRL : Rapid.pass Rapid.DB16.bank 16 12482 (lhsC (rhsC (rhsC (rhsC (lhsC Phase16_4))))) Phase16_5 = true := Rapid.split3 (lhsC (rhsC (rhsC (rhsC (lhsC Phase16_4))))) Edge16_4Part28 Edge16_4Part29 (by decide +kernel)
private theorem Edge16_4LRRRR : Rapid.pass Rapid.DB16.bank 16 12482 (rhsC (rhsC (rhsC (rhsC (lhsC Phase16_4))))) Phase16_5 = true := Rapid.split3 (rhsC (rhsC (rhsC (rhsC (lhsC Phase16_4))))) Edge16_4Part30 Edge16_4Part31 (by decide +kernel)
private theorem Edge16_4LRRR : Rapid.pass Rapid.DB16.bank 16 12482 (rhsC (rhsC (rhsC (lhsC Phase16_4)))) Phase16_5 = true := Rapid.split3 (rhsC (rhsC (rhsC (lhsC Phase16_4)))) Edge16_4LRRRL Edge16_4LRRRR (by decide +kernel)
private theorem Edge16_4LRR : Rapid.pass Rapid.DB16.bank 16 12482 (rhsC (rhsC (lhsC Phase16_4))) Phase16_5 = true := Rapid.split3 (rhsC (rhsC (lhsC Phase16_4))) Edge16_4LRRL Edge16_4LRRR (by decide +kernel)
private theorem Edge16_4LR : Rapid.pass Rapid.DB16.bank 16 12482 (rhsC (lhsC Phase16_4)) Phase16_5 = true := Rapid.split3 (rhsC (lhsC Phase16_4)) Edge16_4LRL Edge16_4LRR (by decide +kernel)
private theorem Edge16_4L : Rapid.pass Rapid.DB16.bank 16 12482 (lhsC Phase16_4) Phase16_5 = true := Rapid.split3 (lhsC Phase16_4) Edge16_4LL Edge16_4LR (by decide +kernel)
private theorem Edge16_4RLLLL : Rapid.pass Rapid.DB16.bank 16 12482 (lhsC (lhsC (lhsC (lhsC (rhsC Phase16_4))))) Phase16_5 = true := Rapid.split3 (lhsC (lhsC (lhsC (lhsC (rhsC Phase16_4))))) Edge16_4Part32 Edge16_4Part33 (by decide +kernel)
private theorem Edge16_4RLLLR : Rapid.pass Rapid.DB16.bank 16 12482 (rhsC (lhsC (lhsC (lhsC (rhsC Phase16_4))))) Phase16_5 = true := Rapid.split3 (rhsC (lhsC (lhsC (lhsC (rhsC Phase16_4))))) Edge16_4Part34 Edge16_4Part35 (by decide +kernel)
private theorem Edge16_4RLLL : Rapid.pass Rapid.DB16.bank 16 12482 (lhsC (lhsC (lhsC (rhsC Phase16_4)))) Phase16_5 = true := Rapid.split3 (lhsC (lhsC (lhsC (rhsC Phase16_4)))) Edge16_4RLLLL Edge16_4RLLLR (by decide +kernel)
private theorem Edge16_4RLLRL : Rapid.pass Rapid.DB16.bank 16 12482 (lhsC (rhsC (lhsC (lhsC (rhsC Phase16_4))))) Phase16_5 = true := Rapid.split3 (lhsC (rhsC (lhsC (lhsC (rhsC Phase16_4))))) Edge16_4Part36 Edge16_4Part37 (by decide +kernel)
private theorem Edge16_4RLLRR : Rapid.pass Rapid.DB16.bank 16 12482 (rhsC (rhsC (lhsC (lhsC (rhsC Phase16_4))))) Phase16_5 = true := Rapid.split3 (rhsC (rhsC (lhsC (lhsC (rhsC Phase16_4))))) Edge16_4Part38 Edge16_4Part39 (by decide +kernel)
private theorem Edge16_4RLLR : Rapid.pass Rapid.DB16.bank 16 12482 (rhsC (lhsC (lhsC (rhsC Phase16_4)))) Phase16_5 = true := Rapid.split3 (rhsC (lhsC (lhsC (rhsC Phase16_4)))) Edge16_4RLLRL Edge16_4RLLRR (by decide +kernel)
private theorem Edge16_4RLL : Rapid.pass Rapid.DB16.bank 16 12482 (lhsC (lhsC (rhsC Phase16_4))) Phase16_5 = true := Rapid.split3 (lhsC (lhsC (rhsC Phase16_4))) Edge16_4RLLL Edge16_4RLLR (by decide +kernel)
private theorem Edge16_4RLRLL : Rapid.pass Rapid.DB16.bank 16 12482 (lhsC (lhsC (rhsC (lhsC (rhsC Phase16_4))))) Phase16_5 = true := Rapid.split3 (lhsC (lhsC (rhsC (lhsC (rhsC Phase16_4))))) Edge16_4Part40 Edge16_4Part41 (by decide +kernel)
private theorem Edge16_4RLRLR : Rapid.pass Rapid.DB16.bank 16 12482 (rhsC (lhsC (rhsC (lhsC (rhsC Phase16_4))))) Phase16_5 = true := Rapid.split3 (rhsC (lhsC (rhsC (lhsC (rhsC Phase16_4))))) Edge16_4Part42 Edge16_4Part43 (by decide +kernel)
private theorem Edge16_4RLRL : Rapid.pass Rapid.DB16.bank 16 12482 (lhsC (rhsC (lhsC (rhsC Phase16_4)))) Phase16_5 = true := Rapid.split3 (lhsC (rhsC (lhsC (rhsC Phase16_4)))) Edge16_4RLRLL Edge16_4RLRLR (by decide +kernel)
private theorem Edge16_4RLRRL : Rapid.pass Rapid.DB16.bank 16 12482 (lhsC (rhsC (rhsC (lhsC (rhsC Phase16_4))))) Phase16_5 = true := Rapid.split3 (lhsC (rhsC (rhsC (lhsC (rhsC Phase16_4))))) Edge16_4Part44 Edge16_4Part45 (by decide +kernel)
private theorem Edge16_4RLRRR : Rapid.pass Rapid.DB16.bank 16 12482 (rhsC (rhsC (rhsC (lhsC (rhsC Phase16_4))))) Phase16_5 = true := Rapid.split3 (rhsC (rhsC (rhsC (lhsC (rhsC Phase16_4))))) Edge16_4Part46 Edge16_4Part47 (by decide +kernel)
private theorem Edge16_4RLRR : Rapid.pass Rapid.DB16.bank 16 12482 (rhsC (rhsC (lhsC (rhsC Phase16_4)))) Phase16_5 = true := Rapid.split3 (rhsC (rhsC (lhsC (rhsC Phase16_4)))) Edge16_4RLRRL Edge16_4RLRRR (by decide +kernel)
private theorem Edge16_4RLR : Rapid.pass Rapid.DB16.bank 16 12482 (rhsC (lhsC (rhsC Phase16_4))) Phase16_5 = true := Rapid.split3 (rhsC (lhsC (rhsC Phase16_4))) Edge16_4RLRL Edge16_4RLRR (by decide +kernel)
private theorem Edge16_4RL : Rapid.pass Rapid.DB16.bank 16 12482 (lhsC (rhsC Phase16_4)) Phase16_5 = true := Rapid.split3 (lhsC (rhsC Phase16_4)) Edge16_4RLL Edge16_4RLR (by decide +kernel)
private theorem Edge16_4RRLLL : Rapid.pass Rapid.DB16.bank 16 12482 (lhsC (lhsC (lhsC (rhsC (rhsC Phase16_4))))) Phase16_5 = true := Rapid.split3 (lhsC (lhsC (lhsC (rhsC (rhsC Phase16_4))))) Edge16_4Part48 Edge16_4Part49 (by decide +kernel)
private theorem Edge16_4RRLLR : Rapid.pass Rapid.DB16.bank 16 12482 (rhsC (lhsC (lhsC (rhsC (rhsC Phase16_4))))) Phase16_5 = true := Rapid.split3 (rhsC (lhsC (lhsC (rhsC (rhsC Phase16_4))))) Edge16_4Part50 Edge16_4Part51 (by decide +kernel)
private theorem Edge16_4RRLL : Rapid.pass Rapid.DB16.bank 16 12482 (lhsC (lhsC (rhsC (rhsC Phase16_4)))) Phase16_5 = true := Rapid.split3 (lhsC (lhsC (rhsC (rhsC Phase16_4)))) Edge16_4RRLLL Edge16_4RRLLR (by decide +kernel)
private theorem Edge16_4RRLRL : Rapid.pass Rapid.DB16.bank 16 12482 (lhsC (rhsC (lhsC (rhsC (rhsC Phase16_4))))) Phase16_5 = true := Rapid.split3 (lhsC (rhsC (lhsC (rhsC (rhsC Phase16_4))))) Edge16_4Part52 Edge16_4Part53 (by decide +kernel)
private theorem Edge16_4RRLRR : Rapid.pass Rapid.DB16.bank 16 12482 (rhsC (rhsC (lhsC (rhsC (rhsC Phase16_4))))) Phase16_5 = true := Rapid.split3 (rhsC (rhsC (lhsC (rhsC (rhsC Phase16_4))))) Edge16_4Part54 Edge16_4Part55 (by decide +kernel)
private theorem Edge16_4RRLR : Rapid.pass Rapid.DB16.bank 16 12482 (rhsC (lhsC (rhsC (rhsC Phase16_4)))) Phase16_5 = true := Rapid.split3 (rhsC (lhsC (rhsC (rhsC Phase16_4)))) Edge16_4RRLRL Edge16_4RRLRR (by decide +kernel)
private theorem Edge16_4RRL : Rapid.pass Rapid.DB16.bank 16 12482 (lhsC (rhsC (rhsC Phase16_4))) Phase16_5 = true := Rapid.split3 (lhsC (rhsC (rhsC Phase16_4))) Edge16_4RRLL Edge16_4RRLR (by decide +kernel)
private theorem Edge16_4RRRLL : Rapid.pass Rapid.DB16.bank 16 12482 (lhsC (lhsC (rhsC (rhsC (rhsC Phase16_4))))) Phase16_5 = true := Rapid.split3 (lhsC (lhsC (rhsC (rhsC (rhsC Phase16_4))))) Edge16_4Part56 Edge16_4Part57 (by decide +kernel)
private theorem Edge16_4RRRLR : Rapid.pass Rapid.DB16.bank 16 12482 (rhsC (lhsC (rhsC (rhsC (rhsC Phase16_4))))) Phase16_5 = true := Rapid.split3 (rhsC (lhsC (rhsC (rhsC (rhsC Phase16_4))))) Edge16_4Part58 Edge16_4Part59 (by decide +kernel)
private theorem Edge16_4RRRL : Rapid.pass Rapid.DB16.bank 16 12482 (lhsC (rhsC (rhsC (rhsC Phase16_4)))) Phase16_5 = true := Rapid.split3 (lhsC (rhsC (rhsC (rhsC Phase16_4)))) Edge16_4RRRLL Edge16_4RRRLR (by decide +kernel)
private theorem Edge16_4RRRRL : Rapid.pass Rapid.DB16.bank 16 12482 (lhsC (rhsC (rhsC (rhsC (rhsC Phase16_4))))) Phase16_5 = true := Rapid.split3 (lhsC (rhsC (rhsC (rhsC (rhsC Phase16_4))))) Edge16_4Part60 Edge16_4Part61 (by decide +kernel)
private theorem Edge16_4RRRRR : Rapid.pass Rapid.DB16.bank 16 12482 (rhsC (rhsC (rhsC (rhsC (rhsC Phase16_4))))) Phase16_5 = true := Rapid.split3 (rhsC (rhsC (rhsC (rhsC (rhsC Phase16_4))))) Edge16_4Part62 Edge16_4Part63 (by decide +kernel)
private theorem Edge16_4RRRR : Rapid.pass Rapid.DB16.bank 16 12482 (rhsC (rhsC (rhsC (rhsC Phase16_4)))) Phase16_5 = true := Rapid.split3 (rhsC (rhsC (rhsC (rhsC Phase16_4)))) Edge16_4RRRRL Edge16_4RRRRR (by decide +kernel)
private theorem Edge16_4RRR : Rapid.pass Rapid.DB16.bank 16 12482 (rhsC (rhsC (rhsC Phase16_4))) Phase16_5 = true := Rapid.split3 (rhsC (rhsC (rhsC Phase16_4))) Edge16_4RRRL Edge16_4RRRR (by decide +kernel)
private theorem Edge16_4RR : Rapid.pass Rapid.DB16.bank 16 12482 (rhsC (rhsC Phase16_4)) Phase16_5 = true := Rapid.split3 (rhsC (rhsC Phase16_4)) Edge16_4RRL Edge16_4RRR (by decide +kernel)
private theorem Edge16_4R : Rapid.pass Rapid.DB16.bank 16 12482 (rhsC Phase16_4) Phase16_5 = true := Rapid.split3 (rhsC Phase16_4) Edge16_4RL Edge16_4RR (by decide +kernel)
theorem Edge16_4 : Rapid.pass Rapid.DB16.bank 16 12482 Phase16_4 Phase16_5 = true := Rapid.split3 Phase16_4 Edge16_4L Edge16_4R (by decide +kernel)
#print axioms Edge16_4

end
end RectangleAudit.Double
