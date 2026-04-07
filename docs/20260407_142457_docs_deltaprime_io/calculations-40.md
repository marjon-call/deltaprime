---
source: https://docs.deltaprime.io/prime-brokerage-account/health-and-borrowing-power/calculations
crawled_at: 2026-04-07T14:24:57.991753
---

## [hashtag](https://docs.deltaprime.io/prime-brokerage-account/health-and-borrowing-power/calculations\#health-calculations)    Health calculations

**borrowing Power ratio (Pr):** The borrowing power ratio of an asset is a number between 0 and 1 and describes how much you can borrow against this certain asset. It is calculated as:

Pr=PP+1Pr = borrowing Power ratioP = borrowing Power Pr = {P \\over P + 1} \\\ \\text{}\\\ \\begin{align} & \\text{Pr = borrowing Power ratio} \\\&\\text{P = borrowing Power} \ \\\ \\end{align}Pr=P+1P​​Pr = borrowing Power ratioP = borrowing Power​​

Borrowing Power

Formula

Borrowing Power ratio

1x

1 / (1+1)

0.5

3x

3 / (3+1)

0.75

5x

5 / (5+1)

0.8333

**Collateral (Ct & C):** DeltaPrime being fully cross-margin, means that "collateral" as such does not exist, but is either a token-derived collateral value (Ct):

Ct=At−BtCt = Collateral of tokenAt = Account’s token valueBt = token borrowed valueCt = {At-Bt} \\\\\text{}\\\ \\begin{align} &\\text{Ct = Collateral of token} \\\ &\\text{At = Account's token value} \\\ &\\text{Bt = token borrowed value}
\\end{align}Ct=At−Bt​Ct = Collateral of tokenAt = Account’s token valueBt = token borrowed value​​

Or a portfolio-derived value (C):

C=Ta−TbC = CollateralTa = Total account valueTb = Total borrowed valueC = {Ta-Tb} \\\\\text{}\\\ \\begin{align} &\\text{C = Collateral} \\\ &\\text{Ta = Total account value} \\\ &\\text{Tb = Total borrowed value}
\\end{align}C=Ta−Tb​C = CollateralTa = Total account valueTb = Total borrowed value​​

In words: The dollar value of your collateral is equal to the dollar value of your assets, minus the dollar value of your borrowed tokens, either for one token, or for the whole portfolio.

circle-info

At launch all integrated tokens have either 0x or 5x Borrowing power. If they have 0, the Borrowing Power ratio is 0 as well.

### [hashtag](https://docs.deltaprime.io/prime-brokerage-account/health-and-borrowing-power/calculations\#cross-margin-borrowing-power)    Cross-margin Borrowing Power

How much you can actually borrow against your deposit is not solely dependent on the borrowing power of the token provided, but also on the borrowing power of the token borrowed. This means that if you provide a token with 5x borrowing power, and borrow a token with 2x borrowing power, the exact ratio at which the health meter reaches zero is neither 2x nor 5x, but rather somewhere in between. Below are the calculations how the exact Health can be measured. Additionally you can see how it differs in the [Health Playground](https://docs.deltaprime.io/prime-brokerage-account/health-and-borrowing-power/calculations#health-playground).

### [hashtag](https://docs.deltaprime.io/prime-brokerage-account/health-and-borrowing-power/calculations\#health-of-single-asset-ha)    Health of single asset (Ha)

Ha=Pr∗Ct+Pr∗Bt−BtPr∗Ct∗100%{Ha = }{Pr\*Ct+Pr\*Bt-Bt\\over Pr\*Ct} \*100\\% \\\ Ha=Pr∗CtPr∗Ct+Pr∗Bt−Bt​∗100%

**Examples**

Borrowing Power, Collateral, Borrowed value

Formula

Asset Health

5x, $100, $250

(0.8333\*100 + 0.8333 \* 250 - 250) / (0.8333\*100) \*100%

50%

5x, $120, $250

(0.8333\*120 + 0.8333\*250 - 250) / (0.8333\*120) \* 100%

58.3%

3x, $100, $101

(0.75 \* 100 + 0.75 \* 101 - 101) / (0.75\*100) \* 100%

66.3%

### [hashtag](https://docs.deltaprime.io/prime-brokerage-account/health-and-borrowing-power/calculations\#health-of-all-assets-h)    Health of all assets (H)

#### [hashtag](https://docs.deltaprime.io/prime-brokerage-account/health-and-borrowing-power/calculations\#weights)    Weights

In order to calculate a cross-margin portfolio, we need to take different borrowing powers and token prices into account. To do this we calculate the weighted collateral value of a token ( _Cw)_ and the weighted borrowed value ( _Bw)_ of a token. By multiplying either with both the token price and Borrowing Power ratio (Pr), we get a value that represents that token's weighted collateral/borrowing value.

Cw=CtPtPrBw=BtPtPrCt = Collateral of tokenBt = Borrows of tokenPt = Price of token{Cw = CtPtPr} \\\ {Bw = BtPtPr} \\\\\text{} \\\\\begin{align} &\\text{Ct = Collateral of token} \\\&\\text{Bt = Borrows of token}\\\&\\text{Pt = Price of token} \\end{align}Cw=CtPtPrBw=BtPtPr​Ct = Collateral of tokenBt = Borrows of tokenPt = Price of token​​

Compounding the collateral weights of all tokens within one Prime Account, we get the portfolio's Total Collateral weight (ΣCw). Compounding the borrowed weights of all tokens within one Prime Account we get the portfolio's Total Borrowed weight (ΣBw).

By using the same formula we used with the single-asset health meter, but taking into account the different token prices and borrowing powers, we get:

H=ΣCw+ΣBw−BΣCw∗100%{H = }{ΣCw+ΣBw-B\\over ΣCw} \*100\\% \\\ H=ΣCwΣCw+ΣBw−B​∗100%

### [hashtag](https://docs.deltaprime.io/prime-brokerage-account/health-and-borrowing-power/calculations\#health-playground)    Health Playground

The Health Playground is an excel sheet you can use to calculate different scenarios for yourself. Make a copy of this document to play around with variable health meters: [Health Playgroundarrow-up-right](https://docs.google.com/spreadsheets/d/1wukyfAj641H4xBva6G1DVIzrauyn1sazYZoD1qGCcIo/edit#gid=479001345)

[PreviousHealth and Borrowing Powerchevron-left](https://docs.deltaprime.io/prime-brokerage-account/health-and-borrowing-power) [NextInterpretationchevron-right](https://docs.deltaprime.io/prime-brokerage-account/health-and-borrowing-power/interpretation)

Last updated 1 year ago

Was this helpful?

This site uses cookies to deliver its service and to analyze traffic. By browsing this site, you accept the [privacy policy](https://policies.gitbook.com/privacy/cookies).

close

AcceptReject