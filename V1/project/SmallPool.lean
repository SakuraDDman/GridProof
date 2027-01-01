import SmallSpectral
import SmallGrowth
namespace RectangleAudit.Small
open StripGeneral.Rectangle Entropy
noncomputable section
open Classical
variable {m : Nat}

def choices (m : Nat) := (Finset.univ : Finset (Col m × Idx)).toList
def pool (D : Graph m) : Nat → Nat → Idx → List (Word m)
  | 0, _, _ => [[]]
  | n+1, b, i =>
    ((D.out i).flatMap fun j => (pool D n b j).map ((D.st j).last :: ·)) ++
    (if b=0 then [] else (choices m).flatMap fun p => (pool D n (b-1) p.2).map (p.1 :: ·))

def token (P : Price m) (D : Graph m) (s : State m) (i : Idx) :=
  if P.core s then (if D.st i=s then 1 else 2) else 0

theorem covered {P : Price m} {D : Graph m} (L : Linked P D) (xs : Word m)
    (s : State m) (e : Walk s xs) (b : Nat) (i : Idx)
    (h : 2*loss P s xs + token P D s i ≤ b) : xs ∈ pool D xs.length b i := by
  induction xs generalizing s b i with
  | nil => simp [pool]
  | cons c cs ih =>
    rw [Walk] at e
    rw [loss] at h
    rw [List.length_cons,pool,List.mem_append]
    let t := appendCol s c
    obtain ⟨j,hj⟩ : ∃ j, P.core t = true → D.st j = t := by
      by_cases a : P.core t = true
      · obtain ⟨j,v⟩ := L.core t a
        exact ⟨j,fun _ => v⟩
      exact ⟨0,fun v => (a v).elim⟩
    have z : token P D t j ≤ 1 := by
      unfold token
      split
      · rw [if_pos (hj ‹_›)]
      · omega
    by_cases free : 2*loss P t cs + token P D t j < b
    · right
      rw [if_neg (by omega : b≠0)]
      apply List.mem_flatMap.mpr
      refine ⟨(c,j),by simp [choices],List.mem_map.mpr ⟨cs,ih t e.2 (b-1) j (by omega),rfl⟩⟩
    left
    change 2*(bad P s c + loss P t cs) + token P D s i ≤ b at h
    have q : bad P s c = 0 := by omega
    have sc : P.core s = true := by
      unfold bad at q
      split at q
      · exact ‹_ ∧ _›.1
      contradiction
    have u : D.st i = s := by
      unfold token at h
      rw [if_pos sc] at h
      split at h <;> first | assumption | omega
    have tc : P.core t = true := by
      have w : token P D s i = 1 := by simp [token,sc,u]
      by_contra a
      have v : token P D t j = 0 := by simp [token,a]
      omega
    apply List.mem_flatMap.mpr
    have edge : j ∈ D.out i := by
      apply linked_step L (b:=c)
      · rw [u]; exact e.1
      · rw [u]; exact q
      · rw [u]; exact hj tc
    have w : token P D s i = 1 := by simp [token,sc,u]
    exact ⟨j,edge,List.mem_map.mpr ⟨cs,ih t e.2 b j (by omega),by rw [hj tc]; rfl⟩⟩

theorem sum_bound {α : Type} (l : List α) (f : α → Nat) (v : α → ℝ) (w : ℝ)
    (h : ∀ i, (f i:ℝ) ≤ v i * w) : ((l.map f).sum:ℝ) ≤ (l.map v).sum * w := by
  induction l with
  | nil => simp
  | cons a l ih =>
    rw [List.map_cons,List.map_cons,List.sum_cons,List.sum_cons,Nat.cast_add,add_mul]
    exact add_le_add (h a) ih

def tax (D : Graph m) := ((choices m).map (fun p => D.mass p.2)).sum

theorem enough (D : Graph m) : ∃ h, tax D ≤ fee h := by
  obtain ⟨h,hb⟩ := exists_nat_gt (tax D)
  have u : h ≤ Fintype.card (Col (9+h+9)) := by
    simp only [Col,Fintype.card_fun,Fintype.card_fin]
    exact le_trans (by omega : h ≤ 9+h+9) (Nat.lt_pow_self (by decide : 1 < 3)).le
  have w : 1 ≤ ceiling := (lower _).trans (high (blank 9) (blank 9))
  exact ⟨h,hb.le.trans ((show (h:ℝ) ≤ (Fintype.card (Col (9+h+9)):ℝ) by exact_mod_cast u).trans
    (le_mul_of_one_le_right (by positivity) (one_le_pow₀ w)))⟩

theorem pool_bound {D : Graph m} (h : D.weights) {a : Nat} (ha : tax D ≤ fee a)
    (n b : Nat) (i : Idx) : ((pool D n b i).length:ℝ) ≤ D.mass i * ways a n b := by
  induction n generalizing i b with
  | zero => simpa [pool,ways] using Graph.unit h i
  | succ n ih =>
    rw [pool,List.length_append,Nat.cast_add]
    refine le_trans ?_ (mul_le_mul_of_nonneg_left (recurrence a n b)
      (zero_le_one.trans (Graph.unit h i)))
    rw [mul_add]
    apply add_le_add
    · rw [List.length_flatMap]
      simp only [List.length_map]
      refine (sum_bound (D.out i) (fun j => (pool D n b j).length) D.mass _ (ih b)).trans ?_
      rw [← mul_assoc]
      exact mul_le_mul_of_nonneg_right ((Graph.step h i).trans_eq (mul_comm _ _)) (ways_pos _ _ _).le
    split
    · simp
    rw [List.length_flatMap]
    simp only [List.length_map]
    refine (sum_bound (choices m) (fun p => (pool D n (b-1) p.2).length)
      (fun p => D.mass p.2) _ (fun p => ih _ p.2)).trans ?_
    rw [← mul_assoc]
    exact mul_le_mul_of_nonneg_right (ha.trans (le_mul_of_one_le_left (fee_nn _) (Graph.unit h i)))
      (ways_pos _ _ _).le
#print axioms covered
#print axioms pool_bound
end
end RectangleAudit.Small
