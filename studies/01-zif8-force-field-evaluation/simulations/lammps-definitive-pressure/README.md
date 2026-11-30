# LAMMPS pressure-stability simulations

This directory contains historical LAMMPS pressure-stability calculations for the five flexible ZIF-8 force fields examined in *Evaluation of ZIF-8 Flexible Force Fields for Structural and Mechanical Properties*.

The files were recovered from the original `lammps/ZIF-8-Definitive/` directory. The complete contents of each force field's `p_stability/` directory were preserved, including simulation inputs, initial structures, logs, generated configurations, restart files, numerical measurements, and historical analysis scripts.

The original files have been preserved without modification. The force-field directory names follow the conventions used elsewhere in this repository, while the internal historical directory structure has been retained.

## Archived calculations

| Published force field | Directory | Historical source | Calculations | Files |
|---|---|---|---:|---:|
| FF1 — Zheng et al. (2012) | `zheng2012/` | `1-Zheng2012/p_stability/` | 61 | 715 |
| FF2 — Hu et al. (2012) | `hu2012/` | `2-Hu2012/p_stability/` | 58 | 724 |
| FF3 — Zhang et al. (2013) | `zhang2013/` | `5-Zhang2013/p_stability/` | 72 | 697 |
| FF4 — Wu et al. (2014) | `wu2014/` | `3-Wu2014/p_stability/` | 51 | 547 |
| FF5 — Weng and Schmidt (2019) | `schmidt2019/` | `6-Schmidt2019/p_stability/` | 53 | 569 |
| **Total** | | | **295** | **3,252** |

The calculation counts refer to directories containing `sinput.in`, including nested alternative runs. They should not be interpreted as 295 independent pressure values.

The historical source numbering differs from the FF1–FF5 numbering in the published comparison.

## Simulation conditions

The archive contains both isotropic and anisotropic NPT calculations, performed at different temperatures and pressures.

The main historical branches include:

| Force field | Pressure-stability branches |
|---|---|
| Zheng | `anisotropic/258K`, `anisotropic/300K`, `isotropic/258K`, `isotropic/300K` |
| Hu | `anisotropic/1test`, `anisotropic/2test`, `isotrpic/258K`, `isotrpic/300K` |
| Zhang | `anisotropic/258K`, `anisotropic/300K`, `anisotropic/2runs_0K`, `anisotropic/test_runs`, `anisotropic/test_scaling`, `isotropic/1runs`, `isotropic/2runs` |
| Wu | `anisotropic/258K`, `anisotropic/300K`, `isotropic/258K`, `isotropic/300K` |
| Schmidt | `anisotropic/1runs`, `anisotropic/test_runs`, `isotropic/1runs`, `isotropic/2runs` |

Additional nested calculations are retained within these directories.

The main Schmidt anisotropic series uses 298 K, while its `test_runs` branch uses 258 K. The Hu anisotropic branches contain calculations at 300 K and 258 K.

Some directory names do not describe the exact simulation conditions. For example, the Zhang `2runs_0K` inputs specify an NPT target temperature of 0.5 K. The temperature, pressure, equilibration duration, and production duration should therefore be taken from each `sinput.in`, rather than inferred from the directory name alone.

The spelling `isotrpic` in the Hu directory is retained from the historical archive.

## Preserved files

The complete source directories were copied, including:

- `sinput.in`: original LAMMPS simulation inputs.
- `data.*`: initial and generated atomic configurations.
- `run`: historical execution scripts.
- `log.lammps` and `stdout`: recorded simulation output.
- `restart.*`: binary restart configurations, where available.
- Numerical data and shell scripts used in historical post-processing.
- Nested directories containing alternative calculations or repeated runs.

The original filenames, including those of intermediate and generated files, have been retained.

Binary restart files may require a compatible LAMMPS version. The presence of input files and historical output does not guarantee that the simulations can be reproduced without additional software configuration.

## Archive completeness

The recovered collection contains 295 `sinput.in` files and 294 corresponding `log.lammps` files.

The calculation at:

`hu2012/anisotropic/1test/P_0.6GPa/shorter/`

contains `sinput.in` but no local `log.lammps`. Its execution status has not been established.

All other input directories have a corresponding log file. The presence of a log does not, by itself, establish that a simulation completed successfully or produced physically meaningful results.

The full contents of the five selected historical `p_stability/` directories were copied and checked against their sources using a recursive file comparison. The 3,252 original files were preserved without editing their contents.

## Relationship to the published study

These calculations form part of the historical work on the pressure-dependent behavior of ZIF-8 under different flexible force fields.

The archive includes calculations at several temperatures, alternative pressure-coupling conditions, repeated runs, and exploratory tests. Not all of these calculations necessarily contributed to the final published figures.

The relationship between individual pressure calculations, historical summary datasets, and the published pressure-dependent results has not yet been established for the complete collection.

This directory documents the preserved simulation records. It does not represent a new molecular-dynamics reproduction of the published study.

## Related collections

The earlier LAMMPS pressure-stability calculations are preserved separately in `../lammps-pressure/`. That collection contains exploratory workflows and does not cover all five published force fields.

The definitive temperature-stability calculations are preserved in `../lammps-definitive-temperature/`.

Pressure-dependent elastic-constant calculations performed with RASPA are preserved in `../raspa-elastic/pressure-series/`.
