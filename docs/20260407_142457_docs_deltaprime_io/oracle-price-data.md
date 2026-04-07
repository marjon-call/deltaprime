---
source: https://docs.deltaprime.io/protocol/security/oracle-price-data
crawled_at: 2026-04-07T14:24:57.984721
---

![Page cover](https://docs.deltaprime.io/~gitbook/image?url=https%3A%2F%2F3313821097-files.gitbook.io%2F%7E%2Ffiles%2Fv0%2Fb%2Fgitbook-x-prod.appspot.com%2Fo%2Fspaces%252Fws7C37nZwNO6mPuY46S5%252Fuploads%252FjWSqWTrQxqqDWF1a1ZYe%252FScreen%2520Shot%25202023-08-14%2520at%252017.35.33.png%3Falt%3Dmedia%26token%3Db5595e63-4658-4155-a28b-4581c7c02842&width=1248&dpr=3&quality=100&sign=e35d260f&sv=2)

### [hashtag](https://docs.deltaprime.io/protocol/security/oracle-price-data\#protects)    Protects

circle-check

- Price accuracy

- Prevents flashloan attacks


### [hashtag](https://docs.deltaprime.io/protocol/security/oracle-price-data\#oracle-price-data)    Oracle price data

DeltaPrime uses price feeds from an oracle, [RedStonearrow-up-right](https://redstone.finance/), enabling us to calculate the price from multiple independent price sources. Liquidity protocols are often the target of price manipulation through affecting liquidity on AMMs. In DeltaPrime, every evaluation of assets is based on data from this RedStone. This ensures that [solvency checks](https://docs.deltaprime.io/protocol/security/solvency-checks) of accounts are based on real-world data and protects depositors from losing funds due to price manipulation. To guarantee that price feeds are always up-to-date, DeltaPrime uses the [RedStone oraclearrow-up-right](https://redstone.finance/) that offers a 10-second update interval. Numerous times faster than the current industry standard.

Whenever a transaction is performed, there is additionally a DEX-Oracle check. If the DEX price differs significantly from the oracle price (which calculates the fair price based on its multiple price sources), the transaction reverts. This protects users from losing funds due to price manipulation.

circle-info

While DeltaPrime uses an oracle for pricing of its assets, receiving wrong price information would not allow users to withdraw illicit funds. This is due to the platform's [no-oracle solution: The Withdrawal Guard](https://docs.deltaprime.io/protocol/security/withdrawal-guard).

[PreviousDepositor exposure selectorchevron-left](https://docs.deltaprime.io/protocol/security/depositor-exposure-selector) [NextThird-party security protocolschevron-right](https://docs.deltaprime.io/protocol/security/third-party-security-protocols)

Last updated 1 year ago

Was this helpful?

This site uses cookies to deliver its service and to analyze traffic. By browsing this site, you accept the [privacy policy](https://policies.gitbook.com/privacy/cookies).

close

AcceptReject