import SeamSum
import SeamPass0
import SeamPass1
import SeamPass2
import SeamPass3
import SeamPass4
import SeamPass5
import SeamPass6
import SeamPass7
import SeamPass8
import SeamPass9
namespace Pack.Seam
noncomputable section
def series : Nat → Layer
  | 0 => d0
  | 1 => d1
  | 2 => d2
  | 3 => d3
  | 4 => d4
  | 5 => d5
  | 6 => d6
  | 7 => d7
  | 8 => d8
  | _ => Angle.d9
theorem joint (x y : Digits) (hx : Valid x) (hy : Valid y)
    (both : ∀ i, i<9 → ok (x i) (y i) = true) :
    8772 ≤ price Angle.d9 x + price Angle.d9 y := by
  refine sum_bound series Pass9.valid ?_ x y hx hy both
  intro i hi
  rcases nine hi with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact Pass0.valid
  · exact Pass1.valid
  · exact Pass2.valid
  · exact Pass3.valid
  · exact Pass4.valid
  · exact Pass5.valid
  · exact Pass6.valid
  · exact Pass7.valid
  · exact Pass8.valid
#print axioms joint
end
end Pack.Seam
