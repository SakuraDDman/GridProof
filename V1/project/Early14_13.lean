import BeginParts14
namespace RectangleAudit.Double
noncomputable section
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
set_option Elab.async false
private theorem combine13 (c : Catalog)
    (a : passLayer 14 11540 (leftC c) stage14_14 = true)
    (b : passLayer 14 11540 (rightC c) stage14_14 = true)
    (e : passLayer 14 11540 (singletonC c) stage14_14 = true) :
    passLayer 14 11540 c stage14_14 = true := by
  unfold passLayer at *
  cases c with
  | nil => rfl
  | node k v x y =>
    simp only [leftC] at a
    simp only [rightC] at b
    simp only [singletonC,Catalog.check,Bool.and_true] at e
    simp only [Catalog.check,e,a,b,Bool.and_true]
private theorem early14_13LL : passLayer 14 11540 (leftC (leftC stage14_13)) stage14_14 = true := by decide +kernel
private theorem early14_13LR : passLayer 14 11540 (rightC (leftC stage14_13)) stage14_14 = true := by decide +kernel
private theorem early14_13L : passLayer 14 11540 (leftC stage14_13) stage14_14 = true := combine13 (leftC stage14_13) early14_13LL early14_13LR (by decide +kernel)
private theorem early14_13RL : passLayer 14 11540 (leftC (rightC stage14_13)) stage14_14 = true := by decide +kernel
private theorem early14_13RR : passLayer 14 11540 (rightC (rightC stage14_13)) stage14_14 = true := by decide +kernel
private theorem early14_13R : passLayer 14 11540 (rightC stage14_13) stage14_14 = true := combine13 (rightC stage14_13) early14_13RL early14_13RR (by decide +kernel)
theorem early14_13 : passLayer 14 11540 stage14_13 stage14_14 = true := combine13 stage14_13 early14_13L early14_13R (by decide +kernel)
#print axioms early14_13
end
end RectangleAudit.Double
