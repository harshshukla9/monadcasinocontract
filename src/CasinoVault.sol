// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract CasinoVault {
    address public owner;

    // Tracks each user's balance in the casino vault
    mapping(address => uint256) public userBalances;

    // Events for transparency
    event Deposit(address indexed user, uint256 amount);
    event Withdraw(address indexed user, uint256 amount);
    event OwnerWithdraw(address indexed owner, uint256 amount);

    modifier onlyOwner() {
        require(msg.sender == owner, "Only owner can call this function");
        _;
    }

    constructor() {
        owner = msg.sender;
    }

    // User deposits ETH into the casino vault
    function deposit() external payable {
        require(msg.value > 0, "Must send ETH to deposit");
        userBalances[msg.sender] += msg.value;
        emit Deposit(msg.sender, msg.value);
    }

    // User withdraws ETH from their casino balance
    // Note: This doesn't check if user has sufficient balance - casino style
    function withdraw(uint256 amount) external {
        require(amount > 0, "Withdraw amount must be greater than 0");
        require(address(this).balance >= amount, "Insufficient contract balance");
        
        // Update user balance (can go negative in casino style)
        userBalances[msg.sender] -= amount;
        
        // Transfer ETH to user
        payable(msg.sender).transfer(amount);
        emit Withdraw(msg.sender, amount);
    }

    // Owner withdraws all ETH from the contract
    function ownerWithdrawAll() external onlyOwner {
        uint256 contractBalance = address(this).balance;
        require(contractBalance > 0, "No funds to withdraw");
        
        payable(owner).transfer(contractBalance);
        emit OwnerWithdraw(owner, contractBalance);
    }

    // Owner withdraws specific amount from the contract
    function ownerWithdraw(uint256 amount) external onlyOwner {
        require(amount > 0, "Withdraw amount must be greater than 0");
        require(address(this).balance >= amount, "Insufficient contract balance");
        
        payable(owner).transfer(amount);
        emit OwnerWithdraw(owner, amount);
    }

    // User can check their balance in the casino vault
    function getMyBalance() external view returns (uint256) {
        return userBalances[msg.sender];
    }

    // Anyone can view total contract balance
    function getContractBalance() external view returns (uint256) {
        return address(this).balance;
    }

    // Owner can view specific user's balance
    function getUserBalance(address user) external view onlyOwner returns (uint256) {
        return userBalances[user];
    }

    // Owner can manually adjust user balance (for casino operations)
    function adjustUserBalance(address user, uint256 newBalance) external onlyOwner {
        userBalances[user] = newBalance;
    }

    // Owner can add to user balance (for winnings)
    function addToUserBalance(address user, uint256 amount) external onlyOwner {
        userBalances[user] += amount;
    }

    // Owner can subtract from user balance (for losses)
    function subtractFromUserBalance(address user, uint256 amount) external onlyOwner {
        userBalances[user] -= amount; // Can go negative
    }

    // Accept ETH sent directly to contract
    receive() external payable {
        userBalances[msg.sender] += msg.value;
        emit Deposit(msg.sender, msg.value);
    }

    fallback() external payable {
        userBalances[msg.sender] += msg.value;
        emit Deposit(msg.sender, msg.value);
    }
}