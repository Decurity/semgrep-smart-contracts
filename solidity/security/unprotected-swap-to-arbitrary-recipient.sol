contract Pledge {
    address public _token;
    address public _USDT;
    IRouter public _swapRouter;

    // ruleid: unprotected-swap-to-arbitrary-recipient
    function swapTokenU(uint256 amount, address _target) public {
        IERC20(_token).approve(address(_swapRouter), type(uint256).max);
        address[] memory path = new address[](2);
        path[0] = _token;
        path[1] = _USDT;
        _swapRouter.swapExactTokensForTokensSupportingFeeOnTransferTokens(amount, 0, path, _target, block.timestamp);
    }

    // ok: unprotected-swap-to-arbitrary-recipient
    function swapTokenOwner(uint256 amount, address _target) public onlyOwner {
        address[] memory path = new address[](2);
        path[0] = _token;
        path[1] = _USDT;
        _swapRouter.swapExactTokensForTokens(amount, 0, path, _target, block.timestamp);
    }

    // ok: unprotected-swap-to-arbitrary-recipient
    function zap(uint256 amount, address to) external {
        IERC20(_token).transferFrom(msg.sender, address(this), amount);
        address[] memory path = new address[](2);
        path[0] = _token;
        path[1] = _USDT;
        _swapRouter.swapExactTokensForTokens(amount, 0, path, to, block.timestamp);
    }

    // ok: unprotected-swap-to-arbitrary-recipient
    function swapToTreasury(uint256 amount, address hint) external {
        address[] memory path = new address[](2);
        path[0] = _token;
        path[1] = _USDT;
        _swapRouter.swapExactTokensForTokens(amount, 0, path, address(this), block.timestamp);
    }
}
