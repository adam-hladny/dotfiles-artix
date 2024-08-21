#!/bin/bash

while true; do
	#simple stuff
	app=$(i3-msg -t get_tree | jq -r ".. | select(.focused? == true) | .name")
	mem=$(free | awk '/^Mem/ {printf "%.2f", $3/$2 * 100.0}')
	date=$(date "+%d-%b-%Y")
	time=$(date "+%H:%M")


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

	#cpu usage
	cpu="32"

	#gpu usage
	gpu="99"
	echo "%{l}  $wss%{c}$app%{r}mem:$mem%% cpu:$cpu%% gpu:$gpu%% | $date | $time  "

	sleep 0.2
done
