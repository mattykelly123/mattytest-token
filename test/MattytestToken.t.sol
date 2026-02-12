//SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "forge-std/Test.sol";
import "../src/MattytestToken.sol";

contract MattytestTokenTest is Test {
    MattytestToken token;
    address owner = address(this);
    address efe = address(0x1);
    address ugochukwu = address(0x2);

    uint256 constant INITIAL_SUPPLY = 1_000_000;

    function setUp() public{
        token = new MattytestToken(
            "MattytestToken",
            "MTT",
            INITIAL_SUPPLY
        );
    }
    /* DEPLOYMENT */
    function testInitialSupplyMintedToOwner() public {
        uint256 expectedSupply = INITIAL_SUPPLY * 10 ** token.decimals();
        assertEq(token.totalSupply(), expectedSupply);
        assertEq(token.balanceOf(owner), expectedSupply);
    }
    /* TRANSFERS */
    function testTransferBetweenWallets() public {
        uint256 amount = 1_000 * 10 ** token.decimals();
        token.transfer(efe, amount);

        assertEq(token.balanceOf(efe), amount);
        assertEq(
            token.balanceOf(owner),
            token.totalSupply() - amount
        );
    }
    /* MINTING */
    function testOwnerCanMint() public {
        uint256 amount = 500 * 10 ** token.decimals();
        token.mint(ugochukwu, amount);
        assertEq(token.balanceOf(ugochukwu), amount);
    }
    function testNonOwnerCannotMint() public {
        vm.prank(efe);
        vm.expectRevert();
        token.mint(efe, 100);

    }
    /* PAUSING */

    function testPauseBlocksTransfers() public {
        token.pause();
        vm.expectRevert();
        token.transfer(efe, 100);
    }
    function testUnpauseAllowsTransfers() public {
        token.pause();
        token.unpause();
        token.transfer(efe, 100);
        assertEq(token.balanceOf(efe), 100);
    }

    /* BURNING */

    function testBurnReducesTotalSupply() public {
        uint256 burnAmount = 1_000 * 10 ** token.decimals();
        uint256 supplyBefore = token.totalSupply();

        token.burn(burnAmount);
        assertEq(
            token.totalSupply(),
            supplyBefore - burnAmount
        );
    }
}