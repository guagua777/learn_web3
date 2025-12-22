// SPDX-License-Identifier: GPL-3.0
pragma solidity ^0.8.4;

contract VendingMachine {
    address owner;
    error Unauthorized();
    function buy(uint amount) public payable {
        // 是wei的高层单位，作为字面量后缀使用时，会自动将数值转换为对应的wei数。
        // 最终结果是一个无符号整数，表示用户附带的以太币能购买的amount上限（即用户每支付2 ether，可购买 1 单位的amount）。
        if (amount > msg.value / 2 ether)
            revert("Not enough Ether provided.");
        // 另一种做法：
        require(
            amount <= msg.value / 2 ether,
            "Not enough Ether provided."
        );
        // 执行购买。
    }
    function withdraw() public {
        if (msg.sender != owner)
            revert Unauthorized();

        payable(msg.sender).transfer(address(this).balance);
    }
}


contract Vending {
    address owner;
    error Unauthorized();

    // payable 回向内置变量balance中发送以太币
    function buy(uint amount) public payable {

        if (amount > msg.value / 2 ether) {
            revert("not enough");
        }

        require(amount <= msg.value / 2 ether, "not enough");

    }


    function withDraw() public {
        if (msg.sender != owner) {
            revert Unauthorized();
        }
// msg.sender的默认类型是address（非可支付型），
// 而接收以太币的地址必须是address payable类型，因此需要通过payable(...)转换。
//只有该类型的地址才能调用transfer/send/call等转账函数。
        payable(msg.sender).transfer(address(this).balance); 

        // "send" and "transfer" are only available for objects of type "address payable", not "address".
        msg.sender.transfer(address(this).balance); 
        // transfer(amount)是address payable类型的内置转账函数，用于向目标地址转账amount数量的以太币（单位wei）。

//         转账失败时会自动触发 revert（回滚所有状态变更）；
// 给接收方的fallback/receive函数分配固定 2300 Gas（仅够执行简单逻辑，防止重入攻击）；
// 若接收方是合约且无fallback/receive函数，或 Gas 不足，转账会失败并回滚。
    }
}