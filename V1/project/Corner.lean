import Bridge

/- Corner scan. Cells are indexed from one, with zero padding. -/
namespace RectangleAudit.Corner
open StripGeneral.Rectangle
set_option maxHeartbeats 1000000
variable {m n : ℕ}

def col (xs : List (Col m)) : ℕ → Col m
  | 0 => blank m
  | j+1 => xs[j]?.getD (blank m)

theorem atColumn {a : Col m} {xs : List (Col m)} (h : LegalFrom a xs)
    (j : ℕ) (hj : j < xs.length) :
    Cross (if j = 0 then a else col xs j) (col xs (j+1)) (col xs (j+2)) := by
  induction xs generalizing a j with
  | nil => simp at hj
  | cons b bs ih =>
    rw [LegalFrom] at h
    cases j with
    | zero =>
      cases bs <;> simpa [col,List.headD] using h.1
    | succ j =>
      have h' := ih h.2 j (by simpa using hj)
      cases j <;> simpa [col] using h'

def cell (b : Board m n) : ℕ → ℕ → ℕ
  | 0, _ => 0
  | i+1, j => value (col (List.ofFn b) j) i

theorem cell_le (b : Board m n) (i j : ℕ) : cell b i j ≤ 2 := by
  cases i with
  | zero => simp [cell]
  | succ i =>
    simp only [cell,value]
    split
    · exact Nat.le_of_lt_succ (Fin.isLt _)
    · omega

theorem cross (b : Board m n) (hb : Legal b) (i j : ℕ)
    (hi : i < m) (hj : j < n) :
    2 ≤ cell b (i+1) (j+1) + cell b i (j+1) + cell b (i+2) (j+1)
      + cell b (i+1) j + cell b (i+1) (j+2) := by
  have a := atColumn (xs:=List.ofFn b) (a:=blank m) hb j (by simpa using hj)
  have k : (if j = 0 then blank m else col (List.ofFn b) j) = col (List.ofFn b) j := by
    cases j <;> simp [col]
  rw [k] at a
  have u := a ⟨i,hi⟩
  apply u.trans; apply le_of_eq
  cases i <;> simp [cell,value,hi] <;> ac_rfl

-- R counts the residual after north and east. L counts it after south and west.
def R (b : Board m n) (i j : ℕ) :=
  2 - (cell b (i+1) (j+1) + cell b i (j+1) + cell b (i+1) (j+2))

def L (b : Board m n) (i j : ℕ) :=
  2 - (cell b (i+1) (j+1) + cell b (i+2) (j+1) + cell b (i+1) j)

theorem compatible_iff (b : Board m n) (i j : ℕ) :
    R b i j + L b i j ≤ 2 - cell b (i+1) (j+1) ↔
    2 ≤ cell b (i+1) (j+1) + cell b i (j+1) + cell b (i+2) (j+1)
      + cell b (i+1) j + cell b (i+1) (j+2) := by
  unfold L R
  omega

theorem digit (v g : ℕ) (h : v + g ≤ 2) :
    (v = 0 ∧ g = 0) ∨ (v = 0 ∧ g = 1) ∨ (v = 0 ∧ g = 2) ∨
    (v = 1 ∧ g = 0) ∨ (v = 1 ∧ g = 1) ∨ (v = 2 ∧ g = 0) := by omega

theorem digits (b : Board m n) (i j : ℕ) :
    cell b (i+1) (j+1) + R b i j ≤ 2 ∧ cell b (i+1) (j+1) + L b i j ≤ 2 := by
  have := cell_le b (i+1) (j+1)
  unfold R L
  omega


-- For a 9-cell strip, h ignores the tenth neighbor. Its actual first
-- state has g = h - a. The minimum corner requirement is h - g.
def req (h a : ℕ) := h - (h - a)

theorem boundary (v h a : ℕ) (hh : v + h ≤ 2) :
    req h a = min h a ∧ req h a ≤ a ∧ v + req h a ≤ 2 ∧
    (∀ g, g ≤ h → h - g = req h a → g = h - a) := by
  unfold req
  refine ⟨by omega,by omega,by omega,?_⟩
  intro g hg he
  omega

-- Increasing diagonal length: the previous diagonal is one step NE.
-- When placing the new cell to the south of u, its west supplier has
-- already been placed, so the carried demand is exactly this subtraction.
theorem carry (b : Board m n) (hb : Legal b) (i j : ℕ)
    (hi : i < m) (hj : j < n) :
    R b i j - cell b (i+1) j ≤ cell b (i+2) (j+1) ∧
    L b i j - cell b i (j+1) ≤ cell b (i+1) (j+2) := by
  have := cross b hb i j hi hj
  unfold R L
  omega

-- At the edge of the square, the other neighbor is not a shared cell.
-- Test the declared outside demand instead of carrying a second residual.
theorem end_forward (b : Board m n) (hb : Legal b) (i : ℕ)
    (hi : i < m) (hn : 9 ≤ n) (h : ℕ) (hh : cell b (i+2) 10 + h ≤ 2) :
    max (R b i 8 - cell b (i+1) 8) (req h (cell b (i+2) 9)) ≤ cell b (i+2) 9 := by
  exact max_le (carry b hb i 8 hi (by omega)).1 (boundary _ _ _ hh).2.1

-- On the last cell of a shrinking diagonal, store capacity rather than demand.
theorem capacity (v u h : ℕ) (hh : v + h ≤ 2) :
    req h u ≤ min u (2-v) ∧
    (∀ d, v + d ≤ 2 → (d ≤ min u (2-v) ↔ d ≤ u)) := by
  unfold req
  refine ⟨by omega,?_⟩
  intro g hg
  omega

theorem end_backward (b : Board m n) (hb : Legal b) (j : ℕ)
    (hj : j < n) (hm : 9 ≤ m) (h : ℕ) (hh : cell b 10 (j+1) + h ≤ 2) :
    R b 8 j - cell b 9 j ≤ cell b 10 (j+1) ∧
    req h (cell b 9 (j+1)) ≤ min (cell b 9 (j+1)) (2-cell b 10 (j+1)) := by
  exact ⟨(carry b hb 8 j (by omega) hj).1,(capacity _ _ _ hh).1⟩

-- Complement lookup on shared cells, prefix minimum on outside demands,
-- and suffix minimum on already supplied capacities.
theorem lookup (v p q : ℕ) (h : v+p ≤ 2) :
    q ≤ 2-v-p ↔ p+q ≤ 2-v := by omega

theorem grow (b : Board m n) (hb : Legal b) (i j : ℕ)
    (hi : i < m) (hj : j < n) :
    L b i j ≤ 2 - cell b (i+1) (j+1) - R b i j ∧
    R b i j ≤ 2 - cell b (i+1) (j+1) - L b i j := by
  have := (compatible_iff b i j).mpr (cross b hb i j hi hj)
  omega

-- Cost ledger. Offsets are signed column minus row, indices zero-based.
def square := (Finset.range 9) ×ˢ (Finset.range 9)
abbrev Pos := ℕ × ℕ
def offset (p : Pos) := (p.2:ℤ) - (p.1:ℤ)
def pay (b : Board m n) (p : Pos) : ℤ := 85 * cell b (p.1+1) (p.2+1)
def total (b : Board m n) := ∑ p ∈ square, pay b p
def front (b : Board m n) (k : ℤ) :=
  ∑ p ∈ square, if k < offset p then pay b p else 0
def back (b : Board m n) (k : ℤ) :=
  ∑ p ∈ square, if offset p ≤ k then pay b p else 0
def diag (b : Board m n) (k : ℤ) :=
  ∑ p ∈ square, if offset p = k then pay b p else 0

theorem split (b : Board m n) (k : ℤ) : front b k + back b k = total b := by
  unfold front back total
  rw [← Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro p _
  split <;> split <;> omega

theorem advance (b : Board m n) (k : ℤ) :
    front b (k-1) = front b k + diag b k := by
  unfold front diag
  rw [← Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro p _
  split <;> split <;> split <;> omega

theorem join (b : Board m n) (k : ℤ) (seedA seedB : ℤ) :
    (front b (k-1) + seedA) + (back b k + seedB) - diag b k - 3060 =
      total b + seedA + seedB - 3060 := by
  have := split b k
  rw [advance]
  omega



/- A semantic splice on the square with its one-cell halo. The halo is
   included only to make its supplied values unambiguous at endpoints. -/
def Fits (b c : Board m n) (k : ℤ) : Prop :=
  (∀ i j : ℕ, i ≤ 10 → j ≤ 10 → (j:ℤ)-i = k → cell b i j = cell c i j) ∧
  (∀ i j : ℕ, i < 9 → j < 9 → (j:ℤ)-i = k →
    R b i j + L c i j ≤ 2 - cell b (i+1) (j+1))

theorem fits_self (b : Board m n) (hb : Legal b) (hm : 9 ≤ m) (hn : 9 ≤ n)
    (k : ℤ) : Fits b b k := by
  refine ⟨fun _ _ _ _ _ => rfl,?_⟩
  intro i j hi hj _
  exact (compatible_iff b i j).mpr (cross b hb i j (by omega) (by omega))

def splice (b c : Board m n) (k : ℤ) (i j : ℕ) :=
  if k ≤ (j:ℤ)-i then cell b i j else cell c i j

theorem splice_legal (b c : Board m n) (hb : Legal b) (hc : Legal c)
    (hm : 9 ≤ m) (hn : 9 ≤ n) (k : ℤ) (h : Fits b c k)
    (i j : ℕ) (hi : i < 9) (hj : j < 9) :
    2 ≤ splice b c k (i+1) (j+1) + splice b c k i (j+1)
      + splice b c k (i+2) (j+1) + splice b c k (i+1) j
      + splice b c k (i+1) (j+2) := by
  have ne (y x : ℕ) (he : k ≤ (x:ℤ)-y) : splice b c k y x = cell b y x :=
    if_pos he
  have sw (y x : ℕ) (hy : y ≤ 10) (hx : x ≤ 10) (he : (x:ℤ)-y ≤ k) :
      splice b c k y x = cell c y x := by
    unfold splice
    split
    · exact h.1 _ _ hy hx (by omega)
    · rfl
  rcases lt_trichotomy ((j:ℤ)-i) k with lt | eq | gt
  · rw [sw _ _ (by omega) (by omega) (by omega),sw _ _ (by omega) (by omega) (by omega),
        sw _ _ (by omega) (by omega) (by omega),sw _ _ (by omega) (by omega) (by omega),
        sw _ _ (by omega) (by omega) (by omega)]
    exact cross c hc i j (by omega) (by omega)
  · rw [ne _ _ (by omega),ne _ _ (by omega),sw _ _ (by omega) (by omega) (by omega),
        sw _ _ (by omega) (by omega) (by omega),ne _ _ (by omega)]
    have he := h.1 (i+1) (j+1) (by omega) (by omega) (by omega)
    have hh := h.2 i j hi hj eq
    unfold R L at hh
    omega
  · rw [ne _ _ (by omega),ne _ _ (by omega),ne _ _ (by omega),ne _ _ (by omega),
        ne _ _ (by omega)]
    exact cross b hb i j (by omega) (by omega)

-- The two scalar lookup directions are dual. Prefix means all smaller
-- demands are included, suffix means all larger capacities are included.
def prefMin (f : ℕ → ℤ) (u : ℕ) := (Finset.range (u+1)).inf'
  (by exact ⟨0,by simp⟩) f

theorem pref_safe (f : ℕ → ℤ) (u d : ℕ) (hd : d ≤ u) : prefMin f u ≤ f d :=
  Finset.inf'_le _ (Finset.mem_range.mpr (by omega))

def suffMin (f : ℕ → ℤ) (v d : ℕ) :=
  prefMin (fun r => f (2-v-r)) (2-v-d)

theorem suff_safe (f : ℕ → ℤ) (v d u : ℕ) (hv : u+v ≤ 2) (hd : d ≤ u) :
    suffMin f v d ≤ f u := by
  have h := pref_safe (fun r => f (2-v-r)) (2-v-d) (2-v-u) (by omega)
  simpa only [suffMin,show 2-v-(2-v-u)=u by omega] using h

theorem diag_lookup (b : Board m n) (hb : Legal b) (hm : 9 ≤ m) (hn : 9 ≤ n)
    (i j : ℕ) (hi : i < 9) (hj : j < 9) (f : ℕ → ℤ) :
    prefMin f (2 - cell b (i+1) (j+1) - R b i j) ≤ f (L b i j) :=
  pref_safe _ _ _ (grow b hb i j (by omega) (by omega)).1



theorem start (b : Board m n) : front b 8 = 0 := by
  apply Finset.sum_eq_zero
  intro p hp
  simp only [square,Finset.mem_product,Finset.mem_range] at hp
  exact if_neg (by unfold offset; omega)

theorem finish (b : Board m n) : front b (-9) = total b := by
  apply Finset.sum_congr rfl
  intro p hp
  simp only [square,Finset.mem_product,Finset.mem_range] at hp
  exact if_pos (by unfold offset; omega)

theorem mixed_price (b c : Board m n) (k : ℤ) (h : Fits b c k) :
    (∑ p ∈ square, (85:ℤ) * splice b c k (p.1+1) (p.2+1)) =
    front b k + back c k := by
  unfold front back
  rw [← Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro p hp
  simp only [square,Finset.mem_product,Finset.mem_range] at hp
  unfold pay splice offset
  split
  · split
    · rw [if_neg (by omega),add_zero]
    · rw [if_pos (by omega),zero_add,h.1 _ _ (by omega) (by omega) (by omega)]
  · rw [if_neg (by omega),if_pos (by omega),zero_add]

-- An ideal independent finite minimum. The entry exists for every legal
-- input, since the original board is always a candidate on the other side.
noncomputable section
open Classical

def candidates (b : Board m n) (k : ℤ) := (feasible m n).filter (fun c => Fits b c k)

theorem candidate (b : Board m n) (hb : Legal b) (hm : 9 ≤ m) (hn : 9 ≤ n)
    (k : ℤ) : b ∈ candidates b k :=
  Finset.mem_filter.mpr ⟨Finset.mem_filter.mpr ⟨Finset.mem_univ _,hb⟩,
    fits_self b hb hm hn k⟩

def suffix (b : Board m n) (hb : Legal b) (hm : 9 ≤ m) (hn : 9 ≤ n)
    (seed : Board m n → ℤ) (k : ℤ) :=
  (candidates b k).inf' ⟨b,candidate b hb hm hn k⟩ (fun c => back c k + seed c)

theorem suffix_safe (b : Board m n) (hb : Legal b) (hm : 9 ≤ m) (hn : 9 ≤ n)
    (seed : Board m n → ℤ) (k : ℤ) :
    suffix b hb hm hn seed k ≤ back b k + seed b :=
  Finset.inf'_le _ (candidate b hb hm hn k)

-- A trace tests before charging the next diagonal. At a merge the
-- incoming price can only drop. An arbitrary incumbent models that drop.
def scan (b : Board m n) (lower incumbent : ℤ → ℤ) (limit first : ℤ) : ℕ → Option ℤ
  | 0 => some first
  | t+1 => do
    let p ← scan b lower incumbent limit first t
    let k := 8 - (t:ℤ)
    if p + lower k ≤ limit then
      some (min (incumbent k) (p + diag b k))
    else none

theorem scan_safe (b : Board m n) (lower incumbent : ℤ → ℤ)
    (limit first seed : ℤ) (hprice : first + total b + seed ≤ limit)
    (hlo : ∀ k : ℤ, -8 ≤ k → k ≤ 8 → lower k ≤ back b k + seed)
    (t : ℕ) (ht : t ≤ 17) :
    ∃ p, scan b lower incumbent limit first t = some p ∧
      p ≤ first + front b (8-(t:ℤ)) := by
  induction t with
  | zero => exact ⟨first,rfl,by simp [start]⟩
  | succ t ih =>
    obtain ⟨p,eq,hp⟩ := ih (by omega)
    let k := 8-(t:ℤ)
    change p ≤ first + front b k at hp
    have hs := split b k
    have hl := hlo k (by omega) (by omega)
    have keep : p + lower k ≤ limit := by omega
    refine ⟨min (incumbent k) (p + diag b k),?_,?_⟩
    · rw [scan,eq]
      change (if p + lower k ≤ limit then some _ else none) = _
      rw [if_pos keep]
    · rw [show 8-((t+1:ℕ):ℤ)=k-1 by omega,advance]
      exact le_trans (min_le_right _ _) (by omega)

theorem retained (b : Board m n) (hb : Legal b) (hm : 9 ≤ m) (hn : 9 ≤ n)
    (seed : Board m n → ℤ) (incumbent : ℤ → ℤ) (first cap : ℤ)
    (hc : first + total b + seed b - 3060 ≤ cap) :
    ∃ p, scan b (suffix b hb hm hn seed) incumbent (cap + 3060) first 17 = some p ∧
      p + seed b - 3060 ≤ cap := by
  obtain ⟨p,he,hp⟩ := scan_safe b _ incumbent (cap + 3060) first (seed b)
    (by omega) (fun k _ _ => suffix_safe b hb hm hn seed k) 17 (by decide)
  rw [show 8 - ((17:ℕ):ℤ) = -9 by decide,finish] at hp
  exact ⟨p,he,by omega⟩

end


-- Interface used by seedIndex. A fixed value v has respectively 3,2,1
-- possible demand digits. The external g is recovered as cap - demand.
def base (v : ℕ) : ℕ := if v = 0 then 0 else if v = 1 then 3 else 5

theorem base_unique {v d w e : ℕ} (hv : v+d ≤ 2) (hw : w+e ≤ 2)
    (he : base v + d = base w + e) : v = w ∧ d = e := by
  unfold base at he
  rcases digit v d hv with ⟨rfl,rfl⟩|⟨rfl,rfl⟩|⟨rfl,rfl⟩|⟨rfl,rfl⟩|⟨rfl,rfl⟩|⟨rfl,rfl⟩ <;>
    rcases digit w e hw with ⟨rfl,rfl⟩|⟨rfl,rfl⟩|⟨rfl,rfl⟩|⟨rfl,rfl⟩|⟨rfl,rfl⟩|⟨rfl,rfl⟩ <;>
    simp_all

def symbol (s : State 9) (i : Fin 9) :=
  base (s.last i).val + (cap s.last i - s.need i)

theorem symbol_bound (s : State 9) (i : Fin 9) : symbol s i < 6 := by
  have := cap_le s.last i
  unfold symbol base
  split <;> try split <;> omega
  all_goals omega

def encode (s : State 9) : List (Fin 9) → ℕ
  | [] => 0
  | i::is => symbol s i + 6 * encode s is

theorem encode_eq (s t : State 9) (l : List (Fin 9)) (he : encode s l = encode t l) :
    ∀ i ∈ l, symbol s i = symbol t i := by
  induction l with
  | nil => simp
  | cons i is ih =>
    rw [encode,encode] at he
    have hs := symbol_bound s i
    have ht := symbol_bound t i
    intro j hj
    rcases List.mem_cons.mp hj with rfl | hj
    · omega
    · exact ih (by omega) j hj

theorem seed_injective (s t : State 9)
    (he : encode s (List.finRange 9) = encode t (List.finRange 9)) : s = t := by
  have eq (i : Fin 9) :
      (s.last i).val = (t.last i).val ∧
      cap s.last i - s.need i = cap t.last i - t.need i := by
    have hs := cap_le s.last i
    have ht := cap_le t.last i
    exact base_unique (by omega) (by omega) (encode_eq s t _ he i (by simp))
  have hl : s.last = t.last := funext fun i => Fin.ext (eq i).1
  have hn : s.need = t.need := by
    funext i
    have hd := (eq i).2
    have hs := s.valid i
    have ht := t.valid i
    rw [hl] at hs hd
    omega
  cases s
  cases t
  simp_all

def band (b : Board m n) (j : ℕ) : Col 9 :=
  fun i => ⟨cell b (i.val+1) j,Nat.lt_succ_of_le (cell_le _ _ _)⟩

def horizontal (b : Board m n) := stateOf (band b 9) (band b 10)

theorem horizontal_bound (b : Board m n) (i : Fin 9) :
    cap (horizontal b).last i - (horizontal b).need i ≤ cell b (i.val+1) 9 := by
  change cap (band b 10) i - (cap (band b 10) i - cell b (i.val+1) 9) ≤ _
  omega


-- Coordinates for the two actual loops of triangle and backward.
-- In the growing triangle d runs from 0 to 8, with i from 0 to d.
def carried (b : Board m n) (i j : ℕ) :=
  if i = 0 then 0 else R b (i-1) j - cell b i j

theorem growing_layer (b : Board m n) (hb : Legal b) (hm : 9 ≤ m) (hn : 9 ≤ n)
    (d i : ℕ) (hd : d ≤ 8) (hi : i ≤ d) :
    let j := 8-d+i
    let h := cap (band b 10) ⟨i,by omega⟩
    max (carried b i j) (if i = d then req h (cell b (i+1) 9) else 0)
        ≤ cell b (i+1) (j+1) ∧
      L b i j ≤ 2 - cell b (i+1) (j+1) - R b i j ∧
      offset (i,j) = 8-(d:ℤ) := by
  dsimp only
  refine ⟨max_le ?_ ?_,(grow b hb i (8-d+i) (by omega) (by omega)).1,?_⟩
  · unfold carried
    split
    · omega
    · have h := (carry b hb (i-1) (8-d+i) (by omega) (by omega)).1
      rwa [show i-1+1=i by omega,show i-1+2=i+1 by omega] at h
  · split
    · rw [show 8-d+i+1=9 by omega]
      unfold req
      omega
    · omega
  · unfold offset
    omega

-- The shrinking loop runs d from 8 down to 0. Its last item is an
-- exterior value and is not charged as a square cell.
def vertical (b : Board m n) (i : ℕ) : Col 9 :=
  fun j => ⟨cell b i (j.val+1),Nat.lt_succ_of_le (cell_le _ _ _)⟩

theorem shrinking_layer (b : Board m n) (hb : Legal b) (hm : 9 ≤ m) (hn : 9 ≤ n)
    (d j : ℕ) (hd : d ≤ 8) (hj : j ≤ d) :
    let i := 8-d+j
    let h := cap (vertical b 10) ⟨j,by omega⟩
    R b i j - cell b (i+1) j ≤ cell b (i+2) (j+1) ∧
      (j < d → L b (i+1) j ≤ 2 - cell b (i+2) (j+1) - R b (i+1) j ∧
        offset (i+1,j) = (d:ℤ)-9) ∧
      (j = d → i+2 = 10 ∧ req h (cell b 9 (j+1)) ≤
        min (cell b 9 (j+1)) (2 - cell b 10 (j+1))) := by
  dsimp only
  refine ⟨(carry b hb (8-d+j) j (by omega) (by omega)).1,?_,?_⟩
  · intro lt
    refine ⟨(grow b hb (8-d+j+1) j (by omega) (by omega)).1,?_⟩
    unfold offset
    omega
  · intro eq
    have hv := cap_le (vertical b 10) ⟨j,by omega⟩
    refine ⟨by omega,(capacity _ _ _ ?_).1⟩
    exact Nat.add_comm _ _ ▸ hv


-- The reverse scan may be oriented with its queried interface on the
-- right and its seed on the bottom. The latter is a first strip state.
def lastSeed (b : Board m n) := stateOf (vertical b 9) (vertical b 10)

def seedPrice (H : State 9 → ℤ) (s : State 9) :=
  17 * (5 * (weight s.last : ℤ) - ((s.last ⟨8,by decide⟩).val : ℤ) - 19) + H s

def exposed (b : Board m n) (s : State 9) :=
  s.last = vertical b 10 ∧
  ∀ i : Fin 9, cap s.last i - s.need i ≤
    min (cell b 9 (i.val+1)) (2 - cell b 10 (i.val+1))

theorem expand_seed (b : Board m n) : exposed b (lastSeed b) := by
  refine ⟨rfl,fun i => ?_⟩
  change req (cap (vertical b 10) i) (cell b 9 (i.val+1)) ≤ _
  apply (capacity _ _ _ ?_).1
  exact Nat.add_comm _ _ ▸ cap_le (vertical b 10) i

-- Here best is in unshifted units, i.e. J+3060. The bound argument
-- needs no optimality hypothesis on best. It also allows a cheaper
-- incumbent at each interface reached by the given board.
theorem recoverable (b : Board m n) (hb : Legal b) (hm : 9 ≤ m) (hn : 9 ≤ n)
    (H : State 9 → ℤ) (incumbent : ℤ → ℤ) (best slack : ℤ)
    (hc : total b + seedPrice H (lastSeed b) - best ≤ slack) :
    exposed b (lastSeed b) ∧
    (∀ s, encode s (List.finRange 9) = encode (lastSeed b) (List.finRange 9) →
      s = lastSeed b) ∧
    ∃ paid, scan b (suffix b hb hm hn (fun c => seedPrice H (lastSeed c)))
      incumbent (best + slack) 0 17 = some paid ∧
      paid + seedPrice H (lastSeed b) - best ≤ slack := by
  refine ⟨expand_seed b,fun s => seed_injective s _,?_⟩
  obtain ⟨p,he,hp⟩ := retained b hb hm hn
    (fun c => seedPrice H (lastSeed c)) incumbent 0 (best + slack - 3060) (by omega)
  rw [show best+slack-3060+3060 = best+slack by omega] at he
  exact ⟨p,he,by omega⟩

#print axioms cross
#print axioms grow
#print axioms carry
#print axioms splice_legal
#print axioms mixed_price
#print axioms join
#print axioms retained
#print axioms seed_injective
#print axioms horizontal_bound
#print axioms growing_layer
#print axioms shrinking_layer
#print axioms diag_lookup
#print axioms suff_safe
#print axioms recoverable
end RectangleAudit.Corner
