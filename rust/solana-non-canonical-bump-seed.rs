use anchor_lang::prelude::*;

#[program]
pub mod bump_seed_canonicalization {
    use super::*;

    pub fn set_value(ctx: Context<BumpSeed>, key: u64, new_value: u64, bump: u8) -> ProgramResult {
        let address =
            // ruleid: solana-non-canonical-bump-seed
            Pubkey::create_program_address(&[key.to_le_bytes().as_ref(), &[bump]], ctx.program_id)?;
        if address != ctx.accounts.data.key() {
            return Err(ProgramError::InvalidArgument);
        }
        ctx.accounts.data.value = new_value;
        Ok(())
    }

    pub fn set_value_secure(ctx: Context<BumpSeed>, key: u64, new_value: u64, bump: u8) -> ProgramResult {
        let (address, expected_bump) =
            // ok: solana-non-canonical-bump-seed
            Pubkey::find_program_address(&[key.to_le_bytes().as_ref()], ctx.program_id);
        if address != ctx.accounts.data.key() {
            return Err(ProgramError::InvalidArgument);
        }
        if expected_bump != bump {
            return Err(ProgramError::InvalidArgument);
        }
        ctx.accounts.data.value = new_value;
        Ok(())
    }

    pub fn set_value_stored_bump(ctx: Context<BumpSeed>, key: u64, new_value: u64) -> ProgramResult {
        let address =
            // ok: solana-non-canonical-bump-seed
            Pubkey::create_program_address(&[key.to_le_bytes().as_ref(), &[ctx.accounts.data.bump]], ctx.program_id)?;
        ctx.accounts.data.value = new_value;
        Ok(())
    }
}
