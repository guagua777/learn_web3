// SPDX-License-Identifier: GPL-3.0
pragma solidity >=0.6.0 <0.9.0;


contract ArrayCon1 {

    uint[2**20] aLotOfIntergers;

    bool[2][] pairsOfFlags;


    function setAllFlagPairs(bool[2][] memory newPairs) public {
        pairsOfFlags = newPairs; // 从memory到storage，会导致深度copy
    }

    struct StructType {
        uint[] contents;
        uint moreInfo;
    }

     StructType s;

    function f1(uint[] memory c) public {
        // 这个地方必须指明storage
        StructType storage g = s;
        g.moreInfo = 2;
        g.contents = c;
    }

    function f(uint[] memory c) public {
        // 将对 ``s`` 的引用存储在 ``g`` 中
        StructType storage g = s;
        // 也会改变 ``s.moreInfo``。
        g.moreInfo = 2;
        // 赋值为副本，因为 ``g.contents`` 不是局部变量，而是局部变量的成员。
        g.contents = c;
    }





}

contract ArrayContract {
    uint[2**20] aLotOfIntegers;


    // 多维数组正好跟c语言的反着

    // 请注意，以下内容不是一对动态数组，
    // 而是一个对的动态数组（即固定大小为二的数组）。
    // 在 Solidity 中，T[k] 和 T[] 始终是元素类型为 T 的数组，即使 T 本身是一个数组。
    // 因此，bool[2][] 是一个动态数组，其元素是 bool[2]。
    // 这与其他语言（如 C）不同。
    // 所有状态变量的数据位置为存储。
    bool[2][] pairsOfFlags;

    // newPairs 存储在内存中
    function setAllFlagPairs(bool[2][] memory newPairs) public {
        // 对存储数组的赋值会复制 ``newPairs`` 并替换完整的数组 ``pairsOfFlags``。
        pairsOfFlags = newPairs;
    }

    struct StructType {
        uint[] contents;
        uint moreInfo;
    }
    StructType s;

    function f(uint[] memory c) public {
        // 将对 ``s`` 的引用存储在 ``g`` 中
        StructType storage g = s;
        // 也会改变 ``s.moreInfo``。
        g.moreInfo = 2;
        // 赋值为副本，因为 ``g.contents`` 不是局部变量，而是局部变量的成员。
        g.contents = c;
    }

    function setFlagPair(uint index, bool flagA, bool flagB) public {
        // 访问不存在的索引将抛出异常
        pairsOfFlags[index][0] = flagA;
        pairsOfFlags[index][1] = flagB;
    }

    function setFlagPair1(uint index, bool flagA, bool flagB) public {
        // 第0个元素，该元素为bool[2]，其中第index的值为flagA
        pairsOfFlags[index][0] = flagA;
        pairsOfFlags[index][1] = flagB;
    }



    function changeFlagArraySize(uint newSize) public {
        // 使用 push 和 pop 是唯一改变数组长度的方法
        if (newSize < pairsOfFlags.length) {
            while (pairsOfFlags.length > newSize)
                pairsOfFlags.pop();
        } else if (newSize > pairsOfFlags.length) {
            while (pairsOfFlags.length < newSize)
                pairsOfFlags.push();
        }
    }

    function changeFlagArraySize1(uint newSize) public {
        if (newSize < pairsOfFlags.length) {
            // 缩小数组长度
            while (pairsOfFlags.length > newSize) {
                pairsOfFlags.pop();
            }
        } else if (newSize > pairsOfFlags.length) {
            // 扩大数组长度
            while (pairsOfFlags.length < newSize) {
                pairsOfFlags.push();
            }
        }

    }



    function clear() public {
        // 这些会完全清空数组
        delete pairsOfFlags;
        delete aLotOfIntegers;
        // 这里的效果相同
        pairsOfFlags = new bool[2][](0);
    }

    function clear1() public {
        delete pairsOfFlags;
        delete aLotOfIntegers;
        pairsOfFlags = new bool[2][](0);
    }


    bytes public byteData;

    bytes public byteData1;

    function byteArrays(bytes memory data) public {
        // 字节数组（"bytes"）不同，因为它们存储时没有填充，
        // 但可以被视为与 uint8 [] 相同
        byteData = data;
        for (uint i = 0; i < 7; i++)
            byteData.push();
        byteData[3] = 0x08;
        delete byteData[2];
    }


    function byteArrays1(bytes memory data) public {
        // 深度copy
        byteData = data;

        for (uint i = 0; i < 7; i++) {
            byteData.push();
        }

        // 赋值的方式为使用16进制，不能使用字符串进行赋值
        byteData[3] = 0x08;

        // 可以删除其中的某个元素
        delete byteData[2];
    }

    function addFlag(bool[2] memory flag) public returns (uint) {
        pairsOfFlags.push(flag);
        return pairsOfFlags.length;
    }

    // bool[2][] pairsOfFlags;
    function addFlag1(bool[2] memory flag) public returns (uint) {
        pairsOfFlags.push(flag);
        return pairsOfFlags.length;
    }


    function createMemoryArray(uint size) public pure returns (bytes memory) {
        // 动态内存数组使用 `new` 创建：
        uint[2][] memory arrayOfPairs = new uint[2][](size);

        // 内联数组始终是静态大小的，如果你只使用字面量，则必须提供至少一种类型。
        arrayOfPairs[0] = [uint(1), 2];

        // 创建一个动态字节数组：
        bytes memory b = new bytes(200);
        for (uint i = 0; i < b.length; i++)
        // 指定截断方式
            b[i] = bytes1(uint8(i));
        return b;
    }


    function createMA(uint size) public pure returns (bytes memory) {
        uint[2][] memory arrayOfPairs = new uint[2][](size);
        arrayOfPairs[0] = [uint(1), 2];

        // 初始化bytes
        bytes memory b = new bytes(200);
        for (uint i = 0; i < b.length; i++) {
            b[i] = bytes1(uint8(i));            
        }

        return b;

    }
}


contract TestArray {

    uint public length;


    // from solidity:
// TypeError: Function cannot be declared as pure because this expression (potentially) modifies the state.
    function getArrayLength() public /**pure**/ {
        uint[] memory a = new uint[](3);
        length = a.length; 
    }

    function getArray2Len() public {
        uint[2][] memory a = new uint[2][](5);
        // 相当于c语言中的int[5][2]; 二维数组，第一维为5,第二维度为2, 5行2列
        length = a.length;
    }


}