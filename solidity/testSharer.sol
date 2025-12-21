//  SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract Sharer {

// Gas 是用户（交易发起者）为执行 EVM 操作支付的手续费，由用户的账户余额扣除，
// 与合约的以太币余额无关。合约的余额仅受以太币转入 / 转出的影响，和 Gas 消耗没有直接关系。

// Gas 的支付方：Gas 由交易的发起者（调用sendHalf2的用户）承担，而非合约。
// Gas 的扣除位置：Gas 从用户的外部账户余额中扣除，而非合约的余额。
// transfer的 Gas 限制：transfer函数会给转账操作附加2300 Gas 的固定限制，用于执行接收方的fallback/receive函数（若有）。但这 2300 Gas 的消耗，依然是由交易发起者支付，合约的以太币余额不会因此减少。
 
    // addr 为传入的地址 假设为a；
    function sendHalf(address payable addr) public payable returns (uint balance) {
        // msg为调用账户，假设为b，value为调用该函数时，传入的value，假设为50,
        // 此是账户余额为50
        require(msg.value % 2 == 0, "need odd num");
        // 合约账户的余额，此时为50
        uint balanceBeforeTransfer = address(this).balance;
        // 给addr，即a转账25,
        // 此时会从b账户中消耗gas费用，a账户和合约账户不会消耗gas费用
        addr.transfer(msg.value / 2);
        // 由于 transfer 在失败时抛出异常并且不能在这里回调，
        // 因此我们不应仍然拥有一半的以太。
        assert(address(this).balance == balanceBeforeTransfer - msg.value / 2);
        return address(this).balance;
    }


    // 参数 address为payable
    // 该函数为payable
    // public sendHalf2(address payable addr) public payable returns (uint balance) {
    //     require(msg.value % 2 == 0, "需要偶数值。");
    //     // 获取当前账户的余额
    //     uint balanceBeforeTransfer = address(this).balance;
    //     // 给addr转账
    //     addr.transfer(msg.value / 2);
    //     // 不是应该烧掉部分gas吗，为什么还会相等呢，应该是小于才对？
    //     assert(address(this).balance == balanceBeforeTransfer - msg.value / 2);
    //     return address(this).balance;
    // }

}