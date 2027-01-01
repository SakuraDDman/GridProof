import PumpAll
import MiddleLower
namespace RectangleAudit
theorem exact_middle (m n : Nat) (lo : 21 ≤ m) (hi : m ≤ 63) (hn : 470 ≤ n) :
    G m n = (2*m*n+2*m+2*n)/5 - (if m%5=4 ∧ n%5=4 then 1 else 0) :=
  le_antisymm (Pump.upper m n (by omega) (by omega)) (Transfer.middle_lower m n lo hi hn)
#print axioms exact_middle
end RectangleAudit
