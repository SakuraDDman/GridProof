import CutCost
namespace RectangleAudit.Double
open Finset StripGeneral.Rectangle Band Overlap
noncomputable section
variable {m n : Nat}
def prior (s : State 9) (i : Fin 9) := cap s.last i - s.need i

theorem prior_exact (lo : 14 ≤ m) (x : Board m n) (b : Bool) (t : Nat) (i : Fin 9) :
    prior (state lo x b t) i =
      min (cap (lane lo x b t) i) (lane lo x b (t-1) i).val := by
  change cap (lane lo x b t) i - (cap (lane lo x b t) i - (lane lo x b (t-1) i).val) = _
  omega

theorem prior_cover (lo : 14 ≤ m) (x : Board m n) (hx : Legal x)
    (b : Bool) (t : Nat) (l : 1 ≤ t) (r : t ≤ n) (i : Fin 9) :
    2 ≤ prior (state lo x b t) i + (lane lo x b t i).val +
      (lane lo x b (t+1) i).val +
      (if i.val=0 then 0 else value (lane lo x b t) (i.val-1)) +
      value (lane lo x b t) (i.val+1) + (if i.val=8 then innerAt x b t else 0) := by
  have e := deficit lo x hx b t l r i
  change cap (lane lo x b t) i - (lane lo x b (t-1) i).val ≤ _ at e
  rw [prior_exact]
  unfold cap at *
  omega
#print axioms prior_cover
end
end RectangleAudit.Double
