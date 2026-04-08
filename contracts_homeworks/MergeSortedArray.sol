// SPDX-License-Identifier: MIT
pragma solidity ^0.8.5;

contract MergeSortedArray {
    // 简单方法：合并后排序（时间复杂度较高）
function mergeSimple(int256[] memory nums1, uint256 m, int256[] memory nums2, uint256 n) 
    public pure returns (int256[] memory) 
{
    // 创建结果数组
    int256[] memory merged = new int256[](m + n);
    
    // 复制第一个数组
    for (uint256 i = 0; i < m; i++) {
        merged[i] = nums1[i];
    }
    
    // 复制第二个数组
    for (uint256 i = 0; i < n; i++) {
        merged[m + i] = nums2[i];
    }
    
    // 对合并后的数组排序（使用冒泡排序示例）
    return sortArray(merged);
}

// 冒泡排序辅助函数
function sortArray(int256[] memory arr) internal pure returns (int256[] memory) {
    uint256 length = arr.length;
    for (uint256 i = 0; i < length - 1; i++) {
        for (uint256 j = 0; j < length - i - 1; j++) {
            if (arr[j] > arr[j + 1]) {
                // 交换元素
                int256 temp = arr[j];
                arr[j] = arr[j + 1];
                arr[j + 1] = temp;
            }
        }
    }
    return arr;
}
    
}