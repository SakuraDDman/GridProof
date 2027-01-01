import TableStep
namespace RectangleAudit.Double
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
theorem cycle17_1 : passLayer 17 12854 last17_1 last17_2 = true := by decide +kernel
#print axioms cycle17_1
end RectangleAudit.Double
