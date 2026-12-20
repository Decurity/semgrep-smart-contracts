contract Token is ERC20 {
    // ruleid: unprotected-mint
    function mint(address to, uint256 amount) external {
        _mint(to, amount);
    }
    // ruleid: unprotected-mint
    function mintTo(address to, uint256 amount) public {
        _balances[to] += amount;
        _totalSupply += amount;
    }
    // ok: unprotected-mint
    function mint(address to, uint256 amount, uint8 x) external onlyOwner {
        _mint(to, amount);
    }
    // ok: unprotected-mint
    function mint(uint256 amount) external {
        require(msg.sender == minter, "!minter");
        _mint(msg.sender, amount);
    }
    // ok: unprotected-mint
    function mint(uint256 amount, address to) external payable {
        _mint(to, msg.value * rate);
    }
    // ok: unprotected-mint
    function mint(address to, uint256 amount, bool y) external {
        underlying.safeTransferFrom(to, address(this), amount);
        _mint(to, amount);
    }
    // ruleid: unprotected-mint
    function mint() public returns (bool) {
        _mint(msg.sender, 100000000000000000);
        return true;
    }
    // ok: unprotected-mint
    function mint(uint256 shares) external {
        asset.safeTransferFrom(msg.sender, address(this), shares);
        _mint(msg.sender, shares);
    }
    // ok: unprotected-mint
    function mintOnce() external {
        require(!claimed[msg.sender], "claimed");
        claimed[msg.sender] = true;
        _mint(msg.sender, 1e18);
    }
}
