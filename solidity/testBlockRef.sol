// SPDX-License-Identifier: GPL-3.0
pragma solidity >=0.8.0 <0.9.0;

contract C {
    uint[][] s;

    function f() public {
        // 存储对 s 的最后一个数组元素的指针。
        uint[] storage ptr = s[s.length - 1];
        // 移除 s 的最后一个数组元素。
        s.pop();
        // 写入不再在数组中的数组元素。
        ptr.push(0x42);
        // 现在向 ``s`` 添加新元素不会添加空数组，
        // 而是会导致长度为 1 的数组，其元素为 ``0x42``。
        s.push();
        assert(s[s.length - 1][0] == 0x42);
    }
}