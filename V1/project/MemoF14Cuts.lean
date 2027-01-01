import MemoFinePiece
import MemoF14Spec
import JoinedAll
set_option Elab.async false
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
namespace RectangleAudit.Fine.H14
open StripGeneral.Rectangle Band Pack Transfer Double
noncomputable section

def rowOK (e : Duo) := edges.all fun f => joinCheck 14 (ending 14) (e.1,f.1) (e.2,f.2)
theorem cutCheck0 : ((edges.drop 0).take 6).all rowOK = true := by decide +kernel
theorem cutCheck1 : ((edges.drop 6).take 6).all rowOK = true := by decide +kernel
theorem cutCheck2 : ((edges.drop 12).take 6).all rowOK = true := by decide +kernel
theorem cutCheck3 : ((edges.drop 18).take 6).all rowOK = true := by decide +kernel
theorem cutCheck4 : ((edges.drop 24).take 6).all rowOK = true := by decide +kernel
theorem cutCheck5 : ((edges.drop 30).take 6).all rowOK = true := by decide +kernel
theorem cutCheck6 : ((edges.drop 36).take 6).all rowOK = true := by decide +kernel
theorem cutCheck7 : ((edges.drop 42).take 6).all rowOK = true := by decide +kernel
theorem cutCheck8 : ((edges.drop 48).take 6).all rowOK = true := by decide +kernel
theorem cutCheck9 : ((edges.drop 54).take 6).all rowOK = true := by decide +kernel
theorem cutCheck10 : ((edges.drop 60).take 6).all rowOK = true := by decide +kernel
theorem cutCheck11 : ((edges.drop 66).take 6).all rowOK = true := by decide +kernel
theorem cutCheck12 : ((edges.drop 72).take 6).all rowOK = true := by decide +kernel
theorem cutCheck13 : ((edges.drop 78).take 6).all rowOK = true := by decide +kernel
theorem cutCheck14 : ((edges.drop 84).take 6).all rowOK = true := by decide +kernel
theorem cutCheck15 : ((edges.drop 90).take 6).all rowOK = true := by decide +kernel
theorem cutCheck16 : ((edges.drop 96).take 6).all rowOK = true := by decide +kernel
theorem cutCheck17 : ((edges.drop 102).take 6).all rowOK = true := by decide +kernel
theorem cutCheck18 : ((edges.drop 108).take 6).all rowOK = true := by decide +kernel
theorem cutCheck19 : ((edges.drop 114).take 6).all rowOK = true := by decide +kernel
theorem cutCheck20 : ((edges.drop 120).take 6).all rowOK = true := by decide +kernel
theorem cutCheck21 : ((edges.drop 126).take 6).all rowOK = true := by decide +kernel
theorem cutCheck22 : ((edges.drop 132).take 6).all rowOK = true := by decide +kernel
theorem cutCheckAll : edges.all rowOK = true := by
  apply piece cutCheck0
  apply piece cutCheck1
  apply piece cutCheck2
  apply piece cutCheck3
  apply piece cutCheck4
  apply piece cutCheck5
  apply piece cutCheck6
  apply piece cutCheck7
  apply piece cutCheck8
  apply piece cutCheck9
  apply piece cutCheck10
  apply piece cutCheck11
  apply piece cutCheck12
  apply piece cutCheck13
  apply piece cutCheck14
  apply piece cutCheck15
  apply piece cutCheck16
  apply piece cutCheck17
  apply piece cutCheck18
  apply piece cutCheck19
  apply piece cutCheck20
  apply piece cutCheck21
  apply piece cutCheck22
  rfl

theorem stitched : checkCuts edges 14 (ending 14) = true := cutCheckAll
#print axioms stitched
end
end RectangleAudit.Fine.H14
