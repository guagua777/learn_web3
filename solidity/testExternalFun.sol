// SPDX-License-Identifier: GPL-3.0
pragma solidity >=0.4.22 <0.9.0;


contract Oracle {
    struct Request {
        bytes data;
        function(uint) external callback;
    }

    Request[] private requests;
    event NewRequest(uint);

    function query(bytes memory data, function(uint) external callback) public {
        requests.push(Request(data, callback));
        emit NewRequest(requests.length - 1);
    }

    function reply(uint requestID, uint response) public {
        // 这里进行检查，确保回复来自可信来源
        requests[requestID].callback(response);
    }
}


contract Oracle1 {
    struct Requst {
        bytes data;
        // 定义函数类型
        // 参考testFun1.sol
        // function (uint) pure returns (uint) f
        function (uint) external callback; // 没有返回值
    }

    Requst[] private requests;
    event NewRequest(uint);

    function query(bytes memory data, function (uint) external _callback) public {
        // 数组不需要实例化吗？？
        // 如何初始化struct
        requests.push(Request(data, _callback));
        emit NewRequest(requests.length - 1);
    }

    // function reply(uint requestID, uint response) public {
    //     requests[requestID].callback(response);
    // }

}



contract OracleUser {

    // 构造函数，默认的
    // 默认使用address作为参数
    // 默认构造函数应该为无参数的
    // Oracle constant private ORACLE_CONST = 
    //     Oracle(address(0x00000000219ab540356cBB839Cbe05303d7705Fa)); // 已知合约


    // 将20位编码转换为address，然后将address转换为Oracle

    Oracle constant private ORACLE_CONST = new Oracle(); 

    uint private exchangeRate;



    function buySomething() public {
        // function query(bytes memory data, function(uint) external callback) public 
        // 字符串使用bytes
        ORACLE_CONST.query("USD", this.oracleResponse);
    }

    function oracleResponse(uint response) public {
        require(
            msg.sender == address(ORACLE_CONST),
            "Only oracle can call this."
        );
        exchangeRate = response;
    }
}