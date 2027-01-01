import EndRules
namespace Pack
theorem byChunks (p : Nat → Bool)
    (c0 : chunk p 0 = true)
    (c1 : chunk p 1 = true)
    (c2 : chunk p 2 = true)
    (c3 : chunk p 3 = true)
    (c4 : chunk p 4 = true)
    (c5 : chunk p 5 = true)
    (c6 : chunk p 6 = true)
    (c7 : chunk p 7 = true)
    (c8 : chunk p 8 = true)
    (c9 : chunk p 9 = true)
    (c10 : chunk p 10 = true)
    (c11 : chunk p 11 = true)
    (c12 : chunk p 12 = true)
    (c13 : chunk p 13 = true)
    (c14 : chunk p 14 = true)
    (c15 : chunk p 15 = true)
    (c16 : chunk p 16 = true)
    (c17 : chunk p 17 = true)
    (c18 : chunk p 18 = true)
    (c19 : chunk p 19 = true)
    (c20 : chunk p 20 = true)
    (c21 : chunk p 21 = true)
    (c22 : chunk p 22 = true)
    (c23 : chunk p 23 = true)
    (c24 : chunk p 24 = true)
    (c25 : chunk p 25 = true)
    (c26 : chunk p 26 = true)
    (c27 : chunk p 27 = true)
    (c28 : chunk p 28 = true)
    (c29 : chunk p 29 = true)
    (c30 : chunk p 30 = true)
    (c31 : chunk p 31 = true)
    (c32 : chunk p 32 = true)
    (c33 : chunk p 33 = true)
    (c34 : chunk p 34 = true)
    (c35 : chunk p 35 = true)
    : (List.range 1296).all p = true := by
  apply merge
  intro i hi
  have u : i=0 ∨ i=1 ∨ i=2 ∨ i=3 ∨ i=4 ∨ i=5 ∨ i=6 ∨ i=7 ∨ i=8 ∨ i=9 ∨ i=10 ∨ i=11 ∨ i=12 ∨ i=13 ∨ i=14 ∨ i=15 ∨ i=16 ∨ i=17 ∨ i=18 ∨ i=19 ∨ i=20 ∨ i=21 ∨ i=22 ∨ i=23 ∨ i=24 ∨ i=25 ∨ i=26 ∨ i=27 ∨ i=28 ∨ i=29 ∨ i=30 ∨ i=31 ∨ i=32 ∨ i=33 ∨ i=34 ∨ i=35 := by omega
  rcases u with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact c0
  · exact c1
  · exact c2
  · exact c3
  · exact c4
  · exact c5
  · exact c6
  · exact c7
  · exact c8
  · exact c9
  · exact c10
  · exact c11
  · exact c12
  · exact c13
  · exact c14
  · exact c15
  · exact c16
  · exact c17
  · exact c18
  · exact c19
  · exact c20
  · exact c21
  · exact c22
  · exact c23
  · exact c24
  · exact c25
  · exact c26
  · exact c27
  · exact c28
  · exact c29
  · exact c30
  · exact c31
  · exact c32
  · exact c33
  · exact c34
  · exact c35
#print axioms byChunks
end Pack
