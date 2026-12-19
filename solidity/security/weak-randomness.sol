contract Lottery {
    function draw() external {
        // ruleid: weak-randomness
        uint256 r = uint256(keccak256(abi.encodePacked(block.timestamp, msg.sender, nonce))) % 10000;
        // ruleid: weak-randomness
        uint256 seed = uint256(keccak256(abi.encode(block.prevrandao, blockhash(block.number - 1))));
        // ruleid: weak-randomness
        uint w = uint(keccak256(now, msg.sender)) % 1000;
        // ruleid: weak-randomness
        uint256 idx = block.prevrandao % players.length;
        // ok: weak-randomness
        uint256 epochStart = block.timestamp - (block.timestamp % INTERVAL);
        // ok: weak-randomness
        uint256 slot = uint256(keccak256(abi.encodePacked(user, id))) % 100;
        // ok: weak-randomness
        bytes32 h = keccak256(abi.encodePacked(block.timestamp, user));
        // ok: weak-randomness
        uint256 random = uint256(keccak256(abi.encode(vrfResult, i)));
    }
}
