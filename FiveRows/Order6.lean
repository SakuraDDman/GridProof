import Steps6
namespace Grid.Encoding.W6
open StripNewton
set_option maxHeartbeats 2000000
theorem stepMultiple (f : Nat → Int) (N n : Nat) (hn : N ≤ n)
    (h : ∀ t, N ≤ t → delta 2 f t = 0) (k : Nat) :
    diffAt (10*k) f n = (k : Int) * delta 1 f n := by
  have per (t : Nat) (ht : N ≤ t) : delta 1 f (t+10) = delta 1 f t := by
    have g := h t ht
    rw [delta] at g
    omega
  induction k with
  | zero => simp [diffAt]
  | succ k ih =>
    have g := repeatShift _ _ _ per n hn k
    change f (n+10*k+10) - f (n+10*k) = delta 1 f n at g
    unfold diffAt at ih ⊢
    rw [Nat.mul_succ,← Nat.add_assoc,Int.natCast_succ,Int.add_mul,Int.one_mul]
    omega

theorem delta_one (d : Nat) (f : Nat → Int) : delta 1 (delta d f) = delta (d+1) f := by
  funext n
  simp only [delta]

theorem top (d k N : Nat) (f : Nat → Int) (h : ∀ n, N ≤ n → delta (d+1) f n = 0)
    (n : Nat) (hn : N ≤ n) :
    iter (10*k) d f n = (k : Int)^d * delta d f n := by
  induction d generalizing f with
  | zero => simp [iter,delta]
  | succ d ih =>
    have g (m : Nat) (hm : N ≤ m) :
        delta (d+1) (diffAt (10*k) f) m = 0 := by
      rw [commute,diffAt]
      have per (t : Nat) (ht : N ≤ t) : delta (d+1) f (t+10) = delta (d+1) f t := by
        have a := h t ht
        rw [delta] at a
        omega
      rw [repeatShift _ _ _ per m hm k]
      omega
    rw [iter,ih _ g,commute,stepMultiple _ N n hn (by
      intro t ht
      change delta (1+1) (delta d f) t = 0
      rw [← delta_one 1,delta_one d,delta_one (d+1)]
      exact h t ht),delta_one,Int.pow_succ,Int.mul_assoc]

theorem higher (p d e N : Nat) (f : Nat → Int)
    (h : ∀ n, N ≤ n → iter p d f n = 0) (le : d ≤ e) :
    ∀ n, N ≤ n → iter p e f n = 0 := by
  have move (a : Nat) (g : Nat → Int) :
      iter p (a+1) g = diffAt p (iter p a g) := by
    induction a generalizing g with
    | zero => rfl
    | succ a ih => exact ih (diffAt p g)
  induction le with
  | refl => exact h
  | step _ ih =>
    intro n hn
    rw [move,diffAt,ih n hn,ih (n+p) (by omega)]
    decide

theorem criterion (c : FiniteChecks) (p d N : Nat) (hp : 0 < p) :
    (∀ n, N ≤ n → iter p d system.tail.A n = 0) ↔
    10 ∣ p ∧ 49 ≤ N ∧ 5 ≤ d := by
  constructor
  · intro h
    obtain ⟨a,b⟩ := (allSteps c p N hp).mp ⟨d,h⟩
    refine ⟨a,b,?_⟩
    obtain ⟨k,rfl⟩ := a
    by_cases le : d ≤ 4
    · have g := higher _ _ 4 _ _ h le (10*N+58) (by omega)
      rw [top 4 k N _ ((onset c N).mpr b) _ (by omega),fourth c _ (by omega),
        if_pos (by omega)] at g
      have pos : (0:Int) < (k:Int)^4 := Int.pow_pos (by omega)
      omega
    · omega
  · rintro ⟨⟨k,rfl⟩,b,le⟩
    exact higher _ 5 d _ _ (multiple _ 5 k N ((onset c N).mpr b)) le
#print axioms criterion
end Grid.Encoding.W6

