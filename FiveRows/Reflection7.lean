import Layer7
namespace Grid.Encoding.Layers

def lastOdd (j : Nat) := 30*j + if j%2=0 then 45 else 39
def target (j n : Nat) := (23*n+26)/10+j
def symCost (n : Nat) := (7*n+5)/3

/-- Only the fixed-point minimum and its parity on multiples of three
    are used. The two assumptions still need a formal reflection proof. -/
structure Reflect (f : Nat → Int) (j : Nat) : Prop where
  below : ∀ n, 20 ≤ n → target j n < symCost n → 2 ∣ f n
  atMin : ∀ n, 20 ≤ n → target j n = symCost n → n%3 = 0 →
    (2 ∣ f n ↔ n%12 ≠ 9)

theorem Reflect.cut {f j} (a : Reflect f j) :
    (¬ 2 ∣ f (lastOdd j)) ∧ ∀ n, lastOdd j < n → 2 ∣ f n := by
  constructor
  · unfold lastOdd
    split
    · rw [a.atMin _ (by omega) (by unfold target symCost; omega) (by omega)]
      omega
    · rw [a.atMin _ (by omega) (by unfold target symCost; omega) (by omega)]
      omega
  · intro n hn
    unfold lastOdd at hn
    by_cases low : target j n < symCost n
    · exact a.below n (by split at hn <;> omega) low
    unfold target symCost at low
    have eq : 3*((7*n+5)/3) = 7*n+3 := by split at hn <;> omega
    have mod : n = 3*((7*n+5)/3-2*n-1) := by omega
    have div : 3 ∣ n := ⟨_,mod⟩
    apply (a.atMin n (by split at hn <;> omega)
      (by unfold target symCost; split at hn <;> omega)
      (Nat.mod_eq_zero_of_dvd div)).mpr
    split at hn <;> omega

theorem Reflect.onset {f j} (a : Reflect f j) (N : Nat) :
    (∃ p : Nat, 0 < p ∧ Period f 2 p N) ↔ lastOdd j < N := by
  obtain ⟨odd,even⟩ := a.cut
  constructor
  · rintro ⟨p,hp,h⟩
    by_cases b : N ≤ lastOdd j
    · have e := Int.dvd_sub (even (lastOdd j+p) (by omega)) (h _ b)
      unfold W6.diffAt at e
      rw [show ∀ x y : Int, x-(x-y)=y by omega] at e
      exact False.elim (odd e)
    · omega
  · intro h
    exact ⟨1,by decide,fun n hn => Int.dvd_sub (even (n+1) (by omega)) (even n (by omega))⟩
#print axioms Reflect.onset
end Grid.Encoding.Layers
