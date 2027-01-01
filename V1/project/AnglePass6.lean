import Diagonal
import ByChunks
import DataAngle6
import DataAngle7
namespace Pack.Angle.Stage6
set_option maxHeartbeats 200000000
set_option maxRecDepth 30000
theorem c0 : chunk (verify 0 6 d6 d7) 0 = true := by decide +kernel
theorem c1 : chunk (verify 0 6 d6 d7) 1 = true := by decide +kernel
theorem c2 : chunk (verify 0 6 d6 d7) 2 = true := by decide +kernel
theorem c3 : chunk (verify 0 6 d6 d7) 3 = true := by decide +kernel
theorem c4 : chunk (verify 0 6 d6 d7) 4 = true := by decide +kernel
theorem c5 : chunk (verify 0 6 d6 d7) 5 = true := by decide +kernel
theorem c6 : chunk (verify 0 6 d6 d7) 6 = true := by decide +kernel
theorem c7 : chunk (verify 0 6 d6 d7) 7 = true := by decide +kernel
theorem c8 : chunk (verify 0 6 d6 d7) 8 = true := by decide +kernel
theorem c9 : chunk (verify 0 6 d6 d7) 9 = true := by decide +kernel
theorem c10 : chunk (verify 0 6 d6 d7) 10 = true := by decide +kernel
theorem c11 : chunk (verify 0 6 d6 d7) 11 = true := by decide +kernel
theorem c12 : chunk (verify 0 6 d6 d7) 12 = true := by decide +kernel
theorem c13 : chunk (verify 0 6 d6 d7) 13 = true := by decide +kernel
theorem c14 : chunk (verify 0 6 d6 d7) 14 = true := by decide +kernel
theorem c15 : chunk (verify 0 6 d6 d7) 15 = true := by decide +kernel
theorem c16 : chunk (verify 0 6 d6 d7) 16 = true := by decide +kernel
theorem c17 : chunk (verify 0 6 d6 d7) 17 = true := by decide +kernel
theorem c18 : chunk (verify 0 6 d6 d7) 18 = true := by decide +kernel
theorem c19 : chunk (verify 0 6 d6 d7) 19 = true := by decide +kernel
theorem c20 : chunk (verify 0 6 d6 d7) 20 = true := by decide +kernel
theorem c21 : chunk (verify 0 6 d6 d7) 21 = true := by decide +kernel
theorem c22 : chunk (verify 0 6 d6 d7) 22 = true := by decide +kernel
theorem c23 : chunk (verify 0 6 d6 d7) 23 = true := by decide +kernel
theorem c24 : chunk (verify 0 6 d6 d7) 24 = true := by decide +kernel
theorem c25 : chunk (verify 0 6 d6 d7) 25 = true := by decide +kernel
theorem c26 : chunk (verify 0 6 d6 d7) 26 = true := by decide +kernel
theorem c27 : chunk (verify 0 6 d6 d7) 27 = true := by decide +kernel
theorem c28 : chunk (verify 0 6 d6 d7) 28 = true := by decide +kernel
theorem c29 : chunk (verify 0 6 d6 d7) 29 = true := by decide +kernel
theorem c30 : chunk (verify 0 6 d6 d7) 30 = true := by decide +kernel
theorem c31 : chunk (verify 0 6 d6 d7) 31 = true := by decide +kernel
theorem c32 : chunk (verify 0 6 d6 d7) 32 = true := by decide +kernel
theorem c33 : chunk (verify 0 6 d6 d7) 33 = true := by decide +kernel
theorem c34 : chunk (verify 0 6 d6 d7) 34 = true := by decide +kernel
theorem c35 : chunk (verify 0 6 d6 d7) 35 = true := by decide +kernel
theorem valid : (List.range 1296).all (verify 0 6 d6 d7) = true := byChunks _ c0 c1 c2 c3 c4 c5 c6 c7 c8 c9 c10 c11 c12 c13 c14 c15 c16 c17 c18 c19 c20 c21 c22 c23 c24 c25 c26 c27 c28 c29 c30 c31 c32 c33 c34 c35
#print axioms valid
end Pack.Angle.Stage6
