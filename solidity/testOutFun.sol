// SPDX-License-Identifier: GPL-3.0
pragma solidity >=0.7.1 <0.9.0;

function sum(uint[] memory arr) pure returns (uint s) {
    for (uint i = 0; i < arr.length; i++)
        s += arr[i];
}


function sum1(uint[] memory arr) pure returns (uint s) {
    for (uint i = 0; i < arr.length; i++) {
        s += arr[i];
    }
}



contract ArrayExample {
    bool found;
    function f(uint[] memory arr) public {
        // 这在内部调用自由函数。
        // 编译器会将其代码添加到合约中。
        uint s = sum(arr);
        require(s >= 10);
        found = true;
    }
}

contract ArrayEx {
    bool found;

    function f(uint[] memory arr) public {
        uint s = sum(arr);
        require(s >= 10);
        found = true;
    }
}

