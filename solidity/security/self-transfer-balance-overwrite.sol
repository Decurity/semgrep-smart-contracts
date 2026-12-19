contract GPU {
    function _transfer(address sender, address recipient, uint256 amount) internal {
        // ruleid: self-transfer-balance-overwrite
        uint256 senderAmount = _balances[sender];
        uint256 recipientAmount = _balances[recipient];
        require(senderAmount >= amount, "exceeds balance");
        _balances[sender] = senderAmount - amount;
        _balances[recipient] = recipientAmount + amount;
    }
    function _transferOk(address sender, address recipient, uint256 amount) internal {
        require(sender != recipient, "self");
        // ok: self-transfer-balance-overwrite
        uint256 senderAmount = _balances[sender];
        uint256 recipientAmount = _balances[recipient];
        _balances[sender] = senderAmount - amount;
        _balances[recipient] = recipientAmount + amount;
    }
    function _transferOk2(address sender, address recipient, uint256 amount) internal {
        // ok: self-transfer-balance-overwrite
        uint256 senderAmount = _balances[sender];
        _balances[sender] = senderAmount - amount;
        _balances[recipient] += amount;
    }
}
