import FlatSeed
import DoubleUpper
namespace RectangleAudit
open Filter Topology
theorem upper14 (m n : Nat) (hm : 14 ≤ m) (hn : 15 ≤ n) : G m n ≤ target m n := by
  classical
  by_cases h : 15 ≤ m
  · exact Pump.upper m n h hn
  obtain rfl : m = 14 := by omega
  obtain ⟨x,s,t,p⟩ := Ribbon.flatStart n hn
  have e : wt (Ribbon.fill p.ok) = target 14 n :=
    Int.ofNat_inj.mp ((Ribbon.weight p.ok).trans p.weight)
  rw [← e]
  exact Finset.inf'_le wt (show Ribbon.fill p.ok ∈ feasible 14 n from
    Finset.mem_filter.mpr ⟨Finset.mem_univ _,Ribbon.legal _⟩)

theorem countUpper14 (m j : Nat) (hm : 14 ≤ m) :
    ∃ k : Nat, ∃ C : ℝ, 0 < C ∧ ∀ᶠ n : Nat in atTop,
      (A m j n:ℝ) ≤ C*(n:ℝ)^k*Growth.rho^n := by
  by_cases h : 18 ≤ m
  · exact ⟨_,Entropy.eventual m j h⟩
  refine ⟨_,Double.polynomial m j hm (by omega) ?_⟩
  exact (eventually_ge_atTop 15).mono (upper14 m · hm ·)
#print axioms upper14
#print axioms countUpper14
end RectangleAudit
