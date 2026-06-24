#!/bin/bash

scan_res='/home/user/in-and-out/mac_ip.txt'
mac_user='/home/user/in-and-out/mac_user.txt'

data=$(date +%A__%d-%m-%Y__%Hh-%Mmin)
folder='/home/user/in-and-out/relatorios'
mkdir -p $folder
relatorio=$folder'/'$data'.txt'

sudo nmap -sn -n 192.168.1-3,10-14,90.0/24 | awk '/report for/{ip=$NF} /MAC Address/{mac=$3; print mac " " ip}' > $scan_res

while read mac user
do
	# -q é quiet - não aparecer esse grep no terminal
	if grep -q $mac $scan_res
	then

		echo $user '- ✅ Presente'

	else	

		echo $user '- ❌ Ausente'

	fi

done < $mac_user > $relatorio
