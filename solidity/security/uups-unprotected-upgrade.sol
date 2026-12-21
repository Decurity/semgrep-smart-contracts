contract A is UUPSUpgradeable {
    // ruleid: uups-unprotected-upgrade
    function _authorizeUpgrade(address newImplementation) internal override {}

    // ruleid: uups-unprotected-upgrade
    function upgradeTo(address impl) external {
        _setImplementation(impl);
    }
}
contract B is UUPSUpgradeable {
    // ok: uups-unprotected-upgrade
    function _authorizeUpgrade(address) internal override onlyOwner {}
    // ok: uups-unprotected-upgrade
    function _authorizeUpgrade(address, uint256) internal override onlyRole(UPGRADER_ROLE) {}
    // ok: uups-unprotected-upgrade
    function _authorizeUpgrade(address a, bytes memory) internal override {
        require(msg.sender == admin, "!admin");
    }
    // ok: uups-unprotected-upgrade
    function _authorizeUpgrade(address a, bool) internal override {
        _checkOwner();
    }
    // ok: uups-unprotected-upgrade
    function upgradeTo(address impl) external ifAdmin {
        _upgradeTo(impl);
    }

    // ruleid: uups-unprotected-upgrade
    function upgradeToAndCall(address impl, bytes calldata data) external payable {
        _setImplementation(impl);
    }

    // ok: uups-unprotected-upgrade
    function upgradeToAndCall(address impl, bytes memory data) public payable onlyProxyAdmin {
        _setImplementation(impl);
    }
}
