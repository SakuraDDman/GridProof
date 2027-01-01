import ScanHop
namespace RectangleAudit.Double
open StripGeneral.Rectangle Band Label CutData
noncomputable section
theorem tag_bound (s : State 9) : tag s < 400000000 := by
  have bound (a : List Nat) (ok : ∀ i ∈ a, i<9) : num a < 9^a.length := by
    induction a using List.reverseRecOn with
    | nil => decide
    | append_singleton a i ih =>
      have u := ih (fun k h => ok k (by simp [h]))
      have v := ok i (by simp)
      rw [append_digit,List.length_append,List.length_singleton,pow_succ]
      omega
  have e := bound (codes s) (by
    intro x h
    obtain ⟨j,rfl⟩ := List.mem_ofFn.mp h
    exact small s j)
  rw [show (codes s).length = 9 by simp [codes]] at e
  exact e.trans (by decide)
def keyOf (p : Duo) := tag p.1 * 400000000 + tag p.2
theorem key_injective : Function.Injective keyOf := by
  intro p q h
  have := tag_bound p.2
  have := tag_bound q.2
  unfold keyOf at h
  exact Prod.ext (tag_unique (by omega)) (tag_unique (by omega))
def recover (k : Nat) : State 9 :=
  let d := fun i : Fin 9 => k / 9^(8-i.val) % 9
  let c : Col 9 := fun i => ⟨d i / 3,by unfold d; omega⟩
  ⟨c,fun i => min (cap c i) (d i%3),fun _ => min_le_left _ _⟩
def recoverPair (k : Nat) : Duo := (recover (k/400000000),recover (k%400000000))
def atPrice (L : Nat) (d : Catalog) (p : Duo) : Int := (d.lookup (keyOf p)).getD (L+1)
def Catalog.check (ok : Nat → Nat → Bool) : Catalog → Bool
  | .nil => true
  | .node k v a b => ok k v && a.check ok && b.check ok
theorem Catalog.check_get {d : Catalog} {ok : Nat → Nat → Bool} {k v : Nat}
    (h : d.check ok = true) (e : d.lookup k = some v) : ok k v = true := by
  induction d with
  | nil => simp [lookup] at e
  | node j w a b ia ib =>
    simp only [check,Bool.and_eq_true] at h
    rw [lookup] at e
    split at e
    next u =>
      subst k
      exact (Option.some.inj e) ▸ h.1.1
    split at e
    · exact ia h.1.2 e
    exact ib h.2 e

def checkNode (m L : Nat) (dst : Catalog) (k v : Nat) :=
  let p := recoverPair k
  decide (v ≤ L) && (keyOf p == k) && aligned m p && scanHop m (atPrice L dst) p v L
def passLayer (m L : Nat) (src dst : Catalog) := src.check (checkNode m L dst)

theorem passBound {m L : Nat} {src dst : Catalog} (h : passLayer m L src dst = true)
    (p : Duo) : atPrice L src p ≤ (L:Int)+1 := by
  unfold atPrice
  cases e : src.lookup (keyOf p) with
  | none => simp
  | some v =>
    have a := Catalog.check_get h e
    simp only [checkNode,Bool.and_eq_true,decide_eq_true_eq] at a
    simp only [Option.getD_some]
    omega

theorem passCover {m L : Nat} {src dst : Catalog} (lo : 14 ≤ m) (hi : m ≤ 17)
    (h : passLayer m L src dst = true) {p q : Duo} (b : atPrice L dst q ≤ (L:Int)+1)
    (u : atPrice L src p ≤ L) (step : hop m p q) :
    atPrice L dst q ≤ atPrice L src p + delta m p q := by
  unfold atPrice at u ⊢
  cases e : src.lookup (keyOf p) with
  | none => simp [e] at u
  | some v =>
    have a := Catalog.check_get h e
    simp only [checkNode,Bool.and_eq_true,beq_iff_eq] at a
    rw [key_injective a.1.1.2] at a
    have ok := a.1.2
    simp only [aligned,List.all_eq_true,decide_eq_true_eq] at ok
    exact scanHop_sound lo hi (fun i => ok i (by simp)) step b a.2
#print axioms passCover
end
end RectangleAudit.Double
