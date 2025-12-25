// SPDX-License-Identifier: GPL-3.0
pragma solidity ^0.8.28;

contract Generosity {
    mapping(address => bool) sentGifts;
    bool transient locked;


// 可重入锁的需求：locked变量仅需在单次函数调用 / 交易执行期间保持锁定状态，防止重入攻击；交易执行结束后，锁需要自动释放（重置为false），无需持久化。
// transient的适配性：
// 若使用普通storage变量存储locked，每次函数执行后需要手动将locked设为false（代码中已做此操作），但即使忘记手动重置，transient也会在交易结束后自动重置，进一步提升安全性；
// transient的locked不占用持久化存储槽位，减少合约的存储 Gas 开销，尤其适合仅在交易内生效的临时标记。



    // 因为locked仅仅在claimGift函数执行的时候，才有意义，所以可以使用transient
    modifier nonReentrant {
        require(!locked, "Reentrancy attempt");
        locked = true;
        _;
        // 解锁保护，使模式可组合。
        // 函数退出后，可以再次调用，即使在同一交易中。
        locked = false;
    }


    // 与memory的区别：transient是合约级的状态变量（生命周期为单次交易），
    // 而memory是函数内的局部变量（生命周期为函数执行），作用域和生命周期不同。


//     除了可重入锁，transient还适用于以下场景：
// 临时计算标记：合约内单次交易中的临时状态标记（如循环计数器、中间计算结果标记）；
// 交易内的权限临时开关：仅在单次交易中生效的权限控制（如临时禁止某些操作）；
// 减少存储 Gas 开销：对于无需持久化的临时变量，使用transient可避免占用持久化存储槽位，降低 Gas 成本。


modifier nonReentrant1 {
    require(!locked, "Reentrancy attempt"); // 检查锁是否未被占用
    locked = true; // 加锁
    _; // 执行被修饰的函数逻辑
    locked = false; // 手动解锁（即使不加，transient也会在交易结束后自动解锁）
}


    function claimGift() nonReentrant public {
        require(address(this).balance >= 1 ether);
        require(!sentGifts[msg.sender]);


        // (bool success,) = msg.sender.call("");的核心是向当前调用者发起空数据的低级call调用
        // call函数调用空字符串，
        // 传入空字符串""作为call的参数，意味着发起无数据的裸调用，具体行为分两种情况
        (bool success, ) = msg.sender.call{value: 1 ether}("");
        require(success);

        // 在重入函数中，最后这样做会打开漏洞
        sentGifts[msg.sender] = true;
    }


    function isEOA(address addr) public view returns (bool) {

        uint size;
        assembly { 
            size := extcodesize(addr) 
        }
        return size == 0; // 代码长度为0表示是EOA
    }

}