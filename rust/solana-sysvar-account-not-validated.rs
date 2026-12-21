use anchor_lang::prelude::*;

#[derive(Accounts)]
pub struct CheckSysvarAddress<'info> {
    // ruleid: solana-sysvar-account-not-validated
    rent: AccountInfo<'info>,
    /// CHECK: instructions sysvar
    // ruleid: solana-sysvar-account-not-validated
    pub instructions: UncheckedAccount<'info>,
}

#[derive(Accounts)]
pub struct Secure<'info> {
    // ok: solana-sysvar-account-not-validated
    rent: Sysvar<'info, Rent>,
    /// CHECK: address is checked
    #[account(address = sysvar::instructions::ID)]
    // ok: solana-sysvar-account-not-validated
    pub instructions: UncheckedAccount<'info>,
    // ok: solana-sysvar-account-not-validated
    pub clock: Sysvar<'info, Clock>,
    // ok: solana-sysvar-account-not-validated
    pub vault: AccountInfo<'info>,
}
