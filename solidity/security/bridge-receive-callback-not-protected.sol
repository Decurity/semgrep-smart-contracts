contract OFT {
    address public endpoint;
    mapping(address => uint256) public balances;

    // ruleid: bridge-receive-callback-not-protected
    function nonblockingLzReceive1(uint16 _srcChainId, address _srcAddress, uint256 _nonce, bytes memory _payload) public virtual override {
        _creditTo(_srcChainId, _srcAddress, _nonce);
    }

    // ruleid: bridge-receive-callback-not-protected
    function sgReceive(uint16, bytes memory, uint256, address token, uint256 amountLD, bytes memory payload) external {
        address to = abi.decode(payload, (address));
        balances[to] += amountLD;
    }

    // ruleid: bridge-receive-callback-not-protected
    function xReceive(bytes32 transferId, uint256 amount, address asset, address originSender, uint32 origin, bytes memory callData) external payable returns (bytes memory) {
        address to = abi.decode(callData, (address));
        balances[to] += amount;
    }

    // ok: bridge-receive-callback-not-protected
    function lzReceive(uint16 _srcChainId, bytes calldata _srcAddress, uint64 _nonce, bytes calldata _payload) public virtual override {
        require(msg.sender == endpoint, "LzApp: invalid endpoint caller");
        _blockingLzReceive(_srcChainId, _srcAddress, _nonce, _payload);
    }

    // ok: bridge-receive-callback-not-protected
    function ccipReceive(Client.Any2EVMMessage calldata message) external override onlyRouter {
        _ccipReceive(message);
    }

    // ok: bridge-receive-callback-not-protected
    function anyExecute(bytes calldata data) external returns (bool success, bytes memory result) {
        _onlyExecutor();
        (address to, uint256 amount) = abi.decode(data, (address, uint256));
        balances[to] += amount;
    }

    // ok: bridge-receive-callback-not-protected
    function nonblockingLzReceive(uint16, bytes memory, uint64, bytes memory) public virtual {}

    // ok: bridge-receive-callback-not-protected
    function _nonblockingLzReceive(uint16 _srcChainId, bytes memory _srcAddress, uint64 _nonce, bytes memory _payload) internal virtual override {
        _creditTo(_srcChainId, _srcAddress, _nonce);
    }

    // ok: bridge-receive-callback-not-protected
    function sgReceive(uint16, bytes memory, uint256, address token, uint256 amountLD) external payable onlyStargate {
        balances[token] += amountLD;
    }
}
