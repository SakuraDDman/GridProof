import WideDone
import DoublePath
import OverlapCost
namespace RectangleAudit.Double
open StripGeneral.Rectangle Band Overlap Finset
noncomputable section
set_option maxHeartbeats 1800000
variable {m n : Nat} (lo : 14 ≤ m) (x : Board m n)
def line (x : Board m n) (t i : Nat) : Int := value (raw x t) i
def book (s : State 9) := Weighted.V s + Weighted.D s
def credit (t : Nat) :=
  book (state lo x false t) + book (state lo x true t) +
    loss m (line x t) - loss m (line x (t-1))
theorem side (hx : Legal x) (b : Bool) (t : Nat) (l : 1 ≤ t) (r : t ≤ n) :
    book (state lo x b t) + Stationary.fine (state lo x b t) (state lo x b (t+1)) ≤
    cost (fun i => line x t (rowAt m b i)) + book (state lo x b (t+1)) := by
  obtain ⟨h,v⟩ := move lo x hx b t l r
  have a := Weighted.step _ _ h
  have eq : Weighted.D (state lo x b t) + 72*(innerAt x b t:Int) =
      cost (fun i => line x t (rowAt m b i)) := by
    have d (i : Fin 9) : (value (raw x t) (rowAt m b i.val)) = ((state lo x b t).last i).val := by
      rw [← vec_value lo x b t _ i.isLt]
      simp only [value,dif_pos i.isLt]
      rfl
    change (∑ i : Fin 9, (Pack.Wide.w i.val:Int)*((state lo x b t).last i).val) - 4476 + _ = _
    simp_rw [← d]
    simp [cost,line,innerAt,Fin.sum_univ_succ,Pack.Wide.w]
    ring
  unfold book
  omega

theorem step (hi : m ≤ 17) (hx : Legal x) (t : Nat) (l : 1 ≤ t) (r : t ≤ n) :
    credit lo x t + flag (stretch lo x) t ≤
    300*(5*(∑ i ∈ range m, line x t i)-2*(m:Int)-2) + credit lo x (t+1) := by
  have cr := raw_cross x hx t l r
  have e := combine m lo hi (line x (t-1)) (line x t) (line x (t+1)) (by
    intro i a b
    have z := cr ⟨i,by omega⟩
    simp only [if_neg (by omega : i≠0)] at z
    unfold line
    simp only [value,dif_pos (show i<m by omega)] at z ⊢
    omega)
  have u := side lo x hx false t l r
  have v := side lo x hx true t l r
  have fee : flag (stretch lo x) t ≤ Stationary.fine (state lo x false t) (state lo x false (t+1)) +
      Stationary.fine (state lo x true t) (state lo x true (t+1)) := by
    unfold flag Stationary.fine state
    split_ifs <;> first | omega | (exfalso; rename_i a b c; apply a; intro k; cases k <;> assumption)
  simp only [rowAt,Bool.false_eq_true,if_false,if_true] at u v
  rw [show (fun i => line x t i) = line x t from rfl] at u
  unfold credit
  rw [Nat.add_sub_cancel]
  omega
#print axioms step
end
end RectangleAudit.Double

