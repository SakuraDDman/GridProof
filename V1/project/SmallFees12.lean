import SmallChunks
import SmallGraph12
import W12H
import W12U0
open RectangleAudit.Small RectangleAudit.Matrix.H12
namespace RectangleAudit.Half
set_option maxHeartbeats 500000000
set_option maxRecDepth 50000
set_option Elab.async false
theorem paid12b0 : Paid M12.graph 6 H U0 0 512 := by apply payPart; decide +kernel
theorem paid12b512 : Paid M12.graph 6 H U0 512 1024 := by apply payPart; decide +kernel
theorem paid12b1024 : Paid M12.graph 6 H U0 1024 1536 := by apply payPart; decide +kernel
theorem paid12b1536 : Paid M12.graph 6 H U0 1536 2048 := by apply payPart; decide +kernel
theorem paid12b2048 : Paid M12.graph 6 H U0 2048 2560 := by apply payPart; decide +kernel
theorem paid12b2560 : Paid M12.graph 6 H U0 2560 3072 := by apply payPart; decide +kernel
theorem paid12b3072 : Paid M12.graph 6 H U0 3072 3584 := by apply payPart; decide +kernel
theorem paid12b3584 : Paid M12.graph 6 H U0 3584 4096 := by apply payPart; decide +kernel
theorem paid12b4096 : Paid M12.graph 6 H U0 4096 4608 := by apply payPart; decide +kernel
theorem paid12b4608 : Paid M12.graph 6 H U0 4608 5120 := by apply payPart; decide +kernel
theorem paid12b5120 : Paid M12.graph 6 H U0 5120 5632 := by apply payPart; decide +kernel
theorem paid12b5632 : Paid M12.graph 6 H U0 5632 6144 := by apply payPart; decide +kernel
theorem paid12b6144 : Paid M12.graph 6 H U0 6144 6538 := by apply payPart; decide +kernel
theorem fees12 : Charges M12.graph 6 H U0 := payAll (payJoin (payJoin (payJoin (payJoin (payJoin (payJoin (payJoin (payJoin (payJoin (payJoin (payJoin (payJoin paid12b0 paid12b512) paid12b1024) paid12b1536) paid12b2048) paid12b2560) paid12b3072) paid12b3584) paid12b4096) paid12b4608) paid12b5120) paid12b5632) paid12b6144) counts.2
#print axioms fees12
end RectangleAudit.Half
