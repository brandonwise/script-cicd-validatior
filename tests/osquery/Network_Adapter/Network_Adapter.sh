#!/bin/bash
for iface in $(ls /sys/class/net/); do
   cat /sys/class/net/$iface/address
done
