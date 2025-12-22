// SPDX-License-Identifier: GPL-3.0
pragma solidity >=0.5.0 <0.9.0;

contract C {
    // x 的数据位置是 storage。
    // 这是唯一可以省略数据位置的地方。
    uint[] x;

    // memoryArray 的数据位置是 memory。
    function f(uint[] memory memoryArray) public {
        x = memoryArray; // 将整个数组复制到 storage，有效
        uint[] storage y = x; // 分配一个指针，y 的数据位置是 storage，有效
        y[7]; // 返回第 8 个元素
        y.pop(); // 通过 y 修改 x
        delete x; // 清空数组，也修改 y，
        // 以下操作无效；它需要在 storage 中创建新的未命名的临时数组，但 storage 是“静态”分配的：
        // TypeError: Type uint256[] memory is not implicitly convertible to expected type uint256[] storage pointer.
        // y = memoryArray;
        // 同样，“delete y”也是无效的，因为对引用存储对象的本地变量的赋值只能从现有的存储对象进行。
        // 它会“重置”指针，但没有合理的位置可以指向。
        // 有关更多详细信息，请参见“delete”运算符的文档。
        // delete y;
        g(x); // 调用 g，传递对 x 的引用
        h(x); // 调用 h，并在内存中创建一个独立的临时拷贝
    }

    function g(uint[] storage) internal pure {}
    function h(uint[] memory) public pure {}
}

contract C1 {
    uint[] x;

    function f(uint[] memory ma) public {
        x = ma;
        uint[] storage y  = x;
        delete x;

        g(x);
        h(x);
    }

    function g(uint[] storage) internal pure {

    }

    function h(uint[] memory) public pure {
        
    }
}


// 以太坊的storage（存储）是静态分配的：合约的storage布局在编译时就已确定，
// 每个状态变量的storage位置（存储槽）是固定的，无法在运行时动态创建新的 “未命名”storage数组

// 是storage引用变量，而非独立的storage状态变量