contract T {
    // ruleid: permit-without-signature-check
    function permit(address owner, address spender, uint256 value, uint256 deadline, uint8 v, bytes32 r, bytes32 s) external {
        require(deadline >= block.timestamp, "expired");
        _allowances[owner][spender] = value;
        emit Approval(owner, spender, value);
    }
}
contract G {
    // ok: permit-without-signature-check
    function permit(address owner, address spender, uint256 value, uint256 deadline, uint8 v, bytes32 r, bytes32 s) external {
        bytes32 digest = _hashTypedDataV4(keccak256(abi.encode(PERMIT_TYPEHASH, owner, spender, value, nonces[owner]++, deadline)));
        address signer = ecrecover(digest, v, r, s);
        require(signer != address(0) && signer == owner, "bad sig");
        _approve(owner, spender, value);
    }
    // ok: permit-without-signature-check
    function permit(address owner, address spender, uint256 value, uint256 deadline, uint8 v, bytes32 r, bytes32 s) public override {
        token.permit(owner, spender, value, deadline, v, r, s);
    }
}
