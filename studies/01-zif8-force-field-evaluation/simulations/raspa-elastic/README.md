# RASPA elastic-constant minimization inputs

This directory contains original RASPA simulation inputs recovered from my
historical research archive for:

E. Acuna-Yeomans, J. J. Gutierrez-Sevillano, S. Calero, and D. Dubbeldam
(2023), "Evaluation of ZIF-8 flexible force fields for structural and
mechanical properties," *Microporous and Mesoporous Materials* 348, 112406.

[Publication DOI](https://doi.org/10.1016/j.micromeso.2022.112406)

## Source of the files

The files were copied from the historical archive directory:

`ZIF-8/22March/0Pa_RASPA_minimizations/`

The original calculation names and directory structure have been retained.

All copied files were compared against their archival sources. The initial
recovery included 90 files across 13 calculation variants, with no detected
differences.

## Available calculations

The `zero-pressure/` directory contains minimization calculations for all
five force fields considered in the publication.

| Force field | Archived variants |
|---|---|
| Zheng (2012), FF1 | `1atm_trunc`, `from_cryst`, `restarting_shifted`, `restarting_trunc`, `shifted` |
| Hu (2012), FF2 | `restarting_trunc`, `restarting_trunc_1atm` |
| Zhang (2013), FF3 | `restarting_trunc`, `restarting_trunc_1atm` |
| Wu (2014), FF4 | `restarting_trunc`, `restarting_trunc_1atm` |
| Weng–Schmidt (2019), FF5 | `restarting_trunc`, `restarting_trunc_1atm` |

These are historical zero-pressure and atmospheric-pressure calculation
variants. The exact pressure and other settings should be read from each
`simulation.input` file.

They do not represent every pressure-dependent elastic-constant calculation
used to construct Figure 4.

## Simulation files

Each calculation directory includes:

- `simulation.input`: original RASPA simulation settings.
- `framework.def`: local framework interaction definitions.
- `pseudo_atoms.def`: pseudo-atom definitions.
- `force_field_mixing_rules.def`: nonbonded interaction parameters.
- `run`: original shell script used to launch RASPA.

The simulation inputs specify energy minimization with elastic-constant
calculation enabled.

The available configurations use a 2×2×2 ZIF-8 supercell, Ewald
electrostatics, and locally defined force-field parameters.

The original `run` scripts contain installation paths specific to the
historical computing environment. They have been preserved without
modification and are not portable launch scripts.

## Restart configurations

Eleven calculation variants preserve both:

- `RestartInitial/System_0/`
- `Restart/System_0/`

The files in these two directories were compared and found to differ.

Their directory names suggest that `RestartInitial` preserves an earlier
configuration and `Restart` a later configuration. However, the exact
historical initialization procedure has not been independently verified.

Both versions have therefore been preserved without modification.

The two Zheng variants `from_cryst` and `shifted` explicitly specify:

`RestartFile no`

They do not require a pre-existing restart file according to their saved
simulation settings. Their `Restart/` directories contain configurations
saved during or after execution.

When attempting to reproduce a restart-based calculation, the original
starting configuration must be identified and installed in the appropriate
RASPA restart location. The archived restart files should not be overwritten.

## Crystallographic structure

A copy of the archived structure file is included at:

`zero-pressure/structure/ZIF-8.cif`

It was recovered from the historical directory:

`ZIF-8/structure/ZIF-8.cif`

This is a candidate for the original crystallographic input used by
calculations initialized without a restart.

Its equivalence to the structure distributed with the historical RASPA
installation has not been verified.

Depending on the RASPA installation, additional setup may be necessary to
make the structure available through the expected framework library.

## Reproducibility status

These files preserve the original simulation definitions and available
restart configurations.

They have been verified against the historical archive, but the complete
set of calculations has not been rerun with RASPA in the current environment.

Reproducing the calculations may require:

- A compatible RASPA version and installation.
- The appropriate framework structure and library configuration.
- Correct initialization of restart-based calculations.
- Verification that the recovered force-field definitions are interpreted
  consistently by the installed version.

Generated trajectories, movie files, visualization outputs, and full
simulation logs are not included in this directory.

## Relationship to the publication

The archived RASPA calculations were used to investigate the elastic
properties of ZIF-8 under different force fields and minimization conditions.

Selected recovered Hill bulk and shear moduli are available in:

[Recovered RASPA elastic-property summary](../../results/raspa_elastic_summary.csv)

Some recovered results differ from the elastic moduli reported in Table 1
of the publication.

The investigation and remaining uncertainties are documented in:

[Elastic-moduli provenance note](../../results/elastic-moduli-provenance.md)

These original inputs have been retained without changing their numerical
parameters to match the published values.
