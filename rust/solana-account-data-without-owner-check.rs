use anchor_lang::prelude::*;

#[program]
pub mod owner_checks {
    use super::*;

    pub fn log_message(ctx: Context<LogMessage>) -> ProgramResult {
        // ruleid: solana-account-data-without-owner-check
        let token = SplTokenAccount::unpack(&ctx.accounts.token.data.borrow())?;
        if ctx.accounts.authority.key != &token.owner {
            return Err(ProgramError::InvalidAccountData);
        }
        msg!("Your account balance is: {}", token.amount);
        Ok(())
    }

    pub fn initialize(ctx: Context<Initialize>) -> ProgramResult {
        // ruleid: solana-account-data-without-owner-check
        let mut user = User::try_from_slice(&ctx.accounts.user.data.borrow()).unwrap();
        user.authority = ctx.accounts.authority.key();
        Ok(())
    }

    pub fn log_message_checked(ctx: Context<LogMessage>) -> ProgramResult {
        // ok: solana-account-data-without-owner-check
        let token = SplTokenAccount::unpack(&ctx.accounts.token.data.borrow())?;
        if ctx.accounts.token.owner != &spl_token::ID {
            return Err(ProgramError::InvalidAccountData);
        }
        msg!("Your account balance is: {}", token.amount);
        Ok(())
    }

    pub fn update_user(ctx: Context<UpdateUser>) -> ProgramResult {
        // ok: solana-account-data-without-owner-check
        let user = User::try_from_slice(&ctx.accounts.user.data.borrow()).unwrap();
        if ctx.accounts.user.owner != ctx.program_id {
            return Err(ProgramError::IllegalOwner);
        }
        Ok(())
    }

    pub fn recommended(ctx: Context<Recommended>) -> ProgramResult {
        // ok: solana-account-data-without-owner-check
        msg!("Your account balance is: {}", ctx.accounts.token.amount);
        Ok(())
    }
}

#[derive(Accounts)]
pub struct LogMessage<'info> {
    token: AccountInfo<'info>,
    authority: Signer<'info>,
}

pub fn process_switch(program_id: &Pubkey, accounts: &[AccountInfo]) -> ProgramResult {
    let accounts_iter = &mut accounts.iter();
    let power = next_account_info(accounts_iter)?;
    // ruleid: solana-account-data-without-owner-check
    let mut power_status = PowerStatus::try_from_slice(&power.data.borrow())?;
    power_status.is_on = !power_status.is_on;
    Ok(())
}

pub fn process_switch_checked(program_id: &Pubkey, accounts: &[AccountInfo]) -> ProgramResult {
    let accounts_iter = &mut accounts.iter();
    let power = next_account_info(accounts_iter)?;
    if power.owner != program_id {
        return Err(ProgramError::IncorrectProgramId);
    }
    // ok: solana-account-data-without-owner-check
    let mut power_status = PowerStatus::try_from_slice(&power.data.borrow())?;
    power_status.is_on = !power_status.is_on;
    Ok(())
}

pub fn process_reserve(obligation: &Obligation, accounts: &[AccountInfo]) -> ProgramResult {
    let accounts_iter = &mut accounts.iter();
    let reserve_info = next_account_info(accounts_iter)?;
    // ok: solana-account-data-without-owner-check
    let reserve = Reserve::unpack(&reserve_info.data.borrow())?;
    if obligation.deposit_reserve != *reserve_info.key {
        return Err(LendingError::InvalidAccountInput.into());
    }
    Ok(())
}
