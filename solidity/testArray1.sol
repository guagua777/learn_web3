// SPDX-License-Identifier: GPL-3.0
pragma solidity >=0.8.0 <0.9.0;

// 这将发出一个警告
contract C {
    bytes x = "012345678901234567890123456789";



// simultaneously 同时
// transition 过渡
// invalidates 使无效
// Warning: This assignment involves multiple accesses to a bytes array in storage 
// while simultaneously enlarging it. When a bytes array is enlarged, 
// it may transition from short storage layout to long storage layout, 
// which invalidates all references to its elements. 
// It is safer to only enlarge byte arrays in a single operation, one element at a time.
    function test() external returns(uint) {
        (x.push(), x.push()) = (0x01, 0x02);
        return x.length;
    }


// 执行顺序：Solidity 中元组赋值的左侧会先全部计算引用，再执行右侧的赋值操作。具体来说：
// 先执行第一个x.push()：向x中追加一个元素，返回新元素的storage引用（记为ref1）；
// 再执行第二个x.push()：再次向x中追加元素，返回新元素的引用（记为ref2）；
// 最后将0x01赋值给ref1，0x02赋值给ref2。
// 布局切换的风险：
// 若x原本的长度是 30 字节，第一个x.push()后长度变为 31（仍为短布局），第二个x.push()后长度变为 32（触发短布局→长布局的切换）；
// 布局切换后，第一个x.push()返回的ref1会变成悬空引用（指向的存储位置已无效）；
// 此时再执行ref1 = 0x01，会将数据写入错误的存储位置（甚至是合约的其他状态变量区域），导致数据错乱。
// 多次扩容的不确定性：即使未触发布局切换，连续push导致的多次数组扩容也可能让引用的有效性变得不可预测，编译器无法保证赋值的正确性，因此抛出警告。

}