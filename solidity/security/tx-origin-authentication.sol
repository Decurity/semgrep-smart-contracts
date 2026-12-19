contract XNFT {
    function withdraw(uint256 orderId) external {
        // ruleid: tx-origin-authentication
        require(tx.origin == _order.pledger, "you are not pledgor");
        // ruleid: tx-origin-authentication
        require(owner == tx.origin, "!owner");
        // ok: tx-origin-authentication
        require(tx.origin == msg.sender, "no contracts");
        // ok: tx-origin-authentication
        require(msg.sender == owner, "!owner");
    }
}
