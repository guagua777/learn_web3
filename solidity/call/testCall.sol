// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract cat {
    uint public a = 5;

    function eat()  public returns (uint) {
        a = 256;
        return a;
    }
}


contract animal {

    cat c;

    constructor(address _addr) {
        c = cat(_addr);
    }

    function test() public returns (uint) {
        // 都是底层调用了call或者是delecall函数
        return c.eat();
    }
}


contract animalCall {
    address c;

    constructor(address _addr) {
        c = _addr;
    }


    // Invalid type for argument in function call. Invalid implicit conversion from bytes4 
    // to bytes memory requested. This function requires a single bytes argument. 
    // If all your arguments are value types, you can use abi.encode(...) to properly generate it.  

    function test1() public returns (bool) {
        return c.call(bytes4(keccak256("eat()")));
    }

    function test2() public returns (bool) {
        return c.call(bytes4(keccak256("eat")));
    }

}



contract cat1 {
    uint public a = 5;
    function ear() public returns(uint){
        a = 256;
        return a;
    }

// ParserError: Expected a state variable declaration. 
// If you intended this as a fallback function or a function to handle plain ether transactions, 
// use the "fallback" keyword or the "receive" keyword instead.
 

    // 回调函数
    function () {
        a = 999;
    }
}




contract cat2{
    bytes fail;

    // call函数调用失败时，会调用该回调函数
    // 然后再通过调用getfail()函数获取数值，确认调用失败
    function (){
        fail = msg.data;
    }
    
    function getfail() returns(bytes){
        return fail;
    }
}

// 什么是代理


