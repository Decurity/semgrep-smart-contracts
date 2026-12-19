contract Token {
    // ruleid: ecrecover-zero-address-not-checked
    function registerChains(bytes32 h, uint8 v, bytes32 r, bytes32 s) external {
        require(ecrecover(h, v, r, s) == owner(), "bad sig");
        registered = true;
    }
    // ruleid: ecrecover-zero-address-not-checked
    function recoverSigner(bytes32 h, uint8 v, bytes32 r, bytes32 s) internal pure returns (address) {
        return ecrecover(h, v, r, s);
    }
    // ok: ecrecover-zero-address-not-checked
    function good(bytes32 h, uint8 v, bytes32 r, bytes32 s) external {
        address signer = ecrecover(h, v, r, s);
        require(signer != address(0) && signer == owner(), "bad sig");
    }
    // ok: ecrecover-zero-address-not-checked
    function noSig(uint256 x) external {
        total += x;
    }
}
