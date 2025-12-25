// SPDX-License-Identifier: GPL-3.0
pragma solidity ^0.8.0;

struct bigint {
    uint[] limbs;
}


struct bigint1 {
    uint[] limbs;
}

// library BigInt1 {
// }

library BigInt {
    function fromUint(uint x) internal pure returns (bigint memory r) {
        r.limbs = new uint[](1);
        r.limbs[0] = x;
    }

    function fromUInt1(uint x) internal pure returns (bigint memory r) {
        r.limbs = new uint[](1);
        r.limbs[0] = x;
    }


    function add(bigint memory a, bigint memory b) internal pure returns (bigint memory r) {
        r.limbs = new uint[](max(a.limbs.length, b.limbs.length));
        uint carry = 0;
        for (uint i = 0; i < r.limbs.length; ++i) {
            uint limbA = limb(a, i);
            uint limbB = limb(b, i);
            unchecked {
                r.limbs[i] = limbA + limbB + carry;

                if (limbA + limbB < limbA || (limbA + limbB == type(uint).max && carry > 0))
                    carry = 1;
                else
                    carry = 0;
            }
        }
        if (carry > 0) {
            // 太糟糕了，我们必须添加一个 limb
            uint[] memory newLimbs = new uint[](r.limbs.length + 1);
            uint i;
            for (i = 0; i < r.limbs.length; ++i)
                newLimbs[i] = r.limbs[i];
            newLimbs[i] = carry;
            r.limbs = newLimbs;
        }
    }


    function add1(bigint memory a, bigint memory b) internal pure returns (bigint memory r) {
        r.limbs = new uint[](max(a.limbs.length, b.limbs.length));

        uint carry = 0;

        for (uint i = 0; i < r.limbs.length; i++) {
            uint limbA = limb(a, i);
            uint limbB = limb(b, i);

            unchecked {
                r.limbs[i] = limbA + limbB + carry;
                // 判断溢出的情况
                if (limbA + limbB < limbA || (limbA + limbB == type(uint).max && carry > 0))
                    carry = 1;
                else
                    carry = 0;
            }
        }

        if (carry > 0) {
            // 太糟糕了，我们必须添加一个 limb
            uint[] memory newLimbs = new uint[](r.limbs.length + 1);
            uint i;
            for (i = 0; i < r.limbs.length; ++i)
                newLimbs[i] = r.limbs[i];
            newLimbs[i] = carry;
            r.limbs = newLimbs;
        }
    }



    function limb(bigint memory a, uint index) internal pure returns (uint) {
        return index < a.limbs.length ? a.limbs[index] : 0;
    }

    function max(uint a, uint b) private pure returns (uint) {
        return a > b ? a : b;
    }
}

contract C {
    using BigInt for bigint;

    function f() public pure {
        bigint memory x = BigInt.fromUint(7);
        bigint memory y = BigInt.fromUint(type(uint).max);
        bigint memory z = x.add(y);
        assert(z.limb(1) > 0);
    }
}

// struct bigint {
//     uint[] limbs;
// }


contract C1 {

    // 这行代码的作用是将BigInt库中的函数绑定到bigint类型
    using BigInt for bigint;

    function f() public pure {
        // TypeError: Member "fromUint" not found or not visible 
        // after argument-dependent lookup in type(struct bigint storage pointer).
        // bigint memory x = bigint.fromUint(7);

// fromUint不属于 “需要bigint实例作为第一个参数” 的库函数，无法通过using for绑定到bigint类型
        bigint memory x = BigInt.fromUint(7);
        bigint memory y = BigInt.fromUint(type(uint).max);

        // x可以直接调用add函数，x拥有add函数
        bigint memory z = x.add(y);
        // z可以直接调用limb函数
        assert(z.limb(1) > 0);

    }
}



contract UncheckedExample {
    uint8 public a = 255; // uint8的最大值是255

    // 默认检查：溢出会抛出Panic异常
    function addWithCheck() public {
        a = a + 1; // 执行时触发溢出，交易回滚
    }

    // 禁用检查：溢出后绕回，a变为0
    function addWithoutCheck() public {
        unchecked {
            a = a + 1; // 255 + 1 = 256，uint8模256后为0
        }
    }
}