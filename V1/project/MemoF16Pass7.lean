import MemoF16Spec
import MemoF16D7
import MemoF16D8
import ByChunks
set_option Elab.async false
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
namespace RectangleAudit.Fine.H16
open Pack
noncomputable def query7 (k : Nat) := (List.range 6).all fun d => (List.range 3).all fun c =>
  Pack.Fine.localOK P 7 d7 d8 k d c
theorem step7_0 : chunk query7 0 = true := by decide +kernel
theorem step7_1 : chunk query7 1 = true := by decide +kernel
theorem step7_2 : chunk query7 2 = true := by decide +kernel
theorem step7_3 : chunk query7 3 = true := by decide +kernel
theorem step7_4 : chunk query7 4 = true := by decide +kernel
theorem step7_5 : chunk query7 5 = true := by decide +kernel
theorem step7_6 : chunk query7 6 = true := by decide +kernel
theorem step7_7 : chunk query7 7 = true := by decide +kernel
theorem step7_8 : chunk query7 8 = true := by decide +kernel
theorem step7_9 : chunk query7 9 = true := by decide +kernel
theorem step7_10 : chunk query7 10 = true := by decide +kernel
theorem step7_11 : chunk query7 11 = true := by decide +kernel
theorem step7_12 : chunk query7 12 = true := by decide +kernel
theorem step7_13 : chunk query7 13 = true := by decide +kernel
theorem step7_14 : chunk query7 14 = true := by decide +kernel
theorem step7_15 : chunk query7 15 = true := by decide +kernel
theorem step7_16 : chunk query7 16 = true := by decide +kernel
theorem step7_17 : chunk query7 17 = true := by decide +kernel
theorem step7_18 : chunk query7 18 = true := by decide +kernel
theorem step7_19 : chunk query7 19 = true := by decide +kernel
theorem step7_20 : chunk query7 20 = true := by decide +kernel
theorem step7_21 : chunk query7 21 = true := by decide +kernel
theorem step7_22 : chunk query7 22 = true := by decide +kernel
theorem step7_23 : chunk query7 23 = true := by decide +kernel
theorem step7_24 : chunk query7 24 = true := by decide +kernel
theorem step7_25 : chunk query7 25 = true := by decide +kernel
theorem step7_26 : chunk query7 26 = true := by decide +kernel
theorem step7_27 : chunk query7 27 = true := by decide +kernel
theorem step7_28 : chunk query7 28 = true := by decide +kernel
theorem step7_29 : chunk query7 29 = true := by decide +kernel
theorem step7_30 : chunk query7 30 = true := by decide +kernel
theorem step7_31 : chunk query7 31 = true := by decide +kernel
theorem step7_32 : chunk query7 32 = true := by decide +kernel
theorem step7_33 : chunk query7 33 = true := by decide +kernel
theorem step7_34 : chunk query7 34 = true := by decide +kernel
theorem step7_35 : chunk query7 35 = true := by decide +kernel
theorem pass7 : Pack.Fine.check P 7 d7 d8 = true :=
  byChunks query7 step7_0 step7_1 step7_2 step7_3 step7_4 step7_5 step7_6 step7_7 step7_8 step7_9 step7_10 step7_11 step7_12 step7_13 step7_14 step7_15 step7_16 step7_17 step7_18 step7_19 step7_20 step7_21 step7_22 step7_23 step7_24 step7_25 step7_26 step7_27 step7_28 step7_29 step7_30 step7_31 step7_32 step7_33 step7_34 step7_35
#print axioms pass7
end RectangleAudit.Fine.H16
