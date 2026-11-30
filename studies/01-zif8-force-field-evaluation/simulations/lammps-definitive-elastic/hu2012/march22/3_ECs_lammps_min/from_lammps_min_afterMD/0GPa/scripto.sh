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
	grep 'C13all' stdout | awk '{print $5}' >> ../C13s.dat
	grep 'C23all' stdout | awk '{print $5}' >> ../C23s.dat
	grep 'C44all' stdout | awk '{print $5}' >> ../C44s.dat
	grep 'C55all' stdout | awk '{print $5}' >> ../C55s.dat
	grep 'C66all' stdout | awk '{print $5}' >> ../C66s.dat
	grep 'Bulk' stdout | awk '{print $4}' >> ../bulk.dat
	grep 'Shear Modulus 1' stdout | awk '{print $5}' >> ../shear1.dat
	grep 'Shear Modulus 2' stdout | awk '{print $5}' >> ../shear2.dat
	grep 'Poisson' stdout | awk '{print $4}' >> ../poisson.dat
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

paste ups.dat C11s.dat C22s.dat C33s.dat C12s.dat C13s.dat C23s.dat C44s.dat C55s.dat C66s.dat bulk.dat shear1.dat shear2.dat poisson.dat -d " " > plottable_lammps


rm *.dat

echo "---------------------------------------------------------------"
echo "DONE"
echo ""

