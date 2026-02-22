// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;
import "../ERC20.sol";

contract RTKCoin is IERC20Token("RTKCoin", "RTK") {
    uint constant  totalCap = 300_000;
    
    function decimals() public pure override returns (uint8) {
        return 12;
    }
    
      function price() external pure override  returns (uint) {
        return 3 ether / 10 ** decimals();
    }
}