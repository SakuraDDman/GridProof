import Sound6
namespace Grid.Encoding.W6
set_option maxHeartbeats 2000000
set_option maxRecDepth 8192

def safe (k : Nat) (l : List Nat) := ∀ u ∈ l, u ∈ incoming k ∧ bound k u = true

theorem subtotal (M : Meta) (k : Nat) (hk : k ∈ keys) (l : List Nat)
    (sl : safe k l) (len : l.length ≤ 1595) (i : Nat) (hi : i < 117) :
    lane (total k l) i ≤ l.length * 2097151 ∧
    lane (total k l) i = (l.map (fun u => lane (term u k) i)).sum := by
  induction l generalizing i with
  | nil => simp [total,lane,Nat.shiftRight_eq_div_pow]
  | cons u l ih =>
    obtain ⟨hu,b⟩ := sl u (by simp)
    have tail := ih (fun v hv => sl v (List.mem_cons_of_mem _ hv)) (by simp at len; omega)
    have t (j : Nat) (hj : j < 117) : lane (term u k) j ≤ 2097151 := by
      rw [term_lane M k u j hk hu hj b]
      split
      · exact (M u (source_key hu) j hj).2.2.2.1
      · omega
    have add : total k (u::l) = term u k + total k l := by simp [total]
    rw [add,lane_add _ _ i (by
      intro j hj
      have := t j (by omega)
      have := (tail j (by omega)).1
      simp at len
      omega),List.length_cons,List.map_cons,List.sum_cons]
    have := t i hi
    obtain ⟨a,e⟩ := tail i hi
    exact ⟨by omega,by rw [e]⟩

theorem liveSource (M : Meta) (k u i : Nat) (hk : k ∈ keys) (hi : i < 117)
    (h : u ∈ incoming k ∧ bound k u = true) (nz : (cert (i+1) u).2 ≠ 0) :
    (cert (i+2) k).2 ≠ 0 ∧
    (cert (i+2) k).1 - cost (colOf k) ≤ (cert (i+1) u).1 ∧
    (lane (src u) i + lane (dst k) i = 1023 ↔
      (cert (i+1) u).1 = (cert (i+2) k).1 - cost (colOf k)) := by
  have s := (M u (source_key h.1) i hi).2.2.2.2.2.1
  have d := (M k hk i hi).2.2.2.2.2.2
  have g := (edge_info M k u i hk h.1 hi h.2).1
  rw [if_neg nz] at s
  split at d <;> omega

theorem tally (M : Meta) (k i : Nat) (hk : k ∈ keys) (hi : i < 117)
    (l : List Nat) (h : safe k l) :
    (((l.map (fun u => lane (term u k) i)).sum : Nat) : Int) =
      ties (cert (i+1)) ((cert (i+2) k).1 - cost (colOf k)) l := by
  unfold ties
  induction l with
  | nil => simp
  | cons u l ih =>
    have a := h u (by simp)
    have c := (M u (source_key a.1) i hi).2.2.2.2.1
    simp only [List.map_cons,List.sum_cons,Int.natCast_add]
    rw [ih (fun v hv => h v (List.mem_cons_of_mem _ hv)),term_lane M k u i hk a.1 hi a.2]
    by_cases z : (cert (i+1) u).2 = 0
    · split <;> split <;> omega
    · simp only [(liveSource M k u i hk hi a z).2.2]
      split <;> omega

theorem checkedStep (M : Meta) (k : Nat) (hk : k ∈ keys) (h : check k = true)
    (n : Nat) (lo : 1 ≤ n) (hi : n < 118) : cert (n+1) k = step (cert n) k := by
  cases n with
  | zero => omega
  | succ i =>
    have lt : i < 117 := by omega
    simp only [check,backwards_eq k hk,Bool.and_eq_true,decide_eq_true_eq,beq_iff_eq] at h
    obtain ⟨⟨len,ok⟩,eq⟩ := h
    have all : safe k (incoming k) := fun u hu => ⟨hu,List.all_eq_true.mp ok u hu⟩
    by_cases z : (cert (i+2) k).2 = 0
    · have d := (M k hk i lt).2.2.2.2.2.2
      rw [if_pos z] at d
      rw [unreachable _ _ (by
        intro u hu
        exact Classical.byContradiction (fun nz => (liveSource M k u i hk lt (all u hu) nz).1 z))]
      exact Prod.ext d.2 z
    · symm
      apply tight_step _ _ (cert (i+2) k).1 (cert (i+2) k).2
      · exact fun u _ => nonnegative _ _
      · exact fun u hu nz => (liveSource M k u i hk lt (all u hu) nz).2.1
      · rw [← tally M k i hk lt _ all,← (subtotal M k hk _ all len i lt).2,eq,expected_lane k i lt]
      · have := nonnegative (i+2) k
        omega
#print axioms checkedStep
end Grid.Encoding.W6
