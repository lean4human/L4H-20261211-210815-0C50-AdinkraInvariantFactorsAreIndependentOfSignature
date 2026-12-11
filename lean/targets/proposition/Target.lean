import Mathlib

def wishpool_target_prop : Prop :=
  ∀ (vertexCount colorCount : ℕ), 0 < vertexCount → 0 < colorCount →
    ∀ (neighbor : Fin colorCount → Fin vertexCount → Fin vertexCount)
      (height : Fin vertexCount → ℤ),
      (∀ color, Function.Involutive (neighbor color)) →
      (∀ color v, neighbor color v ≠ v) →
      (∀ v, Function.Injective (fun color => neighbor color v)) →
      (∀ color other v, color ≠ other →
        neighbor other (neighbor color v) = neighbor color (neighbor other v)) →
      (∀ color v, height (neighbor color v) = height v + 1 ∨
        height v = height (neighbor color v) + 1) →
      let totallyOdd (sign : Fin colorCount → Fin vertexCount → ℤ) : Prop :=
        (∀ color v, sign color v = 1 ∨ sign color v = -1) ∧
        (∀ color v, sign color (neighbor color v) = sign color v) ∧
        (∀ color other v, color ≠ other →
          sign color v * sign other (neighbor color v) *
            sign color (neighbor other v) * sign other v = -1)
      let laplacian (sign : Fin colorCount → Fin vertexCount → ℤ) :
          Matrix (Fin vertexCount) (Fin vertexCount) ℤ :=
        Matrix.of fun v w =>
          if v = w then (colorCount : ℤ)
          else -(Finset.univ.sum fun color : Fin colorCount =>
            if neighbor color v = w then sign color v else 0)
      ∀ (firstSign secondSign : Fin colorCount → Fin vertexCount → ℤ),
        totallyOdd firstSign → totallyOdd secondSign →
        ∃ (rowChange columnChange : Matrix (Fin vertexCount) (Fin vertexCount) ℤ),
          IsUnit rowChange.det ∧ IsUnit columnChange.det ∧
            rowChange * laplacian firstSign * columnChange = laplacian secondSign
