# NOTE: This script can be modified for different pair styles 
# See in.elastic for more info.

# Choose potential
	#pair_style	sw
	#pair_coeff * * Si.sw Si

# The model here:

# pair interaction information:
pair_style   lj/cut/coul/long 14.0 12.0
pair_coeff   1   1       0.0670  2.462   # is Zn1-Zn1
pair_coeff   2   2       0.0373  3.261   # is N1-N1
pair_coeff   3   3       0.0567  3.431   # is C1-C1
pair_coeff   4   4       0.0567  3.431   # is C2-C2
pair_coeff   5   5       0.0567  3.431   # is C3-C3
pair_coeff   6   6       0.0238  2.571   # is H2-H2
pair_coeff   7   7       0.0238  2.571   # is H3A-H3A
pair_coeff   8   8       0.0238  2.571   # is H3B-H3B
pair_coeff   9   9       0.0238  2.571   # is H3C-H3C

# bond interaction information:
bond_style   harmonic
bond_coeff   1   317.0   1.492   # is C1-C3
bond_coeff   2   488.0   1.339   # is C1-N1
bond_coeff   3   410.0   1.371   # is C2-N1
bond_coeff   4   367.0   0.929   # is C2-H2
bond_coeff   5   518.0   1.346   # is C2-C2
bond_coeff   6   086.0   1.987   # is Zn1-N1
bond_coeff   7   340.0   0.959   # is C3-H3A
bond_coeff   8   340.0   0.959   # is C3-H3B
bond_coeff   9   340.0   0.959   # is C3-H3C

# angle interaction information:
angle_style   harmonic
angle_coeff   1   70.0   112.17   # is N1-C1-N1
angle_coeff   2   70.0   123.89   # is N1-C1-C3
angle_coeff   3   70.0   108.67   # is C2-C2-N1
angle_coeff   4   50.0   125.67   # is C2-C2-H2
angle_coeff   5   50.0   125.66   # is N1-C2-H2
angle_coeff   6   70.0   105.24   # is C1-N1-C2
angle_coeff   7   50.0   127.50   # is C1-N1-Zn1
angle_coeff   8   35.0   128.00   # is C2-N1-Zn1
angle_coeff   9   10.5   109.47   # is N1-Zn1-N1
angle_coeff   10  50.0   109.44   # is C1-C3-H3A
angle_coeff   11  50.0   109.44   # is C1-C3-H3B
angle_coeff   12  50.0   109.44   # is C1-C3-H3C
angle_coeff   13  35.0   109.50   # is H3A-C3-H3B
angle_coeff   14  35.0   109.50   # is H3A-C3-H3C
angle_coeff   15  35.0   109.50   # is H3B-C3-H3C

# dihedral interaction information:
dihedral_style   charmm
dihedral_coeff   1   0.100   2   180   0.0   # is Zn1-N1-C2-C2
dihedral_coeff   2   4.800   2   180   0.0   # is C1-N1-C2-H2
dihedral_coeff   3   4.800   2   180   0.0   # is C1-N1-C2-C2
dihedral_coeff   4   4.000   2   180   0.0   # is N1-C2-C2-H2
dihedral_coeff   5   4.000   2   180   0.0   # is N1-C2-C2-N1
dihedral_coeff   6   4.000   2   180   0.0   # is H2-C2-C2-H2
dihedral_coeff   7   0.100   2   180   0.0   # is C3-C1-N1-Zn1
dihedral_coeff   8   4.150   2   180   0.0   # is C3-C1-N1-C2
dihedral_coeff   9   0.100   2   180   0.0   # is N1-C1-N1-Zn1
dihedral_coeff   10  4.800   2   180   0.0   # is N1-C1-N1-C2
dihedral_coeff   11  0.174   3   0     0.0   # is N1-Zn1-N1-C1
dihedral_coeff   12  0.174   3   0     0.0   # is N1-Zn1-N1-C2

# improper interaction information:
improper_style   cvff
improper_coeff   1   1.1   -1   2   # is N1-C1-N1-C3
improper_coeff   2   1.1   -1   2   # is N1-C2-C2-H2

# additional necessary info:
kspace_style    ewald 1e-6
special_bonds   lj/coul 0.0 0.0 0.5
pair_modify     tail yes mix arithmetic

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
