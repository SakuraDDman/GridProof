import Checks6
namespace Grid.Encoding.W6
set_option maxHeartbeats 2000000
set_option maxRecDepth 8192

theorem flag_lane (x i : Nat) (hi : i < 117) :
    lane (flags x) i = lane x i / 1024 % 2 := by
  rw [flags,lane_and,ones i hi,Nat.and_one_is_mod]
  exact lane_low x i 10 1 (by decide)

theorem expected_lane (k i : Nat) (hi : i < 117) :
    (lane (expected k) i : Int) = (cert (i+2) k).2 := by
  have m : lane (unit * 8388607) i = 8388607 := by
    rw [lane_mul,ones i hi]
    · intro j hj
      rw [ones j (by omega)]
      decide
  rw [expected,lane_and,m,show 8388607 = 2^23-1 by decide,Nat.and_two_pow_sub_one_eq_mod]
  rw [show 41 = 32+9 by decide,Nat.shiftRight_add,lane_low _ i 9 23 (by decide)]
  have a : lane (packed k >>> 32) i = lane (packed k) (i+1) := by
    unfold lane
    rw [← Nat.shiftRight_add,Nat.mul_succ,Nat.add_comm 32 (32*i)]
  rw [a,Nat.mod_eq_of_lt (show lane (packed k) (i+1) / 2^9 < 2^23 by
    have b : lane (packed k) (i+1) < 4294967296 := Nat.mod_lt _ (by decide)
    change lane (packed k) (i+1) / 512 < 8388608; omega)]
  rfl

abbrev Meta := ∀ k, k ∈ keys → ∀ i, i < 117 → dataOK k i
theorem source_key {k u : Nat} (h : u ∈ incoming k) : u ∈ keys :=
  (List.mem_filter.mp h).1

theorem edge_info (M : Meta) (k u i : Nat) (hk : k ∈ keys)
    (hu : u ∈ incoming k) (hi : i < 117) (b : bound k u = true) :
    1024 ≤ lane (src u) i + lane (dst k) i + 1 ∧
    lane (hits u k) i = (if lane (src u) i + lane (dst k) i = 1023 then 1 else 0) := by
  have hs (j : Nat) (hj : j ≤ i) := (M u (source_key hu) j (by omega)).2.1
  have hp (j : Nat) (hj : j ≤ i) := (M k hk j (by omega)).2.2.1
  have e (j : Nat) (hj : j ≤ i) :
      lane (src u + dst k) j = lane (src u) j + lane (dst k) j :=
    lane_add _ _ _ (fun t ht => by
      have := hs t (by omega)
      have := hp t (by omega)
      omega)
  have g := congrArg (fun x => lane x i) (eq_of_beq b : flags (src u + dst k + unit) = unit)
  change lane (flags _) i = lane unit i at g
  rw [flag_lane _ i hi,lane_add _ unit i (by
    intro j hj
    rw [e j hj,ones j (by omega)]
    have := hs j hj
    have := hp j hj
    omega),e i (by omega),ones i hi] at g
  have a := hs i (by omega)
  have c := hp i (by omega)
  refine ⟨by omega,?_⟩
  rw [hits,lane_xor,flag_lane _ i hi,e i (by omega),ones i hi]
  split
  · rw [show (lane (src u) i + lane (dst k) i) / 1024 % 2 = 0 by omega]
    decide
  · rw [show (lane (src u) i + lane (dst k) i) / 1024 % 2 = 1 by omega]
    decide

theorem term_lane (M : Meta) (k u i : Nat) (hk : k ∈ keys)
    (hu : u ∈ incoming k) (hi : i < 117) (b : bound k u = true) :
    lane (term u k) i = if lane (src u) i + lane (dst k) i = 1023 then lane (counts u) i else 0 := by
  have g (j : Nat) (hj : j ≤ i) := (edge_info M k u j hk hu (by omega) b).2
  rw [term,lane_and,lane_mul _ _ i (by
    intro j hj
    rw [g j hj]
    split <;> decide),g i (by omega)]
  split
  · rw [Nat.one_mul,show 2097151 = 2^21-1 by decide,Nat.and_two_pow_sub_one_eq_mod]
    exact Nat.mod_eq_of_lt (Nat.lt_succ_of_le (M u (source_key hu) i hi).2.2.2.1)
  · simp
end Grid.Encoding.W6

