import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

open scoped BigOperators

/-- The phase of the generalized Bell basis, exp(2πi/d). -/
noncomputable def StarkeSwapping.omega (d : ℕ) : ℂ := Complex.exp ((2 * Real.pi / d : ℝ) * Complex.I)

/-- The unnormalized AB state obtained by the Bell outcome (p,q) on CC'.
The computational basis ket |p+k,k⟩ is represented by its delta function. -/
noncomputable def StarkeSwapping.phi (d : ℕ) [NeZero d] (c b : ZMod d → ℂ) (p q : ZMod d) :
    (ZMod d × ZMod d) → ℂ :=
  fun x => (1 / (Real.sqrt d : ℂ)) * ∑ k : ZMod d,
    c (p + k) * b k * star (StarkeSwapping.omega d) ^ (q.val * k.val) *
      if x = (p + k, k) then 1 else 0

/-- The Hilbert norm in the computational orthonormal basis. -/
noncomputable def StarkeSwapping.stateNorm (d : ℕ) [NeZero d] (v : (ZMod d × ZMod d) → ℂ) : ℝ :=
  Real.sqrt (∑ x, ‖v x‖ ^ 2)

/-- The probability of the Bell outcome (p,q), the squared Hilbert norm of the unnormalized state. -/
noncomputable def StarkeSwapping.prob (d : ℕ) [NeZero d] (c b : ZMod d → ℂ) (p q : ZMod d) : ℝ :=
  StarkeSwapping.stateNorm d (StarkeSwapping.phi d c b p q) ^ 2

/-- The l₁ entanglement for Schmidt coefficients a in ∑k aₖ |σ(k),k⟩.
The sum is over ordered pairs of distinct indices. -/
noncomputable def StarkeSwapping.El1 (d : ℕ) [NeZero d] (a : ZMod d → ℂ) : ℝ :=
  ∑ j, ∑ k, if j = k then 0 else ‖a j * a k‖

/-- The outcome-weighted entanglement of the normalized post-measurement states.
Zero-probability outcomes contribute zero. Each state has Schmidt support σ(k)=p+k. -/
noncomputable def StarkeSwapping.averageEl1 (d : ℕ) [NeZero d] (c b : ZMod d → ℂ) : ℝ :=
  ∑ p, ∑ q, if StarkeSwapping.prob d c b p q = 0 then 0 else
    StarkeSwapping.prob d c b p q * StarkeSwapping.El1 d (fun k =>
      StarkeSwapping.phi d c b p q (p + k, k) / (StarkeSwapping.stateNorm d (StarkeSwapping.phi d c b p q) : ℂ))

/-- The improved upper-bound conjecture of Starke, Basso, Céleri and Maziero.
The paper's second coefficient vector dₖ is renamed bₖ. -/
def wishpool_target_prop : Prop :=
  ∀ (d : ℕ) [NeZero d] (c b : ZMod d → ℂ), 2 ≤ d →
    (∑ j, ‖c j‖ ^ 2) = 1 → (∑ k, ‖b k‖ ^ 2) = 1 →
    StarkeSwapping.averageEl1 d c b ≤
      StarkeSwapping.El1 d c * StarkeSwapping.El1 d b / ((d : ℝ) - 1)
