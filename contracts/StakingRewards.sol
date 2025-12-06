// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "./INNToken.sol";

contract StakingRewards {
    INNToken public token;
    mapping(address => uint256) public balances;

    constructor(address _token) {
        token = INNToken(_token);
    }

    function stake(uint256 amount) public {
        require(token.transferFrom(msg.sender, address(this), amount), "Transfer failed");
        balances[msg.sender] += amount;
    }

    function withdraw(uint256 amount) public {
        require(balances[msg.sender] >= amount, "Insufficient balance");
        balances[msg.sender] -= amount;
        token.transfer(msg.sender, amount);
    }
}
