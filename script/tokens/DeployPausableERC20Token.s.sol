// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {Script} from "forge-std/Script.sol";
import {PausableERC20Token} from "../../src/tokens/PausableERC20Token.sol";

contract DeployPausableERC20Token is Script {
    function run() external {
        uint256 initialSupply = vm.envUint("INITIAL_SUPPLY");
        vm.startBroadcast();
        new PausableERC20Token(initialSupply);
        vm.stopBroadcast();
    }
}
