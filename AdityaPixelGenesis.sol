// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC721/ERC721.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

contract AdityaPixelGenesis is ERC721, Ownable {

    bool public minted;

    constructor() ERC721("Aditya Pixel Genesis", "APG") Ownable(msg.sender) {}

    function mint() external onlyOwner {
        require(!minted, "NFT already minted");
        minted = true;
        _safeMint(msg.sender, 1);
    }

    function tokenURI(uint256) public pure override returns (string memory) {
        return "ipfs://bafkreif5cjaefkyacktmvabhqjva3j2iaz6mbtofs2m4iregzjokqp4c3u";
    }
}
