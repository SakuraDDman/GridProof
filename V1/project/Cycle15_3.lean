import TableStep
namespace RectangleAudit.Double
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
theorem cycle15_3 : passLayer 15 12254 last15_3 last15_4 = true := by decide +kernel
#print axioms cycle15_3
end RectangleAudit.Double
