// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import "forge-std/Test.sol";
import "../src/CasinoVault.sol";

contract CasinoVaultTest is Test {
    //  CasinoVault public casinoVault;

    // address owner;
    // address user1;
    // address user2;

    // // Fix: Allow this contract to receive ETH
    // receive() external payable {}

    // function setUp() public {
    //     owner = address(this);
    //     user1 = vm.addr(1);
    //     user2 = vm.addr(2);

    //     casinoVault = new CasinoVault();
    // }

    // function testInitialOwner() public {
    //     assertEq(casinoVault.owner(), owner);
    // }

    // function testDepositIncreasesUserBalance() public {
    //     vm.deal(user1, 5 ether);
    //     vm.prank(user1);
    //     casinoVault.deposit{value: 2 ether}();

    //     uint256 deposit = casinoVault.userDeposits(user1);
    //     assertEq(deposit, 2 ether);
    // }

    // function testGetMyDeposit() public {
    //     vm.deal(user2, 10 ether);
    //     vm.prank(user2);
    //     casinoVault.deposit{value: 3 ether}();

    //     vm.prank(user2);
    //     uint256 myDeposit = casinoVault.getMyDeposit();
    //     assertEq(myDeposit, 3 ether);
    // }

    // function testRejectZeroDeposit() public {
    //     vm.deal(user1, 1 ether);
    //     vm.prank(user1);
    //     vm.expectRevert("Must send ETH to deposit");
    //     casinoVault.deposit{value: 0 ether}();
    // }

    // function testOnlyOwnerCanViewBalance() public {
    //     vm.deal(address(this), 5 ether);
    //     casinoVault.deposit{value: 1 ether}();

    //     uint256 contractBal = casinoVault.getBalance();
    //     assertEq(contractBal, 1 ether);

    //     vm.expectRevert("Only owner can view contract balance");
    //     vm.prank(user1);
    //     casinoVault.getBalance();
    // }

    // function testOwnerWithdrawSuccess() public {
    //     vm.deal(user1, 10 ether);
    //     vm.prank(user1);
    //     casinoVault.deposit{value: 5 ether}();

    //     uint256 initialOwnerBalance = address(owner).balance;
    //     casinoVault.ownerWithdraw(3 ether);

    //     uint256 newOwnerBalance = address(owner).balance;
    //     assertEq(newOwnerBalance, initialOwnerBalance + 3 ether);
    //     assertEq(address(casinoVault).balance, 2 ether);
    // }

    // function testOwnerWithdrawFailIfNotEnoughBalance() public {
    //     vm.deal(user1, 2 ether);
    //     vm.prank(user1);
    //     casinoVault.deposit{value: 2 ether}();

    //     vm.expectRevert("Insufficient contract balance");
    //     casinoVault.ownerWithdraw(5 ether);
    // }

    // function testOnlyOwnerCanWithdraw() public {
    //     vm.deal(user1, 2 ether);
    //     vm.prank(user1);
    //     casinoVault.deposit{value: 2 ether}();

    //     vm.prank(user1);
    //     vm.expectRevert("Only owner can withdraw");
    //     casinoVault.ownerWithdraw(1 ether);
    // }
}
