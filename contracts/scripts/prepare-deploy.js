const hre = require("hardhat");

/**
 * This script does NOT send a transaction.
 * It compiles VDOOToken and prints the deployment payload (data field)
 * that a wallet would sign in a full VOUDOO∞ Builder system.
 */
async function main() {
  const initialSupply = 1_000_000; // TODO: wire from VOUDOO∞ Termux JSON

  const VDOOToken = await hre.ethers.getContractFactory("VDOOToken");
  const deployTx = VDOOToken.getDeployTransaction(initialSupply);

  console.log("=== VOUDOO∞ Deploy Payload (theoretical) ===");
  console.log("to:", null);
  console.log("data:", deployTx.data);
  console.log("value:", deployTx.value?.toString() || "0");
}

main().catch((error) => {
  console.error(error);
  process.exitCode = 1;
});
