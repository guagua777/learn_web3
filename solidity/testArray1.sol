// SPDX-License-Identifier: GPL-3.0
pragma solidity >=0.8.0 <0.9.0;

// 这将发出一个警告
contract C {
    bytes x = "012345678901234567890123456789";



// simultaneously 同时
// transition 过渡
// invalidates 使无效
// Warning: This assignment involves multiple accesses to a bytes array in storage 
// while simultaneously enlarging it. When a bytes array is enlarged, 
// it may transition from short storage layout to long storage layout, 
// which invalidates all references to its elements. 
// It is safer to only enlarge byte arrays in a single operation, one element at a time.
    function test() external returns(uint) {
        (x.push(), x.push()) = (0x01, 0x02);
        return x.length;
    }
}