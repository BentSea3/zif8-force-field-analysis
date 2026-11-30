# NOTE: This script can be modified for different pair styles 
# See in.elastic for more info.

# Choose potential
	#pair_style	sw
	#pair_coeff * * Si.sw Si

# The model here:

# pair interaction information:
pair_style   lj/cut/coul/long 14.0 12.0
pair_coeff   1   1   0.0125  1.960   # is Zn1-Zn1
pair_coeff   2   2   0.1700  3.250   # is N1-N1
pair_coeff   3   3   0.0860  3.400   # is C1-C1
pair_coeff   4   4   0.0860  3.400   # is C2-C2
pair_coeff   5   5   0.1094  3.400   # is C3-C3
pair_coeff   6   6   0.0150  2.421   # is H2-H2
pair_coeff   7   7   0.0157  2.650   # is H3A-H3A
pair_coeff   8   8   0.0157  2.650   # is H3B-H3B
pair_coeff   9   9   0.0157  2.650   # is H3C-H3C

# bond interaction information:
bond_style   harmonic
bond_coeff   1   317.00   1.493   # is C1-C3
bond_coeff   2   488.00   1.340   # is C1-N1
bond_coeff   3   410.00   1.371   # is C2-N1
bond_coeff   4   367.00   0.929   # is C2-H2
bond_coeff   5   518.00   1.346   # is C2-C2
bond_coeff   6    83.65   1.987   # is Zn1-N1
bond_coeff   7   340.00   0.960   # is C3-H3A
bond_coeff   8   340.00   0.960   # is C3-H3B
bond_coeff   9   340.00   0.960   # is C3-H3C

# angle interaction information:
angle_style   harmonic
angle_coeff   1   70.00   112.17   # is N1-C1-N1
angle_coeff   2   70.00   123.89   # is N1-C1-C3
angle_coeff   3   70.00   108.67   # is C2-C2-N1
angle_coeff   4   50.00   125.67   # is C2-C2-H2
angle_coeff   5   50.00   125.66   # is N1-C2-H2
angle_coeff   6   70.00   105.24   # is C1-N1-C2
angle_coeff   7   20.3155 128.35   # is C1-N1-Zn1
angle_coeff   8   21.51   126.40   # is C2-N1-Zn1
angle_coeff   9   11.95   109.47   # is N1-Zn1-N1
angle_coeff   10  50.00   109.44   # is C1-C3-H3A
angle_coeff   11  50.00   109.44   # is C1-C3-H3B
angle_coeff   12  50.00   109.44   # is C1-C3-H3C
angle_coeff   13  35.00   109.50   # is H3A-C3-H3B
angle_coeff   14  35.00   109.50   # is H3A-C3-H3C
angle_coeff   15  35.00   109.50   # is H3B-C3-H3C

# dihedral interaction information:
dihedral_style   charmm
dihedral_coeff   1   0.1194   2   180   0.0   # is Zn1-N1-C2-H2
dihedral_coeff   2   0.1194   2   180   0.0   # is Zn1-N1-C2-C2
dihedral_coeff   3   4.7968   2   180   0.0   # is C1-N1-C2-H2
dihedral_coeff   4   4.7968   2   180   0.0   # is C1-N1-C2-C2
dihedral_coeff   5   3.9973   2   180   0.0   # is N1-C2-C2-H2
dihedral_coeff   6   3.9973   2   180   0.0   # is N1-C2-C2-N1
dihedral_coeff   7   3.9973   2   180   0.0   # is H2-C2-C2-H2
dihedral_coeff   8   0.1194   2   180   0.0   # is C3-C1-N1-Zn1
dihedral_coeff   9   4.7968   2   180   0.0   # is C3-C1-N1-C2
dihedral_coeff   10  0.1194   2   180   0.0   # is N1-C1-N1-Zn1
dihedral_coeff   11  4.7968   2   180   0.0   # is N1-C1-N1-C2

# improper interaction information:
improper_style   cvff
improper_coeff   1   0.0956   -1   2   # is Zn1-N1-C1-C2
improper_coeff   2   1.1000   -1   2   # is N1-C1-N1-C3
improper_coeff   3   1.1000   -1   2   # is N1-C2-C2-H2

# additional necessary info
kspace_style       ewald 1e-6
special_bonds      lj/coul 0.0 0.0 0.5
pair_modify        tail yes mix arithmetic

# Setup neighbor style
neighbor 1.0 nsq
neigh_modify once no every 1 delay 0 check yes

# Setup minimization style
min_style	     cg
min_modify	     dmax ${dmax} line quadratic

# Setup output
thermo		1
thermo_style custom step temp pe press pxx pyy pzz pxy pxz pyz lx ly lz vol
thermo_modify norm no
