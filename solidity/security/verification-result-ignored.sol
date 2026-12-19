contract W {
    function validate(bytes32 h, bytes calldata proof, bytes32[] calldata mp) external {
        // ruleid: verification-result-ignored
        _auth.verifyProof(h, proof);
        // ruleid: verification-result-ignored
        MerkleProof.verify(mp, root, h);
        // ruleid: verification-result-ignored
        SignatureChecker.isValidSignatureNow(signer, h, proof);
        // ok: verification-result-ignored
        require(_auth.verifyProof(h, proof), "bad proof");
        // ok: verification-result-ignored
        bool ok = MerkleProof.verify(mp, root, h);
        // ok: verification-result-ignored
        if (!SignatureChecker.isValidSignatureNow(signer, h, proof)) revert Bad();
        // ok: verification-result-ignored
        return verifier.verifyProof(h, proof);
    }
}
