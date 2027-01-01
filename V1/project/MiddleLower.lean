import SweepReduction
import AngleCertificate
import AngleQueries

namespace RectangleAudit.Transfer
open StripGeneral.Rectangle Band Stationary Diag
theorem start_complete {h : Nat} (lo : 3 ≤ h) (hi : h ≤ 45) : Cut.Initial h H :=
  from_sweep witness all_valid lo hi

theorem half_actual {h w : Nat}
    (lo : 21 ≤ 9+h+9) (hi : 9+h+9 ≤ 63) (hn : 470 ≤ 9+w+9)
    (x : Cut.B h w) (hx : Legal x) (hw : wt x < target (9+h+9) (9+w+9)) :
    Nonempty (HalfCertificate (9+h+9) (9+w+9) (wt x)) :=
  half_of_initial (start_complete (by omega) (by omega)) lo hi hn x hx hw

theorem middle_lower (m n : Nat) (lo : 21 ≤ m) (hi : m ≤ 63) (hn : 470 ≤ n) :
    target m n ≤ G m n :=
  rectangle_from_sweep witness all_valid m n lo hi hn

#print axioms start_complete
#print axioms half_actual
#print axioms middle_lower
end RectangleAudit.Transfer
