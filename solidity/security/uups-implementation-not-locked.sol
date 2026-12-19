// ruleid: uups-implementation-not-locked
contract VaultV1 is Initializable, UUPSUpgradeable, OwnableUpgradeable {
    function initialize(address o) external initializer {
        __Ownable_init(o);
    }
    function _authorizeUpgrade(address) internal override onlyOwner {}
}

// ok: uups-implementation-not-locked
contract VaultV2 is Initializable, UUPSUpgradeable, OwnableUpgradeable {
    constructor() {
        _disableInitializers();
    }
    function initialize(address o) external initializer {
        __Ownable_init(o);
    }
    function _authorizeUpgrade(address) internal override onlyOwner {}
}

// ok: uups-implementation-not-locked
contract VaultV3 is Initializable, UUPSUpgradeable {
    constructor() initializer {}
    function _authorizeUpgrade(address) internal override {}
}
