// SPDX-License-Identifier: MIT

pragma solidity ^0.8.18;

import {Test} from "forge-std/Test.sol";
import {MintBasicNft} from "../../script/Interactions.s.sol";
import {BasicNft} from "../../src/BasicNft.sol";
import {DeployBasicNft} from "../../script/DeployBasicNft.s.sol";
import {HelperConfig} from "../../script/HelperConfig.s.sol";

contract BasicNftInteractionsTest is Test {
    MintBasicNft mintBasicNft;
    DeployBasicNft deployer;
    BasicNft basicNft;
    HelperConfig config;
    uint256 deployerKey;

    function setUp() public {
        mintBasicNft = new MintBasicNft();
        deployer = new DeployBasicNft();
        basicNft = deployer.run();
        config = new HelperConfig();
        (deployerKey,) = config.activeNetworkConfig();
    }

    function testMintBasicNftThroughScript() public {
        mintBasicNft.mintNftOnContract(address(basicNft), deployerKey);

        address owner = basicNft.ownerOf(0);
        string memory uri = basicNft.tokenURI(0);

        assertEq(owner, vm.addr(deployerKey));
        assertEq(uri, mintBasicNft.PUG());
    }
}
