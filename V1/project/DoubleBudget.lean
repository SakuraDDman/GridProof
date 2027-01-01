import Budget
namespace RectangleAudit.Double
open Entropy Finset StripGeneral.Rectangle Band CutData Spectral
noncomputable section
open Classical
set_option maxRecDepth 3000
variable {n t : Nat} {x y : Rect 0 n}
def flag (x : Rect 0 n) (t : Nat) : Nat :=
  if ∀ b, (seq (h:=0) x b t,seq (h:=0) x b (t+1)) ∈ selected then 0 else 1
theorem eligible (u : flag x t = 0) (b : Bool) :
    (seq (h:=0) x b t,seq (h:=0) x b (t+1)) ∈ selected := by
  unfold flag at u
  split at u
  · next h => exact h b
  contradiction
theorem key_col (e : key x (t+1)=key y (t+1)) : col (h:=0) x (t+1)=col (h:=0) y (t+1) := by
  have aux (b : Bool) : vec (h:=0) x b (t+1) = vec (h:=0) y b (t+1) := by
    apply congrArg State.last (show seq (h:=0) x b (t+1) = seq (h:=0) y b (t+1) from ?_)
    apply Label.tag_unique
    cases b
    · exact congrArg Prod.fst e
    exact congrArg Prod.snd e
  funext i
  by_cases h : i.val < 9
  · have d : idx 0 false ⟨i.val,h⟩ = i := by apply Fin.ext; rfl
    exact d ▸ (show col (h:=0) x (t+1) (idx 0 false ⟨i.val,h⟩) = col (h:=0) y (t+1) (idx 0 false ⟨i.val,h⟩) from
      congrFun (aux false) ⟨i.val,h⟩)
  let j : Fin 9 := ⟨17-i.val,by omega⟩
  have d : idx 0 true j = i := by apply Fin.ext; simp [idx,row,j]; omega
  rw [← d]
  exact congrFun (aux true) j
theorem successor (u : flag x t = 0) : key x (t+1) ∈ next (key x t) :=
  mem_product.mpr ⟨(cert (eligible u false)).1,(cert (eligible u true)).1⟩

theorem contraction (u : flag x t = 0) :
    ∑ p ∈ next (key x t), score p ≤ Growth.rho * score (key x t) := by
  have side (b : Bool) :
      ∑ i ∈ out (tag (seq (h:=0) x b t)), W i ≤ r * W (tag (seq (h:=0) x b t)) := by
    simp only [W,div_eq_mul_inv,← sum_mul,← mul_assoc]
    exact mul_le_mul_of_nonneg_right (Spectral.step (eligible u b)) (inv_nonneg.mpr unit_pos.le)
  simp only [next,key,score,sum_product,← mul_sum,← sum_mul]
  refine le_trans (mul_le_mul (side false) (side true) (sum_nonneg fun _ _ => (wp _).le)
    (mul_nonneg pos.le (wp _).le)) ?_
  rw [← Spectral.sq]
  exact le_of_eq (by ring)

def pay (x : Rect 0 n) (t k : Nat) := ∑ i ∈ range k, flag x (t+i)
theorem pay_succ (x : Rect 0 n) (t k : Nat) :
    pay x t (k+1) = flag x t + pay x (t+1) k := by
  unfold pay
  rw [sum_range_succ',Nat.add_zero,add_comm]
  simp only [Nat.add_assoc,Nat.add_comm 1]


variable {k j : Nat}
def Budget (n k : Nat) := ∀ (t j : Nat), t+k=n → ∀ (F : Finset (Rect 0 n)) (x : Rect 0 n),
  (∀ y ∈ F, Same y x t ∧ pay y t k ≤ j) →
  (F.card:ℝ) ≤ score (key x t) * ways 0 k j

variable (ih : Budget n k) (len : t+(k+1)=n) (F : Finset (Rect 0 n)) (x : Rect 0 n)
    (ok : ∀ y ∈ F, Same y x t ∧ pay y t (k+1) ≤ j)
include ih len ok

theorem ordinary (clean : ∀ y ∈ F, flag y t = 0) :
    (F.card:ℝ) ≤ score (key x t) * (Growth.rho * ways 0 k j) := by
  rcases F.eq_empty_or_nonempty with rfl|⟨y,hy⟩
  · simp only [card_empty,Nat.cast_zero]
    exact mul_nonneg (le_trans zero_le_one (score_one _)) (mul_nonneg rho_pos.le (ways_pos _ _ _).le)
  let dest := fun z : Rect 0 n => key z (t+1)
  have use (z : Rect 0 n) (hz : z ∈ F) : dest z ∈ next (key x t) := by
    rw [← sameKey (ok z hz).1]
    exact successor (clean z hz)
  refine le_trans (fiber F _ dest (fun p => score p * ways 0 k j) use
    (fun i => mul_nonneg (le_trans zero_le_one (score_one i)) (ways_pos _ _ _).le) ?_) ?_
  swap
  · rw [← sum_mul]
    have e := contraction (clean y hy)
    rw [sameKey (ok y hy).1] at e
    exact (mul_le_mul_of_nonneg_right e (ways_pos 0 k j).le).trans (le_of_eq (by ring))
  intro i z hz eq
  subst i
  apply ih (t+1) j (by omega) _ z
  intro w hw
  obtain ⟨m,c⟩ := mem_filter.mp hw
  obtain ⟨p,r⟩ := ok w m
  rw [pay_succ] at r
  refine ⟨?_,by omega⟩
  have e : Same w z t := fun i hi => (p i hi).trans ((ok z hz).1 i hi).symm
  intro i hi
  by_cases d : i=t+1
  · subst i
    exact key_col c
  exact e i (by omega)

theorem exception (bad : ∀ y ∈ F, flag y t ≠ 0) :
    (F.card:ℝ) ≤ score (key x t) * (if j=0 then 0 else fee 0 * ways 0 k (j-1)) := by
  by_cases a : j=0
  · have e : F=∅ := by
      apply eq_empty_of_forall_notMem
      intro y hy
      have p := (ok y hy).2
      rw [pay_succ] at p
      exact bad y hy (by omega)
    simp [e,a]
  rw [if_neg a]
  let dest := fun z : Rect 0 n => col (h:=0) z (t+1)
  refine le_trans (fiber F univ dest (fun _ => ceiling^2 * ways 0 k (j-1))
    (fun _ _ => mem_univ _) (fun _ => mul_nonneg (sq_nonneg _) (ways_pos _ _ _).le) ?_) ?_
  swap
  · rw [sum_const,card_univ,nsmul_eq_mul,← mul_assoc]
    exact le_mul_of_one_le_left (mul_nonneg (fee_nn 0) (ways_pos _ _ _).le) (score_one _)
  intro i z hz eq
  subst i
  refine le_trans (ih (t+1) (j-1) (by omega) _ z ?_)
    (mul_le_mul_of_nonneg_right (score_max z _) (ways_pos _ _ _).le)
  intro w hw
  obtain ⟨m,c⟩ := mem_filter.mp hw
  obtain ⟨p,r⟩ := ok w m
  rw [pay_succ] at r
  have := bad w m
  refine ⟨?_,by omega⟩
  intro i hi
  by_cases d : i=t+1
  · subst i; exact c
  have q : i ≤ t := by omega
  exact (p i q).trans ((ok z hz).1 i q).symm

omit ih len ok in
theorem familyBound (n k : Nat) : Budget n k := by
  induction k with
  | zero =>
    intro t j len F x ok
    have c : F.card ≤ 1 := card_le_one.mpr (by
      intro y hy z hz
      apply allSame
      intro i hi
      have a : i ≤ t := by omega
      exact ((ok y hy).1 i a).trans ((ok z hz).1 i a).symm)
    simpa [ways] using (show (F.card:ℝ) ≤ score (key x t) from
      le_trans (by exact_mod_cast c : (F.card:ℝ) ≤ 1) (score_one _))
  | succ k ih =>
    intro t j len F x ok
    let p := fun z : Rect 0 n => flag z t = 0
    have u := ordinary ih len (F.filter p) x (j:=j)
      (fun y hy => ok y (mem_filter.mp hy).1) (fun y hy => (mem_filter.mp hy).2)
    have v := exception ih len (F.filter (fun y => ¬p y)) x (j:=j)
      (fun y hy => ok y (mem_filter.mp hy).1) (fun y hy => (mem_filter.mp hy).2)
    have w := add_le_add u v
    rw [← Nat.cast_add,card_filter_add_card_filter_not,← mul_add] at w
    exact w.trans (mul_le_mul_of_nonneg_left (recurrence 0 k j)
      (le_trans zero_le_one (score_one _)))
#print axioms familyBound
end
end RectangleAudit.Double




