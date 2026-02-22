// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";

abstract contract IERC20Token is ERC20 {
    constructor(string memory name, string memory symbol) ERC20(name, symbol) {}

    function transferFrom(
        address from,
        address to,
        uint value
    ) public override returns (bool) {
        _transfer(from, to, value);
        return true;
    }

    function mint(address account, uint value) external {
        _mint(account, value);
    }
    function price() external pure virtual returns (uint) {
        return 0;
    }
}
