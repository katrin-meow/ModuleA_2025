// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

import "./Factory.sol";
import "./ERC20.sol";

contract Router {
    Factory immutable factory;

    constructor(address _factory) {
        factory = Factory(_factory);
    }

    function exchangeTokensForOthers(
        uint _tokenValue,
        address _tokenIn
    ) external {
        IERC20Token(_tokenIn).transferFrom(
            msg.sender,
            address(this),
            _tokenValue
        );

        address krendel = factory.KRENDEL();
        address poolAddr = factory.getPoolByTokens(_tokenIn, krendel).poolAddr;
        uint krendelValue = Pool(poolAddr).exchange(
            _tokenIn,
            true,
            _tokenValue
        );

        address rtk = factory.RTK();
        address poolAddr2 = factory.getPoolByTokens(krendel, rtk).poolAddr;
        uint tokenOut = Pool(poolAddr2).exchange(krendel, true, krendelValue);
        IERC20Token(factory.RTK()).transfer(msg.sender, tokenOut / 3);
    }
}
