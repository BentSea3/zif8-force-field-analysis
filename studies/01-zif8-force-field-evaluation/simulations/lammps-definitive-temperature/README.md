# LAMMPS temperature-stability simulations

This directory contains historical LAMMPS temperature-stability calculations for the five flexible ZIF-8 force fields examined in *Evaluation of ZIF-8 Flexible Force Fields for Structural and Mechanical Properties*.

The files were recovered from the original `lammps/ZIF-8-Definitive/` directory. They include simulation inputs, initial structures, logs, numerical measurements, generated configurations, restart files, and analysis scripts.

The original files have been preserved without modification. The directory organization follows the historical calculations, with the force fields renamed consistently with the rest of this repository.

## Archived calculations

| Published force field | Directory | Historical source | Files |
|---|---|---|---:|
| FF1 — Zheng et al. (2012) | `zheng2012/` | `1-Zheng2012/t_stability/1atm_aniso/` | 163 |
| FF2 — Hu et al. (2012) | `hu2012/` | `2-Hu2012/t_stability/1atm_aniso/` | 138 |
| FF3 — Zhang et al. (2013) | `zhang2013/` | `5-Zhang2013/t_stability/1atm_aniso/` | 98 |
| FF4 — Wu et al. (2014) | `wu2014/` | `3-Wu2014/t_stability/1atm_aniso/` | 136 |
| FF5 — Weng and Schmidt (2019) | `schmidt2019/original/` | `6-Schmidt2019/t_stability/` | 107 |
| FF5 — April alternative | `schmidt2019/alternative-25apr/` | `6-Schmidt2019/t_stability_25apr/aniso/` | 75 |

The collection contains 717 original files across these six source directories.

The main simulations use anisotropic NPT conditions at approximately atmospheric pressure. Their temperature ranges, run durations, and analysis procedures are not entirely identical.

The Schmidt calculations include a separate April series with longer simulation runs. Both historical versions are retained.

## Preserved files

The complete contents of the selected source directories were copied, including:

- `sinput.in`: original LAMMPS simulation inputs.
- `data.*`: initial and generated atomic configurations.
- `run`: historical execution scripts.
- `log.lammps` and `stdout`: recorded simulation output.
- `restart.*`: binary restart configurations, where available.
- `dummy*.dat`: numerical measurements extracted during the original analysis.
- Shell scripts and temperature-summary files used in historical post-processing.

Some calculations also contain nested directories representing alternative or repeated runs. These have been retained in their original relative locations.

Binary restart files may require a compatible LAMMPS version to be read.

## Zheng temperature-volume data

The Zheng calculations can be linked numerically to the data used in the reconstructed Figure 2.

The historical file `zheng2012/zheng_tstability` is byte-for-byte identical to:

`../../figures/reconstructed/figure-2/data/zheng_tstability`

The file contains eight temperature-volume values between 100 and 800 K.

Recalculating the means from the historical numerical extracts reproduces all eight values to the reported precision. Seven values agree with the corresponding calculations in the main temperature directories.

The 200 K value is an exception. It agrees with the later calculation stored in:

`zheng2012/200K/new_28Apr22/1atm/`

rather than the original calculation directly under `zheng2012/200K/`.

Both calculations, together with the alternative zero-pressure calculation in `new_28Apr22/`, have been preserved.

These comparisons verify the relationship between the archived numerical measurements and the historical temperature-volume summary. They do not represent a new molecular-dynamics simulation.

## Historical analysis scripts

Some original averaging scripts use fixed column positions in `log.lammps`.

In the inspected Zheng and Schmidt scripts, the fourth production-stage thermodynamic column contains the simulation-cell volume, although the resulting average is labeled `Average Lx`. The scripts also extract the second and third cell lengths.

The original scripts have been retained unchanged. Their variable names and assumptions should be checked before using them for further analysis.

## Alternative calculations and limitations

The Schmidt April collection contains a directory named `100K` whose input specifies 200 K. No `log.lammps` or `stdout` was found for this calculation. Its historical execution status has not been established.

Additional temperature-stability calculations exist elsewhere in `ZIF-8-Definitive`, including isotropic simulations and later variants for Zhang and Wu. These are not part of this collection.

The files preserved here document historical simulation workflows and surviving outputs. Their inclusion does not establish that every calculation was used in the published analysis.

The earlier temperature-stability calculations, including exploratory tests with the Krokidas force field, are preserved separately in `../lammps-temperature/`.
