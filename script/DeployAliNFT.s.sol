// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {AliNFT} from "../src/AliNFT.sol";

interface Vm {
    function startBroadcast() external;
    function stopBroadcast() external;
}

contract DeployAliNFT {
    Vm constant vm = Vm(0x7109709ECfa91a80626fF3989D68f67F5b1DD12D);

    function run() external returns (AliNFT) {
        vm.startBroadcast();
        AliNFT nft = new AliNFT();
        vm.stopBroadcast();
        return nft;
    }
}