// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract Callee {
    uint256 public value;

    function step(uint256 x) external {
        value += x;
    }
}

contract CallTree {
    Callee public callee;

    constructor(address _callee) {
        callee = Callee(_callee);
    }

    function root(uint256 depth) external {
        _branch(depth);
    }

    function _branch(uint256 depth) internal {
        if (depth == 0) {
            return;
        }

        callee.step(depth);
        _branch(depth - 1);
    }
}

// Callee: 0x8901a2bbf639bfd21a97004ba4d7ae2bd00b8da8 
// CallTree: 0x1af2844a588759d0de58abd568add96bb8b3b6d8 