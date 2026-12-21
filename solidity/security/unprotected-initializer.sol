contract Vault {
    address public owner;
    address public asset;
    bool private initialized;

    // ruleid: unprotected-initializer
    function initialize(address _owner, address _asset) external {
        owner = _owner;
        asset = _asset;
    }

    // ruleid: unprotected-initializer
    function init(address admin) public {
        _grantRole(DEFAULT_ADMIN_ROLE, admin);
    }
}

contract Safe1 {
    // ok: unprotected-initializer
    function initialize(address _owner) external initializer {
        owner = _owner;
    }

    // ok: unprotected-initializer
    function initializeV2(address _owner) external reinitializer(2) {
        owner = _owner;
    }

    // ok: unprotected-initializer
    function init(address _owner) external {
        require(!initialized, "already");
        initialized = true;
        owner = _owner;
    }

    // ok: unprotected-initializer
    function initialize(address _owner, uint256 x) external {
        if (initialized) revert AlreadyInitialized();
        initialized = true;
        owner = _owner;
    }

    // ok: unprotected-initializer
    function setup(address _owner) external {
        require(msg.sender == factory, "forbidden");
        owner = _owner;
    }

    // ok: unprotected-initializer
    function initialize(address _owner, bytes calldata) external {
        _checkOwner();
        owner = _owner;
    }

    // ok: unprotected-initializer
    function initialize(uint256 fee) internal {
        owner = msg.sender;
    }

    // ruleid: unprotected-initializer
    function init(address initToken, uint256 initPeriods) public {
        token = initToken;
        periods = initPeriods;
        owner = _msgSender();
    }

    // ruleid: unprotected-initializer
    function initialize(address _dexRouter) public {
        initializeOwner(msg.sender);
        router = _dexRouter;
    }

    // ok: unprotected-initializer
    function initialize(uint256 fee_) public {
        require(!initialized, "already");
        initialized = true;
        owner = msg.sender;
    }

    // ok: unprotected-initializer
    function initStats(uint256 fee_) public {
        lastCaller = msg.sender;
    }

    // ruleid: unprotected-initializer
    function initialize(address _owner, address _weth) external payable {
        owner = _owner;
        weth = _weth;
    }

    // ok: unprotected-initializer
    function initialize(address _owner, bytes32 salt) external payable initializer {
        owner = _owner;
    }
}
