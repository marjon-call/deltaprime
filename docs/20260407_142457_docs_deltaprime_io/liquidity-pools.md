---
source: https://docs.deltaprime.io/prime-brokerage-account/portfolio/liquidity-pools
crawled_at: 2026-04-07T14:24:57.991033
---

![Page cover](https://docs.deltaprime.io/~gitbook/image?url=https%3A%2F%2F3313821097-files.gitbook.io%2F%7E%2Ffiles%2Fv0%2Fb%2Fgitbook-x-prod.appspot.com%2Fo%2Fspaces%252Fws7C37nZwNO6mPuY46S5%252Fuploads%252FCYEe7TOA4iV2Lfp51N5U%252FScreenshot%25202022-12-16%2520at%252023.25.03.png%3Falt%3Dmedia%26token%3Db1e84f29-c104-4806-a597-64aa9aacb2c8&width=1248&dpr=3&quality=100&sign=f5693780&sv=2)

You can use all tokens from your Prime Account, whether deposited, borrowed, or swapped, to create LP positions. If you use borrowed tokens, you can provide capital into [integrated DEXs](https://docs.deltaprime.io/integrations/protocols) beyond your usual limitations. This is capital that would usually be trapped as TVL in lending protocols but instead regains life to provide depth into Avalanche's (syntethic) DEX liquidity pools.

By providing liquidity through DeltaPrime you not only lower the slippage for people swapping on these DEXs, improving capital efficiency across the chain, but you also capture a multiplied percentage of the swapping fees these protocols pay to liquidity providers.

### [hashtag](https://docs.deltaprime.io/prime-brokerage-account/portfolio/liquidity-pools\#interface)    Interface

![](https://docs.deltaprime.io/~gitbook/image?url=https%3A%2F%2F3313821097-files.gitbook.io%2F%7E%2Ffiles%2Fv0%2Fb%2Fgitbook-x-prod.appspot.com%2Fo%2Fspaces%252Fws7C37nZwNO6mPuY46S5%252Fuploads%252F8pcEKXaskAKkCv2VmGl2%252FScreenshot%25202022-12-16%2520at%252023.30.21.png%3Falt%3Dmedia%26token%3D9181e013-e654-4335-9f9a-6608eee40517&width=768&dpr=3&quality=100&sign=2fe4e688&sv=2)

#### [hashtag](https://docs.deltaprime.io/prime-brokerage-account/portfolio/liquidity-pools\#filters)    Filters

At the top of the LP interface, you see the tokens & DEXs integrated into DeltaPrime. If you want to provide a specific token, or to a specific DEX, you can select them here.

#### [hashtag](https://docs.deltaprime.io/prime-brokerage-account/portfolio/liquidity-pools\#lp-token)    LP Token

Here it shows the token-pair you are providing, as well as the DEX the tokens are provided to.

#### [hashtag](https://docs.deltaprime.io/prime-brokerage-account/portfolio/liquidity-pools\#balance)    Balance

Similar to the token balances in the [Exchange](https://docs.deltaprime.io/prime-brokerage-account/portfolio/assets) section, your Balance shows how much of the asset you are holding. Contrary to what you might expect, these numbers do not say a lot about the tokens that you provided. This is where the dollar value comes in handy. In the USDC-AVAX pair in the example above we own ~0.000041 USDC-AVAX, which amounts to a pair of ~200 USDC and ~16 AVAX. Instead of the exact tokens, this number represents which part of the pool you own.

**Composition**(optional)

Some liquidity pools (eg concentrated & synthetic) don't always hold a 50/50 ratio of your assets. In those pools you often see a composition column. The composition can change based on its use in the underlying protocol, and is a key metric for managing price risk.

**Trend (7D)** (optional)

Some LP tokens show its pricing over the past 7 days. Initially this only shows for GMX, where counterparty exposure significantly affects profitability of the pool. In the future this will show for more pools.

circle-info

The trend line of perpetual derivative exchange LPs, can be changed for showing the Open Interest (OI) instead once opened up. The OI shows the long/short exposure of the counterparty and can be used for risk management.

**Rewards** (optional)

Pools that don't autocompound rewards or give bonusemissions in different tokens (like Trader Joe or Balancer) there is a reward column. This column shows the pending rewards. While there is a claim function, withdrawing from the position automatically claims as well.

#### [hashtag](https://docs.deltaprime.io/prime-brokerage-account/portfolio/liquidity-pools\#tvl)    **TVL**

This is the Total Value Locked (TVL) in the liquidity pool. In general: the higher this number, the more stable the APR shown, and the lower the impermanent loss (IL). This is a general rule, as trading volume plays a crucial part in APR just like the exact IL is dependent on the price divergence of both tokens within a pair. Additionally, with similar trading volume, a lower TVL pool will generate a higher APR than a higher TVL pool.

#### [hashtag](https://docs.deltaprime.io/prime-brokerage-account/portfolio/liquidity-pools\#min.-apr)    Min. APR

This is the APR that the pool gives at 100% health. By placing your full portfolio in this pool, without borrowing or compounding, you can expect to get the shown percentage in rewards, over the course of one year. This number does not take into account potential impermanent loss.

#### [hashtag](https://docs.deltaprime.io/prime-brokerage-account/portfolio/liquidity-pools\#max.-apr)    Max. APR

Multiply your returns. Sometimes, your returns can be multiplied through borrowing and investing. This depends on the yield received from the pool and the interest paid for borrowing. Where the Min. APY shows the returns with 100% health, the Max APY shows the returns with 10% health, if you put your full portfolio into this pool. While you could further lower your health for a higher APY, this also brings the account closer to liquidation. In the end, DeltaPrime provides you the freedom to manage your own risk, so the exact place on the 0%-100% health meter where you feel confident is all up to you. This number does not take into account potential impermanent loss and assumes you are borrowing the asset with the lowest borrowing APY.

#### [hashtag](https://docs.deltaprime.io/prime-brokerage-account/portfolio/liquidity-pools\#actions)    Actions

#### [hashtag](https://docs.deltaprime.io/prime-brokerage-account/portfolio/liquidity-pools\#add-create)    ![](https://docs.deltaprime.io/~gitbook/image?url=https%3A%2F%2F3313821097-files.gitbook.io%2F%7E%2Ffiles%2Fv0%2Fb%2Fgitbook-x-prod.appspot.com%2Fo%2Fspaces%252Fws7C37nZwNO6mPuY46S5%252Fuploads%252FDLZsaj44JddXQZqIobYE%252FScreenshot%25202022-12-16%2520at%252023.59.45.png%3Falt%3Dmedia%26token%3D6c93cefd-a76a-4dfd-a39f-2113d580f75e&width=300&dpr=3&quality=100&sign=f816852f&sv=2)**Add / Create**![](https://docs.deltaprime.io/~gitbook/image?url=https%3A%2F%2F3313821097-files.gitbook.io%2F%7E%2Ffiles%2Fv0%2Fb%2Fgitbook-x-prod.appspot.com%2Fo%2Fspaces%252Fws7C37nZwNO6mPuY46S5%252Fuploads%252FDLZsaj44JddXQZqIobYE%252FScreenshot%25202022-12-16%2520at%252023.59.45.png%3Falt%3Dmedia%26token%3D6c93cefd-a76a-4dfd-a39f-2113d580f75e&width=300&dpr=3&quality=100&sign=f816852f&sv=2)

![](https://docs.deltaprime.io/~gitbook/image?url=https%3A%2F%2F3313821097-files.gitbook.io%2F%7E%2Ffiles%2Fv0%2Fb%2Fgitbook-x-prod.appspot.com%2Fo%2Fspaces%252Fws7C37nZwNO6mPuY46S5%252Fuploads%252FXMUoTUVHjMAgLTQeDHEg%252FScreenshot%25202022-12-17%2520at%252000.00.46.png%3Falt%3Dmedia%26token%3D72296885-9e11-41d0-a2a7-695c763443d9&width=300&dpr=3&quality=100&sign=933ed1f9&sv=2)![](https://docs.deltaprime.io/~gitbook/image?url=https%3A%2F%2F3313821097-files.gitbook.io%2F%7E%2Ffiles%2Fv0%2Fb%2Fgitbook-x-prod.appspot.com%2Fo%2Fspaces%252Fws7C37nZwNO6mPuY46S5%252Fuploads%252F9VipXu8HBT3KfM21XWbP%252FScreenshot%25202022-12-17%2520at%252000.18.55.png%3Falt%3Dmedia%26token%3D9b2c01c3-2083-4b85-9ad2-4caf3be6e6c3&width=300&dpr=3&quality=100&sign=f369a273&sv=2)

If you already have LP tokens on one of the [integrated DEXs](https://docs.deltaprime.io/integrations/protocols), you can **add** them to your Prime Account here. This will increase your health, and allow you to use the LP tokens within your Prime Account to [borrow](https://docs.deltaprime.io/liquidity-pools/borrowing) against, or [farm](https://docs.deltaprime.io/prime-brokerage-account/portfolio/farms).

You can also choose to **create** an LP position directly through DeltaPrime. For this you need an equivalent value of the two tokens you want to create an LP of. If this token is in the LP asset list, you can create an LP token right there.

#### [hashtag](https://docs.deltaprime.io/prime-brokerage-account/portfolio/liquidity-pools\#withdraw-unwind)    ![](https://docs.deltaprime.io/~gitbook/image?url=https%3A%2F%2F3313821097-files.gitbook.io%2F%7E%2Ffiles%2Fv0%2Fb%2Fgitbook-x-prod.appspot.com%2Fo%2Fspaces%252Fws7C37nZwNO6mPuY46S5%252Fuploads%252FFWtY2ykrFNhVWLwLUniU%252FScreenshot%25202022-12-17%2520at%252000.16.10.png%3Falt%3Dmedia%26token%3D72fdd35d-1f12-4afd-b68e-780c58e26875&width=300&dpr=3&quality=100&sign=79cd8aae&sv=2)**Withdraw / Unwind**![](https://docs.deltaprime.io/~gitbook/image?url=https%3A%2F%2F3313821097-files.gitbook.io%2F%7E%2Ffiles%2Fv0%2Fb%2Fgitbook-x-prod.appspot.com%2Fo%2Fspaces%252Fws7C37nZwNO6mPuY46S5%252Fuploads%252FFWtY2ykrFNhVWLwLUniU%252FScreenshot%25202022-12-17%2520at%252000.16.10.png%3Falt%3Dmedia%26token%3D72fdd35d-1f12-4afd-b68e-780c58e26875&width=300&dpr=3&quality=100&sign=79cd8aae&sv=2)

![](https://docs.deltaprime.io/~gitbook/image?url=https%3A%2F%2F3313821097-files.gitbook.io%2F%7E%2Ffiles%2Fv0%2Fb%2Fgitbook-x-prod.appspot.com%2Fo%2Fspaces%252Fws7C37nZwNO6mPuY46S5%252Fuploads%252FP9uTdA8RW9E1hoE55cjv%252FScreenshot%25202022-12-17%2520at%252000.17.27.png%3Falt%3Dmedia%26token%3D62590a7a-45a7-4d15-bc2d-b7c6a5531820&width=300&dpr=3&quality=100&sign=5b3aa173&sv=2)![](https://docs.deltaprime.io/~gitbook/image?url=https%3A%2F%2F3313821097-files.gitbook.io%2F%7E%2Ffiles%2Fv0%2Fb%2Fgitbook-x-prod.appspot.com%2Fo%2Fspaces%252Fws7C37nZwNO6mPuY46S5%252Fuploads%252FhFi14HIqr1cMdJGmBP1k%252FScreenshot%25202022-12-17%2520at%252000.17.45.png%3Falt%3Dmedia%26token%3Dbf90357f-66e3-4b1b-9f79-8226433876fb&width=300&dpr=3&quality=100&sign=d64cb723&sv=2)

**Withdrawing** LP tokens works the same way as withdrawing other tokens. As long as you have the borrowed assets covered 1-1 on the [Exchange](https://docs.deltaprime.io/prime-brokerage-account/portfolio/assets), you can withdraw as much as you want, back to your wallet, up to the point of liquidation (which is not recommended).

If you instead want to **unwind** your LP tokens, you can do so by pressing "Unwind LP Token". When you do this, the value of your current LP [balance](https://docs.deltaprime.io/prime-brokerage-account/portfolio/liquidity-pools#balance) will be split into the two tokens you started with. You can then freely use them across your Prime Account however you want.

[PreviousAssetschevron-left](https://docs.deltaprime.io/prime-brokerage-account/portfolio/assets) [NextFarmschevron-right](https://docs.deltaprime.io/prime-brokerage-account/portfolio/farms)

Last updated 2 months ago

Was this helpful?

This site uses cookies to deliver its service and to analyze traffic. By browsing this site, you accept the [privacy policy](https://policies.gitbook.com/privacy/cookies).

close

AcceptReject