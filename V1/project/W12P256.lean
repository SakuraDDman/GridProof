import MatrixReader
namespace RectangleAudit.Matrix.H12
noncomputable def P256p0 : Page := matrixPage "formal/small12/P256.bin" width 8192 page 0
noncomputable def P256p1 : Page := matrixPage "formal/small12/P256.bin" width 8192 page 1
noncomputable def P256p2 : Page := matrixPage "formal/small12/P256.bin" width 8192 page 2
noncomputable def P256p3 : Page := matrixPage "formal/small12/P256.bin" width 8192 page 3
noncomputable def P256p4 : Page := matrixPage "formal/small12/P256.bin" width 8192 page 4
noncomputable def P256p5 : Page := matrixPage "formal/small12/P256.bin" width 8192 page 5
noncomputable def P256p6 : Page := matrixPage "formal/small12/P256.bin" width 8192 page 6
noncomputable def P256p7 : Page := matrixPage "formal/small12/P256.bin" width 8192 page 7
noncomputable def P256 := row [P256p0,P256p1,P256p2,P256p3,P256p4,P256p5,P256p6,P256p7]
end RectangleAudit.Matrix.H12
