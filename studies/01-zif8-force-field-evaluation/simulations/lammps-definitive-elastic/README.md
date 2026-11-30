# Definitive LAMMPS elastic-constant calculations

This directory preserves historical LAMMPS calculations associated with the evaluation of elastic constants and mechanical properties of ZIF-8 using five flexible force fields.

The files originate from selected directories under the historical `lammps/ZIF-8-Definitive/` archive.

This collection includes structure minimizations, elastic-constant calculations, convergence tests, alternative minimization procedures, and surviving results from the original research.

The original file contents were copied without modification. The force-field directories were renamed consistently with the other simulation archives, while the internal historical directory structures and filenames were preserved.

## Archived calculations

| Published force field | Directory | Historical collections | Files | `in.elastic` |
|---|---|---|---:|---:|
| FF1 — Zheng (2012) | `zheng2012/` | `ELASTIC_T`, `e_constants_0K`, `march22`, `master_min_problem` | 1,174 | 74 |
| FF2 — Hu (2012) | `hu2012/` | `e_constants_0K`, `march22` | 277 | 23 |
| FF3 — Zhang (2013) | `zhang2013/` | `march22` | 117 | 8 |
| FF4 — Wu (2014) | `wu2014/` | `e_constants_0K`, `march22` | 342 | 31 |
| FF5 — Schmidt (2019) | `schmidt2019/` | `march22` | 209 | 13 |
| **Total** | | | **2,119** | **149** |

The 149 `in.elastic` files include alternative and exploratory calculations. They should not be interpreted as 149 independent published elastic-constant measurements.

The historical source numbering differs from the FF1–FF5 numbering used in the published comparison.

## March 2022 workflows

Each force field contains a `march22/` directory with a historical organization suggesting a multi-stage calculation workflow.

The principal stages are:

1. `1_minimizations_noMD/`: structure minimization without a preceding molecular-dynamics trajectory in the corresponding workflow.
2. `2_minimizations_afterMD/`: minimization of configurations obtained following molecular dynamics.
3. `3_ECs_lammps_min/`: elastic-constant calculations using structures minimized in LAMMPS.
4. `4_ECs_raspa_min/`: elastic-constant calculations associated with structures minimized using RASPA.
5. `5_ECs_comparisons/`: directories intended for comparison of elastic-constant results.

Some force fields also include a `0_separating_topology/` directory containing preparatory calculations. Zheng additionally contains an empty `0_cycle/` directory.

These stage descriptions are based on the historical organization and representative inputs. The complete dependency chain between all calculations has not yet been verified.

### Surviving calculations

The March 2022 collection contains:

- 53 `sinput.in` files across the various preparation, minimization, and related stages.
- 67 `in.elastic` files in `3_ECs_lammps_min/`.
- 9 `in.elastic` files in `4_ECs_raspa_min/`, all associated with Zheng.
- Historical logs and output files for many, but not necessarily all, calculations.

The `4_ECs_raspa_min/` and `5_ECs_comparisons/` directories are empty for Hu, Zhang, Wu, and Schmidt.

Zheng's `5_ECs_comparisons/` contains `0GPa/EC_comp`.

Empty historical directories may not be represented in Git because Git tracks files rather than directories.

## Elastic-constant calculation inputs

Representative elastic-constant calculations use the following files:

- `in.elastic`: main LAMMPS elastic-constant calculation.
- `init.mod`: initialization and loading of the input structure.
- `potential.mod`: force-field interaction definitions.
- `displace.mod`: displacement-related commands.
- `run`: historical execution script.
- `data.*`: atomic configurations.
- `restart.*`: restart configurations.
- `log.lammps`: recorded calculation output.

In representative March 2022 calculations, `init.mod` reads `data.min.after`, while `displace.mod` references `restart.equil`.

For the inspected Zheng RASPA-minimized calculation, `init.mod` instead reads `data.min.raspa`.

These observations apply to the inspected examples. The availability and correctness of all referenced files across the complete archive have not yet been independently established.

## Earlier elastic-constant studies

The `e_constants_0K/` collections contain earlier elastic-constant calculations and alternative configurations.

These directories were preserved for Zheng, Hu, and Wu.

Zheng also contains:

- `ELASTIC_T/`: an additional historical elastic-calculation directory.
- `master_min_problem/`: calculations associated with investigating minimization behavior and alternative procedures.

These collections were retained alongside `march22/` to preserve the historical development of the calculations rather than selecting only the later workflows.

## Archive completeness and limitations

The ten recovered source directories contain 2,119 regular files, including 149 `in.elastic` files and 232 `log.lammps` files.

The number of logs exceeds the number of elastic inputs because the collection also includes minimizations and other simulation steps.

Within Schmidt's March 2022 collection, the following elastic input has no corresponding local `log.lammps`:

`schmidt2019/march22/3_ECs_lammps_min/no_md/0GPa/elastic_constants_up1e-2_fire/in.elastic`

Its execution status has not been established.

The presence of a log does not guarantee successful completion or physically meaningful results.

Original simulation scripts, structures, numerical outputs, and restart files were preserved without editing their contents. The source directories were checked against their copies using recursive file comparison.

The archive has not yet undergone a comprehensive validation of simulation convergence, numerical results, or compatibility with current LAMMPS releases.

## Relationship to the published study

These files preserve historical calculations relevant to evaluating the structural and mechanical behavior of ZIF-8 under different flexible force fields.

The archived workflows include alternative minimization procedures and displacement settings, which may affect calculated elastic constants.

The precise relationship between individual calculations and the elastic constants reported in the publication remains to be established.

This directory should be treated as a historical research archive, not as evidence that the full published study has been independently reproduced.

## Related collections

- `../lammps-definitive-temperature/`: definitive LAMMPS temperature-stability calculations.
- `../lammps-definitive-pressure/`: definitive LAMMPS pressure-stability calculations.
- `../raspa-elastic/`: RASPA elastic-constant calculations, including pressure-dependent studies.
