import Cert
namespace Grid.Encoding
theorem edge_rule (u v : Nat) (hv : v ∈ keys) :
    edge u v = true ↔
    ∀ i, (reqOf u i).val ≤ (colOf v i).val ∧
      cap (colOf v) i - (colOf u i).val = (reqOf v i).val := by
  obtain ⟨s,rfl⟩ := (keys_spec _).mp hv
  simp only [edge,Bool.and_eq_true,decide_eq_true_eq,col_key,req_key]
  have eq (i : Fin 5) : deficit (colOf u) (lastCol s) i =
      cap (lastCol s) i - (colOf u i).val := by
    unfold cap deficit
    change _ = 2 - (0 + (lastCol s i).val + up (lastCol s) i + down (lastCol s) i) -
      (colOf u i).val
    omega
  constructor
  · rintro ⟨le,h⟩ i
    refine ⟨le i,?_⟩
    rw [← eq]
    exact congrArg (fun t : State => t.val.2 i) (key_injective _ _ h)
  · intro h
    refine ⟨fun i => (h i).1,congrArg key ?_⟩
    apply Subtype.ext
    apply Prod.ext
    · rfl
    · funext i
      exact (eq i).trans (h i).2

theorem source_rule (u v : Nat) (hv : v ∈ keys) :
    u ∈ incoming v ↔ u < 59049 ∧ ∀ i,
      (reqOf u i).val ≤ min (cap (colOf u) i) (colOf v i).val ∧
      cap (colOf v) i - (colOf u i).val = (reqOf v i).val := by
  rw [incoming,List.mem_filter,edge_rule u v hv]
  simp only [keys,List.mem_filter,List.mem_range,valid,decide_eq_true_eq,Nat.le_min]
  constructor
  · rintro ⟨⟨b,c⟩,d⟩
    exact ⟨b,fun i => ⟨⟨c i,(d i).1⟩,(d i).2⟩⟩
  · rintro ⟨b,c⟩
    exact ⟨⟨b,fun i => (c i).1.1⟩,fun i => ⟨(c i).1.2,(c i).2⟩⟩
#print axioms source_rule
end Grid.Encoding
