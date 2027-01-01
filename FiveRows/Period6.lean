import Threshold6
namespace Grid.Encoding.W6
open StripNewton
set_option maxHeartbeats 2000000
def diffAt (p : Nat) (f : Nat → Int) (n : Nat) := f (n+p) - f n
def iter (p : Nat) : Nat → (Nat → Int) → Nat → Int
  | 0, f => f
  | d+1, f => iter p d (diffAt p f)

theorem commute (p r : Nat) (f : Nat → Int) :
    delta r (diffAt p f) = diffAt p (delta r f) := by
  induction r with
  | zero => rfl
  | succ r ih =>
    funext n
    rw [delta,ih]
    simp only [diffAt,delta]
    rw [show n+10+p = n+p+10 by omega]
    omega

theorem commutes (p d r : Nat) (f : Nat → Int) :
    delta r (iter p d f) = iter p d (delta r f) := by
  induction d generalizing f with
  | zero => rfl
  | succ d ih => rw [iter,ih,commute,iter]

theorem repeatShift (f : Nat → Int) (p N : Nat) (h : ∀ n, N ≤ n → f (n+p) = f n)
    (n : Nat) (hn : N ≤ n) (t : Nat) : f (n+p*t) = f n := by
  induction t with
  | zero => simp
  | succ t ih => rw [Nat.mul_succ,← Nat.add_assoc,h _ (by omega),ih]

theorem periodicPoly (p d N : Nat) (f : Nat → Int)
    (period : ∀ n, N ≤ n → f (n+10) = f n)
    (zero : ∀ n, N ≤ n → iter p d f n = 0) :
    ∀ n, N ≤ n → f (n+p) = f n := by
  induction d generalizing f with
  | zero =>
    intro n hn
    change ∀ n, N ≤ n → f n = 0 at zero
    rw [zero n hn,zero (n+p) (by omega)]
  | succ d ih =>
    have a := ih (diffAt p f) (by
      intro n hn
      unfold diffAt
      rw [show n+10+p = n+p+10 by omega,period (n+p) (by omega),period n hn]) zero
    intro n hn
    have e (t : Nat) : f (n+p*t) = f n + (t : Int) * diffAt p f n := by
      induction t with
      | zero => simp
      | succ t ht =>
        have g := repeatShift _ _ _ a n hn t
        unfold diffAt at g ht ⊢
        rw [Nat.mul_succ,← Nat.add_assoc,Int.natCast_succ,Int.add_mul,Int.one_mul]
        omega
    have g := e 10
    rw [Nat.mul_comm p 10,repeatShift _ _ _ period n hn p] at g
    unfold diffAt at g
    omega

theorem periodRequired (c : FiniteChecks) (p d N : Nat)
    (h : ∀ n, N ≤ n → iter p d system.tail.A n = 0) : 10 ∣ p := by
  have zero (r n : Nat) (hn : N ≤ n) : delta r (iter p d system.tail.A) n = 0 := by
    induction r generalizing n with
    | zero => exact h n hn
    | succ r ih => rw [delta,ih (n+10) (by omega),ih n hn]; decide
  have per := periodicPoly p d (N+49) (delta 4 system.tail.A) (by
    intro n hn
    have g := (onset c 49).mpr (by decide) n (by omega)
    rw [delta] at g
    omega) (by
    intro n hn
    rw [← commutes]
    exact zero 4 n (by omega))
  have g := per (10*N+58) (by omega)
  rw [fourth c _ (by omega),fourth c _ (by omega)] at g
  simp only [show (10*N+58)%10 = 8 by omega,if_true] at g
  split at g
  · omega
  · split at g <;> omega
#print axioms periodRequired
end Grid.Encoding.W6
