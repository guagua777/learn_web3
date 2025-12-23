// SPDX-License-Identifier: GPL-3.0
pragma solidity >=0.4.0 <0.9.0;

contract MappingExample {
    mapping(address => uint) public balances;

    address public addr;

    function update(uint newBalance) public {
        balances[msg.sender] = newBalance;
        addr = msg.sender;
    }
}

contract MappingUser {

    address public MEaddr;

    // 这个是重点
    //三、错误 3：合约实例m的生命周期（逻辑层面的潜在问题）
    // MappingExample m = new MappingExample();在f1函数内通过new部署了一个全新的MappingExample合约实例，该实例的生命周期仅存在于函数执行过程中吗？不，合约部署后会永久存在于区块链上，但函数执行结束后，m这个局部变量会被销毁，外部无法再访问这个新部署的MappingExample实例（除非保存其地址）。
    // 这并非语法错误，但会导致每次调用f1都会部署一个新的MappingExample合约，造成链上冗余和 Gas 浪费，属于逻辑设计缺陷。

    function f1() public returns  (uint balance, address addrM) {
        // 这个实例，并不在MappingExample部署的合约中，而在MappingUser的合约中
        // 比如从MappingExample部署的合约中，看不到addr的值
        MappingExample m = new MappingExample();
        // msg.sender为发起调用的账户的地址，而不是MappingUser合约的地址
        m.update(100);
        // 获取这个合约的余额
        balance = m.balances(address(this));
        addrM = m.addr();
        MEaddr = m.addr();

        // 在 Solidity 0.5.0 及以上版本，合约中声明的公共状态变量（public）会自动生成一个同名的读取函数（getter），无法直接通过.访问，必须通过函数调用的方式获取值。
        // 代码中addrM = m.addr;直接访问m.addr，在高版本 Solidity 中会抛出：
        // plaintext
        // TypeError: Member "addr" is not available in contract MappingExample outside of storage, did you mean to call "addr()"?.
        // 的错误。正确的方式是调用m.addr()（带括号的函数调用）。
        // TypeError: Type function () view external returns (address) 
        // is not implicitly convertible to expected type address.
        // addrM = m.addr;
    }


    // 可选优化：保存部署的MappingExample实例地址，避免重复部署
    MappingExample public savedM;
    function f2() public returns (uint balance, address addrM) {
        if (address(savedM) == address(0)) {
            savedM = new MappingExample(); // 仅首次调用时部署
        }
        savedM.update(100);
        balance = savedM.balances(address(this));
        addrM = savedM.addr();
    }

    
    // function f() public returns  (uint) {
    //     MappingExample m = new MappingExample();
    //     // msg.sender为发起调用的账户的地址，而不是MappingUser合约的地址
    //     m.update(100);
    //     // 获取这个合约的余额
    //     return m.balances(address(this));
    // }
}

// contract MU {

//     function f() public returns (uint) {
//         MappingExample m = new MappingExample();
//         m.update(100);

//         return m.balances(address(this));
//     }
// }