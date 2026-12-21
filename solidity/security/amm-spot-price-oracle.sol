contract Vault {
    function getTokenPrice() public view returns (uint256) {
        // ruleid: amm-spot-price-oracle
        (uint112 r0, uint112 r1, ) = pair.getReserves();
        return uint256(r1) * 1e18 / r0;
    }

    function lpPrice() internal view returns (uint256) {
        // ruleid: amm-spot-price-oracle
        uint256 bal = usdt.balanceOf(address(uniswapV2Pair));
        return bal * 2 * 1e18 / lp.totalSupply();
    }

    function _currentPrice() internal view returns (uint256 p) {
        // ruleid: amm-spot-price-oracle
        (uint160 sqrtPriceX96, , , , , , ) = pool.slot0();
        p = uint256(sqrtPriceX96) * sqrtPriceX96 >> 192;
    }

    function getPrice(address token) external view returns (uint256) {
        // ok: amm-spot-price-oracle
        (, int256 answer, , uint256 updatedAt, ) = feed.latestRoundData();
        return uint256(answer);
    }

    function _usdtToA(uint256 usdtAmt) public view returns (uint256) {
        // ruleid: amm-spot-price-oracle
        uint[] memory amountOut = router.getAmountsOut(usdtAmt, path);
        return amountOut[2];
    }

    function addLiquidity(uint256 a) external {
        // ok: amm-spot-price-oracle
        (uint112 r0, uint112 r1, ) = pair.getReserves();
    }

    // ruleid: amm-spot-price-oracle
    function redeem(uint256 amount) external {
        address[] memory path = new address[](2);
        path[0] = address(token);
        path[1] = address(usdc);
        uint256[] memory a = router.getAmountsOut(amount, path);
        token.burnFrom(msg.sender, amount);
        usdc.transfer(msg.sender, a[1]);
    }

    // ok: amm-spot-price-oracle
    function sellForUsdc(uint256 amount) external {
        address[] memory path = new address[](2);
        path[0] = address(token);
        path[1] = address(usdc);
        uint256[] memory a = router.getAmountsOut(amount, path);
        router.swapExactTokensForTokens(amount, a[1] * 99 / 100, path, msg.sender, block.timestamp);
    }
}
