/-!
# Matrix Multiplication Exponent (ω) — Verified Strassen 7-Multiplication Identity

This module formalizes 2×2 integer matrices, standard 8-multiplication matrix
multiplication, and Strassen's 1969 7-multiplication algorithm, and gives a
complete machine-checked proof that both compute identical products.

All theorems in this file are completely proved without unproven placeholders.
-/

namespace FormalMathArchive.MatrixMultiplication

/-- A 2×2 matrix over `Int`. -/
structure Mat2 where
  a11 : Int
  a12 : Int
  a21 : Int
  a22 : Int
  deriving DecidableEq, Repr

/-- Standard schoolbook 2×2 matrix multiplication (8 scalar multiplications). -/
def standardMul (A B : Mat2) : Mat2 where
  a11 := A.a11 * B.a11 + A.a12 * B.a21
  a12 := A.a11 * B.a12 + A.a12 * B.a22
  a21 := A.a21 * B.a11 + A.a22 * B.a21
  a22 := A.a21 * B.a12 + A.a22 * B.a22

/-- Strassen's 1969 2×2 matrix multiplication (7 scalar multiplications). -/
def strassenMul (A B : Mat2) : Mat2 :=
  let m1 := (A.a11 + A.a22) * (B.a11 + B.a22)
  let m2 := (A.a21 + A.a22) * B.a11
  let m3 := A.a11 * (B.a12 - B.a22)
  let m4 := A.a22 * (B.a21 - B.a11)
  let m5 := (A.a11 + A.a12) * B.a22
  let m6 := (A.a21 - A.a11) * (B.a11 + B.a12)
  let m7 := (A.a12 - A.a22) * (B.a21 + B.a22)
  { a11 := m1 + m4 - m5 + m7
    a12 := m3 + m5
    a21 := m2 + m4
    a22 := m1 - m2 + m3 + m6 }

/-- Strassen's 7-multiplication algorithm is algebraically identical to
    standard 2×2 matrix multiplication for all integer matrices. -/
theorem strassenMul_eq_standardMul (A B : Mat2) :
    strassenMul A B = standardMul A B := by
  cases A with
  | mk a11 a12 a21 a22 =>
    cases B with
    | mk b11 b12 b21 b22 =>
      simp only [strassenMul, standardMul, Mat2.mk.injEq]
      refine ⟨?_, ?_, ?_, ?_⟩ <;>
        (simp only [Int.add_mul, Int.mul_add, Int.sub_mul, Int.mul_sub]; omega)

end FormalMathArchive.MatrixMultiplication
