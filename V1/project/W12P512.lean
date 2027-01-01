import MatrixReader
namespace RectangleAudit.Matrix.H12
noncomputable def P512p0 : Page := matrixPage "formal/small12/P512.bin" width 8192 page 0
noncomputable def P512p1 : Page := matrixPage "formal/small12/P512.bin" width 8192 page 1
noncomputable def P512p2 : Page := matrixPage "formal/small12/P512.bin" width 8192 page 2
noncomputable def P512p3 : Page := matrixPage "formal/small12/P512.bin" width 8192 page 3
noncomputable def P512p4 : Page := matrixPage "formal/small12/P512.bin" width 8192 page 4
noncomputable def P512p5 : Page := matrixPage "formal/small12/P512.bin" width 8192 page 5
noncomputable def P512p6 : Page := matrixPage "formal/small12/P512.bin" width 8192 page 6
noncomputable def P512p7 : Page := matrixPage "formal/small12/P512.bin" width 8192 page 7
noncomputable def P512 := row [P512p0,P512p1,P512p2,P512p3,P512p4,P512p5,P512p6,P512p7]
end RectangleAudit.Matrix.H12
