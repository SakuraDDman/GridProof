import Upper14
import FlatPair
namespace RectangleAudit
open Filter Topology
noncomputable section
set_option maxHeartbeats 2500000
theorem family14 {m n : Nat} (hm : 14 ≤ m) (hn : 15 ≤ n)
    (e : G m n = target m n) :
    (1/(4*Growth.rho^19))*Growth.rho^n ≤ (A m 0 n:ℝ) := by
  by_cases h : 15 ≤ m
  · exact family_lower h hn e
  obtain rfl : m=14 := by omega
  let k := (n-15)/5
  obtain ⟨x,s,t,p⟩ := Ribbon.flatStart n hn
  have z := Ribbon.flat_variants (k:=k) p (by unfold k; omega) e
  have g : ((Ribbon.words k false).card:ℝ)^2 ≤ (A 14 0 n:ℝ) := by exact_mod_cast z
  have d := (Ribbon.many k).1
  have b : Growth.rho^(5*k) ≤ 4*(A 14 0 n:ℝ) := by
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


theorem transfer14 (m : Nat) (hm : 14 ≤ m)
    (lower : ∀ᶠ n : Nat in atTop, target m n ≤ G m n) (j : Nat) :
    Tendsto (fun n : Nat => (A m j n:ℝ) ^ (1/(n:ℝ))) atTop (𝓝 Growth.rho) := by
  obtain ⟨k,C,u,v⟩ := countUpper14 m 0 hm
  obtain ⟨l,D,a,b⟩ := countUpper14 m j hm
  have p := Entropy.rho_pos
  apply Counting.root_transfer (by omega) j _ a _ b
  apply root_of_bounds m 0 (by positivity : 0 < 1/(4*Growth.rho^19)) u k
  filter_upwards [lower,v,eventually_ge_atTop 15] with n e g h
  exact ⟨by simpa using family14 hm h (le_antisymm (upper14 m n hm h) e),g⟩
#print axioms family14
#print axioms transfer14
end
end RectangleAudit
