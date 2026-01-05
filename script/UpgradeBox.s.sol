//SPDX-License-Identifier: MIT 

pragma solidity ^0.8.30;

import { Script } from "forge-std/Script.sol";
import {DevOpsTools} from "lib/foundry-devops/src/DevOpsTools.sol";
import {BoxV2} from "../src/BoxV2.sol";
import {BoxV1} from "../src/BoxV1.sol";

contract UpgradeBox is Script {
    function run() external returns(address) {
        address mostRecentDeployment = DevOpsTools.get_most_recent_deployment("ERC1967Proxy", block.chainid);
        vm.startBroadcast();
        BoxV2 box = new BoxV2();
        address proxyAddress = upgradeBox(mostRecentDeployment, address(box));
        return proxyAddress;
    }

    function upgradeBox(address proxyAddress, address newBox) public returns(address) {
        vm.startBroadcast();
        BoxV1 proxy = BoxV1(proxyAddress);
        proxy.upgradeToAndCall(address(newBox), ""); // it is pointing to the new implementation contract
        vm.stopBroadcast();
        return address(proxy);
    }

}