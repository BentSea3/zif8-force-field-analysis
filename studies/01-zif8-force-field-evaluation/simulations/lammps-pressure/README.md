# LAMMPS pressure-stability simulations

This directory contains original LAMMPS simulation inputs and analysis
scripts recovered from pressure-dependent calculations carried out
during the ZIF-8 force-field evaluation study (Paper 1).

## Source and organization

The files were recovered from the historical directory:

`ZIF-8/lammps/1_zif_tests/`

For each force field, the original calculations were located under:

`<force-field>/full_runs/p_stability/`

| Force field | Calculations |
|---|---:|
| Hu 2012 | 14 |
| Krokidas 2015 | 9 |
| Wu 2014 | 14 |
| Zheng 2012 | 14 |
| **Total** | **51** |

The original relative directory structure has been retained.

The collection includes pressure-dependent simulations and additional
methodological tests. Their individual contributions to the published
results have not yet been established.

## Preserved files

Each calculation contains four original files:

- `sinput.in`: LAMMPS simulation input.
- The structure and force-field data file referenced by `read_data`.
- `run`: historical execution script.
- `avg_lparam.sh` or `avg_lparam_aniso.sh`: historical lattice-parameter
  averaging script.

All 51 calculations contain their referenced initial structure,
execution script, and analysis script.

## Calculation details

The calculations cover different pressure ranges and include some
variations in simulation conditions.

### Hu 2012

The collection contains 11 pressure calculations at 258 K, one
calculation under `0K/30atm/`, and two additional tests:

- `test_tri/`
- `test_tri_relax_min/`

The 258 K pressure series extends from 30 to 13,000 atm.

### Krokidas 2015

Nine calculations are available, covering pressures from
30 to 11,000 atm.

### Wu 2014

Fourteen calculations are available, covering pressures from
30 to 10,000 atm.

### Zheng 2012

Fourteen calculations are available, covering pressures from
30 to 200,000 atm.

The collection includes several high-pressure calculations beyond
the pressure ranges investigated for the other force fields.

These calculations are preserved as part of the historical record.
Their relevance to the published pressure-dependent results requires
further verification.

## Simulation settings

Simulation parameters differ between force fields and calculations.
The original settings are retained in each `sinput.in` file.

For example, the Hu 2012 calculation at 258 K and 1,000 atm uses:

- A ZIF-8 supercell defined in the accompanying LAMMPS data file.
- An NPT ensemble at 258 K and 1,000 atm.
- Isotropic pressure coupling.
- A timestep of 1 fs.
- An initial run of 1,000,000 steps.
- A second run of 1,000,000 steps, with thermodynamic output every
  2,500 steps.

The historical averaging scripts extract lattice parameters from
LAMMPS output files. Some scripts depend on fixed line numbers and
the original output format.

The original scripts have been preserved unchanged.

## Relationship to the existing pressure-stability directory

The repository also contains a separate collection under:

`../pressure-stability/`

That directory preserves five force-field examples investigated at
approximately 0.1 GPa.

The two collections should not be treated as duplicates.

The existing examples use anisotropic pressure coupling at 300 K.
The historical pressure-series calculations include different
temperatures, pressure-coupling settings, damping parameters, and
starting structures.

For instance, the recovered Hu and Wu calculations at 1,000 atm
use isotropic pressure coupling at 258 K, whereas their existing
pressure-stability examples use anisotropic coupling at 300 K.

Both collections are retained to preserve their distinct simulation
settings and provenance.

## Verification

A total of 204 files were recovered from 51 calculation directories.

Every recovered file was compared byte-for-byte with its corresponding
historical source. No mismatches were found.

The original file contents have not been modified. File permissions
have been normalized in the repository copy.

## Excluded files

Generated simulation outputs, including `log.lammps`, `stdout`,
temporary data files, and processed numerical datasets, were not
included in this initial recovery.

These files remain available in the original historical archive.

Their relationship to the published pressure-dependent results
requires a separate assessment.

## Reproducibility

The recovered simulations have not yet been rerun with a current
LAMMPS installation.

Reproducing the calculations will require verification of LAMMPS
version compatibility, simulation parameters, and historical
analysis procedures.

The correspondence between individual calculations and the
published results has not yet been fully established.

The purpose of this collection is to preserve the original
simulation configurations and provide a traceable starting point
for subsequent reproduction and validation.
