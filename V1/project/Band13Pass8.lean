import Band13
import Band13Data8
import Band13Data9
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
namespace Pack.Band13
theorem pass8 : check 8 d8 d9 = true := by decide +kernel
#print axioms pass8
end Pack.Band13
