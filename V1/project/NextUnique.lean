import Typical
import Spectral
namespace RectangleAudit.Entropy
open Finset Ledger StripGeneral.Rectangle Band Stationary CutData Window
noncomputable section
variable {h n t : Nat}
abbrev Rect (h n : Nat) := Board (9+h+9) n
def flag (x : Rect h n) (t : Nat) :=
  errors x t + (if t<10 then 1 else 0) + (if n<t+9 then 1 else 0)
def Keys := Nat × Nat
def key (x : Rect h n) (t : Nat) : Nat × Nat :=
  (tag (seq x false t),tag (seq x true t))
def Same (x y : Rect h n) (t : Nat) : Prop := ∀ j, j ≤ t → col x j = col y j
variable {x y : Rect h n}
theorem sameSeq (e : Same x y t) (b : Bool) : seq x b t = seq y b t := by
  unfold seq vec
  rw [e _ (by omega),e _ (by omega)]

theorem sameKey (e : Same x y t) : key x t = key y t := by
  rw [key,key,sameSeq e,sameSeq e]

theorem sameCells (e : Same x y t) (i j : Nat) (hj : j < t) :
    cells x i j = cells y i j := by
  have a := e (j+1) (by omega)
  simp only [col,List.getD_cons_succ] at a
  rw [cells,cells,a]

theorem clean_cross (hx : Legal x) (u : flag x t = 0)
    (i : Nat) (l : 9 ≤ i) (r : i < 9+h) :
    excess (cells x) i (t-1) = 0 := by
  unfold flag errors at u
  have z := column_zero x hx t (by split_ifs at u <;> omega)
    (by split_ifs at u <;> omega) (by omega)
  rw [show i=9+(i-9) by omega]
  exact z _ (by omega)

theorem next_unique (hx : Legal x) (hy : Legal y) (e : Same x y t)
    (u : flag x t = 0) (v : flag y t = 0) (k : key x (t+1) = key y (t+1)) :
    col x (t+1) = col y (t+1) := by
  have a : 10 ≤ t := by unfold flag at u; split_ifs at u <;> omega
  have top := Label.tag_unique (congrArg Prod.fst k)
  have bot := Label.tag_unique (congrArg Prod.snd k)
  have z (b : Bool) (i : Fin 9) :
      cells x (row h b i.val) t = cells y (row h b i.val) t := by
    have p : seq x b (t+1) = seq y b (t+1) := by cases b; exact top; exact bot
    have q : vec x b (t+1) = vec y b (t+1) := congrArg State.last p
    rw [← vec_cell,← vec_cell,q]
  funext i
  apply Fin.ext
  suffices cells x i.val t = cells y i.val t by
    simpa only [cells,col,List.getD_cons_succ,value,dif_pos i.isLt,Nat.cast_inj] using this
  by_cases lo : i.val<9
  · exact z false ⟨_,lo⟩
  by_cases hi : 9+h ≤ i.val
  · have p := z true ⟨9+h+8-i.val,by omega⟩
    simp only [row,if_true,show 9+h+8-(9+h+8-i.val)=i.val by omega] at p
    exact p
  have p := clean_cross hx u i (by omega) (by omega)
  have q := clean_cross hy v i (by omega) (by omega)
  unfold excess at p q
  rw [sameCells e _ _ (by omega),sameCells e _ _ (by omega),
      sameCells e _ _ (by omega),sameCells e _ _ (by omega)] at p
  rw [show t-1+1=t by omega] at p q
  omega
#print axioms next_unique
end
end RectangleAudit.Entropy
