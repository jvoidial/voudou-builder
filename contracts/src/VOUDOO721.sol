// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/// @title VOUDOO∞ Sigil NFT (minimal ERC-721-like)
contract VOUDOO721 {
    string public name;
    string public symbol;
    address public owner;

    uint256 public totalSupply;

    mapping(uint256 => address) public ownerOf;
    mapping(address => uint256) public balanceOf;
    mapping(uint256 => string) private _tokenURI;

    event Transfer(address indexed from, address indexed to, uint256 indexed tokenId);
    event OwnershipTransferred(address indexed previousOwner, address indexed newOwner);

    modifier onlyOwner() {
        require(msg.sender == owner, "Not owner");
        _;
    }

    constructor(string memory _name, string memory _symbol) {
        name = _name;
        symbol = _symbol;
        owner = msg.sender;
        emit OwnershipTransferred(address(0), msg.sender);
    }

    function _mint(address to, uint256 tokenId, string memory uri) internal {
        require(to != address(0), "Invalid address");
        require(ownerOf[tokenId] == address(0), "Already minted");

        ownerOf[tokenId] = to;
        balanceOf[to] += 1;
        _tokenURI[tokenId] = uri;

        totalSupply += 1;
        emit Transfer(address(0), to, tokenId);
    }

    function mint(address to, uint256 tokenId, string memory uri) external onlyOwner {
        _mint(to, tokenId, uri);
    }

    function tokenURI(uint256 tokenId) external view returns (string memory) {
        return _tokenURI[tokenId];
    }

    function transferOwnership(address newOwner) external onlyOwner {
        require(newOwner != address(0), "Invalid address");
        emit OwnershipTransferred(owner, newOwner);
        owner = newOwner;
    }
}
