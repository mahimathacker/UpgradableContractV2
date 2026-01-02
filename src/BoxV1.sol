//SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;
import {UUPSUpgradeable} from "openzeppelin/contracts-upgradeable/proxy/utils/UUPSUpgradeable.sol";
import {Initializable} from "openzeppelin/contracts-upgradeable/proxy/utils/Initializable.sol";
import {OwnableUpgradeable} from "openzeppelin/contracts-upgradeable/access/OwnableUpgradeable.sol";
contract BoxV1 is Initializable, UUPSUpgradeable, OwnableUpgradeable {

    /*
    Storage is stored in the proxy and NOT IN the implementation contract 

    So proxy(borrowing function) -> from implementation contract 
    So proxy don't use constructor  and just call initialize function 
    */

    uint256 internal number;

    constructor() {
        _disableInitializers();
    }
    function initialize() external initializer {
        __Ownable_init(msg.sender);
    }

    function getNumber() external view returns (uint256) {
        return number;
    }

    function version() external pure returns (uint256) {
        return 1;
    }

    
    function _authorizeUpgrade(address newImplementation) internal override{}

    //The __gap arrays, previously used to reserve storage slots for future variables and prevent layout shifts during upgrades, were replaced by the ERC-7201 Namespaced Storage Layout

}