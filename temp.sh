#!/bin/bash

slave_adress="28-00000a937029"
filename="/home/viniundjannesxoxo/temperatur1.rrd"

while true
	do
	value=`cat /sys/bus/w1/devices/$slave_adress/w1_slave |tail -n 1 |sed 's/.*t=\([0-9]\{2\}\)\([0-9]\{3\}\)/\1.\2/'`
	echo `date +%H:%M:%S` Temperatur ist $value °C
	rrdupdate $filename N:$value
	sleep 4

done
