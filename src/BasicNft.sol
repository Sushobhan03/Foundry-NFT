// SPDX-License-Identifier: MIT

pragma solidity ^0.8.18;

import {ERC721} from "@openzeppelin/contracts/token/ERC721/ERC721.sol";

/// @title A Basic NFT smart contract
/// @author Sushobhan Pathare
/// @notice A Basic NFT contract hosted on the IPFS
contract BasicNft is ERC721 {
    uint256 private s_tokenCounter;
    mapping(uint256 => string) private s_tokenIdToUri;

    constructor() ERC721("Doginder", "DOG") {
        s_tokenCounter = 0;
    }

    /// @notice The IPFS hosted image generates an URI, which forms a part of the NFT's metadata
    /// @notice This metadata file is again hosted on the IPFS which further generates its own URI
    /// @param tokenUri This is the URI for the metadata of the NFT
    function mintNft(string memory tokenUri) public {
        s_tokenIdToUri[s_tokenCounter] = tokenUri;
        _safeMint(msg.sender, s_tokenCounter);
        s_tokenCounter++;
    }

    /// @param tokenId Keeps the track of minted NFTs
    function tokenURI(uint256 tokenId) public view override returns (string memory) {
        return s_tokenIdToUri[tokenId];
    }
}
