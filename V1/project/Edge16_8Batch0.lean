import MemoTight
import MemoDB16
import Phase16_8
import Phase16_9
namespace RectangleAudit.Double
noncomputable section
set_option Elab.async false
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
private theorem Edge16_8Part0LLL : Rapid.pass Rapid.DB16.bank 16 12482 (lhsC (lhsC (lhsC (lhsC Phase16_8)))) Phase16_9 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge16_8Part0LLR : Rapid.pass Rapid.DB16.bank 16 12482 (rhsC (lhsC (lhsC (lhsC Phase16_8)))) Phase16_9 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge16_8Part0LL : Rapid.pass Rapid.DB16.bank 16 12482 (lhsC (lhsC (lhsC Phase16_8))) Phase16_9 = true := Rapid.split3 (lhsC (lhsC (lhsC Phase16_8))) Edge16_8Part0LLL Edge16_8Part0LLR (by decide +kernel)
private theorem Edge16_8Part0LRL : Rapid.pass Rapid.DB16.bank 16 12482 (lhsC (rhsC (lhsC (lhsC Phase16_8)))) Phase16_9 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge16_8Part0LRR : Rapid.pass Rapid.DB16.bank 16 12482 (rhsC (rhsC (lhsC (lhsC Phase16_8)))) Phase16_9 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge16_8Part0LR : Rapid.pass Rapid.DB16.bank 16 12482 (rhsC (lhsC (lhsC Phase16_8))) Phase16_9 = true := Rapid.split3 (rhsC (lhsC (lhsC Phase16_8))) Edge16_8Part0LRL Edge16_8Part0LRR (by decide +kernel)
private theorem Edge16_8Part0L : Rapid.pass Rapid.DB16.bank 16 12482 (lhsC (lhsC Phase16_8)) Phase16_9 = true := Rapid.split3 (lhsC (lhsC Phase16_8)) Edge16_8Part0LL Edge16_8Part0LR (by decide +kernel)
private theorem Edge16_8Part0RLL : Rapid.pass Rapid.DB16.bank 16 12482 (lhsC (lhsC (rhsC (lhsC Phase16_8)))) Phase16_9 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge16_8Part0RLR : Rapid.pass Rapid.DB16.bank 16 12482 (rhsC (lhsC (rhsC (lhsC Phase16_8)))) Phase16_9 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge16_8Part0RL : Rapid.pass Rapid.DB16.bank 16 12482 (lhsC (rhsC (lhsC Phase16_8))) Phase16_9 = true := Rapid.split3 (lhsC (rhsC (lhsC Phase16_8))) Edge16_8Part0RLL Edge16_8Part0RLR (by decide +kernel)
private theorem Edge16_8Part0RRL : Rapid.pass Rapid.DB16.bank 16 12482 (lhsC (rhsC (rhsC (lhsC Phase16_8)))) Phase16_9 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge16_8Part0RRR : Rapid.pass Rapid.DB16.bank 16 12482 (rhsC (rhsC (rhsC (lhsC Phase16_8)))) Phase16_9 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge16_8Part0RR : Rapid.pass Rapid.DB16.bank 16 12482 (rhsC (rhsC (lhsC Phase16_8))) Phase16_9 = true := Rapid.split3 (rhsC (rhsC (lhsC Phase16_8))) Edge16_8Part0RRL Edge16_8Part0RRR (by decide +kernel)
private theorem Edge16_8Part0R : Rapid.pass Rapid.DB16.bank 16 12482 (rhsC (lhsC Phase16_8)) Phase16_9 = true := Rapid.split3 (rhsC (lhsC Phase16_8)) Edge16_8Part0RL Edge16_8Part0RR (by decide +kernel)
theorem Edge16_8Part0 : Rapid.pass Rapid.DB16.bank 16 12482 (lhsC Phase16_8) Phase16_9 = true := Rapid.split3 (lhsC Phase16_8) Edge16_8Part0L Edge16_8Part0R (by decide +kernel)
#print axioms Edge16_8Part0

private theorem Edge16_8Part1LLL : Rapid.pass Rapid.DB16.bank 16 12482 (lhsC (lhsC (lhsC (rhsC Phase16_8)))) Phase16_9 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge16_8Part1LLR : Rapid.pass Rapid.DB16.bank 16 12482 (rhsC (lhsC (lhsC (rhsC Phase16_8)))) Phase16_9 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge16_8Part1LL : Rapid.pass Rapid.DB16.bank 16 12482 (lhsC (lhsC (rhsC Phase16_8))) Phase16_9 = true := Rapid.split3 (lhsC (lhsC (rhsC Phase16_8))) Edge16_8Part1LLL Edge16_8Part1LLR (by decide +kernel)
private theorem Edge16_8Part1LRL : Rapid.pass Rapid.DB16.bank 16 12482 (lhsC (rhsC (lhsC (rhsC Phase16_8)))) Phase16_9 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge16_8Part1LRR : Rapid.pass Rapid.DB16.bank 16 12482 (rhsC (rhsC (lhsC (rhsC Phase16_8)))) Phase16_9 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge16_8Part1LR : Rapid.pass Rapid.DB16.bank 16 12482 (rhsC (lhsC (rhsC Phase16_8))) Phase16_9 = true := Rapid.split3 (rhsC (lhsC (rhsC Phase16_8))) Edge16_8Part1LRL Edge16_8Part1LRR (by decide +kernel)
private theorem Edge16_8Part1L : Rapid.pass Rapid.DB16.bank 16 12482 (lhsC (rhsC Phase16_8)) Phase16_9 = true := Rapid.split3 (lhsC (rhsC Phase16_8)) Edge16_8Part1LL Edge16_8Part1LR (by decide +kernel)
private theorem Edge16_8Part1RLL : Rapid.pass Rapid.DB16.bank 16 12482 (lhsC (lhsC (rhsC (rhsC Phase16_8)))) Phase16_9 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge16_8Part1RLR : Rapid.pass Rapid.DB16.bank 16 12482 (rhsC (lhsC (rhsC (rhsC Phase16_8)))) Phase16_9 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge16_8Part1RL : Rapid.pass Rapid.DB16.bank 16 12482 (lhsC (rhsC (rhsC Phase16_8))) Phase16_9 = true := Rapid.split3 (lhsC (rhsC (rhsC Phase16_8))) Edge16_8Part1RLL Edge16_8Part1RLR (by decide +kernel)
private theorem Edge16_8Part1RRL : Rapid.pass Rapid.DB16.bank 16 12482 (lhsC (rhsC (rhsC (rhsC Phase16_8)))) Phase16_9 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge16_8Part1RRR : Rapid.pass Rapid.DB16.bank 16 12482 (rhsC (rhsC (rhsC (rhsC Phase16_8)))) Phase16_9 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge16_8Part1RR : Rapid.pass Rapid.DB16.bank 16 12482 (rhsC (rhsC (rhsC Phase16_8))) Phase16_9 = true := Rapid.split3 (rhsC (rhsC (rhsC Phase16_8))) Edge16_8Part1RRL Edge16_8Part1RRR (by decide +kernel)
private theorem Edge16_8Part1R : Rapid.pass Rapid.DB16.bank 16 12482 (rhsC (rhsC Phase16_8)) Phase16_9 = true := Rapid.split3 (rhsC (rhsC Phase16_8)) Edge16_8Part1RL Edge16_8Part1RR (by decide +kernel)
theorem Edge16_8Part1 : Rapid.pass Rapid.DB16.bank 16 12482 (rhsC Phase16_8) Phase16_9 = true := Rapid.split3 (rhsC Phase16_8) Edge16_8Part1L Edge16_8Part1R (by decide +kernel)
#print axioms Edge16_8Part1

end
end RectangleAudit.Double
