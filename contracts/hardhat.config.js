require("@nomicfoundation/hardhat-toolbox");

/**
 * Hardhat config for VOUDOO∞ Builder.
 * Networks are placeholders – wire RPC URLs and accounts via env vars later.
 */
module.exports = {
  solidity: "0.8.20",
  networks: {
    baseSepolia: {
      url: process.env.BASE_SEPOLIA_RPC || "",
      accounts: process.env.DEPLOYER_KEY ? [process.env.DEPLOYER_KEY] : []
    },
    base: {
      url: process.env.BASE_MAINNET_RPC || "",
      accounts: process.env.DEPLOYER_KEY ? [process.env.DEPLOYER_KEY] : []
    }
  }
};
