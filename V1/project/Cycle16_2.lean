import TableStep
namespace RectangleAudit.Double
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
theorem cycle16_2 : passLayer 16 12482 last16_2 last16_3 = true := by decide +kernel
#print axioms cycle16_2
end RectangleAudit.Double
