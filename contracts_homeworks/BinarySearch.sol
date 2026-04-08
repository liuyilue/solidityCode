// SPDX-License-Identifier: MIT
pragma solidity ^0.8.5;

contract BinarySearch {
        /**
     * 二分查找 - 最优实现
     * @param arr 已排序的升序数组
     * @param target 要查找的目标值
     * @return 目标值的索引，如果未找到则返回 type(uint256).max
     */
    function binarySearch(int256[] memory arr, int256 target) 
        public pure returns (uint256) 
    {
        uint256 left = 0;
        uint256 right = arr.length;
        
        // 处理空数组
        if (right == 0) {
            return type(uint256).max;
        }
        
        right = right - 1; // 转换为最后一个元素的索引
        
        while (left <= right) {
            // 防止整数溢出
            uint256 mid = left + (right - left) / 2;
            
            if (arr[mid] == target) {
                return mid; // 找到目标
            } else if (arr[mid] < target) {
                left = mid + 1; // 在右半部分继续查找
            } else {
                // 处理下溢保护
                if (mid == 0) break;
                right = mid - 1; // 在左半部分继续查找
            }
        }
        
        return type(uint256).max; // 未找到
    }
}