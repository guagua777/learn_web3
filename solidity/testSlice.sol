// SPDX-License-Identifier: GPL-3.0
pragma solidity >=0.8.5 <0.9.0;
contract Proxy {
    /// @dev 由代理管理的客户端合约的地址，即此合约
    address client;

    constructor(address client_) {
        client = client_;
    }

    /// 转发调用到由客户端实现的 "setOwner(address)"，
    /// 在对地址参数进行基本验证后。
    function forward(bytes calldata payload) external {
        bytes4 sig = bytes4(payload[:4]);
        // 由于截断行为，与 bytes4(payload) 的表现是相同的。
        // bytes4 sig = bytes4(payload);
        if (sig == bytes4(keccak256("setOwner(address)"))) {

            // payload[4:]是payload中除函数选择器外的参数部分，通过abi.decode解码为address类型的owner参数；

            address owner = abi.decode(payload[4:], (address));
            require(owner != address(0), "Address of owner cannot be zero.");
        }
        (bool status,) = client.delegatecall(payload);
        require(status, "Forwarded call failed.");
    }


    function forward1(bytes calldata payload) external {
        bytes4 sig = bytes4(payload[:4]);
        bytes4 sig2 = bytes4(payload);
        
        if (sig == bytes4(keccak256("setOwner(address)"))) {
            address owner = abi.decode(payload[4:], (address));
            require(owner != address(0), "address");
        }

        (bool status, ) = client.delegatecall(payload);
        require(status, "Forwarded call failed.");
    }


// function abi.decode(bytes memory data, tuple types) returns (tuple)
// 其中第二个参数types是类型元组，用于指定要将data解码为哪些类型的值。具体规则如下：
// 单类型解码：如果只需要解码为一个类型（如这里的address），则类型元组为(目标类型)，即(address)；
// 多类型解码：如果需要解码为多个类型（如同时解码address和uint），则类型元组为(类型1, 类型2, ...)，例如(address, uint256)。

}