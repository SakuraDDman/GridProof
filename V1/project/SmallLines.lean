import SmallUnique
import SmallPrice
open StripGeneral.Rectangle
namespace RectangleAudit.Half
variable {m : Nat}

def down (s : State m) (i : Nat) : Cell :=
  if h : i<m then ⟨(s.last ⟨i,h⟩).val,s.need ⟨i,h⟩⟩ else empty

def rest (s : State m) (i : Nat) : Nat → Line
  | 0 => []
  | n+1 => down s i :: rest s (i+1) n

def prev (b : Col m) (i : Nat) := if i=0 then 0 else value b (i-1)

theorem val_down (s : State m) (i : Nat) : (down s i).b = value s.last i := by
  unfold down value
  split <;> rfl

theorem val_le (b : Col m) (i : Nat) : value b i ≤ 2 := by
  unfold value
  split
  · exact Nat.le_of_lt_succ (b _).isLt
  omega

theorem next (b : Col m) (i : Nat) : prev b (i+1) = value b i := by simp [prev]

theorem val_demand (s : State m) (i : Nat) :
    (down s i).d ≤ 2 - prev s.last i - value s.last i - value s.last (i+1) := by
  by_cases h : i<m
  · have a := s.valid ⟨i,h⟩
    simp only [StripGeneral.Rectangle.cap] at a
    simp only [down,h,dif_pos,value,prev] at *
    omega
  simp [down,h,empty]

theorem head_bound {p r : Nat} {l : Line} (g : Good p 2 l)
    (h : (first l).b ≤ r) : Good p r l := by
  cases l with
  | nil => trivial
  | cons x xs => exact ⟨⟨h,g.1.2⟩,g.2⟩

theorem attach {p : Nat} {x : Cell} {l : Line} (u : x.b≤2)
    (h : x.d ≤ 2-p-x.b-(first l).b) (v : Good x.b 2 l) : Good p 2 (x::l) := by
  have w : (first l).b ≤ 2 := by
    cases l with
    | nil => exact Nat.zero_le _
    | cons y ys => exact v.1.1
  exact ⟨⟨u,by omega⟩,head_bound v (by unfold cap;split <;> omega)⟩

theorem rest_good (s : State m) (i n p : Nat) (hp : p ≤ prev s.last i) :
    Good p 2 (rest s i n) := by
  induction n generalizing i p with
  | zero => trivial
  | succ n ih =>
    rw [rest]
    apply attach
    · rw [val_down];exact val_le _ _
    · have d := val_demand s i
      rw [val_down]
      cases n with
      | zero => simp [rest,first,empty];omega
      | succ n => simp only [rest,first,List.headD_cons,val_down];omega
    · apply ih;rw [val_down,next];exact Nat.le_refl _

theorem rest_len (s : State m) (i n : Nat) : (rest s i n).length = n := by
  induction n generalizing i with
  | zero => rfl
  | succ n ih => simp [rest,ih]

theorem rest_cat (s : State m) (i n k : Nat) :
    rest s i (n+k) = rest s i n ++ rest s (i+n) k := by
  induction n generalizing i with
  | zero => simp [rest]
  | succ n ih =>
    rw [Nat.succ_add,rest,rest,ih,List.cons_append,show i+1+n=i+(n+1) by omega]

def trim (x : Nat) : Line → Line
  | [] => []
  | y::ys => ⟨y.b,y.d-x⟩::ys

def build (s : State m) (b : Col m) (start : Nat) : Nat → Nat → Line
  | 0,_ => []
  | n+1,p =>
    let i := start+n
    let x := value b i
    ⟨x,2-prev b i-x-value s.last i-p⟩ :: build s b start n x

theorem built_good (s : State m) (b : Col m) (i n p : Nat) :
    Good p 2 (build s b i n p) := by
  induction n generalizing p with
  | zero => trivial
  | succ n ih =>
    simp only [build]
    apply attach (val_le _ _) _ (ih _)
    have w : (first (build s b i n (value b (i+n)))).b ≤ prev b (i+n) := by
      cases n with
      | zero => exact Nat.zero_le _
      | succ n => simp [build,first,prev]
    dsimp
    omega

theorem trim_build (s : State m) (b : Col m) (i n x : Nat) :
    trim x (build s b i n 0) = build s b i n x := by
  cases n <;> simp [build,trim]

theorem built_len (s : State m) (b : Col m) (i n x : Nat) :
    (build s b i n x).length = n := by
  induction n generalizing x with
  | zero => rfl
  | succ n ih => simp [build,ih]


theorem built_correct (s : State m) (b : Col m) (i n : Nat) (h : i+n≤m) :
    build s b i n (value b (i+n)) = (rest (appendCol s b) i n).reverse := by
  induction n with
  | zero => rfl
  | succ n ih =>
    have hi : i+n<m := by omega
    have cell : down (appendCol s b) (i+n) =
        ⟨value b (i+n),2-prev b (i+n)-value b (i+n)-value s.last (i+n)-value b (i+n+1)⟩ := by
      simp only [down,hi,dif_pos,appendCol,StripGeneral.Rectangle.cap,value,prev]
      congr 1
      omega
    rw [build,ih (by omega),rest_cat,rest,rest,List.reverse_append,cell]
    rfl

theorem boundary (b : Col m) : value b m = 0 := by simp [value]
theorem edge_cost (s : State m) (b : Col m) (e : Edge s (appendCol s b)) (i : Nat) :
    (down s i).d ≤ value b i := by
  unfold down value
  split
  · exact e.1 _
  exact Nat.zero_le _

theorem same_line {s t : State m} (h : rest s 0 m = rest t 0 m) : s = t := by
  have test (i n j : Nat) (a : rest s i n = rest t i n) (b : i≤j) (c : j<i+n) :
      down s j = down t j := by
    induction n generalizing i with
    | zero => omega
    | succ n ih =>
      simp only [rest,List.cons.injEq] at a
      by_cases u : i=j
      · exact u ▸ a.1
      exact ih (i+1) a.2 (by omega) (by omega)
  have e (i : Fin m) : s.last i = t.last i ∧ s.need i = t.need i := by
    have q := test 0 m i h (Nat.zero_le _) (by omega)
    simp [down,i.isLt] at q
    exact ⟨Fin.ext q.1,q.2⟩
  have l := funext (fun i => (e i).1)
  have r := funext (fun i => (e i).2)
  cases s;cases t;simp_all
#print axioms built_correct
#print axioms same_line
end RectangleAudit.Half
