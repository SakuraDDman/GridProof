import StageData14
namespace RectangleAudit.Double
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
theorem early14_16 : passLayer 14 11540 stage14_16 stage14_17 = true := by decide +kernel
#print axioms early14_16
end RectangleAudit.Double
