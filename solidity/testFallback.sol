// SPDX-License-Identifier: GPL-3.0
pragma solidity >=0.6.2 <0.9.0;

contract Test {
    uint x;
    // 此函数会被调用以处理发送到此合约的所有消息（没有其他函数）。
    // 向此合约发送以太币将导致异常，因为回退函数没有 `payable`修改器。
    fallback() external { x = 1; }
}


// 一、calldata的核心概念
// 本质：calldata是 EVM 的五大数据区域（storage/memory/calldata/stack/code）之一，只读、不可修改，用于存储外部账户 / 合约调用当前合约时的输入数据。
// 内容构成：
// 若调用的是合约的具体函数，calldata包含4 字节的函数选择器（标识要调用的函数）+函数参数的 ABI 编码数据；
// 若只是单纯向合约转 ETH（无函数调用），calldata为空（长度为 0）。
// 与合约函数的关联：在TestPayable合约中，calldata是否为空是区分receive和fallback函数触发的关键。


// calldata的其他重要特性
// 只读性：calldata中的数据无法被合约修改，只能读取（如通过msg.data访问）；
// Gas 优化：相比于memory，calldata无需复制数据，作为函数参数时更节省 Gas；
// 访问方式：在合约中可通过msg.data获取完整的calldata数据（bytes calldata类型）。





contract TestPayable {
    uint x;
    uint y;
    // 此函数会被调用以处理发送到此合约的所有消息，除了普通的以太币转账（除了接收函数外没有其他函数）。
    // 任何带有非空 calldata 的调用都会执行回退函数（即使在调用时发送了以太币）。
    fallback() external payable { x = 1; y = msg.value; }

    // 此函数会被调用以处理普通的以太币转账，即
    // 对于每个带有空 calldata 的调用。
    receive() external payable { x = 2; y = msg.value; }
}

contract Caller {
    function callTest(Test test) public returns (bool) {
        (bool success,) = address(test).call(abi.encodeWithSignature("nonExistingFunction()"));
        require(success);
        //  结果是 test.x 变成 == 1。

        // address(test) 不允许直接调用 ``send``，因为 ``test`` 没有 payable 回退函数。
        // 必须将其转换为 ``address payable`` 类型才能允许调用 ``send``。
        address payable testPayable = payable(address(test));

        // 如果有人向该合约发送以太币，转账将失败，即这里返回 false。
        return testPayable.send(2 ether);
    }

    function callTestPayable(TestPayable test) public returns (bool) {
        (bool success,) = address(test).call(abi.encodeWithSignature("nonExistingFunction()"));
        require(success);
        // 结果是 test.x 变为 == 1，test.y 变为 0。
        (success,) = address(test).call{value: 1}(abi.encodeWithSignature("nonExistingFunction()"));
        require(success);
        // 结果是 test.x 变为 == 1，test.y 变为 1。

        // 如果有人向该合约发送以太币，TestPayable 中的接收函数将被调用。
        // 由于该函数写入存储，它消耗的 gas 比简单的 ``send`` 或 ``transfer`` 更多。
        // 因此，我们必须使用低级调用。
        (success,) = address(test).call{value: 2 ether}("");
        require(success);
        // 结果是 test.x 变为 == 2，test.y 变为 2 ether。

        return true;
    }
}