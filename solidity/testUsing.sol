// SPDX-License-Identifier: GPL-3.0
pragma solidity ^0.8.13;

// 类型Data
struct Data { mapping(uint => bool) flags; }


// 现在我们将函数附加到类型上。
// 附加的函数可以在模块的其余部分使用。
// 如果你导入模块，你必须在那里重复使用指令，例如
//   import "flags.sol" as Flags;
//   using {Flags.insert, Flags.remove, Flags.contains}
//     for Flags.Data;
using {insert, remove, contains} for Data;

// using {insert, remove, contains} for Data;





function insert(Data storage self, uint value)
    returns (bool)
{
    if (self.flags[value])
        return false; // 已经存在
    self.flags[value] = true;
    return true;
}

function remove(Data storage self, uint value)
    returns (bool)
{
    if (!self.flags[value])
        return false; // 不存在
    self.flags[value] = false;
    return true;
}

function contains(Data storage self, uint value)
    view
    returns (bool)
{
    return self.flags[value];
}


contract C {
    Data knownValues;

    function register(uint value) public {
        // 在这里，所有类型为 Data 的变量都有相应的成员函数。
        // 以下函数调用与 `Set.insert(knownValues, value)` 相同
        require(knownValues.insert(value));
    }
}