// SPDX-License-Identifier: GPL-3.0
pragma solidity >=0.7.0 <0.9.0;
contract D {
    uint public x;
    constructor(uint a) payable {
        x = a;
    }
}


// contract D1 {
//     uint public x;

//     constructor(uint a) payable {
//         x = a;
//     }
// }



contract C {
    D d = new D(4); // 将作为 C 的构造函数的一部分执行

    function createD(uint arg) public {
        D newD = new D(arg);
        newD.x();
    }

    function createAndEndowD(uint arg, uint amount) public payable {
        // 在创建时发送以太币
        D newD = new D{value: amount}(arg);
        newD.x();
    }
}
