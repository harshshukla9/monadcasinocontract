// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import {Script, console} from "forge-std/Script.sol";
import {CasinoVault} from "../src/CasinoVault.sol";

contract CounterScript is Script {
    CasinoVault public casinoVault;

    function setUp() public {}

    function run() public {
        vm.startBroadcast();

        casinoVault = new CasinoVault();

        vm.stopBroadcast();
    }
}
