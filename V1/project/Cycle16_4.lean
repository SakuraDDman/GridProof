import TableStep
namespace RectangleAudit.Double
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
theorem cycle16_4 : passLayer 16 12482 last16_4 last16_0 = true := by decide +kernel
#print axioms cycle16_4
end RectangleAudit.Double
