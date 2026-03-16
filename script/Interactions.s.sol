// SPDX-License-Identifier: MIT

pragma solidity ^0.8.18;

import {Script} from "forge-std/Script.sol";
import {BasicNft} from "../src/BasicNft.sol";
import {MoodNft} from "../src/MoodNft.sol";
import {DynamicNFT} from "../src/DynamicNFT.sol";
import {DevOpsTools} from "lib/foundry-devops/src/DevOpsTools.sol";
import {HelperConfig} from "./HelperConfig.s.sol";

/// @title A smart contract to mint the Basic NFT
/// @author Sushobhan Pathare
/// @notice This contract mints the basic NFT which is hosted on the IPFS.
contract MintBasicNft is Script {
    string public constant PUG =
        "ipfs://bafybeig37ioir76s7mg5oobetncojcm3c3hxasyd4rvid4jqhy4gkaheg4/?filename=0-PUG.json";

    function mintNftOnContractUsingConfig(address nftContractAddress) public {
        HelperConfig config = new HelperConfig();
        (uint256 deployerKey,) = config.activeNetworkConfig();
        mintNftOnContract(nftContractAddress, deployerKey);
    }

    function mintNftOnContract(address nftContractAddress, uint256 deployerKey) public {
        vm.startBroadcast(deployerKey);
        BasicNft(nftContractAddress).mintNft(PUG);
        vm.stopBroadcast();
    }

    function run() external {
        address mostRecentlyDeployed = DevOpsTools.get_most_recent_deployment("BasicNft", block.chainid);
        mintNftOnContractUsingConfig(mostRecentlyDeployed);
    }
}

/// @title A smart contract to mint the Mood NFT
/// @author Sushobhan Pathare
/// @notice This contract mints the Mood NFT.
contract MintMoodNft is Script {
    function mintNftOnContractUsingConfig(address nftContractAddress) public {
        HelperConfig config = new HelperConfig();
        (uint256 deployerKey,) = config.activeNetworkConfig();
        mintNftOnContract(nftContractAddress, deployerKey);
    }

    function mintNftOnContract(address nftContractAddress, uint256 deployerKey) public {
        vm.deal(vm.addr(deployerKey), 10 ether);
        vm.startBroadcast(deployerKey);
        MoodNft(nftContractAddress).mintNft{value: 0.01 ether}();
        vm.stopBroadcast();
    }

    function run() external {
        address mostRecentlyDeployed = DevOpsTools.get_most_recent_deployment("MoodNft", block.chainid);
        mintNftOnContractUsingConfig(mostRecentlyDeployed);
    }
}

/// @title A smart contract to flip the Mood NFT
/// @author Sushobhan Pathare
/// @notice This contract flips the mood of the deployed Mood NFT.
contract FlipMoodNft is Script {
    uint256 public constant TOKEN_ID_TO_FLIP = 0;

    function flipNftOnContractUsingConfig(address nftContractAddress) public {
        HelperConfig config = new HelperConfig();
        (uint256 deployerKey,) = config.activeNetworkConfig();
        flipNftOnContract(nftContractAddress, deployerKey);
    }

    function flipNftOnContract(address nftContractAddress, uint256 deployerKey) public {
        vm.startBroadcast(deployerKey);
        MoodNft(nftContractAddress).flipMood(TOKEN_ID_TO_FLIP);
        vm.stopBroadcast();
    }

    function run() external {
        address mostRecentlyDeployed = DevOpsTools.get_most_recent_deployment("MoodNft", block.chainid);
        flipNftOnContractUsingConfig(mostRecentlyDeployed);
    }
}

/// @title A smart contract to flip the Dynamic NFT
/// @author Sushobhan Pathare
/// @notice This contract flips the mood of the deployed Dynamic NFT according to the change in the price of the underlying ERC20 token
/// @dev The Dynamic NFT inherits the Mood NFT contract
contract FlipMoodNftWithPrice is Script {
    uint256 public constant TOKEN_ID_TO_FLIP = 0;

    function flipNftWithPriceUsingConfig(address nftContractAddress) public {
        HelperConfig config = new HelperConfig();
        (uint256 deployerKey,) = config.activeNetworkConfig();
        flipNftWithPrice(nftContractAddress, deployerKey);
    }

    function flipNftWithPrice(address nftContractAddress, uint256 deployerKey) public {
        vm.startBroadcast(deployerKey);
        DynamicNFT(nftContractAddress).flipMood(TOKEN_ID_TO_FLIP);
        vm.stopBroadcast();
    }

    function run() external {
        address mostRecentlyDeployed = DevOpsTools.get_most_recent_deployment("DynamicNFT", block.chainid);
        flipNftWithPriceUsingConfig(mostRecentlyDeployed);
    }
}
