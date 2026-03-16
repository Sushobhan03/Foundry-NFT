// SPDX-License-Identifier: SEE LICENSE IN LICENSE
pragma solidity ^0.8.18;

import {AggregatorV3Interface} from "@chainlink/contracts/src/v0.8/shared/interfaces/AggregatorV3Interface.sol";
import {MoodNft} from "./MoodNft.sol";

/// @title A Dynamic NFT smart contract
/// @author Sushobhan Pathare
/// @notice Deploys a contract which can flip the mood of an NFT based on the change in the underlying ERC20 token's prices
/// @dev Inherits the MoodNft contract
contract DynamicNFT is MoodNft {
    AggregatorV3Interface private immutable i_priceFeed;
    int256 constant PRICE_THRESHOLD = 50e8;
    mapping(uint256 => int256) private s_tokenIdToLastPrice;

    /// @param priceFeed The price feed address of the given ERC20 token
    /// @param happySvgImageUri Image URI of the Happy smiley face
    /// @param sadSvgImageUri Image URI of the Sad face
    constructor(address priceFeed, string memory happySvgImageUri, string memory sadSvgImageUri)
        MoodNft(happySvgImageUri, sadSvgImageUri)
    {
        i_priceFeed = AggregatorV3Interface(priceFeed);
    }

    function mintNft() public payable override {
        super.mintNft();
        uint256 tokenId = s_tokenCounter - 1;
        s_tokenIdToLastPrice[tokenId] = getLatestPrice();
    }

    /// @param tokenId Keeps the track of minted NFTs
    function flipMood(uint256 tokenId) public override {
        if (_getApproved(tokenId) != msg.sender && _ownerOf(tokenId) != msg.sender) {
            revert MoodNft__CantFlipMoodIfNotOwner();
        }
        int256 price = getLatestPrice();
        int256 lastPrice = s_tokenIdToLastPrice[tokenId];

        if (price > lastPrice + PRICE_THRESHOLD) {
            s_tokenIdToMood[tokenId] = Mood.HAPPY;
        } else if (price < lastPrice - PRICE_THRESHOLD) {
            s_tokenIdToMood[tokenId] = Mood.SAD;
        }

        s_tokenIdToLastPrice[tokenId] = price;
    }

    // View and Pure functions
    function getLatestPrice() public view returns (int256) {
        (, int256 price,,,) = i_priceFeed.latestRoundData();
        return price;
    }
}

