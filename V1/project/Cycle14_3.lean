import TableStep
namespace RectangleAudit.Double
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
theorem cycle14_3 : passLayer 14 11540 last14_3 last14_4 = true := by decide +kernel
#print axioms cycle14_3
end RectangleAudit.Double
