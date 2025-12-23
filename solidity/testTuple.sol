// SPDX-License-Identifier: GPL-3.0
pragma solidity >=0.5.0 <0.9.0;

contract C {
    uint index;

    function f() public pure returns (uint, bool, uint) {
        return (7, true, 2);
    }

    


    function g() public {
        // 声明类型的变量并从返回的元组中赋值，
        // 并不需要指定所有元素（但数量必须匹配）。
        (uint x, , uint y) = f();
        // 交换值的常见技巧 -- 不适用于非值存储类型。
        (x, y) = (y, x);
        // 组件可以被省略（变量声明也一样）。
        (index, , ) = f(); // 将 index 设置为 7
    }
}