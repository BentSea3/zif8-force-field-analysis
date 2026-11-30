# NOTE: This script can be modified for different pair styles 
# See in.elastic for more info.

# Choose potential
	#pair_style	sw
	#pair_coeff * * Si.sw Si

# The model here:

# pair interaction information:
pair_style   lj/cut/coul/long 13.0
pair_coeff   1  1       0.01250717   1.96   # is Zn1-Zn1
pair_coeff   2  2       0.1701004    3.25   # is N1-N1
pair_coeff   3  3       0.08604207   3.40   # is C1-C1
pair_coeff   4  4       0.08604207   3.40   # is C2-C2
pair_coeff   5  5       0.08604207   3.40   # is C3-C3
pair_coeff   6  6       0.01500956   2.51   # is H2-H2
pair_coeff   7  7       0.015709847  2.471   # is H3A-H3A
pair_coeff   8  8       0.015709847  2.471   # is H3B-H3B
pair_coeff   9  9       0.015709847  2.471   # is H3C-H3C

# bond interaction information:
bond_style   harmonic
bond_coeff   1   225.63   1.498   # is C1-C3
bond_coeff   2   337.26   1.355   # is C1-N1
bond_coeff   3   289.65   1.386   # is C2-N1
bond_coeff   4   369.75   1.088   # is C2-H2
bond_coeff   5   402.32   1.377   # is C2-C2
bond_coeff   6   074.50   2.024   # is Zn1-N1
bond_coeff   7   321.77   1.102   # is C3-H3A
bond_coeff   8   321.77   1.102   # is C3-H3B
bond_coeff   9   321.77   1.102   # is C3-H3C

# angle interaction information:
angle_style   charmm
angle_coeff   1   32.34   111.169   107.37   2.236   # is N1-C1-N1
angle_coeff   2   39.07   124.197    30.61   2.522   # is N1-C1-C3
angle_coeff   3   33.58   107.995    99.05   2.235   # is C2-C2-N1
angle_coeff   4   19.39   130.034    14.78   2.236   # is C2-C2-H2
angle_coeff   5   31.58   121.317    20.43   2.160   # is N1-C2-H2
angle_coeff   6   46.33   106.252   111.65   2.193   # is C1-N1-C2
angle_coeff   7   14.43   126.85      0.0    0.0   # is C1-N1-Zn1
angle_coeff   8   11.36   126.95      0.0    0.0   # is C2-N1-Zn1
angle_coeff   9   11.09   109.42      0.0    0.0   # is N1-Zn1-N1
angle_coeff   10  36.31   110.963    19.16   2.153   # is C1-C3-H3A
angle_coeff   11  36.31   110.963    19.16   2.153   # is C1-C3-H3B
angle_coeff   12  36.31   110.963    19.16   2.153   # is C1-C3-H3C
angle_coeff   13  27.18   107.741    18.67   1.779   # is H3A-C3-H3B
angle_coeff   14  27.18   107.741    18.67   1.779   # is H3A-C3-H3C
angle_coeff   15  27.18   107.741    18.67   1.779   # is H3B-C3-H3C

# dihedral interaction information:
dihedral_style   charmm
dihedral_coeff   1   1.056   2   180   0.0   # is Zn1-N1-C2-H2
dihedral_coeff   2   1.416   2   180   0.0   # is Zn1-N1-C2-C2
dihedral_coeff   3   3.65    2   180   0.0   # is C1-N1-C2-H2
dihedral_coeff   4   6.64    2   180   0.0   # is C1-N1-C2-C2
dihedral_coeff   5   3.55    2   180   0.0   # is N1-C2-C2-H2
dihedral_coeff   6   15.33   2   180   0.0   # is N1-C2-C2-N1
dihedral_coeff   7   0.34    2   180   0.0   # is H2-C2-C2-H2
dihedral_coeff   8   0.227   2   180   0.0   # is C3-C1-N1-Zn1
dihedral_coeff   9   3.64    2   180   0.0   # is C3-C1-N1-C2
dihedral_coeff   10  0.614   2   180   0.0   # is N1-C1-N1-Zn1
dihedral_coeff   11  10.77   2   180   0.0   # is N1-C1-N1-C2
dihedral_coeff   12  0.27    2   180   0.0   # is N1-C1-C3-H3A
dihedral_coeff   13  0.27    2   180   0.0   # is N1-C1-C3-H3B
dihedral_coeff   14  0.27    2   180   0.0   # is N1-C1-C3-H3C
dihedral_coeff   15  0.026   3   0     0.0   # is N1-Zn1-N1-C1
dihedral_coeff   16  0.021   3   180   0.0   # is N1-Zn1-N1-C2

# improper interaction information:
improper_style   cvff
improper_coeff   1   0.056   -1   2   # is Zn1-N1-C1-C2
improper_coeff   2   3.5     -1   2   # is N1-C1-N1-C3
improper_coeff   3   0.0     -1   2   # is N1-C2-C2-H2

# additional necesary information:
kspace_style       ewald 1e-6
special_bonds      lj 0.0 0.0 0.5 coul 0.0 0.0 0.6874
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
