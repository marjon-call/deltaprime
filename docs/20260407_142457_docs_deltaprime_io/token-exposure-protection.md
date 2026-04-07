---
source: https://docs.deltaprime.io/protocol/security/token-exposure-protection
crawled_at: 2026-04-07T14:24:57.983669
---

![Page cover](https://docs.deltaprime.io/~gitbook/image?url=https%3A%2F%2F3313821097-files.gitbook.io%2F%7E%2Ffiles%2Fv0%2Fb%2Fgitbook-x-prod.appspot.com%2Fo%2Fspaces%252Fws7C37nZwNO6mPuY46S5%252Fuploads%252F2m9vzFJqKtaCM8Rf0Rf2%252FScreen%2520Shot%25202023-08-14%2520at%252016.54.06.png%3Falt%3Dmedia%26token%3D35b5b09f-597f-4da6-8526-80960caf4689&width=1248&dpr=3&quality=100&sign=6416d6fe&sv=2)

### [hashtag](https://docs.deltaprime.io/protocol/security/token-exposure-protection\#protects)    Protects

circle-check

- Depositor funds in case of rapid price movements


### [hashtag](https://docs.deltaprime.io/protocol/security/token-exposure-protection\#token-specific-borrowing-power)    Token-specific borrowing power

The borrowing power represents how much of this token's value you can borrow against $1 collateral. A borrowing power of 5x means that for every dollar you deposit you can borrow up to $5 of that token; a borrowing power of 0x means that you can't borrow against this token. DeltaPrime being cross-margin, means that you get a "mean borrowing power" which is dependent on your full portfolio. To read more about how this is calculated, please check the [Health section](https://docs.deltaprime.io/prime-brokerage-account/health-and-borrowing-power#borrowing-power).

[Every included token](https://docs.deltaprime.io/integrations/tokens) has a defined maximum [borrowing power](https://docs.deltaprime.io/prime-brokerage-account/health-and-borrowing-power) based on its current liquidity, stability, and additional manipulation prevention measures available. This token-specific borrowing power allows DeltaPrime to scale its available tokens beyond blue-chips.

## [hashtag](https://docs.deltaprime.io/protocol/security/token-exposure-protection\#global-token-cap)    Global Token Cap

Another way that tokens can be introduced is with a max Global Token Cap. This number defines the maximum amount of exposure DeltaPrime can have within all Prime Accounts. Thus, if the global cap on USDC would be 500K, and one user deposits 250K USDC from his wallet, and another user borrows 250K USDC from the lending pool, the global cap is reached and no new actions can be taken to further increase protocol exposure to USDC.

[PreviousWithdrawal guardchevron-left](https://docs.deltaprime.io/protocol/security/withdrawal-guard) [NextDepositor exposure selectorchevron-right](https://docs.deltaprime.io/protocol/security/depositor-exposure-selector)

Last updated 1 year ago

Was this helpful?

This site uses cookies to deliver its service and to analyze traffic. By browsing this site, you accept the [privacy policy](https://policies.gitbook.com/privacy/cookies).

close

AcceptReject