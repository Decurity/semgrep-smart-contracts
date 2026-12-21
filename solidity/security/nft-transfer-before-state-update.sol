contract NftStake {
    IERC721 public nft;
    IERC20 public rewardToken;
    mapping(uint256 => Stake) public stakes;
    mapping(address => uint256) public staked;

    function withdrawNft(uint256 tokenId) public {
        require(stakes[tokenId].owner == msg.sender, "Not owner");
        uint256 amount = stakes[tokenId].amount;
        // ruleid: nft-transfer-before-state-update
        nft.safeTransferFrom(address(this), msg.sender, tokenId);
        rewardToken.safeTransfer(msg.sender, amount);
        stakes[tokenId].amount = 0;
    }

    function withdraw(uint256 tokenId) external whenNotPaused {
        require(stakes[tokenId].owner == msg.sender, "Not owner");
        // ruleid: nft-transfer-before-state-update
        nft.safeTransferFrom(address(this), msg.sender, tokenId);
        rewardToken.transfer(msg.sender, carry);
        _removeStake(tokenId);
    }

    function claim1155(address claimer, uint256 artId) external {
        require(eligible[claimer], "not eligible");
        // ruleid: nft-transfer-before-state-update
        nft1155.safeTransferFrom(address(this), claimer, artId, 1, "");
        eligible[claimer] = false;
    }

    function withdrawGuarded(uint256 tokenId) external nonReentrant {
        require(stakes[tokenId].owner == msg.sender, "Not owner");
        // ok: nft-transfer-before-state-update
        nft.safeTransferFrom(address(this), msg.sender, tokenId);
        delete stakes[tokenId];
    }

    function withdrawCei(uint256 tokenId) external {
        require(stakes[tokenId].owner == msg.sender, "Not owner");
        delete stakes[tokenId];
        staked[msg.sender] -= 1;
        // ok: nft-transfer-before-state-update
        nft.safeTransferFrom(address(this), msg.sender, tokenId);
    }

    function deposit(uint256 tokenId) external {
        // ok: nft-transfer-before-state-update
        nft.safeTransferFrom(msg.sender, address(this), tokenId);
        stakes[tokenId].owner = msg.sender;
    }
}
