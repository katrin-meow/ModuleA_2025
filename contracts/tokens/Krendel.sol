// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

import "../ERC20.sol";

contract KrendelCoin is IERC20Token("KrendelCoin", "KRENDEL") {
    uint constant totalCap = 150_000;

    function decimals() public pure override returns (uint8) {
        return 12;
    }

    function price() external pure override returns (uint) {
        return 1.5 ether / 10 ** decimals();
    }
}
