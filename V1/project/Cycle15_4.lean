import TableStep
namespace RectangleAudit.Double
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
theorem cycle15_4 : passLayer 15 12254 last15_4 last15_0 = true := by decide +kernel
#print axioms cycle15_4
end RectangleAudit.Double
