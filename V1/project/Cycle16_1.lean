import TableStep
namespace RectangleAudit.Double
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
theorem cycle16_1 : passLayer 16 12482 last16_1 last16_2 = true := by decide +kernel
#print axioms cycle16_1
end RectangleAudit.Double
