#!/bin/bash

# Check if the system is virtual
if grep -qE '(vmware|kvm|xen|qemu|hyper-v)' /proc/cpuinfo || \
   (command -v dmesg >/dev/null && sudo dmesg 2>/dev/null | grep -qE '(vmware|kvm|xen|qemu|hyper-v)') || \
   [ -d /sys/hypervisor ]; then
    echo "Yes"
else
    echo "No"
fi