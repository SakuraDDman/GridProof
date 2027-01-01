import Marks
namespace Pack.Band13
def value (x i : Nat) := field x i &&& 32767
def val (L : Layer) (x : Digits) := value (word L (hi x)) (lo x)
def plus (x a : Nat) := (x &&& fill 7776 32767) + fill 7776 a
theorem added {x a i : Nat} (ha : a < 32768) (hi : i < 7776) :
    field (plus x a) i = value x i + a := by
  unfold plus value
  rw [field_add,field_and,field_fill _ _ _ (by decide) hi,field_fill _ _ _ (by omega) hi]
  intro j hj
  rw [field_and,field_fill _ _ _ (by decide) (by omega),field_fill _ _ _ (by omega) (by omega)]
  have : field x j &&& 32767 ≤ 32767 := Nat.and_le_right
  omega
theorem bounded (x i : Nat) : value x i ≤ 32767 := Nat.and_le_right
def test (mask x y a : Nat) := below (plus x 0 &&& mask) (plus y a &&& mask)
theorem compare {mask x y a i : Nat} (ha : a < 32768) (hi : i < 7776)
    (hm : field mask i = 65535) (h : test mask x y a = true) :
    value x i ≤ value y i + a := by
  have q (j : Nat) (hj : j < 7776) : field (plus x 0 &&& mask) j < 32768 := by
    rw [field_and,added (by decide) hj,Nat.add_zero]
    exact Nat.lt_succ_of_le (Nat.le_trans Nat.and_le_left (bounded x j))
  have z := below_sound hi q h
  have read (w : Nat) : field (w &&& mask) i = field w i := by
    rw [field_and,hm]
    exact Nat.and_two_pow_sub_one_of_lt_two_pow (n:=16) (Nat.mod_lt _ (by decide))
  rw [read,read,added (by decide) hi,added ha hi,Nat.add_zero] at z
  exact z

def w (i : Nat) := [1500,1500,1500,1481,1393,1181,750,319,107].getD i 0
def pay (i u c : Nat) := w i * c + if i=8 then 19*(need u - c) else 0
def localOK (a : Nat) (L R : Layer) (k d c : Nat) : Bool :=
  if allowed a k d c then
    let s := stride a
    test (stripe s (1296/s)) (word L k >>> (16*(s*d)))
      (word R (nextK a k d c) >>> (16*(s*nextD a k d c))) (pay a (here a k d) c)
  else true
def check (a : Nat) (L R : Layer) :=
  (List.range 1296).all fun k =>
    (List.range 6).all fun d => (List.range 3).all fun c => localOK a L R k d c
theorem one {a k d c i : Nat} {L R : Layer} (ha' : a < 9)
    (ok : check a L R = true)
    (hk : k < 1296) (hd : d < 6) (hc : c < 3) (ha : allowed a k d c)
    (hi : i < 7776)
    (hmask : field (stripe (stride a) (1296/stride a)) i = 65535) :
    value (word L k) (i+stride a*d) ≤ value (word R (nextK a k d c)) (i+stride a*nextD a k d c) +
      pay a (here a k d) c := by
  have chk := List.all_eq_true.mp ok k (List.mem_range.mpr hk)
  have chk' := List.all_eq_true.mp chk d (List.mem_range.mpr hd)
  have pass := List.all_eq_true.mp chk' c (List.mem_range.mpr hc)
  simp only [localOK,if_pos ha] at pass
  have bound : pay a (here a k d) c < 32768 := by
    have b : here a k d < 6 := by
      unfold here high
      split
      · assumption
      · exact Nat.mod_lt _ (by decide)
    have u : w a ≤ 1500 := by
      rcases nine ha' with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl <;> decide
    have := Nat.mul_le_mul u (Nat.le_of_lt hc)
    unfold pay need
    split <;> omega
  have z := compare bound hi hmask pass
  simp only [value,field_down] at z
  unfold value
  rw [Nat.add_comm i (stride a*d),Nat.add_comm i (stride a*nextD a k d c)]
  exact z
#print axioms one
end Pack.Band13

