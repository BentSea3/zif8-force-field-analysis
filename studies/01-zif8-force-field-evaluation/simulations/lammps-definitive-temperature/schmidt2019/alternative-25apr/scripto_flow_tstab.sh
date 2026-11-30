#!/bin/bash

ls -d */ | cut -f1 -d/ > dirs

dirs2="$(paste -sd" " dirs)"

rm dirs

#pressures=($dirs2)
temps=($dirs2)

echo "$dirs2"
echo "$temps"

echo ""
echo "---------------------------------------------------------------"
for i in ${!temps[@]}; do
        cd ${temps[$i]}
	nline1=$(grep -n "Step Temp" log.lammps | tail -n1 | cut -f1 -d:)
	nline2=$(grep -n "Loop time" log.lammps | tail -n1 | cut -f1 -d:)
	unt=$(($nline2 - $nline1 - 1))

	echo "$nline1 $nline2 $unt"

	awk '{if(NR> '$nline1' ) print $0}' log.lammps | head -n "$unt" > "${temps[$i]}.dat"

	Temp=$(grep -m2 "npt" log.lammps | tail -n1 | awk '{print $6}')
	awk '{if(NR>'$nline1') print $10}' log.lammps | head -n "$unt" > dummy1.dat
	awk '{if(NR>'$nline1') print $11}' log.lammps | head -n "$unt" > dummy2.dat
	awk '{if(NR>'$nline1') print $12}' log.lammps | head -n "$unt" > dummy3.dat
	awk '{if(NR>'$nline1') print $4}' log.lammps | head -n "$unt" > dummy4.dat #Volume
	AVG_LX="$(awk '{ sum += $0 } END { if (NR > 0) print sum / NR }' dummy1.dat)"
	AVG_LY="$(awk '{ sum += $0 } END { if (NR > 0) print sum / NR }' dummy2.dat)"
	AVG_LZ="$(awk '{ sum += $0 } END { if (NR > 0) print sum / NR }' dummy3.dat)"
	AVG_VOL="$(awk '{ sum += $0 } END { if (NR > 0) print sum / NR }' dummy4.dat)"
	#rm dummy*
	echo "$Temp $AVG_LX $AVG_LY $AVG_LZ $AVG_VOL" >> ../avg_lparam_all_tstability.dat
	cd ../
done

echo "---------------------------------------------------------------"
echo "DONE"
echo ""

