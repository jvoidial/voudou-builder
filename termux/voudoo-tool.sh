#!/data/data/com.termux/files/usr/bin/bash
set -e

VOUDOO_HOME="$HOME/.voudoo"
CHAIN_FILE="$VOUDOO_HOME/chain.log"
PROJECTS_DIR="$HOME/voudoo-projects"

mkdir -p "$VOUDOO_HOME" "$PROJECTS_DIR"

for pkg in jq git; do
  if ! command -v "$pkg" >/dev/null 2>&1; then
    echo "Installing $pkg..."
    pkg install -y "$pkg"
  fi
done

vd_new_token() {
  echo "=== New VOUDOO∞ Token Spec ==="
  read -p "Token name: " name
  read -p "Symbol: " symbol
  read -p "Decimals (18): " decimals
  read -p "Total supply (whole units): " supply
  read -p "Network label (e.g. Base): " network

  decimals=${decimals:-18}

  jq -n \
    --arg name "$name" \
    --arg symbol "$symbol" \
    --arg dec "$decimals" \
    --arg supply "$supply" \
    --arg net "$network" \
    '{
      name: $name,
      symbol: $symbol,
      decimals: ($dec|tonumber),
      totalSupply: ($supply|tonumber),
      network: $net
    }' > "$VOUDOO_HOME/token.json"

  echo "Saved token spec to $VOUDOO_HOME/token.json"
}

vd_show_token() {
  if [ -f "$VOUDOO_HOME/token.json" ]; then
    cat "$VOUDOO_HOME/token.json" | jq
  else
    echo "No token spec yet."
  fi
}

vd_add_block() {
  local data="$1"
  local height prevHash

  if [ -f "$CHAIN_FILE" ] && [ -s "$CHAIN_FILE" ]; then
    height=$(tail -n 1 "$CHAIN_FILE" | jq '.height + 1')
    prevHash=$(tail -n 1 "$CHAIN_FILE" | sha256sum | awk '{print $1}')
  else
    height=1
    prevHash="0x0"
  fi

  local ts
  ts=$(date +%s)

  local block
  block=$(jq -n \
    --argjson h "$height" \
    --arg ph "$prevHash" \
    --argjson d "$data" \
    --arg ts "$ts" '
    {height:$h, prevHash:$ph, data:$d, timestamp:($ts|tonumber)}')

  echo "$block" >> "$CHAIN_FILE"
  echo "$block" | sha256sum | awk '{print "Block hash:", $1}'
}

vd_new_chain() {
  rm -f "$CHAIN_FILE"
  touch "$CHAIN_FILE"
  echo "New VOUDOO∞ local chain created at $CHAIN_FILE"
}

vd_add_tx_block() {
  read -p "From: " from
  read -p "To: " to
  read -p "Amount: " amount
  local data
  data=$(jq -n --arg f "$from" --arg t "$to" --arg a "$amount" \
    '{type:"tx", from:$f, to:$t, amount:($a|tonumber)}')
  vd_add_block "$data"
}

vd_add_symbolic_block() {
  read -p "Ritual tag: " tag
  read -p "Intensity (0-1): " intensity
  read -p "Layer: " layer
  local data
  data=$(jq -n --arg tag "$tag" --arg i "$intensity" --arg l "$layer" \
    '{type:"voudoo", tag:$tag, intensity:($i|tonumber), layer:($l|tonumber)}')
  vd_add_block "$data"
}

vd_export_chain() {
  if [ -f "$CHAIN_FILE" ]; then
    cat "$CHAIN_FILE" | jq -s '.' > "$VOUDOO_HOME/chain-export.json"
    echo "Exported to $VOUDOO_HOME/chain-export.json"
  else
    echo "No chain file yet."
  fi
}

vd_menu() {
  PS3="VOUDOO∞ > "
  options=(
    "Create token spec"
    "Show token spec"
    "New local hash chain"
    "Add TX block"
    "Add VOUDOO∞ symbolic block"
    "Export chain to JSON"
    "Quit"
  )
  select opt in "${options[@]}"; do
    case "$opt" in
      "Create token spec") vd_new_token ;;
      "Show token spec") vd_show_token ;;
      "New local hash chain") vd_new_chain ;;
      "Add TX block") vd_add_tx_block ;;
      "Add VOUDOO∞ symbolic block") vd_add_symbolic_block ;;
      "Export chain to JSON") vd_export_chain ;;
      "Quit") break ;;
      *) echo "Invalid option" ;;
    esac
  done
}

vd_menu
