// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract StorageBurner {
    mapping(uint256 => uint256) public data;

    function writeMany(uint256 n) external {
        for (uint256 i = 0; i < n; i++) {
            data[i] = i * 2;
        }
    }
}

//