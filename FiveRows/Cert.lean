import Packed
namespace Grid.Encoding
set_option maxRecDepth 8192
set_option maxHeartbeats 8000000

def group (b : Nat) : List Nat :=
  let r := fun i => List.range (cap (decode b) i + 1)
  (r 0).flatMap fun a => (r 1).flatMap fun c => (r 2).flatMap fun d =>
    (r 3).flatMap fun e => (r 4).map fun f =>
      243*b + (81*a+27*c+9*d+3*e+f)

theorem covers_key (s : State) : key s ∈ group (encode (lastCol s)) := by
  unfold group
  rw [col_round_trip]
  have h (i : Fin 5) : (needCol s i).val ∈ List.range (cap (lastCol s) i + 1) :=
    List.mem_range.mpr (Nat.lt_succ_of_le ((realizable _ _).mp s.property i))
  exact List.mem_flatMap.mpr ⟨_,h 0,List.mem_flatMap.mpr ⟨_,h 1,
    List.mem_flatMap.mpr ⟨_,h 2,List.mem_flatMap.mpr ⟨_,h 3,
      List.mem_map.mpr ⟨_,h 4,rfl⟩⟩⟩⟩⟩

def claims (k : Nat) : Prop :=
  cert 1 k = dp 1 k ∧
  (cert 40 k).1 = (cert 30 k).1 + 23 ∧
  (cert 118 k).2 - 5*(cert 108 k).2 + 10*(cert 98 k).2 -
    10*(cert 88 k).2 + 5*(cert 78 k).2 - (cert 68 k).2 = 0
instance (k : Nat) : Decidable (claims k) := by unfold claims; infer_instance
def batch (b : Nat) := (group b).all (fun k => decide (claims k))

theorem verified : (List.range 243).all batch = true := by decide +kernel

theorem checked (k : Nat) (hk : k ∈ keys) : claims k := by
  obtain ⟨s,rfl⟩ := (keys_spec _).mp hk
  have h := List.all_eq_true.mp verified _ (List.mem_range.mpr (encode_lt (lastCol s)))
  exact of_decide_eq_true (List.all_eq_true.mp h _ (covers_key s))

theorem sufficient
    (next : ∀ n, 1 ≤ n → n < 118 → ∀ k ∈ keys, cert (n+1) k = step (cert n) k)
    (sample : ∀ n, 1 ≤ n → n ≤ 117 →
      (Fast.reduce (cert n) accepting).2 = StripNewton.sample n) :
    (∀ n, 49 ≤ n → IsCount n (StripNewton.byWidth n)) ∧ IsCount 48 154570 :=
  from_table cert ⟨fun k h => (checked k h).1,next⟩
    (fun k h => (checked k h).2.1) (fun k h => (checked k h).2.2) sample
#print axioms checked
#print axioms sufficient
end Grid.Encoding
