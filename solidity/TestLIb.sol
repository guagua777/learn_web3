//SPDX-License-Identifier: Unlicense
pragma solidity ^0.8.0;

// import "./StorageSlot.sol";

contract UsingStorageSlot {
    bytes32 public constant ADMIN_SLOT = keccak256("admin.slot");

    // bytes32 public constant ADMIN_SLOT = keccak256("x");
    
    // function setAdmin(address newAdmin) public {
    //     StorageSlot.getAddressSlot(ADMIN_SLOT).value = newAdmin;
    // }
    
    // function getAdmin() public view returns (address) {
    //     return StorageSlot.getAddressSlot(ADMIN_SLOT).value;
    // }
}