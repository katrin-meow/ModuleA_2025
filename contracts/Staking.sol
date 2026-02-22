// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

import "./ERC20.sol";

contract Staking {
    IERC20Token public lpToken;
    uint public totalStake;

    constructor(address _lpToken) {
        lpToken = IERC20Token(_lpToken);
    }

    struct Stake {
        uint countLP;
        uint lastRewardTime;
    }

    mapping(address => Stake) internal userStake;

    function calculateReward() public view returns (uint) {
        Stake storage s = userStake[msg.sender];

        if (s.countLP == 0) return 0;

        uint diff = block.timestamp - s.lastRewardTime;
        uint userLP = s.countLP;

        uint RW = userLP *
            diff *
            13 *
            10 ** 12 *
            (((userLP * 1e18) / lpToken.balanceOf(address(this))) / 1e18 + 1) *
            (diff / 51_840_000 + 1);

        return RW / 10 ** 12;
    }

    function stake(uint _stakedTokens) external {
        Stake storage s = userStake[msg.sender];
        IERC20Token(lpToken).transferFrom(
            msg.sender,
            address(this),
            _stakedTokens
        );
        s.countLP += _stakedTokens;
        s.lastRewardTime = block.timestamp;
        totalStake += _stakedTokens;
    }

    function withdrawReward() external {
        Stake storage s = userStake[msg.sender];

        uint rw = calculateReward();
        require(rw > 0, "no reward");

        IERC20Token(address(lpToken)).mint(msg.sender, rw);

        s.lastRewardTime = block.timestamp;
    }
}
