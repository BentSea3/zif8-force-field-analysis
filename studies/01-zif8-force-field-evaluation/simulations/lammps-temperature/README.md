# LAMMPS temperature-stability simulations

This directory contains original LAMMPS input files and analysis scripts
recovered from temperature-stability calculations carried out during the
ZIF-8 force-field evaluation study (Paper 1).

## Source and organization

The files were recovered from the historical directory:

`ZIF-8/lammps/1_zif_tests/`

For each force field, the original calculations were located under:

`<force-field>/full_runs/t_stability/`

| Force field | Calculations |
|---|---:|
| Hu 2012 | 10 |
| Krokidas 2015 | 10 |
| Wu 2014 | 10 |
| Zheng 2012 | 15 |
| **Total** | **45** |

The original relative directory structure has been retained.

The collection includes both regular temperature-series calculations
and additional tests. Their individual contributions to the published
results have not yet been established.

## Preserved files

The following files were recovered where available:

- `sinput.in`: original LAMMPS simulation input.
- The structure and force-field data file referenced by `read_data`.
- `run`: original execution script.
- `avg_lparam.sh` or `avg_lparam_aniso.sh`: historical scripts used to
  calculate average lattice parameters.

All 45 calculations contain their referenced initial structure and
execution script.

Averaging scripts were recovered for 44 calculations. No corresponding
script was found in the original `zheng2012/300K_aniso/` directory.

## Calculation details

The Hu, Wu and Krokidas collections each contain 10 temperature
calculations. The Zheng collection contains 15, including additional
tests at 10 K and anisotropic simulations at 300 K.

Simulation parameters differ between calculations and should be
checked in their respective `sinput.in` files.

For example, the Hu 2012 calculation at 258 K uses:

- A 2 × 2 × 2 ZIF-8 supercell.
- An NPT ensemble at 258 K and 1 atm.
- A timestep of 1 fs.
- An initial run of 1,000,000 steps.
- A second run of 1,000,000 steps, with thermodynamic output every
  2,500 steps.

The historical averaging scripts extract lattice parameters from
LAMMPS output files. Some use fixed line numbers to identify the
relevant data, making them dependent on the original output format.

These scripts are preserved unchanged. A more robust analysis
implementation may be developed separately.

## Verification

A total of 179 files were recovered from 45 calculation directories.

Every recovered file was compared byte-for-byte with its corresponding
historical source. No mismatches were found.

The original file contents have not been modified. File permissions
have been normalized in the repository copy.

## Excluded files

Generated outputs such as `log.lammps`, `stdout`, and temporary
`dummy.dat` files were not included in this initial recovery.

Historical numerical datasets have also been excluded pending a
separate assessment of their relationship to the published results.

These files remain available in the original archive.

## Reproducibility

The recovered simulations have not yet been rerun with a current
LAMMPS installation.

Reproducing the calculations will require checking LAMMPS version
compatibility, simulation settings, and the original averaging
procedures.

The correspondence between individual historical calculations and
the published temperature-dependent lattice-parameter results also
remains to be verified.
