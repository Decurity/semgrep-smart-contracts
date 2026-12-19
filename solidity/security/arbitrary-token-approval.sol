contract CurveSwap {
    function approveToken(address token, address spender, uint _amount) public returns (bool) {
        // ruleid: arbitrary-token-approval
        IERC20(token).safeApprove(spender, _amount);
        return true;
    }
    function approveOwner(address token, address spender, uint _amount) public onlyOwner returns (bool) {
        // ok: arbitrary-token-approval
        IERC20(token).safeApprove(spender, _amount);
        return true;
    }
    function approveChecked(address token, address spender, uint _amount) external {
        require(msg.sender == admin, "!admin");
        // ok: arbitrary-token-approval
        IERC20(token).approve(spender, _amount);
    }
    function swap(address token, uint amount) external {
        // ok: arbitrary-token-approval
        IERC20(token).approve(address(router), amount);
    }
}
