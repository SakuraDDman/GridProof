import Cert
namespace Grid.Encoding
open Fast
set_option maxRecDepth 8192
set_option maxHeartbeats 8000000

def ends := (List.range 243).map (fun b => 243*b)
theorem ends_perm : accepting.Perm ends := by
  have nd : ends.Nodup := List.pairwise_map.mpr
    (List.Pairwise.imp (fun h e => h (Nat.eq_of_mul_eq_mul_left (by decide : 0 < 243) e))
      List.nodup_range)
  have ha : accepting.Nodup := List.Pairwise.filter (fun u => decide (∀ i, (reqOf u i).val ≤ (zero i).val)) keys_nodup
  refine (List.perm_ext_iff_of_nodup ha nd).mpr ?_
  intro k
  simp only [accepting,List.mem_filter,decide_eq_true_eq,ends,List.mem_map,List.mem_range]
  constructor
  · rintro ⟨hk,h⟩
    obtain ⟨s,rfl⟩ := (keys_spec _).mp hk
    rw [req_key] at h
    have hz : needCol s = zero := by
      funext i
      apply Fin.ext
      exact Nat.eq_zero_of_le_zero (h i)
    exact ⟨_,encode_lt (lastCol s),by rw [key,hz]; rfl⟩
  · rintro ⟨b,hb,rfl⟩
    have h : reqOf (243*b) = zero := by
      unfold reqOf
      rw [Nat.mul_mod_right]
      exact (col_round_trip zero)
    simp only [keys,List.mem_filter,List.mem_range,valid,decide_eq_true_eq,h]
    exact ⟨⟨by omega,fun i => Nat.zero_le _⟩,fun _ => Nat.le_refl _⟩

def sampleOK (i : Nat) := decide ((reduce (cert (i+1)) ends).2 = StripNewton.sample (i+1))
theorem ends_eq : accepting = ends := by
  have h : keys.Pairwise (· < ·) := List.Pairwise.filter valid List.pairwise_lt_range
  have a : accepting.Pairwise (· < ·) := List.Pairwise.filter
    (fun u => decide (∀ i, (reqOf u i).val ≤ (zero i).val)) h
  have b : ends.Pairwise (· < ·) := List.pairwise_map.mpr
    (List.Pairwise.imp (fun h => Nat.mul_lt_mul_of_pos_left h (by decide : 0 < 243)) List.pairwise_lt_range)
  exact List.Perm.eq_of_pairwise (fun x y _ _ h g => by omega) a b ends_perm
#print axioms ends_eq
end Grid.Encoding

