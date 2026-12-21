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

    // ruleid: unprotected-privileged-setter
    function setTrustedForwarder2(address _trustedForwarder) external {
        require(_trustedForwarder != address(0));
        trustedForwarder = _trustedForwarder;
    }

    // ruleid: unprotected-privileged-setter
    function set(address payable _address) external {
        withdrawAddress = _address;
    }

    // ok: unprotected-privileged-setter
    function setRouter2(address _router) external {
        require(_router != address(0) && admins[tx.origin], "forbidden");
        router = _router;
    }

    // ok: unprotected-privileged-setter
    function setReferrer(address _referrer) external {
        referrer = _referrer;
    }

    // ok: unprotected-privileged-setter
    function setOracle2(address _oracle) external {
        require(initialized == false, "already set");
        oracle = _oracle;
    }
}
