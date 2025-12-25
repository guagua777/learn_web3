// SPDX-License-Identifier: GPL-3.0
pragma solidity >=0.7.1 <0.9.0;

contract owned {
    constructor() { owner = payable(msg.sender); }
    address payable owner;

    // 该合约仅定义了一个修改器，但未使用它：它将在派生合约中使用。
    // 函数体插入在修改器定义中的特殊符号 `_;` 出现的位置。
    // 这意味着如果所有者调用此函数，则函数将被执行，否则将抛出异常。
    modifier onlyOwner {
        require(
            msg.sender == owner,
            "Only owner can call this function."
        );
        _;
    }
}

contract priced {
    // 修改器可以接收参数：
    modifier costs(uint price) {
        if (msg.value >= price) {
            _;
        }
    }
}

contract Register is priced, owned {
    mapping(address => bool) registeredAddresses;
    uint price;

    constructor(uint initialPrice) { price = initialPrice; }

    // 这里也必须提供 `payable` 关键字，否则该函数将自动拒绝所有发送给它的以太币。
    function register() public payable costs(price) {
        registeredAddresses[msg.sender] = true;
    }

    // 该合约从 `owned` 合约继承了 `onlyOwner` 修改器。
    // 因此，调用 `changePrice` 仅在存储的所有者进行调用时才会生效。
    function changePrice(uint price_) public onlyOwner {
        price = price_;
    }
}

contract Mutex {
    bool locked;
    modifier noReentrancy() {
        require(
            !locked,
            "Reentrant call."
        );
        locked = true;
        _;
        locked = false;
    }

    /// 此函数受互斥锁保护，这意味着来自 `msg.sender.call` 的重入调用不能再次调用 `f`。
    /// `return 7` 语句将 7 赋值给返回值，执行修改器中的语句 `locked = false`。仍会执行。
    function f() public noReentrancy returns (uint) {
        (bool success,) = msg.sender.call("");
        require(success);
        return 7;
    }
}


contract Mutex1 {
    
    bool locked;

    modifier noReentrancy() {
        require(!locked, "ccccc");

        locked = true;
        _;
        locked = false;
    }
}