import RealInitial
import FrameBook
namespace RectangleAudit.Transfer
open StripGeneral.Rectangle Band Stationary Sparse Diag

theorem from_sweep (w : Witness) (all : AllChoices w) {h : Nat}
    (lo : 3 ≤ h) (hi : h ≤ 45) : Cut.Initial h H :=
  Sparse.initial w all verified prices checkedRoots book lo hi

theorem rectangle_from_sweep (w : Witness) (all : AllChoices w) (m n : Nat)
    (lo : 21 ≤ m) (hi : m ≤ 63) (hn : 470 ≤ n) : target m n ≤ G m n :=
  lower_of_initial m n lo hi hn (from_sweep w all (by omega) (by omega))

#print axioms from_sweep
#print axioms rectangle_from_sweep
end RectangleAudit.Transfer
