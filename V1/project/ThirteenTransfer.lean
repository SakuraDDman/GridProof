import ThirteenUpper
import ThirteenPair
namespace RectangleAudit
open Filter Topology
noncomputable section
set_option maxHeartbeats 2500000
theorem family13 {m n : Nat} (hm : m = 13) (hn : 15 ≤ n)
    (e : G m n = target m n) :
    (1/(4*Growth.rho^19))*Growth.rho^n ≤ (A m 0 n:ℝ) := by
  subst m
  let k := (n-15)/5
  obtain ⟨x,s,t,p⟩ := Ribbon.Short.flatStart n hn
  have z := Ribbon.Short.flat_variants (k:=k) p (by unfold k; omega) e
  have g : ((Ribbon.words k false).card:ℝ)^2 ≤ (A 13 0 n:ℝ) := by exact_mod_cast z
  have d := (Ribbon.many k).1
  have b : Growth.rho^(5*k) ≤ 4*(A 13 0 n:ℝ) := by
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


theorem upper13 (n : Nat) (hn : 15 ≤ n) : G 13 n ≤ target 13 n := by
  classical
  obtain ⟨x,s,t,p⟩ := Ribbon.Short.flatStart n hn
  have u : wt (Ribbon.fill p.ok) = target 13 n :=
    Int.ofNat_inj.mp ((Ribbon.weight p.ok).trans p.weight)
  rw [← u]
  exact Finset.inf'_le wt (show Ribbon.fill p.ok ∈ feasible 13 n from
    Finset.mem_filter.mpr ⟨Finset.mem_univ _,Ribbon.legal _⟩)
theorem transfer13 (m : Nat) (hm : m = 13)
    (lower : ∀ᶠ n : Nat in atTop, target m n ≤ G m n) (j : Nat) :
    Tendsto (fun n : Nat => (A m j n:ℝ) ^ (1/(n:ℝ))) atTop (𝓝 Growth.rho) := by
  subst m
  have hu : ∀ᶠ n : Nat in atTop, G 13 n ≤ target 13 n :=
    (eventually_ge_atTop 15).mono (upper13 · ·)
  obtain ⟨C,u,v⟩ := Thirteen.polynomial 13 0 le_rfl le_rfl hu
  obtain ⟨D,a,b⟩ := Thirteen.polynomial 13 j le_rfl le_rfl hu
  have p := Entropy.rho_pos
  apply Counting.root_transfer (by omega) j _ a _ b
  apply root_of_bounds 13 0 (by positivity : 0 < 1/(4*Growth.rho^19)) u (Thirteen.degree 0)
  filter_upwards [lower,v,eventually_ge_atTop 15] with n e g h
  exact ⟨by simpa using family13 rfl h (le_antisymm (upper13 n h) e),g⟩
#print axioms family13
#print axioms transfer13
end
end RectangleAudit

