// SPDX-License-Identifier: SEE LICENSE IN LICENSE
pragma solidity ^0.8.18;

import {Script} from "forge-std/Script.sol";
import {DynamicNFT} from "../src/DynamicNFT.sol";
import {HelperConfig} from "./HelperConfig.s.sol";
import {Base64} from "@openzeppelin/contracts/utils/Base64.sol";

contract DeployDynamicNft is Script {
    uint256 internal deployerKey;
    address internal priceFeed;

    function run() external returns (DynamicNFT, HelperConfig) {
        // requires ffi = true
        string memory happySvg = vm.readFile("./img/happySVG.svg");
        string memory sadSvg = vm.readFile("./img/sadSVG.svg");

        HelperConfig config = new HelperConfig();
        (deployerKey, priceFeed) = config.activeNetworkConfig();

        vm.startBroadcast();
        DynamicNFT dynamicNft = new DynamicNFT(priceFeed, svgToImageURI(happySvg), svgToImageURI(sadSvg));
        vm.stopBroadcast();
        return (dynamicNft, config);
    }

    /// @notice Generates an Image URI from .svg image files
    /// @dev Save this file into an image folder inside this project
    /// @param svg SVG image file
    function svgToImageURI(string memory svg) public pure returns (string memory) {
        string memory baseURL = "data:image/svg+xml;base64,";
        string memory svgBase64Encoded = Base64.encode(bytes(string(abi.encodePacked(svg))));
        return string(abi.encodePacked(baseURL, svgBase64Encoded));
    }
}
