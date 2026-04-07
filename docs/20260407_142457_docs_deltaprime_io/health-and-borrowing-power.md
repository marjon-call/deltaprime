---
source: https://docs.deltaprime.io/prime-brokerage-account/health-and-borrowing-power
crawled_at: 2026-04-07T14:24:57.992014
---

![Page cover](https://docs.deltaprime.io/~gitbook/image?url=https%3A%2F%2F3313821097-files.gitbook.io%2F%7E%2Ffiles%2Fv0%2Fb%2Fgitbook-x-prod.appspot.com%2Fo%2Fspaces%252Fws7C37nZwNO6mPuY46S5%252Fuploads%252F0GjXmru8tzheS9RATPLi%252FScreenshot%25202022-12-17%2520at%252001.53.21.png%3Falt%3Dmedia%26token%3Dc26f97e6-a37c-4952-ad0e-15e74dcf4b63&width=1248&dpr=3&quality=100&sign=47b7d92&sv=2)

### [hashtag](https://docs.deltaprime.io/prime-brokerage-account/health-and-borrowing-power\#the-health-meter)    The health meter

The health meter indicates how close your Prime Account is to insolvency. If your health meter shows 100%, you have not borrowed any funds, and there is no risk of becoming insolvent. If your health meter shows 2%, your Prime Account is on the brink of insolvency. Depending on your constructed portfolio, this most likely means that a small price movement in your held or borrowed assets will make your Prime Account insolvent. The account gets liquidated at 0% health, which depending on the composition of assets has a minimum of 20% collateral ratio.

### [hashtag](https://docs.deltaprime.io/prime-brokerage-account/health-and-borrowing-power\#borrowing-power)    Borrowing Power

Tokens available on DeltaPrime have different borrowing powers: If you deposit $100 USDC, you can borrow up to $500 USDC or AVAX before liquidation; but if you deposit $100 PNG, PTP or QI, you can't borrow anything against it. USDC has 5x borrowing power, PNG has 0x.

To understand why different tokens have different weights, please read the [safety](https://docs.deltaprime.io/protocol/security#token-specific-borrowing-power) section.

As your Prime Account is cross-margin, your borrowing power is shared across tokens. For more information on how it's calculated, read the [health calculations](https://docs.deltaprime.io/prime-brokerage-account/health-and-borrowing-power/calculations) below. If you instead want a simpler way to interpret the health meter, read the [interpretation](https://docs.deltaprime.io/prime-brokerage-account/health-and-borrowing-power/interpretation). Lastly, you can play around with your own health meter in the [Health Playgroundarrow-up-right](https://docs.google.com/spreadsheets/d/1wukyfAj641H4xBva6G1DVIzrauyn1sazYZoD1qGCcIo/edit#gid=479001345).

[Calculationschevron-right](https://docs.deltaprime.io/prime-brokerage-account/health-and-borrowing-power/calculations) [Interpretationchevron-right](https://docs.deltaprime.io/prime-brokerage-account/health-and-borrowing-power/interpretation)

Variable Borrowing power -> Health - Google Drive

Variable Borrowing power -> Health - Google Drive

|  |  |  |  |  |  |  |  |  |  |  |  |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| 1 |  | price | Borrowing Power ratio (X) | balance | borrowed | worth | debt worth | Collateral | Asset Health % | Weighted Borrowed | Weighted Collateral |
| 2 | AVAX | 10 | 0.833333333 | 100 | 450 | 1000 | 4500 | -350 | 0.00% | 3749.999999 | -2916.666666 |
| 3 | USDC | 1 | 0.833333333 | 0 | 0 | 0 | 0 | 0 | #DIV/0! | 0 | 0 |
| 4 | SAVAX | 9.8 | 0.833333333 | 450 | 0 | 4410 | 0 | 450 | 100.00% | 0 | 3674.999999 |
| 5 | ETH | 1,000.00 | 0.7 | 0 | 0 | 0 | 0 | 0 | #DIV/0! | 0 | 0 |
| 6 | BTC | 20,000.00 | 0.8333333 | 0 | 0 | 0 | 0 | 0 | #DIV/0! | 0 | 0 |
| 7 |  |  |  |  |  |  |  |  |  |  |  |
| 8 |  |  |  |  |  |  |  |  |  |  |  |
| 9 | Total value | 5410 |  |  |  |  |  |  |  |  |  |
| 10 | Total debt | 4500 |  |  |  |  |  |  |  |  |  |
| 11 | Collateral | 910 |  | Change my values |  |  |  |  |  |  |  |
| 12 | Weighted Borrowed | 3749.999999 |  | Don't Change my values |  |  |  |  |  |  |  |
| 13 | Weighted Collateral | 758.333333 |  |  |  |  |  |  |  |  |  |
| 14 | Health | 1.10% |  |  |  |  |  |  |  |  |  |

|     |
| --- |
| Health meter |

**>**

**<**

Link to Health Playground. Go to "File" and "Make a copy" to change the variables and create your own paper portfolio!

[PreviousFarmschevron-left](https://docs.deltaprime.io/prime-brokerage-account/portfolio/farms) [NextCalculationschevron-right](https://docs.deltaprime.io/prime-brokerage-account/health-and-borrowing-power/calculations)

Last updated 1 year ago

Was this helpful?

This site uses cookies to deliver its service and to analyze traffic. By browsing this site, you accept the [privacy policy](https://policies.gitbook.com/privacy/cookies).

close

AcceptReject