import StageData14
namespace RectangleAudit.Double
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
theorem early14_15 : passLayer 14 11540 stage14_15 stage14_16 = true := by decide +kernel
#print axioms early14_15
end RectangleAudit.Double
