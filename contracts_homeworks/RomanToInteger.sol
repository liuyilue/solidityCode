// SPDX-License-Identifier: MIT
pragma solidity ^0.8.5;

contract RomanToInteger {
    // 使用 mapping 存储罗马数字字符对应的值
    mapping(bytes1 => uint256) private romanValues;
    
    constructor() {
        // 初始化罗马数字映射
        romanValues["I"] = 1;
        romanValues["V"] = 5;
        romanValues["X"] = 10;
        romanValues["L"] = 50;
        romanValues["C"] = 100;
        romanValues["D"] = 500;
        romanValues["M"] = 1000;
    }
    
    /**
     * 将罗马数字转换为整数
     */
    function romanToInt(string memory s) public view returns (uint256) {
        bytes memory roman = bytes(s);
        uint256 length = roman.length;
        
        if (length == 0) {
            return 0;
        }
        
        uint256 result = 0;
        
        for (uint256 i = 0; i < length; i++) {
            // 获取当前字符的值
            uint256 currentVal = romanValues[roman[i]];
            
            // 如果不是最后一个字符，检查下一个字符
            if (i < length - 1) {
                uint256 nextVal = romanValues[roman[i + 1]];
                
                // 如果当前值小于下一个值，使用减法规则
                if (currentVal < nextVal) {
                    result += (nextVal - currentVal);
                    i++; // 跳过下一个字符
                } else {
                    result += currentVal;
                }
            } else {
                // 最后一个字符直接加
                result += currentVal;
            }
        }
        
        return result;
    }
}