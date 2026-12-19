contract Calc {
    function f(uint256 amount, uint256 total, uint256 reward) external pure returns (uint256) {
        // ruleid: divide-before-multiply
        uint256 a = (amount / total) * reward;
        // ruleid: divide-before-multiply
        uint256 b = amount.div(total).mul(reward);
        // ok: divide-before-multiply
        uint256 c = amount * reward / total;
        // ok: divide-before-multiply
        uint256 d = (amount / 1e18) * 1e18;
        return a + b + c + d;
    }
}
