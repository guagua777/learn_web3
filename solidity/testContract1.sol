// SPDX-License-Identifier: GPL-3.0
pragma solidity >=0.4.22 <0.9.0;


contract OwnedToken {
    // `TokenCreator` 是下面定义的合约类型。
    // 只要不用于创建新合约，引用它是可以的。
    TokenCreator creator;
    address owner;
    bytes32 name;

    // 这是构造函数，它注册了
    // 创建者和传入的名称。
    constructor(bytes32 name_) {
        // 状态变量通过其名称访问
        // 而不是通过例如 `this.owner`。
        // 函数可以直接访问或通过 `this.f` 访问，
        // 但后者提供了对函数的外部视图。特别是在构造函数中，
        // 你不应该从外部访问函数，
        // 因为该函数尚不存在。
        // 有关详细信息，请参见下一节。
        owner = msg.sender;

        // `address` 显式转换为 `TokenCreator`
        // 并假设调用合约的类型是 `TokenCreator`，
        // 但没有真正的方法来验证这一点。
        // 这不会创建新合约。
        creator = TokenCreator(msg.sender);
        name = name_;
    }

    function changeName(bytes32 newName) public {
        // 只有创建者可以更改名称。
        // 我们根据其地址比较合约，
        // 合约可以通过显式转换为地址来检索。
        if (msg.sender == address(creator))
            name = newName;
    }

    function transfer(address newOwner) public {
        // 只有当前所有者可以转让代币。
        if (msg.sender != owner) return;

        // 我们询问创建者合约是否应该继续转让
        // 通过使用下面定义的 `TokenCreator` 合约的一个函数。如果
        // 调用失败（例如由于耗尽 gas），
        // 此处的执行也会失败。
        if (creator.isTokenTransferOK(owner, newOwner))
            owner = newOwner;
    }
}


contract TokenCreator {
    function createToken(bytes32 name)
        public
        returns (OwnedToken tokenAddress)
    {
        // 创建一个新的 `Token` 合约并返回其地址。
        // 从 JavaScript 端，此函数的返回类型
        // 是 `address`，因为这是
        // ABI 中可用的最接近的类型。
        return new OwnedToken(name);
    }

    function createToken1(bytes32 name) public returns (OwnedToken tokenAddress) {
        // 创建新的合约
        return new OwnedToken(name);
    }


    function changeName(OwnedToken tokenAddress, bytes32 name) public {
        // 同样，`tokenAddress` 的外部类型
        // 也是 `address`。
        tokenAddress.changeName(name);
    }

    // 执行检查以确定是否应该继续将代币转让给
    // `OwnedToken` 合约
    function isTokenTransferOK(address currentOwner, address newOwner)
        public
        pure
        returns (bool ok)
    {
        // 检查任意条件以查看转让是否应该继续
        return keccak256(abi.encodePacked(currentOwner, newOwner))[0] == 0x7f;
    }
}