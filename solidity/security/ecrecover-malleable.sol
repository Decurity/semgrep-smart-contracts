contract Kek {
    mapping (bytes => bool) lulz;
    mapping (uint256 => mapping(bytes => bool)) lulz2;
    address signer;

    // ruleid: ecrecover-malleable
    function dosmthBySig(uint lul, bytes sig) public {
        require(!lulz[sig], "Rate::delegateBySig: invalid signature");
        bytes32 msg = keccak256(abi.encodePacked(amount, msg.sender));
        require(recoverSigner(msg, sig) == signer);
        lulz[sig] = true;
        return;
    }

    // ruleid: ecrecover-malleable
    function dosmthBySig2(uint lul, bytes sig) public {
        require(!lulz[sig], "Rate::delegateBySig: invalid signature");
        bytes32 msg = keccak256(abi.encodePacked(amount, msg.sender));
        require(recoverSigner(msg, sig) == signer);
        lulz2[lul][sig] = true;
        return;
    }

    function recoverSigner(bytes32 ethSignedMessage, bytes memory signature) internal pure returns (address) {
        (bytes32 r, bytes32 s, uint8 v) = splitSignature(signature);
        return ecrecover(ethSignedMessage, v, r, s);
    }

    // ok: ecrecover-malleable
    function dosmthBySig3(uint lul, bytes sig) public {
        require(!lulz[sig], "Rate::delegateBySig: invalid signature");
        bytes32 msg = keccak256(abi.encodePacked(amount, msg.sender));
        require(recoverSigner(msg, sig) == signer);
        //lulz[sig] = true;
        return;
    }

    // ruleid: ecrecover-malleable
    function claim(uint256 amount, bytes calldata signature) external {
        require(!lulz[signature], "used");
        require(recoverSigner(keccak256(abi.encodePacked(amount, msg.sender)), signature) == signer);
        lulz[signature] = true;
    }

    // ok: ecrecover-malleable
    function claim2(uint256 amount, uint256 nonce, bytes memory signature) external {
        bytes32 h = keccak256(abi.encodePacked(amount, nonce, msg.sender));
        require(!used[h], "used");
        require(recoverSigner(h, signature) == signer);
        used[h] = true;
    }
}
