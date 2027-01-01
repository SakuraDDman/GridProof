import MemoF17Spec
import MemoF17D8
import MemoF17D9
import ByChunks
set_option Elab.async false
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
namespace RectangleAudit.Fine.H17
open Pack
noncomputable def query8 (k : Nat) := (List.range 6).all fun d => (List.range 3).all fun c =>
  Pack.Fine.localOK P 8 d8 d9 k d c
theorem step8_0 : chunk query8 0 = true := by decide +kernel
theorem step8_1 : chunk query8 1 = true := by decide +kernel
theorem step8_2 : chunk query8 2 = true := by decide +kernel
theorem step8_3 : chunk query8 3 = true := by decide +kernel
theorem step8_4 : chunk query8 4 = true := by decide +kernel
theorem step8_5 : chunk query8 5 = true := by decide +kernel
theorem step8_6 : chunk query8 6 = true := by decide +kernel
theorem step8_7 : chunk query8 7 = true := by decide +kernel
theorem step8_8 : chunk query8 8 = true := by decide +kernel
theorem step8_9 : chunk query8 9 = true := by decide +kernel
theorem step8_10 : chunk query8 10 = true := by decide +kernel
theorem step8_11 : chunk query8 11 = true := by decide +kernel
theorem step8_12 : chunk query8 12 = true := by decide +kernel
theorem step8_13 : chunk query8 13 = true := by decide +kernel
theorem step8_14 : chunk query8 14 = true := by decide +kernel
theorem step8_15 : chunk query8 15 = true := by decide +kernel
theorem step8_16 : chunk query8 16 = true := by decide +kernel
theorem step8_17 : chunk query8 17 = true := by decide +kernel
theorem step8_18 : chunk query8 18 = true := by decide +kernel
theorem step8_19 : chunk query8 19 = true := by decide +kernel
theorem step8_20 : chunk query8 20 = true := by decide +kernel
theorem step8_21 : chunk query8 21 = true := by decide +kernel
theorem step8_22 : chunk query8 22 = true := by decide +kernel
theorem step8_23 : chunk query8 23 = true := by decide +kernel
theorem step8_24 : chunk query8 24 = true := by decide +kernel
theorem step8_25 : chunk query8 25 = true := by decide +kernel
theorem step8_26 : chunk query8 26 = true := by decide +kernel
theorem step8_27 : chunk query8 27 = true := by decide +kernel
theorem step8_28 : chunk query8 28 = true := by decide +kernel
theorem step8_29 : chunk query8 29 = true := by decide +kernel
theorem step8_30 : chunk query8 30 = true := by decide +kernel
theorem step8_31 : chunk query8 31 = true := by decide +kernel
theorem step8_32 : chunk query8 32 = true := by decide +kernel
theorem step8_33 : chunk query8 33 = true := by decide +kernel
theorem step8_34 : chunk query8 34 = true := by decide +kernel
theorem step8_35 : chunk query8 35 = true := by decide +kernel
theorem pass8 : Pack.Fine.check P 8 d8 d9 = true :=
  byChunks query8 step8_0 step8_1 step8_2 step8_3 step8_4 step8_5 step8_6 step8_7 step8_8 step8_9 step8_10 step8_11 step8_12 step8_13 step8_14 step8_15 step8_16 step8_17 step8_18 step8_19 step8_20 step8_21 step8_22 step8_23 step8_24 step8_25 step8_26 step8_27 step8_28 step8_29 step8_30 step8_31 step8_32 step8_33 step8_34 step8_35
#print axioms pass8
end RectangleAudit.Fine.H17
