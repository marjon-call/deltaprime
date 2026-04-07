---
source: https://docs.deltaprime.io/protocol/security/asset-whitelisting
crawled_at: 2026-04-07T14:24:57.983205
---

![Page cover](https://docs.deltaprime.io/~gitbook/image?url=https%3A%2F%2F3313821097-files.gitbook.io%2F%7E%2Ffiles%2Fv0%2Fb%2Fgitbook-x-prod.appspot.com%2Fo%2Fspaces%252Fws7C37nZwNO6mPuY46S5%252Fuploads%252F939kgsP5uBa340B7hgCG%252FScreen%2520Shot%25202023-08-14%2520at%252017.30.54.png%3Falt%3Dmedia%26token%3D0da7aed5-e680-4e90-b2df-07503cce8bda&width=1248&dpr=3&quality=100&sign=9a1463d&sv=2)

### [hashtag](https://docs.deltaprime.io/protocol/security/asset-whitelisting\#protects)    Protects

circle-check

- Asset quality

- Collateral stability


### [hashtag](https://docs.deltaprime.io/protocol/security/asset-whitelisting\#asset-whitelisting)    Asset whitelisting

To protect borrowed funds from default, DeltaPrime launches with a restricted number of assets with borrowing power. Before integration, we make sure that every token with borrowing power is:

1. **Liquid**

2. **Stable**

3. **Protected from DEX price manipulation**


#### [hashtag](https://docs.deltaprime.io/protocol/security/asset-whitelisting\#liquid)    Liquid

circle-info

Tokens with borrowing power on DeltaPrime have at least one million dollars worth of liquidity at the time of integration.

As exploits on liquidity protocols tend to happen through the manipulation of DEX prices, having enough liquidity in the integrated DEX is an important layer of defense. Inflating the price of a token with one million dollars is significantly harder, than inflating a token with one hundred dollars.

Additionally having a liquid token protects borrowers and liquidators from slippage. AMMs are based on supply and demand. Whenever you swap a token, you increase the supply of that token, while simultaneously decreasing the demand. Because this influences the price during your swap, you end up with fewer tokens than you might have expected: Slippage. The impact your trade has on the supply/demand ratio is based on how big of a swap you are making, compared to the liquidity in the pool. In doing so, swapping liquid tokens as opposed to illiquid tokens, leads to better capital efficiency for you as a borrower, and for liquidators redeeming their liquidation bonus.

Risks of low-liquidity tokens can be mitigated by customizing their [borrowing power](https://docs.deltaprime.io/protocol/security/token-exposure-protection) or [global exposure cap](https://docs.deltaprime.io/protocol/security/token-exposure-protection#global-token-cap).

#### [hashtag](https://docs.deltaprime.io/protocol/security/asset-whitelisting\#stable)    Stable

circle-info

Tokens with borrowing power on DeltaPrime have not had any price changes over 5% within a 30-second period in the last 365 days or during important market up- and downturns.

Multiple liquidation bots, set up by DeltaPrime and active community members, protect borrowed value from being lost through liquidations. In order to timely liquidate these positions, it is important that the assets acting as collateral don't have a history of price spikes. For tokens with 5x borrowing power, liquidation is always profitable as long as prices change within a 16.66% margin within a 30-second interval. The 5% maximum historical price change is set to ensure enough price stability for liquidation bots to execute on time, even if a token becomes three times as volatile as during its worst moments. For sake of comparison: Would UST be integrated with 5x leverage during the 2022 depeg, liquidation bots would have successfully liquidated all positions.

If despite these strict measures a token's price spikes over 16.66%, DeltaPrime's liquidation bots will liquidate immediately, even if at a loss.

#### [hashtag](https://docs.deltaprime.io/protocol/security/asset-whitelisting\#protected-from-dex-price-manipulation)    Protected from DEX price manipulation

circle-info

Tokens with borrowing power on DeltaPrime are not price-dependent on the exchanges integrated into DeltaPrime.

While [liquidity](https://docs.deltaprime.io/protocol/security/asset-whitelisting#liquid) in the DEX is an important layer of defense against price manipulation, the introduction of flash loans (and whales existing) in web3 allows users to move large sums of money in and out of DEXs. Because of this, prices of tokens integrated into DeltaPrime are not solely dependent on their AMMs. Instead, for an asset to be integrated into DeltaPrime, it needs additional fair price-protection measures.

This means using multiple [oracle price data](https://docs.deltaprime.io/protocol/security/asset-whitelisting#oracle-price-data) sources from RedStone, or ensuring that at least one of the data sources for the price comes from a centralized exchange. Should the AMM price differ more than 3% (excluding slippage) from the oracle price, the action is reverted.

[PreviousProtocol gatekeepingchevron-left](https://docs.deltaprime.io/protocol/security/protocol-gatekeeping) [NextWithdrawal guardchevron-right](https://docs.deltaprime.io/protocol/security/withdrawal-guard)

Last updated 1 year ago

Was this helpful?

This site uses cookies to deliver its service and to analyze traffic. By browsing this site, you accept the [privacy policy](https://policies.gitbook.com/privacy/cookies).

close

AcceptReject