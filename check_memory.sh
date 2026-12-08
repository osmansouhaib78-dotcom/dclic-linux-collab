#!/bin/bash

echo "===== MEMORY USAGE MONITOR ====="

echo ""
echo "Checking memory usage..."

if command -v free >/dev/null 2>&1; then

    free -h | awk '
    /^Mem:/ {
        print "Total memory: " $2
        print "Used memory: " $3
        print "Available memory: " $7
    }
    '

else

    powershell.exe -NoProfile -Command '
    $os = Get-CimInstance Win32_OperatingSystem
    $total = $os.TotalVisibleMemorySize * 1KB
    $free = $os.FreePhysicalMemory * 1KB
    $used = $total - $free

    "Total memory: {0:N2} GB" -f ($total / 1GB)
    "Used memory: {0:N2} GB" -f ($used / 1GB)
    "Available memory: {0:N2} GB" -f ($free / 1GB)
    '

fi