import Period6
namespace Grid.Encoding.W6
open StripNewton

theorem multiple (f : Nat → Int) (d k N : Nat) (h : ∀ n, N ≤ n → delta d f n = 0) :
    ∀ n, N ≤ n → iter (10*k) d f n = 0 := by
  induction d generalizing f with
  | zero => exact h
  | succ d ih =>
    have per (n : Nat) (hn : N ≤ n) : delta d f (n+10) = delta d f n := by
      have g := h n hn
      rw [delta] at g
      omega
    intro n hn
    rw [iter]
    apply ih _ _ n hn
    intro m hm
    rw [commute,diffAt,repeatShift _ _ _ per m hm k]
    omega

theorem vanishesAbove (f : Nat → Int) (p d N : Nat) (h : ∀ n, N ≤ n → iter p d f n = 0)
    (r n : Nat) (hn : N ≤ n) : iter p d (delta r f) n = 0 := by
  rw [← commutes]
  induction r generalizing n with
  | zero => exact h n hn
  | succ r ih => rw [delta,ih (n+10) (by omega),ih n hn]; decide

theorem isolated (p : Nat) (hp : 0 < p) (d : Nat) (f : Nat → Int)
    (h : ∀ n, 49 ≤ n → f n = 0) (z : iter p d f 48 = 0) : f 48 = 0 := by
  induction d generalizing f with
  | zero => exact z
  | succ d ih =>
    have e := ih (diffAt p f) (by
      intro n hn
      rw [diffAt,h n hn,h (n+p) (by omega)]
      decide) z
    rw [diffAt,h _ (by omega)] at e
    omega

theorem allSteps (c : FiniteChecks) (p N : Nat) (hp : 0 < p) :
    (∃ d, ∀ n, N ≤ n → iter p d system.tail.A n = 0) ↔ 10 ∣ p ∧ 49 ≤ N := by
  constructor
  · rintro ⟨d,h⟩
    refine ⟨periodRequired c p d N h,?_⟩
    by_cases b : N ≤ 48
    · have e := isolated p hp d _ ((onset c 49).mpr (by decide))
        (vanishesAbove _ p d N h 5 48 b)
      rw [c.data.differences 5 48 (by decide) (by decide)] at e
      exact False.elim ((by decide +kernel : delta 5 sample 48 ≠ 0) e)
    · omega
  · rintro ⟨⟨k,rfl⟩,lo⟩
    exact ⟨5,multiple _ 5 k N ((onset c N).mpr lo)⟩
#print axioms allSteps
end Grid.Encoding.W6
