import MemoTight
import MemoDB16
import Phase16_11
import Phase16_12
namespace RectangleAudit.Double
noncomputable section
set_option Elab.async false
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
private theorem Edge16_11LLLL : Rapid.pass Rapid.DB16.bank 16 12482 (lhsC (lhsC (lhsC (lhsC Phase16_11)))) Phase16_12 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge16_11LLLR : Rapid.pass Rapid.DB16.bank 16 12482 (rhsC (lhsC (lhsC (lhsC Phase16_11)))) Phase16_12 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge16_11LLL : Rapid.pass Rapid.DB16.bank 16 12482 (lhsC (lhsC (lhsC Phase16_11))) Phase16_12 = true := Rapid.split3 (lhsC (lhsC (lhsC Phase16_11))) Edge16_11LLLL Edge16_11LLLR (by decide +kernel)
private theorem Edge16_11LLRL : Rapid.pass Rapid.DB16.bank 16 12482 (lhsC (rhsC (lhsC (lhsC Phase16_11)))) Phase16_12 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge16_11LLRR : Rapid.pass Rapid.DB16.bank 16 12482 (rhsC (rhsC (lhsC (lhsC Phase16_11)))) Phase16_12 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge16_11LLR : Rapid.pass Rapid.DB16.bank 16 12482 (rhsC (lhsC (lhsC Phase16_11))) Phase16_12 = true := Rapid.split3 (rhsC (lhsC (lhsC Phase16_11))) Edge16_11LLRL Edge16_11LLRR (by decide +kernel)
private theorem Edge16_11LL : Rapid.pass Rapid.DB16.bank 16 12482 (lhsC (lhsC Phase16_11)) Phase16_12 = true := Rapid.split3 (lhsC (lhsC Phase16_11)) Edge16_11LLL Edge16_11LLR (by decide +kernel)
private theorem Edge16_11LRLL : Rapid.pass Rapid.DB16.bank 16 12482 (lhsC (lhsC (rhsC (lhsC Phase16_11)))) Phase16_12 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge16_11LRLR : Rapid.pass Rapid.DB16.bank 16 12482 (rhsC (lhsC (rhsC (lhsC Phase16_11)))) Phase16_12 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge16_11LRL : Rapid.pass Rapid.DB16.bank 16 12482 (lhsC (rhsC (lhsC Phase16_11))) Phase16_12 = true := Rapid.split3 (lhsC (rhsC (lhsC Phase16_11))) Edge16_11LRLL Edge16_11LRLR (by decide +kernel)
private theorem Edge16_11LRRL : Rapid.pass Rapid.DB16.bank 16 12482 (lhsC (rhsC (rhsC (lhsC Phase16_11)))) Phase16_12 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge16_11LRRR : Rapid.pass Rapid.DB16.bank 16 12482 (rhsC (rhsC (rhsC (lhsC Phase16_11)))) Phase16_12 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge16_11LRR : Rapid.pass Rapid.DB16.bank 16 12482 (rhsC (rhsC (lhsC Phase16_11))) Phase16_12 = true := Rapid.split3 (rhsC (rhsC (lhsC Phase16_11))) Edge16_11LRRL Edge16_11LRRR (by decide +kernel)
private theorem Edge16_11LR : Rapid.pass Rapid.DB16.bank 16 12482 (rhsC (lhsC Phase16_11)) Phase16_12 = true := Rapid.split3 (rhsC (lhsC Phase16_11)) Edge16_11LRL Edge16_11LRR (by decide +kernel)
private theorem Edge16_11L : Rapid.pass Rapid.DB16.bank 16 12482 (lhsC Phase16_11) Phase16_12 = true := Rapid.split3 (lhsC Phase16_11) Edge16_11LL Edge16_11LR (by decide +kernel)
private theorem Edge16_11RLLL : Rapid.pass Rapid.DB16.bank 16 12482 (lhsC (lhsC (lhsC (rhsC Phase16_11)))) Phase16_12 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge16_11RLLR : Rapid.pass Rapid.DB16.bank 16 12482 (rhsC (lhsC (lhsC (rhsC Phase16_11)))) Phase16_12 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge16_11RLL : Rapid.pass Rapid.DB16.bank 16 12482 (lhsC (lhsC (rhsC Phase16_11))) Phase16_12 = true := Rapid.split3 (lhsC (lhsC (rhsC Phase16_11))) Edge16_11RLLL Edge16_11RLLR (by decide +kernel)
private theorem Edge16_11RLRL : Rapid.pass Rapid.DB16.bank 16 12482 (lhsC (rhsC (lhsC (rhsC Phase16_11)))) Phase16_12 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge16_11RLRR : Rapid.pass Rapid.DB16.bank 16 12482 (rhsC (rhsC (lhsC (rhsC Phase16_11)))) Phase16_12 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge16_11RLR : Rapid.pass Rapid.DB16.bank 16 12482 (rhsC (lhsC (rhsC Phase16_11))) Phase16_12 = true := Rapid.split3 (rhsC (lhsC (rhsC Phase16_11))) Edge16_11RLRL Edge16_11RLRR (by decide +kernel)
private theorem Edge16_11RL : Rapid.pass Rapid.DB16.bank 16 12482 (lhsC (rhsC Phase16_11)) Phase16_12 = true := Rapid.split3 (lhsC (rhsC Phase16_11)) Edge16_11RLL Edge16_11RLR (by decide +kernel)
private theorem Edge16_11RRLL : Rapid.pass Rapid.DB16.bank 16 12482 (lhsC (lhsC (rhsC (rhsC Phase16_11)))) Phase16_12 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge16_11RRLR : Rapid.pass Rapid.DB16.bank 16 12482 (rhsC (lhsC (rhsC (rhsC Phase16_11)))) Phase16_12 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge16_11RRL : Rapid.pass Rapid.DB16.bank 16 12482 (lhsC (rhsC (rhsC Phase16_11))) Phase16_12 = true := Rapid.split3 (lhsC (rhsC (rhsC Phase16_11))) Edge16_11RRLL Edge16_11RRLR (by decide +kernel)
private theorem Edge16_11RRRL : Rapid.pass Rapid.DB16.bank 16 12482 (lhsC (rhsC (rhsC (rhsC Phase16_11)))) Phase16_12 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge16_11RRRR : Rapid.pass Rapid.DB16.bank 16 12482 (rhsC (rhsC (rhsC (rhsC Phase16_11)))) Phase16_12 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge16_11RRR : Rapid.pass Rapid.DB16.bank 16 12482 (rhsC (rhsC (rhsC Phase16_11))) Phase16_12 = true := Rapid.split3 (rhsC (rhsC (rhsC Phase16_11))) Edge16_11RRRL Edge16_11RRRR (by decide +kernel)
private theorem Edge16_11RR : Rapid.pass Rapid.DB16.bank 16 12482 (rhsC (rhsC Phase16_11)) Phase16_12 = true := Rapid.split3 (rhsC (rhsC Phase16_11)) Edge16_11RRL Edge16_11RRR (by decide +kernel)
private theorem Edge16_11R : Rapid.pass Rapid.DB16.bank 16 12482 (rhsC Phase16_11) Phase16_12 = true := Rapid.split3 (rhsC Phase16_11) Edge16_11RL Edge16_11RR (by decide +kernel)
theorem Edge16_11 : Rapid.pass Rapid.DB16.bank 16 12482 Phase16_11 Phase16_12 = true := Rapid.split3 Phase16_11 Edge16_11L Edge16_11R (by decide +kernel)
#print axioms Edge16_11

end
end RectangleAudit.Double
