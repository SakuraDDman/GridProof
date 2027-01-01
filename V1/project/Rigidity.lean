import Projection
namespace RectangleAudit.Rigidity
open Ledger
set_option maxHeartbeats 2500000
def Clean (x : Plane) (i j r : Nat) :=
  ∀ a b : Nat, (a-i)+(i-a)+(b-j)+(j-b) ≤ r → excess x a b = 0
def five (x : Plane) (i j : Nat) :=
  x i (j-2) + x i (j-1) + x i j + x i (j+1) + x i (j+2)

variable {x : Plane} {i j : Nat}
theorem bound (nn : ∀ a b, 0 ≤ x a b) (hi : 3 ≤ i) (hj : 3 ≤ j)
    (h : Clean x i j 2) : five x i j ≤ 2 := by
  have c0 := h (i-2) j (by omega)
  have c1 := h (i-1) (j-1) (by omega)
  have c2 := h (i-1) j (by omega)
  have c3 := h (i-1) (j+1) (by omega)
  have c4 := h i (j-2) (by omega)
  have c5 := h i (j-1) (by omega)
  have c6 := h i j (by omega)
  have c7 := h i (j+1) (by omega)
  have c8 := h i (j+2) (by omega)
  have c9 := h (i+1) (j-1) (by omega)
  have c10 := h (i+1) j (by omega)
  have c11 := h (i+1) (j+1) (by omega)
  have c12 := h (i+2) j (by omega)
  unfold excess at c0 c1 c2 c3 c4 c5 c6 c7 c8 c9 c10 c11 c12
  have n13 := nn i j
  have n14 := nn i (j+3)
  have n15 := nn i (j-3)
  have n16 := nn (i+3) j
  have n17 := nn (i-3) j
  unfold five
  simp only [
    show ((i-2)-1)=(i-3) by omega,
    show ((i-2)+1)=(i-1) by omega,
    show ((i-1)-1)=(i-2) by omega,
    show ((i-1)+1)=i by omega,
    show ((i+1)-1)=i by omega,
    show ((i+1)+1)=(i+2) by omega,
    show ((i+2)-1)=(i+1) by omega,
    show ((i+2)+1)=(i+3) by omega,
    show ((j-2)-1)=(j-3) by omega,
    show ((j-2)+1)=(j-1) by omega,
    show ((j-1)-1)=(j-2) by omega,
    show ((j-1)+1)=j by omega,
    show ((j+1)-1)=j by omega,
    show ((j+1)+1)=(j+2) by omega,
    show ((j+2)-1)=(j+1) by omega,
    show ((j+2)+1)=(j+3) by omega] at *
  omega

theorem exact_five (nn : ∀ a b, 0 ≤ x a b) (hi : 4 ≤ i) (hj : 4 ≤ j)
    (h : Clean x i j 3) : five x i j = 2 := by
  have b18 : five x i j ≤ 2 :=
    bound nn (by omega) (by omega) (by intro a b hab; apply h; omega)
  have b19 : five x i (j+1) ≤ 2 :=
    bound nn (by omega) (by omega) (by intro a b hab; apply h; omega)
  have b20 : five x i (j-1) ≤ 2 :=
    bound nn (by omega) (by omega) (by intro a b hab; apply h; omega)
  have b21 : five x (i+1) j ≤ 2 :=
    bound nn (by omega) (by omega) (by intro a b hab; apply h; omega)
  have b22 : five x (i-1) j ≤ 2 :=
    bound nn (by omega) (by omega) (by intro a b hab; apply h; omega)
  have c23 := h i (j-2) (by omega)
  have c24 := h i (j-1) (by omega)
  have c25 := h i j (by omega)
  have c26 := h i (j+1) (by omega)
  have c27 := h i (j+2) (by omega)
  unfold excess at c23 c24 c25 c26 c27
  unfold five at *
  simp only [
    show j+1-2=j-1 by omega,
    show j-1-2=j-3 by omega,
    show j-1+2=j+1 by omega,
    show j+1+2=j+3 by omega,
    show ((j-2)-1)=(j-3) by omega,
    show ((j-2)+1)=(j-1) by omega,
    show ((j-1)-1)=(j-2) by omega,
    show ((j-1)+1)=j by omega,
    show ((j+1)-1)=j by omega,
    show ((j+1)+1)=(j+2) by omega,
    show ((j+2)-1)=(j+1) by omega,
    show ((j+2)+1)=(j+3) by omega] at *
  omega

theorem repeat_five (nn : ∀ a b, 0 ≤ x a b) (hi : 4 ≤ i) (hj : 4 ≤ j)
    (a : Clean x i j 3) (b : Clean x i (j+1) 3) : x i (j-2) = x i (j+3) := by
  have u := exact_five nn hi hj a
  have v := exact_five nn hi (by omega) b
  unfold five at *
  rw [show j+1-2=j-1 by omega,show j+1-1=j by omega,show j+1+1=j+2 by omega,show j+1+2=j+3 by omega] at v
  omega
theorem board_period {m n : Nat} (b : Board m n) (hi : 4 ≤ i) (hj : 4 ≤ j)
    (a : Clean (cells b) i j 3) (c : Clean (cells b) i (j+1) 3) :
    cells b i (j-2) = cells b i (j+3) :=
  repeat_five (fun u v => (digit b u v).1) hi hj a c
#print axioms board_period
#print axioms bound
#print axioms exact_five
#print axioms repeat_five
end RectangleAudit.Rigidity
