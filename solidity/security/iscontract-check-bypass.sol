contract Game {
    modifier onlyEOA() {
        // ruleid: iscontract-check-bypass
        require(!Address.isContract(msg.sender), "EOA only");
        _;
    }
    function invest() external {
        // ruleid: iscontract-check-bypass
        require(!isContract(msg.sender), "no contract");
        // ruleid: iscontract-check-bypass
        require(msg.sender.code.length == 0, "no contract");
        // ok: iscontract-check-bypass
        require(Address.isContract(token), "not a contract");
        // ok: iscontract-check-bypass
        if (isOwner(msg.sender)) { run(); }
    }
}
