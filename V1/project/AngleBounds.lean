import Marks
namespace Pack.Angle
def both (A W : Layer) (k : Nat) :=
  (word A k &&& fill 7776 8191) + (word W k &&& fill 7776 8191)
def testTop (A W : Layer) (xs : List (Nat × Nat)) (k : Nat) :=
  below (fill 7776 5712) (both A W k + 128 * marks k xs)

theorem field_scaled (xs : List (Nat × Nat)) (k i n : Nat) (hn : n ≤ 7) :
    field (2^n * marks k xs) i = if (k,i) ∈ xs then 2^n else 0 := by
  induction n generalizing i with
  | zero => simpa using field_marks k i xs
  | succ n ih =>
    rw [Nat.pow_succ',Nat.mul_assoc,Nat.two_mul,field_add]
    · rw [ih _ (by omega)]
      split <;> omega
    intro j hj
    rw [ih _ (by omega)]
    have := Nat.pow_le_pow_right (by decide : 0 < 2) hn
    rw [Nat.pow_succ'] at this
    split <;> omega

theorem field_both (A W : Layer) (k i : Nat) (hi : i<7776) :
    field (both A W k) i = read A k i + read W k i := by
  unfold both
  rw [field_add,field_and,field_and,field_fill _ _ _ (by decide) hi]
  · rfl
  intro j hj
  rw [field_and,field_and,field_fill _ _ _ (by decide) (by omega)]
  have a : field (word A k) j &&& 8191 ≤ 8191 := Nat.and_le_right
  have b : field (word W k) j &&& 8191 ≤ 8191 := Nat.and_le_right
  omega

theorem top {A W : Layer} {xs : List (Nat × Nat)} {x : Digits}
    (h : (List.range 1296).all (testTop A W xs) = true) (hx : Valid x)
    (cheap : price A x + price W x < 5712) : (hi x,lo x) ∈ xs := by
  obtain ⟨k,i⟩ := limits hx
  have b := List.all_eq_true.mp h _ (List.mem_range.mpr k)
  have u := below_sound i (u:=fill 7776 5712) (fun j hj => by
    rw [field_fill _ _ _ (by decide) hj]; decide) b
  have q (j : Nat) : field (128 * marks (hi x) xs) j =
      if (hi x,j) ∈ xs then 128 else 0 := field_scaled xs _ _ 7 (by decide)
  rw [field_fill _ _ _ (by decide) i,field_add,field_both _ _ _ _ i,q] at u
  · unfold price at cheap
    split at u <;> first | assumption | omega
  intro j hj
  rw [field_both _ _ _ _ (by omega),q]
  have a : read A (hi x) j ≤ 8191 := Nat.and_le_right
  have b' : read W (hi x) j ≤ 8191 := Nat.and_le_right
  split <;> omega

def testBot (A W : Layer) (k : Nat) :=
  (List.range 6).all fun u => (List.range 3).all fun x =>
    Pack.compare 7776 (stripe 1296 1)
      (word W k >>> (16*(1296*u))) 3383
      (word A k >>> (16*(1296*(u - min (need u) x)))) (17*x)

def drop (r : Digits) (x : Nat) (i : Nat) :=
  if i=8 then r 8 - min (need (r 8)) x else r i

theorem bottom {A W : Layer} {r : Digits} {x : Nat}
    (h : (List.range 1296).all (testBot A W) = true) (hr : Valid r) (hx : x<3) :
    price W r + 3383 ≤ price A (drop r x) + 17*x := by
  obtain ⟨k,_⟩ := limits hr
  have b := List.all_eq_true.mp h _ (List.mem_range.mpr k)
  have c := List.all_eq_true.mp b _ (List.mem_range.mpr (hr 8 (by decide)))
  have d := List.all_eq_true.mp c x (List.mem_range.mpr hx)
  let p := r 0 + 6*r 2 + 36*r 4 + 216*r 6
  have hp : p < 1296 := by have := valid_digits hr; unfold p; omega
  have m : field (stripe 1296 1) p = 65535 := by
    simpa using stripe_on 1296 1 0 p (by decide) hp
  have e := read_le (by decide) (by omega : 17*x<8192) (by omega : p < 7776) m d
  simp only [small,field_down] at e
  simp [price,read,small,lo,hi,drop]
  unfold p at e
  rw [Nat.add_comm (1296*r 8),Nat.add_comm (1296*(r 8-min (need (r 8)) x))] at e
  exact e
#print axioms top
#print axioms bottom
end Pack.Angle
