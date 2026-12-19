contract MasterChef {
    address public trustedForwarder;
    address public router;
    // ruleid: unprotected-privileged-setter
    function setTrustedForwarder(address _trustedForwarder) external {
        trustedForwarder = _trustedForwarder;
    }
    // ruleid: unprotected-privileged-setter
    function changeRouterVersion(address newRouter) public /* onlyOwner */ {
        router = newRouter;
    }
    // ok: unprotected-privileged-setter
    function setRouter(address newRouter) public onlyOwner {
        router = newRouter;
    }
    // ok: unprotected-privileged-setter
    function setOperator(address op) external {
        require(msg.sender == owner, "!owner");
        operator = op;
    }
    // ok: unprotected-privileged-setter
    function setFeeReceiver(address r) external {
        _checkOwner();
        feeReceiver = r;
    }
    // ok: unprotected-privileged-setter
    function setRouterInternal(address newRouter) internal {
        router = newRouter;
    }
}
