// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

import "../ERC20.sol";

contract GerdaCoin is IERC20Token("GerdaCoin", "GERDA") {
    
    uint constant totalCap = 100_000;

    function decimals() public pure override returns (uint8) {
        return 12;
    }

    function price() external pure override returns (uint) {
        return 1 ether / 10 ** decimals();
    }
}
