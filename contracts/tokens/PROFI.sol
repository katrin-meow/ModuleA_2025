// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;
import  "../ERC20.sol";

contract LPtoken is IERC20Token("Professional", "PROFI") {
    uint totalCap = 0;
    

    function decimals() public pure override returns (uint8) {
        return 12;
    }
    
      function price() external pure override  returns (uint) {
        return 6 ether / 10 ** decimals();
    }
}