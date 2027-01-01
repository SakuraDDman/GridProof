import Phase15_2
import Phase15_3
import Edge15_2Part0
import Edge15_2Part1
import Edge15_2Part2
import Edge15_2Part3
import Edge15_2Part4
import Edge15_2Part5
import Edge15_2Part6
import Edge15_2Part7
import Edge15_2Part8
import Edge15_2Part9
import Edge15_2Part10
import Edge15_2Part11
import Edge15_2Part12
import Edge15_2Part13
import Edge15_2Part14
import Edge15_2Part15
import Edge15_2Part16
import Edge15_2Part17
import Edge15_2Part18
import Edge15_2Part19
import Edge15_2Part20
import Edge15_2Part21
import Edge15_2Part22
import Edge15_2Part23
import Edge15_2Part24
import Edge15_2Part25
import Edge15_2Part26
import Edge15_2Part27
import Edge15_2Part28
import Edge15_2Part29
import Edge15_2Part30
import Edge15_2Part31
import Edge15_2Part32
import Edge15_2Part33
import Edge15_2Part34
import Edge15_2Part35
import Edge15_2Part36
import Edge15_2Part37
import Edge15_2Part38
import Edge15_2Part39
import Edge15_2Part40
import Edge15_2Part41
import Edge15_2Part42
import Edge15_2Part43
import Edge15_2Part44
import Edge15_2Part45
import Edge15_2Part46
import Edge15_2Part47
import Edge15_2Part48
import Edge15_2Part49
import Edge15_2Part50
import Edge15_2Part51
import Edge15_2Part52
import Edge15_2Part53
import Edge15_2Part54
import Edge15_2Part55
import Edge15_2Part56
import Edge15_2Part57
import Edge15_2Part58
import Edge15_2Part59
import Edge15_2Part60
import Edge15_2Part61
import Edge15_2Part62
import Edge15_2Part63
namespace RectangleAudit.Double
noncomputable section
set_option Elab.async false
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
private theorem Edge15_2LLLLL : passLayer 15 12254 (lhsC (lhsC (lhsC (lhsC (lhsC Phase15_2))))) Phase15_3 = true := pass3 (lhsC (lhsC (lhsC (lhsC (lhsC Phase15_2))))) Edge15_2Part0 Edge15_2Part1 (by decide +kernel)
private theorem Edge15_2LLLLR : passLayer 15 12254 (rhsC (lhsC (lhsC (lhsC (lhsC Phase15_2))))) Phase15_3 = true := pass3 (rhsC (lhsC (lhsC (lhsC (lhsC Phase15_2))))) Edge15_2Part2 Edge15_2Part3 (by decide +kernel)
private theorem Edge15_2LLLL : passLayer 15 12254 (lhsC (lhsC (lhsC (lhsC Phase15_2)))) Phase15_3 = true := pass3 (lhsC (lhsC (lhsC (lhsC Phase15_2)))) Edge15_2LLLLL Edge15_2LLLLR (by decide +kernel)
private theorem Edge15_2LLLRL : passLayer 15 12254 (lhsC (rhsC (lhsC (lhsC (lhsC Phase15_2))))) Phase15_3 = true := pass3 (lhsC (rhsC (lhsC (lhsC (lhsC Phase15_2))))) Edge15_2Part4 Edge15_2Part5 (by decide +kernel)
private theorem Edge15_2LLLRR : passLayer 15 12254 (rhsC (rhsC (lhsC (lhsC (lhsC Phase15_2))))) Phase15_3 = true := pass3 (rhsC (rhsC (lhsC (lhsC (lhsC Phase15_2))))) Edge15_2Part6 Edge15_2Part7 (by decide +kernel)
private theorem Edge15_2LLLR : passLayer 15 12254 (rhsC (lhsC (lhsC (lhsC Phase15_2)))) Phase15_3 = true := pass3 (rhsC (lhsC (lhsC (lhsC Phase15_2)))) Edge15_2LLLRL Edge15_2LLLRR (by decide +kernel)
private theorem Edge15_2LLL : passLayer 15 12254 (lhsC (lhsC (lhsC Phase15_2))) Phase15_3 = true := pass3 (lhsC (lhsC (lhsC Phase15_2))) Edge15_2LLLL Edge15_2LLLR (by decide +kernel)
private theorem Edge15_2LLRLL : passLayer 15 12254 (lhsC (lhsC (rhsC (lhsC (lhsC Phase15_2))))) Phase15_3 = true := pass3 (lhsC (lhsC (rhsC (lhsC (lhsC Phase15_2))))) Edge15_2Part8 Edge15_2Part9 (by decide +kernel)
private theorem Edge15_2LLRLR : passLayer 15 12254 (rhsC (lhsC (rhsC (lhsC (lhsC Phase15_2))))) Phase15_3 = true := pass3 (rhsC (lhsC (rhsC (lhsC (lhsC Phase15_2))))) Edge15_2Part10 Edge15_2Part11 (by decide +kernel)
private theorem Edge15_2LLRL : passLayer 15 12254 (lhsC (rhsC (lhsC (lhsC Phase15_2)))) Phase15_3 = true := pass3 (lhsC (rhsC (lhsC (lhsC Phase15_2)))) Edge15_2LLRLL Edge15_2LLRLR (by decide +kernel)
private theorem Edge15_2LLRRL : passLayer 15 12254 (lhsC (rhsC (rhsC (lhsC (lhsC Phase15_2))))) Phase15_3 = true := pass3 (lhsC (rhsC (rhsC (lhsC (lhsC Phase15_2))))) Edge15_2Part12 Edge15_2Part13 (by decide +kernel)
private theorem Edge15_2LLRRR : passLayer 15 12254 (rhsC (rhsC (rhsC (lhsC (lhsC Phase15_2))))) Phase15_3 = true := pass3 (rhsC (rhsC (rhsC (lhsC (lhsC Phase15_2))))) Edge15_2Part14 Edge15_2Part15 (by decide +kernel)
private theorem Edge15_2LLRR : passLayer 15 12254 (rhsC (rhsC (lhsC (lhsC Phase15_2)))) Phase15_3 = true := pass3 (rhsC (rhsC (lhsC (lhsC Phase15_2)))) Edge15_2LLRRL Edge15_2LLRRR (by decide +kernel)
private theorem Edge15_2LLR : passLayer 15 12254 (rhsC (lhsC (lhsC Phase15_2))) Phase15_3 = true := pass3 (rhsC (lhsC (lhsC Phase15_2))) Edge15_2LLRL Edge15_2LLRR (by decide +kernel)
private theorem Edge15_2LL : passLayer 15 12254 (lhsC (lhsC Phase15_2)) Phase15_3 = true := pass3 (lhsC (lhsC Phase15_2)) Edge15_2LLL Edge15_2LLR (by decide +kernel)
private theorem Edge15_2LRLLL : passLayer 15 12254 (lhsC (lhsC (lhsC (rhsC (lhsC Phase15_2))))) Phase15_3 = true := pass3 (lhsC (lhsC (lhsC (rhsC (lhsC Phase15_2))))) Edge15_2Part16 Edge15_2Part17 (by decide +kernel)
private theorem Edge15_2LRLLR : passLayer 15 12254 (rhsC (lhsC (lhsC (rhsC (lhsC Phase15_2))))) Phase15_3 = true := pass3 (rhsC (lhsC (lhsC (rhsC (lhsC Phase15_2))))) Edge15_2Part18 Edge15_2Part19 (by decide +kernel)
private theorem Edge15_2LRLL : passLayer 15 12254 (lhsC (lhsC (rhsC (lhsC Phase15_2)))) Phase15_3 = true := pass3 (lhsC (lhsC (rhsC (lhsC Phase15_2)))) Edge15_2LRLLL Edge15_2LRLLR (by decide +kernel)
private theorem Edge15_2LRLRL : passLayer 15 12254 (lhsC (rhsC (lhsC (rhsC (lhsC Phase15_2))))) Phase15_3 = true := pass3 (lhsC (rhsC (lhsC (rhsC (lhsC Phase15_2))))) Edge15_2Part20 Edge15_2Part21 (by decide +kernel)
private theorem Edge15_2LRLRR : passLayer 15 12254 (rhsC (rhsC (lhsC (rhsC (lhsC Phase15_2))))) Phase15_3 = true := pass3 (rhsC (rhsC (lhsC (rhsC (lhsC Phase15_2))))) Edge15_2Part22 Edge15_2Part23 (by decide +kernel)
private theorem Edge15_2LRLR : passLayer 15 12254 (rhsC (lhsC (rhsC (lhsC Phase15_2)))) Phase15_3 = true := pass3 (rhsC (lhsC (rhsC (lhsC Phase15_2)))) Edge15_2LRLRL Edge15_2LRLRR (by decide +kernel)
private theorem Edge15_2LRL : passLayer 15 12254 (lhsC (rhsC (lhsC Phase15_2))) Phase15_3 = true := pass3 (lhsC (rhsC (lhsC Phase15_2))) Edge15_2LRLL Edge15_2LRLR (by decide +kernel)
private theorem Edge15_2LRRLL : passLayer 15 12254 (lhsC (lhsC (rhsC (rhsC (lhsC Phase15_2))))) Phase15_3 = true := pass3 (lhsC (lhsC (rhsC (rhsC (lhsC Phase15_2))))) Edge15_2Part24 Edge15_2Part25 (by decide +kernel)
private theorem Edge15_2LRRLR : passLayer 15 12254 (rhsC (lhsC (rhsC (rhsC (lhsC Phase15_2))))) Phase15_3 = true := pass3 (rhsC (lhsC (rhsC (rhsC (lhsC Phase15_2))))) Edge15_2Part26 Edge15_2Part27 (by decide +kernel)
private theorem Edge15_2LRRL : passLayer 15 12254 (lhsC (rhsC (rhsC (lhsC Phase15_2)))) Phase15_3 = true := pass3 (lhsC (rhsC (rhsC (lhsC Phase15_2)))) Edge15_2LRRLL Edge15_2LRRLR (by decide +kernel)
private theorem Edge15_2LRRRL : passLayer 15 12254 (lhsC (rhsC (rhsC (rhsC (lhsC Phase15_2))))) Phase15_3 = true := pass3 (lhsC (rhsC (rhsC (rhsC (lhsC Phase15_2))))) Edge15_2Part28 Edge15_2Part29 (by decide +kernel)
private theorem Edge15_2LRRRR : passLayer 15 12254 (rhsC (rhsC (rhsC (rhsC (lhsC Phase15_2))))) Phase15_3 = true := pass3 (rhsC (rhsC (rhsC (rhsC (lhsC Phase15_2))))) Edge15_2Part30 Edge15_2Part31 (by decide +kernel)
private theorem Edge15_2LRRR : passLayer 15 12254 (rhsC (rhsC (rhsC (lhsC Phase15_2)))) Phase15_3 = true := pass3 (rhsC (rhsC (rhsC (lhsC Phase15_2)))) Edge15_2LRRRL Edge15_2LRRRR (by decide +kernel)
private theorem Edge15_2LRR : passLayer 15 12254 (rhsC (rhsC (lhsC Phase15_2))) Phase15_3 = true := pass3 (rhsC (rhsC (lhsC Phase15_2))) Edge15_2LRRL Edge15_2LRRR (by decide +kernel)
private theorem Edge15_2LR : passLayer 15 12254 (rhsC (lhsC Phase15_2)) Phase15_3 = true := pass3 (rhsC (lhsC Phase15_2)) Edge15_2LRL Edge15_2LRR (by decide +kernel)
private theorem Edge15_2L : passLayer 15 12254 (lhsC Phase15_2) Phase15_3 = true := pass3 (lhsC Phase15_2) Edge15_2LL Edge15_2LR (by decide +kernel)
private theorem Edge15_2RLLLL : passLayer 15 12254 (lhsC (lhsC (lhsC (lhsC (rhsC Phase15_2))))) Phase15_3 = true := pass3 (lhsC (lhsC (lhsC (lhsC (rhsC Phase15_2))))) Edge15_2Part32 Edge15_2Part33 (by decide +kernel)
private theorem Edge15_2RLLLR : passLayer 15 12254 (rhsC (lhsC (lhsC (lhsC (rhsC Phase15_2))))) Phase15_3 = true := pass3 (rhsC (lhsC (lhsC (lhsC (rhsC Phase15_2))))) Edge15_2Part34 Edge15_2Part35 (by decide +kernel)
private theorem Edge15_2RLLL : passLayer 15 12254 (lhsC (lhsC (lhsC (rhsC Phase15_2)))) Phase15_3 = true := pass3 (lhsC (lhsC (lhsC (rhsC Phase15_2)))) Edge15_2RLLLL Edge15_2RLLLR (by decide +kernel)
private theorem Edge15_2RLLRL : passLayer 15 12254 (lhsC (rhsC (lhsC (lhsC (rhsC Phase15_2))))) Phase15_3 = true := pass3 (lhsC (rhsC (lhsC (lhsC (rhsC Phase15_2))))) Edge15_2Part36 Edge15_2Part37 (by decide +kernel)
private theorem Edge15_2RLLRR : passLayer 15 12254 (rhsC (rhsC (lhsC (lhsC (rhsC Phase15_2))))) Phase15_3 = true := pass3 (rhsC (rhsC (lhsC (lhsC (rhsC Phase15_2))))) Edge15_2Part38 Edge15_2Part39 (by decide +kernel)
private theorem Edge15_2RLLR : passLayer 15 12254 (rhsC (lhsC (lhsC (rhsC Phase15_2)))) Phase15_3 = true := pass3 (rhsC (lhsC (lhsC (rhsC Phase15_2)))) Edge15_2RLLRL Edge15_2RLLRR (by decide +kernel)
private theorem Edge15_2RLL : passLayer 15 12254 (lhsC (lhsC (rhsC Phase15_2))) Phase15_3 = true := pass3 (lhsC (lhsC (rhsC Phase15_2))) Edge15_2RLLL Edge15_2RLLR (by decide +kernel)
private theorem Edge15_2RLRLL : passLayer 15 12254 (lhsC (lhsC (rhsC (lhsC (rhsC Phase15_2))))) Phase15_3 = true := pass3 (lhsC (lhsC (rhsC (lhsC (rhsC Phase15_2))))) Edge15_2Part40 Edge15_2Part41 (by decide +kernel)
private theorem Edge15_2RLRLR : passLayer 15 12254 (rhsC (lhsC (rhsC (lhsC (rhsC Phase15_2))))) Phase15_3 = true := pass3 (rhsC (lhsC (rhsC (lhsC (rhsC Phase15_2))))) Edge15_2Part42 Edge15_2Part43 (by decide +kernel)
private theorem Edge15_2RLRL : passLayer 15 12254 (lhsC (rhsC (lhsC (rhsC Phase15_2)))) Phase15_3 = true := pass3 (lhsC (rhsC (lhsC (rhsC Phase15_2)))) Edge15_2RLRLL Edge15_2RLRLR (by decide +kernel)
private theorem Edge15_2RLRRL : passLayer 15 12254 (lhsC (rhsC (rhsC (lhsC (rhsC Phase15_2))))) Phase15_3 = true := pass3 (lhsC (rhsC (rhsC (lhsC (rhsC Phase15_2))))) Edge15_2Part44 Edge15_2Part45 (by decide +kernel)
private theorem Edge15_2RLRRR : passLayer 15 12254 (rhsC (rhsC (rhsC (lhsC (rhsC Phase15_2))))) Phase15_3 = true := pass3 (rhsC (rhsC (rhsC (lhsC (rhsC Phase15_2))))) Edge15_2Part46 Edge15_2Part47 (by decide +kernel)
private theorem Edge15_2RLRR : passLayer 15 12254 (rhsC (rhsC (lhsC (rhsC Phase15_2)))) Phase15_3 = true := pass3 (rhsC (rhsC (lhsC (rhsC Phase15_2)))) Edge15_2RLRRL Edge15_2RLRRR (by decide +kernel)
private theorem Edge15_2RLR : passLayer 15 12254 (rhsC (lhsC (rhsC Phase15_2))) Phase15_3 = true := pass3 (rhsC (lhsC (rhsC Phase15_2))) Edge15_2RLRL Edge15_2RLRR (by decide +kernel)
private theorem Edge15_2RL : passLayer 15 12254 (lhsC (rhsC Phase15_2)) Phase15_3 = true := pass3 (lhsC (rhsC Phase15_2)) Edge15_2RLL Edge15_2RLR (by decide +kernel)
private theorem Edge15_2RRLLL : passLayer 15 12254 (lhsC (lhsC (lhsC (rhsC (rhsC Phase15_2))))) Phase15_3 = true := pass3 (lhsC (lhsC (lhsC (rhsC (rhsC Phase15_2))))) Edge15_2Part48 Edge15_2Part49 (by decide +kernel)
private theorem Edge15_2RRLLR : passLayer 15 12254 (rhsC (lhsC (lhsC (rhsC (rhsC Phase15_2))))) Phase15_3 = true := pass3 (rhsC (lhsC (lhsC (rhsC (rhsC Phase15_2))))) Edge15_2Part50 Edge15_2Part51 (by decide +kernel)
private theorem Edge15_2RRLL : passLayer 15 12254 (lhsC (lhsC (rhsC (rhsC Phase15_2)))) Phase15_3 = true := pass3 (lhsC (lhsC (rhsC (rhsC Phase15_2)))) Edge15_2RRLLL Edge15_2RRLLR (by decide +kernel)
private theorem Edge15_2RRLRL : passLayer 15 12254 (lhsC (rhsC (lhsC (rhsC (rhsC Phase15_2))))) Phase15_3 = true := pass3 (lhsC (rhsC (lhsC (rhsC (rhsC Phase15_2))))) Edge15_2Part52 Edge15_2Part53 (by decide +kernel)
private theorem Edge15_2RRLRR : passLayer 15 12254 (rhsC (rhsC (lhsC (rhsC (rhsC Phase15_2))))) Phase15_3 = true := pass3 (rhsC (rhsC (lhsC (rhsC (rhsC Phase15_2))))) Edge15_2Part54 Edge15_2Part55 (by decide +kernel)
private theorem Edge15_2RRLR : passLayer 15 12254 (rhsC (lhsC (rhsC (rhsC Phase15_2)))) Phase15_3 = true := pass3 (rhsC (lhsC (rhsC (rhsC Phase15_2)))) Edge15_2RRLRL Edge15_2RRLRR (by decide +kernel)
private theorem Edge15_2RRL : passLayer 15 12254 (lhsC (rhsC (rhsC Phase15_2))) Phase15_3 = true := pass3 (lhsC (rhsC (rhsC Phase15_2))) Edge15_2RRLL Edge15_2RRLR (by decide +kernel)
private theorem Edge15_2RRRLL : passLayer 15 12254 (lhsC (lhsC (rhsC (rhsC (rhsC Phase15_2))))) Phase15_3 = true := pass3 (lhsC (lhsC (rhsC (rhsC (rhsC Phase15_2))))) Edge15_2Part56 Edge15_2Part57 (by decide +kernel)
private theorem Edge15_2RRRLR : passLayer 15 12254 (rhsC (lhsC (rhsC (rhsC (rhsC Phase15_2))))) Phase15_3 = true := pass3 (rhsC (lhsC (rhsC (rhsC (rhsC Phase15_2))))) Edge15_2Part58 Edge15_2Part59 (by decide +kernel)
private theorem Edge15_2RRRL : passLayer 15 12254 (lhsC (rhsC (rhsC (rhsC Phase15_2)))) Phase15_3 = true := pass3 (lhsC (rhsC (rhsC (rhsC Phase15_2)))) Edge15_2RRRLL Edge15_2RRRLR (by decide +kernel)
private theorem Edge15_2RRRRL : passLayer 15 12254 (lhsC (rhsC (rhsC (rhsC (rhsC Phase15_2))))) Phase15_3 = true := pass3 (lhsC (rhsC (rhsC (rhsC (rhsC Phase15_2))))) Edge15_2Part60 Edge15_2Part61 (by decide +kernel)
private theorem Edge15_2RRRRR : passLayer 15 12254 (rhsC (rhsC (rhsC (rhsC (rhsC Phase15_2))))) Phase15_3 = true := pass3 (rhsC (rhsC (rhsC (rhsC (rhsC Phase15_2))))) Edge15_2Part62 Edge15_2Part63 (by decide +kernel)
private theorem Edge15_2RRRR : passLayer 15 12254 (rhsC (rhsC (rhsC (rhsC Phase15_2)))) Phase15_3 = true := pass3 (rhsC (rhsC (rhsC (rhsC Phase15_2)))) Edge15_2RRRRL Edge15_2RRRRR (by decide +kernel)
private theorem Edge15_2RRR : passLayer 15 12254 (rhsC (rhsC (rhsC Phase15_2))) Phase15_3 = true := pass3 (rhsC (rhsC (rhsC Phase15_2))) Edge15_2RRRL Edge15_2RRRR (by decide +kernel)
private theorem Edge15_2RR : passLayer 15 12254 (rhsC (rhsC Phase15_2)) Phase15_3 = true := pass3 (rhsC (rhsC Phase15_2)) Edge15_2RRL Edge15_2RRR (by decide +kernel)
private theorem Edge15_2R : passLayer 15 12254 (rhsC Phase15_2) Phase15_3 = true := pass3 (rhsC Phase15_2) Edge15_2RL Edge15_2RR (by decide +kernel)
theorem Edge15_2 : passLayer 15 12254 Phase15_2 Phase15_3 = true := pass3 Phase15_2 Edge15_2L Edge15_2R (by decide +kernel)
#print axioms Edge15_2

end
end RectangleAudit.Double
