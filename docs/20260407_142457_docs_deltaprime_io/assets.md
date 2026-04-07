---
source: https://docs.deltaprime.io/prime-brokerage-account/portfolio/assets
crawled_at: 2026-04-07T14:24:57.990617
---

![Page cover](https://docs.deltaprime.io/~gitbook/image?url=https%3A%2F%2F3313821097-files.gitbook.io%2F%7E%2Ffiles%2Fv0%2Fb%2Fgitbook-x-prod.appspot.com%2Fo%2Fspaces%252Fws7C37nZwNO6mPuY46S5%252Fuploads%252FiABRFDZCG7EcDhelzNka%252FScreenshot%25202022-12-16%2520at%252021.31.35.png%3Falt%3Dmedia%26token%3D36e54445-9029-48f8-9cac-99cd8e287caa&width=1248&dpr=3&quality=100&sign=33d990d2&sv=2)

### [hashtag](https://docs.deltaprime.io/prime-brokerage-account/portfolio/assets\#risk-reward)    Risk/Reward +

By using borrowed money to trade, you can decrease the capital needed for the same returns. This goes for positive and negative returns equally. For example, If you borrow 200% of your collateral to trade with, your profits and losses will move precisely three times as fast. Through borrowing, good traders need less capital to hit their target profits. Bad traders, on the other hand, run the risk of getting [liquidated](https://docs.deltaprime.io/protocol/security/liquidations) by the protocol. For this reason, you always need to ensure that your collateral is sufficient to keep your Prime Account solvent. If you make your trades right, borrowing can be a perfect tool.

### [hashtag](https://docs.deltaprime.io/prime-brokerage-account/portfolio/assets\#interface)    Interface

All idle tokens are at the top of your portfolio in your Prime Account. Every row shows data specific to that token and is updated with every page refresh or transaction. Remember that it takes ~30 seconds for a transaction to be updated in UI. The data of a row consists of the following:

![](https://docs.deltaprime.io/~gitbook/image?url=https%3A%2F%2F3313821097-files.gitbook.io%2F%7E%2Ffiles%2Fv0%2Fb%2Fgitbook-x-prod.appspot.com%2Fo%2Fspaces%252Fws7C37nZwNO6mPuY46S5%252Fuploads%252FB35IBIPo7A9bPSQ8nyh2%252FScreenshot%25202023-10-02%2520at%252017.31.28.png%3Falt%3Dmedia%26token%3Db357cf16-e649-40eb-8325-d22525d83fb5&width=768&dpr=3&quality=100&sign=540f66e&sv=2)

#### [hashtag](https://docs.deltaprime.io/prime-brokerage-account/portfolio/assets\#asset)    Asset

Under the asset column, you see the different assets tradable. It shows the image as well as the name of the asset. If the asset is borrowable, it also shows the current borrow APY. DeltaPrime integrates DEX aggregators like Yak Swap and Paraswap to provide the lowest slippage for any trade.

#### [hashtag](https://docs.deltaprime.io/prime-brokerage-account/portfolio/assets\#balance)    Balance

The amount of tokens you are holding in your Dedicated Smart Contract is shown under this column. These are the "free tokens", which can be used for farming or LPing.

Below the number of tokens, the dollar value of your asset is displayed. This value comes from the [RedStone oraclearrow-up-right](https://redstone.finance/).

#### [hashtag](https://docs.deltaprime.io/prime-brokerage-account/portfolio/assets\#farmed)    **Farmed**

The balance that is currently in farming in vault protocols. Soon, this will be called "Active" with the liquidity provided to DEXs included.

#### [hashtag](https://docs.deltaprime.io/prime-brokerage-account/portfolio/assets\#borrowed)    Borrowed

The borrowed column only shows numbers for the assets that are borrowable. For these assets, it shows the number borrowed and its current dollar value. Before withdrawing any assets, you have to have a Balance equal or greater than Borrowed, to pass the withdrawal guard.

#### [hashtag](https://docs.deltaprime.io/prime-brokerage-account/portfolio/assets\#power)    Power

This shows the [Borrowing Power](https://docs.deltaprime.io/prime-brokerage-account/health-and-borrowing-power#borrowing-power) of an asset. Collateral with a Borrowing Power of 5x means you can borrow 5 times the value of the asset, given that the borrowed asset also has a 5x Borrowing Power. Read more about how the Borrowing Power is calculated [here](https://docs.deltaprime.io/prime-brokerage-account/health-and-borrowing-power/calculations#health-calculations).

#### [hashtag](https://docs.deltaprime.io/prime-brokerage-account/portfolio/assets\#trend)    Trend

The trend shows the historical price data over the past 24 hours, displayed in a graph. TradingView is integrated into the graph to empower your trading decisions. Lines can be drawn and a range of indicators can be used.

#### [hashtag](https://docs.deltaprime.io/prime-brokerage-account/portfolio/assets\#price)    Price

This shows the price of the given asset. As the price is sent as metadata with every transaction, this is calculated by using multiple data sources per asset to prevent price manipulation. The actual price while buying and selling might be slightly different due to slippage. Your max slippage can be set in the swapping modal

**Borrow APY & Profit APY**

![](https://docs.deltaprime.io/~gitbook/image?url=https%3A%2F%2F3313821097-files.gitbook.io%2F%7E%2Ffiles%2Fv0%2Fb%2Fgitbook-x-prod.appspot.com%2Fo%2Fspaces%252Fws7C37nZwNO6mPuY46S5%252Fuploads%252FnnQlnyVu601n4PrxvePT%252FScreenshot%25202024-05-01%2520at%252017.43.28.png%3Falt%3Dmedia%26token%3Dd9bf38da-1e3e-4755-bd1c-88e94ca6b27f&width=768&dpr=3&quality=100&sign=f57acef6&sv=2)

Some assets show a **Borrow APY** below their name. This is the interest you pay for borrowing the asset. In the example above, DAI has a Borrow APY of 21.47%, meaning that ceteris paribus, you pay ~21.5% interest on every DAI borrowed over the course of a year.

Other assets have **Profit APY**. These are yield bearing assets like GLP, sAVAX or stETH. Value accrual differs per asset. In the example above, GLP has a Profit APY of 16.75%, meaning that ceteris paribus, you receive 16.75% worth of value on every GLP held over the course of a year.

Where the Borrow APY is DeltaPrime native (interest is paid to DeltaPrime lenders), the nature of the profit APY is token-specific. Please find the documentation of the respective protocols in [Tokens](https://docs.deltaprime.io/integrations/tokens), to read more about how every yield bearing asset's value-accrual works.

### [hashtag](https://docs.deltaprime.io/prime-brokerage-account/portfolio/assets\#actions)    **Actions**

![](https://docs.deltaprime.io/~gitbook/image?url=https%3A%2F%2F3313821097-files.gitbook.io%2F%7E%2Ffiles%2Fv0%2Fb%2Fgitbook-x-prod.appspot.com%2Fo%2Fspaces%252Fws7C37nZwNO6mPuY46S5%252Fuploads%252FA2mmOgVr0luIvMglJ30Z%252FScreenshot%25202023-10-03%2520at%252013.34.10.png%3Falt%3Dmedia%26token%3D4cc52fef-f3dd-4031-889d-5408388f9a7b&width=768&dpr=3&quality=100&sign=a797ec63&sv=2)

![](https://docs.deltaprime.io/~gitbook/image?url=https%3A%2F%2F3313821097-files.gitbook.io%2F%7E%2Ffiles%2Fv0%2Fb%2Fgitbook-x-prod.appspot.com%2Fo%2Fspaces%252Fws7C37nZwNO6mPuY46S5%252Fuploads%252FoAD3qUwIlUhIGQtpOnLD%252FScreenshot%25202022-12-16%2520at%252022.26.30.png%3Falt%3Dmedia%26token%3D81848264-4fe2-4ee0-97ff-d45568220e08&width=300&dpr=3&quality=100&sign=dfdb4659&sv=2)**Deposit collateral**![](https://docs.deltaprime.io/~gitbook/image?url=https%3A%2F%2F3313821097-files.gitbook.io%2F%7E%2Ffiles%2Fv0%2Fb%2Fgitbook-x-prod.appspot.com%2Fo%2Fspaces%252Fws7C37nZwNO6mPuY46S5%252Fuploads%252FoAD3qUwIlUhIGQtpOnLD%252FScreenshot%25202022-12-16%2520at%252022.26.30.png%3Falt%3Dmedia%26token%3D81848264-4fe2-4ee0-97ff-d45568220e08&width=300&dpr=3&quality=100&sign=dfdb4659&sv=2)

![](https://docs.deltaprime.io/~gitbook/image?url=https%3A%2F%2F3313821097-files.gitbook.io%2F%7E%2Ffiles%2Fv0%2Fb%2Fgitbook-x-prod.appspot.com%2Fo%2Fspaces%252Fws7C37nZwNO6mPuY46S5%252Fuploads%252F8xl4SE8YECuc1RpsEpOF%252FScreenshot%25202023-10-02%2520at%252019.26.06.png%3Falt%3Dmedia%26token%3Db34de4f4-d9c9-41f1-a9d2-19c2b9e7fa11&width=768&dpr=3&quality=100&sign=93f6c5da&sv=2)

Depositing collateral increases your account health and allows you to borrow assets from DeltaPrime's liquidity pools. Depositing collateral is often the first action you take in the Prime Account.

#### [hashtag](https://docs.deltaprime.io/prime-brokerage-account/portfolio/assets\#swap)    ![](https://docs.deltaprime.io/~gitbook/image?url=https%3A%2F%2F3313821097-files.gitbook.io%2F%7E%2Ffiles%2Fv0%2Fb%2Fgitbook-x-prod.appspot.com%2Fo%2Fspaces%252Fws7C37nZwNO6mPuY46S5%252Fuploads%252Ft45laSN0DYByOUsIanRP%252FScreenshot%25202022-12-16%2520at%252022.45.08.png%3Falt%3Dmedia%26token%3D5370a50e-44eb-4ae4-9587-fd943d6e940a&width=300&dpr=3&quality=100&sign=fbb42383&sv=2)**Swap**![](https://docs.deltaprime.io/~gitbook/image?url=https%3A%2F%2F3313821097-files.gitbook.io%2F%7E%2Ffiles%2Fv0%2Fb%2Fgitbook-x-prod.appspot.com%2Fo%2Fspaces%252Fws7C37nZwNO6mPuY46S5%252Fuploads%252Ft45laSN0DYByOUsIanRP%252FScreenshot%25202022-12-16%2520at%252022.45.08.png%3Falt%3Dmedia%26token%3D5370a50e-44eb-4ae4-9587-fd943d6e940a&width=300&dpr=3&quality=100&sign=fbb42383&sv=2)

![](https://docs.deltaprime.io/~gitbook/image?url=https%3A%2F%2F3313821097-files.gitbook.io%2F%7E%2Ffiles%2Fv0%2Fb%2Fgitbook-x-prod.appspot.com%2Fo%2Fspaces%252Fws7C37nZwNO6mPuY46S5%252Fuploads%252FhzAQgUTlTHy0c0WWlJZs%252FScreenshot%25202023-10-03%2520at%252013.37.17.png%3Falt%3Dmedia%26token%3D35d7038c-228f-4754-b4c4-cec809839a56&width=300&dpr=3&quality=100&sign=a48531eb&sv=2)

By pressing this button, you can swap one asset for a different asset. You can do so with one of the integrated DEX aggregators. The second feature is that it shows your health Ratio post-transaction. A glimpse into the future. Keep in mind that these numbers are not continuously updated, so returning to your computer after streaming GoT and pressing "swap" might result in unexpected slippage or health ratio.

#### [hashtag](https://docs.deltaprime.io/prime-brokerage-account/portfolio/assets\#more)    ![](https://docs.deltaprime.io/~gitbook/image?url=https%3A%2F%2F3313821097-files.gitbook.io%2F%7E%2Ffiles%2Fv0%2Fb%2Fgitbook-x-prod.appspot.com%2Fo%2Fspaces%252Fws7C37nZwNO6mPuY46S5%252Fuploads%252FxIV2l2Us9zugfifhX3sh%252FScreenshot%25202023-10-03%2520at%252013.38.47.png%3Falt%3Dmedia%26token%3D4ecdb391-e68b-41b4-b1aa-747828946761&width=300&dpr=3&quality=100&sign=e0a09ae4&sv=2)More![](https://docs.deltaprime.io/~gitbook/image?url=https%3A%2F%2F3313821097-files.gitbook.io%2F%7E%2Ffiles%2Fv0%2Fb%2Fgitbook-x-prod.appspot.com%2Fo%2Fspaces%252Fws7C37nZwNO6mPuY46S5%252Fuploads%252FxIV2l2Us9zugfifhX3sh%252FScreenshot%25202023-10-03%2520at%252013.38.47.png%3Falt%3Dmedia%26token%3D4ecdb391-e68b-41b4-b1aa-747828946761&width=300&dpr=3&quality=100&sign=e0a09ae4&sv=2)

Here, you can find several other actions you can take on the assets page.

- Borrow

- Repay

- Swap Debt

- Withdraw Collateral


#### [hashtag](https://docs.deltaprime.io/prime-brokerage-account/portfolio/assets\#borrow)    Borrow

![](https://docs.deltaprime.io/~gitbook/image?url=https%3A%2F%2F3313821097-files.gitbook.io%2F%7E%2Ffiles%2Fv0%2Fb%2Fgitbook-x-prod.appspot.com%2Fo%2Fspaces%252Fws7C37nZwNO6mPuY46S5%252Fuploads%252FDv3Fcw0ENyaju2bXFqlu%252FScreenshot%25202023-10-03%2520at%252013.57.39.png%3Falt%3Dmedia%26token%3D6040336c-872c-4bbc-ab2c-cb9463a80b85&width=300&dpr=3&quality=100&sign=b1ebb368&sv=2)

You can [borrow](https://docs.deltaprime.io/liquidity-pools/borrowing#how-to-borrow) up to 5x your collateral. The exact borrowable ratio depends on the [Borrowing Power](https://docs.deltaprime.io/prime-brokerage-account/health-and-borrowing-power) of your borrowed and held assets.

#### [hashtag](https://docs.deltaprime.io/prime-brokerage-account/portfolio/assets\#repay)    Repay

![](https://docs.deltaprime.io/~gitbook/image?url=https%3A%2F%2F3313821097-files.gitbook.io%2F%7E%2Ffiles%2Fv0%2Fb%2Fgitbook-x-prod.appspot.com%2Fo%2Fspaces%252Fws7C37nZwNO6mPuY46S5%252Fuploads%252F3B8zduCExzkSNJEvyITp%252FScreenshot%25202023-10-03%2520at%252014.03.24.png%3Falt%3Dmedia%26token%3D4fef7eae-aad7-4d49-a654-35a27407285d&width=300&dpr=3&quality=100&sign=e69e2f68&sv=2)

Repay your borrowed assets here. While there is no deadline for repaying borrowed funds, your account will accrue interest as long as any assets are borrowed.

#### [hashtag](https://docs.deltaprime.io/prime-brokerage-account/portfolio/assets\#swap-debt)    Swap Debt

![](https://docs.deltaprime.io/~gitbook/image?url=https%3A%2F%2F3313821097-files.gitbook.io%2F%7E%2Ffiles%2Fv0%2Fb%2Fgitbook-x-prod.appspot.com%2Fo%2Fspaces%252Fws7C37nZwNO6mPuY46S5%252Fuploads%252Fbbv7iaPG3A0nxdaqTeon%252FScreenshot%25202023-10-03%2520at%252014.05.44.png%3Falt%3Dmedia%26token%3D5a7279ec-165b-41a3-bf05-ae687b876bea&width=300&dpr=3&quality=100&sign=12799747&sv=2)

The Swap Debt function allows you to swap the borrowed value of your assets, without having to hold the assets themselves. So if you have $200 USDC borrowed, but you'd rather have $200 ETH borrowed instead, you can change the borrowed source with the click of a button. You do not need to hold ETH or USDC to perform a debt-swap between these two assets.

**Power of the Debt-Swap**

Let's say you are bullish on ETH. You borrow 200 USDC, swap that to ETH and deposit it in a farm. You are now exposed for $200 to the ETH price. If your ETH appreciates, your debt remains 200 USDC and you make a profit. If ETH depreciates, your debt remains 200 USDC still, and you make a loss (having less assets to pay off the same debt).

If you become bearish on ETH, you might assume you will have to withdraw your ETH from the farm to sell it and reduce your ETH exposure. But what if you are bearish on ETH, but have your assets in a high-yielding farm you want to stay in? Or if you only want to reduce your exposure temporarily, anticipating a short-term drop, but long-term appreciation? In this case you might want to use the Debt-Swap instead.

By swapping your Debt from USDC to ETH you can reduce your ETH exposure to 0, or (depending on how much USDC was borrowed) even reverse it. All without removing your ETH from the farm it is working in. The reason this reduces your exposure similarly to selling the asset, is because a falling ETH price now not only reduces the value of your ETH in the farm, but simultaneously reduces the value of the debt that you will have to pay back. This leads to no loss or profit regardless of price movements: you are delta neutral.

Whenever you want your ETH exposure back, just reverse your debt-swap, swapping your debt back to USDC or one of the other stables available in DeltaPrime.

#### [hashtag](https://docs.deltaprime.io/prime-brokerage-account/portfolio/assets\#withdraw-collateral)    Withdraw Collateral

Pressing this button allows you to withdraw assets to your wallet. Withdrawing collateral reduces your health. Additionally, you need to cover all borrowed assets with your asset balances. Read more about the [Withdrawal Guard here](https://docs.deltaprime.io/prime-brokerage-account/taking-profit/withdrawing-and-withdrawal-guard).

[PreviousZapschevron-left](https://docs.deltaprime.io/prime-brokerage-account/portfolio/zaps) [NextLiquidity Poolschevron-right](https://docs.deltaprime.io/prime-brokerage-account/portfolio/liquidity-pools)

Last updated 2 months ago

Was this helpful?

This site uses cookies to deliver its service and to analyze traffic. By browsing this site, you accept the [privacy policy](https://policies.gitbook.com/privacy/cookies).

close

AcceptReject