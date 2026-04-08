// SPDX-License-Identifier: MIT
pragma solidity ^0.8.4;

contract ReverseString {
    // 反转字符串函数
    function reverseString(string memory input) public pure returns (string memory) {
        //将字符串转换为字节数组，便于操作
        bytes memory inputBytes = bytes(input);
        uint256 length = inputBytes.length;

        //创建相同长度的字节数组存储结果
        bytes memory reversedBytes = new bytes(length);


        for (uint256 i = 0; i < length; i++) {
           reversedBytes[i] = inputBytes[length -1 - i];
        }

        //将字节数组转换回字符串返回
        return string(reversedBytes);
    }
}