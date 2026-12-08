#!/bin/bash

echo "===== DISK SPACE MONITOR ====="

echo ""
echo "Disk usage information:"
df -h

echo ""
echo "Checking disk usage..."

df -P | awk '
NR > 1 {
    usage = $(NF-1)
    mount = $NF

    gsub("%", "", usage)

    if (usage >= 80) {
        print "WARNING: Disk usage is high on " mount ": " usage "%"
    }
    else {
        print "OK: Disk usage on " mount ": " usage "%"
    }
}
'