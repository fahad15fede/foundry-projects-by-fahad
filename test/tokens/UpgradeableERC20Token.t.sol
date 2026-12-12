// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {Test} from "forge-std/Test.sol";
import {ERC1967Proxy} from "@openzeppelin/contracts/proxy/ERC1967/ERC1967Proxy.sol";
import {UpgradeableERC20Token, UpgradeableERC20TokenV2} from "../../src/tokens/UpgradeableERC20Token.sol";

contract UpgradeableERC20TokenTest is Test {
    UpgradeableERC20Token private token;
    address private owner;

    function setUp() external {
        owner = address(this);
        UpgradeableERC20Token implementation = new UpgradeableERC20Token();
        ERC1967Proxy proxy =
            new ERC1967Proxy(address(implementation), abi.encodeCall(UpgradeableERC20Token.initialize, (100 ether)));
        token = UpgradeableERC20Token(address(proxy));
    }

    function testUpgradePreservesBalanceAndAddsMintLimit() external {
        UpgradeableERC20TokenV2 implementationV2 = new UpgradeableERC20TokenV2();
        token.upgradeToAndCall(
            address(implementationV2), abi.encodeCall(UpgradeableERC20TokenV2.initializeV2, (1_000 ether))
        );

        UpgradeableERC20TokenV2 upgradedToken = UpgradeableERC20TokenV2(address(token));
        assertEq(upgradedToken.balanceOf(owner), 100 ether);
        upgradedToken.mint(owner, 100 ether);
        assertEq(upgradedToken.balanceOf(owner), 200 ether);
        assertEq(upgradedToken.version(), 2);
    }

    function testV2MintLimitReverts() external {
        UpgradeableERC20TokenV2 implementationV2 = new UpgradeableERC20TokenV2();
        token.upgradeToAndCall(
            address(implementationV2), abi.encodeCall(UpgradeableERC20TokenV2.initializeV2, (100 ether))
        );
        UpgradeableERC20TokenV2 upgradedToken = UpgradeableERC20TokenV2(address(token));
        vm.expectRevert("Mint limit exceeded");
        upgradedToken.mint(owner, 1 ether);
    }
}
