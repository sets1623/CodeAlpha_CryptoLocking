// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract CryptoLocking {
    struct Deposit {
        uint256 amount;
        uint256 unlockTime;
    }

    mapping(address => Deposit) public deposits;

    event Deposited(address indexed user, uint256 amount, uint256 unlockTime);
    event Withdrawn(address indexed user, uint256 amount);

    function deposit(uint256 _lockTimeInMinutes) public payable {
        require(msg.value > 0, "Deposit must be greater than zero");
        require(_lockTimeInMinutes > 0, "Lock time must be positive");

        Deposit storage userDeposit = deposits[msg.sender];

        require(userDeposit.amount == 0, "Existing deposit must be withdrawn first");

        uint256 unlockTime = block.timestamp + (_lockTimeInMinutes * 1 minutes);

        deposits[msg.sender] = Deposit(msg.value, unlockTime);

        emit Deposited(msg.sender, msg.value, unlockTime);
    }

    function withdraw() public {
        Deposit storage userDeposit = deposits[msg.sender];

        require(userDeposit.amount > 0, "No deposit found");
        require(block.timestamp >= userDeposit.unlockTime, "Funds are still locked");

        uint256 amount = userDeposit.amount;

        delete deposits[msg.sender];

        (bool success, ) = payable(msg.sender).call{value: amount}("");
        require(success, "Transfer failed");

        emit Withdrawn(msg.sender, amount);
    }
}