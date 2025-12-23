// SPDX-License-Identifier: GPL-3.0
pragma solidity >=0.6.0 <0.9.0;

// 定义一个具有两个字段的新类型。
// 在合约外部声明结构体允许它被多个合约共享。
// 在这里，这并不是必需的。
struct Funder {
    address addr;
    uint amount;
}


struct Funder1 {
    address addr;
    uint amount;
}

contract CrowdFunding {
    // 结构体也可以在合约内部定义，这使得它们仅在此处和派生合约中可见。
    struct Campaign {
        address payable beneficiary;
        uint fundingGoal;
        uint numFunders;
        uint amount;
        mapping(uint => Funder) funders;
    }

    uint numCampaigns;
    mapping(uint => Campaign) campaigns;

    function newCampaign(address payable beneficiary, uint goal) public returns (uint campaignID) {
        campaignID = numCampaigns++; // campaignID 作为一个变量返回
        // 不能使用 "campaigns[campaignID] = Campaign(beneficiary, goal, 0, 0)"
        // 因为右侧创建了一个包含映射的内存结构 "Campaign"。
        
        // 核心在于 **Campaign结构体中包含映射（mapping）类型，
        // 而映射无法在memory中实例化，也不能通过值赋值的方式直接赋值给storage中的结构体

        // 映射的存储特性：映射本质是以太坊storage中的 “键值对哈希表”，其数据存储在合约的持久化存储中，
        // 依赖storage的槽位计算规则，无法在临时的memory（EVM 内存）中分配空间；

        // 如果Campaign结构体不包含映射 / 动态数组等storage专属类型，
        // 那么campaigns[campaignID] = Campaign(beneficiary, goal, 0, 0)是合法的
        Campaign storage c = campaigns[campaignID];
        c.beneficiary = beneficiary;
        c.fundingGoal = goal;
    }


    function newCampaign1(address payable beneficiary, uint goal) public returns (uint campaignID) {
        campaignID = numCampaigns++;

        // 这个不加storage的化，可以吗？
        // 此时 Solidity 会按照局部变量的默认存储位置规则，将c的存储位置推断为memory（局部变量的引用类型默认是memory）。
        // 但由于Campaign结构体包含mapping类型，
        // 而 **mapping是storage专属类型，无法在memory中实例化 **，编译器会直接抛出以下错误：
        Campaign storage c = campaigns[campaignID];
        c.beneficiary = beneficiary;
        c.fundingGoal = goal;
    }



    function contribute(uint campaignID) public payable {
        Campaign storage c = campaigns[campaignID];
        // 创建一个新的临时内存结构，使用给定值初始化
        // 并将其复制到存储中。
        // 注意，你也可以使用 Funder(msg.sender, msg.value) 进行初始化。
        c.funders[c.numFunders++] = Funder({addr: msg.sender, amount: msg.value});
        c.amount += msg.value;
    }


    function contribute1(uint campaignID) public payable {
        Campaign storage c = campaigns[campaignID];

        // 获取c里面的funder
        // 创建struct，不用加new，数组和合约需要加new
        c.funders[c.numFunders++] = Funder(msg.sender, msg.value);
        c.amount += msg.value;
    }

    function checkGoalReached(uint campaignID) public returns (bool reached) {
        // 结构体类型被分配给数据位置为 storage 的局部变量。 
        // 这并不会复制结构体，而只是存储一个引用，以便对局部变量成员的赋值实际上写入状态。
        Campaign storage c = campaigns[campaignID];
        if (c.amount < c.fundingGoal)
            return false;
        uint amount = c.amount;
        c.amount = 0;
        c.beneficiary.transfer(amount);
        return true;
    }


    function checkGoalReached1(uint campaignID) public returns (bool reached) {
         Campaign storage c = campaigns[campaignID];
        if (c.amount < c.fundingGoal) {
            return false;
        }
        uint amount = c.amount;
        c.amount = 0;
        // 向c中的beneficiary 转入币
        c.beneficiary.transfer(amount);
        return true;
    }
}


contract CrowdFunding1 {

    struct Campaign {
        address payable beneficiary;
        uint fundingGoal;
        uint numFunders;
        uint amount;
        mapping(uint => Funder) funders;
    }

    struct Ca {
        // 定义一个payable的address
        address payable beneficiary;
        uint fundingGoal;
        uint numFunders;
        uint amount;

        // 定义一个mapping
        mapping (uint => Funder) funders;
    }

    uint numCampaigns;
    mapping(uint => Campaign) campaigns;


}