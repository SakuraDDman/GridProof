import TableStep
namespace RectangleAudit.Double
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
theorem cycle15_0 : passLayer 15 12254 last15_0 last15_1 = true := by decide +kernel
#print axioms cycle15_0
end RectangleAudit.Double
