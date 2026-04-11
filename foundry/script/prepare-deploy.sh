#!/data/data/com.termux/files/usr/bin/bash
set -e

cd "\$(dirname "\$0")/.."

echo "[VOUDOO∞] Compiling VDOOToken with Foundry..."
forge build

NAME="\${1:-VOUDOO Infinity}"
SYMBOL="\${2:-VDOO}"
DECIMALS="\${3:-18}"
SUPPLY="\${4:-1000000}"

echo "[VOUDOO∞] Encoding constructor calldata..."
CALldata=\$(cast calldata "constructor(string,string,uint8,uint256)" "\$NAME" "\$SYMBOL" "\$DECIMALS" "\$SUPPLY")

BYTECODE=\$(forge inspect VDOOToken bytecode)

echo "=== VOUDOO∞ Deploy Payload (theoretical) ==="
echo "to: (contract creation, no address)"
echo "data: \$BYTECODE\$CALldata"
echo "name: \$NAME"
echo "symbol: \$SYMBOL"
echo "decimals: \$DECIMALS"
echo "initialSupply: \$SUPPLY"
