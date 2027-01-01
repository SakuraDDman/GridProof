import Joined14
import Joined15
import Joined16
import Joined17
namespace RectangleAudit.Double
open Filter Topology
noncomputable section
def ending (m : Nat) : EndPrices :=
  match m with
  | 14 => end14
  | 15 => end15
  | 16 => end16
  | _ => end17
theorem joined_all {m : Nat} (lo : 14 ≤ m) (hi : m ≤ 17) : allJoins m (ending m) = true := by
  rcases (show m=14 ∨ m=15 ∨ m=16 ∨ m=17 by omega) with rfl|rfl|rfl|rfl
  · exact joined14
  · exact joined15
  · exact joined16
  · exact joined17
theorem after_prefix {m : Nat} (lo : 14 ≤ m) (hi : m ≤ 17) (P : PrefixTable m)
    (agrees : ∀ i p, i<5 → ending m i p = P.lookup (30+i) p) (j : Nat) :
    Tendsto (fun n : Nat => (A m j n:ℝ) ^ (1/(n:ℝ))) atTop
      (𝓝 ((3+2*Real.sqrt 2 : ℝ) ^ (1/5 : ℝ))) :=
  root_table lo hi P (finish_ok P agrees (joined_all lo hi)) j
#print axioms joined_all
#print axioms after_prefix
end
end RectangleAudit.Double
