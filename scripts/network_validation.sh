
#!/bin/bash

echo "===================================="
echo "      NETWORK VALIDATION"
echo "===================================="

FAILED=0

echo
echo "[1] NETWORK INTERFACES"
if command -v ip >/dev/null 2>&1; then
    ip -brief address
else
    echo "ERROR: ip command not available"
    FAILED=1
fi

echo
echo "[2] DEFAULT ROUTE"
if ip route show default 2>/dev/null; then
    :
else
    echo "ERROR: Default route not found"
    FAILED=1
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
    echo "NETWORK VALIDATION PASSED"
else
    echo "NETWORK VALIDATION FAILED"
fi

echo "===================================="

exit "$FAILED"
