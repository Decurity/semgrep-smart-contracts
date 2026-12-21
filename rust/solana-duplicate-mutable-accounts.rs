use anchor_lang::prelude::*;

#[derive(Accounts)]
pub struct Update<'info> {
    // ruleid: solana-duplicate-mutable-accounts
    user_a: Account<'info, User>,
    // ruleid: solana-duplicate-mutable-accounts
    user_b: Account<'info, User>,
}

#[derive(Accounts)]
pub struct UpdatePub<'info> {
    #[account(mut)]
    // ruleid: solana-duplicate-mutable-accounts
    pub from: Account<'info, Vault>,
    #[account(mut)]
    // ruleid: solana-duplicate-mutable-accounts
    pub to: Account<'info, Vault>,
    pub authority: Signer<'info>,
}

#[derive(Accounts)]
pub struct UpdateChecked<'info> {
    #[account(constraint = user_a.key() != user_b.key())]
    user_a: Account<'info, User>,
    // ok: solana-duplicate-mutable-accounts
    user_b: Account<'info, User>,
}

#[derive(Accounts)]
pub struct Different<'info> {
    // ok: solana-duplicate-mutable-accounts
    pub vault: Account<'info, Vault>,
    // ok: solana-duplicate-mutable-accounts
    pub config: Account<'info, Config>,
    // ok: solana-duplicate-mutable-accounts
    pub source: Account<'info, TokenAccount>,
    // ok: solana-duplicate-mutable-accounts
    pub destination: Account<'info, TokenAccount>,
}
