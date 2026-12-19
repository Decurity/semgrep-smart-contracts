contract Token is ERC20 {
    address public pair;
    address public uniswapV2Pair;
    mapping(address => uint256) _balances;

    function _takeSellFee(uint256 amount) internal {
        uint256 burnAmount = balanceOf(pair) * sellPairBurnRate / 10000;
        _burn(pair, burnAmount);
        // ruleid: burn-from-pair-and-sync
        IPancakePair(pair).sync();
    }

    function _executeAccumulatedBurn() internal {
        super._update(uniswapV2Pair, deadWallet, actualBurn);
        // ruleid: burn-from-pair-and-sync
        IUniswapV2Pair(uniswapV2Pair).sync();
    }

    function deflate() public {
        _balances[pair] -= amount;
        _balances[DEAD] += amount;
        // ruleid: burn-from-pair-and-sync
        IUniswapV2Pair(pair).sync();
    }

    function ok1(address to, uint256 amount) internal {
        _burn(msg.sender, amount);
        // ok: burn-from-pair-and-sync
        IUniswapV2Pair(pair).sync();
    }

    function ok2(uint256 amount) internal {
        _transfer(address(this), pair, amount);
        // ok: burn-from-pair-and-sync
        IUniswapV2Pair(pair).sync();
    }
}
