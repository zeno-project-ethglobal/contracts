// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import {Script} from "forge-std/Script.sol";
import {console} from "forge-std/Console.sol";
import {RelayerEntryPoint} from "../src/Relayer.sol";
import {ZenoPay} from "../src/ZenoPay.sol";

contract DeployCounter is Script {
    function run() external {
        // Load private key from environment
        uint256 deployerPrivateKey = vm.envUint("PRIVATE_KEY");

        vm.startBroadcast(deployerPrivateKey);

        RelayerEntryPoint relayer = new RelayerEntryPoint();
        console.log("relayer deployed at:", address(relayer));
        ZenoPay zenopay = new ZenoPay(address(relayer));
        console.log("zenopay deployed at:", address(zenopay));

        vm.stopBroadcast();
    }
}
