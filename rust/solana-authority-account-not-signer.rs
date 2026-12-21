use anchor_lang::prelude::*;

#[derive(Accounts)]
pub struct LogMessage<'info> {
    // ruleid: solana-authority-account-not-signer
    authority: AccountInfo<'info>,
}

#[derive(Accounts)]
pub struct Withdraw<'info> {
    #[account(mut)]
    pub vault: Account<'info, Vault>,
    /// CHECK: the vault admin
    #[account(mut)]
    // ruleid: solana-authority-account-not-signer
    pub admin: UncheckedAccount<'info>,
    // ruleid: solana-authority-account-not-signer
    pub fee_authority: AccountInfo<'info>,
}

#[derive(Accounts)]
pub struct Secure<'info> {
    // ok: solana-authority-account-not-signer
    pub authority: Signer<'info>,
    #[account(signer)]
    // ok: solana-authority-account-not-signer
    pub admin: AccountInfo<'info>,
    /// CHECK: PDA signer
    #[account(seeds = [b"vault"], bump)]
    // ok: solana-authority-account-not-signer
    pub vault_authority: UncheckedAccount<'info>,
    /// CHECK: checked against the config
    #[account(address = config.admin)]
    // ok: solana-authority-account-not-signer
    pub owner: UncheckedAccount<'info>,
    // ok: solana-authority-account-not-signer
    pub token_account: AccountInfo<'info>,
}
