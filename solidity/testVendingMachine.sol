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

        payable(msg.sender).transfer(address(this).balance); 
    }
}