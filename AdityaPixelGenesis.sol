// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

interface IERC721Receiver {
    function onERC721Received(
        address operator,
        address from,
        uint256 tokenId,
        bytes calldata data
    ) external returns (bytes4);
}

contract AdityaPixelGenesis {
    // ERC721 basics
    string public name = "Aditya Pixel Genesis";
    string public symbol = "APG";

    address public owner;
    bool public minted;

    mapping(uint256 => address) private _owners;
    mapping(address => uint256) private _balances;

    constructor() {
        owner = msg.sender;
    }

    modifier onlyOwner() {
        require(msg.sender == owner, "Not owner");
        _;
    }

    function ownerOf(uint256 tokenId) public view returns (address) {
        address _owner = _owners[tokenId];
        require(_owner != address(0), "Token does not exist");
        return _owner;
    }

    function balanceOf(address _owner) public view returns (uint256) {
        require(_owner != address(0), "Zero address");
        return _balances[_owner];
    }

    function mint() external onlyOwner {
        require(!minted, "Already minted");

        uint256 tokenId = 1;
        minted = true;

        _owners[tokenId] = msg.sender;
        _balances[msg.sender] = 1;

        // Safe mint check
        if (msg.sender.code.length > 0) {
            require(
                IERC721Receiver(msg.sender).onERC721Received(
                    msg.sender,
                    address(0),
                    tokenId,
                    ""
                ) == IERC721Receiver.onERC721Received.selector,
                "Unsafe receiver"
            );
        }
    }

    function tokenURI(uint256) public pure returns (string memory) {
        return "ipfs://bafkreif5cjaefkyacktmvabhqjva3j2iaz6mbtofs2m4iregzjokqp4c3u";
    }
}
