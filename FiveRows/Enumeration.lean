import Encoding
namespace Grid.Encoding

def colOf (k : Nat) := decode (k / 243)
def reqOf (k : Nat) := decode (k % 243)
def valid (k : Nat) : Bool :=
  decide (∀ i, (reqOf k i).val ≤ cap (colOf k) i)
def keys := (List.range 59049).filter valid

@[simp] theorem col_key (s : State) : colOf (key s) = lastCol s := by
  have h := encode_lt (needCol s)
  unfold colOf key
  rw [show (243 * encode (lastCol s) + encode (needCol s)) / 243 =
    encode (lastCol s) by omega, col_round_trip]
@[simp] theorem req_key (s : State) : reqOf (key s) = needCol s := by
  have h := encode_lt (needCol s)
  unfold reqOf key
  rw [show (243 * encode (lastCol s) + encode (needCol s)) % 243 =
    encode (needCol s) by omega, col_round_trip]

theorem keys_nodup : keys.Nodup := List.Pairwise.filter valid List.nodup_range
theorem keys_spec (k : Nat) : k ∈ keys ↔ ∃ s, key s = k := by
  simp only [keys,List.mem_filter,List.mem_range,valid,decide_eq_true_eq]
  constructor
  · rintro ⟨lt,h⟩
    let s : State := ⟨(colOf k,fun i => (reqOf k i).val), (realizable _ _).mpr h⟩
    refine ⟨s,?_⟩
    change 243 * encode (decode (k / 243)) + encode (decode (k % 243)) = k
    have a : encode (decode (k / 243)) = k / 243 := code_round_trip ⟨_,by omega⟩
    have b : encode (decode (k % 243)) = k % 243 := code_round_trip ⟨_,by omega⟩
    rw [a,b]
    omega
  · rintro ⟨s,rfl⟩
    refine ⟨key_bound s,?_⟩
    rw [req_key,col_key]
    exact (realizable _ _).mp s.property

theorem keys_perm : keys.Perm (states.map key) := by
  have nd : states.Nodup := (unique_props _).1
  have nk : (states.map key).Nodup := List.pairwise_map.mpr
    (List.Pairwise.imp (fun h e => h (key_injective _ _ e)) nd)
  apply (List.perm_ext_iff_of_nodup keys_nodup nk).mpr
  intro k
  simp only [keys_spec,List.mem_map,states_all,true_and]

def edge (u v : Nat) : Bool :=
  decide (∀ i, (reqOf u i).val ≤ (colOf v i).val) &&
  decide (key (st (colOf u) (colOf v)) = v)
def incoming (v : Nat) := keys.filter (fun u => edge u v)
def accepting := keys.filter (fun u => decide (∀ i, (reqOf u i).val ≤ (zero i).val))
def initial (u : Nat) := decide (key (st zero (colOf u)) = u)

theorem incoming_perm (t : State) : (incoming (key t)).Perm ((sources t).map key) := by
  classical
  refine (keys_perm.filter (fun u => edge u (key t))).trans ?_
  rw [List.filter_map,sources]
  have eq : (fun u => edge u (key t)) ∘ key = (fun s => decide (leads s t)) := by
    funext s
    apply Bool.eq_iff_iff.mpr
    simp only [Function.comp_apply,edge,Bool.and_eq_true,decide_eq_true_eq,
      req_key,col_key,← sources_iff,predecessor]
  rw [eq]

theorem accepting_perm : accepting.Perm (terminals.map key) := by
  classical
  unfold accepting
  refine (keys_perm.filter _).trans ?_
  rw [List.filter_map,terminals]
  have eq : (fun u => decide (∀ i, (reqOf u i).val ≤ (zero i).val)) ∘ key =
      (fun s => decide (allows s zero)) := by
    funext s
    apply Bool.eq_iff_iff.mpr
    simp only [Function.comp_apply,req_key,decide_eq_true_eq]
    rfl
  rw [eq]

theorem initial_spec (s : State) : initial (key s) = true ↔ st zero (lastCol s) = s := by
  simp only [initial,col_key,decide_eq_true_eq]
  exact ⟨key_injective _ _,congrArg key⟩
#print axioms keys_nodup
#print axioms keys_spec
#print axioms keys_perm
#print axioms incoming_perm
#print axioms accepting_perm
#print axioms initial_spec
end Grid.Encoding

