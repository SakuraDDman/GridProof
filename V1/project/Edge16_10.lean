import MemoTight
import MemoDB16
import Phase16_10
import Phase16_11
namespace RectangleAudit.Double
noncomputable section
set_option Elab.async false
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
private theorem Edge16_10LLLL : Rapid.pass Rapid.DB16.bank 16 12482 (lhsC (lhsC (lhsC (lhsC Phase16_10)))) Phase16_11 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge16_10LLLR : Rapid.pass Rapid.DB16.bank 16 12482 (rhsC (lhsC (lhsC (lhsC Phase16_10)))) Phase16_11 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge16_10LLL : Rapid.pass Rapid.DB16.bank 16 12482 (lhsC (lhsC (lhsC Phase16_10))) Phase16_11 = true := Rapid.split3 (lhsC (lhsC (lhsC Phase16_10))) Edge16_10LLLL Edge16_10LLLR (by decide +kernel)
private theorem Edge16_10LLRL : Rapid.pass Rapid.DB16.bank 16 12482 (lhsC (rhsC (lhsC (lhsC Phase16_10)))) Phase16_11 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge16_10LLRR : Rapid.pass Rapid.DB16.bank 16 12482 (rhsC (rhsC (lhsC (lhsC Phase16_10)))) Phase16_11 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge16_10LLR : Rapid.pass Rapid.DB16.bank 16 12482 (rhsC (lhsC (lhsC Phase16_10))) Phase16_11 = true := Rapid.split3 (rhsC (lhsC (lhsC Phase16_10))) Edge16_10LLRL Edge16_10LLRR (by decide +kernel)
private theorem Edge16_10LL : Rapid.pass Rapid.DB16.bank 16 12482 (lhsC (lhsC Phase16_10)) Phase16_11 = true := Rapid.split3 (lhsC (lhsC Phase16_10)) Edge16_10LLL Edge16_10LLR (by decide +kernel)
private theorem Edge16_10LRLL : Rapid.pass Rapid.DB16.bank 16 12482 (lhsC (lhsC (rhsC (lhsC Phase16_10)))) Phase16_11 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge16_10LRLR : Rapid.pass Rapid.DB16.bank 16 12482 (rhsC (lhsC (rhsC (lhsC Phase16_10)))) Phase16_11 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge16_10LRL : Rapid.pass Rapid.DB16.bank 16 12482 (lhsC (rhsC (lhsC Phase16_10))) Phase16_11 = true := Rapid.split3 (lhsC (rhsC (lhsC Phase16_10))) Edge16_10LRLL Edge16_10LRLR (by decide +kernel)
private theorem Edge16_10LRRL : Rapid.pass Rapid.DB16.bank 16 12482 (lhsC (rhsC (rhsC (lhsC Phase16_10)))) Phase16_11 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge16_10LRRR : Rapid.pass Rapid.DB16.bank 16 12482 (rhsC (rhsC (rhsC (lhsC Phase16_10)))) Phase16_11 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge16_10LRR : Rapid.pass Rapid.DB16.bank 16 12482 (rhsC (rhsC (lhsC Phase16_10))) Phase16_11 = true := Rapid.split3 (rhsC (rhsC (lhsC Phase16_10))) Edge16_10LRRL Edge16_10LRRR (by decide +kernel)
private theorem Edge16_10LR : Rapid.pass Rapid.DB16.bank 16 12482 (rhsC (lhsC Phase16_10)) Phase16_11 = true := Rapid.split3 (rhsC (lhsC Phase16_10)) Edge16_10LRL Edge16_10LRR (by decide +kernel)
private theorem Edge16_10L : Rapid.pass Rapid.DB16.bank 16 12482 (lhsC Phase16_10) Phase16_11 = true := Rapid.split3 (lhsC Phase16_10) Edge16_10LL Edge16_10LR (by decide +kernel)
private theorem Edge16_10RLLL : Rapid.pass Rapid.DB16.bank 16 12482 (lhsC (lhsC (lhsC (rhsC Phase16_10)))) Phase16_11 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge16_10RLLR : Rapid.pass Rapid.DB16.bank 16 12482 (rhsC (lhsC (lhsC (rhsC Phase16_10)))) Phase16_11 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge16_10RLL : Rapid.pass Rapid.DB16.bank 16 12482 (lhsC (lhsC (rhsC Phase16_10))) Phase16_11 = true := Rapid.split3 (lhsC (lhsC (rhsC Phase16_10))) Edge16_10RLLL Edge16_10RLLR (by decide +kernel)
private theorem Edge16_10RLRL : Rapid.pass Rapid.DB16.bank 16 12482 (lhsC (rhsC (lhsC (rhsC Phase16_10)))) Phase16_11 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge16_10RLRR : Rapid.pass Rapid.DB16.bank 16 12482 (rhsC (rhsC (lhsC (rhsC Phase16_10)))) Phase16_11 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge16_10RLR : Rapid.pass Rapid.DB16.bank 16 12482 (rhsC (lhsC (rhsC Phase16_10))) Phase16_11 = true := Rapid.split3 (rhsC (lhsC (rhsC Phase16_10))) Edge16_10RLRL Edge16_10RLRR (by decide +kernel)
private theorem Edge16_10RL : Rapid.pass Rapid.DB16.bank 16 12482 (lhsC (rhsC Phase16_10)) Phase16_11 = true := Rapid.split3 (lhsC (rhsC Phase16_10)) Edge16_10RLL Edge16_10RLR (by decide +kernel)
private theorem Edge16_10RRLL : Rapid.pass Rapid.DB16.bank 16 12482 (lhsC (lhsC (rhsC (rhsC Phase16_10)))) Phase16_11 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge16_10RRLR : Rapid.pass Rapid.DB16.bank 16 12482 (rhsC (lhsC (rhsC (rhsC Phase16_10)))) Phase16_11 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge16_10RRL : Rapid.pass Rapid.DB16.bank 16 12482 (lhsC (rhsC (rhsC Phase16_10))) Phase16_11 = true := Rapid.split3 (lhsC (rhsC (rhsC Phase16_10))) Edge16_10RRLL Edge16_10RRLR (by decide +kernel)
private theorem Edge16_10RRRL : Rapid.pass Rapid.DB16.bank 16 12482 (lhsC (rhsC (rhsC (rhsC Phase16_10)))) Phase16_11 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge16_10RRRR : Rapid.pass Rapid.DB16.bank 16 12482 (rhsC (rhsC (rhsC (rhsC Phase16_10)))) Phase16_11 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge16_10RRR : Rapid.pass Rapid.DB16.bank 16 12482 (rhsC (rhsC (rhsC Phase16_10))) Phase16_11 = true := Rapid.split3 (rhsC (rhsC (rhsC Phase16_10))) Edge16_10RRRL Edge16_10RRRR (by decide +kernel)
private theorem Edge16_10RR : Rapid.pass Rapid.DB16.bank 16 12482 (rhsC (rhsC Phase16_10)) Phase16_11 = true := Rapid.split3 (rhsC (rhsC Phase16_10)) Edge16_10RRL Edge16_10RRR (by decide +kernel)
private theorem Edge16_10R : Rapid.pass Rapid.DB16.bank 16 12482 (rhsC Phase16_10) Phase16_11 = true := Rapid.split3 (rhsC Phase16_10) Edge16_10RL Edge16_10RR (by decide +kernel)
theorem Edge16_10 : Rapid.pass Rapid.DB16.bank 16 12482 Phase16_10 Phase16_11 = true := Rapid.split3 Phase16_10 Edge16_10L Edge16_10R (by decide +kernel)
#print axioms Edge16_10

end
end RectangleAudit.Double
