//SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "forge-std/Script.sol";
import "../src/MattytestToken.sol";

contract DeployMattytestToken is Script {
    function run() external {
        vm.startBroadcast();
        new MattytestToken(
            "Mattytest Token",
            "MTT",
            10_000_000
        );
        vm.stopBroadcast();
    }
}