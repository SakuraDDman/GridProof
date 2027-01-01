import Transfer14
open Finset Filter Topology
namespace RectangleAudit.Counting
noncomputable section
variable {m n : ℕ}

def border (hm : 14 ≤ m) (n : Nat) : Finset (Site m n) :=
  univ.image (fun q : Fin n × Fin 4 =>
    (q.1, ⟨if q.2.val < 2 then q.2.val else m-1-(q.2.val-2), by split <;> omega⟩))

theorem inside (hm : 14 ≤ m) (p : Site m n) (h : p ∉ border hm n) :
    2 ≤ p.2.val ∧ 2 ≤ m-1-p.2.val := by
  have hx (a : Fin 4) : (if a.val < 2 then a.val else m-1-(a.val-2)) ≠ p.2.val := by
    intro e
    exact h (mem_image.mpr ⟨(p.1,a),mem_univ _,Prod.ext rfl (Fin.ext e)⟩)
  have a := hx ⟨0,by decide⟩
  have b := hx ⟨1,by decide⟩
  have c := hx ⟨2,by decide⟩
  have d := hx ⟨3,by decide⟩
  norm_num at a b c d
  omega

theorem shared_room (hm : 14 ≤ m) (x : Board m n) (hx : wt x = G m n) :
    n ≤ (room x \ border hm n).card := by
  have h : room x ⊆ (room x \ border hm n) ∪ border hm n := by
    intro p hp
    by_cases z : p ∈ border hm n
    · exact mem_union.mpr (.inr z)
    exact mem_union.mpr (.inl (mem_sdiff.mpr ⟨hp,z⟩))
  have z := (card_le_card h).trans (card_union_le _ _)
  have q : (border hm n).card ≤ n*4 := by
    unfold border
    exact card_image_le.trans (by simp)
  have a := room_size (by omega) x hx
  have b := Nat.mul_le_mul_left n hm
  omega

theorem shared_count (hm : 14 ≤ m) (F : Finset (Board m n)) (j : ℕ)
    (opt : ∀ x ∈ F, Legal x ∧ wt x = G m n)
    (agr : ∀ x ∈ F, ∀ y ∈ F, ∀ p : Site m n, 2 ≤ p.2.val → 2 ≤ m-1-p.2.val →
      readCell x p = readCell y p) :
    F.card * n.choose j ≤ A m j n := by
  by_cases ne : F.Nonempty
  · obtain ⟨x,hx⟩ := ne
    let E := room x \ border hm n
    have agree (a : Board m n) (ha : a ∈ F) (b : Board m n) (hb : b ∈ F) (p : Site m n)
        (hp : p ∈ E) : readCell a p = readCell b p := by
      have z := inside hm p (mem_sdiff.mp hp).2
      exact agr a ha b hb p z.1 z.2
    refine (Nat.mul_le_mul_left _ (Nat.choose_le_choose j
      (shared_room hm x (opt _ hx).2))).trans (many F E j ?_ agree)
    intro a ha
    refine ⟨(opt a ha).1,(opt a ha).2,?_⟩
    intro p hp
    rw [agree _ ha x hx p hp]
    exact room_safe x p (mem_sdiff.mp hp).1
  simp [not_nonempty_iff_eq_empty.mp ne]

end
end RectangleAudit.Counting

namespace RectangleAudit.Ribbon
open Ledger Counting
variable {m n k : ℕ}
noncomputable section
set_option maxHeartbeats 1500000

theorem chunk_count (hm : 14 ≤ m) (x : Plane) (s t : ℕ)
    (ok : ∀ a b : Choice k, Fit (mix m n x s t a b) m n ∧
      box (mix m n x s t a b) 0 0 m n = target m n)
    (inj : ∀ a b u v : Choice k, (∀ i j, i<m → j<n →
      mix m n x s t a b i j = mix m n x s t u v i j) → a=u ∧ b=v)
    (e : G m n = target m n) (j : ℕ) :
    (words k false).card^2 * n.choose j ≤ A m j n := by
  classical
  let build : Choice k × Choice k → Board m n := fun a => fill (ok a.1 a.2).1
  have hits : Function.Injective build := by
    intro a b eq
    apply Prod.ext_iff.mpr
    apply inj
    intro i l hi hl
    have h := congrArg (fun w => (Corner.cell w (i+1) (l+1) : Int)) eq
    exact (read_fill (ok a.1 a.2).1 i l hi hl).symm.trans
      (h.trans (read_fill (ok b.1 b.2).1 i l hi hl))
  have card : (univ.image build).card = (words k false).card ^ 2 := by
    rw [card_image_of_injective _ hits,card_univ,Fintype.card_prod,pow_two]
    simp [Choice]
  rw [← card]
  apply shared_count hm
  · intro y hy
    obtain ⟨a,_,rfl⟩ := mem_image.mp hy
    refine ⟨legal (ok a.1 a.2).1,?_⟩
    rw [e]
    exact Int.ofNat_inj.mp ((weight (ok a.1 a.2).1).trans (ok a.1 a.2).2)
  intro y hy z hz p hp hq
  obtain ⟨a,_,rfl⟩ := mem_image.mp hy
  obtain ⟨b,_,rfl⟩ := mem_image.mp hz
  simp only [readCell,build,fill,mix,fixed _ _ _ _ _ (Or.inl hp),rot,
    fixed _ _ _ _ _ (Or.inl hq)]

theorem binomial_variants (hm : 14 ≤ m) (hn : 15 ≤ n) (e : G m n = target m n)
    (j : ℕ) :
    (words ((n-15)/5) false).card^2 * n.choose j ≤ A m j n := by
  have h : 5*((n-15)/5)+15 ≤ n := by omega
  by_cases hi : 15 ≤ m
  · obtain ⟨x,s,t,p⟩ := starting m n hi hn
    exact chunk_count hm x s t (mix_ok p h) (mix_inj p h) e j
  obtain rfl : m=14 := by omega
  obtain ⟨x,s,t,p⟩ := flatStart n hn
  exact chunk_count hm x s t (flat_mix_ok p h) (flat_mix_inj p h) e j

#print axioms binomial_variants
end
end RectangleAudit.Ribbon
