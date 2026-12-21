contract Bot {
    // ruleid: flash-loan-callback-not-protected
    function receiveFlashLoan(IERC20[] memory tokens, uint256[] memory amounts, uint256[] memory fees, bytes memory userData) external {
        (address pool, uint256 amt) = abi.decode(userData, (address, uint256));
        IPool(pool).swap(amt);
    }

    // ruleid: flash-loan-callback-not-protected
    function executeOperation(address asset, uint256 amount, uint256 premium, address initiator, bytes calldata params) external returns (bool) {
        _doSwaps(params);
        IERC20(asset).approve(address(POOL), amount + premium);
        return true;
    }

    // ruleid: flash-loan-callback-not-protected
    function unlockCallback(bytes calldata data) external returns (bytes memory) {
        return _settle(data);
    }

    // ruleid: flash-loan-callback-not-protected
    function pancakeV3SwapCallback(int256 a0, int256 a1, bytes calldata data) external {
        IERC20(token).transfer(abi.decode(data, (address)), uint256(a0));
    }
}
contract Good {
    // ok: flash-loan-callback-not-protected
    function receiveFlashLoan(IERC20[] memory tokens, uint256[] memory amounts, uint256[] memory fees, bytes memory userData) external {
        require(msg.sender == address(vault), "!vault");
        _go(userData);
    }
    // ok: flash-loan-callback-not-protected
    function executeOperation(address asset, uint256 amount, uint256 premium, address initiator, bytes calldata params) external returns (bool) {
        if (msg.sender != address(POOL) || initiator != address(this)) revert Unauthorized();
        return true;
    }
    // ok: flash-loan-callback-not-protected
    function unlockCallback(bytes calldata data) external onlyPoolManager returns (bytes memory) {
        return _settle(data);
    }
    // ok: flash-loan-callback-not-protected
    function onFlashLoan(address i, address t, uint256 a, uint256 f, bytes calldata d) external returns (bytes32) {
        _checkLender();
        return OK;
    }

    // ruleid: flash-loan-callback-not-protected
    function pancakeCall(address sender, uint256 amount0, uint256 amount1, bytes calldata data) external payable {
        (address pool, uint256 amt) = abi.decode(data, (address, uint256));
        IERC20(pool).transfer(pool, amt);
    }
}
