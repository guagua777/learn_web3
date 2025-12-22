// SPDX-License-Identifier: GPL-3.0
pragma solidity >=0.8.0 <0.9.0;

contract C {
    uint[] s;
    uint[] t;
    constructor() {
        // 向存储数组推送一些初始值。
        s.push(0x07);
        t.push(0x03);
    }

    function g() internal returns (uint[] storage) {
        s.pop();
        return t;
    }

// TypeError: Data location must be "memory" or "calldata" for return parameter in function, 
// but "storage" was given.

// Solidity 禁止函数返回storage类型的核心原因是 **storage的特性与函数返回值的设计目标冲突 **，具体体现在两点：

// 简单来说：函数返回值的设计目的是传递 “数据内容”，而storage是 “数据的存储位置引用”，两者的语义完全不匹配。
    // function f() public returns (uint[] storage) {

    function f() public returns (uint[] memory) {
        // 以下将首先评估 ``s.push()`` 为对索引 1 处的新元素的引用。
        // 之后，对 ``g`` 的调用弹出这个新元素，导致最左边的元组元素变为悬空引用。
        // 赋值仍然发生，并将写入 ``s`` 的数据区域之外。
        (s.push(), g()[0]) = (0x42, 0x17);
        // 随后的对 ``s`` 的推送将揭示前一个句写入的值，
        // 语即在此函数结束时 ``s`` 的最后一个元素将具有值 ``0x42``。
        s.push();
        return s;
    }
}