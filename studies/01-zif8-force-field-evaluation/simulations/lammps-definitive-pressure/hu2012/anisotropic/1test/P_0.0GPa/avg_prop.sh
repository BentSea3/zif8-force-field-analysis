#!/bin/bash
# This quick script determines the average lattice parameter from log.lammps files

# Writing the required column in a dummy file.
awk '{if(NR>440) print $2}' log.lammps | head -n 1001   > dummy1.dat
#awk '{if(NR>440) print $11}' log.lammps | head -n 1001   > dummy2.dat
#awk '{if(NR>440) print $12}' log.lammps | head -n 1001   > dummy3.dat

#EQ_CYCLES="$(grep "Number of equilibration" *.data | awk '{print $NF}')"

AVG_LX="$(awk '{ sum += $0 } END { if (NR > 0) print sum / NR }' dummy1.dat)"
#AVG_LY="$(awk '{ sum += $0 } END { if (NR > 0) print sum / NR }' dummy2.dat)"
#AVG_LZ="$(awk '{ sum += $0 } END { if (NR > 0) print sum / NR }' dummy3.dat)"

rm dummy1.dat #dummy2.dat dummy3.dat

echo "-----------------------------------------------------------"

echo ""

echo "Average Prop = $AVG_LX"
#echo "Average Ly = $AVG_LY"
#echo "Average Lz = $AVG_LZ"

echo ""

echo "-----------------------------------------------------------"
