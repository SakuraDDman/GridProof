import Rigidity
import Mathlib.Algebra.Ring.Fin
namespace RectangleAudit.Torus
open Finset
abbrev F := Fin 5
abbrev Pattern := F → F → Int
def Balanced (f : Pattern) := ∀ u v,
  f u v + f (u+1) (v+1) + f (u+4) (v+4) +
  f (u+2) (v+3) + f (u+3) (v+2) = 2
variable {f : Pattern}
set_option maxHeartbeats 4000000
theorem origin (h : Balanced f) :
    5*f 0 0 + 2 = (∑ u : F, f u 0) + ∑ v : F, f 0 v := by
  have h33 : f 3 3 + f 4 4 + f 2 2 + f 0 1 + f 1 0 = 2 := h 3 3
  have h21 : f 2 1 + f 3 2 + f 1 0 + f 4 4 + f 0 3 = 2 := h 2 1
  have h44 : f 4 4 + f 0 0 + f 3 3 + f 1 2 + f 2 1 = 2 := h 4 4
  have h12 : f 1 2 + f 2 3 + f 0 1 + f 3 0 + f 4 4 = 2 := h 1 2
  have h14 : f 1 4 + f 2 0 + f 0 3 + f 3 2 + f 4 1 = 2 := h 1 4
  have h32 : f 3 2 + f 4 3 + f 2 1 + f 0 0 + f 1 4 = 2 := h 3 2
  have h00 : f 0 0 + f 1 1 + f 4 4 + f 2 3 + f 3 2 = 2 := h 0 0
  have h23 : f 2 3 + f 3 4 + f 1 2 + f 4 1 + f 0 0 = 2 := h 2 3
  have h41 : f 4 1 + f 0 2 + f 3 0 + f 1 4 + f 2 3 = 2 := h 4 1
  have h43 : f 4 3 + f 0 4 + f 3 2 + f 1 1 + f 2 0 = 2 := h 4 3
  have h11 : f 1 1 + f 2 2 + f 0 0 + f 3 4 + f 4 3 = 2 := h 1 1
  have h34 : f 3 4 + f 4 0 + f 2 3 + f 0 2 + f 1 1 = 2 := h 3 4
  have h22 : f 2 2 + f 3 3 + f 1 1 + f 4 0 + f 0 4 = 2 := h 2 2
  have split (g : F → Int) : ∑ i, g i = g 0 + (g 1 + (g 2 + (g 3 + (g 4 + 0)))) := by
    simp only [F,Fin.sum_univ_succ,Finset.univ_eq_empty,Finset.sum_empty]
    rfl
  rw [split,split]
  omega

theorem recover (h : Balanced f) (u v : F) :
    5*f u v + 2 = (∑ i : F, f i v) + ∑ j : F, f u j := by
  have z := origin (f:=fun i j => f (u+i) (v+j)) (by
    intro i j
    simpa only [add_assoc] using h (u+i) (v+j))
  simp only [add_zero] at z
  rw [← Equiv.sum_comp (Equiv.addLeft u) (fun i => f i v),
      ← Equiv.sum_comp (Equiv.addLeft v) (fun j => f u j)]
  exact z

theorem rectangle (h : Balanced f) (u v a b : F) :
    f u v + f a b = f u b + f a v := by
  have c := recover h u v
  have d := recover h a b
  have e := recover h u b
  have g := recover h a v
  omega
theorem split_pattern (h : Balanced f) (nn : ∀ u v, 0 ≤ f u v) :
    ∃ A B : F → Int, (∀ i, 0 ≤ A i) ∧ (∀ j, 0 ≤ B j) ∧
      (∀ i j, f i j = A i + B j) ∧ (∑ i, A i) + ∑ j, B j = 2 := by
  obtain ⟨b,_,hb⟩ := Finset.exists_min_image Finset.univ (f 0) Finset.univ_nonempty
  refine ⟨fun i => f i b,fun j => f 0 j - f 0 b,fun i => nn i b,
    fun j => sub_nonneg.mpr (hb j (mem_univ j)),?_,?_⟩
  · intro i j
    have := rectangle h i j 0 b
    dsimp only
    omega
  · have e := recover h 0 b
    rw [sum_sub_distrib]
    simp [F] at e ⊢
    omega
#print axioms split_pattern
#print axioms origin
#print axioms recover
#print axioms rectangle
end RectangleAudit.Torus
