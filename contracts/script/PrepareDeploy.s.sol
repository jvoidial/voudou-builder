// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "../src/VDOOToken.sol";
import "../src/VOUDOO721.sol";

contract PrepareDeploy {
    function getERC20Calldata(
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

    function getERC721Calldata(
        string memory _name,
        string memory _symbol
    ) public pure returns (bytes memory) {
        return abi.encodeWithSelector(
            VOUDOO721.constructor.selector,
            _name,
            _symbol
        );
    }
}
