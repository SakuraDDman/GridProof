import Band13
import Band13Data1
import Band13Data2
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
namespace Pack.Band13
theorem pass1 : check 1 d1 d2 = true := by decide +kernel
#print axioms pass1
end Pack.Band13
