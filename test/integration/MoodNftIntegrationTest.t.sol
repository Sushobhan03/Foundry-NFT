//SPDX-License-Identifier: MIT

pragma solidity ^0.8.18;

import {Test, console} from "forge-std/Test.sol";
import {MoodNft} from "../../src/MoodNft.sol";
import {DeployMoodNft} from "../../script/DeployMoodNft.s.sol";

contract MoodNftInteragtionTest is Test {
    MoodNft moodNft;
    DeployMoodNft deployer;

    string public constant SAD_SVG_URI =
        "data:application/json;base64,eyJuYW1lIjogIk1vb2ROZnQiLCAiZGVzY3JpcHRpb24iOiAiQW4gTkZUIHRoYXQgcmVmbGVjdHMgdGhlIG93bmVycyBtb29kLiIsICJhdHRyaWJ1dGVzIjogW3sidHJhaXRfdHlwZSI6Im1vb2RpbmVzcyIsICJ2YWx1ZSI6IDEwMH1dLCAiaW1hZ2UiOiAiZGF0YTppbWFnZS9zdmcreG1sO2Jhc2U2NCxQSE4yWnlCM2FXUjBhRDBpTVRBeU5IQjRJaUJvWldsbmFIUTlJakV3TWpSd2VDSWdkbWxsZDBKdmVEMGlNQ0F3SURFd01qUWdNVEF5TkNJZ2VHMXNibk05SW1oMGRIQTZMeTkzZDNjdWR6TXViM0puTHpJd01EQXZjM1puSWo0S0lDQThjR0YwYUNCbWFXeHNQU0ppYkdGamF5SWdaRDBpVFRVeE1pQTJORU15TmpRdU5pQTJOQ0EyTkNBeU5qUXVOaUEyTkNBMU1USnpNakF3TGpZZ05EUTRJRFEwT0NBME5EZ2dORFE0TFRJd01DNDJJRFEwT0MwME5EaFROelU1TGpRZ05qUWdOVEV5SURZMGVtMHdJRGd5TUdNdE1qQTFMalFnTUMwek56SXRNVFkyTGpZdE16Y3lMVE0zTW5NeE5qWXVOaTB6TnpJZ016Y3lMVE0zTWlBek56SWdNVFkyTGpZZ016Y3lJRE0zTWkweE5qWXVOaUF6TnpJdE16Y3lJRE0zTW5vaUx6NEtJQ0E4Y0dGMGFDQm1hV3hzUFNKNVpXeHNiM2NpSUdROUlrMDFNVElnTVRRd1l5MHlNRFV1TkNBd0xUTTNNaUF4TmpZdU5pMHpOeklnTXpjeWN6RTJOaTQySURNM01pQXpOeklnTXpjeUlETTNNaTB4TmpZdU5pQXpOekl0TXpjeUxURTJOaTQyTFRNM01pMHpOekl0TXpjeWVrMHlPRGdnTkRJeFlUUTRMakF4SURRNExqQXhJREFnTUNBeElEazJJREFnTkRndU1ERWdORGd1TURFZ01DQXdJREV0T1RZZ01IcHRNemMySURJM01tZ3RORGd1TVdNdE5DNHlJREF0Tnk0NExUTXVNaTA0TGpFdE55NDBRell3TkNBMk16WXVNU0ExTmpJdU5TQTFPVGNnTlRFeUlEVTVOM010T1RJdU1TQXpPUzR4TFRrMUxqZ2dPRGd1Tm1NdExqTWdOQzR5TFRNdU9TQTNMalF0T0M0eElEY3VORWd6TmpCaE9DQTRJREFnTUNBeExUZ3RPQzQwWXpRdU5DMDROQzR6SURjMExqVXRNVFV4TGpZZ01UWXdMVEUxTVM0MmN6RTFOUzQySURZM0xqTWdNVFl3SURFMU1TNDJZVGdnT0NBd0lEQWdNUzA0SURndU5IcHRNalF0TWpJMFlUUTRMakF4SURRNExqQXhJREFnTUNBeElEQXRPVFlnTkRndU1ERWdORGd1TURFZ01DQXdJREVnTUNBNU5ub2lMejRLSUNBOGNHRjBhQ0JtYVd4c1BTSmliR0ZqYXlJZ1pEMGlUVEk0T0NBME1qRmhORGdnTkRnZ01DQXhJREFnT1RZZ01DQTBPQ0EwT0NBd0lERWdNQzA1TmlBd2VtMHlNalFnTVRFeVl5MDROUzQxSURBdE1UVTFMallnTmpjdU15MHhOakFnTVRVeExqWmhPQ0E0SURBZ01DQXdJRGdnT0M0MGFEUTRMakZqTkM0eUlEQWdOeTQ0TFRNdU1pQTRMakV0Tnk0MElETXVOeTAwT1M0MUlEUTFMak10T0RndU5pQTVOUzQ0TFRnNExqWnpPVElnTXprdU1TQTVOUzQ0SURnNExqWmpMak1nTkM0eUlETXVPU0EzTGpRZ09DNHhJRGN1TkVnMk5qUmhPQ0E0SURBZ01DQXdJRGd0T0M0MFF6WTJOeTQySURZd01DNHpJRFU1Tnk0MUlEVXpNeUExTVRJZ05UTXplbTB4TWpndE1URXlZVFE0SURRNElEQWdNU0F3SURrMklEQWdORGdnTkRnZ01DQXhJREF0T1RZZ01Ib2lMejRLUEM5emRtYysifQ==";

    string public HAPPY_SVG_URI =
        "data:application/json;base64,eyJuYW1lIjogIk1vb2ROZnQiLCAiZGVzY3JpcHRpb24iOiAiQW4gTkZUIHRoYXQgcmVmbGVjdHMgdGhlIG93bmVycyBtb29kLiIsICJhdHRyaWJ1dGVzIjogW3sidHJhaXRfdHlwZSI6Im1vb2RpbmVzcyIsICJ2YWx1ZSI6IDEwMH1dLCAiaW1hZ2UiOiAiZGF0YTppbWFnZS9zdmcreG1sO2Jhc2U2NCxQSE4yWnlCMmFXVjNRbTk0UFNJd0lEQWdNakF3SURJd01DSWdkMmxrZEdnOUlqUXdNQ0lnSUdobGFXZG9kRDBpTkRBd0lpQjRiV3h1Y3owaWFIUjBjRG92TDNkM2R5NTNNeTV2Y21jdk1qQXdNQzl6ZG1jaVBnb2dJRHhqYVhKamJHVWdZM2c5SWpFd01DSWdZM2s5SWpFd01DSWdabWxzYkQwaWVXVnNiRzkzSWlCeVBTSTNPQ0lnYzNSeWIydGxQU0ppYkdGamF5SWdjM1J5YjJ0bExYZHBaSFJvUFNJeklpOCtDaUFnUEdjZ1kyeGhjM005SW1WNVpYTWlQZ29nSUNBZ1BHTnBjbU5zWlNCamVEMGlOekFpSUdONVBTSTRNaUlnY2owaU1USWlMejRLSUNBZ0lEeGphWEpqYkdVZ1kzZzlJakV5TnlJZ1kzazlJamd5SWlCeVBTSXhNaUl2UGdvZ0lEd3ZaejRLSUNBOGNHRjBhQ0JrUFNKdE1UTTJMamd4SURFeE5pNDFNMk11TmprZ01qWXVNVGN0TmpRdU1URWdOREl0T0RFdU5USXRMamN6SWlCemRIbHNaVDBpWm1sc2JEcHViMjVsT3lCemRISnZhMlU2SUdKc1lXTnJPeUJ6ZEhKdmEyVXRkMmxrZEdnNklETTdJaTgrQ2p3dmMzWm5QZz09In0=";

    address USER = makeAddr("user");

    function setUp() public {
        deployer = new DeployMoodNft();
        moodNft = deployer.run();
        vm.deal(USER, 10 ether);
    }

    modifier createNft() {
        vm.prank(USER);
        moodNft.mintNft{value: 0.01 ether}();
        _;
    }

    function testViewNftTokenUriInteragtion() public createNft {
        console.log(moodNft.tokenURI(0));
    }

    function testFlipMoodToSad() public createNft {
        vm.prank(USER);
        moodNft.flipMood(0);
        string memory currentMood = moodNft.getCurrentMoodImageUri(0);

        assertEq(keccak256(abi.encodePacked(currentMood)), keccak256(abi.encodePacked(moodNft.getSadImageSvgUri())));

        assertEq(keccak256(abi.encodePacked(SAD_SVG_URI)), keccak256(abi.encodePacked(moodNft.tokenURI(0))));
    }

    function testFlipMoodToHappy() public createNft {
        vm.startPrank(USER);
        moodNft.flipMood(0);
        moodNft.flipMood(0);
        vm.stopPrank();

        string memory currentMood = moodNft.getCurrentMoodImageUri(0);

        assertEq(keccak256(abi.encodePacked(currentMood)), keccak256(abi.encodePacked(moodNft.getHappyImageSvgUri())));

        assertEq(keccak256(abi.encodePacked(HAPPY_SVG_URI)), keccak256(abi.encodePacked(moodNft.tokenURI(0))));
    }

    function testGetCurrentTokenUri() public createNft {
        vm.prank(USER);
        moodNft.flipMood(0);
        console.log(moodNft.tokenURI(0));
    }
}
