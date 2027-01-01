import TableStep
namespace RectangleAudit.Double
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
theorem cycle17_3 : passLayer 17 12854 last17_3 last17_4 = true := by decide +kernel
#print axioms cycle17_3
end RectangleAudit.Double
