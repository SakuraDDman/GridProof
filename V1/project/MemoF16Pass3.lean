import MemoF16Spec
import MemoF16D3
import MemoF16D4
import ByChunks
set_option Elab.async false
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
namespace RectangleAudit.Fine.H16
open Pack
noncomputable def query3 (k : Nat) := (List.range 6).all fun d => (List.range 3).all fun c =>
  Pack.Fine.localOK P 3 d3 d4 k d c
theorem step3_0 : chunk query3 0 = true := by decide +kernel
theorem step3_1 : chunk query3 1 = true := by decide +kernel
theorem step3_2 : chunk query3 2 = true := by decide +kernel
theorem step3_3 : chunk query3 3 = true := by decide +kernel
theorem step3_4 : chunk query3 4 = true := by decide +kernel
theorem step3_5 : chunk query3 5 = true := by decide +kernel
theorem step3_6 : chunk query3 6 = true := by decide +kernel
theorem step3_7 : chunk query3 7 = true := by decide +kernel
theorem step3_8 : chunk query3 8 = true := by decide +kernel
theorem step3_9 : chunk query3 9 = true := by decide +kernel
theorem step3_10 : chunk query3 10 = true := by decide +kernel
theorem step3_11 : chunk query3 11 = true := by decide +kernel
theorem step3_12 : chunk query3 12 = true := by decide +kernel
theorem step3_13 : chunk query3 13 = true := by decide +kernel
theorem step3_14 : chunk query3 14 = true := by decide +kernel
theorem step3_15 : chunk query3 15 = true := by decide +kernel
theorem step3_16 : chunk query3 16 = true := by decide +kernel
theorem step3_17 : chunk query3 17 = true := by decide +kernel
theorem step3_18 : chunk query3 18 = true := by decide +kernel
theorem step3_19 : chunk query3 19 = true := by decide +kernel
theorem step3_20 : chunk query3 20 = true := by decide +kernel
theorem step3_21 : chunk query3 21 = true := by decide +kernel
theorem step3_22 : chunk query3 22 = true := by decide +kernel
theorem step3_23 : chunk query3 23 = true := by decide +kernel
theorem step3_24 : chunk query3 24 = true := by decide +kernel
theorem step3_25 : chunk query3 25 = true := by decide +kernel
theorem step3_26 : chunk query3 26 = true := by decide +kernel
theorem step3_27 : chunk query3 27 = true := by decide +kernel
theorem step3_28 : chunk query3 28 = true := by decide +kernel
theorem step3_29 : chunk query3 29 = true := by decide +kernel
theorem step3_30 : chunk query3 30 = true := by decide +kernel
theorem step3_31 : chunk query3 31 = true := by decide +kernel
theorem step3_32 : chunk query3 32 = true := by decide +kernel
theorem step3_33 : chunk query3 33 = true := by decide +kernel
theorem step3_34 : chunk query3 34 = true := by decide +kernel
theorem step3_35 : chunk query3 35 = true := by decide +kernel
theorem pass3 : Pack.Fine.check P 3 d3 d4 = true :=
  byChunks query3 step3_0 step3_1 step3_2 step3_3 step3_4 step3_5 step3_6 step3_7 step3_8 step3_9 step3_10 step3_11 step3_12 step3_13 step3_14 step3_15 step3_16 step3_17 step3_18 step3_19 step3_20 step3_21 step3_22 step3_23 step3_24 step3_25 step3_26 step3_27 step3_28 step3_29 step3_30 step3_31 step3_32 step3_33 step3_34 step3_35
#print axioms pass3
end RectangleAudit.Fine.H16
