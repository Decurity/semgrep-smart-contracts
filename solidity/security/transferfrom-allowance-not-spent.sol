contract Bad1 {
    uint256 private _value;
    // ruleid: transferfrom-allowance-not-spent
    function transferFrom(address from, address to, uint256 value) public returns (bool) {
        _transfer(from, to, value);
        _spendAllowance(from, msg.sender, _value);
        return true;
    }
}
contract Bad2 {
    // ruleid: transferfrom-allowance-not-spent
    function transferFrom(address sender, address recipient, uint256 amount) external returns (bool) {
        _balances[sender] -= amount;
        _balances[recipient] += amount;
        return true;
    }
}
contract Good {
    // ok: transferfrom-allowance-not-spent
    function transferFrom(address from, address to, uint256 value) public returns (bool) {
        _spendAllowance(from, msg.sender, value);
        _transfer(from, to, value);
        return true;
    }
}
contract Good2 {
    // ok: transferfrom-allowance-not-spent
    function transferFrom(address from, address to, uint256 value) public returns (bool) {
        _allowances[from][msg.sender] -= value;
        _transfer(from, to, value);
        return true;
    }
}
contract Bad3 {
    // ruleid: transferfrom-allowance-not-spent
    function transferFrom(address from, address to, uint256 value) public returns (bool) {
        _transfer(from, to, value);
        _allowed[msg.sender][to] = _allowed[msg.sender][to].sub(value);
        return true;
    }
}
