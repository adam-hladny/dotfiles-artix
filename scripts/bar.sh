#!/bin/bash

#cpu init
read_cpu() {
	echo $(head -n 1 /proc/stat | awk '{for(i=2;i<=NF;i++)print $i}')
}
IFS=' ' read -r -a cpu_r1 <<< $(read_cpu)

while true; do
	#simple stuff
	app=$(i3-msg -t get_tree | jq -r ".. | select(.focused? == true) | .name")
#disabled:	mem=$(free | awk '/^Mem/ {printf "%.2f", $3/$2 * 100.0}')
	mem_g=$(free | awk '/^Mem/ {printf "%.1f/%.1fG", $3 / 1024 / 1024, $2 / 1024 / 1024}')
	date=$(date "+%d-%b")
	time=$(date "+%H:%M")
	cpu_t=$(awk -v temp=$(cat /sys/class/thermal/thermal_zone0/temp) 'BEGIN {printf "%.1f", temp / 1000}')

	#workspaces
	workspaces=$(i3-msg -t get_workspaces | jq -r '.[] | "\(.name) \(.focused)"')
	wss=""
	while IFS= read -r ws; do
		name=$(echo "$ws" | awk '{print $1}')
		focused=$(echo "$ws" | awk '{print $2}')
		if [ "$focused" = "true" ]; then
			wss+="[$name] "
		else
			wss+=" $name  "
		fi
	done <<< "$workspaces"

	#cpu usagea
	IFS=' ' read -r -a cpu_r2 <<< $(read_cpu)
	cpu_r1_sum=$(printf "%s\n" "${cpu_r1[@]}" | awk '{s+=$1} END {print s}')
	cpu_r2_sum=$(printf "%s\n" "${cpu_r2[@]}" | awk '{s+=$1} END {print s}')
	delta_total=$((cpu_r2_sum - cpu_r1_sum))
	delta_idle=$((cpu_r2[3] - cpu_r1[3]))
	cpu=$(awk "BEGIN {printf \"%.2f\", ($delta_total - $delta_idle) / $delta_total * 100}")
	cpu_r1="$cpu_r2"

	#gpu usage
#disabled:	gpu=""

	#kb layout
	kb=$(xkb-switch | cut -d'(' -f1)

	echo "%{l}  $wss%{c}$app%{r}mem: $mem_g | cpu: $cpu%% ${cpu_t}c | $kb | $date $time  "

	sleep .5
done
