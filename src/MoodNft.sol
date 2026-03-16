// SPDX-License-Identifier: MIT

pragma solidity ^0.8.18;

import {ERC721} from "@openzeppelin/contracts/token/ERC721/ERC721.sol";
import {Base64} from "@openzeppelin/contracts/utils/Base64.sol";
import {Ownable} from "@openzeppelin/contracts/access/Ownable.sol";
import {ERC2981} from "@openzeppelin/contracts/token/common/ERC2981.sol";

/// @title A Mood NFT smart contract
/// @author Sushobhan Pathare
/// @notice Deploys a contract which can flip the mood of an NFT.
/// @dev Inherits the ERC721 and ERC2981 token interfaces
contract MoodNft is ERC721, ERC2981, Ownable {
    //errors
    error MoodNft__CantFlipMoodIfNotOwner();
    error MoodNft__NotEnoughEthSent();

    uint256 internal s_tokenCounter;
    string internal s_happySvgImageUri;
    string internal s_sadSvgImageUri;
    uint256 public constant MINT_PRICE = 0.01 ether;

    enum Mood {
        HAPPY,
        SAD
    }

    mapping(uint256 => Mood) internal s_tokenIdToMood;

    /// @param happySvgImageUri Image URI of the Happy smiley face
    /// @param sadSvgImageUri Image URI of the Sad face
    constructor(string memory happySvgImageUri, string memory sadSvgImageUri)
        ERC721("MoodNft", "MN")
        Ownable(msg.sender)
    {
        s_tokenCounter = 0;
        s_happySvgImageUri = happySvgImageUri;
        s_sadSvgImageUri = sadSvgImageUri;
        _setDefaultRoyalty(msg.sender, 500); // 5% royalty
    }

    function mintNft() public payable virtual {
        if (msg.value < MINT_PRICE) {
            revert MoodNft__NotEnoughEthSent();
        }
        _safeMint(msg.sender, s_tokenCounter);
        s_tokenIdToMood[s_tokenCounter] = Mood.HAPPY;
        s_tokenCounter++;
    }

    function withdrawEth() public onlyOwner {
        (bool success,) = address(this).call{value: (address(this).balance)}("");
        require(success);
    }

    function flipMood(uint256 tokenId) public virtual {
        if (_getApproved(tokenId) != msg.sender && _ownerOf(tokenId) != msg.sender) {
            revert MoodNft__CantFlipMoodIfNotOwner();
        }

        if (s_tokenIdToMood[tokenId] == Mood.HAPPY) {
            s_tokenIdToMood[tokenId] = Mood.SAD;
        } else {
            s_tokenIdToMood[tokenId] = Mood.HAPPY;
        }
    }

    function _baseURI() internal pure override returns (string memory) {
        return "data:application/json;base64,";
    }

    function tokenURI(uint256 tokenId) public view override returns (string memory) {
        string memory imageURI;
        if (s_tokenIdToMood[tokenId] == Mood.HAPPY) {
            imageURI = s_happySvgImageUri;
        } else {
            imageURI = s_sadSvgImageUri;
        }

        return string(
            abi.encodePacked(
                _baseURI(),
                Base64.encode(
                    bytes(
                        abi.encodePacked(
                            '{"name": "',
                            name(),
                            '", "description": "An NFT that reflects the owners mood.", "attributes": [{"trait_type":"moodiness", "value": 100}], "image": "',
                            imageURI,
                            '"}'
                        )
                    )
                )
            )
        );
    }

    /// @notice This function is used by the Wallets or websites to identify if the given Smart contract supports ERC721 and ERC2981 interfaces
    /// @notice This is required to check for any royalties attached to the minted NFTs
    function supportsInterface(bytes4 interfaceId) public view override(ERC721, ERC2981) returns (bool) {
        return super.supportsInterface(interfaceId);
    }

    //View and Pure functions

    function getCurrentMoodForTokenId(uint256 tokenId) public view returns (Mood) {
        return s_tokenIdToMood[tokenId];
    }

    function getCurrentMoodImageUri(uint256 tokenId) public view returns (string memory) {
        if (s_tokenIdToMood[tokenId] == Mood.HAPPY) {
            return s_happySvgImageUri;
        } else {
            return s_sadSvgImageUri;
        }
    }

    function getSadImageSvgUri() public view returns (string memory) {
        return s_sadSvgImageUri;
    }

    function getHappyImageSvgUri() public view returns (string memory) {
        return s_happySvgImageUri;
    }

    function getMintPrice() public pure returns (uint256) {
        return MINT_PRICE;
    }
}
