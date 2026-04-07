---
source: https://docs.deltaprime.io/protocol/security/solvency-checks
crawled_at: 2026-04-07T14:24:57.982610
---

![Page cover](https://docs.deltaprime.io/~gitbook/image?url=https%3A%2F%2F3313821097-files.gitbook.io%2F%7E%2Ffiles%2Fv0%2Fb%2Fgitbook-x-prod.appspot.com%2Fo%2Fspaces%252Fws7C37nZwNO6mPuY46S5%252Fuploads%252FalLyccSryjdox9h9En7j%252FScreen%2520Shot%25202023-08-09%2520at%252013.31.17.png%3Falt%3Dmedia%26token%3Dd1c99534-2fe5-413c-a14d-9ee2fc81c471&width=1248&dpr=3&quality=100&sign=442aa2ce&sv=2)

### [hashtag](https://docs.deltaprime.io/protocol/security/solvency-checks\#protects)    Protects

circle-check

- Loan repayments

- Against [Darwin awardsarrow-up-right](https://darwinawards.com/)


### [hashtag](https://docs.deltaprime.io/protocol/security/solvency-checks\#solvency-checks)    Solvency checks

If the health of your Prime Account drops to 0% (as explained [here](https://docs.deltaprime.io/prime-brokerage-account/health-and-borrowing-power#the-health-meter)), your account will be deemed insolvent. An insolvent account will be [partially liquidated](https://docs.deltaprime.io/protocol/security/liquidations) to bring it back to a solvent state. This is mainly dependent on the ratio between borrowed assets and collateral. There are multiple reasons this could occur. A drop in the price of collateral assets, or an increase in the price of borrowed assets are the most frequent reasons for liquidation.

But what happens if you accidentally borrow more than your account can support? Or if you pay so much for slippage it turns your account insolvent? Or what if you accidentally swap too much to an asset with lower borrowing power?

DeltaPrime's solvency checks protect you from accidentally turning your account insolvent. Whenever you initiate a transaction, the protocol automatically checks the solvency of your account post-transaction. Does this leave your account insolvent? Then the transaction is reverted, and it will be like you never initiated the transaction in the first place. In the on-chain explorer, it will show that the transaction was reverted with the following error message:

> The action may cause an account to become insolvent

Additionally, borrowing can be done down to a minimum of 10% health. This is done in order to prevent rapid price swings immediately liquidating your newly borrowed position.

[PreviousLiquidationschevron-left](https://docs.deltaprime.io/protocol/security/liquidations) [NextPrime account separationchevron-right](https://docs.deltaprime.io/protocol/security/prime-account-separation)

Last updated 1 year ago

Was this helpful?

This site uses cookies to deliver its service and to analyze traffic. By browsing this site, you accept the [privacy policy](https://policies.gitbook.com/privacy/cookies).

close

AcceptReject