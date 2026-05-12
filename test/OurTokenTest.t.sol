// SPDX-License-Identifier: MIT

pragma solidity ^0.8.18;

import { Test, console } from "forge-std/Test.sol";
import { OurToken } from "../src/OurToken.sol";
import { DeployOurToken } from "../script/DeployOurToken.s.sol";

contract OurTokenTest is Test {
    OurToken ourToken;
    DeployOurToken deployerOurToken;

    address bob = makeAddr("bob");
    address alice = makeAddr("alice");

    uint256 constant AMOUNT = 10 ether;

    function setUp() external {
        deployerOurToken = new DeployOurToken();
        ourToken = deployerOurToken.run();

        vm.prank(msg.sender);
        ourToken.transfer(bob, AMOUNT);
    }

    function testBobsBalance() public {
        assertEq(AMOUNT, ourToken.balanceOf(bob));
    }

    function testAllowances() public {
        uint256 initialAllowance = 2 ether;
        vm.prank(bob);
        ourToken.approve(alice, initialAllowance);

        uint256 transferAmount = 1 ether;

        vm.prank(alice);
        ourToken.transferFrom(bob, alice, transferAmount );

        assertEq(transferAmount, ourToken.balanceOf(alice));
        assertEq(ourToken.balanceOf(bob), AMOUNT - transferAmount );
    }

}
