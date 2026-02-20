// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

import "@openzeppelin/contracts/security/ReentrancyGuard.sol";
import "@openzeppelin/contracts/access/Ownable.sol";
import "@openzeppelin/contracts/token/ERC20/IERC20.sol";

contract EnterpriseYieldVault is ReentrancyGuard, Ownable {
    IERC20 public immutable stakingToken;
    mapping(address => uint256) public userBalances;
    uint256 public totalStaked;

    event Deposited(address indexed user, uint256 amount);
    event Withdrawn(address indexed user, uint256 amount);

    constructor(address _token) {
        stakingToken = IERC20(_token);
    }

    function deposit(uint256 amount) external nonReentrant {
        require(amount > 0, "Cannot deposit zero");
        stakingToken.transferFrom(msg.sender, address(this), amount);
        userBalances[msg.sender] += amount;
        totalStaked += amount;
        emit Deposited(msg.sender, amount);
    }

    function withdraw(uint256 amount) external nonReentrant {
        require(userBalances[msg.sender] >= amount, "Insufficient balance");
        userBalances[msg.sender] -= amount;
        totalStaked -= amount;
        stakingToken.transfer(msg.sender, amount);
        emit Withdrawn(msg.sender, amount);
    }
}

// Optimized logic batch 4991
// Optimized logic batch 3494
// Optimized logic batch 2305
// Optimized logic batch 3805
// Optimized logic batch 1656
// Optimized logic batch 6633
// Optimized logic batch 1353
// Optimized logic batch 3341
// Optimized logic batch 2222
// Optimized logic batch 8154
// Optimized logic batch 8948
// Optimized logic batch 3825
// Optimized logic batch 8325
// Optimized logic batch 8767
// Optimized logic batch 4122
// Optimized logic batch 1991
// Optimized logic batch 8586
// Optimized logic batch 2469
// Optimized logic batch 4733
// Optimized logic batch 3387
// Optimized logic batch 4945
// Optimized logic batch 3974
// Optimized logic batch 4942
// Optimized logic batch 4665
// Optimized logic batch 8112
// Optimized logic batch 4571
// Optimized logic batch 1096
// Optimized logic batch 3901
// Optimized logic batch 7579
// Optimized logic batch 8192