import Seam
namespace Pack.Seam
noncomputable section
def mix (x y : Digits) (k i : Nat) := if i<k then y i else x i
theorem sum_bound (M : Nat → Layer)
    (initial : (List.range 1296).all (complementary (M 9) (M 0)) = true)
    (steps : ∀ i, i<9 → (List.range 1296).all (verify i (M i) (M (i+1))) = true)
    (x y : Digits) (hx : Valid x) (hy : Valid y)
    (both : ∀ i, i<9 → ok (x i) (y i) = true) :
    8772 ≤ price (M 9) x + price (M 9) y := by
  have r (k : Nat) (hk : k≤9) : price (M 0) x ≤ price (M k) (mix x y k) := by
    induction k with
    | zero => exact Nat.le_refl _
    | succ k ih =>
      have h : Valid (mix x y k) := by
        intro i hi
        unfold mix
        split
        · exact hy i hi
        exact hx i hi
      have z := step (steps k hk) h hk (hy k hk) (by simpa [mix] using both k hk)
      rw [show Angle.replace (mix x y k) k (y k)=mix x y (k+1) by
        funext i; unfold Angle.replace mix; by_cases h : i=k
        · subst i; simp
        simp [h,show (i<k)=(i<k+1) by apply propext; omega]] at z
      exact Nat.le_trans (ih (by omega)) z
  have e := r 9 (Nat.le_refl _)
  have same : price (M 9) (mix x y 9)=price (M 9) y := rfl
  rw [same] at e
  have := complement hx initial
  omega
#print axioms sum_bound
end
end Pack.Seam


