import MemoF14Spec
import MemoF14D4
import MemoF14D5
import ByChunks
set_option Elab.async false
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
namespace RectangleAudit.Fine.H14
open Pack
noncomputable def query4 (k : Nat) := (List.range 6).all fun d => (List.range 3).all fun c =>
  Pack.Fine.localOK P 4 d4 d5 k d c
theorem step4_0 : chunk query4 0 = true := by decide +kernel
theorem step4_1 : chunk query4 1 = true := by decide +kernel
theorem step4_2 : chunk query4 2 = true := by decide +kernel
theorem step4_3 : chunk query4 3 = true := by decide +kernel
theorem step4_4 : chunk query4 4 = true := by decide +kernel
theorem step4_5 : chunk query4 5 = true := by decide +kernel
theorem step4_6 : chunk query4 6 = true := by decide +kernel
theorem step4_7 : chunk query4 7 = true := by decide +kernel
theorem step4_8 : chunk query4 8 = true := by decide +kernel
theorem step4_9 : chunk query4 9 = true := by decide +kernel
theorem step4_10 : chunk query4 10 = true := by decide +kernel
theorem step4_11 : chunk query4 11 = true := by decide +kernel
theorem step4_12 : chunk query4 12 = true := by decide +kernel
theorem step4_13 : chunk query4 13 = true := by decide +kernel
theorem step4_14 : chunk query4 14 = true := by decide +kernel
theorem step4_15 : chunk query4 15 = true := by decide +kernel
theorem step4_16 : chunk query4 16 = true := by decide +kernel
theorem step4_17 : chunk query4 17 = true := by decide +kernel
theorem step4_18 : chunk query4 18 = true := by decide +kernel
theorem step4_19 : chunk query4 19 = true := by decide +kernel
theorem step4_20 : chunk query4 20 = true := by decide +kernel
theorem step4_21 : chunk query4 21 = true := by decide +kernel
theorem step4_22 : chunk query4 22 = true := by decide +kernel
theorem step4_23 : chunk query4 23 = true := by decide +kernel
theorem step4_24 : chunk query4 24 = true := by decide +kernel
theorem step4_25 : chunk query4 25 = true := by decide +kernel
theorem step4_26 : chunk query4 26 = true := by decide +kernel
theorem step4_27 : chunk query4 27 = true := by decide +kernel
theorem step4_28 : chunk query4 28 = true := by decide +kernel
theorem step4_29 : chunk query4 29 = true := by decide +kernel
theorem step4_30 : chunk query4 30 = true := by decide +kernel
theorem step4_31 : chunk query4 31 = true := by decide +kernel
theorem step4_32 : chunk query4 32 = true := by decide +kernel
theorem step4_33 : chunk query4 33 = true := by decide +kernel
theorem step4_34 : chunk query4 34 = true := by decide +kernel
theorem step4_35 : chunk query4 35 = true := by decide +kernel
theorem pass4 : Pack.Fine.check P 4 d4 d5 = true :=
  byChunks query4 step4_0 step4_1 step4_2 step4_3 step4_4 step4_5 step4_6 step4_7 step4_8 step4_9 step4_10 step4_11 step4_12 step4_13 step4_14 step4_15 step4_16 step4_17 step4_18 step4_19 step4_20 step4_21 step4_22 step4_23 step4_24 step4_25 step4_26 step4_27 step4_28 step4_29 step4_30 step4_31 step4_32 step4_33 step4_34 step4_35
#print axioms pass4
end RectangleAudit.Fine.H14
