import Std

/-!
Newton interpolation over the integers, using Pascal's recurrence as
the definition of binomial coefficients. No integrality or division
hypothesis is needed. The generic result applies at every degree.
-/
namespace StripNewton

def binom : Nat → Nat → Int
  | _, 0 => 1
  | 0, _+1 => 0
  | t+1, j+1 => binom t (j+1) + binom t j

/-- Sum c_i binom(t,i) for 0 ≤ i ≤ d. -/
def poly (c : Nat → Int) (t : Nat) : Nat → Int
  | 0 => c 0
  | d+1 => poly c t d + c (d+1) * binom t (d+1)

theorem poly_zero (c : Nat → Int) (d : Nat) : poly c 0 d = c 0 := by
  induction d with
  | zero => rfl
  | succ d ih => simp only [poly, ih, binom, Int.mul_zero, Int.add_zero]

theorem poly_step (c : Nat → Int) (t d : Nat) :
    poly c (t+1) (d+1) = poly c t (d+1) + poly (fun i => c (i+1)) t d := by
  induction d with
  | zero =>
    simp only [poly, binom, Int.mul_add, Int.mul_one]
    omega
  | succ d ih =>
    simp only [poly] at ih ⊢
    simp only [binom, Int.mul_add] at ih ⊢
    omega

/-- D j n denotes the j-th forward difference at n. Only the data
on a single progression need be supplied. -/
theorem expansion (D : Nat → Nat → Int) (h b : Nat)
    (step : ∀ j n, D (j+1) n = D j (n+h) - D j n)
    (d j : Nat) (vanish : ∀ t, D (j+d+1) (b+h*t) = 0) (t : Nat) :
    D j (b+h*t) = poly (fun i => D (j+i) b) t d := by
  induction d generalizing j t with
  | zero =>
    induction t with
    | zero => simp [poly]
    | succ t ih =>
      have hs := step j (b+h*t)
      have hz := vanish t
      rw [Nat.mul_succ, ← Nat.add_assoc]
      simp only [poly, Nat.add_zero] at *
      omega
  | succ d ih =>
    have hv : ∀ u, D (j+1+d+1) (b+h*u) = 0 := by
      intro u
      rw [show j+1+d+1 = j+(d+1)+1 by omega]
      exact vanish u
    induction t with
    | zero => simp [poly_zero]
    | succ t hi =>
      rw [Nat.mul_succ, ← Nat.add_assoc, poly_step]
      have hs := step j (b+h*t)
      have hp := ih (j+1) hv t
      have eq : (fun i => D (j+1+i) b) = (fun i => D (j+(i+1)) b) := by
        funext i
        rw [show j+1+i = j+(i+1) by omega]
      rw [eq] at hp
      omega


/-- Same argument order and recursion as StripPropagation.delta. -/
def delta : Nat → (Nat → Int) → Nat → Int
  | 0, f, n => f n
  | r+1, f, n => delta r f (n+10) - delta r f n

/-- A finite bridge from b to 49 and the tail theorem suffice,
including starts b < 49. -/
theorem quartic (f : Nat → Int) (b : Nat)
    (bridge : ∀ t, b+10*t < 49 → delta 5 f (b+10*t) = 0)
    (tail : ∀ n, 49 ≤ n → delta 5 f n = 0)
    (t : Nat) :
    f (b+10*t) =
      delta 0 f b + delta 1 f b * binom t 1 + delta 2 f b * binom t 2 +
      delta 3 f b * binom t 3 + delta 4 f b * binom t 4 := by
  have hz : ∀ u, delta 5 f (b+10*u) = 0 := by
    intro u
    by_cases h : b+10*u < 49
    · exact bridge u h
    · exact tail _ (by omega)
  have h := expansion (fun i => delta i f) 10 b
    (fun j n => by rw [delta]) 4 0 hz t
  simpa only [poly, Nat.zero_add, delta] using h

/-- At t=-1 the binomial basis takes the signs +,-,+,-,+.
A nonzero fifth difference at the preceding width is exactly the
failure of that backward extrapolation. -/
theorem last_exception (f : Nat → Int) (a : Nat) :
    delta 5 f a ≠ 0 ↔ f a ≠
      delta 0 f (a+10) - delta 1 f (a+10) + delta 2 f (a+10) -
      delta 3 f (a+10) + delta 4 f (a+10) := by
  simp only [delta]
  omega

#print axioms expansion
#print axioms quartic
#print axioms last_exception


/-- Input extracted from results.json, count[0:117].
Index 0 is padding; it is never used in a hypothesis about the grid. -/
def sample (n : Nat) : Int :=
  (#[0,
    6, 7, 4, 26, 16, 2, 169, 23, 7, 354,
    49, 6, 989, 87, 14, 2384, 181, 14, 6915, 347,
    33, 18348, 739, 50, 51773, 1818, 128, 143410, 5136, 242,
    2, 14817, 625, 16, 44345, 1646, 58, 131341, 5308, 176,
    2, 16058, 514, 16, 50993, 1662, 60, 154570, 5654, 192,
    2, 18232, 576, 16, 59354, 1892, 62, 184382, 6474, 208,
    2, 21152, 640, 16, 69768, 2138, 64, 219356, 7360, 224,
    2, 24356, 706, 16, 81316, 2400, 66, 258660, 8314, 240,
    2, 27860, 774, 16, 94068, 2678, 68, 302632, 9338, 256,
    2, 31680, 844, 16, 108096, 2972, 70, 351626, 10434, 272,
    2, 35832, 916, 16, 123474, 3282, 72, 406012, 11604, 288,
    2, 40332, 990, 16, 140278, 3608, 74] : Array Int).getD n 0

structure Row where
  b : Nat
  c0 : Int
  c1 : Int
  c2 : Int
  c3 : Int
  c4 : Int
  previous : Int

def row (r : Fin 10) : Row :=
  match r.val with
  | 0 => ⟨40, 176, 16, 0, 0, 0, -82⟩
  | 1 => ⟨31, 2, 0, 0, 0, 0, -31⟩
  | 2 => ⟨52, 18232, 2920, 284, 16, 0, -478⟩
  | 3 => ⟨43, 514, 62, 2, 0, 0, -171⟩
  | 4 => ⟨34, 16, 0, 0, 0, 0, -34⟩
  | 5 => ⟨55, 59354, 10414, 1134, 70, 2, -987⟩
  | 6 => ⟨46, 1662, 230, 16, 0, 0, -198⟩
  | 7 => ⟨37, 58, 2, 0, 0, 0, -72⟩
  | 8 => ⟨58, 184382, 34974, 4330, 338, 16, -1154⟩
  | _ => ⟨49, 5654, 820, 66, 2, 0, -410⟩

def Row.eval (x : Row) (t : Nat) : Int :=
  x.c0 + x.c1 * binom t 1 + x.c2 * binom t 2 + x.c3 * binom t 3 + x.c4 * binom t 4

def Matches (f : Nat → Int) : Prop :=
  ∀ n, 1 ≤ n → n ≤ 117 → f n = sample n

set_option maxRecDepth 8192
set_option maxHeartbeats 5000000

theorem checkedEarly : ∀ i : Fin 19, delta 5 sample (49+i.val) = 0 := by
  decide +kernel

theorem checkedRows : ∀ r : Fin 10,
    31 ≤ (row r).b ∧ (row r).b ≤ 58 ∧ (row r).b % 10 = r.val ∧
    delta 0 sample (row r).b = (row r).c0 ∧
    delta 1 sample (row r).b = (row r).c1 ∧
    delta 2 sample (row r).b = (row r).c2 ∧
    delta 3 sample (row r).b = (row r).c3 ∧
    delta 4 sample (row r).b = (row r).c4 ∧
    delta 5 sample ((row r).b-10) = (row r).previous ∧ (row r).previous ≠ 0 ∧
    (∀ i : Fin 2, (row r).b+10*i.val < 49 →
       delta 5 sample ((row r).b+10*i.val) = 0) := by
  decide +kernel



theorem Matches.differences {f : Nat → Int} (h : Matches f)
    (d n : Nat) (lo : 1 ≤ n) (hi : n+10*d ≤ 117) :
    delta d f n = delta d sample n := by
  induction d generalizing n with
  | zero => exact h n lo (by omega)
  | succ d ih =>
    rw [delta, delta, ih (n+10) (by omega) (by omega), ih n lo (by omega)]

theorem Matches.early {f : Nat → Int} (h : Matches f) :
    ∀ n, 49 ≤ n → n < 68 → delta 5 f n = 0 := by
  intro n lo hi
  rw [h.differences 5 n (by omega) (by omega)]
  have ok := checkedEarly ⟨n-49, by omega⟩
  change delta 5 sample (49+(n-49)) = 0 at ok
  rw [show 49+(n-49)=n by omega] at ok
  exact ok

/-- Given the stated finite sample and the propagated tail recurrence,
all ten published rows apply on their own progressions. -/
theorem Matches.formula {f : Nat → Int} (h : Matches f)
    (tail : ∀ n, 49 ≤ n → delta 5 f n = 0) (r : Fin 10) (t : Nat) :
    f ((row r).b+10*t) = (row r).eval t := by
  obtain ⟨lo,hi,_,e0,e1,e2,e3,e4,_,_,bridge⟩ := checkedRows r
  have br : ∀ u, (row r).b+10*u < 49 → delta 5 f ((row r).b+10*u) = 0 := by
    intro u hu
    rw [h.differences 5 _ (by omega) (by omega)]
    exact bridge ⟨u, by omega⟩ hu
  have co : ∀ i, i ≤ 4 → delta i f (row r).b = delta i sample (row r).b :=
    fun i _ => h.differences i _ (by omega) (by omega)
  rw [quartic f _ br tail t, co 0 (by decide), co 1 (by decide),
      co 2 (by decide), co 3 (by decide), co 4 (by decide), e0,e1,e2,e3,e4]
  rfl

theorem Matches.sharp {f : Nat → Int} (h : Matches f) (r : Fin 10) :
    f ((row r).b-10) ≠
      (row r).c0 - (row r).c1 + (row r).c2 - (row r).c3 + (row r).c4 := by
  obtain ⟨lo,hi,_,e0,e1,e2,e3,e4,prev,nz,_⟩ := checkedRows r
  have bad : delta 5 f ((row r).b-10) ≠ 0 := by
    rw [h.differences 5 _ (by omega) (by omega), prev]
    exact nz
  have co : ∀ i, i ≤ 4 → delta i f (row r).b = delta i sample (row r).b :=
    fun i _ => h.differences i _ (by omega) (by omega)
  have last := (last_exception f _).mp bad
  rw [show (row r).b-10+10=(row r).b by omega, co 0 (by decide),
      co 1 (by decide), co 2 (by decide), co 3 (by decide), co 4 (by decide),
      e0,e1,e2,e3,e4] at last
  exact last

#print axioms Matches.early
#print axioms Matches.formula
#print axioms Matches.sharp



def byWidth (n : Nat) : Int :=
  let x := row ⟨n % 10, by omega⟩
  x.eval ((n-x.b)/10)

/-- Every n ≥ 49 lies on the verified forward part of its row. -/
theorem Matches.allWidths {f : Nat → Int} (h : Matches f)
    (tail : ∀ n, 49 ≤ n → delta 5 f n = 0) (n : Nat) (hn : 49 ≤ n) :
    f n = byWidth n := by
  let r : Fin 10 := ⟨n % 10, by omega⟩
  obtain ⟨_,hi,hr,_⟩ := checkedRows r
  change (row r).b % 10 = n % 10 at hr
  have width : (row r).b + 10*((n-(row r).b)/10) = n := by omega
  have ans := h.formula tail r ((n-(row r).b)/10)
  rw [width] at ans
  exact ans

/-- The extrapolation of the residue-eight polynomial at t=-1
fails at width 48, so the bound 49 cannot be decreased. -/
theorem Matches.width48 {f : Nat → Int} (h : Matches f) :
    f 48 = 154570 ∧
    let x := row 8
    x.b = 58 ∧ x.c0-x.c1+x.c2-x.c3+x.c4 = 153416 ∧ f 48 ≠ 153416 := by
  rw [h 48 (by decide) (by decide)]
  decide +kernel

#print axioms Matches.allWidths
#print axioms Matches.width48

end StripNewton

