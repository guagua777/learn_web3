// SPDX-License-Identifier: GPL-3.0
pragma solidity >=0.7.0 <0.9.0;

contract Owned {
    address payable owner;
    constructor() { owner = payable(msg.sender); }
}


contract Owned1 {
    address payable owner;
    constructor() {
        // 强转为payable
        owner = payable (msg.sender);
    }
}



// 使用 `is` 从另一个合约派生。派生合约可以访问所有非私有成员，包括内部函数和状态变量。
// 然而，这些不能通过 `this` 从外部访问。
contract Emittable is Owned {
    event Emitted();

    // 关键字 `virtual` 意味着该函数可以在派生类中改变其行为（“重写”）。
    function emitEvent() virtual public {
        if (msg.sender == owner)
            emit Emitted();
    }
}


contract Emittable1 is Owned {

    // 在合约内部创建event
    event Emitted();

    function emitEvent() virtual public {
        if (msg.sender == owner) {
            emit Emitted();
        }
    }


}



// 这些抽象合约仅用于使接口为编译器所知。注意没有主体的函数。如果合约没有实现所有函数，它只能用作接口。
abstract contract Config {
    function lookup(uint id) public virtual returns (address adr);
}


abstract contract Config1 {
    function lookup(uint id) public virtual returns (address adr);
}




abstract contract NameReg {
    function register(bytes32 name) public virtual;
    function unregister() public virtual;
}


abstract contract NameReg1 {
    function register(bytes32 name) public virtual;
    function unregister() public virtual;
}


// 多重继承是可能的。注意 `Owned` 也是 `Emittable` 的基类，但只有一个 `Owned` 的实例（就像 C++ 中的虚拟继承一样）。
contract Named is Owned, Emittable {
    constructor(bytes32 name) {
        Config config = Config(0xD5f9D8D94886E70b06E474c3fB14Fd43E2f23970);
        NameReg(config.lookup(1)).register(name);
    }

    // 函数可以被另一个具有相同名称和相同数量/类型输入的函数重写。如果重写函数具有不同类型的输出参数，则会导致错误。
    // 本地和基于消息的函数调用都会考虑这些重写。
    // 如果你希望函数重写，你需要使用 `override` 关键字。如果你希望这个函数再次被重写，你需要再次指定 `virtual` 关键字。
    function emitEvent() public virtual override {
        if (msg.sender == owner) {
            Config config = Config(0xD5f9D8D94886E70b06E474c3fB14Fd43E2f23970);
            NameReg(config.lookup(1)).unregister();
            // 仍然可以调用特定的重写函数。
            Emittable.emitEvent();
        }
    }
}



contract Named1 is Owned, Emittable  {
    constructor(bytes32 name) {
        // 将一个地址转换为COnfig
        Config config = Config(0xD5f9D8D94886E70b06E474c3fB14Fd43E2f23970);
        // 强转为NameReg
        NameReg(config.lookup(1))
        .register(name);
    }

    function emitEvent() public virtual override {
        Config config = Config(0xD5f9D8D94886E70b06E474c3fB14Fd43E2f23970);
        NameReg(config.lookup(1)).unregister();
        // 仍然可以调用特定的重写函数。
        Emittable.emitEvent();
    }


}






// 如果构造函数需要一个参数，则需要在派生合约的构造函数的头部或修改器调用样式中提供。
contract PriceFeed is Owned, Emittable, Named("GoldFeed") {
    uint info;

    function updateInfo(uint newInfo) public {
        if (msg.sender == owner) info = newInfo;
    }

    // 在这里，我们只指定 `override` 而不指定 `virtual`。
    // 这意味着从 `PriceFeed` 派生的合约不能再改变 `emitEvent` 的行为。
    function emitEvent() public override(Emittable, Named) { Named.emitEvent(); }
    function get() public view returns(uint r) { return info; }
}


contract PriceFeed1 is Owned, Emittable, Named("GoldFeed") {
    uint info ;



//里的(Emittable, Named)并非返回值，而是 Solidity 中重写修饰符override的显式基类指定，用于明确当前函数要重写的是哪些父合约中的emitEvent函数。
     function emitEvent() public override (Emittable, Named) {
        Named.emitEvent();
     }

    function get() public view returns(uint r) {
        return info;
    }


}