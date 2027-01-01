import DoubleSum
import From18
namespace RectangleAudit.Double
open Entropy Finset StripGeneral.Rectangle Band Filter Topology
noncomputable section
variable {m n : Nat}
def degree (j : Nat) := 151000 + 1500*j

theorem few (lo : 14 ≤ m) (hi : m ≤ 17) (x : Board m n) (hx : Legal x)
    (j : Nat) (hw : wt x ≤ target m n+j) :
    pay (stretch lo x) 0 n ≤ degree j := by
  have b := total lo x hi hx
  have c : 5*wt x ≤ 2*m*n+2*m+2*n+5*j := by unfold target at hw; omega
  have d := Int.ofNat_le.mpr c
  push_cast at d
  have e : pay (stretch lo x) 0 n ≤ pay (stretch lo x) 0 (n+1) := by
    unfold pay
    rw [sum_range_succ]
    omega
  rw [pay_succ] at e
  have q : flag (stretch lo x) 0 ≤ 1 := by unfold flag; split <;> omega
  simp only [pay,Nat.add_comm 1] at e
  simp only [← Nat.cast_sum] at b
  unfold degree pay
  omega

theorem estimate (lo : 14 ≤ m) (hi : m ≤ 17) (hn : G m n ≤ target m n) (j : Nat) :
    (A m j n:ℝ) ≤ ceiling^2 * ways 0 n (degree j) := by
  classical
  let F := (feasible m n).filter (fun x => wt x = G m n + j)
  let x : Rect 0 n := fun _ => blank _
  have card : (F.image (stretch lo)).card = A m j n := card_image_of_injective _ (unique lo (by omega))
  rw [← card]
  refine le_trans (familyBound n n 0 (degree j) (by omega) _ x ?_)
    (mul_le_mul_of_nonneg_right (score_max x _) (ways_pos _ _ _).le)
  intro y hy
  obtain ⟨z,hz,rfl⟩ := mem_image.mp hy
  obtain ⟨a,b⟩ := mem_filter.mp hz
  refine ⟨?_,few lo hi z (mem_filter.mp a).2 j (by omega)⟩
  intro i h
  rw [show i=0 by omega]
  rfl

theorem polynomial (m j : Nat) (lo : 14 ≤ m) (hi : m ≤ 17)
    (hu : ∀ᶠ n : Nat in atTop, G m n ≤ target m n) :
    ∃ C : ℝ, 0 < C ∧ ∀ᶠ n : Nat in atTop,
      (A m j n:ℝ) ≤ C*(n:ℝ)^(degree j)*Growth.rho^n := by
  let k := degree j
  have p := price_nn 0
  have := ceiling_pos
  refine ⟨ceiling^2*(1+price 0)^k,by positivity,?_⟩
  filter_upwards [hu,eventually_ge_atTop 1] with n u hn
  apply (estimate lo hi u j).trans
  have z : 1 ≤ (n:ℝ) := by exact_mod_cast hn
  have f : 1+(n:ℝ)*price 0 ≤ (1+price 0)*n := by linarith
  have pos := rho_pos
  unfold ways
  calc
    _ ≤ ceiling^2 * (((1+price 0)*n)^k * Growth.rho^n) := by
      unfold k
      gcongr
    _ = _ := by unfold k; rw [mul_pow]; ring
#print axioms polynomial
end
end RectangleAudit.Double

