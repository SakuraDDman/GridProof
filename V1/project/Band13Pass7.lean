import Band13
import Band13Data7
import Band13Data8
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
namespace Pack.Band13
theorem pass7 : check 7 d7 d8 = true := by decide +kernel
#print axioms pass7
end Pack.Band13
