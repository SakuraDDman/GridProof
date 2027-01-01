import CountUpper
namespace RectangleAudit.Entropy
open Filter
noncomputable section
theorem ceiling_pos : 0 < ceiling := (wp _).trans_le (high (StripGeneral.Rectangle.blank 9)
  (StripGeneral.Rectangle.blank 9))

theorem polynomial (m j : Nat) (hm : 18 ≤ m) :
    ∃ C : ℝ, 0 < C ∧ ∀ n : Nat, 18 ≤ n →
      (A m j n:ℝ) ≤ C*(n:ℝ)^(degree (m-18) j)*Growth.rho^n := by
  let k := degree (m-18) j
  have p := price_nn (m-18)
  have := ceiling_pos
  refine ⟨ceiling^2*(1+price (m-18))^k,by positivity,?_⟩
  intro n hn
  have u := bound_A (m-18) (n-18) j
  rw [show 9+(m-18)+9=m by omega,show 9+(n-18)+9=n by omega] at u
  apply u.trans
  have z : 1 ≤ (n:ℝ) := by exact_mod_cast (show 1 ≤ n by omega)
  have f : 1+(n:ℝ)*price (m-18) ≤ (1+price (m-18))*n := by linarith
  have pos := rho_pos
  unfold ways
  calc
    _ ≤ ceiling^2 * (((1+price (m-18))*n)^k * Growth.rho^n) := by
      unfold k
      gcongr
    _ = _ := by unfold k; rw [mul_pow]; ring

theorem eventual (m j : Nat) (hm : 18 ≤ m) :
    ∃ C : ℝ, 0 < C ∧ ∀ᶠ n : Nat in atTop,
      (A m j n:ℝ) ≤ C*(n:ℝ)^(degree (m-18) j)*Growth.rho^n := by
  obtain ⟨C,p,b⟩ := polynomial m j hm
  exact ⟨C,p,(eventually_ge_atTop 18).mono b⟩
#print axioms polynomial
#print axioms eventual
end
end RectangleAudit.Entropy
