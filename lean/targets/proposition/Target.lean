import Mathlib.RingTheory.FiniteType

/-- `r` is regular for the dimension homomorphism `α`: `α(r) ≠ 0` and `x · r = α(x) r` for all `x`. -/
def KnutsonFiniteSubindex.IsRegularElement {R : Type*} [CommRing R] (α : R →+* ℤ) (r : R) : Prop :=
  α r ≠ 0 ∧ ∀ x : R, x * r = α x • r

/-- The Knutson Index `𝒦_r(x)`: the non-negative integer `m` with `Rx ∩ ℤr = mℤr`, that is, the least positive `m`
with `m r ∈ Rx`, and `0` when there is none. -/
noncomputable def KnutsonFiniteSubindex.knutsonIndex {R : Type*} [CommRing R] (r x : R) : ℕ :=
  sInf {m : ℕ | 0 < m ∧ ∃ y : R, y * x = (m : ℤ) • r}

/-- `S(x) = {s ∈ S : s · x ∈ ℤr}`. -/
noncomputable def KnutsonFiniteSubindex.eligible {R : Type*} [CommRing R] (r : R) (S : Finset R) (x : R) : Finset R := by
  classical
  exact S.filter fun s => ∃ m : ℤ, s * x = m • r

/-- The index `m` with `s · x = m r`, for an eligible `s`. -/
noncomputable def KnutsonFiniteSubindex.eligibleIndex {R : Type*} [CommRing R] (r s x : R) : ℤ := by
  classical
  exact if h : ∃ m : ℤ, s * x = m • r then h.choose else 0

/-- The Knutson `S`-subindex `𝒦_r^S(x) = gcd Ind(x)`, with `Ind(x) = {m : s · x = m r, s ∈ S(x)}`, and `∞` when
`S(x) = ∅`. -/
noncomputable def KnutsonFiniteSubindex.knutsonSubindex {R : Type*} [CommRing R] (r : R) (S : Finset R) (x : R) : ℕ∞ :=
  if (KnutsonFiniteSubindex.eligible r S x).Nonempty then
    ((KnutsonFiniteSubindex.eligible r S x).gcd fun s => (KnutsonFiniteSubindex.eligibleIndex r s x).natAbs : ℕ)
  else ⊤

/-- Question 2.5 in Global Representation Ring and Knutson Index. -/
def wishpool_target_prop : Prop :=
  ∀ (R : Type) [CommRing R] [Algebra.FiniteType ℤ R] (α : R →+* ℤ) (r : R),
    KnutsonFiniteSubindex.IsRegularElement α r →
    ∃ S : Finset R, ∀ x : R,
      (KnutsonFiniteSubindex.knutsonIndex r x : ℕ∞) = KnutsonFiniteSubindex.knutsonSubindex r S x
