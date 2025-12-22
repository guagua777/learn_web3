// SPDX-License-Identifier: GPL-3.0
pragma solidity >=0.8.1;

interface DataFeed { function getData(address token) external returns (uint value); }


interface DataFeed1 
{

    function getData(address token) external returns (uint value);
    
}

contract FeedConsumer {
    DataFeed feed;
    uint errorCount;
    function rate(address token) public returns (uint value, bool success) {
        // 如果错误超过 10 次，则永久禁用该机制。
        require(errorCount < 10);
        try feed.getData(token) returns (uint v) {
            return (v, true);
        } catch Error(string memory /*reason*/) {
            // 如果在 getData 中调用了 revert
            // 并提供了原因字符串，则执行此代码。
            errorCount++;
            return (0, false);
        } catch Panic(uint /*errorCode*/) {
            // 如果发生了 panic，即严重错误，如除以零或溢出，则执行此代码。
            // 错误代码可用于确定错误类型。
            errorCount++;
            return (0, false);
        } catch (bytes memory /*lowLevelData*/) {
            // 如果使用了 revert()，则执行此代码。
            errorCount++;
            return (0, false);
        }
    }

    // function rate1(address token) public returns (uint value, bool success) {
    //     require(errorCount < 10);

    //     try feed.getData(token) returns (uint v) {

    //     }

    // }


}