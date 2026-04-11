// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "../src/VDOOToken.sol";

/// @notice This script does NOT broadcast a transaction.
///         It encodes the constructor call for VDOOToken so that
///         a wallet (e.g. on Base) can sign and send it.
contract PrepareDeploy {
    function getDeployCalldata(
        string memory _name,
        string memory _symbol,
        uint8 _decimals,
        uint256 _initialSupply
    ) public pure returns (bytes memory) {
        return abi.encodeWithSelector(
            VDOOToken.constructor.selector,
            _name,
            _symbol,
            _decimals,
            _initialSupply
        );
    }
}
