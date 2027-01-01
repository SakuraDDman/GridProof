import Finish6
namespace Grid.Encoding.W6
open StripNewton
set_option maxHeartbeats 3000000
set_option maxRecDepth 8192

theorem finite (R : Rows cert) : FiniteChecks := by
  have mem (s : State) : key s ∈ keys := (keys_spec _).mpr ⟨s,rfl⟩
  have eq (n : Nat) (l : 1 ≤ n) (u : n ≤ 118) (s : State) :
      cert n (key s) = Fast.layer n s := (R.correct n l u _ (mem s)).trans (dp_spec n s)
  constructor
  · intro s
    have d := (checked _ (mem s)).2.1
    rw [eq 40 (by decide) (by decide),eq 30 (by decide) (by decide),Fast.cost_eq,Fast.cost_eq] at d
    exact d
  · intro s
    have d := (checked _ (mem s)).2.2
    rw [eq 118 (by decide) (by decide),eq 108 (by decide) (by decide),
        eq 98 (by decide) (by decide),eq 88 (by decide) (by decide),
        eq 78 (by decide) (by decide),eq 68 (by decide) (by decide)] at d
    simp only [Fast.ways_eq] at d
    unfold StripPropagation.vecDelta
    rw [StripPropagation.delta_five]
    simp only [Nat.reduceAdd]
    omega
  · intro n l u
    have e : Fast.reduce (cert n) accepting = Fast.reduce (dp n) accepting :=
      reduce_agree fun k hk => R.correct n l (by omega) k (List.mem_filter.mp hk).1
    rw [← Fast.answer_eq,← transfer n (dp_spec n) accepting_perm,← e,ends_eq]
    cases n with
    | zero => omega
    | succ i =>
      exact of_decide_eq_true (List.all_eq_true.mp samples i (List.mem_range.mpr (by omega)))

theorem onset (c : FiniteChecks) (N : Nat) :
    (∀ n, N ≤ n → delta 5 system.tail.A n = 0) ↔ 49 ≤ N := by
  constructor
  · intro h
    have bad : delta 5 system.tail.A 48 = -1154 := by
      rw [c.data.differences 5 48 (by decide) (by decide)]
      decide +kernel
    by_cases b : N ≤ 48
    · have := h 48 b
      omega
    · omega
  · intro h n hn
    rw [← FiveRows.bridge]
    exact system.tail.five_row_propagation c.cost c.fifth
      (fun m hm hu => by rw [FiveRows.bridge]; exact c.data.early m hm hu) n (by omega)

theorem fourth (c : FiniteChecks) (n : Nat) (hn : 49 ≤ n) :
    delta 4 system.tail.A n = if n%10 = 8 then 16 else if n%10 = 5 then 2 else 0 := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    by_cases b : n < 59
    · rw [c.data.differences 4 n (by omega) (by omega)]
      have h : ∀ i : Fin 10, delta 4 sample (49+i.val) =
          if (49+i.val)%10 = 8 then 16 else if (49+i.val)%10 = 5 then 2 else 0 := by decide +kernel
      have t := h ⟨n-49,by omega⟩
      simpa only [Nat.add_sub_of_le hn] using t
    · have t := (onset c 49).mpr (by decide) (n-10) (by omega)
      rw [delta, Nat.sub_add_cancel (by omega : 10 ≤ n),ih (n-10) (by omega) (by omega),
        show (n-10)%10 = n%10 by omega] at t
      omega
end Grid.Encoding.W6
