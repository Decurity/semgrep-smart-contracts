use solana_program::sysvar::instructions::{load_current_index, load_instruction_at, load_instruction_at_checked, load_current_index_checked};

pub fn verify_signatures(accounts: &[AccountInfo]) -> ProgramResult {
    let instruction_acc = &accounts[0];
    // ruleid: solana-unchecked-instruction-sysvar
    let current = load_current_index(&instruction_acc.try_borrow_mut_data()?);
    // ruleid: solana-unchecked-instruction-sysvar
    let secp_ix = solana_program::sysvar::instructions::load_instruction_at(
        (current - 1) as usize,
        &instruction_acc.try_borrow_mut_data()?,
    )?;
    Ok(())
}

pub fn verify_signatures_checked(accounts: &[AccountInfo]) -> ProgramResult {
    let instruction_acc = &accounts[0];
    // ok: solana-unchecked-instruction-sysvar
    let current = load_current_index_checked(instruction_acc)?;
    // ok: solana-unchecked-instruction-sysvar
    let secp_ix = load_instruction_at_checked((current - 1) as usize, instruction_acc)?;
    Ok(())
}
