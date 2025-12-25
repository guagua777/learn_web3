// SPDX-License-Identifier: GPL-3.0
pragma solidity >=0.4.21 <0.9.0;

contract ClientReceipt {
    event Deposit(
        address indexed from,
        bytes32 indexed id,
        uint value
    );

    function deposit(bytes32 id) public payable {
        // 事件通过 `emit` 发出，后跟事件的名称和（如果有的话）括号中的参数
        // 任何这样的调用（即使是深度嵌套）都可以通过
        // JavaScript API 通过过滤 `Deposit` 来检测。
        emit Deposit(msg.sender, id, msg.value);
    }
}