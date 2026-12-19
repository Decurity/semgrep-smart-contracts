contract Staking {
    mapping(uint256 => Stake) public stakes;
    mapping(address => mapping(uint256 => Stake)) public userStakes;

    function unstake(uint256 _stakeId) external {
        Stake memory userStake = stakes[_stakeId];
        require(!userStake.claimed, "claimed");
        // ruleid: memory-struct-not-persisted
        userStake.claimed = true;
        token.transfer(msg.sender, userStake.amount);
    }

    function claim(uint256 id) external {
        Stake memory s = userStakes[msg.sender][id];
        // ruleid: memory-struct-not-persisted
        s.pending -= pending;
        token.transfer(msg.sender, pending);
    }

    function good1(uint256 _stakeId) external {
        Stake storage userStake = stakes[_stakeId];
        // ok: memory-struct-not-persisted
        userStake.claimed = true;
    }

    function good2(uint256 _stakeId) external {
        Stake memory userStake = stakes[_stakeId];
        // ok: memory-struct-not-persisted
        userStake.claimed = true;
        stakes[_stakeId] = userStake;
    }

    function good3(uint256 _stakeId) external view returns (Stake memory) {
        Stake memory userStake = stakes[_stakeId];
        // ok: memory-struct-not-persisted
        userStake.amount = 0;
        return userStake;
    }

    function good4(uint256 _stakeId) external {
        Stake memory userStake = stakes[_stakeId];
        // ok: memory-struct-not-persisted
        userStake.amount = 0;
        _save(_stakeId, userStake);
    }
}
