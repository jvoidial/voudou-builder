#!/data/data/com.termux/files/usr/bin/bash
set -e

cd "$(dirname "$0")/.."

NAME="${1:-VOUDOO Infinity}"
SYMBOL="${2:-VDOO}"
DECIMALS="${3:-18}"
SUPPLY="${4:-1000000}"

echo "[VOUDOO∞] Building contracts..."
forge build

BYTECODE=$(forge inspect VDOOToken bytecode)
CALLDATA=$(cast abi-encode "constructor(string,string,uint8,uint256)" "$NAME" "$SYMBOL" "$DECIMALS" "$SUPPLY")

echo "=== VOUDOO∞ Deploy Payload ==="
echo "to: (contract creation)"
echo "data: ${BYTECODE}${CALLDATA}"
echo "name: $NAME"
echo "symbol: $SYMBOL"
echo "decimals: $DECIMALS"
echo "initialSupply: $SUPPLY"
