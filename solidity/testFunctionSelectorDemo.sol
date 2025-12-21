// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract FunctionSelectorDemo {
    uint256 public value;
    
    function set(uint256 x) public returns (uint256) {
        value = x;
        return value;
    }
    
    function add(uint256 a, uint256 b) public pure returns (uint256) {
        return a + b;
    }
    
    // 方法1：直接获取选择器
    // 返回类型为bytes4
    // 返回值需要定义一个参数吗？
    function getSetSelector1() public pure returns (bytes4) {
        return bytes4(keccak256("set(uint256)"));
        // 返回：0x60fe47b1
    }
    
    // 方法2：使用 .selector 属性
    function getSetSelector2() public pure returns (bytes4) {
        // 注意：这里使用 this.set.selector
        // 但因为是 pure 函数，不能访问 this
        // 所以会编译错误！
        // return this.set.selector; // ❌ 错误
        return this.set.selector; // ✅ 正确（如果不是 pure 函数）
    }
    
    // 方法3：类型转换获取
    function getSetSelector3() public pure returns (bytes4) {
        // 将函数类型转换为 bytes4 得到选择器
        return this.set.selector;
        // 实际上这行代码需要在非 pure 函数中
    }
    
    // 实际可用的示例
    // 函数返回值的bnf为：类型 存储方式 变量名
    function practicalExample() public view returns (bytes4 setSel, bytes4 addSel) {
        setSel = this.set.selector;      // 0x60fe47b1
        addSel = this.add.selector;      // 0x771602f7
        
        // 验证
        bytes4 manualSetSel = bytes4(keccak256("set(uint256)"));
        bytes4 manualAddSel = bytes4(keccak256("add(uint256,uint256)"));
        
        require(setSel == manualSetSel, "set selector mismatch");
        require(addSel == manualAddSel, "add selector mismatch");

        // 没有返回值？

    }


    function getSelector() public pure returns (bytes4) {
        // 不能使用 this.set.selector，因为 pure 函数不能访问 this
        return bytes4(keccak256("set(uint256)"));  // ✅ 正确方式
    }
}