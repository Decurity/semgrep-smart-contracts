contract Bankroll {
    IERC20 public token;
    address public router;
    uint256 public totalDeposits;

    // ruleid: transferfrom-from-arbitrary-address
    function buyFor(address _customerAddress, uint256 buy_amount) public returns (uint256) {
        require(token.transferFrom(_customerAddress, address(this), buy_amount));
        totalDeposits += buy_amount;
        return purchaseTokens(_customerAddress, buy_amount);
    }

    // ruleid: transferfrom-from-arbitrary-address
    function depositFor(address user, uint256 amount) external {
        token.safeTransferFrom(user, address(this), amount);
        totalDeposits += amount;
    }

    // ok: transferfrom-from-arbitrary-address
    function buy(uint256 buy_amount) public returns (uint256) {
        require(token.transferFrom(msg.sender, address(this), buy_amount));
        return purchaseTokens(msg.sender, buy_amount);
    }

    // ok: transferfrom-from-arbitrary-address
    function depositFrom(address user, uint256 amount) external {
        require(msg.sender == router, "only router");
        token.safeTransferFrom(user, address(this), amount);
    }

    // ok: transferfrom-from-arbitrary-address
    function depositOnBehalf(address user, uint256 amount) external onlyRouter {
        token.safeTransferFrom(user, address(this), amount);
    }

    // ok: transferfrom-from-arbitrary-address
    function depositTo(address receiver, uint256 amount) external {
        token.safeTransferFrom(msg.sender, address(this), amount);
        balances[receiver] += amount;
    }
}
