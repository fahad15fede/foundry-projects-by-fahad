// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {Script} from "forge-std/Script.sol";
import {ERC721NFT} from "../../src/tokens/ERC721NFT.sol";

contract DeployERC721NFT is Script {
    function run() external {
        string memory baseURI = vm.envString("NFT_BASE_URI");
        vm.startBroadcast();
        new ERC721NFT(baseURI);
        vm.stopBroadcast();
    }
}
