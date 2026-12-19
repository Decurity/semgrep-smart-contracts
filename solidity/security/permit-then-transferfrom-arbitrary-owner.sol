contract Router {
    function anySwapOutUnderlyingWithPermit(address from, address token, address to, uint amount, uint deadline, uint8 v, bytes32 r, bytes32 s, uint toChainID) external {
        address _underlying = AnyswapV1ERC20(token).underlying();
        IERC20(_underlying).permit(from, address(this), amount, deadline, v, r, s);
        // ruleid: permit-then-transferfrom-arbitrary-owner
        TransferHelper.safeTransferFrom(_underlying, from, token, amount);
    }
    function depositWithPermit(address owner, uint amount, uint deadline, uint8 v, bytes32 r, bytes32 s) external {
        token.permit(owner, address(this), amount, deadline, v, r, s);
        // ruleid: permit-then-transferfrom-arbitrary-owner
        token.safeTransferFrom(owner, address(this), amount);
    }
    function ok1(uint amount, uint deadline, uint8 v, bytes32 r, bytes32 s) external {
        token.permit(msg.sender, address(this), amount, deadline, v, r, s);
        // ok: permit-then-transferfrom-arbitrary-owner
        token.safeTransferFrom(msg.sender, address(this), amount);
    }
    function ok2(address owner, uint amount, uint deadline, uint8 v, bytes32 r, bytes32 s) external {
        require(owner == msg.sender, "!owner");
        token.permit(owner, address(this), amount, deadline, v, r, s);
        // ok: permit-then-transferfrom-arbitrary-owner
        token.safeTransferFrom(owner, address(this), amount);
    }
}
