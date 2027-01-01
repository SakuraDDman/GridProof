import TorusPair
namespace RectangleAudit.Torus
set_option maxRecDepth 30000
set_option maxHeartbeats 50000000
def lines : List Line := [.inl 0,.inl 1,.inl 2,.inl 3,.inl 4,.inr 0,.inr 1,.inr 2,.inr 3,.inr 4]
def image (f : Pattern) := List.ofFn fun i => List.ofFn (f i)
def catalog := (lines.flatMap fun a => lines.map fun b => image (diagram a b)).dedup

theorem listed (a : Line) : a ∈ lines := by
  have all : ∀ j : Fin 5, j=0 ∨ j=1 ∨ j=2 ∨ j=3 ∨ j=4 := by decide +kernel
  cases a with
  | inl j => rcases all j with rfl|rfl|rfl|rfl|rfl <;> simp [lines]
  | inr j => rcases all j with rfl|rfl|rfl|rfl|rfl <;> simp [lines]
theorem unique_image {f g : Pattern} (e : image f = image g) : f = g := by
  have h := List.ofFn_injective e
  funext i
  exact List.ofFn_injective (congrFun h i)

theorem single (a : Line) (i j : F) :
    point a i j + point a (i+1) (j+1) + point a (i+4) (j+4) +
      point a (i+2) (j+3) + point a (i+3) (j+2) = 1 := by
  have z : lines.all (fun b => decide (∀ u v : Fin 5,
      point b u v + point b (u+1) (v+1) + point b (u+4) (v+4) +
      point b (u+2) (v+3) + point b (u+3) (v+2) = 1)) = true := by decide +kernel
  exact (of_decide_eq_true (List.all_eq_true.mp z a (listed a))) i j

theorem valid (a b : Line) : Balanced (diagram a b) ∧ ∀ i j, 0 ≤ diagram a b i j := by
  constructor
  · intro i j
    have u := single a i j
    have v := single b i j
    unfold diagram
    omega
  intro i j
  unfold diagram point delta
  split_ifs <;> omega

theorem exact_catalog (f : Pattern) :
    image f ∈ catalog ↔ Balanced f ∧ ∀ u v, 0 ≤ f u v := by
  simp only [catalog,List.mem_dedup,List.mem_flatMap,List.mem_map]
  constructor
  · rintro ⟨a,_,b,_,e⟩
    rw [← unique_image e]
    exact valid a b
  rintro ⟨h,n⟩
  obtain ⟨a,b,e⟩ := classify h n
  exact ⟨a,listed a,b,listed b,congrArg image e.symm⟩

theorem count : catalog.length = 55 := by decide +kernel
theorem distinct : catalog.Nodup := List.nodup_dedup _
#print axioms exact_catalog
#print axioms count
#print axioms distinct
end RectangleAudit.Torus


