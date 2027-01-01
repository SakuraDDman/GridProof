import MemoFinePiece
import MemoF14Spec
import MemoF14D9
set_option Elab.async false
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
namespace RectangleAudit.Fine.H14
open StripGeneral.Rectangle Band Pack Transfer Double
noncomputable section

def exitRow (k : Nat) := indices.all fun r => (List.range 6).all fun d =>
    decide (Wide.value (word d9 k) (r+1296*d) ≤ P.off+P.inner*need d)
theorem lastCheck0 : ((indices.drop 0).take 9).all exitRow = true := by decide +kernel
theorem lastCheck1 : ((indices.drop 9).take 9).all exitRow = true := by decide +kernel
theorem lastCheck2 : ((indices.drop 18).take 9).all exitRow = true := by decide +kernel
theorem lastCheck3 : ((indices.drop 27).take 9).all exitRow = true := by decide +kernel
theorem lastCheck4 : ((indices.drop 36).take 9).all exitRow = true := by decide +kernel
theorem lastCheck5 : ((indices.drop 45).take 9).all exitRow = true := by decide +kernel
theorem lastCheck6 : ((indices.drop 54).take 9).all exitRow = true := by decide +kernel
theorem lastCheck7 : ((indices.drop 63).take 9).all exitRow = true := by decide +kernel
theorem lastCheck8 : ((indices.drop 72).take 9).all exitRow = true := by decide +kernel
theorem lastCheckAll : indices.all exitRow = true := by
  apply piece lastCheck0
  apply piece lastCheck1
  apply piece lastCheck2
  apply piece lastCheck3
  apply piece lastCheck4
  apply piece lastCheck5
  apply piece lastCheck6
  apply piece lastCheck7
  apply piece lastCheck8
  rfl

theorem boundary : finalOK P d9 = true := lastCheckAll
#print axioms boundary
end
end RectangleAudit.Fine.H14
