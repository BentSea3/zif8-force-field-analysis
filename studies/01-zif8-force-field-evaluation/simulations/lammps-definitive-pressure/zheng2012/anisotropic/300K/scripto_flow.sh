#!/bin/bash

ls -d */ | cut -f1 -d/ | head -n -1 > dirs

dirs2="$(paste -sd" " dirs)"

rm dirs

#pressures=(P_0GPa P_1atm P_0.1GPa P_0.2GPa P_0.3GPa P_0.4GPa P_0.5GPa P_0.6GPa P_0.7GPa P_0.8GPa P_0.9GPa P_1.0GPa P_1.2GPa P_1.4GPa P_1.6GPa)

pressures=($dirs2)

echo "$dirs2"
echo "$pressures"

echo ""
#echo "Running simulations at T="$temperature"K over a range of pressures"
echo "---------------------------------------------------------------"
for i in ${!pressures[@]}; do
        cd ${pressures[$i]}
	nline1=$(grep -n "Step Temp" log.lammps | tail -n1 | cut -f1 -d:)
	nline2=$(grep -n "Loop time" log.lammps | tail -n1 | cut -f1 -d:)
	unt=$(($nline2 - $nline1 - 1))

	echo "$nline1 $nline2 $unt"

	awk '{if(NR> '$nline1' ) print $0}' log.lammps | head -n "$unt" > "${pressures[$i]}.dat"

	Press=$(grep "aniso" log.lammps | head -n1 | awk '{print $6}')
	awk '{if(NR>'$nline1') print $10}' log.lammps | head -n "$unt" > dummy1.dat
	awk '{if(NR>'$nline1') print $11}' log.lammps | head -n "$unt" > dummy2.dat
	awk '{if(NR>'$nline1') print $12}' log.lammps | head -n "$unt" > dummy3.dat
        awk '{if(NR>'$nline1') print $4}' log.lammps | head -n "$unt" > dummy4.dat #Volume
	AVG_LX="$(awk '{ sum += $0 } END { if (NR > 0) print sum / NR }' dummy1.dat)"
	AVG_LY="$(awk '{ sum += $0 } END { if (NR > 0) print sum / NR }' dummy2.dat)"
	AVG_LZ="$(awk '{ sum += $0 } END { if (NR > 0) print sum / NR }' dummy3.dat)"
        AVG_VOL="$(awk '{ sum += $0 } END { if (NR > 0) print sum / NR }' dummy4.dat)"
        #rm dummy*
	echo "$Press $AVG_LX $AVG_LY $AVG_LZ $AVG_VOL" >> ../avg_lparam_all_pstability.dat
	cd ../
done

#paste ups.dat C11s.dat C22s.dat C33s.dat C12s.dat C44s.dat -d "\t" > plottable_lammps_afteraspa
#paste ups.dat C11s.dat C22s.dat C33s.dat C12s.dat C44s.dat -d " " > plottable_lammps_shifted

echo "---------------------------------------------------------------"
echo "DONE"
echo ""

