// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract LoopBurner {
    uint256 public x;

    function burn(uint256 iterations) external {
        for (uint256 i = 0; i < iterations; i++) {
            x += i;
        }
    }
}

// 0xf10257d5cc60c1694d257249dde1cefae6719219a164f65850d6c1d028ebefeb