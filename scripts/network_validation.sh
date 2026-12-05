
#!/bin/bash

echo "===================================="
echo "      NETWORK VALIDATION"
echo "===================================="

FAILED=0

echo
echo "[1] NETWORK INTERFACES"

if command -v ip >/dev/null 2>&1; then
    ip -brief address
elif command -v ifconfig >/dev/null 2>&1; then
    ifconfig
else
    echo "WARNING: Neither ip nor ifconfig is installed"
fi

echo
echo "[2] DEFAULT ROUTE"

if command -v ip >/dev/null 2>&1; then
    ROUTE=$(ip route show default)
    if [ -n "$ROUTE" ]; then
        echo "$ROUTE"
    else
        echo "WARNING: No default route detected"
    fi
else
    echo "WARNING: ip command unavailable; route check skipped"
fi

echo
echo "[3] DNS CONFIGURATION"

if [ -f /etc/resolv.conf ]; then
    cat /etc/resolv.conf
else
    echo "ERROR: DNS configuration not found"
    FAILED=1
fi

echo
echo "[4] DNS RESOLUTION"

if [ -n "${1:-}" ]; then
    if getent hosts "$1"; then
        echo "DNS resolution successful for $1"
    else
        echo "ERROR: DNS resolution failed for $1"
        FAILED=1
    fi
else
    echo "No DNS hostname supplied. Skipping lookup."
fi

echo
echo "===================================="

if [ "$FAILED" -eq 0 ]; then
    echo "NETWORK VALIDATION COMPLETED"
else
    echo "NETWORK VALIDATION FAILED"
fi

echo "===================================="

exit "$FAILED"
