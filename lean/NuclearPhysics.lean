import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# lean-nuclear-physics, Tier 1 pilot

This library builds the recorded problem-level layer of
nuclear physics in Lean: semi-empirical mass formula
algebra in a recorded term class, the mass defect fact,
binding per nucleon facts, the asymmetry term of the
valley of stability, the Coulomb term, and the fission
gain fact. It states the nuclear structure class, the
drip line class, and the neutrinoless double beta decay
class as recorded schema forms in the same file.

The proved layer is elementary real algebra. The
semi-empirical mass formula (Bethe and Weizsaecker
1935 and 1936) is recorded as a sum of five recorded
term values: binding = vol - surf - coul - asym + pair.
This file proves the sum algebra: a volume increase
raises the binding by the same amount, a surface
increase lowers it, and the pairing sign cases. The
nuclear mass is recorded as Z * mp + N * mn - B, and
this file proves the mass defect fact: positive binding
makes the mass smaller than the free nucleon sum. The
asymmetry term is recorded as aA * (N - Z)^2 / A, and
this file proves its nonnegativity and its zero at
N = Z. The Coulomb term is recorded as aC * Z^2 / r
with a recorded radius value r, and this file proves
its positivity.

The stated layer is the structure layer. The nuclear
structure class, the drip line class (Commons
PC-000201 and PC-000207 area), and the neutrinoless
double beta decay class (Commons PC-000157) are stated
as recorded schema forms with named parameters. Each
one is labelled a recorded schema form in its
docstring. No structure, drip line, or decay result of
that layer is proved here. That layer is the GAP step.

Physlib holds zero files on nuclear physics, binding
energy, the semi-empirical mass formula, Weizsaecker,
Bethe, fission, the drip line, and superheavy nuclei.
No file of the Physlib library holds nuclear physics.
In the wider checkout the word nuclear sits in
PhyslibAlpha, in the C*-algebra sense of a nuclear
C*-algebra, and in one bibliography citation. Neither
is nuclear physics. Mathlib holds no nuclear physics. The audit is in the
expansion run workspace, file evidence/audit-y2.txt.

The OpenRSI problem classes this library records: the
nuclear Commons field, 37 problems, with PC-000157
(neutrinoless double beta decay), PC-000188 (the
beam-bottle neutron lifetime discrepancy), PC-000194
(the QCD critical endpoint), PC-000201 and PC-000202
(the neutron drip line beyond neon, and shell
stabilized superheavy nuclei), and PC-000207 (shell
evolution and neutron halos) as the named area ids.

This file proves the first theorems of the recorded
problem-level class. It states recorded schema forms
of the structure classes. It does not prove them.
GAP.md names each gap.
-/

namespace NuclearPhysics

/-- The recorded semi-empirical binding value: the sum
of five recorded term values, vol - surf - coul - asym
+ pair, in the sense of Bethe and Weizsaecker. -/
def semf (vol surf coul asym pair : ℝ) : ℝ :=
  vol - surf - coul - asym + pair

/-- The recorded nuclear mass value: Z * mp + N * mn -
B, with proton count Z, neutron count N, recorded
proton and neutron mass values mp and mn, and binding
value B in matching energy units. -/
def nuclearMass (Z N mp mn B : ℝ) : ℝ :=
  Z * mp + N * mn - B

/-- The recorded asymmetry term of the mass formula:
aA * (N - Z)^2 / A, with asymmetry coefficient aA,
neutron count N, proton count Z, and mass number A. -/
noncomputable def asymTerm (aA N Z A : ℝ) : ℝ :=
  aA * (N - Z) ^ 2 / A

/-- The recorded Coulomb term of the mass formula:
aC * Z^2 / r, with Coulomb coefficient aC, proton
count Z, and a recorded radius value r. -/
noncomputable def coulombTerm (aC Z r : ℝ) : ℝ :=
  aC * Z ^ 2 / r

/-- A recorded schema form of the nuclear structure
class. `NuclearStructure` is a parameter:
`NuclearStructure A` marks the mass number A as one
whose ground state structure a structure theory
assigns. The schema says such a mass number exists and
is positive. The structure layer itself, shell model
and collective model spectra, is not built here. That
layer is the GAP step. This file does not prove this
statement. -/
def NuclearStructureStatement
    (NuclearStructure : ℝ → Prop) : Prop :=
  ∃ A : ℝ, NuclearStructure A ∧ 0 < A

/-- A recorded schema form of the drip line class.
`DripLine` is a parameter: `DripLine Z N` marks the
pair (Z, N) as the last bound isotope of its chain, in
the sense of the drip line area of Commons PC-000201
and PC-000207. The schema says a drip line pair with
positive counts exists. The drip line itself, from a
mass model over the nuclear chart, is not built here.
That layer is the GAP step. This file does not prove
this statement. -/
def DripLineStatement (DripLine : ℝ → ℝ → Prop) :
    Prop :=
  ∃ Z N : ℝ, DripLine Z N ∧ 0 < Z ∧ 0 < N

/-- A recorded schema form of the neutrinoless double
beta decay class, Commons PC-000157. `DoubleBeta` is a
parameter: `DoubleBeta T` marks the half-life value T
as one a neutrinoless double beta decay search
assigns. The schema says a positive half-life value
exists in the recorded class. The decay itself, and
its nuclear matrix elements (Commons PC-000158), are
not built here. That layer is the GAP step. This file
does not prove this statement. -/
def DoubleBetaStatement (DoubleBeta : ℝ → Prop) :
    Prop :=
  ∃ T : ℝ, DoubleBeta T ∧ 0 < T

/-- A volume term increase raises the recorded binding
by the same amount. -/
theorem semf_add_vol (x vol surf coul asym pair : ℝ) :
    semf (vol + x) surf coul asym pair
      = semf vol surf coul asym pair + x := by
  unfold semf
  ring

/-- A surface term increase lowers the recorded
binding: the binding at the larger surface value s2 is
at most the binding at s1. The order fact s1 ≤ s2 is a
hypothesis of the theorem. -/
theorem semf_surface_mono {vol s1 s2 coul asym pair : ℝ}
    (h : s1 ≤ s2) :
    semf vol s2 coul asym pair
      ≤ semf vol s1 coul asym pair := by
  unfold semf
  linarith

/-- The pairing sign case: a positive pairing term
raises the recorded binding above the unpaired sum.
The positivity of pair is a hypothesis of the
theorem. -/
theorem semf_pair_pos {vol surf coul asym pair : ℝ}
    (h : 0 < pair) :
    semf vol surf coul asym 0
      < semf vol surf coul asym pair := by
  unfold semf
  linarith

/-- The mass defect fact: positive binding makes the
recorded nuclear mass smaller than the free nucleon
sum Z * mp + N * mn. The positivity of B is a
hypothesis of the theorem. -/
theorem mass_defect {Z N mp mn B : ℝ} (hB : 0 < B) :
    nuclearMass Z N mp mn B < Z * mp + N * mn := by
  unfold nuclearMass
  linarith

/-- Binding per nucleon is positive when the binding
and the mass number are positive. Both positivity
facts are hypotheses of the theorem. -/
theorem bindingPerNucleon_pos {B A : ℝ} (hB : 0 < B)
    (hA : 0 < A) : 0 < B / A :=
  div_pos hB hA

/-- The asymmetry term is nonnegative when the
asymmetry coefficient is nonnegative and the mass
number is positive. Both facts are hypotheses of the
theorem. -/
theorem asymTerm_nonneg {aA N Z A : ℝ} (haA : 0 ≤ aA)
    (hA : 0 < A) : 0 ≤ asymTerm aA N Z A := by
  unfold asymTerm
  exact div_nonneg (mul_nonneg haA (sq_nonneg _)) hA.le

/-- The asymmetry term vanishes at N = Z: the recorded
valley of stability centre of the asymmetry term. -/
theorem asymTerm_eq_zero_at_equal (aA Z A : ℝ) :
    asymTerm aA Z Z A = 0 := by
  unfold asymTerm
  simp

/-- The Coulomb term is positive when the coefficient
and the radius value are positive and the proton count
is nonzero. All three facts are hypotheses of the
theorem. -/
theorem coulombTerm_pos {aC Z r : ℝ} (haC : 0 < aC)
    (hZ : Z ≠ 0) (hr : 0 < r) :
    0 < coulombTerm aC Z r := by
  unfold coulombTerm
  exact div_pos (mul_pos haC (sq_pos_of_ne_zero hZ)) hr

/-- The fission gain fact: if the binding per nucleon
of the fragments, b2, exceeds the binding per nucleon
of the parent, b1, and the mass number A is positive,
then the total fragment binding A * b2 exceeds the
parent binding A * b1. The order fact b1 < b2 and the
positivity of A are hypotheses of the theorem. -/
theorem fission_gain {A b1 b2 : ℝ} (hA : 0 < A)
    (h : b1 < b2) : A * b1 < A * b2 :=
  mul_lt_mul_of_pos_left h hA

end NuclearPhysics

#print axioms NuclearPhysics.semf_add_vol
#print axioms NuclearPhysics.semf_surface_mono
#print axioms NuclearPhysics.semf_pair_pos
#print axioms NuclearPhysics.mass_defect
#print axioms NuclearPhysics.bindingPerNucleon_pos
#print axioms NuclearPhysics.asymTerm_nonneg
#print axioms NuclearPhysics.asymTerm_eq_zero_at_equal
#print axioms NuclearPhysics.coulombTerm_pos
#print axioms NuclearPhysics.fission_gain
