// SPDX-License-Identifier: MIT

pragma solidity ^0.8.18;

import {Test} from "forge-std/Test.sol";
import {MintMoodNft, FlipMoodNft} from "../../script/Interactions.s.sol";
import {MoodNft} from "../../src/MoodNft.sol";
import {DeployMoodNft} from "../../script/DeployMoodNft.s.sol";
import {HelperConfig} from "../../script/HelperConfig.s.sol";

contract MoodNftInteractionsTest is Test {
    MintMoodNft mintMoodNft;
    FlipMoodNft flipMoodNft;
    DeployMoodNft deployer;
    MoodNft moodNft;
    HelperConfig config;
    uint256 deployerKey;

    function setUp() public {
        mintMoodNft = new MintMoodNft();
        flipMoodNft = new FlipMoodNft();
        deployer = new DeployMoodNft();
        moodNft = deployer.run();

        config = new HelperConfig();
        (deployerKey,) = config.activeNetworkConfig();
    }

    modifier moodNftMinted() {
        mintMoodNft.mintNftOnContract(address(moodNft), deployerKey);
        _;
    }

    function testMintMoodNftThroughScript() public moodNftMinted {
        address owner = moodNft.ownerOf(0);
        MoodNft.Mood mood = moodNft.getCurrentMoodForTokenId(0);

        assertEq(owner, vm.addr(deployerKey));
        assertEq(uint256(mood), uint256(MoodNft.Mood.HAPPY));
    }

    function testFlipMoodThroughScript() public moodNftMinted {
        flipMoodNft.flipNftOnContract(address(moodNft), deployerKey);

        MoodNft.Mood mood = moodNft.getCurrentMoodForTokenId(0);

        assertEq(uint256(mood), uint256(MoodNft.Mood.SAD));
    }
}
