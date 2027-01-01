import Std
namespace Pack
def unit (w m : Nat) := (((1:Nat) <<< (w*m)) - 1) / (((1:Nat) <<< w) - 1)
def tile (w m v : Nat) := unit w m * v
def nth (w x i : Nat) := x / (2^w)^i % 2^w
def field (x i : Nat) := nth 16 x i
def fill (m v : Nat) := tile 16 m v
def small (x i : Nat) := field x i &&& 8191

theorem change_base (w m : Nat) :
    unit w m = ((2^w)^m - 1) / (2^w - 1) := by
  simp only [unit,Nat.shiftLeft_eq,Nat.one_mul,Nat.pow_mul]

theorem unit_exact (w m : Nat) :
    unit w m * (2^w - 1) = (2^w)^m - 1 := by
  rw [change_base]
  apply Nat.div_mul_cancel
  induction m with
  | zero => simp
  | succ m ih =>
    have p : 0 < (2^w)^m := Nat.pow_pos (Nat.pow_pos (by decide))
    rw [Nat.pow_succ,show (2^w)^m * 2^w - 1 = (2^w)^m*(2^w-1) + ((2^w)^m-1) by
      rw [Nat.mul_sub,Nat.mul_one]
      have := Nat.mul_le_mul_left ((2^w)^m) (show 1 ≤ 2^w from Nat.pow_pos (by decide))
      rw [Nat.mul_one] at this
      omega]
    exact Nat.dvd_add (Nat.dvd_mul_left _ _) ih

theorem tile_succ (w m v : Nat) (hw : 0 < w) :
    tile w (m+1) v = v + 2^w * tile w m v := by
  have p : 1 < 2^w := Nat.one_lt_two_pow (by omega)
  have e : unit w (m+1) = 1 + 2^w * unit w m := by
    apply Nat.eq_of_mul_eq_mul_right (show 0 < 2^w-1 by omega)
    rw [unit_exact,Nat.add_mul,Nat.one_mul,Nat.mul_assoc,unit_exact,
      Nat.pow_succ',Nat.mul_sub,Nat.mul_one]
    have := Nat.mul_le_mul_left (2^w) (show 1 ≤ (2^w)^m from Nat.pow_pos (by omega))
    rw [Nat.mul_one] at this
    omega
  unfold tile
  rw [e,Nat.add_mul,Nat.one_mul,Nat.mul_assoc]

theorem nth_succ (w x i : Nat) : nth w x (i+1) = nth w (x / 2^w) i := by
  rw [nth,nth,Nat.div_div_eq_div_mul,Nat.pow_succ']

theorem tile_nth (w m v i : Nat) (hw : 0 < w) (hv : v < 2^w) (hi : i < m) :
    nth w (tile w m v) i = v := by
  induction i generalizing m with
  | zero =>
    cases m with
    | zero => omega
    | succ m =>
      rw [tile_succ _ _ _ hw,nth,Nat.pow_zero,Nat.div_one,Nat.add_mul_mod_self_left,
        Nat.mod_eq_of_lt hv]
  | succ i ih =>
    cases m with
    | zero => omega
    | succ m =>
      rw [tile_succ _ _ _ hw,nth_succ,Nat.add_mul_div_left _ _ (by omega),
        Nat.div_eq_of_lt hv,Nat.zero_add]
      exact ih _ (by omega)

theorem tile_lt (w m v : Nat) (hv : v < 2^w) : tile w m v < (2^w)^m := by
  have e := Nat.mul_le_mul_left (unit w m) (show v ≤ 2^w-1 by omega)
  rw [unit_exact] at e
  have p : 0 < (2^w)^m := Nat.pow_pos (Nat.pow_pos (by decide))
  unfold tile
  omega

theorem field_fill (m v i : Nat) (hv : v < 65536) (hi : i < m) :
    field (fill m v) i = v :=
  tile_nth _ _ _ _ (by decide) hv hi

theorem field_and (x y i : Nat) :
    field (x &&& y) i = field x i &&& field y i := by
  simp only [field,nth,← Nat.pow_mul,Nat.and_div_two_pow,Nat.and_mod_two_pow]

theorem field_down (x i j : Nat) :
    field (x >>> (16*j)) i = field x (j+i) := by
  simp only [field,nth,Nat.shiftRight_eq_div_pow,Nat.div_div_eq_div_mul,
    Nat.pow_add,Nat.pow_mul]

theorem field_add (x y i : Nat)
    (h : ∀ j ≤ i, field x j + field y j < 65536) :
    field (x+y) i = field x i + field y i := by
  have z := h 0 (by omega)
  simp only [field,nth,Nat.pow_zero,Nat.div_one] at z
  change x % 65536 + y % 65536 < 65536 at z
  induction i generalizing x y with
  | zero =>
    simp only [field,nth,Nat.pow_zero,Nat.div_one]
    change (x+y) % 65536 = x % 65536 + y % 65536
    rw [Nat.add_mod,Nat.mod_eq_of_lt z]
  | succ i ih =>
    have d : (x + y) / 65536 = x / 65536 + y / 65536 := by
      have a := Nat.div_add_mod x 65536
      have b := Nat.div_add_mod y 65536
      omega
    have hh (j : Nat) (hj : j ≤ i) :
        field (x/65536) j + field (y/65536) j < 65536 := by
      have a := h (j+1) (by omega)
      simp only [field,nth_succ] at a
      exact a
    simp only [field,nth_succ,show 2^16 = 65536 by rfl,d]
    exact ih _ _ hh (by simpa only [field,nth,Nat.pow_zero,Nat.div_one] using hh 0 (by omega))




theorem field_inside (x t j i : Nat) (hi : i < t) :
    field x (t*j+i) = field (nth (16*t) x j) i := by
  have h (v : Nat) :
      field v i = field (v % (2^16)^t) i := by
    have div : ((2^16)^i * (2^16)) ∣ (2^16)^t := by
      rw [← Nat.pow_succ]
      exact Nat.pow_dvd_pow _ hi
    unfold field nth
    rw [← Nat.mod_mul_right_div_self,← Nat.mod_mod_of_dvd v div,
      Nat.mod_mul_right_div_self]
  unfold field nth
  rw [Nat.pow_add, Nat.pow_mul, ← Nat.div_div_eq_div_mul, Nat.pow_mul 2 16]
  exact h _

def stripe (s q : Nat) := tile (16*(6*s)) q (fill s 65535)

theorem stripe_on (s q j i : Nat) (hj : j < q) (hi : i < s) :
    field (stripe s q) (6*s*j + i) = 65535 := by
  have hv : fill s 65535 < 2^(16*(6*s)) := by
    rw [Nat.pow_mul]
    exact Nat.lt_trans (tile_lt 16 s 65535 (by decide))
      (Nat.pow_lt_pow_right (by decide) (by omega))
  rw [stripe,field_inside _ (6*s) _ _ (by omega),
    tile_nth _ _ _ _ (by omega) hv hj, field_fill _ _ _ (by decide) hi]

def withOffset (m x a : Nat) := (x &&& fill m 8191) + fill m a
theorem value_offset (m x a i : Nat) (ha : a < 8192) (hi : i < m) :
    field (withOffset m x a) i = small x i + a := by
  unfold withOffset small
  rw [field_add,field_and,field_fill _ _ _ (by decide) hi,field_fill _ _ _ (by omega) hi]
  intro j hj
  rw [field_and,field_fill _ _ _ (by decide) (by omega),field_fill _ _ _ (by omega) (by omega)]
  have : field x j &&& 8191 ≤ 8191 := Nat.and_le_right
  omega

def compare (m mask x a y b : Nat) : Bool :=
  let u := withOffset m x a &&& mask
  let v := withOffset m y b &&& mask
  let slack := (v-u) &&& fill m 16383
  u + slack == v

theorem read_le {m mask x a y b i : Nat}
    (ha : a < 8192) (hb : b < 8192) (hi : i < m)
    (sel : field mask i = 65535) (h : compare m mask x a y b = true) :
    small x i + a ≤ small y i + b := by
  let u := withOffset m x a &&& mask
  let v := withOffset m y b &&& mask
  let slack := (v-u) &&& fill m 16383
  have eq : u + slack = v := eq_of_beq h
  have e := congrArg (fun r => field r i) eq
  change field (u+slack) i = field v i at e
  have bd (j : Nat) (hj : j ≤ i) : field u j + field slack j < 65536 := by
    unfold slack
    rw [field_and (v-u) (fill m 16383),field_fill _ _ _ (by decide) (by omega)]
    have b₁ : field u j ≤ small x j + a := by
      unfold u
      rw [← value_offset m x a j ha (by omega),field_and]
      exact Nat.and_le_left
    have b₂ : small x j ≤ 8191 := Nat.and_le_right
    have b₃ : field (v-u) j &&& 16383 ≤ 16383 := Nat.and_le_right
    omega
  rw [field_add _ _ _ bd] at e
  have read (z : Nat) : field (z &&& mask) i = field z i := by
    rw [field_and,sel]
    exact Nat.and_two_pow_sub_one_of_lt_two_pow (n:=16)
      (Nat.mod_lt _ (by decide))
  dsimp only [u,v] at e
  rw [read,read,value_offset _ _ _ _ ha hi,value_offset _ _ _ _ hb hi] at e
  omega

#print axioms read_le
#print axioms stripe_on
end Pack

