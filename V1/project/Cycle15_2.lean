import TableStep
namespace RectangleAudit.Double
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
theorem cycle15_2 : passLayer 15 12254 last15_2 last15_3 = true := by decide +kernel
#print axioms cycle15_2
end RectangleAudit.Double
