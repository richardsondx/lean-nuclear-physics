# GAP, lean-nuclear-physics

One line per unproved hypothesis. Each line names a paper and a theorem, or the word open.

- G1: Nuclear structure from first principles: ground state energies and spectra from the two- and three-nucleon interaction (Commons PC-000204 and PC-000205 area). Source: open as a single named theorem. Status: stated in Lean as a recorded schema form, NuclearStructureStatement, with `NuclearStructure` as a parameter, not proved.
- G2: The neutron drip line location beyond neon: the last bound neutron number for each proton number, from a mass model over the nuclear chart. Source: open. Status: stated in Lean as a recorded schema form, DripLineStatement, with `DripLine` as a parameter, not proved. Commons ids: PC-000201, PC-000207.
- G3: Neutrinoless double beta decay: whether the decay occurs, and its rate. Source: open. Status: stated in Lean as a recorded schema form, DoubleBetaStatement, with `DoubleBeta` as a parameter, not proved. Commons id: PC-000157.
- G4: Controlled nuclear matrix elements for neutrinoless double beta decay. Source: open. Status: not built here. No matrix element or many-body method is defined in this file. Commons id: PC-000158.
- G5: The QCD critical endpoint: existence and location in the phase diagram. Source: open. Status: not built here. No QCD thermodynamics layer is defined in this file. Commons id: PC-000194.
- G6: Shell stabilized superheavy nuclei: location and strength of the island of stability. Source: open. Status: not built here. Commons id: PC-000202.
- G7: The link from the recorded algebra of this file to the structure layer: from mass formula term values as real numbers, to wave functions, spectra, and decay rates of specific nuclei. Source: open in Lean. The recorded class is proved in this file. The structure layer is not built here.

## Non-claims

- This library proves recorded algebra in the problem-level class: mass formula sum algebra, the pairing sign case, the mass defect fact, binding per nucleon positivity, asymmetry term nonnegativity and its zero at N = Z, Coulomb term positivity, and the fission gain fact.
- It states the nuclear structure class, the drip line class, and the neutrinoless double beta decay class as recorded schema forms. It does not prove them.
- It does not compute the mass or spectrum of any specific nucleus, and it does not settle whether neutrinoless double beta decay occurs.
- It does not rebuild any Physlib field. Physlib holds no nuclear physics file.
