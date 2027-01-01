import Grid

/- Base-three representation, with the top row most significant. -/
namespace Grid.Encoding
def digit (x i : Nat) := x / 3^(4-i) % 3
def decode (x : Nat) : Col := fun i => ⟨digit x i.val, Nat.mod_lt _ (by decide)⟩
def encode (b : Col) : Nat :=
  81*(b 0).val + 27*(b 1).val + 9*(b 2).val + 3*(b 3).val + (b 4).val

theorem encode_lt (b : Col) : encode b < 243 := by
  unfold encode
  omega

-- Closed finite goals deliberately use the kernel, not native_decide.
theorem code_round_trip : ∀ x : Fin 243, encode (decode x.val) = x.val := by
  decide +kernel

theorem col_round_trip (b : Col) : decode (encode b) = b := by
  funext i
  apply Fin.ext
  have hi : i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 ∨ i = 4 := by omega
  rcases hi with h|h|h|h|h <;> subst i
  · change (encode b / 81) % 3 = (b 0).val
    unfold encode
    omega
  · change (encode b / 27) % 3 = (b 1).val
    unfold encode
    omega
  · change (encode b / 9) % 3 = (b 2).val
    unfold encode
    omega
  · change (encode b / 3) % 3 = (b 3).val
    unfold encode
    omega
  · change (encode b / 1) % 3 = (b 4).val
    unfold encode
    omega

def cap (b : Col) (i : Fin 5) : Nat := deficit zero b i

/-- A state is realizable exactly when each deficit digit is at most
    the deficit with the zero column on its left. -/
theorem realizable (b : Col) (d : Fin 5 → Nat) :
    (∃ a, deficit a b = d) ↔ ∀ i, d i ≤ cap b i := by
  constructor
  · rintro ⟨a,rfl⟩ i
    unfold cap deficit
    change 2 - ((a i).val + (b i).val + up b i + down b i) ≤
      2 - (0 + (b i).val + up b i + down b i)
    omega
  · intro h
    have small (i : Fin 5) : cap b i ≤ 2 := Nat.sub_le _ _
    let a : Col := fun i => ⟨cap b i - d i, by have := small i; omega⟩
    refine ⟨a, ?_⟩
    funext i
    have le := h i
    have hz : cap b i = 2 - (0 + (b i).val + up b i + down b i) := rfl
    change 2 - ((cap b i - d i) + (b i).val + up b i + down b i) = d i
    omega

def needCol (s : State) : Col := fun i =>
  ⟨s.val.2 i, by
    have h := (realizable s.val.1 s.val.2).mp s.property i
    have hh : cap s.val.1 i ≤ 2 := Nat.sub_le _ _
    omega⟩

def key (s : State) := 243 * encode (lastCol s) + encode (needCol s)

theorem key_bound (s : State) : key s < 59049 := by
  have := encode_lt (lastCol s)
  have hd := encode_lt (needCol s)
  unfold key
  omega

theorem key_injective (s t : State) (h : key s = key t) : s = t := by
  have hs := encode_lt (needCol s)
  have ht := encode_lt (needCol t)
  unfold key at h
  have a : encode (lastCol s) = encode (lastCol t) := by omega
  have b : encode (needCol s) = encode (needCol t) := by omega
  have ha := congrArg decode a
  have hb := congrArg decode b
  rw [col_round_trip, col_round_trip] at ha hb
  apply Subtype.ext
  apply Prod.ext
  · exact ha
  · funext i
    exact congrArg Fin.val (congrFun hb i)

theorem predecessor (s t : State) :
    s ∈ sources t ↔
      (∀ i, (needCol s i).val ≤ (lastCol t i).val) ∧
      key (st (lastCol s) (lastCol t)) = key t := by
  rw [sources_iff, leads]
  exact and_congr Iff.rfl ⟨congrArg key, key_injective _ _⟩

#print axioms code_round_trip
#print axioms col_round_trip
#print axioms realizable
#print axioms key_injective
#print axioms predecessor
end Grid.Encoding
