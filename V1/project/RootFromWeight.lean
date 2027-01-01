import RibbonPair
import PolynomialUpper
namespace RectangleAudit
open Filter Topology
noncomputable section
set_option maxHeartbeats 2500000
theorem rho_ge : 1 ≤ Growth.rho := by
  unfold Growth.rho
  apply Real.one_le_rpow
  · have := Real.sqrt_nonneg 2; linarith
  norm_num

theorem rho_five (k : Nat) : Growth.rho^(5*k) = ((1+Real.sqrt 2)^k)^2 := by
  rw [← Spectral.sq,mul_pow,pow_mul,Spectral.fifth,pow_two]

theorem family_lower {m n : Nat} (hm : 15 ≤ m) (hn : 15 ≤ n)
    (e : G m n = target m n) :
    (1/(4*Growth.rho^19))*Growth.rho^n ≤ (A m 0 n:ℝ) := by
  let k := (n-15)/5
  obtain ⟨x,s,t,p⟩ := Ribbon.starting m n hm hn
  have z := Ribbon.variants (k:=k) p (by unfold k; omega) e
  have g : ((Ribbon.words k false).card:ℝ)^2 ≤ (A m 0 n:ℝ) := by exact_mod_cast z
  have d := (Ribbon.many k).1
  have b : Growth.rho^(5*k) ≤ 4*(A m 0 n:ℝ) := by
    rw [rho_five]
    have u := pow_le_pow_left₀ (by positivity : 0 ≤ (1+Real.sqrt 2)^k) d 2
    nlinarith
  have q := Entropy.rho_pos
  rw [div_mul_eq_mul_div,one_mul,div_le_iff₀ (by positivity)]
  calc
    _ ≤ Growth.rho^(5*k+19) := pow_le_pow_right₀ rho_ge (by unfold k; omega)
    _ ≤ _ := by
      rw [pow_add]
      exact (mul_le_mul_of_nonneg_right b (by positivity : 0 ≤ Growth.rho^19)).trans
        (le_of_eq (by ring))

theorem root_from_weight (m : Nat) (hm : 18 ≤ m)
    (weight : ∀ᶠ n : Nat in atTop, G m n = target m n) (j : Nat) :
    Tendsto (fun n : Nat => (A m j n:ℝ) ^ (1/(n:ℝ))) atTop (𝓝 Growth.rho) := by
  obtain ⟨C,u,v⟩ := Entropy.eventual m 0 hm
  obtain ⟨D,a,b⟩ := Entropy.eventual m j hm
  have p := Entropy.rho_pos
  apply Counting.root_transfer (by omega) j _ a _ b
  apply root_of_bounds m 0 (by positivity : 0 < 1/(4*Growth.rho^19)) u (Entropy.degree (m-18) 0)
  filter_upwards [weight,v,eventually_ge_atTop 15] with n e g h
  exact ⟨by simpa using family_lower (by omega : 15 ≤ m) h e,g⟩
#print axioms family_lower
#print axioms root_from_weight
end
end RectangleAudit
