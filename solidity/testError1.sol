// SPDX-License-Identifier: GPL-3.0
pragma solidity ^0.8.27;

/// 转账余额不足。需要 `required` 但只有
/// `available` 可用。
/// @param available 可用余额。
/// @param required 请求转账的金额。
error InsufficientBalance(uint256 available, uint256 required);




contract TestToken {
    mapping(address => uint) balance;
    function transferWithRevertError(address to, uint256 amount) public {
        if (amount > balance[msg.sender])
            revert InsufficientBalance({
                available: balance[msg.sender],
                required: amount
            });
        balance[msg.sender] -= amount;
        balance[to] += amount;
    }


    function tWRE(address to, uint256 amount) public {
        if (amount > balance[msg.sender]) {
            // 金额不足
            revert InsufficientBalance({available: balance[msg.sender], required: amount});
            // 或者是
            // revert InsufficientBalance(balance[msg.sender], amount);
        }

        balance[msg.sender] -= amount;
        balance[to] += amount;
    }



    function transferWithRequireError(address to, uint256 amount) public {
        require(amount <= balance[msg.sender], InsufficientBalance(balance[msg.sender], amount));
        balance[msg.sender] -= amount;
        balance[to] += amount;
    }
    // ...
}

// 本质：calldata是 EVM 的五大数据区域（storage/memory/calldata/stack/code）之一，
// 只读、不可修改，用于存储外部账户 / 合约调用当前合约时的输入数据。