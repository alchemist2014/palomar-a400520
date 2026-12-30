module

public import Mathlib

@[expose] public section

/-!
# OEIS A400520: the conjecture a(n) > 0

A400520 (A. Ratushnyak, Nov 2026): a(n) is the least multiplier k such that either n*k or n*k+1
is a square, and either n*k or n*k+1 is a triangular number, or -1 if no such k exists.
The OEIS entry conjectures a(n) > 0, that is, such a k >= 1 always exists.
-/

namespace A400520

/-- **A400520: the conjecture a(n) > 0 is true.** For every natural number n there is k >= 1
such that n*k or n*k+1 is a square and n*k or n*k+1 is a triangular number. -/
theorem conjecture (n : ℕ) :
    ∃ k, 1 ≤ k ∧ (IsSquare (n * k) ∨ IsSquare (n * k + 1)) ∧
      ((∃ t, n * k = t * (t + 1) / 2) ∨ (∃ t, n * k + 1 = t * (t + 1) / 2)) := by
  sorry

end A400520
