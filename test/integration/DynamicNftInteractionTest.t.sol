// SPDX-License-Identifier: MIT

pragma solidity ^0.8.18;

import {Test} from "forge-std/Test.sol";
import {FlipMoodNftWithPrice} from "../../script/Interactions.s.sol";
import {DeployDynamicNft} from "../../script/DeployDynamicNft.s.sol";
import {HelperConfig} from "../../script/HelperConfig.s.sol";
import {DynamicNFT} from "../../src/DynamicNFT.sol";
import {MoodNft} from "../../src/MoodNft.sol";
import {MockV3Aggregator} from "../mocks/MockV3Aggregator.sol";

contract DynamicNftInteractionsTest is Test {
    FlipMoodNftWithPrice flipMoodNftWithPrice;
    DeployDynamicNft deployer;
    DynamicNFT dynamicNft;
    HelperConfig config;
    uint256 deployerKey;
    address priceFeed;
    uint256 internal constant TOKEN_ID = 0;

    function setUp() public {
        flipMoodNftWithPrice = new FlipMoodNftWithPrice();
        deployer = new DeployDynamicNft();
        (dynamicNft, config) = deployer.run();

        (deployerKey, priceFeed) = config.activeNetworkConfig();
        vm.deal(vm.addr(deployerKey), 10 ether);
    }

    modifier mintedNewNft() {
        vm.prank(vm.addr(deployerKey));
        dynamicNft.mintNft{value: 0.01 ether}();
        _;
    }

    function testFlipsNftMoodAccordingToPriceMovement() public mintedNewNft {
        MoodNft.Mood initialMood = dynamicNft.getCurrentMoodForTokenId(TOKEN_ID);
        MockV3Aggregator(priceFeed).updateAnswer(1500e8);
        flipMoodNftWithPrice.flipNftWithPrice(address(dynamicNft), deployerKey);
        MoodNft.Mood laterMood = dynamicNft.getCurrentMoodForTokenId(TOKEN_ID);
        assertEq(uint256(initialMood), 0);
        assertEq(uint256(laterMood), 1);
    }
}
