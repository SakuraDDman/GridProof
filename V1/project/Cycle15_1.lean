import TableStep
namespace RectangleAudit.Double
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
theorem cycle15_1 : passLayer 15 12254 last15_1 last15_2 = true := by decide +kernel
#print axioms cycle15_1
end RectangleAudit.Double
