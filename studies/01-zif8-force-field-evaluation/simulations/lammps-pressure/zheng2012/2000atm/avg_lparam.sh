#!/bin/bash
# This quick script determines the average lattice parameter from log.lammps files

# Writing the required column in a dummy file.
awk '{if(NR>149) print $3}' log.lammps | head -n 401   > dummy.dat

#EQ_CYCLES="$(grep "Number of equilibration" *.data | awk '{print $NF}')"

AVG_LBOX="$(awk '{ sum += $0 } END { if (NR > 0) print sum / NR }' dummy.dat)"

#rm dummy.dat

echo "-----------------------------------------------------------"

echo ""

echo "Average Lbox = $AVG_LBOX"

echo ""

echo "-----------------------------------------------------------"
