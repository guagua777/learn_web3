// SPDX-License-Identifier: GPL-3.0
pragma solidity >=0.4.16 <0.9.0;

contract C {
    function f() public pure {
        // []为数组字面量
        // 使用uint()进行强转
        g([uint(1), 2, 3]);
    }
    function g(uint[3] memory) public pure {
        // ...
    }



    function f1() public pure returns (uint24[2][4] memory) {
        uint24[2][4] memory x = [
            [uint24(0x1), 1], 
            [0xffffff, 2], 
            [uint24(0xff), 3], 
            [uint24(0xffff), 4]
        ];
        // 以下代码无效，因为某些内部数组的类型不正确。
        // uint[2][4] memory x = [[0x1, 1], [0xffffff, 2], [0xff, 3], [0xffff, 4]];
        return x;
    }

}