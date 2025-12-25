// SPDX-License-Identifier: GPL-3.0
pragma solidity >=0.6.0 <0.9.0;


// 我们定义一个新的结构数据类型，将用于在调用合约中保存其数据。
struct Data {
    mapping(uint => bool) flags;
}

// 区分主体与参数：库函数的核心是操作某个数据结构（如Data结构体），self作为第一个参数，
// 明确了 “谁是被操作的主体”，后续参数（如value）则是操作的 “输入数据”，职责划分更清晰。


// 命名为self能直观体现 “函数是该数据结构的方法”，提升代码可读性；
// 简单来说，self就是库函数中 “被操作的对象”，就像你在调用list.append(1)时，list就是那个self，append是对list的方法操作。

library Set {
    // 注意，第一个参数是“存储引用”类型，因此仅其存储地址而不是其内容作为调用的一部分传递。
    // 这是库函数的一个特殊特性。如果函数可以被视为该对象的方法，通常将第一个参数称为 `self`。
    function insert(Data storage self, uint value)
        public
        returns (bool)
    {
        if (self.flags[value])
            return false; // 已经存在
        self.flags[value] = true;
        return true;
    }




    function remove(Data storage self, uint value)
        public
        returns (bool)
    {
        if (!self.flags[value])
            return false; // 不存在
        self.flags[value] = false;
        return true;
    }

    function contains(Data storage self, uint value)
        public
        view
        returns (bool)
    {
        return self.flags[value];
    }
}


// library Set1 {
//     function insert(Data storage self, uint value)
//         public
//         returns (bool)
//     {
//         if (self.flags[value])
//             return false; // 已经存在
//         self.flags[value] = true;
//         return true;
//     }


//     function insert(Data storage self, uint value) public returns (bool) {
//         if (self.flags[value]) {
//             return false;
//         }
//         self.flags[value] = true;
//         return true;
//     }

// }


contract C {
    Data knownValues;

    function register(uint value) public {
        // 可以在没有特定库实例的情况下调用库函数，因为“实例”将是当前合约。
        require(Set.insert(knownValues, value));
    }
    // 在这个合约中，如果需要，我们也可以直接访问 knownValues.flags。
}



contract C1 {
    Data kv;

    function register(uint value) public {
        require(Set.insert(kv, value));
        // 等价于???
        // require(kv.insert(value));
    }
}