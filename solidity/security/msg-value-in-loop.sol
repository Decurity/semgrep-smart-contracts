contract Multi {
    function buyMany(address[] calldata to) external payable {
        for (uint256 i = 0; i < to.length; i++) {
            // ruleid: msg-value-in-loop
            credits[to[i]] += msg.value;
        }
    }
    function ok(address[] calldata to) external payable {
        // ok: msg-value-in-loop
        uint256 each = msg.value / to.length;
        for (uint256 i = 0; i < to.length; i++) {
            credits[to[i]] += each;
        }
    }
}
