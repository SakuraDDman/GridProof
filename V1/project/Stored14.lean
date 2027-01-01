import StageData14
namespace RectangleAudit.Double
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
theorem stored14 : catalog14.all (fun w => stored 14 bottom14 (seedState w)) = true := by decide +kernel
#print axioms stored14
end RectangleAudit.Double
