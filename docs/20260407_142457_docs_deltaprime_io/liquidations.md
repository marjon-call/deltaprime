---
source: https://docs.deltaprime.io/protocol/security/liquidations
crawled_at: 2026-04-07T14:24:57.982326
---

![Page cover](https://docs.deltaprime.io/~gitbook/image?url=https%3A%2F%2F3313821097-files.gitbook.io%2F%7E%2Ffiles%2Fv0%2Fb%2Fgitbook-x-prod.appspot.com%2Fo%2Fspaces%252Fws7C37nZwNO6mPuY46S5%252Fuploads%252FRZRs75B3P26eICML0IOx%252FScreen%2520Shot%25202023-08-09%2520at%252013.34.47.png%3Falt%3Dmedia%26token%3D4886cd21-5c92-42b6-bfa8-ac6cfeb3a91a&width=1248&dpr=3&quality=100&sign=e274f59d&sv=2)

Protects

circle-check

- Loan repayment


### [hashtag](https://docs.deltaprime.io/protocol/security/liquidations\#what-are-liquidations)    What are liquidations

Undercollateralized loans are usually based on trust. Lenders do a credit check and hope the loan gets paid back. Whenever that trust gets violated, this has consequences as seen in 2022. For this reason overcollateralized protocols, like AAVE, although inefficient, focus on providing trustless loans. They are able to do this by liquidating loans as they near insolvency.

With DeltaPrime we are evolving this system, combining the best of both worlds: the capital efficiency of protocols like [Goldfincharrow-up-right](https://goldfinch.finance/) with the trustlessness of protocols like [AAVEarrow-up-right](https://aave.com/). Liquidations are one of the main [security measures](https://docs.deltaprime.io/protocol/security) of DeltaPrime. It ensures that loans can be safely repaid. If the [collateral ratio](https://docs.deltaprime.io/prime-brokerage-account/account-overview#ltv) of a Prime Account hits or drops below 20%, part of the borrowed funds get liquidated. Part of the outstanding borrows will be repaid in order to increase the collateral ratio back to a healthy percentage.

### [hashtag](https://docs.deltaprime.io/protocol/security/liquidations\#liquidation-bots)    Liquidation bots

Currently, only whitelisted actors can run liquidation bots. In the future, everyone can run these bots on DeltaPrime. If a Prime Account's health ratio hits or drops below 0%, all liquidation bots are incentivized to perform a liquidation on that account. Instead of liquidating the account fully, liquidation bots can only perform partial liquidations, up to a health of 10%. This way borrowers don't lose everything due to a price spike, while depositors stay protected. Whenever a liquidation bot successfully liquidates a position, it will get a liquidation bonus as an incentive, paid by the Prime Account.

In the extreme case that the loan is so small that the liquidation bots don't have enough incentive to liquidate, protocol-owned liquidation bots will liquidate the position (for Prime Accounts over $50). This might mean the liquidation happens at a small loss for the protocol, which will be covered by our insurance pool ($2.3mm TVL at time of writing). This pool has been created, and is built up with protocol revenue. This method secures the funds of depositors to prevent them from losing their capital due to a large amount of illiquid ghost contracts or black swan events. Eventually, stability pools will be set up, in which users can participate to cover potential bad debt. Information on the specifics of these pools and their rewards will be shared in the fuutre.

### [hashtag](https://docs.deltaprime.io/protocol/security/liquidations\#liquidation-order)    Liquidation order

Borrowed funds must be repaid in the same currency they were issued with. When liquidation occurs the bot will pay back the loan in following steps:

1. Calculate how much should be repaid to bring the loan back to a safe level.

2. Repay part of the loan from tokens supplied by liquidation bot.

3. Transfer part of account positions + liquidation bonus to the liquidator (of the same USD value as supplied in pt. 2).


This is a highly summarised version. For the full liquidation process, including a liquidation example, see this document:

file-pdf

112KB

[DeltaPrime liquidation process .pdf](https://3313821097-files.gitbook.io/~/files/v0/b/gitbook-x-prod.appspot.com/o/spaces%2Fws7C37nZwNO6mPuY46S5%2Fuploads%2FzSD3xxYhAOg5rgBj1seH%2FDeltaPrime%20liquidation%20process%20.pdf?alt=media&token=19580bb7-3a0f-420f-9807-de3387b08025)

PDF

downloadDownload [arrow-up-right-from-squareOpen](https://3313821097-files.gitbook.io/~/files/v0/b/gitbook-x-prod.appspot.com/o/spaces%2Fws7C37nZwNO6mPuY46S5%2Fuploads%2FzSD3xxYhAOg5rgBj1seH%2FDeltaPrime%20liquidation%20process%20.pdf?alt=media&token=19580bb7-3a0f-420f-9807-de3387b08025)

circle-check

The pdf was created during the alpha version and shows an LTV of 500% instead of a health meter of 0%. While the numbers might differ, the mechanics of liquidation stay the same.

[PreviousSecuritychevron-left](https://docs.deltaprime.io/protocol/security) [NextSolvency checkschevron-right](https://docs.deltaprime.io/protocol/security/solvency-checks)

Last updated 1 year ago

Was this helpful?

This site uses cookies to deliver its service and to analyze traffic. By browsing this site, you accept the [privacy policy](https://policies.gitbook.com/privacy/cookies).

close

AcceptReject