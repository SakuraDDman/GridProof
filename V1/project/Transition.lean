import Packed

namespace Pack
abbrev Layer := List (List (List (List Nat)))
def word (L : Layer) (k : Nat) :=
  ((((L.getD (k/216) []).getD (k/36%6) []).getD (k/6%6) []).getD (k%6) 0)
def read (L : Layer) (k i : Nat) := small (word L k) i
def base (x : Nat) := if x = 0 then 0 else if x = 1 then 3 else 5
def cell (d : Nat) := if d < 3 then 0 else if d < 5 then 1 else 2
def need (d : Nat) := d - base (cell d)
def stride (a : Nat) := 6^(a/2)
def highPlace (a : Nat) := 6^((a-1)/2)
def high (a k : Nat) := k / highPlace a % 6
def prev (a k d : Nat) :=
  if a = 0 then 0 else if a%2 = 0 then high a k else d
def here (a k d : Nat) :=
  if a%2 = 0 then d else high a k
def fixed (a k d c : Nat) :=
  let u := prev a k d
  base (cell u) + (need u - c)
def fresh (a k d c : Nat) :=
  base c + (2 - (c + cell (prev a k d) + cell (here a k d)))
def nextK (a k d c : Nat) :=
  let out := if a%2 = 0 then fixed a k d c else fresh a k d c
  if a = 0 then k else k - high a k * highPlace a + out * highPlace a
def nextD (a k d c : Nat) :=
  if a%2 = 0 then fresh a k d c else fixed a k d c
def allowed (a k d c : Nat) := a = 8 ∨ need (here a k d) ≤ c
instance (a k d c : Nat) : Decidable (allowed a k d c) := by
  unfold allowed; infer_instance
def pay (a k d c : Nat) :=
  if a = 8 then 4*c+(need (here a k d)-c) else 5*c

def localCheck (K a : Nat) (L R : Layer) (k d c : Nat) : Bool :=
  if allowed a k d c then
    let s := stride a
    let mask := stripe s (1296/s)
    Pack.compare 7776 mask (word L k >>> (16*(s*d))) 0
      (word R (nextK a k d c) >>> (16*(s*nextD a k d c))) (K*pay a k d c)
  else true

def checkWord (K a : Nat) (L R : Layer) (k : Nat) : Bool :=
  (List.range 6).all fun d => (List.range 3).all fun c => localCheck K a L R k d c

def check (K a : Nat) (L R : Layer) : Bool :=
  (List.range 1296).all (checkWord K a L R)

def checkCycle (K : Nat) (first last : Layer) : Bool :=
  (List.range 1296).all fun k =>
    Pack.compare 7776 (fill 7776 65535) (word last k) (19*K) (word first k) 0

theorem cycle_le {K k i : Nat} {L R : Layer}
    (hK : K ≤ 17) (ok : checkCycle K L R = true) (hk : k < 1296) (hi : i < 7776) :
    read R k i + 19*K ≤ read L k i := by
  have h := List.all_eq_true.mp ok k (List.mem_range.mpr hk)
  exact read_le (by omega) (by decide) hi (field_fill _ _ _ (by decide) hi) h

theorem one {K a k d c i : Nat} {L R : Layer} (hK : K ≤ 17)
    (ok : check K a L R = true)
    (hk : k < 1296) (hd : d < 6) (hc : c < 3) (ha : allowed a k d c)
    (hi : i < 7776)
    (hmask : field (stripe (stride a) (1296/stride a)) i = 65535) :
    read L k (i+stride a*d) ≤ read R (nextK a k d c) (i+stride a*nextD a k d c) +
      K*pay a k d c := by
  have chk := List.all_eq_true.mp ok k (List.mem_range.mpr hk)
  have chk' := List.all_eq_true.mp chk d (List.mem_range.mpr hd)
  have pass := List.all_eq_true.mp chk' c (List.mem_range.mpr hc)
  simp only [localCheck,if_pos ha] at pass
  have bound : K * pay a k d c < 8192 := by
    have b : here a k d < 6 := by
      unfold here high
      split
      · assumption
      · exact Nat.mod_lt _ (by decide)
    have p : pay a k d c ≤ 13 := by unfold pay need; split <;> omega
    exact Nat.lt_of_le_of_lt (Nat.mul_le_mul hK p) (by decide)
  have u := read_le (by decide) bound hi hmask pass
  simp only [small,field_down,Nat.add_zero] at u
  unfold read small
  rw [Nat.add_comm i (stride a*d),Nat.add_comm i (stride a*nextD a k d c)]
  exact u

#print axioms cycle_le
#print axioms one
end Pack

