contract Staking {
    address public admin;
    bytes32 public root;

    function owner() public view returns (address) { return admin; }

    function updateMerkleRoot(bytes32 newRoot) external {
        // ruleid: always-true-sender-check
        require((msg.sender != owner() || msg.sender != address(0xc2F394a45e994bc81EfF678bDE9172e10f7c8ddc)), "Not authorized");
        root = newRoot;
    }

    function setRoot(bytes32 newRoot) external {
        // ruleid: always-true-sender-check
        if (_msgSender() != admin || _msgSender() != owner()) revert();
        root = newRoot;
    }

    function setRoot2(bytes32 newRoot, address keeper) external {
        // ruleid: always-true-sender-check
        require(admin != msg.sender || keeper != msg.sender || newRoot != 0);
        root = newRoot;
    }

    function good(bytes32 newRoot) external {
        // ok: always-true-sender-check
        require(msg.sender == owner() || msg.sender == admin, "Not authorized");
        root = newRoot;
    }

    function good2(bytes32 newRoot) external {
        // ok: always-true-sender-check
        if (msg.sender != owner() && msg.sender != admin) revert();
        root = newRoot;
    }

    function good3(bytes32 newRoot, address a) external {
        // ok: always-true-sender-check
        require(msg.sender != a || newRoot != 0);
        root = newRoot;
    }

    function _msgSender() internal view returns (address) { return msg.sender; }
}
