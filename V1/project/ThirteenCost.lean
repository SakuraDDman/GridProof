import Band13Done
import ThirteenPath

namespace RectangleAudit.Thirteen
open RectangleAudit.Double (flag pay pay_succ familyBound eligible)
open StripGeneral.Rectangle Band Finset
noncomputable section
set_option maxHeartbeats 1800000
variable {m n : Nat} (lo : 13 ≤ m) (x : Board m n)
def cost (x : Nat → Int) :=
  1500*x 0+1500*x 1+1500*x 2+1481*x 3+1393*x 4+1181*x 5+750*x 6+319*x 7+107*x 8+19*x 9-4200
theorem exact_cost (f : Nat → Int) :
    cost f + cost (fun i => f (13-1-i)) = 300*(5*(∑ i ∈ range 13,f i)-2*(13:Int)-2) := by
  norm_num [cost,Finset.sum_range_succ]
  ring
def line (x : Board m n) (t i : Nat) : Int := value (raw x t) i
def book (s : State 9) := Weighted13.V s + Weighted13.D s
def credit (t : Nat) :=
  book (state lo x false t) + book (state lo x true t)
theorem side (hx : Legal x) (b : Bool) (t : Nat) (l : 1 ≤ t) (r : t ≤ n) :
    book (state lo x b t) + Stationary.fine (state lo x b t) (state lo x b (t+1)) ≤
    cost (fun i => line x t (rowAt m b i)) + book (state lo x b (t+1)) := by
  obtain ⟨h,v⟩ := move lo x hx b t l r
  have a := Weighted13.step _ _ h
  have eq : Weighted13.D (state lo x b t) + 19*(innerAt x b t:Int) =
      cost (fun i => line x t (rowAt m b i)) := by
    have d (i : Fin 9) : (value (raw x t) (rowAt m b i.val)) = ((state lo x b t).last i).val := by
      rw [← vec_value lo x b t _ i.isLt]
      simp only [value,dif_pos i.isLt]
      rfl
    change (∑ i : Fin 9, (Pack.Band13.w i.val:Int)*((state lo x b t).last i).val) - 4200 + _ = _
    simp_rw [← d]
    simp [cost,line,innerAt,Fin.sum_univ_succ,Pack.Band13.w]
    ring
  unfold book
  omega

theorem step (hi : m ≤ 13) (hx : Legal x) (t : Nat) (l : 1 ≤ t) (r : t ≤ n) :
    credit lo x t + flag (stretch lo x) t ≤
    300*(5*(∑ i ∈ range m, line x t i)-2*(m:Int)-2) + credit lo x (t+1) := by
  have e : cost (line x t) + cost (fun i => line x t (m-1-i)) =
      300*(5*(∑ i ∈ range m,line x t i)-2*(m:Int)-2) := by
    obtain rfl : m=13 := by omega
    exact exact_cost _
  have u := side lo x hx false t l r
  have v := side lo x hx true t l r
  have fee : flag (stretch lo x) t ≤ Stationary.fine (state lo x false t) (state lo x false (t+1)) +
      Stationary.fine (state lo x true t) (state lo x true (t+1)) := by
    unfold flag Stationary.fine state
    split_ifs <;> first | omega | (exfalso; rename_i a b c; apply a; intro k; cases k <;> assumption)
  simp only [rowAt,Bool.false_eq_true,if_false,if_true] at u v
  rw [show (fun i => line x t i) = line x t from rfl] at u
  unfold credit
  omega
#print axioms step
end
end RectangleAudit.Thirteen

