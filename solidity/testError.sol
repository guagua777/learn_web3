// SPDX-License-Identifier: GPL-3.0
pragma solidity ^0.8.4;


/// 转账资金不足。请求的 `requested`，
/// 但只有 `available` 可用。
error NotEnoughFunds(uint requested, uint available);

// error NotEnoughFunds(uint requested, uint available);

contract Token {
    
    mapping(address => uint) balances;

     enum State { Created, Locked, Inactive } // 枚举


    function transfer(address to, uint amount) public {
        uint balance = balances[msg.sender];
        if (balance < amount)
            revert NotEnoughFunds(amount, balance);
        balances[msg.sender] -= amount;
        balances[to] += amount;
        // ...
    }

    // function transfer(address to, uint amount) public {

    //     uint balance = balances[msg.sender];
    //     if (balance < amount) {
    //         revert NotEnoughFunds(amount, balance);
    //     }

    //     // 这两个语句哪一个更省gas费用？
    //     balances[msg.sender] = balances[msg.sender] - amount;
    //     balances[msg.sender] -= amount;

    //     balances[to] += amount;


    // }

}


contract Test {
    mapping(address => uint256) public balances;
    
    function test1(uint256 amount) public {
        balances[msg.sender] = balances[msg.sender] - amount;
    }
    
    function test2(uint256 amount) public {
        balances[msg.sender] -= amount;
    }


    //真正的 gas 优化点：
    function test3(uint256 amount) public {
        // 将多次存储访问缓存到局部变量
        uint256 senderBalance = balances[msg.sender];
        senderBalance -= amount;
        balances[msg.sender] = senderBalance;
    }
}