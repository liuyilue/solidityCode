// SPDX-License-Identifier: MIT
pragma solidity ^0.8.5;

contract IntegerToRomanOptimized {
    // 使用固定数组，避免动态数组的内存分配
    function intToRoman(uint256 num) public pure returns (string memory) {
        require(num >= 1 && num <= 3999, "Number must be between 1 and 3999");
        
        // 使用固定大小的数组
        uint256[13] memory values = [uint256(1000), 900, 500, 400, 100, 90, 50, 40, 10, 9, 5, 4, 1];
        string[13] memory symbols = ["M", "CM", "D", "CD", "C", "XC", "L", "XL", "X", "IX", "V", "IV", "I"];
        
        // 预先分配足够的空间
        bytes memory roman = new bytes(20);
        uint256 index = 0;
        
        for (uint256 i = 0; i < values.length; i++) {
            while (num >= values[i]) {
                bytes memory symbolBytes = bytes(symbols[i]);
                
                // 将符号的每个字符复制到结果中
                for (uint256 j = 0; j < symbolBytes.length; j++) {
                    roman[index] = symbolBytes[j];
                    index++;
                }
                
                num -= values[i];
            }
        }
        
        // 调整数组大小到实际使用的长度
        bytes memory result = new bytes(index);
        for (uint256 i = 0; i < index; i++) {
            result[i] = roman[i];
        }
        
        return string(result);
    }
}