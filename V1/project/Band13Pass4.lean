import Band13
import Band13Data4
import Band13Data5
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
namespace Pack.Band13
theorem pass4 : check 4 d4 d5 = true := by decide +kernel
#print axioms pass4
end Pack.Band13
