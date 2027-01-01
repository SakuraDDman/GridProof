import Layer7
namespace Grid.Encoding.Layers
open W6 StripNewton

def D (x : Int) := 3122+2664*x+576*x*x
def E (x : Int) := 324+128*x
def F (x : Int) := 202+96*x

theorem coprime3 (x m : Int) (hm : 2 < m) (u : m ∣ D x) (v : m ∣ E x) :
    ¬ m ∣ F x := by
  intro w
  have a : m ∣ 164 := by
    have h := Int.dvd_sub (Int.dvd_mul_of_dvd_left (c := 3) v)
      (Int.dvd_mul_of_dvd_left (c := 4) w)
    rwa [show E x * 3 - F x * 4 = 164 by unfold E F; omega] at h
  have b : m ∣ 4436 := by
    have h := Int.dvd_sub (Int.dvd_mul_of_dvd_left (c := 64) u)
      (Int.dvd_mul_of_dvd_left (c := 288*x+603) v)
    rwa [show D x * 64 - E x * (288*x+603) = 4436 by unfold D E; grind] at h
  have c : m ∣ 4 := Int.dvd_sub (Int.dvd_mul_of_dvd_left (c := 21) b)
    (Int.dvd_mul_of_dvd_left (c := 568) a)
  have h := Int.dvd_sub u (Int.dvd_mul_of_dvd_left (c := 780+666*x+144*x*x) c)
  rw [show D x - 4*(780+666*x+144*x*x) = 2 by unfold D; grind] at h
  have := Int.eq_zero_of_dvd_of_natAbs_lt_natAbs h (by omega)
  omega

/-- Only the terminal seven widths and the vanishing tail are needed.
    Express the three signed discrepancies up to sign via divisibility. -/
structure EndData (f : Nat → Int) (j : Nat) : Prop where
  zero : ∀ n, 50*j+38 < n → delta (5*j+5) f n = 0
  gaps : ∀ n, 50*j+32 < n → n < 50*j+38 → n ≠ 50*j+35 →
    delta (5*j+5) f n = 0
  last : ∀ m : Int, m ∣ delta (5*j+5) f (50*j+38) ↔ m ∣ D (j-1 : Int)
  second : ∀ m : Int, m ∣ delta (5*j+5) f (50*j+35) ↔ m ∣ E (j-1 : Int)
  third : ∀ m : Int, m ∣ delta (5*j+5) f (50*j+32) ↔ m ∣ F (j-1 : Int)

def start (j : Nat) (m : Int) :=
  50*j + if m ∣ D (j-1 : Int) then (if m ∣ E (j-1 : Int) then 33 else 36) else 39

theorem EndData.onset {f j} (a : EndData f j) {m : Int} (hm : 2 < m)
    {p T : Nat} (hp : 0 < p) (t : Period f m p T) (N : Nat) :
    Period f m p N ↔ start j m ≤ N := by
  rw [period_iff hp t _ (50*j+39) a.zero]
  unfold start
  constructor
  · intro h
    by_cases b : N ≤ 50*j+38
    · have u := (a.last m).mp (h _ b)
      rw [if_pos u]
      by_cases c : N ≤ 50*j+35
      · have v := (a.second m).mp (h _ c)
        rw [if_pos v]
        by_cases g : N ≤ 50*j+32
        · exact False.elim (coprime3 _ _ hm u v ((a.third m).mp (h _ g)))
        · omega
      · split <;> omega
    · split
      · split <;> omega
      · omega
  · intro h n hn
    by_cases l : 50*j+38 < n
    · rw [a.zero n l]; exact Int.dvd_zero _
    by_cases e : n = 50*j+38
    · rw [e,a.last]
      split at h
      · assumption
      · omega
    by_cases b : n = 50*j+35
    · rw [b,a.second]
      split at h
      · split at h
        · assumption
        · omega
      · omega
    have low : 50*j+32 < n := by
      split at h
      · split at h <;> omega
      · omega
    rw [a.gaps n low (by omega) b]
    exact Int.dvd_zero _

theorem EndData.exists_iff {f j} (a : EndData f j) (m N : Nat) (hm : 2 < m) :
    (∃ p : Nat, 0 < p ∧ Period f m p N) ↔ start j m ≤ N := by
  constructor
  · rintro ⟨p,hp,h⟩
    exact (a.onset (by omega) hp h N).mp h
  · intro h
    have t := exists_period f m (50*j+39) _ (by omega) a.zero
    have pos : 0 < 10*m^(5*j+5) := Nat.mul_pos (by decide) (Nat.pow_pos (by omega))
    exact ⟨_,pos,(a.onset (by omega) pos t N).mpr h⟩

example : start 449 1109 = 22483 ∧ start 449 2218 = 22483 := by decide +kernel
#print axioms EndData.exists_iff
end Grid.Encoding.Layers
