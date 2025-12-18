// SPDX-License-Identifier: MIT
pragma solidity ^0.8.26;

contract callee {
    function g(uint a) public pure returns (uint ret) {
        return 3;
     }
}