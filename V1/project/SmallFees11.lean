import SmallChunks
import SmallGraph11
import W11H
import W11U0
open RectangleAudit.Small RectangleAudit.Matrix.H11
namespace RectangleAudit.Half
set_option maxHeartbeats 500000000
set_option maxRecDepth 50000
set_option Elab.async false
theorem paid11b0 : Paid M11.graph 5 H U0 0 512 := by apply payPart; decide +kernel
theorem paid11b512 : Paid M11.graph 5 H U0 512 1024 := by apply payPart; decide +kernel
theorem paid11b1024 : Paid M11.graph 5 H U0 1024 1536 := by apply payPart; decide +kernel
theorem paid11b1536 : Paid M11.graph 5 H U0 1536 1595 := by apply payPart; decide +kernel
theorem fees11 : Charges M11.graph 5 H U0 := payAll (payJoin (payJoin (payJoin paid11b0 paid11b512) paid11b1024) paid11b1536) counts.1
#print axioms fees11
end RectangleAudit.Half
