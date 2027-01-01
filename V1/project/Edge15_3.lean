import Phase15_3
import Phase15_4
import Edge15_3Part0
import Edge15_3Part1
import Edge15_3Part2
import Edge15_3Part3
import Edge15_3Part4
import Edge15_3Part5
import Edge15_3Part6
import Edge15_3Part7
import Edge15_3Part8
import Edge15_3Part9
import Edge15_3Part10
import Edge15_3Part11
import Edge15_3Part12
import Edge15_3Part13
import Edge15_3Part14
import Edge15_3Part15
import Edge15_3Part16
import Edge15_3Part17
import Edge15_3Part18
import Edge15_3Part19
import Edge15_3Part20
import Edge15_3Part21
import Edge15_3Part22
import Edge15_3Part23
import Edge15_3Part24
import Edge15_3Part25
import Edge15_3Part26
import Edge15_3Part27
import Edge15_3Part28
import Edge15_3Part29
import Edge15_3Part30
import Edge15_3Part31
import Edge15_3Part32
import Edge15_3Part33
import Edge15_3Part34
import Edge15_3Part35
import Edge15_3Part36
import Edge15_3Part37
import Edge15_3Part38
import Edge15_3Part39
import Edge15_3Part40
import Edge15_3Part41
import Edge15_3Part42
import Edge15_3Part43
import Edge15_3Part44
import Edge15_3Part45
import Edge15_3Part46
import Edge15_3Part47
import Edge15_3Part48
import Edge15_3Part49
import Edge15_3Part50
import Edge15_3Part51
import Edge15_3Part52
import Edge15_3Part53
import Edge15_3Part54
import Edge15_3Part55
import Edge15_3Part56
import Edge15_3Part57
import Edge15_3Part58
import Edge15_3Part59
import Edge15_3Part60
import Edge15_3Part61
import Edge15_3Part62
import Edge15_3Part63
namespace RectangleAudit.Double
noncomputable section
set_option Elab.async false
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
private theorem Edge15_3LLLLL : passLayer 15 12254 (lhsC (lhsC (lhsC (lhsC (lhsC Phase15_3))))) Phase15_4 = true := pass3 (lhsC (lhsC (lhsC (lhsC (lhsC Phase15_3))))) Edge15_3Part0 Edge15_3Part1 (by decide +kernel)
private theorem Edge15_3LLLLR : passLayer 15 12254 (rhsC (lhsC (lhsC (lhsC (lhsC Phase15_3))))) Phase15_4 = true := pass3 (rhsC (lhsC (lhsC (lhsC (lhsC Phase15_3))))) Edge15_3Part2 Edge15_3Part3 (by decide +kernel)
private theorem Edge15_3LLLL : passLayer 15 12254 (lhsC (lhsC (lhsC (lhsC Phase15_3)))) Phase15_4 = true := pass3 (lhsC (lhsC (lhsC (lhsC Phase15_3)))) Edge15_3LLLLL Edge15_3LLLLR (by decide +kernel)
private theorem Edge15_3LLLRL : passLayer 15 12254 (lhsC (rhsC (lhsC (lhsC (lhsC Phase15_3))))) Phase15_4 = true := pass3 (lhsC (rhsC (lhsC (lhsC (lhsC Phase15_3))))) Edge15_3Part4 Edge15_3Part5 (by decide +kernel)
private theorem Edge15_3LLLRR : passLayer 15 12254 (rhsC (rhsC (lhsC (lhsC (lhsC Phase15_3))))) Phase15_4 = true := pass3 (rhsC (rhsC (lhsC (lhsC (lhsC Phase15_3))))) Edge15_3Part6 Edge15_3Part7 (by decide +kernel)
private theorem Edge15_3LLLR : passLayer 15 12254 (rhsC (lhsC (lhsC (lhsC Phase15_3)))) Phase15_4 = true := pass3 (rhsC (lhsC (lhsC (lhsC Phase15_3)))) Edge15_3LLLRL Edge15_3LLLRR (by decide +kernel)
private theorem Edge15_3LLL : passLayer 15 12254 (lhsC (lhsC (lhsC Phase15_3))) Phase15_4 = true := pass3 (lhsC (lhsC (lhsC Phase15_3))) Edge15_3LLLL Edge15_3LLLR (by decide +kernel)
private theorem Edge15_3LLRLL : passLayer 15 12254 (lhsC (lhsC (rhsC (lhsC (lhsC Phase15_3))))) Phase15_4 = true := pass3 (lhsC (lhsC (rhsC (lhsC (lhsC Phase15_3))))) Edge15_3Part8 Edge15_3Part9 (by decide +kernel)
private theorem Edge15_3LLRLR : passLayer 15 12254 (rhsC (lhsC (rhsC (lhsC (lhsC Phase15_3))))) Phase15_4 = true := pass3 (rhsC (lhsC (rhsC (lhsC (lhsC Phase15_3))))) Edge15_3Part10 Edge15_3Part11 (by decide +kernel)
private theorem Edge15_3LLRL : passLayer 15 12254 (lhsC (rhsC (lhsC (lhsC Phase15_3)))) Phase15_4 = true := pass3 (lhsC (rhsC (lhsC (lhsC Phase15_3)))) Edge15_3LLRLL Edge15_3LLRLR (by decide +kernel)
private theorem Edge15_3LLRRL : passLayer 15 12254 (lhsC (rhsC (rhsC (lhsC (lhsC Phase15_3))))) Phase15_4 = true := pass3 (lhsC (rhsC (rhsC (lhsC (lhsC Phase15_3))))) Edge15_3Part12 Edge15_3Part13 (by decide +kernel)
private theorem Edge15_3LLRRR : passLayer 15 12254 (rhsC (rhsC (rhsC (lhsC (lhsC Phase15_3))))) Phase15_4 = true := pass3 (rhsC (rhsC (rhsC (lhsC (lhsC Phase15_3))))) Edge15_3Part14 Edge15_3Part15 (by decide +kernel)
private theorem Edge15_3LLRR : passLayer 15 12254 (rhsC (rhsC (lhsC (lhsC Phase15_3)))) Phase15_4 = true := pass3 (rhsC (rhsC (lhsC (lhsC Phase15_3)))) Edge15_3LLRRL Edge15_3LLRRR (by decide +kernel)
private theorem Edge15_3LLR : passLayer 15 12254 (rhsC (lhsC (lhsC Phase15_3))) Phase15_4 = true := pass3 (rhsC (lhsC (lhsC Phase15_3))) Edge15_3LLRL Edge15_3LLRR (by decide +kernel)
private theorem Edge15_3LL : passLayer 15 12254 (lhsC (lhsC Phase15_3)) Phase15_4 = true := pass3 (lhsC (lhsC Phase15_3)) Edge15_3LLL Edge15_3LLR (by decide +kernel)
private theorem Edge15_3LRLLL : passLayer 15 12254 (lhsC (lhsC (lhsC (rhsC (lhsC Phase15_3))))) Phase15_4 = true := pass3 (lhsC (lhsC (lhsC (rhsC (lhsC Phase15_3))))) Edge15_3Part16 Edge15_3Part17 (by decide +kernel)
private theorem Edge15_3LRLLR : passLayer 15 12254 (rhsC (lhsC (lhsC (rhsC (lhsC Phase15_3))))) Phase15_4 = true := pass3 (rhsC (lhsC (lhsC (rhsC (lhsC Phase15_3))))) Edge15_3Part18 Edge15_3Part19 (by decide +kernel)
private theorem Edge15_3LRLL : passLayer 15 12254 (lhsC (lhsC (rhsC (lhsC Phase15_3)))) Phase15_4 = true := pass3 (lhsC (lhsC (rhsC (lhsC Phase15_3)))) Edge15_3LRLLL Edge15_3LRLLR (by decide +kernel)
private theorem Edge15_3LRLRL : passLayer 15 12254 (lhsC (rhsC (lhsC (rhsC (lhsC Phase15_3))))) Phase15_4 = true := pass3 (lhsC (rhsC (lhsC (rhsC (lhsC Phase15_3))))) Edge15_3Part20 Edge15_3Part21 (by decide +kernel)
private theorem Edge15_3LRLRR : passLayer 15 12254 (rhsC (rhsC (lhsC (rhsC (lhsC Phase15_3))))) Phase15_4 = true := pass3 (rhsC (rhsC (lhsC (rhsC (lhsC Phase15_3))))) Edge15_3Part22 Edge15_3Part23 (by decide +kernel)
private theorem Edge15_3LRLR : passLayer 15 12254 (rhsC (lhsC (rhsC (lhsC Phase15_3)))) Phase15_4 = true := pass3 (rhsC (lhsC (rhsC (lhsC Phase15_3)))) Edge15_3LRLRL Edge15_3LRLRR (by decide +kernel)
private theorem Edge15_3LRL : passLayer 15 12254 (lhsC (rhsC (lhsC Phase15_3))) Phase15_4 = true := pass3 (lhsC (rhsC (lhsC Phase15_3))) Edge15_3LRLL Edge15_3LRLR (by decide +kernel)
private theorem Edge15_3LRRLL : passLayer 15 12254 (lhsC (lhsC (rhsC (rhsC (lhsC Phase15_3))))) Phase15_4 = true := pass3 (lhsC (lhsC (rhsC (rhsC (lhsC Phase15_3))))) Edge15_3Part24 Edge15_3Part25 (by decide +kernel)
private theorem Edge15_3LRRLR : passLayer 15 12254 (rhsC (lhsC (rhsC (rhsC (lhsC Phase15_3))))) Phase15_4 = true := pass3 (rhsC (lhsC (rhsC (rhsC (lhsC Phase15_3))))) Edge15_3Part26 Edge15_3Part27 (by decide +kernel)
private theorem Edge15_3LRRL : passLayer 15 12254 (lhsC (rhsC (rhsC (lhsC Phase15_3)))) Phase15_4 = true := pass3 (lhsC (rhsC (rhsC (lhsC Phase15_3)))) Edge15_3LRRLL Edge15_3LRRLR (by decide +kernel)
private theorem Edge15_3LRRRL : passLayer 15 12254 (lhsC (rhsC (rhsC (rhsC (lhsC Phase15_3))))) Phase15_4 = true := pass3 (lhsC (rhsC (rhsC (rhsC (lhsC Phase15_3))))) Edge15_3Part28 Edge15_3Part29 (by decide +kernel)
private theorem Edge15_3LRRRR : passLayer 15 12254 (rhsC (rhsC (rhsC (rhsC (lhsC Phase15_3))))) Phase15_4 = true := pass3 (rhsC (rhsC (rhsC (rhsC (lhsC Phase15_3))))) Edge15_3Part30 Edge15_3Part31 (by decide +kernel)
private theorem Edge15_3LRRR : passLayer 15 12254 (rhsC (rhsC (rhsC (lhsC Phase15_3)))) Phase15_4 = true := pass3 (rhsC (rhsC (rhsC (lhsC Phase15_3)))) Edge15_3LRRRL Edge15_3LRRRR (by decide +kernel)
private theorem Edge15_3LRR : passLayer 15 12254 (rhsC (rhsC (lhsC Phase15_3))) Phase15_4 = true := pass3 (rhsC (rhsC (lhsC Phase15_3))) Edge15_3LRRL Edge15_3LRRR (by decide +kernel)
private theorem Edge15_3LR : passLayer 15 12254 (rhsC (lhsC Phase15_3)) Phase15_4 = true := pass3 (rhsC (lhsC Phase15_3)) Edge15_3LRL Edge15_3LRR (by decide +kernel)
private theorem Edge15_3L : passLayer 15 12254 (lhsC Phase15_3) Phase15_4 = true := pass3 (lhsC Phase15_3) Edge15_3LL Edge15_3LR (by decide +kernel)
private theorem Edge15_3RLLLL : passLayer 15 12254 (lhsC (lhsC (lhsC (lhsC (rhsC Phase15_3))))) Phase15_4 = true := pass3 (lhsC (lhsC (lhsC (lhsC (rhsC Phase15_3))))) Edge15_3Part32 Edge15_3Part33 (by decide +kernel)
private theorem Edge15_3RLLLR : passLayer 15 12254 (rhsC (lhsC (lhsC (lhsC (rhsC Phase15_3))))) Phase15_4 = true := pass3 (rhsC (lhsC (lhsC (lhsC (rhsC Phase15_3))))) Edge15_3Part34 Edge15_3Part35 (by decide +kernel)
private theorem Edge15_3RLLL : passLayer 15 12254 (lhsC (lhsC (lhsC (rhsC Phase15_3)))) Phase15_4 = true := pass3 (lhsC (lhsC (lhsC (rhsC Phase15_3)))) Edge15_3RLLLL Edge15_3RLLLR (by decide +kernel)
private theorem Edge15_3RLLRL : passLayer 15 12254 (lhsC (rhsC (lhsC (lhsC (rhsC Phase15_3))))) Phase15_4 = true := pass3 (lhsC (rhsC (lhsC (lhsC (rhsC Phase15_3))))) Edge15_3Part36 Edge15_3Part37 (by decide +kernel)
private theorem Edge15_3RLLRR : passLayer 15 12254 (rhsC (rhsC (lhsC (lhsC (rhsC Phase15_3))))) Phase15_4 = true := pass3 (rhsC (rhsC (lhsC (lhsC (rhsC Phase15_3))))) Edge15_3Part38 Edge15_3Part39 (by decide +kernel)
private theorem Edge15_3RLLR : passLayer 15 12254 (rhsC (lhsC (lhsC (rhsC Phase15_3)))) Phase15_4 = true := pass3 (rhsC (lhsC (lhsC (rhsC Phase15_3)))) Edge15_3RLLRL Edge15_3RLLRR (by decide +kernel)
private theorem Edge15_3RLL : passLayer 15 12254 (lhsC (lhsC (rhsC Phase15_3))) Phase15_4 = true := pass3 (lhsC (lhsC (rhsC Phase15_3))) Edge15_3RLLL Edge15_3RLLR (by decide +kernel)
private theorem Edge15_3RLRLL : passLayer 15 12254 (lhsC (lhsC (rhsC (lhsC (rhsC Phase15_3))))) Phase15_4 = true := pass3 (lhsC (lhsC (rhsC (lhsC (rhsC Phase15_3))))) Edge15_3Part40 Edge15_3Part41 (by decide +kernel)
private theorem Edge15_3RLRLR : passLayer 15 12254 (rhsC (lhsC (rhsC (lhsC (rhsC Phase15_3))))) Phase15_4 = true := pass3 (rhsC (lhsC (rhsC (lhsC (rhsC Phase15_3))))) Edge15_3Part42 Edge15_3Part43 (by decide +kernel)
private theorem Edge15_3RLRL : passLayer 15 12254 (lhsC (rhsC (lhsC (rhsC Phase15_3)))) Phase15_4 = true := pass3 (lhsC (rhsC (lhsC (rhsC Phase15_3)))) Edge15_3RLRLL Edge15_3RLRLR (by decide +kernel)
private theorem Edge15_3RLRRL : passLayer 15 12254 (lhsC (rhsC (rhsC (lhsC (rhsC Phase15_3))))) Phase15_4 = true := pass3 (lhsC (rhsC (rhsC (lhsC (rhsC Phase15_3))))) Edge15_3Part44 Edge15_3Part45 (by decide +kernel)
private theorem Edge15_3RLRRR : passLayer 15 12254 (rhsC (rhsC (rhsC (lhsC (rhsC Phase15_3))))) Phase15_4 = true := pass3 (rhsC (rhsC (rhsC (lhsC (rhsC Phase15_3))))) Edge15_3Part46 Edge15_3Part47 (by decide +kernel)
private theorem Edge15_3RLRR : passLayer 15 12254 (rhsC (rhsC (lhsC (rhsC Phase15_3)))) Phase15_4 = true := pass3 (rhsC (rhsC (lhsC (rhsC Phase15_3)))) Edge15_3RLRRL Edge15_3RLRRR (by decide +kernel)
private theorem Edge15_3RLR : passLayer 15 12254 (rhsC (lhsC (rhsC Phase15_3))) Phase15_4 = true := pass3 (rhsC (lhsC (rhsC Phase15_3))) Edge15_3RLRL Edge15_3RLRR (by decide +kernel)
private theorem Edge15_3RL : passLayer 15 12254 (lhsC (rhsC Phase15_3)) Phase15_4 = true := pass3 (lhsC (rhsC Phase15_3)) Edge15_3RLL Edge15_3RLR (by decide +kernel)
private theorem Edge15_3RRLLL : passLayer 15 12254 (lhsC (lhsC (lhsC (rhsC (rhsC Phase15_3))))) Phase15_4 = true := pass3 (lhsC (lhsC (lhsC (rhsC (rhsC Phase15_3))))) Edge15_3Part48 Edge15_3Part49 (by decide +kernel)
private theorem Edge15_3RRLLR : passLayer 15 12254 (rhsC (lhsC (lhsC (rhsC (rhsC Phase15_3))))) Phase15_4 = true := pass3 (rhsC (lhsC (lhsC (rhsC (rhsC Phase15_3))))) Edge15_3Part50 Edge15_3Part51 (by decide +kernel)
private theorem Edge15_3RRLL : passLayer 15 12254 (lhsC (lhsC (rhsC (rhsC Phase15_3)))) Phase15_4 = true := pass3 (lhsC (lhsC (rhsC (rhsC Phase15_3)))) Edge15_3RRLLL Edge15_3RRLLR (by decide +kernel)
private theorem Edge15_3RRLRL : passLayer 15 12254 (lhsC (rhsC (lhsC (rhsC (rhsC Phase15_3))))) Phase15_4 = true := pass3 (lhsC (rhsC (lhsC (rhsC (rhsC Phase15_3))))) Edge15_3Part52 Edge15_3Part53 (by decide +kernel)
private theorem Edge15_3RRLRR : passLayer 15 12254 (rhsC (rhsC (lhsC (rhsC (rhsC Phase15_3))))) Phase15_4 = true := pass3 (rhsC (rhsC (lhsC (rhsC (rhsC Phase15_3))))) Edge15_3Part54 Edge15_3Part55 (by decide +kernel)
private theorem Edge15_3RRLR : passLayer 15 12254 (rhsC (lhsC (rhsC (rhsC Phase15_3)))) Phase15_4 = true := pass3 (rhsC (lhsC (rhsC (rhsC Phase15_3)))) Edge15_3RRLRL Edge15_3RRLRR (by decide +kernel)
private theorem Edge15_3RRL : passLayer 15 12254 (lhsC (rhsC (rhsC Phase15_3))) Phase15_4 = true := pass3 (lhsC (rhsC (rhsC Phase15_3))) Edge15_3RRLL Edge15_3RRLR (by decide +kernel)
private theorem Edge15_3RRRLL : passLayer 15 12254 (lhsC (lhsC (rhsC (rhsC (rhsC Phase15_3))))) Phase15_4 = true := pass3 (lhsC (lhsC (rhsC (rhsC (rhsC Phase15_3))))) Edge15_3Part56 Edge15_3Part57 (by decide +kernel)
private theorem Edge15_3RRRLR : passLayer 15 12254 (rhsC (lhsC (rhsC (rhsC (rhsC Phase15_3))))) Phase15_4 = true := pass3 (rhsC (lhsC (rhsC (rhsC (rhsC Phase15_3))))) Edge15_3Part58 Edge15_3Part59 (by decide +kernel)
private theorem Edge15_3RRRL : passLayer 15 12254 (lhsC (rhsC (rhsC (rhsC Phase15_3)))) Phase15_4 = true := pass3 (lhsC (rhsC (rhsC (rhsC Phase15_3)))) Edge15_3RRRLL Edge15_3RRRLR (by decide +kernel)
private theorem Edge15_3RRRRL : passLayer 15 12254 (lhsC (rhsC (rhsC (rhsC (rhsC Phase15_3))))) Phase15_4 = true := pass3 (lhsC (rhsC (rhsC (rhsC (rhsC Phase15_3))))) Edge15_3Part60 Edge15_3Part61 (by decide +kernel)
private theorem Edge15_3RRRRR : passLayer 15 12254 (rhsC (rhsC (rhsC (rhsC (rhsC Phase15_3))))) Phase15_4 = true := pass3 (rhsC (rhsC (rhsC (rhsC (rhsC Phase15_3))))) Edge15_3Part62 Edge15_3Part63 (by decide +kernel)
private theorem Edge15_3RRRR : passLayer 15 12254 (rhsC (rhsC (rhsC (rhsC Phase15_3)))) Phase15_4 = true := pass3 (rhsC (rhsC (rhsC (rhsC Phase15_3)))) Edge15_3RRRRL Edge15_3RRRRR (by decide +kernel)
private theorem Edge15_3RRR : passLayer 15 12254 (rhsC (rhsC (rhsC Phase15_3))) Phase15_4 = true := pass3 (rhsC (rhsC (rhsC Phase15_3))) Edge15_3RRRL Edge15_3RRRR (by decide +kernel)
private theorem Edge15_3RR : passLayer 15 12254 (rhsC (rhsC Phase15_3)) Phase15_4 = true := pass3 (rhsC (rhsC Phase15_3)) Edge15_3RRL Edge15_3RRR (by decide +kernel)
private theorem Edge15_3R : passLayer 15 12254 (rhsC Phase15_3) Phase15_4 = true := pass3 (rhsC Phase15_3) Edge15_3RL Edge15_3RR (by decide +kernel)
theorem Edge15_3 : passLayer 15 12254 Phase15_3 Phase15_4 = true := pass3 Phase15_3 Edge15_3L Edge15_3R (by decide +kernel)
#print axioms Edge15_3

end
end RectangleAudit.Double
