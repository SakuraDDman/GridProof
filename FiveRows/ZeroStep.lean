import Remaining
namespace Grid.Encoding
open Fast
set_option maxHeartbeats 8000000
set_option maxRecDepth 8192

theorem zeroCode : ∀ b : Fin 243,
    key (st (colOf (243*b.val)) zero) = 242 - b.val := by decide +kernel

theorem zeroIncoming (k : Nat) (h : k < 243) : incoming k = [243*(242-k)] := by
  have z : colOf k = zero := by
    unfold colOf
    rw [Nat.div_eq_of_lt h]
    exact col_round_trip zero
  have a : incoming k = accepting.filter
      (fun u => decide (key (st (colOf u) zero) = k)) := by
    unfold incoming accepting edge
    rw [z,List.filter_filter]
    simp only [Bool.and_comm]
  rw [a,ends_eq]
  have nd : (ends.filter (fun u => decide (key (st (colOf u) zero) = k))).Nodup :=
    List.Pairwise.filter _ (List.pairwise_map.mpr
      (List.Pairwise.imp (fun h e => h (Nat.eq_of_mul_eq_mul_left (by decide : 0 < 243) e))
        List.nodup_range))
  have p := (List.perm_ext_iff_of_nodup nd (show [243*(242-k)].Nodup by simp)).mpr
  refine List.perm_singleton.mp (p ?_)
  · intro x
    simp only [List.mem_filter,ends,List.mem_map,List.mem_range,decide_eq_true_eq,List.mem_singleton]
    constructor
    · rintro ⟨⟨b,hb,rfl⟩,e⟩
      have t : key (st (colOf (243*b)) zero) = 242-b := zeroCode ⟨b,hb⟩
      omega
    · rintro rfl
      refine ⟨⟨242-k,by omega,rfl⟩,?_⟩
      exact (zeroCode ⟨242-k,by omega⟩).trans (by simp; omega)

end Grid.Encoding

