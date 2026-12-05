
#!/bin/bash

echo "===================================="
echo "       LINUX SYSTEM PRECHECK"
echo "===================================="

echo
echo "[1] HOSTNAME"
hostname

echo
echo "[2] OPERATING SYSTEM"
if [ -f /etc/os-release ]; then
    cat /etc/os-release
else
    echo "OS information unavailable"
fi

echo
echo "[3] KERNEL VERSION"
uname -r

echo
echo "[4] SYSTEM UPTIME"
uptime

echo
echo "[5] CPU INFORMATION"
lscpu | grep -E 'Model name|CPU\(s\)' | head -5

echo
echo "[6] MEMORY UTILIZATION"
free -h

echo
echo "[7] FILESYSTEM UTILIZATION"
df -hT

echo
echo "===================================="
echo "       PRECHECK COMPLETED"
echo "===================================="

exit 0
