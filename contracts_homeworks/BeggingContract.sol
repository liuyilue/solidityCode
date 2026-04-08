// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract BeggingContract {
    //合约所有者地址
    address public owner;
    //映射，记录每个捐赠者的捐赠金额
    mapping(address => uint256) public donations; 

    //构造函数，初始化合约所有者为部署者
    constructor() {
        owner = msg.sender;
    }

    //修饰符，限制只有合约素有者可以调用
    modifier onlyOwner() {
        require(msg.sender == owner, "Only owner can call this function");
        _;
    }

    //捐赠函数，允许用户向合约发送以太币
    function donate() external payable {
        //要求捐赠金额必须大于0
        require(msg.value > 0, "Donation amount must be greater than 0");
        //记录捐赠者的捐赠金额
        donations[msg.sender] += msg.value;
    }

    //提取函数：允许合约所有者提取所有资金
    function withdraw() external onlyOwner{
        //获取合约当前余额
        uint256 amount = address(this).balance;
        //要求合约有资金可提取
        require(amount > 0, "No funds to withdraw");
        //将资金转移个合约所有者
        payable(owner).transfer(amount);
    }

    //查询捐赠函数：允许查询某个地址的捐赠金额
    function getDonation(address _donor) external view returns (uint256){
        //返回指定捐赠者的捐赠金额
        return donations[_donor];
    }
}