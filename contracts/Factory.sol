// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

import "./Pool.sol";

contract Factory {
    struct PoolData {
        address poolAddr;
        address token1;
        address token2;
        uint reserveIn;
        uint reserveOut;
    }

    mapping(bytes32 => PoolData) internal pools;
    address[] public poolsAddr;

    address public    GERDA;
    address public  KRENDEL;
    address public  RTK;
    address public  PROFI;

    constructor(
        address _GERDA,
        address _KRENDEL,
        address _RTK,
        address _PROFI
    ) {
        GERDA = _GERDA;
        KRENDEL = _KRENDEL;
        RTK = _RTK;
        PROFI = _PROFI;
    }

    function createPool(
        address _token1,
        address _token2,
        address _lpToken,
        uint _reserveIn,
        uint _reserveOut
    ) external returns (address poolAddr) {
        Pool newPool = new Pool(
            msg.sender,
            _token1,
            _token2,
            _lpToken,
            _reserveIn,
            _reserveOut
        );
        poolAddr = address(newPool);
        bytes32 key = keccak256(abi.encodePacked(_token1, _token2));
        pools[key] = PoolData({
            poolAddr: poolAddr,
            token1: _token1,
            token2: _token2,
            reserveIn: _reserveIn,
            reserveOut: _reserveOut
        });
        poolsAddr.push(poolAddr);
        return poolAddr;
    }

    function getPoolByTokens(
        address token1,
        address token2
    ) external view returns (PoolData memory) {
        bytes32 key = keccak256(abi.encodePacked(token1, token2));
        return pools[key];
    }
}
