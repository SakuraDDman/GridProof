import Packed
namespace RectangleAudit.Matrix
open Pack
abbrev Rows := Nat → Nat
def mask (s q : Nat) := tile (16*(2*s)) q (fill s 65535)
theorem mask_at (s q j i : Nat) (hj : j < q) (hi : i < s) :
    field (mask s q) (2*s*j+i) = 65535 := by
  have hv : fill s 65535 < 2^(16*(2*s)) := by
    rw [Nat.pow_mul]
    exact Nat.lt_trans (tile_lt 16 s 65535 (by decide))
      (Nat.pow_lt_pow_right (by decide) (by omega))
  rw [mask,field_inside _ (2*s) _ _ (by omega),
    tile_nth _ _ _ _ (by omega) hv hj,field_fill _ _ _ (by decide) hi]

def block (s q : Nat) (A : Rows) (a x y : Nat) :=
  (A (a+x) >>> (16*y)) &&& mask s q

def pair (s q : Nat) (A B : Rows) (a : Nat) : Bool :=
  (block s q A a 0 0 == block s q B a 0 0) &&
  (block s q A a 0 s == block s q B a s 0) &&
  (block s q A a s 0 == block s q B a 0 s) &&
  (block s q A a s s == block s q B a s s)

theorem read_block {s q a b x y : Nat} {A B : Rows}
    (p : pair s q A B a) (hx : x=0 ∨ x=s) (hy : y=0 ∨ y=s)
    (hb : b < 2*s*q) (low : b%(2*s)<s) :
    field (A (a+x)) (b+y) = field (B (a+y)) (b+x) := by
  have sel : field (mask s q) b = 65535 := by
    have h := mask_at s q (b/(2*s)) (b%(2*s))
      ((Nat.div_lt_iff_lt_mul (by omega)).mpr (by rwa [Nat.mul_comm])) low
    rwa [Nat.add_comm, Nat.mod_add_div] at h
  have eq : block s q A a x y = block s q B a y x := by
    simp only [pair,Bool.and_eq_true,beq_iff_eq] at p
    rcases hx with rfl|rfl <;> rcases hy with rfl|rfl
    · exact p.1.1.1
    · exact p.1.1.2
    · exact p.1.2
    · exact p.2
  have r (C : Rows) (u v : Nat) : field (block s q C a u v) b = field (C (a+u)) (b+v) := by
    rw [block,field_and,sel,field_down,Nat.add_comm v b]
    exact Nat.and_two_pow_sub_one_of_lt_two_pow (n:=16) (Nat.mod_lt _ (by decide))
  rw [← r,← r B,eq]

def weave (s i j : Nat) := i - i%s + j%s

theorem index (s q i j : Nat) (hs : 0 < s) (hi : i < 2*s*q) :
    ∃ a x, a < 2*s*q ∧ a%(2*s)<s ∧ (x=0 ∨ x=s) ∧
      weave s i j = a+x ∧ a = i-i%(2*s)+j%s ∧ i%(2*s) = x+i%s := by
  have h := Nat.mod_lt i (show 0<2*s by omega)
  have r := Nat.mod_lt j hs
  have u := Nat.mod_le i (2*s)
  have v : i%(2*s)%s = i%s := Nat.mod_mod_of_dvd _ (Nat.dvd_mul_left s 2)
  have t : i/(2*s)<q := (Nat.div_lt_iff_lt_mul (by omega)).mpr (by rwa [Nat.mul_comm])
  have w := Nat.mul_le_mul_left (2*s) t
  rw [Nat.mul_succ] at w
  have z := Nat.mod_add_div i (2*s)
  have a : (i-i%(2*s)+j%s)%(2*s) = j%s := by
    rw [show i-i%(2*s)=2*s*(i/(2*s)) by omega,Nat.add_comm,Nat.add_mul_mod_self_left,
      Nat.mod_eq_of_lt (by omega)]
  unfold weave
  by_cases h' : i%(2*s)<s
  · rw [Nat.mod_eq_of_lt h'] at v
    exact ⟨_,0,by omega,by rw [a];omega,Or.inl rfl,by omega,rfl,by omega⟩
  rw [Nat.mod_eq_sub_mod (by omega : s ≤ i%(2*s)),Nat.mod_eq_of_lt (by omega)] at v
  exact ⟨_,s,by omega,by rw [a];omega,Or.inr rfl,by omega,rfl,by omega⟩

theorem exchange {s q : Nat} {A B : Rows} (hs : 0<s)
    (ok : ∀ a, a<2*s*q → a%(2*s)<s → pair s q A B a)
    (i j : Nat) (hi : i<2*s*q) (hj : j<2*s*q) :
    field (A (weave s i j)) (weave s j i) =
    field (B (weave (2*s) i j)) (weave (2*s) j i) := by
  obtain ⟨a,x,ha,la,hx,e,u,v⟩ := index s q i j hs hi
  obtain ⟨b,y,hb,lb,hy,f,w,z⟩ := index s q j i hs hj
  rw [e,f,read_block (ok a ha la) hx hy hb lb]
  rw [show weave (2*s) i j = a+y by unfold weave;omega,
      show weave (2*s) j i = b+x by unfold weave;omega]

#print axioms exchange
end RectangleAudit.Matrix

