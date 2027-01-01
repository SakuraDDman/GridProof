import Std

namespace Sharp
-- The last compatible width at or below the common upper bound.
def last (e : Int) : Int :=
  if e < 27 then 3*e-30 else 5*e-84-2*((e-2)%5)

theorem compatible (e : Int) (he : e ≥ 17) :
    (last e - 3*e) % 10 = 0 ∧ 0 < last e := by
  unfold last
  split <;> omega

theorem nextBeyond (e : Int) (he : e ≥ 27) :
    max 48 (5*e-84) < last e + 10 := by
  unfold last
  split <;> omega

def excess (j n : Int) := 10*((23*n+26)/10+j)-23*n

def cutoff (j : Int) := if j = 0 then 48 else 50*j+38

theorem uniform (j n : Int) (hj : 0 ≤ j) :
    17 ≤ excess j n ∧ last (excess j n) ≤ cutoff j := by
  have cases : excess j n = 10*j+17 ∨ excess j n = 10*j+18 ∨ excess j n = 10*j+19 ∨ excess j n = 10*j+20 ∨ excess j n = 10*j+21 ∨ excess j n = 10*j+22 ∨ excess j n = 10*j+23 ∨ excess j n = 10*j+24 ∨ excess j n = 10*j+25 ∨ excess j n = 10*j+26 := by
    unfold excess
    omega
  unfold last cutoff
  rcases cases with h | h | h | h | h | h | h | h | h | h <;> rw [h] <;> split <;> split <;> omega

theorem attained (j : Int) (hj : 0 ≤ j) :
    last (excess j (cutoff j)) = cutoff j ∧ cutoff j ≥ 19 := by
  unfold excess last cutoff
  split <;> split <;> omega

theorem degree (j n : Int) :
    (excess j n-17)/2 ≤ 5*j+4 ∧
    ((excess j n-17)/2 = 5*j+4 ↔ n%10 = 5 ∨ n%10 = 8) := by
  have cases : n = 10*(n/10)+0 ∨ n = 10*(n/10)+1 ∨ n = 10*(n/10)+2 ∨ n = 10*(n/10)+3 ∨ n = 10*(n/10)+4 ∨ n = 10*(n/10)+5 ∨ n = 10*(n/10)+6 ∨ n = 10*(n/10)+7 ∨ n = 10*(n/10)+8 ∨ n = 10*(n/10)+9 := by omega
  unfold excess
  rcases cases with h | h | h | h | h | h | h | h | h | h <;> omega

-- Signed correction, in Newton form A+B t+C binom(t,2).
theorem positive (A B C t : Int) (ha : 0 < A) (hb : 0 ≤ B) (hc : 0 ≤ C)
    (ht : 0 ≤ t) : 0 < A+B*t+C*(t*(t-1)/2) := by
  have hp := Int.mul_nonneg hb ht
  have hq : 0 ≤ t*(t-1) := by
    by_cases hz : t = 0
    · simp [hz]
    · exact Int.mul_nonneg ht (by omega)
  have hr := Int.mul_nonneg hc (show 0 ≤ t*(t-1)/2 by omega)
  omega

#print axioms uniform
#print axioms attained
#print axioms degree
end Sharp
