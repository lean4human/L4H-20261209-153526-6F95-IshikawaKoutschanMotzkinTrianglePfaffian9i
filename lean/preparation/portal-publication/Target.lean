import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Data.Matrix.Basic
import Mathlib.GroupTheory.Perm.Sign
import Mathlib.GroupTheory.Perm.Fin
import Mathlib.Tactic.NormNum

/-!
Ishikawa and Koutschan, Zeilberger's Holonomic Ansatz for Pfaffians,
arXiv:1201.5253v2, Section 6, Conjecture 9(i).
-/

open scoped BigOperators

/-- The listing of a matching with each pair increasing and the pairs ordered by first entry. -/
private def normalizedListings (n : ℕ) : Finset (Equiv.Perm (Fin (2 * n))) :=
  (Finset.univ : Finset (Equiv.Perm (Fin (2 * n)))).filter (fun σ =>
    (∀ i : Fin n, σ ⟨2 * i.val, by omega⟩ < σ ⟨2 * i.val + 1, by omega⟩) ∧
    ∀ i j : Fin n, i < j → σ ⟨2 * i.val, by omega⟩ < σ ⟨2 * j.val, by omega⟩)

/-- The signed matching sum of Section 2, using one normalized listing per matching. -/
private def pfaffian {R : Type*} [CommRing R] {n : ℕ}
    (A : Matrix (Fin (2 * n)) (Fin (2 * n)) R) : R :=
  ∑ σ ∈ normalizedListings n,
    ((Equiv.Perm.sign σ : ℤ) : R) *
      ∏ i : Fin n, A (σ ⟨2 * i.val, by omega⟩) (σ ⟨2 * i.val + 1, by omega⟩)

/-- The height change of a step: `0` is `U = (1,1)`, `1` is `H = (1,0)`, `2` is `D = (1,-1)`. -/
private def stepRise (s : Fin 3) : ℤ := 1 - (s.val : ℤ)

/-- The height of a step word after its first `t` steps. -/
private def heightAfter {len : ℕ} (w : Fin len → Fin 3) (t : ℕ) : ℤ :=
  ∑ i : Fin len, if i.val < t then stepRise (w i) else 0

/-- `𝓜^{(k)}_i`: the number of Motzkin paths from `(0,0)` to `(i-1,k-1)`, that is, step words
of length `i - 1` that never run below the axis and have final height `k - 1`. The value at `i = 0`
enters the matrix only on the diagonal, where it is multiplied by `j - i = 0`. -/
private def motzkinTriangle (k i : ℕ) : ℕ :=
  ((Finset.univ : Finset (Fin (i - 1) → Fin 3)).filter fun w =>
    (∀ t ∈ Finset.range i, 0 ≤ heightAfter w t) ∧ heightAfter w (i - 1) = (k : ℤ) - 1).card

/-- The matrix `((j-i) 𝓜^{(k)}_{i+j-2})_{1 ≤ i,j ≤ 2n}`, indexed from zero. -/
private def pfaffianMatrix (k n : ℕ) : Matrix (Fin (2 * n)) (Fin (2 * n)) ℤ :=
  fun p q => ((q.val : ℤ) - p.val) * motzkinTriangle k (p.val + q.val)

/-- The printed right-hand side of part (i). -/
private def printedValue (k n : ℕ) : ℚ :=
  if k ∣ n then
    ∏ i ∈ Finset.range (n / k), ∏ j ∈ Finset.range k, (4 * (k : ℚ) * i + 2 * j + k)
  else if k % 2 = 1 ∧ k ∣ n + k / 2 then
    (∏ j ∈ Finset.Icc 1 (k / 2), 1 / (2 * (j : ℚ) - k)) *
      ∏ i ∈ Finset.range ((n + k / 2) / k), ∏ j ∈ Finset.Icc 1 k, (4 * (k : ℚ) * i + 2 * j - k)
  else 0

/-- Part (i) of Conjecture 9, for all positive integers `k` and `n`. -/
def wishpool_target_prop : Prop :=
  ∀ k n : ℕ, 0 < k → 0 < n → ((pfaffian (pfaffianMatrix k n) : ℤ) : ℚ) = printedValue k n
