#!/bin/bash

pressures=(elastic_constants_up5e-5 elastic_constants_up5e-4 elastic_constants_up1e-4 elastic_constants_up5e-3 elastic_constants_up1e-3 elastic_constants_up5e-2 elastic_constants_up1e-2 elastic_constants_up1e-1)

echo ""
echo "Running simulations at T="$temperature"K over a range of pressures"
echo "---------------------------------------------------------------"
for i in ${!pressures[@]}; do
        cd ${pressures[$i]}
        grep 'C11all' stdout | awk '{print $5}' >> ../C11s.dat
	grep 'C22all' stdout | awk '{print $5}' >> ../C22s.dat
	grep 'C33all' stdout | awk '{print $5}' >> ../C33s.dat
	grep 'C12all' stdout | awk '{print $5}' >> ../C12s.dat
	grep 'C44all' stdout | awk '{print $5}' >> ../C44s.dat
	cd ../
done

echo '5e-5' >> ups.dat
echo '5e-4' >> ups.dat
echo '1e-4' >> ups.dat
echo '5e-3' >> ups.dat
echo '1e-3' >> ups.dat
echo '5e-2' >> ups.dat
echo '1e-2' >> ups.dat
echo '1e-1' >> ups.dat

#paste ups.dat C11s.dat C22s.dat C33s.dat C12s.dat C44s.dat -d "\t" > plottable_lammps_afteraspa

paste ups.dat C11s.dat C22s.dat C33s.dat C12s.dat C44s.dat -d " " > plottable_lammps_afteraspa


rm *.dat

echo "---------------------------------------------------------------"
echo "DONE"
echo ""

