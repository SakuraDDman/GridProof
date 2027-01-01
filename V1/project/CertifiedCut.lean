import StationaryCut
import ClosedDone
import OpenDone
import OrdinaryDone
import SeedLedger

namespace RectangleAudit.Transfer
open StripGeneral.Rectangle Band Stationary

theorem cut_on_actual_board {h w : Nat}
    (lo : 1 ≤ h) (hi : h ≤ 45) (hn : 470 ≤ 9+w+9)
    (x : Cut.B h w) (hx : Legal x) (hw : wt x < target (9+h+9) (9+w+9)) :
    ∃ l r, 6 ≤ l ∧ 6 ≤ r ∧ w=l+1+r ∧ Ledger.center (Ledger.cells x) h (9+l) = 0 ∧
      ∀ bot, (seq x bot (9+l+1),seq x bot (9+l+1+1)) ∈ CutData.selected :=
  Stationary.locate closed free x hx lo hi hn hw

theorem half_of_initial {h w : Nat} (start : Cut.Initial h H)
    (lo : 21 ≤ 9+h+9) (hi : 9+h+9 ≤ 63) (hn : 470 ≤ 9+w+9)
    (x : Cut.B h w) (hx : Legal x) (hw : wt x < target (9+h+9) (9+w+9)) :
    Nonempty (HalfCertificate (9+h+9) (9+w+9) (wt x)) :=
  Stationary.from_board closed free (Cut.checks lo hi ordinary start) lo hi hn x hx hw

theorem lower_of_initial (m n : Nat) (lo : 21 ≤ m) (hi : m ≤ 63) (hn : 470 ≤ n)
    (start : Cut.Initial (m-18) H) : target m n ≤ G m n :=
  Stationary.reduce m n lo hi hn closed free H ordinary start

#print axioms cut_on_actual_board
#print axioms half_of_initial
#print axioms lower_of_initial
end RectangleAudit.Transfer
