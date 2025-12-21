// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract BytesComparison {
    // 使用 bytes - 高效
    function useBytes() public pure returns (bytes memory) {
        // 32个字节
        bytes memory data = new bytes(32);
        for (uint256 i = 0; i < 32; i++) {
            // 第i个字节
            // bytes1为一个字节
            data[i] = bytes1(uint8(i));
        }
        return data;  // Gas: 约 25,000
    }
    
    // 有什么错误？
    // 使用 byte[] - 低效
    function useByteArray() public pure returns (byte[] memory) {
        byte[] memory data = new byte[](32);
        for (uint256 i = 0; i < 32; i++) {
            // slot占用不一样，会占用32个slot
            data[i] = byte(bytes1(uint8(i)));
        }
        return data;  // Gas: 约 90,000
    }
    
    // 对比结果
    function compareGas() public pure {
        useBytes();      // 更省 Gas
        useByteArray();  // 更费 Gas
    }
}