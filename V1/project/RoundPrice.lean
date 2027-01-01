import CutCost
namespace RectangleAudit.Double
open Finset
noncomputable section
variable {m n : Nat}
def rounded (m r : Nat) (v : Int) :=
  let shift := 300*(2*(m:Int)+2)*(r%5:Nat)
  1500*((v+shift+1499)/1500)-shift

theorem price_form (x : Board m n) (r : Nat) :
    ∃ k : Int, frontCost x r = 1500*k - 300*(2*(m:Int)+2)*r := by
  refine ⟨∑ j ∈ range r, ∑ i ∈ range m, line x (j+1) i,?_⟩
  unfold frontCost charge
  rw [← mul_sum,sum_sub_distrib,sum_sub_distrib,← mul_sum]
  simp only [sum_const,card_range,nsmul_eq_mul]
  ring

theorem round_sound (x : Board m n) (r : Nat) (v : Int) (h : v ≤ frontCost x r) :
    rounded m r v ≤ frontCost x r := by
  obtain ⟨k,e⟩ := price_form x r
  have z : (r:Int) = ((r%5:Nat):Int) + 5*((r/5:Nat):Int) := by omega
  have u : frontCost x r + 300*(2*(m:Int)+2)*((r%5:Nat):Int) =
      1500*(k-(2*(m:Int)+2)*((r/5:Nat):Int)) := by
    rw [e]
    linear_combination -300*(2*(m:Int)+2)*z
  unfold rounded
  dsimp only
  omega
#print axioms round_sound
end
end RectangleAudit.Double
