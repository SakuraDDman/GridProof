import PumpGrow
namespace RectangleAudit.Pump
open Ledger
variable {m n : Nat} {x : Plane}
instance (f : Nat → Int) : Decidable (seam f) := by unfold seam; infer_instance
instance (m n : Nat) (x : Plane) (i j : Nat) : Decidable (good m n x i j) := by
  unfold good; infer_instance

def check (m n : Nat) (x : Plane) :=
  decide (15 ≤ m ∧ 15 ≤ n) &&
    ((List.range m).all fun i => (List.range n).all fun j => decide (good m n x i j)) &&
    ((List.range m).all fun i => decide (seam (x i))) &&
    ((List.range n).all fun j => decide (seam (transpose x j))) &&
    decide (box x 0 0 m n = target m n ∧ box x 0 5 m 5 = 2*(m:Int)+2 ∧
      box x 5 0 5 n = 2*(n:Int)+2 ∧ box x 5 5 5 5 = 10)
theorem sound (u : check m n x = true) : Seed m n x := by
  simp only [check,Bool.and_eq_true,decide_eq_true_eq,List.all_eq_true,List.mem_range] at u
  obtain ⟨⟨⟨⟨⟨a,b⟩,c⟩,d⟩,e⟩,f,g,h,i⟩ := u
  exact ⟨a,b,fun r s hr hs => c r hr s hs,d,e,f,g,h,i⟩

def read (rows : List Nat) : Plane := fun i j => ((rows.getD i 0 / 3^j % 3 : Nat):Int)
#print axioms sound
end RectangleAudit.Pump
