use pyth_sdk_solana::load_price_feed_from_account_info;

pub fn get_price(price_info: &AccountInfo, clock: &Clock) -> Result<Decimal, ProgramError> {
    let price_feed = load_price_feed_from_account_info(price_info)?;
    // ruleid: solana-pyth-unchecked-price
    let price = price_feed.get_price_unchecked();
    // ruleid: solana-pyth-unchecked-price
    let ema_price = price_feed.get_ema_price_unchecked();
    Ok(Decimal::from(price.price as u64))
}

pub fn get_price_checked(price_info: &AccountInfo, clock: &Clock) -> Result<Decimal, ProgramError> {
    let price_feed = load_price_feed_from_account_info(price_info)?;
    // ok: solana-pyth-unchecked-price
    let price = price_feed
        .get_price_no_older_than(clock.unix_timestamp, STALE_AFTER_SECONDS)
        .ok_or(LendingError::InvalidOracleConfig)?;
    Ok(Decimal::from(price.price as u64))
}
