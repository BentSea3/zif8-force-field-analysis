# RASPA pressure-dependent elastic-constant calculations

This directory preserves historical RASPA simulation inputs for the
pressure-dependent elastic-property calculations investigated in
Paper 1, "Evaluation of ZIF-8 flexible force fields for structural
and mechanical properties."

## Provenance

Original files were recovered from:

`ZIF-8/1validation_new/`

The five source collections are:

| Force field | Original subdirectory | Calculations |
|---|---|---:|
| Hu 2012 (FF2) | `hu2012/minimization_runs/EConst_plots` | 26 |
| Wu 2014 (FF4) | `wu2014/minimization_runs/EConst_plots` | 17 |
| Zhang 2013 (FF3) | `zhang2013/minimization_runs/E_const_scaled0.5` | 12 |
| Zheng 2012 (FF1) | `zheng2012/minimization_runs/NPTPR/EConst_plot` | 16 |
| Schmidt 2019 (FF5) | `schmidt2019/minimization_runs/E_const` | 10 |
| **Total** | | **81** |

The original relative calculation directory names have been retained
within each force-field directory.

## Simulation settings

All 81 recovered `simulation.input` files explicitly specify:

`ComputeElasticConstants yes`

They also specify external pressure values corresponding to their
historical directory names.

The temperatures differ between force fields:

- Hu: predominantly 258 K, with two restart tests at 298 K.
- Wu: 258 K.
- Zhang: 258 K.
- Zheng: 298 K.
- Schmidt: 295 K.

The pressure values in `simulation.input` are expressed in pascals.
The individual input files are authoritative for all simulation settings.

## Preserved files

For each calculation, the following original files are included:

- `simulation.input`
- `framework.def`
- `pseudo_atoms.def`
- `force_field_mixing_rules.def`
- `run`

Available RASPA restart configurations are also preserved under their
historical directory names:

- `RestartInitial/System_0/`
- `Restart/System_0/`

Of the 81 calculations:

- 57 specify `RestartFile yes`; all have a saved configuration in
  `RestartInitial`.
- 24 specify `RestartFile no`; no initial restart is required by that
  setting.
- All 81 retain a configuration under `Restart`.

The `Restart` configurations are historical saved states and should
not automatically be treated as the original starting configurations.

## Calculation variants

This archive contains both main pressure-series calculations and
supporting methodological experiments.

These include long-range approximation variants (`LR_approx_run`),
restart initialization comparisons, and timestep tests.

The Zhang collection retains the historical `E_const_scaled0.5`
parameterization name. Its precise relationship to the published FF3
results requires further verification.

The inclusion of a calculation does not establish that its numerical
output was used in the published figures.

## Verification

The recovery contains 543 original files across 81 calculation
directories, occupying approximately 109 MB.

All 543 recovered files were compared against their historical
sources. No mismatches were detected.

Original simulation parameters and restart contents have not been
modified.

File permissions in this repository have been normalized independently
of file contents.

## Reproducibility limitations

The original calculation inputs have not yet been rerun with RASPA
in the current environment.

Reproduction may require:

- A compatible RASPA installation.
- Appropriate framework structure files.
- Correct initialization of restart-based calculations.
- Verification of force-field implementations and parameter scaling.

The historical `run` scripts contain installation-specific paths.

Generated RASPA output files, movies, trajectories, and visualization
files have not been copied into this collection.

The correspondence between individual historical outputs and the
published elastic-constant curves remains to be verified.

See the parent directory for other RASPA input collections and
the study's results directory for recovered numerical results.
