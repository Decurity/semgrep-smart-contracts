contract Chamber {
    mapping(address => bool) public whitelisted;

    struct Route { address router; address tokenIn; bytes data; }

    function _call(uint256 value, bytes memory data) internal returns (bytes memory) {
        (address callee, bytes memory callData, bool useValue) = abi.decode(data, (address, bytes, bool));
        // ruleid: call-target-decoded-from-bytes
        (bool success, bytes memory returnData) = callee.call{value: value}(callData);
        require(success, "call failed");
        return returnData;
    }

    function _swapGenericRoute(bytes memory data) internal {
        Route memory params = abi.decode(data, (Route));
        // ruleid: call-target-decoded-from-bytes
        (bool success,) = params.router.call(params.data);
        require(success);
    }

    function _exec(bytes calldata data) internal {
        (bytes memory payload, address target) = abi.decode(data, (bytes, address));
        // ruleid: call-target-decoded-from-bytes
        target.functionCall(payload);
    }

    function _callAllowed(bytes memory data) internal {
        (address callee, bytes memory callData) = abi.decode(data, (address, bytes));
        require(whitelisted[callee], "not allowed");
        // ok: call-target-decoded-from-bytes
        (bool success,) = callee.call(callData);
        require(success);
    }

    function _routeAllowed(bytes memory data) internal {
        Route memory params = abi.decode(data, (Route));
        require(whitelisted[params.router]);
        // ok: call-target-decoded-from-bytes
        (bool success,) = params.router.call(params.data);
        require(success);
    }

    mapping(address => bool) public blacklisted;

    function _callBlocklist(bytes memory data) internal {
        (address callee, bytes memory callData) = abi.decode(data, (address, bytes));
        require(!blacklisted[callee], "can't call");
        // ruleid: call-target-decoded-from-bytes
        (bool success,) = callee.call(callData);
        require(success);
    }

    function _sendEth(bytes memory data) internal {
        (address to, uint256 amount) = abi.decode(data, (address, uint256));
        // ok: call-target-decoded-from-bytes
        (bool success,) = to.call{value: amount}("");
        require(success);
    }

    function _fixedTarget(address router, bytes memory data) internal {
        (uint256 amount, bytes memory callData) = abi.decode(data, (uint256, bytes));
        // ok: call-target-decoded-from-bytes
        (bool success,) = router.call(callData);
        require(success);
    }
}
