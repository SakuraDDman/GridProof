import Pinch
import SeamSum
namespace RectangleAudit.Facing
open StripGeneral.Rectangle Cut Pack Diag
noncomputable section

theorem unchanged (b : Panel) :
    Corner.total (pinch b) = Corner.total b ∧ Corner.lastSeed (pinch b) = Corner.lastSeed b := by
  constructor
  · apply Finset.sum_congr rfl
    intro p hp
    have := Finset.mem_range.mp (Finset.mem_product.mp hp).2
    unfold Corner.pay
    rw [kept _ _ _ (by omega)]
  · have v (i : Nat) : Corner.vertical (pinch b) i = Corner.vertical b i := by
      funext j
      apply Fin.ext
      exact kept b i (j.val+1) j.isLt
    rw [Corner.lastSeed,Corner.lastSeed,v,v]

theorem lower (f : Front 0) (hf : viable f) (bot : Bool) :
    (price Angle.d9 (digit (oriented f bot)) : Int) ≤ leftCorner f bot + 4407 := by
  let w := witness
  have t := corner _ _ (legal _ (oriented_legal f hf bot)) (by decide) (by decide)
    w.M w.plan (face _)
  unfold P at t
  rw [w.middle,w.finish,(unchanged _).1,(unchanged _).2] at t
  rw [leftCorner,cornerCost,seedPrice_eq,Transfer.actual]
  unfold Transfer.H Transfer.potential
  change _ ≤ Corner.total (oriented f bot) +
    (17*Band.D (Corner.lastSeed (oriented f bot)) +
    ((price Pack.Ord.d9 (Transfer.enc (Corner.lastSeed (oriented f bot))) : Int)-1024)) -3060 +4407
  omega

theorem faces (f : Front 0) (i : Nat) (hi : i < 9) :
    Seam.ok (digit (oriented f false) i) (digit (oriented f true) i) = true := by
  obtain ⟨_,u,v⟩ := info (oriented f false) i hi
  obtain ⟨_,r,s⟩ := info (oriented f true) i hi
  rw [Seam.ok,u,v,r,s,tenth _ _ (by omega),tenth _ _ (by omega)]
  simp only [oriented_cell,turn,if_true,Bool.false_eq_true,if_false]
  apply decide_eq_true
  constructor <;> first | rfl | trivial

theorem initial18 (joint : ∀ x y : Digits, Valid x → Valid y →
    (∀ i, i<9 → Seam.ok (x i) (y i) = true) →
    8772 ≤ price Angle.d9 x + price Angle.d9 y)
    (f : Front 0) (hf : viable f) : -43 < seedCost (Label.adjusted Transfer.H) f := by
  have a := lower f hf false
  have b := lower f hf true
  have c := joint _ _ (face _).valid (face _).valid (faces f)
  rw [seedCost_split]
  simp only [verticalCost,Finset.range_zero,Finset.sum_empty]
  unfold leftCorner at a b
  omega
#print axioms initial18
end
end RectangleAudit.Facing

