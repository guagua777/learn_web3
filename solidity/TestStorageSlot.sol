// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

library StorageSlot {
    struct AddressSlot {
        address value;
    }
    
    struct BooleanSlot {
        bool value;
    }
    
    struct Bytes32Slot {
        bytes32 value;
    }
    
    struct Uint256Slot {
        uint256 value;
    }
    
    function getAddressSlot(bytes32 slot) internal pure returns (AddressSlot storage r) {
        assembly {
            r.slot := slot
        }
    }
    
    function getBooleanSlot(bytes32 slot) internal pure returns (BooleanSlot storage r) {
        assembly {
            r.slot := slot
        }
    }
    
    function getBytes32Slot(bytes32 slot) internal pure returns (Bytes32Slot storage r) {
        assembly {
            r.slot := slot
        }
    }
    
    function getUint256Slot(bytes32 slot) internal pure returns (Uint256Slot storage r) {
        assembly {
            r.slot := slot
        }
    }
}

contract ERC1967Proxy {
    bytes32 internal constant _IMPLEMENTATION_SLOT = 
        0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc;
    
    bytes32 internal constant _ADMIN_SLOT = 
        0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103;



    // bytes32 internal constant _IMPLEMENT_SLOT = 0x46465464;

    
    constructor(address implementation, address admin) {
        // 一个是槽（相当于地址），一个是值（该地址的值）
        StorageSlot.getAddressSlot(_IMPLEMENTATION_SLOT).value = implementation;
        StorageSlot.getAddressSlot(_ADMIN_SLOT).value = admin;
    }
    
    // constructor(address impl, address admin) {
    //     // 将地址_IMPLEMENTATION_SLOT赋值为返回的struct AddressSlot
    //     // StorageSlot.getAddressSlot(_IMPLEMENTATION_SLOT)
    //     // 将该地址的值设置为impl
    //     StorageSlot.getAddressSlot(_IMPLEMENTATION_SLOT).value = implementation;
    //     StorageSlot.getAddressSlot(_ADMIN_SLOT).value = admin;
    // }


    function upgradeTo(address newImplementation) external {
        require(
            StorageSlot.getAddressSlot(_ADMIN_SLOT).value == msg.sender,
            "ERC1967: not admin"
        );
        StorageSlot.getAddressSlot(_IMPLEMENTATION_SLOT).value = newImplementation;
    }


    // function upgradeTo(address newImpl) external {
    //      require(StorageSlot.getAddressSlot(_ADMIN_SLOT).value == msg.sender, "ERC1967: not admin");
    //      StorageSlot.getAddressSlot(_IMPLEMENTATION_SLOT).value = newImplementation;
    // }

    
    fallback() external payable {
        _delegate(StorageSlot.getAddressSlot(_IMPLEMENTATION_SLOT).value);
    }

    // 该函数前面没有function关键字
    // fallback() external payable { 
    //     delegate(StorageSlot.getAddressSlot(_IMPLEMENTATION_SLOT).value);
    // }
    
    function _delegate(address implementation) internal {
        assembly {
            calldatacopy(0, 0, calldatasize())
            let result := delegatecall(gas(), implementation, 0, calldatasize(), 0, 0)
            returndatacopy(0, 0, returndatasize())
            switch result
            case 0 { revert(0, returndatasize()) }
            default { return(0, returndatasize()) }
        }
    }

    // function _delegate(address impl) internal {
    //     assembly {
    //         calldatacopy(0, 0, calldatasize())
    //         let result := delegatecall(gas(), implementation, 0, calldatasize(), 0, 0)
    //     }
    // }
    
}