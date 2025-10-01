//SPDX-License-Identifier: MIT

pragma solidity ^0.8.1;

import {UUPSUpgradeable} from "@openzeppelin/contracts-upgradeable/proxy/utils/UUPSUpgradeable.sol";
import {Initializable} from "@openzeppelin/contracts-upgradeable/proxy/utils/Initializable.sol";
import {OwnableUpgradeable} from "@openzeppelin/contracts-upgradeable/access/OwnableUpgradeable.sol";

contract BoxV2 is Initializable, OwnableUpgradeable, UUPSUpgradeable {
    uint256 internal value;

    /// @custom:oz-upgrades-unsafe-allow constructor
    constructor() {
        _disableInitializers();
    }
    
    function Initialize(address initialOwner, address newImplementation) public initializer{
        __Ownable_init(initialOwner);
        // __UUPSUpgradeable_init(); // Pass empty bytes calldata
        // __UUPSUpgradeable_init_unchained();
        // _upgradeToAndCallUUPS(newImplementation, bytes[0]);
    }

    function setValue(uint256 newValue) public{
        value = newValue;
    }

    function getValue() public view returns (uint256) {
        return value;
    }

    function version() public pure returns(uint256){
        return 2;
    }

    function _authorizeUpgrade(address newImplementation) internal override onlyOwner {}
}