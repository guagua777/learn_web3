// SPDX-License-Identifier: GPL-3.0
pragma solidity ^0.8.8;

// 使用用户定义值类型表示一个 18 位小数、256 位宽的定点类型。
type UFixed256x18 is uint256;

/// 一个用于对 UFixed256x18 进行定点运算的最小库。
library FixedMath {
    uint constant multiplier = 10**18;

    /// 添加两个 UFixed256x18 数字。溢出时回滚，依赖于 uint256 的算术检查。
    function add(UFixed256x18 a, UFixed256x18 b) internal pure returns (UFixed256x18) {
        return UFixed256x18.wrap(UFixed256x18.unwrap(a) + UFixed256x18.unwrap(b));
    }
    /// 将 UFixed256x18 和 uint256 相乘。溢出时回滚，依赖于 uint256 的算术检查。
    function mul(UFixed256x18 a, uint256 b) internal pure returns (UFixed256x18) {
        return UFixed256x18.wrap(UFixed256x18.unwrap(a) * b);
    }
    /// 取 UFixed256x18 数字的下限。
    /// @return 不超过 `a` 的最大整数。
    function floor(UFixed256x18 a) internal pure returns (uint256) {
        return UFixed256x18.unwrap(a) / multiplier;
    }
    /// 将 uint256 转换为相同值的 UFixed256x18。
    /// 如果整数过大则回滚。
    function toUFixed256x18(uint256 a) internal pure returns (UFixed256x18) {
        return UFixed256x18.wrap(a * multiplier);
    }
}


library FIxedMath1 {
    uint constant multi = 10**18;

    function add(UFixed256x18 a, UFixed256x18 b) internal pure returns (UFixed256x18) {
        return UFixed256x18.wrap(UFixed256x18.unwrap(a) + UFixed256x18.unwrap(b));
    }
}
