import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# lean-stochastic-thermodynamics, Tier 1 pilot

This library states a recorded schema form of the
thermodynamic uncertainty relation in Lean, over the
recorded flux class, and proves the first entropy
production algebra in the same file.

Stochastic thermodynamics studies small systems driven
away from equilibrium. A finite Markov jump process moves
between finitely many states. In a steady state, each
ordered pair of states carries a forward flux and a
backward flux. Their difference is the steady-state
current. The entropy production rate is a sum over pairs
of a flux difference times the log of a flux ratio.
Seifert wrote a research letter on the field in 2005.
The review is Seifert 2012. Barato and Seifert proposed
the thermodynamic uncertainty relation in 2015 and
proved restricted cases. The general proof for finite
Markov jump processes is Gingrich, Horowitz, Perunov
and England (2016). For a steady-state current, the
relative uncertainty, variance over mean squared, is
at least 2 over the entropy production rate. Jarzynski (1997) and Crooks
(1999) proved fluctuation theorems for driven systems.

The OpenRSI bench task this library records in schema
form is lean-tur-steady-state, the thermodynamic
uncertainty relation class. This file does not prove
that relation. It states it as a recorded schema form.
It proves entropy production nonnegativity in the
recorded flux class, and it proves two algebra
consequences of the product form of the relation. The
product form enters those two theorems as the named
hypothesis `TURBound`. No theorem in this file proves
`TURBound` itself.

Neither Physlib nor Mathlib holds stochastic
thermodynamics or entropy production in any form. The
audit is in the expansion run workspace, file
evidence/audit-v7.txt.

## How the recorded data works

A flux record holds two functions on ordered pairs of a
finite state type: the forward fluxes `F` and the
backward fluxes `B`. In the stated class every flux is
positive, and the backward flux of a pair is the forward
flux of the swapped pair. The results here run on the
recorded numbers. They are exact. Their scope is the
recorded class, and the README says so. The step from a
continuous-time Markov jump process to the recorded
fluxes is a GAP item. The zero-flux boundary, where a
flux is 0 and the log ratio needs a limit convention,
is also a GAP item.
-/

namespace StochasticThermodynamics

open Finset

/-- The entropy production term of one ordered pair, for
positive fluxes x and y: (x - y) * log (x / y). -/
noncomputable def entropyTerm (x y : ℝ) : ℝ :=
  (x - y) * Real.log (x / y)

/-- The steady-state current of one ordered pair: the
forward flux minus the backward flux. -/
def current {ι : Type*} (F B : ι → ι → ℝ) (i j : ι) : ℝ :=
  F i j - B i j

/-- One recorded flux data set for a finite Markov jump
process in steady state, at the level of recorded
numbers. `F` holds the forward fluxes and `B` holds the
backward fluxes. The stated class hypotheses are: every
forward flux is positive, every backward flux is
positive, and the backward flux of a pair is the forward
flux of the swapped pair. -/
structure FluxData (ι : Type*) [Fintype ι] where
  /-- The forward fluxes. -/
  F : ι → ι → ℝ
  /-- The backward fluxes. -/
  B : ι → ι → ℝ
  /-- Every forward flux is positive. -/
  F_pos : ∀ i j, 0 < F i j
  /-- Every backward flux is positive. -/
  B_pos : ∀ i j, 0 < B i j
  /-- The pairing fact: B i j = F j i. -/
  pairing : ∀ i j, B i j = F j i

/-- The entropy production of a flux record: the sum of
the entropy term over all ordered pairs. The ordered
pair sum counts each unordered pair twice. The diagonal
terms, with i equal to j, are zero. This sum therefore
equals twice the standard steady-state entropy
production rate. -/
noncomputable def entropyProduction {ι : Type*} [Fintype ι]
    (d : FluxData ι) : ℝ :=
  ∑ i, ∑ j, entropyTerm (d.F i j) (d.B i j)

/-- The hypothesis form of the thermodynamic uncertainty
relation in this file, in product form: the entropy
production rate `σ` times the current variance `v` is at
least twice the squared current mean `m`. This def is a
named hypothesis. The two algebra theorems below take
`TURBound σ v m` as a hypothesis. No theorem in this
file proves `TURBound`. -/
def TURBound (σ v m : ℝ) : Prop :=
  σ * v ≥ 2 * m ^ 2

/-- A recorded schema form of the thermodynamic
uncertainty relation, the bench task lean-tur-steady-state
class, over recorded parameters. The schema says: for a
steady-state current of a finite Markov jump process,
with entropy production rate `σ`, current variance `v`,
and current mean `m`, the relative uncertainty `v / m^2`
is at least `2 / σ`. The parameters are recorded numbers.
No Markov process is constructed here, and the variance
and the mean are not built from a process. This file
does not prove this statement. The intended domain is
sigma above zero, m not zero, and v at least zero, with
sigma read as the entropy production rate. The bare Prop
does not record those conditions. Source: Barato and
Seifert, Thermodynamic uncertainty relation for
biomolecular processes, Physical Review Letters 114
(2015). -/
def TURStatement (σ v m : ℝ) : Prop :=
  v / m ^ 2 ≥ 2 / σ

/-- A recorded schema form of the Crooks detailed
fluctuation theorem class, over recorded parameters. The schema
says: the ratio of the forward path weight `pf` to the
reverse path weight `pr` is the exponential of the
entropy production `s` along the path. The parameters
are recorded numbers. No path measure is constructed
here. This file does not prove this statement. Source:
Crooks, Entropy production fluctuation theorem and the
nonequilibrium work relation for free energy differences,
Physical Review E 60 (1999). The Jarzynski equality of
1997 is the integral form of the same class, and GAP.md
names it. -/
def FluctuationStatement (pf pr s : ℝ) : Prop :=
  pf / pr = Real.exp s

/-- The entropy term is nonnegative for positive fluxes.
Route: if x is at least y, the ratio is at least 1 and
its log is nonnegative. If x is below y, the difference
and the log are both nonpositive. -/
theorem entropyTerm_nonneg (x y : ℝ) (hx : 0 < x)
    (hy : 0 < y) : 0 ≤ entropyTerm x y := by
  unfold entropyTerm
  by_cases h : y ≤ x
  · have hr : (1 : ℝ) ≤ x / y := by
      rw [le_div_iff₀ hy]
      linarith
    have hlog : 0 ≤ Real.log (x / y) := Real.log_nonneg hr
    have hdiff : 0 ≤ x - y := by linarith
    exact mul_nonneg hdiff hlog
  · push_neg at h
    have hr0 : (0 : ℝ) ≤ x / y := div_nonneg hx.le hy.le
    have hr1 : x / y ≤ 1 := by
      rw [div_le_one hy]
      linarith
    have hlog : Real.log (x / y) ≤ 0 := Real.log_nonpos hr0 hr1
    have hdiff : x - y ≤ 0 := by linarith
    exact mul_nonneg_of_nonpos_of_nonpos hdiff hlog

/-- The entropy term is symmetric under swapping the two
fluxes: (x - y) * log (x / y) = (y - x) * log (y / x),
for positive x and y. -/
theorem entropyTerm_symm (x y : ℝ) (hx : 0 < x)
    (hy : 0 < y) :
    entropyTerm x y = entropyTerm y x := by
  unfold entropyTerm
  have hx0 : x ≠ 0 := ne_of_gt hx
  have hy0 : y ≠ 0 := ne_of_gt hy
  rw [Real.log_div hx0 hy0, Real.log_div hy0 hx0]
  ring

/-- The entropy production of a flux record is
nonnegative, under the positivity class hypotheses of
the record. The proof is a sum of nonnegative terms. -/
theorem entropyProduction_nonneg {ι : Type*} [Fintype ι]
    (d : FluxData ι) : 0 ≤ entropyProduction d := by
  unfold entropyProduction
  apply Finset.sum_nonneg
  intro i _
  apply Finset.sum_nonneg
  intro j _
  exact entropyTerm_nonneg _ _ (d.F_pos i j) (d.B_pos i j)

/-- The current is antisymmetric: J i j + J j i = 0,
under the pairing fact of the record, B i j = F j i and
its mirror. -/
theorem current_antisymm {ι : Type*} [Fintype ι]
    (d : FluxData ι) (i j : ι) :
    current d.F d.B i j + current d.F d.B j i = 0 := by
  unfold current
  rw [d.pairing i j, d.pairing j i]
  ring

/-- The ratio form of the thermodynamic uncertainty
relation, as algebra. This theorem takes `TURBound σ v m`
as a named hypothesis, the hypothesis form of the TUR in
this file. It does not prove `TURBound`. With σ and v
positive and m nonzero, the product form gives
2 / σ ≤ v / m^2. -/
theorem tur_ratio_form (σ v m : ℝ) (h : TURBound σ v m)
    (hσ : 0 < σ) (hv : 0 < v) (hm : m ≠ 0) :
    2 / σ ≤ v / m ^ 2 := by
  have hm2 : (0 : ℝ) < m ^ 2 := sq_pos_of_ne_zero hm
  rw [div_le_div_iff₀ hσ hm2]
  unfold TURBound at h
  linarith [h]

/-- The precision form of the thermodynamic uncertainty
relation, as algebra. This theorem takes `TURBound σ v m`
as a named hypothesis, the hypothesis form of the TUR in
this file. It does not prove `TURBound`. With v
positive, the product form gives m^2 / v ≤ σ / 2. -/
theorem tur_precision_form (σ v m : ℝ) (h : TURBound σ v m)
    (hv : 0 < v) :
    m ^ 2 / v ≤ σ / 2 := by
  have h2 : (0 : ℝ) < 2 := by norm_num
  rw [div_le_div_iff₀ hv h2]
  unfold TURBound at h
  linarith [h]

end StochasticThermodynamics

#print axioms StochasticThermodynamics.entropyTerm_nonneg
#print axioms StochasticThermodynamics.entropyTerm_symm
#print axioms StochasticThermodynamics.entropyProduction_nonneg
#print axioms StochasticThermodynamics.current_antisymm
#print axioms StochasticThermodynamics.tur_ratio_form
#print axioms StochasticThermodynamics.tur_precision_form
