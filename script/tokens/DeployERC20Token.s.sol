// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {Script} from "forge-std/Script.sol";
import {ERC20Token} from "../../src/tokens/ERC20Token.sol";

contract DeployERC20Token is Script {
    function run() external {
        uint256 initialSupply = vm.envUint("INITIAL_SUPPLY");
        vm.startBroadcast();
        new ERC20Token(initialSupply);
        vm.stopBroadcast();
    }
}
