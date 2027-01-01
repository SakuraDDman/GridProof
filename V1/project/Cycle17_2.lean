import TableStep
namespace RectangleAudit.Double
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
theorem cycle17_2 : passLayer 17 12854 last17_2 last17_3 = true := by decide +kernel
#print axioms cycle17_2
end RectangleAudit.Double
