import MemoF17Spec
import MemoF17D0
import MemoF17D1
import ByChunks
set_option Elab.async false
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
namespace RectangleAudit.Fine.H17
open Pack
noncomputable def query0 (k : Nat) := (List.range 6).all fun d => (List.range 3).all fun c =>
  Pack.Fine.localOK P 0 d0 d1 k d c
theorem step0_0 : chunk query0 0 = true := by decide +kernel
theorem step0_1 : chunk query0 1 = true := by decide +kernel
theorem step0_2 : chunk query0 2 = true := by decide +kernel
theorem step0_3 : chunk query0 3 = true := by decide +kernel
theorem step0_4 : chunk query0 4 = true := by decide +kernel
theorem step0_5 : chunk query0 5 = true := by decide +kernel
theorem step0_6 : chunk query0 6 = true := by decide +kernel
theorem step0_7 : chunk query0 7 = true := by decide +kernel
theorem step0_8 : chunk query0 8 = true := by decide +kernel
theorem step0_9 : chunk query0 9 = true := by decide +kernel
theorem step0_10 : chunk query0 10 = true := by decide +kernel
theorem step0_11 : chunk query0 11 = true := by decide +kernel
theorem step0_12 : chunk query0 12 = true := by decide +kernel
theorem step0_13 : chunk query0 13 = true := by decide +kernel
theorem step0_14 : chunk query0 14 = true := by decide +kernel
theorem step0_15 : chunk query0 15 = true := by decide +kernel
theorem step0_16 : chunk query0 16 = true := by decide +kernel
theorem step0_17 : chunk query0 17 = true := by decide +kernel
theorem step0_18 : chunk query0 18 = true := by decide +kernel
theorem step0_19 : chunk query0 19 = true := by decide +kernel
theorem step0_20 : chunk query0 20 = true := by decide +kernel
theorem step0_21 : chunk query0 21 = true := by decide +kernel
theorem step0_22 : chunk query0 22 = true := by decide +kernel
theorem step0_23 : chunk query0 23 = true := by decide +kernel
theorem step0_24 : chunk query0 24 = true := by decide +kernel
theorem step0_25 : chunk query0 25 = true := by decide +kernel
theorem step0_26 : chunk query0 26 = true := by decide +kernel
theorem step0_27 : chunk query0 27 = true := by decide +kernel
theorem step0_28 : chunk query0 28 = true := by decide +kernel
theorem step0_29 : chunk query0 29 = true := by decide +kernel
theorem step0_30 : chunk query0 30 = true := by decide +kernel
theorem step0_31 : chunk query0 31 = true := by decide +kernel
theorem step0_32 : chunk query0 32 = true := by decide +kernel
theorem step0_33 : chunk query0 33 = true := by decide +kernel
theorem step0_34 : chunk query0 34 = true := by decide +kernel
theorem step0_35 : chunk query0 35 = true := by decide +kernel
theorem pass0 : Pack.Fine.check P 0 d0 d1 = true :=
  byChunks query0 step0_0 step0_1 step0_2 step0_3 step0_4 step0_5 step0_6 step0_7 step0_8 step0_9 step0_10 step0_11 step0_12 step0_13 step0_14 step0_15 step0_16 step0_17 step0_18 step0_19 step0_20 step0_21 step0_22 step0_23 step0_24 step0_25 step0_26 step0_27 step0_28 step0_29 step0_30 step0_31 step0_32 step0_33 step0_34 step0_35
#print axioms pass0
end RectangleAudit.Fine.H17
