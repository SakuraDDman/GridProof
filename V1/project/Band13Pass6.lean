import Band13
import Band13Data6
import Band13Data7
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
namespace Pack.Band13
theorem pass6 : check 6 d6 d7 = true := by decide +kernel
#print axioms pass6
end Pack.Band13
