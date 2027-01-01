import BeginParts14
namespace RectangleAudit.Double
noncomputable section
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
set_option Elab.async false
private theorem combine12 (c : Catalog)
    (a : passLayer 14 11540 (leftC c) stage14_13 = true)
    (b : passLayer 14 11540 (rightC c) stage14_13 = true)
    (e : passLayer 14 11540 (singletonC c) stage14_13 = true) :
    passLayer 14 11540 c stage14_13 = true := by
  unfold passLayer at *
  cases c with
  | nil => rfl
  | node k v x y =>
    simp only [leftC] at a
    simp only [rightC] at b
    simp only [singletonC,Catalog.check,Bool.and_true] at e
    simp only [Catalog.check,e,a,b,Bool.and_true]
private theorem early14_12LL : passLayer 14 11540 (leftC (leftC stage14_12)) stage14_13 = true := by decide +kernel
private theorem early14_12LR : passLayer 14 11540 (rightC (leftC stage14_12)) stage14_13 = true := by decide +kernel
private theorem early14_12L : passLayer 14 11540 (leftC stage14_12) stage14_13 = true := combine12 (leftC stage14_12) early14_12LL early14_12LR (by decide +kernel)
private theorem early14_12RL : passLayer 14 11540 (leftC (rightC stage14_12)) stage14_13 = true := by decide +kernel
private theorem early14_12RR : passLayer 14 11540 (rightC (rightC stage14_12)) stage14_13 = true := by decide +kernel
private theorem early14_12R : passLayer 14 11540 (rightC stage14_12) stage14_13 = true := combine12 (rightC stage14_12) early14_12RL early14_12RR (by decide +kernel)
theorem early14_12 : passLayer 14 11540 stage14_12 stage14_13 = true := combine12 stage14_12 early14_12L early14_12R (by decide +kernel)
#print axioms early14_12
end
end RectangleAudit.Double
