// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

import "./ERC20.sol";

contract Pool {
    IERC20Token immutable token1;
    IERC20Token immutable token2;
    IERC20Token immutable lpToken;

    address owner;

    constructor(
        address _owner,
        address _token1,
        address _token2,
        address _lpToken,
        uint _tokenValue1,
        uint _tokenValue2
    ) {
        owner = _owner;
        token1 = IERC20Token(_token1);
        token2 = IERC20Token(_token2);
        lpToken = IERC20Token(_lpToken);

        token1.transferFrom(owner, address(this), _tokenValue1);
        token2.transferFrom(owner, address(this), _tokenValue2);
    }

    function exchange(
        address _tokenIn,
        bool _isToken1,
        uint _valueIn
    ) external returns (uint) {
        IERC20Token tokenIn = IERC20Token(_tokenIn);
        IERC20Token tokenOut = _isToken1 ? token2 : token1;

        uint reserveIn = tokenIn.balanceOf(address(this));
        uint reserveOut = tokenOut.balanceOf(address(this));

        require(reserveIn > 0 && reserveOut > 0, "reserves are empty");

        tokenIn.transferFrom(msg.sender, address(this), _valueIn);

        uint valueOut = (_valueIn * tokenIn.price()) / tokenOut.price();
        tokenOut.transfer(msg.sender, valueOut);
        return valueOut;
    }

function supportLiquidity(
    bool _isToken1,
    uint _value
) external {
    IERC20Token tokenIn = _isToken1 ? token1 : token2;
    
    tokenIn.transferFrom(msg.sender, address(this), _value);
    
    uint lpAmount = _value * tokenIn.price() / lpToken.price();
    lpToken.mint(msg.sender, lpAmount);
    
}


    function getInfo()
        external
        view
        returns (
            address token1Addr,
            string memory token1Symbol,
            uint token1Amount,
            uint token1Price,
            address token2Addr,
            string memory token2Symbol,
            uint token2Amount,
            uint token2Price
        )
    {
        return (
            token1Addr = address(token1),
            token1Symbol = token1.symbol(),
            token1Amount = token1.balanceOf(address(this)),
            token1Price = token1.price(),
            token2Addr = address(token2),
            token2Symbol = token2.symbol(),
            token2Amount = token2.balanceOf(address(this)),
            token2Price = token2.price()
        );
    }
}
