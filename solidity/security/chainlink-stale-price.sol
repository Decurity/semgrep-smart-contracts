contract Oracle {
    function bad1() external view returns (uint256) {
        // ruleid: chainlink-stale-price
        (, int256 answer, , , ) = feed.latestRoundData();
        return uint256(answer);
    }
    function bad2() external view returns (int256) {
        // ruleid: chainlink-stale-price
        return feed.latestAnswer();
    }
    function good() external view returns (uint256) {
        // ok: chainlink-stale-price
        (, int256 answer, , uint256 updatedAt, ) = feed.latestRoundData();
        require(answer > 0 && block.timestamp - updatedAt <= HEARTBEAT, "stale");
        return uint256(answer);
    }
}
