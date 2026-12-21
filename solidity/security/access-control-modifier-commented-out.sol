contract Token {
    address public uniswapPair;
    mapping(address => bool) public swapPairs;

    // ruleid: access-control-modifier-commented-out
    function changeRouterVersion(address newRouterAddress) public returns (address newPairAddress) { /*  onlyOwner
        */
        uniswapPair = newRouterAddress;
    }

    // ruleid: access-control-modifier-commented-out
    function setSwapPairs(address _address) public { //onlyOwner
        swapPairs[_address] = true;
    }

    // ruleid: access-control-modifier-commented-out
    function setFee(uint256 fee) external /* onlyOwner */ {
        _fee = fee;
    }

    // ok: access-control-modifier-commented-out
    function setFee2(uint256 fee) external onlyOwner { // onlyOwner can change the fee
        _fee = fee;
    }

    // ok: access-control-modifier-commented-out
    function setFee3(uint256 fee) external onlyOwner {
        _fee = fee;
    }

    // ok: access-control-modifier-commented-out
    function deposit(uint256 amount) external { // anyone can deposit
        balances[msg.sender] += amount;
    }

    // ruleid: access-control-modifier-commented-out
    function setPairs(address _address) public { //onlyOwner {
        swapPairs[_address] = true;
    }

    // ok: access-control-modifier-commented-out
    function _update(uint256 v) internal { //onlyOwner {
        _fee = v;
    }

    // ok: access-control-modifier-commented-out
    function rebalance() public { //nonReentrant {
        _fee = 0;
    }
}
