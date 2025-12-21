contract PracticalExamples {
    // 场景1：存储原始数据（使用 bytes）
    bytes public rawData;  // 如：文件哈希、签名、加密数据
    
    function storeRawData(bytes calldata data) external {
        rawData = data;  // 高效存储
    }
    
    // 场景2：需要逐个处理字节（理论上可用 byte[]，但实际上不推荐）
    byte[] public byteArray;  // 不推荐这样用！
    
    // 正确做法：使用 bytes，但可以通过索引访问
    bytes public betterBytes;
    
    // function processBytes() external view {
    //     // 遍历 bytes
    //     for (uint256 i = 0; i < betterBytes.length; i++) {
    //         bytes1 b = betterBytes[i];  // 可以逐个访问
    //         // 处理逻辑
    //     }
    // }


    bytes data = hex"123456";

    // 1. 获取长度
    uint256 len = data.length;  // 3

    // 2. 访问元素（返回 bytes1）
    bytes1 first = data[0];     // 0x12

    // 3. 切片
    bytes memory slice = bytes.concat(data[0], data[1]);  // 0x1234

    // 4. 拼接
    bytes memory combined = bytes.concat(data, hex"78");  // 0x12345678

    // 5. 与 string 互转
    string memory str = string(data);  // 需要是有效 UTF-8
    bytes memory back = bytes(str);


}