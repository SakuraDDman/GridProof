import Packed

/- A periodic array with f(0), ..., f(n-1) each held for s lanes.
The proof below reasons about every lane, independently of witnesses. -/
namespace Pack

def runs (s : Nat) : Nat → (Nat → Nat) → Nat
  | 0, _ => 0
  | n+1, f => fill s (f 0) + (runs s n (fun j => f (j+1)) <<< (16*s))

theorem runs_lt {s n : Nat} {f : Nat → Nat} (h : ∀ i < n, f i < 65536) :
    runs s n f < (2^16)^(s*n) := by
  induction n generalizing f with
  | zero => simp [runs]
  | succ n ih =>
    have a : fill s (f 0) < (2^16)^s := tile_lt _ _ _ (h 0 (by omega))
    have b := ih (f:=fun j => f (j+1)) (fun j hj => h _ (by omega))
    rw [runs,Nat.shiftLeft_eq,Nat.pow_mul,Nat.mul_succ,Nat.pow_add]
    have g := Nat.mul_le_mul_right ((2^16)^s) b
    rw [Nat.succ_mul] at g
    omega

theorem runs_at {s n d r : Nat} {f : Nat → Nat}
    (h : ∀ i < n, f i < 65536) (hd : d < n) (hr : r < s) :
    field (runs s n f) (s*d+r) = f d := by
  induction d generalizing n f with
  | zero =>
    cases n with
    | zero => omega
    | succ n =>
      have hv := h 0 (by omega)
      rw [runs,Nat.mul_zero,Nat.zero_add]
      let a := fill s (f 0)
      let b := runs s n (fun j => f (j+1))
      have g : nth (16*s) (a + (b <<< (16*s))) 0 = a := by
        have q : a < 2^(16*s) := by rw [Nat.pow_mul]; exact tile_lt _ _ _ hv
        rw [nth,Nat.pow_zero,Nat.div_one,Nat.shiftLeft_eq,Nat.add_mul_mod_self_right,
          Nat.mod_eq_of_lt q]
      rw [show r=s*0+r by simp,field_inside _ s 0 r hr,g]
      exact field_fill _ _ _ hv hr
  | succ d ih =>
    cases n with
    | zero => omega
    | succ n =>
      have hv := h 0 (by omega)
      have q : fill s (f 0) < (2^16)^s := tile_lt _ _ _ hv
      rw [runs,Nat.shiftLeft_eq,Nat.pow_mul,Nat.mul_succ,
        show s*d+s+r = s+(s*d+r) by omega]
      unfold field nth
      rw [Nat.pow_add,← Nat.div_div_eq_div_mul,Nat.mul_comm (runs _ _ _),
        Nat.add_mul_div_left _ _ (Nat.pow_pos (by decide)),Nat.div_eq_of_lt q,Nat.zero_add]
      exact ih (f:=fun j => f (j+1)) (fun j hj => h _ (by omega)) (by omega)

def stamp (s n : Nat) (f : Nat → Nat) :=
  tile (16*(s*n)) (7776/(s*n)) (runs s n f)

theorem stamp_at {s n i : Nat} {f : Nat → Nat} (h : ∀ d < n, f d < 65536)
    (hd : s*n ∣ 7776) (hi : i < 7776) :
    field (stamp s n f) i = f (i/s%n) := by
  have p : 0 < s*n := Nat.pos_of_dvd_of_pos hd (by decide)
  have ps : 0 < s := Nat.pos_of_mul_pos_right p
  have hq : i/(s*n) < 7776/(s*n) :=
    (Nat.div_lt_iff_lt_mul p).mpr (by rwa [Nat.div_mul_cancel hd])
  have hr := Nat.mod_lt i p
  have b : runs s n f < 2^(16*(s*n)) := by rw [Nat.pow_mul]; exact runs_lt h
  calc
    field (stamp s n f) i =
        field (stamp s n f) ((s*n)*(i/(s*n)) + i%(s*n)) := by rw [Nat.div_add_mod]
    _ = field (runs s n f) (i%(s*n)) := by
      rw [field_inside _ _ _ _ hr,stamp,tile_nth _ _ _ _ (by omega) b hq]
    _ = f (i/s%n) := by
      have rem : s*(i/s%n)+i%s = i%(s*n) := by
        conv => lhs; rhs; rw [← Nat.mod_mul_right_mod i s n]
        rw [← Nat.mod_mul_right_div_self,Nat.div_add_mod]
      rw [← rem]
      exact runs_at h (Nat.mod_lt _ (Nat.pos_of_mul_pos_left p)) (Nat.mod_lt _ ps)

def below (u v : Nat) : Bool :=
  let slack := (v-u) &&& fill 7776 32767
  u + slack == v

theorem below_sound {u v i : Nat} (hi : i < 7776)
    (hu : ∀ j < 7776, field u j < 32768) (h : below u v = true) :
    field u i ≤ field v i := by
  have e : u + ((v-u) &&& fill 7776 32767) = v := eq_of_beq h
  have z := congrArg (fun q => field q i) e
  change field (u + ((v-u) &&& fill 7776 32767)) i = field v i at z
  rw [field_add] at z
  · omega
  intro j hj
  rw [field_and (v-u), field_fill _ _ _ (by decide) (by omega)]
  have a : field (v-u) j &&& 32767 ≤ 32767 := Nat.and_le_right
  have := hu j (by omega)
  omega

#print axioms stamp_at
#print axioms below_sound
end Pack

