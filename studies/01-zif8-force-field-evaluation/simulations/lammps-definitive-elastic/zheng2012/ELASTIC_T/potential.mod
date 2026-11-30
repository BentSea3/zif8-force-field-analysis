# NOTE: This script can be modified for different pair styles 
# See in.elastic for more info.

reset_timestep 0

# Choose potential
#pair_style	sw
#pair_coeff * * Si.sw Si

# pair interaction information:
pair_style   lj/cut/coul/long 14.0 12.0
pair_coeff   1   1   0.0125   1.960   # is Zn1
pair_coeff   2   2   0.1700   3.250   # is N1
pair_coeff   3   3   0.0860   3.400   # is C1
pair_coeff   4   4   0.0860   3.400   # is C2
pair_coeff   5   5   0.1094   3.400   # is C3
pair_coeff   6   6   0.0150   2.511   # is H2
pair_coeff   7   7   0.0157   2.471   # is H3A
pair_coeff   8   8   0.0157   2.471   # is H3B
pair_coeff   9   9   0.0157   2.471   # is H3C

# bond interaction information:
bond_style   harmonic
bond_coeff   1   346.543   1.490   # is C1-C3
bond_coeff   2   488.000   1.335   # is C1-N1
bond_coeff   3   440.210   1.370   # is C2-N1
bond_coeff   4   367.000   1.080   # is C2-H2
bond_coeff   5   540.249   1.350   # is C2-C2
bond_coeff   6   078.500   2.011   # is Zn1-N1
bond_coeff   7   340.000   1.090   # is C3-H3A
bond_coeff   8   340.000   1.090   # is C3-H3B
bond_coeff   9   340.000   1.090   # is C3-H3C

# angle interaction information:
angle_style   harmonic
angle_coeff   1   75.484   112.16   # is N1-C1-N1
angle_coeff   2   66.015   123.92   # is N1-C1-C3
angle_coeff   3   73.750   108.65   # is C2-C2-N1
angle_coeff   4   49.451   125.67   # is C2-C2-H2
angle_coeff   5   49.954   125.68   # is N1-C2-H2
angle_coeff   6   71.254   105.27   # is C1-N1-C2
angle_coeff   7   48.680   128.33   # is C1-N1-Zn1
angle_coeff   8   32.477   126.40   # is C2-N1-Zn1
angle_coeff   9   35.240   109.48   # is N1-Zn1-N1
angle_coeff   10  48.088   109.32   # is C1-C3-H3A
angle_coeff   11  48.088   109.32   # is C1-C3-H3B
angle_coeff   12  48.088   109.32   # is C1-C3-H3C
angle_coeff   13  35.000   109.50   # is H3A-C3-H3B
angle_coeff   14  35.000   109.50   # is H3A-C3-H3C
angle_coeff   15  35.000   109.50   # is H3B-C3-H3C

# dihedral interaction information:
dihedral_style   charmm
dihedral_coeff   1   2.325   2   180   0.0   # is Zn1-N1-C2-H2
dihedral_coeff   2   2.325   2   180   0.0   # is Zn1-N1-C2-C2
dihedral_coeff   3   2.325   2   180   0.0   # is C1-N1-C2-H2
dihedral_coeff   4   2.325   2   180   0.0   # is C1-N1-C2-C2
dihedral_coeff   5   5.150   2   180   0.0   # is N1-C2-C2-H2
dihedral_coeff   6   5.150   2   180   0.0   # is N1-C2-C2-N1
dihedral_coeff   7   5.150   2   180   0.0   # is H2-C2-C2-H2
dihedral_coeff   8   5.000   2   180   0.0   # is C3-C1-N1-Zn1
dihedral_coeff   9   5.000   2   180   0.0   # is C3-C1-N1-C2
dihedral_coeff   10  5.000   2   180   0.0   # is N1-C1-N1-Zn1
dihedral_coeff   11  5.000   2   180   0.0   # is N1-C1-N1-C2

# improper interaction information:
improper_style   harmonic
improper_coeff   1   2.0   180.0   # is C1-N1-C3-N1
improper_coeff   2   2.0   180.0   # is C2-N1-H2-C2
improper_coeff   3   2.0   180.0   # is N1-Zn1-C2-C1

# additional necessary information:
kspace_style   ewald   1e-6
special_bonds  amber
pair_modify    tail yes mix arithmetic

# Setup neighbor style
neighbor 1.0 nsq
neigh_modify once no every 1 delay 0 check yes

# Setup output

fix avp all ave/time  ${nevery} ${nrepeat} ${nfreq} c_thermo_press mode vector
thermo		${nthermo}
thermo_style custom step temp pe press f_avp[1] f_avp[2] f_avp[3] f_avp[4] f_avp[5] f_avp[6]
thermo_modify norm no

# Setup MD

timestep ${timestep}
fix 4 all nve
if "${thermostat} == 1" then &
   "fix 5 all langevin ${temp} ${temp} ${tdamp} ${seed}"


