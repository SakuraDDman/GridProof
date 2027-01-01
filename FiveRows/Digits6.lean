import Std
namespace Grid.Encoding.W6
def lane (x i : Nat) := (x >>> (32*i)) % 4294967296
theorem lane_and (x y i : Nat) : lane (x &&& y) i = lane x i &&& lane y i := by
  unfold lane
  rw [Nat.shiftRight_and_distrib]
  exact Nat.and_mod_two_pow (n:=32)
theorem lane_xor (x y i : Nat) : lane (x ^^^ y) i = lane x i ^^^ lane y i := by
  unfold lane
  rw [Nat.shiftRight_xor_distrib]
  exact Nat.xor_mod_two_pow (n:=32)

theorem lane_low (x i s b : Nat) (h : s+b ≤ 32) :
    lane (x >>> s) i % 2^b = lane x i / 2^s % 2^b := by
  unfold lane
  rw [← Nat.shiftRight_add,Nat.add_comm s,Nat.shiftRight_add,Nat.shiftRight_eq_div_pow (x >>> (32*i))]
  rw [Nat.mod_mod_of_dvd _ (show 2^b ∣ 4294967296 from Nat.pow_dvd_pow 2 (by omega : b ≤ 32))]
  rw [← Nat.mod_mul_right_div_self,← Nat.mod_mul_right_div_self ((x >>> (32*i)) % 4294967296) (2^s) (2^b)]
  rw [Nat.mod_mod_of_dvd _ (show 2^s * 2^b ∣ 4294967296 from by
    rw [← Nat.pow_add]; exact Nat.pow_dvd_pow 2 h)]

theorem lane_add (x y i : Nat) (h : ∀ j, j ≤ i → lane x j + lane y j < 4294967296) :
    lane (x+y) i = lane x i + lane y i := by
  have aux (j : Nat) (hj : j ≤ i) :
      (x+y) >>> (32*j) = (x >>> (32*j)) + (y >>> (32*j)) := by
    induction j with
    | zero => simp
    | succ j ih =>
      rw [Nat.mul_succ,Nat.shiftRight_add,ih (by omega),Nat.shiftRight_add,Nat.shiftRight_add]
      simp only [Nat.shiftRight_eq_div_pow]
      have g := h j (by omega)
      simp only [lane,Nat.shiftRight_eq_div_pow] at g
      rw [Nat.add_div (by decide : 0 < 2^32),if_neg (Nat.not_le.mpr g),Nat.add_zero]
  unfold lane
  rw [aux i (by omega),Nat.add_mod]
  exact Nat.mod_eq_of_lt (h i (by omega))

theorem lane_mul (x m i : Nat) (h : ∀ j, j ≤ i → lane x j * m < 4294967296) :
    lane (x*m) i = lane x i * m := by
  induction m generalizing i with
  | zero => simp [lane,Nat.shiftRight_eq_div_pow]
  | succ m ih =>
    have t (j : Nat) (hj : j ≤ i) : lane x j * m < 4294967296 := by
      have a := h j hj
      rw [Nat.mul_succ] at a
      omega
    rw [Nat.mul_succ,Nat.mul_succ,lane_add,ih i t]
    intro j hj
    have sub : lane (x*m) j = lane x j * m := by
      exact ih j (fun k hk => t k (by omega))
    rw [sub,← Nat.mul_succ]
    exact h j hj
end Grid.Encoding.W6

