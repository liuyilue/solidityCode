// SPDX-License-Identifier: MIT
pragma solidity ^0.8.2;

contract Voting {
    // 使用mapping存储候选人的得票数
    mapping(string => uint256) private candidateVotes;

     // 记录所有候选人，以便重置所有票数
    string[] private candidates;

    // 记录候选人是否已存在，防止重复添加
    mapping ( string => bool) private candidateExists;

    // 投票事件，用于记录投票历史   
    event Voted(address indexed voter, string candidate, uint256 totalVotes);

    // 重置事件，用于记录重置操作
    event VotesReset(address indexed resetBy, uint256 candidatesCount);

    // 投票函数：允许用户投票给某个候选人
    function vote(string memory candidate) public {
        // 确保候选人名称不为空);
        require(bytes(candidate).length > 0, "Candidate name cannot be empty"); 

        // 如果候选人第一次被投票，添加到候选人列表
        if (!candidateExists[candidate]) {
            candidates.push(candidate); 
            candidateExists[candidate] = true;
    }

     // 增加候选人的得票数
    candidateVotes[candidate]++;

     // 触发投票事件
    emit Voted(msg.sender, candidate, candidateVotes[candidate]);

    }

    // 获取候选人得票数函数：返回某个候选人的得票数
    function getVotes(string memory candidate) public view returns (uint256) {
        require(bytes(candidate).length > 0, "Candidate name cannot be empty");
        return candidateVotes[candidate];
    }

    // 重置所有候选人得票数函数：重置所有候选人的得票数
    function resetVotes() public {
        uint256 count = candidates.length;
        
        // 重置所有候选人的得票数
        for (uint256 i = 0; i < candidates.length; i++) {
            candidateVotes[candidates[i]] = 0;
        }
        
        // 触发重置事件
        emit VotesReset(msg.sender, count);
    }
}