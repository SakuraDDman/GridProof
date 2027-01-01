import Ways
namespace RectangleAudit.Entropy
open Finset StripGeneral.Rectangle Band
noncomputable section
set_option maxHeartbeats 2000000
variable {h n t k j : Nat}

def Budget (h n k : Nat) := ∀ (t j : Nat), t+k=n → ∀ (F : Finset (Rect h n)) (x : Rect h n),
  (∀ y ∈ F, Legal y ∧ Same y x t ∧ pay y t k ≤ j) →
  (F.card:ℝ) ≤ score (key x t) * ways h k j

variable (ih : Budget h n k) (len : t+(k+1)=n) (F : Finset (Rect h n)) (x : Rect h n)
    (ok : ∀ y ∈ F, Legal y ∧ Same y x t ∧ pay y t (k+1) ≤ j)
include ih len ok

theorem ordinary (clean : ∀ y ∈ F, flag y t = 0) :
    (F.card:ℝ) ≤ score (key x t) * (Growth.rho * ways h k j) := by
  rcases F.eq_empty_or_nonempty with rfl|⟨y,hy⟩
  · simp only [card_empty,Nat.cast_zero]
    exact mul_nonneg (le_trans zero_le_one (score_one _)) (mul_nonneg rho_pos.le (ways_pos _ _ _).le)
  let dest := fun z : Rect h n => key z (t+1)
  have use (z : Rect h n) (hz : z ∈ F) : dest z ∈ next (key x t) := by
    rw [← sameKey (ok z hz).2.1]
    exact successor (clean z hz)
  refine le_trans (fiber F _ dest (fun p => score p * ways h k j) use
    (fun i => mul_nonneg (le_trans zero_le_one (score_one i)) (ways_pos _ _ _).le) ?_) ?_
  swap
  · rw [← sum_mul]
    have e := contraction (clean y hy)
    rw [sameKey (ok y hy).2.1] at e
    exact (mul_le_mul_of_nonneg_right e (ways_pos h k j).le).trans (le_of_eq (by ring))
  intro i z hz eq
  subst i
  apply ih (t+1) j (by omega) _ z
  intro w hw
  obtain ⟨m,c⟩ := mem_filter.mp hw
  obtain ⟨l,p,r⟩ := ok w m
  rw [pay_succ] at r
  refine ⟨l,?_,by omega⟩
  have e : Same w z t := fun i hi => (p i hi).trans ((ok z hz).2.1 i hi).symm
  intro i hi
  by_cases d : i=t+1
  · subst i
    exact next_unique l (ok z hz).1 e (clean w m) (clean z hz) c
  exact e i (by omega)

theorem exception (bad : ∀ y ∈ F, flag y t ≠ 0) :
    (F.card:ℝ) ≤ score (key x t) * (if j=0 then 0 else fee h * ways h k (j-1)) := by
  by_cases a : j=0
  · have e : F=∅ := by
      apply eq_empty_of_forall_notMem
      intro y hy
      have p := (ok y hy).2.2
      rw [pay_succ] at p
      exact bad y hy (by omega)
    simp [e,a]
  rw [if_neg a]
  let dest := fun z : Rect h n => col z (t+1)
  refine le_trans (fiber F univ dest (fun _ => ceiling^2 * ways h k (j-1))
    (fun _ _ => mem_univ _) (fun _ => mul_nonneg (sq_nonneg _) (ways_pos _ _ _).le) ?_) ?_
  swap
  · rw [sum_const,card_univ,nsmul_eq_mul,← mul_assoc]
    exact le_mul_of_one_le_left (mul_nonneg (fee_nn h) (ways_pos _ _ _).le) (score_one _)
  intro i z hz eq
  subst i
  refine le_trans (ih (t+1) (j-1) (by omega) _ z ?_)
    (mul_le_mul_of_nonneg_right (score_max z _) (ways_pos _ _ _).le)
  intro w hw
  obtain ⟨m,c⟩ := mem_filter.mp hw
  obtain ⟨l,p,r⟩ := ok w m
  rw [pay_succ] at r
  have := bad w m
  refine ⟨l,?_,by omega⟩
  intro i hi
  by_cases d : i=t+1
  · subst i; exact c
  have q : i ≤ t := by omega
  exact (p i q).trans ((ok z hz).2.1 i q).symm

omit ih len ok in
theorem familyBound (h n k : Nat) : Budget h n k := by
  induction k with
  | zero =>
    intro t j len F x ok
    have c : F.card ≤ 1 := card_le_one.mpr (by
      intro y hy z hz
      apply allSame
      intro i hi
      have a : i ≤ t := by omega
      exact ((ok y hy).2.1 i a).trans ((ok z hz).2.1 i a).symm)
    simpa [ways] using (show (F.card:ℝ) ≤ score (key x t) from
      le_trans (by exact_mod_cast c : (F.card:ℝ) ≤ 1) (score_one _))
  | succ k ih =>
    intro t j len F x ok
    let p := fun z : Rect h n => flag z t = 0
    have u := ordinary ih len (F.filter p) x (j:=j)
      (fun y hy => ok y (mem_filter.mp hy).1) (fun y hy => (mem_filter.mp hy).2)
    have v := exception ih len (F.filter (fun y => ¬p y)) x (j:=j)
      (fun y hy => ok y (mem_filter.mp hy).1) (fun y hy => (mem_filter.mp hy).2)
    have w := add_le_add u v
    rw [← Nat.cast_add,card_filter_add_card_filter_not,← mul_add] at w
    exact w.trans (mul_le_mul_of_nonneg_left (recurrence h k j)
      (le_trans zero_le_one (score_one _)))
#print axioms familyBound
end
end RectangleAudit.Entropy

