// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {Script} from "forge-std/Script.sol";
import {ERC1967Proxy} from "@openzeppelin/contracts/proxy/ERC1967/ERC1967Proxy.sol";
import {UpgradeableERC20Token, UpgradeableERC20TokenV2} from "../../src/tokens/UpgradeableERC20Token.sol";

contract DeployUpgradeableERC20Token is Script {
    function run() external {
        uint256 initialSupply = vm.envUint("INITIAL_SUPPLY");
        vm.startBroadcast();
        UpgradeableERC20Token implementationV1 = new UpgradeableERC20Token();
        new ERC1967Proxy(address(implementationV1), abi.encodeCall(UpgradeableERC20Token.initialize, (initialSupply)));
        new UpgradeableERC20TokenV2();
        vm.stopBroadcast();
    }
}
