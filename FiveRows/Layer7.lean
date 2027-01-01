import Unconditional
namespace Grid.Encoding.Layers
open W6 StripNewton

theorem boundary (B p : Nat) (hp : 0 < p) (d : Nat) (f : Nat → Int)
    (h : ∀ n, B < n → f n = 0) (z : iter p d f B = 0) : f B = 0 := by
  induction d generalizing f with
  | zero => exact z
  | succ d ih =>
    have e := ih (diffAt p f) (by
      intro n hn
      rw [diffAt,h n hn,h (n+p) (by omega)]
      decide) z
    rw [diffAt,h _ (by omega)] at e
    omega

structure Profile (f : Nat → Int) (B K : Nat) : Prop where
  leading : ∀ n, B < n → delta K f n =
    if n%10 = 8 then 16 else if n%10 = 5 then 2 else 0
  exceptional : delta (K+1) f B ≠ 0

theorem Profile.exact {f B K} (a : Profile f B K) (p d N : Nat) (hp : 0 < p) :
    (∀ n, N ≤ n → iter p d f n = 0) ↔ 10 ∣ p ∧ B < N ∧ K < d := by
  have per (n : Nat) (hn : B < n) : delta K f (n+10) = delta K f n := by
    rw [a.leading _ (by omega),a.leading _ hn,show (n+10)%10=n%10 by omega]
  have zero (n : Nat) (hn : B < n) : delta (K+1) f n = 0 := by
    rw [delta,per n hn,Int.sub_self]
  constructor
  · intro h
    have b : B < N := by
      apply Classical.byContradiction; intro bad
      exact a.exceptional (boundary B p hp d _ zero
        (vanishesAbove _ p d N h (K+1) B (by omega)))
    have z := periodicPoly p d N (delta K f) (fun n hn => per n (by omega))
      (vanishesAbove _ p d N h K) (10*N+8) (by omega)
    rw [a.leading _ (by omega),a.leading _ (by omega)] at z
    have div : 10 ∣ p := by
      simp only [show (10*N+8)%10=8 by omega,if_true] at z
      split at z
      · omega
      · split at z <;> omega
    refine ⟨div,b,?_⟩
    obtain ⟨k,rfl⟩ := div
    by_cases le : d ≤ K
    · have g := higher _ _ K _ _ h le (10*N+8) (by omega)
      rw [top K k N _ (fun n hn => zero n (by omega)) _ (by omega),
        a.leading _ (by omega),if_pos (by omega)] at g
      have pos : (0:Int) < (k:Int)^K := Int.pow_pos (by omega)
      omega
    · omega
  · rintro ⟨⟨k,rfl⟩,b,le⟩
    exact higher _ (K+1) d _ _ (multiple _ (K+1) k N (fun n hn => zero n (by omega))) le

theorem optimal : Profile system.tail.A 48 4 := by
  refine ⟨fourth_difference,?_⟩
  rw [allChecks.data.differences _ _ (by decide) (by decide)]
  decide +kernel
#print axioms Profile.exact
#print axioms optimal

def Period (f : Nat → Int) (m : Int) (p N : Nat) :=
  ∀ n, N ≤ n → m ∣ diffAt p f n

theorem Period.derived {f m p N} (a : Period f m p N) (d : Nat) :
    Period (delta d f) m p N := by
  intro n hn
  rw [← commute]
  induction d generalizing n with
  | zero => exact a n hn
  | succ d ih =>
    rw [delta]
    exact Int.dvd_sub (ih (n+10) (by omega)) (ih n hn)

theorem descend (g : Nat → Int) (m : Int) (N T d : Nat)
    (tail : ∀ n, T ≤ n → m ∣ g n)
    (zero : ∀ n, N ≤ n → m ∣ delta d g n) :
    ∀ n, N ≤ n → m ∣ g n := by
  induction d generalizing g with
  | zero => exact zero
  | succ d ih =>
    have step := ih (diffAt 10 g) (fun n hn => Int.dvd_sub (tail _ (by omega : T ≤ n+10)) (tail n hn))
      (by
        intro n hn
        rw [commute]
        exact zero n hn)
    intro n hn
    suffices aux : ∀ k, T ≤ n+10*k → m ∣ g n from aux T (by omega)
    intro k
    induction k generalizing n with
    | zero => intro ht; exact tail n (by omega)
    | succ k hk =>
      intro ht
      have e := Int.dvd_sub (hk (n+10) (by omega) (by omega)) (step n hn)
      unfold diffAt at e
      rwa [show ∀ x y : Int, x - (x - y) = y by omega] at e

theorem period_iff {f m p T} (hp : 0 < p) (a : Period f m p T)
    (d B : Nat) (endZero : ∀ n, B ≤ n → delta d f n = 0) (N : Nat) :
    Period f m p N ↔ ∀ n, N ≤ n → m ∣ delta d f n := by
  constructor
  · intro h n hn
    have e := h.derived d
    suffices aux : ∀ k, B ≤ n+p*k → m ∣ delta d f n from
      aux B (by have := Nat.mul_le_mul_right B hp; omega)
    intro k
    induction k generalizing n with
    | zero =>
      intro ht
      rw [endZero _ (by omega)]
      exact Int.dvd_zero _
    | succ k ih =>
      intro ht
      rw [Nat.mul_succ] at ht
      have b := Int.dvd_sub (ih (n+p) (by omega) (by omega)) (e n hn)
      unfold diffAt at b
      rwa [show ∀ x y : Int, x - (x - y) = y by omega] at b
  · intro h
    apply descend _ m N T d a
    intro n hn
    rw [commute,diffAt]
    exact Int.dvd_sub (h _ (by omega)) (h _ hn)

theorem mod_start {m : Int} (hm : 2 ≤ m) {p T : Nat} (hp : 0 < p)
    (a : Period system.tail.A m p T) (N : Nat) :
    Period system.tail.A m p N ↔ (if m ∣ 1154 then 46 else 49) ≤ N := by
  rw [period_iff hp a 5 49 ((exact_start 49).mpr (by decide))]
  have bad : delta 5 system.tail.A 45 = -987 ∧ delta 5 system.tail.A 48 = -1154 := by
    rw [allChecks.data.differences 5 45 (by decide) (by decide),
        allChecks.data.differences 5 48 (by decide) (by decide)]
    decide +kernel
  constructor
  · intro h
    by_cases lo : N ≤ 48
    · have b := h 48 lo
      rw [bad.2,Int.dvd_neg] at b
      rw [if_pos b]
      by_cases small : N ≤ 45
      · have c := h 45 small
        rw [bad.1,Int.dvd_neg] at c
        have u : m ∣ (1 : Int) := by
          have t := Int.dvd_sub (Int.dvd_mul_of_dvd_left (c := 615) c)
            (Int.dvd_mul_of_dvd_left (c := 526) b)
          exact t
        have := Int.eq_zero_of_dvd_of_natAbs_lt_natAbs u (by omega)
        omega
      · omega
    · split <;> omega
  · intro h n hn
    by_cases large : 49 ≤ n
    · rw [(exact_start 49).mpr (by decide) n large]
      exact Int.dvd_zero _
    split at h
    · rename_i dv
      by_cases eq : n = 48
      · rw [eq,bad.2,Int.dvd_neg]
        exact dv
      have e : delta 5 system.tail.A n = 0 := by
        rw [allChecks.data.differences 5 n (by omega) (by omega)]
        rcases (show n = 46 ∨ n = 47 by omega) with rfl | rfl <;> decide +kernel
      rw [e]
      exact Int.dvd_zero _
    · omega
#print axioms mod_start

theorem exists_period (f : Nat → Int) (m N d : Nat) (_hm : 0 < m)
    (h : ∀ n, N ≤ n → delta d f n = 0) :
    Period f m (10*m^d) N := by
  induction d generalizing f with
  | zero =>
    intro n hn
    change ∀ n, N ≤ n → f n = 0 at h
    rw [diffAt,h n hn,h _ (by omega),Int.sub_self]
    exact Int.dvd_zero _
  | succ d ih =>
    let p := 10*m^d
    have a : Period (delta 1 f) m p N := ih _ (by
      intro n hn
      change delta d (diffAt 10 f) n = 0
      rw [commute]
      exact h n hn)
    intro n hn
    have rep (k : Nat) : (m:Int) ∣ diffAt p f (n+10*k) - diffAt p f n := by
      induction k with
      | zero => simp
      | succ k hk =>
        have b := a (n+10*k) (by omega)
        rw [← commute,delta,delta,delta] at b
        rw [Nat.mul_succ,← Nat.add_assoc]
        have e := Int.dvd_add b hk
        rwa [show ∀ x y z : Int, x-y+(y-z)=x-z by omega] at e
    have acc (k : Nat) : (m:Int) ∣ diffAt (p*k) f n - (k:Int)*diffAt p f n := by
      induction k with
      | zero => simp [diffAt]
      | succ k hk =>
        have b := rep (m^d*k)
        rw [← Nat.mul_assoc] at b
        have e := Int.dvd_add hk b
        unfold diffAt at e ⊢
        rw [Nat.mul_succ,← Nat.add_assoc,Int.natCast_succ,Int.add_mul,Int.one_mul]
        rwa [show ∀ x y z w v : Int, x-y-w+(z-x-v)=z-y-(w+v) by omega] at e

    rw [Nat.pow_succ,← Nat.mul_assoc]
    have e := Int.dvd_add (acc m) (Int.dvd_mul_right (m:Int) (diffAt p f n))
    rwa [Int.sub_add_cancel] at e

theorem optimal_period_onset (m N : Nat) (hm : 2 ≤ m) :
    (∃ p : Nat, 0 < p ∧ Period system.tail.A m p N) ↔
      (if (m:Int) ∣ 1154 then 46 else 49) ≤ N := by
  constructor
  · rintro ⟨p,hp,h⟩
    exact (mod_start (by omega) hp h N).mp h
  · intro h
    have a := exists_period _ m 49 5 (by omega) ((exact_start 49).mpr (by decide))
    have pos : 0 < 10*m^5 := Nat.mul_pos (by decide) (Nat.pow_pos (by omega))
    exact ⟨_,pos,(mod_start (by omega) pos a N).mpr h⟩
#print axioms optimal_period_onset
end Grid.Encoding.Layers
